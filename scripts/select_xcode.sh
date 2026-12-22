#!/bin/sh
# Selects the newest Xcode on the GitHub runner. Betas are skipped; a release candidate counts.
set -eu
APPS=${1:-/Applications}
NAME=$(find "$APPS" -maxdepth 1 -type d -name "Xcode_*.app" | grep -vi beta |
    sed -E 's|.*/(Xcode_([0-9.]+[0-9]).*)|\2 \1|' | sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1 | cut -d" " -f2-)
[ -n "$NAME" ] || { echo "no Xcode found in $APPS"; exit 1; }
echo "$NAME"
[ -n "${DRY_RUN:-}" ] || sudo xcode-select -s "$APPS/$NAME"
