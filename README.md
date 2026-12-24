# Lumiere Finder Homebrew tap

Install [Lumiere Finder](https://lumierefinder.app/), the dual-panel file manager for macOS, with Homebrew.

Add the tap once (newer Homebrew asks you to trust taps outside the official ones):

```
brew tap dorneradam/tap
brew trust dorneradam/tap
```

Apple silicon Macs:

```
brew install --cask lumiere-finder
```

Intel Macs (universal build, runs on both):

```
brew install --cask lumiere-finder-universal
```

The app is signed with an Apple Developer ID and notarized by Apple. It updates itself, so `brew upgrade` is not needed. This repository only holds the install recipes; the casks are bumped automatically with every release. The download is the signed disk image from [Lumiere Finder releases](https://github.com/dorneradam/lumiere-finder-releases/releases).
