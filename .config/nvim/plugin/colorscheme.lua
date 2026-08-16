vim.pack.add({
        { src = _G.git_root .. "gbprod/nord.nvim" },
    },
    {
        confirm = false,
    })

require("nord").setup({
    transparent = true,
    on_highlights = function(hl, colors)
        hl.CursorLine = {
            bg = colors.none
        }
        hl.MiniPickMatchCurrent  = {
            bg = colors.polar_night.bright
        }
        hl.MiniPickPreviewLine = {
            bg = colors.polar_night.bright
        }
    end
})

vim.cmd.colorscheme("nord")
