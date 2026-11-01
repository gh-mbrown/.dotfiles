vim.pack.add({
    { src = _G.git_root .. "nvim-mini/mini.input" }
}, {
    confirm = false,
    load = function() end,
})

local loaded = false
local input = function (_, _)
    vim.print("Not Impletmented")
end
vim.api.nvim_create_user_command("InputLoad", function()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("mini.input")

    local mini_input = require("mini.input")
    mini_input.setup()
    input = mini_input.ui_input
end, {})

vim.ui.input = function (opts, on_confirm)
    vim.cmd.InputLoad()
    input(opts, on_confirm)
end
