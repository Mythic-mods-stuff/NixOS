{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.picocom
  ];
}
