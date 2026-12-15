# homebrew-tap

[![Homebrew](https://github.com/yungSNAT/homebrew-tap/actions/workflows/homebrew.yml/badge.svg?branch=main)](https://github.com/yungSNAT/homebrew-tap/actions/workflows/homebrew.yml) [![Codecov](https://codecov.io/gh/yungSNAT/homebrew-tap/branch/main/graph/badge.svg)](https://app.codecov.io/gh/yungSNAT/homebrew-tap) [![licence: Apache-2.0](.github/assets/badges/licence.svg)](LICENSE)

Install Alcuin, BigSister, HadesHelm and Laconic (`laconic-check`) on macOS or Linux with [Homebrew](https://brew.sh/).

## Install

Run the command for the tool you want. Homebrew adds this tap automatically.

On macOS, Alcuin and `laconic-check` require Apple silicon. BigSister and HadesHelm also support Intel Macs. On Linux, Alcuin, BigSister and HadesHelm have x86-64 and Arm64 builds; `laconic-check` has x86-64 builds. Alcuin requires glibc 2.39 or later on Linux.

```sh
brew install yungSNAT/tap/bigsister
brew install yungSNAT/tap/hadeshelm
brew install yungSNAT/tap/alcuin
brew install yungSNAT/tap/laconic-check
```

## Check an installation

Run `brew test yungSNAT/tap/hadeshelm` to check HadesHelm. Replace `hadeshelm` with `bigsister`, `alcuin` or `laconic-check` to check another tool.

The [Homebrew workflow](.github/workflows/homebrew.yml) installs and tests all 4 formulae on macOS and Linux. It checks each supported release archive against its platform and checksum. Codecov measures the Ruby formulae in this tap.

## Formulae

| Formula | Version | Repository |
| --- | --- | --- |
| `alcuin` | 0.3.3 | [yungSNAT/Alcuin](https://github.com/yungSNAT/Alcuin) |
| `bigsister` | 0.6.2 | [yungSNAT/BigSister](https://github.com/yungSNAT/BigSister) |
| `hadeshelm` | 0.3.0 | [yungSNAT/HadesHelm](https://github.com/yungSNAT/HadesHelm) |
| `laconic-check` | 0.11.0 | [yungSNAT/Laconic](https://github.com/yungSNAT/Laconic) |
