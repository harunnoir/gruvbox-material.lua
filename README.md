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
  style = "minimal",            -- "minimal" | "vscode" | "original"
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

## The vscode style

`style = "vscode"` makes syntax colors follow
[gruvbox-material-vscode](https://github.com/sainnhe/gruvbox-material-vscode)
(its default, non-colorful variant), as far as Tree-sitter captures allow. Only
syntax changes; the editor UI keeps the original gruvbox-material look.

| Color | Used for |
|---|---|
| red | keywords, control flow, `function`/`class`/`enum`/`interface` |
| orange | operators, modifiers (`const`, `static`, `pub`), HTML tags |
| yellow | strings, characters, attribute names |
| green | functions and methods, escapes, interpolation |
| aqua | imports, modules/namespaces, annotations, labels, preprocessor |
| blue | types and classes |
| purple | numbers, booleans, `this`/`self`/`null`, builtin constants, macros |
| fg | variables, parameters, properties, punctuation |
| grey | comments |

Language deltas follow the VSCode theme: strings are green in HTML, CSS, JSON,
YAML, TOML, SQL and shell; C/C++ members are aqua and plain calls are plain
text; TypeScript type names are aqua; Python imports and decorators, Go
imports, Rust attributes and macros, Java imports, JSON/YAML/TOML keys, shell
variables, CSS selectors and Markdown are all adjusted. With an LSP attached the
theme's semantic-token overrides (TypeScript classes, Python modules, Rust
macros, `defaultLibrary` values) apply too.

Where Tree-sitter cannot tell two tokens apart, the closest choice is used:
- `const`/`let`/`var` (JS/TS) and `let` (Rust) stay red, VSCode makes them orange
- `and`/`or`/`not` are red (VSCode: orange); `struct` is red (VSCode: blue)
- `.` is plain text, not grey, because it shares a capture with `,` and `;`
- CSS units are green and bare values plain; TOML table names are orange
- JSON key and value quotes share one color

Checked token by token on real parsers for C, Lua, Python, JavaScript,
TypeScript, Go, Rust, JSON, YAML, TOML, HTML, CSS, shell and Markdown. Other
languages use the generic scheme. `scripts/tokens.lua` prints the color role of
every token in a file so you can review any language yourself.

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
  styles/vscode.lua            -- syntax colors matching gruvbox-material-vscode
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
