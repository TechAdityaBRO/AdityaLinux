# Aditya Linux language map

The project uses multiple languages only where they have a clear boundary. The desktop UI is being built first; the other components are introduced as their interfaces become concrete.

| Language | Intended responsibility | Status |
|---|---|---|
| C++ | Native Aditya Desktop shell and reusable UI components | UI prototype started |
| C | Low-level Linux / Wayland integration and compositor-facing interfaces | Planned |
| C3 | Small systems components where its C interoperability is useful | Planned; evaluate before adoption |
| Rust | Background services and security-sensitive system utilities | Planned |
| C# | Optional graphical administration and configuration tools | Planned |
| Python | Build helpers, asset checks, localization validation, and developer tooling | Planned |

## Sanskrit UI reference

The project at [tusharsadhwani/sanskrit](https://github.com/tusharsadhwani/sanskrit) is a Python package that enables Sanskrit-style Python syntax. It is not a widget toolkit or a desktop framework. Aditya Desktop uses a small set of Sanskrit-script labels as optional UI localization; the upstream package is not copied, vendored, or required at runtime.

The first prototype includes an English / Sanskrit text toggle. The translations are a design preview and should be reviewed by fluent Sanskrit speakers before being treated as final localization.

## Dependency rule

Do not add a language runtime or framework to the base installation just to satisfy a language checklist. Each module must justify its runtime cost and communicate through a documented interface.
