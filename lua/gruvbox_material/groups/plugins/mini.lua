local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c, o)
  local g = {
    MiniAnimateCursor = hl(c.none, c.none, "reverse,nocombine"),
    MiniHipatternsFixme = hl(c.bg0, c.red, "bold"),
    MiniHipatternsHack = hl(c.bg0, c.yellow, "bold"),
    MiniHipatternsNote = hl(c.bg0, c.blue, "bold"),
    MiniHipatternsTodo = hl(c.bg0, c.green, "bold"),
    MiniIconsAzure = hl(c.blue, c.none),
    MiniIconsBlue = hl(c.blue, c.none),
    MiniIconsCyan = hl(c.aqua, c.none),
    MiniIconsGreen = hl(c.green, c.none),
    MiniIconsGrey = hl(c.fg1, c.none),
    MiniIconsOrange = hl(c.orange, c.none),
    MiniIconsPurple = hl(c.purple, c.none),
    MiniIconsRed = hl(c.red, c.none),
    MiniIconsYellow = hl(c.yellow, c.none),
    MiniIndentscopePrefix = hl(c.none, c.none, "nocombine"),
    MiniJump2dSpot = hl(c.orange, c.none, "bold,nocombine"),
    MiniJump2dSpotAhead = hl(c.aqua, c.none, "nocombine"),
    MiniJump2dSpotUnique = hl(c.yellow, c.none, "bold,nocombine"),
    MiniPickPrompt = { link = "NormalFloat" },
    MiniStarterCurrent = hl(c.none, c.none, "nocombine"),
    MiniStatuslineDevinfo = hl(c.grey2, c.bg_statusline2),
    MiniStatuslineFileinfo = hl(c.grey2, c.bg_statusline2),
    MiniStatuslineFilename = hl(c.grey2, c.bg_statusline1),
    MiniStatuslineInactive = hl(c.grey2, c.bg_statusline1),
    MiniStatuslineModeCommand = hl(c.bg0, c.blue, "bold"),
    MiniStatuslineModeInsert = hl(c.bg0, c.bg_green, "bold"),
    MiniStatuslineModeNormal = hl(c.bg0, c.grey2, "bold"),
    MiniStatuslineModeOther = hl(c.bg0, c.purple, "bold"),
    MiniStatuslineModeReplace = hl(c.bg0, c.bg_yellow, "bold"),
    MiniStatuslineModeVisual = hl(c.bg0, c.bg_red, "bold"),
    MiniTablineCurrent = hl(c.fg1, c.bg5),
    MiniTablineHidden = hl(c.grey1, c.bg3),
    MiniTablineModifiedCurrent = hl(c.blue, c.bg5),
    MiniTablineModifiedHidden = hl(c.grey1, c.bg3),
    MiniTablineModifiedVisible = hl(c.blue, c.bg3),
    MiniTablineTabpagesection = hl(c.bg0, c.grey2, "bold"),
    MiniTablineVisible = hl(c.fg1, c.bg3),
    MiniTestEmphasis = hl(c.none, c.none, "bold"),
    MiniTestFail = hl(c.red, c.none, "bold"),
    MiniTestPass = hl(c.green, c.none, "bold"),
    MiniTrailspace = hl(c.none, c.red),
    MiniAnimateNormalFloat = { link = "NormalFloat" },
    MiniClueBorder = { link = "FloatBorder" },
    MiniClueDescGroup = { link = "DiagnosticFloatingWarn" },
    MiniClueDescSingle = { link = "NormalFloat" },
    MiniClueNextKey = { link = "DiagnosticFloatingHint" },
    MiniClueNextKeyWithPostkeys = { link = "DiagnosticFloatingError" },
    MiniClueSeparator = { link = "DiagnosticFloatingInfo" },
    MiniClueTitle = { link = "FloatTitle" },
    MiniCompletionActiveParameter = { link = "LspSignatureActiveParameter" },
    MiniCursorword = { link = "CurrentWord" },
    MiniCursorwordCurrent = { link = "CurrentWord" },
    MiniDepsChangeAdded = { link = "Added" },
    MiniDepsChangeRemoved = { link = "Removed" },
    MiniDepsHint = { link = "DiagnosticHint" },
    MiniDepsInfo = { link = "DiagnosticInfo" },
    MiniDepsMsgBreaking = { link = "DiagnosticWarn" },
    MiniDepsPlaceholder = { link = "Comment" },
    MiniDepsTitle = { link = "Title" },
    MiniDepsTitleError = { link = "DiffDelete" },
    MiniDepsTitleSame = { link = "DiffChange" },
    MiniDepsTitleUpdate = { link = "DiffAdd" },
    MiniDiffOverAdd = { link = "DiffAdd" },
    MiniDiffOverChange = { link = "DiffText" },
    MiniDiffOverContext = { link = "DiffChange" },
    MiniDiffOverDelete = { link = "DiffDelete" },
    MiniDiffSignAdd = { link = "GreenSign" },
    MiniDiffSignChange = { link = "BlueSign" },
    MiniDiffSignDelete = { link = "RedSign" },
    MiniIndentscopeSymbol = { link = "Grey" },
    MiniJump = { link = "Search" },
    MiniJump2dDim = { link = "Comment" },
    MiniMapNormal = { link = "NormalFloat" },
    MiniMapSymbolCount = { link = "Special" },
    MiniMapSymbolLine = { link = "Title" },
    MiniMapSymbolView = { link = "Delimiter" },
    MiniNotifyBorder = { link = "FloatBorder" },
    MiniNotifyNormal = { link = "NormalFloat" },
    MiniNotifyTitle = { link = "FloatTitle" },
    MiniOperatorsExchangeFrom = { link = "IncSearch" },
    MiniPickMatchMarked = { link = "DiffChange" },
    MiniStarterFooter = { link = "Orange" },
    MiniStarterHeader = { link = "Yellow" },
    MiniStarterInactive = { link = "Comment" },
    MiniStarterItem = { link = "Normal" },
    MiniStarterItemBullet = { link = "Grey" },
    MiniStarterItemPrefix = { link = "Yellow" },
    MiniStarterQuery = { link = "Blue" },
    MiniStarterSection = { link = "Title" },
    MiniSurround = { link = "IncSearch" },
    MiniTablineFill = { link = "TabLineFill" },
  }

  if o.float_style == "dim" then
    g.MiniFilesTitle = hl(c.grey0, c.bg0)
    g.MiniPickPromptPrefix = hl(c.orange, c.bg_dim)
    g.MiniPickPromptCaret = hl(c.blue, c.bg_dim)
  elseif o.float_style == "blend" then
    if o.transparent then
      g.MiniFilesTitle = { link = "Grey" }
      g.MiniPickPromptPrefix = { link = "Orange" }
      g.MiniPickPromptCaret = { link = "Blue" }
    else
      g.MiniFilesTitle = hl(c.grey1, c.bg1)
      g.MiniPickPromptPrefix = hl(c.orange, c.bg0)
      g.MiniPickPromptCaret = hl(c.blue, c.bg0)
    end
  else
    g.MiniFilesTitle = hl(c.grey2, c.bg5)
    g.MiniPickPromptPrefix = hl(c.orange, c.bg3)
    g.MiniPickPromptCaret = hl(c.blue, c.bg3)
  end

  return g
end

return M
