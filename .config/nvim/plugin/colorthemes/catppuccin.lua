vim.pack.add({
    { src = _G.git_root .. "catppuccin/nvim", name = "catppuccin" },
}, {
    confirm = false,
    load = function() end,
})

local loaded = false
vim.api.nvim_create_autocmd("ColorSchemePre", {
    callback = function(args)
        if args.match == "catppuccin-nvim" and not loaded then
            loaded = true
            vim.cmd.packadd("catppuccin")
            require("catppuccin").setup({
                flavour = "mocha",
                no_italic = true,
                no_underline = true,
                auto_integrations = false,
                custom_highlights = function(colors)
                    return {
                        CursorLine = { bg = colors.none },
                        MiniPickMatchCurrent = { bg = "#2a2b3c" },
                        MiniPickCurrentLine = { bg = "#2a2b3c" },
                        DiagnosticVirtualTextError = { bg = colors.none },
                        DiagnosticVirtualTextWarn = { bg = colors.none },
                        DiagnosticVirtualTextInfo = { bg = colors.none },
                        DiagnosticVirtualTextHint = { bg = colors.none },
                    }
                end,
                integrations = {
                    hop = true,
                    mini = {
                        enabled = true,
                        indentscope_color = "",
                    }
                }
            })
        end
    end,
})
