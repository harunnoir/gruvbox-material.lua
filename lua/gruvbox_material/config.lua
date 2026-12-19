local M = {}

-- Every option falls back to the matching `vim.g.gruvbox_material_*` variable,
-- so an existing gruvbox-material configuration keeps working unchanged.
local function g(name, default)
  local value = vim.g["gruvbox_material_" .. name]
  if value == nil then
    return default
  end
  return value
end

local booleans = {
  "dim_inactive_windows",
  "disable_italic_comment",
  "enable_bold",
  "enable_italic",
  "show_eob",
  "diagnostic_text_highlight",
  "diagnostic_line_highlight",
  "disable_terminal_colors",
}

function M.defaults()
  local transparent = g("transparent_background", 0)
  return {
    style = g("style", "minimal"), -- "minimal" | "vscode" | "original" (1:1 with gruvbox-material)
    background = g("background", "medium"), -- "hard" | "medium" | "soft"
    foreground = g("foreground", g("palette", "material")), -- "material" | "mix" | "original"
    transparent_background = transparent, -- 0 | 1 | 2
    dim_inactive_windows = g("dim_inactive_windows", 0),
    disable_italic_comment = g("disable_italic_comment", 0),
    enable_bold = g("enable_bold", 0),
    enable_italic = g("enable_italic", 0),
    cursor = g("cursor", ""), -- "" | "auto" | a palette color name
    visual = g("visual", "grey background"),
    menu_selection_background = g("menu_selection_background", "grey"),
    sign_column_background = g("sign_column_background", "none"), -- "none" | "grey" | "linenr"
    spell_foreground = g("spell_foreground", "none"),
    ui_contrast = g("ui_contrast", "low"), -- "low" | "high"
    show_eob = g("show_eob", 1),
    float_style = g("float_style", "bright"), -- "bright" | "dim" | "blend"
    current_word = g("current_word", nil), -- resolved below
    inlay_hints_background = g("inlay_hints_background", "none"),
    statusline_style = g("statusline_style", "default"), -- "default" | "mix" | "original"
    diagnostic_text_highlight = g("diagnostic_text_highlight", 0),
    diagnostic_line_highlight = g("diagnostic_line_highlight", 0),
    diagnostic_virtual_text = g("diagnostic_virtual_text", "grey"), -- "grey" | "colored" | "highlighted"
    disable_terminal_colors = g("disable_terminal_colors", 0),
    terminal_colors = true,
    palette = g("colors_override", {}), -- replaces any palette role by name
    highlights = {}, -- table or function(colors); always applied last
  }
end

local user = {}

function M.setup(options)
  user = options or {}
end

local function truthy(value)
  return value == true or (type(value) == "number" and value ~= 0)
end

-- Resolved options. Computed on demand so `vim.g` changes and `setup()` calls
-- both take effect on the next `:colorscheme gruvbox-material`.
function M.get()
  local options = vim.tbl_deep_extend("force", M.defaults(), user)

  for _, name in ipairs(booleans) do
    options[name] = truthy(options[name])
  end

  if options.transparent_background == true then
    options.transparent_background = 1
  elseif options.transparent_background == false then
    options.transparent_background = 0
  end

  options.transparent = options.transparent_background ~= 0
  options.terminal_colors = options.terminal_colors and not options.disable_terminal_colors

  if options.current_word == nil then
    options.current_word = options.transparent and "bold" or "grey background"
  end

  return options
end

return M
