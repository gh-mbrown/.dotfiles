# TMUX =============================================================================
# if ($nu.is-interactive and "TMUX" not-in $env and "SSH_CONNECTION" not-in $env and "VSCODE_INJECTION" not-in $env) {
#   exec tmux new-session -A -s main
# }

# GENERAL ==========================================================================
$env.config.show_banner = false
$env.config.bracketed_paste = true

# Table
$env.config.table.mode = "heavy"
$env.config.table.header_on_separator = true
$env.config.table.missing_value_symbol = "X"
$env.config.table.trim = { "methodology": "truncating", "truncating_suffix": "..." }

#Completions
$env.config.completions.algorithm = "fuzzy"
$env.config.completions.case_sensitive = false
$env.config.completions.external.max_results = 20

# History
$env.config.history.file_format = "sqlite"
$env.config.history.isolation = true

# ENVIRONMENT =====================================================================
$env.EDITOR = "nvim"

# Path
if ($"($env.HOME)/.local/bin" | path exists) { $env.PATH ++= [$"($env.HOME)/.local/bin"] }
if (which dotnet | is-not-empty) { $env.PATH ++= [$"($env.HOME)/.dotnet/tools"] }
if (which cargo | is-not-empty) { $env.PATH ++= [$"($env.HOME)/.cargo/bin"]}
if (which go | is-not-empty) { $env.PATH ++= [$"($env.HOME)/go/bin"]}

# XDG
$env.XDG_CONFIG_HOME = $nu.home-dir | path join ".config"
$env.XDG_DATA_HOME = $nu.home-dir | path join ".local" "share"
$env.XDG_STATE_HOME = $nu.home-dir | path join ".local" "state"
$env.XDG_CACHE_HOME = $nu.home-dir | path join ".cache"

$env.MANPAGER = "nvim --clean +Man!"
$env.PAGER = "nvim --clean +Man!"

# PROMPT ==========================================================================
plugin add nu_plugin_gstat

# Outside a repo: full path with ~ for home. Inside a repo: path starting at the repo directory.
def prompt-path [in_repo: bool] {
    let pwd = $env.PWD
    if $in_repo {
        # Resolve symlinks, so linked dirs (e.g. ~/.config/nushell) still find their repo
        let real = $pwd | path expand
        mut root = $real
        while not ($root | path join ".git" | path exists) and $root != ($root | path dirname) {
            $root = $root | path dirname
        }
        if ($root | path join ".git" | path exists) {
            return ($root | path basename | path join ($real | path relative-to $root) | str trim --right --char "/")
        }
    }
    if $pwd == $nu.home-dir {
        "~"
    } else if ($pwd | str starts-with $"($nu.home-dir)/") {
        "~" | path join ($pwd | path relative-to $nu.home-dir)
    } else {
        $pwd
    }
}

# Colors are the named ANSI ones, so they follow the terminal's own palette
def prompt-git [git: record] {
    let staged = $git.idx_added_staged + $git.idx_modified_staged + $git.idx_deleted_staged + $git.idx_renamed + $git.idx_type_changed
    let changed = $git.wt_modified + $git.wt_deleted + $git.wt_type_changed + $git.wt_renamed
    let counts = [
        [color symbol count];
        [cyan "↑" $git.ahead]
        [cyan "↓" $git.behind]
        [red "✘" $git.conflicts]
        [green "+" $staged]
        [yellow "~" $changed]
        [blue "?" $git.wt_untracked]
        [purple "≡" $git.stashes]
    ] | where count > 0 | each {|c| $"(ansi $c.color)($c.symbol)($c.count)" }
    let state = if $git.state == "clean" { [] } else { [$"(ansi red)($git.state | str lowercase)"] }

    [$"(ansi purple_bold)($git.branch)(ansi reset)" ...$state ...$counts] | str join " "
}

$env.PROMPT_COMMAND = {||
    # gstat is missing until `plugin add` has run once, so fall back to a plain path
    let git = try { gstat } catch { null }
    let in_repo = ($git | describe) =~ "^record" and $git.repo_name != "no_repository"
    let path = $"(ansi green_bold)(prompt-path $in_repo)(ansi reset)"

    if $in_repo { $"($path) (prompt-git $git)(ansi reset)" } else { $path }
}

# ALIASES =========================================================================
alias vim = nvim
alias ff = fastfetch
alias tarnow = tar -acf
alias untar = tar -zxvf
alias lr = ls **/*

# FUNCTIONS =======================================================================
def --env l [] {
  ls -al | sort-by type
}
def --env mc [dir: string] {
  mkdir $dir
  cd $dir
}

def --wrapped deploy [...args] {
  ^$"($env.HOME)/repos/.dotfiles/deploy" ...$args
}

# THIRD PARTY CLIS ================================================================
source "~/.zoxide.nu"
source "~/.fzf.nu"
