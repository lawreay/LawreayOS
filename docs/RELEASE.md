> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Release and Support Policy

**Status:** Confirmed release direction with operational details still open.

## 1. Release model

Confirmed:
- Major LawreayOS releases will be based on Ubuntu LTS releases.
- Upgrades between LTS bases must be tested before LawreayOS supports them.
- LawreayOS support lifetime will align with the corresponding Ubuntu LTS support period.
- LawreayOS will publish stable releases only.
- There is no planned public testing or development channel.

The first-release base is Ubuntu 26.04 LTS.

## 2. Support responsibility

Using an Ubuntu LTS base does not automatically maintain LawreayOS-specific software.

The project must maintain and security-fix its own components, including any custom settings interface, application manager, launcher integration, installer customizations, themes or system utilities that it distributes.

Before a release is announced, publish:
- The upstream Ubuntu LTS base and its relevant support dates.
- The LawreayOS release support end date.
- Which components are maintained by Ubuntu and which are maintained by LawreayOS.
- Known exceptions and any packages with shorter support windows.

Do not advertise a support date beyond what the project can actually sustain.

## 3. Stable-only policy

Only tested, approved changes should reach users through the official stable channel.

Development builds may be used privately by maintainers for engineering and quality assurance, but this does not create a public release channel.

## 4. Updates

The intended user experience is:
- Automatic update checks and notifications.
- User-controlled installation.
- Clear update descriptions and sizes.
- Visible progress and errors.
- Restart notice when required.
- Clear distinction between Ubuntu updates and LawreayOS-specific updates.
- Use APT's supported recovery mechanisms for failed package operations, with clear errors and user-directed recovery instructions.
- Detect interrupted package operations on the next boot and guide users through recovery rather than automatically repairing or rolling back the system.
- Provide a graphical recovery assistant with an advanced terminal option; privileged actions require administrator authorization.

The repository hosting direction is confirmed: GitHub Pages will serve the static LawreayOS APT repository, while GitHub Releases will distribute versioned release artifacts. The master repository-signing private key must remain offline; a separate restricted signing key will be used for routine repository publication. The restricted key will be stored as a GitHub Actions Environment secret behind required reviewers and deployment branch restrictions, with an encrypted offline backup stored separately from CI. Rotate it annually and replace it immediately if compromise is suspected. Routine package publication will use a protected CI workflow with tightly scoped signing access. Official releases require manual approval. The owner is the sole custodian of the restricted key. If that key and its backup are lost, replace it through a signed transition notice authorised by the offline master key. If the master key is lost or compromised, establish a new trust anchor and distribute it through independently verifiable official channels; users must verify and explicitly accept it. Routine planned rotations must use an authenticated transition with a defined overlap period; emergency trust-anchor changes require independent verification and explicit user acceptance. Installed systems must use a dedicated APT keyring scoped to the LawreayOS repository with `Signed-By`, and must reject expired repository metadata. Detailed revocation, transition and trust-reset runbooks, recovery tests, CI permissions, repository metadata and hosting-capacity validation remain to be completed.

## 5. LTS upgrades

A new Ubuntu LTS base does not automatically mean an immediate supported LawreayOS upgrade.

Before enabling an upgrade path, test:
- Supported starting release and target release.
- Package and configuration migrations.
- Desktop and login behaviour.
- Bootloader and Secure Boot behaviour.
- Network, graphics, audio and power management.
- User data preservation.
- Recovery from interrupted or failed upgrades.
- LawreayOS-specific components and third-party integrations.

Publish only upgrade paths that have passed the defined test matrix.

## 6. Boot and Live environment validation

Before publishing a stable ISO, validate the boot experience on supported firmware configurations:
- The menu offers Live, Install, Safe graphics and Memory test entries.
- The Live entry starts automatically after the 10-second timeout when no selection is made.
- Manual selection cancels the timeout and starts the chosen entry.
- Keyboard navigation and timeout behaviour work under UEFI and Legacy BIOS.
- Secure Boot behaviour is tested on supported configurations.
- The Live desktop logs in automatically, while the installed system still requires the account and login configuration selected during installation.
- The installer shortcut is present and launches the supported Ubuntu installer.

A successful virtual-machine boot is not sufficient evidence for firmware, graphics or hardware compatibility.

## 6A. Installer experience validation

Before publishing a stable ISO, verify that the Ubuntu installer engine is retained and that LawreayOS branding, wording, visual presentation and user-facing flow are applied without an unsupported fork or replacement engine. Validate the customized flow across supported UEFI and Legacy BIOS, Secure Boot, offline installation, filesystem choices, encryption, dual-boot and destructive-install paths.

During installation, verify that the progress indicator reflects the actual current task, explanatory messages remain accurate, and users can access useful installation logs. On successful completion, verify that the screen clearly offers restart, explains when and how to remove the installation media, and provides concise first-boot guidance. Confirm that completion does not silently download or install updates, drivers or additional applications. Test failed and interrupted installations so the UI does not report success prematurely.

## 7. Offline installation and ISO size validation

The standard installation must complete without an internet connection. The release ISO must include every package required to complete the standard installation; optional downloads and update retrieval may require connectivity.

The target ISO size is 4 GB maximum. Treat this as an engineering target rather than an absolute release gate if meeting it would remove essential offline installation functionality. Before release:
- Build the ISO from a documented package manifest.
- Measure the final compressed ISO size.
- Verify standard installation with networking disabled from boot through first successful login.
- Verify that optional compatibility packages included on the media can be installed without network access.
- Record any justified deviation from the 4 GB target and the reason for it.

Selected Windows and Android compatibility packages are intended to be available on the ISO for offline installation, but their runtimes remain optional and must not start by default. Validate Wine installation and basic lifecycle behaviour offline. Do not advertise Android runtime compatibility until a specific runtime has passed kernel, graphics, memory and supported-hardware testing; Waydroid remains a candidate, not a confirmed implementation.

## 8. Desktop experience validation

Before publishing a stable ISO, validate the configured XFCE desktop:
- The top system panel and bottom application dock appear in the intended positions and remain usable at supported display resolutions.
- Window control placement can be changed between left and right and remains consistent across supported window themes.
- `Alt + Tab` displays open-window previews and supports reliable keyboard navigation, including when multiple applications and workspaces are active.
- Dock and panel behaviour remains responsive on the 4 GB minimum target; visual effects must not introduce unacceptable memory or graphics overhead.
- Multi-monitor, display scaling, focus and accessibility behaviour are checked on representative hardware.

A visual match in a screenshot is not sufficient evidence of usability or performance.

## 9. Release artifacts

The release process should eventually publish:
- ISO image.
- Cryptographic checksum.
- Authenticity/signature verification instructions.
- Release notes and known issues.
- Supported hardware and installation limitations.
- Support lifecycle information.

The signing-key policy is confirmed, but the GitHub Actions Environment, reviewer rules, branch restrictions, rotation automation/runbook, backup recovery test, artifact-signing details and manual release-approval workflow must be configured and validated. GitHub Pages and GitHub Releases capacity and workflow limits must also be validated before production distribution.


## 10. Default applications and multimedia validation

Before publishing a stable ISO, verify that Firefox is installed and usable by default without network access, and confirm that the installer does not present browser selection or omission. Verify that alternative browsers can be installed after setup through the APT-based application manager.

Confirm that VLC Media Player, a separate music player, image viewer, screenshot tool, audio recorder and webcam utility are installed and launch correctly. Test local audio and video playback, common supported formats, screenshot capture, audio recording and webcam access without network connectivity. Confirm that the standard application set and required dependencies are present on the offline installation media.

Verify that no office suite, professional video-editing application, audio-production suite, image-editing suite or streaming tool is installed by default. Review codec and application licensing/redistribution requirements, microphone and camera permissions, package maintenance status, memory use on the 4 GB minimum target, and the resulting ISO-size impact.


## 11. File manager validation

Before publishing a stable ISO, verify that Thunar is the configured default file manager and launches correctly from the desktop, launcher and common file-opening workflows. Confirm that folders open in Icon/Grid view, that users can switch to other supported views, and that the navigation sidebar is visible by default and can be collapsed and restored. Validate navigation, favourites/bookmarks, breadcrumbs, search, sorting, previews, archive extraction and file associations on the minimum hardware target. Treat column-style browsing as uncommitted unless a maintained Thunar extension or alternative implementation is selected and tested. Avoid a custom filesystem engine or an unmaintained Thunar fork.


## 12. Application launcher validation

Before publishing a stable ISO, verify that pressing the Super key once opens the centered launcher without conflicting with existing XFCE shortcuts or session behaviour. Confirm the minimal layout places the search field above favourites and recently used applications, with all installed applications accessible and no category navigation or dense app grid. Confirm that search returns installed applications, system settings and relevant system actions without requiring network access. Verify that `Esc`, clicking outside, and launching an application each close the launcher. Test keyboard navigation, focus restoration, accessibility, multi-monitor behaviour and graceful operation when a search provider is unavailable. Measure launch responsiveness and memory use on the 4 GB minimum target. Confirm that the first release does not introduce file-content indexing or a background universal-search service, and document how users can clear or reset recent-application history.


## 13. Window snapping and workspace validation

Before publishing a stable ISO, verify that conventional windows remain movable and resizable and that enhanced snap layouts arrange multiple windows predictably. Test pointer and keyboard interaction, focus handling, supported screen resolutions, and multi-monitor behaviour. Confirm that virtual workspaces provide visible previews, editable names and application grouping, and that users can switch between workspaces reliably. Advanced application-specific workspace automation is not required for the first release. Measure memory and graphics overhead on the 4 GB minimum target; do not accept desktop effects that make the core session unreliable.


## 14. Appearance and customization validation

Before publishing a stable ISO, verify that dark mode is active by default on first boot and that users can switch among the supported built-in themes. Confirm that custom accent colours, including valid user-entered HEX values, persist across logout and reboot and are applied consistently to supported panels, dock elements, controls and settings. Test contrast and readability for user-selected colours, including clear warnings or safe fallbacks for combinations that reduce legibility. Verify that built-in and user-imported wallpapers can be selected and persist across sessions. Confirm that the first release does not add imported theme packs, icon packs, cursor themes or sound themes. Measure theme-switching responsiveness and resource use on the 4 GB minimum target.


## 15. System monitoring, screenshots and cleanup validation

Before publishing a stable ISO, verify that the monitoring interface reports CPU, memory, storage, battery, process and network information accurately, and displays resource graphs without excessive background CPU or memory use. Test temperature reporting on supported hardware and confirm that unsupported or inaccessible sensors are clearly identified as unavailable. Validate process-management permissions and ensure privileged actions require appropriate authorization.

Verify that the screenshot utility captures the full screen, active window and selected area, saves output to the expected location and works offline. Confirm that screen recording, annotation, editing and sharing workflows are not included in the first-release default utility scope.

Test temporary-file and trash cleanup, APT package-cache cleanup, disk-usage analysis and old-kernel cleanup. Confirm that cleanup previews explain what will be removed, privileged actions require authorization, the running kernel and required fallback kernel are preserved, and package state remains consistent. Verify that no aggressive automatic cleanup or generic deep-optimization feature runs in the background. Test on the 4 GB minimum target and record resource use.


## 16. Firewall, permissions and privacy validation

Before publishing a stable ISO, verify that the host firewall is enabled by default and uses the intended UFW policy: unsolicited incoming connections are blocked and normal outgoing connections are allowed. Inspect listening services and confirm that required networking, updates and user-requested applications continue to work. Verify that firewall controls are understandable and changes require appropriate authorization.

Test privileged operations across package installation, system settings and maintenance utilities. Confirm that authorization prompts identify the requested action, ordinary applications and Wine do not run as root, and standard Linux permissions are not misrepresented as application sandboxing. Test any selectively included sandbox integration for compatibility and failure handling.

Audit the built image for automatic usage analytics, hardware inventory collection, crash reporting and diagnostic uploads. Inspect enabled services, scheduled tasks, package defaults and network activity. Confirm that essential logs remain local and that diagnostic export is user-initiated. Do not claim that no telemetry is technically enforced until this audit and the relevant network tests pass.


## 17. Account security, session locking and disk-encryption validation

Before publishing a stable ISO, verify that the first account created during installation is an administrator by default and that the installer can create additional standard or administrator accounts when requested. Confirm that account management supports adding and changing accounts after installation, uses established Linux account and authorization services, and does not require a separate administrator account for a single-user installation.

Verify that installed sessions automatically lock after five minutes of inactivity by default, that users can configure the timeout, and that a manual lock shortcut works. Confirm that unlocking an installed session requires authentication. Test the temporary Live session separately and ensure its automatic-login policy does not weaken installed-session locking.

Test the full-disk encryption offer in the installer. Confirm encryption is recommended but optional, that the passphrase and recovery-key responsibilities are explained before proceeding, and that the installer does not imply recovery is possible after both are lost. Validate encrypted installation, boot and recovery for supported UEFI and Legacy BIOS configurations, EXT4 and Btrfs choices, and supported dual-boot scenarios. Confirm recovery secrets are not exposed in logs or transmitted externally. Record any unsupported combinations clearly and do not advertise them as supported.


## 18. Personal backup and restore validation

Before publishing a stable ISO, select a maintained backup application and document its supported destinations, scheduling, encryption and restore capabilities. Verify manual and scheduled backups to supported external drives and network locations. Confirm that backup jobs report failures clearly, do not silently overwrite unrelated destinations and do not delete source files. Test the graphical restore workflow, including backup-date selection, file previews and selective restoration where supported. Perform actual restore tests after normal completion, interrupted jobs, unavailable destinations and corrupted or incomplete backup data. Measure idle and active resource use on the 4 GB minimum target and verify offline usability for local backup and restore operations.

Validate system recovery separately: recovery mode, established repair tools, troubleshooting guidance, local logs and terminal access. Confirm that the first release does not claim automatic snapshots, restore points or system rollback. Do not treat successful personal-file backup testing as evidence that operating-system recovery works, or vice versa.

## Hardware compatibility, peripherals and power validation

Before publishing a stable ISO, test the supported hardware matrix on real systems. Confirm that unsupported or partially supported devices are identified accurately, that diagnostic information and troubleshooting guidance are useful, and that driver installation or replacement never occurs without user authorization.

Validate printer and scanner discovery and configuration using CUPS and SANE-compatible tooling across representative USB and network devices. Record unsupported models and missing firmware or drivers; do not claim universal peripheral compatibility.

On supported laptops, test automatic AC-to-battery and battery-to-AC profile transitions, screen dimming, configurable idle behaviour and manual profile override. Confirm that power-management behaviour uses established system services, does not interfere with suspend/resume or thermal safety, and does not introduce unnecessary background load. Record hardware-specific limitations.


## Accessibility, keyboard and touchscreen validation

Before publishing a stable ISO, test screen magnification, high-contrast settings, adjustable text size, screen-reader operation, keyboard navigation, visual alerts and accessibility shortcuts across the selected XFCE desktop and core applications. Verify that settings persist and that accessibility features remain usable with the dark default theme and user-selected accent colours. Record unsupported applications or workflows; do not describe partially supported features as complete.

Verify familiar Linux/XFCE keyboard shortcuts and confirm that the defined Super-key launcher shortcut works without breaking standard desktop, application or accessibility shortcuts. The first release does not require a broad custom shortcut scheme or remapping interface.

On representative touchscreen hardware, test ordinary pointer/touch input in the desktop and supported applications. Clearly document hardware or application limitations. Do not require touch-specific gestures, enlarged touch controls, an on-screen keyboard, tablet mode or automatic interface switching for the first release.
