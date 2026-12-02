vim.pack.add({
	_G.mini_root .. "mini.pick",
	_G.mini_root .. "mini.extra",
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
local select = function(_, _, _, _)
	vim.print("Not Implemented")
end

vim.api.nvim_create_user_command("PickLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.pick")
	vim.cmd.packadd("mini.extra")

	local pick = require("mini.pick")
	pick.setup({
		mappings = {
			scroll_down = "<C-d>",
			scroll_up = "<C-u>",
			delete_left = "<C-z>",
			mark = "<M-m>",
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

	select = pick.ui_select

	vim.cmd.IconsLoad()
end, {})

vim.ui.select = function(items, opts, on_choice)
	vim.cmd.PickLoad()
	select(items, opts, on_choice, {})
end

vim.api.nvim_create_user_command("PickGitFilesTracked", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.git_files()
end, {})

vim.api.nvim_create_user_command("PickGitFilesUntracked", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.git_files({ scope = "untracked" })
end, {})

vim.api.nvim_create_user_command("PickFiles", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	local pick = require("mini.pick")
	pick.builtin.cli({
		command = { "fd", "-tf", "-H", "-E", "**/.git" },
	}, {
		source = {
			name = "Files",
			show = function(buf_id, items, query)
				pick.default_show(buf_id, items, query, { show_icons = true })
			end,
		},
	})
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
	local pick = require("mini.pick")
	vim.cmd.FilesClose()
	local current_buf = vim.api.nvim_get_current_buf()
	pick.builtin.buffers({ include_current = false }, {
		mappings = {
			close_buffer = {
				char = "<C-x>",
				func = function()
					local item = pick.get_picker_matches().current

					if item == nil then
						return
					end

					vim.cmd.BufremoveDelete(item.bufnr)

					pick.set_picker_items(vim.iter(vim.api.nvim_list_bufs())
						:filter(function(buf)
							return (vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted) and buf ~= current_buf
						end)
						:map(function(buf)
							return {
								bufnr = buf,
								text = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":."),
							}
						end)
						:totable())
				end,
			},
		},
	})
end, {})

vim.api.nvim_create_user_command("PickDiagnostics", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.diagnostic({ sort_by = "severity" })
end, {})

vim.api.nvim_create_user_command("PickDiagnosticsCurrent", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.diagnostic({ scope = "current", sort_by = "severity" })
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
	require("mini.extra").pickers.lsp({ scope = "workspace_symbol" })
end, {})

vim.api.nvim_create_user_command("PickTreesitter", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.treesitter({})
end, {})

vim.api.nvim_create_user_command("PickCommands", function()
	vim.cmd.PickLoad()
	vim.cmd.FilesClose()
	require("mini.extra").pickers.commands()
end, {})

vim.keymap.set("n", "<leader>pp", "<cmd>PickGitFilesTracked<CR>", { desc = "Pick Tracked Git Files" })
vim.keymap.set("n", "<leader>pu", "<cmd>PickGitFilesUntracked<CR>", { desc = "Pick Untracked Git Files" })
vim.keymap.set("n", "<leader>pf", "<cmd>PickFiles<CR>", { desc = "Pick Files" })
vim.keymap.set("n", "<leader>pg", "<cmd>PickLiveGrep<CR>", { desc = "Pick Live Grep" })
vim.keymap.set("n", "<leader>ph", "<cmd>PickHelp<CR>", { desc = "Pick Help" })
vim.keymap.set("n", "<leader>pb", "<cmd>PickBuffers<CR>", { desc = "Pick Buffers" })
vim.keymap.set("n", "<leader>pd", "<cmd>PickDiagnostics<CR>", { desc = "Pick Diagnostics" })
vim.keymap.set("n", "<leader>pD", "<cmd>PickDiagnosticsCurrent<CR>", { desc = "Pick Diagnostics Current File" })
vim.keymap.set("n", "<leader>gB", "<cmd>PickGitBranches<CR>", { desc = "Pick Git Branches" })
vim.keymap.set("n", "<leader>pk", "<cmd>PickKeymaps<CR>", { desc = "Pick Keymaps" })
vim.keymap.set("n", "<leader>ps", "<cmd>PickDocumentSymbols<CR>", { desc = "Pick Symbols" })
vim.keymap.set("n", "<leader>pS", "<cmd>PickSymbolsLive<CR>", { desc = "Pick Symbols Live" })
vim.keymap.set("n", "<leader>pt", "<cmd>PickTreesitter<CR>", { desc = "Pick Treesitter" })
vim.keymap.set("n", "<leader>pc", "<cmd>PickCommands<CR>", { desc = "Pick Commands" })
