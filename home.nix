{ config, pkgs, ... }:
{
  imports = [
    ./modules/hyprland/hyprland-home.nix
    ./modules/wofi.nix
    ./modules/hyprland/hyprpaper.nix
    ./dotfiles/bash/bash.nix
    ./modules/home/codex-cli.nix
    ./modules/home/lsp
  ];

  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";

  home.packages = [ ];

  xdg.configFile."nvim" = {
    source = ./dotfiles/nvim;
    recursive = true;
  };

  home.file = { };

  home.sessionVariables = {
    EDITOR = "neovim";
  };

  programs.home-manager.enable = true;

  dconf = {
    enable = true;
    settings."org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  gtk = {
    enable = true;
    colorScheme = "dark";
  };
}
