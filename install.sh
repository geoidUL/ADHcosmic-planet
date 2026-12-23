#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="${HOME}/.local/share/cosmic-planet"
BIN_DIR="${HOME}/.local/bin"
DESKTOP_DIR="${HOME}/.local/share/applications"
ICON_PNG_DIR="${HOME}/.local/share/icons/hicolor/512x512/apps"
ICON_SVG_DIR="${HOME}/.local/share/icons/hicolor/scalable/apps"

echo "Installing ADHcosmic-planet to ${APP_DIR}..."
mkdir -p "$APP_DIR" "$BIN_DIR" "$DESKTOP_DIR" "$ICON_PNG_DIR" "$ICON_SVG_DIR"

rm -rf "${APP_DIR}/game" "${APP_DIR}/assets"
cp -r "${SCRIPT_DIR}/game" "${APP_DIR}/game"
cp -r "${SCRIPT_DIR}/assets" "${APP_DIR}/assets"
cp "${SCRIPT_DIR}/start.sh" "${APP_DIR}/start.sh"
cp "${SCRIPT_DIR}/cosmic_planet.py" "${APP_DIR}/cosmic_planet.py"
cp "${SCRIPT_DIR}/uninstall.sh" "${APP_DIR}/uninstall.sh"
cp "${SCRIPT_DIR}/VERSION" "${APP_DIR}/VERSION"
cp "${SCRIPT_DIR}/README.md" "${APP_DIR}/README.md"
chmod +x "${APP_DIR}/start.sh" "${APP_DIR}/uninstall.sh"

ln -sf "${APP_DIR}/start.sh" "${BIN_DIR}/cosmic-planet"

cp "${SCRIPT_DIR}/assets/icon.png" "${ICON_PNG_DIR}/cosmic-planet.png"
cp "${SCRIPT_DIR}/assets/icon.svg" "${ICON_SVG_DIR}/cosmic-planet.svg"

cat > "${DESKTOP_DIR}/cosmic-planet.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=ADHcosmic-planet
GenericName=Space Exploration Game
Comment=4-act procedural space exploration game with 18 planets and Eco mode
Exec=${APP_DIR}/start.sh
Icon=cosmic-planet
Terminal=false
Categories=Game;AdventureGame;
StartupWMClass=CosmicPlanet
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$DESKTOP_DIR" >/dev/null 2>&1 || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache "${HOME}/.local/share/icons/hicolor" >/dev/null 2>&1 || true
fi

echo "Done! Launch 'ADHcosmic-planet' from your app menu or run: cosmic-planet"
