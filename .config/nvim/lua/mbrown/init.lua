local full_path = debug.getinfo(1, "S").source:sub(2)
local dir = vim.fs.dirname(full_path)
local prefix = vim.fs.basename(dir) .. "."

for name, type in vim.fs.dir(dir, { depth = 5 }) do
	if type == "directory" or name:sub(-4) ~= ".lua" or name == "init.lua" then
		goto continue
	end

	require(prefix .. name:sub(1, -5):gsub("/", "."))

	::continue::
end
