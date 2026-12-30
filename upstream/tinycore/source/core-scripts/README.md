# Tiny Core upstream source snapshot

This directory contains a vendored subset of upstream Tiny Core Core-scripts for inspection and controlled modification while developing LawreayOS.

## Upstream provenance

- Upstream repository: https://github.com/tinycorelinux/Core-scripts
- Pinned upstream commit: `dd2d15f6d8dc65517ff75fb088df0fd54d926c62`
- Retrieved ref: `master` at the pinned commit above
- Retrieval date: 2026-12-30
- License: GNU General Public License version 2; see [LICENSE](LICENSE).
- Upstream copyright notices are retained in the imported files.

All 17 imported source files were checked against this exact commit. Their Git blob IDs match the corresponding upstream blobs, confirming that the imported files are byte-for-byte copies of that pinned source snapshot.

## Imported source files

### Boot and startup
- `init`
- `etc/init.d/rcS`
- `etc/init.d/tc-config`
- `etc/init.d/dhcp.sh`
- `etc/init.d/rc.shutdown`
- `etc/init.d/tc-restore.sh`
- `etc/init.d/tc-functions`

### Extension and persistence management
- `usr/bin/tce-load`
- `usr/bin/tce-setup`
- `usr/bin/tce-update`
- `usr/bin/tce-audit`
- `usr/bin/tce-remove`
- `usr/bin/tce-run`
- `usr/bin/filetool.sh`
- `usr/bin/backup`

### System utility
- `usr/bin/version`
- `usr/bin/exitcheck.sh`

## Scope and release alignment

This is a useful source subset, **not the complete Tiny Core source tree**. The pinned Git commit is a reproducible snapshot of the upstream Core-scripts repository, but it has not yet been proven to be the exact source revision used to build TinyCorePure64 16.2.

The Linux kernel, BusyBox, toolchain, FLWM/FLTK desktop components, libraries, and individual extension sources are maintained separately and are not included here. They require separate source inventories and license review.

## LawreayOS handling rules

1. Keep upstream files in this directory, separate from LawreayOS-owned code.
2. Do not remove copyright or license notices.
3. Record every modification with a clear change notice and date.
4. Keep corresponding-source records for redistributed binary components.
5. Compare these scripts against the pinned Tiny Core 16.2 image before changing runtime behavior.
6. Do not copy these files into a boot image until dependency and VM tests have been completed.
