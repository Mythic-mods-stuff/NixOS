{ config, pkgs, ... }:

{
  home.username = "user";
  home.homeDirectory = "/home/user";

  home.stateVersion = "26.11";

  home.packages = [
  ];

  xdg.configFile."nvim" = {
    source = ./dotfiles/nvim;
	  recursive = true;
  };

  home.file = {
  };

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  programs.home-manager.enable = true;
}
