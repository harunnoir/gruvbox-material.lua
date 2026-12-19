local M = {}

local modules = {
  "completion",
  "dap",
  "files",
  "finder",
  "git",
  "lsp",
  "mini",
  "motion",
  "snacks",
  "testing",
  "ui",
}

function M.get(colors, options)
  local groups = {}
  for _, name in ipairs(modules) do
    groups = vim.tbl_extend("force", groups, require("gruvbox_material.groups.plugins." .. name).get(colors, options))
  end
  return groups
end

return M
