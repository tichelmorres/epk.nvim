local M = {}

function M.highlights(c)
    local fg, bg = c.foreground, c.background
    return {
        --------------------------------------------------------------- nvim-cmp
        CmpItemAbbr = { fg = fg },
        CmpItemAbbrMatch = { fg = c.blue, bold = true },
        CmpItemAbbrMatchFuzzy = { fg = c.blue, bold = true },
        CmpItemAbbrDeprecated = { fg = c.blue, strikethrough = true },
        CmpItemKind = { fg = c.blue },
        CmpItemMenu = { fg = c.blue },
        CmpGhostText = { fg = c.blue },

        --------------------------------------------------------------- blink.cmp
        BlinkCmpMenu = { fg = fg, bg = bg },
        BlinkCmpMenuBorder = { fg = c.blue, bg = bg },
        BlinkCmpMenuSelection = { fg = fg, bg = c.cyan },
        BlinkCmpScrollBarThumb = { bg = c.purple },
        BlinkCmpScrollBarGutter = { bg = c.cyan },
        BlinkCmpLabel = { fg = fg },
        BlinkCmpLabelMatch = { fg = c.blue, bold = true },
        BlinkCmpLabelDetail = { fg = c.blue },
        BlinkCmpLabelDescription = { fg = c.blue },
        BlinkCmpLabelDeprecated = { fg = c.blue, strikethrough = true },
        BlinkCmpKind = { fg = c.blue },
        BlinkCmpSource = { fg = c.blue },
        BlinkCmpGhostText = { fg = c.blue },
        BlinkCmpDoc = { fg = fg, bg = bg },
        BlinkCmpDocBorder = { fg = c.blue, bg = bg },
        BlinkCmpSignatureHelp = { fg = fg, bg = bg },
        BlinkCmpSignatureHelpBorder = { fg = c.blue, bg = bg },
        BlinkCmpSignatureHelpActiveParameter = { bold = true, underline = true },
    }
end

return M
