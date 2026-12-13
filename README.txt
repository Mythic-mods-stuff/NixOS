Hyprland Lua config fix

Extract this archive into the ROOT of your NixOS configuration repository.
It replaces only:
  dotfiles/hypr/hyprland.lua

Then from your NixOS repo root run:
  home-manager switch --flake .#user
  hyprctl reload

If `home-manager` is unavailable, use your existing way of activating the
standalone Home Manager flake output. Check `hyprctl configerrors` after reload.

This file fixes:
- active_border gradient syntax for Hyprland Lua config
- removes unsupported misc.vfr and dwindle.pseudotile options
- switches workspace and move-window binds to native Lua dispatchers
- uses the native window pseudo-tile dispatcher for SUPER+P

No hardware, account, network, or secret configuration is changed.
