# Voidarc-inspired desktop port for Mythic-mods-stuff/NixOS

This is an overlay for the repository at `https://github.com/Mythic-mods-stuff/NixOS`.
It is intended to be unpacked into the **root of your existing NixOS config repo**.

It keeps your existing NixOS system definition, hardware configuration, user account,
keyboard/locale setup, `home.nix`, and Neovim dotfiles. It replaces the flake definition
and both existing Hyprland modules; the system-level module keeps its existing settings
and adds PipeWire audio plus the PAM entry required for Hyprlock. It also adds the
required dotfiles.

## What this installs/configures

- **Hyprland (Lua config):** Catppuccin Mocha colours, gaps, borders, rounding, blur,
  shadows, animations, tiling, keybindings, workspace bindings, media keys, lock and
  logout-menu shortcuts. No fixed monitor names or machine-specific device IDs.
- **Kitty:** Fira Mono Nerd Font, Catppuccin Mocha palette, slightly transparent
  background, cursor settings and padding.
- **Otter Launcher:** upstream Nix flake package, with a matching 0.8-style TOML config.
  It provides an application-menu command plus generic Google, YouTube, NixOS Wiki,
  Nixpkgs and GitHub searches. It does not retain the author's personal launch commands.
- **VoidBar / QuickShell:** uses the separate public `voidarc/quickshell` source as a
  flake input. The Nix build overlays a replacement radial launcher and a small IPC
  compatibility addition. The radial launcher opens a file browser via `xdg-open`,
  generic websites, Kitty and Otter Launcher. The author's Nemo/Firefox/Microsoft 365
  shortcuts are not used.
- **Hyprlock:** blurred screenshot background, large clock/date and Catppuccin password
  field. No `.face` avatar, fingerprint prompt or user-specific image is configured. The
  system Hyprland module enables PipeWire for volume controls and adds the required
  `security.pam.services.hyprlock` entry.

Waybar is not included because the current Voidarc NixOS repository marks its Waybar
feature deprecated in favour of QuickShell. Wlogout is not included because VoidBar has
its own logout/power menu. Wpaperd is not included because the upstream wallpaper config
contains monitor names and wallpaper files tied to the author's screens; no personal
wallpapers are copied.

## Files that are replaced

- `flake.nix`
- `modules/hyprland/hyprland-home.nix`
- `modules/hyprland/hyprland.nix` (same existing settings, plus PipeWire and Hyprlock PAM)

## Files that are added

- `dotfiles/hypr/hyprland.lua`
- `dotfiles/hyprlock/hyprlock.conf`
- `dotfiles/hyprlock/mocha.conf`
- `dotfiles/otter-launcher/config.toml`
- `dotfiles/quickshell/Bar/Launcher.qml`

## Files you should leave alone

Do **not** replace or edit these with files from the original Voidarc NixOS repo:

- `configuration.nix`
- `hardware-configuration.nix`
- `home.nix`
- `modules/packages.nix`
- `flake.lock` (Nix regenerates/updates it after the flake inputs change)

Your existing `home.nix` already imports `./modules/hyprland/hyprland-home.nix`, so no
change to `home.nix` is required. Its existing `home.username`, `home.homeDirectory`,
and `home.stateVersion` remain in place.

## Installation

1. Go to the root of your existing config repository (the directory containing
   `flake.nix`). Make a backup first:

   ```bash
   cp flake.nix flake.nix.before-voidarc-port
   cp modules/hyprland/hyprland-home.nix modules/hyprland/hyprland-home.nix.before-voidarc-port
   cp modules/hyprland/hyprland.nix modules/hyprland/hyprland.nix.before-voidarc-port
   cp flake.lock flake.lock.before-voidarc-port
   ```

2. Extract this archive into that directory and allow it to replace the three files listed
   above. The new dotfiles are additions. For example:

   ```bash
   unzip -o ~/Downloads/voidarc-nixos-desktop-port.zip -d .
   ```

3. Because this is a Git flake, stage the new/replaced source files before evaluating it;
   Nix's Git-backed flake source needs these files in the Git index:

   ```bash
   git add flake.nix \
     modules/hyprland/hyprland-home.nix \
     modules/hyprland/hyprland.nix \
     dotfiles/hypr/hyprland.lua \
     dotfiles/hyprlock/hyprlock.conf \
     dotfiles/hyprlock/mocha.conf \
     dotfiles/otter-launcher/config.toml \
     dotfiles/quickshell/Bar/Launcher.qml
   ```

4. Update the lock file and validate the flake:

   ```bash
   nix flake lock
   nix flake check
   ```

   The `voidbar` source and Otter Launcher are external flake inputs. `flake.lock` pins the
   exact revisions resolved on your machine.

5. Apply the system-level changes (PipeWire and Hyprlock PAM):

   ```bash
   sudo nixos-rebuild switch --flake .#nixos
   ```

6. Build/apply your standalone Home Manager output:

   ```bash
   home-manager build --flake .#user
   home-manager switch --flake .#user
   ```

   If `home-manager` is not available as a command, use:

   ```bash
   nix run github:nix-community/home-manager/master -- build --flake .#user
   nix run github:nix-community/home-manager/master -- switch --flake .#user
   ```

7. Log out and choose the Hyprland session again (or reboot). The new Lua config starts
   QuickShell automatically.

## Keybindings

| Shortcut | Action |
|---|---|
| `SUPER + Return` | Open Kitty |
| `SUPER + Space` | Open Otter Launcher |
| `SUPER + Shift + Space` | Toggle VoidBar radial launcher |
| `SUPER + Shift + M` | Open VoidBar logout/power menu |
| `SUPER + L` | Lock with Hyprlock |
| `SUPER + Q` | Close active window |
| `SUPER + M` | Exit Hyprland |
| `SUPER + V` | Toggle floating |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + P` | Toggle pseudotile |
| `SUPER + Arrow` | Focus window in that direction |
| `SUPER + Shift + Arrow` | Move window in that direction |
| `SUPER + 1..9` | Switch workspace |
| `SUPER + Shift + 1..9` | Move window to workspace |

Media keys use `wpctl` and `playerctl`. Brightness keys use `brightnessctl`.

## Optional hardware services

The bar's battery widget reads UPower. If this is a laptop and you want battery data,
add this to `configuration.nix` (or an imported NixOS module):

```nix
services.upower.enable = true;
```

The Bluetooth widget requires Bluetooth support. Enable it only if your machine has and
you want to use Bluetooth:

```nix
hardware.bluetooth.enable = true;
```

The archive does not enable Bluetooth automatically.

## Important notes / validation boundary

- Your current repository targets `x86_64-linux`; this overlay keeps that target.
- Your existing system module already enables NixOS Hyprland. Its existing graphics, session-variable, and user-group settings are retained; the
  additions are PipeWire audio support and Hyprlock PAM support. Home Manager reuses the NixOS-managed Hyprland package
  (`package = null`, `portalPackage = null`) rather than installing a second build.
- Home Manager's `configType = "lua"` is set explicitly because current Hyprland uses
  Lua config files. This is consistent with the `home.stateVersion = "26.11"` in your
  current repo and the existing `hl.config` / `hl.bind` usage.
- The current `voidarc/quickshell` source is fetched by Nix at flake evaluation time.
  The build patches two upstream files using `--replace-fail`; if those source lines
  change upstream, the build fails visibly rather than silently keeping personal
  shortcuts or incompatible logout syntax.
- I could not run `nix flake check`, build the packages, or test a live Hyprland session
  in this environment. Validate with `nix flake check` and `home-manager build` before
  switching. If evaluation or activation fails, restore the three config backups and the
  `flake.lock` backup created in step 1.
