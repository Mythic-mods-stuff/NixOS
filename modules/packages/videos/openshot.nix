{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.openshot-qt
  ];
}
