> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](https://github.com/lawreay/LawreayOS/blob/main/COPYRIGHT.md) for the full policy.

# LawreayOS Release and Support Policy

**Status:** Confirmed release direction with operational details still open.

## 1. Release model

Confirmed:
- Major LawreayOS releases will be based on Ubuntu LTS releases.
- Upgrades between LTS bases must be tested before LawreayOS supports them.
- LawreayOS support lifetime will align with the corresponding Ubuntu LTS support period.
- LawreayOS will publish stable releases only.
- There is no planned public testing or development channel.

The exact Ubuntu LTS base for the first release has not been selected.

## 2. Support responsibility

Using an Ubuntu LTS base does not automatically maintain LawreayOS-specific software.

The project must maintain and security-fix its own components, including any custom settings interface, application manager, launcher integration, installer customizations, themes or system utilities that it distributes.

Before a release is announced, publish:
- The upstream Ubuntu LTS base and its relevant support dates.
- The LawreayOS release support end date.
- Which components are maintained by Ubuntu and which are maintained by LawreayOS.
- Known exceptions and any packages with shorter support windows.

Do not advertise a support date beyond what the project can actually sustain.

## 3. Stable-only policy

Only tested, approved changes should reach users through the official stable channel.

Development builds may be used privately by maintainers for engineering and quality assurance, but this does not create a public release channel.

## 4. Updates

The intended user experience is:
- Automatic update checks and notifications.
- User-controlled installation.
- Clear update descriptions and sizes.
- Visible progress and errors.
- Restart notice when required.
- Clear distinction between Ubuntu updates and LawreayOS-specific updates.

The update transport, repository hosting, signing-key lifecycle and release metadata remain unresolved.

## 5. LTS upgrades

A new Ubuntu LTS base does not automatically mean an immediate supported LawreayOS upgrade.

Before enabling an upgrade path, test:
- Supported starting release and target release.
- Package and configuration migrations.
- Desktop and login behaviour.
- Bootloader and Secure Boot behaviour.
- Network, graphics, audio and power management.
- User data preservation.
- Recovery from interrupted or failed upgrades.
- LawreayOS-specific components and third-party integrations.

Publish only upgrade paths that have passed the defined test matrix.

## 6. Release artifacts

The release process should eventually publish:
- ISO image.
- Cryptographic checksum.
- Authenticity/signature verification instructions.
- Release notes and known issues.
- Supported hardware and installation limitations.
- Support lifecycle information.

Exact artifact signing and hosting processes are still to be designed.
