# Homebrew tap for Trek

[Trek](https://trekdesktop.com) runs and watches your coding agents side by side. This tap installs
the macOS app (Apple silicon and Intel, macOS 13 Ventura or later).

```sh
brew install --cask dokyit/trek/trek
```

Naming the cask in full (`dokyit/trek/trek`) taps this repository and trusts that one cask. To
trust the whole tap instead: `brew tap dokyit/trek && brew trust dokyit/trek`, then
`brew install --cask trek`.

## First launch

Trek is code-signed but not yet notarized by Apple, so macOS blocks the first launch of a copy
Homebrew downloaded. Either open Trek once and choose **System Settings › Privacy & Security ›
Open Anyway**, or clear the quarantine flag before opening it:

```sh
xattr -dr com.apple.quarantine /Applications/Trek.app
```

## Updates

Trek updates itself. `brew upgrade --cask --greedy trek` updates it through Homebrew too. The cask
is bumped automatically by Trek's release workflow
([`release.yml`](https://github.com/dokyit/Trek/blob/main/.github/workflows/release.yml)) each
time a stable release is published.

## Uninstall

```sh
brew uninstall --cask trek          # the app
brew uninstall --cask --zap trek    # the app and Trek's settings, history and caches
```

## Other ways to install

`curl -fsSL https://trekdesktop.com/install.sh | sh` on macOS and Linux,
`irm https://trekdesktop.com/install.ps1 | iex` or `winget install dokyit.Trek` on Windows, and the
downloads on [GitHub Releases](https://github.com/dokyit/Trek/releases/latest). See
[docs/INSTALL.md](https://github.com/dokyit/Trek/blob/main/docs/INSTALL.md).

## License

Apache-2.0, like Trek. Issues with the app go to [dokyit/Trek](https://github.com/dokyit/Trek/issues).
