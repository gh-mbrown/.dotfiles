vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "telescope.fzf-native.nvim" and (kind == "install" or kind == "update") then
            vim.system({ "cmake", "-S.", "-Bbuild", "-DCMAKE_BUILD_TYPE=Release" }, { cwd = ev.data.path })
            vim.system({ "cmake", "--build", "build", "--config", "Release", "--target", "install" },
                { cwd = ev.data.path })
        end
    end
})

vim.pack.add({
        { src = _G.git_root .. "nvim-telescope/telescope.nvim" },
        { src = _G.git_root .. "nvim-telescope/telescope-fzf-native.nvim" },
        { src = _G.git_root .. "nvim-lua/plenary.nvim" },
        { src = _G.git_root .. "nvim-tree/nvim-web-devicons" },
    },
    {
        confirm = false,
        load = function() end
    })

local loaded = false
local function load_telescope()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("telescope.nvim")
    vim.cmd.packadd("telescope-fzf-native.nvim")
    vim.cmd.packadd("plenary.nvim")
    vim.cmd.packadd("nvim-web-devicons")

    require("telescope").setup({
        defaults = {
            mappings = {
                i = {
                    ["<Esc>"] = "close",
                }
            },
            sorting_strategy = "ascending",
            layout_config = {
                horizontal = {
                    prompt_position = "top",
                }
            },
            path_display = "filename_first"
        },
        extensions = {
            fzf = {
                fuzzy = true,
                override_generic_sorter = true,
                override_file_sorter = true,
                case_mode = "smart_case",
            }
        }
    })
end

vim.keymap.set("n", "<leader>pf", function()
    load_telescope()
    require("telescope.builtin").git_files()
end)
vim.keymap.set("n", "<leader>ff", function()
    load_telescope()
    require("telescope.builtin").find_files()
end)
vim.keymap.set("n", "<leader>/", function ()
    load_telescope()
    require("telescope.builtin").live_grep()
end)
vim.keymap.set("n", "<leader>pb", function ()
    load_telescope()
    require("telescope.builtin").buffers()
end)
vim.keymap.set("n", "<leader>ph", function ()
    load_telescope()
    require("telescope.builtin").help_tags()
end)
vim.keymap.set("n", "<leader>pd", function ()
    load_telescope()
    require("telescope.builtin").diagnostics()
end)
vim.keymap.set("n", "<leader>pt", function ()
    load_telescope()
    require("telescope.builtin").treesitter()
end)
vim.keymap.set("n", "<leader>ps", function()
    load_telescope()
    require("telescope.builtin").lsp_document_symbols()
end)
vim.keymap.set("n", "<leader>pS", function ()
    load_telescope()
    require("telescope.builtin").lsp_workspace_symbols()
end)
vim.keymap.set("n", "gr", function ()
    load_telescope()
    require("telescope.builtin").lsp_references()
end)
vim.keymap.set("n", "gd", function ()
    load_telescope()
    require("telescope.builtin").lsp_definitions()
end)
vim.keymap.set("n", "gi", function ()
    load_telescope()
    require("telescope.builtin").lsp_implementations()
end)
vim.keymap.set("n", "<leader>gb", function ()
    load_telescope()
    require("telescope.builtin").git_branches()
end)
vim.keymap.set("n", "<leader>gh", function ()
    load_telescope()
    require("telescope.builtin").git_status()
end)
vim.keymap.set("n", "<leader>gs", function ()
    load_telescope()
    require("telescope.builtin").git_stash()
end)
vim.keymap.set("n", "<leader>?", function ()
    load_telescope()
    require("telescope.builtin").keymaps()
end)
vim.keymap.set("n", "<leader>pn", function ()
    if not pcall(require, "notify") then return end
    load_telescope()
    require("telescope").extensions.notify.notify()
end)
