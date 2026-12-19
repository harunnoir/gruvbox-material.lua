local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c)
  local g = {
    GitGutterAdd = { link = "GreenSign" },
    GitGutterChange = { link = "BlueSign" },
    GitGutterDelete = { link = "RedSign" },
    GitGutterChangeDelete = { link = "PurpleSign" },
    GitGutterAddLine = { link = "DiffAdd" },
    GitGutterChangeLine = { link = "DiffChange" },
    GitGutterDeleteLine = { link = "DiffDelete" },
    GitGutterChangeDeleteLine = { link = "DiffChange" },
    GitGutterAddLineNr = { link = "Green" },
    GitGutterChangeLineNr = { link = "Blue" },
    GitGutterDeleteLineNr = { link = "Red" },
    GitGutterChangeDeleteLineNr = { link = "Purple" },
    SignifySignAdd = { link = "GreenSign" },
    SignifySignChange = { link = "BlueSign" },
    SignifySignDelete = { link = "RedSign" },
    SignifySignChangeDelete = { link = "PurpleSign" },
    SignifyLineAdd = { link = "DiffAdd" },
    SignifyLineChange = { link = "DiffChange" },
    SignifyLineChangeDelete = { link = "DiffChange" },
    SignifyLineDelete = { link = "DiffDelete" },
    GitSignsAdd = { link = "GreenSign" },
    GitSignsChange = { link = "BlueSign" },
    GitSignsDelete = { link = "RedSign" },
    GitSignsAddNr = { link = "Green" },
    GitSignsChangeNr = { link = "Blue" },
    GitSignsDeleteNr = { link = "Red" },
    GitSignsAddLn = { link = "DiffAdd" },
    GitSignsChangeLn = { link = "DiffChange" },
    GitSignsDeleteLn = { link = "DiffDelete" },
    GitSignsCurrentLineBlame = { link = "Grey" },
    Blamer = { link = "Grey" },
    NeogitNotificationInfo = { link = "Blue" },
    NeogitNotificationWarning = { link = "Yellow" },
    NeogitNotificationError = { link = "Red" },
    NeogitDiffAdd = { link = "Green" },
    NeogitDiffDelete = { link = "Red" },
    NeogitDiffContextHighlight = { link = "CursorLine" },
    NeogitHunkHeaderHighlight = { link = "TabLine" },
    NeogitHunkHeader = { link = "TabLineFill" },
    NeogitCommandCodeNormal = { link = "Green" },
    NeogitCommandCodeError = { link = "Red" },
    NeogitCommitViewHeader = { link = "diffIndexLine" },
    NeogitFilePath = { link = "diffFile" },
  }

  return g
end

return M
