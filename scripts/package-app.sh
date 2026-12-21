#!/bin/bash

# Wonder macOS Build
# Apple Silicon Gaming Lab
# Author: Santiago (SantiaG090)
# License: MIT
#
# Creates an empty macOS application bundle.
# No proprietary game files are included.

set -euo pipefail

APP_NAME="Super Mario Bros. Wonder"
OUTPUT="${1:-$PWD/output}"
APP="$OUTPUT/$APP_NAME.app"

echo "Apple Silicon Gaming Lab"
echo "macOS Application Packaging Tool"

if [[ "$(uname -m)" != "arm64" ]]; then
    echo "Error: ARM64 environment required."
    exit 1
fi

if [[ -e "$APP" ]]; then
    echo "Error: Application already exists."
    exit 1
fi

mkdir -p "$APP/Contents/MacOS"
mkdir -p "$APP/Contents/Resources"
mkdir -p "$APP/Contents/Frameworks"

cat > "$APP/Contents/Info.plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
"http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>
    <string>Super Mario Bros. Wonder</string>
    <key>CFBundleDisplayName</key>
    <string>Super Mario Bros. Wonder</string>
    <key>CFBundleIdentifier</key>
    <string>local.wonder.native</string>
    <key>CFBundleExecutable</key>
    <string>WonderLauncher</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
    <key>NSHighResolutionCapable</key>
    <true/>
</dict>
</plist>
EOF

/usr/bin/plutil -lint "$APP/Contents/Info.plist"

echo "[PASS] Application structure created."
echo "[PASS] Info.plist validated."
echo "Output: $APP"
echo "Note: This is an empty application template."
echo "No game executable or assets are included."
