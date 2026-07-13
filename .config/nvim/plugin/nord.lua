vim.pack.add({
        { src = GIT_ROOT .. "shaunsingh/nord.nvim" },
    },
    {
        confirm = false,
    })

vim.g.nord_disable_background = not vim.g.neovide
vim.g.nord_cursorline_transparent = not vim.g.neovide
require("nord").set()
local cursor = vim.api.nvim_get_hl(0, { name = "CursorLine" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
vim.api.nvim_set_hl(0, "Visual", cursor)
