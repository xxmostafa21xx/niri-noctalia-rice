#!/usr/bin/env bash
set -euo pipefail

# Niri + Noctalia Rice Installer
# Repo: https://github.com/xxmostafa21xx/niri-noctalia-rice

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ask() {
  local prompt="$1" default="${2:-y}" reply
  if [[ "$default" == "y" ]]; then
    read -rp "$prompt [Y/n]: " reply
    [[ -z "$reply" || "$reply" =~ ^[Yy]$ ]]
  else
    read -rp "$prompt [y/N]: " reply
    [[ "$reply" =~ ^[Yy]$ ]]
  fi
}

echo "==> Installing core packages (pacman)..."
sudo pacman -S --needed --noconfirm \
  niri kitty fish neovim yazi fastfetch btop micro dolphin qt6ct breeze swaybg \
  papirus-icon-theme bibata-cursor-theme gpu-screen-recorder slurp mpv socat \
  matugen imagemagick evtest xdg-desktop-portal-gnome python-pillow playerctl \
  brightnessctl gnome-keyring jq ttf-meslo-nerd ttf-fantasque-nerd sddm \
  qt6-multimedia qt6-svg qt6-5compat qt6-declarative

if command -v paru >/dev/null 2>&1; then
  pacman -Qi noctalia >/dev/null 2>&1 || paru -S --needed --noconfirm noctalia
else
  echo "WARNING: paru not found. AUR packages (noctalia, pokeget, brave-bin, spicetify-cli, spotify, spotify-adblock) will be skipped."
fi

# Optional extras
if ask "Install terminal extras (eza, bat, fzf, zoxide, atuin, lazygit, pokeget)?" y; then
  sudo pacman -S --needed --noconfirm eza bat fzf zoxide atuin lazygit
  command -v paru >/dev/null 2>&1 && paru -S --needed --noconfirm pokeget
fi

if ask "Install Equibop (Discord) & Spotify + Spicetify + adblock theming?" y; then
  sudo pacman -S --needed --noconfirm equibop
  if command -v paru >/dev/null 2>&1; then
    paru -S --needed --noconfirm spicetify-cli spotify spotify-adblock
    sudo chmod a+wr /opt/spotify /opt/spotify/Apps -R 2>/dev/null || true
  fi
fi

if ask "Install Brave browser?" n; then
  command -v paru >/dev/null 2>&1 && paru -S --needed --noconfirm brave-bin
fi

if ask "Install Flatpak + io.github.catpieleaf.Stud?" n; then
  sudo pacman -S --needed --noconfirm flatpak
  flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
  flatpak install -y flathub io.github.catpieleaf.Stud
fi

echo "==> Copying configs..."
mkdir -p ~/.config ~/.local/bin ~/.local/state/noctalia ~/.icons ~/Pictures/Wallpapers ~/Videos
for dir in niri noctalia kitty fish nvim yazi fastfetch btop qt6ct gtk-3.0 gtk-4.0 environment.d pipewire; do
  cp -r "$REPO_DIR/.config/$dir" ~/.config/
done
cp -r "$REPO_DIR/.icons/default" ~/.icons/
cp "$REPO_DIR/.config/dolphinrc" ~/.config/
cp "$REPO_DIR/.local/bin/niri-overview-backdrop.sh" ~/.local/bin/
cp "$REPO_DIR/.local/bin/rice-apply-patches" ~/.local/bin/
cp "$REPO_DIR/.local/bin/pacreview" ~/.local/bin/
chmod +x ~/.local/bin/niri-overview-backdrop.sh ~/.local/bin/rice-apply-patches ~/.local/bin/pacreview
cp "$REPO_DIR/.config/noctalia-state/settings.toml" ~/.local/state/noctalia/settings.toml

sed -i "s|/home/mustafa|$HOME|g" \
  ~/.local/state/noctalia/settings.toml ~/.config/btop/btop.conf ~/.config/niri/config.kdl

echo "==> Configuring power button (logind) & input group (Bongo Cat)..."
sudo mkdir -p /etc/systemd/logind.conf.d
sudo cp "$REPO_DIR/etc/systemd/logind.conf.d/powerbutton.conf" /etc/systemd/logind.conf.d/
sudo usermod -aG input "$USER"

echo "==> Applying Noctalia plugin patches..."
SR_DIR="$HOME/.local/state/noctalia/plugins/materialized/official/screen_recorder"
SM_DIR="$HOME/.local/state/noctalia/plugins/materialized/community/system-monitor"
CC_DIR="$HOME/.local/state/noctalia/plugins/materialized/community/clearclock"
NWP_DIR="$HOME/.local/state/noctalia/plugins/materialized/community/niri-workspace-preview"
MI_DIR="$HOME/.local/state/noctalia/plugins/materialized/community/media-island"
WD_TOML="$HOME/.local/state/noctalia/plugins/materialized/official/wallpaper_depth/plugin.toml"
WH_TOML="$HOME/.local/state/noctalia/plugins/materialized/official/wallhaven/plugin.toml"
BC_TOML="$HOME/.local/state/noctalia/plugins/materialized/official/bongocat/plugin.toml"

[ -d "$SR_DIR" ] && cp "$REPO_DIR/plugin-patches/screen_recorder/"* "$SR_DIR/"
[ -d "$SM_DIR" ] && cp "$REPO_DIR/plugin-patches/system-monitor/widget.luau" "$SM_DIR/"
[ -d "$CC_DIR" ] && cp "$REPO_DIR/plugin-patches/clearclock/desktop.luau" "$CC_DIR/"
[ -d "$NWP_DIR" ] && cp "$REPO_DIR/plugin-patches/niri-workspace-preview/widget.luau" "$NWP_DIR/"
[ -d "$MI_DIR" ] && cp "$REPO_DIR/plugin-patches/media-island/"* "$MI_DIR/"
[ -f "$WD_TOML" ] && sed -i 's/^default = 8$/default = 1/' "$WD_TOML"
[ -f "$WH_TOML" ] && sed -i 's|^default = ""$|default = "~/Pictures/Wallpapers"|' "$WH_TOML"
[ -f "$BC_TOML" ] && sed -i 's/^default = false$/default = true/' "$BC_TOML"

if command -v noctalia >/dev/null 2>&1 && pgrep -x noctalia >/dev/null 2>&1; then
  noctalia msg templates-apply || true
  noctalia msg config-reload || true
fi

cat <<'EOF'

==> Done! Reboot once so logind, XCURSOR_THEME, and input group take effect.

Useful Upstream Repos (docs & troubleshooting):
  - Niri:              https://github.com/YaLTeR/niri
  - Noctalia:          https://github.com/noctalia-dev/noctalia
  - Official Plugins:  https://github.com/noctalia-dev/official-plugins
  - Community Plugins: https://github.com/noctalia-dev/community-plugins
  - LazyVim:           https://github.com/LazyVim/LazyVim
  - Equibop:           https://github.com/Equicord/Equibop
  - Spicetify:         https://github.com/spicetify/cli
  - Qylock (SDDM):     https://github.com/Darkkal44/qylock
  - Grub of Tsushima:  https://github.com/ivanimmanuel-dev/grub-of-tsushima
EOF
