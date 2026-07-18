vim.pack.add({
        { src = GIT_ROOT .. "rebelot/kanagawa.nvim" },
    },
    {
        confirm = false
    })

local scheme = require("kanagawa")
scheme.setup({
    compile = true,
    transparent = true,
    theme = "wave",
    overrides = function(colors)
        return {
            SignColumn = {
                bg = "none"
            },
            LineNr = {
                bg = "none"
            },
            CursorLine = {
                bg = "none"
            },
            CursorLineNr = {
                bg = "none"
            },
        }
    end
})
scheme.load("wave")
vim.keymap.set("n", "<leader>kc", "<cmd>KanagawaCompile<CR>")
-- local cursor = vim.api.nvim_get_hl(0, { name = "CursorLine" })
-- vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cursor)
-- vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cursor)
-- vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
