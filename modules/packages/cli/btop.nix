{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.btop
  ];
}
