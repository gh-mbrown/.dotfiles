vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.notify" },
    },
    {
        confirm = false,
    })

local notify = require("mini.notify")
notify.setup()
vim.keymap.set("n", "<leader>ns", notify.show_history)
