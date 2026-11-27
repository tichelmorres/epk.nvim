local M = {}

M.highlights = function(c)
    return {
        IblIndent = { fg = c.cyan },
        IblWhitespace = { fg = c.cyan },
        IblScope = { fg = c.purple },
    }
end

return M
