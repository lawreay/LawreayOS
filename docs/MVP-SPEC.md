# LawreayOS 1.0 MVP and First Bootable Image Specification

**Status:** Proposed architecture review draft. Not yet approved as a final implementation specification.  
**Applies to:** Ubuntu 26.04 LTS, x86_64, customized XFCE.  
**Decision authority:** The confirmed requirements in [DECISIONS.md](DECISIONS.md) remain authoritative. This document proposes sequencing and acceptance gates; it does not silently cancel confirmed requirements.

## 1. Purpose

Separate the first engineering milestone from the complete LawreayOS 1.0 product.

The first bootable image is a technical proof that the selected Ubuntu base, XFCE configuration, branding and hardware support can be assembled into a repeatable live system. It is not a feature-complete release and must not be advertised as one.

LawreayOS 1.0 is the stable product target. Its confirmed requirements are delivered in phases after the base image is proven. Optional integrations must not block the first bootable image.

## 2. Milestone A: first bootable development image

### Required

- Ubuntu 26.04 LTS base, x86_64 only.
- XFCE desktop using upstream packages and configuration, not a fork.
- A live session that boots to a usable desktop without installation.
- Existing Ubuntu boot infrastructure and the confirmed UEFI / Legacy BIOS target, validated on available test systems.
- Temporary live-session automatic login, without changing installed-system login security.
- Initial LawreayOS identity: wallpaper, theme, icons and basic panel configuration.
- Top system panel and bottom dock using maintained XFCE-compatible components.
- Working keyboard, pointer, display, networking and audio on the initial reference hardware.
- Thunar and a terminal for basic system inspection.
- A documented package manifest, build inputs, build procedure, ISO size and build identifier.
- Checksums for each generated development image.
- A known-limitations report. VM success must not be presented as physical hardware validation.

### Explicitly not required for Milestone A

- Custom LawreayOS Settings application.
- Custom application launcher implementation.
- Custom APT application manager.
- Wine or Android runtime.
- Developer Pack.
- Custom installer engine or a fork of Ubuntu's installer.
- Full dual-boot, encryption and every filesystem/partitioning combination.
- Backup/restore UI, system-monitoring suite or maintenance utilities.
- Production APT repository, signing automation or stable release publishing.

The Ubuntu installer may be present in the live environment where supported by the chosen Ubuntu image workflow, but its complete installation matrix is a later gate. A bootable live image is not evidence that installation is safe.

## 3. LawreayOS 1.0 product scope

The following table describes the intended release scope and sequencing. Items marked as validation-dependent remain release blockers until their implementation and evidence exist.

| Area | 1.0 target | Delivery stage / constraint |
|---|---|---|
| Base OS | Ubuntu 26.04 LTS, x86_64, XFCE | Milestone A, then maintained updates |
| Live environment | Full temporary desktop and installer entry | Milestone A / installer phase |
| Desktop identity | LawreayOS theme, dark default, themes, accent and wallpaper controls | Core desktop phase |
| Panel and dock | Top panel, bottom dock, lightweight interactions | Core desktop phase |
| File manager | Thunar-based experience | Core desktop phase |
| Launcher | Centered search panel, favourites and recent apps, no categories/grid | Core desktop phase; reuse existing components first |
| Settings | Unified LawreayOS interface delegating to existing system services | Core desktop phase; thin client only |
| Application management | APT-backed interface with safe authorization boundary | Applications phase; no custom package engine |
| Default applications | Firefox, VLC, music player, image viewer, screenshot, audio recorder, webcam utility, file manager, PDF reader, archive manager, terminal and text editor | Applications phase; exact package choices and offline dependencies must be measured |
| Developer Pack | Optional tools, not installed by default | Optional integrations phase |
| Windows compatibility | Bounded Wine support, never described as a sandbox | Optional integrations phase; package size, security and application compatibility must be tested |
| Android compatibility | No runtime, APK execution or Android app manager | Explicitly excluded from 1.0 by D-114 |
| Installer | Existing Ubuntu installer; branding and user-facing configuration only | Installer phase; full destructive-path test matrix required |
| Installation | Offline standard install, UEFI/Legacy BIOS, Secure Boot, EXT4/Btrfs, automatic/manual partitioning, Windows dual-boot and erase-install | Validation-dependent release gate; only tested combinations may be advertised |
| Accounts and security | Standard Linux accounts/authorization, firewall enabled, optional full-disk encryption, screen lock | Installer/security phase; no custom permission engine |
| Updates | APT, authenticated repository metadata, user-controlled installation and documented recovery | Applications phase; production repository must not ship before key lifecycle is operational |
| Personal backup | Maintained backup application, manual/scheduled backups and supported restore experience | Release target; select an application based on actual restore capabilities and test recoverability |
| System recovery | Existing recovery tools, repair guidance, local logs and terminal access | Release target; no automatic snapshots or rollback |
| Monitoring and maintenance | Bounded system monitoring and user-controlled cleanup with safe kernel/package handling | Core utilities phase; avoid persistent polling and unsafe cleanup |
| Accessibility and input | Existing Linux/XFCE accessibility and standard touchscreen input where supported | Core desktop phase; document tested coverage and limitations |
| Privacy | No automatic telemetry or diagnostic uploads | Security/release gate; verify the built image rather than relying on policy text |

A feature being listed as a 1.0 target does not authorize inventing a custom subsystem. Prefer an established component, and defer a custom interface if it cannot be delivered safely and maintained by the project.

## 4. Architecture rules for implementation

1. **Ubuntu owns the operating-system foundation.** Use Ubuntu packages and services for boot, kernel, drivers, networking, audio, accounts, authorization, firewall, APT and system recovery.
2. **XFCE owns the desktop foundation.** Configure and theme it. Do not fork XFCE or add a custom window manager merely to reproduce visual details.
3. **LawreayOS code stays thin.** Any custom settings, launcher or package-management UI must call established services and expose clear errors. It must not duplicate package resolution, privileged system configuration or system state.
4. **No custom installer or package engine.** Retain Ubuntu's installer and APT.
5. **No background compatibility runtime.** Wine remains optional and must not run as root. Android is excluded from 1.0.
6. **No network dependency for standard installation.** The complete standard installation package set must be present on the ISO.
7. **No unverified compatibility claims.** Only hardware, peripherals, installation paths and Windows applications actually tested may be listed as supported.
8. **No telemetry by default.** Audit package and service behaviour before claiming technical enforcement.

## 5. Package and resource budgets

### ISO

The agreed ISO engineering ceiling is 6 GB maximum. This is a ceiling, not a target size; keep the image as small as practical without breaking standard offline installation.

Before adding optional packages:
- Maintain a version-controlled package manifest.
- Record direct packages and their dependency closure.
- Record compressed ISO size and installed disk footprint.
- Identify packages that are required for the standard offline installation.
- Separate default packages from optional offline bundles.
- Measure the effect of codecs, multimedia utilities, Wine and developer tools.
- Remove duplicate tools and unnecessary background services before reducing essential functionality.

Do not promise that every optional compatibility package will fit on the ISO. Wine packages may be included only if the measured image and resource budgets permit. Android packages are not part of the 1.0 image.

### Memory and performance

The 4 GB minimum and 8 GB recommended targets remain requirements to validate, not proof of compatibility.

On a physical 4 GB reference device, record:
- Available memory after five minutes at an idle desktop.
- Memory use with the browser and common desktop applications open.
- Swap activity and memory pressure under a repeatable workload.
- Boot-to-usable-desktop time.
- Application launch responsiveness.
- CPU use from background services.
- Storage footprint and update space requirements.

Capture the same measurements on a clean upstream XFCE reference where practical. Use the comparison to identify the cost of LawreayOS customizations. Do not invent a passing threshold before the first baseline is measured; propose a threshold from measured evidence and record it before release-candidate testing.

## 6. Acceptance gates

### Gate A: repeatable bootable image

- Build procedure is documented and repeatable from a clean supported build environment.
- Inputs and package manifest are version-controlled.
- Build produces a bootable ISO and checksum.
- Live desktop reaches a usable session on at least one documented physical reference system.
- UEFI and Legacy BIOS paths are tested separately where the available hardware permits.
- Network, audio, display, keyboard and pointer are tested on physical hardware.
- ISO size, build duration, hardware details and known limitations are recorded.

### Gate B: usable core desktop

- Desktop layout, theme and default applications are consistent after reboot.
- No critical desktop crash or login/session failure remains.
- Launcher, file manager, panel/dock, window switching and workspace behaviour pass keyboard and pointer checks.
- Accessibility, display scaling and multi-monitor limitations are recorded.
- Performance measurements are captured on the 4 GB reference system before claiming the minimum target.

### Gate C: safe installation

- Offline standard installation completes from the ISO.
- Destructive actions require explicit confirmation and are tested on disposable disks.
- Each advertised firmware, filesystem, partitioning, dual-boot and encryption combination has repeatable evidence.
- First login, account roles, updates, firewall, audio, network and suspend/resume are checked after installation.
- Unsupported combinations are documented and not advertised.

### Gate D: stable 1.0 release

- All 1.0 target features included in the release have implementation and test evidence.
- APT repository signing, key rotation/recovery and client verification are operationally tested before custom packages are distributed.
- Backup restoration is tested with real data in representative normal and failure scenarios.
- Privacy, firewall, permissions and privileged operations pass security review.
- Hardware/peripheral support matrix, known issues, checksums, signatures, licensing and release notes are published.
- No unresolved release-blocking defect remains.

## 7. Work deliberately postponed

- Android runtime and APK support: explicitly excluded by D-114.
- Office suite and professional creative suites: not default applications.
- Custom kernel, bootloader, installer engine, package engine, filesystem engine, network stack or driver framework.
- Custom window manager.
- Automatic snapshots, system rollback and restore points.
- Screen recording, video editing and advanced screenshot editing.
- Always-running compatibility services.
- Telemetry, usage analytics and automatic diagnostic uploads.
- Any feature that has no clear owner, security boundary, test plan or maintenance path.

## 8. Unresolved implementation choices

These are engineering choices, not reasons to restart the requirements questionnaire. Resolve them through short evaluations and recorded evidence:

- Reproducible ISO build toolchain and clean build host requirements; see [ADR-0001](adr/0001-first-image-build-approach.md) for the proposed Xubuntu Minimal / livefs-editor prototype.
- Exact Ubuntu 26.04 package sources and installer integration method.
- Exact XFCE panel, dock, launcher and theme components.
- Exact default music player, PDF reader, archive utility, audio recorder and webcam utility.
- Whether custom Settings and application-manager shells can be built as thin interfaces over supported system APIs without introducing a fragile privilege boundary.
- Maintained backup application selection and restore UI capability.
- Exact optional Wine package set and offline distribution strategy.
- Measured package manifest, ISO size and installed footprint.
- Supported physical reference hardware and firmware matrix.

## 9. Approval and change control

This document is a proposed implementation boundary. It does not mark the architecture approved or features validated. Before implementation begins, review this specification against the confirmed decision register, resolve any requirement conflict, and record approval. Material scope changes require a decision-register update and an explicit roadmap impact assessment.

## 10. Related documents

- [ADR-0001: First bootable image build approach (proposed)](adr/0001-first-image-build-approach.md)

- [Confirmed decisions](DECISIONS.md)
- [Architecture constraints](ARCHITECTURE.md)
- [Product roadmap](ROADMAP.md)
- [Testing strategy](TESTING.md)
- [Security requirements](SECURITY.md)
- [Release policy](RELEASE.md)
