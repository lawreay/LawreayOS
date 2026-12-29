# Validation

Tests must distinguish static repository checks from tests requiring a real XFCE session.

Planned validation:
1. Shell syntax and static lint checks.
2. Configuration file syntax and required-key checks.
3. Clean Xubuntu user-session installation.
4. Existing-user configuration backup before changes.
5. Repeated installation without duplicate panel items or configuration fragments.
6. Restore/uninstall without deleting unrelated files.
7. Dark and light theme rendering.
8. Keyboard-only launcher and panel navigation.
9. Missing optional plugin behaviour.
10. Resource measurements against a clean XFCE baseline.

Do not report VM validation as proof of broad physical hardware compatibility.
