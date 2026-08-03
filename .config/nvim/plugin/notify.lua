vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.notify" },
    },
    {
        confirm = false,
        load = function() end
    })

vim.api.nvim_create_autocmd("UIEnter", {
    once = true,
    callback = function ()
        vim.cmd.packadd("mini.notify")
        local notify = require("mini.notify")
        notify.setup()
        vim.keymap.set("n", "<leader>ns", notify.show_history)
    end
})
