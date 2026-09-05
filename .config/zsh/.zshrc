[[ -f "$ZDOTDIR/vars.zsh" ]] && source "$ZDOTDIR/vars.zsh"

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/Applications/depot_tools:$PATH"

if [[ -o interactive ]] && [[ -z "$TMUX" ]] && [[ -z "$SSH_CONNECTION" ]] && [[ -z "$VSCODE_INJECTION" ]]; then
    exec tmux new-session -A -s main
fi


[[ -f "$ZDOTDIR/aliases.zsh" ]] && source "$ZDOTDIR/aliases.zsh"
[[ -f "$ZDOTDIR/functions.zsh" ]] && source "$ZDOTDIR/functions.zsh"

command -v go >/dev/null 2>&1 && export PATH="$HOME/go/bin:$PATH"
command -v dotnet >/dev/null 2>&1 && export PATH="$HOME/.dotnet/tools:$PATH"
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

if command -v fzf >/dev/null 2>&1; then
    [[ ! -f "$HOME/.fzf.zsh" ]] && fzf --zsh > "$HOME/.fzf.zsh"
    source "$HOME/.fzf.zsh"
fi

SYNTAX="/usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
[[ -f $SYNTAX ]] && source $SYNTAX

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS INC_APPEND_HISTORY SHARE_HISTORY EXTENDED_HISTORY

autoload -Uz compinit && compinit

setopt AUTO_CD
setopt CORRECT
bindkey -e
