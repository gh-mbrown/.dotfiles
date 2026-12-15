require("utils.pack").add({
	{ src = _G.mini_root .. "mini.statusline" },
})

local function get_lsps()
	-- Accessing vim.lsp loads the whole module (~1ms); nothing can be attached before it is loaded
	if not package.loaded["vim.lsp"] then
		return nil
	end
	local names = vim.iter(vim.lsp.get_clients({ bufnr = 0 }))
		:map(function(client)
			return client.name
		end)
		:totable()

	if #names > 1 then
		return names[1] .. "+"
	else
		return names[1]
	end
end

require("utils.pack").after_draw(function()
	vim.cmd.packadd("mini.statusline")
	local sl = require("mini.statusline")
	sl.setup({
		content = {
			active = function()
				local mode, mode_hl = sl.section_mode({ trunc_width = 120 })
				local git = sl.section_git({ trunc_width = 40 })
				local diff = sl.section_diff({ trunc_width = 75 })
				local diagnostics = sl.section_diagnostics({ trunc_width = 75 })
				local lsp = get_lsps()

				return sl.combine_groups({
					{ hl = mode_hl, strings = { string.upper(mode) } },
					{ hl = "MiniStatuslineDevInfo", strings = { git, diff, diagnostics } },
					"%<",
					{ hl = "MiniStatuslineFilename", strings = { "%f%m%r" } },
					"%=",
					{ hl = "MiniStatuslineFileinfo", strings = { lsp } },
					{ hl = mode_hl, strings = { "%l|%2v" } },
				})
			end,
			inactive = function()
				return sl.combine_groups({
					{ hl = "MiniStatuslineFilename", strings = { "%f%m%r" } },
				})
			end,
		},
	})
end)
