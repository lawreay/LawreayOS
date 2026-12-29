> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# LawreayOS

# Lawreay Desktop

**A lightweight, polished Linux desktop experience built on established Xubuntu and XFCE technology.**

> **Product status:** Phase 1 — foundation and architecture
> **Product version:** 1.0 (not yet released)
> **Repository:** `lawreay/LawreayOS` (repository name retained to preserve project history)

Lawreay Desktop is a customized desktop experience for supported Xubuntu LTS installations. It combines a Windows-inspired productivity layout with Apple's attention to typography, spacing and interaction quality.

It is not an independent Linux distribution. Ubuntu/Xubuntu remains responsible for the kernel, boot process, drivers, networking, audio, package management, installer, security updates and underlying system services.

## Product goals

- Provide a coherent, professional desktop identity.
- Keep the environment responsive on modest x86_64 hardware.
- Use maintained XFCE components instead of forking or replacing them.
- Keep configuration reversible and safe for existing user data.
- Work offline after installation; do not require online services for core desktop use.
- Keep the project small enough for one maintainer to understand and maintain.

## v1.0 product boundary

The first release is a desktop customization and configuration layer for a supported Xubuntu LTS installation.

Included:
- Dark theme by default, with a supported light theme.
- Restrained blue accent and consistent typography/icon treatment.
- XFCE top system panel and fixed bottom application dock.
- XFCE Application Finder configured for keyboard-first application search.
- Existing XFCE Settings Manager for system and desktop configuration.
- Curated wallpaper and desktop defaults.
- Safe, documented installation and restoration of Lawreay Desktop configuration.

Not included:
- A standalone ISO or Linux distribution.
- Custom kernel, bootloader, installer or package manager.
- Custom application store, package repository or update infrastructure.
- Custom window manager, file manager, launcher engine or settings engine.
- Android runtime, APK support or bundled Windows compatibility runtime.
- Automatic changes to user data or silent replacement of existing desktop configuration.

See [the desktop product specification](docs/DESKTOP-SPEC.md) for the detailed v1.0 boundary and [the Phase 1 plan](docs/PHASE-1-FOUNDATION.md) for current work.

## Platform and hardware targets

- Reference platform: supported Xubuntu LTS release with XFCE.
- Architecture: x86_64 for the initial release.
- Minimum target: 4 GB RAM.
- Recommended target: 8 GB RAM or more.
- Storage: 30 GB minimum available system storage; SSD recommended.

These are target requirements, not verified performance claims. The project must measure the desktop on real hardware before advertising compatibility.

## Engineering principles

1. Prefer existing, maintained XFCE and Ubuntu components.
2. Do not duplicate system services or package-management responsibilities.
3. Keep configuration changes reversible and scoped to the user's desktop.
4. Do not overwrite existing user configuration without an explicit backup and restore path.
5. Avoid unnecessary startup services, background polling and visual effects.
6. Keep installation scripts idempotent and fail safely.
7. Document exactly what has and has not been tested.
8. Keep optional features out of v1.0 unless they solve a demonstrated user problem.

## Documentation

- [Desktop product and visual specification](docs/DESKTOP-SPEC.md)
- [Phase 1 foundation plan](docs/PHASE-1-FOUNDATION.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Decision register](docs/DECISIONS.md)
- [Roadmap](docs/ROADMAP.md)
- [Testing strategy](docs/TESTING.md)
- [Security requirements](docs/SECURITY.md)
- [Documentation index](docs/README.md)
- [Repository instructions](AGENTS.md)
- [Historical LawreayOS distribution plan](docs/archive/LAWREAYOS-DISTRIBUTION-PLAN.md)

## Project ownership and third-party software

Lawreay Desktop is an independently owned personal project. It is not affiliated with or endorsed by Ubuntu, Canonical, Xubuntu, XFCE, or any institution or organisation. Ubuntu, Xubuntu, XFCE and all included third-party components retain their respective names, trademarks and licences. See [COPYRIGHT.md](COPYRIGHT.md) and the applicable upstream licence notices.
