local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c, o)
  local none = c.none
  local transparent = o.transparent
  local low = o.ui_contrast == "low"
  local diff = vim.wo.diff
  local g = {}

  -- Windows ------------------------------------------------------------------
  local eob = o.show_eob and c.bg5 or c.bg0
  if transparent then
    g.Normal = hl(c.fg0, none)
    g.NormalNC = hl(c.fg0, none)
    g.Terminal = hl(c.fg0, none)
    g.EndOfBuffer = hl(eob, none)
    g.FoldColumn = hl(low and c.bg5 or c.grey0, none)
    g.Folded = hl(c.grey1, none)
    g.SignColumn = hl(c.fg0, none)
    g.ToolbarLine = hl(c.fg0, none)
  else
    g.Normal = hl(c.fg0, c.bg0)
    g.NormalNC = hl(c.fg0, o.dim_inactive_windows and c.bg_dim or c.bg0)
    g.Terminal = hl(c.fg0, c.bg0)
    g.EndOfBuffer = hl(eob, none)
    g.Folded = hl(c.grey1, c.bg2)
    g.ToolbarLine = hl(c.fg1, c.bg3)
    if o.sign_column_background == "grey" or o.sign_column_background == "linenr" then
      g.SignColumn = hl(c.fg0, c.bg2)
      g.FoldColumn = hl(c.grey1, c.bg2)
    else
      g.SignColumn = hl(c.fg0, none)
      g.FoldColumn = hl(low and c.bg5 or c.grey0, none)
    end
  end

  -- Search -------------------------------------------------------------------
  g.IncSearch = hl(c.bg0, c.bg_red)
  g.Search = hl(c.bg0, c.bg_green)
  g.CurSearch = { link = "IncSearch" }
  g.Substitute = hl(c.bg0, c.yellow)

  g.ColorColumn = hl(none, c.bg2)
  g.Conceal = hl(low and c.bg5 or c.grey0, none)

  -- Cursor -------------------------------------------------------------------
  if o.cursor == "auto" then
    g.Cursor = hl(none, none, "reverse")
  elseif o.cursor ~= "" and c[o.cursor] then
    g.Cursor = hl(c.bg0, c[o.cursor])
  end
  g.vCursor = { link = "Cursor" }
  g.iCursor = { link = "Cursor" }
  g.lCursor = { link = "Cursor" }
  g.CursorIM = { link = "Cursor" }
  g.TermCursor = { link = "Cursor" }

  if diff then
    g.CursorLine = hl(none, none, "underline")
    g.CursorColumn = hl(none, none, "bold")
  else
    g.CursorLine = hl(none, c.bg1)
    g.CursorColumn = hl(none, c.bg1)
  end

  -- Line numbers -------------------------------------------------------------
  local nr = low and c.bg5 or c.grey0
  local cur_nr = low and c.grey1 or c.grey2
  local rnu_only = vim.wo.relativenumber and not vim.wo.cursorline
  if o.sign_column_background == "linenr" and not transparent then
    g.LineNr = hl(nr, c.bg1)
    if diff then
      g.CursorLineNr = hl(cur_nr, c.bg1, "underline")
    elseif rnu_only then
      g.CursorLineNr = hl(cur_nr, none)
    else
      g.CursorLineNr = hl(cur_nr, c.bg1)
    end
  else
    g.LineNr = hl(nr, none)
    if diff then
      g.CursorLineNr = hl(cur_nr, none, "underline")
    elseif rnu_only or o.sign_column_background == "none" then
      g.CursorLineNr = hl(cur_nr, none)
    else
      g.CursorLineNr = hl(cur_nr, c.bg1)
    end
  end

  -- Diff ---------------------------------------------------------------------
  g.DiffAdd = hl(none, c.bg_diff_green)
  g.DiffChange = hl(none, c.bg_diff_blue)
  g.DiffDelete = hl(none, c.bg_diff_red)
  g.DiffText = hl(c.bg0, c.blue)

  -- Messages and misc --------------------------------------------------------
  g.Directory = hl(c.green, none)
  g.ErrorMsg = hl(c.red, none, "bold,underline")
  g.WarningMsg = hl(c.yellow, none, "bold")
  g.ModeMsg = hl(c.fg0, none, "bold")
  g.MoreMsg = hl(c.yellow, none, "bold")
  g.Question = hl(c.yellow, none)
  g.MatchParen = hl(none, c.bg4)
  g.NonText = hl(c.bg5, none)
  g.Whitespace = hl(c.bg5, none)
  g.SpecialKey = hl(c.orange, none)
  g.QuickFixLine = hl(c.purple, none, "bold")
  g.Debug = hl(c.orange, none)
  g.debugPC = hl(c.bg0, c.green)
  g.debugBreakpoint = hl(c.bg0, c.red)
  g.ToolbarButton = hl(c.bg0, c.grey2)
  g.healthError = { link = "Red" }
  g.healthSuccess = { link = "Green" }
  g.healthWarning = { link = "Yellow" }

  -- Popup menu ---------------------------------------------------------------
  g.Pmenu = hl(c.fg1, c.bg3)
  g.PmenuSbar = hl(none, c.bg3)
  local sel = o.menu_selection_background
  if sel == "grey" then
    g.PmenuSel = hl(c.bg3, c.grey2)
  elseif sel == "green" then
    g.PmenuSel = hl(c.bg3, c.bg_green)
  elseif sel == "red" then
    g.PmenuSel = hl(c.bg3, c.bg_red)
  else
    g.PmenuSel = hl(c.bg3, c[sel] or c.grey2)
  end
  g.PmenuKind = hl(c.green, c.bg3)
  g.PmenuExtra = hl(c.grey2, c.bg3)
  g.WildMenu = { link = "PmenuSel" }
  g.PmenuThumb = hl(none, c.grey0)

  -- Floating windows ---------------------------------------------------------
  if o.float_style == "dim" then
    g.NormalFloat = hl(c.fg1, c.bg_dim)
    g.FloatBorder = hl(c.grey1, c.bg_dim)
    g.FloatTitle = hl(c.orange, c.bg0, "bold")
  elseif o.float_style == "blend" then
    if transparent then
      g.NormalFloat = { link = "Normal" }
      g.FloatBorder = { link = "Grey" }
      g.FloatTitle = hl(c.orange, none, "bold")
    else
      g.NormalFloat = hl(c.fg1, c.bg0)
      g.FloatBorder = hl(c.grey1, c.bg0)
      g.FloatTitle = hl(c.orange, c.bg1, "bold")
    end
  else
    g.NormalFloat = hl(c.fg1, c.bg3)
    g.FloatBorder = hl(c.grey1, c.bg3)
    g.FloatTitle = hl(c.orange, c.bg5, "bold")
  end

  -- Spelling -----------------------------------------------------------------
  local spell = {
    SpellBad = c.red,
    SpellCap = c.blue,
    SpellLocal = c.aqua,
    SpellRare = c.purple,
  }
  for name, color in pairs(spell) do
    g[name] = hl(o.spell_foreground == "none" and none or color, none, "undercurl", color)
  end

  -- Statusline, tabline, and winbar -------------------------------------------
  local sl1, sl2, sl3 = c.bg_statusline1, c.bg_statusline2, c.bg_statusline3
  local full = o.transparent_background == 2
  local style = o.statusline_style
  local s -- { status fg/bg, status-NC fg/bg, tab fg/bg, fill fg/bg, winbar fg/bg, winbar-NC fg/bg }
  if full then
    if style == "original" then
      s = { c.grey2, none, c.grey1, none, c.grey2, sl2, c.grey2, none, c.grey2, none, c.grey1, none }
    elseif style == "mix" then
      s = { c.grey2, none, c.grey1, none, c.grey2, sl3, c.grey2, none, c.grey2, none, c.grey1, none }
    else
      s = { c.fg1, none, c.grey1, none, c.fg1, sl3, c.fg1, none, c.fg1, none, c.grey1, none }
    end
  else
    if style == "original" then
      s = { c.grey2, sl2, c.grey1, sl1, c.grey2, sl2, c.grey2, c.bg0, c.grey2, sl2, c.grey1, sl1 }
    elseif style == "mix" then
      s = { c.grey2, sl2, c.grey1, sl1, c.grey2, sl3, c.grey2, sl2, c.grey2, sl2, c.grey1, sl1 }
    else
      s = { c.fg1, sl1, c.grey1, sl1, c.fg1, sl3, c.fg1, sl1, c.fg1, sl1, c.grey1, sl1 }
    end
  end
  g.StatusLine = hl(s[1], s[2])
  g.StatusLineTerm = hl(s[1], s[2])
  g.StatusLineNC = hl(s[3], s[4])
  g.StatusLineTermNC = hl(s[3], s[4])
  g.TabLine = hl(s[5], s[6])
  g.TabLineFill = hl(s[7], s[8])
  g.TabLineSel = hl(c.bg0, c.grey2)
  g.WinBar = hl(s[9], s[10], "bold")
  g.WinBarNC = hl(s[11], s[12])

  -- Splits -------------------------------------------------------------------
  if o.dim_inactive_windows then
    g.VertSplit = hl(c.bg4, c.bg_dim)
  else
    g.VertSplit = hl(c.bg5, none)
  end
  g.WinSeparator = { link = "VertSplit" }

  -- Visual -------------------------------------------------------------------
  local visual = o.visual
  if visual == "reverse" then
    g.Visual = hl(none, none, "reverse")
  elseif visual == "green background" then
    g.Visual = hl(none, c.bg_visual_green)
  elseif visual == "blue background" then
    g.Visual = hl(none, c.bg_visual_blue)
  elseif visual == "red background" then
    g.Visual = hl(none, c.bg_visual_red)
  else
    g.Visual = hl(none, c.bg3)
  end
  g.VisualNOS = vim.deepcopy(g.Visual)

  return g
end

return M
