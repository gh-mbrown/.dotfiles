vim.pack.add({
    { src = GIT_ROOT .. "rcarriga/nvim-notify" },
},
{
    confirm = false,
})
local notify = require("notify")
notify.setup({
    background_color = "NotifyBackground",
    stages = "static"
})
vim.notify = notify
