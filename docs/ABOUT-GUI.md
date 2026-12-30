# About LawreayOS GUI

The About dialog provides the operating system name, release, tagline, base distribution, architecture, running kernel and project repository.

## Install

With persistent Tiny Core extension storage configured, run as the normal desktop user:

```sh
lawreayos-about-setup
```

The setup command installs the official Tiny Core `Xdialog` extension, adds it to `onboot.lst`, and creates a FLWM menu entry.

Right-click an empty area of the desktop and choose **About-LawreayOS**.

## Design

The dialog uses the existing lightweight FLWM desktop and the OS release metadata at `/etc/lawreayos-release`. It does not add a new desktop environment or background service.
