> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# LawreayOS

**A lightweight, elegant Linux operating system built for everyday productivity, older hardware, and developers.**

> Project status: Planning and requirements definition
> Project name: LawreayOS
> Target architecture: 64-bit x86_64 PCs with Intel or AMD processors; initial hardware focus is Intel integrated graphics, particularly Intel HD Graphics.

## 1. Overview

LawreayOS is a planned lightweight Linux distribution focused on performance, simplicity, usability, and a polished desktop experience.

Its visual direction takes inspiration from macOS, while maintaining the practical desktop layout and productivity features associated with Windows 11 Pro.

The goal is to provide a modern desktop experience without requiring expensive or high-end hardware.

LawreayOS will prioritize:

- Efficient resource usage.
- A clean and consistent desktop interface.
- Compatibility with common Linux applications.
- Support for selected Windows and Android applications.
- Offline-first functionality.
- Simple application management.
- Developer-friendly tools available when needed.

## 2. Hardware Requirements

### Minimum requirements

| Component    | Minimum                                                |
| ------------ | ------------------------------------------------------ |
| RAM          | 4 GB                                                   |
| Storage      | 30 GB                                                  |
| Processor    | Target Intel 4th–6th generation and compatible x86_64 systems |
| Graphics     | Intel integrated graphics                              |
| Storage type | HDD or SSD                                             |

### Recommended requirements

| Component    | Recommended                                           |
| ------------ | ----------------------------------------------------- |
| RAM          | 8 GB or more                                          |
| Storage      | 64 GB or more                                         |
| Processor    | Intel 4th–6th generation or newer compatible x86_64 hardware |
| Graphics     | Intel HD Graphics or better                           |
| Storage type | SSD                                                   |

An SSD is recommended for better boot times, application loading, and general responsiveness.

## 3. Desktop Environment

LawreayOS will use **XFCE as its desktop environment**, heavily customized to provide a distinct experience.

### Design direction

- macOS-inspired visual appearance.
- Clean typography and consistent spacing.
- Dark mode is the default appearance on first boot; users can switch themes in Settings.
- Fully customizable accent colours, including custom HEX values.
- Simple fixed application dock.
- Minimal animations.
- Running application indicators.
- Multiple built-in themes and support for user-imported wallpapers.
- Consistent icons and system controls.
- A top system panel for system controls, indicators and the clock, paired with a bottom application dock.
- Enhanced window snapping layouts for arranging multiple windows, while retaining traditional movable and resizable windows.
- Visual virtual workspaces with previews, user-defined workspace names and application grouping.
- User-configurable window control placement on the left or right side of window title bars.
- Traditional `Alt + Tab` window switching with window previews.

The design should remain lightweight. Visual effects must not compromise performance on supported hardware.

## 4. Desktop Applications and Features

### Custom LawreayOS Settings

A dedicated settings application will provide a unified interface for managing:

- Appearance and themes.
- Display and hardware.
- Applications.
- Network and connected devices.
- Security and privacy.
- System updates and maintenance.

The settings application should use existing Linux system services rather than rebuilding core operating-system functionality.

### File Manager

LawreayOS will use **Thunar**, the lightweight XFCE file manager, as its file manager foundation. The project will customize its appearance and workflow rather than build or maintain a separate filesystem engine.

The default folder view will be Icon/Grid. Users can switch views, and the navigation sidebar will be visible by default but collapsible.

Planned features:

- Sidebar navigation.
- Favourites and frequently accessed locations.
- Icon and list views.
- Column-style browsing where supported.
- Breadcrumb navigation.
- File previews.
- Search and sorting.
- Archive extraction.
- File associations.

### Application Launcher

The initial launcher will be a centered, minimal search panel. Pressing the Super key once opens it. The search field is the primary interaction; when empty, the launcher prioritizes favourite and recently used applications, with access to all installed applications.

Search covers installed applications, system settings and relevant system actions. The launcher closes when the user presses `Esc`, clicks outside it, or launches an application. File-content indexing and universal search are excluded from the initial release.

The initial release will not include an application store.

## 5. Application Compatibility

LawreayOS will provide support for common application formats through appropriate existing technologies.

| Format      | Planned handling                           |
| ----------- | ------------------------------------------ |
| `.exe`      | Wine                                       |
| `.msi`      | Wine/MSI                                   |
| `.deb`      | APT/package management                     |
| `.AppImage` | AppImage runtime                           |
| `.jar`      | OpenJDK                                    |
| `.zip`      | Archive manager                            |
| `.apk`      | Android runtime                            |
| `.sh`       | Shell execution with explicit confirmation |

File handling must be security-conscious.

- Unknown files must never execute automatically.
- Shell scripts must require explicit user confirmation.
- Package installation must require appropriate authentication.
- System changes must be clearly explained.
- File extensions alone must not be treated as proof that a file is safe.

### Windows Application Support

Windows compatibility will use Wine as its planned primary compatibility layer. Selected compatibility packages should be available on the ISO for offline installation, while Wine remains optional rather than being enabled by default.

Planned capabilities:

- `.exe` and `.msi` handling.
- Application-specific Wine prefixes.
- Winetricks integration.
- Compatibility checks.
- Application configuration.
- Clean application removal where possible.

Not every Windows application will work. Compatibility will depend on the application, hardware, drivers, and required Windows components.

### Android Application Support

Android application integration is a product goal. Selected Android compatibility packages should be available on the ISO for offline installation, but the runtime remains optional. Waydroid is a proposed runtime only, not an approved implementation choice; its feasibility and release scope remain subject to hardware, kernel, graphics, memory and maintenance validation.

Planned capabilities:

- Android runtime management.
- APK installation interface.
- Android application launcher integration.
- Runtime start and stop controls.
- Hardware compatibility detection.

Android support must be conditional on hardware and system compatibility. It should not consume resources unnecessarily when inactive.

## 6. Default Applications

The initial installation will include:

1. Firefox web browser, preinstalled as the default browser.
2. File manager.
3. VLC Media Player as the default video and general media player.
4. A music player.
5. PDF reader.
6. Archive manager.
7. Terminal.
8. Screenshot utility.
9. Image viewer.
10. Audio recorder.
11. Webcam utility.
12. Text editor.

An office suite will not be installed by default. Professional video editing, audio production, image-editing suites and streaming tools are not part of the default installation.

### Browser Policy

Firefox is preinstalled and ready to use. The installer does not ask users to select or skip a browser. Users may install alternative browsers later through the APT-based application manager. The standard installation must remain completable offline, and Firefox must work with local content without a network connection.

The media player, music player, screenshot tool, audio recorder and webcam utility must be available from the offline installation media. Select lightweight, maintained applications that integrate with XFCE; do not build custom multimedia applications for the first release.

## 7. Developer Pack

LawreayOS will have a minimal default installation with an optional Developer Pack.

The proposed Developer Pack includes:

- Git.
- Visual Studio Code.
- Python.
- PHP.
- Apache.
- MariaDB.
- OpenJDK.
- Composer.
- Node.js and npm.
- Additional development utilities.

Users should be able to install the pack without manually configuring every component.

The Developer Pack must remain optional to avoid increasing the default installation size and resource requirements.

## 8. Updates and Maintenance

LawreayOS will use automatic update notifications with user-controlled installation.

Planned behaviour:

- Automatically check for available updates.
- Notify users when updates are available.
- Display update descriptions and download sizes.
- Allow users to choose when to install updates.
- Show installation progress.
- Request confirmation before restarting when necessary.
- Clearly identify important security updates.
- Use APT's established recovery mechanisms for failed package operations and provide clear recovery instructions.
- Detect interrupted package operations on the next boot and guide the user through recovery rather than attempting automatic repair or rollback.
- Provide a graphical recovery assistant with an advanced terminal option; privileged recovery actions require administrator authorization.

The update system must distinguish between LawreayOS-specific updates and underlying Linux distribution updates.

## 9. Offline-First Approach

LawreayOS should remain useful without an internet connection.

Core functionality must work offline, including:

- Desktop environment.
- File manager.
- Settings.
- Installed applications.
- Application launcher.
- Local development tools.

Internet connectivity will be required for online downloads, repositories, and online services.

Standard installation must complete without an internet connection. The ISO must include all packages required for that installation. The target ISO size is 4 GB maximum, treated as an engineering target rather than a reason to remove essential offline functionality. Measure the actual package set and optimize before release.

Selected Windows and Android compatibility packages should also be available on the ISO for offline installation when needed. Compatibility runtimes remain optional and must not be enabled or run by default. Wine is the planned Windows compatibility layer. The Android runtime is not yet selected; Waydroid remains a proposal pending hardware, kernel, graphics and memory validation.

## 10. Installer

LawreayOS will use Ubuntu's existing installer engine for the first release, with LawreayOS branding, customized wording, visual presentation and user-facing flow. The underlying installer engine will not be replaced or rebuilt.

The installation experience includes:

1. Welcome screen.
2. Language and accessibility settings.
3. Hardware compatibility assessment.
4. Installation type selection.
5. Disk and partition configuration.
6. Optional full-disk encryption recommendation and recovery-key explanation.
7. User account creation, with the first account as administrator and optional additional standard or administrator accounts.
8. Optional Developer Pack selection.
9. Installation progress with a progress indicator, the current task, concise explanatory messages and access to installation logs.
10. An installation-completion screen with a clear restart action, instructions to remove the installation USB/media, and concise first-boot guidance.

Customize the installer presentation without forking or replacing its engine. Keep installation completion predictable: do not automatically download or install updates, drivers or additional applications at this stage. Disk operations must be clearly explained and require confirmation before destructive changes.

## 11. Live USB Experience

LawreayOS will provide a full live desktop environment.

Users can boot from a USB drive and explore the operating system before installing it.

The live environment should allow users to test:

- Desktop responsiveness.
- Wi-Fi connectivity.
- Sound.
- Bluetooth.
- Display and graphics.
- File manager.
- Basic applications.
- General hardware compatibility.

A desktop shortcut labelled **Install LawreayOS** will launch the installer.

The boot menu will use Ubuntu's existing boot infrastructure with a simple LawreayOS-branded menu containing:
- Start LawreayOS Live.
- Install LawreayOS.
- Safe graphics mode.
- Memory test.

If the user makes no selection, the Live desktop will start automatically after a 10-second countdown. A manual selection cancels the countdown.

The Live session will log in automatically without requesting credentials. This applies only to the temporary Live session; installation still requires creating a normal user account. The Live session will normally be temporary. Changes may disappear after reboot unless persistence is implemented.

## 12. User Accounts, Login and Session Locking

The first account created during installation receives administrator privileges by default. Users may create additional standard or administrator accounts during setup or later through account management. A separate administrator account is not required for a single-user installation.

Planned behaviour:

- Password-protected login by default.
- Optional automatic login, which users can disable.
- Password authentication for administrative operations.
- Configurable automatic screen locking after inactivity, with a five-minute default.
- A manual screen-lock shortcut.
- Authentication required to unlock an installed user session.
- The temporary Live session follows its separate automatic-login policy.

## 13. Personal Backup and System Recovery

The first release will include an established backup application for manual and scheduled personal-file backups to external drives and supported network locations. Provide a graphical restore wizard with backup-date selection and file previews where the selected application supports those capabilities. Select and validate a maintained application rather than building a custom backup engine.

System recovery remains separate from personal-file backup. The first release will provide recovery mode, established repair tools, troubleshooting guidance, local logs and terminal access. Automatic system snapshots, restore points and rollback are not included in the first release.

## 14. Storage Requirements

The agreed installation requirements are:

- **Minimum storage: 30 GB.**
- **Recommended storage: 64 GB or more.**
- **Preferred storage: 128 GB SSD or higher.**

Additional space may be required for Windows compatibility layers, Android applications, developer tools, updates, and user files.

## 15. Development Principles

LawreayOS will follow these principles:

1. Prefer established Linux technologies over unnecessary reinvention.
2. Keep the default installation lightweight.
3. Make optional features installable when required.
4. Prioritize stability over visual effects.
5. Avoid unnecessary background services.
6. Keep security and permissions explicit.
7. Test on actual target hardware.
8. Maintain clear documentation.
9. Separate system components to simplify maintenance.
10. Build in manageable phases.

## 16. Development Roadmap\n\nThe maintained phase plan, milestone exit gates and scope guardrails are in [docs/ROADMAP.md](docs/ROADMAP.md). That document is the canonical roadmap; this README does not duplicate its phase list.\n\n## 17. Confirmed Architecture and Product Decisions

The following decisions have been confirmed during project planning. This section is the source of truth for agreed requirements. Items not listed here must not be treated as finalized.

### Platform and release model

- First-release base distribution: Ubuntu 26.04 LTS.
- Installer: Ubuntu's existing installer, configured and validated for the LawreayOS image.
- Desktop environment: heavily customized XFCE.
- Major LawreayOS releases will be based on Ubuntu LTS releases.
- Upgrades between Ubuntu LTS bases must be tested before being supported.
- Support lifetime will align with the corresponding Ubuntu LTS support period.
- LawreayOS-specific components remain the project's responsibility and require their own maintenance and security updates.
- Official release channel: stable only. No public testing or development channel is planned.
- Branding: independent LawreayOS identity, while retaining required Ubuntu and upstream attribution, trademarks and licensing notices.

### Hardware, boot and installation

- Architecture: 64-bit x86_64 only, for compatible Intel and AMD systems. No 32-bit or ARM build is planned.
- Target graphics: primarily Intel integrated graphics / Intel HD Graphics.
- Minimum RAM: 4 GB. Recommended RAM: 8 GB or more.
- Minimum storage: 30 GB. Recommended: 64 GB or more. Preferred: 128 GB SSD or higher.
- Boot support: UEFI and Legacy BIOS.
- Boot menu: simple LawreayOS-branded menu using Ubuntu's existing boot infrastructure, with Live, Install, Safe graphics and Memory test entries; default to Live after 10 seconds unless the user selects another entry.
- Live session: automatic login into the temporary Live desktop; this does not change installed-system account or login policy.
- Secure Boot: supported using established, appropriately signed boot components rather than a custom signing infrastructure.
- Filesystem choice during installation: EXT4 (recommended default) or Btrfs.
- Partitioning: both automatic and manual modes.
- Installation choices: install alongside Windows (dual boot) or replace the existing operating system.
- Destructive disk operations require clear explanations and explicit confirmation.
- Swap configuration: automatic, based on system needs; avoid blindly allocating a large fixed swap partition.
- Power management: adaptive AC/battery profiles, screen dimming and configurable idle behaviour, with manual override through established Linux power-management services.
- Graphics, Wi-Fi and Bluetooth: automatic hardware detection and configuration using supported Linux drivers and services. Hardware requiring unavailable firmware must be reported clearly.
- Unsupported hardware: provide clear diagnostics and troubleshooting guidance; do not automatically install or replace drivers.
- Printers and scanners: automatic discovery and configuration where supported, using CUPS and SANE-compatible tooling. Unsupported devices must be reported clearly.
- Multimedia: broad support for audio, microphones, Bluetooth audio and common media formats, subject to licensing and distribution requirements.
- Recovery: basic recovery mode, Live USB repair guidance, logs and common troubleshooting. Update recovery uses APT's supported repair mechanisms through a graphical assistant with an advanced terminal option. Interrupted package operations are detected on the next boot and require user-directed recovery. Automatic repair and snapshot/rollback are not committed for the first release.

### Desktop and applications

- The desktop will have an independent LawreayOS visual identity and a lightweight, macOS-inspired appearance with practical productivity conventions.
- Dark and light themes, accent customization, a simple fixed dock and restrained animations are planned.
- A custom LawreayOS Settings application will provide a unified interface while relying on existing Linux services for system operations.
- The file manager will use Thunar as its foundation, with LawreayOS appearance and workflow customizations rather than a new filesystem engine.
- Folders will open in Icon/Grid view by default; users can switch views. The navigation sidebar will be visible by default and collapsible.
- The application launcher opens centered on screen. Search covers installed applications, system settings and relevant system actions. Its empty-search view prioritizes favourites and recently used applications, with access to all installed applications. File-content indexing and universal search are excluded from the initial release. No application store is planned.
- The application manager will be a custom LawreayOS interface backed by APT. It will not implement a separate package-management engine.
- APT is the selected Linux package-management format for initial application installation. Flatpak is not included in the initial scope.
- Firefox is preinstalled as the default browser; alternative browsers can be installed later through the APT-based application manager.
- VLC is the default preinstalled media player; include a separate music player, audio recorder and webcam utility.
- Other default applications include the file manager, PDF reader, archive manager, terminal, screenshot utility, image viewer and text editor. No office suite or professional multimedia suite by default.
- The Developer Pack is optional, not part of the default installation.
- Planned application formats include .exe/.msi through Wine, .deb through APT, .AppImage through its runtime, .jar through OpenJDK, .zip through the archive manager, .apk through an Android runtime, and .sh with explicit confirmation. File extensions alone do not establish trust.
- Wine is not a security sandbox and Windows applications run with the logged-in user's permissions.
- Android integration is proposed around Waydroid, subject to hardware, kernel, graphics and memory compatibility testing. It must not be advertised as universally compatible.

### Security, accounts and updates

- Firewall enabled by default, using established Ubuntu-compatible firewall tooling; incoming connections blocked by default and outgoing connections allowed unless configured otherwise.
- Standard Linux user permissions. Applications run as the logged-in user; privileged operations require authentication. This does not provide full application sandboxing.
- The first created account is an administrator. Additional accounts are standard users by default.
- Full multi-user support with separate home directories, preferences and login sessions.
- Password login by default, with optional automatic login.
- No telemetry by default: no automatic usage analytics, hardware inventory collection, crash-report transmission or diagnostic uploads. Users may manually export and submit logs when seeking support.
- Update checks and notifications are automatic; installation remains user-controlled. Update descriptions, sizes, progress and restart requirements should be shown.
- LawreayOS-specific updates must be distinguishable from underlying Ubuntu updates.
- The static LawreayOS APT repository will be hosted on GitHub Pages; GitHub Releases will distribute versioned release artifacts. The master signing key remains offline and unavailable to CI. Routine publishing uses a separate restricted key stored as a protected GitHub Actions Environment secret, with required reviewers and deployment branch restrictions; its encrypted backup is kept offline and separately from CI. The project owner is the sole custodian of the restricted key. Rotate it annually and replace it immediately if compromise is suspected. Planned rotations use an authenticated transition with an overlap period; emergency trust-anchor changes require independent verification and explicit user acceptance. Installed systems use a dedicated APT keyring scoped to the LawreayOS repository through `Signed-By`, not global APT trust. Clients reject expired repository metadata, while installed applications remain usable offline. If the restricted key and backup are lost, use the offline master key to authorise a signed key-transition notice. If the master key is lost or compromised, establish a new trust anchor and distribute it through independently verifiable official channels; users must verify and explicitly accept the replacement. Official releases require manual approval.
- Offline-first operation is a goal for the desktop, settings, file manager, launcher and installed applications. Internet access is required for online repositories and downloads.
- The live USB will provide a full temporary desktop with an **Install LawreayOS** shortcut so users can test supported hardware before installation.

### Still requiring decisions or technical validation

- Complete the official APT repository runbooks and implementation: revocation, restricted-key recovery and key transition, emergency master-key trust reset, GitHub Actions Environment configuration, CI permissions, backup recovery testing, manual release approval, signed metadata publication, dedicated client keyring configuration, routine key-overlap handling and expired-metadata failure behaviour.
- Implement and test interrupted-update detection, graphical and terminal APT recovery paths, administrator authorization, and safe failure handling.
- Validation of GitHub Pages and GitHub Releases limits, repository size and expected download traffic.
- Detailed Ubuntu installer configuration and Secure Boot / dual-boot test matrix.
- ISO size and the precise set of packages included for offline installation.
- Exact XFCE components and applications to retain or replace.
- Whether Android runtime integration is feasible within the 4 GB minimum hardware target; this may need to be deferred or hardware-gated.
- Final recovery tooling and whether snapshots are appropriate for a later release.
- Supported hardware list and real-device compatibility test matrix.
- Detailed release engineering, quality gates and upgrade validation process.

## 17. Project Philosophy

LawreayOS is not intended to be a Linux distribution that simply changes wallpapers and icons.

It aims to provide a coherent, lightweight desktop operating system with its own identity, practical application integration, and a straightforward user experience.

The priority is to build something stable, useful, maintainable, and genuinely suitable for older computers.

**LawreayOS: Lightweight by design. Built for everyday computing.**


## 18. Project Documentation

The repository maintains detailed engineering and governance documents:

- [Agent and contributor instructions](AGENTS.md).
- [Documentation index](docs/README.md).
- [Confirmed decision register and unresolved questions](docs/DECISIONS.md).
- [Preliminary architecture and component boundaries](docs/ARCHITECTURE.md).
- [Phased roadmap and exit gates](docs/ROADMAP.md).
- [Security principles and open risks](docs/SECURITY.md).
- [Stable release and support policy](docs/RELEASE.md).
- [Testing and hardware validation strategy](docs/TESTING.md).\n- [Documentation maintenance policy](docs/DOCUMENTATION.md).\n- [Stable release readiness checklist](docs/RELEASE-CHECKLIST.md).\n- [Architecture Decision Records](docs/adr/README.md).
- [Contribution workflow](CONTRIBUTING.md).

The decision register is the canonical record of confirmed planning decisions. Proposed designs and roadmap items are not approved requirements, and documentation does not imply that a feature has been implemented or tested.

## Copyright and Ownership

LawreayOS is an independently owned personal project. Read the [Copyright and Ownership Policy](COPYRIGHT.md) before reusing project materials. Third-party components remain subject to their respective licences.


## System Monitoring and Maintenance

The first release will provide a detailed system-monitoring experience covering CPU, memory, storage, battery, running processes, network usage, hardware temperatures where supported, and resource graphs. Temperature readings must be reported as unavailable when hardware or drivers do not expose reliable sensors; do not invent readings.

The screenshot utility will support full-screen, active-window and selected-area capture. Screen recording, annotation, editing and sharing workflows are excluded from the first release.

System maintenance will include user-controlled temporary-file and trash cleanup, APT package-cache cleanup, old-kernel cleanup and disk-usage analysis. Explain what will be removed before privileged cleanup, preserve the currently running and required fallback kernels, and avoid aggressive automatic deletion or generic one-click optimization.


## Security Defaults

The host firewall will be enabled by default using Ubuntu's UFW infrastructure. Its default policy blocks unsolicited incoming connections while allowing normal outgoing connections. Firewall controls must remain understandable and use established system services.

Applications use standard Linux user and group permissions. Privileged operations require clear administrator authorization; LawreayOS will not introduce a custom permission engine or promise that ordinary Linux permissions provide application sandboxing. Sandboxing may be used selectively where supported.

LawreayOS collects no automatic telemetry, usage analytics, hardware inventories or diagnostic uploads. Essential logs remain local. Any future external diagnostic sharing must require explicit user action and consent. The no-telemetry policy must be verified against the built image before it is claimed as technically enforced.


## Account Protection and Disk Encryption

The installer will recommend full-disk encryption while allowing users to decline. It must explain the role of the encryption passphrase and recovery key, and warn that losing both may make encrypted data unrecoverable. Encryption and recovery workflows must be validated for the supported boot modes, filesystem choices and dual-boot configurations before release. Recovery secrets must not be exposed in logs or transmitted externally.


## Accessibility and Input

The first release will provide accessibility support through established Linux and XFCE technologies, including screen magnification, high-contrast options, adjustable text size, screen-reader support, keyboard navigation, visual alerts and accessibility shortcuts. Validate the selected desktop components and applications; document limitations rather than claiming unsupported capabilities.

Use familiar standard Linux/XFCE keyboard shortcuts. Preserve the separately confirmed Super-key launcher shortcut, and avoid adding a broad custom LawreayOS shortcut scheme or shortcut-remapping interface in the first release.

Provide standard touchscreen input where supported by XFCE, Linux input drivers and individual applications. Do not add a separate tablet interface, automatic desktop-mode switching, touch-specific gesture system, enlarged touch controls or a bundled on-screen keyboard in the first release.
