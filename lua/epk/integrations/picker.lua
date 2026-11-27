local M = {}

function M.highlights(c)
    local fg, bg = c.foreground, c.background
    return {
        --------------------------------------------------------------- snacks
        SnacksBackdrop = { bg = bg },
        SnacksNormal = { fg = fg, bg = bg },
        SnacksNormalNC = { fg = fg, bg = bg },
        SnacksPicker = { fg = fg, bg = bg },
        SnacksPickerBox = { fg = fg, bg = bg },
        SnacksPickerBorder = { fg = c.blue, bg = bg },
        SnacksPickerTitle = { fg = c.purple, bold = true },
        SnacksPickerListCursorLine = { bg = c.cyan },
        SnacksPickerMatch = { fg = c.blue, bold = true },
        SnacksPickerDir = { fg = c.blue },
        SnacksPickerDirectory = { fg = c.purple, bold = true },
        SnacksPickerGitStatusUntracked = { fg = c.pink },

        --------------------------------------------------------------- telescope
        TelescopeNormal = { fg = fg, bg = bg },
        TelescopeBorder = { fg = c.blue, bg = bg },
        TelescopeTitle = { fg = c.purple, bold = true },
        TelescopePromptPrefix = { fg = c.purple, bold = true },
        TelescopeSelection = { bg = c.cyan },
        TelescopeSelectionCaret = { fg = c.purple, bg = c.cyan },
        TelescopeMultiSelection = { fg = c.purple },
        TelescopeMatching = { fg = c.blue, bold = true },

        --------------------------------------------------------------- which-key
        WhichKey = { fg = c.purple, bold = true },
        WhichKeyDesc = { fg = fg },
        WhichKeyGroup = { fg = c.green },
        WhichKeySeparator = { fg = c.blue },
    }
end

return M
