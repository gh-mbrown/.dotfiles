require("utils.pack").add({
	{ src = _G.mini_root .. "mini.pick" },
	{ src = _G.mini_root .. "mini.extra" },
})

---Passes in function name, package to require, module to call function, and options to load picker
---@param func string
---@param module string|nil
---@param local_opts table|nil
---@param to_require string|nil
---@param opts table|nil
local function load_pick_run_func(func, module, local_opts, to_require, opts)
	to_require = to_require and to_require or "mini.pick"
	module = module and module or "builtin"
	local_opts = local_opts and local_opts or {}
	opts = opts and opts or {}
	vim.cmd.PickLoad()
	vim.cmd.IconsLoad()
	require(to_require)[module][func](local_opts, opts)
end

local select = function(_, _, _, _)
	vim.print("Not Implemented")
end

vim.ui.select = function(items, opts, on_choice)
	vim.cmd.PickLoad()
	select(items, opts, on_choice, {})
end

local loaded = false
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
			delete_left = "<C-z>",
			scroll_down = "<C-d>",
			scroll_up = "<C-u>",
		},
		options = {
			use_cache = true,
		},
		window = {
			config = function()
				local height = math.floor(0.75 * vim.o.lines)
				local width = math.floor(0.75 * vim.o.columns)
				return {
					anchor = "NW",
					height = height,
					width = width,
					row = math.floor(0.5 * (vim.o.lines - height)),
					col = math.floor(0.5 * (vim.o.columns - width)),
				}
			end,
			prompt_caret = "󰗧",
		},
	})
	require("mini.extra").setup()

	select = pick.ui_select
end, {})

vim.api.nvim_create_user_command("PickGitFilesTracked", function()
	load_pick_run_func("git_files", "pickers", nil, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickGitFilesUntracked", function()
	load_pick_run_func("git_files", "pickers", { scope = "untracked" }, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickFiles", function()
	load_pick_run_func("files", nil, { tool = "fd" })
end, {})

vim.api.nvim_create_user_command("PickGrep", function()
	load_pick_run_func("grep_live")
end, {})

vim.api.nvim_create_user_command("PickBuffers", function()
	local current_buf = vim.api.nvim_get_current_buf()
	load_pick_run_func("buffers", nil, { include_current = false }, nil, {
		mappings = {
			close_buffer = {
				char = "<M-d>",
				func = function()
					local pick = require("mini.pick")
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

vim.api.nvim_create_user_command("PickHelp", function()
	load_pick_run_func("help")
end, {})

vim.api.nvim_create_user_command("PickCommands", function()
	load_pick_run_func("commands", "pickers", {}, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickDiagnosticsCurrent", function()
	load_pick_run_func("diagnostic", "pickers", { scope = "current" }, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickDiagnosticsAll", function()
	load_pick_run_func("diagnostic", "pickers", { scope = "all" }, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickGitBranchesLocal", function()
	load_pick_run_func("git_branches", "pickers", { scope = "local" }, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickGitBranchesRemotes", function()
	load_pick_run_func("git_branches", "pickers", { scope = "remotes" }, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickGitCommits", function()
	load_pick_run_func("git_commits", "pickers", nil, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickGitHunks", function()
	load_pick_run_func("git_hunks", "pickers", nil, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickKeymaps", function()
	load_pick_run_func("keymaps", "pickers", nil, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickDocumentSymbol", function()
	load_pick_run_func("lsp", "pickers", { scope = "document_symbol" }, "mini.extra")
end, {})

vim.api.nvim_create_user_command("PickWorkspaceSymbol", function()
	load_pick_run_func("lsp", "pickers", { scope = "workspace_symbol" }, "mini.extra")
end, {})

-- LSP locations: jump straight there when there is one result, otherwise pick from the list
---@param item vim.quickfix.entry
local function lsp_jump(item)
	-- Same as the built-in vim.lsp.buf.definition(): <C-t> and <C-o> come back here
	local win = vim.api.nvim_get_current_win()
	local from = vim.fn.getpos(".")
	from[1] = vim.api.nvim_get_current_buf()
	vim.fn.settagstack(win, { items = { { tagname = vim.fn.expand("<cword>"), from = from } } }, "t")
	vim.cmd("normal! m'")

	local buf = vim.fn.bufadd(item.filename)
	vim.bo[buf].buflisted = true
	vim.api.nvim_win_set_buf(win, buf)
	vim.api.nvim_win_set_cursor(win, { item.lnum, math.max(item.col - 1, 0) })
	vim.cmd("normal! zv")
end

---@param method "definition"|"references"|"implementation"|"type_definition"
local function lsp_pick(method)
	local opts = {
		on_list = function(data)
			local items = data.items
			if #items == 1 then
				return lsp_jump(items[1])
			end

			vim.cmd.PickLoad()
			vim.cmd.IconsLoad()
			for _, item in ipairs(items) do
				item.path = item.filename
				item.text = string.format(
					"%s│%d│%d│ %s",
					vim.fn.fnamemodify(item.filename, ":~:."),
					item.lnum,
					item.col,
					vim.trim(item.text or "")
				)
			end
			local pick = require("mini.pick")
			pick.start({
				source = {
					name = data.title,
					items = items,
					show = function(buf, items_to_show, query)
						pick.default_show(buf, items_to_show, query, { show_icons = true })
					end,
				},
			})
		end,
	}

	-- No results: vim.lsp.buf reports "No locations found" itself and never calls on_list
	if method == "references" then
		vim.lsp.buf.references({ includeDeclaration = false }, opts)
	else
		vim.lsp.buf[method](opts)
	end
end

for cmd, method in pairs({
	PickLspDefinition = "definition",
	PickLspReferences = "references",
	PickLspImplementation = "implementation",
	PickLspTypeDefinition = "type_definition",
}) do
	vim.api.nvim_create_user_command(cmd, function()
		lsp_pick(method)
	end, {})
end

vim.keymap.set("n", "<leader>pp", "<cmd>PickGitFilesTracked<CR>", { desc = "Pick Tracked Git Files" })
vim.keymap.set("n", "<leader>pu", "<cmd>PickGitFilesUntracked<CR>", { desc = "Pick Untracked Git Files" })
vim.keymap.set("n", "<leader>pf", "<cmd>PickFiles<CR>", { desc = "Pick Files" })
vim.keymap.set("n", "<leader>pg", "<cmd>PickGrep<CR>", { desc = "Pick Grep" })
vim.keymap.set("n", "<leader>pb", "<cmd>PickBuffers<CR>", { desc = "Pick Buffers" })
vim.keymap.set("n", "<leader>ph", "<cmd>PickHelp<CR>", { desc = "PickHelp" })
vim.keymap.set("n", "<leader>pc", "<cmd>PickCommands<CR>", { desc = "Pick Commands" })
vim.keymap.set("n", "<leader>pd", "<cmd>PickDiagnosticsCurrent<CR>", { desc = "Pick Diagnostics Current" })
vim.keymap.set("n", "<leader>pD", "<cmd>PickDiagnosticsAll<CR>", { desc = "Pick Diagnostics All" })
vim.keymap.set("n", "<leader>gb", "<cmd>PickGitBranchesLocal<CR>", { desc = "Pick Local Git Branches" })
vim.keymap.set("n", "<leader>gr", "<cmd>PickGitBranchesRemotes<CR>", { desc = "Pick Remote Git Branches" })
vim.keymap.set("n", "<leader>gc", "<cmd>PickGitCommits<CR>", { desc = "Pick Git Commits" })
vim.keymap.set("n", "<leader>gh", "<cmd>PickGitHunks<CR>", { desc = "Pick Git Hunks" })
vim.keymap.set("n", "<leader>pk", "<cmd>PickKeymaps<CR>", { desc = "Pick Keymaps" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		vim.keymap.set(
			"n",
			"<leader>ps",
			"<cmd>PickDocumentSymbol<CR>",
			{ desc = "Pick Document Symbol", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"<leader>pw",
			"<cmd>PickWorkspaceSymbol<CR>",
			{ desc = "Pick Workspace Symbol", buffer = args.buf }
		)
		vim.keymap.set("n", "gd", "<cmd>PickLspDefinition<CR>", { desc = "LSP Definition", buffer = args.buf })
		vim.keymap.set(
			"n",
			"gr",
			"<cmd>PickLspReferences<CR>",
			{ desc = "LSP References", buffer = args.buf, nowait = true }
		)
		vim.keymap.set("n", "gi", "<cmd>PickLspImplementation<CR>", { desc = "LSP Implementation", buffer = args.buf })
		vim.keymap.set("n", "gt", "<cmd>PickLspTypeDefinition<CR>", { desc = "LSP Type Definition", buffer = args.buf })
	end,
})
