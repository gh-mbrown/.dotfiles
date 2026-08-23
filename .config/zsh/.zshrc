[[ -f "$ZDOTDIR/vars.zsh" ]] && source "$ZDOTDIR/vars.zsh"

_prepend_path() {
    [[ -d "$1" ]] && [[ ":$PATH:" != *":$1:"* ]] && PATH="$1:$PATH"
}
_prepend_path "$HOME/.local/bin"
_prepend_path "$HOME/Applications/depot_tools"

if [[ -o interactive ]] && [[ -z "$TMUX" ]] && [[ -z "$SSH_CONNECTION" ]] && [[ -z "$VSCODE_INJECTION" ]]; then
    exec tmux new-session -A -s main
fi

if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi

[[ -f "$ZDOTDIR/aliases.zsh" ]] && source "$ZDOTDIR/aliases.zsh"
[[ -f "$ZDOTDIR/functions.zsh" ]] && source "$ZDOTDIR/functions.zsh"

if command -v go >/dev/null 2>&1; then
    _prepend_path "$HOME/go/bin"
fi
if command -v dotnet >/dev/null 2>&1; then
    _prepend_path "$HOME/.dotnet/tools"
fi
unset -f _prepend_path

command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"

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
