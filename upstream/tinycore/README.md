# Tiny Core upstream source

LawreayOS uses the unmodified official TinyCorePure64 16.2 image as its current evaluation baseline.

## Pinned image

- File: `TinyCorePure64-16.2.iso`
- Architecture: x86_64
- Official image: https://distro.ibiblio.org/tinycorelinux/16.x/x86_64/release/TinyCorePure64-16.2.iso
- Published checksum file: https://distro.ibiblio.org/tinycorelinux/16.x/x86_64/release/TinyCorePure64-16.2.iso.md5.txt
- Release announcement: https://forum.tinycorelinux.net/index.php?topic=27807.0

The release announcement identifies 16.2 and its x86_64 release directory. The currently evaluated VM reports kernel `6.12.11-tinycore64`; verify this against the booted image before treating it as a build invariant.

## Handling rules

1. Download upstream artifacts during a build or evaluation; do not commit the ISO or extracted upstream root filesystem.
2. Verify the downloaded image against the checksum published alongside that exact image. MD5 detects accidental corruption but is not a modern authenticity guarantee.
3. Keep a record of the source URL, retrieval date, checksum, architecture and tested image.
4. Keep LawreayOS configuration, extension selection and patches separate from upstream files.
5. Preserve upstream copyright and licence notices in any source file that is intentionally modified or redistributed.
6. Do not copy the complete upstream source tree into this repository. Use upstream releases and source repositories as the source of truth.
7. Do not silently move to a newer Tiny Core release. Review kernel, extension repository, package ABI and VM boot behaviour first.

## Official technical references

- Release announcement: https://forum.tinycorelinux.net/index.php?topic=27807.0
- Remastering: https://wiki.tinycorelinux.net/doku.php?id=wiki:remastering
- Application extensions: https://wiki.tinycorelinux.net/doku.php?id=wiki:installing_applications
- Concepts and persistence modes: https://distro.ibiblio.org/tinycorelinux/concepts.html

This directory records upstream provenance. It is not a vendored copy of Tiny Core.