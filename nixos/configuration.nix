{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  nixpkgs.config.allowUnfree = true;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "nixos"; 
  networking.networkmanager.enable = true;
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  time.timeZone = "America/Toronto";
  i18n.defaultLocale = "en_CA.UTF-8";
  users.users."mbrown" = {
    isNormalUser = true;
    description = "Malcolm Brown";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
    packages = [];
  };
  services.getty.autologinUser = "mbrown";
  environment.systemPackages =   [
  ];
  system.stateVersion = "26.05"; 
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };
  programs.fish.enable = true;
  # programs.fish = {
  #   enable = true;
  #   shellAliases = {
  #       nix-switch = "sudo nixos-rebuild switch";
  #   };
  # };
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics = {
      enable = true;
      enable32Bit = true;
  };
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    prime = {
        offload = {
            enable = true;
            enableOffloadCmd = true;
        };
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
    };
  };
}
