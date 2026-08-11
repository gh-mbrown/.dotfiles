vim.pack.add({
        { src = _G.git_root .. "folke/tokyonight.nvim" },
    },
    {
        confirm = false,
        load = function() end,
    })

vim.api.nvim_create_autocmd("UIEnter", {
    once = true,
    callback = function()
        vim.cmd.packadd("tokyonight.nvim")
        require("tokyonight").setup({
            theme = "night",
            transparent = true,
            on_highlights = function (hl, c)
                hl.MiniPickMatchCurrent = hl.CursorLine
                hl.MiniPickPreviewLine = hl.CursorLine
                hl.CursorLine = {
                    bg = "none",
                }
            end,
        })
        vim.cmd.colorscheme("tokyonight-night")
    end
})
