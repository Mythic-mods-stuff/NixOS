{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.hollywood
  ];
}
