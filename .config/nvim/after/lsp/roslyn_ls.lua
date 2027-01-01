return {
	cmd = {
		"roslyn-language-server",
		"--stdio",
		"--logLevel=Information",
		"--extensionLogDirectory=" .. vim.fn.expand(os.getenv("HOME") or "/home/mbrown") .. "/.cache/nvim/roslyn-logs",
	},
	filetypes = { "cs", "cshtml", "razor" },
	root_markers = { "*.sln", "*.csproj", ".git" },
	handlers = {
		["window/showMessage"] = function(err, result, ctx, config)
			if not result and not result.message and not result.message:find("same key") then
				vim.lsp.handlers["window/showMessage"](err, result, ctx, config)
			end
		end,
	},
}
