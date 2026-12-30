# Aditya Linux language map

Aditya Linux uses the right language for each layer rather than forcing every component into one stack.

| Language | Responsibility | Status |
|---|---|---|
| C++ | Qt desktop shell and native integrations | Prototype retained |
| C | Low-level Linux / Wayland integration | Planned |
| C3 | Small systems components where C interoperability is useful | Evaluating |
| Rust | Future shell services and security-sensitive utilities | Planned |
| C# | Optional administration tools | Planned |
| Python | Build helpers, asset checks and localization tooling | Active |
| Lua | Modular Hyprland session configuration | Active |
| Zig | Native Hyprland configuration and session diagnostics | Active |
| Objective-C | Small native session-report utility using GCC Objective-C runtime | Active |

Hyprland is a C++ Wayland compositor with a Lua configuration interface. Aditya Linux keeps compositor configuration in modular Lua files and uses Zig for a lightweight configuration checker. Objective-C is used for a separate session diagnostic utility; it is not part of the compositor or critical boot path.

## Dependency rule

Do not add a language runtime just to satisfy a checklist. Each module must justify its runtime cost and communicate through a documented interface. Zig and the Objective-C compiler are build-time tools; the ISO ships only the compiled diagnostics and the small `libobjc` runtime required by the Objective-C executable.

## Sanskrit UI reference

The project at [tusharsadhwani/sanskrit](https://github.com/tusharsadhwani/sanskrit) is a Python package, not a GUI toolkit. The earlier Qt prototype retains a small localization preview; the default Hyprland session is currently English-first.
