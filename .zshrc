export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(
    git 
    fzf
    z
    sudo
    history
    command-not-found
)
if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
    $HOME/.tmux/setup-windows.sh
fi
[[ ! -r "$HOME/.opam/opam-init/init.zsh" ]] || source "$HOME/.opam/opam-init/init.zsh" > /dev/null 2> /dev/null
if command -v starship &> /dev/null; then
    eval "$(starship init zsh)"
fi
source $ZSH/oh-my-zsh.sh
if [[ -f "$HOME/.zsh_profile" ]] then
    source "$HOME/.zsh_profile"
fi
