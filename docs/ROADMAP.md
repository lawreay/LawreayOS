> **Project ownership:** Lawreay Desktop is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# LawreayOS

# Lawreay Desktop Product Roadmap

**Current status:** Phase 1 — foundation and architecture baseline
**Release dates:** Not committed

This roadmap describes the current desktop customization product. The historical independent-distribution plan is preserved in [archive](archive/LAWREAYOS-DISTRIBUTION-PLAN.md).

## Phase 1: Foundation

- Confirm the product boundary and hybrid visual specification.
- Align repository instructions and documentation with the desktop customization model.
- Define configuration ownership, backups, idempotency and restoration.
- Record the actual Xubuntu LTS reference VM and installed XFCE versions.
- Establish the repository scaffold for themes, configuration, scripts and tests.
- Define static checks and validation evidence.

**Exit gate:** Product/architecture documents agree; reference platform is recorded; a minimal configuration scaffold and safe install/restore design exist.

## Phase 2: Visual desktop

- Implement dark and light themes.
- Add curated wallpapers and icon configuration.
- Configure the XFCE top system panel.
- Configure the fixed bottom dock using XFCE panel components.
- Configure Application Finder and the confirmed keyboard shortcut.
- Validate visual consistency, keyboard navigation and accessibility basics.

**Exit gate:** The desktop layout is repeatable, reversible and usable on the reference Xubuntu installation.

## Phase 3: Integration and hardening

- Validate panel plugins and system tray integration.
- Check power, network, audio, notifications and multi-monitor behaviour.
- Test clean-user and existing-user installation paths.
- Test backup, repeated installation and restoration.
- Measure memory, CPU and responsiveness against a clean XFCE baseline.

**Exit gate:** No data loss, duplicate configuration or critical desktop regressions; measured performance and known limitations documented.

## Phase 4: Packaging and release

- Package stable configuration assets as a versioned installable artifact where justified.
- Provide clear prerequisite checks and installation instructions.
- Verify upgrade and uninstall/restore paths.
- Publish documentation, checksums and release notes.
- Release only after the v1.0 acceptance criteria pass.

**Exit gate:** Reproducible installation, safe restoration, documented compatibility and no release-blocking defects.

## Scope guardrails

- Lawreay Desktop is not a standalone Linux distribution.
- Do not build an ISO, installer, kernel, bootloader, package manager, package repository or update infrastructure.
- Use existing XFCE components before considering custom applications.
- Do not add a daemon or privileged service to solve a desktop configuration problem.
- Keep optional compatibility runtimes and developer bundles out of v1.0.
- No hardware compatibility or performance claim without recorded testing.
- No release date is committed.
