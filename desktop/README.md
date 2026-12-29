# Desktop Configuration

This directory will contain only first-party XFCE configuration and integration assets.

Planned layout:

- `xfce/`: version-controlled panel, workspace, window and Application Finder configuration.
- `shortcuts/`: desktop launchers and user-facing shortcuts.
- `defaults/`: documented default values and templates.

Rules:
- Do not copy an entire live user's `~/.config/xfce4` directory into the repository.
- Keep generated state and machine-specific identifiers out of version control.
- Prefer XFCE-supported configuration interfaces.
- Record the XFCE and plugin versions used to validate each configuration.
- Do not include privileged system changes or package installation in this directory.

No production configuration has been added yet. The exact reference VM and installed XFCE versions must be recorded first.
