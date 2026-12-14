{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.bubblewrap
  ];
}
