require("utils.pack").add({
	{ src = _G.git_root .. "akinsho/toggleterm.nvim" },
})

---Loads ToggleTerm and runs the passed function
---@param func fun()
local function load_term_run_func(func)
	vim.cmd.TerminalLoad()
	func()
end

local loaded = false
vim.api.nvim_create_user_command("TerminalLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("toggleterm.nvim")
	require("toggleterm").setup({
		open_mapping = "<M-`>",
		hide_numbers = false,
		direction = "float",
		float_opts = {
			border = "bold",
			title_pos = "left",
		},
	})
end, {})

vim.api.nvim_create_user_command("TerminalToggle", function()
	load_term_run_func(vim.cmd.ToggleTerm)
end, {})

---Shows the terminal's own buffer in the picker window, so the preview keeps the terminal's colors
---@param win integer picker window
---@param term_buf integer
local function preview_terminal(win, term_buf)
	-- Without events: toggleterm's BufEnter autocmd would start insert mode in the picker window
	local eventignore = vim.o.eventignore
	vim.o.eventignore = "all"
	vim.api.nvim_win_set_buf(win, term_buf)
	vim.o.eventignore = eventignore

	-- Show the bottom of the terminal, as it looks when open: last non-blank line at the bottom of the window
	local last = vim.api.nvim_buf_line_count(term_buf)
	while last > 1 and vim.api.nvim_buf_get_lines(term_buf, last - 1, last, false)[1]:match("^%s*$") do
		last = last - 1
	end
	vim.api.nvim_win_set_cursor(win, { last, 0 })
	vim.api.nvim_win_call(win, function()
		vim.cmd("normal! zb")
	end)
end

local function pick_terminal()
	vim.cmd.TerminalLoad()
	vim.cmd.PickLoad()

	local items = vim.iter(require("toggleterm.terminal").get_all(true))
		:filter(function(term)
			return term.bufnr and vim.api.nvim_buf_is_valid(term.bufnr)
		end)
		:map(function(term)
			-- mini.pick copies items: keep the id and look the terminal up, so toggleterm's own object is used
			return {
				id = term.id,
				bufnr = term.bufnr,
				text = string.format("%d: %s  %s", term.id, term:_display_name(), vim.fn.fnamemodify(term.dir, ":~")),
			}
		end)
		:totable()

	if #items == 0 then
		vim.notify("No terminals open", vim.log.levels.INFO)
		return
	end

	local pick = require("mini.pick")
	pick.start({
		source = {
			name = "Terminals",
			items = items,
			preview = function(_, item)
				local win = pick.get_picker_state().windows.main
				preview_terminal(win, item.bufnr)
			end,
			choose = function(item)
				-- After the picker window has closed, so the terminal gets focus
				vim.schedule(function()
					local term = require("toggleterm.terminal").get(item.id, true)
					if not term then
						return
					end
					if term:is_open() then
						term:focus()
					else
						term:open()
					end
				end)
			end,
		},
	})
end

vim.api.nvim_create_user_command("TerminalSelect", pick_terminal, {})

vim.api.nvim_create_user_command("TerminalNew", function()
	load_term_run_func(vim.cmd.TermNew)
end, {})

vim.api.nvim_create_user_command("TerminalRename", function()
	load_term_run_func(vim.cmd.ToggleTermSetName)
end, {})

vim.keymap.set("n", "<M-`>", "<cmd>TerminalToggle<CR>", { desc = "Terminal Toggle" })
vim.keymap.set("n", "<leader>pt", "<cmd>TerminalSelect<CR>", { desc = "Terminal Select" })
vim.keymap.set("n", "<leader>tn", "<cmd>TerminalNew<CR>", { desc = "Terminal New" })
vim.keymap.set("n", "<leader>tr", "<cmd>TerminalRename<CR>", { desc = "Terminal Rename" })
