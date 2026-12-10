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
    ".bashrc".source = ./dorfiles/.bashrc;
  };

  home.sessionVariables = {
    EDITOR = "neovim";
  };

  programs.home-manager.enable = true;
}
