# LorisLabs Homebrew Tap

Homebrew formulae for LorisLabs tools.

## Installation

```bash
brew tap lorislab/tap https://github.com/lorislab/homebrew-tap
brew install moi-daemon
```

## Available Formulae

| Formula | Description |
|---------|-------------|
| `moi-daemon` | Moi Secure AI Hub — always-on daemon for iMessage transport and proactive AI |

## MoiDaemon

After installation:

```bash
# Start as background service
brew services start moi-daemon

# Or run manually
moi-daemon --help
moi-daemon --tier standard
```

Setup guide: https://lorislab.fr/moi/server
