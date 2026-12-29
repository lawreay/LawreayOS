> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# Contributing to LawreayOS

> **Current direction (2026-12-29):** LawreayOS is a personal-use, learning-oriented system based on **Tiny Core Linux x86_64**. Keep the base, ISO, installed software, background services and RAM use as small as practical. Add only hardware support, networking, desktop utilities and applications the owner actually needs. Use one matching Tiny Core 64-bit extension ecosystem; never mix packages from Debian, Ubuntu, Fedora or Arch. Native Linux applications come first. Windows applications through Wine and Android applications through a suitable runtime are separate experiments, not guaranteed features. macOS application compatibility is out of scope. Former Ubuntu/Xubuntu, APT, Ubuntu installer and Ubuntu LTS plans are historical, not active build instructions. Nothing is validated until tests are recorded. See [Tiny Core evaluation](https://github.com/lawreay/LawreayOS/blob/main/docs/TINY-CORE-EVALUATION.md).

LawreayOS is a personal-use Tiny Core Linux x86_64 customization and learning project. Contributions should prioritize a very small footprint, low memory use, practical hardware support and maintainability for one owner.

## Before contributing

1. Read [AGENTS.md](AGENTS.md).
2. Read [README.md](README.md).
3. Review [the decision register](docs/DECISIONS.md) and relevant design documents.
4. Check whether the proposed work is within the approved scope.

Do not treat roadmap items or proposed technologies as approved implementation requirements.

## Contribution principles

- Prefer maintained Tiny Core extensions and upstream Tiny Core mechanisms.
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
