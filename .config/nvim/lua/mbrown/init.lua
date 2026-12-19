local full_path = debug.getinfo(1, "S").source:sub(2)
local file_name = vim.fs.basename(full_path)
local dir_abs = vim.fs.dirname(full_path)
local dir_name = vim.fn.fnamemodify(dir_abs, ":t")

vim.iter(vim.fs.dir(dir_abs, { depth = 5 }))
	:filter(function(name, type)
		return name ~= file_name and type ~= "directory"
	end)
	:map(function(name)
		local remove_ext = vim.fn.fnamemodify(name, ":r")
		local cleaned = string.gsub(remove_ext, "/", ".")
		return dir_name .. "." .. cleaned
	end)
	:each(require)
