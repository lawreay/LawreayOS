# Desktop stack decision and integration plan

**Status:** Reversible JWM + PCManFM prototype prepared; default desktop remains Tiny Core FLWM + Wbar until owner VM validation.
**Base system:** TinyCorePure64 16.2 x86_64.
**Priority:** Distinct LawreayOS identity, familiar desktop usability, and low resource cost.

## Product requirement

LawreayOS needs a conventional graphical file manager that feels closer to Windows File Explorer than a bare file browser. It must support:

- Sidebar or directory tree and clear folder navigation.
- Icon and detailed-list views, sorting, and useful file properties.
- Copy, move, rename, delete, and multi-selection.
- Hidden files and readable file extensions.
- Open-with/application associations.
- Removable storage visibility and safe mount/unmount integration.
- Archive handling where supported by the selected package ecosystem.

The file manager must be an established open-source project. Do not write a replacement. Fluff is explicitly excluded. Package size alone is not a product requirement.

## Desktop integration rule

Use established open-source projects for file management, window management, taskbar/panel, application menu and process monitoring. LawreayOS work is limited to selecting compatible extensions, configuration, branding, desktop entries and small integration scripts. This is recorded as D-124 in the decision register.

## Current baseline

- Keep the Tiny Core supplied FLWM + Wbar desktop as the fallback.
- Preserve its boot and persistence behaviour.
- Do not remove or overwrite its startup configuration while experimenting.
- Compare alternatives against the same VM configuration.

## File manager audit: Tiny Core 16.x x86_64

The CI metadata audit completed successfully on 2026-12-31. All listed candidate extensions and their declared dependency closures were present in the official repository index, with no missing dependencies or metadata errors.

| Candidate | Version | Compressed package size | Dependency-tree entries | Assessment |
| --- | ---: | ---: | ---: | --- |
| PCManFM | 1.3.2 | 128 KiB | 58 | Best first prototype: conventional GTK file manager with familiar sidebar/folder workflow. |
| Xfe | 1.46.2 | 2.3 MiB | 38 | Strong Explorer-style alternative; larger package, smaller dependency closure, FOX toolkit. |
| ROX-Filer | 2.11 | 592 KiB | 53 | Established, but desktop-oriented workflow is less familiar. |
| emelFM2 | 0.9.1 | 616 KiB | 53 | Dual-pane workflow; less familiar for general users. |
| emelFM3 | 0.9.1.2 | 612 KiB | 59 | GTK3 dual-pane alternative; not interchangeable with emelFM2. |
| Nautilus | 45.2.1 | 592 KiB | 143 | Reject for this low-resource prototype: very large dependency closure and GNOME-oriented integration. |

The dependency-tree counts include shared libraries and are not equivalent to extra installed bytes or RAM. The audit is metadata screening, not runtime proof. PCManFM is the first prototype because it offers a conventional graphical folder workflow with a much smaller package and dependency footprint than Nautilus. Xfe remains the next comparison candidate if PCManFM fails the usability or hardware tests.

## Window manager and panel audit

| Component | Version | Compressed size | Dependency-tree entries | Decision |
| --- | ---: | ---: | ---: | --- |
| JWM | 2.3.7 | 100 KiB | 37 | First reversible prototype; combines window manager, task list, pager, menu and tray. |
| Openbox | 3.6.1 | 260 KiB | 40 | Do not pair with JWM; adds a separate panel requirement. |

The exact JWM 2.3.7 startup script from Tiny Core 16.x was inspected in CI. It copies default user configuration, generates a system menu, invokes OnDemand integration, and sets ownership/permissions. No reproducible defect was found. Do not patch upstream.

## Process monitoring

- htop 3.3.0-dev is available with one dependency-tree entry, but it is terminal-based.
- htop is not a graphical Task Manager. Do not label it as one.
- GNOME System Monitor 45.0.2 is blocked because its dependency tree references missing libsigc++.tcz. Do not bundle it.
- LXTask and XFCE Task Manager are not listed in the stable Tiny Core 16.x x86_64 extension index. htop remains a terminal fallback, not a graphical replacement.

## Prototype implementation

The first desktop experiment uses existing software only:

- JWM 2.3.7 for window management, task list, bottom panel, workspace pager, clock and application menu.
- PCManFM 1.3.2 for graphical file management.
- Tiny Core's existing aterm terminal and LawreayOS About utility.
- LawreayOS charcoal/orange configuration (#171717, #F47721, #F7F4ED).

Files:

- branding/lawreayos-jwmrc: standalone JWM configuration.
- scripts/lawreayos-desktop-prototype: session-only extension loader and launcher.
- tests/test_desktop_prototype.py: XML and rollback-behaviour checks.

Run lawreayos-desktop-prototype --apply from a terminal inside the graphical VM session. The script uses tce-load -wil, so the extensions are downloaded and loaded for the current session without being added to OnBoot. It runs Tiny Core's own jwm_initmenu generator to retain installed-app, system-tool and OnDemand entries, backs up an existing ~/.jwmrc, validates the new config with jwm -p, opens PCManFM, then replaces FLWM with JWM.

**Rollback:** reboot the VM. The default FLWM session remains configured because this prototype does not edit boot scripts, .xsession, bootlocal.sh, or onboot.lst. The previous JWM configuration is retained at ~/.jwmrc.lawreayos-prototype-backup.

This prototype is not included in the default ISO and is not yet validated in the owner's VM.

## Runtime test plan

On the same VM and ISO baseline, test:

- Home, root and mounted-volume navigation.
- Sidebar, list/icon views, sorting and file properties.
- Copy, move, rename, delete and multi-select.
- Hidden files, permissions and file properties.
- Open-with and launching installed applications.
- USB/removable-media detection, mount, unmount and safe removal.
- Persistence after reboot and backup/restore.
- JWM task list, menu, clock, workspace pager, focus, move/resize, maximize and close.
- Five consecutive cold boots after a later integrated build.

Compare baseline and candidate under the same VM configuration:

- Cold boot reliability.
- Time from boot to usable desktop.
- Idle RAM after settling.
- Extension storage footprint.
- File-manager launch time.
- Stability during 30 minutes of basic use.

Do not claim removable-media support based only on opening local folders. Mounting is a system integration responsibility and must be tested.

## Integration rules

1. Keep Tiny Core 16.2 x86_64 as the package ecosystem. Use only matching .tcz extensions and repository-declared dependencies.
2. Do not use Debian, Ubuntu, Arch, Fedora or dCore packages as substitutes.
3. Preserve Tiny Core boot, extension, home backup and persistence mechanisms.
4. Keep FLWM available as a recovery path until a replacement passes repeated VM boots.
5. Do not make optional applications boot-critical.
6. Avoid a display manager, session manager, compositor, desktop portal or background service unless a verified dependency requires it.
7. Apply the LawreayOS identity through configuration, wallpaper, menus and icons. Do not fork upstream applications merely to change their appearance.
8. Preserve upstream copyright notices and package licence information.
9. Prefer one well-integrated file manager over bundling several alternatives.

## Sources and limits

- Tiny Core 16.x x86_64 stable extension index: https://distro.ibiblio.org/tinycorelinux/16.x/x86_64/tcz/
- Tiny Core extension installation and dependency guidance: https://wiki.tinycorelinux.net/doku.php?id=wiki:install_apps
- Tiny Core app selection describes PCManFM as a file manager/explorer: https://wiki.tinycorelinux.net/doku.php?id=wiki:a_selection_of_useful_apps
- JWM configuration guide: https://joewing.net/projects/jwm/guide.html

Repository metadata and CI tests do not prove runtime compatibility. The owner must test the prototype in the VM before any default desktop change.
