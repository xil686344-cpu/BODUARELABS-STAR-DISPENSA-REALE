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

## License

MIT — see `LICENSE`.

<p align="center">BoduareLabs ©</p>
