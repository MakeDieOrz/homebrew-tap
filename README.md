# MakeDieOrz Homebrew Tap

Official Homebrew tap for [MacOver](https://github.com/MakeDieOrz/MacOver).

## Requirements

- Apple Silicon Mac (M1 or newer)
- macOS 26.0 Tahoe or newer

## Install / 安装

```sh
brew tap MakeDieOrz/tap
brew trust --cask MakeDieOrz/tap/macover   # Required on Homebrew 7+
brew install --cask MakeDieOrz/tap/macover
```

Installing via Homebrew automatically links `macover` CLI (`macover-cli`) onto your `PATH`.

## Upgrade / 更新

```sh
brew upgrade --cask MakeDieOrz/tap/macover
```

## Ad-hoc Signing Note / 首次启动说明

MacOver releases are ad-hoc signed rather than Apple notarized. If macOS flags `MacOver.app` on first launch, run:

```sh
xattr -cr /Applications/MacOver.app
```
