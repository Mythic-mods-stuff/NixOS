{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.gti 
  ];
}
