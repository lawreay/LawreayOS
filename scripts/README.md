# Build workflow

Build automation is intentionally not implemented yet.

The first build script must be based on an inspected 16.2 ISO layout and a successful manual remaster. Do not guess bootloader paths, archive names, command-line flags or persistence behaviour.

## Intended stages

1. Resolve the pinned upstream image from `upstream/tinycore/version.txt`.
2. Download it to a disposable build directory outside the Git working tree.
3. Verify its published checksum and record provenance.
4. Extract the original ISO without modifying the source artifact.
5. Apply only reviewed LawreayOS configuration and branding.
6. Add only extensions declared in `extensions/manifest.yml`, including verified dependencies.
7. Rebuild the ISO using the documented Tiny Core remaster procedure.
8. Record output checksum, image size, tool versions and manifest revision.
9. Boot-test the result before calling it a LawreayOS prototype.

Build scripts must fail on missing tools, failed downloads, checksum mismatches and incomplete output. They must never overwrite the source ISO or silently fetch an unpinned release.

See the upstream [Tiny Core remastering guide](https://wiki.tinycorelinux.net/doku.php?id=wiki:remastering).