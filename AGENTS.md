> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# Repository Instructions for AI Agents and Contributors

> **Current direction (2026-12-29):** LawreayOS is a personal-use, learning-oriented system based on **Tiny Core Linux x86_64**. Keep the base, ISO, installed software, background services and RAM use as small as practical. Add only hardware support, networking, desktop utilities and applications the owner actually needs. Use one matching Tiny Core 64-bit extension ecosystem; never mix packages from Debian, Ubuntu, Fedora or Arch. Native Linux applications come first. Windows applications through Wine and Android applications through a suitable runtime are separate experiments, not guaranteed features. macOS application compatibility is out of scope. Former Ubuntu/Xubuntu, APT, Ubuntu installer and Ubuntu LTS plans are historical, not active build instructions. Nothing is validated until tests are recorded. See [Tiny Core evaluation](https://github.com/lawreay/LawreayOS/blob/main/docs/TINY-CORE-EVALUATION.md).

These instructions apply to the entire LawreayOS repository unless a more specific AGENTS.md is added in a subdirectory.

## 1. Source of truth

Before making changes:
1. Read this file.
2. Read README.md for the product vision and confirmed requirements.
3. Read the relevant documents in docs/.
4. Inspect the actual repository state before assuming an implementation, tool, branch, or file exists.

Use this precedence:
- Explicitly confirmed decisions in README.md and docs/DECISIONS.md are requirements.
- docs/ARCHITECTURE.md describes boundaries and constraints; items labelled proposed are not approved decisions.
- docs/ROADMAP.md describes sequencing, not proof that work is implemented.
- Code, tests, build configuration and release artifacts describe what currently exists.
- Conversation history may clarify intent, but must not silently override repository decisions.

If documents conflict, do not guess. Identify the conflict and request clarification or update the documents in a dedicated change.

## 2. Confirmed versus proposed

Every requirement or design statement must be treated as one of:
- **Confirmed:** explicitly accepted by the project owner and recorded in the decision register.
- **Proposed:** a recommendation that has not been approved.
- **Unresolved:** information still required.
- **Validated:** verified by implementation or testing on the stated environment.

Never describe a proposed technology, feature, release date, hardware compatibility claim, or implementation as confirmed or complete.

Do not invent answers to open planning questions. Update docs/DECISIONS.md when a decision is explicitly confirmed.

## 3. Engineering principles

- Prefer Tiny Core's maintained upstream components and extensions; do not import packages from unrelated distributions.
- Do not build a package manager, partitioning engine, bootloader, network stack, driver framework, or compatibility layer from scratch.
- Keep the base installation lightweight and avoid unnecessary background services.
- Separate LawreayOS-specific configuration and extensions from upstream Tiny Core files and extensions.
- Keep interfaces thin: custom UI should call established system services and tools rather than duplicate their responsibilities.
- Design for maintainability by a small team and constrained hardware.
- Avoid adding features to the first release without a clear user need and an agreed scope.
- Do not claim that Wine is a sandbox or that standard Linux permissions isolate applications from user files.
- Do not promise universal Windows, Android, driver, or peripheral compatibility.

## 4. Security requirements

- Never commit passwords, private keys, signing keys, access tokens, personal data, or production secrets.
- Use least privilege. Never run ordinary applications or Wine as root.
- Privileged operations must use established authorization mechanisms and explain the requested system change.
- Never auto-execute unknown files. Shell scripts and package installation require explicit user intent and appropriate authorization.
- Treat file extensions and filenames as untrusted input.
- Do not disable Secure Boot, firewall protections, signature verification, or system security controls as a convenience workaround.
- No custom update repository or signing infrastructure is currently in scope. The previous Ubuntu APT repository and GitHub Actions signing-key design is historical. If image or extension distribution is introduced later, design authentication, key custody, rotation, revocation and recovery before publishing.
- Do not add automatic usage tracking, hardware inventory collection or diagnostic uploads. The confirmed default is no telemetry; any future policy change requires an explicit decision and documentation update.
- Do not claim the no-telemetry policy is technically enforced until network activity and relevant components have been tested.

## 5. Implementation workflow

For each task:
1. Identify the user problem and the smallest useful scope.
2. Read relevant code and documentation before editing.
3. State assumptions and unresolved dependencies.
4. Make focused changes on a dedicated branch.
5. Add or update tests and documentation with the implementation.
6. Run relevant formatting, static checks, unit tests, integration tests and build checks available in the repository.
7. Review the diff for security, regressions, unnecessary complexity and unrelated changes.
8. Report exactly what changed, what was tested, what was not tested, and any known risks.

Do not claim tests passed unless they were actually run and their results inspected. Do not claim hardware compatibility based only on a successful build or virtual-machine test.

## 6. Documentation maintenance

- Update README.md when project-level confirmed requirements materially change.
- Update docs/DECISIONS.md whenever a decision is accepted, superseded or rejected.
- Update architecture, roadmap, security and testing documents when implementation or policy changes affect them.
- Keep unresolved questions explicitly unresolved.
- Record the date and evidence for validation claims where practical.
- Do not duplicate long specifications across documents; link to the canonical document.

- Follow docs/DOCUMENTATION.md for document ownership, status labels, update triggers and review cadence.
- Use Architecture Decision Records under docs/adr/ for significant technical choices.
- Use docs/RELEASE-CHECKLIST.md for release readiness; never mark checks complete without evidence.

## 7. Scope control

The active project track is the Tiny Core Linux x86_64 personal-use system. The previously authorized Xubuntu/livefs-editor prototype under D-115 is superseded and must not be executed as the active build path.

The owner has selected Tiny Core as the active foundation direction. The current engineering sequence is source/architecture verification, an unmodified VM baseline, a small branded remaster, persistence and networking validation, and evidence gathering. This does not authorize a public stable distribution or broad hardware support claims. Wine and Android remain separate experiments after the basic desktop and networking gates pass.

The owner has changed the active project direction to Tiny Core Linux x86_64 for a personal-use, low-resource system and learning project. Former Ubuntu-specific decisions and the Ubuntu Milestone A specification are historical, not active implementation requirements. Do not build an Ubuntu image or use APT/Ubuntu packages for this track. Follow docs/TINY-CORE-EVALUATION.md, docs/ARCHITECTURE.md and docs/ROADMAP.md. Tiny Core hardware support and performance remain unvalidated until evidence is recorded.

Keep Tiny Core work on focused branches and small pull requests. Tiny Core is now the active project direction, not a side experiment. Do not mix Ubuntu/Debian/Fedora packages into Tiny Core. Android runtime integration and broad Windows compatibility carry substantial kernel, security, resource and maintenance costs; validate them independently and do not make them blockers for the first usable personal desktop.

## 8. Completion reports

Every completed task report must include:
- Summary of changes.
- Files changed.
- Branch and commit or pull request.
- Tests actually run and results.
- Manual or hardware tests still required.
- Risks, limitations and next concrete step.
