return {
	reuse_client = function(client, config)
		return client.name == config.name
			and not client:is_stopped()
			and (config.root_dir == nil or client.root_dir == config.root_dir)
	end,
}
