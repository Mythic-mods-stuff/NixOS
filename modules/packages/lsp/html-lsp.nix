{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.vscode-langservers-extracted
  ];
}
