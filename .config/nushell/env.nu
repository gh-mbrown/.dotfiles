zoxide init nushell | save -f ($env.HOME | path join ".zoxide.nu")
fzf --nushell | save -f ($env.HOME | path join ".fzf.nu")
