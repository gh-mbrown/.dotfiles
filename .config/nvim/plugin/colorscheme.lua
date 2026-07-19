vim.pack.add({
        { src = GIT_ROOT .. "rose-pine/neovim", name = "rose-pine" },
    },
    {
        confirm = false
    })

require("rose-pine").setup({
    styles = {
        transparency = true,
    },
    highlight_groups = {
        CursorLine = {
            bg = "none"
        },
        MiniPickMatchCurrent = {
            bg = "love"
        },
        MiniPickPreviewLine = {
            bg = "love"
        },
        Visual = {
            bg = "love"
        },
        BlinkCmpMenuSelection = {
            bg = "love"
        }
    }
})
vim.cmd.colorscheme("rose-pine")
