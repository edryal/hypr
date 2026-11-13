local mainMod = "ALT"

hl.on("hyprland.start", function()
    hl.exec_cmd("hypridle -c ~/.config/hypr/hypridle-thinkpad.conf")
end)

hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "0x0",
    scale = 1,
})

-- external monitor (uni/projector)
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

for i = 1, 10 do
    local n = tostring(i % 10)
    hl.bind(mainMod .. " + " .. n, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. n, hl.dsp.window.move({ workspace = i, follow = false }))
end

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "down", action = "close" })
hl.gesture({ fingers = 4, direction = "vertical", action = "float" })

hl.config({
    decoration = {
        blur = { enabled = false },
        shadow = { enabled = false },
    },
    input = {
        sensitivity = 0.1,
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            tap_to_click = true,
            clickfinger_behavior = true,
            scroll_factor = 0.5,
        },
    },
})
