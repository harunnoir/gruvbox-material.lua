local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c)
  local g = {
    EasyMotionTarget = { link = "Search" },
    EasyMotionShade = { link = "Grey" },
    SneakLabelMask = hl(c.bg_green, c.bg_green),
    Sneak = { link = "Search" },
    SneakLabel = { link = "Search" },
    SneakScope = { link = "DiffText" },
    CleverFDefaultLabel = { link = "Search" },
    QuickScopePrimary = hl(c.aqua, c.none, "underline"),
    QuickScopeSecondary = hl(c.blue, c.none, "underline"),
    HopNextKey = hl(c.orange, c.none, "bold"),
    HopNextKey1 = hl(c.green, c.none, "bold"),
    HopNextKey2 = { link = "Green" },
    HopUnmatched = { link = "Grey" },
    LightspeedLabel = hl(c.red, c.none, "bold,underline"),
    LightspeedLabelDistant = hl(c.blue, c.none, "bold,underline"),
    LightspeedShortcut = hl(c.bg0, c.red, "bold"),
    LightspeedUnlabeledMatch = hl(c.fg0, c.none, "bold"),
    LightspeedPendingOpArea = hl(c.bg0, c.green),
    LightspeedMaskedChar = { link = "Purple" },
    LightspeedGreyWash = { link = "Grey" },
  }

  return g
end

return M
