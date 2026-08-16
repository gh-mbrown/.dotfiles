vim.api.nvim_create_autocmd("PackChanged", {
    callback = function (ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end

    end
})

vim.pack.add({
        { src = _G.git_root .. "nvim-treesitter/nvim-treesitter" },
    },
    {
        confirm = false,
        load = function() end
    })

local function new_treesitter()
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
end

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    once = true,
    callback = function()
        vim.cmd.packadd("nvim-treesitter")

        vim.api.nvim_create_autocmd("FileType", {
            pattern = "*",
            callback = function ()
                new_treesitter()
            end
        })

        vim.keymap.set("n", "<leader>tu", vim.cmd.TSUpdate)
        vim.keymap.set("n", "<leader>tl", function()
            require("utils").buffer.list_to_buffer(require("nvim-treesitter").get_installed())
        end)
        vim.keymap.set("n", "<leader>ti", "<cmd>InspectTree<CR>")
        vim.keymap.set("n", "<leader>te", "<cmd>EditQuery<CR>")
        new_treesitter()
    end
})
