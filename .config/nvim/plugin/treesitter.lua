vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			require("nvim-treesitter")
			vim.cmd("TSUpdate")
		end
	end,
})

require("utils.pack").add({
	{ src = _G.git_root .. "nvim-treesitter/nvim-treesitter" },
})

local remaps = {
	cs = "c_sharp",
	jsonc = "json",
	sh = "bash",
	help = "vimdoc",
}

local loaded = false
vim.api.nvim_create_user_command("LoadTreesitter", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("nvim-treesitter")
end, {})

-- Filetypes already checked for an installable parser (avoids reloading the list every FileType)
local checked = {}

-- Fast path: installed parsers/queries live in stdpath("data")/site (already on 'rtp'), so
-- highlighting needs no nvim-treesitter. Only load the plugin when a parser is missing.
local function start(buf, lang)
	if vim.treesitter.highlighter.active[buf] then
		return true
	end
	if lang == nil then
		return false
	end
	local ok, added = pcall(vim.treesitter.language.add, lang)
	return ok and added and pcall(vim.treesitter.start, buf, lang)
end

vim.api.nvim_create_user_command("NewTreesitter", function()
	local buf = vim.api.nvim_get_current_buf()
	local ft = vim.bo[buf].filetype
	if start(buf, remaps[ft] or vim.treesitter.language.get_lang(ft)) or checked[ft] then
		return
	end
	checked[ft] = true

	-- Slow path (deferred until after the first draw): load nvim-treesitter, which also
	-- registers its filetype -> language mappings, then install the parser if available
	vim.schedule(function()
		if not vim.api.nvim_buf_is_valid(buf) then
			return
		end
		vim.cmd.LoadTreesitter()
		local ts = require("nvim-treesitter")
		local rft = remaps[ft] or vim.treesitter.language.get_lang(ft) or ft
		if start(buf, rft) then
			return
		end
		if not vim.tbl_contains(ts.get_installed(), rft) and vim.tbl_contains(ts.get_available(), rft) then
			ts.install({ rft })
		end
		vim.api.nvim_buf_call(buf, function()
			pcall(vim.treesitter.start)
		end)
	end)
end, {})

local ignored = {}
for _, ft in ipairs(_G.ignore_files) do
	ignored[ft] = true
end

vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function(args)
		if ignored[args.match] then
			return
		end
		vim.cmd.NewTreesitter()
	end,
})

vim.api.nvim_create_user_command("TreesitterList", function()
	vim.cmd.LoadTreesitter()
	require("utils").buffers.list_to_buffer(require("nvim-treesitter").get_installed())
end, {})

vim.keymap.set("n", "<leader>sl", "<cmd>TreesitterList<CR>", { desc = "List Installed Treesitter" })
vim.keymap.set("n", "<leader>su", "<cmd>TSUpdate<CR>", { desc = "Update Treesitter" })
vim.keymap.set("n", "<leader>st", "<cmd>InspectTree<CR>", { desc = "Inspect Treesitter Tree" })
vim.keymap.set("n", "<leader>se", "<cmd>EditQuery<CR>", { desc = "Edit Treesitter Query" })
