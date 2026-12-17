{ pkgs, ... }:
{
  home.packages = with pkgs; [
    clang-tools # includes clangd
  ];
}
