# ADR-0001: First bootable image build approach

- **Status:** Superseded by D-116; prototype not authorized for execution
- **Date:** 2026-12-29
- **Decision owner:** Project owner
- **Related decisions:** D-001, D-047, D-048, D-068, D-069
- **Related documents:** [MVP specification](../MVP-SPEC.md), [Architecture](../ARCHITECTURE.md), [Roadmap](../ROADMAP.md)

## Context

LawreayOS needs a repeatable Ubuntu 26.04 LTS x86_64 live image with XFCE, offline installation capability and a maintainable customization process. The first engineering milestone must avoid rebuilding Ubuntu's installer, boot infrastructure or desktop environment.

The ISO engineering ceiling is 6 GB maximum. This is a ceiling, not a target size, and the complete standard offline installation must take priority. Canonical's published Ubuntu 26.04.1 desktop ISO is approximately 6.0 GB. The published Xubuntu 26.04.1 desktop ISO is approximately 4.8 GB, while Xubuntu Minimal is approximately 3.0 GB. These are upstream image sizes, not predictions of the final LawreayOS image size.

Canonical's current image documentation:
- [Ubuntu 26.04.1 release images](https://releases.ubuntu.com/26.04/)
- [Xubuntu 26.04.1 release images](https://cdimages.ubuntu.com/xubuntu/releases/26.04.1/release/)
- [Canonical guide to creating installer images](https://ubuntu.com/hardware/docs/image-cookbook/howto/images/create_installer_image/)
- [Canonical guide to customizing installer images](https://ubuntu.com/hardware/docs/image-cookbook/howto/images/customize_installer_image/)

Canonical documents `livecd-rootfs` as its image-building tool and documents the Xubuntu desktop and Xubuntu minimal configurations. Canonical's image-customization guide recommends `livefs-editor` for modifying an existing live-installer image rather than patching the multi-stage image build tools directly.

## Options considered

### Option A: Start from Xubuntu Minimal and customize the existing installer image

Use the official Xubuntu Minimal 26.04.1 AMD64 image as the prototype base. Apply controlled customizations with `livefs-editor`, using a version-pinned Python environment and a declarative YAML action file. Keep the source ISO checksum, action file, tool version and output checksum in the build record.

Benefits:
- XFCE is already the desktop foundation.
- The published minimal image is approximately 3.0 GB, leaving more room for required offline packages than the full desktop image.
- Reuses an existing Ubuntu-family live installer and bootable image.
- Canonical documents `livefs-editor` as the recommended route for modifying an existing installer image.
- Lowest initial engineering effort for proving the live-image workflow.

Costs and risks:
- Canonical's customization guide recommends `livefs-editor` for modifying existing installer images, but the tool README explicitly says desktop installer ISO support has not been thoroughly considered. Xubuntu Minimal desktop compatibility is therefore an unverified assumption and a prototype gate, not an established capability.
- The tool is not a Canonical product and is not supported as such; pin and review an exact source revision before use.
- The image's existing package choices and installer assumptions must be understood before adding/removing packages.
- The resulting image must be checked for boot integrity, package consistency, offline installation, UEFI/Legacy BIOS and Secure Boot behaviour.
- Upstream changes may require updating the action file or pinned tool version.

### Option B: Build the Xubuntu Minimal image configuration with Canonical's livecd-rootfs tooling

Use the Ubuntu 26.04 `livecd-rootfs` package and its documented build scripts with the Xubuntu minimal project configuration, then maintain LawreayOS-specific package/configuration hooks.

Benefits:
- Uses Canonical's image-build tooling and documented Xubuntu minimal configuration.
- Greater control over package selection and build-time customization.
- Better potential foundation for a long-term reproducible pipeline if the required hooks and build environment are maintained.

Costs and risks:
- More complex than modifying an existing installer image.
- The package documentation warns that `livecd-rootfs` changes significantly between Ubuntu releases.
- Requires a deeper understanding of Ubuntu image seeds, hooks, installer layers and build environment.
- Risks spending time recreating infrastructure already provided by the upstream Xubuntu image.

### Option C: Start from the full Ubuntu Desktop image and add XFCE

Benefits:
- Starts from the Ubuntu Desktop image and its existing desktop installer experience.

Costs and risks:
- The published image is approximately 6.0 GB before LawreayOS customizations.
- Adding XFCE before removing GNOME risks duplicate desktop components, applications, services and storage.
- More work to achieve the desired lightweight desktop and ISO budget.
- Does not align with the project's already confirmed XFCE-first desktop foundation.

## Decision

**Historical decision (2026-12-29):** Option A was approved only as a bounded prototype. This authorization was later superseded by D-116 before the prototype was executed. Use the official Xubuntu Minimal 26.04.1 AMD64 image with a reviewed, pinned `livefs-editor` revision and a version-controlled YAML action file.

The first execution gate is a no-op/round-trip integrity test proving that the tool can read and repack this desktop ISO without damaging its boot structure. Only if that gate passes may the prototype proceed to one harmless file change and one small package addition. Any unsupported desktop-specific structure, unexplained warning, integrity failure or broken boot path is a stop condition.

This approval does **not** select a permanent production build toolchain, authorize the full LawreayOS package set, approve installer customization for release, or approve a stable release build. Option B remains the fallback for evaluation if Option A fails. Option C is not recommended.

## Rationale

At the time of the original distribution proposal, Option A was considered the shortest path to a bootable prototype and uses an upstream XFCE image rather than layering a second desktop environment onto Ubuntu Desktop. It also provides the most favourable starting ISO size of the compared published images.

This historical proposal was prototype authorization, not proof that the 6 GB engineering ceiling will be met and not approval of a permanent production pipeline. Package additions, offline installer content and the final compressed image must be measured. The installer and firmware paths must be validated before any release decision.

## Consequences

### Positive
- Reduces initial image-building complexity.
- Keeps XFCE as the native desktop foundation.
- Preserves a clear route to a more controlled build pipeline if required.

### Negative and trade-offs
- Adds a pinned third-party image-editing tool to the build process.
- May require migration to direct livecd-rootfs builds later.
- The upstream minimal image's installer behaviour may constrain customization.

### Security and privacy
- Verify the source ISO using Canonical's published checksums and signature before modification.
- Pin the customization tool to a reviewed version/commit and inspect its dependencies.
- Do not place signing keys, credentials or personal data in image customization files.
- Inspect the resulting image for unexpected services, repositories and telemetry.
- Preserve upstream package signatures and APT trust; do not bypass package verification.

### Performance and resource impact
- The smaller upstream image provides package-size headroom, but does not prove the installed system meets the 4 GB RAM requirement.
- Measure idle memory, workload memory pressure, boot time and installed footprint on real hardware.

### Maintenance and migration
- Keep customization actions declarative and source-controlled.
- Record the source ISO version and checksum for every build.
- Re-evaluate the toolchain on Ubuntu LTS base upgrades.
- Migrate to Option B only if repeatability, security, installer integrity or long-term maintenance requires it.

## Validation plan

Before accepting Option A:
1. Verify the official Xubuntu Minimal ISO checksum and signature.
2. Review the livefs-editor source, dependencies, supported actions and exact revision; install it in an isolated Linux build environment.
3. First prove that the tool can read and repack the Xubuntu Minimal desktop ISO without breaking its boot structure. Treat any unsupported desktop-specific structure or unexplained warning as a stop condition.
4. If the no-op/round-trip check is successful, create a minimal customization that changes one harmless file and adds one small package.
5. Build the output ISO and verify its checksum and internal file/boot structure.
6. Boot it in UEFI and Legacy BIOS virtual machines.
7. Boot it on at least one physical reference system.
8. Verify XFCE login, network, audio, display, keyboard, pointer and live-session behaviour.
9. Run the existing installer and complete an offline installation on a disposable disk.
10. Confirm the installed package state and boot path; test Secure Boot where available.
11. Record build duration, ISO size, package manifest, tool revision, test environment and limitations.

This prototype is no longer part of the active product. Do not execute it or add distribution packages.

## Change history

- 2026-12-29: Initial proposal based on Canonical's Ubuntu 26.04 image documentation and published Ubuntu/Xubuntu image sizes.
- 2026-12-29: Clarified that desktop ISO compatibility is explicitly unverified in the tool README; added a no-op/round-trip integrity gate before any customization.
- 2026-12-29: Accepted Option A for a bounded prototype only. Production toolchain selection and full image customization remain unapproved.
