-- Aditya Linux Hyprland Lua entry point.
-- Modular structure inspired by Omarchy; settings and branding remain Aditya's.

local home = os.getenv("HOME")
if not home or home == "" then
  error("Aditya Linux: HOME is not set; cannot load Hyprland configuration.")
end

local config_dir = home .. "/.config/hypr"
local modules = {
  "envs.lua",
  "monitors.lua",
  "input.lua",
  "looknfeel.lua",
  "bindings.lua",
  "autostart.lua",
}

for _, module in ipairs(modules) do
  local ok, err = pcall(dofile, config_dir .. "/" .. module)
  if not ok then
    error("Aditya Linux: failed to load " .. module .. ": " .. tostring(err))
  end
end
