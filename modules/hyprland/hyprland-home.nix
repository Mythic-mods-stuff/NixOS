{
  config,
  pkgs,
  otterLauncher,
  heliumPackage,
  voidbarConfig,
  ...
}:
let
  # Keep the existing media-key behavior, enforce a 100% audio ceiling,
  # and notify Quickshell with the resulting hardware/software level.
  osdControl = pkgs.writeShellScriptBin "system-osd-control" ''
    set -euo pipefail

    action="''${1:-}"

    case "$action" in
      volume-up)
        wpctl set-volume --limit 1.0 @DEFAULT_AUDIO_SINK@ 5%+
        ;;
      volume-down)
        wpctl set-volume --limit 1.0 @DEFAULT_AUDIO_SINK@ 5%-
        ;;
      volume-mute)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
        ;;
      brightness-up)
        brightnessctl set +5%
        ;;
      brightness-down)
        brightnessctl set 5%-
        ;;
      *)
        echo "Usage: system-osd-control {volume-up|volume-down|volume-mute|brightness-up|brightness-down}" >&2
        exit 2
        ;;
    esac

    case "$action" in
      volume-*)
        state="$(wpctl get-volume @DEFAULT_AUDIO_SINK@)"
        level="$(printf '%s\n' "$state" | awk '{ value = ($2 * 100) + 0.5; if (value < 0) value = 0; if (value > 100) value = 100; printf "%d", value }')"

        muted=false
        if [[ "$state" == *"[MUTED]"* ]]; then
          muted=true
        fi

        # Do not fail the keybind if Quickshell is restarting.
        qs ipc call osd showVolume "$level" "$muted" >/dev/null 2>&1 || true
        ;;
      brightness-*)
        # brightnessctl machine output is: device,class,current,percent,max.
        # The percentage is field 4; field 5 is the raw maximum value.
        level="$(brightnessctl -m | awk -F, 'NR == 1 { gsub(/%/, "", $4); print $4; exit }')"
        if [[ -z "$level" ]]; then
          level=0
        fi

        qs ipc call osd showBrightness "$level" >/dev/null 2>&1 || true
        ;;
    esac
  '';

  voidbarPatched = pkgs.runCommand "voidbar-config" { } ''
    mkdir -p "$out"
    cp -R ${voidbarConfig}/. "$out/"
    chmod -R u+w "$out"

    cp ${../../dotfiles/quickshell/Bar/Launcher.qml} "$out/Bar/Launcher.qml"
    cp ${../../dotfiles/quickshell/OSD.qml} "$out/OSD.qml"

    substituteInPlace "$out/shell.qml" \
      --replace-fail 'Bar {}' 'Bar {}
  OSD {}'

    substituteInPlace "$out/Services/IpcManager.qml" \
      --replace-fail \
        'function disableTabletMode(): void {' \
        "function toggleLauncher(): void {
      root.toggleLauncher();
    }

    function disableTabletMode(): void {"

    substituteInPlace "$out/Bar/Time.qml" \
      --replace-fail 'hl.dsp.exit()' 'exit'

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

    substituteInPlace "$out/Bar/Network.qml" \
      --replace-fail \
        'forceHidden: !NetworkManager.connectedWifi' \
        'forceHidden: !NetworkManager.defaultAdapter || !NetworkManager.defaultAdapter.connected'
  '';
in
{
  home.packages = [ heliumPackage osdControl ] ++ (with pkgs; [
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
