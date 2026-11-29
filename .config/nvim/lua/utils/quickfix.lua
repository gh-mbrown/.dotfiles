local M = {}
M.__index = M

function M.qf_open()
	return vim.fn.getqflist({ winid = 0 }).winid ~= 0
end

return M
