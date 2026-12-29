> **Project ownership:** Lawreay Desktop is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# LawreayOS

# Lawreay Desktop v1.0 — Product and Visual Specification

**Status:** Proposed v1.0 implementation boundary, approved product direction; implementation not yet validated.
**Design direction:** Modern hybrid — Windows-inspired productivity structure with Apple-inspired visual refinement.
**Reference platform:** Xubuntu LTS with XFCE.

## 1. Product definition

Lawreay Desktop is a curated desktop configuration and customization layer for Xubuntu LTS. It is not a separate operating system distribution.

The underlying distribution owns the kernel, boot chain, drivers, system services, installer, package management, security updates and system recovery. Lawreay Desktop owns only its visual identity, desktop defaults, user-level configuration, integration scripts and documentation.

## 2. Visual system

### Design principles

- Professional, restrained and practical.
- Familiar productivity layout, not a novelty interface.
- Typography, spacing and interaction quality are more important than decorative effects.
- No neon accents, excessive gradients, noisy status indicators or persistent animation.
- Prefer native XFCE widgets and settings where they meet usability requirements.

### Colour tokens

| Token | Dark theme | Light theme | Usage |
|---|---|---|---|
| Background | `#171A20` | `#F5F6F8` | Main desktop and window background |
| Surface | `#222832` | `#FFFFFF` | Panels and primary surfaces |
| Elevated | `#303A48` | `#E9EDF2` | Menus and secondary controls |
| Accent | `#3984E8` | `#2468C8` | Focus and primary actions |
| Text | `#F4F5F7` | `#20242B` | Primary text |
| Secondary text | `#AAB4C3` | `#5D6673` | Supporting text |
| Border | `#39414D` | `#D9DEE6` | Dividers and control boundaries |

Colour values are initial design tokens. Contrast must be checked against WCAG 2.2 AA before release, and actual XFCE theme rendering must be inspected.

### Typography

- Preferred typeface: Inter where installed and legally distributable.
- Fallback: Noto Sans, then the system sans-serif default.
- Use a clear hierarchy with restrained weights.
- Avoid tiny labels and excessive font-size variation.
- Do not bundle a font until its licence and package availability are verified.

### Icons

- Use one coherent, maintained icon theme.
- Prefer clear symbolic icons over decorative illustrations.
- Preserve upstream application icons where replacing them would reduce recognition.
- Do not create a large bespoke icon set for v1.0.

## 3. Desktop layout

### Top system panel

- Full-width or near-full-width top panel.
- Application/workspace access on the left.
- Workspace indicator and active-window context where supported.
- System tray, network, audio, power/battery and clock on the right.
- Use existing XFCE panel plugins and system services.

### Main desktop

- Minimal wallpaper with sufficient contrast for desktop icons.
- Desktop icons are optional and must not be required for core navigation.
- Standard window controls, resizing and keyboard navigation remain intact.
- Use XFCE's existing window manager and compositing capabilities.

### Bottom application dock

- Fixed bottom position by default.
- Favourite application launchers and running-application indicators.
- Use an XFCE panel configured as a dock before introducing a separate dock dependency.
- Keep hover and focus feedback subtle.
- Avoid continuous animation and resource-heavy effects.
- Dock position and visibility must remain configurable through supported XFCE controls.

### Launcher and settings

- Use XFCE Application Finder for keyboard-first application search, configured to the confirmed Super-key shortcut where supported.
- Use XFCE Settings Manager and existing settings panels.
- Do not build a custom launcher engine or custom settings application in v1.0.
- Do not introduce a second configuration database or privileged settings service.

## 4. Interaction and accessibility

- Retain standard XFCE/Linux keyboard shortcuts.
- Keep keyboard focus visible.
- Ensure launcher, panel and settings are operable without a mouse.
- Preserve standard touchscreen input where supported by XFCE, Linux input drivers and individual applications.
- Respect system text scaling and high-contrast/accessibility settings where supported.
- Avoid hover-only access to important actions.
- Keep animations short and disable or reduce them where the system's accessibility or performance settings require it.

## 5. v1.0 implementation scope

### Included

1. Theme tokens and dark/light appearance configuration.
2. Wallpaper and a small curated set of desktop assets.
3. XFCE top panel configuration.
4. XFCE bottom dock configuration.
5. Application Finder shortcut and search behaviour.
6. Existing XFCE Settings Manager integration.
7. User-level configuration installer with pre-change backup.
8. Restore/uninstall mechanism that returns the user's prior configuration.
9. Documentation and automated checks for package/configuration contents.

### Explicitly excluded

- Standalone ISO, live USB, boot menu or custom installer.
- Kernel, bootloader, drivers, system update engine or package repository.
- Custom package manager, application store or privileged system settings daemon.
- Custom window manager, file manager, launcher engine or settings engine.
- Android runtime, APK execution, Wine integration and developer-tool bundles.
- Telemetry, usage analytics or automatic diagnostic uploads.
- Automatic deletion or migration of user files.
- Unattended replacement of existing XFCE configuration.

## 6. Installation and configuration safety

- Installation must detect an unsupported platform and stop with a clear message.
- Installation must not run the desktop session as root.
- User configuration changes must be scoped to the current user unless a documented system-wide asset requires administrator access.
- Before changing an existing user's XFCE configuration, create a timestamped backup and record exactly which paths are managed.
- Installation must be repeatable without creating duplicate panel items or accumulating configuration fragments.
- Uninstall/restore must restore the pre-install configuration where a backup exists.
- Never delete user-created files or unrelated XFCE configuration.
- Missing optional XFCE plugins must produce a clear diagnostic; do not silently install packages or add third-party repositories.
- No network access is required for applying the desktop configuration once prerequisites are installed.

## 7. Performance and compatibility validation

The 4 GB RAM minimum and 8 GB recommended targets are goals to validate, not established claims.

Record on a named reference system:
- Idle memory use after a fixed settling period.
- CPU activity from desktop-related background processes.
- Login-to-usable-desktop time.
- Launcher response and application launch responsiveness.
- Dock/panel behaviour under normal use.
- Behaviour with compositing enabled and disabled.
- Display scaling, multi-monitor and supported touchscreen behaviour.

Compare against a clean Xubuntu XFCE baseline where practical. Do not invent a pass threshold before collecting baseline measurements.

## 8. Release acceptance

v1.0 is not complete until:
- Installation works on a clean supported Xubuntu LTS user session.
- Existing-user configuration is backed up before modification.
- Re-running installation does not duplicate or corrupt settings.
- Restore/uninstall returns the prior configuration without removing unrelated user data.
- Dark and light themes render consistently.
- Keyboard navigation and accessibility basics are checked.
- No unexpected network services or telemetry are introduced.
- Resource measurements and tested platform details are published.
- Known limitations and manual prerequisites are documented.

## 9. Change control

Any proposal to add a custom application, daemon, repository, compatibility runtime or standalone image must identify the user problem, maintenance owner, security boundary, performance cost and test plan. Features without a clear v1.0 need remain deferred.
