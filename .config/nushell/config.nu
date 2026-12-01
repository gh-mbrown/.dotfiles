if (which tmux | is-not-empty) and ($env.TMUX? | is-empty) and ($env.TERM_PROGRAM? != "vscode") {
  exec tmux new-session -A -s main
}
use settings.nu 
source ($settings.config_dir | path join "functions.nu")
source ($settings.config_dir | path join "aliases.nu")
source $settings.zoxide_path
source $settings.fzf_path
source $settings.catppuccin_mocha
