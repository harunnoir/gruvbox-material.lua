local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c)
  local g = {
    CmpItemAbbrMatch = hl(c.green, c.none, "bold"),
    CmpItemAbbrMatchFuzzy = hl(c.green, c.none, "bold"),
    CmpItemAbbr = { link = "Fg" },
    CmpItemAbbrDeprecated = { link = "Grey" },
    CmpItemMenu = { link = "Fg" },
    CmpItemKind = { link = "Yellow" },
    BlinkCmpLabelMatch = hl(c.green, c.none, "bold"),
  }

  for kind, color in pairs(require("gruvbox_material.palette").lsp_kind_color) do
    g["CmpItemKind" .. kind] = { link = color }
  end

  for kind, color in pairs(require("gruvbox_material.palette").lsp_kind_color) do
    g["BlinkCmpKind" .. kind] = { link = color }
  end

  return g
end

return M
