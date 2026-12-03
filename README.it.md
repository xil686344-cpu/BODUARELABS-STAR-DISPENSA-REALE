[🇬🇧 English](README.md) · 🇮🇹 **Italiano** · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# DISPENSA-REALE — cucina con ciò che hai davvero

`★ Nuova generazione, da ricontrollare.`

Suggerisce ricette dalla tua dispensa reale, ordinate per copertura
(tutti gli ingredienti → ne manca uno solo). Nessun piano alimentare imposto.
Offline per PC, Mac, iOS e Android. Niente account, niente cloud.

![demo](docs/demo-it.gif)

![screenshot](docs/screenshot-it.png)

## Come funziona

Provalo:

```
dispensa suggest
dispensa add guanciale
dispensa pantry
```

## Le versioni

- **PC** (`pc/`): motore Python reale + CLI, testato in CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`): gusci nativi offline sulla stessa logica.

Motori copiati da `BODUARELABS-STAR-KIT`: `store`.
Test completo: `python -m pytest pc/ -q`.

## Avvio rapido (PC)

```
dispensa suggest
```

## Limiti onesti

Suggerimenti solo dai tuoi dati locali. Niente rete, niente IA, niente account.

## Licenza

MIT — vedi `LICENSE`.

<p align="center">BoduareLabs ©</p>
