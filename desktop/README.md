# Aditya Desktop — UI Prototype

The first deliverable is a native Linux desktop UI prototype written in C++ with Qt 6 Widgets.

## What is implemented

- Full-screen desktop canvas with a dark steel and crimson visual system.
- Status rail with live local clock and date.
- Expandable application launcher with search field and app tiles.
- Quick-controls panel.
- Bottom dock and prototype action notices.
- English / Sanskrit display toggle for selected UI text.

This is a desktop application, not a web page. It is currently a UI prototype: it does not yet replace the Wayland compositor, launch real system applications, manage networking, or provide a complete desktop session.

## Build on Arch Linux

Install the development tools and Qt Widgets:

```sh
sudo pacman -S --needed base-devel cmake ninja qt6-base
cmake -S desktop -B build/desktop -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build/desktop
./build/desktop/aditya-desktop
```

Press `Esc` or use your desktop's window controls to leave the preview if running it in a window manager. The prototype starts full-screen.

## Design direction

- Graphite / near-black surfaces.
- Brushed-steel borders and restrained crimson accents.
- High-contrast typography and generous spacing.
- Functional panels before decorative effects.
- Sanskrit is an optional UI vocabulary layer, not a mandatory system language.

## Next UI milestones

1. Replace prototype notices with real application launching and desktop services.
2. Split the launcher, dock, and quick settings into reusable components.
3. Add keyboard navigation, accessibility, and configurable themes.
4. Connect the shell to the Aditya compositor when that foundation is ready.
