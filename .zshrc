function source_zsh() { 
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
    source $ZSH/oh-my-zsh.sh
    source $HOME/.zsh_profile
}
if command -v zsh &> /dev/null && [ ! -d "$HOME/.oh-my-zsh" ]; then 
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    source_zsh 
else
    source_zsh 
fi
if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
    ~/.tmux/setup-windows.sh
fi
[[ ! -r '/home/mbrown/.opam/opam-init/init.zsh' ]] || source '/home/mbrown/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null
if command -v starship &> /dev/null; then 
    eval "$(starship init zsh)"
fi
