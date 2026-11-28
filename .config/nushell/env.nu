$env.EDITOR = "nvim"
$env.config.show_banner = false
$env.FZF_DEFAULT_OPTS = "
--color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8
--color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC
--color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8
--color=selected-bg:#45475A
--color=border:#6C7086,label:#CDD6F4"

use settings.nu
zoxide init nushell | save -f $settings.zoxide_path
fzf --nushell | save -f $settings.fzf_path

mkdir $settings.autoload_dir
starship init nu | save -f ($settings.autoload_dir | path join "starship.nu")
