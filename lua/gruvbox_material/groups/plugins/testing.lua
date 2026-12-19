local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c)
  local g = {
    NeotestPassed = { link = "GreenSign" },
    NeotestFailed = { link = "RedSign" },
    NeotestRunning = { link = "YellowSign" },
    NeotestSkipped = { link = "BlueSign" },
    NeotestNamespace = { link = "Purple" },
    NeotestFile = { link = "Blue" },
    NeotestDir = { link = "Directory" },
    NeotestIndent = { link = "NonText" },
    NeotestExpandMarker = hl(c.bg5, c.none),
    NeotestAdapterName = { link = "Red" },
    NeotestMarked = { link = "Orange" },
    NeotestTarget = { link = "Red" },
  }

  return g
end

return M
