vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
    pattern = "term://*",
    callback = function()
        vim.wo.number = true
        vim.wo.relativenumber = true
        vim.cmd.startinsert()
    end
})

vim.api.nvim_create_autocmd("TermEnter", {
    pattern = "term://*",
    callback = function()
        vim.wo.number = false
        vim.wo.relativenumber = false
    end
})

vim.api.nvim_create_autocmd("TermLeave", {
    pattern = "term://*",
    callback = function()
        vim.wo.number = true
        vim.wo.relativenumber = true
    end
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "help",
    callback = function ()
        vim.wo.number = true
        vim.wo.relativenumber = true
    end
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = { buffer = args.buf }
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        if not client:supports_method("textDocument/completion") then
            return
        end
        vim.lsp.completion.enable(true, client.id, args.buf, {
            autotrigger = true,
            cmp = function(a, b)
                local a_is_lsp = vim.tbl_get(a, "user_data", "nvim", "lsp", "client_id") ~= nil
                local b_is_lsp = vim.tbl_get(b, "user_data", "nvim", "lsp", "client_id") ~= nil
                if a_is_lsp ~= b_is_lsp then
                    return a_is_lsp
                end
                return false
            end
        })
    end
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
    end
})

vim.api.nvim_create_autocmd("CmdlineChanged", {
    callback = function()
        if vim.fn.wildmenumode() == 0 then
            vim.fn.wildtrigger()
        end
    end
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = ".fish_profile",
    command = "setfiletype fish"
})
