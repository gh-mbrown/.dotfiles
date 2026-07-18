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
            bg = "base"
        },
        MiniPickPreviewLine = {
            bg = "base"
        },
        Visual = {
            bg = "base"
        }
    }
})
vim.cmd.colorscheme("rose-pine")
