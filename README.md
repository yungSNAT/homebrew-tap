# homebrew-tap

[![Homebrew](https://github.com/yungSNAT/homebrew-tap/actions/workflows/homebrew.yml/badge.svg?branch=main)](https://github.com/yungSNAT/homebrew-tap/actions/workflows/homebrew.yml) [![Codecov](https://codecov.io/gh/yungSNAT/homebrew-tap/branch/main/graph/badge.svg)](https://app.codecov.io/gh/yungSNAT/homebrew-tap) [![licence: Apache-2.0](.github/assets/badges/licence.svg)](LICENSE)

Install Apollinaire, BigSister, HadesHelm, Laconic (`laconic-check`), PdfCraft CLI (`pdfcraft-cli`) and Reformed Agent on macOS or Linux with [Homebrew](https://brew.sh/).

## Install

Run the command for the tool you want. Homebrew adds this tap automatically.

On macOS, `laconic-check` requires Apple silicon. Apollinaire, BigSister, HadesHelm, PdfCraft CLI and Reformed Agent also support Intel Macs. On Linux, Apollinaire, BigSister, HadesHelm, PdfCraft CLI and Reformed Agent have x86-64 and Arm64 builds; `laconic-check` has x86-64 builds.

```sh
brew install yungSNAT/tap/apollinaire
brew install yungSNAT/tap/bigsister
brew install yungSNAT/tap/hadeshelm
brew install yungSNAT/tap/laconic-check
brew install yungSNAT/tap/pdfcraft-cli
brew install yungSNAT/tap/reformed-agent
```

## Check an installation

Run `brew test yungSNAT/tap/hadeshelm` to check HadesHelm. Replace `hadeshelm` with `apollinaire`, `bigsister`, `laconic-check`, `pdfcraft-cli` or `reformed-agent` to check another tool.

The [Homebrew workflow](.github/workflows/homebrew.yml) installs and tests all 6 formulae on macOS and Linux, and lints and audits the repository's workflows with `actionlint` and `zizmor`. It checks each supported release archive against its platform and checksum. Codecov measures the Ruby formulae in this tap.

Each day the [bump workflow](.github/workflows/bump-formula.yml) moves every formula that is behind its latest stable release forward in one draft pull request and starts the Homebrew workflow on it.

## Formulae

| Formula | Version | Repository |
| --- | --- | --- |
| `apollinaire` | 0.16.0 | [yungSNAT/ApollinaireASCII](https://github.com/yungSNAT/ApollinaireASCII) |
| `bigsister` | 0.14.0 | [yungSNAT/BigSister](https://github.com/yungSNAT/BigSister) |
| `hadeshelm` | 0.6.3 | [yungSNAT/HadesHelm](https://github.com/yungSNAT/HadesHelm) |
| `laconic-check` | 0.15.2 | [yungSNAT/Laconic](https://github.com/yungSNAT/Laconic) |
| `pdfcraft-cli` | 0.24.6 | [yungSNAT/PlutarchPages](https://github.com/yungSNAT/PlutarchPages) |
| `reformed-agent` | 0.25.10 | [yungSNAT/reformed-agent](https://github.com/yungSNAT/reformed-agent) |
