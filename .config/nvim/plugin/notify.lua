vim.pack.add({
    { src = GIT_ROOT .. "nvim-mini/mini.notify" },
},
{
    confirm = false,
})
local notify = require("mini.notify")
notify.setup({})
notify.make_notify()
