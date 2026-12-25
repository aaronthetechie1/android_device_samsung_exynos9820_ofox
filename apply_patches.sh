#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOP_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
RECOVERY_DIR="$TOP_DIR/bootable/recovery"
VENDOR_DIR="$TOP_DIR/vendor/recovery"

if [ ! -d "$RECOVERY_DIR/.git" ]; then
    echo "Error: $RECOVERY_DIR not found or not a git repository." >&2
    exit 1
fi

for patch in "$SCRIPT_DIR"/patches/*.patch; do
    if git -C "$RECOVERY_DIR" apply --reverse --check "$patch" 2>/dev/null; then
        echo "Already applied: $(basename "$patch")"
    else
        echo "Applying: $(basename "$patch")"
        git -C "$RECOVERY_DIR" apply "$patch"
    fi
done

if [ -f "$SCRIPT_DIR/assets/maintainer.png" ]; then
    cp -f "$SCRIPT_DIR/assets/maintainer.png" "$RECOVERY_DIR/gui/theme/portrait_hdpi/images/Default/About/maintainer.png"
    echo "Installed custom maintainer avatar."
fi

if [ -f "$SCRIPT_DIR/assets/credits.txt" ] && [ -d "$VENDOR_DIR/Files" ]; then
    cp -f "$SCRIPT_DIR/assets/credits.txt" "$VENDOR_DIR/Files/credits.txt"
    echo "Installed updated credits.txt."
fi

echo "All OrangeFox Exynos 9820 patches and assets are applied."
