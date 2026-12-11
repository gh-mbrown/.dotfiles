require("utils.pack").add({
	{ src = _G.git_root .. "catppuccin/nvim", name = "catppuccin" },
})

local loaded = false
vim.api.nvim_create_user_command("CatppuccinLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("catppuccin")

	require("catppuccin").setup({
		flavour = "mocha",
		transparent_background = false,
		float = {
			transparent = false,
			solid = true,
		},
		no_italic = true,
		custom_highlights = function(colors)
			return {
				CursorLine = { bg = colors.none },
				MiniPickPreviewLine = { bg = colors.overlay0 },
				MiniPickMatchCurrent = { bg = colors.overlay0 },
			}
		end,
		auto_integrations = false,
		integrations = {
			mini = {
				enabled = true,
				indentscope_color = "",
			},
			hop = true,
			blink_indent = true,
			blink_pairs = true,
			blink_cmp = {
				style = "bordered",
			},
			telescope = {
				enabled = true,
			},
			which_key = true,
			notify = true,
		},
	})
end, {})

vim.api.nvim_create_autocmd("ColorSchemePre", {
	pattern = "catppuccin*",
	command = "CatppuccinLoad",
})

-- Catppuccin compiles itself to a cache file. Run that directly, without loading the plugin,
-- unless this file or the plugin has changed since it was compiled.
local function mtime(path)
	local stat = vim.uv.fs_stat(path)
	return stat and stat.mtime.sec + stat.mtime.nsec / 1e9
end

local cache = vim.fn.stdpath("cache") .. "/catppuccin/mocha"
local compiled = mtime(cache)
local config = mtime(debug.getinfo(1, "S").source:sub(2))
local plugin = mtime(vim.fn.stdpath("data") .. "/site/pack/core/opt/catppuccin/.git")
local theme = compiled and config and plugin and compiled > math.max(config, plugin) and loadfile(cache)

if theme then
	theme("mocha")
else
	vim.cmd.colorscheme("catppuccin")
	-- Catppuccin only rewrites the cache if its options changed, so mark it as fresh
	local now = os.time() + 1
	vim.uv.fs_utime(cache, now, now)
end
