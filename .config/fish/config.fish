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
    tmux attach -t main; or tmux new -s main
end
if command -q tide 
    tide configure --auto --style=Lean --prompt_colors='True color' --show_time=No --lean_prompt_height='One line' --prompt_spacing=Compact --icons='Few icons' --transient=No
end
if test -f "$XDG_CONFIG_HOME/fish/aliases.fish"
    source "$XDG_CONFIG_HOME/fish/aliases.fish"
end
if test -f "$XDG_CONFIG_HOME/fish/functions.fish"
    source "$XDG_CONFIG_HOME/fish/functions.fish"
end
