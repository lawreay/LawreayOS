#!/usr/bin/env bash
# Compare vendored Core-scripts files with the files shipped in Tiny Core's
# pinned 16.2 core archive. Differences are reported, not silently accepted.
set -euo pipefail

WORK_ROOT="${1:-.build/upstream/tinycore/16.2}"
MANIFEST="upstream/tinycore/source/core-scripts/UPSTREAM-MANIFEST.tsv"
SOURCE_ROOT="upstream/tinycore/source/core-scripts"
RELEASE_HASHES="upstream/tinycore/releases/16.2/CORE-SCRIPTS-SHA256SUMS"
CORE_ARCHIVE="$(find "$WORK_ROOT/iso-root" -type f -name 'corepure64.gz' -print -quit)"

if [[ -z "$CORE_ARCHIVE" ]]; then
    printf 'Could not find corepure64.gz under %s/iso-root\n' "$WORK_ROOT" >&2
    exit 1
fi

for command in gzip cpio cmp awk diff sha256sum; do
    command -v "$command" >/dev/null 2>&1 || {
        printf 'Missing required command: %s\n' "$command" >&2
        exit 1
    }
done

TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT
ROOTFS="$TMP_ROOT/rootfs"
mkdir -p "$ROOTFS"

# Extract only the 17 files under review. This avoids attempting to create
# device nodes from the upstream core archive on restricted CI runners.
PATTERNS="$TMP_ROOT/extract.patterns"
awk -F '\t' '!/^#/ && $1 != "LICENSE" { print "*" $1 }' "$MANIFEST" > "$PATTERNS"

printf 'Extracting the 17 vendored source paths from %s...\n' "$CORE_ARCHIVE"
gzip -dc "$CORE_ARCHIVE" | (
    cd "$ROOTFS"
    cpio -id --quiet --no-absolute-filenames --no-preserve-owner \
        --pattern-file="$PATTERNS"
)

REPORT="$WORK_ROOT/source-comparison.tsv"
DIFFERENCES="$WORK_ROOT/source-differences"
DIFFS="$WORK_ROOT/source-diffs"
RUNTIME_HASH_REPORT="$WORK_ROOT/release-runtime-sha256.txt"
mkdir -p "$WORK_ROOT"
rm -rf "$DIFFERENCES" "$DIFFS"
mkdir -p "$DIFFERENCES" "$DIFFS"
printf 'status\tpath\n' > "$REPORT"
: > "$RUNTIME_HASH_REPORT"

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
        mkdir -p "$DIFFERENCES/$(dirname "$path")"
        cp "$shipped" "$DIFFERENCES/$path"
        diff -u "$vendored" "$shipped" > "$DIFFS/${path//\//__}.diff" || true
        ((mismatches += 1))
    fi
done < "$MANIFEST"

# Pin the release-runtime copies of the two known differences independently
# from the upstream Git snapshot. This detects unexpected release drift.
while read -r expected_hash path; do
    [[ -z "${expected_hash:-}" || "$expected_hash" == \#* ]] && continue
    shipped="$ROOTFS/$path"
    if [[ ! -f "$shipped" ]]; then
        printf 'Pinned release-runtime file is missing: %s\n' "$path" >&2
        exit 1
    fi
    actual_hash="$(sha256sum "$shipped" | awk '{print $1}')"
    printf '%s  %s\n' "$actual_hash" "$path" >> "$RUNTIME_HASH_REPORT"
    if [[ "$actual_hash" != "$expected_hash" ]]; then
        printf 'Release-runtime SHA-256 mismatch for %s\nExpected: %s\nActual:   %s\n' \
            "$path" "$expected_hash" "$actual_hash" >&2
        exit 1
    fi
done < "$RELEASE_HASHES"

printf '\nComparison results against the actual Tiny Core 16.2 core archive:\n'
printf 'Exact matches: %s\nDifferent contents: %s\nNot present: %s\n' \
    "$matches" "$mismatches" "$missing"
printf 'Full report: %s\n' "$REPORT"
printf 'Release-runtime hashes: %s\n' "$RUNTIME_HASH_REPORT"
printf 'Unified diffs: %s\n' "$DIFFS"
printf 'A mismatch is evidence of source/release divergence; it is not auto-patched.\n'

if [[ "$matches" -ne 15 || "$mismatches" -ne 2 || "$missing" -ne 0 ]]; then
    printf 'Unexpected comparison totals; review the source manifest and pinned release.\n' >&2
    exit 1
fi
