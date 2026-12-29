> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Personal Prototype Specification

**Status:** Active prototype scope.  
**Foundation:** Tiny Core Linux x86_64; exact image variant pending TC-0 verification.  
**Purpose:** Personal use and learning, not a public general-purpose release.

## Objective
Produce a very small, low-memory, persistent and branded Linux desktop for the owner's own x86_64 hardware. Learn how a Linux distribution is assembled by customizing an existing open-source system rather than building the distribution stack from scratch.

## TC-0: authenticated baseline
- Obtain the official current Tiny Core 64-bit image.
- Verify published checksums/signatures where available.
- Record release, image variant, kernel, userspace architecture and extension repository.
- Boot the image unmodified in the existing VM.
- Confirm display, keyboard, pointer, shutdown/reboot and basic network behaviour.
- Record guest RAM allocation, idle RAM, boot time and ISO size.

Not required: branding, custom desktop, Wine, Android, installer redesign, full hardware compatibility or public release artifacts.

**Exit:** The unmodified 64-bit baseline boots repeatably and its extension ecosystem is understood.

## TC-1: branded image
- Maintain a source-controlled extension and configuration manifest.
- Apply only basic LawreayOS branding.
- Preserve upstream boot, extension and persistence mechanisms.
- Remaster using documented Tiny Core tooling.
- Verify output structure and boot behaviour.

**Exit:** A reproducible branded image boots without losing baseline functionality.

## TC-2: usable personal desktop
- Establish persistent home/configuration storage.
- Validate Ethernet and Wi-Fi on the owner's actual hardware.
- Add a minimal file manager, terminal, browser and only essential utilities.
- Validate graphics, audio, USB and power behaviour where applicable.
- Test backup and restore.
- Measure RAM, storage, boot time and background services.

**Exit:** The owner can complete an agreed set of daily tasks with acceptable resource use.

## Compatibility experiments
**Native Linux:** Tiny Core extensions are preferred. Build a custom extension only when a required app is unavailable and dependencies, licence and maintenance cost are understood.

**Windows:** Evaluate Wine after TC-2. Select one actual Windows application the owner needs. Record compatibility, footprint, memory use and failure modes. Wine is not a sandbox and must not run as root.

**Android:** Investigate only after the base desktop is stable. Check kernel configuration, Binder, namespaces, memory-sharing support, graphics, container runtime and available RAM. Waydroid is a candidate, not a commitment.

**macOS:** Out of scope.

## Resource measurement
Record base ISO size, added extension download/installed sizes, persistent storage, idle RAM after a defined warm-up, normal-workload RAM, boot-to-desktop time, CPU use and active background processes. Earlier 4 GB minimum and 8 GB recommended targets are hypotheses, not validated Tiny Core requirements.

## Security and data safety
Use official sources and verify integrity where possible. Do not mix package ecosystems. Keep ordinary applications unprivileged, remote services disabled unless required, and test persistence/backup restore before storing important data. Preserve third-party notices and review licences before sharing a remaster.

## Explicit exclusions
Ubuntu image builds, APT repository, Ubuntu installer customization, custom kernel/package manager/network stack/driver framework/installer, full XFCE unless justified, universal Windows/Android compatibility, macOS support and public release commitments.

A feature is accepted only when it solves an owner need, its resource cost is measured, its security/licence implications are understood and the behaviour is tested.
