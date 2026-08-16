vim.pack.add({
        { src = _G.git_root .. "windwp/nvim-autopairs" },
    },
    {
        confirm = false,
        load = function() end
    })

vim.api.nvim_create_autocmd("InsertEnter", {
    once = true,
    callback = function()
        vim.cmd.packadd("nvim-autopairs")
        require("nvim-autopairs").setup()
    end
})
