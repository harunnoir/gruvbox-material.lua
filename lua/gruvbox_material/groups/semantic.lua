local M = {}

function M.get(c, o)
  local g = {
    ["@lsp.type.class"] = { link = "TSType" },
    ["@lsp.type.comment"] = { link = "TSComment" },
    ["@lsp.type.decorator"] = { link = "TSFunction" },
    ["@lsp.type.enum"] = { link = "TSType" },
    ["@lsp.type.enumMember"] = { link = "TSProperty" },
    ["@lsp.type.events"] = { link = "TSLabel" },
    ["@lsp.type.function"] = { link = "TSFunction" },
    ["@lsp.type.interface"] = { link = "TSType" },
    ["@lsp.type.keyword"] = { link = "TSKeyword" },
    ["@lsp.type.macro"] = { link = "TSConstMacro" },
    ["@lsp.type.method"] = { link = "TSMethod" },
    ["@lsp.type.modifier"] = { link = "TSTypeQualifier" },
    ["@lsp.type.namespace"] = { link = "TSNamespace" },
    ["@lsp.type.number"] = { link = "TSNumber" },
    ["@lsp.type.operator"] = { link = "TSOperator" },
    ["@lsp.type.parameter"] = { link = "TSParameter" },
    ["@lsp.type.property"] = { link = "TSProperty" },
    ["@lsp.type.regexp"] = { link = "TSStringRegex" },
    ["@lsp.type.string"] = { link = "TSString" },
    ["@lsp.type.struct"] = { link = "TSType" },
    ["@lsp.type.type"] = { link = "TSType" },
    ["@lsp.type.typeParameter"] = { link = "TSTypeDefinition" },
    ["@lsp.type.variable"] = { link = "TSVariable" },
  }

  g.LspReferenceText = { link = "CurrentWord" }
  g.LspReferenceRead = { link = "CurrentWord" }
  g.LspReferenceWrite = { link = "CurrentWord" }
  g.LspInlayHint = { link = "InlayHints" }
  g.LspCodeLens = { link = "VirtualTextInfo" }
  g.LspCodeLensSeparator = { link = "VirtualTextHint" }
  g.LspSignatureActiveParameter = { link = "Search" }

  return g
end

return M
