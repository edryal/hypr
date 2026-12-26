-- Curves
hl.curve("snappy", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.curve("soft", { type = "bezier", points = { { 0.33, 1 }, { 0.68, 1 } } })
hl.curve("glide", { type = "spring", mass = 1, stiffness = 500, damping = 40 })

-- Windows
hl.animation({ leaf = "windows", enabled = true, speed = 2.5, bezier = "snappy", style = "popin 88%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 2.5, bezier = "snappy", style = "popin 88%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5, bezier = "soft", style = "popin 92%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2.5, spring = "glide" })
hl.animation({ leaf = "border", enabled = true, speed = 2, bezier = "soft" })

-- Fades
hl.animation({ leaf = "fade", enabled = true, speed = 2, bezier = "soft" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.5, bezier = "soft" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.2, bezier = "soft" })

-- Layers (waybar, rofi, notifications)
hl.animation({ leaf = "layersIn", enabled = true, speed = 2, bezier = "snappy", style = "popin 94%" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.2, bezier = "soft", style = "popin 96%" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.2, bezier = "soft" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1, bezier = "soft" })

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "snappy", style = "slidefade 15%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 2.5, bezier = "snappy", style = "slidefadevert 15%" })
