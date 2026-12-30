--!nonstrict
-- Gaming Mode bar widget: runs toggle.sh to disable/restore bar, animations, shadows, blur, video/depth wallpapers, performance mode, caffeine, and DND.
-- On load, reconciles gaming-mode state so a session left active before a reboot cannot
-- leave the bar (and Bongo Cat) disabled after restart. If the state file is missing,
-- force-restore the bar, blur, desktop widgets and re-enable the gaming-disabled plugins
-- (clears any stale persisted disabled state from settings.toml).

local function home()
    return noctalia.getenv("HOME") or "/home/mustafa"
end

local function shellQuote(s)
    return "'" .. tostring(s):gsub("'", "'\\''") .. "'"
end

local function msg(...)
    local args = { ... }
    for i = 1, #args do
        args[i] = shellQuote(args[i])
    end
    noctalia.runAsync("noctalia msg " .. table.concat(args, " "), function() end)
end

local stateFile = home() .. "/.local/state/noctalia/gaming_mode.active"
local gamingActive = noctalia.fileExists(stateFile)

if not gamingActive then
    -- Gaming mode should be OFF: correct any stale persisted state from a previous
    -- gaming-mode session so the bar and Bongo Cat load after a restart.
    msg("config-set", "bar.default.enabled", "true")
    msg("bar-show", "default")
    msg("config-set", "bar.default.compositor_blur", "true")
    msg("config-set", "desktop_widgets.enabled", "true")
    msg("plugins", "enable", "noctalia/bongocat")
    msg("plugins", "enable", "noctalia/mpvpaper")
    msg("plugins", "enable", "noctalia/wallpaper_depth")
    msg("plugins", "enable", "noctalia/lyrics")
    msg("plugins", "enable", "h465855hgg/cursor-effects")
    msg("power-set", "balanced")
    msg("caffeine-disable")
    msg("notification-dnd-set", "false")
else
    -- Gaming mode should be ON: hide the bar at runtime (runtime-only, does not
    -- persist to settings.toml, so a reboot always reloads the bar and this
    -- widget can re-apply the hide on the next load).
    msg("bar-hide", "default")
    msg("config-set", "bar.default.compositor_blur", "false")
    msg("config-set", "desktop_widgets.enabled", "false")
    msg("plugins", "disable", "noctalia/bongocat")
    msg("plugins", "disable", "noctalia/mpvpaper")
    msg("plugins", "disable", "noctalia/wallpaper_depth")
    msg("plugins", "disable", "noctalia/lyrics")
    msg("plugins", "disable", "h465855hgg/cursor-effects")
    msg("power-set", "performance")
    msg("caffeine-enable")
    msg("notification-dnd-set", "true")
end

local function setIdleVisual()
    if gamingActive then
        barWidget.setTooltip("Gaming Mode: ON (click or Mod+Shift+G to disable)")
    else
        barWidget.setTooltip("Gaming Mode: OFF (click or Mod+Shift+G to enable)")
    end
    barWidget.setGlyph("device-gamepad-2")
    barWidget.setGlyphColor("on_surface")
    barWidget.setColor("surface_container")
end

function onClick()
    noctalia.runAsync(home() .. "/.config/noctalia/local-plugins/gaming_mode/toggle.sh", function() end)
end

setIdleVisual()
