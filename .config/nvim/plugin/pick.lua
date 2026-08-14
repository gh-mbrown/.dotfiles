vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.pick" },
        { src = _G.git_root .. "nvim-mini/mini.extra" },
        { src = _G.git_root .. "nvim-mini/mini.icons" },
    },
    {
        confirm = false,
    })

local height = math.floor(0.618 * vim.o.lines)
local width = math.floor(0.618 * vim.o.columns)
local pick = require("mini.pick")
local extra = require("mini.extra")
pick.setup({
    window = {
        config = {
            anchor = "NW",
            height = height,
            width = width,
            row = math.floor(0.5 * (vim.o.lines - height)),
            col = math.floor(0.5 * (vim.o.columns - width))
        },
        prompt_prefix = "> ",
        prompt_caret = "󰗧"
    },
    mappings = {
        scroll_down = "<C-d>",
        scroll_up = "<C-u>",
        delete_left = "<C-b>"
    }
})
extra.setup()
require("mini.icons").setup()

vim.keymap.set("n", "<leader>pf", extra.pickers.git_files)
vim.keymap.set("n", "<leader>/", pick.builtin.grep_live)
vim.keymap.set("n", "<leader>ff", function()
    pick.builtin.files({ tool = "fd" })
end)
vim.keymap.set("n", "<leader>ph", pick.builtin.help)
vim.keymap.set("n", "<leader>pb", function()
    pick.builtin.buffers({
        include_current = false,
    })
end)
vim.keymap.set("n", "<leader>pd", extra.pickers.diagnostic)
vim.keymap.set("n", "<leader>pt", extra.pickers.treesitter)
vim.keymap.set("n", "<leader>ps", function()
    extra.pickers.lsp({ scope = "document_symbol" })
end)
vim.keymap.set("n", "<leader>pS", function()
    extra.pickers.lsp({ scope = "workspace_symbol" })
end)
vim.keymap.set("n", "gr", function()
    extra.pickers.lsp({ scope = "references" })
end)
vim.keymap.set("n", "<leader>gb", extra.pickers.git_branches)
vim.keymap.set("n", "<leader>gh", extra.pickers.git_hunks)
vim.keymap.set("n", "<leader>?", extra.pickers.keymaps)
