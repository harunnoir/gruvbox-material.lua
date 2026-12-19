local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c)
  local g = {
    DapUIModifiedValue = hl(c.blue, c.none, "bold"),
    DapUIBreakpointsCurrentLine = hl(c.blue, c.none, "bold"),
    DapUIScope = { link = "Blue" },
    DapUIType = { link = "Purple" },
    DapUIDecoration = { link = "Blue" },
    DapUIThread = { link = "Green" },
    DapUIStoppedThread = { link = "Blue" },
    DapUISource = { link = "Purple" },
    DapUILineNumber = { link = "Blue" },
    DapUIFloatBorder = { link = "Blue" },
    DapUIWatchesEmpty = { link = "Red" },
    DapUIWatchesValue = { link = "Green" },
    DapUIWatchesError = { link = "Red" },
    DapUIBreakpointsPath = { link = "Blue" },
    DapUIBreakpointsInfo = { link = "Green" },
  }

  return g
end

return M
