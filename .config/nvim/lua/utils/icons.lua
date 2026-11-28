local M = {}

function M.get_icon_filetype(filetype)
	vim.cmd.IconsLoad()
	local ok, icons = pcall(require, "mini.icons")
	return ok and icons.get("filetype", filetype) or nil
end

return M
