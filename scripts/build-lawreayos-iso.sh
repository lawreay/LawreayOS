#!/usr/bin/env bash
# Build a bootable ISO by adding the LawreayOS initramfs after Tiny Core's
# original core archive. The upstream ISO and core archive remain unchanged.
set -euo pipefail

VERSION="16.2"
WORK_ROOT="${1:-.build/upstream/tinycore/${VERSION}}"
ISO_PATH="${WORK_ROOT}/downloads/TinyCorePure64-${VERSION}.iso"
ISO_ROOT="${WORK_ROOT}/iso-root"
OUTPUT="${2:-dist/LawreayOS-0.1.0-dev-x86_64.iso}"
OVERLAY=".build/lawreayos-overlay/lawreay-overlay.gz"

for command in bash python3 xorriso gzip cpio find sha256sum; do
    command -v "$command" >/dev/null 2>&1 || {
        printf 'Missing required command: %s\n' "$command" >&2
        exit 1
    }
done

if [[ ! -f "$ISO_PATH" || ! -d "$ISO_ROOT" ]]; then
    sh scripts/fetch-tinycore-base.sh "$WORK_ROOT"
fi

CORE_ARCHIVE="$(find "$ISO_ROOT" -type f -name 'corepure64.gz' -print -quit)"
[[ -n "$CORE_ARCHIVE" ]] || { echo "corepure64.gz not found in extracted ISO." >&2; exit 1; }
CORE_REL="${CORE_ARCHIVE#"$ISO_ROOT"}"
CORE_DIR="$(dirname "$CORE_REL")"
OVERLAY_REL="$CORE_DIR/lawreay.gz"
OVERLAY_ISO_PATH="/${OVERLAY_REL#/}"
OVERLAY_BASENAME="$(basename "$OVERLAY_ISO_PATH")"
OVERLAY_STEM="${OVERLAY_BASENAME%%.*}"
if [[ ${#OVERLAY_STEM} -gt 8 ]]; then
    printf "Boot overlay filename must use an 8-character-or-shorter stem: %s\\n" "$OVERLAY_BASENAME" >&2
    exit 1
fi

bash scripts/build-lawreayos-overlay.sh "$CORE_ARCHIVE" "$OVERLAY"

# Tiny Core's supported dynamic-remaster format is multiple initramfs images.
# Update every Syslinux/ISOLINUX config that references the original core,
# preserving the upstream kernel, core archive, boot menu and boot catalog.
python3 - "$ISO_ROOT" "$CORE_REL" "$OVERLAY_ISO_PATH" <<'PY'
import pathlib
import re
import sys

root = pathlib.Path(sys.argv[1])
core_rel = sys.argv[2].replace("\\", "/").lstrip("/")
overlay = sys.argv[3]
changed = []

for path in root.rglob("*"):
    if not path.is_file() or path.suffix.lower() not in {".cfg", ".conf", ".menu"}:
        continue
    try:
        original = path.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        continue

    lines = original.splitlines(keepends=True)
    output = []
    touched = False

    for line in lines:
        stripped = line.lstrip()
        if not stripped or stripped.startswith(("#", ";")) or "corepure64.gz" not in line:
            output.append(line)
            continue

        # Syslinux APPEND initrd=... form. The initrd list is comma-separated.
        def append_to_assignment(match):
            nonlocal_dummy = match.group(0)
            value = match.group(1)
            parts = value.split(",")
            if any("lawreay.gz" in part for part in parts):
                return nonlocal_dummy
            return "initrd=" + value + "," + overlay

        updated, count = re.subn(r"(?i)initrd=([^\s]+)", append_to_assignment, line)
        if count:
            output.append(updated)
            touched = touched or updated != line
            continue

        # INITRD directive form. Syslinux uses a comma-separated list;
        # GRUB requires separate, space-delimited paths on its initrd line.
        match = re.match(r"^(\\s*initrd\\s+)([^\\s#]+)(.*)$", line, flags=re.I)
        if match and "corepure64.gz" in match.group(2):
            value = match.group(2)
            is_grub = path.name.lower().startswith("grub") or any(
                part.lower() == "grub" for part in path.parts
            )
            separator = " " if is_grub else ","
            if "lawreay.gz" not in value:
                value = value + separator + overlay
            updated = match.group(1) + value + match.group(3)
            output.append(updated)
            touched = touched or updated != line
            continue

        output.append(line)

    if touched:
        path.write_text("".join(output), encoding="utf-8")
        changed.append(str(path.relative_to(root)))

if not changed:
    raise SystemExit(
        "No Syslinux/ISOLINUX boot configuration referencing corepure64.gz "
        "was updated. Refusing to produce an ISO that would ignore the overlay."
    )

print("Updated boot configuration:")
for item in changed:
    print(" -", item)
PY

[[ -f "$ISO_ROOT$OVERLAY_ISO_PATH" ]] || {
    mkdir -p "$(dirname "$ISO_ROOT$OVERLAY_ISO_PATH")"
    cp "$OVERLAY" "$ISO_ROOT$OVERLAY_ISO_PATH"
}

mkdir -p "$(dirname "$OUTPUT")"
rm -f "$OUTPUT"

# Replay the original El Torito boot setup and replace only the boot config
# plus the new overlay. All original ISO files are taken from the source ISO.
CONFIGS=()
while IFS= read -r -d '' config; do
    if grep -q 'lawreay.gz' "$config"; then
        rel="${config#"$ISO_ROOT"}"
        CONFIGS+=("$rel")
    fi
done < <(find "$ISO_ROOT" -type f \( -iname '*.cfg' -o -iname '*.conf' -o -iname '*.menu' \) -print0)

[[ "${#CONFIGS[@]}" -gt 0 ]] || { echo "No updated boot configuration found." >&2; exit 1; }

XORRISO_ARGS=(-indev "$ISO_PATH" -outdev "$OUTPUT" -boot_image any replay)
XORRISO_ARGS+=(-map "$OVERLAY" "$OVERLAY_ISO_PATH")
for rel in "${CONFIGS[@]}"; do
    XORRISO_ARGS+=(-map "$ISO_ROOT$rel" "$rel")
done
XORRISO_ARGS+=(-commit -end)
xorriso "${XORRISO_ARGS[@]}"

[[ -s "$OUTPUT" ]] || { echo "ISO output is empty." >&2; exit 1; }
xorriso -indev "$OUTPUT" -ls "$OVERLAY_ISO_PATH" >/dev/null
xorriso -indev "$OUTPUT" -report_el_torito plain
printf '\nLawreayOS ISO created: %s\n' "$OUTPUT"
printf 'ISO SHA-256: '
sha256sum "$OUTPUT"
