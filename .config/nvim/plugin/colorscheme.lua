vim.pack.add({
        { src = _G.git_root .. "rose-pine/neovim", name = "rose-pine" },
    },
    {
        confirm = false
    })

vim.api.nvim_create_autocmd("UIEnter", {
    once = true,
    callback = function()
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
    end
})
