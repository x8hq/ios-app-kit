# ios-app-kit

Shared theme, UI parts, fonts and build script for the x8hq iOS apps.

Used by [ios-gocryptfs-vault](https://github.com/x8hq/ios-gocryptfs-vault) and
[ios-live-photo-maker](https://github.com/x8hq/ios-live-photo-maker), as the git submodule `Kit`.

## Files

| Path | What it is |
|---|---|
| `Sources/` | colours, fonts, spinner and the shared UI parts (buttons, fields, rows, messages); compiled into each app |
| `Fonts/` | Space Mono and Font Awesome, with their license |
| `build.sh` | builds an unsigned `.ipa` without an Xcode project |
| `scripts/` | selects the newest Xcode on GitHub, deletes old `.ipa` files |
| `.github/workflows/build.yml` | the build workflow the apps call |

## Use in an app

The app needs `Sources/`, `Assets.xcassets/` and an `Info.plist` with the three fonts under `UIAppFonts`.

```
git submodule add https://github.com/x8hq/ios-app-kit Kit
sh Kit/build.sh
```

The app's `.github/workflows/build.yml` calls the workflow of this repo at the same commit as the submodule.

To take a newer kit into an app, move the submodule, then put the printed commit after the `@` in `build.yml`:

```
git submodule update --remote Kit
git -C Kit rev-parse HEAD
```

## License

MIT, see [LICENSE](LICENSE). The fonts keep their own license (SIL OFL 1.1, see [Fonts/OFL.txt](Fonts/OFL.txt)).
