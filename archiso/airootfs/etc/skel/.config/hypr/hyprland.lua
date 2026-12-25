-- Aditya Linux: Hyprland-first desktop
-- Modern Lua configuration for Hyprland 0.55+.
-- Hyprland itself is the compositor; the dock and shell utilities are separate apps.

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

local terminal = "kitty"
local fileManager = "thunar"
local launcher = "hyprlauncher"

hl.env("XCURSOR_SIZE", "28")
hl.env("HYPRCURSOR_SIZE", "28")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")

hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 14,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba(e34b68ee)", "rgba(8c6bceee)" }, angle = 35 },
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
            enabled = true,
            range = 18,
            render_power = 3,
            color = "rgba(080914bb)",
        },
        blur = {
            enabled = true,
            size = 8,
            passes = 3,
            vibrancy = 0.22,
            ignore_opacity = true,
        },
    },
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = { natural_scroll = true, tap_to_click = true },
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
    },
    animations = { enabled = true },
})

hl.curve("adityaEase", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.curve("adityaSpring", { type = "spring", mass = 1, stiffness = 210, damping = 22 })
hl.animation({ leaf = "global", enabled = true, speed = 8, bezier = "adityaEase" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.2, spring = "adityaSpring" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.8, spring = "adityaSpring", style = "popin 88%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.4, bezier = "adityaEase", style = "popin 88%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.2, bezier = "adityaEase" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.0, bezier = "adityaEase" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.8, bezier = "adityaEase", style = "slide" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.2, bezier = "adityaEase" })
hl.animation({ leaf = "border", enabled = true, speed = 5.0, bezier = "adityaEase" })

-- Windows-like keyboard shortcuts.
hl.bind("SUPER + Q", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + E", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + S", hl.dsp.exec_cmd(launcher))
hl.bind("SUPER + I", hl.dsp.exec_cmd("nwg-look"))
hl.bind("SUPER + SHIFT + I", hl.dsp.exec_cmd("nwg-displays"))
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + SHIFT + M", hl.dsp.exit())

for i = 1, 9 do
    hl.bind("SUPER + " .. i, hl.focus.workspace(i))
end

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("nwg-dock-hyprland -d -i 48 -mb 10 -ml 12 -mr 12 -x")
    hl.exec_cmd("hyprpolkitagent")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("swaybg -c '#11131d'")
    hl.exec_cmd("hypridle")
end)
