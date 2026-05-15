#!/usr/bin/env bash
set -euo pipefail

PREFIX="${PREFIX:-$HOME/.local}"
APPS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"

rm -f "$PREFIX/bin/sideload-helper" "$APPS_DIR/sideload-helper.desktop"
command -v update-desktop-database >/dev/null && update-desktop-database "$APPS_DIR" || true

echo "Removed sideload-helper."
echo
echo "Note: your saved defaults at ~/.config/sideload-helper.conf are kept."
echo "Delete that file manually if you want a clean slate."
