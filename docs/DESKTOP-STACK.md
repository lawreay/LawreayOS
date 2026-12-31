# Desktop stack decision and integration plan

**Status:** Recommended direction for a controlled experiment. Initial package-catalogue audit completed; full dependency and runtime validation remain.
**Base system:** TinyCorePure64 16.2 x86_64.
**Priority:** Distinct LawreayOS identity and a fast, familiar desktop with minimal resource cost.

## Product requirement

The desktop should feel familiar to a Windows user without LawreayOS reimplementing mature desktop software. Use established open-source projects for file management, window management, the taskbar/menu and process monitoring. LawreayOS work is limited to selecting compatible extensions, configuration, branding, desktop entries and small integration scripts.

Do not write replacements for these applications from scratch.

## Initial repository audit

Checked the Tiny Core 16.x x86_64 stable extension index on the University of Calgary mirror, which mirrors the Tiny Core repository.

| Extension | Catalogue result | Compressed size | Initial decision |
| --- | --- | ---: | --- |
| `jwm.tcz` | Present | 100 KiB | Preferred panel + window-manager candidate |
| `pcmanfm.tcz` | Present | 128 KiB | Preferred graphical file-manager candidate |
| `htop.tcz` | Present | 152 KiB | Available process monitor; terminal-based, not a GUI Task Manager |
| `openbox.tcz` | Present | 260 KiB | Available, but not preferred unless paired with a suitable panel |
| `lxpanel.tcz` | No match in stable index | — | Do not depend on it |
| `lxtask.tcz` | No match in stable index | — | Do not depend on it |

The index also lists dependency metadata for JWM, PCManFM and Openbox. Their full `.info`, `.dep`, `.md5.txt` and recursive dependency closure still need to be inspected and validated before packaging. Catalogue presence is not proof that an extension loads or works on our exact image.

## Revised component direction

The original Openbox + LXPanel + PCManFM + LXTask proposal is rejected as the default plan because two of its four named extensions were not found in the current stable x86_64 catalogue.

The simpler candidate is:

| User-facing capability | Candidate project | Responsibility |
| --- | --- | --- |
| Taskbar, Start-style menu and windows | JWM | Window management, bottom tray, task list, root menu, clock and virtual desktop pager |
| File Explorer | PCManFM | File browsing, locations, mounts and file operations |
| Task/process monitor | htop initially | Process and resource monitoring in a terminal; a graphical task-manager extension remains unresolved |

JWM is particularly promising because its own documented default tray includes a menu button, task list, pager and clock. This removes the need to add a separate panel application. It is configurable through an XML file and supports custom root menus and tray placement.

Openbox remains a fallback candidate only if JWM fails a real usability test. Do not install Openbox and JWM together in the default boot list.

**Task Manager caveat:** htop is not a graphical replacement for Windows Task Manager. Do not mislabel it as one. First validate the JWM + PCManFM desktop; then assess whether a suitable GUI process manager exists in the matching repository without dragging in an oversized dependency stack. A GUI process manager can be deferred if no lightweight compatible candidate exists.

## Integration rules

1. Keep Tiny Core 16.2 x86_64 as the only package ecosystem. Install only matching `.tcz` extensions and their repository-declared dependencies.
2. Do not use Debian, Ubuntu, Arch, Fedora or dCore `.deb`/SCE package instructions as a substitute for Tiny Core extensions.
3. Preserve Tiny Core's boot, extension, home backup and persistence mechanisms.
4. Keep the existing FLWM desktop available as a recovery path until the replacement has passed repeated VM boots.
5. Do not make optional applications boot-critical. Start with the minimum required desktop components.
6. Avoid a display manager, session manager, compositor, desktop portal or background service unless a verified dependency requires it.
7. Keep the LawreayOS charcoal/orange identity through wallpaper, panel configuration, menu entries and icons. Do not fork upstream applications to change their appearance.
8. Preserve upstream notices and each extension's licence information.

## Remaining package audit before implementation

For JWM, PCManFM and htop:

- Read exact `.info`, `.dep` and `.md5.txt` metadata from the 16.x x86_64 repository.
- Resolve the complete dependency closure recursively.
- Record upstream version, architecture, licence, compressed size and dependency count.
- Check GTK, Xorg, D-Bus, udev, mount and removable-media integration requirements.
- Confirm every dependency exists in the same 16.x x86_64 repository.
- Compare the packages with extensions already present in the current TinyCorePure64 image to avoid duplicates.
- Use Tiny Core's own extension tools to load packages and verify integrity; do not manually copy binaries into the root filesystem.

## Controlled implementation sequence

### Desktop experiment A: JWM session

- Inspect the JWM extension and dependency closure.
- Add it to an isolated experimental build configuration, not the default production extension list.
- Configure a LawreayOS bottom tray with a clearly labelled menu button, task list, clock and pager.
- Configure the menu with existing applications and LawreayOS utilities.
- Verify X startup, keyboard/mouse input, window decorations, focus, move/resize, maximize, close and shutdown.
- Record boot time, idle RAM and loaded extensions.

### Desktop experiment B: PCManFM

- Add PCManFM after JWM is stable.
- Test local disks, removable USB media, mount/unmount, file operations, hidden files and launching applications.
- Check whether it requires any additional volume-management service. Do not add one without evidence.
- Set it as the default file manager only after these tests pass.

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

**Proceed with JWM + PCManFM as the first desktop prototype, with htop as the initial process monitor.** Finish the dependency audit, then test JWM in a reversible build while retaining FLWM. Do not add the proposed stack to the default ISO or claim a GUI Task Manager until a compatible extension is verified.
