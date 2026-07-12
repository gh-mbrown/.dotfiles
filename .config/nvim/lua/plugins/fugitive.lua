return {
    "tpope/vim-fugitive",
    -- event = "VeryLazy",
    config = function()
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "gitcommit",
            callback = function()
                vim.cmd.startinsert()
            end
        })
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "gitcommit",
            callback = function(args)
                vim.keymap.set("i", "<C-c><C-c>", vim.cmd.wq, { buffer = args.buf })
            end
        })
        vim.o.statusline = "%<%f %h%m%r%{FugitiveStatusline()}%=%-14.(%l,%c%V%) %P"
    end,
    keys = {
        {
            "<leader>gg", vim.cmd.Git
        },
        {
            "<leader>gB", function()
            vim.cmd.Git("blame")
        end
        },
        {
            "<leader>gl", function()
            vim.cmd.Git("--paginate log")
        end
        },
        {
            "<leader>gd", function()
            vim.cmd.Git("--paginate diff")
        end
        },
        {
            "<leader>gD", vim.cmd.Gvdiffsplit
        },
        {
            "<leader>gm", function()
            vim.cmd.Git("mergetool")
        end
        },
        {
            "<leader>gt", function()
            vim.cmd.Git("difftool")
        end
        },
        {
            "<leader>gp", function()
            vim.cmd.Git("pull --rebase")
        end
        },
        {
            "<leader>gP", function()
            vim.cmd.Git("push")
        end
        },
        {
            "<leader>gc", function()
            local branch = vim.fn.input("Branch Name: ")
            if not branch or branch == "" then return end
            vim.cmd.Git("checkout -b " .. branch)
            vim.cmd.Git("push -u origin " .. branch)
        end
        },
        {
            "<leader>gi", function()
            vim.cmd.Git("init")
        end
        }
    },
    cond = not vim.g.vscode
}
