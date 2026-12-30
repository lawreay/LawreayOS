#!/bin/sh
# Fetch and verify the pinned TinyCorePure64 16.2 upstream image.
# The upstream ISO is deliberately kept out of Git history.
set -eu

VERSION="16.2"
IMAGE="TinyCorePure64-${VERSION}.iso"
BASE_URL="https://distro.ibiblio.org/tinycorelinux/16.x/x86_64/release"
WORK_ROOT="${1:-.build/upstream/tinycore/${VERSION}}"
DOWNLOAD_DIR="${WORK_ROOT}/downloads"
EXTRACT_DIR="${WORK_ROOT}/iso-root"

for command in curl md5sum 7z sha256sum; do
    if ! command -v "$command" >/dev/null 2>&1; then
        printf 'Missing required command: %s\n' "$command" >&2
        exit 1
    fi
done

mkdir -p "$DOWNLOAD_DIR"
ISO_PATH="${DOWNLOAD_DIR}/${IMAGE}"
CHECKSUM_PATH="${DOWNLOAD_DIR}/${IMAGE}.md5.txt"

printf 'Downloading Tiny Core %s x86_64 image...\n' "$VERSION"
curl --fail --location --retry 3 --output "$ISO_PATH" "${BASE_URL}/${IMAGE}"
curl --fail --location --retry 3 --output "$CHECKSUM_PATH" "${BASE_URL}/${IMAGE}.md5.txt"

printf 'Verifying upstream MD5 checksum...\n'
(
    cd "$DOWNLOAD_DIR"
    md5sum --check "${IMAGE}.md5.txt"
)

printf 'Extracting the complete ISO into %s...\n' "$EXTRACT_DIR"
rm -rf "$EXTRACT_DIR"
mkdir -p "$EXTRACT_DIR"
7z x -y "-o${EXTRACT_DIR}" "$ISO_PATH" >/dev/null

# Confirm the expected 64-bit boot payload exists without assuming its exact
# location inside the ISO.
find "$EXTRACT_DIR" -type f -name 'vmlinuz64' -print -quit | grep -q .
find "$EXTRACT_DIR" -type f -name 'corepure64.gz' -print -quit | grep -q .

(
    cd "$WORK_ROOT"
    sha256sum "downloads/${IMAGE}" > SHA256SUMS
)

printf '\nVerified Tiny Core upstream image is ready.\n'
printf 'ISO: %s\n' "$ISO_PATH"
printf 'Extracted files: %s\n' "$EXTRACT_DIR"
printf 'SHA-256 record: %s/SHA256SUMS\n' "$WORK_ROOT"
printf 'This is an upstream staging area, not yet a LawreayOS remaster.\n'
