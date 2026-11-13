require("lua.animations")
require("lua.configuration")
require("lua.environment")
require("lua.keybinds")
require("lua.windowrules")
require("lua.layerrules")

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprctl setcursor catppuccin-mocha-red-cursors 24")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("~/.config/rofi/wallpaper-switcher.sh --restore")
    hl.exec_cmd("dunst")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("goclip")
    hl.exec_cmd("fcitx5 -d")
    hl.exec_cmd("udiskie --tray")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

-- host-specific configs are in lua/hosts/<hostname>.lua
local file = io.open("/etc/hostname")
local host = file and file:read("l") or "unknown"
if file then
    file:close()
end

local module = "lua.hosts." .. host
if package.searchpath(module, package.path) then
    require(module)
end
