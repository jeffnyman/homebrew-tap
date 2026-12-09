# Homebrew Tap

Formulas for [Homebrew](https://brew.sh), on macOS and Linux.

## Hexicon

[Hexicon](https://github.com/jeffnyman/hexicon) is a system for writing interactive fiction. This formula installs the `hexicon` program: it builds a game, plays it in a terminal, tests it, and writes its reference, and it is what the VS Code extension uses.

```
brew install jeffnyman/tap/hexicon
```

Homebrew builds it on your machine the first time, which takes a few minutes. After that, `brew upgrade` brings it up to date with each release.

The formula gives you the `hexicon` program only. To play games in a window, with their pictures, sounds, and styled text, install the player too, from [Hexicon's releases](https://github.com/jeffnyman/hexicon/releases/latest). On a Mac, that is `Hexicon.app`, from the disk image. It has its own copy of `hexicon` inside it, but the one Homebrew installs is the one your terminal and VS Code use.

To remove it:

```
brew uninstall hexicon
brew untap jeffnyman/tap
```
