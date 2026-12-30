# LawreayOS visual identity

## Approved direction

- **Tagline:** Less weight. More possibility.
- **Primary mark:** Geometric L / forward-path symbol.
- **Primary palette:** Charcoal `#171717`, orange `#F47721`, warm white `#F7F4ED`.
- **Identity style:** restrained, practical, lightweight, open and independent.

## Assets

- `lawreayos-logo.svg`: horizontal logo lockup with tagline.
- `lawreayos-mark.svg`: square symbol for application icons and compact placements.

## Runtime installation

The ISO overlay installs both SVG assets at:

`/usr/local/share/lawreayos/branding/`

This phase makes the approved identity available inside the system and includes the tagline in `lawreayos-version`. It does not yet change the desktop wallpaper, bootloader artwork, or window-manager theme. Those should be implemented only after the ISO passes its first VirtualBox boot test, so branding work does not obscure boot regressions.

## Usage

- Use the full lockup on website, documentation and promotional material.
- Use the square mark for application icons and compact system surfaces.
- Keep clear space around the mark; do not stretch, rotate or add effects.
- On dark backgrounds, use a light/white wordmark variant in a future asset update. Do not approximate it with CSS filters in production.
