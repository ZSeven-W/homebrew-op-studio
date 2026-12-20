# OP Studio · Homebrew

The [OP Studio](https://github.com/ZSeven-W/op-studio) project maintains this tap. It provides the macOS app and the standalone `op` command for macOS and Linux.

## Install

```bash
brew tap zseven-w/op-studio
brew trust --tap zseven-w/op-studio
brew install --cask zseven-w/op-studio/op-studio
open -a "OP Studio"
```

Install the command-line tool separately if needed.

```bash
brew install zseven-w/op-studio/op
op --version
```

## Upgrade

```bash
brew update
brew upgrade --cask zseven-w/op-studio/op-studio
brew upgrade zseven-w/op-studio/op
```

## Uninstall

```bash
brew uninstall --cask zseven-w/op-studio/op-studio
brew uninstall zseven-w/op-studio/op
```

The tap follows the licences of its packaged software and repository contents.
