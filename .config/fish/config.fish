set fish_greeting
set -Ux FZF_DEFAULT_OPTS "
	--color=fg:#908caa,bg:#191724,hl:#ebbcba
	--color=fg+:#e0def4,bg+:#26233a,hl+:#ebbcba
	--color=border:#403d52,header:#31748f,gutter:#191724
	--color=spinner:#f6c177,info:#9ccfd8
	--color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa"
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
