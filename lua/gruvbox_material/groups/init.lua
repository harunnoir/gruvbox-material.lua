local M = {}

local sections = {
  "editor",
  "syntax",
  "treesitter",
  "semantic",
  "diagnostics",
  "filetypes",
}

function M.get(colors, options)
  local groups = {}

  -- Core sections load in this explicit order.
  for _, name in ipairs(sections) do
    groups = vim.tbl_extend("force", groups, require("gruvbox_material.groups." .. name).get(colors, options))
  end

  -- Plugin groups only contain plain highlight tables and are safe when their
  -- plugins are absent.
  groups = vim.tbl_extend("force", groups, require("gruvbox_material.groups.plugins").get(colors, options))

  -- Style overlay re-targets colors without removing any group.
  if options.style == "minimal" or options.style == "vscode" then
    groups = require("gruvbox_material.styles." .. options.style).apply(groups, colors, options)
  end

  -- User overrides always run last.
  local overrides = options.highlights
  if type(overrides) == "function" then
    overrides = overrides(colors)
  end
  if type(overrides) == "table" then
    groups = vim.tbl_extend("force", groups, overrides)
  end

  return groups
end

return M
