vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.indentscope" },
    },
    {
        confirm = false,
        load = function() end,
    })

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    once = true,
    callback = function()
        vim.cmd.packadd("mini.indentscope")
        require("mini.indentscope").setup({
            draw = {
                delay = 0,
            },
        })
    end
})
