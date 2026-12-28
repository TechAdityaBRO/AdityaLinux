# Aditya Linux desktop

Aditya Linux uses a Hyprland-first Wayland session with its own crimson/indigo visual identity. The design language is liquid glass, not a macOS imitation.

## Desktop stack

- **Hyprland** — Wayland compositor, Lua configuration, window and workspace behavior.
- **Waybar** — compact glass status bar.
- **nwg-dock-hyprland** — Aditya-styled floating dock with hover feedback and active-app indicator.
- **hyprlauncher** — application search and launch.
- **Kitty + Thunar** — terminal and file manager.
- **nwg-look / nwg-displays** — appearance and display configuration.
- **hyprlock / hypridle / hyprpolkitagent** — locking, idle handling and privilege prompts.
- **swaybg** — dark fallback background; no third-party wallpaper artwork is bundled.

## Visual language

- Deep indigo surfaces with Aditya crimson and violet accents.
- Translucent gradients, thin edge highlights, rounded corners and restrained shadows.
- A floating dock with its own spacing, shape and active-app treatment; no copied macOS window controls or dock styling.
- Hover feedback is deliberately restrained to avoid distracting movement.

GTK CSS does not provide a portable backdrop-filter property. The dock and bar use translucent gradient surfaces; Hyprland supplies compositor blur where supported. This avoids pretending that CSS alone provides true glass blur.

## Performance modes

The default profile uses moderate compositor blur (size 6, two passes) and restrained animations. For lower-powered hardware, set ADITYA_LOW_POWER=1 in the environment before starting Hyprland. This disables compositor blur and desktop animations and reduces shadow cost. The dock and bar retain their lightweight translucent styling.

Try it for a session from a TTY:

```sh
ADITYA_LOW_POWER=1 Hyprland
```

To make the setting persistent, add this line to the user's shell profile:

```sh
export ADITYA_LOW_POWER=1
```

## Default keyboard shortcuts

| Shortcut | Action |
|---|---|
| Super + E | File manager |
| Super + S | Application launcher |
| Super + I | Appearance settings |
| Super + Shift + I | Display settings |
| Super + Q / Enter | Terminal |
| Super + L | Lock screen |
| Super + C | Close focused window |
| Super + V | Toggle floating window |
| Super + 1–9 | Switch workspace |

## Rust direction

Hyprland is a C++ Wayland compositor, not a Rust compositor. Rust-based Aditya shell services and widgets can be added as separate components; this configuration does not claim that a Rust shell already exists.

## Testing

Boot the ISO in a disposable VM with 3D acceleration enabled. Check dock launch/hover behavior, Waybar indicators, keyboard shortcuts, screen locking, audio/network indicators and display scaling. Compare normal and low-power modes using the same VM resolution, graphics allocation and running applications. Record actual RAM and frame-time measurements before making performance claims.
