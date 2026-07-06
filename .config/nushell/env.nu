mkdir ($nu.default-config-dir | path join "autoload")
starship init nu | save -f ($nu.default-config-dir | path join "autoload" "starship.nu")
zoxide init nushell | save -f ($nu.default-config-dir | path join "autoload" "zoxide.nu")
fzf --nushell | save -f ($nu.default-config-dir | path join "autoload" "fzf.nu")
