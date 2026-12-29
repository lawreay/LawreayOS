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
- For routine CI signing, store the restricted key as a GitHub Actions Environment secret. Protect the environment with required reviewers and deployment branch restrictions; scope workflow permissions to the minimum required.
- Keep an encrypted offline backup of the restricted key separately from the CI environment. Restrict access and document recovery and revocation steps.
- Rotate the restricted key annually and replace it immediately if compromise is suspected. Define and test the key-transition process so clients can trust repository metadata throughout rotation.
- Define secure provisioning, rotation, revocation, backup and recovery procedures for both key tiers before production. The project owner is the sole custodian of the restricted publishing key and its recovery process.
- Keep build inputs and release artifacts traceable.
- Verify downloaded images and publish checksums and release signatures as appropriate.
- Test update failures and supported upgrade paths.
- Do not bypass upstream package verification for convenience.

The offline master-key model, restricted routine-publishing key and protected CI publishing direction are confirmed. The restricted key will be stored as a GitHub Actions Environment secret behind required reviewers and deployment branch restrictions. An encrypted offline backup will be kept separately from CI. The project owner is the sole custodian of the restricted key and its recovery process, and is responsible for official publishing approval, recovery, rotation and revocation. Rotate the restricted key annually and replace it immediately if compromise is suspected.

If the restricted key and its backup are lost or unusable, generate a replacement and publish a signed key-transition notice using the trusted offline master key. If the offline master key itself is lost or compromised, perform an emergency trust reset: establish a new master key and distribute it through independently verifiable official channels, including the project website and GitHub repository. Users must verify and explicitly accept the replacement trust anchor; publication in GitHub alone is not sufficient proof of authenticity.

CI may access only the restricted key through tightly scoped protected environments; signing credentials must not be available to untrusted pull requests or arbitrary workflows. Official releases require a separate manual approval gate. Exact key format, workflow permissions, revocation runbook, key-transition and trust-reset procedures, and recovery tests remain to be completed before production.

### Client-side repository trust

- Install LawreayOS repository public keys in a dedicated APT keyring and reference that keyring only from the official LawreayOS repository configuration using APT's `Signed-By` option. Do not place LawreayOS keys in the global APT trusted key store.
- For planned routine key rotations, distribute the replacement key through the existing authenticated repository trust path. Keep the old and replacement keys trusted for a documented transition period, then retire the old key. Define overlap duration and rollback handling in the operational runbook before implementation.
- Emergency trust-anchor replacement is different from routine rotation. Require users to verify the replacement independently and explicitly accept it. Never silently trust an emergency replacement based only on a repository or GitHub-hosted notice.
- APT clients must reject expired repository metadata. When offline or unable to refresh metadata, report that updates cannot proceed; do not silently use expired metadata or offer a routine bypass. Existing installed applications and local system functions must remain usable.
- Test valid metadata, expired metadata, unavailable repositories, routine key overlap and retirement, invalid signatures, unknown keys, and emergency trust reset. Confirm that failures block package updates without making the installed desktop unusable.

### Update failure and interruption recovery

- Use APT's established package repair and dependency recovery mechanisms. Do not implement a separate package-repair engine or run custom automatic repair routines.
- Detect interrupted package operations on the next boot and present recovery guidance. Do not automatically execute package repair or system rollback during startup.
- Provide a graphical recovery assistant as the normal user path and an advanced terminal option. Both must invoke supported APT mechanisms and require administrator authorization for privileged operations.
- Explain the failure, the proposed action and any expected consequences before the user authorizes recovery. Preserve useful diagnostic output without automatically uploading it.
- Test interrupted `dpkg` operations, dependency errors, unavailable repositories, expired metadata and recovery attempts that fail. Confirm the desktop remains usable when updates cannot be repaired immediately.
- A dedicated recovery environment and automatic filesystem rollback are not part of the first-release recovery design unless later evidence demonstrates a critical requirement.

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

## 7. Firewall and application permissions

Enable the host firewall by default using Ubuntu's UFW infrastructure. The default policy blocks unsolicited incoming connections and allows normal outgoing connections. Do not create a custom firewall engine. Review enabled services, listening sockets, default rules and application-facing controls before release; users must be able to understand and intentionally change firewall settings.

Use standard Linux user and group permissions. Privileged operations must go through established authorization mechanisms and clearly explain the requested change. Do not run ordinary applications or Wine as root, and do not claim that standard user permissions isolate applications from the user's files. Use application sandboxing selectively only where the format and maintained runtime support it reliably.

## 8. Privacy and diagnostics

**Confirmed policy: no telemetry by default.** LawreayOS must not automatically collect or transmit usage analytics, hardware inventories, crash reports or diagnostic logs. No background diagnostic upload is permitted.

- Diagnostic logs may be exported and submitted manually by the user when requesting support.
- Manual diagnostic bundles must be reviewed for secrets and personal content before submission.
- Audit the Ubuntu base and included packages for automatic crash reporting, usage analytics and diagnostic-upload services; disable or exclude them unless a separately approved exception is documented.
- Custom components must document their network communication and must not introduce undisclosed tracking.
- Normal network requests required for user-requested browsing, package downloads and the agreed update-check function are not telemetry by themselves; they must not carry usage analytics or diagnostic payloads.
- Any future change to this policy requires explicit owner approval and an update to the decision register and privacy documentation.

This is a confirmed product requirement, not proof that a built image has been audited. Network activity and diagnostic behaviour must be tested before claiming that a release enforces the policy.

## 9. Security review checklist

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


## 10. Accounts, session locking and full-disk encryption

The first account created during installation is an administrator by default. The installer may create additional standard or administrator accounts, and account management must remain available after installation. Use established Linux account, group and authorization mechanisms; do not create a parallel identity system. A separate administrator account is not required for a single-user installation.

Installed sessions must lock automatically after five minutes of inactivity by default, with a configurable timeout and a manual lock shortcut. Authentication is required to unlock an installed session. Treat the temporary Live session separately because its automatic login is an explicitly confirmed convenience for a non-installed environment.

Offer and recommend full-disk encryption during installation, but allow the user to decline. Before enabling it, explain the passphrase and recovery-key responsibilities and clearly warn that losing both may make encrypted data unrecoverable. Do not log, upload or otherwise expose passphrases or recovery material. Use established, supported Linux encryption tooling and validate boot, dual-boot and recovery paths for every advertised configuration. Full-disk encryption does not replace backups, and support staff must not promise recovery without valid recovery material.


## 11. Personal backup and restore security

Use a maintained backup application and established encryption capabilities where supported. Explain destination and encryption choices clearly; never expose backup credentials or encryption secrets in logs. Restrict access to backup destinations according to normal Linux user permissions and require authorization for privileged operations. A successful backup job is not proof of recoverability: test restoration of selected files and complete representative backup sets, including failures, unavailable destinations and interrupted jobs. Do not automatically delete source files as part of backup or restore. Keep personal-file backup distinct from system recovery and do not claim that backup protection covers the operating system unless a separately tested system-image workflow is approved.
