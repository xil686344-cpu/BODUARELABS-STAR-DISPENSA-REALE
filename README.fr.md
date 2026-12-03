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

## Monterey sur Mac Pro 2013 (Trashcan) : TIPS et SOLUTIONS

Pensé pour ce Mac : **Mac Pro 2013 (MacPro6,1, Trashcan) — Xeon 6 cœurs, 64 Go de RAM, double AMD FirePro D500 — sous macOS Monterey (12.x)**, le dernier macOS officiel pour cette machine. Catalina reste pris en charge : ci-dessous des notes pour Monterey.

- **PC/Mac sur Monterey** : CLI et tests avec Python Intel de python.org (`python -m pytest pc/ -q`) ; `mac/`/`ios/` compilent avec Xcode max 14.2, `android/` avec Android Studio.
- **100 % hors-ligne** : sans compte, sans cloud — idéal pour le Trashcan même sans réseau.
- **WORKAROUND iOS** : signer `ios/` exige Xcode 14.2 (sideload perso) ; sinon utilise `pc/` ou `mac/`.

## Licence

MIT — voir `LICENSE`.

<p align="center">BoduareLabs ©</p>
