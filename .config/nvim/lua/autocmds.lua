-- General Autocmds

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.hl_op()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "directory", "checkhealth" },
	callback = function(ev)
		vim.bo[ev.buf].bufhidden = "wipe"
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		vim.opt_local.formatoptions:remove({ "r", "o" })
	end,
})

if vim.o.shadafile ~= "NONE" then
	local shada = vim.o.shada
	vim.o.shada = ""
	vim.api.nvim_create_autocmd("UIEnter", {
		once = true,
		callback = function()
			vim.defer_fn(function()
				vim.o.shada = shada
				vim.cmd("silent! rshada")
			end, 1)
		end,
	})
end

-- Formatter Autocmds

local formatters = {
	lua = function(file)
		return { "stylua", "--stdin-filepath", file, "-" }
	end,
	zig = function()
		return { "zig", "fmt", "--stdin" }
	end,
	ocaml = function(file)
		return { "ocamlformat", "--name=" .. file, "-" }
	end,
	go = function(file)
		return { "goimports", "-srcdir", file }
	end,
}

local group = vim.api.nvim_create_augroup("ExternalFormat", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
	group = group,
	callback = function(ev)
		local cmd_func = formatters[ev.match]
		if not cmd_func then
			return
		end

		local cmd = cmd_func(vim.api.nvim_buf_get_name(ev.buf))
		vim.bo[ev.buf].formatexpr = ""
		vim.bo[ev.buf].formatprg = table.concat(vim.tbl_map(vim.fn.shellescape, cmd), " ")
	end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
	group = group,
	callback = function(ev)
		local cmd_func = formatters[vim.bo[ev.buf].filetype]
		if not cmd_func then
			return
		end

		local cmd = cmd_func(vim.api.nvim_buf_get_name(ev.buf))
		if vim.fn.executable(cmd[1]) == 0 then
			vim.notify(cmd[1] .. " not found", vim.log.levels.WARN)
			return
		end

		local lines = vim.api.nvim_buf_get_lines(ev.buf, 0, -1, false)
		local result = vim.system(cmd, {
			stdin = table.concat(lines, "\n") .. "\n",
			text = true,
		}):wait(3000)

		if result.code ~= 0 then
			vim.notify(result.stderr, vim.log.levels.ERROR)
			return
		end

		local new = vim.split(result.stdout, "\r?\n")
		if new[#new] == "" then
			table.remove(new)
		end

		if not vim.deep_equal(lines, new) then
			local view = vim.fn.winsaveview()
			vim.api.nvim_buf_set_lines(ev.buf, 0, -1, false, new)
			vim.fn.winrestview(view)
		end
	end,
})

-- LSP Autocmds

local servers = {
	lua = { "lua_ls" },
	cs = { "roslyn_ls" },
	zig = { "zls" },
	python = { "pyright", "ruff" },
	c = { "clangd" },
	cpp = { "clangd" },
	ps1 = { "powershell_es" },
	yaml = { "azure_pipelines_ls" },
	sh = { "bashls" },
	bash = { "bashls" },
	fsharp = { "fsautocomplete" },
	nu = { "nushell" },
	fennel = { "fennel_language_server" },
	-- go = { "gopls" },
	-- rust = { "rust_analyzer" },
}

vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		local ft_servers = servers[ev.match]
		if not ft_servers then
			return
		end
		servers[ev.match] = nil
		vim.schedule(function()
			vim.cmd.CompletionLoad()
			for _, server in ipairs(ft_servers) do
				vim.lsp.enable(server)
			end
		end)
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		vim.keymap.set({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, { buffer = ev.buf, desc = "Code Actions" })
		vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { buffer = ev.buf, desc = "Code Rename" })
		vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, { buffer = ev.buf, desc = "Code Format" })
		vim.keymap.set("n", "<leader>cd", vim.diagnostic.setqflist, { buffer = ev.buf, desc = "Code Diagnositcs" })
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = ev.buf, desc = "Goto Definition" })
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = ev.buf, desc = "Goto Implementation" })
		vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, { buffer = ev.buf, desc = "Goto Type Definition" })
		vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = ev.buf, desc = "Goto References" })
		vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = ev.buf, desc = "LSP Hover" })
		vim.keymap.set("n", "J", vim.diagnostic.open_float, { buffer = ev.buf, desc = "Hover Diagnostic Info" })
		vim.lsp.inlay_hint.enable(false, { bufnr = ev.buf })
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	once = true,
	callback = function()
		vim.diagnostic.config({
			virtual_text = {
				spacing = 4,
				source = "if_many",
				prefix = "●",
			},
			signs = {
				text = {
					["vim.diagnostic.severity.ERROR"] = "✘",
					["vim.diagnostic.severity.WARN"] = "▲",
					["vim.diagnostic.severity.INFO"] = "⚠",
					["vim.diagnostic.severity.HINT"] = "⚡",
				},
			},
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			float = {
				focusable = false,
				style = "minimal",
				border = "rounded",
				source = "always",
				header = "",
				prefix = "",
			},
		})
	end,
})

-- Treesitter Autocmds

local disabled = {}
local ft_lang_map = {}

vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		if not vim.api.nvim_buf_is_loaded(ev.buf) then
			return
		end

		local ft = vim.bo[ev.buf].filetype
		if disabled[ft] then
			return
		end

		local lang = ft_lang_map[ft]
		if lang then
			vim.treesitter.language.register(lang, ft)
			ft_lang_map[ft] = nil
		end

		local parser = vim.treesitter.get_parser(ev.buf, nil, { error = false })
		if not parser then
			disabled[ft] = true
			return
		end

		if vim.treesitter.highlighter.active[ev.buf] then
			return
		end
		vim.treesitter.highlighter.new(parser)
	end,
})
