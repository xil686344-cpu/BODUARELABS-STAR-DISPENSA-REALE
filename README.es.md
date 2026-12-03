[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · 🇪🇸 **Español** · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# DISPENSA-REALE — cocina con lo que ya tienes

`★ Nueva generación, por revisar.`

Sugiere recetas de tu despensa real, ordenadas por cobertura (todo → falta uno). Ningún plan impuesto. Sin conexión, sin cuentas.

![demo](docs/demo-es.gif)

![screenshot](docs/screenshot-es.png)

## Cómo funciona

Pruébalo:

```
dispensa suggest
dispensa add guanciale
dispensa pantry
```

## Las versiones

- **PC** (`pc/`): motor Python real + CLI, probado en CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`): interfaces nativas sin conexión sobre la misma lógica.

Motores copiados de `BODUARELABS-STAR-KIT`: `store`.
Prueba completa: `python -m pytest pc/ -q`.

## Inicio rápido (PC)

```
dispensa suggest
```

## Límites honestos

Sugerencias solo de tus datos locales. Sin red, sin IA, sin cuenta.

## Licencia

MIT — ver `LICENSE`.

<p align="center">BoduareLabs ©</p>
