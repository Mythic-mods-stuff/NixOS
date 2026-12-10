{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.figlet
  ];
}
