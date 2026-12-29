> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Personal Image Validation Checklist

This is a test checklist, not evidence that any item has passed. Current scope is a personal Tiny Core x86_64 prototype, not a public stable release.

## Build identity
- Tiny Core release and image variant:
- Architecture and userspace:
- Kernel version:
- Source URL and checksum:
- Extension manifest revision:
- Remaster/build revision:
- Test date and VM/hardware:

## TC-0: baseline
- [ ] Official source obtained and integrity checked.
- [ ] 64-bit userspace and matching extension repository confirmed.
- [ ] Unmodified image boots in VM.
- [ ] Display, keyboard and pointer work.
- [ ] Shutdown and reboot work.
- [ ] Basic networking tested.
- [ ] Guest RAM, ISO size and boot time recorded.

## TC-1: branded remaster
- [ ] Upstream source preserved unchanged.
- [ ] Branding/configuration changes documented.
- [ ] Extension list and dependencies recorded.
- [ ] Remaster uses documented Tiny Core tooling.
- [ ] Output integrity and boot structure checked.
- [ ] Remastered image boots and retains baseline functionality.

## TC-2: personal desktop
- [ ] Persistent home/configuration survives reboot.
- [ ] Backup and restore tested.
- [ ] Ethernet tested.
- [ ] Wi-Fi tested on actual adapter with required firmware.
- [ ] Graphics and display tested.
- [ ] Audio tested where required.
- [ ] USB storage tested.
- [ ] Required daily-use applications tested.
- [ ] Idle and workload RAM recorded.
- [ ] ISO and installed storage footprints recorded.
- [ ] Unnecessary services removed or disabled safely.

## Optional compatibility experiments
- [ ] One selected Windows application tested with Wine.
- [ ] Wine does not run as root.
- [ ] Android kernel/container/graphics prerequisites evaluated.
- [ ] Android experiment does not compromise the stable base.
- [ ] macOS compatibility remains out of scope.

## Security and licensing
- [ ] No personal data, credentials or private keys in image.
- [ ] Remote services and firewall posture reviewed.
- [ ] Extension sources and integrity reviewed.
- [ ] Licences and redistribution obligations recorded.
- [ ] Upstream notices and attribution preserved.

## Final assessment
- [ ] TC gate passed with evidence.
- [ ] Known limitations recorded.
- [ ] Next smallest useful task identified.
