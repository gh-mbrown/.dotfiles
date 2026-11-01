vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            require("nvim-treesitter")
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({
    { src = _G.git_root .. "nvim-treesitter/nvim-treesitter" },
}, {
    confirm = false,
    load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("LoadTreesitter", function ()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("nvim-treesitter")

    vim.api.nvim_create_autocmd("FileType", {
        pattern = "*",
        callback = function()
            vim.cmd.NewTreesitter()
        end,
    })
end, {})

vim.api.nvim_create_user_command("NewTreesitter", function ()
    vim.cmd.LoadTreesitter()
    local ts = require("nvim-treesitter")
    local remaps = {
        cs = "c_sharp",
        jsonc = "json",
        sh = "bash",
        help = "vimdoc",
    }
    local ft = vim.bo.filetype
    local rft = remaps[ft] or ft
    if not vim.tbl_contains(ts.get_installed(), rft) and vim.tbl_contains(ts.get_available(), rft) then
        ts.install({ rft })
    end
    pcall(vim.treesitter.start)
end, {})

vim.api.nvim_create_user_command("TreesitterList", function()
    vim.cmd.LoadTreesitter()
    require("utils").buffers.list_to_buffer(require("nvim-treesitter").get_installed())
end, {})

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    once = true,
    callback = function()
        vim.cmd.NewTreesitter()
    end,
})

vim.keymap.set("n", "<leader>tl", "<cmd>TreesitterList<CR>", { desc = "List Installed Treesitter" })
vim.keymap.set("n", "<leader>tu", "<cmd>TSUpdate<CR>", { desc = "Update Treesitter" })
vim.keymap.set("n", "<leader>tt", "<cmd>InspectTree<CR>", { desc = "Inspect Treesitter Tree" })
vim.keymap.set("n", "<leader>te", "<cmd>EditQuery<CR>", { desc = "Edit Treesitter Query" })
