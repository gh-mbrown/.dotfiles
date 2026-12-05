if (which tmux | is-not-empty) and ($env.TMUX? | is-empty) and ($env.TERM_PROGRAM? != "vscode") and ($env.INSIDE_EMACS? | is-empty) {
  exec tmux new-session -A -s main
}

# --- Editing -----------------------------------------------------------------
$env.config.edit_mode = "emacs"
$env.config.cursor_shape.vi_insert = "block"
$env.config.cursor_shape.vi_normal = "block"
$env.config.buffer_editor = "nvim"          # Ctrl+O opens the current line in nvim

# --- History -----------------------------------------------------------------
# SQLite records cwd, exit status and duration for every command
$env.config.history.file_format = "sqlite"
$env.config.history.max_size = 100_000
$env.config.history.sync_on_enter = true    # share history between open shells

# --- Completions -------------------------------------------------------------
$env.config.completions.algorithm = "fuzzy" # `gco` matches `git checkout`, etc.
$env.config.completions.case_sensitive = false

# --- Tables / output ---------------------------------------------------------
$env.config.footer_mode = "auto"            # repeat column headers on long tables
$env.config.table.mode = "rounded"
$env.config.filesize.unit = "metric"

use settings.nu 
source ($settings.config_dir | path join "functions.nu")
source ($settings.config_dir | path join "aliases.nu")
source ($settings.config_dir | path join "prompt.nu")
source $settings.zoxide_path
source $settings.fzf_path
source $settings.catppuccin_mocha
