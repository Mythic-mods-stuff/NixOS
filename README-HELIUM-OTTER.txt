Helium + Otter + radial launcher update
========================================

This bundle contains complete replacement files for the existing Voidarc-inspired
Home Manager desktop overlay. It keeps standalone Home Manager (homeConfigurations.user).

Included changes:
- Adds the oxcl/nix-flake-helium-browser flake input and installs its default package.
- Makes the radial launcher Web icon execute `helium` directly.
- Makes the YouTube radial icon open YouTube in Helium.
- Uses Quickshell.execDetached([...]) for launcher actions instead of sending
  invalid Hyprland dispatcher strings.
- Changes Otter's default module to `run`, so typed app/command names are sent to
  Hyprland. The Wofi app menu is reserved for an empty prompt or the `app` prefix.
- Includes the corrected Hyprland Lua file from the workspace-fix update.

Apply from the root of your NixOS repository:

  unzip -o ~/Downloads/nixos-helium-otter-dotfiles.zip -d .
  nix flake lock
  home-manager switch --flake .#user
  # Restart your Quickshell/VoidBar session using your usual method,
  # or log out and back in after Home Manager finishes.

Notes:
- Back up your current files or commit them before extracting.
- The bundle intentionally does not replace configuration.nix, hardware-configuration.nix,
  or flake.lock. `nix flake lock` will update the lock file for the new input.
- This bundle is tailored to the repository layout discussed in this conversation.
- Run `home-manager switch --flake .#user` from the repository root.
