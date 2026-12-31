# Phase 3: LawreayOS overlay and first customized ISO

**Status:** Bootability of the current remastered image is under investigation. Earlier branded builds were confirmed by the owner, but the latest build produced a GRUB/initramfs failure and must not be treated as validated.
**Base:** TinyCorePure64 16.2 x86_64.

## Design

LawreayOS customizations are delivered as an additive gzip-compressed CPIO
newc archive. The build process merges the decompressed CPIO payloads from the
upstream `corepure64.gz` and the LawreayOS overlay into one gzip stream at the
same `/boot/corepure64.gz` path.

Keeping one initramfs path avoids changing GRUB or Syslinux initrd syntax and
avoids a second optical-file lookup during boot. The upstream source ISO and
source core archive remain unchanged.

## Implemented

1. `scripts/build-lawreayos-overlay.sh` creates the overlay from tracked inputs.
2. The overlay provides LawreayOS release identity files and a version command.
3. The overlay installs the approved logo, mark, wallpaper source output and third-party notices.
4. The overlay includes About and desktop setup utilities.
5. `scripts/build-lawreayos-iso.sh` validates both archives, combines their CPIO payloads into one gzip stream, and replaces only `/boot/corepure64.gz` in the remastered ISO.
6. GitHub Actions checks the merged archive, confirms the exact archive is present in the ISO, and verifies that boot configuration files do not reference a second LawreayOS initrd.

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

CI checks archive integrity, the presence of the merged initramfs in the ISO,
LawreayOS identity files, upstream attribution and El Torito metadata. These
checks do not replace a real UEFI and Legacy BIOS VM boot. The latest reported
VM boot failure remains unresolved until a newly generated artifact boots.
