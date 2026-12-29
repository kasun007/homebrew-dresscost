# Homebrew tap for DressCost

[DressCost](https://github.com/kasun007/DressCost) works out what garments cost to make and sell, and tracks what is sold. For macOS (Apple Silicon and Intel).

```sh
brew tap kasun007/dresscost
brew trust kasun007/dresscost
brew install --cask dresscost
```

Update with `brew upgrade --cask dresscost`. Remove with `brew uninstall --cask dresscost`
(add `--zap` to also delete your DressCost data; make a backup first).

The cask in `Casks/dresscost.rb` is updated by `npm run brew:publish` in the
DressCost repository whenever a new version is released. Don't edit it by hand.
