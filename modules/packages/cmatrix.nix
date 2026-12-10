{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.cmatrix
  ];
}
