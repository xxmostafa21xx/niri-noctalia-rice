--!nonstrict
-- Gaming Mode bar widget: runs toggle.sh to disable/restore bar, animations, shadows, blur, video/depth wallpapers, performance mode, caffeine, and DND.

local function setIdleVisual()
    barWidget.setGlyph("device-gamepad-2")
    barWidget.setGlyphColor("on_surface")
    barWidget.setColor("surface_container")
    barWidget.setTooltip("Gaming Mode: OFF (click or Mod+Shift+G to enable)")
end

function onClick()
    local home = noctalia.getenv("HOME") or "/home/mustafa"
    noctalia.execAsync({ home .. "/.config/noctalia/local-plugins/gaming_mode/toggle.sh" }, function() end)
end

setIdleVisual()
