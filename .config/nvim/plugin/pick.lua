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
    vim.cmd.packadd("mini.pick")
    vim.cmd.packadd("mini.extra")
    if loaded then return end
    loaded = true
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
            }
        }
    })
    require("mini.extra").setup({})
    if not package.loaded["mini.icons"] then
        vim.cmd.packadd("mini.icons")
        require("mini.icons").setup({})
    end
end

vim.keymap.set("n", "<leader>pf", function()
    pick_load()
    require("mini.pick").builtin.files({ tool = "git" })
end)
vim.keymap.set("n", "<leader>ff", function()
    pick_load()
    require("mini.pick").builtin.files({ tool = "rg" })
end)
vim.keymap.set("n", "<leader>ph", function ()
    pick_load()
    require("mini.pick").builtin.help()
end)
vim.keymap.set("n", "<leader>pb", function ()
    pick_load()
    require("mini.pick").builtin.buffers()
end)
vim.keymap.set("n", "<leader>/", function ()
    pick_load()
    require("mini.pick").builtin.grep_live()
end)
vim.keymap.set("n", "<leader>pt", function ()
    pick_load()
    require("mini.extra").pickers.treesitter()
end)
vim.keymap.set("n", "<leader>gb", function ()
    pick_load()
    require("mini.extra").pickers.git_branches()
end)
vim.keymap.set("n", "gd", function()
    pick_load()
    require("mini.extra").pickers.lsp({ scope = "definition" })
end)
