# homebrew-tap

[![Codecov](https://codecov.io/gh/yungSNAT/homebrew-tap/branch/main/graph/badge.svg)](https://app.codecov.io/gh/yungSNAT/homebrew-tap)

Install Alcuin, BigSister and HadesHelm on macOS or Linux with [Homebrew](https://brew.sh/).

## Install

Run the command for the tool you want. Homebrew adds this tap automatically.

On macOS, Alcuin requires Apple silicon. BigSister and HadesHelm also support Intel Macs. On Linux, all 3 tools have x86-64 and Arm64 builds. Alcuin requires glibc 2.39 or later on Linux.

```sh
brew install yungSNAT/tap/bigsister
brew install yungSNAT/tap/hadeshelm
brew install yungSNAT/tap/alcuin
```

## Check an installation

Run `brew test yungSNAT/tap/hadeshelm` to check HadesHelm. Replace `hadeshelm` with `bigsister` or `alcuin` to check another tool.

The [Homebrew workflow](.github/workflows/homebrew.yml) installs and tests all 3 formulae on macOS and Linux. It checks each supported release archive against its platform and checksum. Codecov measures the Ruby formulae in this tap.

## Formulae

| Formula | Version | Repository |
| --- | --- | --- |
| `alcuin` | 0.3.1 | [yungSNAT/Alcuin](https://github.com/yungSNAT/Alcuin) |
| `bigsister` | 0.6.1 | [yungSNAT/BigSister](https://github.com/yungSNAT/BigSister) |
| `hadeshelm` | 0.3.0 | [yungSNAT/HadesHelm](https://github.com/yungSNAT/HadesHelm) |
