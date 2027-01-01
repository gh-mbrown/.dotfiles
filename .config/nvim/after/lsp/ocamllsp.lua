return {
	cmd = { "ocamllsp" },
	filetypes = { "ocaml", "ocaml.interface", "ocaml.menhir", "ocaml.ocamllex", "dune", "reason" },
	root_markers = {
		{ "dune-project", "dune-workspace" },
		{ "*.opam", "esy.json", "package.json" },
		".git",
	},
	settings = {},
	on_init = function(client)
		local request = client.request

		client.request = function(self, method, params, handler, ...)
			local wrapped = handler

			if method == "textDocument/signatureHelp" and handler then
				wrapped = function(err, result, ...)
					if type(result) == "table" then
						if result.activeSignature == vim.NIL then
							result.activeSignature = nil
						end
						if result.activeParameter == vim.NIL then
							result.activeParameter = nil
						end
						for _, sig in ipairs(result.signatures or {}) do
							if sig.activeParameter == vim.NIL then
								sig.activeParameter = nil
							end
						end
					end
					return handler(err, result, ...)
				end
			end

			return request(self, method, params, wrapped, ...)
		end
	end,
}
