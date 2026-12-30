# Tiny Core Upstream Import and Build Workspace

**Status:** Pinned base and Core-scripts release comparison verified.
**Pinned baseline:** TinyCorePure64 16.2, x86_64.
**Purpose:** Stage the official release image for inspection and remastering without polluting the LawreayOS Git history with generated binaries.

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

The script checks that the extracted image contains `vmlinuz64` and `corepure64.gz`. It does not modify upstream files or create a LawreayOS remaster.

## Phase 2: Core-scripts source reconciliation

The vendored subset under `upstream/tinycore/source/core-scripts/` is an exact snapshot of Core-scripts Git commit `dd2d15f6d8dc65517ff75fb088df0fd54d926c62`. That Git snapshot is intentionally kept unchanged.

The verified TinyCorePure64 16.2 release contains 17 of the tracked runtime paths. The comparison result is:

| Result | Files |
|---|---:|
| Exact byte-for-byte matches | 15 |
| Different contents | 2 |
| Missing | 0 |

The two release/runtime differences are:

- `etc/init.d/tc-functions`
- `usr/bin/tce-update`

These differences do not indicate a failed ISO download or missing runtime files. They show that the pinned Git snapshot is not byte-for-byte identical to the two versions shipped in the 16.2 release image. In particular, the Git snapshot contains later/different mirror handling logic in `tc-functions` and a different zsync protocol check in `tce-update`. The release copies are preserved by CI as generated comparison artifacts, with unified diffs and SHA-256 values.

The exact release-runtime files are pinned by SHA-256 in [`upstream/tinycore/releases/16.2/CORE-SCRIPTS-SHA256SUMS`](../upstream/tinycore/releases/16.2/CORE-SCRIPTS-SHA256SUMS). This record identifies the files extracted from the verified release image; it does not claim to identify the exact upstream Git commit used to build that image.

**Decision:** retain both source records separately. Do not overwrite the pinned Git snapshot, do not replace the release files in the core archive, and do not patch either runtime file unless a demonstrated LawreayOS requirement and a test justify it. For the first remaster, use the official release runtime as-is and implement additive customizations in a separate overlay or extension.

The verifier now:
- Re-extracts the 17 selected paths from the pinned release archive.
- Confirms the two release-runtime SHA-256 values.
- Generates a TSV comparison report and unified diffs.
- Fails CI if the expected 15/2/0 comparison totals change.

The workflow publishes the comparison report, release-runtime copies, hashes and diffs as the `tinycore-16.2-source-verification` artifact.

## Remastering strategy

Prefer a separate LawreayOS initramfs overlay for additive early-boot customizations, leaving the upstream core archive intact. This makes the changes easier to audit and reduces the work needed when the pinned upstream base is updated. It requires a bootloader configuration that supports loading multiple initramfs images.

Keep ordinary applications as Tiny Core extensions in the TCE system rather than baking every application into the core image. Only rebuild the upstream core archive if a required change cannot be expressed as an overlay or extension. Removing upstream components to reduce size requires a separate dependency and boot test.

## Next engineering gates

1. Inventory the extracted ISO tree, boot configuration, kernel, core archive, included extensions and licence notices.
2. Identify the exact Tiny Core 16.2 x86_64 extension repository and record the kernel/module ABI.
3. Compare the staged files with the already booted VM baseline.
4. Create a minimal LawreayOS overlay and a reproducible remaster script.
5. Produce and boot the first customized ISO in VirtualBox.

Do not bulk-copy extension repositories or source archives into the main repository. Select extensions through a reviewed manifest and fetch the exact dependency closure during builds. Keep upstream components intact unless a documented patch is necessary.

## Upstream references

- [Tiny Core 16.2 release announcement](https://forum.tinycorelinux.net/index.php?topic=27807.0)
- [Tiny Core 16.x x86_64 release directory](https://distro.ibiblio.org/tinycorelinux/16.x/x86_64/release/)
- [Tiny Core project downloads and edition descriptions](https://distro.ibiblio.org/tinycorelinux/downloads.html)
- [Tiny Core remastering guide](https://wiki.tinycorelinux.net/doku.php?id=wiki:remastering)
- [Tiny Core source repositories](https://github.com/tinycorelinux)
