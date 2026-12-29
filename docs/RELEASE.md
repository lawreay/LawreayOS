# Lawreay Desktop Release and Support Policy

**Status:** Initial release policy for the desktop customization layer.

## 1. Release model

Lawreay Desktop is distributed as configuration assets and installation tooling for a supported Xubuntu LTS installation. It is not a standalone operating system and does not publish an ISO.

Ubuntu/Xubuntu security updates, kernel updates, drivers, system packages and support lifecycle remain the responsibility of the upstream distribution.

## 2. Compatibility policy

- Initial architecture: x86_64.
- Reference distribution: a specifically recorded Xubuntu LTS release.
- Do not claim compatibility with every Ubuntu flavour or XFCE version.
- Each release must publish the tested Xubuntu release, XFCE version and required plugin packages.
- Support for another distribution or major XFCE version requires explicit testing.

## 3. Versioning

Use semantic versioning for Lawreay Desktop configuration releases:
- MAJOR: incompatible configuration or migration changes.
- MINOR: backward-compatible desktop features or appearance additions.
- PATCH: fixes, documentation and safe asset updates.

Record the supported host distribution and configuration schema/version in each release.

## 4. Upgrade and restore

- Back up managed user configuration before applying an upgrade that changes existing settings.
- Never overwrite user-created content without a documented backup and restore path.
- Explain material configuration changes in release notes.
- Provide a tested restore/uninstall procedure.
- Do not claim that restoring desktop configuration rolls back Ubuntu packages or system updates.

## 5. Distribution and integrity

Release artifacts may include a source archive, versioned install package if justified, checksums, release notes and installation instructions. Publish through the project's official GitHub repository. Do not introduce an independent APT repository or update service for v1.0.

## 6. Support

Support is limited to the host distribution versions and XFCE configurations explicitly listed as tested. Users should retain normal upstream Xubuntu update and security support. Lawreay Desktop-specific defects are maintained by this project and may require a separate update.

## 7. Release readiness

Do not publish a stable release until the [release checklist](RELEASE-CHECKLIST.md) passes and the exact test environment and known limitations are documented.
