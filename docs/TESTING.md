> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Testing Strategy

**Current target:** Tiny Core Linux x86_64 personal-use prototype.

A bootable VM is only an early signal. It does not prove physical hardware compatibility, secure operation or reliable persistence.

## TC-0 baseline tests
- Record exact image version, architecture, userspace, kernel and extension repository.
- Verify source checksum/signature where available.
- Boot unmodified image in VM.
- Test display, keyboard, pointer, shutdown/reboot and basic network.
- Record guest RAM, base ISO size and boot time.

## TC-1 remaster tests
- Record source ISO checksum and remaster tool/version.
- Record all changed files, extensions and startup settings.
- Verify output image integrity and boot structure.
- Boot remastered image and compare against unmodified baseline.
- Confirm no unexpected services or personal data were introduced.

## TC-2 hardware and desktop tests

On the owner's reference hardware, record CPU and architecture, RAM and storage, GPU and driver, Ethernet/Wi-Fi chipset and firmware, display, keyboard, pointer, touchpad, audio, USB storage and suspend/resume where relevant. Test persistence across reboot and backup restoration.

## Resource tests

Measure idle RAM after a defined warm-up, RAM with normal owner workloads, boot-to-usable-desktop time, ISO size, extension download and installed sizes, persistent storage, CPU use and background services. Compare each addition against baseline and remove components that do not justify their cost.

## Compatibility tests
- Native Linux extensions: install, launch, update and remove.
- Wine: one selected Windows application, with user-owned prefix and no root execution.
- Android: feasibility first; verify kernel, Binder, namespaces, graphics, container and memory prerequisites before attempting a runtime.
- macOS compatibility is not tested because it is out of scope.

## Security and recovery tests

Review extension sources and integrity. Confirm normal applications run unprivileged. Review listening ports and firewall behaviour. Verify persistence and backup restoration. Test recovery from a failed extension or configuration change. Ensure images contain no secrets or personal data.

## Evidence

Every test record must include date, source revision, exact hardware/VM configuration, commands or steps, result, logs where useful and known limitations. Mark unrun tests as not run. Never claim physical hardware support based only on VM results.
