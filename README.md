# Homebrew tap

| App | Install |
| --- | --- |
| [Cross Clipboard](https://crossclipboard.com/), macOS 12 or later: what you copy, on your other devices, end-to-end encrypted | `brew install --cask chungxon/tap/cross-clipboard` |
| [MemStats](https://memstats.chungxon.dev/), macOS 14 or later: menu bar RAM monitor, by user, app and process | `brew install --cask chungxon/tap/memstats` |

The commands below use `<app>` for `cross-clipboard` or `memstats`.

Update with `brew upgrade --cask <app>`. The app quits during the update: open it again after.

Remove it with `brew uninstall --cask <app>`. Add `--zap` to delete its data on this Mac too (Cross Clipboard's history, MemStats's settings).

Already installed from the zip? Quit the app, then add `--adopt` to the install command if it is the latest version, or `--force` to replace an older one. Your data stays.

Problems with an app: [Cross Clipboard](https://github.com/chungxon/cross-clipboard-release/issues), [MemStats](https://github.com/sown-oss/MemStats/issues).
