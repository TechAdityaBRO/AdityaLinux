-- Aditya crimson/indigo appearance with a conservative low-power mode.
local low_power = os.getenv("ADITYA_LOW_POWER") == "1"

hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 14,
    border_size = 2,
    col = {
      active_border = {
        colors = { "rgba(e34b68ee)", "rgba(8c6bceee)" },
        angle = 35,
      },
      inactive_border = "rgba(45465f99)",
    },
    resize_on_border = true,
    allow_tearing = false,
    layout = "dwindle",
  },
  decoration = {
    rounding = 18,
    rounding_power = 2,
    active_opacity = 0.98,
    inactive_opacity = 0.94,
    shadow = {
      enabled = not low_power,
      range = 10,
      render_power = 3,
      color = 0xee080914,
    },
    blur = {
      enabled = not low_power,
      size = 4,
      passes = 1,
      vibrancy = 0.12,
    },
  },
  animations = { enabled = not low_power },
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    force_default_wallpaper = 0,
  },
  dwindle = { preserve_split = true },
})

if not low_power then
  hl.curve("adityaEase", {
    type = "bezier",
    points = { { 0.16, 1 }, { 0.3, 1 } },
  })
  hl.animation({ leaf = "global", enabled = true, speed = 8, bezier = "default" })
  hl.animation({ leaf = "windows", enabled = true, speed = 4.2, bezier = "adityaEase" })
  hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.8, bezier = "adityaEase", style = "popin 88%" })
  hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.4, bezier = "adityaEase", style = "popin 88%" })
  hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.2, bezier = "adityaEase" })
  hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.0, bezier = "adityaEase" })
  hl.animation({ leaf = "workspaces", enabled = true, speed = 2.8, bezier = "adityaEase", style = "slide" })
  hl.animation({ leaf = "layers", enabled = true, speed = 3.2, bezier = "adityaEase" })
  hl.animation({ leaf = "border", enabled = true, speed = 5.0, bezier = "adityaEase" })
end
