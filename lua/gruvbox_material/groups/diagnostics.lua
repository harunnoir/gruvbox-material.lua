local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c, o)
  local none = c.none
  local hi = o.diagnostic_text_highlight
  local g = {}

  local levels = {
    { "Error", c.red, c.bg_visual_red, "Red" },
    { "Warn", c.yellow, c.bg_visual_yellow, "Yellow" },
    { "Info", c.blue, c.bg_visual_blue, "Blue" },
    { "Hint", c.purple, c.bg_visual_purple, "Purple" },
    { "Ok", c.green, c.bg_visual_green, "Green" },
  }
  for _, level in ipairs(levels) do
    local name, fg, bg = level[1], level[2], level[3]
    g["Diagnostic" .. name] = hl(fg, hi and bg or none)
    g["DiagnosticUnderline" .. name] = hl(none, hi and bg or none, "undercurl", fg)
    g["DiagnosticSign" .. name] = { link = level[4] .. "Sign" }
  end

  local float = { Error = "ErrorFloat", Warn = "WarningFloat", Info = "InfoFloat", Hint = "HintFloat", Ok = "OkFloat" }
  local virtual = {
    Error = "VirtualTextError",
    Warn = "VirtualTextWarning",
    Info = "VirtualTextInfo",
    Hint = "VirtualTextHint",
    Ok = "VirtualTextOk",
  }
  for name, target in pairs(float) do
    g["DiagnosticFloating" .. name] = { link = target }
  end
  for name, target in pairs(virtual) do
    g["DiagnosticVirtualText" .. name] = { link = target }
  end

  g.DiagnosticUnnecessary = hl(c.grey1, none)
  g.DiagnosticDeprecated = hl(none, none, "strikethrough", c.fg0)

  -- Legacy LSP diagnostic names (pre-0.6) kept for older plugins.
  local legacy = {
    { "FloatingError", "DiagnosticFloatingError" },
    { "FloatingWarning", "DiagnosticFloatingWarn" },
    { "FloatingInformation", "DiagnosticFloatingInfo" },
    { "FloatingHint", "DiagnosticFloatingHint" },
    { "DefaultError", "DiagnosticError" },
    { "DefaultWarning", "DiagnosticWarn" },
    { "DefaultInformation", "DiagnosticInfo" },
    { "DefaultHint", "DiagnosticHint" },
    { "VirtualTextError", "DiagnosticVirtualTextError" },
    { "VirtualTextWarning", "DiagnosticVirtualTextWarn" },
    { "VirtualTextInformation", "DiagnosticVirtualTextInfo" },
    { "VirtualTextHint", "DiagnosticVirtualTextHint" },
    { "UnderlineError", "DiagnosticUnderlineError" },
    { "UnderlineWarning", "DiagnosticUnderlineWarn" },
    { "UnderlineInformation", "DiagnosticUnderlineInfo" },
    { "UnderlineHint", "DiagnosticUnderlineHint" },
    { "SignError", "DiagnosticSignError" },
    { "SignWarning", "DiagnosticSignWarn" },
    { "SignInformation", "DiagnosticSignInfo" },
    { "SignHint", "DiagnosticSignHint" },
  }
  for _, pair in ipairs(legacy) do
    g["LspDiagnostics" .. pair[1]] = { link = pair[2] }
  end

  return g
end

return M
