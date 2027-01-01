"""Check the tap and bucket against stable GitHub releases. Only --bump writes."""
# pyright: strict

import argparse
import hashlib
import json
import os
import posixpath
import re
import shutil
import subprocess  # nosec B404 - run Git, the GitHub CLI and native version probes.
import tempfile
from pathlib import Path
from typing import NamedTuple, NotRequired, TypedDict
from zipfile import ZipFile

REPOS = {
    "apollinaire": "ApollinaireASCII",
    "bigsister": "BigSister",
    "hadeshelm": "HadesHelm",
    "laconic-check": "Laconic",
    "pdfcraft-cli": "PlutarchPages",
    "reformed-agent": "reformed-agent",
}
WINDOWS = {"64bit": "x86_64", "arm64": "aarch64", "32bit": "i686"}
VERSION = r"(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)"
VERSION_LINE = re.compile(r'^  version "([^"]+)"$', re.MULTILINE)
PAIR = re.compile(r'^ +url "([^"]+)"\n +sha256 "([a-f0-9]{64})"$', re.MULTILINE)


class Asset(TypedDict):
    name: str
    state: str
    size: int
    digest: str | None


class Release(TypedDict):
    tag_name: str
    draft: bool
    prerelease: bool
    immutable: NotRequired[bool]
    assets: list[Asset]


class Package(NamedTuple):
    version: str
    release: Release
    brew: list[tuple[str, str]]
    scoop: dict[str, dict[str, str]]


def command(tool: str, *args: str) -> str:
    if tool not in ("gh", "git"):
        raise ValueError(f"unexpected tool: {tool}")
    path = Path(shutil.which(tool) or ".")
    target = path.resolve()
    for candidate in (path, target):
        if (not candidate.is_absolute() or candidate.is_relative_to(Path.cwd())
                or candidate.suffix.lower() in {".bat", ".cmd"}):
            raise ValueError(f"no trusted {tool} executable outside the checkout")
    # Fixed tools and separate arguments only. Never let Windows search the checkout.
    # nosemgrep: python.lang.security.audit.dangerous-subprocess-use-audit.dangerous-subprocess-use-audit, python.lang.security.audit.dangerous-subprocess-use-tainted-env-args.dangerous-subprocess-use-tainted-env-args
    return subprocess.run([str(target), *args], check=True, capture_output=True,  # nosec B603
                          encoding="utf-8", shell=False, timeout=180).stdout


def version(text: str) -> str:
    matches = VERSION_LINE.findall(text)
    if len(matches) != 1 or not re.fullmatch(VERSION, matches[0]):
        raise ValueError("expected one stable version")
    return matches[0]


def releases(repo: str, prefix: str) -> dict[str, Release]:
    raw = command("gh", "api", f"repos/{repo}/releases?per_page=100", "--paginate", "--slurp")
    pages: list[list[Release]] = json.loads(raw)
    stable = {
        row["tag_name"][len(prefix):]: row
        for page in pages for row in page
        if not row["draft"] and not row["prerelease"]
        and re.fullmatch(prefix + VERSION, row["tag_name"])
    }
    if not stable:
        raise ValueError("no stable release found")
    return stable


def platforms(name: str, ver: str) -> tuple[list[str], dict[str, str]]:
    """Archive names in formula order, followed by the supported Scoop architectures."""
    if name == "pdfcraft-cli":
        return [f"{name}-{ver}-{suffix}" for suffix in (
            "macos-universal.zip", "linux-aarch64.tar.gz", "linux-x86_64.tar.gz"
        )], {}
    if name == "reformed-agent":
        return [
            f"{name}-{os_name}-{cpu}{ext}.tar.gz"
            for os_name, ext in (("macos", ""), ("linux", "-musl"))
            for cpu in ("aarch64", "x86_64")
        ], {arch: f"{name}-windows-{cpu}.zip" for arch, cpu in WINDOWS.items()}
    stem = {"laconic-check": name, "apollinaire": f"{name}-v{ver}"}.get(name, f"{name}-{ver}")
    brew = [
        f"{stem}-{cpu}-{platform}.tar.gz"
        for platform in ("apple-darwin", "unknown-linux-musl")
        for cpu in ("aarch64", "x86_64")
    ]
    win = {a: f"{stem}-{WINDOWS[a]}-pc-windows-msvc.zip" for a in ("64bit", "arm64")}
    if name == "laconic-check":
        return [brew[0], brew[-1]], {"64bit": win["64bit"]}
    return brew, win


def manifest(name: str, ver: str, release: Release) -> Package:
    tag = release["tag_name"]
    if not release.get("immutable"):
        raise ValueError(f"held {tag}: release is mutable")
    assets = {a["name"]: a for a in release["assets"]}
    brew, win = platforms(name, ver)
    for filename in assets:
        if (filename.startswith(name + "-") and "windows" in filename and filename.endswith(".zip")
                and filename not in win.values()):
            raise ValueError(f"{tag}: unrecognised Windows archive {filename}")

    def download_pair(filename: str) -> tuple[str, str]:
        asset = assets.get(filename)
        if not asset:
            raise ValueError(f"{tag}: missing architecture or asset {filename}")
        digest = asset.get("digest") or ""
        if (asset["state"] != "uploaded" or asset["size"] <= 0
                or not re.fullmatch(r"sha256:[a-f0-9]{64}", digest)):
            raise ValueError(f"{tag}: incomplete asset {filename}")
        url = f"https://github.com/yungSNAT/{REPOS[name]}/releases/download/{tag}/{filename}"
        return url, digest[7:]

    pairs = [download_pair(filename) for filename in brew]
    scoop: dict[str, dict[str, str]] = {}
    for arch, filename in win.items():
        url, sha = download_pair(filename)
        scoop[arch] = {"url": url, "hash": sha}
        if name == "apollinaire":
            scoop[arch]["extract_dir"] = filename.removesuffix(".zip")
    return Package(ver, release, pairs, scoop)


def download(repo: str, release: Release, url: str, digest: str, folder: Path) -> Path:
    """Use the release checksum and GitHub digest independently of the attestation."""
    tag = release["tag_name"]
    filename = url.rsplit("/", 1)[1]
    assets = {a["name"] for a in release["assets"]}
    checksum = next((s for s in (filename + ".sha256", "SHA256SUMS", "SHA256SUMS.txt") if s in assets), None)
    if not checksum:
        raise ValueError(f"no checksum file for {filename}")
    for item in (checksum, filename):
        if not (folder / item).exists():
            command("gh", "release", "download", tag, "--repo", repo, "--pattern", item, "--dir", str(folder))
    sums = (folder / checksum).read_text(encoding="utf-8").splitlines()
    valid = {f"{digest}  {filename}", f"{digest} *{filename}"}
    if checksum.endswith(".sha256"):
        valid.add(digest)
    archive = folder / filename
    with archive.open("rb") as fp:
        if not valid.intersection(sums) or hashlib.file_digest(fp, "sha256").hexdigest() != digest:
            raise ValueError(f"checksum mismatch for {filename}")
    signer = "ryanduguid/release-policy" if repo in ("yungSNAT/BigSister", "yungSNAT/HadesHelm") else repo
    command("gh", "attestation", "verify", str(archive), "--repo", repo,
            "--signer-repo", signer, "--source-ref", f"refs/tags/{tag}")
    return archive


def check_windows(archive: Path, entry: dict[str, str], binary: str, ver: str, arch: str) -> None:
    member = posixpath.join(entry.get("extract_dir", ""), binary)
    exe = archive.parent / binary
    with ZipFile(archive) as package:
        image = package.read(member)
    # Windows can emulate other architectures. A successful launch alone is insufficient.
    offset = int.from_bytes(image[60:64], "little")
    machine = {"64bit": 0x8664, "32bit": 0x14C, "arm64": 0xAA64}[arch]
    if (not image.startswith(b"MZ") or offset < 64 or image[offset:offset + 4] != b"PE\0\0"
            or image[offset + 4:offset + 6] != machine.to_bytes(2, "little")):
        raise ValueError(f"{binary}: expected {arch} PE executable")
    exe.write_bytes(image)
    # The executable needs neither the workflow token nor the checkout as its working directory.
    profile: dict[str, str] = dict.fromkeys(("HOME", "USERPROFILE", "APPDATA", "LOCALAPPDATA", "TEMP", "TMP"), str(exe.parent))
    system_root = "SystemRoot"
    profile[system_root] = os.environ[system_root]
    # Only the attested PE above runs, with a fixed argument in a fresh profile.
    # nosemgrep: python.lang.security.audit.dangerous-subprocess-use-audit.dangerous-subprocess-use-audit, python.lang.security.audit.dangerous-subprocess-use-tainted-env-args.dangerous-subprocess-use-tainted-env-args
    result = subprocess.run([str(exe), "--version"], check=True, text=True, capture_output=True,  # nosec B603
                            shell=False, timeout=30, cwd=exe.parent, env=profile)
    if result.stdout.strip().split()[-1:] != [ver]:
        raise ValueError(f"{binary} did not report {ver}")
    print(f"{archive.name}: {result.stdout.strip()}")


def check_bucket(name: str, text: str, repo: str, package: Package, windows: list[str]) -> dict[str, object]:
    ver, release, _, win = package
    binary = ("reformed" if name == "reformed-agent" else name) + ".exe"
    data: dict[str, object] = json.loads(text)
    if (data.get("version") != ver or data.get("architecture") != win
            or data.get("bin") != binary or data.get("homepage") != f"https://github.com/{repo}"
            or not data.get("license") or not data.get("description")
            or set(data) != {"version", "architecture", "bin", "homepage", "description", "license"}):
        raise ValueError(f"{ver}: Scoop manifest mismatch")
    for arch in windows:
        if arch in win:
            entry = win[arch]
            with tempfile.TemporaryDirectory() as tmp:
                archive = download(repo, release, entry["url"], entry["hash"], Path(tmp))
                check_windows(archive, entry, binary, ver, arch)
    return data


def parts(ver: str) -> tuple[int, ...]:
    return tuple(map(int, ver.split(".")))


def check(name: str, readme: str, original: dict[Path, str], *,
          bump: bool, windows: list[str]) -> tuple[str, dict[Path, str], Package]:
    repo = f"yungSNAT/{REPOS[name]}"
    path = Path("Formula", name + ".rb")
    text = path.read_text(encoding="utf-8")
    original[path] = text
    old = version(text)
    known = releases(repo, "laconic-check-v" if name == "laconic-check" else "v")
    latest = max(known, key=parts)
    if old not in known:
        raise ValueError(f"held {old}: no matching stable tag, latest is {latest}. Refusing downgrade")
    current = manifest(name, old, known[old])
    if (PAIR.findall(text) != current.brew
            or len(re.findall(r"^ +(?:url|sha256)\b", text, re.MULTILINE)) != 2 * len(current.brew)):
        raise ValueError(f"{old}: Homebrew URL, architecture or digest mismatch")
    bucket = Path("bucket", name + ".json")
    data = None
    if current.scoop:
        original[bucket] = bucket.read_text(encoding="utf-8")
        data = check_bucket(name, original[bucket], repo, current, windows)
    print(f"{name} {current.release['tag_name']}: {len(current.brew)} Homebrew "
          f"and {len(current.scoop)} Windows archives match")
    if latest == old:
        return readme, {}, current
    print(f"{name}: newer stable release {latest} available")
    upgrade = manifest(name, latest, known[latest])
    if not bump:
        return readme, {}, current
    text = VERSION_LINE.sub(f'  version "{latest}"', text)
    replacements = iter(upgrade.brew)

    def replace_pair(match: re.Match[str]) -> str:
        url, sha = next(replacements)
        return match[0].replace(match[1], url).replace(match[2], sha)

    text = PAIR.sub(replace_pair, text)
    row = f"| `{name}` | {old} |"
    if readme.count(row) != 1:
        raise ValueError(f"expected one README.md row for {name} {old}")
    changes = {path: text}
    if data is not None:
        data.update(version=latest, architecture=upgrade.scoop)
        changes[bucket] = json.dumps(data, indent=4) + "\n"
    return readme.replace(row, f"| `{name}` | {latest} |"), changes, upgrade


def subject(pairs: list[tuple[str, str]]) -> str:
    if len(pairs) == 1:
        return f"chore({pairs[0][0]}): bump to v{pairs[0][1]}"
    return "chore(formula): bump " + ", ".join(f"{n} to v{v}" for n, v in pairs)


def verify_upgrade(name: str, package: Package) -> None:
    with tempfile.TemporaryDirectory() as tmp:
        for url, digest in package.brew + [(v["url"], v["hash"]) for v in package.scoop.values()]:
            download(f"yungSNAT/{REPOS[name]}", package.release, url, digest, Path(tmp))


def check_sources(original: dict[Path, str]) -> None:
    for path, text in original.items():
        if path.is_symlink() or path.read_text(encoding="utf-8") != text:
            raise ValueError(f"{path}: source changed after validation")


def write_bump(changes: dict[Path, str], original: dict[Path, str], selected: dict[str, Package]) -> None:

    source = os.environ["GITHUB_SHA"]
    if not re.fullmatch(r"[a-f0-9]{40}", source):
        raise ValueError("the trusted base must be a full commit ID")
    check_sources(original)
    bumped: list[tuple[str, str]] = []
    total: list[tuple[str, str]] = []
    for name in REPOS:
        path = Path("Formula", name + ".rb")
        package = selected[name]
        ver = package.version
        if path in changes:
            bumped.append((name, ver))
        base = version(command("git", "show", f"{source}:{path.as_posix()}"))
        if parts(ver) < parts(base):
            raise ValueError(f"refusing to downgrade {name} from {base} to {ver}")
        # Verify new downloads and earlier upgrades carried over by the draft.
        if path in changes or ver != base:
            verify_upgrade(name, package)
        if ver != base:
            total.append((name, ver))
    if not total:
        print("No versions ahead of the base. Leaving the draft unchanged.")
        return
    check_sources(original)
    for path, content in changes.items():
        path.write_text(content, encoding="utf-8", newline="\n")
    with open(os.environ["GITHUB_OUTPUT"], "a", encoding="utf-8") as fh:
        fh.write(f"commit={subject(bumped)}\ntitle={subject(total)}\n")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--bump", action="store_true")
    mode.add_argument("--windows", choices=WINDOWS, nargs="+", default=[])
    args = parser.parse_args()
    paths = [Path("README.md"), *Path("Formula").glob("*.rb"), *Path("bucket").glob("*.json")]
    if any(p.is_symlink() for p in [*paths, Path("Formula"), Path("bucket")]):
        raise ValueError("refusing symlinks in package sources")
    if ({p.stem for p in paths if p.suffix == ".rb"} != set(REPOS)
            or {p.stem for p in paths if p.suffix == ".json"} != set(REPOS) - {"pdfcraft-cli"}):
        raise ValueError("unexpected formula or bucket inventory")
    readme = paths[0].read_text(encoding="utf-8")
    original = {paths[0]: readme}
    changes: dict[Path, str] = {}
    errors: list[str] = []
    selected: dict[str, Package] = {}
    for name in REPOS:
        try:
            readme, files, selected[name] = check(name, readme, original, bump=args.bump, windows=args.windows)
            changes.update(files)
        except (OSError, ValueError, subprocess.SubprocessError) as exc:
            errors.append(f"{name}: {exc}")
    if errors:
        raise SystemExit("\n".join(errors))
    if changes:
        changes[paths[0]] = readme
        write_bump(changes, original, selected)


if __name__ == "__main__":
    main()
