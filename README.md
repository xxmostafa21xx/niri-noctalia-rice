# Niri + Noctalia Rice (CachyOS / Arch Linux)

[![OS: CachyOS / Arch](https://img.shields.io/badge/OS-CachyOS%20%2F%20Arch-1793d1?style=flat-square&logo=archlinux&logoColor=white)](https://archlinux.org/)
[![WM: Niri](https://img.shields.io/badge/WM-Niri-f38ba8?style=flat-square)](https://github.com/YaLTeR/niri)
[![Shell: Noctalia](https://img.shields.io/badge/Shell-Noctalia-cba6f7?style=flat-square)](https://github.com/noctalia-dev/noctalia)
[![Terminal: Kitty + Fish](https://img.shields.io/badge/Terminal-Kitty%20%2B%20Fish-a6e3a1?style=flat-square)](https://sw.kovidgoyal.net/kitty/)
[![Editor: LazyVim](https://img.shields.io/badge/Editor-LazyVim-89b4fa?style=flat-square&logo=neovim&logoColor=white)](https://www.lazyvim.org/)

![Desktop & Wallpaper Depth](./screenshots/1-desktop-depth.png)

Custom dark rice built around **Niri** + **Noctalia Shell**, featuring dynamic wallpaper theming, **ClearClock** depth-masked desktop widgets, **Bongo Cat** keyboard-reactive bar widget, **LazyVim** & **Yazi** with frosted-glass Kitty blur, custom Fish prompt, custom Screen Recorder quick-options popup, Gaming Mode toggle, and Pokeget + Fastfetch.

---

## Screenshots

| Kitty + Fastfetch + Pokeget | LazyVim (Frosted Glass) |
|---|---|
| ![Kitty Fastfetch](./screenshots/2-kitty-fastfetch.png) | ![LazyVim](./screenshots/3-kitty-lazyvim.png) |

| btop (Noctalia Theme) | Wallpaper Deck |
|---|---|
| ![btop](./screenshots/4-kitty-btop.png) | ![Wallpaper Deck](./screenshots/5-wallpaper-deck.png) |

| Noctalia Launcher | Screen Recorder Popup |
|---|---|
| ![Launcher](./screenshots/6-launcher.png) | ![Screen Recorder](./screenshots/7-screen-recorder.png) |

| Niri Overview | Top Bar (Bongo Cat, Icon-only System Monitor & Recorder) |
|---|---|
| ![Niri Overview](./screenshots/8-niri-overview.png) | ![Top Bar](./screenshots/9-topbar.png) |

---

## What's Included

- **Compositor (`niri`)**: 10px gaps, 12px rounded corners (`prefer-no-csd`), 3px active focus ring, frosted-glass `background-effect` blur, spring animations, and auto-floating rules for Picture-in-Picture, audio/network/Bluetooth dialogs, calculators, and file pickers.
- **Bar & Shell (`noctalia`)**: Top-bar capsule layout with `ClearClock` (12h without seconds/AM/PM, English locale, stacked `Outfit` + `Smooch` weekday with no overlap), `Wallpaper Depth` cutout layering, `Bongo Cat` (`evtest` keyboard-reactive for both USB and built-in laptop keyboards), icon-only `System Monitor` with full hover tooltip, `Media Island`, `Wallpaper Deck` + `Wallhaven`, `Screen Recorder` (left-click record/stop, right-click quick-options popup for Region/Window/Fullscreen, Mic, System audio, Quality, and FPS), `Notes`, `Color Picker`, `Arch Updater`, `Timer`, `Screen Toolkit`, `Keybind Cheatsheet`, and custom `Gaming Mode` toggle.
- **Lockscreen**: Blurred desktop background (`blur_intensity = 0.7`) with subtle surface tint.
- **Terminal & Shell (`kitty` + `fish`)**: Frosted-glass Kitty (`background_opacity 0.82`, `cursor_trail 3`), custom two-line Fish prompt with git branch/status, `eza` (`ls`/`ll`/`lt`), `bat` (`cat`), `fzf` (`Ctrl+R` / `Ctrl+T`), and Pokeget + Fastfetch.
- **Editor & File Manager (`neovim` + `yazi`)**: **LazyVim** with transparent `tokyonight` (`lua/plugins/noctalia.lua`) and **Yazi** (`yazi.toml` / `theme.toml`) styled to match Noctalia.
- **Icons, Cursor & Apps**: `Papirus-Dark` (auto-tinted via Noctalia `papirus-icons`), `Bibata-Modern-Classic` cursor synced across Niri, GTK, Qt, Flatpak, and login environment, plus dynamic Noctalia theming for **Equibop** (`discord` template) and **Spotify** (`spicetify-noctalia` template).

---

## 1. Clone & Install the Rice

```sh
git clone https://github.com/xxmostafa21xx/niri-noctalia-rice.git
cd niri-noctalia-rice
chmod +x install.sh
./install.sh
```
> `install.sh` automatically installs all core packages, copies configs, sets up the `input` group for **Bongo Cat**, and prompts you for optional extras (terminal tools, **Equibop + Spicetify**, and **Brave**).

---

## 2. SDDM & GRUB Themes *(optional)*

### SDDM — [Qylock](https://github.com/Darkkal44/qylock)
```sh
git clone --depth 1 https://github.com/Darkkal44/qylock.git /tmp/qylock
cd /tmp/qylock && ./sddm.sh
```
Choose **Qt6** and pick your preferred theme (e.g. `dog-samurai`, `nier-automata`, `pixel-cyberpunk`, `pixel-hollowknight`, `material-you-dark`).

### GRUB — [Grub of Tsushima](https://github.com/ivanimmanuel-dev/grub-of-tsushima)
```sh
git clone --depth 1 https://github.com/ivanimmanuel-dev/grub-of-tsushima.git /tmp/grub-of-tsushima
cd /tmp/grub-of-tsushima && sudo ./install.sh
```
Choose **1 (White)** or **2 (Black)**.

---

## 3. Post-Install Setup

1. **Reboot** once so `/etc/systemd/logind.conf.d/powerbutton.conf` (`HandlePowerKey=ignore`) and the `input` group (for Bongo Cat keyboard mode) take effect.
2. **Download the Wallpaper Depth model** (one-time ~99 MB):
   - Open Noctalia's Wallpaper Depth panel:
     ```sh
     noctalia msg panel-toggle noctalia/wallpaper_depth:manager
     ```
   - Click **Install model** (or run `depth_helper.py setup`).
3. **Add wallpapers** to `~/Pictures/Wallpapers` (for **Wallpaper Deck**) and video wallpapers to `~/Videos` (for **mpvpaper**).
4. **Re-apply plugin patches** (if Noctalia materializes plugins on first launch):
   ```sh
   ./install.sh
   ```

---

## Keybinds

| Keybind | Action |
|---|---|
| `Mod+D` / `Mod+Space` | App Launcher |
| `Mod+Return` | Kitty Terminal |
| `Mod+B` | Brave Browser |
| `Mod+E` | Dolphin File Manager |
| `Mod+V` | Clipboard History |
| `Mod+.` | Emoji Picker |
| `Mod+Shift+S` | Interactive Region Screenshot (with annotation, copy-only) |
| `Mod+Shift+G` | Toggle Gaming Mode (hides bar/widgets, disables animations/shadows/blur/mpvpaper, sets performance profile) |
| `Mod+/` | Niri Keybind Cheatsheet |
| `XF86PowerOff` | Noctalia Session Menu (Lock / Sleep / Logout / Restart / Shutdown) |
