# Lawreay Desktop Documentation

Start with the [repository README](../README.md) for the current product definition.

| Document | Purpose |
|---|---|
| [Desktop Product Specification](DESKTOP-SPEC.md) | v1.0 product boundary and hybrid visual design specification |
| [Phase 1 Foundation](PHASE-1-FOUNDATION.md) | Current foundation tasks, dependencies and exit criteria |
| [Decision Register](DECISIONS.md) | Confirmed decisions, superseded decisions and unresolved questions |
| [Architecture](ARCHITECTURE.md) | Platform layers, component boundaries and technical constraints |
| [Roadmap](ROADMAP.md) | Current desktop-product phases and exit gates |
| [Testing Strategy](TESTING.md) | Automated, VM and physical hardware validation |
| [Security](SECURITY.md) | Security principles, risks and review checklist |
| [Release Policy](RELEASE.md) | Release and support responsibilities |
| [Documentation Maintenance](DOCUMENTATION.md) | Rules for keeping documents accurate and synchronized |
| [Release Checklist](RELEASE-CHECKLIST.md) | Evidence-based release go/no-go checks |
| [Architecture Decision Records](adr/README.md) | Process and template for durable architecture decisions |
| [Historical Distribution Plan](archive/LAWREAYOS-DISTRIBUTION-PLAN.md) | Previous independent-distribution proposal, retained for history only |
| [Historical ADR-0001](adr/0001-first-image-build-approach.md) | Previous ISO prototype decision, superseded by D-116 |
| [Historical Prototype Runbook](PROTOTYPE-EXECUTION-RUNBOOK.md) | Previous ISO prototype procedure, no longer authorized |

Repository-wide contributor and AI-agent instructions are in [AGENTS.md](../AGENTS.md). Contribution workflow is in [CONTRIBUTING.md](../CONTRIBUTING.md).

## Status discipline

- Confirmed decisions are recorded in DECISIONS.md.
- Proposed designs are not implemented requirements.
- A roadmap item is not proof of implementation.
- A test is not passed until its result is recorded.
- Historical distribution documents must not override the current Lawreay Desktop product boundary in D-116.

## Current architecture direction

Lawreay Desktop configures an existing Xubuntu LTS/XFCE installation. It does not build or maintain an independent Linux distribution.
