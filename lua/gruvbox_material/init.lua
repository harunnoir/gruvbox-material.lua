local M = {}

local config = require("gruvbox_material.config")

function M.setup(options)
  config.setup(options)
end

function M.get_palette()
  local options = config.get()
  return require("gruvbox_material.palette").get(options, options.palette)
end

function M.load()
  if vim.fn.has("nvim-0.10") ~= 1 then
    vim.notify("gruvbox-material.nvim requires Neovim 0.10 or newer", vim.log.levels.ERROR)
    return
  end

  -- Clearing first makes repeated :colorscheme calls deterministic.
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "gruvbox-material"

  local options = config.get()
  local colors = require("gruvbox_material.palette").get(options, options.palette)
  local groups = require("gruvbox_material.groups").get(colors, options)
  require("gruvbox_material.utils").set_highlights(groups)

  if options.terminal_colors then
    require("gruvbox_material.groups.terminal").apply(colors)
  end
end

return M
