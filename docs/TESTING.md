# Lawreay Desktop Testing Strategy

**Status:** Validation plan; no release-level compatibility claims are currently established.

## 1. Test layers

### Static repository checks
- Shell syntax and lint checks.
- Validate configuration file syntax and required keys.
- Check that scripts do not contain unsafe deletion patterns or implicit package/repository changes.
- Check relative documentation links.
- Verify third-party asset licence records.

### Virtual machine validation
Use a clean, recorded Xubuntu LTS VM with the exact OS release, XFCE version, display settings and installed plugin packages recorded.

Test:
1. Clean user installation.
2. Existing user with custom XFCE configuration.
3. Missing optional panel plugin.
4. Repeated installation.
5. Interrupted installation and safe retry.
6. Restore/uninstall.
7. Dark and light themes.
8. Application Finder keyboard shortcut and search.
9. Top panel, bottom dock and system tray.
10. Display scaling and multi-monitor configuration where available.

### Physical hardware validation
A VM does not establish physical hardware compatibility. Test on named devices before publishing hardware or performance claims.

Record CPU, RAM, graphics, display, storage, firmware, host distribution, XFCE version, test date, expected result, actual result and known limitations.

## 2. Performance baseline

Compare Lawreay Desktop against a clean XFCE baseline on the same machine where practical. Record idle memory, CPU activity, login-to-usable time, launcher responsiveness and normal application switching. Do not invent thresholds before collecting baseline data.

## 3. Security and data safety

Verify that:
- scripts do not require root for user desktop configuration;
- existing settings are backed up before changes;
- repeat installation does not duplicate or corrupt configuration;
- restore does not delete unrelated files;
- no unexpected network service or telemetry is introduced;
- errors are visible and actionable.

## 4. Evidence discipline

Mark each test as Not run, Passed, Failed or Blocked. Record exact commands and environment. Never infer a pass from a successful script exit alone. Do not claim broad hardware compatibility from one VM.
