# Lumiere Finder Homebrew tap

Install [Lumiere Finder](https://lumierefinder.app/), the dual-panel file manager for macOS, with Homebrew.

Apple silicon Macs:

```
brew install --cask dorneradam/tap/lumiere-finder
```

Intel Macs (universal build, runs on both):

```
brew install --cask dorneradam/tap/lumiere-finder-universal
```

The app is signed with an Apple Developer ID and notarized by Apple. It updates itself, so `brew upgrade` is not needed. This repository only holds the install recipes; the casks are bumped automatically with every release.
