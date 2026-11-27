local M = {}

function M.highlights(c, config)
    local fg, bg = c.foreground, c.background
    local italic = config.italics.bufferline or false

    local inactive = { fg = c.blue, bg = bg }
    local selected = { fg = fg, bg = bg, bold = true, underline = true, sp = c.purple }

    local function sel(extra)
        return vim.tbl_extend("force", selected, extra or {})
    end

    local groups = {
        BufferLineFill = { bg = bg },
        BufferLineBackground = inactive,
        BufferLineBuffer = inactive,
        BufferLineBufferVisible = { fg = fg, bg = bg },
        BufferLineBufferSelected = sel({ italic = italic }),

        BufferLineDuplicate = { fg = c.blue, bg = bg, italic = italic },
        BufferLineDuplicateVisible = { fg = c.blue, bg = bg, italic = italic },
        BufferLineDuplicateSelected = sel({ italic = italic }),

        BufferLineNumbers = inactive,
        BufferLineNumbersVisible = { fg = fg, bg = bg },
        BufferLineNumbersSelected = sel({ italic = italic }),

        BufferLineTab = inactive,
        BufferLineTabSelected = sel(),
        BufferLineTabClose = { fg = c.red, bg = bg },

        BufferLineIndicatorSelected = { fg = c.purple, bg = bg, bold = true },
        BufferLineIndicatorVisible = { fg = bg, bg = bg },

        BufferLineSeparator = { fg = bg, bg = bg },
        BufferLineSeparatorSelected = { fg = bg, bg = bg },
        BufferLineSeparatorVisible = { fg = bg, bg = bg },
        BufferLineOffsetSeparator = { fg = c.cyan, bg = bg },
        BufferLineTabSeparator = { fg = bg, bg = bg },
        BufferLineTabSeparatorSelected = { fg = bg, bg = bg },
        BufferLineGroupSeparator = { fg = c.cyan, bg = bg },
        BufferLineGroupLabel = inactive,

        BufferLineCloseButton = inactive,
        BufferLineCloseButtonVisible = inactive,
        BufferLineCloseButtonSelected = { fg = c.red, bg = bg },

        BufferLineModified = { fg = c.pink, bg = bg },
        BufferLineModifiedVisible = { fg = c.pink, bg = bg },
        BufferLineModifiedSelected = { fg = c.pink, bg = bg },

        BufferLinePick = { fg = c.red, bg = bg, bold = true },
        BufferLinePickVisible = { fg = c.red, bg = bg, bold = true },
        BufferLinePickSelected = { fg = c.red, bg = bg, bold = true },
        BufferLineTruncMarker = inactive,

        BufferLineDiagnostic = inactive,
        BufferLineDiagnosticVisible = { fg = fg, bg = bg },
        BufferLineDiagnosticSelected = sel({ italic = italic }),
    }

    local kinds = {
        Error = c.red,
        Warning = c.pink,
        Info = c.green,
        Hint = c.green,
    }
    for kind, color in pairs(kinds) do
        groups["BufferLine" .. kind] = { fg = color, bg = bg }
        groups["BufferLine" .. kind .. "Visible"] = { fg = color, bg = bg }
        groups["BufferLine" .. kind .. "Selected"] = sel({ fg = color, italic = italic })
        groups["BufferLine" .. kind .. "Diagnostic"] = { fg = color, bg = bg }
        groups["BufferLine" .. kind .. "DiagnosticVisible"] = { fg = color, bg = bg }
        groups["BufferLine" .. kind .. "DiagnosticSelected"] = sel({ fg = color })
    end

    return groups
end

return M
