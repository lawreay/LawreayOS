> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Documentation

> **Current direction (2026-12-29):** LawreayOS is a personal-use, learning-oriented system based on **Tiny Core Linux x86_64**. Keep the base, ISO, installed software, background services and RAM use as small as practical. Add only hardware support, networking, desktop utilities and applications the owner actually needs. Use one matching Tiny Core 64-bit extension ecosystem; never mix packages from Debian, Ubuntu, Fedora or Arch. Native Linux applications come first. Windows applications through Wine and Android applications through a suitable runtime are separate experiments, not guaranteed features. macOS application compatibility is out of scope. Former Ubuntu/Xubuntu, APT, Ubuntu installer and Ubuntu LTS plans are historical, not active build instructions. Nothing is validated until tests are recorded. See [Tiny Core evaluation](https://github.com/lawreay/LawreayOS/blob/main/docs/TINY-CORE-EVALUATION.md).

Start with the [project README](../README.md). The active implementation direction is Tiny Core Linux x86_64 for personal use and learning; former Ubuntu-specific documents are historical.

| Document | Purpose |
|---|---|
| [Copyright and Ownership Policy](../COPYRIGHT.md) | Project ownership, permissions, public-repository limits and third-party licence boundaries |
| [Decision Register](DECISIONS.md) | Confirmed decisions, unresolved questions and change procedure |
| [Architecture](ARCHITECTURE.md) | Platform layers, component boundaries and technical constraints |
| [Desktop Stack](DESKTOP-STACK.md) | Tiny Core desktop component decision, extension audit and reversible prototype plan |
| [Package Plan](PACKAGE-PLAN.md) | Proposed package tiers, selection rules and validation evidence |
| [Prototype Execution Runbook](PROTOTYPE-EXECUTION-RUNBOOK.md) | Safe Tiny Core source verification, VM baseline, remaster and test evidence |
| [Roadmap](ROADMAP.md) | Phases, sequencing and exit gates |
| [Security](SECURITY.md) | Security principles, risks and release review checklist |
| [Release Policy](RELEASE.md) | Personal-use build and future image-sharing requirements |
| [Testing Strategy](TESTING.md) | VM baseline, physical hardware, resource and compatibility validation |
| [Documentation Maintenance](DOCUMENTATION.md) | Rules for keeping documents accurate and synchronized |
| [Release Checklist](RELEASE-CHECKLIST.md) | Evidence checklist for personal prototype images |
| [Tiny Core Foundation Evaluation](TINY-CORE-EVALUATION.md) | Authorized personal-use Tiny Core x86_64 evaluation, architecture and prototype gates |
| [Architecture Decision Records](adr/README.md) | Process and template for recording long-term technical decisions |

Repository-wide contribution and AI-agent instructions are in [AGENTS.md](../AGENTS.md). Contribution workflow is in [CONTRIBUTING.md](../CONTRIBUTING.md).

## Status discipline

These documents distinguish confirmed decisions from proposals and unresolved questions. A roadmap item is not proof of implementation. A design proposal is not a confirmed decision. A test is not passed until its result has been recorded.

## Current architecture decisions

- [ADR-0001](adr/0001-first-image-build-approach.md) is superseded and retained as historical Ubuntu/Xubuntu planning.
- [ADR-0002](adr/0002-tiny-core-foundation.md) records the active Tiny Core x86_64 direction.
