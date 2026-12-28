> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](https://github.com/lawreay/LawreayOS/blob/main/COPYRIGHT.md) for the full policy.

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
