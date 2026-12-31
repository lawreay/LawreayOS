#!/usr/bin/env bash
# Build an additive LawreayOS initramfs overlay for Tiny Core 16.2.
set -euo pipefail

CORE_ARCHIVE="${1:?Usage: build-lawreayos-overlay.sh /path/to/corepure64.gz [output.gz]}"
OUTPUT="${2:-.build/lawreayos-overlay/lawreay-overlay.gz}"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

for command in gzip cpio find chmod sha256sum rsvg-convert; do
    command -v "$command" >/dev/null 2>&1 || {
        printf 'Missing required command: %s\\n' "$command" >&2
        exit 1
    }
done
[[ -f "$CORE_ARCHIVE" ]] || { printf 'Core archive not found: %s\\n' "$CORE_ARCHIVE" >&2; exit 1; }

ROOT="$STAGE/root"
mkdir -p "$ROOT/etc" "$ROOT/usr/local/bin" "$ROOT/usr/local/share/lawreayos/branding" "$ROOT/opt/backgrounds" "$ROOT/home/tc/.X.d"

cat > "$ROOT/etc/os-release" <<'EOF'
NAME="LawreayOS"
ID=lawreayos
ID_LIKE=linux
PRETTY_NAME="LawreayOS 0.1.0-dev"
VERSION="0.1.0-dev"
VERSION_ID="0.1.0"
HOME_URL="https://github.com/lawreay/LawreayOS"
SUPPORT_URL="https://github.com/lawreay/LawreayOS/issues"
EOF

cat > "$ROOT/etc/lawreayos-release" <<'EOF'
NAME="LawreayOS"
ID=lawreayos
PRETTY_NAME="LawreayOS 0.1.0-dev"
VERSION="0.1.0-dev"
VERSION_ID="0.1.0"
ARCH="x86_64"
EOF

cat > "$ROOT/etc/issue" <<'EOF'
LawreayOS 0.1.0-dev \\n \\l

EOF
cp "$ROOT/etc/issue" "$ROOT/etc/issue.net"

cat > "$ROOT/usr/local/bin/lawreayos-version" <<'EOF'
#!/bin/sh
if [ -r /etc/lawreayos-release ]; then
    . /etc/lawreayos-release
    printf '%s\\n' "$PRETTY_NAME"
    printf 'Tagline: Less weight. More possibility.\\n'
    printf 'Architecture: %s\\n' "$ARCH"
    printf 'Kernel: %s\\n' "$(uname -r)"
else
    echo "LawreayOS release metadata is missing." >&2
    exit 1
fi
EOF
chmod 755 "$ROOT/usr/local/bin/lawreayos-version"

cp branding/lawreayos-logo.svg "$ROOT/usr/local/share/lawreayos/branding/"
cp branding/lawreayos-mark.svg "$ROOT/usr/local/share/lawreayos/branding/"
cp branding/THIRD-PARTY-NOTICES.md "$ROOT/usr/local/share/lawreayos/"
rsvg-convert -w 1920 -h 1080 branding/lawreayos-wallpaper.svg -o "$ROOT/opt/backgrounds/lawreayos-wallpaper.png"

install -m 755 scripts/lawreayos-about "$ROOT/usr/local/bin/lawreayos-about"
install -m 755 scripts/lawreayos-about-setup "$ROOT/usr/local/bin/lawreayos-about-setup"
install -m 755 scripts/lawreayos-desktop-setup "$ROOT/usr/local/bin/lawreayos-desktop-setup"
install -m 755 scripts/lawreayos-desktop-session "$ROOT/usr/local/bin/lawreayos-desktop-session"
install -m 755 scripts/lawreayos-desktop-prototype "$ROOT/usr/local/bin/lawreayos-desktop-prototype"
install -m 644 branding/lawreayos-jwmrc "$ROOT/usr/local/share/lawreayos/branding/lawreayos-jwmrc"

# Preserve the upstream bootlocal hook and add only a non-graphical marker.
UPSTREAM="$STAGE/upstream"
mkdir -p "$UPSTREAM"
PATTERNS="$STAGE/bootlocal.patterns"
printf '*opt/bootlocal.sh\\n' > "$PATTERNS"
gzip -dc "$CORE_ARCHIVE" | (
    cd "$UPSTREAM"
    cpio -id --quiet --no-absolute-filenames --no-preserve-owner --pattern-file="$PATTERNS"
) 2>/dev/null || true
if [[ -f "$UPSTREAM/opt/bootlocal.sh" ]]; then
    cp "$UPSTREAM/opt/bootlocal.sh" "$ROOT/opt/bootlocal.sh"
fi

if [[ ! -f "$ROOT/opt/bootlocal.sh" ]]; then
    cat > "$ROOT/opt/bootlocal.sh" <<'EOF'
#!/bin/sh
# LawreayOS startup marker. Keep user-specific startup commands below.
EOF
fi

cat >> "$ROOT/opt/bootlocal.sh" <<'EOF'

if [ -r /etc/lawreayos-release ]; then
    . /etc/lawreayos-release
    echo "[LawreayOS] $PRETTY_NAME startup complete"
    echo "$PRETTY_NAME startup complete" > /tmp/lawreayos-startup.log
fi
EOF
chmod 755 "$ROOT/opt/bootlocal.sh"

# Tiny Core sources ~/.X.d files after X and the window manager are running.
# This hook is separate from /opt/bootlocal.sh, which user backups may replace.
install -m 755 scripts/lawreayos-desktop-session "$ROOT/home/tc/.X.d/10-lawreayos-desktop"

mkdir -p "$(dirname "$OUTPUT")"
OUTPUT="$(cd "$(dirname "$OUTPUT")" && pwd)/$(basename "$OUTPUT")"
(
    cd "$ROOT"
    find . -print0 | cpio --null --quiet -o -H newc | gzip -9 > "$OUTPUT"
)

gzip -t "$OUTPUT"
printf 'LawreayOS overlay built: %s\\n' "$OUTPUT"
printf 'SHA-256: '
sha256sum "$OUTPUT"
printf 'Overlay contents:\\n'
gzip -dc "$OUTPUT" | cpio -it --quiet
