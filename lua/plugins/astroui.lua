-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- AstroUI provides the basis for configuring the AstroNvim User Interface
-- Configuration documentation can be found with `:h astroui`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

------------------
-- UI GIT (LSP) --
------------------
-- -- shades
-- local sComment = "#696C76"
-- local sCommentDoc = "#898C96" -- extra
-- local sText = "#ADB0BB"
-- local sModule = "#CDD0DB" -- extra
-- local sRed = "#D16969"
-- local sPink = "#C586C0"
-- local sBlue = "#569CD6"
-- local sCyan = "#4EC9B0"
-- local sGreen = "#87C05F"
-- local sYellow = "#DCDCAA"
-- local sOrange = "#D7BA7D"
-- -- extra
-- local sBrown = "#CE9178"
-- local sViolet = "#8994EF" -- extra
-- -- local sViolet = "#A882FF" -- extra

-- shades
local sComment = "#5D636F"
local sCommentDoc = "#878E98" -- extra
local sText = "#ABB2BF"
local sModule = "#C8CCD4" -- extra
local sRed = "#E06C75"
local sPink = "#C678DD"
local sBlue = "#61AFEF"
local sCyan = "#56B6C2"
local sGreen = "#98C379"
local sYellow = "#E5C07B"
local sOrange = "#D19A66"
-- extra
local sBrown = "#DE8C92"
local sViolet = "#8994EF" -- extra
-- local sViolet = "#A882FF" -- extra

---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    -- change colorscheme
    colorscheme = "astrodark",
    -- AstroUI allows you to easily modify highlight groups easily for any and all colorschemes
    highlights = {
      init = {},
      astrodark = {
        ------------------
        -- UI GIT (LSP) --
        ------------------
        --
        GitSignsAdd = { fg = "#27a657" },
        GitSignsChange = { fg = "#d3b020" },
        GitSignsDelete = { fg = "#e06c76" },
        --
        ---------------------------
        -- SEMANTIC TOKENS (LSP) --
        ---------------------------
        --
        ["@lsp.mod.mutable"] = { underline = true },
        ["@lsp.typemod.comment.documentation"] = { fg = sCommentDoc },
        ["@lsp.typemod.method.trait"] = { bold = true },
        ["@lsp.typemod.macro.defaultLibrary"] = { fg = sBrown },
        --
        ["@lsp.type.enum"] = { fg = sCyan, italic = true },
        ["@lsp.typemod.enum"] = { link = "@lsp.type.enum" },
        ["@lsp.type.enumMember"] = { fg = sRed, italic = true },
        ["@lsp.typemod.enumMember"] = { link = "@lsp.type.enumMember" },
        ["@lsp.typemod.enumMember.defaultLibrary"] = { link = "@lsp.type.enumMember" },
        --
        ["@lsp.type.function.rust"] = { fg = sBlue },
        ["@lsp.typemod.function.associated"] = { link = "@lsp.type.function.rust" },
        ["@lsp.typemod.function.defaultLibrary.rust"] = { link = "@lsp.type.function.rust" },
        --
        -----------------------------
        -- TREESITTER TOKENS (LSP) --
        -----------------------------
        --
        -- identifiers
        ["@variable"] = { fg = sText },
        ["@variable.builtin"] = { fg = sPink, italic = true },
        ["@variable.parameter"] = { fg = sOrange },
        ["@variable.parameter.builtin"] = { link = "@variable.parameter" },
        ["@variable.member"] = { link = "@property" },
        --
        ["@constant"] = { fg = sYellow },
        ["@constant.builtin"] = { link = "@constant" },
        ["@constant.macro"] = { link = "@constant" },
        --
        ["@module"] = { fg = sModule },
        ["@module.builtin"] = { link = "@module" },
        ["@label"] = { fg = sBlue },
        --
        -- literals
        ["@string"] = { fg = sGreen },
        ["@string.documentation"] = { link = "@string" },
        ["@string.regexp"] = { fg = sBrown }, -- TODO: try this example `const js_pattern = /hello\nworld/;`
        ["@string.escape"] = { fg = sCommentDoc },
        ["@string.special"] = { fg = sOrange },
        ["@string.special.symbol"] = { link = "@string.special" },
        ["@string.special.url"] = { link = "@markup.link.url" },
        ["@string.special.path"] = { fg = sGreen, underline = true },
        --
        ["@character"] = { link = "@string" },
        ["@character.special"] = { link = "@string.special" },
        --
        ["@number"] = { fg = sViolet },
        ["@number.float"] = { link = "@number" },
        ["@boolean"] = { link = "@number" },
        --
        -- types
        ["@type"] = { fg = sCyan },
        ["@type.builtin"] = { link = "@type" },
        ["@type.definition"] = { link = "@type" },
        --
        ["@attribute"] = { link = "@function" },
        ["@attribute.builtin"] = { link = "@attribute" },
        ["@property"] = { fg = sRed },
        --
        -- function
        ["@function"] = { fg = sBlue },
        ["@function.builtin"] = { link = "@function" },
        ["@function.call"] = { link = "@function" },
        ["@function.macro"] = { fg = sBrown },
        --
        ["@function.method"] = { fg = sBlue, italic = true },
        ["@function.method.call"] = { link = "@function.method" },
        --
        ["@constructor"] = { link = "@function" },
        ["@operator"] = { link = "@keyword" },
        --
        -- keyword
        ["@keyword"] = { fg = sPink },
        ["@keyword.coroutine"] = { link = "@keyword" },
        ["@keyword.function"] = { link = "@keyword" },
        ["@keyword.operator"] = { link = "@keyword" },
        ["@keyword.import"] = { link = "@keyword" },
        ["@keyword.type"] = { link = "@keyword" },
        ["@keyword.modifier"] = { link = "@keyword" },
        ["@keyword.repeat"] = { link = "@keyword" },
        ["@keyword.return"] = { link = "@keyword" },
        ["@keyword.debug"] = { link = "@keyword" },
        ["@keyword.exception"] = { link = "@keyword" },
        --
        ["@keyword.conditional"] = { link = "@keyword" },
        ["@keyword.conditional.ternary"] = { link = "@keyword" },
        --
        ["@keyword.directive"] = { link = "@keyword" },
        ["@keyword.directive.define"] = { link = "@keyword" },
        --
        -- punctuation
        ["@punctuation.delimiter"] = { link = "@punctuation.bracket" },
        ["@punctuation.bracket"] = { fg = sText },
        ["@punctuation.special"] = { fg = sOrange },
        ["@punctuation.bracket.php"] = { link = "@punctuation.bracket" },
        --
        -- comment
        ["@comment"] = { fg = sComment },
        ["@comment.documentation"] = { fg = sCommentDoc },
        --
        -- ["@comment.error"] = { fg = color.syntax.red },
        -- ["@comment.warning"] = { fg = color.syntax.yellow },
        -- ["@comment.todo"] = { fg = color.syntax.blue },
        -- ["@comment.note"] = { fg = color.syntax.cyan },
        -- ["@comment.hint"] = { fg = color.syntax.cyan }, -- this is not in `:help treesitter`
        -- ["@comment.info"] = { fg = color.syntax.cyan }, -- this is not in `:help treesitter`
        --
        -- markup
        -- ["@markup.strong"] = { fg = color.syntax.orange, bold = true },
        -- ["@markup.italic"] = { fg = color.syntax.blue, italic = true },
        -- ["@markup.strikethrough"] = { fg = color.syntax.text, strikethrough = true },
        -- ["@markup.underline"] = { fg = color.syntax.text, underline = true },
        --
        -- ["@markup.heading"] = { fg = color.syntax.red },
        -- ["@markup.heading.1.markdown"] = { fg = color.syntax.red },
        -- ["@markup.heading.2.markdown"] = { fg = color.syntax.red },
        -- ["@markup.heading.3.markdown"] = { fg = color.syntax.red },
        -- ["@markup.heading.4.markdown"] = { fg = color.syntax.red },
        -- ["@markup.heading.5.markdown"] = { fg = color.syntax.red },
        -- ["@markup.heading.6.markdown"] = { fg = color.syntax.red },
        --
        -- ["@markup.quote"] = { fg = color.syntax.blue, italic = true },
        -- ["@markup.math"] = { fg = color.syntax.blue },
        -- ["@markup.environment"] = { fg = color.syntax.orange },
        --
        -- ["@markup.link"] = { fg = color.syntax.yellow },
        -- ["@markup.link.label"] = { fg = color.syntax.cyan },
        ["@markup.link.url"] = { fg = sBlue, italic = true, underline = true },
        --
        ["@markup.raw"] = { fg = sText, bg = "#272c34" },
        -- ["@markup.raw.block"] = { fg = color.syntax.text },
        --
        -- ["@markup.list"] = { fg = color.syntax.blue },
        -- ["@markup.list.markdown"] = { fg = color.syntax.blue },
        -- ["@markup.list.checked"] = { fg = color.syntax.cyan, bold = true },
        -- ["@markup.list.unchecked"] = { fg = color.syntax.blue, bold = true },
        --
        -- ["@diff.plus"] = "DiffAdded",
        -- ["@diff.minus"] = "DiffDelete",
        -- ["@diff.delta"] = "DiffChange",
        --
        ["@tag"] = { link = "@function" },
        ["@tag.builtin"] = { link = "@tag" },
        ["@tag.attribute"] = { link = "@parameter" },
        ["@tag.delimiter"] = { link = "@punctuation.bracket" },
        --
        -- -- None-highlighting captures
        -- -- ["@none"] = {},
        -- -- ["@conceal"] = {},
        --
        -- -- ["@spell"] = {},
        -- -- ["@nospell"] = {},
        --
        -- -----------------------
        -- -- Language Specific --
        -- -----------------------
        --
        -- cpp
        ["@property.cpp"] = { link = "@property" },
        --
        -- css
        ["@number.css"] = { link = "@number" },
        ["@property.css"] = { link = "@property" },
        ["@property.class.css"] = { link = "@tag.attribute" },
        ["@property.id.css"] = { link = "@property.class.css" },
        ["@string.plain.css"] = { link = "@string" },
        ["@type.tag.css"] = { link = "@tag" },
        ["@type.css"] = { link = "@type" },
        --
        -- json
        ["@label.json"] = { link = "@property" },
        --
        -- lua
        ["@constructor.lua"] = { fg = sOrange },
        ["@variable.lua"] = { link = "@variable" },
        --
        -- PHP
        ["@type.qualifier.php"] = { link = "@keyword" },
        ["@function.method.php"] = { link = "@function.method" },
        ["@function.method.call.php"] = { link = "@function.method" },
        --
        -- Ruby
        ["@string.special.symbol.ruby"] = { link = "@string.special.symbol" },
        --
        -- rust
        ["@constant.rust"] = { link = "@constant" },
        ["@function.macro.rust"] = { link = "@function.macro" },
        ["@module.rust"] = { link = "@module" },
        ["@punctuation.special.rust"] = { link = "@punctuation.special" },
        ["@type.rust"] = { link = "@type" },
        --
        -- toml
        ["@property.toml"] = { link = "@property" },
        --
        -- typescript
        ["@type.qualifier.typescript"] = { link = "@keyword" },
        ["@constructor.typescript"] = { link = "@keyword" },
        --
        -- TSX (Typescript React)
        ["@constructor.tsx"] = { link = "@keyword" },
        ["@tag.attribute.tsx"] = { link = "@tag.attribute" },
        --
        -- yaml
        ["@field.yaml"] = { link = "@property" },
        --
        ------------
        -- LEGACY --
        ------------
        --
        -- ["@error"] = "Error",
        ["@string.regex"] = { link = "@string.regexp" },
        ["@float"] = { link = "@number" },
        ["@parameter"] = { link = "@variable.parameter" },
        ["@field"] = { link = "@property" },
        --
        ["@symbol"] = { link = "@string.special.symbol" },
        ["@namespace"] = { link = "@module" },
        ["@namespace.builtin"] = { link = "@module" },
        --
        -- ["@text"] = { fg = sText },
        -- ["@text.strong"] = { link = "@markup.strong" },
        -- ["@text.emphasis"] = { link = "@markup.italic" },
        -- ["@text.strike"] = { link = "@markup.strikethrough" },
        -- ["@text.underline"] = { link = "@markup.underline" },
        --
        -- ["@text.title"] = { link = "@markup.heading" },
        -- ["@text.title.1.markdown"] = { link = "@markup.heading.1.markdown" },
        -- ["@text.title.2.markdown"] = { link = "@markup.heading.2.markdown" },
        -- ["@text.title.3.markdown"] = { link = "@markup.heading.3.markdown" },
        -- ["@text.title.4.markdown"] = { link = "@markup.heading.4.markdown" },
        -- ["@text.title.5.markdown"] = { link = "@markup.heading.5.markdown" },
        --
        -- ["@text.quote"] = { link = "@markup.quote" },
        -- ["@text.math"] = { link = "@markup.math" },
        -- ["@text.environment"] = { link = "@markup.environment" },
        -- ["@text.environment.name"] = { link = "@markup.environment" },
        --
        -- ["@text.literal"] = { link = "@markup.raw" },
        -- ["@text.uri"] = { link = "@markup.link.url" },
        -- ["@text.reference"] = { link = "@markup.link" },
        --
        -- ["@text.todo"] = { link = "@comment.todo" },
        -- ["@text.note"] = { link = "@comment.hint" },
        -- ["@text.todo.note"] = { link = "@text.note" },
        -- ["@text.warning"] = { link = "@comment.warning" },
        -- ["@text.todo.warning"] = { link = "@text.warning" },
        -- ["@text.danger"] = { link = "@comment.error" },
        -- ["@text.todo.danger"] = { link = "@text.danger" },
        -- ["@text.unchecked"] = { link = "@markup.list.unchecked" },
        -- ["@text.todo.unchecked"] = { link = "@text.unchecked" },
        -- ["@text.checked"] = { link = "@markup.list.checked" },
        -- ["@text.todo.checked"] = { link = "@text.checked" },
        --
        -- ["@text.diff.add"] = { link = "@diff.plus" },
        -- ["@text.diff.delete"] = { link = "@diff.minus" },
        --
        ["@method"] = { link = "@function" },
        ["@method.call"] = { link = "@function.method" },
        --
        ["@keyword.export"] = { link = "@keyword" },
        ["@keyword.storage"] = { link = "@keyword" },
        ["@storageclass"] = { link = "@keyword" },
        ["@conditional"] = { link = "@keyword" },
        ["@conditional.ternary"] = { link = "@keyword" },
        --
        ["@repeat"] = { link = "@keyword" },
        ["@debug"] = { link = "@keyword" },
        ["@include"] = { link = "@keyword" },
        ["@exception"] = { link = "@keyword" },
        --
        ["@preproc"] = { link = "@keyword" },
        ["@define"] = { link = "@keyword" },
        --
        ["@type.qualifier"] = { link = "@type" },
        --
        -- semantic tokens
        ["@annotation"] = { fg = sYellow },
        ["@class"] = { fg = sCyan },
        ["@decorator"] = { fg = sOrange },
        ["@enum"] = { fg = sCyan, italic = true },
        ["@enumMember"] = { fg = sRed, italic = true },
        ["@event"] = { fg = sOrange },
        ["@interface"] = { fg = sCyan, bold = true },
        ["@modifier"] = { fg = sOrange },
        ["@regexp"] = { fg = sCyan },
        ["@struct"] = { link = "@type" },
        ["@typeParameter"] = { link = "@type" },
        --
        -----------------------
        -- Language Specific --
        -----------------------
        -- markdown
        -- ["@literal.markdown"] = { fg = color.syntax.green },
        -- ["@none.markdown"] = { fg = color.syntax.text },
        -- ["@punctuation.delimiter.markdown"] = { link = "@punctuation.delimiter" },
        -- ["@punctuation.special.markdown"] = { link = "@punctuation.special" },
        -- ["@title.markdown"] = { link = "@markup.heading" },
        --
        -- PHP
        ["@method.php"] = { link = "@function" },
        ["@method.call.php"] = { link = "@function" },
        --
        -- Ruby
        ["@symbol.ruby"] = { link = "@string.special.symbol" },
        --
        -- rust
        ["@namespace.rust"] = { link = "@module" },
      },
    },
    -- Icons can be configured throughout the interface
    icons = {
      -- configure the loading of the lsp in the status line
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
