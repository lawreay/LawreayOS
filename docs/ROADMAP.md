> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Roadmap

**Current phase:** Tiny Core x86_64 baseline and personal-use prototype.  
**Release dates:** Not committed.

## TC-0: Verify the foundation
- Select the official current Tiny Core 64-bit image.
- Verify source integrity and record version, kernel, architecture and extension repository.
- Boot unmodified in the existing VM.
- Test display, input, shutdown/reboot and basic networking.
- Record guest RAM, ISO size and boot time.

**Exit:** Reproducible unmodified x86_64 baseline boots and extension compatibility is understood.

## TC-1: Create LawreayOS identity
- Preserve an untouched upstream source image.
- Maintain a small declarative extension/configuration manifest.
- Apply basic branding and desktop configuration.
- Use documented Tiny Core remastering tools.
- Verify output structure and boot behaviour.

**Exit:** Branded remaster boots and can be reproduced from recorded inputs.

## TC-2: Usable personal desktop
- Establish persistent home/configuration and backup/restore.
- Validate Ethernet and Wi-Fi on the owner's hardware.
- Add a minimal file manager, terminal, browser and essential utilities.
- Validate graphics, audio, USB and laptop power functions as applicable.
- Measure RAM, storage, boot time and background services.

**Exit:** Owner can complete agreed daily tasks with acceptable resource use.

## TC-3: Windows application experiment
- Verify Wine availability/build feasibility for the selected release.
- Test one actual Windows application the owner needs.
- Measure dependencies, storage, memory and reliability.
- Keep Wine optional and user-scoped.

**Exit:** Evidence-based decision to retain, defer or reject Wine.

## TC-4: Android feasibility
- Inspect kernel configuration, Binder, namespaces and memory-sharing support.
- Evaluate graphics, container runtime, Android image size and RAM impact.
- Test only after TC-2 is stable.

**Exit:** Working proof or documented blocker and maintenance estimate.

## Future distribution decision
A public stable release is not currently planned. Any future distribution to others requires a separate owner decision and review of licences, security updates, reproducibility, installer safety, supported hardware and maintenance capacity.

## Scope guardrails
Keep the base small and background services low. Do not build a custom kernel, package manager, driver framework, network stack or installer without demonstrated necessity. No macOS support or universal Windows/Android compatibility promise. Do not add software without a real owner workflow and measured resource cost.
