# ADHcosmic-planet (v1.0.0)

A lightweight space exploration game for Linux: **4 acts**, **18 procedural planets** (including `Zorvax-9`, `Nyxara`, `Xylar` and `Aetherion Prime`), ship upgrades (engine, scanner, fuel tank, radar, shield), side missions, a cosmic glassmorphism look, **Eco (30 FPS) / Normal (60 FPS)** modes and **6 languages** (Romanian, English, French, Polish, German, Russian).

No Electron: the game runs in its own GTK window (WebKitGTK, Canvas 2D), with no web browser needed.

## Requirements

```bash
# Arch / CachyOS / Manjaro
sudo pacman -S --needed python-gobject webkit2gtk-4.1 gst-plugins-good
# Fedora
sudo dnf install python3-gobject webkit2gtk4.1 gstreamer1-plugins-good
# Ubuntu / Debian / Mint / Pop!_OS
sudo apt install python3-gi gir1.2-webkit2-4.1 gstreamer1.0-plugins-good
```

## Quick start

```bash
chmod +x start.sh install.sh uninstall.sh build_appimage.sh
./start.sh          # run without installing (F11 = full screen)
```

## Install / Uninstall (no root)

```bash
./install.sh        # installs to ~/.local/share/cosmic-planet and adds a menu entry
cosmic-planet       # run from the terminal (~/.local/bin must be in PATH)
./uninstall.sh      # removes the installed files and the menu entry
```

## AppImage

```bash
./build_appimage.sh                   # requires appimagetool
./build_appimage.sh --download-tool   # downloads appimagetool automatically
```

The AppImage still needs the packages listed above on the user's system.

## Auto-save

The game saves on key events, every 30 seconds and when you close the window. Save data is stored in `~/.local/share/cosmic-planet-save` (or under `$XDG_DATA_HOME`).

## Controls

| Input | Action |
|---|---|
| WASD / Arrows | Fly (hybrid mode by default; classic rotate + thrust in Settings) |
| Space / Shift | Boost |
| E / F | Scan a planet, or refuel and repair at a scanned one |
| M / Tab | Star map and warp jumps |
| U | Ship upgrades |
| P / Esc | Pause and settings |
| Mouse / Touchpad | Hold and drag to steer, click a planet to track it, scroll to zoom |

## Project structure

```text
ADHcosmic-planet/
├── game/                   # HTML, CSS and JavaScript game code
├── assets/                 # icons
├── cosmic_planet.py        # native GTK window
├── start.sh
├── install.sh / uninstall.sh
├── build_appimage.sh
├── cosmic-planet.desktop
├── VERSION
├── LICENSE
└── README.md
```

## License

MIT, see [LICENSE](LICENSE).
