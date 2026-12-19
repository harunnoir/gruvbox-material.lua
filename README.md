# gruvbox-material.nvim

A 1:1 Lua port of [sainnhe/gruvbox-material](https://github.com/sainnhe/gruvbox-material),
organised with the file layout of [harunnoir/limei.nvim](https://github.com/harunnoir/limei.nvim).

Colors and highlight definitions are copied from the original. With
`style = "original"` every highlight group this port defines matches the
original's output exactly (checked across dark, light, all three contrasts, all
three palettes, and the transparency, statusline, float, and diagnostic options).

The default `style = "minimal"` keeps the same palette and the same groups, but
distributes colors more deliberately: neutrals carry most of the interface and
code, and each accent has one job.

## Requirements

- Neovim 0.10+
- A true-color terminal

## Installation (lazy.nvim)

```lua
{
  dir = "/path/to/gruvbox-material.nvim", -- or your own repo
  lazy = false,
  priority = 1000,
  config = function()
    require("gruvbox_material").setup()
    vim.cmd.colorscheme("gruvbox-material")
  end,
}
```

Do not install this next to the original gruvbox-material; both register the
`gruvbox-material` colorscheme.

## Configuration

Defaults shown. Each option falls back to the matching
`vim.g.gruvbox_material_*` variable, so an existing config keeps working.

```lua
require("gruvbox_material").setup({
  style = "minimal",            -- "minimal" | "original"
  background = "medium",        -- "hard" | "medium" | "soft"
  foreground = "material",      -- "material" | "mix" | "original"
  transparent_background = 0,   -- 0 | 1 | 2
  dim_inactive_windows = false,
  disable_italic_comment = false,
  enable_bold = false,
  enable_italic = false,
  cursor = "",                  -- "" | "auto" | palette color name
  visual = "grey background",
  menu_selection_background = "grey",
  sign_column_background = "none", -- "none" | "grey" | "linenr"
  spell_foreground = "none",
  ui_contrast = "low",          -- "low" | "high"
  show_eob = true,
  float_style = "bright",       -- "bright" | "dim" | "blend"
  current_word = nil,           -- defaults to "grey background" (or "bold" if transparent)
  inlay_hints_background = "none",
  statusline_style = "default", -- "default" | "mix" | "original"
  diagnostic_text_highlight = false,
  diagnostic_line_highlight = false,
  diagnostic_virtual_text = "grey", -- "grey" | "colored" | "highlighted"
  terminal_colors = true,
  palette = {},                 -- override any palette role by name (was colors_override)
  highlights = {},              -- table or function(colors); applied last
})
vim.cmd.colorscheme("gruvbox-material")
```

Light mode follows `vim.o.background`. The resolved palette is available through
`require("gruvbox_material").get_palette()`. Lualine: `theme = "gruvbox-material"`.

## The minimal style

Roles are defined at the top of `lua/gruvbox_material/styles/minimal.lua`; edit
them there to change the distribution.

| Role | Color | Used for |
|---|---|---|
| Neutral | fg | variables, parameters, fields, properties, plain text |
| Muted | grey2 | operators, brackets, delimiters, tag delimiters |
| Comment | grey1 | comments (unchanged) |
| Red | red | keywords, control flow, `return`, exceptions |
| Orange | orange | constants, macros, imports, attributes, tags, escapes, labels |
| Yellow | yellow | types, constructors |
| Aqua | aqua | strings, diagnostic hints |
| Blue | blue | functions, methods, URIs, directories, info |
| Green | green | added/success, tag attributes, regex (secondary) |
| Purple | purple | numbers, booleans, `self`/`nil`, modules (secondary) |

UI: floats and popups are separated from the editor by a background shade
(bg2) with neutral borders instead of colored ones; popup and picker selection
is a neutral bg4 row; search matches use a muted tint; mode colors (lualine and
mini.statusline) use only the primary accents; diagnostic hints are aqua;
TODO/NOTE/WARN badges are colored text on neutral backgrounds. Diff tints, jump
labels and the current search match keep their color because they are
functional.

`float_style = "dim"` and `"blend"`, `menu_selection_background`, and the other
options still apply: the minimal float/popup adjustments only replace the
default `"bright"` look and the default grey selection.

## Layout

```
colors/gruvbox-material.lua        -- calls require("gruvbox_material").load()
lua/gruvbox_material/
  init.lua  config.lua  palette.lua  utils.lua
  groups/
    editor.lua  syntax.lua  treesitter.lua  semantic.lua  diagnostics.lua
    filetypes.lua  terminal.lua
    plugins/   completion dap files finder git lsp mini motion snacks testing ui
  styles/minimal.lua           -- the neutral-first color distribution
lua/lualine/themes/gruvbox-material.lua
tests/smoke.lua    scripts/dump.lua    scripts/audit.lua
```

## Scope

Ported: everything the original defines for Neovim: UI, syntax, Tree-sitter,
LSP semantic tokens, diagnostics, terminal colors, markdown/diff and a few
language overrides, and Neovim plugins (cmp, blink, telescope, fzf-lua, snacks,
gitsigns, nvim-tree, neo-tree, mini, notify, dap-ui, lspsaga, navic, aerial,
trouble, neotest, mason, hop, barbar, indent-blankline, and others).

Not ported: Vim-only plugins (coc, ale, LeaderF, ...) and the per-language legacy
`after/syntax` files, which the original generates. Plugins that gruvbox-material
never supported (oil, render-markdown, flash, ...) are intentionally left for you
to add under `groups/plugins/`.

## Development

```
make test      # headless smoke tests
make compare   # dump highlights (style = "original") for diffing against the original
nvim --clean --headless -c "luafile scripts/audit.lua" -c "qa!"   # color distribution, contrast, colored backgrounds
```
