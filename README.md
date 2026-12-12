# homebrew-tap

Install Alcuin, BigSister and HadesHelm on macOS or Linux with [Homebrew](https://brew.sh/).

## Install

Run the command for the tool you want. Homebrew adds this tap automatically.

```sh
brew install yungSNAT/tap/bigsister
brew install yungSNAT/tap/hadeshelm
brew install yungSNAT/tap/alcuin
```

## Check an installation

Run `brew test yungSNAT/tap/hadeshelm` to check HadesHelm. Replace `hadeshelm` with `bigsister` or `alcuin` to check another tool.

The [Homebrew workflow](.github/workflows/homebrew.yml) installs and tests all 3 formulae from the checkout on macOS and Linux.

## Formulae

| Formula | Version | Repository |
| --- | --- | --- |
| `alcuin` | 0.3.1 | [yungSNAT/Alcuin](https://github.com/yungSNAT/Alcuin) |
| `bigsister` | 0.6.1 | [yungSNAT/BigSister](https://github.com/yungSNAT/BigSister) |
| `hadeshelm` | 0.2.0 | [yungSNAT/HadesHelm](https://github.com/yungSNAT/HadesHelm) |
