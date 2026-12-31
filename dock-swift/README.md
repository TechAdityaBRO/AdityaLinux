# Aditya Dock

Aditya Dock is an original Swift application for the Aditya Linux Hyprland session.

- Swift owns the dock's application model and launch behavior.
- GTK4 provides the native Linux widgets and accessibility behavior.
- GTK4 Layer Shell anchors the dock to the bottom edge on Wayland compositors that implement the layer-shell protocol.
- The crimson/indigo translucent appearance is original to Aditya Linux.
- If the binary is unavailable, the session startup script falls back to nwg-dock-hyprland.

## Build

On Ubuntu 24.04 or Arch Linux, install Swift 6.1+, GTK4 development headers, GTK4 Layer Shell, pkg-config, and a C toolchain, then run:

```sh
bash scripts/build-swift-dock.sh
```

The build statically links the Swift standard library and verifies that no shared Swift runtime is required. GTK4 and GTK4 Layer Shell remain system dependencies.

## Launch targets

- Files: Thunar
- Terminal: Kitty
- PGlove: PGlove browser
- Search: Hyprlauncher
- Settings: nwg-look

The app launches only fixed, local desktop commands. It does not accept shell commands from labels, search input, or external websites.
