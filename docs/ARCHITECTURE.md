> **Project ownership:** Lawreay Desktop is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# LawreayOS

# Lawreay Desktop Architecture

**Status:** Approved product boundary; implementation details remain subject to validation.
**Reference platform:** Xubuntu LTS with XFCE.

## 1. Architecture overview

Lawreay Desktop is a user-level desktop customization layer installed on an existing Xubuntu LTS system.

| Layer | Owner | Lawreay Desktop responsibility |
|---|---|---|
| Kernel and boot | Ubuntu/Xubuntu | None |
| Drivers and hardware | Ubuntu/Xubuntu | Use supported system interfaces |
| Networking and audio | Ubuntu/Xubuntu | Configure appearance/integration only |
| Accounts and authorization | Ubuntu/Xubuntu | No replacement |
| Package management and updates | APT/Xubuntu | No replacement |
| Window manager and desktop session | XFCE | Configure and theme |
| Panels and launcher | XFCE | Configure existing components |
| Settings | XFCE | Curate existing settings panels |
| Brand assets and defaults | Lawreay Desktop | Own and maintain |
| Install/restore tooling | Lawreay Desktop | Safely apply and reverse managed configuration |

## 2. Core component choices

- Desktop environment: XFCE.
- Window manager: existing XFCE window manager.
- Panels/dock: XFCE panel configured as a top system panel and bottom dock.
- Launcher: XFCE Application Finder, configured for keyboard-first search.
- Settings: XFCE Settings Manager and existing system settings tools.
- File manager: existing Thunar installation; no custom file manager.
- Theme and icons: maintained upstream theme base with a small Lawreay Desktop identity layer.
- Package installation: prerequisites supplied by the host distribution; no custom package engine.

Exact plugin and theme package versions must be selected from the reference Xubuntu LTS repositories and recorded before implementation.

## 3. Configuration boundaries

- User-specific preferences belong in the user's home configuration.
- Shared static assets may be installed under a documented system path if required.
- Installation must back up each managed existing-user configuration path before modification.
- The installer must track only files and settings it owns.
- Restore must never remove unrelated files or user-created content.
- Prefer XFCE-supported configuration interfaces over editing undocumented internal state.
- Avoid system-wide defaults until user-level configuration is validated.

## 4. Installation model

The first prototype should use a transparent, idempotent user-level setup script with explicit prerequisite checks. It must not silently use sudo, add repositories or install packages.

A versioned .deb package may be introduced after the configuration and restore behaviour stabilizes. Packaging is a distribution mechanism for the desktop customization, not a new package-management system.

## 5. Security and privacy

- No background daemon is required for the initial product.
- No telemetry, analytics or automatic diagnostic upload.
- No root execution for desktop-session configuration.
- Any future privileged operation must use established system authorization and be separately reviewed.
- Treat user configuration as user data: back it up before modification.
- Do not execute downloaded scripts or fetch assets during installation.

## 6. Performance

- Prefer existing XFCE components and avoid duplicate services.
- Avoid persistent polling and unnecessary autostart applications.
- Keep animations optional and restrained.
- Measure the custom desktop against a clean XFCE baseline.
- The 4 GB minimum target remains unvalidated until tested on a named physical reference system.

## 7. Out of scope

Standalone ISO creation, bootloader/kernel work, installer customization, custom package management, custom update repositories, custom window manager, custom launcher engine, custom settings daemon, Android runtime and Windows compatibility integration.

## 8. Validation requirements

Validate on the actual reference Xubuntu LTS environment:
- clean user install;
- existing user with pre-existing XFCE settings;
- repeat installation;
- restore/uninstall;
- missing optional plugins;
- keyboard-only navigation;
- dark/light rendering;
- display scaling and multiple displays where available;
- resource use and desktop responsiveness.

A VM result does not establish broad physical hardware compatibility.
