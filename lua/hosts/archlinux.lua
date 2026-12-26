local mainMod = "SUPER"

local main = "desc:ViewSonic Corporation VX2758A-QHD"
local second = "desc:Samsung Electric Company S22R35x"

require("lua.gamerules")
hl.on("hyprland.start", function()
    hl.exec_cmd("hypridle")
    hl.exec_cmd("gsr-ui launch-daemon")
    hl.exec_cmd("easyeffects --hide-window --service-mode")
end)

hl.config({
    cursor = { default_monitor = main },
    input = {
        accel_profile = "flat",
        sensitivity = -0.7,
    },
})

hl.monitor({
    output = main,
    disabled = false,
    mode = "2560x1440@240Hz",
    position = "0x0",
    scale = 1,
    vrr = 2,

    cm = "edid",
    bitdepth = 10,
    max_luminance = 400,
    max_avg_luminance = 400,
    min_luminance = 0.1,
    sdr_max_luminance = 250,
})

hl.monitor({
    output = second,
    disabled = false,
    mode = "1920x1080@75Hz",
    position = "-1920x180",
    scale = 1,
})

-- split monitor workspaces
local smw = require("plugins.split-monitor-workspaces")
smw.setup({
    workspace_count = 10,
    monitor_priority = { main, second },
    keep_focused = true,
    enable_notifications = false,
    enable_persistent_workspaces = false,
    link_monitors = false,
    max_workspaces = {
        [main] = 10,
        [second] = 6,
    }
})

hl.on("monitor.added", function(monitor)
    if "desc:" .. (monitor.description or ""):sub(1, #main - 5) ~= main then
        hl.dispatch(hl.dsp.focus({ monitor = main }))
    end
end)

for i = 1, smw.get_amount_of_workspaces() do
    local n = tostring(i)
    if n == "10" then
        n = "0"
    end
    hl.bind(mainMod .. " + " .. n, smw.workspace(n))
    hl.bind(mainMod .. " + SHIFT + " .. n, smw.move_to_workspace_silent(n))
end
