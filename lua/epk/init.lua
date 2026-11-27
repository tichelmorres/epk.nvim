local colorscheme_module = require("epk.colorscheme")
local config = require("epk.config")
local theme = {}

local integrations = {
    "treesitter",
    "ibl",
    "bufferline",
    "gitsigns",
    "rainbow_delimiters",
    "completion",
    "picker",
}

local function set_terminal_colors(c)
    local ansi = {
        c.foreground, -- black
        c.red,
        c.green,
        c.pink,       -- yellow
        c.purple,     -- blue
        c.pink,       -- magenta
        c.green,      -- cyan
        c.blue,       -- white
    }
    for i = 0, 7 do
        vim.g["terminal_color_" .. i] = ansi[i + 1]
        vim.g["terminal_color_" .. (i + 8)] = ansi[i + 1]
    end

    vim.g.terminal_color_background = c.background
    vim.g.terminal_color_foreground = c.foreground
end

local function set_groups(c)
    local fg, bg = c.foreground, c.background
    local it = config.italics

    local groups = {
        --------------------------------------------------------------- basics
        Normal = { fg = fg, bg = bg },
        NormalNC = { link = "Normal" },
        NormalFloat = { fg = fg, bg = bg },
        FloatBorder = { fg = c.blue, bg = bg },
        FloatTitle = { fg = c.purple, bg = bg, bold = true },
        FloatFooter = { fg = c.blue, bg = bg },
        FloatShadow = { bg = bg },
        FloatShadowThrough = { bg = bg },
        Cursor = { fg = bg, bg = fg },
        lCursor = { link = "Cursor" },
        CursorIM = { link = "Cursor" },
        TermCursor = { link = "Cursor" },
        TermCursorNC = { link = "Cursor" },
        CursorLine = { bg = bg },
        CursorColumn = { link = "CursorLine" },
        ColorColumn = { bg = c.cyan },
        Conceal = { fg = c.blue },
        Directory = { fg = c.purple, bold = true },
        EndOfBuffer = { fg = bg },
        NonText = { fg = c.blue },
        SpecialKey = { fg = c.purple },
        Whitespace = { fg = c.cyan },
        ExtraWhitespace = { fg = bg, bg = c.pink },
        Title = { fg = c.purple, bold = true },
        Question = { fg = c.purple, bold = true },
        MoreMsg = { fg = c.green },
        ModeMsg = { link = "Normal" },
        MsgArea = { link = "Normal" },
        OkMsg = { fg = c.green, bold = true },
        ErrorMsg = { fg = c.red, bold = true },
        WarningMsg = { fg = c.pink, bold = true },
        PreInsert = { fg = fg },
        Underlined = { fg = c.purple, underline = true },
        Bold = { bold = true },
        Italic = { italic = true },
        Ignore = { fg = bg },
        Error = { fg = c.red, bold = true },
        Todo = { fg = c.red, bold = true },

        --------------------------------------------------------------- gutter
        LineNr = { fg = c.red, bg = bg },
        LineNrAbove = { link = "LineNr" },
        LineNrBelow = { link = "LineNr" },
        CursorLineNr = { fg = c.red, bg = bg },
        SignColumn = { fg = c.blue, bg = bg },
        CursorLineSign = { link = "SignColumn" },
        FoldColumn = { link = "SignColumn" },
        CursorLineFold = { link = "FoldColumn" },
        Folded = { fg = c.blue, bg = bg },
        VertSplit = { fg = c.cyan, bg = bg },
        WinSeparator = { fg = c.cyan, bg = bg },

        --------------------------------------------------------------- selection / search / parens
        Visual = { bg = c.cyan },
        VisualNOS = { link = "Visual" },
        Search = { fg = bg, bg = c.pink },
        IncSearch = { fg = fg, bg = c.cyan, bold = true },
        CurSearch = { fg = fg, bg = c.cyan, bold = true },
        Substitute = { link = "IncSearch" },
        MatchParen = { fg = fg, bg = c.cyan, bold = true },
        QuickFixLine = { bg = c.cyan },
        SpellBad = { undercurl = true, sp = c.red },
        SpellCap = { undercurl = true, sp = c.pink },
        SpellLocal = { undercurl = true, sp = c.green },
        SpellRare = { undercurl = true, sp = c.purple },

        --------------------------------------------------------------- menus / bars
        Pmenu = { fg = fg, bg = bg },
        PmenuSel = { fg = fg, bg = c.cyan },
        PmenuKind = { fg = c.blue, bg = bg },
        PmenuKindSel = { fg = c.blue, bg = c.cyan },
        PmenuExtra = { fg = c.blue, bg = bg },
        PmenuExtraSel = { fg = c.blue, bg = c.cyan },
        PmenuMatch = { fg = c.blue, bg = bg, bold = true },
        PmenuMatchSel = { fg = c.blue, bg = c.cyan, bold = true },
        PmenuSbar = { bg = c.cyan },
        PmenuThumb = { bg = c.purple },
        WildMenu = { link = "PmenuSel" },
        StatusLine = { fg = fg, bg = bg },
        StatusLineNC = { fg = c.blue, bg = bg },
        WinBar = { fg = fg, bg = bg },
        WinBarNC = { fg = c.blue, bg = bg },
        TabLine = { fg = c.blue, bg = bg },
        TabLineFill = { fg = c.blue, bg = bg },
        TabLineSel = { fg = fg, bg = bg, bold = true, underline = true },

        --------------------------------------------------------------- syntax
        Comment = { fg = c.blue, italic = it.comments or false },
        SpecialComment = { fg = c.blue, italic = it.comments or false },
        String = { fg = c.pink, italic = it.strings or false },
        Character = { fg = c.pink },
        Number = { fg = c.pink },
        Float = { link = "Number" },
        Boolean = { fg = c.pink },
        Constant = { fg = c.pink },

        Identifier = { fg = fg, italic = it.variables or false },
        Function = { fg = fg, italic = it.functions or false },
        Method = { fg = fg },
        Property = { fg = fg },
        Field = { link = "Property" },
        Parameter = { fg = fg },

        Statement = { fg = c.red, italic = it.keywords or false },
        Conditional = { link = "Statement" },
        Repeat = { link = "Statement" },
        Keyword = { fg = c.red, italic = it.keywords or false },
        Exception = { link = "Statement" },
        Label = { fg = fg },
        Operator = { fg = fg },

        PreProc = { fg = c.purple },
        Include = { link = "PreProc" },
        Define = { link = "PreProc" },
        Macro = { link = "PreProc" },
        PreCondit = { link = "PreProc" },

        Type = { fg = c.green },
        Struct = { link = "Type" },
        Class = { link = "Type" },
        StorageClass = { fg = c.red },
        Structure = { fg = c.red },
        Typedef = { fg = c.red },

        Attribute = { fg = c.purple },
        Punctuation = { fg = fg },
        Special = { fg = fg },
        SpecialChar = { fg = c.purple },
        Tag = { fg = c.red },
        Delimiter = { fg = fg },
        Debug = { fg = fg },

        --------------------------------------------------------------- diagnostics
        DiagnosticOk = { fg = c.green },
        DiagnosticError = { fg = c.red },
        DiagnosticWarn = { fg = c.pink },
        DiagnosticInfo = { fg = c.green },
        DiagnosticHint = { fg = c.green },
        DiagnosticVirtualTextOk = { link = "DiagnosticOk" },
        DiagnosticVirtualTextError = { link = "DiagnosticError" },
        DiagnosticVirtualTextWarn = { link = "DiagnosticWarn" },
        DiagnosticVirtualTextInfo = { link = "DiagnosticInfo" },
        DiagnosticVirtualTextHint = { link = "DiagnosticHint" },
        DiagnosticUnderlineOk = { undercurl = true, sp = c.green },
        DiagnosticUnderlineError = { undercurl = true, sp = c.red },
        DiagnosticUnderlineWarn = { undercurl = true, sp = c.pink },
        DiagnosticUnderlineInfo = { undercurl = true, sp = c.green },
        DiagnosticUnderlineHint = { undercurl = true, sp = c.green },
        DiagnosticDeprecated = { strikethrough = true, sp = fg },
        DiagnosticUnnecessary = { fg = c.blue },

        --------------------------------------------------------------- lsp
        LspReferenceText = { bg = c.cyan },
        LspReferenceRead = { bg = c.cyan },
        LspReferenceWrite = { bg = c.cyan, bold = true },
        LspInlayHint = { fg = c.blue },
        LspCodeLens = { fg = c.blue },
        LspCodeLensSeparator = { fg = c.blue },
        LspSignatureActiveParameter = { bold = true, underline = true },

        --------------------------------------------------------------- diff / vc
        DiffAdd = { fg = c.green, bg = bg },
        DiffChange = { fg = c.purple, bg = bg },
        DiffDelete = { fg = c.red, bg = bg },
        DiffText = { fg = bg, bg = c.purple },
        Added = { fg = c.green },
        Changed = { fg = c.purple },
        Removed = { fg = c.red },

        --------------------------------------------------------------- misc plugins
        RedrawDebugNormal = { fg = bg, bg = fg },
        RedrawDebugClear = { fg = bg, bg = fg },
        RedrawDebugComposed = { fg = bg, bg = fg },
        RedrawDebugRecompose = { fg = bg, bg = fg },
    }

    for _, name in ipairs(integrations) do
        local mod = require("epk.integrations." .. name)
        groups = vim.tbl_extend("force", groups, mod.highlights(c, config) or {})
    end

    local overrides = config.overrides
    if type(overrides) == "function" then
        overrides = overrides(c)
    end
    groups = vim.tbl_extend("force", groups, overrides or {})

    if config.transparent then
        for _, parameters in pairs(groups) do
            if parameters.bg == c.background then
                parameters.bg = "NONE"
            end
        end
        vim.opt.fillchars:append({ eob = " " })
    end

    for group, parameters in pairs(groups) do
        vim.api.nvim_set_hl(0, group, parameters)
    end
end

function theme.setup(values)
    config.extend(values)
end

function theme.toggle_transparent()
    config.transparent = not config.transparent
    package.loaded["lualine.themes.epk"] = nil
    theme.colorscheme()
    pcall(function()
        local lualine = require("lualine")
        lualine.setup(lualine.get_config())
    end)
end

function theme.colorscheme()
    if vim.fn.has("nvim-0.8") == 0 then
        vim.notify("Neovim 0.8+ is required for epk colorscheme", vim.log.levels.ERROR, { title = "epk" })
        return
    end

    vim.api.nvim_command("hi clear")
    if vim.fn.exists("syntax_on") == 1 then
        vim.api.nvim_command("syntax reset")
    end

    vim.g.VM_theme_set_by_colorscheme = true
    vim.o.termguicolors = true
    vim.o.background = "light"
    vim.g.colors_name = "epk"

    local colorscheme = colorscheme_module.pick()

    set_terminal_colors(colorscheme)
    set_groups(colorscheme)
end

return theme
