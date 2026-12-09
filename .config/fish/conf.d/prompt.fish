# Minimal async prompt (Catppuccin Mocha)
#
#   ~/Downloads ❯                      outside a repo
#   .dotfiles/.config master +1 !2 ❯   inside a repo
#
#   = conflicts  + staged  ! modified  ? untracked  ⇡ ahead  ⇣ behind  ≡ stashes
#
# Path and branch are found with fish builtins only. The counts come from one
# background `git status`, which sends SIGUSR1 when done to repaint the prompt,
# so a slow repo never delays typing. Submitted prompts drop the git info.

status is-interactive; or exit

set -g fish_transient_prompt 1

# Colours are resolved once, at startup
set -g __prompt_reset (set_color normal)
set -g __prompt_root (set_color --bold b4befe)
set -g __prompt_path (set_color --bold 89b4fa)
set -g __prompt_branch (set_color cba6f7)
set -g __prompt_detached (set_color fab387)
set -g __prompt_state (set_color --bold f38ba8)
set -g __prompt_ok (set_color --bold cba6f7)
set -g __prompt_err (set_color --bold f38ba8)
set -g __prompt_dim (set_color 6c7086)
# One colour + symbol per count, in the order the background job emits them
set -g __prompt_marks (set_color f38ba8)= (set_color a6e3a1)+ (set_color f9e2af)! \
    (set_color 94e2d5)\? (set_color 89dceb)⇡ (set_color 89dceb)⇣ (set_color f5c2e7)≡

set -g __prompt_gen 0 # id of the newest background job
set -g __prompt_job # its pid, while running
set -g __prompt_repo # root of the current repo
set -g __prompt_head # rendered branch + in-progress operation
set -g __prompt_counts # rendered counts

if set -q XDG_RUNTIME_DIR
    set -g __prompt_file $XDG_RUNTIME_DIR/fish-prompt.$fish_pid
else
    set -g __prompt_file $__fish_cache_dir/fish-prompt.$fish_pid
end

# args: fish pid, result file, job id, process group of a superseded job.
# Runs in its own session, so it stays out of `jobs` and $last_pid.
set -g __prompt_script '
[ -n "$4" ] && kill -TERM -- "-$4"
tmp=$2.$$
trap "rm -f \"$tmp\"; exit" TERM
git --no-optional-locks status --porcelain=v2 --branch --show-stash --ignore-submodules=dirty |
    awk -v id="$3" "
        /^# branch.ab/ { ahead = substr(\$3, 2); behind = substr(\$4, 2) }
        /^# stash/     { stash = \$3 }
        /^u /          { conflicts++ }
        /^[?] /        { untracked++ }
        /^[12] /       { if (substr(\$2, 1, 1) != \".\") staged++
                         if (substr(\$2, 2, 1) != \".\") modified++ }
        END { print id, conflicts+0, staged+0, modified+0, untracked+0, ahead+0, behind+0, stash+0 }
    " >"$tmp" && mv -f "$tmp" "$2"
# Only signal fish itself: USR1 would kill whatever it may have exec-ed into
read -r comm <"/proc/$1/comm" && [ "$comm" = fish ] && kill -USR1 "$1"
'

# Runs once per new prompt (not on repaints)
function __prompt_update --on-event fish_prompt
    set -g __prompt_pwd $PWD

    # Find the repo root: nearest parent with a .git dir (or file: worktree/submodule)
    set -l root $PWD
    while not test -e $root/.git
        if test "$root" = /; or test -z "$root"
            set root
            break
        end
        set root (path dirname -- $root)
    end

    if test "$root" != "$__prompt_repo"
        set -g __prompt_repo $root
        set -g __prompt_counts
    end
    set -g __prompt_head
    set -g __prompt_gen (math $__prompt_gen + 1)
    test -n "$root"; or return

    set -l gitdir $root/.git
    if test -f $gitdir
        read -l target <$gitdir
        set gitdir (string replace 'gitdir: ' '' -- $target)
        string match -q '/*' -- $gitdir; or set gitdir $root/$gitdir
    end

    set -l head
    test -r $gitdir/HEAD; and read head <$gitdir/HEAD
    if string match -q 'ref: *' -- $head
        set -g __prompt_head " $__prompt_branch"(string replace -r '^ref: (refs/heads/)?' '' -- $head)
    else
        set -g __prompt_head " $__prompt_detached"(string sub -l 7 -- $head)
    end

    if test -d $gitdir/rebase-merge -o -d $gitdir/rebase-apply
        set -a __prompt_head $__prompt_state'REBASING'
    else if test -e $gitdir/MERGE_HEAD
        set -a __prompt_head $__prompt_state'MERGING'
    else if test -e $gitdir/CHERRY_PICK_HEAD
        set -a __prompt_head $__prompt_state'CHERRY-PICKING'
    else if test -e $gitdir/BISECT_LOG
        set -a __prompt_head $__prompt_state'BISECTING'
    end

    set -g __prompt_job (command sh -c 'setsid sh -c "$@" >/dev/null 2>&1 </dev/null & echo $!' sh \
        $__prompt_script sh $fish_pid $__prompt_file $__prompt_gen "$__prompt_job")
end

# The background job finished
function __prompt_done --on-signal SIGUSR1
    test -r $__prompt_file; or return
    read -l -d ' ' -a result <$__prompt_file
    test "$result[1]" = $__prompt_gen; or return # superseded
    set -g __prompt_job

    set -l counts
    for i in 1 2 3 4 5 6 7
        set -l n $result[(math $i + 1)]
        test "$n" -gt 0; and set -a counts $__prompt_marks[$i]$n
    end
    test "$counts" = "$__prompt_counts"; and return
    set -g __prompt_counts $counts
    commandline -f repaint
end

function __prompt_exit --on-event fish_exit
    test -e $__prompt_file; and command rm -f $__prompt_file
end

function fish_prompt
    set -l last_status $status

    # Catch directory changes made by keybindings (Alt+Left etc.)
    test "$PWD" = "$__prompt_pwd"; or __prompt_update

    set -l where
    if test -n "$__prompt_repo"
        set where $__prompt_root(path basename -- $__prompt_repo)$__prompt_reset
        set -l rel (string sub -s (math (string length -- $__prompt_repo) + 1) -- $PWD)
        set where $where$__prompt_path$rel
    else
        set where $__prompt_path(string replace -r -- '^'(string escape --style=regex -- $HOME)'(?=/|$)' '~' $PWD)
    end

    if contains -- --final-rendering $argv
        echo -n "$where$__prompt_reset $__prompt_dim❯$__prompt_reset "
        return
    end

    set -l arrow $__prompt_ok
    test $last_status -eq 0; or set arrow $__prompt_err

    set -l counts
    test -n "$__prompt_counts"; and set counts " $__prompt_counts"
    echo -n $where$__prompt_reset"$__prompt_head$counts"$__prompt_reset' '$arrow'❯'$__prompt_reset' '
end

function fish_title
    set -q argv[1]; and echo -n "$argv[1] · "
    prompt_pwd
end
