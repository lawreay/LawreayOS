> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Architecture

**Status:** Preliminary architecture constraints, not a final component specification.

This document separates confirmed platform choices from technologies that still require evaluation. The proposed first-bootable-image boundary, 1.0 delivery sequence and acceptance gates are defined in [MVP-SPEC.md](MVP-SPEC.md); this architecture document remains a set of constraints until the implementation choices are reviewed and approved.

## 1. Architectural direction

LawreayOS is a customized Ubuntu LTS distribution using XFCE. The project should integrate and configure existing Linux components rather than fork or recreate core operating-system infrastructure.

The intended architecture has four broad layers:

1. **Ubuntu foundation:** Linux kernel, system services, package infrastructure, drivers, security updates and boot components.
2. **Desktop layer:** XFCE and selected existing desktop utilities, configured and themed for LawreayOS.
3. **LawreayOS experience layer:** branding, settings interface, application launcher, APT-backed application manager, first-run experience and integration glue.
4. **Optional compatibility layer:** Wine and optional developer tools. Android runtime integration is excluded from 1.0 under D-114 and is a separate future feasibility project.

This is a conceptual boundary model. Exact packages and process boundaries remain unresolved.

## 2. Confirmed platform constraints

- Ubuntu 26.04 LTS base for the first release.
- Customized XFCE desktop.
- x86_64 architecture only.
- UEFI and Legacy BIOS boot support.
- Secure Boot support using established signed components.
- EXT4 and Btrfs installation choices.
- Automatic and manual partitioning.
- Windows dual-boot and erase-and-install paths.
- APT for initial Linux package management.
- Stable-only public release channel.
- Release support aligned with the corresponding Ubuntu LTS support period.

See [DECISIONS.md](DECISIONS.md) for the complete confirmed register.

## 3. Component boundaries

### Base operating system

Use Ubuntu-supported packages and services for:
- Kernel and hardware enablement.
- Boot and init.
- User and group management.
- NetworkManager and supported networking.
- BlueZ for Bluetooth.
- Audio infrastructure supplied by the selected Ubuntu base.
- Mesa and supported graphics drivers.
- Firewall tooling.
- APT and package verification.
- System authorization and privileged operations.

Do not create replacements for these services without a documented, compelling requirement.

### Desktop environment

XFCE is the confirmed desktop foundation. The project may configure panels, themes, icons, session behaviour and existing applications.

Do not assume every XFCE component must be replaced. Prefer the smallest set of customizations that delivers the desired user experience without creating a permanent fork.

### File manager

Use Thunar as the file manager foundation because it is the native lightweight file manager in the selected XFCE desktop. Customize its appearance and user-facing workflow; do not fork it or implement a separate filesystem engine. Icon/Grid view is the default folder view, with other supported views available to the user. The navigation sidebar is visible by default and collapsible. Validate that requested features such as breadcrumbs, previews, search, sorting, archive handling and file associations are supported by Thunar itself or maintained extensions before adding dependencies or custom code. Do not promise a column-browsing mode unless a maintained implementation is identified and tested.

### Panel, dock and window interaction

The confirmed desktop layout uses a top system panel for system controls, indicators and the clock, paired with a separate bottom application dock. Keep the dock fixed and lightweight, with minimal animation and running-application indicators as already specified. Window control buttons must be configurable for left- or right-side placement. Use the traditional `Alt + Tab` task switcher with window previews; a separate all-windows/workspaces overview is not part of the first-release requirement.

Implement these behaviours through XFCE configuration and maintained desktop components wherever practical. Avoid introducing a custom window manager or maintaining a fork solely to achieve visual consistency. Validate keyboard accessibility, focus behaviour, multi-monitor layout, theme consistency and resource use on the minimum hardware target.

### Window snapping and virtual workspaces

Retain conventional movable and resizable windows. Add enhanced snap layouts so users can arrange multiple windows without adopting mandatory automatic tiling. Prefer maintained XFCE-compatible components and existing window-manager capabilities; do not introduce a custom window manager solely to implement snapping.

Provide visual virtual workspaces with previews, user-defined workspace names and application grouping. Keep workspace navigation discoverable and usable with both pointer and keyboard. Advanced application-specific workspace rules and automation are outside the first-release scope.

Validate snapping across supported display resolutions, keyboard operation, focus behaviour, multi-monitor use, workspace switching, application grouping, and idle/active memory and graphics overhead on the 4 GB minimum target. Ensure the features degrade gracefully if an optional desktop component is unavailable.

### LawreayOS experience applications

Custom desktop applications should be thin clients over established system services.

For example, the application manager should request APT operations through a safe privileged boundary. It must not implement dependency resolution, package downloads or package database management independently.

A custom settings interface should delegate to supported system services and tools. It must not directly modify privileged system files without validation, authorization and error handling.

### Windows compatibility

Wine is the proposed compatibility foundation. Wine applications run with the permissions of the logged-in user and can access files available to that user. Wine must not be described as a sandbox.

The project must evaluate the maintenance cost of prefixes, file associations, dependency helpers, uninstall behaviour and application-specific workarounds before promising a broad compatibility experience.

### Android compatibility

Android runtime integration is explicitly out of scope for LawreayOS 1.0 under D-114. Do not ship Waydroid, APK execution, Android app management or Android launcher integration in the first release. Preserve Android compatibility as a future evaluation only, covering kernel support, graphics, security boundaries, hardware coverage, memory use and ongoing maintenance. No Android capability may delay the first bootable ISO.

## 4. Installer and boot architecture

The first release will retain Ubuntu's existing installer engine while customizing LawreayOS branding, wording, visual presentation and the user-facing installation flow. Do not build a custom installer engine or maintain a fork of the underlying installer.

The installer must eventually support:
- UEFI and Legacy BIOS where supported by the chosen engine.
- Secure Boot.
- EXT4 and Btrfs.
- Automatic and manual partitioning.
- Windows dual-boot and erase-and-install.
- Safe handling of EFI System Partitions and existing boot entries.
- Clear warnings and explicit confirmation before destructive disk operations.
- Offline completion of the core installation.

**Installer engine selected:** Ubuntu's existing installer. The exact configuration and supported workflows must be validated on the customized Ubuntu 26.04 LTS image before release.

The installer must present progress through a progress indicator, current task, explanatory messages and access to installation logs. After successful installation, show a completion screen with a restart action, installation-media removal instructions and concise first-boot guidance. Do not automatically download or install updates, drivers or additional applications during installation completion. The user can choose to perform those actions after reaching the installed desktop.

BitLocker, device encryption, firmware quirks and unusual partition layouts require explicit detection or clear limitations. Never promise safe dual-boot behaviour without testing.

### Boot menu and Live session

- Retain Ubuntu's existing boot infrastructure; do not create a custom bootloader.
- Present a simple LawreayOS-branded menu with Start LawreayOS Live, Install LawreayOS, Safe graphics mode and Memory test entries.
- Start the Live desktop automatically after 10 seconds if no entry is selected. A manual selection cancels the countdown.
- The Live desktop uses automatic login because it is a temporary demonstration and installation environment. This setting must not weaken the installed system's password and account policy.
- Validate menu entries, timeout behaviour, keyboard navigation, UEFI, Legacy BIOS and Secure Boot on supported test systems.

### Application launcher

The initial launcher is a centered, minimal search panel integrated with XFCE. The search field sits above favourite and recently used applications. Keep all installed applications accessible without adding categories or a dense application grid. Search is limited to installed applications, system settings and relevant system actions; file-content indexing and a universal-search daemon are out of scope.

Pressing the Super key once opens the launcher. Use existing XFCE shortcut/session infrastructure and avoid introducing a custom keyboard service. Close the launcher on `Esc`, an outside click, or application launch. Restore keyboard focus predictably when it closes.

When the search field is empty, prioritize favourites and recently used applications while retaining access to the complete installed-application list. Prefer existing desktop application metadata and lightweight usage tracking over a new indexing service. Usage history must have a clear reset path and must not collect or transmit telemetry.

Validate shortcut conflicts, keyboard-first operation, dismissal, focus restoration, accessibility, multi-monitor placement, startup responsiveness and memory use on the 4 GB minimum target. The launcher must remain usable when search providers fail; application browsing should not depend on network access.

## 5. Updates and package trust

APT is the confirmed package-management foundation. A custom application manager may present a user-friendly interface, but package trust and dependency handling remain the responsibility of established package infrastructure.

The official LawreayOS APT repository is confirmed for LawreayOS-specific packages. GitHub Pages is the selected static HTTPS host for its repository tree; GitHub Releases will publish versioned release artifacts such as ISO images, checksums, signatures and release notes. Ubuntu repositories remain the source for the Ubuntu base and upstream packages. Before production, define:
- GitHub Pages availability and the operational limits of Pages and Releases.
- Signed repository metadata and package verification.
- Keep the master repository-signing private key offline; use a separate restricted key for routine publication.
- Store the restricted routine-publishing key as a GitHub Actions Environment secret, protected by required reviewers and deployment branch restrictions.
- Keep an encrypted offline backup of the restricted key separately from CI. The project owner is the sole custodian and is responsible for access, recovery and revocation.
- Rotate the restricted key annually and replace it immediately if compromise is suspected. If the restricted key and backup are lost, use the offline master key to authorise a signed key-transition notice. If the master key is lost or compromised, establish a replacement trust anchor and distribute it through independently verifiable official channels, requiring users to verify and explicitly accept it.
- Routine package publication may use a protected CI workflow with tightly scoped access to the restricted key; untrusted pull requests and arbitrary workflows must not receive signing credentials.
- Require manual approval before official release publication. The offline master key must never be exposed to CI.
- Scope the LawreayOS repository public key through a dedicated APT keyring referenced only by the LawreayOS source using `Signed-By`; do not add it to global APT trust.
- Planned key rotation must use an authenticated transition with an overlap period for old and replacement keys. Emergency trust-anchor replacement requires independent verification and explicit user acceptance.
- APT clients must reject expired repository metadata. Offline clients may continue using installed software but must not install updates from expired metadata.
- Release metadata and supported upgrade paths.
- Rollback or recovery when an update fails.
- Separation of Ubuntu upstream updates from LawreayOS-specific updates.

Do not ship a custom update mechanism that bypasses APT trust or signature verification.

### Update recovery

APT remains responsible for package state, dependency resolution and package repair. LawreayOS should provide a thin recovery experience around those existing mechanisms:

- Detect an interrupted package operation on the next boot and guide the user to recovery.
- Use a graphical recovery assistant as the standard interface, with an advanced terminal option for users who need direct command access.
- Require administrator authorization for privileged repair operations and explain the intended action before execution.
- Do not run custom automatic repair routines or automatic filesystem rollback during startup.
- Keep the desktop usable when recovery cannot complete; report the failure and preserve diagnostic information for user-initiated support.
- A separate recovery environment and automatic snapshots/rollback remain outside the first-release scope unless validation identifies a critical need.

## 6. Offline installation media and compatibility packages

The standard installation must complete without network access. The ISO must contain the packages required to install the standard desktop and its essential system functionality. Internet access may be used for updates and additional software, but must not be a prerequisite for completing the standard installation.

The target ISO size is 4 GB maximum. This is an engineering target, not a hard constraint that overrides the offline-installation requirement. Measure the actual package set, remove unnecessary duplication and optimize compression. If essential offline functionality cannot fit within the target, document the measured size and trade-off rather than silently omitting required packages.

Selected Windows compatibility packages may be staged on the ISO for optional offline installation only if the measured package set fits the release budget without compromising the standard desktop. Wine remains optional and must not start by default. Android runtime packages, APK execution and Android app integration are excluded from the 1.0 image under D-114.

## 7. Resource and reliability constraints

The minimum target is 4 GB RAM, with 8 GB or more recommended. The default system must remain useful on the minimum target.

Avoid:
- Always-running compatibility runtimes when not needed.
- Heavy animation and compositing requirements.
- Duplicate background services.
- Installing the full developer toolchain by default.
- Loading large application indexes or previews unnecessarily.

Measure idle RAM, boot time, storage footprint, application launch performance and memory pressure on real target devices. Do not infer performance from visual design or virtual-machine results.

## 8. Open architecture decisions

- Exact package sources and repository configuration for the Ubuntu 26.04 LTS base.
- Detailed Ubuntu installer configuration and workflow validation.
- Desktop component selection and replacement strategy.
- LawreayOS application framework and implementation language.
- APT frontend privilege boundary.
- Repository hosting and availability, signing-key provisioning/custody, CI environment configuration and permissions, revocation and key-transition runbooks, metadata publication, APT client trust configuration and expiry handling, and recovery testing.
- Wine packaging and prefix lifecycle.
- Future Android compatibility feasibility after 1.0; it is not a first-release dependency.
- Exact ISO package manifest and measured image size; the 4 GB maximum is an engineering target.
- Diagnostics and telemetry policy.
- Supported hardware and firmware matrix.

### Default applications and multimedia

Firefox is preinstalled as the default browser. The installer does not offer browser selection or omission; users may install alternative browsers later through the APT-based application manager.

The default installation includes VLC Media Player, a separate music player, an image viewer, screenshot tool, audio recorder and webcam utility, alongside the file manager, PDF reader, archive manager, terminal and text editor. No office suite is installed by default. Professional video editing, audio production, image-editing suites and streaming tools remain outside the first-release default installation.

Prefer maintained, lightweight applications that integrate with XFCE rather than custom multimedia implementations. The standard installation must complete offline, so the selected default applications and their required dependencies must be available on the installation media. Validate common local media formats, codec licensing and redistribution constraints, microphone and webcam access, device permissions, and resource use on the 4 GB minimum hardware target.

## 9. Architecture decision rule

Choose the option that minimizes long-term maintenance while meeting a confirmed user requirement. Custom code must have a clear owner, tests, update path and failure strategy. If an established component solves the problem adequately, prefer integrating it over rebuilding it.



## 10. Appearance and customization

- Dark mode is the default appearance on first boot. Do not add a first-boot appearance questionnaire; the project is owner-led and the default should reflect the project's chosen design direction.
- Provide multiple built-in themes and allow users to change appearance through Settings.
- Support custom accent colours, including user-entered HEX values. Apply accents consistently across supported desktop components and controls.
- Support user-imported wallpapers alongside the built-in wallpaper collection.
- Do not include imported third-party theme packs, icon packs, cursor themes or sound themes in the first release.
- Validate readable contrast, theme consistency, persistence of preferences, accessibility and performance on the 4 GB minimum target. A custom HEX colour must not silently produce unreadable text or controls; provide contrast-aware defaults or warnings where necessary.


## 11. System monitoring and maintenance utilities

Provide a detailed monitoring interface for CPU, RAM, storage, battery, running processes, network usage and resource graphs. Temperature monitoring is conditional on supported hardware and reliable sensor access; clearly report unavailable sensors rather than showing fabricated or misleading values. Process-management actions and other privileged operations must use established system authorization mechanisms. Keep polling intervals and graph history bounded so monitoring does not become a persistent resource burden on the 4 GB minimum target.

The screenshot utility must support full-screen, active-window and selected-area capture. Screen recording, annotation, editing and sharing workflows are outside the first-release scope.

System cleanup must remain explicit and user-controlled. Support temporary-file cleanup, trash management, APT package-cache cleanup, safe old-kernel cleanup and disk-usage analysis. Before deletion, show the categories and expected impact; require authorization where needed. Never remove the running kernel or the required fallback kernel, and use supported package-management mechanisms for kernel and cache cleanup. Do not add aggressive automatic cleanup, speculative registry-style cleaners, or generic deep-optimization actions.


## 12. Security and privacy defaults

Enable the host firewall by default using Ubuntu's established UFW infrastructure. The default policy blocks unsolicited incoming connections and allows normal outgoing connections. Expose understandable controls without implementing a separate firewall engine; audit listening services and firewall behaviour on the built image.

Use standard Linux users, groups and established authorization mechanisms for privileged operations. Present clear prompts that identify the requested system change. Do not create a parallel permission model or describe standard Linux permissions as application sandboxing. Where a supported application format provides a maintained sandbox, evaluate it selectively without breaking ordinary package, developer or Wine workflows.

Do not automatically collect or transmit telemetry, usage analytics, hardware inventories, crash reports or diagnostic logs. Keep essential troubleshooting logs locally. If diagnostic sharing is added later, require an explicit user-initiated export and consent. Audit the Ubuntu base, included packages and custom components for background reporting and undisclosed network communication before claiming the policy is enforced.


## 13. Account protection, session locking and disk encryption

The first account created during installation receives administrator privileges by default. The installer may also create additional standard or administrator accounts. Users must be able to create and manage accounts after installation through established Linux account-management and authorization services. A separate administrator account is not mandatory for a single-user installation.

Installed user sessions must support configurable automatic screen locking after inactivity, with a five-minute default and a manual lock shortcut. Unlocking an installed session requires authentication. The temporary Live session has a separate policy and must not inherit the installed-session authentication assumptions.

Offer full-disk encryption during installation and recommend it, while allowing the user to decline. Explain what is encrypted, the role of the passphrase and recovery key, and the consequence of losing both: encrypted data may become unrecoverable. Do not store recovery secrets in ordinary logs or transmit them to project services. Use supported Ubuntu/Linux encryption tooling rather than a custom encryption implementation. Validate the selected encryption workflow with the supported boot modes, EXT4 and Btrfs options, dual-boot scenarios and recovery process before claiming support.

Encryption is a user choice, not a substitute for backups. The installer must not imply that LawreayOS can recover data when the required credentials and recovery material are unavailable.


## 14. Personal backup and restore

Use an established, maintained Linux backup application for manual and scheduled personal-file backups to external drives and supported network destinations. The first release must provide a graphical restore workflow with backup-date selection and file previews where supported by the chosen application. Select the application based on maintenance health, offline usability, destination support, restore reliability, resource use on the 4 GB minimum target and compatibility with the Ubuntu 26.04 LTS base. Do not build a custom backup engine or promise capabilities the selected application does not provide.

Keep personal-file backup separate from operating-system recovery. First-release system recovery consists of recovery mode, established repair tools, troubleshooting guidance, local logs and terminal access. Automatic snapshots, restore points and system rollback are out of scope for the first release. Backups must not be presented as a substitute for tested system recovery, and system recovery must not imply restoration of deleted personal files.

## Hardware compatibility, peripherals and power management

- Detect unsupported or partially supported hardware and provide clear explanations, relevant diagnostic information and practical troubleshooting guidance. Do not silently install or replace drivers; driver changes require user authorization.
- Use established Linux printing and scanning infrastructure: CUPS for printing and SANE-compatible tooling for scanning. Automatically discover and configure devices where supported, and clearly identify unsupported devices or missing drivers.
- Provide adaptive laptop power management using established Linux services. Switch between AC and battery profiles automatically, support screen dimming and configurable idle behaviour, and allow manual profile override.
- Do not build custom CPU-frequency, thermal-management or device-driver subsystems for the first release. Avoid promising compatibility beyond the tested hardware and peripheral matrix.


## 15. Accessibility, keyboard and touchscreen input

Use established Linux accessibility services and supported XFCE/application capabilities for screen magnification, high contrast, adjustable text size, screen-reader support, keyboard navigation, visual alerts and accessibility shortcuts. Select components based on compatibility with the Ubuntu 26.04 LTS base and the 4 GB minimum target. Do not claim end-to-end accessibility for an application or workflow until it has been tested; document gaps and limitations.

Use familiar Linux/XFCE keyboard shortcuts and avoid a parallel shortcut-management system. Preserve the specific Super-key launcher behaviour already defined for the application launcher, while avoiding a broad set of custom global shortcuts or a shortcut-remapping interface in the first release. Check for conflicts with firmware, desktop, application and accessibility shortcuts.

Support ordinary touchscreen input through existing Linux input drivers, XFCE and individual applications where available. Do not create a separate tablet shell or automatic desktop-mode switch. Touch-specific gesture systems, enlarged touch-only controls and a bundled on-screen keyboard are outside the first-release scope unless a concrete supported workflow requires them.
