local M = {}
M.__index = M

M.in_string = function()
	local ok, parser = pcall(vim.treesitter.get_parser, 0, nil, { error = false })
	if ok and parser then
		local lnum, col = unpack(vim.api.nvim_win_get_cursor(0))
		local row = lnum - 1
		parser:parse({ row, lnum })
		local node = vim.treesitter.get_node({ pos = { row, math.max(0, (col - 1)) }, ignore_injections = false })
		local found = false
		while node and not found do
			local kind = node:type()
			local sr, sc, er, ec = node:range()
			local inside = (
				((sr < row) or ((sr == row) and (sc < col))) and ((row < er) or ((row == er) and (col < ec)))
			)
			if kind:find("interpolation") or kind:find("substitution") then
				node = nil
			elseif inside and kind:find("string") then
				found = true
			else
				node = node:parent()
			end
		end
		return found
	else
		return nil
	end
end

return M
