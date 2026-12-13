{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.zip
  ];
}
