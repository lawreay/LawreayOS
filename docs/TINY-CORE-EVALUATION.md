# Tiny Core Linux Foundation Evaluation for LawreayOS

> **Current direction (2026-12-29):** LawreayOS is a personal-use, learning-oriented system based on **Tiny Core Linux x86_64**. Keep the base, ISO, installed software, background services and RAM use as small as practical. Add only hardware support, networking, desktop utilities and applications the owner actually needs. Use one matching Tiny Core 64-bit extension ecosystem; never mix packages from Debian, Ubuntu, Fedora or Arch. Native Linux applications come first. Windows applications through Wine and Android applications through a suitable runtime are separate experiments, not guaranteed features. macOS application compatibility is out of scope. Former Ubuntu/Xubuntu, APT, Ubuntu installer and Ubuntu LTS plans are historical, not active build instructions. Nothing is validated until tests are recorded. See [Tiny Core evaluation](https://github.com/lawreay/LawreayOS/blob/main/docs/TINY-CORE-EVALUATION.md).

**Status:** Active project foundation direction; baseline validation pending  
**Date:** 2026-12-29  
**Owner:** Project owner  
**Scope:** Personal-use and learning prototype, not a public supported distribution  
**Related:** [Project decisions](DECISIONS.md), [Architecture](ARCHITECTURE.md), [Roadmap](ROADMAP.md)

## 1. Why this evaluation exists

The project owner has directed that LawreayOS use Tiny Core Linux as its active starting foundation for a personal-use, low-resource system and learning project. The objective is to customize an existing, extremely small Linux system, establish LawreayOS identity and practical desktop/network functionality, and learn how a Linux distribution is assembled.

This supersedes the former Ubuntu/Xubuntu build direction for active work. It does not prove that Tiny Core can satisfy every earlier requirement; old Ubuntu-specific plans are historical and must not drive implementation.

The prototype is for the owner's own use and learning. Public release engineering, broad hardware support, and long-term compatibility promises are out of scope unless separately approved.

## 2. What Tiny Core provides

Tiny Core is a modular Linux system rather than a turnkey desktop distribution. Its core consists of a Linux kernel, a compressed root filesystem and startup scripts. The project supplies application and hardware extensions in `.tcz` format. Extensions can be loaded at boot, on demand, or for a session. The system supports persistent extension storage and remastering.

Relevant upstream references:
- [Tiny Core project and downloads](https://tinycorelinux.net/)
- [Tiny Core remastering guide](https://wiki.tinycorelinux.net/doku.php?id=wiki:remastering)
- [Creating Tiny Core extensions](https://wiki.tinycorelinux.net/doku.php?id=wiki:creating_extensions)
- [Installing applications and extension load modes](https://wiki.tinycorelinux.net/doku.php?id=wiki:installing_applications)
- [ezremaster documentation](https://wiki.tinycorelinux.net/doku.php?id=wiki:remastering_with_ezremaster)
- [Boot codes](https://wiki.tinycorelinux.net/doku.php?id=wiki:boot_codes_explained)

CorePlus is an installation image with additional tools, window-manager choices, wireless firmware and remastering utilities. It is not a separate distribution foundation. TinyCore is a minimal graphical starting point; Core is command-line only. The exact edition used for the prototype must be selected after confirming the 64-bit image and extension repository.

## 3. Critical architecture constraint: x86_64

LawreayOS is an x86_64 project. Tiny Core publishes separate x86 and x86_64 variants. The prototype must use a fully 64-bit userspace (CorePure64/TinyCorePure64 or the current corresponding 64-bit release), not assume that a 64-bit CPU or kernel makes a 32-bit userspace equivalent.

Before choosing packages, verify:
- Current x86_64 release availability and integrity.
- The x86_64 extension repository's completeness and freshness.
- Kernel and kernel-module extension version matching.
- Availability of the graphics, network, audio, firmware and filesystem extensions required by the reference hardware.

The 32-bit and pure 64-bit extension ecosystems are not interchangeable. Do not mix extensions from different architectures or kernel versions.

## 4. Proposed LawreayOS architecture

Use one Tiny Core x86_64 foundation and its own extension ecosystem. Do not mix Debian, Ubuntu, Fedora or other distribution packages into the base system.

### Layer A: upstream Tiny Core foundation

Retain and understand the upstream:
- Linux kernel and matching modules.
- Init and startup scripts.
- BusyBox and core userland.
- Extension manager and repository conventions.
- Bootloader and boot configuration.
- Persistence and backup mechanisms.

Do not replace core components merely to make the system look different.

### Layer B: selected desktop and hardware extensions

Evaluate only the components needed for the owner's reference machine:
- Xorg and a suitable window manager/desktop.
- File manager and terminal.
- Ethernet and Wi-Fi support, firmware and network configuration.
- Audio stack and media utilities.
- Bluetooth only if the required stack and hardware support are maintainable.
- Display, Intel graphics and input support.
- Firewall and essential security utilities.

Tiny Core's default FLTK/FLWM desktop is intentionally minimal. Replacing it with XFCE or another heavier desktop is not a requirement for the first prototype. First prove a reliable graphical desktop, then decide whether the current window manager can be themed sufficiently or a different desktop is justified.

### Layer C: LawreayOS-owned configuration

Keep original project changes separate from upstream files where practical:
- LawreayOS branding, wallpaper, icons and themes.
- Desktop and panel configuration.
- Boot menu labels and default boot behaviour.
- Default extension selection and load policy.
- First-boot configuration and owner-specific setup notes.
- Build manifest, remaster scripts and checksums.

Prefer declarative configuration and small scripts. Avoid forking upstream system components.

## 5. Application compatibility direction

The owner's desired application categories are native Linux applications, Windows applications and Android applications. macOS application compatibility is explicitly out of scope.

### Native Linux applications

This is the first target. Prefer native Tiny Core `.tcz` extensions. Any application missing from the repository may be evaluated for packaging as a LawreayOS extension, but only after dependency, licence, update and security review. Do not install arbitrary Debian/Ubuntu packages into Tiny Core.

### Windows applications

Wine is an experimental later-stage target, not a guaranteed feature. First verify whether a maintained, compatible Wine extension exists for the selected x86_64 release. If not, estimate the effort to build and maintain Wine and its dependencies as extensions.

Test one small, owner-selected Windows application before designing a general installer or app manager. Wine is not a security sandbox; do not run it as root or with unnecessary privileges.

### Android applications

Android support is a separate high-risk feasibility experiment. Waydroid uses Linux containers and requires compatible kernel features, graphics integration, namespaces and Binder-related support. Tiny Core's minimal base does not prove these prerequisites are present.

Do not promise APK support until the selected kernel configuration, modules, graphics stack, container runtime, Android image, audio and input paths have been tested. Do not make Android a dependency of the first bootable LawreayOS prototype.

## 6. Networking and security

Networking is a core requirement for this personal system, not an optional enhancement. Verify wired networking first, then Wi-Fi using the actual adapter and firmware. Add NetworkManager only if it is supported and justified by the selected Tiny Core ecosystem; do not assume Ubuntu's networking services or package names apply.

The prototype must:
- Use supported upstream drivers and firmware.
- Report missing firmware or unsupported devices clearly.
- Avoid exposing remote services by default.
- Enable a host firewall if the chosen system supports a maintained implementation.
- Keep normal applications unprivileged.
- Preserve package/extension integrity verification where provided.
- Record all custom scripts and privileged actions.

Tiny Core's persistence and backup model must be understood before storing user data. Test reboot persistence and backup restoration; do not assume a conventional full-disk Linux installation behaves the same way.

## 7. Prototype milestones

### TC-0: source and architecture verification

- Download the official current 64-bit base image.
- Verify checksums/signatures where published.
- Record release, kernel, userspace architecture and extension repository.
- Boot an unmodified image in the existing VM.
- Confirm persistence, networking and shutdown/reboot behaviour.

**Exit:** A reproducible, authenticated baseline boots in the VM and the 64-bit extension ecosystem is confirmed.

### TC-1: branded desktop

- Create a separate LawreayOS extension/configuration directory.
- Apply a small set of branding changes.
- Configure a persistent desktop session.
- Remaster an ISO using documented upstream tooling.
- Boot the remastered image and compare its contents to the manifest.

**Exit:** The image boots reliably, retains upstream functionality and displays LawreayOS identity.

### TC-2: practical personal desktop

- Validate wired and Wi-Fi networking on the actual hardware.
- Add file manager, browser and essential utilities selectively.
- Verify audio, graphics, USB storage, suspend/resume and display.
- Test persistence and backup restore.
- Record RAM, boot time, ISO size and installed storage.

**Exit:** The owner can perform a small, agreed set of daily tasks without relying on an Ubuntu/Debian package base.

### TC-3: Windows compatibility experiment

- Verify Wine availability for the chosen release or build feasibility.
- Install one selected Windows application.
- Record install size, runtime memory, graphics behaviour and known failures.
- Keep Wine optional and isolated to a user-owned prefix.

**Exit:** One target application works acceptably, or the experiment is documented as impractical.

### TC-4: Android feasibility experiment

- Inspect kernel configuration and required modules.
- Verify namespaces, Binder and memory-sharing prerequisites.
- Evaluate graphics, container runtime, Android image size and memory cost.
- Test only after TC-2 is stable.

**Exit:** A technical feasibility report with a working proof or a clear blocker. Android support is not assumed.

## 8. Resource and success criteria

The initial VM has 12 GB host RAM available to it only as configured by the owner; do not assume the guest receives all host memory. The project target of 4 GB minimum and 8 GB recommended remains a hypothesis until measured on the reference device.

Record:
- ISO size and installed storage footprint.
- Idle memory after a defined warm-up.
- Memory with browser and selected applications open.
- Boot-to-usable-desktop time.
- CPU usage and background processes.
- Wi-Fi reliability and suspend/resume behaviour.
- Extension download size and dependency closure.

Do not optimize for the smallest possible ISO at the expense of a usable, secure system. A 20 MB base that requires hundreds of megabytes of essential extensions is not a 20 MB finished desktop.

## 9. Explicit non-goals for this experiment

- macOS application compatibility.
- Universal Windows or Android compatibility.
- A custom kernel, package manager, driver framework or network stack.
- A public stable distribution or broad hardware support promise.
- Reproducing every previously planned Ubuntu-specific installer, APT repository, signing and update feature before the Tiny Core base is proven.
- Rewriting upstream Tiny Core components without a demonstrated need.

## 10. Decision gates and impact on existing requirements

The current confirmed decision register still contains Ubuntu-specific decisions, including D-001, D-018, D-020, D-047, D-048 and D-049. Those decisions conflict with a Tiny Core production foundation. This evaluation document does not silently rewrite them.

The owner has selected Tiny Core as the active foundation direction. Ubuntu LTS, APT, Ubuntu installer, Ubuntu support-lifecycle and Ubuntu repository plans are superseded for this project track. Validate actual Tiny Core capabilities before claiming feature support or considering a distributable release. Reassess Secure Boot, dual boot, filesystems, encryption, updates, recovery, firewall, user management and the ISO-size ceiling against actual Tiny Core capabilities.

The previous Xubuntu Minimal/livefs-editor prototype authorization is not applicable to Tiny Core. Do not reuse its source image or build assumptions.

## 11. Current recommendation

Proceed with a bounded Tiny Core x86_64 personal-use prototype. Start from the smallest supported 64-bit graphical base that can be authenticated and booted, and use CorePlus only as a convenient installation/remastering reference where needed. Prove the base, branding, persistence and networking before attempting Wine or Android.

The first engineering deliverable is TC-0: a booted, unmodified 64-bit Tiny Core baseline with a recorded source, extension repository and test report.
