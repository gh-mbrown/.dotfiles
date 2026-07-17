vim.pack.add({
        { src = GIT_ROOT .. "EdenEast/nightfox.nvim" },
    },
    {
        confirm = false,
    })

require("nightfox").setup({
    options = {
        transparent = true
    }
})
vim.cmd.colorscheme("nordfox")
local cursor = vim.api.nvim_get_hl(0, { name = "CursorLine" })
vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cursor)
vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cursor)
vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
vim.api.nvim_set_hl(0, "Visual", { bg = "#4c566a" })
