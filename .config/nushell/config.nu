def greeting [] {
  fastfetch
}

# Starts TMUX
if "TMUX" not-in ($env | columns) and (which tmux | is-not-empty) {
    ^tmux new-session -A -s main
}

greeting 

$env.config.show_banner = false
$env.config.buffer_editor = "nvim"
$env.MANROFFOPT = "-c"
$env.MANPAGER = "sd -- -c 'col -bx | bat -l man -p'"
$env.XDG_CONFIG_HOME = $"($env.HOME)/.config"
$env.FZF_DEFAULT_OPTS = "--layout=reverse --height=40% --border --info=inline"

$env.PATH = (
  $env.PATH
  | prepend $"($env.HOME)/.local/bin"
  | prepend $"($env.HOME)/go/bin"
  | prepend $"($env.HOME)/.dotnet/tools"
)

source ~/.config/nushell/aliases.nu
source ~/.config/nushell/functions.nu
