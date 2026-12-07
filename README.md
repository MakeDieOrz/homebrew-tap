# MakeDieOrz Homebrew Tap

Official Homebrew tap for [MacOver](https://github.com/MakeDieOrz/MacOver) and [Sillicon](https://github.com/MakeDieOrz/Sillicon).

## Casks

| Cask | Description | Requirements |
| :--- | :--- | :--- |
| `macover` | Run iOS apps and games on Apple Silicon Macs with dual-engine isolation | Apple Silicon (arm64), macOS 26.0 Tahoe+ |
| `sillicon` | Seamless remote macOS desktop windows with zero-copy GPU streaming | Universal (arm64 + x86_64), macOS 14.0 Sonoma+ |

## Install / 安装

```sh
brew tap MakeDieOrz/tap

# Install MacOver
brew trust --cask MakeDieOrz/tap/macover   # Required on Homebrew 7+
brew install --cask MakeDieOrz/tap/macover

# Install Sillicon
brew trust --cask MakeDieOrz/tap/sillicon  # Required on Homebrew 7+
brew install --cask MakeDieOrz/tap/sillicon
```

## Upgrade / 更新

```sh
brew upgrade --cask MakeDieOrz/tap/macover
brew upgrade --cask MakeDieOrz/tap/sillicon
```

## Ad-hoc Signing Note / 首次启动说明

Releases are ad-hoc signed rather than Apple notarized. If macOS flags an app on first launch, run:

```sh
xattr -cr /Applications/MacOver.app
xattr -cr /Applications/Sillicon.app
```
