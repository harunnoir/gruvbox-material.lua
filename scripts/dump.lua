local which, out = vim.env.WHICH, vim.env.OUT
vim.o.termguicolors = true
vim.o.background = vim.env.BG or "dark"
for k, v in pairs(vim.json.decode(vim.env.GOPTS or "{}")) do vim.g["gruvbox_material_" .. k] = v end
if which == "orig" then
  vim.opt.runtimepath:prepend(vim.env.ORIG or "../gruvbox-material")
else
  vim.opt.runtimepath:prepend(vim.fn.getcwd())
end
vim.cmd.colorscheme("gruvbox-material")
local res = {}
for name, _ in pairs(vim.api.nvim_get_hl(0, {})) do
  local h = vim.api.nvim_get_hl(0, { name = name, link = false })
  local t = {}
  for _, k in ipairs({ "fg", "bg", "sp" }) do if h[k] then t[#t + 1] = k .. "=" .. string.format("%06x", h[k]) end end
  for _, k in ipairs({ "bold", "italic", "underline", "undercurl", "strikethrough", "reverse", "nocombine" }) do if h[k] then t[#t + 1] = k end end
  res[name] = table.concat(t, " ")
end
local f = io.open(out, "w")
f:write(vim.json.encode(res)); f:close()
