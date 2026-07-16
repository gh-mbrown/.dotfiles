vim.pack.add({
        { src = GIT_ROOT .. "nordtheme/vim" },
    },
    {
        confirm = false,
    })

vim.cmd.colorscheme("nord")
local cursor = vim.api.nvim_get_hl(0, { name = "CursorLine" })
vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cursor)
vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cursor)
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
vim.api.nvim_set_hl(0, "Visual", { bg = "#616e88" })
vim.api.nvim_set_hl(0, "HopNextKey", (function()
    local hi = vim.api.nvim_get_hl(0, { name = "@variable" })
    hi.bold = true
    return hi
end)())
vim.api.nvim_set_hl(0, "HopNextKey1", (function()
    local hi = vim.api.nvim_get_hl(0, { name = "Function" })
    hi.bold = true
    return hi
end)())
vim.api.nvim_set_hl(0, "HopNextKey2", (function()
    local hi = vim.api.nvim_get_hl(0, { name = "@variable" })
    hi.bold = true
    return hi
end)())
