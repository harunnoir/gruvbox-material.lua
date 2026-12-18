local M = {}

local attrs = {
  bold = "bold",
  italic = "italic",
  underline = "underline",
  undercurl = "undercurl",
  strikethrough = "strikethrough",
  reverse = "reverse",
  nocombine = "nocombine",
}

-- Mirrors gruvbox_material#highlight(group, fg, bg, gui, sp) from the original
-- theme: `gui` is a comma separated attribute string, "NONE" means no color.
function M.hl(fg, bg, gui, sp)
  local spec = { fg = fg, bg = bg, sp = sp }
  for attr in tostring(gui or ""):gmatch("[%w]+") do
    if attrs[attr] then
      spec[attrs[attr]] = true
    end
  end
  return spec
end

function M.set_highlights(groups)
  for name, value in pairs(groups) do
    vim.api.nvim_set_hl(0, name, value)
  end
end

return M
