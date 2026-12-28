# Architecture Decision Records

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
