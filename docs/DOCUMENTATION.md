> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# Documentation Maintenance Policy

> **Current direction (2026-12-29):** LawreayOS is a personal-use, learning-oriented system based on **Tiny Core Linux x86_64**. Keep the base, ISO, installed software, background services and RAM use as small as practical. Add only hardware support, networking, desktop utilities and applications the owner actually needs. Use one matching Tiny Core 64-bit extension ecosystem; never mix packages from Debian, Ubuntu, Fedora or Arch. Native Linux applications come first. Windows applications through Wine and Android applications through a suitable runtime are separate experiments, not guaranteed features. macOS application compatibility is out of scope. Former Ubuntu/Xubuntu, APT, Ubuntu installer and Ubuntu LTS plans are historical, not active build instructions. Nothing is validated until tests are recorded. See [Tiny Core evaluation](https://github.com/lawreay/LawreayOS/blob/main/docs/TINY-CORE-EVALUATION.md).

**Owner:** LawreayOS project maintainers  
**Applies to:** All project contributors, maintainers and AI agents  
**Review point:** Every material product, architecture, implementation or release change

This policy keeps project documentation useful throughout the life of LawreayOS. Documentation is maintained as part of the product, not as a one-time planning exercise.

## 1. Canonical sources

Every first-party project document must begin with the standard ownership notice identifying Lawrence Phuka Chikapa, the GitHub profile, portfolio and repository, independent ownership, absence of institutional affiliation, and a link to COPYRIGHT.md. Keep the notice consistent; maintain the full policy only in COPYRIGHT.md.

Use each document for one primary purpose. The canonical active implementation plan is docs/TINY-CORE-EVALUATION.md; former Ubuntu-specific plans are historical and must not be followed for active implementation:

- README.md: personal-use project overview, current Tiny Core direction, high-level goals and links.
- COPYRIGHT.md: project ownership, permissions, public-repository limitations, contribution-rights boundaries and third-party licence qualifications.
- AGENTS.md: repository-wide working rules for automated agents and contributors.
- docs/DECISIONS.md: current Tiny Core decisions and historical decisions from the former Ubuntu plan.
- docs/ARCHITECTURE.md: Tiny Core architecture, extension ecosystem, system boundaries and resource constraints.
- docs/ROADMAP.md: TC-0 through TC-4 personal prototype sequence and exit criteria.
- docs/SECURITY.md: security requirements, threat considerations and review obligations.
- docs/RELEASE.md: release, support and upgrade policy.
- docs/TESTING.md: validation strategy and test evidence expectations.
- docs/RELEASE-CHECKLIST.md: per-release go/no-go checklist.
- docs/adr/: durable records explaining significant architecture decisions.
- CONTRIBUTING.md: contribution and pull-request process.

Do not create competing copies of the same specification. Link to the canonical source.

## 2. Requirement status

Use these labels consistently:

- **Confirmed:** explicitly approved by the project owner and recorded in the decision register.
- **Proposed:** a recommendation awaiting approval.
- **Unresolved:** a decision, requirement or technical question remains open.
- **Implemented:** code or configuration exists. This does not imply it works correctly.
- **Validated:** evidence demonstrates the stated behaviour in a named environment.
- **Deprecated:** no longer recommended, but retained for historical or migration context.
- **Superseded:** replaced by a newer decision or design.

A roadmap task is not automatically approved implementation scope. A design proposal is not a confirmed decision. A passing unit test is not proof of physical hardware compatibility.

## 3. When documents must change

Update documentation in the same pull request as the related change whenever practical.

| Change | Required documentation |
|---|---|
| New or changed product requirement | README.md and DECISIONS.md |
| Architecture choice or significant trade-off | ADR plus ARCHITECTURE.md |
| Milestone or scope change | ROADMAP.md |
| New privilege boundary, attack surface or security control | SECURITY.md and TESTING.md |
| New hardware support claim | TESTING.md with evidence and hardware details |
| Installer or upgrade behaviour | ARCHITECTURE.md, RELEASE.md and TESTING.md |
| Release publication | RELEASE.md and release notes |
| New contributor workflow | AGENTS.md or CONTRIBUTING.md |
| Privacy or telemetry change | DECISIONS.md and SECURITY.md |

Do not update a decision as confirmed until the project owner explicitly approves it.

## 4. Decision records

Record material decisions in docs/DECISIONS.md. Create an Architecture Decision Record for choices with meaningful long-term technical consequences.

Each ADR should include:
- Unique number and concise title.
- Status and decision date.
- Context and problem.
- Constraints and options considered.
- Decision and rationale.
- Consequences, including disadvantages and migration costs.
- Validation required.
- Links to affected code, issues and other documents when available.

Never delete an accepted ADR because it later becomes obsolete. Mark it superseded and link the replacement.

## 5. Evidence and claims

Every statement that a feature works, a device is supported, a release is secure, or an upgrade is supported must have appropriate evidence.

Record, where relevant:
- Source revision or release identifier.
- Test date.
- Hardware or VM configuration.
- Commands or test procedure.
- Expected and actual result.
- Known limitations and untested cases.

Use precise wording such as “tested on these two devices” rather than “supports all Intel laptops.”

## 6. Document quality rules

- Use clear headings and relative links within the repository.
- Prefer concise requirements and tables over repeated prose.
- Include status and scope where a document could be mistaken for a final specification.
- Use ISO dates (YYYY-MM-DD) for dated records.
- Avoid hard-coded release dates until approved.
- Do not include secrets, personal data or unredacted logs.
- Remove stale instructions when behaviour changes; do not leave contradictory old sections in place.
- Check internal links and document references before merging.

## 7. Review cadence

Review the documentation set:
- When a planning decision is confirmed or changed.
- When a milestone begins and ends.
- Before a release candidate.
- After a security incident or significant upstream change.
- At least once per major release cycle.

## 8. New document checklist

Before adding a document, ask:
1. Is this information already maintained elsewhere?
2. Who owns keeping it current?
3. Is it a requirement, proposal, procedure or evidence record?
4. What event should trigger an update?
5. Can it be linked from docs/README.md?

If no clear owner or update trigger exists, the document may not be needed.
