# Homebrew tap

```bash
brew install --cask rifatwahid/tap/notchamic
```

| App | What it is |
|---|---|
| [Notchamic](https://github.com/rifatwahid/notchamic) | Puts your Mac's notch or Dynamic Island to work: music, AI limits, next meeting, notes, tools and alerts |

Notchamic is not notarized by Apple, so macOS would block its first start. Homebrew compares the download with the checksum in
[Casks/notchamic.rb](Casks/notchamic.rb) and then removes that block, for Notchamic only.

Update with `brew upgrade --cask notchamic`, remove with `brew uninstall --cask notchamic`. Add `--zap` to remove its
settings and notes too.
