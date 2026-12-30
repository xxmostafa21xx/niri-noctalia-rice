--!nonstrict
-- GPU Screen Recorder - right-click options popup panel.
-- Reads/writes runtime recording options via noctalia.state "options"
-- and drives recorder_service.luau through the "command" channel.

local PANEL_ID = "noctalia/screen_recorder:options"

local RECORDING_STATES = { "recording", "pending" }
local REPLAY_STATES = { "replaying", "replay_pending" }

local isOpen = false
local statusState = "idle"
local available = false

local options = {
    source = "portal",
    micAudio = false,
    systemAudio = true,
    quality = "high",
    fps = 60,
}

local function normalizeOptions(raw)
    if type(raw) ~= "table" then
        return options
    end
    local nextOpts = {
        source = options.source,
        micAudio = options.micAudio,
        systemAudio = options.systemAudio,
        quality = options.quality,
        fps = options.fps,
    }
    if raw.source == "region" or raw.source == "portal" or raw.source == "focused" then
        nextOpts.source = raw.source
    end
    if type(raw.micAudio) == "boolean" then
        nextOpts.micAudio = raw.micAudio
    end
    if type(raw.systemAudio) == "boolean" then
        nextOpts.systemAudio = raw.systemAudio
    end
    if raw.quality == "high" or raw.quality == "balanced" or raw.quality == "small" then
        nextOpts.quality = raw.quality
    end
    local fps = tonumber(raw.fps)
    if fps == 30 or fps == 60 then
        nextOpts.fps = fps
    end
    return nextOpts
end

local render

local function setOption(patch)
    local nextOpts = {
        source = options.source,
        micAudio = options.micAudio,
        systemAudio = options.systemAudio,
        quality = options.quality,
        fps = options.fps,
    }
    for k, v in pairs(patch) do
        nextOpts[k] = v
    end
    options = nextOpts
    noctalia.state.set("options", nextOpts)
    render()
end

local function send(action)
    noctalia.state.set("command", {
        action = action,
        focusedOutputName = noctalia.focusedOutputName(),
        source = options.source,
    })
end

local function choiceButton(key, label, active, onClick)
    return ui.button({
        key = key,
        text = label,
        variant = active and "primary" or "ghost",
        flexGrow = 1,
        onClick = onClick,
    })
end

local function toggleRow(key, glyph, label, checked, onChange)
    return ui.row({
        key = key,
        gap = 8,
        align = "center",
    }, {
        ui.glyph({ name = glyph, size = 16, color = checked and "primary" or "on_surface_variant" }),
        ui.label({ text = label, fontSize = 12, color = "on_surface", flexGrow = 1 }),
        ui.toggle({
            key = key .. "-toggle",
            checked = checked,
            onChange = onChange,
        }),
    })
end

render = function()
    if not isOpen then
        return
    end

    local isRecording = table.find(RECORDING_STATES, statusState) ~= nil
    local isReplaying = table.find(REPLAY_STATES, statusState) ~= nil

    local statusLabel = "Idle"
    local statusColor = "on_surface_variant"
    if not available then
        statusLabel = "Unavailable"
        statusColor = "on_surface_variant"
    elseif statusState == "recording" then
        statusLabel = "Recording"
        statusColor = "error"
    elseif statusState == "pending" then
        statusLabel = "Starting..."
        statusColor = "primary"
    elseif isReplaying then
        statusLabel = "Replay"
        statusColor = "secondary"
    end

    local header = ui.row({ gap = 8, align = "center" }, {
        ui.glyph({
            name = isRecording and "video" or "video",
            size = 18,
            color = isRecording and "error" or "primary",
        }),
        ui.column({ flexGrow = 1, gap = 1 }, {
            ui.label({ text = "Screen Recorder", fontSize = 14, fontWeight = "bold", color = "on_surface" }),
            ui.label({ text = statusLabel, fontSize = 11, color = statusColor }),
        }),
        ui.button({
            key = "options-close",
            glyph = "close",
            variant = "ghost",
            tooltip = "Close",
            onClick = "onClosePanel",
        }),
    })

    local sourceSection = ui.column({ gap = 4, align = "stretch" }, {
        ui.label({ text = "Source", fontSize = 11, fontWeight = "bold", color = "on_surface_variant" }),
        ui.row({ gap = 4, align = "center" }, {
            choiceButton("src-region", "Region", options.source == "region", function()
                setOption({ source = "region" })
            end),
            choiceButton("src-portal", "Window", options.source == "portal", function()
                setOption({ source = "portal" })
            end),
            choiceButton("src-focused", "Fullscreen", options.source == "focused", function()
                setOption({ source = "focused" })
            end),
        }),
    })

    local audioSection = ui.column({ gap = 6, align = "stretch" }, {
        ui.label({ text = "Audio", fontSize = 11, fontWeight = "bold", color = "on_surface_variant" }),
        toggleRow("audio-system", "volume", "System audio", options.systemAudio, function(val)
            setOption({ systemAudio = if type(val) == "boolean" then val else not options.systemAudio })
        end),
        toggleRow("audio-mic", "microphone", "Microphone", options.micAudio, function(val)
            setOption({ micAudio = if type(val) == "boolean" then val else not options.micAudio })
        end),
    })

    local qualitySection = ui.column({ gap = 4, align = "stretch" }, {
        ui.label({ text = "Quality", fontSize = 11, fontWeight = "bold", color = "on_surface_variant" }),
        ui.row({ gap = 4, align = "center" }, {
            choiceButton("q-high", "High", options.quality == "high", function()
                setOption({ quality = "high" })
            end),
            choiceButton("q-balanced", "Balanced", options.quality == "balanced", function()
                setOption({ quality = "balanced" })
            end),
            choiceButton("q-small", "Small", options.quality == "small", function()
                setOption({ quality = "small" })
            end),
        }),
    })

    local fpsSection = ui.column({ gap = 4, align = "stretch" }, {
        ui.label({ text = "FPS", fontSize = 11, fontWeight = "bold", color = "on_surface_variant" }),
        ui.row({ gap = 4, align = "center" }, {
            choiceButton("fps-30", "30 FPS", options.fps == 30, function()
                setOption({ fps = 30 })
            end),
            choiceButton("fps-60", "60 FPS", options.fps == 60, function()
                setOption({ fps = 60 })
            end),
        }),
    })

    local actionLabel = if isRecording then "Stop Recording"
        elseif isReplaying then "Stop Replay"
        elseif not available then "Recorder Unavailable"
        else "Start Recording"

    local actionGlyph = if isRecording or isReplaying then "player-stop" else "player-record"

    local actionButton = ui.button({
        key = "record-action",
        text = actionLabel,
        glyph = actionGlyph,
        variant = "primary",
        disabled = not available,
        onClick = function()
            if not available then
                return
            end
            if isRecording then
                send("stop")
            elseif isReplaying then
                send("replay-stop")
            else
                send("start")
                noctalia.togglePanel(PANEL_ID)
            end
        end,
    })

    panel.render(ui.column({
        key = "screen-recorder-options",
        gap = 12,
        padding = 4,
        align = "stretch",
    }, {
        header,
        ui.separator({}),
        sourceSection,
        audioSection,
        qualitySection,
        fpsSection,
        ui.separator({}),
        actionButton,
    }))
end

function onOpen(_context)
    isOpen = true
    local status = noctalia.state.get("status")
    if type(status) == "table" then
        statusState = status.state or "idle"
        available = if status.available then true else false
    end
    options = normalizeOptions(noctalia.state.get("options"))
    render()
end

function onClose()
    isOpen = false
end

noctalia.state.watch("status", function(status)
    if type(status) == "table" then
        statusState = status.state or "idle"
        available = if status.available then true else false
    end
    render()
end)

noctalia.state.watch("options", function(raw)
    options = normalizeOptions(raw)
    render()
end)
