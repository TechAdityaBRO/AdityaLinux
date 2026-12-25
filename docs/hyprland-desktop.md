# Aditya Linux desktop

Aditya Linux now targets a Hyprland-first Wayland session. The default profile ships a preconfigured desktop rather than treating the earlier Qt Widgets preview as the main session.

## Desktop stack

- **Hyprland** — Wayland compositor, Lua configuration, animated windows and workspaces.
- **Waybar** — translucent top status bar.
- **nwg-dock-hyprland** — centered, autohiding macOS-inspired dock with enlarged hover icons.
- **hyprlauncher** — application search and launch.
- **Kitty + Thunar** — terminal and file manager.
- **nwg-look / nwg-displays** — appearance and display configuration.
- **hyprlock / hypridle / hyprpolkitagent** — locking, idle handling and privilege prompts.
- **swaybg** — safe dark fallback background until a user chooses a wallpaper.

The palette combines deep indigo, soft violet and Aditya crimson. Panels use translucent surfaces, rounded corners and compositor blur to create a liquid-glass impression. The included wallpapers directory is intentionally user-customizable: only use artwork you have permission to use.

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

## Dock interaction

The dock is autohiding at the bottom edge. App icons use a larger base size and GTK hover styling to enlarge when the pointer moves over them. The exact hover transition depends on the GTK theme/runtime and should be checked on real hardware; this is not a macOS dock clone.

## Rust direction

Hyprland is a C++ Wayland compositor, not a Rust compositor. The desktop is designed to allow Rust-based Aditya shell services and widgets to be added as separate components. This first default-session change does not claim that the shell itself is already implemented in Rust.

## Security-focused workstation

The base remains Arch Linux with normal user permissions. The default image focuses on defensive diagnostics and system hardening; it does not automatically install a huge offensive-testing suite. Security tools should be added as separately documented, reviewed packages.

## Testing

Boot the ISO in a VM with 3D acceleration enabled. Check keyboard shortcuts, dock hover behavior, screen locking, audio/network indicators, and display scaling. Hyprland support can vary by GPU; NVIDIA users should review the current upstream compatibility guidance before relying on this session.
