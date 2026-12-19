-- "vscode" style: syntax colors follow sainnhe/gruvbox-material-vscode (the
-- default, non-colorful variant) as closely as Tree-sitter captures allow.
-- Only syntax groups are touched; the editor UI keeps the original look.
--
-- Generic scheme (from the VSCode theme):
--   red     keywords, control flow, function/class/enum keywords
--   orange  operators, modifiers/storage (const, static, pub), HTML tags
--   yellow  strings, characters, attribute names
--   green   functions, escapes, interpolation, regex-free string specials
--   aqua    imports, modules/namespaces, annotations, labels, preprocessor
--   blue    types and classes
--   purple  numbers, booleans, this/self/null, builtin constants, macros
--   fg      variables, parameters, properties, punctuation, brackets
--   grey1   comments
-- Language specific deltas (strings green in HTML/CSS/JSON/YAML/TOML/SQL/shell,
-- C members aqua, TypeScript types aqua, ...) follow below.
local M = {}

local function link(g, names, target)
  for _, name in ipairs(names) do
    g[name] = { link = target }
  end
end

-- Apply `target` to a capture for each language in `langs` ("@string" + "json").
local function for_langs(g, capture, langs, target)
  for _, lang in ipairs(langs) do
    g[capture .. "." .. lang] = { link = target }
  end
end

function M.apply(g, c, o)
  -- Generic assignments ----------------------------------------------------------
  link(g, {
    "Keyword", "Statement", "Conditional", "Repeat", "Exception", "Typedef", "Debug",
    "TSKeyword", "TSKeywordFunction", "TSKeywordReturn", "TSKeywordOperator", "TSConditional", "TSRepeat",
    "TSException", "TSDebug",
    "@keyword", "@keyword.function", "@keyword.return", "@keyword.conditional", "@keyword.repeat",
    "@keyword.exception", "@keyword.operator", "@keyword.type", "@keyword.debug", "@keyword.coroutine",
    "@conditional", "@repeat", "@exception", "@debug",
  }, "Red")

  link(g, {
    "StorageClass", "Operator", "Tag",
    "TSStorageClass", "TSStorageClassLifetime", "TSTypeQualifier", "TSOperator", "TSTag",
    "@keyword.modifier", "@keyword.storage", "@storageclass", "@storageclass.lifetime", "@type.qualifier",
    "@operator", "@tag", "@tag.builtin", "@keyword.conditional.ternary",
  }, "Orange")

  link(g, {
    "String", "Character",
    "TSString", "TSCharacter", "TSStringRegex", "TSStringSpecial", "TSTagAttribute", "TSLiteral",
    "@string", "@string.documentation", "@string.regex", "@string.regexp", "@string.special",
    "@string.special.symbol", "@string.special.url", "@string.special.uri", "@character", "@tag.attribute",
  }, "Yellow")

  link(g, {
    "Function", "SpecialChar",
    "TSFunction", "TSFunctionCall", "TSFuncBuiltin", "TSMethod", "TSMethodCall", "TSStringEscape",
    "TSCharacterSpecial", "TSPunctSpecial",
    "@function", "@function.call", "@function.builtin", "@function.method", "@function.method.call",
    "@method", "@method.call", "@string.escape", "@character.special", "@punctuation.special",
  }, "Green")

  link(g, {
    "Include", "Define", "PreProc", "PreCondit", "Label",
    "TSInclude", "TSDefine", "TSPreProc", "TSNamespace", "TSAnnotation", "TSAttribute", "TSLabel",
    "@include", "@define", "@preproc", "@keyword.import", "@keyword.directive", "@keyword.directive.define",
    "@module", "@module.builtin", "@namespace", "@attribute", "@attribute.builtin", "@annotation", "@label",
  }, "Aqua")

  link(g, {
    "Type", "Structure",
    "TSType", "TSTypeBuiltin", "TSTypeDefinition", "TSConstructor",
    "@type", "@type.builtin", "@type.definition", "@constructor",
  }, "Blue")

  link(g, {
    "Number", "Float", "Boolean", "Constant", "Macro",
    "TSNumber", "TSFloat", "TSBoolean", "TSConstBuiltin", "TSConstMacro", "TSFuncMacro", "TSVariableBuiltin",
    "@number", "@number.float", "@float", "@boolean", "@constant.builtin", "@constant.macro",
    "@function.macro", "@variable.builtin", "@variable.parameter.builtin",
  }, "Purple")

  link(g, {
    "Identifier", "Delimiter",
    "TSVariable", "TSParameter", "TSParameterReference", "TSField", "TSProperty", "TSConstant", "TSSymbol",
    "TSPunctBracket", "TSPunctDelimiter", "TSTagDelimiter", "TSNone", "TSText",
    "@variable", "@variable.parameter", "@parameter", "@parameter.reference", "@variable.member", "@field",
    "@property", "@constant", "@symbol", "@punctuation.bracket", "@punctuation.delimiter",
    "@tag.delimiter",
  }, "Fg")

  g.Special = { link = "Fg" }

  -- Markdown links: URL green underlined, titles purple (as in VSCode) --------------
  g["@markup.link.url"] = { fg = c.green, underline = true }
  g["@markup.link"] = { link = "Purple" }
  g["@markup.link.label"] = { link = "Purple" }
  g["@markup.list"] = { link = "Red" }
  g["@markup.raw"] = { link = "Green" }
  g["@markup.raw.block"] = { link = "Yellow" } -- the fence itself
  g["@label.markdown"] = { link = "Yellow" } -- fenced code language

  -- LSP semantic tokens (from the VSCode theme's semanticTokenColors) ---------------
  link(g, { "@lsp.type.operatorOverload", "@lsp.type.memberOperatorOverload" }, "Orange")
  for _, ft in ipairs({ "typescript", "typescriptreact" }) do
    g["@lsp.type.class." .. ft] = { link = "Aqua" }
    g["@lsp.type.interface." .. ft] = { link = "Aqua" }
    g["@lsp.type.enum." .. ft] = { link = "Purple" }
    g["@lsp.type.enumMember." .. ft] = { link = "Blue" }
    g["@lsp.type.namespace." .. ft] = { link = "Purple" }
  end
  for _, ft in ipairs({ "javascript", "javascriptreact", "typescript", "typescriptreact" }) do
    g["@lsp.typemod.variable.defaultLibrary." .. ft] = { link = "Purple" }
    g["@lsp.typemod.property.defaultLibrary." .. ft] = { link = "Purple" }
  end
  g["@lsp.type.class.python"] = { link = "Aqua" }
  g["@lsp.type.module.python"] = { link = "Blue" }
  g["@lsp.typemod.variable.defaultLibrary.python"] = { link = "Purple" }
  g["@lsp.type.macro.rust"] = { link = "Aqua" }
  g["@lsp.type.namespace.rust"] = { link = "Purple" }
  g["@lsp.type.selfKeyword.rust"] = { link = "Purple" }
  -- Generic semantic tokens must agree with the colors above.
  link(g, { "@lsp.type.namespace", "@lsp.type.module" }, "Aqua")
  link(g, { "@lsp.type.enumMember", "@lsp.type.property", "@lsp.type.parameter", "@lsp.type.variable" }, "Fg")
  link(g, { "@lsp.type.decorator" }, "Aqua")
  link(g, { "@lsp.type.macro" }, "Purple")

  -- Language specific deltas ---------------------------------------------------------
  -- Strings are green (not yellow) in markup, stylesheets, data and shell languages.
  local green_string = {
    "html", "xml", "css", "scss", "less", "json", "jsonc", "json5", "yaml", "toml", "sql",
    "bash", "sh", "zsh", "fish", "dockerfile", "ini", "gitconfig",
  }
  for _, capture in ipairs({ "@string", "@string.documentation", "@character" }) do
    for_langs(g, capture, green_string, "Green")
  end

  -- C and C++: preprocessor is red, members aqua, calls are plain text.
  local c_like = { "c", "cpp" }
  for _, capture in ipairs({ "@keyword.import", "@keyword.directive", "@keyword.directive.define", "@preproc", "@include", "@define" }) do
    for_langs(g, capture, c_like, "Red")
  end
  for _, capture in ipairs({ "@variable.member", "@property", "@field" }) do
    for_langs(g, capture, c_like, "Aqua")
  end
  for _, capture in ipairs({ "@function.call", "@function.method.call", "@method.call" }) do
    for_langs(g, capture, c_like, "Fg")
  end

  -- Python: imports purple, True/False/None aqua, decorator names read as functions.
  g["@keyword.import.python"] = { link = "Purple" }
  g["@include.python"] = { link = "Purple" }
  g["@boolean.python"] = { link = "Aqua" }
  g["@constant.builtin.python"] = { link = "Aqua" }
  g["@attribute.python"] = { link = "Green" }

  -- Lua: nil/true/false are aqua.
  g["@boolean.lua"] = { link = "Aqua" }
  g["@constant.builtin.lua"] = { link = "Aqua" }

  -- Go: import and package keywords purple, package names aqua, nil/true/false purple.
  -- (The original theme overrides several of these for Go; undo that here.)
  g["@keyword.import.go"] = { link = "Purple" }
  g["@include.go"] = { link = "Purple" }
  for _, name in ipairs({ "@module.go", "@namespace.go", "@lsp.type.namespace.go" }) do
    g[name] = { link = "Aqua" }
  end
  for _, name in ipairs({ "@constant.builtin.go", "@lsp.typemod.variable.defaultLibrary.go" }) do
    g[name] = { link = "Purple" }
  end

  -- JavaScript and TypeScript.
  for _, ft in ipairs({ "typescript", "tsx" }) do
    g["@type." .. ft] = { link = "Aqua" }
    g["@keyword.import." .. ft] = { link = "Purple" }
    g["@include." .. ft] = { link = "Purple" }
    g["@punctuation.special." .. ft] = { link = "Green" } -- template literal ${ }
  end

  -- Rust: attributes purple (including the leading #), macros aqua, `use` red.
  g["@attribute.rust"] = { link = "Purple" }
  g["@punctuation.special.rust"] = { link = "Purple" }
  g["@function.macro.rust"] = { link = "Aqua" }
  g["@keyword.import.rust"] = { link = "Red" }
  g["@include.rust"] = { link = "Red" }
  g["@module.rust"] = { link = "Fg" }

  -- Java: import/package red, properties aqua, annotations purple.
  g["@keyword.import.java"] = { link = "Red" }
  g["@include.java"] = { link = "Red" }
  g["@variable.member.java"] = { link = "Aqua" }
  g["@attribute.java"] = { link = "Purple" }

  -- Data and config languages: keys.
  g["@property.json"] = { link = "Orange" }
  g["@property.jsonc"] = { link = "Orange" }
  g["@property.yaml"] = { link = "Orange" }
  g["@property.toml"] = { link = "Orange" }
  g["@boolean.toml"] = { link = "Blue" }
  g["@operator.toml"] = { link = "Green" }

  -- CSS: property names aqua, tag selectors purple, class selectors red,
  -- pseudo-classes yellow.
  for _, ft in ipairs({ "css", "scss" }) do
    g["@property." .. ft] = { link = "Aqua" }
    g["@tag." .. ft] = { link = "Purple" }
    g["@type." .. ft] = { link = "Red" }
    g["@attribute." .. ft] = { link = "Yellow" }
  end

  -- Shell: variables ($NAME) purple, function names yellow.
  g["@variable.bash"] = { link = "Purple" }
  g["@constant.bash"] = { link = "Purple" }
  g["@punctuation.special.bash"] = { link = "Purple" }
  g["@keyword.directive.bash"] = { link = "Grey" } -- shebang
  g["@function.bash"] = { link = "Yellow" }
  g["@function.call.bash"] = { link = "Yellow" }
  g["@function.builtin.bash"] = { link = "Yellow" }

  return g
end

return M
