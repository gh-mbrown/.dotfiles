return {
    "nordtheme/vim",
    lazy = false,
    priority = 1000,
    config = function()
        vim.cmd.colorscheme("nord")
        local cursor = vim.api.nvim_get_hl(0, { name = "CursorLine" })
        vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cursor)
        vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cursor)
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
        vim.api.nvim_set_hl(0, "Visual", { bg = "#616e88" })
    end
}
