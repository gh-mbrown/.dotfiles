vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.pick" },
	{ src = _G.git_root .. "nvim-mini/mini.extra" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("PickLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.IconsLoad()
	vim.cmd.packadd("mini.pick")
	vim.cmd.packadd("mini.extra")

	local pick = require("mini.pick")
	pick.setup({
		mappings = {
			scroll_down = "<C-d>",
			scroll_up = "<C-u>",
			delete_left = "<C-z>",
		},
		options = {
			content_from_bottom = false,
		},
		window = {
			config = function()
				local height = math.floor(0.618 * vim.o.lines)
				local width = math.floor(0.618 * vim.o.columns)
				return {
					anchor = "NW",
					height = height,
					width = width,
					row = math.floor(0.5 * (vim.o.lines - height)),
					col = math.floor(0.5 * (vim.o.columns - width)),
				}
			end,
		},
	})
	require("mini.extra").setup()
end, {})

vim.api.nvim_create_user_command("PickFiles", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	local pick = require("mini.pick")
	pick.builtin.cli({
		command = { "fd", "-tf", "-H", "-E", "**/.git" },
	}, {
		source = {
			show = function(buf_id, items, query)
				return pick.default_show(buf_id, items, query, { show_icons = true })
			end,
			name = "Files",
		},
	})
end, {})

vim.api.nvim_create_user_command("PickGitFiles", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.git_files({})
end, {})

vim.api.nvim_create_user_command("PickLiveGrep", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.pick").builtin.grep_live({ tool = "rg" })
end, {})

vim.api.nvim_create_user_command("PickHelp", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.pick").builtin.help({})
end, {})

vim.api.nvim_create_user_command("PickBuffers", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.pick").builtin.buffers({ include_current = false })
end, {})

vim.api.nvim_create_user_command("PickDiagnostics", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.diagnostic({})
end, {})

vim.api.nvim_create_user_command("PickGitBranches", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.git_branches({})
end, {})

vim.api.nvim_create_user_command("PickKeymaps", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.keymaps({})
end, {})

vim.api.nvim_create_user_command("PickDocumentSymbols", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.lsp({ scope = "document_symbol" })
end, {})

vim.api.nvim_create_user_command("PickSymbolsLive", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.lsp({ scope = "workspace_symbol_live" })
end, {})

vim.api.nvim_create_user_command("PickTreesitter", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.treesitter({})
end, {})

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		if vim.env.MY_NVIM_RESTART == "1" then
			return
		end
		local name = vim.api.nvim_buf_get_name(0)
		if name ~= "" and vim.fn.isdirectory(name) == 1 then
			vim.cmd.PickFiles()
			vim.schedule(function()
				vim.cmd("filetype detect")
			end)
		end
	end,
})
