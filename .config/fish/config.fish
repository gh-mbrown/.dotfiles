if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

if status is-interactive
    if command -q tmux && test -z "$TMUX"
        if tmux has-session 2>/dev/null
            exec tmux attach-session -t 0
        else
            exec tmux new-session
        end
    end
end

set -x XDG_CONFIG_HOME "$HOME/.config"
set -x FZF_DEFAULT_OPTS "--layout=reverse --height=40% --border --info=inline"
alias l "eza -al"
alias vim "nvim"

function mc 
    mkdir -p $argv[1] && cd $argv[1]
end

if command -q tide 
    tide configure --auto --style=Lean --prompt_colors='True color' --show_time=No --lean_prompt_height='One line' --prompt_spacing=Compact --icons='Few icons' --transient=No
end
