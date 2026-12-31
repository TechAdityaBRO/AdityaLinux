# Aditya Linux desktop

Aditya Linux uses a Hyprland-first Wayland session with its own crimson/indigo visual identity. The design language is liquid glass, not a macOS imitation.

## Desktop stack

- **Hyprland** — Wayland compositor and current Lua configuration API.
- **Waybar** — compact glass status bar.
- **nwg-dock-hyprland** — Aditya-styled floating dock with hover feedback and active-app indicator.
- **hyprlauncher** — application search and launch.
- **Kitty + Thunar** — terminal and file manager.
- **nwg-look / nwg-displays** — appearance and display configuration.
- **hyprlock / hypridle / hyprpolkitagent** — locking, idle handling and privilege prompts.
- **swaybg** — dark fallback background; no third-party wallpaper artwork is bundled.

## Configuration architecture

The session uses Aditya Linux's own modular Lua configuration. Modules are separated by responsibility so the desktop can evolve without importing another distribution's shell, commands, theme or branding:

- `hyprland.lua` — entry point and explicit module loading.
- `envs.lua` — Wayland environment variables, set by Hyprland rather than globally.
- `monitors.lua` — preferred display modes and automatic placement.
- `input.lua` — keyboard, pointer and touchpad defaults.
- `looknfeel.lua` — crimson/indigo theme, animation and low-power settings.
- `bindings.lua` — keybindings using the current Hyprland Lua dispatch API.
- `autostart.lua` — session startup services.

Aditya Linux's anime-inspired identity is independent: dark Tokyo Night surfaces, crimson and violet highlights, liquid-glass panels and a custom animated dock. The visual system is designed in this repository; it is not derived from another distro's theme. Window rules are intentionally not added until their syntax is checked against current Hyprland documentation.

After editing a module, reload the compositor and inspect errors:

```sh
hyprctl reload
hyprctl configerrors
aditya-hypr-check
aditya-session-report
```

The live ISO includes two diagnostic binaries. The Zig checker verifies that all expected modules exist and invokes `hyprctl configerrors` when run in a live session. The Objective-C report checks the current process's Wayland session variables and confirms `hyprctl` is installed. Run them as the logged-in desktop user, not with sudo.

## Visual language

- Anime-inspired artwork and character-led wallpaper direction, paired with deep indigo surfaces and Aditya crimson/violet accents.
- Translucent gradients, thin edge highlights, rounded corners and restrained shadows.
- A floating dock with its own spacing, shape and active-app treatment; no copied macOS window controls or dock styling.
- Hover feedback is deliberately restrained to avoid distracting movement.

GTK CSS does not provide a portable backdrop-filter property. The dock and bar use translucent gradient surfaces; Hyprland supplies compositor blur where supported. This avoids pretending that CSS alone provides true glass blur.

## Desktop profiles and customization

Aditya Linux includes four built-in appearance profiles, selected without replacing the user's Hyprland configuration:

| Profile | Behavior |
|---|---|
| `balanced` | Default crimson/indigo glass appearance with moderate blur and motion. |
| `focus` | Reduced visual effects and no compositor animation. |
| `showcase` | Stronger blur, larger corner radius and more expressive motion. |
| `low-power` | Disables blur, shadows and animations. |

List or inspect profiles with `aditya-desktop-profile list` and `aditya-desktop-profile show`.
Change the active profile with `aditya-desktop-profile set showcase` (or `balanced`, `focus`,
`low-power`). The command writes a validated profile name atomically under
`~/.config/aditya-desktop/profile`; it does not edit the compositor configuration. When
Hyprland is running it requests a reload. The setting is per-user and defaults to `balanced`.

The profile system takes inspiration from Nyarch's emphasis on approachable desktop
customization and visual presets, while retaining Aditya Linux's own Hyprland modules,
Tokyo Night base, crimson/violet accents and original dock. It does not install Nyarch's
GNOME shell or import Nyarch branding.

## Performance modes

The default profile uses moderate compositor blur (size 4, one pass) and restrained animations. For lower-powered hardware, set `ADITYA_LOW_POWER=1` in the environment before starting the session. This disables compositor blur, shadows and desktop animations.

Try it for a session from a TTY:

```sh
ADITYA_LOW_POWER=1 start-hyprland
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
| Super + Arrow keys | Move focus |
| Super + 1–9 | Switch workspace |
| Super + Shift + 1–9 | Move window to workspace |

## Testing

Boot the ISO in a disposable VM with 3D acceleration enabled. Check that the Lua config loads without errors, dock launch/hover behavior, Waybar indicators, keyboard shortcuts, screen locking, audio/network indicators and display scaling. Compare normal and low-power modes using the same VM resolution, graphics allocation and running applications. Record actual RAM and frame-time measurements before making performance claims.
