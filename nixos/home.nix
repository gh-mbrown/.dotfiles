{ config, pkgs, ... }:
{
    home.username = "mbrown";
    home.homeDirectory = "/home/mbrown";
    home.stateVersion = "26.05";
    programs.home-manager.enable = true;
    home.packages = with pkgs; [
# neovim specific
        neovim
        tree-sitter
        clang

# system 
        git
        firefox
        gh
        tealdeer
        python3
        rofi
        ghostty
        waybar
        hyprpaper

# lsp
        nixd

# tools
        tmux
        ripgrep
        bat
        fd
        fzf
        eza
    ];
    programs.fish = {
        enable = true;
        shellAliases = {
            nix-switch = "sudo nixos0-rebuild switch";
        };
        plugins = [
        { name = "z"; src = pkgs.fishPlugins.z.src; }
        { name = "fzf-fish"; src = pkgs.fishPlugins.fzf-fish.src; }
        { name = "autopair"; src = pkgs.fishPlugins.autopair.src; }
        { name = "tide"; src = pkgs.fishPlugins.tide.src; }
        ];
    };
}
