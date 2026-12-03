[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · 🇩🇪 **Deutsch**

# DISPENSA-REALE — Kochen mit dem, was da ist

`★ Neue Generation, zu prüfen.`

Schlägt Rezepte aus deinem echten Vorrat vor, sortiert nach Abdeckung (alles da → eins fehlt). Kein aufgezwungener Plan. Offline, keine Konten.

![demo](docs/demo-de.gif)

![screenshot](docs/screenshot-de.png)

## Wie es funktioniert

Probiere es:

```
dispensa suggest
dispensa add guanciale
dispensa pantry
```

## Die Versionen

- **PC** (`pc/`): echte Python-Engine + CLI, getestet in CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`): native Offline-Hüllen über derselben Logik.

Engines kopiert aus `BODUARELABS-STAR-KIT`: `store`.
Vollständiger Test: `python -m pytest pc/ -q`.

## Schnellstart (PC)

```
dispensa suggest
```

## Ehrliche Grenzen

Vorschläge nur aus deinen lokalen Daten. Kein Netz, keine KI, kein Konto.

## Lizenz

MIT — siehe `LICENSE`.

<p align="center">BoduareLabs ©</p>
