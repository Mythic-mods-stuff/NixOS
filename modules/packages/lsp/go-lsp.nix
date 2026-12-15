{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.gopls
  ];
}
