#!/usr/bin/env bash
set -euo pipefail

PREFIX="${PREFIX:-$HOME/.local}"
APPS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"

mkdir -p "$PREFIX/bin" "$APPS_DIR"

install -m 755 sideload-helper "$PREFIX/bin/sideload-helper"
sed "s|__INSTALL_PREFIX__|$PREFIX|" sideload-helper.desktop > "$APPS_DIR/sideload-helper.desktop"
chmod 644 "$APPS_DIR/sideload-helper.desktop"

command -v update-desktop-database >/dev/null && update-desktop-database "$APPS_DIR" || true

echo "Installed sideload-helper to $PREFIX/bin"
echo "Launcher: $APPS_DIR/sideload-helper.desktop"
echo
echo "Search 'Sideload Helper' in your app menu, or run: sideload-helper"
