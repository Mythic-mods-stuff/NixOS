{ config, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.fetch
  ];
}
