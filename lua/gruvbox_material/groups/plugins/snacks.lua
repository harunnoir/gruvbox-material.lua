local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c)
  local g = {
    SnacksPicker = { link = "Normal" },
    SnacksPickerBorder = { link = "Grey" },
    SnacksPickerTitle = { link = "Title" },
    SnacksPickerFooter = { link = "SnacksPickerTitle" },
    SnacksPickerPrompt = { link = "Orange" },
    SnacksPickerTotals = { link = "Grey" },
    SnacksPickerInputCursorLine = { link = "Normal" },
    SnacksPickerListCursorLine = { link = "DiffAdd" },
    SnacksPickerMatch = hl(c.green, c.none, "bold"),
    SnacksPickerToggle = { link = "CursorLine" },
    SnacksPickerDir = { link = "Comment" },
    SnacksPickerBufFlags = { link = "Blue" },
    SnacksPickerKeymapRhs = { link = "Normal" },
  }

  return g
end

return M
