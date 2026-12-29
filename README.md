> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# LawreayOS

**A minimal, personally customised Linux system built around Tiny Core Linux.**

**Current status:** Tiny Core x86_64 baseline work. No LawreayOS image has yet been validated.

## Purpose

LawreayOS is a personal-use operating-system project for the owner's hardware, daily needs and technical learning. The goal is to understand how a Linux distribution is assembled while producing a practical system with low storage use, low RAM use and only the software the owner actually wants.

This is not currently a public general-purpose distribution. Broad hardware support, public release engineering and universal application compatibility are not goals for this phase.

## Foundation

- Tiny Core Linux, fully 64-bit x86_64 userspace.
- Matching Tiny Core kernel modules and x86_64 extension repository.
- Preserve upstream boot, startup, extension and persistence mechanisms.
- Do not mix Debian, Ubuntu, Fedora, Arch or other distribution packages.
- Begin with the minimal graphical environment supplied by the selected Tiny Core image. Do not install XFCE or another heavier desktop unless measured usability justifies its resource cost.

## Functionality priorities

1. Bootable, stable base and persistent user configuration.
2. Graphics, keyboard, pointer, storage and working Ethernet/Wi-Fi on the owner's hardware.
3. Minimal native Linux applications from Tiny Core extensions.
4. Windows application experiment using Wine, selected by actual owner need.
5. Android runtime feasibility study after the basic desktop is stable.
6. macOS application compatibility is out of scope.

Wine and Android support are not guaranteed. They may be impractical because of extension availability, kernel requirements, RAM, graphics, storage or maintenance.

## Resource policy

Keep the ISO, installed extensions, background services and idle RAM as small as practical. Do not set an arbitrary ISO-size target before the required functionality is known. Measure the base and every addition.

Earlier 4 GB minimum and 8 GB recommended RAM figures are unvalidated hypotheses for Tiny Core. Test the actual reference hardware before publishing a minimum.

## Engineering sequence

- **TC-0:** authenticate and boot an unmodified Tiny Core x86_64 image in the existing VM.
- **TC-1:** apply basic LawreayOS branding and produce a reproducible remaster.
- **TC-2:** validate persistence, networking, graphics, audio, storage and a minimal daily-use application set.
- **TC-3:** test one selected Windows application with Wine.
- **TC-4:** investigate Android runtime feasibility.

See [Tiny Core evaluation](docs/TINY-CORE-EVALUATION.md), [architecture](docs/ARCHITECTURE.md), [roadmap](docs/ROADMAP.md) and [documentation index](docs/README.md).

## Deliberate non-goals

- Custom kernel, package manager, driver framework, network stack or installer.
- Large desktop environment without measured justification.
- Universal Windows or Android compatibility.
- macOS application support.
- Public stable release or broad hardware support claims.
- Preinstalling software without a real owner workflow.

A feature is not complete because it appears in a plan. Record source, extension versions, configuration, hardware and test evidence before calling anything implemented or validated.
