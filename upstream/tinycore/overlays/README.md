# LawreayOS overlay

The overlay is an additive gzip-compressed newc CPIO initramfs. It is loaded
after Tiny Core's original `corepure64.gz` using the Syslinux/ISOLINUX
comma-separated initrd list supported by Tiny Core's dynamic-root-filesystem
remaster method.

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

The ISO build script locates the actual core archive rather than assuming its
path, updates Syslinux/ISOLINUX configuration entries that reference it, and
uses xorriso's El Torito replay mode to preserve the original boot setup.

The upstream ISO and `corepure64.gz` are never modified. Generated archives
and ISO images remain in ignored `.build/` and `dist/` directories.
