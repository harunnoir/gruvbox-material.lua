local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c, o)
  local g = {
    NavicText = { link = "Fg" },
    NavicSeparator = { link = "Grey" },
    TroubleText = { link = "Fg" },
    TroubleSource = { link = "Grey" },
    TroubleCode = { link = "Grey" },
    LspFloatWinBorder = hl(c.bg0, c.bg0),
    LspSagaDiagnosticHeader = hl(c.orange, c.none, "bold"),
    LspSagaCodeActionTitle = hl(c.purple, c.none, "bold"),
    DefinitionPreviewTitle = hl(c.blue, c.none, "bold"),
    LspSagaDiagnosticError = { link = "Red" },
    LspSagaDiagnosticWarn = { link = "Yellow" },
    LspSagaDiagnosticInfo = { link = "Blue" },
    LspSagaDiagnosticHint = { link = "Purple" },
    LspSagaErrorTrunCateLine = { link = "LspSagaDiagnosticError" },
    LspSagaWarnTrunCateLine = { link = "LspSagaDiagnosticWarn" },
    LspSagaInfoTrunCateLine = { link = "LspSagaDiagnosticInfo" },
    LspSagaHintTrunCateLine = { link = "LspSagaDiagnosticHint" },
    LspSagaDiagnosticSource = { link = "Orange" },
    LspSagaDiagnosticBorder = { link = "Orange" },
    LspSagaRenameBorder = { link = "Purple" },
    LspSagaRenamePromptPrefix = { link = "Blue" },
    LspSagaCodeActionBorder = { link = "Purple" },
    LspSagaCodeActionTruncateLine = { link = "Purple" },
    LspSagaCodeActionContent = { link = "Green" },
    LspSagaHoverBorder = { link = "Green" },
    LspSagaDocTruncateLine = { link = "Green" },
    LspSagaSignatureHelpBorder = { link = "Green" },
    LspSagaShTruncateLine = { link = "Green" },
    LspSagaDefPreviewBorder = { link = "Blue" },
    DefinitionIcon = { link = "Blue" },
    LspLinesDiagBorder = { link = "Yellow" },
    LineDiagTuncateLine = { link = "Yellow" },
    LspSagaAutoPreview = { link = "Green" },
    LspSagaFinderSelection = { link = "Fg" },
    DiagnosticWarning = { link = "DiagnosticWarn" },
    DiagnosticInformation = { link = "DiagnosticInfo" },
    ReferencesCount = { link = "Grey" },
    DefinitionCount = { link = "Grey" },
    TargetFileName = { link = "Grey" },
    illuminatedWord = { link = "CurrentWord" },
    IlluminatedWordText = { link = "CurrentWord" },
    IlluminatedWordRead = { link = "CurrentWord" },
    IlluminatedWordWrite = { link = "CurrentWord" },
    AerialLine = { link = "CursorLine" },
    AerialGuide = { link = "LineNr" },
  }

  g.TreesitterContext = hl(c.fg1, c.bg3)
  if o.dim_inactive_windows and not o.transparent and o.sign_column_background ~= "linenr" then
    g.TreesitterContextLineNumber = hl(o.ui_contrast == "low" and c.bg5 or c.grey0, c.bg0)
  end

  for kind, color in pairs(require("gruvbox_material.palette").lsp_kind_color) do
    g["NavicIcons" .. kind] = { link = color }
  end

  for kind, color in pairs(require("gruvbox_material.palette").lsp_kind_color) do
    g["Aerial" .. kind .. "Icon"] = { link = color }
  end

  return g
end

return M
