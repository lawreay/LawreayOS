# Tiny Core 16.2 desktop extension audit

**Audit source:** Tiny Core 16.x x86_64 stable extension repository  
**Audit revision:** LawreayOS CI build `52905515054` (2026-12-31)  
**Scope:** Repository metadata only. No extension was installed or launched as part of this audit.

This audit is a selection aid, not approval to add packages to the default ISO. Reported package sizes are repository download sizes. Dependency-tree counts are the number of extension entries in the upstream `.tree` metadata; they are not installed-size estimates, RAM usage or unique additional dependencies after accounting for packages already present.

## File manager candidates

| Extension | Version | Download size | Dependency-tree entries | Direct dependencies | Assessment |
|---|---:|---:|---:|---|---|
| `pcmanfm.tcz` | 1.3.2 | 128K | 58 | `libfm`, `update-desktops` | Best first runtime candidate for a conventional graphical file manager. GTK3/libfm dependency closure needs measurement. |
| `rox-filer.tcz` | 2.11 | 592K | 53 | `gtk2` | Lightweight alternative worth a runtime comparison; its desktop-oriented workflow may need more configuration for the requested Explorer-like experience. |
| `emelfm2.tcz` | 0.9.1 | 616KB | 53 | `gtk2` | Dual-pane workflow; less familiar as a default general-purpose file manager. |
| `emelfm3.tcz` | 0.9.1.2 | 612KB | 59 | `adwaita-icon-theme`, `gtk3` | GTK3 alternative; no clear advantage over PCManFM from metadata alone. |
| `xfe.tcz` | 1.46.2 | 2.3M | 38 | `fox` | Larger package and FOX dependency stack. Keep as a comparison candidate, not the default. |
| `nautilus.tcz` | 45.2.1 | 592KB | 143 | GNOME desktop, Tracker, GTK4/libadwaita and related services | Reject for the lightweight default. Its dependency closure is disproportionate for this project. |

### File manager recommendation

Test **PCManFM first**, with ROX-Filer as the fallback comparison. Do not confuse the small 128K PCManFM archive with the full cost: its upstream dependency tree contains 58 entries. Measure the actual incremental download/storage cost after excluding dependencies already included in the Tiny Core base, then measure idle and active RAM.

The user explicitly requires a proper file manager. Fluff is excluded and is not a candidate.

## Window manager and process monitor

| Extension | Version | Download size | Dependency-tree entries | Assessment |
|---|---:|---:|---:|---|
| `jwm.tcz` | 2.3.7 | 100K | 37 | Strong candidate for a combined window manager, panel/task list and menu. Replaces FLWM; requires session, menu and tray integration tests. |
| `openbox.tcz` | 3.6.1 | 260K | 40 | Window manager only. It does not provide the complete taskbar/menu experience by itself; avoid pairing it with JWM without a demonstrated need. |
| `htop.tcz` | 3.3.0-dev | 152K | 1 | Useful terminal process monitor, but not a graphical Task Manager. |

JWM's exact Tiny Core 16.x startup scripts and default configuration files were also extracted by the same successful CI run and uploaded with the build artifact. The current prototype still uses FLWM + Wbar; JWM has not been validated in the running VM.

## Validation limits and next work

- The CI audit confirmed that the listed packages and their metadata files exist in the selected stable x86_64 repository, and that no dependency names were missing from the repository index.
- Metadata does not establish runtime compatibility, memory use, launch reliability, removable-drive handling, file associations, menu integration or persistence.
- No desktop component is approved for the default ISO by this audit.
- Next: test PCManFM and ROX-Filer in a disposable VM branch; compare JWM against the current FLWM + Wbar desktop separately.
- Extend the same repository audit to browser, text editor, PDF reader, archive manager, image viewer, audio/video player, screenshot and calculator candidates before deciding the default application set.

## Source of truth

The machine-readable source report is `dist/desktop-extension-audit.json` in the CI artifact `lawreayos-0.1.0-dev-alpha-x86_64` for run `52905515054`. This document summarizes the relevant metadata and records the selection boundary.
