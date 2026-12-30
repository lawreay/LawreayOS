# Phase 3: LawreayOS overlay and first customized ISO

**Status:** First branded image has booted in the owner's VirtualBox VM. Persistence, networking and applications have also been confirmed by the owner.
**Base:** TinyCorePure64 16.2 x86_64.

## Design

LawreayOS customizations are delivered as a separate gzip-compressed CPIO newc
initramfs. Tiny Core's original ISO, kernel and `corepure64.gz` remain
unchanged. The bootloader loads the overlay after the upstream core archive.

## Implemented

1. `scripts/build-lawreayos-overlay.sh` creates the overlay from tracked inputs.
2. The overlay provides LawreayOS release identity files and a version command.
3. The overlay installs the approved logo, mark, wallpaper source output and third-party notices.
4. The overlay includes About and desktop setup utilities.
5. `scripts/build-lawreayos-iso.sh` rebuilds the pinned image and updates both bootloader configurations.
6. GitHub Actions builds the ISO and publishes a checksum manifest.

## Desktop identity

The default desktop wallpaper uses the approved charcoal and orange palette.
The `lawreayos-desktop-setup` command applies it to the current user's FLWM
session, adds LawreayOS entries to the desktop menu and saves the configuration
using Tiny Core's standard backup mechanism. It preserves the previous
`.setbackground` command as a backup.

The desktop remains intentionally lightweight. FLWM is retained rather than
adding XFCE or another desktop environment before its resource cost and benefit
have been measured.

## Build

Requirements: Bash, Python 3, curl, md5sum, 7z, cpio, gzip, xorriso, rsvg-convert
and sha256sum.

```sh
sh scripts/fetch-tinycore-base.sh
bash scripts/build-lawreayos-iso.sh
```

## Validation boundary

CI verifies shell syntax, the generated PNG, LawreayOS identity files, upstream
attribution, the overlay archive, the ISO and boot metadata. The owner has
confirmed that an earlier branded ISO boots and that persistence, networking
and applications work. The new desktop wallpaper and menu changes still require
a fresh VM test before being called visually validated.
