vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.files" },
        { src = _G.git_root .. "nvim-mini/mini.icons" },
    },
    {
        confirm = false,
        load = function() end,
    })

local loaded = false
local function files_load()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("mini.files")
    vim.cmd.packadd("mini.icons")

    require("mini.files").setup({
        mappings = {
            close = "<Esc>",
            go_in = "<CR>",
            go_in_plus = "<CR>",
            go_out = "-",
            go_out_plus = "-",
        },
        options = {
            use_as_default_explorer = false,
        },
        windows = {
            preview = true,
            width_preview = 80,
        }
    })
    require("mini.icons").setup()
end

vim.keymap.set("n", "<leader>fo", function ()
    files_load()
    require("mini.files").open()
end)
