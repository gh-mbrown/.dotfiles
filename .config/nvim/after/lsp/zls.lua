---@type vim.lsp.Config
return {
	-- Files outside any project (e.g. the std lib after go-to-definition) have no root:
	-- attach them to the running zls instead of spawning a second, rootless one
	reuse_client = function(client, config)
		return client.name == config.name
			and not client:is_stopped()
			and (config.root_dir == nil or client.root_dir == config.root_dir)
	end,
}
