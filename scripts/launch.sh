#!/bin/bash

# Wonder macOS Build
# Apple Silicon Gaming Lab
# Author: Santiago (SantiaG090)
# License: MIT
#
# Launches an existing local macOS application.
# No proprietary game files are included.

set -euo pipefail

APP="${1:-/Applications/Super Mario Bros. Wonder.app}"

if [[ "$(uname -m)" != "arm64" ]]; then
    echo "Error: Apple Silicon ARM64 environment required."
    exit 1
fi

if [[ ! -d "$APP" ]]; then
    echo "Error: Application not found."
    echo "Usage: bash launch.sh /path/to/application.app"
    exit 1
fi

echo "Apple Silicon Gaming Lab"
echo "Wonder macOS Launcher"
echo "Architecture: $(uname -m)"
echo "Application: $APP"

if ! /usr/bin/plutil -lint "$APP/Contents/Info.plist"; then
    echo "Error: Invalid application configuration."
    exit 1
fi

echo "Launching local application..."

/usr/bin/open "$APP"

echo "Launch request submitted."
