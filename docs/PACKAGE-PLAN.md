> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Tiny Core Package and Extension Plan

**Status:** Planning; no extension is approved as installed until tested.  
**Rule:** One Tiny Core x86_64 release and its matching extension repository.

## Selection policy

Every extension must justify its contribution to the owner's daily workflows. Prefer the smallest maintained extension set, on-demand loading for optional tools, and upstream Tiny Core packages over custom builds.

Record exact extension name/version/architecture, repository, dependencies, licence, download and installed size, startup/load mode, RAM impact, update method and removal procedure.

Never mix Debian/Ubuntu DEB, Fedora RPM, Arch packages or foreign repositories into Tiny Core. Never mix 32-bit extensions or extensions built for a different kernel ABI into the x86_64 system.

## Package tiers

### Tier 0: boot foundation
- Tiny Core kernel and matching modules.
- BusyBox and upstream startup/init components.
- Bootloader and extension tooling supplied by the selected image.
- Required filesystem and storage support.

### Tier 1: hardware and networking
- Xorg/graphics components required by the reference GPU.
- Keyboard, pointer and touchpad support.
- Wired network driver and tools.
- Wi-Fi driver and exact firmware for the owner's adapter.
- Audio components only after validating the selected hardware.
- USB storage and required filesystem utilities.

### Tier 2: minimal daily desktop
- Existing Tiny Core window manager/desktop components.
- One lightweight file manager.
- Terminal.
- One browser only if needed and available at acceptable resource cost.
- Screenshot, PDF or media tools only when the owner identifies a real workflow.

### Tier 3: optional compatibility
- Wine and dependencies for selected Windows applications.
- Android container/runtime feasibility components, only after kernel and graphics prerequisites are established.
- Developer utilities loaded on demand.

## Explicit exclusions

Multiple browsers, duplicate desktop utilities, office suite without a concrete need, always-on services without a workflow, full XFCE solely for visual preference, Flatpak/Snap/AppImage infrastructure without justification, Android runtime in the base image, and macOS compatibility tooling.

## Extension decision record

| Extension | Version / architecture | Purpose | Dependencies | Licence | Size | Load mode | Decision |
|---|---|---|---|---|---|---|---|
| TBD | TBD | TBD | TBD | TBD | TBD | TBD | Unresolved |

## Measurement and removal

Measure the extension dependency closure, not just the top-level download. Compare base and post-install ISO size, persistent storage and RAM. Test removal and ensure no orphaned startup entries or services remain. Record the reason for every selected item.
