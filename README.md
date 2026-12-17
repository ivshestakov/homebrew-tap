# homebrew-tap

Personal [Homebrew](https://brew.sh) tap for [panic-kit](https://panic-kit.com) apps.

```sh
brew tap ivshestakov/tap
brew install --cask skald
brew install --cask vaqlo
brew install --cask memka
```

| Cask | App |
| --- | --- |
| [`skald`](Casks/skald.rb) | [Skald](https://panic-kit.com/skald/) — menu-bar pop-up translator with a tone slider |
| [`vaqlo`](Casks/vaqlo.rb) | [Vaqlo](https://panic-kit.com/vaqlo/) — local meeting recorder with on-device transcription |
| [`memka`](Casks/memka.rb) | [Memka](https://panic-kit.com/memka/) — menu-bar notes on who needs to hear what, sorted by person |

All apps are signed with an Apple Developer ID and notarized. Skald and Vaqlo
update themselves via Sparkle (`auto_updates true`), so their cask version only
matters at install time. Memka updates with `brew upgrade --cask memka`.
