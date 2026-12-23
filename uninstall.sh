#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${HOME}/.local/share/cosmic-planet"
BIN_LINK="${HOME}/.local/bin/cosmic-planet"
DESKTOP_FILE="${HOME}/.local/share/applications/cosmic-planet.desktop"
ICON_PNG="${HOME}/.local/share/icons/hicolor/512x512/apps/cosmic-planet.png"
ICON_SVG="${HOME}/.local/share/icons/hicolor/scalable/apps/cosmic-planet.svg"

echo "Uninstalling ADHcosmic-planet..."
rm -rf "$APP_DIR"
rm -f "$BIN_LINK" "$DESKTOP_FILE" "$ICON_PNG" "$ICON_SVG"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "${HOME}/.local/share/applications" >/dev/null 2>&1 || true
fi

echo "ADHcosmic-planet removed."
echo "Note: Your save in ~/.local/share/cosmic-planet-save is untouched."
