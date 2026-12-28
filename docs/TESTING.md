> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](https://github.com/lawreay/LawreayOS/blob/main/COPYRIGHT.md) for the full policy.

# LawreayOS Testing Strategy

**Status:** Test strategy for planning and future implementation.

A successful build is not proof that an operating system is installable, secure or compatible with target hardware. Test the complete user journey and record the exact environment.

## 1. Test levels

### Build and static validation
- Reproducible build inputs and documented build steps.
- Package manifest and dependency validation.
- Static analysis and linting for custom code.
- License and attribution checks.
- Secret scanning.

### Automated tests
- Unit tests for custom applications and utilities.
- Integration tests for APT operations and authorization boundaries.
- Configuration validation.
- Installer workflow tests where supported by the selected engine.
- Upgrade and migration tests in disposable environments.

### Virtual-machine tests
Use VMs for repeatable early checks:
- UEFI and Legacy BIOS boot.
- Secure Boot where the VM environment supports meaningful validation.
- Installer paths and filesystem options.
- User creation and permissions.
- Updates and recovery scenarios.

VM tests do not replace physical hardware testing.

### Physical hardware tests
Test representative target devices and record:
- CPU and architecture.
- RAM and storage type.
- GPU and driver.
- Wi-Fi/Bluetooth chipset and firmware.
- Firmware mode and Secure Boot state.
- Display resolution and scaling.
- Test result and known limitations.

## 2. Minimum hardware validation

The agreed minimum is 4 GB RAM and 30 GB storage. The recommended target is 8 GB RAM or more and 64 GB storage or more.

At minimum, validate:
- Idle memory usage.
- Boot time.
- Login and desktop responsiveness.
- Browser and basic application usage.
- Memory pressure with common workloads.
- Update installation space requirements.
- Suspend/resume and battery behaviour on laptops.

Do not claim the 4 GB baseline is suitable for Android runtime or heavy Windows applications without separate evidence.

## 3. Installation test matrix

Test every supported installation mode:
- UEFI and Legacy BIOS.
- Secure Boot enabled and disabled where applicable.
- EXT4 and Btrfs.
- Automatic and manual partitioning.
- Clean installation.
- Windows dual-boot.
- Erase-and-install.
- Offline installation.
- Installation failure and recovery.

Use disposable disks or virtual disks for destructive tests. Never test destructive installer paths on a machine containing valuable data.

## 4. Hardware and desktop tests

Validate:
- Intel integrated graphics detection and acceleration.
- External displays, resolution and scaling.
- Wi-Fi connection, reconnect and missing firmware handling.
- Bluetooth discovery, pairing and audio.
- Speakers, headphones, microphones and volume controls.
- Common media playback.
- Touchpad, keyboard, brightness and power controls where applicable.
- Shutdown, restart, sleep and resume.

## 5. Security tests

Validate:
- Firewall enabled after installation and expected inbound policy.
- Standard user cannot perform privileged operations without authorization.
- Application manager does not bypass APT trust or authorization.
- Unknown files do not auto-execute.
- Shell script execution requires confirmation.
- Wine applications run without root privileges.
- Repository signature failures are rejected.
- Installer destructive actions require explicit confirmation.
- Diagnostic exports do not leak credentials or private user files.

## 6. Update and upgrade tests

Test:
- No updates available.
- Normal security and maintenance updates.
- Interrupted download.
- Interrupted package configuration.
- Low disk space.
- Required restart.
- Failed or invalid repository metadata.
- Upgrade between each supported LTS pair.
- Recovery from failed upgrade.

## 7. Release evidence

For each release candidate, record:
- Build identifier and source revision.
- ISO checksum.
- Test environment and hardware details.
- Automated test results.
- Physical hardware results.
- Known defects and accepted limitations.
- Security review findings.
- Upgrade and recovery evidence.

Do not mark a test as passed without a recorded result. Clearly label tests not run and hardware not available.
