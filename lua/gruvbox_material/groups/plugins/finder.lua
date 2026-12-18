local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c)
  local g = {
    TelescopeMatching = hl(c.green, c.none, "bold"),
    TelescopeBorder = { link = "Grey" },
    TelescopePromptPrefix = { link = "Orange" },
    TelescopeSelection = { link = "DiffAdd" },
    FzfLuaBorder = { link = "Grey" },
    FzfLuaTitle = { link = "Title" },
  }

  return g
end

return M
