{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.pyright 
    pkgs.ruff
  ];
}
