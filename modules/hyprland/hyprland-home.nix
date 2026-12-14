{
  config,
  pkgs,
  otterLauncher,
  heliumPackage,
  voidbarConfig,
  ...
}:
let
  # Copy VoidBar into the Nix store, then apply local launcher and
  # compatibility patches without modifying the upstream flake input.
  voidbarPatched = pkgs.runCommand "voidbar-config" { } ''
    mkdir -p "$out"
    cp -R ${voidbarConfig}/. "$out/"
    chmod -R u+w "$out"

    cp ${../../dotfiles/quickshell/Bar/Launcher.qml} "$out/Bar/Launcher.qml"

    substituteInPlace "$out/Services/IpcManager.qml" \
      --replace-fail \
        'function disableTabletMode(): void {' \
        "function toggleLauncher(): void {
      root.toggleLauncher();
    }

    function disableTabletMode(): void {"

    substituteInPlace "$out/Bar/Time.qml" \
      --replace-fail 'hl.dsp.exit()' 'exit'

    # Prefer an active adapter (including Ethernet) over an inactive device.
    substituteInPlace "$out/Services/NetworkManager.qml" \
      --replace-fail \
        'property NetworkDevice defaultAdapter: Networking.devices.values[0] || null' \
        'property NetworkDevice defaultAdapter: {
      const devices = Networking.devices.values;
      for (const device of devices) {
        if (device.connected) return device;
      }
      return devices[0] || null;
    }'

    # Show network status for any active adapter, not only Wi-Fi.
    substituteInPlace "$out/Bar/Network.qml" \
      --replace-fail \
        'forceHidden: !NetworkManager.connectedWifi' \
        'forceHidden: !NetworkManager.defaultAdapter || !NetworkManager.defaultAdapter.connected'
  '';
in
{
  home.packages = [ heliumPackage ] ++ (with pkgs; [
    otterLauncher
    quickshell
    hyprlock
    wofi
    playerctl
    wireplumber
    pavucontrol
    brightnessctl
    grim
    slurp
    wl-clipboard
    xdg-utils
    nerd-fonts.fira-mono
    neovim
  ]);

  fonts.fontconfig.enable = true;

  home.pointerCursor = {
    enable = true;

    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;

    hyprcursor.enable = true;
    gtk.enable = true;
  };

  programs.kitty = {
    enable = true;
    settings = {
      font_family = "FiraMono Nerd Font Mono";
      font_size = 11;
      background = "#1e1e2e";
      foreground = "#cdd6f4";
      cursor = "#f5e0dc";
      selection_background = "#585b70";
      selection_foreground = "#cdd6f4";
      color0 = "#45475a";
      color1 = "#f38ba8";
      color2 = "#a6e3a1";
      color3 = "#f9e2af";
      color4 = "#89b4fa";
      color5 = "#cba6f7";
      color6 = "#94e2d5";
      color7 = "#bac2de";
      color8 = "#585b70";
      color9 = "#f38ba8";
      color10 = "#a6e3a1";
      color11 = "#f9e2af";
      color12 = "#89b4fa";
      color13 = "#cba6f7";
      color14 = "#94e2d5";
      color15 = "#cdd6f4";
      background_opacity = "0.94";
      window_padding_width = 9;
      scrollbar = "never";
      remember_window_size = false;
      remember_window_position = false;
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      cursor_shape = "beam";
      cursor_trail = 1;
      cursor_trail_start_threshold = 1;
      cursor_trail_color = "#cba6f7";
    };
    keybindings = {
      "ctrl+backspace" = "send_text all \\x17";
    };
  };

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    # Hyprland is enabled by the existing NixOS module in
    # modules/hyprland/hyprland.nix. Reuse that exact system package/portal.
    package = null;
    portalPackage = null;

    xwayland.enable = true;
    systemd.enable = true;

    extraConfig = builtins.readFile ../../dotfiles/hypr/hyprland.lua;
  };

  xdg.configFile = {
    "otter-launcher/config.toml".source = ../../dotfiles/otter-launcher/config.toml;
    "hyprlock/hyprlock.conf".source = ../../dotfiles/hyprlock/hyprlock.conf;
    "hyprlock/mocha.conf".source = ../../dotfiles/hyprlock/mocha.conf;
    "quickshell".source = voidbarPatched;
  };
}
