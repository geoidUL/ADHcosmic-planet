# ADHcosmic-planet (v1.0.0)

Joc ușor de explorare spațială în **4 acte** cu **18 planete procedurale** (inclusiv `Zorvax-9`, `Nyxara`, `Xylar` și `Aetherion Prime`), sistem de upgrade-uri (`Motor`, `Scaner`, `Rezervor`, `Radar`, `Scut`), misiuni secundare, estetică cosmică glassmorphism, mod **Eco (30 FPS) / Normal (60 FPS)**, salvare locală (`localStorage`) și interfață în **6 limbi** (Română, English, Français, Polski, Deutsch, Русский).

Fără framework-uri grele (zero Electron) — rulează într-o fereastră GTK proprie (WebKitGTK, Canvas 2D), optimizat pentru consum redus de resurse pe Linux (SteamOS, CachyOS, Fedora etc.).

---

## Structura arhivei

```text
ADHcosmic-planet/
├── game/
│   ├── index.html          # Interfața și punctul de intrare
│   ├── styles.css          # Estetică cosmică + suprascrieri Eco Mode
│   ├── i18n.js             # Traduceri în 6 limbi (RO, EN, FR, PL, DE, RU)
│   ├── data.js             # 4 acte, 18 planete, upgrade-uri, asteroizi, furtuni
│   ├── audio.js            # Sintetizator Web Audio procedural (0 fișiere externe)
│   ├── renderer.js         # Motor Canvas 2D (sprite-uri planetare pre-randate, radar)
│   └── engine.js           # Fizică, controale hibrid, misiuni, warp, salvare locală
├── assets/
│   ├── icon.svg            # Iconiță vectorială
│   └── icon.png            # Iconiță 512×512 PNG
├── start.sh                # Pornește jocul
├── cosmic_planet.py        # Fereastra nativă (GTK + WebKitGTK)
├── install.sh              # Instalare locală (~/.local/share/cosmic-planet)
├── uninstall.sh            # Dezinstalare curată
├── build_appimage.sh       # Impachetare ca AppImage Linux
├── cosmic-planet.desktop   # Șablon lansator desktop XDG
├── VERSION
├── LICENSE
└── README.md
```

---

## Rulare rapidă (Linux)

```bash
chmod +x start.sh install.sh uninstall.sh build_appimage.sh
./start.sh
```

Jocul pornește în propria fereastră, fără browser (F11 = ecran complet). Dependențe:

```bash
# Arch / CachyOS / Manjaro
sudo pacman -S --needed python-gobject webkit2gtk-4.1 gst-plugins-good
# Fedora
sudo dnf install python3-gobject webkit2gtk4.1 gstreamer1-plugins-good
# Ubuntu / Debian / Mint / Pop!_OS
sudo apt install python3-gi gir1.2-webkit2-4.1 gstreamer1.0-plugins-good
```

## Salvare automată

Jocul salvează la evenimentele importante, la fiecare 30 de secunde și la închiderea ferestrei. Salvarea se află în `~/.local/share/cosmic-planet-save` (sau în `$XDG_DATA_HOME`).

## Instalare / Dezinstalare pe Linux (fără sudo)

```bash
./install.sh      # Instalează în ~/.local/share/cosmic-planet + meniu aplicații
cosmic-planet     # Pornire din terminal
./uninstall.sh    # Elimină fișierele instalate și intrarea din meniu
```

## Generare AppImage

Dacă ai `appimagetool` instalat:

```bash
./build_appimage.sh
```

Sau pentru a descărca automat `appimagetool`:

```bash
./build_appimage.sh --download-tool
```

---

## Controale hibride (Tastatură + Touchpad / Mouse)

* **WASD / Săgeți**: pilotaj (mod *Hibrid* implicit sau *Clasică A/D rotire + W* din Setări)
* **Space / Shift**: Boost (buton tactil `Boost` disponibil și în colțul stânga-jos)
* **E / F**: Scanează planeta din rază sau Realimentează / Repară la o planetă deja scanată
* **M / Tab**: Hartă stelară interactivă (urmărire țintă + **Salt Warp** către planetele scanate)
* **U**: Upgrade-uri navă
* **P / Esc**: Pauză și Setări (Limbă, Eco/Normal, Control, Sunet, Salvare/Resetare)
* **Touchpad / Mouse**: ține apăsat și trage pentru a pilota spre cursor; click pe o planetă pentru a o urmări / scana; rotiță/pinch pentru zoom.

---

## Licență

MIT — vezi fișierul [LICENSE](LICENSE).

---

## English Quickstart

1. Run `./start.sh` to launch in its own GTK window (no browser). Requires `python-gobject`, `webkit2gtk-4.1`, `gst-plugins-good`.
2. Or run `./install.sh` to add ADHcosmic-planet to your Linux application menu (`~/.local/share/applications`).
3. Use `./build_appimage.sh` (or `--download-tool`) to package as a portable Linux AppImage.
4. Use **WASD / Arrows** (or click-hold touchpad/mouse) to fly, **Space** to boost, **E/F** to scan & refuel at scanned outposts, **M** for Star Map & Warp Jumps, **U** for Ship Upgrades, and **P/Esc** for Pause & Settings (6 languages + Eco 30 FPS mode).
