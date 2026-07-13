vim.pack.add({
        { src = GIT_ROOT .. "stevearc/oil.nvim" },
        { src = GIT_ROOT .. "nvim-mini/mini.icons" },
    },
    {
        confirm = false,
    })

local oil = require("oil")
if not package.loaded["mini.icons"] then require("mini.icons").setup({}) end
oil.setup({
    delete_to_trash = true,
    view_options = {
        show_hidden = true,
    },
    use_default_keymaps = true,
    keymaps = {
        ["<leader>op"] = "actions.preview",
        ["<leader>oh"] = "actions.toggle_hidden",
        ["<leader>oc"] = "actions.close",
        ["<C-l>"] = function()
            vim.cmd.wincmd("l")
        end,
        ["<C-h>"] = function()
            vim.cmd.wincmd("h")
        end
    },
})
vim.keymap.set("n", "<leader>oo", function()
    if vim.bo.filetype == "oil" then return end
    oil.open()
end)
vim.keymap.set("n", "<leader>ot", oil.toggle_float)
vim.keymap.set("n", "<leader>bc", function()
    local buf = vim.fn.bufnr("%")
    oil.open()
    vim.api.nvim_buf_delete(buf, { force = vim.bo[buf].buftype == "terminal" })
end)
