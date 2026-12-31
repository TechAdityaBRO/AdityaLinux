-- Aditya's original desktop appearance profiles.
-- Nyarch-inspired customisation is implemented as native Hyprland presets;
-- no Nyarch theme files, branding, or shell are copied.

local function read_profile()
  local home = os.getenv("HOME")
  if not home or home == "" then
    return "balanced"
  end

  local config_home = os.getenv("XDG_CONFIG_HOME")
  if not config_home or config_home == "" then
    config_home = home .. "/.config"
  end

  local file = io.open(config_home .. "/aditya-desktop/profile", "r")
  if not file then
    return "balanced"
  end

  local value = file:read("*l") or ""
  file:close()
  value = value:match("^%s*(.-)%s*$") or ""
  if value == "balanced" or value == "focus" or value == "showcase" or value == "low-power" then
    return value
  end
  return "balanced"
end

local profile = read_profile()
local low_power = profile == "low-power" or os.getenv("ADITYA_LOW_POWER") == "1"
local focus = profile == "focus"
local showcase = profile == "showcase" and not low_power
local blur_enabled = not low_power and not focus
local shadows_enabled = not low_power and not focus
local animations_enabled = not low_power and not focus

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
    rounding = showcase and 22 or 18,
    rounding_power = 2,
    active_opacity = 0.98,
    inactive_opacity = focus and 0.98 or 0.94,
    shadow = {
      enabled = shadows_enabled,
      range = showcase and 14 or 10,
      render_power = 3,
      color = 0xee080914,
    },
    blur = {
      enabled = blur_enabled,
      size = showcase and 6 or 4,
      passes = showcase and 2 or 1,
      vibrancy = showcase and 0.20 or 0.12,
    },
  },
  animations = { enabled = animations_enabled },
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    force_default_wallpaper = 0,
  },
  dwindle = { preserve_split = true },
})

if animations_enabled then
  hl.curve("adityaEase", {
    type = "bezier",
    points = { { 0.16, 1 }, { 0.3, 1 } },
  })
  hl.animation({ leaf = "global", enabled = true, speed = showcase and 7 or 8, bezier = "default" })
  hl.animation({ leaf = "windows", enabled = true, speed = showcase and 3.8 or 4.2, bezier = "adityaEase" })
  hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.8, bezier = "adityaEase", style = "popin 88%" })
  hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.4, bezier = "adityaEase", style = "popin 88%" })
  hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.2, bezier = "adityaEase" })
  hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.0, bezier = "adityaEase" })
  hl.animation({ leaf = "workspaces", enabled = true, speed = 2.8, bezier = "adityaEase", style = "slide" })
  hl.animation({ leaf = "layers", enabled = true, speed = 3.2, bezier = "adityaEase" })
  hl.animation({ leaf = "border", enabled = true, speed = 5.0, bezier = "adityaEase" })
end
