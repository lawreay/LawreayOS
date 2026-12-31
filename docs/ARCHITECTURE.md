> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Architecture

**Status:** Active Tiny Core x86_64 architecture direction; implementation validation pending.

## Objective
Build a personal-use Linux system from Tiny Core Linux, minimizing installed software, background services, RAM and storage. Retain upstream mechanisms wherever possible. LawreayOS-specific work should primarily be configuration, branding, a small set of extensions and reproducible remaster instructions.

## System layers
1. **Tiny Core foundation:** 64-bit kernel, matching modules, BusyBox userland, init/startup scripts, boot infrastructure, extension tools and persistence model.
2. **Hardware and connectivity:** only required graphics, input, storage, Ethernet, Wi-Fi, firmware and audio components for the owner's reference hardware.
3. **Minimal desktop:** start with the graphical environment supplied by the selected Tiny Core image. Add only necessary utilities.
4. **LawreayOS configuration:** branding, wallpaper, desktop settings, startup configuration, selected extension manifest and remaster scripts.
5. **Optional compatibility:** Wine for selected Windows applications and a possible Android runtime. These are separate experiments and must not inflate or destabilize the base.

## Ecosystem boundary
Use one Tiny Core release and its matching x86_64 extension repository. Do not install Debian/Ubuntu DEB, Fedora RPM, Arch packages or foreign repositories into the root filesystem. Do not mix 32-bit and 64-bit extensions or extensions built for a different kernel ABI.

Before selecting the exact image, verify current 64-bit release availability and matching Xorg, graphics, networking, firmware, audio and storage extensions. CorePlus is an image variant with additional installation/remastering tools, not a separate distribution.

## Extension selection
For every extension, record exact name/version/architecture, repository, dependencies, licence, download and installed size, load mode, startup impact, update method and removal procedure. Prefer on-demand loading for optional software. Avoid always-on daemons unless a real workflow requires them.

## Desktop strategy
Start with the supplied Tiny Core graphical environment. Determine whether its window manager can provide a sufficiently usable and branded desktop before considering a heavier environment. XFCE is not a current requirement. A desktop replacement must demonstrate a clear usability benefit that justifies its RAM, storage and dependency costs.

## Networking
Networking is a core usability requirement. Validate Ethernet first, then Wi-Fi on the owner's actual adapter. Identify the exact driver and firmware extensions required. Select a connection manager only after verifying availability and compatibility in the current 64-bit repository. Do not assume Ubuntu's NetworkManager, BlueZ, UFW or service layout exists.

## Application compatibility
- **Native Linux:** use native Tiny Core extensions first.
- **Windows:** Wine is optional, not a virtual machine or security sandbox. Never run Wine as root. Test target applications individually.
- **Android:** Waydroid feasibility depends on kernel features, Binder, namespaces, graphics, container runtime and memory. Do not assume Tiny Core supports it without testing.
- **macOS:** out of scope.

## Persistence and security
Understand Tiny Core's persistence/backup model before storing important data. Test reboot persistence and restoration. Keep ordinary applications unprivileged, remote services disabled unless required, and extension sources/integrity reviewed. A small ISO is not automatically secure.

## Resource validation
Measure ISO size, extension dependency closure, persistent storage, idle RAM, normal-workload RAM, boot time and background processes. There is no enforced minimum RAM requirement. Keep the system usable on lower-memory hardware where practical, and derive any recommended memory figure from repeatable measurements rather than setting an arbitrary floor.

## Historical architecture
The former Ubuntu 26.04 LTS + XFCE + APT + Ubuntu installer + GitHub Pages APT repository design is historical and not the active build architecture. Do not use its package names, installer assumptions, release lifecycle or build scripts for Tiny Core work.

See [Tiny Core evaluation](TINY-CORE-EVALUATION.md) and [decision register](DECISIONS.md).
