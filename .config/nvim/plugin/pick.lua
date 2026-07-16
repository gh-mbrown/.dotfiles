vim.pack.add({
        { src = GIT_ROOT .. "nvim-mini/mini.pick" },
        { src = GIT_ROOT .. "nvim-mini/mini.extra" },
        { src = GIT_ROOT .. "nvim-mini/mini.icons" },
    },
    {
        confirm = false,
        load = function() end,
    })

local loaded = false
local function pick_load()
    if loaded then return end
    loaded = true
    vim.cmd.packadd("mini.pick")
    vim.cmd.packadd("mini.extra")
    vim.cmd.packadd("mini.icons")

    local height = math.floor(0.618 * vim.o.lines)
    local width = math.floor(0.618 * vim.o.columns)
    require("mini.pick").setup({
        window = {
            config = {
                anchor = "NW",
                height = height,
                width = width,
                row = math.floor(0.5 * (vim.o.lines - height)),
                col = math.floor(0.5 * (vim.o.columns - width))
            },
            prompt_prefix = "$ "
        },
        mappings = {
            scroll_down = "<C-d>",
            scroll_up = "<C-u>",
            delete_left = "<C-b>"
        }
    })
    require("mini.extra").setup()
    require("mini.icons").setup()
end

vim.keymap.set("n", "<leader>pf", function()
    pick_load()
    require("mini.extra").pickers.git_files()
end)
vim.keymap.set("n", "<leader>/", function()
    pick_load()
    require("mini.pick").builtin.grep_live()
end)
vim.keymap.set("n", "<leader>ff", function()
    pick_load()
    require("mini.pick").builtin.files({ tool = "rg" })
end)
vim.keymap.set("n", "<leader>ph", function()
    pick_load()
    require("mini.pick").builtin.help()
end)
vim.keymap.set("n", "<leader>pb", function()
    pick_load()
    require("mini.pick").builtin.buffers({
        include_current = false,
    })
end)
vim.keymap.set("n", "<leader>pe", function()
    pick_load()
    require("mini.extra").pickers.explorer()
end)
vim.keymap.set("n", "<leader>pd", function()
    pick_load()
    require("mini.extra").pickers.diagnostic()
end)
vim.keymap.set("n", "<leader>pt", function()
    pick_load()
    require("mini.extra").pickers.treesitter()
end)
vim.keymap.set("n", "<leader>ps", function()
    pick_load()
    require("mini.extra").pickers.lsp({ scope = "document_symbol" })
end)
vim.keymap.set("n", "<leader>pS", function()
    pick_load()
    require("mini.extra").pickers.lsp({ scope = "workspace_symbol_live" })
end)
vim.keymap.set("n", "gd", function()
    pick_load()
    require("mini.extra").pickers.lsp({ scope = "definition" })
end)
vim.keymap.set("n", "gr", function()
    pick_load()
    require("mini.extra").pickers.lsp({ scope = "references" })
end)
vim.keymap.set("n", "gi", function()
    pick_load()
    require("mini.extra").pickers.lsp({ scope = "implementation" })
end)
vim.keymap.set("n", "<leader>gb", function ()
    pick_load()
    require("mini.extra").pickers.git_branches()
end)
