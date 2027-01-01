return {
	cmd = { "zls" },
	filetypes = { "zig", "zir" },
	root_markers = { "zls.json", "build.zig", ".git" },
	workspace_required = false,
	reuse_client = function(client, config)
		return client.name == config.name
			and not client:is_stopped()
			and (config.root_dir == nil or client.root_dir == config.root_dir)
	end,
}
