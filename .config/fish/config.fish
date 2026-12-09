set -x XDG_CONFIG_HOME "$HOME/.config"

source "$XDG_CONFIG_HOME/fish/aliases.fish"
source "$XDG_CONFIG_HOME/fish/functions.fish"
source "$XDG_CONFIG_HOME/fish/vars.fish"

if status is-interactive 
    and not set -q TMUX 
    and not set -q SSH_CONNECTION 
    and not set -q VSCODE_INJECTION
    exec tmux new-session -A -s main
end

if command -q fzf
    if not test -f "$HOME/.fzf.fish"
        fzf --fish >> "$HOME/.fzf.fish"
    end
    source "$HOME/.fzf.fish"
end

if command -q zoxide
    zoxide init fish | source
end

if command -q dotnet
    fish_add_path "$HOME/.dotnet/tools"
end

if test -d "$HOME/.local/bin"
    fish_add_path "$HOME/.local/bin"
end
