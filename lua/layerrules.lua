hl.layer_rule({
    match = { namespace = "waybar" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "hyprpicker" },
    no_anim = true,
})

hl.layer_rule({
    match = { namespace = "notifications" },
    blur = true,
    ignore_alpha = 0.3,
})

hl.layer_rule({
    match = { namespace = "recopy" },
    blur = true,
    ignore_alpha = 0.3,
})

hl.layer_rule({
    match = { namespace = "rofi" },
    blur = true,
    ignore_alpha = 0.3,
})

hl.layer_rule({
    match = { namespace = "wallpaper" },
    no_anim = true,
})
