local M = {}
M.__index = M

function M.get_icon_filetype(filetype)
	vim.cmd.IconsLoad()
	return require("mini.icons").get("filetype", filetype)
end

return M
