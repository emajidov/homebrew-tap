# emajidov/homebrew-tap

A Homebrew tap with casks for macOS applications by [@emajidov](https://github.com/emajidov).

## Installation

Add this tap to your Homebrew installation:

```bash
brew tap emajidov/tap
```

Then install any of the available casks below.

## Available Casks

### KeyBridge
Use Windows and Linux Ctrl keyboard shortcuts on your Mac. See [KeyBridge](https://github.com/emajidov/keybridge).

```bash
brew install --cask emajidov/tap/keybridge
```

Update with `brew upgrade --cask keybridge`. Uninstall with `brew uninstall --cask keybridge` (add `--zap` to also remove settings).

The cask is updated automatically when a new KeyBridge release is published.

### QuitOnLastWindow
Quit Mac apps when you close their last window, like on Windows. See [QuitOnLastWindow](https://github.com/emajidov/quitonlastwindow).

```bash
brew install --cask emajidov/tap/quitonlastwindow
```

Update with `brew upgrade --cask quitonlastwindow`. Uninstall with `brew uninstall --cask quitonlastwindow` (add `--zap` to also remove settings).

The cask is updated automatically when a new QuitOnLastWindow release is published.

## About

This tap provides convenient Homebrew installation and automatic updates for my macOS applications. Each app has its own GitHub repository where you can find the source code and report issues.

## Contributing

Each application is maintained in its own repository. Please report issues and submit feature requests to the respective app repositories:
- [KeyBridge](https://github.com/emajidov/keybridge/issues)
- [QuitOnLastWindow](https://github.com/emajidov/quitonlastwindow/issues)
