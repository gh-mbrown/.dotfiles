return {
    "neovim/nvim-lspconfig",
    event = "VeryLazy",
    config = function()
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
    end,
    cond = not vim.g.vscode
}
