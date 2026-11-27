local M = {}

function M.highlights(c)
    return {
        RainbowDelimiterRed = { fg = c.foreground },
        RainbowDelimiterYellow = { fg = c.purple },
        RainbowDelimiterBlue = { fg = c.green },
        RainbowDelimiterOrange = { fg = c.pink },
        RainbowDelimiterGreen = { fg = c.pink },
        RainbowDelimiterViolet = { fg = c.purple },
        RainbowDelimiterCyan = { fg = c.green },
    }
end

return M
