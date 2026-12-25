#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing official repo packages (pacman)..."
sudo pacman -S --needed --noconfirm \
  niri kitty fish fastfetch btop micro dolphin qt6ct breeze \
  gpu-screen-recorder slurp mpvpaper mpv socat matugen imagemagick \
  evtest xdg-desktop-portal-gnome python-pillow playerctl brightnessctl \
  gnome-keyring jq ttf-meslo-nerd ttf-fantasque-nerd discord \
  sddm qt6-multimedia qt6-svg qt6-5compat qt6-declarative

echo "==> Installing AUR packages (paru)..."
if command -v paru >/dev/null 2>&1; then
  paru -S --needed --noconfirm pokeget brave-bin
  if ! pacman -Qi noctalia >/dev/null 2>&1; then
    paru -S --needed --noconfirm noctalia
  fi
else
  echo "Warning: paru not found. Install paru, then run: paru -S pokeget brave-bin noctalia"
fi

echo "==> Copying configs to ~/.config and ~/.local/state/noctalia..."
mkdir -p ~/.config ~/.local/state/noctalia ~/Pictures/Wallpapers ~/Videos
cp -r "$REPO_DIR/.config/niri" ~/.config/
cp -r "$REPO_DIR/.config/noctalia" ~/.config/
cp -r "$REPO_DIR/.config/kitty" ~/.config/
cp -r "$REPO_DIR/.config/fish" ~/.config/
cp -r "$REPO_DIR/.config/fastfetch" ~/.config/
cp -r "$REPO_DIR/.config/btop" ~/.config/
cp -r "$REPO_DIR/.config/qt6ct" ~/.config/
cp "$REPO_DIR/.config/dolphinrc" ~/.config/
cp "$REPO_DIR/.config/noctalia-state/settings.toml" ~/.local/state/noctalia/settings.toml

# Rewrite home path for the current user
sed -i "s|/home/mustafa|$HOME|g" ~/.local/state/noctalia/settings.toml ~/.config/btop/btop.conf

echo "==> Configuring power button (logind) and input group (Bongo Cat)..."
sudo mkdir -p /etc/systemd/logind.conf.d
sudo cp "$REPO_DIR/etc/systemd/logind.conf.d/powerbutton.conf" /etc/systemd/logind.conf.d/
sudo usermod -aG input "$USER"

echo "==> Applying plugin patches (if materialized plugins exist)..."
SR_DIR="$HOME/.local/state/noctalia/plugins/materialized/official/screen_recorder"
SM_DIR="$HOME/.local/state/noctalia/plugins/materialized/community/system-monitor"
WD_TOML="$HOME/.local/state/noctalia/plugins/materialized/official/wallpaper_depth/plugin.toml"
WH_TOML="$HOME/.local/state/noctalia/plugins/materialized/official/wallhaven/plugin.toml"
BC_TOML="$HOME/.local/state/noctalia/plugins/materialized/official/bongocat/plugin.toml"

[ -d "$SR_DIR" ] && cp "$REPO_DIR/plugin-patches/screen_recorder/"* "$SR_DIR/"
[ -d "$SM_DIR" ] && cp "$REPO_DIR/plugin-patches/system-monitor/widget.luau" "$SM_DIR/"
[ -f "$WD_TOML" ] && sed -i 's/^default = 8$/default = 1/' "$WD_TOML"
[ -f "$WH_TOML" ] && sed -i 's|^default = ""$|default = "~/Pictures/Wallpapers"|' "$WH_TOML"
[ -f "$BC_TOML" ] && sed -i 's/^default = false$/default = true/' "$BC_TOML"

if command -v noctalia >/dev/null 2>&1 && pgrep -x noctalia >/dev/null 2>&1; then
  noctalia msg templates-apply || true
  noctalia msg config-reload || true
fi

echo "==> Done! Reboot once so logind powerbutton.conf and input group take effect."
