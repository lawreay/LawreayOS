> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Security Principles

**Status:** Product security requirements and design constraints. Implementation is not yet validated.

## 1. Security objectives

- Preserve the security properties of the Ubuntu LTS foundation.
- Minimize privileged custom code.
- Make system changes explicit and understandable.
- Keep package verification enabled.
- Avoid unnecessary network-facing services.
- Provide a safe recovery path for supported failures.
- Be honest about the limits of compatibility layers and standard Linux permissions.

## 2. Accounts and privilege

Confirmed account policy:
- The first created account is an administrator.
- Additional accounts are standard users by default.
- Multiple users have separate accounts, home directories and sessions.
- Ordinary applications run as the logged-in user.
- Administrative actions require authentication.

Use established Linux authorization mechanisms. Do not run desktop applications, file managers, Wine or general user processes as root.

## 3. Firewall and network services

The firewall is intended to be enabled by default:
- Block unsolicited incoming connections by default.
- Allow outgoing connections by default unless the user changes policy.
- Explain application/network rules and require authorization for privileged changes.
- Avoid exposing remote administration or development services by default.

The final firewall backend and user interface remain to be selected and tested.

## 4. Files and application execution

- Unknown files must not execute automatically.
- Shell scripts require explicit confirmation before execution.
- Package installation requires appropriate authentication.
- File extensions and MIME labels are not proof of trust.
- Archive extraction must guard against path traversal and unsafe overwrite behaviour.
- Downloads should not receive elevated privileges merely because a user double-clicks them.

### Wine limitation

Wine is a compatibility layer, not a security sandbox. Windows applications generally execute with the logged-in user's permissions and may access files and resources available to that user. Do not claim otherwise.

### Android limitation

Android runtime isolation and permission behaviour depend on the selected runtime and configuration. No security guarantee should be published until the implementation is selected and reviewed.

## 5. Updates and software supply chain

Before distributing LawreayOS packages:
- Use authenticated repository metadata and package signature verification.
- Keep the master repository-signing private key offline and out of GitHub, CI runners and routine publishing environments.
- Use a separate, restricted signing key for routine repository publication; grant signing access only to the minimum trusted publishing process and operators required.
- Never commit private keys or expose them in build logs, artifacts or repository history.
- Define secure provisioning, rotation, revocation, backup and recovery procedures for both key tiers before production.
- Keep build inputs and release artifacts traceable.
- Verify downloaded images and publish checksums and release signatures as appropriate.
- Test update failures and supported upgrade paths.
- Do not bypass upstream package verification for convenience.

The offline master-key model, restricted routine-publishing key and protected CI publishing direction are confirmed. CI may access only the restricted routine key through tightly scoped protected environments; signing credentials must not be available to untrusted pull requests or arbitrary workflows. Official releases require a separate manual approval gate. Exact key formats, storage media, custody roles, workflow permissions, rotation schedule, revocation process and recovery procedure remain unresolved and must be documented before production.

## 6. Installer safety

Disk installation is a high-impact operation. The installer must:
- Identify the target disk clearly.
- Explain the selected operation and data-loss consequences.
- Require explicit confirmation before destructive changes.
- Avoid ambiguous default disk selection.
- Detect relevant encryption or unsupported layouts and stop or warn safely.
- Preserve existing boot configuration where the selected install mode requires it.
- Provide clear failure and recovery guidance.

The installer engine and exact safety controls are not yet selected.

## 7. Privacy and diagnostics

**Confirmed policy: no telemetry by default.** LawreayOS must not automatically collect or transmit usage analytics, hardware inventories, crash reports or diagnostic logs. No background diagnostic upload is permitted.

- Diagnostic logs may be exported and submitted manually by the user when requesting support.
- Manual diagnostic bundles must be reviewed for secrets and personal content before submission.
- Audit the Ubuntu base and included packages for automatic crash reporting, usage analytics and diagnostic-upload services; disable or exclude them unless a separately approved exception is documented.
- Custom components must document their network communication and must not introduce undisclosed tracking.
- Normal network requests required for user-requested browsing, package downloads and the agreed update-check function are not telemetry by themselves; they must not carry usage analytics or diagnostic payloads.
- Any future change to this policy requires explicit owner approval and an update to the decision register and privacy documentation.

This is a confirmed product requirement, not proof that a built image has been audited. Network activity and diagnostic behaviour must be tested before claiming that a release enforces the policy.

## 8. Security review checklist

Before a stable release, review:
- Privilege boundaries and authorization prompts.
- Package signatures and repository trust.
- Secure Boot behaviour.
- Firewall defaults and listening services.
- Installer destructive paths.
- File associations and execution prompts.
- Wine and Android compatibility risks.
- Secrets in source, build logs and release artifacts.
- Update and recovery failure modes.
- Privacy disclosures and network activity.

A checklist is not evidence of security. Record the tests and review evidence for each release.
