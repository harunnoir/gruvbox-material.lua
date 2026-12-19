-- Audit the active style: color distribution, contrast, and colored backgrounds.
--   nvim --clean --headless -c "set rtp+=." -c "luafile scripts/audit.lua" -c "qa!"
vim.o.termguicolors = true
vim.opt.runtimepath:prepend(vim.fn.getcwd())
local palette = require("gruvbox_material.palette")

local function hexs(n) return n and string.format("#%06x", n) or nil end
local function lin(v) v = v / 255; return v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4 end
local function lum(n)
  return 0.2126 * lin(math.floor(n / 65536) % 256) + 0.7152 * lin(math.floor(n / 256) % 256) + 0.0722 * lin(n % 256)
end
local function contrast(a, b)
  local la, lb = lum(a), lum(b)
  if la < lb then la, lb = lb, la end
  return (la + 0.05) / (lb + 0.05)
end
local function num(h) return tonumber(h:sub(2), 16) end

local function name_of(c, hex)
  for _, k in ipairs({ "fg0","fg1","grey0","grey1","grey2","red","orange","yellow","green","aqua","blue","purple" }) do
    if c[k] == hex then return k end
  end
  return hex
end

local function load(bg, contrast_name)
  vim.o.background = bg
  require("gruvbox_material").setup({ background = contrast_name })
  vim.cmd.colorscheme("gruvbox-material")
  local o = require("gruvbox_material.config").get()
  return palette.get(o, o.palette)
end

local function fg(group)
  local h = vim.api.nvim_get_hl(0, { name = group, link = false })
  return h.fg and hexs(h.fg), h.bg and hexs(h.bg)
end

print("== style:", require("gruvbox_material.config").get().style)

-- 1. What code looks like: share of colors across common captures --------------
local c = load("dark", "medium")
local captures = {
  "@keyword", "@keyword.return", "@keyword.function", "@keyword.operator", "@conditional", "@repeat", "@exception",
  "@keyword.import", "@variable", "@variable.parameter", "@variable.member", "@property", "@function", "@function.call",
  "@function.builtin", "@function.macro", "@method", "@constructor", "@type", "@type.builtin", "@namespace", "@module",
  "@constant", "@constant.builtin", "@string", "@string.escape", "@string.regexp", "@number", "@boolean", "@operator",
  "@punctuation.bracket", "@punctuation.delimiter", "@comment", "@tag", "@tag.attribute", "@tag.delimiter",
  "@attribute", "@variable.builtin", "@label",
}
local counts, rows = {}, {}
for _, g in ipairs(captures) do
  local f = fg(g)
  local n = f and name_of(c, f) or "none"
  counts[n] = counts[n] or {}
  table.insert(counts[n], (g:gsub("^@", "")))
end
local order = { "fg0", "grey1", "grey2", "red", "orange", "yellow", "green", "aqua", "blue", "purple", "none" }
for _, n in ipairs(order) do
  if counts[n] then print(string.format("%-7s %2d  %s", n, #counts[n], table.concat(counts[n], " "))) end
end

-- 2. Contrast across all six variants ------------------------------------------
print("\n== contrast ratios (min over 6 variants; WCAG: 4.5 text, 3 large/UI)")
local roles = { "fg0", "grey1", "grey2", "red", "orange", "yellow", "green", "aqua", "blue", "purple" }
local minc = {}
for _, bg in ipairs({ "dark", "light" }) do
  for _, cn in ipairs({ "hard", "medium", "soft" }) do
    local cc = load(bg, cn)
    for _, r in ipairs(roles) do
      for _, surface in ipairs({ "bg0", "bg2" }) do
        local key = r .. " on " .. surface
        local v = contrast(num(cc[r]), num(cc[surface]))
        if not minc[key] or v < minc[key][1] then minc[key] = { v, bg .. "/" .. cn } end
      end
    end
    -- popup selection and search
    local key = "PmenuSel fg0 on bg4"
    local v = contrast(num(cc.fg0), num(cc.bg4))
    if not minc[key] or v < minc[key][1] then minc[key] = { v, bg .. "/" .. cn } end
    key = "IncSearch bg0 on orange"
    v = contrast(num(cc.bg0), num(cc.orange))
    if not minc[key] or v < minc[key][1] then minc[key] = { v, bg .. "/" .. cn } end
  end
end
local keys = vim.tbl_keys(minc); table.sort(keys)
for _, k in ipairs(keys) do
  local flag = minc[k][1] < 3 and "  <-- LOW" or (minc[k][1] < 4.5 and "  (below 4.5)" or "")
  print(string.format("%-26s %5.2f  (%s)%s", k, minc[k][1], minc[k][2], flag))
end

-- 3. Groups with an accent-colored background ---------------------------------------
load("dark", "medium")
local c2 = load("dark", "medium")
local accent_bg = {}
for _, k in ipairs({ "red","orange","yellow","green","aqua","blue","purple","bg_red","bg_green","bg_yellow","bg_visual_red","bg_visual_green","bg_visual_blue","bg_visual_yellow","bg_visual_purple","bg_diff_red","bg_diff_green","bg_diff_blue" }) do
  if c2[k] then accent_bg[c2[k]] = k end
end
local hits = {}
for name in pairs(vim.api.nvim_get_hl(0, {})) do
  local h = vim.api.nvim_get_hl(0, { name = name, link = false })
  if h.bg and accent_bg[hexs(h.bg)] then
    table.insert(hits, name .. "=" .. accent_bg[hexs(h.bg)])
  end
end
table.sort(hits)
print(string.format("\n== groups with accent-colored backgrounds: %d", #hits))
print(table.concat(hits, "  "))
