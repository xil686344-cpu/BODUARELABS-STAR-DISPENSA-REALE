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

## Monterey auf Mac Pro 2013 (Trashcan): TIPPS und WORKAROUNDS

Gedacht für diesen Mac: **Mac Pro 2013 (MacPro6,1, Trashcan) — 6-Kern-Xeon, 64 GB RAM, doppelte AMD FirePro D500 — mit macOS Monterey (12.x)**, dem letzten offiziellen macOS für dieses Gerät. Catalina wird weiterhin unterstützt: unten zusätzliche Hinweise für Monterey.

- **PC/Mac auf Monterey**: CLI und Tests mit Intel-Python von python.org (`python -m pytest pc/ -q`); `mac/`/`ios/` bauen mit Xcode max. 14.2, `android/` mit Android Studio.
- **Komplett offline**: kein Konto, keine Cloud — ideal für den Trashcan auch ohne Netz.
- **WORKAROUND iOS**: Signieren von `ios/` braucht Xcode 14.2 (persönlicher Sideload); sonst `pc/` oder `mac/` nutzen.

## Lizenz

MIT — siehe `LICENSE`.

<p align="center">BoduareLabs ©</p>
