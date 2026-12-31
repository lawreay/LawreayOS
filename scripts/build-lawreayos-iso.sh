#!/usr/bin/env bash
# Build a bootable ISO by merging the LawreayOS CPIO overlay into Tiny Core's
# existing initramfs stream. The bootloader continues loading one core archive.
set -euo pipefail

VERSION="16.2"
WORK_ROOT="${1:-.build/upstream/tinycore/${VERSION}}"
ISO_PATH="${WORK_ROOT}/downloads/TinyCorePure64-${VERSION}.iso"
ISO_ROOT="${WORK_ROOT}/iso-root"
OUTPUT="${2:-dist/LawreayOS-0.1.0-dev-x86_64.iso}"
OVERLAY=".build/lawreayos-overlay/lawreay-overlay.gz"
MERGED_CORE=".build/lawreayos-overlay/corepure64-lawreayos.gz"

for command in bash gzip cpio find sha256sum xorriso; do
    command -v "$command" >/dev/null 2>&1 || {
        printf 'Missing required command: %s\\n' "$command" >&2
        exit 1
    }
done

if [[ ! -f "$ISO_PATH" || ! -d "$ISO_ROOT" ]]; then
    sh scripts/fetch-tinycore-base.sh "$WORK_ROOT"
fi

CORE_ARCHIVE="$(find "$ISO_ROOT" -type f -name 'corepure64.gz' -print -quit)"
[[ -n "$CORE_ARCHIVE" ]] || { echo "corepure64.gz not found in extracted ISO." >&2; exit 1; }
CORE_REL="${CORE_ARCHIVE#"$ISO_ROOT"}"
CORE_ISO_PATH="/${CORE_REL#/}"

bash scripts/build-lawreayos-overlay.sh "$CORE_ARCHIVE" "$OVERLAY"

# Validate each source archive independently before combining their CPIO
# payloads into one gzip stream. The kernel then sees one initrd path, avoiding
# bootloader-specific multi-initrd syntax and a second optical-file lookup.
gzip -t "$CORE_ARCHIVE"
gzip -t "$OVERLAY"
gzip -dc "$CORE_ARCHIVE" "$OVERLAY" | gzip -9 > "$MERGED_CORE"
gzip -t "$MERGED_CORE"

# Confirm the upstream core still contains its init and the overlay contains
# the LawreayOS identity before putting the merged archive into the ISO.
gzip -dc "$CORE_ARCHIVE" | cpio -it --quiet 2>/dev/null | grep -Eq '(^|/)init$'
gzip -dc "$OVERLAY" | cpio -it --quiet 2>/dev/null | grep -Fq 'etc/os-release'
gzip -dc "$OVERLAY" | cpio -it --quiet 2>/dev/null | grep -Fq 'usr/local/bin/lawreayos-version'

mkdir -p "$(dirname "$OUTPUT")"
rm -f "$OUTPUT"

# Preserve the original boot catalog and all bootloader configuration. Replace
# only /boot/corepure64.gz with the merged initramfs.
xorriso -indev "$ISO_PATH" -outdev "$OUTPUT" -boot_image any replay \
    -map "$MERGED_CORE" "$CORE_ISO_PATH" \
    -commit -end

[[ -s "$OUTPUT" ]] || { echo "ISO output is empty." >&2; exit 1; }
xorriso -indev "$OUTPUT" -ls "$CORE_ISO_PATH" >/dev/null
xorriso -indev "$OUTPUT" -report_el_torito plain

printf '\\nLawreayOS ISO created: %s\\n' "$OUTPUT"
printf 'Merged initramfs: %s\\n' "$CORE_ISO_PATH"
printf 'ISO SHA-256: '
sha256sum "$OUTPUT"
