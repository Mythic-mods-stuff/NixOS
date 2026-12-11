{ config, pkgs, lib, ... }:

{
  home.packages = [
    pkgs.kitty
    pkgs.wofi
    pkgs.waybar
  ];

  programs.kitty = {
    enable = true;
    settings = {
      remember_window_size = false;
    };
  };

  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    systemd.enable = true;

    settings = {
      monitor = {
        output = "";
        mode = "preferred";
        position = "auto";
        scale = 1;
      };

      on = {
        _args = [
          "hyprland.start"
          (lib.generators.mkLuaInline ''
            function()
              hl.exec_cmd("waybar")
            end
          '')
        ];
      };
    };

    extraConfig = ''
      hl.config({
        general = {
          layout = "dwindle",
          gaps_in = 5,
          gaps_out = 10,
          border_size = 2,
        },
        dwindle = {
          preserve_split = true,
        },
        misc = {
          on_focus_under_fullscreen = 2,
        },
        input = {
          kb_layout = "de",
          kb_variant = "nodeadkeys",
        },
      })

      -- App & window controls
      hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("kitty"))
      hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("wofi --show drun"))
      hl.bind("SUPER + Q", hl.dsp.window.close())
      hl.bind("SUPER + M", hl.dsp.exit())
      hl.bind("SUPER + 0", hl.dsp.window.float({ action = "toggle" }))
      hl.bind("SUPER + F", hl.dsp.window.fullscreen())

      -- Switch focus between windows (SUPER + Arrow keys)
      hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
      hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
      hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
      hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))

      -- Move windows around the layout (SUPER + SHIFT + Arrow keys)
      hl.bind("SUPER + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
      hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
      hl.bind("SUPER + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
      hl.bind("SUPER + SHIFT + down", hl.dsp.window.move({ direction = "down" }))

      -- Mouse drag & resize
      hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
      hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
    '';
  };
}
