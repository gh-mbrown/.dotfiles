vim.pack.add({
        { src = GIT_ROOT .. "neovim/nvim-lspconfig" },
    },
    {
        confirm = false,
        load = function() end
    })
vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    once = true,
    callback = function()
        vim.cmd.packadd("nvim-lspconfig")
        vim.lsp.enable({
            "lua_ls",
            "ocamllsp",
            "fish_lsp",
            "roslyn_ls",
            "html",
            "zls",
            "pyright",
            "clangd",
            "fsautocomplete",
            "powershell_es",
            "azure_pipelines_ls",
            "hyprls",
            "gopls",
            "nushell",
            "ruff",
            "bashls",
            "vimls"
        })
    end
})
