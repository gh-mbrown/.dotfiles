local function make_cmd()
	local config = vim.lsp.config.powershell_es
	local shell = config.shell or "pwsh"
	local module = "PowerShellEditorServices"
	local script = "Start-EditorServices.ps1"

	local function find_module()
		local stdout = vim.fn.system({
			shell,
			"-NoProfile",
			"-Command",
			string.format("(Get-Module -ListAvailable -Name %s).ModuleBase", module),
		})
		if vim.v.shell_error ~= 0 then
			return nil, string.format("Failed to look up %s module via shell", module)
		end

		local path = vim.trim(stdout or ""):gsub("\\", "/")
		if path == "" then
			return nil,
				string.format(
					"Powershell module '%s' was not found by '%s'. Please check your $env:PSModulePath.",
					module,
					shell
				)
		end
		return path
	end

	if vim.fn.executable(shell) ~= 1 then
		return nil, string.format("Executable '%s' not found in system PATH.", shell)
	end

	local command
	if config.bundle_path then
		command = string.format(
			"& '%s/%s/%s' -BundledModulesPath '%s'",
			config.bundle_path,
			module,
			script,
			config.bundle_path
		)
	else
		local path, err = find_module()
		if not path then
			return nil, err
		end
		command = string.format("& '%s/%s'", path, script)
	end

	local cache = vim.fn.stdpath("cache")
	command = command
		.. string.format(
			" -HostName nvim -HostProfileId 0 -HostVersion 1.0.0 -Stdio -LogLevel Normal"
				.. " -LogPath '%s/powershell_es.log' -SessionDetailsPath '%s/powershell_es.session.json'",
			cache,
			cache
		)

	return { shell, "-NoLogo", "-NoProfile", "-Command", command }
end

return {
	cmd = function(dispatchers)
		local cmd, err = make_cmd()
		if not cmd then
			vim.lsp.log.error(string.format("[powershell_es] %s", err))
			return
		end
		return vim.lsp.rpc.start(cmd, dispatchers)
	end,
	filetypes = { "ps1" },
	root_markers = { "PSScriptAnalyzerSettings.psd1", ".git" },
	init_options = { enableProfileLoading = false },
}
