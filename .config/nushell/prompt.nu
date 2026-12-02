# Custom prompt — Catppuccin Mocha
#
#   outside a repo:  ~/Downloads/foo
#                    ❯
#   inside a repo:   .dotfiles/.config/nushell  master +1 !2 ?3 ⇡1
#                    ❯
#
# Previous prompts collapse to one line in scrollback (transient prompt):
#   ~/Downloads/foo ❯ ls
#
# Performance:
#   * outside a git repo no external process is spawned (repo root is found
#     by walking up the directory tree in nushell itself)
#   * inside a repo exactly ONE `git status` call provides branch, upstream
#     ahead/behind, stash count and file states
#   * colour escape codes are computed once at load time, not per prompt

let c = {
    root:     (ansi { fg: "#b4befe" attr: b })  # lavender  — repo name
    path:     (ansi { fg: "#89b4fa" attr: b })  # blue      — directory
    branch:   (ansi { fg: "#cba6f7" })          # mauve     — branch icon/name
    detached: (ansi { fg: "#fab387" })          # peach     — detached HEAD
    state:    (ansi { fg: "#f38ba8" attr: b })  # red       — MERGING/REBASING
    conflict: (ansi { fg: "#f38ba8" })          # red
    staged:   (ansi { fg: "#a6e3a1" })          # green
    modified: (ansi { fg: "#f9e2af" })          # yellow
    untracked: (ansi { fg: "#94e2d5" })         # teal
    sync:     (ansi { fg: "#89dceb" })          # sky       — ahead/behind
    stash:    (ansi { fg: "#f5c2e7" })          # pink
    ok:       (ansi { fg: "#cba6f7" attr: b })  # mauve     — ❯ on success
    err:      (ansi { fg: "#f38ba8" attr: b })  # red       — ❯ on failure
    vi:       (ansi { fg: "#a6e3a1" attr: b })  # green     — vi normal mode
    dim:      (ansi { fg: "#6c7086" })          # overlay0
    reset:    (ansi reset)
}

# Walk up from $dir looking for a `.git` entry (dir or file, so worktrees
# and submodules work). Returns the repo root or null.
def __prompt_git_root [dir: string] {
    mut d = $dir
    loop {
        if ($d | path join ".git" | path exists) { return $d }
        let parent = ($d | path dirname)
        if $parent == $d { return null }
        $d = $parent
    }
}

# Resolve the real git dir (handles `.git` files used by worktrees/submodules)
def __prompt_git_dir [root: string] {
    let dotgit = ($root | path join ".git")
    if ($dotgit | path type) == "dir" { return $dotgit }
    let target = (open --raw $dotgit | str trim | str replace "gitdir: " "")
    if ($target | str starts-with "/") { $target } else { $root | path join $target }
}

def __prompt_home [p: string] {
    let home = $nu.home-dir
    if $p == $home { "~" } else if ($p | str starts-with $"($home)/") {
        $"~(($p | str substring ($home | str length)..))"
    } else { $p }
}

def __prompt_git [root: string, c: record] {
    let res = (^git --no-optional-locks status --porcelain=v2 --branch --show-stash --ignore-submodules=dirty
        | complete)
    if $res.exit_code != 0 { return "" }

    mut head = ""
    mut oid = ""
    mut ahead = 0
    mut behind = 0
    mut stash = 0
    mut staged = 0
    mut modified = 0
    mut untracked = 0
    mut conflicts = 0

    for line in ($res.stdout | lines) {
        let kind = ($line | str substring 0..1)
        if $kind == "# " {
            let f = ($line | split row " ")
            match $f.1 {
                "branch.head" => { $head = $f.2 }
                "branch.oid" => { $oid = $f.2 }
                "branch.ab" => {
                    $ahead = ($f.2 | str substring 1.. | into int)
                    $behind = ($f.3 | str substring 1.. | into int)
                }
                "stash" => { $stash = ($f.2 | into int) }
                _ => {}
            }
        } else if $kind == "? " {
            $untracked += 1
        } else if $kind == "u " {
            $conflicts += 1
        } else {
            # "1 XY ..." or "2 XY ..." — X = index, Y = worktree
            if ($line | str substring 2..2) != "." { $staged += 1 }
            if ($line | str substring 3..3) != "." { $modified += 1 }
        }
    }

    let branch = if $head == "(detached)" {
        let short = if $oid == "(initial)" { "initial" } else { $oid | str substring 0..6 }
        $"($c.detached) ($short)($c.reset)"
    } else {
        $"($c.branch) ($head)($c.reset)"
    }

    # In-progress operation (cheap file-existence checks, no subprocess)
    let gd = (__prompt_git_dir $root)
    let state = if ($gd | path join "rebase-merge" | path exists) or ($gd | path join "rebase-apply" | path exists) {
        "REBASING"
    } else if ($gd | path join "MERGE_HEAD" | path exists) {
        "MERGING"
    } else if ($gd | path join "CHERRY_PICK_HEAD" | path exists) {
        "CHERRY-PICKING"
    } else if ($gd | path join "BISECT_LOG" | path exists) {
        "BISECTING"
    } else { "" }

    let parts = [
        (if $state != "" { $"($c.state)($state)($c.reset)" })
        (if $conflicts > 0 { $"($c.conflict)=($conflicts)($c.reset)" })
        (if $staged > 0 { $"($c.staged)+($staged)($c.reset)" })
        (if $modified > 0 { $"($c.modified)!($modified)($c.reset)" })
        (if $untracked > 0 { $"($c.untracked)?($untracked)($c.reset)" })
        (if $ahead > 0 { $"($c.sync)⇡($ahead)($c.reset)" })
        (if $behind > 0 { $"($c.sync)⇣($behind)($c.reset)" })
        (if $stash > 0 { $"($c.stash)≡($stash)($c.reset)" })
    ] | compact

    if ($parts | is-empty) { $branch } else { $"($branch) ($parts | str join ' ')" }
}

# Line 1 of the prompt: path (+ git info when inside a repo)
def __prompt_info [c: record, --git] {
    let cwd = $env.PWD
    let root = (__prompt_git_root $cwd)

    if $root == null {
        $"($c.path)(__prompt_home $cwd)($c.reset)"
    } else {
        let name = ($root | path basename)
        let rel = if $cwd == $root { "" } else {
            $"/($cwd | str substring (($root | str length) + 1)..)"
        }
        let base = $"($c.root)($name)($c.reset)($c.path)($rel)($c.reset)"
        if $git { $"($base) (__prompt_git $root $c)" } else { $base }
    }
}

$env.PROMPT_COMMAND = {|| $"(__prompt_info $c --git)\n" }
$env.PROMPT_COMMAND_RIGHT = ""

let indicator = {||
    if ($env.LAST_EXIT_CODE | into int) == 0 { $"($c.ok)❯($c.reset) " } else { $"($c.err)❯($c.reset) " }
}
$env.PROMPT_INDICATOR = $indicator
$env.PROMPT_INDICATOR_VI_INSERT = $indicator
$env.PROMPT_INDICATOR_VI_NORMAL = {|| $"($c.vi)❮($c.reset) " }
$env.PROMPT_MULTILINE_INDICATOR = {|| $"($c.dim)∙($c.reset) " }

# Transient prompt: once a command is submitted, its prompt is redrawn as a
# single line (no git call) so scrollback stays compact.
$env.TRANSIENT_PROMPT_COMMAND = {|| __prompt_info $c }
$env.TRANSIENT_PROMPT_COMMAND_RIGHT = ""
$env.TRANSIENT_PROMPT_INDICATOR = {|| $" ($c.dim)❯($c.reset) " }
$env.TRANSIENT_PROMPT_INDICATOR_VI_INSERT = $env.TRANSIENT_PROMPT_INDICATOR
$env.TRANSIENT_PROMPT_INDICATOR_VI_NORMAL = $env.TRANSIENT_PROMPT_INDICATOR
$env.TRANSIENT_PROMPT_MULTILINE_INDICATOR = {|| $"($c.dim)∙($c.reset) " }
