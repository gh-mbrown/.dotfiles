_G.git_root = "https://github.com/"
vim.loader.enable()
vim.g.mapleader = " "

vim.o.undofile = true
vim.o.autoread = true
vim.o.laststatus = 3
vim.o.mouse = "a"
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.cindent = true
vim.opt.cinoptions = {
    "g0",
    "N-s",
    "t0",
    "(0",
}
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.showmode = true
vim.o.incsearch = true
vim.o.hlsearch = true
vim.o.termguicolors = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.backup = false
vim.o.scrolloff = 8
vim.o.signcolumn = "yes"
vim.opt.isfname:append("@-@")
vim.o.updatetime = 50
vim.o.winborder = "rounded"
vim.o.wrap = true
vim.o.guicursor = "n-v-c-i:block"
vim.o.pumborder = "rounded"
vim.o.pumheight = 10
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.cursorline = true
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_2html_plugfalsein = 1
vim.g.did_install_default_menus = 1
vim.g.loaded_gzip = 1
vim.g.loaded_getscript = 1
vim.g.loaded_getscriptPlugin = 1
vim.g.loaded_logiPat = 1
vim.g.loaded_matchit = 1
vim.g.loaded_nvim_dir_plugin = 1
vim.g.loaded_nvim_zip_plugin = 1
vim.g.loaded_remote_plugins = 1
vim.g.loaded_rrhelper = 1
vim.g.loaded_tar = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_tutor_mode_plugin = 1
vim.g.loaded_vimball = 1
vim.g.loaded_vimballPlugin = 1
vim.g.loaded_zip = 1
vim.g.loaded_zipPlugin = 1

-- Keymaps
vim.keymap.set("v", "<leader>y", '"+y', { desc = "Yank to register" })
vim.keymap.set("n", "<leader>rr", "<cmd>restart<CR>", { desc = "Restart Nvim" })
vim.keymap.set("n", "<leader>cl", "<cmd>checkhealth vim.lsp<CR>", { desc = "Check LSP Health" })
vim.keymap.set("n", "<leader>ws", "<cmd>split<CR>", { desc = "Split Screen" })
vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<CR>", { desc = "Split Screen Vertical" })
vim.keymap.set("n", "<leader>wq", "<cmd>close<CR>", { desc = "Close Window" })
vim.keymap.set("n", "<leader>wt", "<cmd>tabclose<CR>", { desc = "Close Tab" })
vim.keymap.set("n", "<leader>ii", "<cmd>Inspect<CR>", { desc = "Inspect" })
vim.keymap.set("t", "<esc>", "<C-\\><C-n>", { desc = "To Normal Mode" })
vim.keymap.set("v", "<", "<gv", { desc = "Outdent" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent" })
vim.keymap.set("n", "<", "<<", { desc = "Outdent" })
vim.keymap.set("n", ">", ">>", { desc = "Indent" })
vim.keymap.set("v", "p", "P", { desc = "Paste" })
vim.keymap.set("n", "<C-n>", "<cmd>nohlsearch<CR>", { desc = "Clear Search" })
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move Lines Down", silent = true })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move Lines Up", silent = true })

-- Autocmds
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.on_yank()
    end,
})

local function set_rel_numbers()
    vim.wo.number = true
    vim.wo.relativenumber = true
end

vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
    pattern = "term://*",
    callback = set_rel_numbers
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "help",
    callback = set_rel_numbers
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        vim.keymap.set(
            { "n", "x" },
            "<leader>ca",
            vim.lsp.buf.code_action,
            { buffer = args.buf, desc = "Code Actions" }
        )
        vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { buffer = args.buf, desc = "Code Rename" })
        vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, { buffer = args.buf, desc = "Code Format" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = args.buf, desc = "LSP Hover" })
        vim.keymap.set("n", "J", vim.diagnostic.open_float, { desc = "Hover Diagnostic Info", buffer = args.buf })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Display All References", buffer = args.buf })
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definiton", buffer = args.buf })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Goto Implementations", buffer = args.buf })
        vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, { desc = "Goto Type Definition", buffer = args.buf })
        vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })

        local success, comp = pcall(require, "mini.completion")
        if success then
            local cap = comp.get_lsp_capabilities()
            vim.lsp.config(vim.lsp.get_client_by_id(args.data.client_id).name, { capabilities = cap })
        end
    end,
})

vim.api.nvim_create_autocmd("LspAttach", {
    once = true,
    callback = function()
        vim.diagnostic.config({
            virtual_text = {
                spacing = 4,
                source = "if_many",
                prefix = "●",
            },
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "✘",
                    [vim.diagnostic.severity.WARN] = "▲",
                    [vim.diagnostic.severity.INFO] = "⚠",
                    [vim.diagnostic.severity.HINT] = "⚡",
                },
            },
            underline = true,
            update_in_insert = false,
            severity_sort = true,
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
            },
        })
    end,
})
