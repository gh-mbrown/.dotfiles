vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "telescope-fzf-native.nvim" and (kind == "install" or kind == "update") then
            vim.system({ "cmake", "-S.", "-Bbuild", "-DCMAKE_BUILD_TYPE=Release" }, { cwd = ev.data.path }):wait()
            vim.system({ "cmake", "--build", "build", "--config", "Release", "--target", "install" },
                { cwd = ev.data.path }):wait()
        end
    end
})
vim.pack.add({
        { src = GIT_ROOT .. "nvim-telescope/telescope.nvim" },
        { src = GIT_ROOT .. "nvim-lua/plenary.nvim" },
        { src = GIT_ROOT .. "nvim-telescope/telescope-fzf-native.nvim" },
        { src = GIT_ROOT .. "nvim-telescope/telescope-ui-select.nvim" },
    },
    {
        confirm = false,
        load = function() end
    })

local loaded = false
local function telescope_load()
    if loaded then return end
    loaded = true
    vim.cmd.packadd("plenary.nvim")
    vim.cmd.packadd("telescope-fzf-native.nvim")
    vim.cmd.packadd("telescope-ui-select.nvim")
    vim.cmd.packadd("telescope.nvim")

    local telescope = require("telescope")
    telescope.setup({
        defaults = {
            sorting_strategy = "ascending",
            mappings = {
                i = {
                    ["<Esc>"] = "close"
                }
            },
            layout_config = {
                horizontal = {
                    prompt_position = "top"
                }
            },
            path_display = { "filename_first" }
        },
        pickers = {
        },
        extensions = {
            fzf = {
                fuzzy = true,
                override_generic_sorter = true,
                override_file_sorter = true,
                case_mode = "smart_case"
            },
            file_browser = {
                hijack_netrw = true,
            },
        }
    })
    telescope.load_extension("fzf")
    telescope.load_extension("ui-select")
end

vim.keymap.set("n", "<leader>pf", function()
    telescope_load()
    require("telescope.builtin").git_files()
end)
vim.keymap.set("n", "<leader>ff", function()
    telescope_load()
    require("telescope.builtin").find_files({
        hidden = true
    })
end)
vim.keymap.set("n", "<leader>/", function()
    telescope_load()
    require("telescope.builtin").live_grep()
end)
vim.keymap.set({ "n", "x" }, "<leader>\\", function()
    telescope_load()
    require("telescope.builtin").grep_string()
end)
vim.keymap.set("n", "<leader>pb", function()
    telescope_load()
    require("telescope.builtin").buffers()
end)
vim.keymap.set("n", "<leader>ph", function()
    telescope_load()
    require("telescope.builtin").help_tags()
end)
vim.keymap.set("n", "<leader>ch", function()
    telescope_load()
    require("telescope.builtin").command_history()
end)
vim.keymap.set("n", "<leader>cc", function()
    telescope_load()
    require("telescope.builtin").commands()
end)
vim.keymap.set("n", "<leader>sh", function()
    telescope_load()
    require("telescope.builtin").search_history()
end)
vim.keymap.set("n", "<leader>?", function()
    telescope_load()
    require("telescope.builtin").keymaps()
end)
vim.keymap.set("n", "gd", function()
    telescope_load()
    require("telescope.builtin").lsp_definitions()
end)
vim.keymap.set("n", "gr", function()
    telescope_load()
    require("telescope.builtin").lsp_references()
end)
vim.keymap.set("n", "gi", function()
    telescope_load()
    require("telescope.builtin").lsp_implementations()
end)
vim.keymap.set("n", "gD", function()
    telescope_load()
    require("telescope.builtin").lsp_type_definitions()
end)
vim.keymap.set("n", "<leader>pd", function()
    telescope_load()
    require("telescope.builtin").diagnostics()
end)
vim.keymap.set("n", "<leader>ps", function()
    telescope_load()
    require("telescope.builtin").lsp_document_symbols()
end)
vim.keymap.set("n", "<leader>pS", function()
    telescope_load()
    require("telescope.builtin").lsp_workspace_symbols()
end)
vim.keymap.set("n", "<leader>gb", function()
    telescope_load()
    require("telescope.builtin").git_branches()
end)
vim.keymap.set("n", "<leader>gs", function()
    telescope_load()
    require("telescope.builtin").git_stash()
end)
vim.keymap.set("n", "<leader>pt", function()
    telescope_load()
    require("telescope.builtin").treesitter()
end)
vim.keymap.set("n", "<leader>pn", function()
    telescope_load()
    require("telescope").extensions.notify.notify()
end)
