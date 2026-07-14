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

local netrw_buf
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

vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        vim.schedule(function()
            local bufname = vim.api.nvim_buf_get_name(0)
            if vim.fn.isdirectory(bufname) == 0 then
                _, netrw_buf = pcall(vim.fn.expand, "#:p:h")
                return
            end

            if netrw_buf == bufname then
                netrw_buf = nil
                return
            else
                netrw_buf = bufname
            end

            vim.api.nvim_buf_set_option(0, "bufhidden", "wipe")
            telescope_load()
            require("telescope.builtin").find_files({
                hidden = true,
            })
        end)
    end
})

vim.keymap.set("n", "<leader>pf", function()
    telescope_load()
    require("telescope.builtin").git_files()
end)
vim.keymap.set("n", "<leader>ff", function()
    telescope_load()
    require("telescope.builtin").find_files()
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

local function get_dirs(dirs, path)
    dirs = dirs or { "/" }
    path = path or vim.fn.getcwd()
    local fs = vim.loop.fs_scandir(path)
    if fs then
        while true do
            local name, type = vim.loop.fs_scandir_next(fs)
            if not name then break end
            if type == "directory" then
                local full_path = path .. "/" .. name
                local rel_path = string.gsub(full_path, vim.fn.getcwd(), "")
                table.insert(dirs, rel_path)
                get_dirs(dirs, full_path)
            end
        end
    end
    return dirs
end

local function get_all(all, path)
    all = all or {}
    path = path or vim.fn.getcwd()
    local fs = vim.loop.fs_scandir(path)
    if fs then
        while true do
            local name = vim.loop.fs_scandir_next(fs)
            if not name then break end
            local full_path = vim.fs.joinpath(path, name)
            local rel_path = string.gsub(full_path, vim.fn.getcwd(), "")
            table.insert(all, rel_path)
            get_all(all, full_path)
        end
    end
    return all
end

local function make_picker(items, prompt, func)
    local config = require("telescope.config").values
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")
    require("telescope.pickers").new({}, {
        prompt_title = prompt,
        finder = require("telescope.finders").new_table({
            results = items
        }),
        previewer = nil,
        sorter = config.generic_sorter({}),
        attach_mappings = function(prompt_bufnr, _)
            actions.select_default:replace(function()
                local selection = action_state.get_selected_entry()
                actions.close(prompt_bufnr)
                func(selection[1])
            end)
            return true
        end
    }):find()
end

vim.keymap.set("n", "<leader>fn", function()
    telescope_load()
    make_picker(get_dirs(), "New File", function(sel)
        vim.ui.input({ prompt = "New File Name: " }, function(name)
            if name then
                local full_path = vim.fs.joinpath(vim.fn.getcwd(), sel, name)
                vim.cmd("edit " .. full_path)
            end
        end)
    end)
end)
vim.keymap.set("n", "<leader>fd", function()
    telescope_load()
    make_picker(get_dirs(), "New Directory", function(sel)
        vim.ui.input({ prompt = "New Directory Name: " }, function(name)
            if name then
                local full_path = vim.fs.joinpath(vim.fn.getcwd(), sel, name)
                vim.fn.mkdir(full_path)
            end
        end)
    end)
end)

vim.keymap.set("n", "<leader>fx", function()
    telescope_load()
    make_picker(get_all(), "Delete Item", function(sel)
        vim.ui.input({ prompt = "Delete " .. sel .. " [y/n]: "}, function (choice)
            if choice == "y" then
                local full_path = vim.fs.joinpath(vim.fn.getcwd(), sel)
                vim.fs.rm(full_path, {
                    recursive = vim.fn.isdirectory(full_path) == 1
                })
            end
        end)
    end)
end)
