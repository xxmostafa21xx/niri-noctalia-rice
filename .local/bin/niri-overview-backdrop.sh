#!/usr/bin/env bash
set -euo pipefail

CACHE_IMG="$HOME/.cache/niri-overview-blur.jpg"
LAST_WP=""
SWAYBG_PID=""

cleanup() {
  [[ -n "${SWAYBG_PID}" ]] && kill "${SWAYBG_PID}" 2>/dev/null || true
}
trap cleanup EXIT

get_wallpaper() {
  local wp
  wp=$(noctalia msg config-get wallpaper.monitors.eDP-1.path 2>/dev/null | tr -d "'\" " || true)
  if [[ -z "$wp" || ! -f "$wp" ]]; then
    wp=$(noctalia msg config-get wallpaper.default.path 2>/dev/null | tr -d "'\" " || true)
  fi
  echo "$wp"
}

update_backdrop() {
  local wp="$1"
  [[ -z "$wp" || ! -f "$wp" ]] && return 0
  if [[ "$wp" != "$LAST_WP" || ! -f "$CACHE_IMG" ]]; then
    magick "$wp" -scale 25% -blur 0x10 -resize 1366x768^ -gravity center -extent 1366x768 -modulate 72,120,100 "$CACHE_IMG" 2>/dev/null || return 0
    LAST_WP="$wp"
    if command -v swaybg >/dev/null 2>&1; then
      [[ -n "${SWAYBG_PID}" ]] && kill "${SWAYBG_PID}" 2>/dev/null || true
      swaybg -i "$CACHE_IMG" -m fill >/dev/null 2>&1 &
      SWAYBG_PID=$!
    fi
  fi
}

while true; do
  WP=$(get_wallpaper)
  update_backdrop "$WP"
  sleep 5
done
