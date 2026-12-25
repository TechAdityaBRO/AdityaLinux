# Aditya Linux desktop

Aditya Linux targets a Hyprland-first Wayland session. The default profile ships a preconfigured desktop rather than treating the earlier Qt Widgets preview as the main session.

## Desktop stack

- **Hyprland** — Wayland compositor, Lua configuration, animated windows and workspaces.
- **Waybar** — translucent top status bar.
- **nwg-dock-hyprland** — centered, autohiding macOS-inspired dock with hover-enlarged icons.
- **hyprlauncher** — application search and launch.
- **Kitty + Thunar** — terminal and file manager.
- **nwg-look / nwg-displays** — appearance and display configuration.
- **hyprlock / hypridle / hyprpolkitagent** — locking, idle handling and privilege prompts.
- **swaybg** — safe dark fallback background; no third-party wallpaper artwork is bundled yet.

The palette combines deep indigo, soft violet and Aditya crimson. Panels use translucent surfaces, rounded corners and compositor blur to create a liquid-glass impression.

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

The dock autohides at the bottom edge. Its GTK theme uses a translucent rounded surface, hover lift, and a larger icon scale on pointer hover. The compositor and dock run as separate processes. GTK theme/runtime differences can affect transition smoothness, so the result still needs graphical VM and hardware testing.

## Rust direction

Hyprland is a C++ Wayland compositor, not a Rust compositor. The desktop is designed to allow Rust-based Aditya shell services and widgets to be added as separate components. This default-session change does not claim that the shell itself is already implemented in Rust.

## Security-focused workstation

The base image remains a general Arch Linux live environment. The optional curated security toolkit is documented in [security-toolkit.md](security-toolkit.md). BlackArch is a separate unofficial repository and is not enabled by default; Kali's Debian package repositories are not used.

## Testing

Boot the ISO in a VM with 3D acceleration enabled. Check keyboard shortcuts, dock hover behavior, screen locking, audio/network indicators, and display scaling. Hyprland support can vary by GPU; NVIDIA users should review the current upstream compatibility guidance before relying on this session.
