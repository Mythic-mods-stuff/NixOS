{ lib, ... }:
let
  dir = ./packages;
  entries = builtins.readDir dir;
  nixFiles = lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name) entries;
in 
{
  imports = map (name: dir + "/${name}") (builtins.attrNames nixFiles);
}
