vim.pack.add({
    { src = GIT_ROOT .. "nvim-mini/mini.pairs" },
},
{
    confirm = false,
    load = function () end
})

vim.api.nvim_create_autocmd("InsertEnter", {
    once = true,
    callback = function ()
        vim.cmd.packadd("mini.pairs")
        require("mini.pairs").setup({})
    end
})
