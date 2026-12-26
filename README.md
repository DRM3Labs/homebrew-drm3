# homebrew-drm3

Homebrew tap for installing [Pistachio](https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client) (MIT open source) on macOS and Linux.

## Install

### Desktop App (macOS)

```bash
brew tap drm3labs/drm3
brew install --cask pistachio-desktop
```

Installs **Pistachio.app** in `/Applications`.

### CLI (macOS + Linux)

```bash
brew tap drm3labs/drm3
brew install pistachio
```

Installs the standalone `pistachio` CLI binary in your `PATH`. Both can be installed side by side and share `~/.pistachio/config.toml`.

## Contents

| Type | Name | Description |
|------|------|-------------|
| Cask | `pistachio-desktop` | Desktop app (`Pistachio.app`, macOS arm64 & x86_64) |
| Formula | `pistachio` | Standalone CLI binary (macOS & Linux, arm64 & x86_64) |

## Source & Direct Downloads

Source code, Windows builds, SHA-256 checksums, and release notes are published at [DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client](https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/releases).
