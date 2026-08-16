vim.pack.add({
        { src = _G.git_root .. "catppuccin/nvim" },
    },
    {
        confirm = false,
    })

require("catppuccin").setup({
    flavour = "mocha",
    transparent_background = true,
    float = {
        transparent = true,
    },
    custom_highlights = function (colors)
        return {
            CursorLine = { bg = "none"}
        }
    end,
    auto_integrations = false,
    integrations = {
        telescope = {
            enabled = true,
        },
        notify = true,
        hop = true,
    }
})

vim.cmd.colorscheme("catppuccin-nvim")
