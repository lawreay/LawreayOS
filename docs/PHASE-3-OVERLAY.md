# Phase 3: LawreayOS overlay and first customized ISO

**Status:** The owner has confirmed that the single-initramfs build boots, networking works, and persistence works. The first VM test of that build showed that desktop branding was not applied; the X-session startup fix is being validated.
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
3. The overlay installs the approved logo, mark, wallpaper and third-party notices.
4. The overlay includes About and desktop setup utilities.
5. `scripts/build-lawreayos-iso.sh` merges the CPIO payloads and replaces only `/boot/corepure64.gz`.
6. GitHub Actions verifies the merged archive and the files embedded in the ISO.

## Desktop identity

Tiny Core restores the user's persistent backup before starting its boot scripts.
That means a pre-existing `/opt/bootlocal.sh` in `mydata.tgz` can replace an
overlay-provided bootlocal hook. Graphical setup also belongs after X starts,
not in the early boot stage.

The overlay therefore installs
`/home/tc/.X.d/10-lawreayos-desktop`. Tiny Core sources this hook during X
session startup. It runs the LawreayOS desktop setup after the graphical
session is available. The setup uses Tiny Core's `hsetroot -full` wallpaper
renderer, creates FLWM menu links, preserves the previous `.setbackground`
script, and backs up changes only when configuration actually changes.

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

CI verifies shell syntax, the generated wallpaper, desktop-session hook,
identity files, upstream attribution, merged initramfs and ISO metadata.
These checks do not replace a real VirtualBox test. The owner must confirm that
the next ISO applies the wallpaper and desktop menu changes while retaining
bootability, networking and persistence.
