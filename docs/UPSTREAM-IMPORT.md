# Tiny Core Upstream Import and Build Workspace

**Status:** Initial import workflow; not yet executed or validated.
**Pinned baseline:** TinyCorePure64 16.2, x86_64.
**Purpose:** Stage the complete official release image for inspection and remastering without polluting the LawreayOS Git history with generated binaries.

## What is upstream and what is ours

LawreayOS uses Tiny Core Linux as its technical foundation. The upstream ISO contains the bootloader assets, kernel, compressed core filesystem, and other release files supplied by Tiny Core. These are third-party materials and remain subject to their original copyright and licence terms.

LawreayOS-owned changes belong in tracked configuration, scripts, patches, branding assets and extension manifests. Do not erase upstream copyright notices, licence files, source references or attribution. A distinct product identity does not require concealing the origin or licensing of its components.

## Why the ISO is not committed to Git

The official image is a generated release artifact, not source code. Committing it would inflate repository history and make routine review and cloning slower. The fetch script downloads the pinned image into the ignored `.build/` workspace, verifies the published MD5 checksum, extracts the complete ISO and records a local SHA-256 digest.

The upstream MD5 check is used only to detect download corruption and match the publisher's release file. It is not a cryptographic authenticity guarantee. A stronger signed verification is required if the upstream project publishes a verifiable signature for this artifact.

## Fetch and inspect

Run from the repository root on a Linux build host with `curl`, `md5sum`, `7z` and `sha256sum` installed:

```sh
sh scripts/fetch-tinycore-base.sh
```

Expected workspace:

```text
.build/upstream/tinycore/16.2/
├── downloads/
│   ├── TinyCorePure64-16.2.iso
│   └── TinyCorePure64-16.2.iso.md5.txt
├── iso-root/          # Complete extracted ISO contents
└── SHA256SUMS
```

The script checks that the extracted image contains `vmlinuz64` and `corepure64.gz`. It does not modify upstream files or create a LawreayOS ISO.

## Next engineering gates

1. Execute the fetch script and retain its checksum output.
2. Inventory the extracted ISO tree, boot configuration, kernel, core archive, included extensions and licence notices.
3. Identify the exact Tiny Core 16.2 x86_64 extension repository and record the kernel/module ABI.
4. Compare the staged files with the already booted VM baseline.
5. Only then create a minimal LawreayOS overlay and a reproducible remaster script.

Do not bulk-copy extension repositories or source archives into the main repository. Select extensions through a reviewed manifest and fetch the exact dependency closure during builds. Keep upstream components intact unless a documented patch is necessary.

## Upstream references

- [Tiny Core 16.x x86_64 release directory](https://distro.ibiblio.org/tinycorelinux/16.x/x86_64/release/)
- [Tiny Core project downloads and edition descriptions](https://distro.ibiblio.org/tinycorelinux/downloads.html)
- [Tiny Core remastering guide](https://wiki.tinycorelinux.net/doku.php?id=wiki:remastering)
- [Tiny Core source repositories](https://github.com/tinycorelinux)
