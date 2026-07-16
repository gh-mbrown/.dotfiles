vim.pack.add({
    { src = GIT_ROOT .. "nvim-mini/mini.notify" }
},
{
    confirm = false,
})

local notify = require("mini.notify")
notify.setup()
vim.keymap.set("n", "<leader>nh", notify.show_history)
