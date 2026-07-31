vim.pack.add({
        { src = _G.git_root .. "tpope/vim-fugitive" },
    },
    {
        confirm = false,
        load = function() end
    })

local loaded = false
local function fugitive_load()
    if loaded then return end
    loaded = true
    vim.cmd.packadd("vim-fugitive")
end

vim.api.nvim_create_autocmd("FileType", {
    pattern = "gitcommit",
    callback = function()
        vim.cmd.startinsert()
    end
})
vim.api.nvim_create_autocmd("FileType", {
    pattern = "gitcommit",
    callback = function(args)
        vim.keymap.set("i", "<C-c><C-c>", "<cmd>wq<CR>", { buffer = args.buf })
    end
})

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    once = true,
    callback = function()
        if vim.fn.finddir(".git", ".;") ~= "" then
            fugitive_load()
        end
    end
})

-- vim.o.statusline = "%<%f %h%m%r%{exists('*FugitiveStatusline') ? FugitiveStatusline() : ''}%=%-14.(%l,%c%V%) %P"

vim.keymap.set("n", "<leader>gg", function()
    fugitive_load()
    vim.cmd.Git()
end)
vim.keymap.set("n", "<leader>gB", function()
    fugitive_load()
    vim.cmd.Git("blame")
end)
vim.keymap.set("n", "<leader>gl", function()
    fugitive_load()
    vim.cmd.Git("--paginate log")
end)
vim.keymap.set("n", "<leader>gd", function()
    fugitive_load()
    vim.cmd.Git("--paginate diff")
end)
vim.keymap.set("n", "<leader>gD", function()
    fugitive_load()
    vim.cmd.Gvdiffsplit()
end)
vim.keymap.set("n", "<leader>gm", function()
    fugitive_load()
    vim.cmd.Git("mergetool")
end)
vim.keymap.set("n", "<leader>gt", function()
    fugitive_load()
    vim.cmd.Git("difftool")
end)
vim.keymap.set("n", "<leader>gp", function()
    fugitive_load()
    vim.cmd.Git("pull --rebase")
end)
vim.keymap.set("n", "<leader>gP", function()
    fugitive_load()
    vim.cmd.Git("push")
end)
vim.keymap.set("n", "<leader>gc", function()
    fugitive_load()
    local branch = vim.fn.input("Branch Name: ")
    if not branch or branch == "" then return end
    vim.cmd.Git("checkout -b " .. branch)
    vim.cmd.Git("push -u origin " .. branch)
end)
vim.keymap.set("n", "<leader>gi", function()
    fugitive_load()
    vim.cmd.Git("init")
end)
