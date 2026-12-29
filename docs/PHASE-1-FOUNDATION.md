> **Project ownership:** Lawreay Desktop is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# LawreayOS

# Phase 1 — Foundation

**Status:** In progress (documentation and architecture baseline).
**Objective:** Establish a safe, maintainable configuration-layer project before implementing desktop customizations.

## 1. Phase boundary

Phase 1 does not build an ISO, install a new Linux distribution, modify the kernel, or customize an installer. It establishes the project structure and implementation contract for a desktop customization layer on Xubuntu LTS.

## 2. Deliverables

1. Product identity and visual specification approved.
2. Architecture and platform boundary documented.
3. Repository instructions aligned with the new product.
4. Configuration ownership and backup/restore strategy documented.
5. Supported Xubuntu LTS reference environment identified.
6. Minimal project scaffold for themes, XFCE configuration, scripts and tests.
7. Validation plan for clean install, existing-user backup, repeat installation and restoration.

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
| P1.3 | Define configuration and backup boundaries | Complete (design documented) |
| P1.4 | Record reference VM OS and XFCE package versions | Blocked on VM access |
| P1.5 | Create minimal repository scaffold | Complete (structure and contracts only) |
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
