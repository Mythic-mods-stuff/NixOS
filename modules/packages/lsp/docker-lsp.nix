{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.dockerfile-language-server
  ];
}
