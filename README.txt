VoidBar network visibility fix
==============================

Replace this file in your NixOS repository:
  modules/hyprland/hyprland-home.nix

The change keeps your current Helium, Otter, Kitty, Hyprland, launcher, and
VoidBar setup, but patches VoidBar's network widget so that it appears for an
active wired OR Wi-Fi connection. It also makes the network service prefer an
active network adapter rather than blindly selecting the first adapter.

Install from your repository root after extracting this ZIP:
  home-manager switch --flake .#user

Then restart the shell (or log out and back in). To restart QuickShell manually,
use the command you normally use to launch it; your Hyprland start hook starts
it automatically on a fresh login.

Expected VoidBar behaviour:
- Workspaces: shown.
- Clock: shown.
- Network: shown while any adapter is connected, wired or Wi-Fi.
- Bluetooth: shown only while at least one Bluetooth device is connected.
- Battery: shown only when UPower reports a laptop battery.

VoidBar intentionally does not include volume, microphone, system-tray, or
power-menu widgets in its upstream bar design. The earlier list mentioning
those widgets described possible additions, not existing VoidBar features.
