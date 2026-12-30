# LawreayOS visual identity

## Approved direction

- **Tagline:** Less weight. More possibility.
- **Primary mark:** Geometric L / forward-path symbol.
- **Primary palette:** Charcoal `#171717`, orange `#F47721`, warm white `#F7F4ED`.
- **Identity style:** restrained, practical, lightweight, open and independent.

## Assets

- `lawreayos-logo.svg`: horizontal logo lockup with tagline.
- `lawreayos-mark.svg`: square symbol for application icons and compact placements.
- `lawreayos-wallpaper.svg`: source artwork for the 1920×1080 desktop wallpaper.

## Runtime installation

The ISO overlay installs the vector assets and third-party notices at:

`/usr/local/share/lawreayos/`

The wallpaper source is rendered during the reproducible build and installed at:

`/opt/backgrounds/lawreayos-wallpaper.png`

Run `lawreayos-desktop-setup` as the normal desktop user to apply the wallpaper and add LawreayOS entries to the FLWM menu. The setup keeps a backup of an existing `.setbackground` file and saves the new setting through Tiny Core's normal backup mechanism.

The desktop continues to use the lightweight upstream FLWM window manager. This phase changes the desktop identity without introducing a heavier desktop environment or background service.

## Upstream attribution

The visible desktop and Linux release identity use LawreayOS branding. The technical foundation and third-party licence obligations remain documented in `THIRD-PARTY-NOTICES.md` and the repository's upstream records.

## Usage

- Use the full lockup on website, documentation and promotional material.
- Use the square mark for application icons and compact system surfaces.
- Keep clear space around the mark; do not stretch, rotate or add effects.
