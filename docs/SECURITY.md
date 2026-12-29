# Lawreay Desktop Security Principles

**Status:** Security requirements for the desktop customization layer; implementation not yet validated.

## 1. Security boundary

Lawreay Desktop runs on an existing Xubuntu LTS installation. Ubuntu/Xubuntu remains responsible for kernel security, boot security, drivers, system accounts, authentication, firewall, package signatures and system updates. Lawreay Desktop must not replace those mechanisms.

## 2. Installation safety

- Desktop-session configuration must run as the logged-in user, not root.
- Scripts must validate the operating system and XFCE environment before making changes.
- Never silently install packages, add repositories or download executable content.
- Back up every existing configuration path before modifying it.
- Track only files and settings managed by Lawreay Desktop.
- Repeated installation must be safe and must not create duplicate panel entries.
- Restore/uninstall must preserve unrelated user data and settings.
- Do not use broad recursive deletion or overwrite entire configuration directories without a verified backup.
- Fail clearly when a required XFCE plugin or configuration utility is missing.

## 3. Privilege and process rules

- No privileged daemon or custom authorization service is permitted in v1.0.
- No application is to be launched as root for convenience.
- If a future feature genuinely requires administrative access, use established system authorization and obtain a separate security review.
- Do not disable firewall, Secure Boot, package signature checks or other upstream security controls.

## 4. Privacy

- No telemetry, usage analytics, hardware inventory collection or automatic diagnostic uploads.
- Local logs may be used for troubleshooting but must not contain secrets or unnecessary personal data.
- Any future diagnostic sharing must be initiated explicitly by the user.

## 5. Supply chain and licensing

- Use packages from configured, trusted Xubuntu/Ubuntu repositories.
- Do not add third-party repositories in the installer.
- Pin or record versions for bundled assets and scripts where practical.
- Verify licences before redistributing fonts, icon themes, wallpapers or other third-party assets.
- Keep third-party notices and attribution intact.

## 6. Threats to test

- Unsupported host distribution or missing XFCE components.
- Malformed or unexpected user configuration.
- Partial installation or interrupted script execution.
- Repeated install and uninstall cycles.
- Existing custom panel layouts and user-created launchers.
- Symlinks or unexpected file types in managed configuration paths.
- Accidental deletion or overwriting of unrelated files.

## 7. Release requirements

A release must demonstrate safe backup and restore, idempotent installation, no unexpected privileged actions, no automatic network activity, and no unrelated file deletion. Policy statements are not proof; inspect scripts and test their behaviour.
