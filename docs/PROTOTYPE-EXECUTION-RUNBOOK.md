> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# Tiny Core Prototype Execution Runbook

**Status:** TC-0 runbook; execution not yet recorded.  
**Target:** Tiny Core Linux x86_64 in the owner's existing VM.

## Safety rules
- Keep the experiment isolated from the Windows host and valuable data.
- Use a disposable virtual disk for installation or partitioning experiments.
- Do not run remaster tools as root unless upstream documentation explicitly requires it and the exact command has been reviewed.
- Do not install foreign distribution packages.
- Do not put passwords, personal files or signing keys in the image.
- Record every source, checksum, command, extension and output artifact.

## Acquire and authenticate
1. Open the official Tiny Core website: https://tinycorelinux.net/
2. Identify the current x86_64 release and suitable graphical image. Confirm whether TinyCorePure64 or another current 64-bit variant is appropriate.
3. Treat CorePlus as an image variant with additional installation/remastering tools, not a separate operating-system base.
4. Download from the official project source or a documented mirror.
5. Verify published checksums/signatures where supplied. If no signature is available, record that limitation and verify the checksum through the official published source.
6. Record filename, version, architecture, kernel, source URL and SHA-256.

## VM baseline
1. Use a disposable x86_64 VM.
2. Record guest RAM and virtual disk allocation; do not assume the host's full 12 GB is available to the guest.
3. Boot the image without customization.
4. Record boot success, display, keyboard, pointer, shutdown/reboot and network status.
5. Confirm userspace architecture and extension repository architecture.
6. Record idle RAM after a defined warm-up and base ISO size.

## Branded remaster
Do not begin until TC-0 passes.
1. Read upstream remastering documentation for the exact Tiny Core release.
2. Keep an unmodified source image and checksum.
3. Store LawreayOS configuration and extension manifest separately from upstream files.
4. Make one harmless branding change first.
5. Remaster using documented upstream tools.
6. Verify output checksum and inspect boot and extension structure.
7. Boot the output in the VM and compare behaviour against baseline.

## Networking, persistence and daily use
Test wired network first. Identify the exact Wi-Fi chipset and firmware needs before selecting extensions. Test connection, disconnect/reconnect and reboot persistence. Establish persistent home/configuration storage. Add one utility at a time and measure each addition. Test backup/restore before storing important data.

## Optional compatibility
Wine and Android work must not delay TC-0 through TC-2. Select one real Windows application for the Wine test. For Android, inspect kernel and container prerequisites before installing any large runtime or image.

## Evidence record

| Field | Result |
|---|---|
| Tiny Core release / image | Pending |
| Architecture / userspace | Pending |
| Kernel version | Pending |
| Source URL / checksum | Pending |
| VM guest RAM / disk | Pending |
| Boot result | Not run |
| Networking | Not run |
| Idle RAM / boot time | Not measured |
| Remaster result | Not run |
| Known limitations | Pending |

Do not mark a gate complete without the actual test result and environment details.
