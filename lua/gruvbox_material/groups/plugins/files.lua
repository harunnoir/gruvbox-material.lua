local hl = require("gruvbox_material.utils").hl

local M = {}

function M.get(c, o)
  local g = {
    NvimTreeSymlink = { link = "Fg" },
    NvimTreeFolderName = { link = "Green" },
    NvimTreeRootFolder = { link = "Grey" },
    NvimTreeFolderIcon = { link = "Orange" },
    NvimTreeEmptyFolderName = { link = "Green" },
    NvimTreeOpenedFolderName = { link = "Green" },
    NvimTreeExecFile = { link = "Fg" },
    NvimTreeOpenedHL = { link = "Fg" },
    NvimTreeSpecialFile = { link = "Fg" },
    NvimTreeImageFile = { link = "Fg" },
    NvimTreeIndentMarker = { link = "Grey" },
    NvimTreeGitDirtyIcon = { link = "Yellow" },
    NvimTreeGitStagedIcon = { link = "Blue" },
    NvimTreeGitMergeIcon = { link = "Orange" },
    NvimTreeGitRenamedIcon = { link = "Purple" },
    NvimTreeGitNewIcon = { link = "Aqua" },
    NvimTreeGitDeletedIcon = { link = "Red" },
    NvimTreeLspDiagnosticsError = { link = "RedSign" },
    NvimTreeLspDiagnosticsWarning = { link = "YellowSign" },
    NvimTreeLspDiagnosticsInformation = { link = "BlueSign" },
    NvimTreeLspDiagnosticsHint = { link = "PurpleSign" },
    NeoTreeDirectoryIcon = { link = "Orange" },
    NeoTreeGitAdded = { link = "Green" },
    NeoTreeGitConflict = { link = "Yellow" },
    NeoTreeGitDeleted = { link = "Red" },
    NeoTreeGitIgnored = { link = "Grey" },
    NeoTreeGitModified = { link = "Blue" },
    NeoTreeGitUnstaged = { link = "Purple" },
    NeoTreeGitUntracked = { link = "Fg" },
    NeoTreeGitStaged = { link = "Purple" },
    NeoTreeDimText = { link = "Grey" },
    NeoTreeIndentMarker = { link = "NonText" },
    NeoTreeNormalNC = { link = "NeoTreeNormal" },
    NeoTreeSignColumn = { link = "NeoTreeNormal" },
    NeoTreeRootName = { link = "Title" },
  }

  if not o.transparent then
    g.NvimTreeNormal = hl(c.fg0, c.bg_dim)
    g.NvimTreeEndOfBuffer = hl(c.bg_dim, c.bg_dim)
    g.NvimTreeVertSplit = hl(c.bg0, c.bg0)
    g.NvimTreeCursorLine = hl(c.none, c.bg0)
    g.NeoTreeNormal = hl(c.fg0, c.bg_dim)
    g.NeoTreeEndOfBuffer = hl(c.bg_dim, c.bg_dim)
    g.NeoTreeVertSplit = hl(c.bg0, c.bg0)
  end
  if vim.o.background == "light" then
    g.NeoTreeCursorLine = hl(c.none, c.bg0)
  end

  return g
end

return M
