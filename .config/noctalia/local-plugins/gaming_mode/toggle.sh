#!/usr/bin/env bash
set -u

STATE_FILE="$HOME/.local/state/noctalia/gaming_mode.active"
GM_KDL="$HOME/.config/niri/gaming-mode.kdl"

if [[ -f "$STATE_FILE" ]]; then
    # Turn OFF Gaming Mode
    rm -f "$STATE_FILE"
    cat > "$GM_KDL" <<'EOF'
// Gaming Mode: OFF (managed by Noctalia gaming_mode plugin)
EOF
    niri msg action load-config-file >/dev/null 2>&1 || true

    noctalia msg config-set bar.default.enabled true >/dev/null 2>&1 || true
    noctalia msg config-set bar.default.compositor_blur true >/dev/null 2>&1 || true
    noctalia msg config-set desktop_widgets.enabled true >/dev/null 2>&1 || true
    noctalia msg plugins enable noctalia/mpvpaper >/dev/null 2>&1 || true
    noctalia msg plugins enable noctalia/wallpaper_depth >/dev/null 2>&1 || true
    noctalia msg plugins enable noctalia/lyrics >/dev/null 2>&1 || true
    noctalia msg plugins enable h465855hgg/cursor-effects >/dev/null 2>&1 || true
    noctalia msg plugins enable noctalia/bongocat >/dev/null 2>&1 || true
    noctalia msg power-set balanced >/dev/null 2>&1 || true
    noctalia msg caffeine-disable >/dev/null 2>&1 || true
    noctalia msg notification-dnd-set false >/dev/null 2>&1 || true
    noctalia msg config-reload >/dev/null 2>&1 || true

    command -v notify-send >/dev/null 2>&1 && notify-send -t 2500 "Gaming Mode: OFF" "Bar, animations, depth widgets & balanced power restored." || true
else
    # Turn ON Gaming Mode
    mkdir -p "$(dirname "$STATE_FILE")"
    touch "$STATE_FILE"
    command -v notify-send >/dev/null 2>&1 && notify-send -t 2500 "Gaming Mode: ON" "Press Mod+Shift+G to exit Gaming Mode." || true

    cat > "$GM_KDL" <<'EOF'
// Gaming Mode: ON (managed by Noctalia gaming_mode plugin)
animations {
    off
}
layout {
    shadow {
        off
    }
}
EOF
    niri msg action load-config-file >/dev/null 2>&1 || true

    noctalia msg plugins disable noctalia/mpvpaper >/dev/null 2>&1 || true
    pkill -x mpvpaper 2>/dev/null || true
    noctalia msg plugins disable noctalia/wallpaper_depth >/dev/null 2>&1 || true
    noctalia msg plugins disable noctalia/lyrics >/dev/null 2>&1 || true
    noctalia msg plugins disable h465855hgg/cursor-effects >/dev/null 2>&1 || true
    noctalia msg plugins disable noctalia/bongocat >/dev/null 2>&1 || true
    noctalia msg config-set desktop_widgets.enabled false >/dev/null 2>&1 || true
    noctalia msg config-set bar.default.compositor_blur false >/dev/null 2>&1 || true
    noctalia msg config-set bar.default.enabled false >/dev/null 2>&1 || true
    noctalia msg power-set performance >/dev/null 2>&1 || true
    noctalia msg caffeine-enable >/dev/null 2>&1 || true
    noctalia msg notification-dnd-set true >/dev/null 2>&1 || true
    noctalia msg config-reload >/dev/null 2>&1 || true
fi
