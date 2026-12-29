> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Personal Build and Sharing Policy

**Status:** Personal-use project; no public stable release or support commitment.

## Current distribution model

LawreayOS is currently built for the project owner's own hardware and learning. The active base is Tiny Core Linux x86_64. There is no confirmed public release schedule, support lifetime, public update channel or general hardware support policy.

The previous Ubuntu LTS, APT repository, GitHub Pages package hosting and Ubuntu upgrade policy are historical and are not active implementation requirements.

## Updates

Use Tiny Core's upstream extension and update mechanisms for the selected release. Verify extension architecture, source, integrity where available, dependency compatibility and kernel-module matching. Do not invent an automatic update service or custom package manager for the personal prototype.

Record every manually installed extension and how it is updated or removed. Back up persistent personal data before risky changes.

## Sharing or distributing images

Before sharing a remastered image beyond the owner's own devices:
- Review Tiny Core and every included extension's licence.
- Preserve upstream copyright and attribution notices.
- Verify redistribution permissions and source-code obligations.
- Remove personal data, credentials, machine identifiers and private keys.
- Publish checksums and a clear list of included components.
- State that hardware and application compatibility is limited to tested configurations.

## Future public release decision

A public release would require a separate owner decision and a support plan covering upstream security updates, extension maintenance, image rebuilds, recovery, hardware support, release signing and user support. Tiny Core upstream maintenance does not automatically maintain LawreayOS customizations.
