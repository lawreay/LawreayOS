# Contributing to LawreayOS

LawreayOS is currently in planning and requirements definition. Contributions should follow the project's confirmed decisions and prioritize a dependable, maintainable system.

## Before contributing

1. Read [AGENTS.md](AGENTS.md).
2. Read [README.md](README.md).
3. Review [the decision register](docs/DECISIONS.md) and relevant design documents.
4. Check whether the proposed work is within the approved scope.

Do not treat roadmap items or proposed technologies as approved implementation requirements.

## Contribution principles

- Prefer established, maintained Ubuntu/Linux components.
- Keep custom code small and maintainable.
- Avoid unrelated refactoring and scope expansion.
- Do not weaken security controls to make a demo work.
- Include tests and documentation for behavioural changes.
- Do not commit credentials, signing keys, private data or generated secrets.
- Be explicit about hardware and environment assumptions.

## Pull requests

A pull request should include:
- The user problem being addressed.
- Scope and design summary.
- Files and components changed.
- Tests run, with actual results.
- Manual or physical-hardware tests still required.
- Security, compatibility and maintenance considerations.
- Documentation updates.

Keep pull requests focused. Separate independent features and fixes so each can be reviewed and reverted safely.

## Reporting issues

Include:
- LawreayOS build or source revision.
- Hardware details and firmware mode.
- Steps to reproduce.
- Expected and actual behaviour.
- Relevant logs with personal information and secrets removed.

Do not attach private keys, passwords, personal files or unredacted diagnostic bundles.
