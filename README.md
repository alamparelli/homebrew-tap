# Homebrew tap for Alfos

[Alfos](https://github.com/alamparelli/alfos) runs scheduled AI agent jobs on your Mac apps, with approval required for irreversible actions.

## Install

```
brew install --cask alamparelli/tap/alfos
```

The app updates itself through Sparkle, so you do not need `brew upgrade` for it.

## Uninstall

`brew uninstall --cask alfos` runs `alfos uninstall` first, which removes its LaunchAgents and MCP wiring. Adding `--zap` also deletes `~/alfos`.
