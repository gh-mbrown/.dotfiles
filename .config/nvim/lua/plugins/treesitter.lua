return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    opts = {},
    event = "VeryLazy",
    build = ":TSUpdate",
    config = function(_, opts)
        local remaps = {
            cs = "c_sharp",
            jsonc = "json",
        }
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "*",
            callback = function()
                local ts = require("nvim-treesitter")
                local ft = vim.bo.filetype
                local rft = remaps[ft] or ft
                if not vim.tbl_contains(ts.get_installed(), rft) and vim.tbl_contains(ts.get_available(), rft) then
                    ts.install({ rft })
                end
            end
        })
        require("nvim-treesitter").setup(opts)
    end,
    keys = {
        {
            "<leader>tu", vim.cmd.TSUpdate
        },
        {
            "<leader>tl", function()
            require("utils").buffer.list_to_buffer(require("nvim-treesitter").get_installed())
        end
        },
        {
            "<leader>ti", vim.cmd.InspectTree
        },
        {
            "<leader>te", vim.cmd.EditQuery
        }
    },
    cond = not vim.g.vscode
}
