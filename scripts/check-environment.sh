#!/bin/bash
set -u

FAIL=0

echo "===== Apple Silicon Environment Check ====="

if [ "$(uname -s)" != "Darwin" ]; then
    echo "[FAIL] macOS required"
    exit 1
fi

if [ "$(uname -m)" != "arm64" ]; then
    echo "[FAIL] Native ARM64 environment required"
    FAIL=1
else
    echo "[PASS] Apple Silicon ARM64"
fi

echo
echo "===== System Information ====="
sw_vers

echo
echo "===== Development Tools ====="

if xcode-select -p >/dev/null 2>&1; then
    echo "[PASS] Xcode developer tools detected"
    clang --version
else
    echo "[FAIL] Xcode developer tools not detected"
    FAIL=1
fi

if command -v cmake >/dev/null 2>&1; then
    VERSION="$(cmake --version | awk 'NR==1 {print $3}')"
    echo "[INFO] CMake $VERSION"

    if awk -v v="$VERSION" 'BEGIN {
        split(v,a,".")
        exit !((a[1]>3) || (a[1]==3 && a[2]>=25))
    }'; then
        echo "[PASS] CMake minimum version satisfied"
    else
        echo "[FAIL] CMake 3.25 or newer required"
        FAIL=1
    fi
else
    echo "[FAIL] CMake not found"
    FAIL=1
fi

for TOOL in ninja python3; do
    if command -v "$TOOL" >/dev/null 2>&1; then
        echo "[INFO] $TOOL detected"
        "$TOOL" --version
    else
        echo "[WARN] $TOOL not found"
    fi
done

echo
echo "===== Installed Graphics Dependencies ====="

if command -v brew >/dev/null 2>&1; then
    brew list --versions |
        grep -Ei 'sdl|vulkan|molten' || true
else
    echo "[INFO] Homebrew not detected"
fi

echo
echo "===== Validation Summary ====="

if [ "$FAIL" -eq 0 ]; then
    echo "[PASS] Basic environment checks passed"
else
    echo "[FAIL] Environment requires attention"
fi

echo "This check does not validate gameplay or compilation."

exit "$FAIL"
