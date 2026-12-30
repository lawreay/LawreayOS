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

This is a useful source subset, **not the complete Tiny Core source tree**. The pinned Git commit is a reproducible source snapshot, but it is not byte-for-byte identical to every corresponding file in TinyCorePure64 16.2.

The actual 16.2 core archive comparison found 15 exact matches, two different files (`etc/init.d/tc-functions` and `usr/bin/tce-update`), and no missing files. The release copies are separately identified by SHA-256 in [the 16.2 release record](../../releases/16.2/README.md). CI preserves the extracted copies and unified diffs as artifacts. Do not replace either source snapshot with the other.

The Linux kernel, BusyBox, toolchain, FLWM/FLTK desktop components, libraries, and individual extension sources are maintained separately and are not included here. They require separate source inventories and license review.

## LawreayOS handling rules

1. Keep upstream Git files in this directory, separate from release-runtime records and LawreayOS-owned code.
2. Do not remove copyright or license notices.
3. Record every modification with a clear change notice and date.
4. Keep corresponding-source records for redistributed binary components.
5. Use the verified 16.2 release runtime as the initial boot baseline; do not patch it without a demonstrated requirement and test.
6. Do not copy these files into a boot image until dependency and VM tests have been completed.
