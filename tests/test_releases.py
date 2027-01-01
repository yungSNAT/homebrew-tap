"""Exercise release selection, verified updates and failure paths without the network."""

import hashlib
import io
import json
import os
import runpy
import shutil
import subprocess  # nosec B404 - simulate a failed attestation without running a process.
import tempfile
import unittest
from contextlib import chdir, redirect_stdout
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile

from tools import releases as tap

ROOT = Path(__file__).resolve().parents[1]
APP = "apollinaire"
DIGEST = "a" * 64


def asset(filename, digest=DIGEST):
    return {"name": filename, "state": "uploaded", "size": 1, "digest": "sha256:" + digest}


def release(tag, assets):
    return {"tag_name": tag, "draft": False, "prerelease": False, "immutable": True, "assets": assets}


class TapTest(unittest.TestCase):
    def setUp(self):
        self.enterContext(redirect_stdout(io.StringIO()))
        folder = self.enterContext(tempfile.TemporaryDirectory())
        self.enterContext(chdir(folder))
        for source in ("Formula", "bucket"):
            shutil.copytree(ROOT / source, source)
        shutil.copyfile(ROOT / "README.md", "README.md")
        self.rows, self.base = {}, {}
        for name, repo in tap.REPOS.items():
            path = Path("Formula", name + ".rb")
            text = self.base[path.as_posix()] = path.read_text(encoding="utf-8")
            pairs = tap.PAIR.findall(text)
            if name != "pdfcraft-cli":
                data = json.loads(Path("bucket", name + ".json").read_text(encoding="utf-8"))
                pairs.extend((v["url"], v["hash"]) for v in data["architecture"].values())
            tag = pairs[0][0].split("/")[-2]
            files = [asset(url.split("/")[-1], sha) for url, sha in pairs]
            self.rows[repo] = [release(tag, files)]
        self.enterContext(patch.dict(os.environ, GITHUB_OUTPUT="out", GITHUB_SHA="b" * 40, SystemRoot="test"))
        self.enterContext(patch("sys.argv", ["releases.py", "--bump"]))
        self.enterContext(patch.object(tap, "command", side_effect=self.command))

    def command(self, *args):
        if args[:2] == ("git", "show"):
            return self.base[args[2].removeprefix("b" * 40 + ":")]
        self.assertEqual(args[:2], ("gh", "api"))
        rows = self.rows[args[2].split("/")[2]]
        pages = [rows[i:i + 100] for i in range(0, len(rows), 100)] or [[]]
        return json.dumps(pages if "--paginate" in args and "--slurp" in args else pages[0])

    def add_release(self, name, ver="10.2.1"):
        brew, win = tap.platforms(name, ver)
        tag = ("laconic-check-v" if name == "laconic-check" else "v") + ver
        self.rows[tap.REPOS[name]].append(release(tag, [asset(f) for f in brew + list(win.values())]))

    def test_no_writes_for_current_versions_drafts_or_prereleases(self):
        rows = self.rows["Laconic"]
        rows.extend([release("v88.1.1", []), release("laconic-check-v0.9.0-rc.1", []),
                     dict(release("laconic-check-v9.8.0", []), draft=True),
                     dict(release("laconic-check-v8.9.0", []), prerelease=True)])
        with patch.object(Path, "write_text") as write:
            tap.main()
            write.assert_not_called()
        self.assertFalse(Path("out").exists())
        self.assertEqual(sum(len(r[0]["assets"]) for r in self.rows.values()), 31)

    def test_all_platforms_bump_once_and_verify_again(self):
        for name in tap.REPOS:
            self.add_release(name)
            self.add_release(name, "9.12.2")
        with patch.object(tap, "download") as download:
            tap.main()
            self.assertEqual(download.call_count, 31)
            tap.main()
            self.assertEqual(download.call_count, 31)
        self.assertEqual(Path("README.md").read_text(encoding="utf-8").count("| 10.2.1 |"), 6)
        output = Path("out").read_text(encoding="utf-8")
        self.assertEqual(output.count("title="), 1)
        self.assertEqual(output.count("v10.2.1"), 12)

    def test_pin_beyond_first_page_is_found(self):
        self.rows["Laconic"][:0] = [release(f"v{n}.0.0", []) for n in range(100)]
        tap.main()
        self.assertFalse(Path("out").exists())

    def test_continued_draft_checks_previous_bumps_before_writing(self):
        self.base["Formula/apollinaire.rb"] = '  version "0.0.1"'
        self.add_release("pdfcraft-cli")
        with (patch.object(tap, "download") as download,
              patch.object(tap, "manifest", wraps=tap.manifest) as manifest):
            tap.main()
            self.assertEqual(manifest.call_count, len(tap.REPOS) + 1)
            self.assertEqual(download.call_count, 9)
            self.assertEqual(sum("ApollinaireASCII" in call.args[0] for call in download.call_args_list), 6)

    def test_draft_cannot_change_version_after_validation(self):
        self.add_release("pdfcraft-cli")
        write = tap.write_bump

        def change_version(changes, original, selected):
            path.write_text('  version "99.0.0"', encoding="utf-8")
            write(changes, original, selected)

        for name in ("laconic-check", "pdfcraft-cli"):
            path = Path("Formula", name + ".rb")
            before = path.read_text(encoding="utf-8")
            with (self.subTest(name=name), patch.object(tap, "write_bump", side_effect=change_version),
                  patch.object(tap, "download") as download,
                  self.assertRaisesRegex(ValueError, "changed")):
                tap.main()
            download.assert_not_called()
            self.assertIn("99.0.0", path.read_text(encoding="utf-8"))
            self.assertFalse(Path("out").exists())
            path.write_text(before, encoding="utf-8")

    def test_edit_during_download_stops_all_writes(self):
        self.add_release("pdfcraft-cli")
        path = Path("Formula/pdfcraft-cli.rb")
        readme = Path("README.md").read_bytes()

        def edit(*args):
            path.write_text('  version "99.0.0"', encoding="utf-8")

        with patch.object(tap, "download", side_effect=edit), self.assertRaisesRegex(ValueError, "changed"):
            tap.main()
        self.assertIn("99.0.0", path.read_text(encoding="utf-8"))
        self.assertEqual(Path("README.md").read_bytes(), readme)
        self.assertFalse(Path("out").exists())

    def test_requires_a_full_commit_for_the_trusted_base(self):
        self.add_release(APP)
        with (patch.dict(os.environ, GITHUB_SHA="main"), patch.object(tap, "verify_upgrade") as verify,
              self.assertRaisesRegex(ValueError, "commit")):
            tap.main()
        verify.assert_not_called()
        self.assertFalse(Path("out").exists())

    def test_draft_catching_up_to_base_does_not_propose_an_empty_bump(self):
        self.add_release(APP)
        self.base["Formula/apollinaire.rb"] = '  version "10.2.1"'
        with patch.object(tap, "download") as download, patch.object(Path, "write_text") as write:
            tap.main()
            self.assertEqual(download.call_count, 6)
            write.assert_not_called()
        self.assertFalse(Path("out").exists())

    def test_version_in_a_comment_does_not_shadow_the_formula_version(self):
        self.add_release(APP)
        path = Path("Formula/apollinaire.rb")
        old = path.read_text(encoding="utf-8")
        comment = f'# version "{tap.version(old)}"\n'
        path.write_text(comment + old, encoding="utf-8")
        with patch.object(tap, "download"):
            tap.main()
        updated = path.read_text(encoding="utf-8")
        self.assertEqual(tap.version(updated), "10.2.1")
        self.assertTrue(updated.startswith(comment))

    def test_read_only_then_one_bump(self):
        self.add_release(APP)
        with patch.object(tap, "download") as download, patch("sys.argv", ["releases.py"]):
            tap.main()
            download.assert_not_called()
        with patch.object(tap, "download"):
            tap.main()
        self.assertEqual(Path("out").read_text(encoding="utf-8").splitlines(), [
            "commit=chore(apollinaire): bump to v10.2.1", "title=chore(apollinaire): bump to v10.2.1"
        ])

    def test_a_continued_draft_cannot_downgrade_the_base(self):
        self.add_release(APP)
        self.base["Formula/apollinaire.rb"] = '  version "10.3.0"'
        with patch.object(tap, "download"), self.assertRaisesRegex(ValueError, "downgrade"):
            tap.main()
        self.assertFalse(Path("out").exists())

    def test_errors_in_later_products_stop_all_writes(self):
        self.add_release(APP)
        self.rows["BigSister"] = [release("v0.0.1", [])]
        self.rows["Laconic"] = []
        self.rows["HadesHelm"][0]["immutable"] = False
        self.rows["PlutarchPages"][0]["assets"].pop()
        self.rows["reformed-agent"][0]["assets"][0]["digest"] = None
        with patch.object(tap, "download"), self.assertRaises(SystemExit) as error:
            tap.main()
        for reason in ("downgrade", "no stable", "mutable", "missing architecture", "incomplete"):
            self.assertIn(reason, str(error.exception))
        self.assertFalse(Path("out").exists())
        self.assertEqual(Path("Formula/apollinaire.rb").read_text(encoding="utf-8"),
                         self.base["Formula/apollinaire.rb"])

    def test_rejects_drift_and_new_architectures(self):
        data = self.rows["ApollinaireASCII"][0]["assets"]
        data[0]["digest"] = "sha256:" + DIGEST
        self.rows["BigSister"][0]["assets"][-1]["digest"] = "sha256:" + DIGEST
        self.rows["PlutarchPages"][0]["assets"].append(asset("pdfcraft-cli-windows-x64.zip"))
        with self.assertRaises(SystemExit) as error:
            tap.main()
        for reason in ("Homebrew URL", "Scoop manifest", "unrecognised Windows"):
            self.assertIn(reason, str(error.exception))

    def test_bad_sources_fail_closed(self):
        for value in ('  version "1.2.3-rc"', '  version "1.2.3"\n  version "4.5.6"'):
            with self.assertRaisesRegex(ValueError, "one stable"):
                tap.version(value)
        with patch.object(Path, "is_symlink", return_value=True), self.assertRaisesRegex(ValueError, "symlinks"):
            tap.main()
        Path("bucket/extra.json").touch()
        with self.assertRaisesRegex(ValueError, "inventory"):
            tap.main()

    def test_bad_readme_or_attestation_stops_the_bump(self):
        self.add_release("pdfcraft-cli")
        with (patch.object(tap, "download", side_effect=subprocess.CalledProcessError(1, "gh")),
              self.assertRaises(subprocess.CalledProcessError)):
            tap.main()
        Path("README.md").write_text("", encoding="utf-8")
        with patch.object(tap, "download"), self.assertRaisesRegex(SystemExit, "one README"):
            tap.main()
        self.assertFalse(Path("out").exists())

    def test_windows_only_runs_supported_builds(self):
        with patch.object(tap, "check_windows") as run, patch.object(tap, "download") as download:
            with patch("sys.argv", ["releases.py", "--windows", "32bit", "arm64"]):
                tap.main()
            self.assertEqual(run.call_count, 5)
            self.assertEqual(download.call_count, 5)
            self.assertEqual(run.call_args.args[2], "reformed.exe")
            self.assertEqual(run.call_args.args[-1], "arm64")


def pe(machine):
    image = bytearray(70)
    image[0:2] = b"MZ"
    image[60:64] = (64).to_bytes(4, "little")
    image[64:68] = b"PE\x00\x00"
    image[68:70] = machine.to_bytes(2, "little")
    return image


class ArchiveTest(unittest.TestCase):
    def test_published_sums_and_exact_attestation(self):
        with tempfile.TemporaryDirectory() as tmp, patch.object(tap, "command") as gh:
            folder = Path(tmp)
            archive = folder / "cli.zip"
            archive.write_bytes(b"data")
            sha = hashlib.sha256(b"data").hexdigest()
            row = release("v1.0.0", [])
            with self.assertRaisesRegex(ValueError, "no checksum"):
                tap.download("org/name", row, "https://example.org/cli.zip", sha, folder)
            for repo, sums, value, signer in [
                ("yungSNAT/HadesHelm", "SHA256SUMS", sha + "  cli.zip", "ryanduguid/release-policy"),
                ("org/name", "cli.zip.sha256", sha, "org/name"),
            ]:
                row["assets"] = [asset(sums)]
                (folder / sums).write_text(value, encoding="utf-8")
                self.assertEqual(tap.download(repo, row, "https://example.org/cli.zip", sha, folder), archive)
                gh.assert_called_with("gh", "attestation", "verify", str(archive), "--repo", repo,
                                      "--signer-repo", signer, "--source-ref", "refs/tags/v1.0.0")
            archive.write_bytes(b"wrong")
            with self.assertRaisesRegex(ValueError, "checksum mismatch"):
                tap.download("org/name", row, "https://example.org/cli.zip", sha, folder)
            archive.unlink()
            with self.assertRaises(FileNotFoundError):
                tap.download("org/name", row, "https://example.org/cli.zip", sha, folder)
            self.assertEqual(gh.call_args.args[:3], ("gh", "release", "download"))

    def test_windows_architecture_checked_before_execution(self):
        with tempfile.TemporaryDirectory() as tmp, patch.dict(os.environ, SystemRoot="test"):
            archive = Path(tmp, "release.zip")
            with patch("subprocess.run") as run:
                for data in (b"", bytes(80), pe(0xAA64), pe(0x8664)[:64]):
                    with ZipFile(archive, "w") as z:
                        z.writestr("tool.exe", data)
                    with self.assertRaisesRegex(ValueError, "expected 64bit"):
                        tap.check_windows(archive, {}, "tool.exe", "1.0.0", "64bit")
                run.assert_not_called()

    def test_version_requires_a_complete_match_and_clean_environment(self):
        with (tempfile.TemporaryDirectory() as tmp,
              patch.dict(os.environ, SystemRoot="test", GH_TOKEN="test-only", clear=True)):
            archive = Path(tmp, "release.zip")
            with ZipFile(archive, "w") as z:
                z.writestr("package/tool.exe", pe(0x8664))
            with patch("subprocess.run") as run, redirect_stdout(io.StringIO()):
                run.return_value.stdout = "tool 1.2.30\n"
                with self.assertRaisesRegex(ValueError, "did not report"):
                    tap.check_windows(archive, {"extract_dir": "package"}, "tool.exe", "1.2.3", "64bit")
                tap.check_windows(archive, {"extract_dir": "package"}, "tool.exe", "1.2.30", "64bit")
                options = run.call_args.kwargs
                self.assertFalse(options["shell"])
                self.assertEqual(options["timeout"], 30)
                self.assertEqual(options["cwd"], Path(tmp))
                expected = dict.fromkeys(("HOME", "USERPROFILE", "APPDATA", "LOCALAPPDATA", "TEMP", "TMP"), tmp)
                self.assertEqual(options["env"], {**expected, "SystemRoot": "test"})

    def test_checks_both_sides_of_a_tool_symlink(self):
        inside = Path.cwd() / "gh.exe"
        outside = ROOT.parent / "bin" / "gh.exe"
        with patch("subprocess.run") as run, patch("shutil.which") as which:
            for path, target in ((inside, outside), (outside, inside), (outside, outside.with_suffix(".cmd"))):
                which.return_value = str(path)
                with (self.subTest(path=path, target=target), patch.object(Path, "resolve", return_value=target),
                      self.assertRaisesRegex(ValueError, "trusted")):
                    tap.command("gh", "api")
            run.assert_not_called()

    def test_rejects_tools_from_the_checkout_or_batch_files(self):
        with patch("subprocess.run") as run, patch("shutil.which") as which:
            for tool in (None, "gh", str(Path.cwd() / "gh.exe"), str(ROOT.parent / "gh.cmd")):
                which.return_value = tool
                with self.subTest(path=tool), self.assertRaisesRegex(ValueError, "trusted"):
                    tap.command("gh", "api")
            with self.assertRaisesRegex(ValueError, "tool"):
                tap.command("other", "api")
            run.assert_not_called()

    def test_cli_reports_missing_files_without_contacting_github(self):
        gh = str(ROOT.parent / "bin" / "gh.exe")
        with patch("subprocess.run") as run, patch("shutil.which", return_value=gh):
            run.return_value.stdout = "output"
            self.assertEqual(tap.command("gh", "api"), "output")
            run.assert_called_once_with([gh, "api"], check=True, capture_output=True,
                                        encoding="utf-8", shell=False, timeout=180)
        with (tempfile.TemporaryDirectory() as tmp, chdir(tmp), patch("sys.argv", ["releases.py"]),
              self.assertRaisesRegex(ValueError, "inventory")):
            runpy.run_path(str(ROOT / "tools/releases.py"), run_name="__main__")
