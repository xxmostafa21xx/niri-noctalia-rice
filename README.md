# Niri + Noctalia Rice (CachyOS / Arch Linux)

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

| Niri Overview | |
|---|---|
| ![Niri Overview](./screenshots/8-niri-overview.png) | |

---

## What's Included

- **Compositor (`niri`)**: 10px gaps, 12px rounded corners (`prefer-no-csd`), 3px active focus ring, frosted-glass `background-effect` blur, spring animations, and auto-floating rules for Picture-in-Picture, audio/network/Bluetooth dialogs, calculators, and file pickers.
- **Bar & Shell (`noctalia`)**: Top-bar capsule layout with `ClearClock` (12h + seconds, `Outfit` + `Smooch` script overlay, English locale), `Wallpaper Depth` cutout layering, `Bongo Cat` (`evtest` keyboard-reactive), `Media Island`, `Wallpaper Deck` + `Wallhaven`, `Screen Recorder` quick-options popup, `Notes`, `Color Picker`, `Arch Updater`, `Timer`, `Screen Toolkit`, `Keybind Cheatsheet`, and custom `Gaming Mode` toggle.
- **Lockscreen**: Blurred desktop background (`blur_intensity = 0.7`) with subtle surface tint.
- **Terminal & Shell (`kitty` + `fish`)**: Frosted-glass Kitty (`background_opacity 0.82`, `cursor_trail 3`), custom two-line Fish prompt with git branch/status, `eza` (`ls`/`ll`/`lt`), `bat` (`cat`), `fzf` (`Ctrl+R` / `Ctrl+T`), and Pokeget + Fastfetch.
- **Editor & File Manager (`neovim` + `yazi`)**: **LazyVim** with transparent `tokyonight` (`lua/plugins/noctalia.lua`) and **Yazi** (`yazi.toml` / `theme.toml`) styled to match Noctalia.
- **Icons, Cursor & Apps**: `Papirus-Dark` (auto-tinted via Noctalia `papirus-icons`), `Bibata-Modern-Classic` cursor synced across Niri, GTK, Qt, Flatpak, and login environment, plus dynamic Noctalia theming for **Equibop** (`discord` template) and **Spotify** (`spicetify-noctalia` template).

---

## 1. Install Packages

### Official Repos (`pacman`)
```sh
sudo pacman -S --needed \
  niri kitty fish neovim yazi eza bat fzf fastfetch btop micro dolphin \
  qt6ct breeze gpu-screen-recorder slurp socat matugen imagemagick \
  evtest xdg-desktop-portal-gnome python-pillow playerctl brightnessctl \
  gnome-keyring jq ttf-meslo-nerd ttf-fantasque-nerd discord \
  sddm qt6-multimedia qt6-svg qt6-5compat qt6-declarative
```
> **Note:** `noctalia` is in CachyOS's repo (`sudo pacman -S noctalia`). On plain Arch Linux, install it from AUR with `paru -S noctalia`.

### AUR (`paru`)
```sh
paru -S --needed pokeget brave-bin
```

### Flatpak *(optional)*
```sh
flatpak install flathub io.github.catpieleaf.Stud
```

---

## 2. Clone & Install the Rice

```sh
git clone https://github.com/xxmostafa21xx/niri-noctalia-rice.git
cd niri-noctalia-rice
chmod +x install.sh
./install.sh
```
> Make sure your user is in the `input` group (`sudo usermod -aG input $USER` and re-login) so **Bongo Cat** reacts to keyboard presses via `evtest`.

---

## 3. SDDM & GRUB Themes *(optional)*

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

## 4. Post-Install Setup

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
