set -x MANROFFOPT "-c"
set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -U __done_min_cmd_duration 10000
set -U __done_notification_urgency_level low
set -x XDG_CONFIG_HOME "$HOME/.config"
set -x FZF_DEFAULT_OPTS " \
    --layout=reverse --height=40% --border --info=inline "
set -x EDITOR "nvim"
