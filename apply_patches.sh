#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOP_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
RECOVERY_DIR="$TOP_DIR/bootable/recovery"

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

echo "All OrangeFox Exynos 9820 patches are applied."
