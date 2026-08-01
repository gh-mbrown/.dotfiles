vim.pack.add({
        { src = _G.git_root .. "cocopon/iceberg.vim" },
    },
    {
        confirm = false,
        load = function() end,
    })

vim.api.nvim_create_autocmd("UIEnter", {
    once = true,
    callback = function()
        vim.cmd.packadd("iceberg.vim")
        vim.cmd.colorscheme("iceberg")
        local cursor = vim.api.nvim_get_hl(0, { name = "CursorLine" })
        vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cursor)
        vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cursor)
        vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "CursorLineNr", (function ()
            local hi = vim.api.nvim_get_hl(0, { name = "CursorLineNr" })
            hi.bg = "none"
            return hi
        end)())
        vim.api.nvim_set_hl(0, "LineNr", (function ()
            local hi = vim.api.nvim_get_hl(0, { name = "LineNr" })
            hi.bg = "none"
            return hi
        end)())
    end
})
