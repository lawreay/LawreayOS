> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](COPYRIGHT.md) for the full policy.

# Repository Instructions for AI Agents and Contributors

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

- Prefer existing, maintained Ubuntu/Linux components over custom infrastructure.
- Do not build a package manager, partitioning engine, bootloader, network stack, driver framework, or compatibility layer from scratch.
- Keep the base installation lightweight and avoid unnecessary background services.
- Separate LawreayOS-specific code from upstream Ubuntu and desktop components.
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
- Any update repository design must include authenticated metadata, package signature verification, key rotation/revocation planning and a recovery strategy before production use.
- Keep the repository master signing key offline and never expose it to CI. Store the separate restricted routine-publishing key as a GitHub Actions Environment secret protected by required reviewers and deployment branch restrictions. Keep an encrypted offline backup separately from CI; the project owner is the sole custodian. Rotate the restricted key annually and replace it immediately if compromise is suspected. If the restricted key and backup are lost, use the trusted offline master key to authorise a signed key-transition notice. If the master key is lost or compromised, establish a new trust anchor and distribute it through independently verifiable official channels; users must verify and explicitly accept it. Document and test revocation, recovery, key transition and emergency trust reset before production. Routine signing must use least-privilege workflow permissions. Never expose signing credentials to untrusted pull requests or arbitrary workflows; require manual approval for official releases.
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

The project is in requirements and feasibility work, with a narrowly authorized image-tool prototype under D-115. D-115 permits only the Option A integrity prototype using the authenticated Xubuntu Minimal source and the pinned, reviewed `livefs-editor` revision. It does not authorize a LawreayOS distribution build, package additions, installer customization, desktop implementation or a production build pipeline.

The Milestone A image scope in [docs/MVP-SPEC.md](docs/MVP-SPEC.md) remains proposed until explicitly approved by the project owner. Do not begin the Milestone A image build or broader implementation until that scope and its technical design are approved. A bounded D-115 integrity test is not approval of the full MVP specification.

Android runtime integration, broad Windows compatibility, a custom settings application, a custom APT frontend and installer customization carry substantial maintenance costs. Evaluate each against the 4 GB minimum target and the capacity of a small project team.

## 8. Completion reports

Every completed task report must include:
- Summary of changes.
- Files changed.
- Branch and commit or pull request.
- Tests actually run and results.
- Manual or hardware tests still required.
- Risks, limitations and next concrete step.
