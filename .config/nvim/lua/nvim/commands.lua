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
            return (buf_access_time[x] or 0) > (buf_access_time[y] or 0)
        end)
end

local function open_previous_buffer()
    vim.cmd.buffer(vim.iter(bufs_by_last_access())
        :find(function(x)
            return x ~= vim.api.nvim_get_current_buf()
        end))
end

local function close_buffer_to_oil()
    local ok, oil = pcall(require, "oil")
    local buf = vim.fn.bufnr("%")
    vim.print(buf)
    if not ok then
        vim.cmd.Explore()
    else
        oil.open()
    end
    vim.api.nvim_buf_delete(buf, { force = vim.bo[buf].buftype == "terminal" })
end

local function close_buffer()
    local buf = vim.fn.bufnr("%")

    local buffers = vim.iter(vim.api.nvim_list_bufs())
        :filter(function(b)
            return vim.fn.buflisted(b) == 1 and b ~= buf
        end)
        :totable()

    local buf_type = vim.bo.buftype

    if #buffers > 0 then
        open_previous_buffer()
    else
        local ok, oil = pcall(require, "oil")
        if not ok then
            vim.cmd.Explore()
        else
            oil.open()
        end
    end

    vim.api.nvim_buf_delete(buf, { force = buf_type == "terminal" })
end

local function open_terminal()
    local terms = vim.iter(vim.api.nvim_list_bufs())
        :filter(function(b)
            return vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and vim.bo[b].buftype == "terminal"
        end):
        map(vim.fn.bufname)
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

vim.api.nvim_create_user_command("OpenPreviousBuffer", open_previous_buffer, {})
vim.api.nvim_create_user_command("CloseBuffer", close_buffer, {})
vim.api.nvim_create_user_command("CloseBufferToOil", close_buffer_to_oil, {})
vim.api.nvim_create_user_command("OpenTerminal", open_terminal, {})
