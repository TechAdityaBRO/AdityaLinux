# Aditya Desktop — legacy Qt UI prototype

This native C++ / Qt 6 Widgets application remains a standalone design prototype. The default ISO desktop is now Hyprland; see `docs/hyprland-desktop.md`.

## Implemented

- Full-screen desktop canvas with a dark steel and crimson visual system.
- Status rail with live local clock and date.
- Expandable application launcher with live app-name filtering, clearable search, and larger app tiles.
- Quick-controls panel and bottom dock.
- English / Sanskrit-script text toggle for selected UI labels.
- Original orbital wallpaper motif with layered crimson/violet ambient lighting and a quiet blueprint grid.

## Status

This is a native UI prototype, not yet a Wayland compositor or complete desktop session. App tiles currently show prototype notices; they do not launch real applications or control system services.

The Archiso build workflow compiles this application and places the executable in the live image at `/usr/local/bin/aditya-desktop`. The live image includes Cage and Qt's Wayland platform support for manual preview sessions. Automatic graphical login and desktop-session startup are not implemented yet.

## Build on Arch Linux

```sh
sudo pacman -S --needed base-devel cmake ninja qt6-base
cmake -S desktop -B build/desktop -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build/desktop
./build/desktop/aditya-desktop
```

## Next UI milestones

1. Replace prototype notices with real application launching and desktop services.
2. Split launcher, dock, and quick settings into reusable components.
3. Add keyboard navigation, accessibility, and configurable themes.
4. Add a real app catalog and launch installed applications from the launcher.
4. Build the Aditya compositor and connect the shell to it.
