vim.pack.add({
        { src = _G.git_root .. "rcarriga/nvim-notify" },
    },
    {
        confirm = false,
    })

local notify = require("notify")
notify.setup({
    render = "compact",
    stages = "static"
})
vim.notify = notify
