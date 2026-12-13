{ pkgs, ... }:

{
  # Keep Wofi managed by Home Manager and deploy the repository dotfiles.
  home.packages = [ pkgs.wofi ];

  xdg.configFile = {
    "wofi/config".source = ../dotfiles/wofi/config;
    "wofi/style.css".source = ../dotfiles/wofi/style.css;
  };
}
