#!/bin/bash

# Wonder macOS Build
# Apple Silicon Gaming Lab
# Author: Santiago (SantiaG090)
# License: MIT
#
# Creates a private local backup.
# Never uploads or distributes game files.

set -euo pipefail
umask 077

APP="${1:-/Applications/Super Mario Bros. Wonder.app}"
DATA="$HOME/Library/Application Support/Super Mario Bros. Wonder"
OUTPUT="${2:-$HOME/Documents/Wonder-Backups}"
STAMP="$(date +%Y%m%d-%H%M%S)"

echo "Apple Silicon Gaming Lab"
echo "Local Backup Tool"

if [[ ! -d "$APP" ]]; then
    echo "Error: Application not found."
    exit 1
fi

mkdir -p "$OUTPUT"

WORK="$(mktemp -d "$OUTPUT/.wonder-backup.XXXXXXXX")"
trap 'rm -rf "$WORK"' EXIT

ZIP="$OUTPUT/Wonder-Backup-$STAMP.zip"

if [[ -e "$ZIP" || -e "$ZIP.sha256" ]]; then
    echo "Error: Backup already exists."
    exit 1
fi

echo "Copying application..."

/usr/bin/ditto "$APP" "$WORK/$(basename "$APP")"

if [[ -d "$DATA/user" ]]; then
    echo "Copying user data..."
    /usr/bin/ditto "$DATA/user" "$WORK/UserData"
else
    echo "Warning: User data directory not found."
fi

echo "Creating compressed backup..."

/usr/bin/ditto -c -k --keepParent "$WORK" "$ZIP"

echo "Testing archive integrity..."

/usr/bin/unzip -tq "$ZIP"

echo "Generating SHA-256 checksum..."

/usr/bin/shasum -a 256 "$ZIP" > "$ZIP.sha256"

echo "[PASS] Backup archive created."
echo "[PASS] Archive integrity verified."
echo "[PASS] SHA-256 checksum generated."

echo "Backup: $ZIP"
echo "Checksum: $ZIP.sha256"

echo "Keep this backup private."
echo "Do not upload proprietary files to GitHub."
