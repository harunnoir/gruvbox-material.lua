local options = require("gruvbox_material.config").get()
local c = require("gruvbox_material.palette").get(options, options.palette)

local sl1, sl2 = c.bg_statusline1, c.bg_statusline2
local sl3 = c.bg_statusline3
if options.transparent_background == 2 then
  sl1, sl2 = c.none, c.none
end

local function section(fg, bg)
  return { fg = fg, bg = bg }
end

local function mode(a_bg, b, cc)
  return {
    a = { fg = c.bg0, bg = a_bg, gui = "bold" },
    b = vim.deepcopy(b),
    c = vim.deepcopy(cc),
  }
end

local style = options.statusline_style
local theme

if style == "default" then
  local b, cc = section(c.fg1, sl3), section(c.fg1, sl1)
  theme = {
    normal = mode(c.grey2, b, cc),
    insert = mode(c.bg_green, b, cc),
    visual = mode(c.bg_red, b, cc),
    replace = mode(c.bg_yellow, b, cc),
    command = mode(c.blue, b, cc),
    terminal = mode(c.purple, b, cc),
    inactive = { a = section(c.grey2, sl1), b = section(c.grey2, sl1), c = section(c.grey2, sl1) },
  }
elseif style == "mix" then
  local b, cc = section(c.fg1, sl3), section(c.fg1, sl2)
  theme = {
    normal = mode(c.grey2, section(c.grey2, sl3), section(c.grey2, sl2)),
    insert = mode(c.bg_green, b, cc),
    visual = mode(c.bg_red, b, cc),
    replace = mode(c.bg_yellow, b, cc),
    command = mode(c.blue, b, cc),
    terminal = mode(c.purple, b, cc),
    inactive = { a = section(c.grey2, sl2), b = section(c.grey2, sl2), c = section(c.grey2, sl2) },
  }
else
  local b, cc = section(c.fg1, sl3), section(c.fg1, sl3)
  theme = {
    normal = mode(c.grey2, section(c.grey2, sl3), section(c.grey2, sl2)),
    insert = mode(c.blue, b, cc),
    visual = mode(c.orange, b, section(c.bg0, c.grey0)),
    replace = mode(c.aqua, b, cc),
    command = mode(c.green, b, cc),
    terminal = mode(c.purple, b, cc),
    inactive = { a = section(c.grey2, sl2), b = section(c.grey2, sl2), c = section(c.grey2, sl2) },
  }
end

-- Minimal style: one set of mode colors (matches mini.statusline), all drawn
-- from the primary accents with the neutral grey for normal mode.
if options.style == "minimal" then
  local modes = {
    normal = c.grey2,
    insert = c.blue,
    visual = c.orange,
    replace = c.red,
    command = c.yellow,
    terminal = c.aqua,
  }
  for name, color in pairs(modes) do
    theme[name].a.bg = color
  end
end

return theme
