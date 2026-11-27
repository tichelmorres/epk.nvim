## epk.nvim

El Psy Kongroo (EPK) is a light color theme inspired by an old Emacs theme which I can't recall the name of.
I decided to call it EPK because its white background reminds me of Rintaro Okabe from Steins;Gate, although
this theme has no relation to the anime at all IIRC.

### How to install
lazyvim:
```lua
return {
    "tichelmorres/epk.nvim",
    lazy = false,
    priority = 1000,
    opts = {
        -- refer to default options table below
    }
}
```

vim.pack:
```lua
vim.pack.add({ "https://github.com/tichelmorres/epk.nvim" })

require("epk").setup({
    -- refer to default options table below
})
vim.cmd.colorscheme("epk")
```

### Usage
Call `setup` before loading. These are the defaults:
```lua
require("epk").setup({
    transparent = false,
    italics = {
        comments = false,
        keywords = false,
        functions = false,
        strings = false,
        variables = false,
        bufferline = false,
    },
    overrides = {},
})

vim.cmd.colorscheme("epk")
```

Overrides can use the palette:
```lua
overrides = function(c)
    return { Comment = { fg = c.green, italic = true } }
end
```

lualine: `theme = "epk"`

### Toggling transparency
```lua
vim.keymap.set("n", "<leader>ut", function()
    require("epk").toggle_transparent()
end, { desc = "Toggle transparency" })
```

### Ports
A `foot` terminal port is in `ports/foot`.
