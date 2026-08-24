vim.pack.add({
    { src = _G.git_root .. "saghen/blink.indent" },
},
{
    confirm = false,
    load = function() end,
})

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    once = true,
    callback = function ()
        vim.cmd.packadd("blink.indent")
        require("blink.indent").setup()
    end
})
