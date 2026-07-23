vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.pairs" },
    },
    {
        confirm = false,
        load = function() end
    })

vim.api.nvim_create_autocmd("InsertEnter", {
    once = true,
    callback = function()
        vim.cmd.packadd("mini.pairs")
        require("mini.pairs").setup({})
    end
})
