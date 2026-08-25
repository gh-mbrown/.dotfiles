vim.pack.add({
        { src = _G.git_root .. "saghen/blink.cmp",            version = vim.version.range("1.*"), },
        { src = _G.git_root .. "rafamadriz/friendly-snippets" }
    },
    {
        confirm = false,
        load = function() end,
    })

vim.api.nvim_create_autocmd("InsertEnter", {
    once = true,
    callback = function()
        vim.cmd.packadd("blink.cmp")
        vim.cmd.packadd("friendly-snippets")

        local blink = require("blink.cmp")
        blink.setup({
            enabled = function ()
                return not vim.tbl_contains({"fff_input"}, vim.bo.filetype)
            end,
            keymap = { preset = "default" },
            appearance = {
                nerd_font_variant = "mono"
            },
            completion = {
                documentation = { auto_show = true },
            },
            sources = {
                default = { "lsp", "path", "snippets", "buffer" },
            },
            fuzzy = {
                implementation = "prefer_rust_with_warning"
            },
        })
    end
})
