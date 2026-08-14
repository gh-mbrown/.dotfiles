vim.pack.add({
        { src = _G.git_root .. "scottmckendry/cyberdream.nvim" },
    },
    {
        confirm = false,
    })

require("cyberdream").setup({
    transparent = true,
    extensions = {
        mini = true,
        hop = true,
        treesitter = true,
    },
    overrides = function (colors)
        return {
            CursorLine = {
                bg = "none",
            },
            MiniPickMatchCurrent = {
                bg = colors.bg_highlight
            },
            MiniPickPreviewLine = {
                bg = colors.bg_highlight,
            },
            CursorLineNr = {
                fg = colors.pink
            }
        }
    end
})

vim.cmd.colorscheme("cyberdream")
