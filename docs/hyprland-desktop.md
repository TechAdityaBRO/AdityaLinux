# Aditya Linux desktop

Aditya Linux uses a Hyprland-first Wayland session with its own crimson/indigo visual identity. The design language is liquid glass, not a macOS imitation.

## Desktop stack

- **Hyprland** — Wayland compositor and current Lua configuration API.
- **Aditya Dock** — original Swift + GTK4 dock, anchored with GTK4 Layer Shell; launches Files, Terminal, PGlove, Search and Settings.
- **nwg-dock-hyprland** — compatibility fallback if the Swift dock package is not installed.
- **Waybar** — compact glass status bar.
- **hyprlauncher** — keyboard-first application search; Super + Space opens it.
- **Thunar** — file manager with Documents, Downloads, Pictures, Videos and Music bookmarks.
- **Kitty** — terminal.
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
- `autostart.lua` — session startup services and Swift dock fallback.

The Aditya Dock is built from the Swift sources in `dock-swift/`. It uses GTK4 for widgets and GTK4 Layer Shell to anchor itself to the bottom edge on Wayland compositors that support the protocol. It does not use AppKit or macOS-only APIs. The Apple `distribution-macOS` repository is a Darwin source aggregation, not a dock implementation.

## File management and search

Thunar remains the default file manager. The skeleton config supplies common folder bookmarks, and post-install rewrites those bookmarks for the actual target user's home directory. Super + E opens Thunar.

Hyprlauncher provides the fast, keyboard-first app search. Super + Space opens it directly, with Super + S retained as an alternate shortcut. This is an integration of the installed Linux launcher, not a port of Flow Launcher or its Windows plugin ecosystem.

## Password-manager compatibility data

The optional updater in `scripts/update-password-manager-resources.sh` installs Apple's public password-manager compatibility metadata under `/usr/share/aditya/password-manager-resources`. It is data for password-manager integrations, not a credential vault or autofill service. See [password-manager-compatibility.md](password-manager-compatibility.md).

## Appearance profiles

| Profile | Behavior |
|---|---|
| `balanced` | Default crimson/indigo glass appearance with moderate blur and motion. |
| `focus` | Reduced visual effects and no compositor animation. |
| `showcase` | Stronger blur, larger corner radius and more expressive motion. |
| `low-power` | Disables blur, shadows and animations. |

List or inspect profiles with `aditya-desktop-profile list` and `aditya-desktop-profile show`.
Change the active profile with `aditya-desktop-profile set showcase` (or `balanced`, `focus`, `low-power`). The command writes a validated profile name atomically under the user's XDG config directory; it does not edit the compositor configuration.

## Diagnostics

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

GTK CSS does not provide a portable backdrop-filter property. The dock and bar use translucent gradient surfaces; Hyprland supplies compositor blur where supported.

## Default keyboard shortcuts

| Shortcut | Action |
|---|---|
| Super + E | File manager |
| Super + Space / S | Application search |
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

The release pipeline builds the Swift dock, builds the ISO, boots it in QEMU, and requires Waybar's visible status text and clock to be detected in the captured framebuffer before publishing. A screenshot from that successful VM boot is embedded in the GitHub Release description; it is not uploaded as a release asset.
