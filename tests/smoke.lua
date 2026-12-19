local function hl(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function hex(n)
  return n and string.format("#%06x", n) or nil
end

local function check(cond, msg)
  if not cond then
    error("FAIL: " .. msg)
  end
end

local function load(opts)
  vim.opt.background = opts.mode or "dark"
  require("gruvbox_material").setup(opts)
  vim.cmd.colorscheme("gruvbox-material")
end

-- Default style is minimal: dark / medium / material
load({})
check(vim.g.colors_name == "gruvbox-material", "colors_name")
check(hex(hl("Normal").fg) == "#d4be98" and hex(hl("Normal").bg) == "#282828", "Normal")
check(hex(hl("Keyword").fg) == "#ea6962", "Keyword red")
check(hex(hl("@function").fg) == "#7daea3", "minimal: function blue")
check(hex(hl("@variable.member").fg) == "#d4be98", "minimal: member neutral fg")
check(hex(hl("@operator").fg) == "#a89984", "minimal: operator muted grey")
check(hex(hl("@string").fg) == "#89b482", "@string aqua")
check(hex(hl("@type").fg) == "#d8a657", "minimal: type yellow")
check(hex(hl("DiagnosticHint").fg) == "#89b482", "minimal: hint aqua")
check(hex(hl("NormalFloat").bg) == "#32302f", "minimal: float uses bg2")
check(hex(hl("CursorLine").bg) == "#32302f", "CursorLine bg1")
check(vim.g.terminal_color_1 == "#ea6962", "terminal red")

-- style = "original" keeps gruvbox-material's own assignments
load({ style = "original" })
check(hex(hl("Function").fg) == "#a9b665", "original: Function green")
check(hex(hl("@variable.member").fg) == "#7daea3", "original: member blue")
check(hex(hl("NormalFloat").bg) == "#45403d", "original: float bg3")

-- style = "vscode" follows gruvbox-material-vscode's generic scheme
load({ style = "vscode" })
check(hex(hl("@string").fg) == "#d8a657", "vscode: string yellow")
check(hex(hl("@string.json").fg) == "#a9b665", "vscode: json string green")
check(hex(hl("@type").fg) == "#7daea3", "vscode: type blue")
check(hex(hl("@type.typescript").fg) == "#89b482", "vscode: ts type aqua")
check(hex(hl("@function").fg) == "#a9b665", "vscode: function green")
check(hex(hl("@keyword.import").fg) == "#89b482", "vscode: import aqua")
check(hex(hl("@keyword.import.python").fg) == "#d3869b", "vscode: python import purple")
check(hex(hl("@variable.member.c").fg) == "#89b482", "vscode: c member aqua")
check(hex(hl("@operator").fg) == "#e78a4e", "vscode: operator orange")
check(hex(hl("@variable").fg) == "#d4be98", "vscode: variable fg")
check(hex(hl("NormalFloat").bg) == "#45403d", "vscode: UI stays original (float bg3)")

-- Contrast and palette variants
load({ background = "hard" })
check(hex(hl("Normal").bg) == "#1d2021", "hard bg0")
load({ background = "soft", foreground = "original" })
check(hex(hl("Normal").bg) == "#32302f" and hex(hl("Keyword").fg) == "#fb4934", "soft/original")

-- Light mode
load({ mode = "light" })
check(hex(hl("Normal").bg) == "#fbf1c7", "light medium bg0")

-- Transparent and statusline styles
load({ transparent_background = 2, statusline_style = "mix" })
check(hl("Normal").bg == nil, "transparent Normal")
check(hl("StatusLine").bg == nil, "full transparent StatusLine")

-- Overrides run last, palette overrides apply
load({ palette = { red = "#ff0000" }, highlights = { Comment = { fg = "#123456" } } })
check(hex(hl("Keyword").fg) == "#ff0000", "palette override")
check(hex(hl("Comment").fg) == "#123456", "highlights override")

-- Every plugin module loads and lualine theme resolves
load({})
local theme = require("lualine.themes.gruvbox-material")
check(theme.normal.a.bg == "#a89984", "lualine normal")

print("gruvbox-material.nvim smoke tests passed")
