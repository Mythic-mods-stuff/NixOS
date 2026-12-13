-- Catppuccin Mocha-inspired Hyprland setup.
-- No monitor names, hostnames, hardware-specific device IDs, or user paths
-- are hard-coded here.

hl.config({
  general = {
    layout = "dwindle",
    gaps_in = 5,
    gaps_out = 10,
    border_size = 2,
    col = {
      active_border = {
        colors = { "rgba(cba6f7ee)", "rgba(89b4faee)" },
        angle = 45,
      },
      inactive_border = "rgba(45475acc)",
    },
  },

  decoration = {
    rounding = 10,
    active_opacity = 1.0,
    inactive_opacity = 0.94,
    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
      color = "rgba(11111bee)",
    },
    blur = {
      enabled = true,
      size = 6,
      passes = 2,
      xray = false,
      vibrancy = 0.15,
    },
  },

  input = {
    -- Retains the German keyboard layout from this configuration.
    kb_layout = "de",
    kb_variant = "nodeadkeys",
    follow_mouse = 1,
    sensitivity = 0,
  },

  dwindle = {
    preserve_split = true,
    smart_split = true,
    -- Pseudotile is a window action, not a dwindle config option.
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    on_focus_under_fullscreen = 2,
    -- `vfr` is not accepted by this Hyprland build; omit it.
  },

  binds = {
    drag_threshold = 10,
  },
})

-- Smooth, restrained animations.
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "default", style = "slide" })
hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "default", style = "fade" })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default", style = "slide" })

-- Start VoidBar and import the session environment into systemd.
hl.on("hyprland.start", function()
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")
  hl.exec_cmd("qs")
end)

-- Terminal and app launcher.
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("kitty --class otter --title otter-launcher -e otter-launcher"))
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + SHIFT + SPACE", hl.dsp.exec_cmd("qs ipc call root toggleLauncher"))
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("qs ipc call root openLogoutMenu"))
hl.bind("SUPER + SHIFT + RETURN", hl.dsp.exec_cmd("helium"))

-- Window controls.
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + M", hl.dsp.exit())
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + P", hl.dsp.window.pseudo())

-- Focus and move windows with the arrow keys.
hl.bind("SUPER + LEFT", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + RIGHT", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + UP", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + DOWN", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + SHIFT + LEFT", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + RIGHT", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + UP", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + DOWN", hl.dsp.window.move({ direction = "down" }))

-- Mouse movement and resize.
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Numbered workspaces 1-9. Use Hyprland's native dispatchers rather than
-- spawning a separate `hyprctl` process for every keypress.
for i = 1, 9 do
  local key = tostring(i)
  hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Volume and media keys.
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Brightness keys are harmless on systems without a backlight device.
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true })

-- Make Otter Launcher a centered floating terminal window.
hl.window_rule({
  name = "otter-launcher-window",
  match = { class = "^otter$" },
  float = true,
  center = true,
  size = { 900, 520 },
  rounding = 12,
})
