#!/bin/bash

# Wonder macOS Build
# Apple Silicon Gaming Lab
# Author: Santiago (SantiaG090)
# License: MIT

set -euo pipefail

APP="${1:-/Applications/Super Mario Bros. Wonder.app}"
PLIST="$APP/Contents/Info.plist"
BIN="$APP/Contents/Resources/Wonder-nativo/wonder"

echo "========================================"
echo "Apple Silicon Gaming Lab"
echo "Application Verification Tool"
echo "========================================"

if [[ ! -d "$APP" ]]; then
    echo "[FAIL] Application not found."
    exit 1
fi

echo "[PASS] Application found."

if [[ "$(uname -m)" != "arm64" ]]; then
    echo "[FAIL] ARM64 environment required."
    exit 1
fi

echo "[PASS] ARM64 environment."

/usr/bin/plutil -lint "$PLIST"

echo "[PASS] Valid Info.plist."

if [[ ! -x "$BIN" ]]; then
    echo "[FAIL] Executable missing or not executable."
    exit 1
fi

ARCH=$(/usr/bin/file -b "$BIN")

echo "Executable: $ARCH"

if [[ "$ARCH" != *Mach-O* || "$ARCH" != *arm64* ]]; then
    echo "[FAIL] Native ARM64 executable not detected."
    exit 1
fi

echo "[PASS] ARM64 executable detected."

echo "Verifying application signature..."

/usr/bin/codesign --verify --deep --strict --verbose=2 "$APP"

echo "[PASS] Application signature verified."

echo "========================================"
echo "All verification checks passed."
echo "========================================"
