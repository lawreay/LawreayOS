# Tiny Core upstream source snapshot

This directory contains a **vendored subset of upstream Tiny Core Core-scripts** for inspection and controlled modification while developing LawreayOS.

## Upstream provenance

- Upstream repository: https://github.com/tinycorelinux/Core-scripts
- Retrieved ref: `master`
- Retrieval date: 2026-12-30
- License: GNU General Public License version 2; see [LICENSE](LICENSE).
- These files retain their upstream copyright notices.

## Imported files

| Upstream path | Upstream Git blob |
|---|---|
| `etc/init.d/tc-functions` | `dddce2b244748f2117ca4a6e87f6eed12a0ef837` |
| `etc/init.d/tc-config` | `3d00fc71b2716125ed2d30bc6e78775e23e763ce` |
| `usr/bin/tce-load` | `8684c6439cd7957047769337f8e6152d7c1cb6c9` |
| `usr/bin/tce-setup` | `7b25bf5e23e7c57784b3dcbec8af3285d38620d5` |
| `usr/bin/filetool.sh` | `8c5c2967a3cfb8318195543463a5382e52bc8f03` |
| `usr/bin/tce-update` | `cb04f9b3f560d17f1a52bf3c791baf691deed93b` |
| `usr/bin/tce-audit` | `fcb169dfead134ad5cb69d095d1b33a7a798a951` |

## Scope and version warning

This is real upstream source code, not a copy of the complete Tiny Core operating system. It covers important boot configuration, extension loading, extension management, and backup/restore scripts.

**Release alignment is not yet verified.** The source files were retrieved from the upstream `master` ref. Do not treat them as an exact source snapshot for TinyCorePure64 16.2 until they are compared with the files shipped in the pinned 16.2 image and its release source archives.

The Linux kernel, BusyBox, toolchain, FLWM/FLTK desktop components, libraries, and individual extension sources are not included here. They have separate upstream projects and/or source packages and licenses. They must be inventoried and imported separately when needed.

## LawreayOS handling rules

1. Keep upstream files in this directory, separate from LawreayOS-owned code.
2. Do not remove copyright or license notices.
3. Record every modification with a clear change notice and date.
4. Keep a corresponding-source inventory for every redistributed binary component.
5. Before using or modifying these scripts in a remaster, compare them with the pinned Tiny Core 16.2 image and test their behavior in the VM.
