> **Project ownership:** LawreayOS is an independent personal project owned by **Lawrence Phuka Chikapa**.  
> **Owner:** [Lawrence Phuka Chikapa](https://github.com/lawreay) · **GitHub:** [github.com/lawreay](https://github.com/lawreay) · **Portfolio:** [lawreay.github.io/portfolio](https://lawreay.github.io/portfolio/)  
> **Project repository:** [lawreay/LawreayOS](https://github.com/lawreay/LawreayOS)  
> LawreayOS is not owned, sponsored, endorsed, or governed by any school, university, employer, organisation, company, association, or external group. Rights in original project materials are reserved; no separate reuse or distribution licence is granted unless expressly published by the owner. Public GitHub access remains subject to GitHub's applicable terms and permissions. Third-party components remain subject to their respective owners' licences. See [COPYRIGHT.md](../COPYRIGHT.md) for the full policy.

# LawreayOS Security Principles

**Scope:** Personal-use Tiny Core Linux x86_64 prototype. Controls must be tested on the exact selected release and extensions.

## Security objective

Keep the system small without confusing minimal size with security. Reduce attack surface by installing only required components, minimizing background services and keeping ordinary applications unprivileged.

## Supply chain and extensions
- Obtain Tiny Core images and extensions from official project sources or documented trusted mirrors.
- Verify checksums/signatures where provided and record any verification limitation.
- Use only the matching x86_64 extension repository and compatible kernel modules.
- Never mix foreign distribution packages or repositories.
- Record extension versions, dependencies, source and licences.
- Review custom extension build scripts before execution.

## Privileges and services
- Run normal desktop applications as an unprivileged user.
- Never run Wine or downloaded application installers as root.
- Keep network-facing services disabled unless the owner needs them.
- Review listening ports and startup scripts after adding networking or remote-access components.
- Do not expose SSH or other remote administration by default.
- Require explicit owner intent for privileged system changes.

## Networking

Validate the actual firewall and network configuration rather than assuming Ubuntu's UFW or NetworkManager stack exists. Test inbound exposure, Wi-Fi security and reconnect behaviour. Install only the connection tools and drivers needed by the owner's hardware.

## Persistence and backups

Understand Tiny Core's persistence and backup mechanisms. Test that personal files and configuration survive reboot and that a backup can be restored. Keep backups separate from the remastered ISO. Never embed personal data, passwords, tokens or private keys in the image.

## Windows and Android compatibility

Wine is not a sandbox and must not run as root. Treat Windows executables as untrusted. Android containers add a substantial attack surface and require separate review of kernel features, container privileges, graphics and image sources. Do not install an Android runtime into the base until prerequisites and risks are documented.

## Privacy

No telemetry or automatic diagnostic uploads are planned. Verify network behaviour and included applications before claiming this policy is technically enforced.

## Image sharing

Before sharing an image, review all third-party licences and notices, remove personal data and secrets, verify image contents, and publish a component manifest and checksum. Public distribution requires a separate security and maintenance review.
