--!nonstrict
-- Quick-options panel for Screen Recorder.

local videoSource = noctalia.getConfig("video_source") or "portal"
local initialAudio = noctalia.getConfig("audio_source") or "default_output"
local micOn = (initialAudio == "default_input" or initialAudio == "both")
local sysAudioOn = (initialAudio == "default_output" or initialAudio == "both")
local fps = tonumber(noctalia.getConfig("frame_rate")) or 60
local quality = noctalia.getConfig("video_quality") or "very_high"

local state = "idle"
local available = true

local function computeAudioSource()
    if micOn and sysAudioOn then
        return "both"
    elseif micOn then
        return "default_input"
    elseif sysAudioOn then
        return "default_output"
    else
        return "none"
    end
end

local render

local function optBtn(label, active, onClick)
    return ui.button({
        text = label,
        variant = active and "primary" or "outline",
        flexGrow = 1,
        onClick = onClick,
    })
end

render = function()
    local isRecording = (state == "recording" or state == "pending")
    local isReplaying = (state == "replaying" or state == "replay_pending")

    local actionBtn
    if isRecording then
        actionBtn = ui.button({
            text = "Stop Recording",
            glyph = "player-stop",
            variant = "primary",
            onClick = function()
                noctalia.state.set("command", { action = "stop", focusedOutputName = noctalia.focusedOutputName() })
                panel.close()
            end,
        })
    elseif isReplaying then
        actionBtn = ui.button({
            text = "Stop Replay",
            glyph = "player-stop",
            variant = "outline",
            onClick = function()
                noctalia.state.set("command", { action = "replay-stop", focusedOutputName = noctalia.focusedOutputName() })
                panel.close()
            end,
        })
    else
        actionBtn = ui.button({
            text = "Start Recording",
            glyph = "video",
            variant = "primary",
            enabled = available,
            onClick = function()
                noctalia.state.set("command", {
                    action = "start",
                    focusedOutputName = noctalia.focusedOutputName(),
                    overrides = {
                        video_source = videoSource,
                        audio_source = computeAudioSource(),
                        frame_rate = fps,
                        video_bitrate_mode = "vbr",
                        video_quality = quality,
                    },
                })
                panel.close()
            end,
        })
    end

    panel.render(ui.column({ flexGrow = 1, gap = 8, padding = 12 }, {
        ui.row({ align = "center", gap = 8 }, {
            ui.glyph({ name = "video", size = 20, color = "primary" }),
            ui.label({ text = "Screen Recorder", fontSize = 16, fontWeight = "bold", flexGrow = 1 }),
            ui.button({ glyph = "close", variant = "ghost", onClick = function() panel.close() end }),
        }),

        ui.label({ text = "Capture Area", fontSize = 12, color = "on_surface_variant" }),
        ui.row({ gap = 6 }, {
            optBtn("Region", videoSource == "region", function() videoSource = "region"; render() end),
            optBtn("Window", videoSource == "portal", function() videoSource = "portal"; render() end),
            optBtn("Fullscreen", videoSource == "focused", function() videoSource = "focused"; render() end),
        }),

        ui.label({ text = "Audio", fontSize = 12, color = "on_surface_variant" }),
        ui.row({ gap = 6 }, {
            optBtn(micOn and "Mic: On" or "Mic: Off", micOn, function() micOn = not micOn; render() end),
            optBtn(sysAudioOn and "System: On" or "System: Off", sysAudioOn, function() sysAudioOn = not sysAudioOn; render() end),
        }),

        ui.label({ text = "Frame Rate (FPS)", fontSize = 12, color = "on_surface_variant" }),
        ui.row({ gap = 6 }, {
            optBtn("30", fps == 30, function() fps = 30; render() end),
            optBtn("60", fps == 60, function() fps = 60; render() end),
            optBtn("120", fps == 120, function() fps = 120; render() end),
        }),

        ui.label({ text = "Quality", fontSize = 12, color = "on_surface_variant" }),
        ui.row({ gap = 6 }, {
            optBtn("Med", quality == "medium", function() quality = "medium"; render() end),
            optBtn("High", quality == "high", function() quality = "high"; render() end),
            optBtn("Very High", quality == "very_high", function() quality = "very_high"; render() end),
            optBtn("Ultra", quality == "ultra", function() quality = "ultra"; render() end),
        }),

        ui.separator({}),
        actionBtn,
    }))
end

local function syncStatus(s)
    if type(s) == "table" then
        state = s.state or "idle"
        available = if s.available ~= nil then s.available else true
    end
    render()
end

syncStatus(noctalia.state.get("status"))
noctalia.state.watch("status", syncStatus)
