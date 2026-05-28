#!/usr/bin/env fish
set -g fish_greeting ""
set -gx XDG_CONFIG_HOME $HOME/.config
fish_add_path $HOME/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/
set -gx VIM nvim
set -gx GIT_EDITOR $VIM
alias nv nvim
alias fd fdfind
alias bat batcat
alias python python3
alias l "ls -alh"

function mc --description "Create directory and cd into it"
    mkdir $argv[1] && cd $argv[1]
end

if test -r $HOME/.opam/opam-init/init.fish
    source $HOME/.opam/opam-init/init.fish >/dev/null 2>/dev/null
end

if status is-interactive && command -q tmux && not set -q TMUX
    source $HOME/.tmux/setup-windows.fish
end

fish_add_path $HOME/.local/bin
