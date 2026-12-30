# Aditya Linux desktop diagnostics

These native tools make the desktop easier to diagnose without adding a new
compiler or language toolchain to the normal session.

- `aditya-hypr-check` (Zig) verifies that every expected Hyprland Lua module
  exists. In a live session it also invokes `hyprctl configerrors`.
- `aditya-session-report` (Objective-C) checks the Wayland/Hyprland session
  environment and confirms that `hyprctl` is installed.

These binaries are included in the live ISO. Run them as the logged-in desktop user, not with sudo:

```sh
aditya-hypr-check
aditya-session-report
```

Zig and the Objective-C compiler are build-time dependencies. The ISO ships
the compiled tools and the small `libobjc` runtime required by the Objective-C
executable.
