local p = {
    background = "#FFFFFF",
    foreground = "#000000",
    purple = "#A741E8",
    green = "#497E66",
    pink = "#C729C7",
    red = "#9B393F",
    blue = "#1D0CDD",
    cyan = "#09FEFF",
}

local M = {}

function M.pick()
    return vim.deepcopy(p)
end

return M
