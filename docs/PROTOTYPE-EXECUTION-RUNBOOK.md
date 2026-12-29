# Prototype Execution Runbook

**Status:** Engineering runbook for the bounded D-115 prototype.  
**Applies to:** Xubuntu Minimal 26.04.1 AMD64 and the pinned `livefs-editor` revision in [ADR-0001](adr/0001-first-image-build-approach.md).  
**Last reviewed:** 2026-12-29.

## 1. Purpose and limits

This runbook defines the safe sequence for testing the selected image-editing tool. It does not approve a production build pipeline, the full LawreayOS package set, installer customization or a stable release.

The only authorized progression is:

1. Prepare an isolated Linux build VM.
2. Authenticate and inventory the official source ISO.
3. Review and pin the exact tool source and dependencies.
4. Run a no-change mount/inspection/cleanup check.
5. Run a separate test-only round-trip that actually repacks an ISO.
6. Boot and inspect that output before considering the one-package prototype test.

Stop on unexplained warnings, failed cleanup, unexpected source changes, broken image structure or failed boot.

## 2. Build host boundary

Use Windows 11 as the host and a dedicated Ubuntu 26.04 guest VM as the build environment. Ubuntu in this VM is a workshop for Linux image tools; it is not the LawreayOS product image.

The currently selected computer has 12 GB RAM, 128 GB free internal SSD space and hardware virtualization enabled. The proposed VM allocation is:

- 6 GB RAM.
- 4 virtual CPUs where available.
- 100 GB dynamically allocated virtual disk, stored on the internal SSD.
- NAT networking.
- No shared host folders unless specifically required for transferring verified artifacts.

Keep the source ISO, temporary work directory and output ISO on the VM's Linux filesystem. Do not build from the external HDD. Use the external drive for backups and exported test artifacts only.

Before proceeding, verify the guest is actually installed and booting. Record its Ubuntu release, kernel, available RAM, available disk space and architecture. The VM allocation and guest readiness have not yet been independently verified.

## 3. Source image authentication

Use only the official Xubuntu 26.04.1 Minimal AMD64 release directory:

`https://cdimages.ubuntu.com/xubuntu/releases/26.04.1/release/`

The exact source image filename is `xubuntu-26.04.1-minimal-amd64.iso` (published size approximately 3.0 GiB). Do not accidentally select the older `xubuntu-26.04-minimal-amd64.iso` image or the full desktop image.

Required source files:

- The Xubuntu Minimal AMD64 ISO.
- The published `SHA256SUMS` file.
- The matching `SHA256SUMS.gpg` signature.

Verification sequence:

1. Download the ISO and both checksum files from the official release directory over HTTPS.
2. Ensure the Ubuntu archive keyring is installed from the trusted Ubuntu guest installation (package: `ubuntu-keyring`; keyring: `/usr/share/keyrings/ubuntu-archive-keyring.gpg`). If it is missing, install the package from the configured authenticated Ubuntu repositories before downloading or processing the ISO.
3. Verify the detached signature on `SHA256SUMS` using the installed keyring: `gpgv --keyring /usr/share/keyrings/ubuntu-archive-keyring.gpg SHA256SUMS.gpg SHA256SUMS`. The command must report a good signature from the Ubuntu CD Image signing key. Do not accept a key obtained only from an unverified keyserver response.
4. Verify the ISO digest against the authenticated checksum list: `sha256sum -c --ignore-missing SHA256SUMS`. The output for `xubuntu-26.04.1-minimal-amd64.iso` must be `OK`.
5. Record the exact filename, digest, signature-verification result, download date and release URL.
6. Do not mount or process the ISO if either signature or checksum verification fails.

A checksum downloaded beside an ISO is not sufficient by itself. The signature authenticates the checksum list.

## 4. Tool source and execution boundary

Pinned `livefs-editor` revision:

`118cf3cdc2c5f7ef05061ddc4d76cc16f2fd439c`

Repository: `https://github.com/mwhudson/livefs-editor`

The reviewed source identifies the command entry point as `livefs_edit.__main__:main`. The tool requires Linux, root privileges, and external utilities including `xorriso` and `mksquashfs`. Some operations require Debian Python bindings and GPG; Ubuntu release initrds may require LZ4 tooling.

The tool README explicitly warns that desktop installer ISO support has not been thoroughly considered and states that the project is not a Canonical product or supported as one.

Execution safeguards:

- Run only inside the disposable, dedicated VM.
- Use the exact pinned revision, not an unpinned default branch.
- Review the complete source and dependency versions before execution.
- Do not provide credentials, signing keys, personal files or unrelated host directories to the tool.
- Keep source and destination paths separate. Never overwrite the authenticated source ISO.
- Preserve logs and the exact action YAML used for each test.
- Confirm all loop devices and mounts are released after every run.
- Do not use package-install or repository-modification actions during the first integrity tests.

## 5. Important no-op limitation

The pinned implementation's `repack()` method checks whether the source overlay is unchanged. If it is unchanged, it logs `no changes!` and returns without invoking ISO reconstruction or writing a destination ISO.

Therefore, a run with no modifying actions can test source mounting, filesystem discovery, overlay setup and cleanup, but it **cannot** prove that repacking works. It must not be reported as a completed round-trip test.

The integrity gate is split into two explicit tests:

### Test A: no-change mount and cleanup

- Run the tool against the authenticated source without modifying actions.
- Confirm that it identifies and mounts the live filesystem read-only.
- Confirm that the overlay remains unchanged and the tool reports no changes.
- Confirm that all mounts and loop devices are cleaned up.
- Confirm that the source ISO digest is unchanged.
- Record this as a mount/inspection test only. No output ISO is expected.

### Test B: isolated test-only repack

Only after Test A succeeds:

- Create a dedicated action that adds one clearly named, harmless marker file to the ISO filesystem. The marker must not alter boot configuration, installer configuration, package state or system services.
- Use a separate destination filename. Never overwrite the source.
- Record the exact action file, tool revision, source digest and output digest.
- Inspect the output ISO structure and compare its boot metadata, EFI boot files, BIOS boot files, kernel/initrd and installer filesystem against the source.
- Boot the output in UEFI and Legacy BIOS virtual machines where supported.
- Confirm that the live environment reaches the desktop and that the marker is present.
- Remove the marker in a subsequent test image or discard the test output entirely. It must never become a LawreayOS package or release artifact.

This test-only marker is a controlled mechanism to exercise repacking, not a product customization. It does not relax D-115's prohibition on adding LawreayOS packages before the integrity gate passes.

## 6. Gate results and stop conditions

Record each test as **Not run**, **Passed**, **Failed** or **Blocked**. Do not infer success from command exit status alone.

The round-trip gate passes only when:

- The authenticated source remains unchanged.
- The tool completes without unexplained errors or warnings.
- All temporary mounts and loop devices are cleaned up.
- The output ISO is readable and its structure is understood.
- UEFI and Legacy BIOS boot tests pass in the available test environments.
- The live session reaches a usable desktop.
- The output and test evidence are reproducible from the recorded inputs.

Stop and evaluate Option B (Canonical `livecd-rootfs`) if desktop-specific image structures are unsupported, boot metadata is lost, cleanup is unreliable, output integrity cannot be explained, or either boot path fails.

A VM boot is not physical-hardware validation. Physical reference hardware testing remains a separate requirement.

## 7. After the integrity gate

Only after Test A and Test B pass may the bounded prototype proceed to:

1. One harmless LawreayOS identity/configuration change.
2. One small, justified package addition.
3. Package dependency and ISO-size measurement.
4. Offline package availability and boot checks.
5. A documented decision on whether Option A remains viable.

Do not add the complete 1.0 application set, Wine, the Developer Pack or Android runtime at this stage. Android runtime remains excluded from 1.0 under D-114.

## 8. Evidence record

For each run, retain:

- Date and operator.
- Host and VM specifications.
- Guest OS release, kernel, architecture, RAM and free disk space.
- Source ISO filename, official URL and SHA-256.
- GPG signature verification result and keyring identity.
- Tool repository, exact commit and dependency versions.
- Exact command and action YAML.
- Full execution log and cleanup result.
- Output ISO SHA-256 and file size, when an output is produced.
- ISO structure comparison and UEFI/Legacy boot results.
- Known limitations and final gate status.

Do not commit ISO files, private keys, credentials or large temporary build artifacts to the Git repository. Commit only reproducible scripts, manifests and non-sensitive evidence summaries when the implementation phase authorizes them.
