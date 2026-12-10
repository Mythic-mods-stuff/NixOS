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
    #".bashrc".source = ./dotfiles/.bashrc;
    #".bash_profile".source = ./dotfiles/.bash_profile;
  };
  
  programs.bash = {
      enable = true;
     
      shellAliases = {
        c = "clear";
        ll = "ls -la";
      };
  };

  home.sessionVariables = {
    EDITOR = "neovim";
  };

  programs.home-manager.enable = true;
}
