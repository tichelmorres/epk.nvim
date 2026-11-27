local colorscheme = require("epk.colorscheme").pick()
local config = require("epk.config")

local bg = colorscheme.background
local fg = colorscheme.foreground
local bar_bg = config.transparent and "NONE" or bg

local function mode(accent)
    return {
        a = { bg = accent, fg = bg, gui = "bold" },
        b = { bg = bar_bg, fg = fg },
        c = { bg = bar_bg, fg = fg },
        x = { bg = bar_bg, fg = colorscheme.blue },
        y = { bg = bar_bg, fg = fg },
        z = { bg = bar_bg, fg = fg },
    }
end

local inactive_section = { bg = bar_bg, fg = colorscheme.blue }

return {
    normal = mode(colorscheme.purple),
    insert = mode(colorscheme.green),
    visual = mode(colorscheme.red),
    replace = mode(colorscheme.pink),
    command = mode(colorscheme.blue),
    terminal = mode(colorscheme.green),
    inactive = {
        a = inactive_section,
        b = inactive_section,
        c = inactive_section,
        x = inactive_section,
        y = inactive_section,
        z = inactive_section,
    },
}
