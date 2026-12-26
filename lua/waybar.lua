local style_script = "~/.config/waybar/scripts/style.sh"

-- which part of the bar is where, from left to right
local parts = { "workspaces", "media", "stats" }

local M = {}

function M.part_at(x, y)
    for _, bar in ipairs(hl.get_layers({ namespace = "main" })) do
        local dx, dy = x - bar.x, y - bar.y
        if dx >= 0 and dx < bar.w and dy >= 0 and dy < bar.h then
            return parts[math.floor(dx / bar.w * #parts) + 1]
        end
    end
end

function M.next_style()
    local cursor = hl.get_cursor_pos()
    local part = cursor and M.part_at(cursor.x, cursor.y)
    if part then
        hl.exec_cmd(style_script .. " " .. part .. " next")
    end
end

return M
