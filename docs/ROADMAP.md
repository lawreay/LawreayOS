> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Product Roadmap

**Current status:** Planning and requirements definition  
**Release dates:** Not committed

This roadmap describes sequencing and decision gates. A listed feature is not implemented merely because it appears here. The proposed first-bootable-image boundary and LawreayOS 1.0 scope are defined in [MVP-SPEC.md](MVP-SPEC.md); that specification remains a review draft until approved.

## Phase 0: Requirements and feasibility

- Maintain the confirmed decision register.
- Select the exact Ubuntu LTS base.
- Evaluate installer engines and boot support.
- Define the target hardware and firmware test matrix.
- Validate the 4 GB RAM baseline against the proposed desktop.
- Freeze the first-release package and feature scope; keep Android runtime integration deferred under D-114.
- Validate whether optional Wine packages fit the offline ISO budget without harming the 4 GB baseline.
- Define repository, package signing and update operations.
- Decide privacy and diagnostic policy.

**Exit gate:** The proposed [MVP specification](MVP-SPEC.md), architecture constraints, security model and test strategy are reviewed and explicitly approved. No distribution build begins before this gate.

## Phase 1: Bootable foundation

- Establish a reproducible build environment.
- Build the first bootable Ubuntu 26.04 LTS-based development image using the scope in [MVP-SPEC.md](MVP-SPEC.md).
- Configure XFCE and the initial LawreayOS identity without forking desktop components.
- Verify UEFI, Legacy BIOS and Secure Boot paths on available reference hardware; record untested paths explicitly.
- Verify networking, audio, graphics, keyboard, pointer, suspend/resume and power behaviour.
- Record package manifest, build inputs, ISO size, idle resource use and known hardware limitations.
- Keep custom launcher, Settings, application manager, Wine and Developer Pack outside this first-image milestone.

**Exit gate:** Repeatable image build and reliable live boot on the initial hardware matrix.

## Phase 2: Core desktop experience

- Implement visual theme, icons, wallpaper and desktop layout.
- Configure the dock and application launcher using maintainable components.
- Select and configure the file manager.
- Establish first-run and system settings experience.
- Verify keyboard navigation, accessibility basics and display scaling.

**Exit gate:** Consistent, usable desktop that remains responsive on minimum target hardware.

## Phase 3: Installation and recovery

- Select and customize an established installer.
- Implement automatic and manual partitioning.
- Implement EXT4 and Btrfs choices.
- Implement dual-boot and erase-and-install flows.
- Validate Secure Boot, EFI handling and recovery behaviour.
- Test offline installation.
- Document backup and destructive-operation warnings.

**Exit gate:** Installation and recovery test matrix passes on supported configurations. No destructive disk path is accepted without repeatable testing.

## Phase 4: Applications and updates

- Configure default applications.
- Implement the APT-backed application manager only after its privileged-operation design is reviewed.
- Configure update notifications and user-controlled installation.
- Establish the signed repository and key lifecycle before distributing custom packages.
- Test update failure handling and supported LTS upgrade paths.

**Exit gate:** Package installation, update verification and upgrade procedures are reproducible and documented.

## Phase 5: Optional integrations

Evaluate each item independently:
- Wine integration and a deliberately bounded Windows compatibility scope.
- Optional Developer Pack.
- Future Android runtime feasibility study after 1.0; no implementation work in the first-release critical path.

**Exit gate:** Each integration has a clear user need, resource budget, security review, test coverage and maintenance owner. Features that fail this gate are deferred.

## Phase 6: Release readiness

- Complete security and privacy review.
- Complete performance and hardware testing.
- Verify installer, update and recovery paths.
- Prepare release notes, known issues and support policy.
- Verify licensing, attribution and trademarks.
- Produce and verify release checksums and signed artifacts.
- Publish only when the stable release quality gates pass.

**Exit gate:** Release candidate passes all mandatory checks and has no unresolved release-blocking defects.

## Scope guardrails

The first release should prove that the base system is installable, secure, maintainable and pleasant to use. Do not allow optional compatibility features to delay a dependable desktop and installer.

No release date or feature completion is implied by this roadmap.
