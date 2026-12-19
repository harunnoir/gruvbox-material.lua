-- Print the color role of every Tree-sitter token in a file, to review a style.
--   GM_STYLE=vscode SHOWCAP=1 nvim --clean --headless -c "luafile scripts/tokens.lua" \
--     -c "lua TOKENS('path/to/file.py', 'python')" -c "qa!"
-- Needs the parser for that language to be installed (TS_RTP=dir1,dir2 adds
-- extra runtime paths, e.g. where nvim-treesitter keeps its parsers/queries).
vim.opt.runtimepath:prepend(vim.fn.getcwd())
for p in (vim.env.TS_RTP or ""):gmatch("[^,]+") do vim.opt.runtimepath:append(p) end
vim.o.termguicolors = true
require("gruvbox_material").setup({ style = vim.env.GM_STYLE or "vscode" })
vim.cmd.colorscheme("gruvbox-material")
local c = require("gruvbox_material").get_palette()
local names = {}
for _, k in ipairs({ "fg0","grey1","grey2","red","orange","yellow","green","aqua","blue","purple" }) do names[c[k]:lower()] = k end
local function cname(group)
  local g = group
  while true do
    local h = vim.api.nvim_get_hl(0, { name = g, link = false })
    if next(h) ~= nil then
      return h.fg and (names[string.format("#%06x", h.fg)] or "?") or "none"
    end
    local nxt = g:match("^(.*)%.[^.]+$")
    if not nxt then return "none" end
    g = nxt
  end
end
function TOKENS(file, lang)
  vim.cmd("edit " .. file)
  local buf = 0
  local ok, err = pcall(vim.treesitter.start, buf, lang)
  if not ok then print("NO PARSER/QUERY for " .. lang .. ": " .. tostring(err)) return end
  vim.cmd("redraw")
  local out = {}
  for row = 0, vim.api.nvim_buf_line_count(0) - 1 do
    local line = vim.api.nvim_buf_get_lines(0, row, row + 1, false)[1]
    local col, parts = 0, {}
    while col < #line do
      local ch = line:sub(col + 1, col + 1)
      if ch:match("%s") then col = col + 1 else
        local pos = vim.inspect_pos(0, row, col, { syntax = false, extmarks = false, semantic_tokens = false })
        local function pick(list) for i = #list, 1, -1 do if not list[i].hl_group:match("^@n?o?spell") then return list[i].hl_group end end return "Normal" end
        local ts = pos.treesitter
        local grp = pick(ts)
        local cn = cname(grp)
        -- extend run while same color group
        local e = col + 1
        while e < #line do
          local p2 = vim.inspect_pos(0, row, e, { syntax = false, extmarks = false, semantic_tokens = false })
          local t2 = p2.treesitter
          local g2 = pick(t2)
          if line:sub(e + 1, e + 1):match("%s") or g2 ~= grp then break end
          e = e + 1
        end
        parts[#parts + 1] = string.format(vim.env.SHOWCAP and "%s:%s<%s>" or "%s:%s", line:sub(col + 1, e), cn, vim.env.SHOWCAP and grp:gsub("^@", "") or nil)
        col = e
      end
    end
    out[#out + 1] = table.concat(parts, "  ")
  end
  print(table.concat(out, "\n"))
end
