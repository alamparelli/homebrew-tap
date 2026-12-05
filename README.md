# Homebrew tap for Alfos

[Alfos](https://github.com/alamparelli/alfos) runs scheduled AI agent jobs on your Mac apps, with approval required for irreversible actions.

## Install

```
brew install --cask alamparelli/tap/alfos
```

The app updates itself through Sparkle, so you do not need `brew upgrade` for it.

## Uninstall

To remove Alfos completely, first run `alfos uninstall` (removes its LaunchAgents and the MCP wiring it added to your agent clients), then `brew uninstall --cask alfos`. `brew uninstall --zap --cask alfos` also deletes `~/alfos` and the app's caches and preferences.
