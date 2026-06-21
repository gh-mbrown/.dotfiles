if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

source $HOME/.fish_profile

set -x XDG_CONFIG_HOME "$HOME/.config"
fish_add_path "/usr/lib/"
fish_add_path "/home/mbrown/.dotnet/tools"
zoxide init fish | source
starship init fish | source
# if status is-login 
#     and test (tty) = "/dev/tty1" 
#     and not set -q "$WAYLAND_DISPLAY"
#     exec uwsm start hyprland.desktop
# end
