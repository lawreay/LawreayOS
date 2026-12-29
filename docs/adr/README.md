> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../../COPYRIGHT.md) for the full policy.

# Architecture Decision Records

> **Current direction (2026-12-29):** LawreayOS is a personal-use, learning-oriented system based on **Tiny Core Linux x86_64**. Keep the base, ISO, installed software, background services and RAM use as small as practical. Add only hardware support, networking, desktop utilities and applications the owner actually needs. Use one matching Tiny Core 64-bit extension ecosystem; never mix packages from Debian, Ubuntu, Fedora or Arch. Native Linux applications come first. Windows applications through Wine and Android applications through a suitable runtime are separate experiments, not guaranteed features. macOS application compatibility is out of scope. Former Ubuntu/Xubuntu, APT, Ubuntu installer and Ubuntu LTS plans are historical, not active build instructions. Nothing is validated until tests are recorded. See [Tiny Core evaluation](https://github.com/lawreay/LawreayOS/blob/main/docs/TINY-CORE-EVALUATION.md).

Architecture Decision Records (ADRs) preserve the reasoning behind important technical choices so future contributors can understand why a design exists.

Use an ADR for decisions that are costly to reverse or affect security, updates, installation, compatibility, data formats, system services or long-term maintenance.

## Process

1. Confirm the problem and constraints.
2. List realistic options, including keeping the current approach.
3. Describe operational, security, performance and maintenance trade-offs.
4. Keep the ADR in **Proposed** status until the project owner approves it.
5. On approval, change status to **Accepted**, add the decision to docs/DECISIONS.md and update affected design documents.
6. If the decision is later replaced, mark the old ADR **Superseded** and link the replacement. Do not erase its history.

## Naming

Use sequential names:
- 0001-short-title.md
- 0002-short-title.md

Copy the structure from [the ADR template](0000-template.md).

## Status values

- Proposed
- Accepted
- Rejected
- Superseded

An ADR records a decision and its rationale. It does not prove the implementation is complete or validated.


## Current decisions

- [ADR-0001: First bootable image build approach](0001-first-image-build-approach.md) (Superseded; historical Ubuntu/Xubuntu prototype).
- [ADR-0002: Tiny Core x86_64 personal-use foundation](0002-tiny-core-foundation.md) (Accepted direction; validation pending).
