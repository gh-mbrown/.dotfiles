local buf_access_time = {}

vim.api.nvim_create_autocmd("BufEnter", {
    callback = function(ev)
        buf_access_time[ev.buf] = vim.uv.hrtime()
    end
})

local function bufs_by_last_access()
    return vim.fn.sort(vim.iter(vim.api.nvim_list_bufs())
        :filter(function(b)
            return vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted
        end)
        :totable(), function(x, y)
            return (buf_access_time[x] or 0) < (buf_access_time[y] or 0)
        end)
end

local function open_previous_buffer()
    vim.cmd.buffer(vim.iter(bufs_by_last_access())
        :find(function(x)
            return x ~= vim.api.nvim_get_current_buf()
        end))
end

local function close_buffer()
    local buf = vim.fn.bufnr("%")

    local buffers = vim.iter(vim.api.nvim_list_bufs())
        :filter(function(b)
            return vim.fn.buflisted(b) == 1 and b ~= buf
        end)
        :totable()

    if #buffers > 0 then
        open_previous_buffer()
        vim.api.nvim_buf_delete(buf, { force = vim.bo[buf].buftype == "terminal" })
    else
        vim.notify("Last Buffer", vim.log.levels.WARN)
    end
end

local function close_buffer_netrw()
    local buf = vim.api.nvim_get_current_buf()
    vim.cmd.Ex()
    vim.api.nvim_buf_delete(buf, { force = vim.bo[buf].buftype == "terminal" })
end

local function open_terminal()
    local terms = vim.iter(vim.api.nvim_list_bufs())
        :filter(function(b)
            return vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and vim.bo[b].buftype == "terminal"
        end)
        :map(vim.fn.bufname)
        :totable()

    if #terms > 1 then
        vim.ui.select(terms, {
            prompt = "Terminals"
        }, function(selection)
            vim.cmd.buffer(selection)
        end)
    elseif #terms == 1 then
        vim.cmd.buffer(terms[1])
    else
        vim.cmd.terminal()
    end
end

local function update_plugins()
    vim.iter(vim.pack.get())
        :filter(function(p)
            return p.active
        end)
        :map(function(p)
            return { p.spec.name }
        end)
        :each(vim.pack.update)
end

local function clean_plugins()
    vim.iter(vim.pack.get())
        :filter(function(p)
            return not p.active
        end)
        :map(function(p)
            return { p.spec.name }
        end)
        :each(vim.pack.del)
end

local function list_plugins()
    local plugins = vim.iter(vim.pack.get())
        :filter(function(p)
            return p.active
        end)
        :map(function(p)
            local s = string.gsub(p.spec.src, git_root, "")
            return s
        end)
        :totable()
    table.sort(plugins)
    require("utils").buffer.list_to_buffer(plugins)
end

vim.api.nvim_create_user_command("OpenPreviousBuffer", open_previous_buffer, {})
vim.api.nvim_create_user_command("CloseBuffer", close_buffer, {})
vim.api.nvim_create_user_command("OpenTerminal", open_terminal, {})
vim.api.nvim_create_user_command("UpdatePlugins", update_plugins, {})
vim.api.nvim_create_user_command("CleanPlugins", clean_plugins, {})
vim.api.nvim_create_user_command("ListPlugins", list_plugins, {})
vim.api.nvim_create_user_command("CloseBufferNR", close_buffer_netrw, {})
vim.api.nvim_create_user_command('Bufferlist', function()
    local items = vim.iter(vim.api.nvim_list_bufs())
        :filter(function(b)
            return vim.fn.buflisted(b) == 1
        end)
        :map(function (b)
            return { bufnr = b, lnum = 1 }
        end)
        :totable()
    vim.fn.setqflist(items)
    vim.cmd('copen')
end, {})
