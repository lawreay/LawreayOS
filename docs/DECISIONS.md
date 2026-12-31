> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Decision Register

> **Current direction (2026-12-29):** LawreayOS is a personal-use, learning-oriented system based on **Tiny Core Linux x86_64**. Keep the base, ISO, installed software, background services and RAM use as small as practical. Add only hardware support, networking, desktop utilities and applications the owner actually needs. Use one matching Tiny Core 64-bit extension ecosystem; never mix packages from Debian, Ubuntu, Fedora or Arch. Native Linux applications come first. Windows applications through Wine and Android applications through a suitable runtime are separate experiments, not guaranteed features. macOS application compatibility is out of scope. Former Ubuntu/Xubuntu, APT, Ubuntu installer and Ubuntu LTS plans are historical, not active build instructions. Nothing is validated until tests are recorded. See [Tiny Core evaluation](https://github.com/lawreay/LawreayOS/blob/main/docs/TINY-CORE-EVALUATION.md).

This document records decisions explicitly confirmed by the project owner. It is not a list of implemented features.

**Project status:** Tiny Core x86_64 personal-use prototype; validation pending  
**Last decision recorded:** 2026-12-29  
**Canonical overview:** [README.md](../README.md)

## Status vocabulary

- **Confirmed:** accepted direction or requirement.
- **Proposed:** suggested design, not yet approved.
- **Unresolved:** requires a decision or validation.
- **Validated:** implementation or behaviour verified with recorded evidence.

## Historical decisions from the former Ubuntu-based plan

> The entries below preserve decisions made before the project changed direction. They are retained for traceability only and do not govern the active Tiny Core build. Ubuntu base, APT, Ubuntu installer, Ubuntu LTS lifecycle and APT repository decisions are superseded for active work. Reassess hardware, desktop and security requirements against Tiny Core before implementation.

## Former confirmed decisions (historical; not active requirements)

| ID | Area | Decision | Status |
|---|---|---|---|
| D-001 | Base platform | Ubuntu LTS base with heavily customized XFCE | Confirmed |
| D-002 | Architecture | 64-bit x86_64 only; compatible Intel and AMD systems; no 32-bit or ARM build | Confirmed |
| D-003 | Boot | Support UEFI and Legacy BIOS | Confirmed |
| D-004 | Secure Boot | Support Secure Boot using established signed boot components; no custom signing chain | Confirmed |
| D-005 | Filesystems | Installer offers EXT4 and Btrfs; EXT4 is the recommended default | Confirmed |
| D-006 | Partitioning | Offer automatic and manual partitioning | Confirmed |
| D-007 | Installation target | Support installing alongside Windows and replacing the existing operating system | Confirmed |
| D-008 | Swap | Configure swap automatically based on system needs; do not blindly allocate a large fixed partition | Confirmed |
| D-009 | Power | Adaptive power management for AC and battery, with user controls | Confirmed |
| D-010 | Graphics | Automatic graphics detection and configuration using supported Linux drivers and services | Confirmed |
| D-011 | Connectivity | Automatic Wi-Fi and Bluetooth detection/configuration; report missing firmware clearly | Confirmed |
| D-012 | Multimedia | Broad audio, microphone, Bluetooth audio and common media-format support, subject to licensing and distribution requirements | Confirmed |
| D-013 | Recovery | Basic recovery mode, Live USB repair guidance, logs and troubleshooting; automatic snapshots/rollback are not committed for the first release | Confirmed |
| D-014 | Firewall | Firewall enabled by default; block unsolicited incoming connections by default and allow outgoing connections unless configured otherwise | Confirmed |
| D-015 | Permissions | Standard Linux permissions; applications run as the logged-in user; privileged operations require authentication; this is not full application sandboxing | Confirmed |
| D-016 | Account roles | First created account is administrator; additional accounts are standard users by default | Superseded by D-100 |
| D-017 | Multi-user | Separate user accounts, home directories, preferences and login sessions | Confirmed |
| D-018 | Package management | APT is the initial Linux package-management system; Flatpak is out of initial scope | Confirmed |
| D-019 | Application manager | Custom LawreayOS application-management interface backed by APT, not a new package engine | Confirmed |
| D-020 | Release base | Major releases based on Ubuntu LTS versions; upgrades between LTS bases must be tested before support | Confirmed |
| D-021 | Support lifetime | Align the LawreayOS release support period with the corresponding Ubuntu LTS support period; LawreayOS-specific components need separate maintenance | Confirmed |
| D-022 | Branding | Independent LawreayOS identity, retaining required upstream attribution, trademark and licensing notices | Confirmed |
| D-023 | Release channel | Stable releases only; no public testing or development channel planned | Confirmed |
| D-024 | Login | Password login by default; optional automatic login, which users can disable | Confirmed |
| D-025 | Hardware floor | 4 GB RAM minimum; 8 GB or more recommended | Confirmed |
| D-026 | Storage floor | 30 GB minimum; 64 GB or more recommended; 128 GB SSD or higher preferred | Confirmed |
| D-027 | Target graphics | Primarily Intel integrated graphics / Intel HD Graphics | Confirmed |
| D-028 | Browser | Firefox is preinstalled by default; during setup users may keep Firefox, choose another supported browser or skip browser installation | Superseded by D-090 |
| D-029 | Default applications | Firefox browser and VLC media player, plus file manager, PDF reader, archive manager, terminal, screenshot utility, image viewer and text editor; no office suite by default | Confirmed |
| D-030 | Developer Pack | Optional, not installed by default | Confirmed |
| D-031 | Live USB | Full temporary live desktop with an Install LawreayOS shortcut | Confirmed |
| D-032 | Offline-first | Desktop and installed local functionality should work offline; repositories and downloads require connectivity | Confirmed |

## Additional confirmed product behaviour

| ID | Area | Decision | Status |
|---|---|---|---|
| D-033 | Windows compatibility | Balanced Windows application compatibility target using Wine as the primary compatibility layer, with app-specific prefixes and configuration, Winetricks support, compatibility checks and removal support where practical; no universal compatibility guarantee | Confirmed |
| D-034 | Android integration | Android application integration remains a future product direction, but Android runtime, APK execution and Android app management are explicitly excluded from LawreayOS 1.0 under D-114 | Future requirement; excluded from 1.0 |
| D-035 | File formats | Plan handlers for EXE, MSI, DEB, AppImage, JAR, ZIP and SH files using appropriate runtimes/tools and explicit execution safeguards. APK handling is excluded from 1.0 under D-114 | Confirmed with APK superseded for 1.0 |
| D-036 | Application launcher | Earlier launcher direction included categories and recognition of Linux, Windows, Java and Android applications. Its category-based layout is superseded by D-084; Android recognition is excluded from 1.0 by D-114. Current 1.0 launcher requirements are defined by D-079 through D-084 and the installed applications actually present | Partially superseded |
| D-037 | File manager | Use an existing lightweight file manager as the base for a macOS-inspired experience; do not build a new filesystem engine | Confirmed |
| D-038 | Settings | Provide a custom LawreayOS Settings interface that delegates operations to existing Linux services | Confirmed |
| D-039 | Browser | Preinstall Firefox by default while allowing users to choose another supported browser or skip browser installation during setup | Superseded by D-090 |
| D-040 | Default software | Include core desktop utilities; no office suite by default | Confirmed |
| D-041 | Developer Pack | Provide an optional Developer Pack rather than installing the development toolchain by default | Confirmed |
| D-042 | Updates | Check for updates and notify automatically, while leaving installation under user control; show descriptions, sizes, progress and restart requirements | Confirmed |
| D-043 | Live environment | Provide a full temporary live desktop with an Install LawreayOS shortcut and allow users to test supported hardware before installation | Confirmed |
| D-044 | Offline use | Core desktop and already-installed local applications should remain usable offline; online repositories and downloads require connectivity | Confirmed |
| D-045 | Ownership and permissions | LawreayOS is declared by its owner, Lawrence Phuka Chikapa, as an independent personal project, not owned or affiliated with an institution or organisation. The GitHub repository remains public. No blanket open-source licence is granted to original LawreayOS materials; public GitHub platform permissions and third-party licences remain applicable. | Confirmed; subject to verification of any pre-existing employment, funding or institutional IP obligations |
| D-046 | Privacy and telemetry | No telemetry by default. LawreayOS must not automatically collect or transmit usage analytics, hardware inventories, crash reports or diagnostic logs. Users may manually export and submit diagnostic logs when requesting support. | Confirmed |
| D-047 | First-release base | The first LawreayOS release will be based on Ubuntu 26.04 LTS. The project must validate its customized XFCE image against the 4 GB minimum RAM target before making that hardware requirement a release claim. | Confirmed; performance validation required |
| D-048 | Installer engine | Use Ubuntu's existing installer for the first release rather than Calamares or a custom installer. Validate all required installation workflows against the customized Ubuntu 26.04 LTS image. | Confirmed; workflow validation required |
| D-049 | LawreayOS package distribution | Maintain an official LawreayOS APT repository for LawreayOS-specific packages. Continue using Ubuntu repositories for the Ubuntu base and upstream packages. Repository metadata and packages must be authenticated and verified through APT. | Confirmed; operational design required |
| D-050 | Repository hosting | Use GitHub Pages to serve the static LawreayOS APT repository over HTTPS. Use GitHub Releases for versioned release artifacts such as ISO images, checksums, signatures and release notes. Validate hosting limits, publication workflow, repository indexing and signed-metadata verification before production. | Confirmed; capacity and workflow validation required |
| D-051 | Repository signing keys | Keep the master repository-signing private key offline. Use a separate, restricted signing key for routine repository publication. Define secure provisioning, access controls, rotation, revocation, backup and recovery procedures before production. | Confirmed; operational design required |
| D-052 | Repository publishing authority | Use a protected CI workflow to publish routine LawreayOS packages with the restricted signing key. Require manual approval for official releases. The offline master key must never be available to CI. | Confirmed; workflow security design required |
| D-053 | Restricted signing-key access | Store the restricted routine-publishing key as a GitHub Actions Environment secret, protected by required reviewers and deployment branch restrictions. | Confirmed; environment configuration required |
| D-054 | Signing-key backup and recovery | Keep an encrypted offline backup of the restricted signing key, stored separately from the CI environment; document recovery, access control and revocation procedures. | Confirmed; operational procedure required |
| D-055 | Signing-key rotation | Rotate the restricted publishing key annually and replace it immediately if compromise is suspected. | Confirmed; rotation procedure required |
| D-056 | Signing-key custody | The project owner is the sole custodian of the restricted publishing key and its recovery process, and is responsible for approving official publishing, recovery, rotation and revocation. | Confirmed |
| D-057 | Restricted-key recovery | If the restricted publishing key and its offline backup are lost or unusable, generate a replacement key and publish a signed key-transition notice using the trusted offline master key. | Confirmed; transition procedure and test required |
| D-058 | Master-key compromise or loss | If the offline master key is lost or compromised, perform an emergency trust reset: establish a new master key and distribute it through independently verifiable official channels, including the project website and GitHub repository. Users must verify and explicitly accept the new trust anchor; a GitHub publication alone is not sufficient proof of authenticity. | Confirmed; trust-reset procedure and test required |
| D-059 | Signing-key transition policy | Planned routine signing-key rotations must transition automatically through the existing authenticated repository, retaining old and replacement keys during a defined transition period before retiring the old key. Emergency trust-anchor replacements require explicit user acceptance and independent verification; they must never be silently accepted. | Confirmed; client behaviour and transition procedure require implementation and testing |
| D-060 | APT key isolation | Store LawreayOS repository public keys in a dedicated APT keyring and scope that keyring only to the official LawreayOS repository using APT's `Signed-By` mechanism. Do not add LawreayOS keys to the global APT trusted key store. | Confirmed; repository configuration and client validation required |
| D-061 | Expired repository metadata | APT clients must reject expired repository metadata. If a device is offline or cannot reach the repository after cached metadata expires, updates must fail safely while installed applications and local system functionality remain available. Do not provide a routine offline override that bypasses expiry validation. | Confirmed; expiry behaviour and user-facing errors require testing |
| D-062 | Failed update recovery | Use APT's established package repair and dependency recovery mechanisms. Show clear errors and recovery instructions; do not create custom automatic repair routines. Defer a dedicated recovery environment beyond the first release unless validation identifies a critical need. | Confirmed; recovery guidance and failure paths require implementation and testing |
| D-063 | Interrupted update recovery | Detect interrupted package operations on the next boot and guide the user through APT recovery. Do not automatically run repair commands or roll back the system during startup. | Confirmed; detection and recovery flow require implementation and testing |
| D-064 | Recovery interface | Provide a graphical recovery assistant as the standard path, with an advanced terminal option. Both paths must use supported APT recovery mechanisms and require administrator authorization for privileged actions. | Confirmed; interface, authorization and command handling require implementation and testing |

| D-065 | Boot menu | Use a simple LawreayOS-branded boot menu on Ubuntu's existing boot infrastructure, offering Start LawreayOS Live, Install LawreayOS, Safe graphics mode and Memory test. | Confirmed; boot configuration and hardware validation required |
| D-066 | Live boot default | Automatically start the Live desktop after a 10-second countdown when the user makes no selection; a manual selection cancels the countdown. | Confirmed; boot behaviour requires implementation and testing |
| D-067 | Live session login | Automatically log in to the temporary Live desktop without requesting credentials. Installed-system account creation and login security remain unchanged. | Confirmed; session configuration and security validation required |
| D-068 | Offline installation | The standard installation must complete without an internet connection. The ISO must contain all packages required for the standard installation; internet access remains optional for updates and additional software. | Confirmed; offline installation must be validated |
| D-069 | ISO size ceiling | Use 6 GB as the maximum engineering ceiling for the first-release ISO, not as a target size or permission to add unnecessary packages. Keep the image as small as practical while including all packages required for standard offline installation; measure the actual package set and optimize before release. | Confirmed; image-size measurement required |
| D-070 | Offline compatibility packages | Make selected Windows compatibility packages available on the installation media for optional offline installation, subject to the measured ISO budget. Android runtime and APK support are excluded from 1.0 under D-114; no Android packages or runtime are required on the 1.0 ISO. | Confirmed; Windows package selection and ISO impact require validation; Android portion superseded |
| D-071 | Desktop panel and dock layout | Use a top system panel for system controls, indicators and the clock, with a separate bottom application dock. | Confirmed; XFCE configuration and usability validation required |
| D-072 | Window control placement | Let users choose whether window controls appear on the left or right side of window title bars. | Confirmed; configuration implementation and theme consistency require validation |
| D-073 | Window switching | Use the traditional `Alt + Tab` task switcher with window previews. A separate visual overview of all windows and workspaces is not required for the first release. | Confirmed; shortcut behaviour and preview usability require validation |

| D-074 | Default browser | Firefox is preinstalled and ready to use by default. During installation, users may keep Firefox, choose another supported browser, or skip browser installation. | Superseded by D-090 |
| D-075 | Default media player | VLC Media Player is the preinstalled default media player, prioritizing broad media-format support and ease of use. | Confirmed; offline codec availability and resource use require validation |

| D-076 | File manager foundation | Use Thunar, the lightweight XFCE file manager, as the base and customize its appearance and workflow rather than building a new filesystem engine. | Confirmed; customization scope and compatibility require validation |
| D-077 | Default folder view | Use Icon/Grid view as the default folder view, while keeping other supported views available. | Confirmed; view switching and persistence require validation |
| D-078 | File manager sidebar | Show the navigation sidebar by default and allow users to collapse or restore it. | Confirmed; behaviour and layout require usability validation |

| D-079 | Application launcher presentation | Open the application launcher centered on screen, with search as its primary interaction. | Confirmed; layout and keyboard/focus behaviour require validation |
| D-080 | Launcher search scope | Search installed applications, system settings and relevant system actions. Do not include file-content indexing or universal search in the initial release. | Confirmed; search providers, permissions and resource use require validation |
| D-081 | Launcher empty state | When the search field is empty, prioritize favourite and recently used applications, while keeping the complete installed-application list accessible. | Confirmed; favourites, usage history, privacy and reset behaviour require validation |
| D-082 | Launcher keyboard shortcut | Pressing the Super key once opens the centered application launcher. Use existing XFCE shortcut/session infrastructure and avoid conflicts rather than introducing a custom keyboard service. | Confirmed; shortcut registration, event handling and conflicts require validation |
| D-083 | Launcher dismissal | Close the launcher when the user presses `Esc`, clicks outside it, or launches an application. | Confirmed; dismissal, focus restoration and launch behaviour require validation |
| D-084 | Launcher visual layout | Use a minimal search panel with the search field at the top and favourite and recently used applications below. Do not add application categories or a dense application grid to the initial launcher. | Confirmed; layout, accessibility and 4 GB target performance require validation |

| D-085 | Window snapping | Retain traditional movable and resizable windows, and add enhanced snap layouts for arranging multiple windows. Do not require automatic tiling. Prefer existing XFCE-compatible components over a custom window manager. | Confirmed; snapping behaviour, keyboard access and resource use require validation |
| D-086 | Virtual workspaces | Provide visual virtual workspaces with previews, user-defined names and application grouping. Defer advanced application-specific workspace automation from the first release. | Confirmed; workspace navigation, application grouping and performance require validation |

| D-087 | Default appearance | Use dark mode as the default appearance on first boot. Do not add a first-boot appearance questionnaire; appearance changes remain available in Settings. | Confirmed; theme consistency and readability require validation |
| D-088 | Accent colour customization | Allow fully customizable desktop accent colours, including user-entered HEX values, and apply them consistently across supported desktop components. | Confirmed; contrast, persistence and component coverage require validation |
| D-089 | Themes and wallpapers | Provide multiple built-in themes and support user-imported wallpapers. Defer imported third-party theme packs, icon packs, cursor themes and sound themes from the first release. | Confirmed; theme switching, wallpaper handling and resource use require validation |
| D-090 | Browser installation policy | Preinstall Firefox as the default browser. Do not offer browser selection or browser omission during installation; users may install alternative browsers later through the APT-based application manager. This supersedes D-028, D-039 and D-074. | Confirmed; package availability and post-install browser installation require validation |
| D-091 | Office applications | Do not preinstall an office suite in the first release. Users may install LibreOffice or alternatives later through the package manager. This reaffirms the existing default-applications policy in D-029. | Confirmed; package availability requires validation |
| D-092 | Everyday multimedia applications | Include a media player, music player, image viewer, screenshot tool, audio recorder and webcam utility in the default installation. Keep professional video editing, audio production, image-editing suites and streaming tools out of the default installation. | Confirmed; package selection, offline availability, licensing and resource use require validation |

| D-093 | System monitoring | Provide detailed monitoring for CPU, RAM, storage, battery, running processes, network usage, supported hardware temperatures and resource graphs. | Confirmed; sensor coverage, permissions and 4 GB target resource use require validation |
| D-094 | Screenshot utility | Support full-screen, active-window and selected-area screenshots. Defer screen recording, annotation, editing and sharing workflows from the first release. | Confirmed; capture modes, shortcuts and output handling require validation |
| D-095 | System cleanup | Provide user-controlled cleanup for temporary files, trash and APT package cache, plus old-kernel cleanup and disk-usage analysis. Do not add aggressive automatic deletion or deep optimization. | Confirmed; safe deletion rules, privilege boundaries and recovery safeguards require validation |

| D-096 | Default firewall policy | Enable the host firewall by default using Ubuntu's UFW infrastructure. Block unsolicited incoming connections and allow normal outgoing connections; do not build a custom firewall engine. | Confirmed; firewall defaults, service exposure and usability require validation |
| D-097 | Application permissions | Use standard Linux user and group permissions, with clear administrator authorization for privileged operations. Do not create a custom permission system; use sandboxing selectively where supported. | Confirmed; authorization flows and any selected sandbox integrations require validation |
| D-098 | Telemetry and diagnostics | Do not automatically collect or transmit usage analytics, hardware inventories, crash reports or diagnostic data. Keep essential logs local; any external diagnostic sharing requires explicit user action and consent. | Confirmed; base-image services and network activity require audit and validation |
| D-099 | Automatic screen locking | Provide configurable automatic screen locking after inactivity, with a 5-minute default and a manual lock shortcut. Unlocking an installed user session requires authentication; the temporary Live session remains governed by its separate policy. | Confirmed; timeout, lock/unlock and session behaviour require validation |
| D-100 | Account creation | The first account created during installation is an administrator by default. Allow additional standard or administrator accounts during setup or later through account management. Do not require a separate administrator account for a single-user installation. This supersedes D-016's default role for additional accounts. | Confirmed; installer and account-management flows require validation |
| D-101 | Full-disk encryption | Recommend full-disk encryption during installation but allow users to decline. Explain passphrase and recovery-key responsibilities; losing both may make encrypted data unrecoverable. Validate encryption and recovery across supported boot modes and filesystem configurations. | Confirmed; installer integration and recovery workflows require validation |

| D-102 | Personal-file backup application | Include an established, maintained backup application for manual and scheduled personal-file backups to external drives and supported network locations. Do not build a custom backup engine. | Confirmed; application selection, backup/restore reliability and destination support require validation |
| D-103 | First-release system recovery | Provide recovery mode, established repair tools, troubleshooting guidance, logs and terminal access. Defer automatic snapshots, restore points and system rollback from the first release. Keep personal-file backups separate from operating-system recovery. | Confirmed; recovery paths and documentation require validation |
| D-104 | Personal-file restore experience | Provide a graphical restore wizard with backup-date selection and file previews, using the selected established backup application where its supported interfaces allow. Do not build a separate custom restore engine or promise unsupported capabilities. | Confirmed; date selection, previews, selective restore and recovery reliability require validation |

| D-105 | Unsupported hardware guidance | Detect unsupported or partially supported hardware and provide clear explanations, diagnostic information and practical troubleshooting suggestions. Do not automatically install or replace drivers in the first release; driver changes remain user-authorized. | Confirmed; hardware detection coverage and guidance require validation |
| D-106 | Printer and scanner support | Provide automatic printer and scanner detection and configuration through established Linux infrastructure, primarily CUPS for printing and SANE-compatible tooling for scanning. Report unsupported devices clearly; do not promise universal compatibility. | Confirmed; device discovery, driver availability and supported hardware require validation |
| D-107 | Adaptive laptop power management | Provide automatic AC/battery power profiles, screen dimming and configurable idle behaviour, with manual override. Use established Linux power-management services rather than custom CPU or thermal tuning. | Confirmed; profile transitions, battery behaviour and hardware coverage require validation |

| D-108 | Installer presentation | Retain Ubuntu's existing installer engine while customizing LawreayOS branding, wording, visual presentation and user-facing installation flow. Do not build a custom installer engine. | Confirmed; customization scope and supported workflows require validation |
| D-109 | Installation progress feedback | Show a progress indicator, current installation task, explanatory messages and access to installation logs. | Confirmed; progress accuracy, log access and usability require validation |
| D-110 | Installation completion experience | Show successful completion, a clear restart option, instructions to remove installation media and concise first-boot guidance. Do not automatically download or install updates, drivers or additional applications during completion. | Confirmed; restart, media-removal guidance and first-boot handoff require validation |


| D-111 | Accessibility support | Provide screen magnification, high contrast, adjustable text size, screen-reader support, keyboard navigation, visual alerts and accessibility shortcuts using established Linux technologies. Validate actual support in selected XFCE components and applications; do not promise unimplemented capabilities. | Confirmed; component compatibility and accessibility validation required |
| D-112 | Keyboard shortcut policy | Use familiar standard Linux/XFCE keyboard shortcuts. Preserve the separately confirmed Super-key launcher mapping in D-082, but do not introduce a broad custom LawreayOS shortcut scheme or shortcut-remapping interface in the first release. | Confirmed; shortcut conflicts and keyboard accessibility require validation |
| D-113 | Touchscreen support | Provide standard touchscreen input where supported by XFCE, Linux input drivers and individual applications. Defer touch-specific gestures, enlarged controls, an on-screen keyboard, tablet mode and automatic interface switching from the first release. | Confirmed; representative touchscreen compatibility requires validation |
| D-114 | Android runtime scope | Defer Android runtime implementation from LawreayOS 1.0. Do not include APK execution, Android app management or Android launcher integration in the first release. Preserve Android compatibility as a future feature for separate feasibility evaluation covering kernel, graphics, security, hardware, memory and ongoing maintenance. Android integration must not delay the first working ISO. | Confirmed; 1.0 exclusion |
| D-115 | First image build prototype | Approve Option A only as a bounded prototype: use the official Xubuntu Minimal 26.04.1 AMD64 image and a reviewed, pinned livefs-editor revision. The first gate is a no-op/round-trip integrity test; only if it passes may a minimal harmless customization be attempted. If desktop ISO compatibility or integrity fails, stop and evaluate Option B (Canonical livecd-rootfs). This does not approve a permanent production build toolchain, full LawreayOS image customization or stable release build. | Confirmed; prototype authorization only; validation pending |

## Current confirmed direction (2026-12-29)

| ID | Area | Decision | Status |
|---|---|---|---|
| D-116 | Foundation | Use Tiny Core Linux as the active LawreayOS foundation direction, targeting a fully 64-bit x86_64 userspace and matching Tiny Core extensions. Verify exact release and image variant before use. | Confirmed direction; validation pending |
| D-117 | Purpose | Prioritize a personal-use system for the owner's hardware and learning. Public general-purpose distribution support is not a current goal. | Confirmed |
| D-118 | Resource policy | Minimize ISO size, installed storage, idle RAM, background services and package count. Add only software required by the owner's workflows and measure its cost. | Confirmed |
| D-119 | Package ecosystem | Use Tiny Core's native x86_64 extension ecosystem and matching kernel modules. Do not mix foreign distribution packages. | Confirmed |
| D-120 | Compatibility | Native Linux applications first. Windows via Wine and Android via a suitable runtime are separate feasibility experiments. macOS application compatibility is out of scope. No universal compatibility guarantee. | Confirmed direction; validation pending |
| D-121 | Networking | Ethernet and Wi-Fi on the owner's reference hardware are core usability requirements. Select matching drivers, firmware and tools after hardware inspection. | Confirmed requirement; implementation pending |
| D-122 | Desktop | Start with the desktop supplied by the selected Tiny Core image. Do not install XFCE or another heavier desktop unless measured usability justifies its resource cost. | Confirmed direction; validation pending |
| D-123 | Sequence | Complete baseline boot, branded remaster, persistence and networking before Wine or Android experiments. | Confirmed |
| D-124 | Desktop implementation approach | Use established open-source projects for file management, taskbar/panel, window management, application menu and process monitoring. Integrate and brand existing software; do not write replacement desktop applications from scratch. Specific components remain proposals until Tiny Core 16.2 compatibility, dependency cost and runtime behaviour are validated. | Confirmed approach; component selection and validation pending |\n| D-125 | RAM policy | Do not enforce a 4 GB minimum RAM requirement or any other arbitrary hardware memory floor. Keep the system lightweight and test usability on lower-memory machines. Publish recommended RAM figures only after repeatable measurements of the actual base system and common workloads. | Confirmed; low-memory performance validation pending |

## Proposed or unresolved items

The following are not approved decisions:

- Detailed configuration, branding implementation and validation of Ubuntu's existing installer, including supported installation workflows and offline installation.
- Detailed official repository operations, including GitHub Actions Environment protections, annual rotation, revocation, encrypted offline backup/recovery, metadata publication and operational runbooks. Signing-key custody, key-transition policy, APT key isolation, expired-metadata rejection, restricted-key recovery and master-key emergency trust reset are decided, but their procedures and client behaviour remain to be implemented and tested.
- Validation of GitHub Pages and GitHub Releases limits, publication automation, repository size and expected download traffic.

- Exact ISO package manifest and measured image size; the 6 GB maximum is an engineering ceiling, not a target size or justification for unnecessary packages.
- Exact XFCE components and default application selections.
- Future Android compatibility feasibility, including Waydroid or alternatives, after the first working ISO; this is not a 1.0 dependency.
- Windows application compatibility scope and validation matrix.
- Detailed launcher implementation and XFCE shortcut integration; settings implementation choices and remaining dock integration details.
- Supported hardware list and test matrix.
- Release engineering, quality gates and upgrade validation details.

## Change procedure

When a decision changes:
1. Preserve the previous decision in a short history note or mark it superseded.
2. Record the new decision and the date it was confirmed.
3. Update README.md and any affected design documents.
4. Identify compatibility, migration and maintenance consequences.
5. Do not silently rewrite a confirmed decision based on an unapproved suggestion.
