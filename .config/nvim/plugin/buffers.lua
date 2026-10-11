local last_bufs = {}

---@param current_buf number
---@return number | nil
local function switch_buf(current_buf)
    local target

    for _, b in ipairs(last_bufs) do
        if b ~= current_buf
            and vim.api.nvim_buf_is_valid(b)
            and vim.bo[b].buflisted then
            target = b
        end
    end

    if target then
        vim.api.nvim_set_current_buf(target)
    end

    return target
end

vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        local current = vim.api.nvim_get_current_buf()

        for i, b in ipairs(last_bufs) do
            if b == current then
                table.remove(last_bufs, i)
            end
        end

        table.insert(last_bufs, 1, current)

        if #last_bufs > 10 then
            table.remove(last_bufs, #last_bufs)
        end
    end
})

vim.api.nvim_create_user_command("BufferDelete", function()
    local current = vim.api.nvim_get_current_buf()

    if switch_buf(current) then
        vim.api.nvim_buf_delete(current, {})
    else
        vim.notify("This is the last buffer", vim.log.levels.WARN)
    end
end, {})

vim.api.nvim_create_user_command("BufferPrevious", function()
    local current = vim.api.nvim_get_current_buf()
    switch_buf(current)
end, {})
