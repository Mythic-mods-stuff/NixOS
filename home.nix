{ config, pkgs, ... }:

{
  imports = [
    ./modules/hyprland/hyprland-home.nix
    ./modules/wofi.nix
    ./modules/hyprland/hyprpaper.nix
    ./modules/home/cursor.nix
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

  programs.bash = {
    enable = true;
    shellAliases = {
      c = "clear";
      ll = "ls -la";
      l1 = "ls -1";
    };
  };

  home.sessionVariables = {
    EDITOR = "neovim";
  };

  programs.home-manager.enable = true;
}
