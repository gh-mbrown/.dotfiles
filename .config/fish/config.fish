function fish_greeting
end
if test -f $HOME/.config/fish/vars.fish
    source $HOME/.config/fish/vars.fish
end
if test -d ~/.local/bin
    if not contains -- ~/.local/bin $PATH
        set -p PATH ~/.local/bin
    end
end
if test -d ~/Applications/depot_tools
    if not contains -- ~/Applications/depot_tools $PATH
        set -p PATH ~/Applications/depot_tools
    end
end

if [ "$fish_key_bindings" = fish_vi_key_bindings ];
  bind -Minsert ! __history_previous_command
  bind -Minsert '$' __history_previous_command_arguments
else
  bind ! __history_previous_command
  bind '$' __history_previous_command_arguments
end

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

if command -q starship
    starship init fish | source
end

if test -f "$XDG_CONFIG_HOME/fish/aliases.fish"
    source "$XDG_CONFIG_HOME/fish/aliases.fish"
end

if test -f "$XDG_CONFIG_HOME/fish/functions.fish"
    source "$XDG_CONFIG_HOME/fish/functions.fish"
end

if command -q go
    fish_add_path "$HOME/go/bin"
end

if command -q dotnet
    fish_add_path "$HOME/.dotnet/tools"
end

set --universal ayu_variant dark && ayu_load_theme
