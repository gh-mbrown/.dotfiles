vim.pack.add({
        { src = GIT_ROOT .. "shaunsingh/nord.nvim" },
    },
    {
        confirm = false,
    })

vim.g.nord_disable_background = true
require("nord").set()
local cursor = vim.api.nvim_get_hl(0, { name = "CursorLine" })
vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cursor)
vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cursor)
vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
