# Niri + Noctalia Rice (CachyOS / Arch Linux)

![Desktop & Wallpaper Depth](./screenshots/1-desktop-depth.png)

Custom dark rice built around **Niri** + **Noctalia Shell**, featuring dynamic wallpaper theming, depth-masked desktop widgets, custom Screen Recorder quick-options popup, Gaming Mode toggle, frosted-glass Kitty blur, and Pokeget + Fastfetch.

---

## Screenshots

| Kitty + Fastfetch + Pokeget | btop (Noctalia Theme) |
|---|---|
| ![Kitty Fastfetch](./screenshots/2-kitty-fastfetch.png) | ![btop](./screenshots/3-kitty-btop.png) |

| Wallpaper Deck | Noctalia Launcher |
|---|---|
| ![Wallpaper Deck](./screenshots/4-wallpaper-deck.png) | ![Launcher](./screenshots/5-launcher.png) |

| Screen Recorder Popup | Niri Overview |
|---|---|
| ![Screen Recorder](./screenshots/6-screen-recorder.png) | ![Niri Overview](./screenshots/7-niri-overview.png) |

---

## 1. Install Packages

### Official Repos (`pacman`)
```sh
sudo pacman -S --needed \
  niri kitty fish fastfetch btop micro dolphin qt6ct breeze \
  gpu-screen-recorder slurp mpvpaper mpv socat matugen imagemagick \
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
git clone https://github.com/<YOUR_USERNAME>/niri-noctalia-rice.git
cd niri-noctalia-rice
chmod +x install.sh
./install.sh
```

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
