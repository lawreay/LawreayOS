> **Project:** Lawreay Desktop — an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS) (repository name retained for history)  
> Lawreay Desktop is not affiliated with or endorsed by any school, university, employer, organisation, company, association, Ubuntu, Canonical, Xubuntu or XFCE. Original project materials remain subject to the project's ownership and permission policy; third-party components remain subject to their respective licences. See [COPYRIGHT.md](COPYRIGHT.md) for details.

# LawreayOS

# Phase 1 — Foundation

**Status:** In progress — documentation baseline and repository scaffold prepared; reference VM and automated validation remain outstanding.
**Last updated:** 2026-12-29
**Objective:** Establish a safe, maintainable configuration-layer project before implementing desktop customizations.

## 1. Phase boundary

Phase 1 does not build an ISO, install a new Linux distribution, modify the kernel, or customize an installer. It establishes the project structure and implementation contract for a desktop customization layer on Xubuntu LTS.

## 2. Deliverables

1. Product identity and visual specification approved.
2. Architecture and platform boundary documented.
3. Repository instructions aligned with the new product.
4. Configuration ownership and backup/restore requirements documented.
5. Supported Xubuntu LTS reference environment identified and recorded.
6. Minimal project scaffold for themes, XFCE configuration, scripts and tests.
7. Validation plan for clean install, existing-user backup, repeat installation and restoration.

The current repository scaffold contains documentation contracts only. It does not yet contain production XFCE configuration, installer/restore scripts or automated tests.

## 3. Reference platform

- Xubuntu LTS with XFCE.
- x86_64 for the initial release.
- Existing Ubuntu/Xubuntu repositories and system services.
- No custom ISO toolchain or independent distribution build pipeline.

The exact Xubuntu point release and package versions must be recorded from the actual reference VM before implementation. Do not assume the host VM's version or package set.

## 4. Configuration strategy

- Keep first-party configuration under version control.
- Separate theme assets, panel configuration, launcher shortcuts and scripts.
- Prefer XFCE's existing tools and configuration mechanisms.
- Do not write a custom settings database or privileged service.
- Back up managed user configuration before changing it.
- Make installation idempotent and restoration explicit.
- Do not silently install dependencies or add third-party repositories.
- Avoid changing system-wide defaults until the user-level configuration has passed validation.

## 5. Phase 1 tasks

| Task | Deliverable | Status |
|---|---|---|
| P1.1 | Confirm product boundary and visual specification | Complete |
| P1.2 | Align README, decisions, roadmap and agent instructions | Complete |
| P1.3 | Define configuration and backup boundaries | Design documented; implementation pending |
| P1.4 | Record reference VM OS and XFCE package versions | Blocked on VM access |
| P1.5 | Create minimal repository scaffold | Structure and contributor contracts created; implementation assets pending |
| P1.6 | Add static checks for configuration and scripts | Planned |
| P1.7 | Review security, idempotency and restore behaviour | Planned |

## 6. Exit gate

Phase 1 is complete when:
- Product and architecture documents agree.
- Repository instructions no longer authorize standalone OS image work.
- The actual reference VM platform is recorded.
- A minimal configuration scaffold exists.
- Install/restore behaviour has a documented design and automated checks.
- No unsupported implementation or hardware claim is made.

## 7. Explicit non-goals

- Building or testing a standalone ISO.
- Installing or modifying a custom bootloader.
- Custom installer or package manager.
- Creating a custom application store or update service.
- Building custom launcher/settings applications.
- Adding optional Wine, Android or developer environments.

## 8. Next phase

Phase 2 implements the visual desktop configuration after Phase 1's safety and platform gates pass. The first implementation should be limited to the theme, wallpaper, top panel and bottom dock, using existing XFCE components.
