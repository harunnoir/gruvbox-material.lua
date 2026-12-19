-- "minimal" style: neutral-first colour distribution on top of the original
-- gruvbox-material groups. Nothing is removed; this module only re-targets
-- colors, always using roles from the existing palette.
--
-- Roles (edit here to change the distribution):
--   neutral   fg0 ............ variables, parameters, fields, plain text
--   muted     grey2 .......... operators, brackets, delimiters
--   comment   grey1 .......... comments (unchanged)
--   red ...... keywords and control flow
--   orange ... constants, macros, imports, attributes, tags, escapes
--   yellow ... types and constructors
--   aqua ..... strings, hints
--   blue ..... functions, methods, URIs, directories, info
--   green .... added/success, tag attributes, regex (secondary)
--   purple ... numbers, booleans, builtins (self/nil), modules (secondary)
local hl = require("gruvbox_material.utils").hl

local M = {}

-- LSP / completion kind colors, grouped by the same roles.
M.lsp_kind_color = {
  Array = "Aqua",
  Boolean = "Purple",
  Class = "Yellow",
  Color = "Aqua",
  Constant = "Orange",
  Constructor = "Yellow",
  Default = "Grey",
  Enum = "Yellow",
  EnumMember = "Orange",
  Event = "Orange",
  Field = "Fg",
  File = "Grey",
  Folder = "Blue",
  Function = "Blue",
  Interface = "Yellow",
  Key = "Red",
  Keyword = "Red",
  Method = "Blue",
  Module = "Purple",
  Namespace = "Purple",
  Null = "Purple",
  Number = "Purple",
  Object = "Aqua",
  Operator = "Muted",
  Package = "Purple",
  Property = "Fg",
  Reference = "Aqua",
  Snippet = "Green",
  String = "Aqua",
  Struct = "Yellow",
  Text = "Fg",
  TypeParameter = "Yellow",
  Unit = "Purple",
  Value = "Purple",
  Variable = "Fg",
}

local function link(g, names, target)
  for _, name in ipairs(names) do
    g[name] = { link = target }
  end
end

function M.apply(g, c, o)
  local none = c.none

  -- New helper group: the neutral "muted" foreground (grey2) -------------------
  g.Muted = hl(c.grey2, none)

  -- Legacy syntax groups ------------------------------------------------------
  link(g, { "Function" }, "BlueBold")
  link(g, { "String", "Character" }, "Aqua")
  link(g, { "Constant" }, "Orange")
  link(g, { "Macro", "PreProc", "PreCondit", "Include", "Define" }, "OrangeItalic")
  link(g, { "Special", "SpecialChar" }, "Orange")
  link(g, { "Operator", "Delimiter" }, "Muted")
  link(g, { "Identifier" }, "Fg")
  link(g, { "Structure" }, "Yellow")
  g.Todo = hl(c.blue, none, "bold")

  -- Tree-sitter -----------------------------------------------------------------
  link(g, { "TSFunction", "TSFunctionCall", "TSFuncBuiltin", "TSMethod", "TSMethodCall" }, "BlueBold")
  link(g, { "TSFuncMacro", "TSConstant", "TSInclude", "TSAnnotation", "TSAttribute" }, "Orange")
  link(g, { "TSConstructor" }, "Yellow")
  link(g, { "TSField", "TSProperty", "TSText" }, "Fg")
  link(g, { "TSOperator", "TSPunctBracket", "TSPunctDelimiter", "TSPunctSpecial", "TSTagDelimiter" }, "Muted")
  link(g, { "TSKeywordOperator" }, "Red")
  link(g, { "TSNamespace" }, "Purple")
  link(g, { "TSStringEscape" }, "Orange")
  link(g, { "goTSInclude" }, "Orange")
  g.TSNote = hl(c.aqua, none, "bold")
  g.TSWarning = hl(c.yellow, none, "bold")
  g.TSDanger = hl(c.red, none, "bold")

  -- LSP semantic tokens ---------------------------------------------------------
  link(g, { "@lsp.type.enumMember" }, "TSConstant")

  -- Search: calm tint for matches; the current match keeps the original accent ---
  g.Search = hl(none, c.bg_visual_yellow)

  -- Directories and file trees --------------------------------------------------
  link(g, { "Directory" }, "Blue")
  link(g, { "NvimTreeFolderName", "NvimTreeEmptyFolderName", "NvimTreeOpenedFolderName" }, "Blue")

  -- Popups and floats: separate by background shade, keep borders neutral -------
  if o.float_style == "bright" then
    g.Pmenu = hl(c.fg1, c.bg2)
    g.PmenuSbar = hl(none, c.bg2)
    g.PmenuKind = hl(c.grey2, c.bg2)
    g.PmenuExtra = hl(c.grey1, c.bg2)
    g.NormalFloat = hl(c.fg1, c.bg2)
    g.FloatBorder = hl(c.grey0, c.bg2)
    g.FloatTitle = hl(c.orange, c.bg2, "bold")
    g.TreesitterContext = hl(c.fg1, c.bg2)
    g.MiniFilesTitle = hl(c.grey2, c.bg2)
    g.MiniPickPromptPrefix = hl(c.orange, c.bg2)
    g.MiniPickPromptCaret = hl(c.blue, c.bg2)
  end
  if o.menu_selection_background == "grey" then
    g.PmenuSel = hl(c.fg0, c.bg4, "bold")
    g.WildMenu = { link = "PmenuSel" }
    -- Picker selection rows follow the popup selection instead of a green tint.
    link(g, { "TelescopeSelection", "SnacksPickerListCursorLine" }, "PmenuSel")
  end

  -- Diagnostics: hint moves from purple to aqua ------------------------------------
  local hint_bg = o.diagnostic_text_highlight and c.bg_visual_green or none
  g.HintText = hl(none, hint_bg, "undercurl", c.aqua)
  if o.diagnostic_line_highlight then
    g.HintLine = hl(none, c.bg_visual_green)
  end
  g.HintFloat = hl(c.aqua, none)
  g.DiagnosticHint = hl(c.aqua, hint_bg)
  g.DiagnosticUnderlineHint = hl(none, hint_bg, "undercurl", c.aqua)
  link(g, { "DiagnosticSignHint", "NvimTreeLspDiagnosticsHint" }, "AquaSign")
  if o.diagnostic_virtual_text == "colored" then
    g.VirtualTextHint = { link = "Aqua" }
  elseif o.diagnostic_virtual_text == "highlighted" then
    g.VirtualTextHint = hl(c.aqua, c.bg_visual_green)
  end

  -- Fewer colored badges: use colored foregrounds on neutral backgrounds ---------
  g.MiniHipatternsFixme = hl(c.red, none, "bold")
  g.MiniHipatternsHack = hl(c.yellow, none, "bold")
  g.MiniHipatternsNote = hl(c.aqua, none, "bold")
  g.MiniHipatternsTodo = hl(c.blue, none, "bold")
  g.MasonHeader = hl(c.orange, c.bg3, "bold")
  g.MasonHeaderSecondary = hl(c.red, c.bg3, "bold")
  g.MasonHighlightBlock = hl(c.orange, c.bg3)
  g.MasonHighlightBlockBold = hl(c.orange, c.bg3, "bold")
  g.MasonHighlightBlockSecondary = hl(c.red, c.bg3)
  g.MasonHighlightBlockBoldSecondary = hl(c.red, c.bg3, "bold")
  g.MasonMutedBlock = hl(c.grey2, c.bg3)

  -- Mode colors shared by mini.statusline and the lualine theme -------------------
  g.MiniStatuslineModeNormal = hl(c.bg0, c.grey2, "bold")
  g.MiniStatuslineModeInsert = hl(c.bg0, c.blue, "bold")
  g.MiniStatuslineModeVisual = hl(c.bg0, c.orange, "bold")
  g.MiniStatuslineModeReplace = hl(c.bg0, c.red, "bold")
  g.MiniStatuslineModeCommand = hl(c.bg0, c.yellow, "bold")
  g.MiniStatuslineModeOther = hl(c.bg0, c.aqua, "bold")

  -- Completion / outline kind icons -------------------------------------------------
  for kind, color in pairs(M.lsp_kind_color) do
    g["CmpItemKind" .. kind] = { link = color }
    g["BlinkCmpKind" .. kind] = { link = color }
    g["NavicIcons" .. kind] = { link = color }
    g["Aerial" .. kind .. "Icon"] = { link = color }
  end

  return g
end

return M
