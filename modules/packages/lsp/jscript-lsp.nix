{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.typescript-language-server
    pkgs.vscode-langservers-extracted
  ];
}
