#!/usr/bin/env bash
# Compare vendored Core-scripts files with the files shipped in Tiny Core's
# pinned 16.2 core archive. Differences are reported, not silently accepted.
set -euo pipefail

WORK_ROOT="${1:-.build/upstream/tinycore/16.2}"
MANIFEST="upstream/tinycore/source/core-scripts/UPSTREAM-MANIFEST.tsv"
SOURCE_ROOT="upstream/tinycore/source/core-scripts"
CORE_ARCHIVE="$(find "$WORK_ROOT/iso-root" -type f -name 'corepure64.gz' -print -quit)"

if [[ -z "$CORE_ARCHIVE" ]]; then
    printf 'Could not find corepure64.gz under %s/iso-root\n' "$WORK_ROOT" >&2
    exit 1
fi

for command in gzip cpio cmp grep; do
    command -v "$command" >/dev/null 2>&1 || {
        printf 'Missing required command: %s\n' "$command" >&2
        exit 1
    }
done

TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT
ROOTFS="$TMP_ROOT/rootfs"
mkdir -p "$ROOTFS"

# Tiny Core's core archive contains device nodes. GitHub-hosted runners do not
# permit creating them, and they are irrelevant to comparing regular source
# files, so exclude /dev from extraction.
ARCHIVE_LIST="$TMP_ROOT/archive.list"
gzip -dc "$CORE_ARCHIVE" | cpio -it --quiet > "$ARCHIVE_LIST"
grep -Ev '^\.?/?dev(/|$)' "$ARCHIVE_LIST" > "$TMP_ROOT/extract.list"

printf 'Extracting regular core files from %s...\n' "$CORE_ARCHIVE"
gzip -dc "$CORE_ARCHIVE" | (
    cd "$ROOTFS"
    cpio -id --quiet --no-absolute-filenames --no-preserve-owner < "$TMP_ROOT/extract.list"
)

REPORT="$WORK_ROOT/source-comparison.tsv"
mkdir -p "$WORK_ROOT"
printf 'status\tpath\n' > "$REPORT"

matches=0
mismatches=0
missing=0

while IFS=$'\t' read -r path expected_blob; do
    [[ -z "$path" || "$path" == \#* ]] && continue
    [[ "$path" == "LICENSE" ]] && continue

    shipped="$ROOTFS/$path"
    vendored="$SOURCE_ROOT/$path"

    if [[ ! -f "$shipped" ]]; then
        printf 'missing\t%s\n' "$path" >> "$REPORT"
        ((missing += 1))
    elif cmp -s "$vendored" "$shipped"; then
        printf 'match\t%s\n' "$path" >> "$REPORT"
        ((matches += 1))
    else
        printf 'different\t%s\n' "$path" >> "$REPORT"
        ((mismatches += 1))
    fi
done < "$MANIFEST"

printf '\nComparison results against the actual Tiny Core 16.2 core archive:\n'
printf 'Exact matches: %s\nDifferent contents: %s\nNot present: %s\n' \
    "$matches" "$mismatches" "$missing"
printf 'Full report: %s\n' "$REPORT"
printf 'A mismatch is evidence of source/release divergence; it is not auto-patched.\n'
