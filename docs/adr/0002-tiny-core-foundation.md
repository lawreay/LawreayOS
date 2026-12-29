> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../../COPYRIGHT.md) for the full policy.

# ADR-0002: Tiny Core x86_64 personal-use foundation

- **Status:** Accepted direction; implementation validation pending
- **Date:** 2026-12-29
- **Decision owner:** Project owner
- **Related decisions:** D-116 through D-123
- **Related documents:** [Tiny Core evaluation](../TINY-CORE-EVALUATION.md), [Architecture](../ARCHITECTURE.md), [Roadmap](../ROADMAP.md)

## Context

The former Ubuntu-based plan accumulated a desktop, installer, package repository and broad compatibility scope that exceeds the owner's current goal. The owner wants a personal operating system that is small, uses little RAM and contains only selected functionality. The project is also intended to build practical understanding of Linux distribution engineering.

Tiny Core Linux is modular and uses extensions, making it a plausible foundation for a deliberately small system. The project must use a fully 64-bit userspace and matching extension ecosystem to align with its x86_64 target.

## Decision

Use Tiny Core Linux x86_64 as the active LawreayOS foundation direction. Start with an authenticated, unmodified 64-bit image in the existing VM. Preserve Tiny Core's kernel, startup, extension, boot and persistence mechanisms. Add only components required for the owner's actual workflows.

Native Linux applications and working networking are first priorities. Windows compatibility through Wine and Android compatibility through a suitable runtime are separate experiments after the basic desktop. macOS application compatibility is out of scope.

## Consequences

### Positive
- Small starting point and control over installed components.
- Direct learning of Linux boot, extension, persistence and remastering mechanisms.
- No need to reproduce a full desktop distribution or installer at the outset.

### Negative and trade-offs
- More manual integration and hardware troubleshooting than a conventional desktop distribution.
- Tiny Core's extension ecosystem may not contain every required driver or application.
- Windows and Android compatibility may be impractical due to dependencies, kernel requirements, RAM and maintenance.

### Security and licensing
- Verify upstream image integrity and extension provenance.
- Preserve Tiny Core and third-party notices.
- Review the licence of every extension before remastering or sharing an image.
- Do not run ordinary applications or Wine as root.
- Test persistence and backup before storing important data.

### Performance and resource impact
- Measure the complete image and runtime, not only the tiny base ISO.
- Record extension sizes, idle RAM, workload RAM, boot time and background processes.
- Do not set final minimum hardware claims until tested on the owner's device.

### Maintenance and migration
- Use one Tiny Core release and its matching x86_64 extensions.
- Do not mix packages from unrelated distributions.
- Keep custom configuration and extension manifests separate from upstream files.
- Reassess if essential hardware or daily-use applications require disproportionate custom maintenance.

## Validation plan

1. Verify the current official 64-bit image and matching extension repository.
2. Boot the unmodified image in the VM.
3. Record architecture, kernel, boot, display, input, network and resource measurements.
4. Create a branded remaster using documented upstream tools.
5. Test persistence, networking and essential hardware on the owner's reference machine.
6. Evaluate Wine and Android only after the basic desktop passes.

Acceptance of this direction is not evidence that the system is implemented or validated.
