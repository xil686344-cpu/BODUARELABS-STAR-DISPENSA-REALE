[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · 🇫🇷 **Français** · [🇩🇪 Deutsch](README.de.md)

# DISPENSA-REALE — cuisine avec ce que tu as

`★ Nouvelle génération, à vérifier.`

Suggère des recettes depuis ton vrai garde-manger, triées par couverture (tout → il manque un). Aucun plan imposé. Hors-ligne, sans comptes.

![demo](docs/demo-fr.gif)

![screenshot](docs/screenshot-fr.png)

## Comment ça marche

Essaie :

```
dispensa suggest
dispensa add guanciale
dispensa pantry
```

## Les versions

- **PC** (`pc/`) : vrai moteur Python + CLI, testé en CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`) : coquilles natives hors-ligne sur la même logique.

Moteurs copiés de `BODUARELABS-STAR-KIT` : `store`.
Test complet : `python -m pytest pc/ -q`.

## Démarrage rapide (PC)

```
dispensa suggest
```

## Limites honnêtes

Suggestions uniquement depuis tes données locales. Sans réseau, sans IA, sans compte.

## Licence

MIT — voir `LICENSE`.

<p align="center">BoduareLabs ©</p>
