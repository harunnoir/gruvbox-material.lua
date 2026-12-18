local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c, o)
  local none = c.none
  local g = {}
  local italic = o.enable_italic and "italic" or nil
  local bold = o.enable_bold and "bold" or nil

  -- Legacy syntax groups -------------------------------------------------------
  g.Boolean = hl(c.purple, none)
  g.Number = hl(c.purple, none)
  g.Float = hl(c.purple, none)

  g.PreProc = hl(c.purple, none, italic)
  g.PreCondit = hl(c.purple, none, italic)
  g.Include = hl(c.purple, none, italic)
  g.Define = hl(c.purple, none, italic)
  g.Conditional = hl(c.red, none, italic)
  g.Repeat = hl(c.red, none, italic)
  g.Keyword = hl(c.red, none, italic)
  g.Typedef = hl(c.red, none, italic)
  g.Exception = hl(c.red, none, italic)
  g.Statement = hl(c.red, none, italic)

  g.Error = hl(c.red, none)
  g.StorageClass = hl(c.orange, none)
  g.Tag = hl(c.orange, none)
  g.Label = hl(c.orange, none)
  g.Structure = hl(c.orange, none)
  g.Operator = hl(c.orange, none)
  g.Title = hl(c.orange, none, "bold")
  g.Special = hl(c.yellow, none)
  g.SpecialChar = hl(c.yellow, none)
  g.Type = hl(c.yellow, none)
  g.Function = hl(c.green, none, bold)
  g.String = hl(c.green, none)
  g.Character = hl(c.green, none)
  g.Constant = hl(c.aqua, none)
  g.Macro = hl(c.aqua, none)
  g.Identifier = hl(c.blue, none)
  g.Todo = hl(c.bg0, c.blue, "bold")

  local comment_style = (not o.disable_italic_comment) and "italic" or nil
  g.Comment = hl(c.grey1, none, comment_style)
  g.SpecialComment = hl(c.grey1, none, comment_style)

  g.Delimiter = hl(c.fg0, none)
  g.Ignore = hl(c.grey1, none)
  g.Underlined = hl(none, none, "underline")

  -- Predefined color groups (public names, used by plugin links and users) -----
  g.Fg = hl(c.fg0, none)
  g.Grey = hl(c.grey1, none)

  local colors = { "red", "orange", "yellow", "green", "aqua", "blue", "purple" }
  for _, name in ipairs(colors) do
    local Name = name:sub(1, 1):upper() .. name:sub(2)
    local fg = c[name]
    g[Name] = hl(fg, none)
    g[Name .. "Italic"] = hl(fg, none, italic)
    g[Name .. "Bold"] = hl(fg, none, bold)
    if o.transparent or o.sign_column_background == "none" then
      g[Name .. "Sign"] = hl(fg, none)
    else
      g[Name .. "Sign"] = hl(fg, c.bg2)
    end
  end

  g.Added = { link = "Green" }
  g.Removed = { link = "Red" }
  g.Changed = { link = "Blue" }

  -- Diagnostic text / line / virtual text / float variants ---------------------
  local levels = {
    { "Error", c.red, c.bg_visual_red },
    { "Warning", c.yellow, c.bg_visual_yellow },
    { "Info", c.blue, c.bg_visual_blue },
    { "Hint", c.purple, c.bg_visual_purple },
  }
  for _, level in ipairs(levels) do
    local name, fg, bg = level[1], level[2], level[3]
    g[name .. "Text"] = hl(none, o.diagnostic_text_highlight and bg or none, "undercurl", fg)
    if o.diagnostic_line_highlight then
      g[name .. "Line"] = hl(none, bg)
    end
    g[name .. "Float"] = hl(fg, none)
  end
  g.OkFloat = hl(c.green, none)

  local vt = o.diagnostic_virtual_text
  local vt_links = { Warning = "Yellow", Error = "Red", Info = "Blue", Hint = "Purple", Ok = "Green" }
  local vt_bg = {
    Warning = c.bg_visual_yellow,
    Error = c.bg_visual_red,
    Info = c.bg_visual_blue,
    Hint = c.bg_visual_purple,
    Ok = c.bg_visual_green,
  }
  local vt_fg = { Warning = c.yellow, Error = c.red, Info = c.blue, Hint = c.purple, Ok = c.green }
  for name, link in pairs(vt_links) do
    if vt == "grey" then
      g["VirtualText" .. name] = { link = "Grey" }
    elseif vt == "colored" then
      g["VirtualText" .. name] = { link = link }
    else
      g["VirtualText" .. name] = hl(vt_fg[name], vt_bg[name])
    end
  end

  -- Current word and inlay hints -----------------------------------------------
  if vim.wo.diff then
    g.CurrentWord = hl(c.bg0, c.bg_green)
  elseif o.current_word == "grey background" then
    g.CurrentWord = hl(none, c.bg_current_word)
  elseif o.current_word == "high contrast background" then
    g.CurrentWord = hl(none, c.bg4)
  else
    g.CurrentWord = hl(none, none, o.current_word)
  end

  if o.inlay_hints_background == "none" then
    g.InlayHints = { link = "LineNr" }
  elseif vim.o.background == "dark" then
    g.InlayHints = hl(c.grey0, c.bg_dim)
  else
    g.InlayHints = hl(c.grey1, c.bg_dim)
  end

  return g
end

return M
