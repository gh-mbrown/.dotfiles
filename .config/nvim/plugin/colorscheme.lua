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
    custom_highlights = function (_)
        return {
            CursorLine = { bg = "none"},
        }
    end,
    auto_integrations = false,
    integrations = {
        notify = true,
        hop = true,
        blink_cmp = {
            style = "bordered"
        },
        blink_pairs = true,
        blink_indent = true,
        harpoon = true,
    },
    compile_path = vim.fn.stdpath("cache").. "/catppuccin",
})

vim.cmd.colorscheme("catppuccin-nvim")
