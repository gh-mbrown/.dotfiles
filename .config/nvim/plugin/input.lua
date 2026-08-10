vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.input" },
    },
    {
        confirm = false,
        load = function() end,
    })

vim.api.nvim_create_autocmd("VimEnter", {
    once = true,
    callback = function()
        vim.cmd.packadd("mini.input")
        local inp = require("mini.input")
        inp.setup()

        -- local cmd_opts = { prompt = "Command", scope = "editor" }
        -- local hi_vim = inp.gen_highlight.treesitter("vim")
        -- local hi_cmd = function (state)
        --     state = hi_vim(state) or state
        --     return inp.default_highlight(state) or state
        -- end
        -- cmd_opts.handlers = { highlight = hi_cmd }
        -- cmd_opts.completion = "cmdline"
        --
        -- local in_cmd = function ()
        --     local cmd = inp.get(cmd_opts)
        --     if cmd ~= nil then vim.cmd(cmd) end
        -- end
        --
        -- vim.keymap.set("n", ":", in_cmd)
    end
})
