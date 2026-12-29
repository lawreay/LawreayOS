# Installation and Restoration Scripts

Scripts in this directory will apply and restore Lawreay Desktop configuration.

Required safety properties:
- Check the supported Xubuntu/XFCE environment before changing anything.
- Never run the desktop configuration as root.
- Do not silently install packages, add repositories or download remote content.
- Back up every existing configuration path before modifying it.
- Track only paths and settings owned by Lawreay Desktop.
- Make repeated installation safe and idempotent.
- Provide an explicit restore/uninstall path.
- Never remove unrelated user files or configuration.
- Print actionable errors and return non-zero on failure.

The first implementation is intentionally deferred until the reference VM's OS release, XFCE version and installed panel plugins are recorded.
