--- Thin layer over `vim.pack` that keeps it out of the startup path.
--- Plugins are registered with `add()`, put on the runtimepath with `packadd` when first used,
--- and only handed to `vim.pack` (which reads/validates the lockfile) after the first draw.
local M = {}

local opt_dir = vim.fn.stdpath("data") .. "/site/pack/core/opt/"
local pending = {}

--- Hand all registered plugins to `vim.pack` so they count as active (needed by `:packupdate` etc.)
function M.flush()
	if #pending == 0 then
		return
	end
	local specs = pending
	pending = {}
	for _, spec in ipairs(specs) do
		if spec.range then
			spec.version = vim.version.range(spec.range)
			spec.range = nil
		end
	end
	vim.pack.add(specs, { confirm = false, load = function() end })
end

--- Same specs as `vim.pack.add()`, plus `range` (a string for `vim.version.range()`)
---@param specs table[]
function M.add(specs)
	local missing = false
	for _, spec in ipairs(specs) do
		pending[#pending + 1] = spec
		missing = missing or not vim.uv.fs_stat(opt_dir .. (spec.name or spec.src:match("[^/]+$")))
	end
	-- Not installed yet (new machine or new plugin): install right away
	if missing then
		M.flush()
	end
end

--- Run `fn` after the UI has attached and the first screen has been drawn
---@param fn fun()
function M.after_draw(fn)
	vim.api.nvim_create_autocmd("UIEnter", {
		once = true,
		callback = function()
			vim.defer_fn(fn, 1)
		end,
	})
end

return M
