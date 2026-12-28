# LawreayOS

**A lightweight, elegant Linux operating system built for everyday productivity, older hardware, and developers.**

> Project status: Planning and requirements definition
> Project name: LawreayOS
> Target architecture: Intel-based PCs, particularly systems with integrated Intel HD Graphics.

## 1. Overview

LawreayOS is a planned lightweight Linux distribution focused on performance, simplicity, usability, and a polished desktop experience.

Its visual direction takes inspiration from macOS, while maintaining the practical desktop layout and productivity features associated with Windows 11 Pro.

The goal is to provide a modern desktop experience without requiring expensive or high-end hardware.

LawreayOS will prioritize:

- Efficient resource usage.
- A clean and consistent desktop interface.
- Compatibility with common Linux applications.
- Support for selected Windows and Android applications.
- Offline-first functionality.
- Simple application management.
- Developer-friendly tools available when needed.

## 2. Hardware Requirements

### Minimum requirements

| Component    | Minimum                                                |
| ------------ | ------------------------------------------------------ |
| RAM          | 4 GB                                                   |
| Storage      | 30 GB                                                  |
| Processor    | Target Intel 4th–6th generation and compatible systems |
| Graphics     | Intel integrated graphics                              |
| Storage type | HDD or SSD                                             |

### Recommended requirements

| Component    | Recommended                                           |
| ------------ | ----------------------------------------------------- |
| RAM          | 8 GB or more                                          |
| Storage      | 64 GB or more                                         |
| Processor    | Intel 4th–6th generation or newer compatible hardware |
| Graphics     | Intel HD Graphics or better                           |
| Storage type | SSD                                                   |

An SSD is recommended for better boot times, application loading, and general responsiveness.

## 3. Desktop Environment

LawreayOS will use **XFCE as its desktop environment**, heavily customized to provide a distinct experience.

### Design direction

- macOS-inspired visual appearance.
- Clean typography and consistent spacing.
- Dark and light themes.
- Customizable accent colours.
- Simple fixed application dock.
- Minimal animations.
- Running application indicators.
- Consistent icons and system controls.

The design should remain lightweight. Visual effects must not compromise performance on supported hardware.

## 4. Desktop Applications and Features

### Custom LawreayOS Settings

A dedicated settings application will provide a unified interface for managing:

- Appearance and themes.
- Display and hardware.
- Applications.
- Network and connected devices.
- Security and privacy.
- System updates and maintenance.

The settings application should use existing Linux system services rather than rebuilding core operating-system functionality.

### File Manager

LawreayOS will provide a macOS-inspired file manager based on an existing lightweight Linux file manager.

Planned features:

- Sidebar navigation.
- Favourites and frequently accessed locations.
- Icon and list views.
- Column-style browsing where supported.
- Breadcrumb navigation.
- File previews.
- Search and sorting.
- Archive extraction.
- File associations.

### Application Launcher

A unified application launcher will provide:

- Searchable application library.
- Application categories.
- Application icons.
- Favourite applications.
- Recently used applications.
- Recognition of supported Linux, Windows, Java, and Android applications.

The initial release will not include an application store.

## 5. Application Compatibility

LawreayOS will provide support for common application formats through appropriate existing technologies.

| Format      | Planned handling                           |
| ----------- | ------------------------------------------ |
| `.exe`      | Wine                                       |
| `.msi`      | Wine/MSI                                   |
| `.deb`      | APT/package management                     |
| `.AppImage` | AppImage runtime                           |
| `.jar`      | OpenJDK                                    |
| `.zip`      | Archive manager                            |
| `.apk`      | Android runtime                            |
| `.sh`       | Shell execution with explicit confirmation |

File handling must be security-conscious.

- Unknown files must never execute automatically.
- Shell scripts must require explicit user confirmation.
- Package installation must require appropriate authentication.
- System changes must be clearly explained.
- File extensions alone must not be treated as proof that a file is safe.

### Windows Application Support

Windows compatibility will use Wine as its primary compatibility layer.

Planned capabilities:

- `.exe` and `.msi` handling.
- Application-specific Wine prefixes.
- Winetricks integration.
- Compatibility checks.
- Application configuration.
- Clean application removal where possible.

Not every Windows application will work. Compatibility will depend on the application, hardware, drivers, and required Windows components.

### Android Application Support

LawreayOS will include built-in Android integration, with Waydroid as the proposed runtime.

Planned capabilities:

- Android runtime management.
- APK installation interface.
- Android application launcher integration.
- Runtime start and stop controls.
- Hardware compatibility detection.

Android support must be conditional on hardware and system compatibility. It should not consume resources unnecessarily when inactive.

## 6. Default Applications

The initial installation will include:

1. Web browser, selected during installation.
2. File manager.
3. Media player.
4. PDF reader.
5. Archive manager.
6. Terminal.
7. Screenshot utility.
8. Image viewer.
9. Text editor.

An office suite will not be installed by default.

### Browser Selection

Users will choose their preferred browser during installation.

They may also skip browser installation and install one later.

The installation process must support offline completion, even when a browser cannot be installed immediately.

## 7. Developer Pack

LawreayOS will have a minimal default installation with an optional Developer Pack.

The proposed Developer Pack includes:

- Git.
- Visual Studio Code.
- Python.
- PHP.
- Apache.
- MariaDB.
- OpenJDK.
- Composer.
- Node.js and npm.
- Additional development utilities.

Users should be able to install the pack without manually configuring every component.

The Developer Pack must remain optional to avoid increasing the default installation size and resource requirements.

## 8. Updates and Maintenance

LawreayOS will use automatic update notifications with user-controlled installation.

Planned behaviour:

- Automatically check for available updates.
- Notify users when updates are available.
- Display update descriptions and download sizes.
- Allow users to choose when to install updates.
- Show installation progress.
- Request confirmation before restarting when necessary.
- Clearly identify important security updates.

The update system must distinguish between LawreayOS-specific updates and underlying Linux distribution updates.

## 9. Offline-First Approach

LawreayOS should remain useful without an internet connection.

Core functionality must work offline, including:

- Desktop environment.
- File manager.
- Settings.
- Installed applications.
- Application launcher.
- Local development tools.

Internet connectivity will be required for online downloads, repositories, and online services.

Where practical, the installation media should include essential packages so users are not forced to connect to the internet to complete installation.

## 10. Installer

LawreayOS will use a hybrid installer approach.

The project will customize an established Linux installation engine rather than building disk partitioning and bootloader management from scratch.

The proposed installation experience includes:

1. Welcome screen.
2. Language and accessibility settings.
3. Hardware compatibility assessment.
4. Installation type selection.
5. Disk and partition configuration.
6. User account configuration.
7. Browser selection.
8. Optional Developer Pack selection.
9. Installation progress.
10. First-boot welcome experience.

Disk operations must be clearly explained and require confirmation before destructive changes.

## 11. Live USB Experience

LawreayOS will provide a full live desktop environment.

Users can boot from a USB drive and explore the operating system before installing it.

The live environment should allow users to test:

- Desktop responsiveness.
- Wi-Fi connectivity.
- Sound.
- Bluetooth.
- Display and graphics.
- File manager.
- Basic applications.
- General hardware compatibility.

A desktop shortcut labelled **Install LawreayOS** will launch the installer.

The live session will normally be temporary. Changes may disappear after reboot unless persistence is implemented.

## 12. User Accounts and Login

LawreayOS will support optional automatic login.

Planned behaviour:

- Password-protected login by default.
- Optional automatic login.
- Ability to disable automatic login.
- Password authentication for administrative operations.
- Proper separation between standard users and system administration.

## 13. Storage Requirements

The agreed installation requirements are:

- **Minimum storage: 30 GB.**
- **Recommended storage: 64 GB or more.**
- **Preferred storage: 128 GB SSD or higher.**

Additional space may be required for Windows compatibility layers, Android applications, developer tools, updates, and user files.

## 14. Development Principles

LawreayOS will follow these principles:

1. Prefer established Linux technologies over unnecessary reinvention.
2. Keep the default installation lightweight.
3. Make optional features installable when required.
4. Prioritize stability over visual effects.
5. Avoid unnecessary background services.
6. Keep security and permissions explicit.
7. Test on actual target hardware.
8. Maintain clear documentation.
9. Separate system components to simplify maintenance.
10. Build in manageable phases.

## 15. Proposed Development Phases

### Phase 1: Foundation

- Select and validate the Linux base distribution.
- Establish the build environment.
- Configure XFCE.
- Establish hardware requirements.
- Produce a bootable development ISO.

### Phase 2: Desktop Experience

- Implement the desktop theme.
- Customize the dock.
- Customize the file manager.
- Implement the application launcher.
- Build the LawreayOS Settings interface.

### Phase 3: Application Compatibility

- Integrate Wine.
- Configure Linux package handling.
- Integrate AppImage support.
- Configure Java application handling.
- Implement safe file associations.

### Phase 4: Installation and Live Environment

- Customize the installer.
- Build the full live USB environment.
- Implement hardware checks.
- Test disk installation and first boot.

### Phase 5: Additional Integrations

- Implement Android integration.
- Build the optional Developer Pack.
- Improve application management.
- Complete offline installation support.

### Phase 6: Testing and Release

- Test on supported Intel hardware.
- Conduct security and performance testing.
- Verify update functionality.
- Document known compatibility limitations.
- Prepare the first stable release.

## 16. Important Architectural Decisions Still Pending

The following items require further research and agreement before implementation:

- Final Linux base distribution and release.
- Supported 32-bit versus 64-bit architecture.
- Bootloader and firmware compatibility.
- Filesystem defaults.
- Secure Boot support.
- Partitioning and dual-boot behaviour.
- System recovery and backup strategy.
- Update repository and package signing.
- Android runtime compatibility requirements.
- ISO size and offline package strategy.
- Long-term release and maintenance policy.

## 17. Project Philosophy

LawreayOS is not intended to be a Linux distribution that simply changes wallpapers and icons.

It aims to provide a coherent, lightweight desktop operating system with its own identity, practical application integration, and a straightforward user experience.

The priority is to build something stable, useful, maintainable, and genuinely suitable for older computers.

**LawreayOS: Lightweight by design. Built for everyday computing.**
