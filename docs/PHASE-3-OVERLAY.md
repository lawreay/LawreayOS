# Phase 3: LawreayOS overlay and first customized ISO

**Status:** Implementation committed; automated build and VM validation pending.
**Base:** TinyCorePure64 16.2 x86_64.

## Design

LawreayOS customizations are delivered as a separate gzip-compressed CPIO newc
initramfs. Tiny Core's original ISO, kernel and `corepure64.gz` remain
unchanged. The bootloader loads the overlay after the upstream core archive.
This follows Tiny Core's documented dynamic-root-filesystem remaster method.

## Implemented

1. `scripts/build-lawreayos-overlay.sh` creates the overlay deterministically
   from tracked inputs and the pinned upstream core archive.
2. The overlay adds `/etc/lawreayos-release` and
   `/usr/local/bin/lawreayos-version`.
3. It preserves an upstream `/opt/bootlocal.sh` if present and appends a
   small LawreayOS startup marker.
4. `scripts/build-lawreayos-iso.sh` fetches/verifies the pinned ISO when
   needed, locates the real core archive, updates boot config entries to load
   the extra initramfs, and rebuilds the ISO with xorriso El Torito replay.
5. `.github/workflows/lawreayos-alpha-build.yml` builds and publishes the
   ISO, overlay and SHA-256 manifest as a GitHub Actions artifact.

## Boot and startup behavior

Tiny Core's documented dynamic remaster syntax supports multiple initramfs
images with Syslinux/ISOLINUX using a comma-separated `initrd=` list. The
overlay is listed after the original core image so its files are added on top
of the base filesystem. The script refuses to create an ISO if it cannot find
and update a boot configuration entry referencing `corepure64.gz`.

Tiny Core restores the user's `mydata.tgz` before invoking
`/opt/bootsync.sh`. The overlay preserves the bootlocal file in the upstream
core, but an existing restored user backup can supersede it. This is documented
rather than silently discarding user startup customizations.

## Build locally

Requirements: Bash, Python 3, curl, md5sum, 7z, cpio, gzip, xorriso and
sha256sum.

```sh
sh scripts/fetch-tinycore-base.sh
bash scripts/build-lawreayos-iso.sh
```

Output:
- `dist/LawreayOS-0.1.0-dev-x86_64.iso`
- `.build/lawreayos-overlay/lawreay-overlay.gz`

## Validation boundary

The CI workflow checks shell syntax, downloads and verifies the upstream ISO,
checks the overlay CPIO archive, builds the ISO, confirms the overlay exists
inside the image and reports El Torito boot metadata. A successful CI build
does not prove the image boots in VirtualBox or on physical hardware. Those
remain required manual tests before calling this an Alpha release.
