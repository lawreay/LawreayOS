> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Documentation

Start with the repository [README](../README.md) for the product overview and confirmed high-level requirements.

| Document | Purpose |
|---|---|
| [Copyright and Ownership Policy](../COPYRIGHT.md) | Project ownership, permissions, public-repository limits and third-party licence boundaries |
| [Decision Register](DECISIONS.md) | Confirmed decisions, unresolved questions and change procedure |
| [Architecture](ARCHITECTURE.md) | Platform layers, component boundaries and technical constraints |
| [Package Plan](PACKAGE-PLAN.md) | Proposed package tiers, selection rules and validation evidence |
| [Prototype Execution Runbook](PROTOTYPE-EXECUTION-RUNBOOK.md) | Safe VM setup, source ISO authentication, pinned tool execution and D-115 integrity gates |
| [Roadmap](ROADMAP.md) | Phases, sequencing and exit gates |
| [Security](SECURITY.md) | Security principles, risks and release review checklist |
| [Release Policy](RELEASE.md) | Stable release model, support responsibilities and upgrade requirements |
| [Testing Strategy](TESTING.md) | Automated, VM, physical hardware, installer and release validation |\n| [Documentation Maintenance](DOCUMENTATION.md) | Rules for keeping documents accurate and synchronized |\n| [Release Checklist](RELEASE-CHECKLIST.md) | Evidence-based stable release go/no-go checks |\n| [Architecture Decision Records](adr/README.md) | Process and template for recording long-term technical decisions |

Repository-wide contribution and AI-agent instructions are in [AGENTS.md](../AGENTS.md). Contribution workflow is in [CONTRIBUTING.md](../CONTRIBUTING.md).

## Status discipline

These documents distinguish confirmed decisions from proposals and unresolved questions. A roadmap item is not proof of implementation. A design proposal is not a confirmed decision. A test is not passed until its result has been recorded.


## Current proposed architecture decisions

- [ADR-0001: First bootable image build approach](adr/0001-first-image-build-approach.md) compares Xubuntu Minimal image customization with Canonical's image-building tools.
