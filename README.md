# homebrew-tap

[![Homebrew](https://github.com/yungSNAT/homebrew-tap/actions/workflows/homebrew.yml/badge.svg?branch=main)](https://github.com/yungSNAT/homebrew-tap/actions/workflows/homebrew.yml) [![Codecov](https://codecov.io/gh/yungSNAT/homebrew-tap/branch/main/graph/badge.svg)](https://app.codecov.io/gh/yungSNAT/homebrew-tap) [![licence: Apache-2.0](.github/assets/badges/licence.svg)](LICENSE)

Install Apollinaire, BigSister, HadesHelm, Laconic (`laconic-check`), PdfCraft CLI (`pdfcraft-cli`) and Reformed Agent on macOS or Linux with [Homebrew](https://brew.sh/). On [Windows](#install-on-windows), use Scoop to install any of these tools except PdfCraft CLI.

## Install on macOS or Linux

Run the command for the tool you want. Homebrew adds this tap automatically.

On macOS, `laconic-check` requires Apple silicon. Apollinaire, BigSister, HadesHelm, PdfCraft CLI and Reformed Agent also support Intel Macs. On Linux, Apollinaire, BigSister, HadesHelm, PdfCraft CLI and Reformed Agent have x86-64 and Arm64 builds. The `laconic-check` package supports x86-64.

```sh
brew install yungSNAT/tap/apollinaire
brew install yungSNAT/tap/bigsister
brew install yungSNAT/tap/hadeshelm
brew install yungSNAT/tap/laconic-check
brew install yungSNAT/tap/pdfcraft-cli
brew install yungSNAT/tap/reformed-agent
```

## Install on Windows

With [Scoop](https://scoop.sh/) and Git installed, add the bucket once in PowerShell. This example installs HadesHelm and checks its version.

```powershell
scoop bucket add yungsnat https://github.com/yungSNAT/homebrew-tap.git
scoop install yungsnat/hadeshelm
hadeshelm --version
```

Replace `hadeshelm` in the install command with any of the other packages below.

| Package | Windows builds | Command |
| --- | --- | --- |
| apollinaire | x64, Arm64 | `apollinaire` |
| bigsister | x64, Arm64 | `bigsister` |
| hadeshelm | x64, Arm64 | `hadeshelm` |
| laconic-check | x64 | `laconic-check` |
| reformed-agent | x64, Arm64, x86 | `reformed` |

PdfCraft CLI has no Windows archive. The Windows ZIP files contain the desktop app.

## Check a Homebrew installation

Run `brew test yungSNAT/tap/hadeshelm` to check HadesHelm. Replace `hadeshelm` with `apollinaire`, `bigsister`, `laconic-check`, `pdfcraft-cli` or `reformed-agent` to check another tool.

## Verify releases

Run `python tools/releases.py` from the repository root with Python 3.11 or later and an authenticated [GitHub CLI](https://cli.github.com/). It compares the formulae and Scoop manifests with immutable stable releases without changing files. It reports newer versions, missing builds and checksum mismatches.

The [Homebrew workflow](.github/workflows/homebrew.yml) installs and tests all 6 formulae on macOS and Linux. On Windows it verifies the archives and runs the packaged commands without installing them. Codecov measures the formulae and the release checks.

The [daily update](.github/workflows/bump-formula.yml) verifies each new archive against the published checksum, release digest and build attestation before proposing one draft pull request for both package managers.

## Formulae

| Formula | Version | Repository |
| --- | --- | --- |
| `apollinaire` | 0.17.0 | [yungSNAT/ApollinaireASCII](https://github.com/yungSNAT/ApollinaireASCII) |
| `bigsister` | 0.14.0 | [yungSNAT/BigSister](https://github.com/yungSNAT/BigSister) |
| `hadeshelm` | 0.6.3 | [yungSNAT/HadesHelm](https://github.com/yungSNAT/HadesHelm) |
| `laconic-check` | 0.15.2 | [yungSNAT/Laconic](https://github.com/yungSNAT/Laconic) |
| `pdfcraft-cli` | 0.24.6 | [yungSNAT/PlutarchPages](https://github.com/yungSNAT/PlutarchPages) |
| `reformed-agent` | 0.25.10 | [yungSNAT/reformed-agent](https://github.com/yungSNAT/reformed-agent) |
