local M = {}

function M.highlights(c)
    return {
        GitSignsAdd = { fg = c.green },
        GitSignsChange = { fg = c.purple },
        GitSignsDelete = { fg = c.red },
        GitSignsChangedelete = { fg = c.purple },
        GitSignsTopdelete = { fg = c.red },
        GitSignsUntracked = { fg = c.green },
        GitSignsAddNr = { link = "GitSignsAdd" },
        GitSignsChangeNr = { link = "GitSignsChange" },
        GitSignsDeleteNr = { link = "GitSignsDelete" },
        GitSignsAddLn = { fg = c.green, bg = c.background },
        GitSignsChangeLn = { fg = c.purple, bg = c.background },
        GitSignsDeleteLn = { fg = c.red, bg = c.background },
        GitSignsAddInline = { fg = c.background, bg = c.green },
        GitSignsChangeInline = { fg = c.background, bg = c.purple },
        GitSignsDeleteInline = { fg = c.background, bg = c.red },
        GitSignsAddPreview = { fg = c.green, bg = c.background },
        GitSignsDeletePreview = { fg = c.red, bg = c.background },
        GitSignsCurrentLineBlame = { fg = c.blue },
    }
end

return M
