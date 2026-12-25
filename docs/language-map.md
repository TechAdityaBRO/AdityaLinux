# Aditya Linux language map

Aditya Linux uses the right language for each layer rather than forcing every component into one stack.

| Language | Responsibility | Status |
|---|---|---|
| C++ | Earlier Qt desktop prototype and native integrations | Prototype retained |
| C | Low-level Linux / Wayland integration | Planned |
| C3 | Small systems components where C interoperability is useful | Evaluating |
| Rust | Aditya shell services, widgets and security-sensitive utilities | Planned |
| C# | Optional administration tools | Planned |
| Python | Build helpers, asset checks and localization tooling | Planned |
| Lua | Hyprland's current desktop configuration | Default session configuration |

Hyprland is a C++ Wayland compositor with a Lua configuration interface. Rust components will be separate applications/services integrated into the session; the compositor itself is not written in Rust.

## Dependency rule

Do not add a language runtime just to satisfy a checklist. Each module must justify its runtime cost and communicate through a documented interface.

## Sanskrit UI reference

The project at [tusharsadhwani/sanskrit](https://github.com/tusharsadhwani/sanskrit) is a Python package, not a GUI toolkit. The earlier Qt prototype retains a small localization preview; the default Hyprland session is currently English-first.
