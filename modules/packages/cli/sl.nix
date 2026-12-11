{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.sl
  ];
}
