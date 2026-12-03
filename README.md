🇬🇧 **English** · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# DISPENSA-REALE — cook from what you already have

`★ New generation, to be reviewed.`

Suggests recipes from your real pantry, sorted by coverage
(all ingredients → just one missing). No meal plan forced on you.
Offline for PC, Mac, iOS and Android. No accounts, no cloud.

![demo](docs/demo-en.gif)

![screenshot](docs/screenshot-en.png)

## How it works

Try it:

```
dispensa suggest
dispensa add guanciale
dispensa pantry
```

## The builds

- **PC** (`pc/`): real Python engine + CLI, tested in CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`): native offline shells over the same logic.

Engines vendored from `BODUARELABS-STAR-KIT`: `store`.
Full test: `python -m pytest pc/ -q`.

## PC quickstart

```
dispensa suggest
```

## Honest limits

Suggestions come only from your local data. No network, no AI, no account.

## Monterey on Mac Pro 2013 (Trashcan): TIPS and WORKAROUNDS

Written for this Mac: **Mac Pro 2013 (MacPro6,1, Trashcan) — 6-core Xeon, 64 GB RAM, dual AMD FirePro D500 — running macOS Monterey (12.x)**, the last official macOS for this machine. Catalina is still supported: below are extra notes for Monterey.

- **PC/Mac on Monterey**: CLI and tests with python.org Intel Python (`python -m pytest pc/ -q`); `mac/`/`ios/` shells build with Xcode max 14.2, `android/` with Android Studio.
- **Fully offline**: no account, no cloud — ideal for the Trashcan even with no network.
- **WORKAROUND iOS**: signing `ios/` needs Xcode 14.2 (personal sideload); otherwise use `pc/` or `mac/`.

## License

MIT — see `LICENSE`.

<p align="center">BoduareLabs ©</p>
