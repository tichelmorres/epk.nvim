local M = {}

function M.highlights(c, config)
    local fg, bg = c.foreground, c.background
    local it = config.italics

    return {
        --------------------------------------------------------------- variables
        ["@variable"] = { fg = fg, italic = it.variables or false },
        ["@variable.builtin"] = { fg = c.red },
        ["@variable.parameter"] = { fg = fg },
        ["@variable.parameter.builtin"] = { fg = fg },
        ["@variable.member"] = { fg = fg },
        ["@property"] = { fg = fg },

        --------------------------------------------------------------- constants
        ["@constant"] = { fg = c.pink },
        ["@constant.builtin"] = { fg = c.pink },
        ["@constant.macro"] = { fg = c.purple },
        ["@string"] = { fg = c.pink, italic = it.strings or false },
        ["@string.documentation"] = { fg = c.blue },
        ["@string.regexp"] = { fg = c.purple },
        ["@string.escape"] = { fg = c.purple },
        ["@string.special"] = { fg = c.pink },
        ["@string.special.symbol"] = { fg = c.pink },
        ["@string.special.path"] = { fg = c.pink },
        ["@string.special.url"] = { fg = c.blue, underline = true },
        ["@character"] = { fg = c.pink },
        ["@character.special"] = { fg = c.purple },
        ["@number"] = { fg = c.pink },
        ["@number.float"] = { fg = c.pink },
        ["@boolean"] = { fg = c.pink },

        --------------------------------------------------------------- types
        ["@type"] = { fg = c.green },
        ["@type.builtin"] = { fg = c.green },
        ["@type.definition"] = { fg = c.green },
        ["@type.qualifier"] = { fg = c.red },
        ["@constructor"] = { fg = c.green },
        ["@module"] = { fg = fg },
        ["@module.builtin"] = { fg = c.red },
        ["@attribute"] = { fg = c.purple },
        ["@attribute.builtin"] = { fg = c.purple },
        ["@label"] = { fg = fg },

        --------------------------------------------------------------- functions
        ["@function"] = { fg = fg, italic = it.functions or false },
        ["@function.builtin"] = { fg = c.red },
        ["@function.call"] = { fg = fg, italic = it.functions or false },
        ["@function.macro"] = { fg = c.purple },
        ["@function.method"] = { fg = fg },
        ["@function.method.call"] = { fg = fg },

        --------------------------------------------------------------- keywords
        ["@keyword"] = { fg = c.red, italic = it.keywords or false },
        ["@keyword.directive"] = { fg = c.purple },
        ["@keyword.directive.define"] = { fg = c.purple },
        ["@operator"] = { fg = fg },

        --------------------------------------------------------------- punctuation
        ["@punctuation"] = { fg = fg },
        ["@punctuation.delimiter"] = { fg = fg },
        ["@punctuation.bracket"] = { fg = fg },
        ["@punctuation.special"] = { fg = fg },

        --------------------------------------------------------------- comments
        ["@comment"] = { fg = c.blue, italic = it.comments or false },
        ["@comment.documentation"] = { fg = c.blue, italic = it.comments or false },
        ["@comment.error"] = { fg = c.red, bold = true },
        ["@comment.warning"] = { fg = c.pink, bold = true },
        ["@comment.todo"] = { fg = c.red, bold = true },
        ["@comment.note"] = { fg = c.green, bold = true },

        --------------------------------------------------------------- markup
        ["@markup"] = { fg = fg },
        ["@markup.strong"] = { bold = true },
        ["@markup.italic"] = { italic = true },
        ["@markup.strikethrough"] = { strikethrough = true },
        ["@markup.underline"] = { underline = true },
        ["@markup.heading"] = { fg = c.purple, bold = true },
        ["@markup.heading.1"] = { fg = c.purple, bold = true },
        ["@markup.heading.2"] = { fg = c.purple, bold = true },
        ["@markup.heading.3"] = { fg = c.purple, bold = true },
        ["@markup.heading.4"] = { fg = c.purple, bold = true },
        ["@markup.heading.5"] = { fg = c.purple, bold = true },
        ["@markup.heading.6"] = { fg = c.purple, bold = true },
        ["@markup.quote"] = { fg = c.blue },
        ["@markup.math"] = { fg = c.green },
        ["@markup.link"] = { fg = c.purple, underline = true },
        ["@markup.link.label"] = { fg = c.purple, underline = true },
        ["@markup.link.url"] = { fg = c.blue, underline = true },
        ["@markup.raw"] = { fg = c.green },
        ["@markup.raw.block"] = { fg = c.green },
        ["@markup.list"] = { fg = c.blue },
        ["@markup.list.checked"] = { fg = c.green, bold = true },
        ["@markup.list.unchecked"] = { fg = c.red, bold = true },
        ["@punctuation.special.markdown"] = { fg = c.blue },
        ["@punctuation.delimiter.markdown_inline"] = { fg = c.blue },

        --------------------------------------------------------------- diff
        ["@diff.plus"] = { fg = c.green },
        ["@diff.minus"] = { fg = c.red },
        ["@diff.delta"] = { fg = c.purple },

        --------------------------------------------------------------- markup languages
        ["@tag"] = { fg = c.red },
        ["@tag.builtin"] = { fg = c.red },
        ["@tag.attribute"] = { fg = fg },
        ["@tag.delimiter"] = { fg = fg },

        --------------------------------------------------------------- C-family
        ["@keyword.import.c"] = { fg = c.purple },
        ["@keyword.import.cpp"] = { fg = c.purple },

        --------------------------------------------------------------- semantic tokens
        ["@lsp.type.comment"] = {},
        ["@lsp.mod.deprecated"] = { strikethrough = true },
    }
end

return M
