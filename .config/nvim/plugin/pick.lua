vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.pick" },
        { src = _G.git_root .. "nvim-mini/mini.extra" },
        { src = _G.git_root .. "nvim-mini/mini.icons" },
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
            prompt_prefix = "|> ",
            prompt_caret = "󰗧"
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

vim.api.nvim_create_autocmd("VimEnter", {
    once = true,
    callback = function(data)
        if vim.fn.isdirectory(data.file) == 0 then return end
        local buf = vim.api.nvim_get_current_buf()
        vim.cmd.cd(data.file)
        vim.cmd.enew()
        vim.api.nvim_buf_delete(buf, { force = true })
        vim.schedule(function()
            pick_load()
            require("mini.pick").builtin.cli({
                    command = { "fd", "-tf", "-H", "-E", ".git" },
                },
                {
                    source = {
                        show = function(buf_id, items, query)
                            return require("mini.pick").default_show(buf_id, items, query, { show_icons = true })
                        end,
                    }
                })
        end)
    end,
})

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
    require("mini.pick").builtin.files({ tool = "fd" })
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
    require("mini.extra").pickers.lsp({ scope = "workspace_symbol" })
end)
vim.keymap.set("n", "gr", function()
    pick_load()
    require("mini.extra").pickers.lsp({ scope = "references" })
end)
vim.keymap.set("n", "<leader>gb", function()
    pick_load()
    require("mini.extra").pickers.git_branches()
end)
vim.keymap.set("n", "<leader>gh", function()
    pick_load()
    require("mini.extra").pickers.git_hunks()
end)
vim.keymap.set("n", "<leader>?", function ()
    pick_load()
    require("mini.extra").pickers.keymaps()
end)
