<div align="center">

# 🪐 ADHcosmic-planet

### **Explore the Void. Chart the Unknown.**

*A lightweight space exploration game for Linux — built natively with GTK, WebKitGTK, and Canvas 2D.*  
*No Electron. No browser required. Just launch and fly.*

<br />

![Version](https://img.shields.io/badge/Version-v1.0.0-8A2BE2?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Linux-1793D1?style=for-the-badge&logo=linux&logoColor=white)
![Tech](https://img.shields.io/badge/Stack-GTK%20%7C%20WebKitGTK%20%7C%20Canvas%202D-00B4D8?style=for-the-badge)
![No Electron](https://img.shields.io/badge/Electron-None-success?style=for-the-badge)
![Languages](https://img.shields.io/badge/Languages-6-orange?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)

<br />

[Features](#-features) • [Requirements](#-requirements) • [Quick Start](#-quick-start) • [Controls](#-controls) • [Project Structure](#-project-structure) • [License](#-license)

</div>

---

> [!TIP]
> **Lightweight by design.** Unlike heavy web-wrapped games, `ADHcosmic-planet` runs in its own native GTK window via WebKitGTK and Canvas 2D — zero Electron bloat, zero external browser needed.

<!--
💡 Optional showcase: drop screenshots into assets/ or docs/ and uncomment this block!
<div align="center">
  <img src="docs/gameplay.png" alt="ADHcosmic-planet Gameplay" width="48%" />
  <img src="docs/starmap.png" alt="Star Map" width="48%" />
</div>
-->

## ✨ Features

| Feature | Details |
| :--- | :--- |
| **Story & Universe** | **4 acts** and **18 procedural planets** (including `Zorvax-9`, `Nyxara`, `Xylar`, and `Aetherion Prime`) |
| **Ship Upgrades** | Upgrade your **engine**, **scanner**, **fuel tank**, **radar**, and **shield** |
| **Side Missions** | Optional objectives to reward exploration beyond the main path |
| **Visual Style** | Cosmic **glassmorphism** UI rendered on Canvas 2D |
| **Performance Modes** | Switch between **Eco (30 FPS)** and **Normal (60 FPS)** |
| **Localization** | **6 languages**: Romanian, English, French, Polish, German, and Russian |
| **Auto-Save** | Saves on key events, every 30 seconds, and on exit |

> [!NOTE]
> Save files are stored locally in `~/.local/share/cosmic-planet-save` (or under `$XDG_DATA_HOME`).

---

## 📦 Requirements

<details open>
<summary><b>Arch / CachyOS / Manjaro</b></summary>

```bash
sudo pacman -S --needed python-gobject webkit2gtk-4.1 gst-plugins-good
```

</details>

<details>
<summary><b>Fedora</b></summary>

```bash
sudo dnf install python3-gobject webkit2gtk4.1 gstreamer1-plugins-good
```

</details>

<details>
<summary><b>Ubuntu / Debian / Mint / Pop!_OS</b></summary>

```bash
sudo apt install python3-gi gir1.2-webkit2-4.1 gstreamer1.0-plugins-good
```

</details>

---

## 🚀 Quick Start

```bash
chmod +x start.sh install.sh uninstall.sh build_appimage.sh
./start.sh          # run without installing (F11 = full screen)
```

### Install / Uninstall (no root required)

```bash
./install.sh        # installs to ~/.local/share/cosmic-planet and adds a menu entry
cosmic-planet       # run from the terminal (~/.local/bin must be in PATH)
./uninstall.sh      # removes the installed files and the menu entry
```

### Build an AppImage

```bash
./build_appimage.sh                   # requires appimagetool
./build_appimage.sh --download-tool   # downloads appimagetool automatically
```

> [!IMPORTANT]
> The generated AppImage still relies on the system packages listed in [Requirements](#-requirements).

---

## 🎮 Controls

| Input | Action |
| :--- | :--- |
| `WASD` / `Arrows` | Fly *(hybrid mode by default; classic rotate + thrust in Settings)* |
| `Space` / `Shift` | Boost |
| `E` / `F` | Scan a planet, or refuel and repair at a scanned one |
| `M` / `Tab` | Star map and warp jumps |
| `U` | Ship upgrades |
| `P` / `Esc` | Pause and settings |
| `Mouse` / `Touchpad` | Hold and drag to steer · Click a planet to track · Scroll to zoom |
| `F11` | Toggle full screen |

---

## 🗂️ Project Structure

```text
ADHcosmic-planet/
├── game/                   # HTML, CSS and JavaScript game code
├── assets/                 # Icons
├── cosmic_planet.py        # Native GTK window
├── start.sh                # Run directly without installing
├── install.sh / uninstall.sh
├── build_appimage.sh       # AppImage packaging script
├── cosmic-planet.desktop   # Desktop menu entry
├── VERSION
├── LICENSE
└── README.md
```

---

## 📄 License

Distributed under the **MIT License**. See [LICENSE](LICENSE) for details.

<div align="center">
<sub>Safe travels across the 18 worlds.</sub>
</div>