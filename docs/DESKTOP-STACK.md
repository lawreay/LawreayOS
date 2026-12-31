# Desktop stack decision and integration plan

**Status:** Desktop replacement remains an optional experiment. The current Tiny Core desktop stays as the fallback and default until a candidate passes VM validation.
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

The file manager must be an established open-source project. Do not write a replacement. Fluff is explicitly excluded from the candidate list. Package size alone is not a product requirement.

## Desktop integration rule

Use established open-source projects for file management, window management, taskbar/panel, application menu and process monitoring. LawreayOS work is limited to selecting compatible extensions, configuration, branding, desktop entries and small integration scripts. This is recorded as D-124 in the decision register.

## Current baseline

- Keep the Tiny Core supplied FLWM + Wbar desktop as the fallback.
- Preserve its boot and persistence behaviour.
- Do not remove or overwrite its startup configuration while experimenting.
- Compare alternatives against the same VM configuration.

## File manager candidates in Tiny Core 16.x x86_64

The official stable extension index currently lists the following relevant candidates:

| Candidate | Package size in index | Initial assessment |
| --- | ---: | --- |
| PCManFM | 128 KiB | First modern GTK file-manager candidate to audit. Familiar sidebar-and-folder workflow; dependency closure previously measured at 58 entries. |
| Xfe | 2.2 MiB | Strong Windows Explorer-style candidate. Worth serious consideration; its dependency metadata and runtime behaviour must be measured. |
| ROX-Filer | 592 KiB | Established graphical file manager, but its desktop-oriented workflow may differ from the desired Explorer-style experience. |
| emelFM2 | 616 KiB | Dual-pane manager; capable but its two-pane workflow is less familiar to many desktop users. |
| emelFM3 | 612 KiB | Another maintained repository candidate to inspect; do not assume it is interchangeable with emelFM2. |
| Nautilus | 592 KiB | Familiar modern file-manager concept, but likely carries a heavier GNOME-oriented dependency footprint. Audit before considering. |

Package sizes are compressed extension sizes, not installed memory cost. Dependency-tree entry counts are not equivalent to additional packages or RAM because the base desktop may already provide shared libraries. The new CI audit will collect exact version, licence, direct/transitive dependencies, missing dependency names, and package file lists for each candidate.

**No file manager is selected yet.** The previous Fluff proposal is removed. Do not add any of these candidates to the default ISO until the comparison and runtime tests are complete.

## Window manager and panel candidates

JWM remains a possible combined window-manager and panel experiment. Its tray can provide a menu button, task list, pager and clock without adding a separate panel. The official repository metadata previously reported JWM 2.3.7 and 37 dependency entries.

Openbox remains a fallback only if JWM fails usability tests. Openbox does not supply a complete taskbar/menu by itself, so combining it with another panel adds moving parts. Do not install JWM and Openbox together in the default boot list.

## Process monitoring

- htop is available as a terminal process monitor.
- htop is not a graphical Task Manager. Do not label it as one.
- GNOME System Monitor is currently blocked because its dependency tree references missing `libsigc++.tcz`. Do not bundle it until the repository closure is repaired or independently resolved.

## Integration rules

1. Keep Tiny Core 16.2 x86_64 as the package ecosystem. Use only matching `.tcz` extensions and their repository-declared dependencies.
2. Do not use Debian, Ubuntu, Arch, Fedora or dCore packages as substitutes.
3. Preserve Tiny Core boot, extension, home backup and persistence mechanisms.
4. Keep FLWM available as a recovery path until a replacement passes repeated VM boots.
5. Do not make optional applications boot-critical.
6. Avoid a display manager, session manager, compositor, desktop portal or background service unless a verified dependency requires it.
7. Apply the LawreayOS charcoal/orange identity through configuration, wallpaper, menus and icons. Do not fork upstream applications merely to change their appearance.
8. Preserve upstream copyright notices and package licence information.
9. Prefer one well-integrated file manager over bundling several alternatives.

## JWM startup-script inspection

A Tiny Core forum report raised a question about ownership handling in JWM's `jwm_initmenu`. A separate discussion notes that the dot separator in `chown "$USER".staff` is accepted legacy syntax. This is not a confirmed defect. CI now downloads the exact JWM package from the Tiny Core 16.x x86_64 repository and inspects the packaged script. Review the resulting artifact before making any patch. Do not modify upstream code without reproducing a real failure.

## Controlled implementation sequence

### 1. Candidate metadata audit

- Audit PCManFM, Xfe, ROX-Filer, emelFM2, emelFM3 and Nautilus.
- Compare dependency closures and package file lists.
- Verify candidate executable paths, file associations, MIME integration and any volume-management requirements.
- Exclude candidates with missing dependencies or unsupported package assumptions.
- Select one candidate for a reversible VM prototype.

### 2. File manager runtime test

On the same VM and ISO baseline, test:

- Home, root and mounted-volume navigation.
- Directory tree/sidebar and list/icon views.
- Copy, move, rename, delete and multi-select.
- Hidden files, permissions and file properties.
- Open-with and launching installed applications.
- USB/removable-media detection, mount, unmount and safe removal.
- Persistence after reboot and backup/restore.

Do not claim removable-media support based only on the file manager opening local folders. Mounting is a system integration responsibility and must be tested.

### 3. JWM session experiment

- Inspect the exact packaged startup script.
- Add JWM only to an isolated experimental build configuration.
- Configure a LawreayOS bottom tray with menu button, task list, clock and pager.
- Verify X startup, keyboard/mouse input, window decorations, focus, move/resize, maximize, close and shutdown.
- Keep FLWM selectable as rollback.

### 4. Measure and compare

Compare baseline and candidate under the same VM configuration:

- Cold boot reliability.
- Time from boot to usable desktop.
- Idle RAM after settling.
- Extension storage footprint.
- File-manager launch time.
- Stability during 30 minutes of basic use.
- Configuration persistence and recovery.

Require five consecutive cold boots without a blank screen or manual repair before considering a default switch. Do not invent a RAM threshold before measuring the baseline.

## Rollback

- Keep FLWM startup configuration and its extension set intact.
- Put experimental extensions and session configuration in a separate manifest/build option.
- A failed candidate must be removable by disabling that manifest and rebuilding the ISO.
- No default ISO change until owner VM testing and explicit approval.

## Sources and limits

- Tiny Core 16.x x86_64 stable extension index: https://distro.ibiblio.org/tinycorelinux/16.x/x86_64/tcz/
- Tiny Core extension installation and dependency guidance: https://wiki.tinycorelinux.net/doku.php?id=wiki:install_apps
- Tiny Core app selection describes PCManFM as a file manager/explorer: https://wiki.tinycorelinux.net/doku.php?id=wiki:a_selection_of_useful_apps
- Xfe project description and upstream source should be checked before any adoption.
- JWM configuration guide: https://joewing.net/projects/jwm/guide.html

The current metadata audit is read-only. It does not download or install candidate packages into the VM or the default ISO. Repository metadata is a screening step, not proof of runtime compatibility.
