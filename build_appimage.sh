#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VERSION="$(cat "${SCRIPT_DIR}/VERSION" | tr -d '[:space:]')"
ARCH="${ARCH:-x86_64}"
APPDIR="${SCRIPT_DIR}/CosmicPlanet.AppDir"
OUT_IMAGE="${SCRIPT_DIR}/Cosmic_Planet-${VERSION}-${ARCH}.AppImage"

rm -rf "$APPDIR"
mkdir -p "${APPDIR}/usr/share/cosmic-planet"

cp -r "${SCRIPT_DIR}/game" "${APPDIR}/usr/share/cosmic-planet/game"
cp -r "${SCRIPT_DIR}/assets" "${APPDIR}/usr/share/cosmic-planet/assets"
cp "${SCRIPT_DIR}/start.sh" "${APPDIR}/usr/share/cosmic-planet/start.sh"
cp "${SCRIPT_DIR}/cosmic_planet.py" "${APPDIR}/usr/share/cosmic-planet/cosmic_planet.py"
chmod +x "${APPDIR}/usr/share/cosmic-planet/start.sh"

cat > "${APPDIR}/AppRun" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
HERE="$(dirname "$(readlink -f "$0")")"
exec "${HERE}/usr/share/cosmic-planet/start.sh" "$@"
EOF
chmod +x "${APPDIR}/AppRun"

cp "${SCRIPT_DIR}/assets/icon.png" "${APPDIR}/cosmic-planet.png"
ln -sf "cosmic-planet.png" "${APPDIR}/.DirIcon"

cat > "${APPDIR}/cosmic-planet.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=ADHcosmic-planet
GenericName=Space Exploration Game
Comment=4-act procedural space exploration game with 18 planets
Exec=AppRun
Icon=cosmic-planet
Terminal=false
Categories=Game;AdventureGame;
StartupWMClass=CosmicPlanet
EOF

APPIMAGETOOL=""
if command -v appimagetool >/dev/null 2>&1; then
  APPIMAGETOOL="appimagetool"
elif [ -x "${SCRIPT_DIR}/appimagetool-${ARCH}.AppImage" ]; then
  APPIMAGETOOL="${SCRIPT_DIR}/appimagetool-${ARCH}.AppImage"
fi

if [ -z "$APPIMAGETOOL" ]; then
  if [ "${1:-}" = "--download-tool" ]; then
    TOOL_URL="https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-${ARCH}.AppImage"
    DEST="${SCRIPT_DIR}/appimagetool-${ARCH}.AppImage"
    echo "Downloading appimagetool from ${TOOL_URL}..."
    if command -v curl >/dev/null 2>&1; then
      curl -fsSL "$TOOL_URL" -o "$DEST"
    elif command -v wget >/dev/null 2>&1; then
      wget -q "$TOOL_URL" -O "$DEST"
    else
      echo "Error: curl or wget is required for --download-tool." >&2
      exit 1
    fi
    chmod +x "$DEST"
    APPIMAGETOOL="$DEST"
  else
    echo "AppDir prepared at: ${APPDIR}"
    echo "appimagetool not found. Install it or run:"
    echo "  ./build_appimage.sh --download-tool"
    exit 0
  fi
fi

echo "Building ${OUT_IMAGE}..."
ARCH="$ARCH" "$APPIMAGETOOL" "$APPDIR" "$OUT_IMAGE"
chmod +x "$OUT_IMAGE"
echo "AppImage ready: ${OUT_IMAGE}"
