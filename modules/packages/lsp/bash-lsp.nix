{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.bash-language-server
    pkgs.shfmt
  ];
}
