{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.clang-tools
  ];
}
