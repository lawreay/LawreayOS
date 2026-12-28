> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](https://github.com/lawreay/LawreayOS/blob/main/COPYRIGHT.md) for the full policy.

# LawreayOS Stable Release Checklist

This checklist is a release gate, not a claim that any item has already passed. Complete it for every release candidate and retain the evidence with the release record.

## Release identity

- LawreayOS version:
- Ubuntu LTS base:
- Candidate build identifier:
- Source revision:
- Candidate date (YYYY-MM-DD):
- Release owner:
- Test evidence location:

## 1. Scope and support

- [ ] Release scope matches the approved decision register and roadmap.
- [ ] Ubuntu LTS base and upstream support dates are verified.
- [ ] LawreayOS-specific maintenance owner and support end date are published.
- [ ] Known limitations and unsupported configurations are documented.
- [ ] No unresolved release-blocking decision remains.

## 2. Build and artifacts

- [ ] Build procedure is documented and repeatable.
- [ ] Build inputs and package manifest are recorded.
- [ ] ISO boots and passes image integrity checks.
- [ ] Cryptographic checksum is generated and independently verified.
- [ ] Artifact authenticity/signature process is verified.
- [ ] No secrets or private signing material are present in the repository or artifacts.
- [ ] Licensing, copyright, trademark and upstream attribution notices are included.

## 3. Boot and installation

- [ ] UEFI boot tested.
- [ ] Legacy BIOS boot tested where claimed supported.
- [ ] Secure Boot tested on representative supported hardware.
- [ ] Live desktop starts and core hardware is usable.
- [ ] Automatic partitioning tested on disposable disks.
- [ ] Manual partitioning tested on disposable disks.
- [ ] EXT4 installation tested.
- [ ] Btrfs installation tested.
- [ ] Windows dual-boot tested on supported configurations.
- [ ] Erase-and-install tested on disposable disks.
- [ ] Destructive operations show the target disk and require explicit confirmation.
- [ ] Offline installation completes as documented.
- [ ] Failure and recovery procedures tested.

## 4. Hardware and usability

- [ ] Minimum 4 GB RAM target tested with recorded results.
- [ ] Recommended 8 GB or higher configuration tested.
- [ ] Supported graphics configurations tested.
- [ ] Wi-Fi and Bluetooth tested, including firmware failure handling.
- [ ] Audio, microphone and Bluetooth audio tested.
- [ ] External display, scaling and common input devices tested.
- [ ] Suspend, resume, shutdown and restart tested where applicable.
- [ ] Accessibility and keyboard navigation reviewed.
- [ ] Idle memory, boot time and storage footprint recorded.

## 5. Security and privacy

- [ ] Firewall default policy verified.
- [ ] Standard-user privilege boundaries verified.
- [ ] Privileged operations require appropriate authentication.
- [ ] Unknown files do not auto-execute.
- [ ] Shell script execution requires explicit user action.
- [ ] Package signature verification is enabled and tested.
- [ ] Repository signing and key recovery procedures reviewed.
- [ ] Secure Boot behaviour reviewed.
- [ ] Network-facing services and default exposure reviewed.
- [ ] Telemetry and diagnostics match the confirmed privacy decision.
- [ ] Diagnostic exports are checked for secrets and personal data.
- [ ] Security findings are triaged and release blockers resolved.

## 6. Updates and upgrades

- [ ] Ubuntu security and maintenance updates install correctly.
- [ ] LawreayOS-specific updates are identifiable.
- [ ] Update metadata and package signatures are verified.
- [ ] Interrupted and failed update scenarios tested.
- [ ] Low-storage behaviour tested.
- [ ] Restart requirements are communicated.
- [ ] Supported LTS upgrade path tested end-to-end, or explicitly not offered.
- [ ] Recovery from failed upgrade tested.

## 7. Documentation and publication

- [ ] README reflects the released product, not merely planned features.
- [ ] Release notes and known issues are complete.
- [ ] Supported hardware and limitations are published.
- [ ] Installation and recovery instructions are current.
- [ ] Support dates and support responsibilities are published.
- [ ] Download verification instructions are published.
- [ ] Release artifacts and evidence are archived.

## 8. Final decision

- [ ] All mandatory release gates passed.
- [ ] Remaining defects have an explicit severity and accepted disposition.
- [ ] Release owner approves publication.

**Decision:** Not approved / Approved  
**Approver:**  
**Date:**  
**Evidence and notes:**

Do not mark a checkbox complete without evidence. If a capability is not included in this release, mark it not applicable with an explanation rather than implying it was tested.
