# Lawreay Desktop v1.0 Release Checklist

This checklist is a release gate, not a claim that any item has passed.

## Product scope
- [ ] Release is a desktop customization layer, not a standalone OS.
- [ ] Supported Xubuntu LTS release and XFCE version are named.
- [ ] All included features are within the v1.0 product specification.
- [ ] No custom installer, package manager, repository, kernel or bootloader is included.

## Installation and restoration
- [ ] Clean-user installation tested.
- [ ] Existing-user settings backed up before changes.
- [ ] Repeated installation is idempotent.
- [ ] Interrupted installation fails safely and can be retried.
- [ ] Restore/uninstall returns managed settings without deleting unrelated data.
- [ ] Missing prerequisites produce clear diagnostics.
- [ ] No silent package installation or third-party repository addition.

## Desktop experience
- [ ] Dark theme checked.
- [ ] Light theme checked.
- [ ] Top panel and bottom dock checked.
- [ ] Application Finder shortcut and search checked.
- [ ] Keyboard-only navigation checked.
- [ ] Focus visibility and accessibility basics checked.
- [ ] Display scaling and multi-monitor limitations documented.

## Security and privacy
- [ ] No unnecessary privileged actions.
- [ ] No telemetry or automatic diagnostic upload.
- [ ] No unexpected background services or network connections.
- [ ] Third-party asset licences and notices reviewed.
- [ ] Scripts reviewed for unsafe file operations.

## Performance and compatibility
- [ ] Clean XFCE baseline recorded.
- [ ] Lawreay Desktop resource measurements recorded.
- [ ] Exact test VM and any physical devices documented.
- [ ] No unsupported hardware or compatibility claims.

## Release artifacts
- [ ] Version and release notes prepared.
- [ ] Installation, upgrade and restore instructions published.
- [ ] Checksums generated and verified.
- [ ] Known issues and limitations published.
- [ ] No release-blocking defect remains.
