> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../../COPYRIGHT.md) for the full policy.

# ADR-NNNN: Short decision title

> New ADRs must evaluate the active Tiny Core x86_64 personal-use architecture unless the project owner explicitly changes direction. Do not copy obsolete Ubuntu/Apt/installer assumptions from historical ADRs.

> **Current direction (2026-12-29):** LawreayOS is a personal-use, learning-oriented system based on **Tiny Core Linux x86_64**. Keep the base, ISO, installed software, background services and RAM use as small as practical. Add only hardware support, networking, desktop utilities and applications the owner actually needs. Use one matching Tiny Core 64-bit extension ecosystem; never mix packages from Debian, Ubuntu, Fedora or Arch. Native Linux applications come first. Windows applications through Wine and Android applications through a suitable runtime are separate experiments, not guaranteed features. macOS application compatibility is out of scope. Former Ubuntu/Xubuntu, APT, Ubuntu installer and Ubuntu LTS plans are historical, not active build instructions. Nothing is validated until tests are recorded. See [Tiny Core evaluation](https://github.com/lawreay/LawreayOS/blob/main/docs/TINY-CORE-EVALUATION.md).

- **Status:** Proposed
- **Date:** YYYY-MM-DD
- **Decision owner:** Project owner
- **Related decisions:** D-XXX, if applicable
- **Related documents:** Relative links

## Context

Describe the problem, why a decision is needed now, and the constraints. Include confirmed requirements and distinguish assumptions from facts.

## Options considered

### Option A: Name

Benefits:
- 

Costs and risks:
- 

### Option B: Name

Benefits:
- 

Costs and risks:
- 

### Option C: Keep the current approach

Benefits:
- 

Costs and risks:
- 

## Decision

State the selected option only after approval. If still proposed, leave the selection explicitly undecided.

## Rationale

Explain why the selected option best satisfies the requirements and constraints.

## Consequences

### Positive
- 

### Negative and trade-offs
- 

### Security and privacy
- 

### Performance and resource impact
- 

### Maintenance and migration
- 

## Validation plan

List tests, prototypes, hardware checks, operational exercises or evidence required. A decision is not validated merely because it is accepted.

## Change history

- YYYY-MM-DD: Initial proposal.
