# LawreayOS overlay

The overlay is an additive gzip-compressed newc CPIO initramfs. During ISO
creation, the build script decompresses both the Tiny Core `corepure64.gz`
archive and this overlay, concatenates their CPIO payloads, and recompresses
them as one gzip stream. The merged archive replaces `/boot/corepure64.gz`
inside the output ISO. The upstream source ISO and source core archive remain
unchanged.

A single initramfs path is deliberate: it preserves Tiny Core's original GRUB
and Syslinux boot configuration and avoids relying on bootloader-specific
multi-initrd syntax.

## Contents

- `/etc/lawreayos-release`: product identity and exact base release metadata.
- `/usr/local/bin/lawreayos-version`: prints the LawreayOS and base versions.
- `/opt/bootlocal.sh`: preserves the base archive's bootlocal hook when one
  exists, then adds a small startup marker and writes
  `/tmp/lawreayos-startup.log`.

The startup hook is additive to the file found in the upstream core archive.
A user's restored `mydata.tgz` may contain their own `/opt/bootlocal.sh`;
Tiny Core restores user data before running `/opt/bootsync.sh`, so such a
backup can replace the overlay hook. Merge the LawreayOS marker into a custom
bootlocal script when retaining custom startup commands.

## Build

```sh
bash scripts/build-lawreayos-overlay.sh .build/upstream/tinycore/16.2/iso-root/boot/corepure64.gz
```

The ISO build script locates the actual core archive, validates both CPIO
archives, merges their payloads into a single gzip stream, and replaces only
the core archive in the remastered ISO using xorriso's El Torito replay mode.
The bootloader configuration remains unchanged.

Generated archives and ISO images remain in ignored `.build/` and `dist/`
directories.
