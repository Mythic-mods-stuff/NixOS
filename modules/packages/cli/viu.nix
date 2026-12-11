{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.viu
  ];
}
