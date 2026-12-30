# LawreayOS Clipboard

## Scope

The first clipboard utility is a small graphical text clipboard tool for the Tiny Core 16.2 desktop. It uses the official Tiny Core x86_64 extensions:

- `Xdialog.tcz` for the graphical menu and dialogs.
- `xclip.tcz` for access to the X11 clipboard.

The application is intentionally not a replacement for the desktop's native text-entry shortcuts or the Fluff file manager.

## Install

After booting LawreayOS with persistent Tiny Core extension storage configured, run:

```sh
lawreayos-clipboard-setup
```

The setup command loads Xdialog and xclip, adds both extensions to `onboot.lst`, and creates a FLWM menu entry in `~/.wmx`.

Open the FLWM menu by right-clicking an empty area of the desktop and select **LawreayOS-Clipboard**.

## Available actions

- **Copy new text:** enter text and place it on the X11 clipboard.
- **View current clipboard:** inspect text currently on the clipboard.
- **Clear clipboard:** clear the current text selection after confirmation.

To paste copied text into another graphical application, focus its text field and use `Ctrl+V`. Terminal paste shortcuts vary by terminal; Tiny Core's default aterm commonly uses middle-click or `Shift+Insert`.

## Privacy and limitations

- This utility does not maintain clipboard history or write copied content to disk.
- Clipboard content is available to other applications running in the same desktop session, as normal for X11.
- The first version handles text only, not copied files, images or rich clipboard formats.
- File copy/cut/paste remains the responsibility of the file manager. Validate those operations separately in Fluff.
- The GUI utility does not change how applications implement their own copy/paste shortcuts.
