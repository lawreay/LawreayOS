> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# LawreayOS

**Less weight. More possibility.**

**Current status:** The TinyCorePure64 16.2-based prototype has booted in the owner's VirtualBox VM. The owner has confirmed persistence, networking and applications. LawreayOS release identity and desktop branding are being implemented; the updated wallpaper still requires a fresh VM check.

## Purpose

LawreayOS is a personal-use operating system for the owner's hardware, daily needs and technical learning. It aims to provide a practical, lightweight Linux desktop with low storage use, low RAM use and only the software the owner actually needs.

This is not currently a public general-purpose distribution. Broad hardware support and universal application compatibility are not release claims.

## Foundation and attribution

The current prototype uses **TinyCorePure64 16.2 x86_64** as its technical foundation. It retains the upstream kernel, core runtime, boot mechanism, extension system and persistence model. LawreayOS supplies its own release identity, configuration, branding and selected utilities.

The desktop and operating-system identity are presented as LawreayOS. Upstream origin, copyright notices and third-party licence obligations remain documented in [third-party notices](branding/THIRD-PARTY-NOTICES.md) and the upstream records. Distinct product branding does not remove third-party obligations.

## Functionality priorities

1. Stable boot, persistence and system recovery.
2. Graphics, keyboard, pointer, storage, Ethernet and Wi-Fi on the owner's hardware.
3. A branded, usable desktop with a minimal set of native applications.
4. A selected Windows application experiment using Wine, only after the base desktop is stable.
5. Android runtime feasibility study after the core system is reliable.
6. macOS application compatibility is out of scope.

Wine and Android support are experiments, not guaranteed features.

## Resource policy

Keep the ISO, installed extensions, background services and idle RAM as small as practical. There is no enforced minimum RAM requirement. Do not reject a machine based on an arbitrary memory threshold; test practical usability on lower-memory hardware and publish recommendations only after measuring the actual system.

## Engineering sequence

- **Foundation:** boot, persistence, networking and basic applications. Owner-confirmed in the current VM.
- **Desktop identity:** LawreayOS release metadata, wallpaper, About utility and menu integration. Implementation in progress.
- **Daily-use validation:** test file management, browser, terminal, audio, USB, Wi-Fi and backup/restore.
- **Compatibility experiments:** evaluate one required Windows application with Wine, then assess Android runtime feasibility.

See [architecture](docs/ARCHITECTURE.md), [roadmap](docs/ROADMAP.md), [testing](docs/TESTING.md) and [documentation index](docs/README.md).

## Deliberate non-goals

- Custom kernel, package manager, driver framework, network stack or installer.
- A large desktop environment without measured justification.
- Universal Windows or Android compatibility.
- macOS application support.
- Public stable release or broad hardware support claims.
- Preinstalling software without a real owner workflow.

A feature is not complete because it appears in a plan. Record source, extension versions, configuration, hardware and test evidence before calling anything implemented or validated.
