# Desktop stack decision and integration plan

**Status:** Proposed experiment only. The current confirmed decision D-122 still starts with the desktop supplied by Tiny Core. No desktop replacement is approved for the default image.
**Base system:** TinyCorePure64 16.2 x86_64.
**Priority:** Distinct LawreayOS identity and a fast, familiar desktop with minimal resource cost.

## Product requirement

The desktop should feel familiar to a Windows user without LawreayOS reimplementing mature desktop software. Use established open-source projects for file management, window management, the taskbar/menu and process monitoring. LawreayOS work is limited to selecting compatible extensions, configuration, branding, desktop entries and small integration scripts.

Do not write replacements for these applications from scratch. This implementation rule is recorded as D-124 in the decision register.

## Initial repository audit

Checked the official Tiny Core 16.x x86_64 extension index on ibiblio; the University of Calgary mirror was used as a cross-check.

| Extension | Version | Reported package size | Recursive dependency entries | Result |
| --- | --- | ---: | ---: | --- |
| `jwm.tcz` | 2.3.7 | 100 KiB | 37 | Available; all metadata and dependencies resolve |
| `fluff.tcz` | 1.0.9 | 60 KiB | 31 | Available; all metadata and dependencies resolve |
| `emelfm.tcz` | 0.9.2 | 98 KiB | 2 | Available, but depends on legacy GTK1/GLib1 |
| `pcmanfm.tcz` | 1.3.2 | 128 KiB | 58 | Available; all metadata and dependencies resolve |
| `htop.tcz` | 3.3.0-dev | 152 KiB | 1 | Available; terminal-based, not a GUI Task Manager |
| `openbox.tcz` | 3.6.1 | 260 KiB | 40 | Available, but JWM already supplies a panel/task list |
| `gnome-system-monitor.tcz` | 45.0.2 | 220 KiB | 68 | Reject for now: dependency tree references missing `libsigc++.tcz` |
| `lxpanel.tcz` | — | — | — | No match in stable index |
| `lxtask.tcz` | — | — | — | No match in stable index |

The read-only CI audit fetched each candidate's `.info`, `.dep`, `.tree` and `.md5.txt` metadata and checked recursive dependency names against the official index. JWM + Fluff have 43 unique dependency entries between them, compared with 65 for JWM + PCManFM. These are repository dependency counts, not a measurement of additional packages needed on the current VM: some libraries may already be loaded by Tiny Core's existing desktop. GNOME System Monitor's dependency closure is incomplete in the current index because `libsigc++.tcz` is missing; it must not be included in the image. Catalogue metadata is not proof of runtime compatibility.

## Revised component direction

The original Openbox + LXPanel + PCManFM + LXTask proposal is rejected as the default plan because two of its four named extensions were not found in the current stable x86_64 catalogue.

The proposed optional desktop experiment is:

| User-facing capability | Candidate project | Responsibility |
| --- | --- | --- |
| Taskbar, Start-style menu and windows | JWM | Window management, bottom tray, task list, root menu, clock and virtual desktop pager |
| File Explorer | Fluff first; PCManFM only if required | Fluff is the smaller tested candidate; PCManFM has a substantially larger dependency closure |
| Task/process monitor | htop initially | Process and resource monitoring in a terminal; a graphical task-manager extension remains unresolved |

JWM is a possible taskbar/window-manager experiment because its tray can provide a menu button, task list, pager and clock without a separate panel. It is configurable through XML. However, JWM adds a 37-entry dependency tree, so compare it against the existing FLWM + Wbar baseline before choosing it.

Openbox remains a fallback candidate only if JWM fails a real usability test. Do not install Openbox and JWM together in the default boot list.

**Task Manager caveat:** htop is not a graphical replacement for Windows Task Manager. Do not mislabel it as one. GNOME System Monitor is present in the index but its dependency tree references the missing `libsigc++.tcz`, so it is not a valid candidate until upstream fixes the repository. Defer a GUI process manager rather than importing foreign packages or building one.

## Integration rules

1. Keep Tiny Core 16.2 x86_64 as the only package ecosystem. Install only matching `.tcz` extensions and their repository-declared dependencies.
2. Do not use Debian, Ubuntu, Arch, Fedora or dCore `.deb`/SCE package instructions as a substitute for Tiny Core extensions.
3. Preserve Tiny Core's boot, extension, home backup and persistence mechanisms.
4. Keep the existing FLWM desktop available as a recovery path until the replacement has passed repeated VM boots.
5. Do not make optional applications boot-critical. Start with the minimum required desktop components.
6. Avoid a display manager, session manager, compositor, desktop portal or background service unless a verified dependency requires it.
7. Keep the LawreayOS charcoal/orange identity through wallpaper, panel configuration, menu entries and icons. Do not fork upstream applications to change their appearance.
8. Preserve upstream notices and each extension's licence information.

## Known upstream risk

A Tiny Core forum report from July 2025 notes the `chown "$USER".staff ...` line in the JWM extension's `jwm_initmenu`. A separate Tiny Core discussion notes that the dot separator is accepted legacy syntax, so this is not a confirmed defect by itself. Inspect the exact 16.x x86_64 package file and verify ownership behaviour on TinyCorePure64 16.2 before changing anything. Do not patch or override upstream code without reproducing a real failure. Sources: https://forum.tinycorelinux.net/index.php?topic=27663.0 and https://forum.tinycorelinux.net/index.php?topic=6311.0

## Remaining runtime validation before implementation

Metadata audit is implemented in `scripts/audit-tinycore-desktop-extensions.py`. It reads `.info`, `.dep`, `.tree`, `.list` and `.md5.txt`, checks dependency names against the repository index, and never installs packages. The expanded audit found GNOME System Monitor references missing `libsigc++.tcz`; the CI candidate set excludes that blocked package. The helper's unit tests and the full image pipeline passed on the preceding candidate set; the `.list` inspection addition is undergoing a fresh CI run. Before packaging any component:

- Inspect the exact JWM extension file list and `jwm_initmenu` startup script, including the reported ownership issue.
- Compare the audited dependency closure with extensions already loaded by the current TinyCorePure64 desktop.
- Verify Fluff's mount, removable-media, file-association and hidden-file behaviour on the rebuilt ISO.
- Load JWM only in a reversible VM experiment, keeping FLWM available.
- Measure idle RAM, boot time, and extension storage impact against the FLWM + Wbar baseline.
- Do not add a GUI system monitor until its upstream dependency closure is complete and verified. GNOME System Monitor is currently blocked by the missing `libsigc++.tcz` entry.

## Controlled implementation sequence

### Desktop experiment A: JWM session

- Inspect the JWM extension and dependency closure.
- Add it to an isolated experimental build configuration, not the default production extension list.
- Configure a LawreayOS bottom tray with a clearly labelled menu button, task list, clock and pager.
- Configure the menu with existing applications and LawreayOS utilities.
- Verify X startup, keyboard/mouse input, window decorations, focus, move/resize, maximize, close and shutdown.
- Record boot time, idle RAM and loaded extensions.

### Desktop experiment B: Fluff

- Use the existing Fluff extension first; the owner previously reported that it launched and persisted in the working VM. Repeat that check on the new ISO.
- Test local disks, removable USB media, mount/unmount, file operations, hidden files and launching applications.
- Check whether it requires any additional volume-management service. Do not add one without evidence.
- Keep PCManFM as a fallback only if Fluff fails required usability tests; its dependency tree is 58 entries compared with Fluff's 31.

### Desktop experiment C: process monitoring

- Validate htop as a lightweight process monitor.
- Keep it accessible from the JWM menu.
- Continue looking for a compatible graphical task manager only if the user experience genuinely needs one.

## Acceptance criteria

Compare the candidate with the current FLWM baseline in the same VM configuration.

| Measure | Required evidence |
| --- | --- |
| Boot reliability | 5 consecutive cold boots without a blank screen or manual repair |
| Recovery | FLWM can still be selected if the candidate session fails |
| Core usability | Menu, tray, task list, window operations and file manager all work |
| Persistence | Desktop configuration survives reboot and backup/restore |
| Resource use | Idle RAM, boot time and total extension footprint recorded against FLWM |
| Stability | No repeated window-manager or file-manager crashes during a 30-minute basic-use test |
| Maintainability | Exact extension versions, dependency closure and configuration files documented |

No fixed RAM threshold is invented before measuring the baseline and candidate. If the desktop adds substantial idle memory or boot delay for little usability benefit, reduce the component set or retain FLWM.

## Rollback

- Keep the current FLWM startup configuration and its extension set intact.
- Put experimental extensions and session configuration in a separate manifest/build option.
- Do not remove or overwrite the working boot configuration during the experiment.
- A failed candidate must be removable by disabling the experimental manifest and rebuilding the ISO.

## Sources and limits

- Tiny Core 16.x x86_64 stable extension index: https://mirror.cpsc.ucalgary.ca/mirror/tinycorelinux/16.x/x86_64/tcz/
- Tiny Core extension installation and dependency guidance: https://wiki.tinycorelinux.net/doku.php?id=wiki:install_apps
- JWM official configuration guide: https://joewing.net/projects/jwm/guide.html
- JWM official configuration reference: https://joewing.net/projects/jwm/config.html
- Tiny Core dCore FLWM-to-LXDE migration: https://wiki.tinycorelinux.net/doku.php?id=dcore:migrating_from_flwm_to_lxde

The dCore migration guide documents Openbox, LXPanel and PCManFM as a possible composition and mentions LXTask. It explicitly describes a dCore/SCE workflow. Its package names, `sce-import` commands, boot settings and session setup must not be copied into TinyCorePure64 without independent verification.

## Current decision

**Keep FLWM + Wbar as the measured baseline. Investigate JWM + Fluff as an optional desktop prototype, with htop as the available process monitor.** JWM + Fluff has 43 unique dependency entries, versus 65 for JWM + PCManFM. This remains a proposal pending the D-122 scope gate, JWM startup-script inspection and VM test. Do not add these packages to the default ISO or claim a GUI Task Manager.
