vim.pack.add({
    { src = _G.git_root .. "nvim-mini/mini.notify" },
}, {
    confirm = false,
    load = function() end
})

local loaded = false
local notify = function (_, _, _)
    vim.print("Not Implemented")
end
vim.api.nvim_create_user_command("NotifyLoad", function()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("mini.notify")

    local mini_notify = require("mini.notify")
    mini_notify.setup({
        lsp_progress = {
            enable = true,
        },
    })
    notify = mini_notify.make_notify()
end, {})

vim.api.nvim_create_user_command("NotifyHistory", function()
    vim.cmd.NotifyLoad()
    require("mini.notify").show_history()
end, {})

vim.notify = function(msg, level, opts)
    vim.cmd.NotifyLoad()
    notify(msg, level, opts)
end

vim.keymap.set("n", "<leader>nh", "<cmd>NotifyHistory<CR>", { desc = "Notify History" })
