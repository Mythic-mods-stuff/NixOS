# Source references

This port is based on the visual approach and component selection from:

- Voidarc NixOS config: https://git.voidarc.co.uk/voidarc/nixos
- VoidBar / QuickShell config: https://git.voidarc.co.uk/voidarc/quickshell
- Otter Launcher: https://github.com/kuokuo123/otter-launcher
- Hyprland Lua configuration docs: https://wiki.hypr.land/0.56.0/configuring/start/

The archive does not copy Voidarc's host profiles, account setup, system/network policy,
secrets, monitor names, personal avatar, work/school URLs, or wallpaper collection.
The QuickShell source is referenced as a pinned flake input when you run `nix flake lock`;
the local launcher file is a generic replacement to remove the original personal app links.
