-- Token color customizations matching VSCode settings
local M = {}

function M.setup()
  local highlights = {
    -- Comments (#6d6d86)
    Comment = { fg = "#6d6d86" },
    ["@comment"] = { fg = "#6d6d86" },
    ["@comment.documentation"] = { fg = "#6d6d86" },
    ["@comment.line"] = { fg = "#6d6d86" },
    ["@comment.block"] = { fg = "#6d6d86" },
    ["@lsp.type.comment"] = { fg = "#6d6d86" },

    -- Strings (#67ebd5)
    String = { fg = "#67ebd5" },
    Character = { fg = "#67ebd5" },
    ["@string"] = { fg = "#67ebd5" },
    ["@string.regex"] = { fg = "#67ebd5" },
    ["@string.escape"] = { fg = "#67ebd5" },
    ["@string.special"] = { fg = "#67ebd5" },
    ["@character"] = { fg = "#67ebd5" },
    ["@lsp.type.string"] = { fg = "#67ebd5" },

    -- Functions (#fce6ae)
    Function = { fg = "#fce6ae" },
    ["@function"] = { fg = "#fce6ae" },
    ["@function.builtin"] = { fg = "#fce6ae" },
    ["@function.call"] = { fg = "#fce6ae" },
    ["@function.macro"] = { fg = "#fce6ae" },
    ["@method"] = { fg = "#fce6ae" },
    ["@method.call"] = { fg = "#fce6ae" },
    ["@lsp.type.function"] = { fg = "#fce6ae" },
    ["@lsp.type.method"] = { fg = "#fce6ae" },
    ["@lsp.type.macro"] = { fg = "#fce6ae" },

    -- Variables (#ffffff)
    Identifier = { fg = "#ffffff" },
    Variable = { fg = "#ffffff" },
    ["@variable"] = { fg = "#ffffff" },
    ["@variable.builtin"] = { fg = "#ffffff" },
    ["@variable.parameter"] = { fg = "#ffffff" },
    ["@variable.member"] = { fg = "#ffffff" },
    ["@property"] = { fg = "#ffffff" },
    ["@lsp.type.variable"] = { fg = "#ffffff" },
    ["@lsp.type.parameter"] = { fg = "#ffffff" },
    ["@lsp.type.property"] = { fg = "#ffffff" },

    -- Types (#61b8ff)
    Type = { fg = "#61b8ff" },
    Typedef = { fg = "#61b8ff" },
    Structure = { fg = "#61b8ff" },
    ["@type"] = { fg = "#61b8ff" },
    ["@type.builtin"] = { fg = "#61b8ff" },
    ["@type.definition"] = { fg = "#61b8ff" },
    ["@type.qualifier"] = { fg = "#61b8ff" },
    ["@structure"] = { fg = "#61b8ff" },
    ["@lsp.type.type"] = { fg = "#61b8ff" },
    ["@lsp.type.class"] = { fg = "#61b8ff" },
    ["@lsp.type.struct"] = { fg = "#61b8ff" },
    ["@lsp.type.enum"] = { fg = "#61b8ff" },
    ["@lsp.type.typeAlias"] = { fg = "#61b8ff" },
    ["@lsp.type.typedef"] = { fg = "#61b8ff" },

    -- Keywords (#61b8ff) & Preprocessor
    Keyword = { fg = "#61b8ff" },
    Statement = { fg = "#61b8ff" },
    Operator = { fg = "#61b8ff" },
    PreProc = { fg = "#61b8ff" },
    PreCondit = { fg = "#61b8ff" },
    Include = { fg = "#61b8ff" },
    Define = { fg = "#61b8ff" },
    Macro = { fg = "#61b8ff" },
    ["@keyword"] = { fg = "#61b8ff" },
    ["@keyword.operator"] = { fg = "#61b8ff" },
    ["@keyword.directive"] = { fg = "#61b8ff" },
    ["@keyword.import"] = { fg = "#61b8ff" },
    ["@lsp.type.keyword"] = { fg = "#61b8ff" },

    -- C++ Preprocessor / Typedef / Using directives (#61b8ff)
    ["@keyword.directive.cpp"] = { fg = "#61b8ff" },
    ["@keyword.import.cpp"] = { fg = "#61b8ff" },
    ["@property.cpp"] = { fg = "#61b8ff" },

    -- Control Keywords (#C688C1) (if, else, for, while, return, switch, case, break, etc.)
    Conditional = { fg = "#C688C1" },
    Repeat = { fg = "#C688C1" },
    Label = { fg = "#C688C1" },
    Exception = { fg = "#C688C1" },
    ["@keyword.conditional"] = { fg = "#C688C1" },
    ["@keyword.repeat"] = { fg = "#C688C1" },
    ["@keyword.return"] = { fg = "#C688C1" },
    ["@keyword.exception"] = { fg = "#C688C1" },

    -- Modifiers: const, static, pragma (#c792ea)
    StorageClass = { fg = "#c792ea" },
    ["@keyword.modifier"] = { fg = "#c792ea" },
    ["@keyword.modifier.cpp"] = { fg = "#c792ea" },
    ["@type.qualifier.cpp"] = { fg = "#c792ea" },
    ["@attribute"] = { fg = "#c792ea" },

    -- Numbers & Constants (#ff9c6b)
    Number = { fg = "#ff9c6b" },
    Float = { fg = "#ff9c6b" },
    Boolean = { fg = "#ff9c6b" },
    Constant = { fg = "#ff9c6b" },
    ["@number"] = { fg = "#ff9c6b" },
    ["@float"] = { fg = "#ff9c6b" },
    ["@boolean"] = { fg = "#ff9c6b" },
    ["@constant"] = { fg = "#ff9c6b" },
    ["@lsp.type.number"] = { fg = "#ff9c6b" },

    -- Punctuation Separator (#ffffff, bold)
    Delimiter = { fg = "#ffffff", bold = true },
    ["@punctuation.delimiter"] = { fg = "#ffffff", bold = true },
    ["@punctuation.separator"] = { fg = "#ffffff", bold = true },
  }

  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M
