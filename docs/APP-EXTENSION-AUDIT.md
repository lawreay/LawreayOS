# Tiny Core 16.2 everyday application audit

**Source:** Successful LawreayOS Alpha CI run #42, commit `91743a3afbd9c0e68f7ea457d05f30ab43603a00`  
**Artifact:** `lawreayos-0.1.0-dev-alpha-x86_64`, `dist/desktop-extension-audit.json`  
**Scope:** Stable Tiny Core 16.x x86_64 repository metadata. No candidate in this report has been installed or runtime-tested.

Package sizes below are upstream compressed download sizes. Dependency-tree entries are upstream metadata counts, not unique incremental dependencies, installed storage or RAM. Shared dependencies may already be present in the base.

## Candidate results

| Purpose | Extension | Version | Download size | Dependency-tree entries | Direct dependencies | Initial assessment |
|---|---|---:|---:|---:|---|---|
| Web browser | `firefox-ESR.tcz` | 128.2.0 | 106MB | 72 | GTK3, NSS, SQLite, audio and related libraries | Available, but by far the largest candidate. Do not include by default until ISO-size and memory cost are measured. |
| Text editor | `leafpad.tcz` | 0.8.19 | 48K | 53 | GTK2 | Small archive, but its dependency closure is substantial. A terminal editor is already available in the base; decide whether a GUI editor is worth the GTK2 footprint. |
| PDF reader | `xpopple-xpdf.tcz` | 3.04+git20220201 | 164K | 39 | Poppler, Motif, Xorg fonts, Xt | Candidate for basic PDF viewing; validate rendering, font support and printing. |
| Archive manager | `xarchiver.tcz` | 0.5.4 | 240KB | 60 | dconf, libffi6, GTK icon cache | Candidate; validate supported formats and whether helper binaries are available for extraction. |
| Image viewer | `gpicview.tcz` | 0.2.5 | 56K | 53 | GTK2, shared MIME info, librsvg | Lightweight archive; dependency closure needs measurement. |
| Image editor | `mtpaint.tcz` | 3.49.26 | 392KB | 22 | GTK1 and image libraries | Optional, not essential to first bootable desktop. |
| Video/audio player | `mpv.tcz` | 0.41.0 | 2.2M | 131 | FFmpeg, PipeWire, EGL and many multimedia libraries | Broad format support but large dependency closure. Keep out of the base until tested. |
| Music player | `audacious.tcz` | 4.5.1 | 376K | 1 | GTK2 | Attractive low-metadata-cost candidate; validate plugin availability and actual playback. |
| Screenshot | `scrot.tcz` | 0.8 | 16K | 16 | giblib | Small command-line capture tool; may be enough initially if a simple shortcut is provided. |
| Calculator | `galculator.tcz` | 2.1.3 | 152K | 58 | GTK3, icon cache | Optional GUI utility; defer if the dependency cost is not justified. |

All listed extensions were present in the selected repository index. The audit found no missing dependency names for these entries. This is repository metadata validation only.

## Browser decision

Firefox ESR is available, but its 106MB compressed archive makes it a major ISO-size decision, not a casual default-app addition. The project should not promise a modern browser experience until its memory use, startup time, video playback and website compatibility have been tested on the actual target hardware.

Do not replace Firefox with an unverified tiny browser merely to make the ISO look small. First audit browser alternatives from the same pinned repository, then compare capability and total dependency cost.

## Proposed first application set

Keep the first desktop prototype focused:

1. PCManFM as the first proper graphical file-manager candidate (from the separate desktop audit).
2. A text editor only if its complete GTK dependency closure is justified.
3. Xpdf/Poppler as a basic PDF candidate.
4. Xarchiver only after its extraction helpers are verified.
5. GPicView as the first image-viewer candidate.
6. Defer full multimedia and optional creative tools until the desktop and networking are stable.

Firefox ESR should be evaluated separately because of its size and runtime cost. mpv should also be deferred until the media stack is validated.

## Required runtime gate

Before any candidate enters the default ISO, test:

- Clean install/load and launch from the actual LawreayOS ISO.
- Menu entry, file associations and persistence after reboot.
- Open/save dialogs, removable media and common file operations where relevant.
- Idle and active RAM, startup time, incremental download and installed storage.
- Behaviour with networking unavailable, where offline use is expected.
- Failure handling when an optional extension is unavailable.

The current Alpha image remains the known-good boot baseline. This report does not authorize changing its default package set.
