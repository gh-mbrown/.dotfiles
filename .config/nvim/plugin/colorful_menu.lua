vim.pack.add({
        { src = _G.git_root .. "xzbdmw/colorful-menu.nvim" },
    },
    {
        confirm = false,
        load = function() end
    })

local kind_map = {
    [1] = "Text",
    [2] = "Method",
    [3] = "Function",
    [4] = "Constructor",
    [5] = "Field",
    [6] = "Variable",
    [7] = "Class",
    [8] = "Interface",
    [9] = "Module",
    [10] = "Property",
    [11] = "Unit",
    [12] = "Value",
    [13] = "Enum",
    [14] = "Keyword",
    [15] = "Snippet",
    [16] = "Color",
    [17] = "File",
    [18] = "Reference",
    [19] = "Folder",
    [20] = "EnumMember",
    [21] = "Constant",
    [22] = "Struct",
    [23] = "Event",
    [24] = "Operator",
    [25] = "TypeParameter",
}

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        vim.cmd.packadd("colorful-menu.nvim")
        local colorful = require("colorful-menu")
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        if not client:supports_method("textDocument/completion") then
            return
        end

        vim.lsp.completion.enable(true, client.id, args.buf, {
            autotrigger = false,
            convert = function(item)
                local nchigh = colorful.native_completion_highlight(item, client)
                local abbr = item.label:gsub("%b()", ""):gsub("%b{}", ""):match("[%w_.]+.*") or item.label
                local menu = "[LSP]"
                return {
                    abbr = abbr,
                    abbr_hlgroup = nchigh and nchigh.highlights or nil,
                    label = nchigh and nchigh.label or item.label,
                    menu = menu,
                    kind = kind_map[item.kind] or item.kind,
                    kind_hlgroup = nchigh and nchigh.highlights or nil,
                }
            end,
            cmp = function(a, b)
                local a_is_lsp = vim.tbl_get(a, "user_data", "nvim", "lsp", "client_id") ~= nil
                local b_is_lsp = vim.tbl_get(b, "user_data", "nvim", "lsp", "client_id") ~= nil
                if a_is_lsp ~= b_is_lsp then
                    return a_is_lsp
                end
                return false
            end,
        })
    end
})
