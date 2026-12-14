{ config, pkgs, ... }:
{ 
  programs.bash = {
    enable = true;
    shellAliases = {
      c = "clear";
      ll = "ls -la";
      l1 = "ls -1";
      regen-boot = "sudo /run/current-system/bin/switch-to-configuration boot";
    };
  };
}
