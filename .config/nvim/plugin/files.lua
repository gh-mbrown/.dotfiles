vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.files" },
        { src = _G.git_root .. "nvim-mini/mini.icons" },
    },
    {
        confirm = false,
        -- load = function() end,
    })

local files = require("mini.files")
files.setup({
    mappings = {
        close = "<Esc>",
        go_in = "<CR>",
        go_in_plus = "<CR>",
        go_out = "-",
        go_out_plus = "-",
    },
    options = {
        use_as_default_explorer = true,
    },
    windows = {
        preview = true,
        width_preview = 80,
    }
})
require("mini.icons").setup()
vim.keymap.set("n", "<leader>fo", files.open)
