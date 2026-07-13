vim.pack.add({
        { src = GIT_ROOT .. "nvim-treesitter/nvim-treesitter" },
    },
    {
        confirm = false,
        load = function() end
    })

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    once = true,
    callback = function ()
        vim.cmd.packadd("nvim-treesitter")
        local ts = require("nvim-treesitter")

        local remaps = {
            cs = "c_sharp",
            jsonc = "json",
            sh = "bash",
        }
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end
        })
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "*",
            callback = function(args)
                local ft = vim.bo.filetype
                local rft = remaps[ft] or ft
                if not vim.tbl_contains(ts.get_installed(), rft) and vim.tbl_contains(ts.get_available(), rft) then
                    ts.install({ rft })
                end
                pcall(vim.treesitter.start, args.buf)
            end
        })

        vim.keymap.set("n", "<leader>tu", vim.cmd.TSUpdate)
        vim.keymap.set("n", "<leader>tl", function()
            require("utils").buffer.list_to_buffer(ts.get_installed())
        end)
        vim.keymap.set("n", "<leader>ti", vim.cmd.InspectTree)
        vim.keymap.set("n", "<leader>te", vim.cmd.EditQuery)
    end
})

