local min_zoom = 1
local max_zoom = 10
local toggle_zoom = 2.5

-- 25% per step
local step = 1.25

local M = {}

local function set(z)
    z = math.max(min_zoom, math.min(max_zoom, z))
    if z < 1.05 then z = min_zoom end
    hl.config({ cursor = { zoom_factor = z } })
end

local function current()
    return hl.get_config("cursor.zoom_factor")
end

function M.toggle()
    set(current() ~= min_zoom and min_zoom or toggle_zoom)
end

function M.zoom_in()
    set(current() * step)
end

function M.zoom_out()
    set(current() / step)
end

return M
