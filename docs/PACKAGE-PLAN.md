# LawreayOS Package Plan

**Status:** Proposed inventory and selection rules. Not an approved package manifest.  
**Applies to:** Ubuntu 26.04 LTS / Xubuntu Minimal 26.04.1 AMD64 prototype.  
**Authority:** Confirmed decisions in [DECISIONS.md](DECISIONS.md), sequencing in [MVP-SPEC.md](MVP-SPEC.md), and prototype limits in [ADR-0001](adr/0001-first-image-build-approach.md).

## 1. Purpose

Define how LawreayOS packages will be selected, measured and separated by installation tier. This document is planning input only. It does not authorize package injection into the first prototype ISO.

The first prototype must establish that the pinned image-editing tool can safely round-trip the unmodified Xubuntu Minimal installer image. Under D-115, only after that integrity gate passes may the prototype add one harmless file change and one small test package. The full LawreayOS package set is not authorized at this stage.

## 2. Package tiers

| Tier | Purpose | Initial policy |
|---|---|---|
| Upstream base | Kernel, XFCE session, boot, installer, drivers, networking, audio and core system services | Inherit from the verified Xubuntu Minimal image; audit before changing anything |
| Milestone A additions | Only what is missing for a usable live desktop and initial LawreayOS identity | No additions until the source image package inventory is recorded; Thunar and a terminal must be present |
| 1.0 default applications | Everyday browser, media, music, image, screenshot, audio recording, webcam, file management, PDF, archive and text editing | Select maintained applications and exact package sources after baseline and dependency review |
| 1.0 system capabilities | Firewall, accessibility, printing/scanning, backup, recovery and power management | Prefer Ubuntu/XFCE-supported packages and services; avoid duplicate daemons |
| Optional Windows compatibility | Bounded Wine support and related tools | Separate optional bundle; include on ISO only if measured size and 4 GB hardware tests permit |
| Optional Developer Pack | Git, editor, language runtimes, web/database tooling and development utilities | Not installed by default; separate optional bundle |
| Excluded from 1.0 | Android runtime, APK execution and Android app management | Do not add; deferred by D-114 |

## 3. Selection rules

1. Prefer packages already supplied and maintained by Ubuntu or Xubuntu.
2. Do not install a second application that duplicates an existing upstream capability without a documented user need.
3. Prefer maintained, well-integrated applications with accessible interfaces and predictable updates.
4. Keep optional compatibility and developer packages out of the default installation.
5. Do not assume that a package name implies an APT deb implementation. Check whether the upstream application is delivered as a deb, snap, or another format, and verify that this fits the confirmed APT-first policy and offline-install requirement.
6. Do not add background services solely for cosmetic features.
7. Do not bypass package signatures, repository authentication or normal APT dependency resolution.
8. Do not treat an application being present in the live session as proof that the offline installer will install it correctly.

## 4. Required package evidence

For each proposed package, record:

- User-facing purpose and whether it is required for Milestone A, default 1.0, or optional.
- Exact package name, source repository and delivery format.
- Upstream maintenance status and licence.
- Direct dependencies and full dependency closure.
- Additional download size and installed disk footprint.
- Required services, autostart entries, permissions and network behaviour.
- Whether it works offline after installation.
- Whether it duplicates an existing package or capability.
- Test result on the 4 GB RAM target where relevant.

Use the actual Ubuntu 26.04 APT metadata in the build VM. Before installing a candidate, inspect its metadata and simulate the transaction. Record the package list and size impact; do not rely on estimates from another Ubuntu release.

## 5. Required validation sequence

1. Verify the official Xubuntu Minimal source ISO signature and checksum.
2. Record the source ISO package inventory and existing desktop capabilities.
3. Complete the D-115 no-op/round-trip integrity and boot checks.
4. Only after that gate passes, test one harmless file modification and one small package addition.
5. Compare the resulting image structure, boot paths, package state and size with the source.
6. Build the actual Milestone A package manifest from verified gaps, not from an assumed list.
7. Add 1.0 default and optional package bundles in later, separately measured changes.
8. Verify the complete standard offline installation package set before any release candidate.

## 6. Current unresolved selections

The exact default browser delivery format, music player, image viewer, audio recorder, webcam utility, PDF reader, archive manager, backup application and accessibility package set remain to be validated against Ubuntu 26.04 repositories and the upstream image.

No package list in this document should be interpreted as an installed, tested or approved package set. The 6 GB ISO ceiling is a maximum engineering limit, not a target. Measure the compressed ISO and installed footprint after each authorized package-set change.
