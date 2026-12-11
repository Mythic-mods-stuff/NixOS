{ config, pkgs, ... }:
{
  #environment.systemPackages = [
     # CLI-tools
     #pkgs.fetch
     #pkgs.fastfetch
     #pkgs.cowsay
     ##pkgs.figlet
     #pkgs.sl
     #pkgs.cmatrix
     #pkgs.viu
     #pkgs.udisks

     # Neovim
     #pkgs.neovim
     #pkgs.tree-sitter
     
     # Develpoment
     #pkgs.git
     #pkgs.ripgrep

     # Other Stuff
     #pkgs.fd
     #pkgs.gcc
  #];

  services.udisks2.enable = true;

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./modules/packages.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.

  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.backend = "iwd";
  networking.wireless.iwd.enable = true;

  time.timeZone = "Europe/Berlin";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  services.xserver.xkb = {
    layout = "de";
    variant = "nodeadkeys";
    options = "lv3:ralt_switch";
  };

  #console.keyMap = "de";

  users.users."user" = {
    isNormalUser = true;
    description = "user";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  nixpkgs.config.allowUnfree = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  system.stateVersion = "26.05";
  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  console.useXkbConfig = true;
}
