# ADITYA LINUX

**UNLEASH THE POWER.**

Aditya Linux is an experimental Arch-based Linux distribution focused on a distinct native desktop experience.

## Current focus: Aditya Desktop

The first milestone is the desktop UI prototype in [`desktop/`](desktop/). It is a native C++ / Qt 6 application with a steel-and-crimson visual identity, launcher, quick-controls panel, dock, live clock, and optional Sanskrit-script UI mode.

> The current desktop is a UI prototype, not yet a complete desktop session or a bootable distribution. Compositor integration, real application launching, installer work, and ISO automation are separate milestones.

## Build the UI prototype

On Arch Linux:

```sh
sudo pacman -S --needed base-devel cmake ninja qt6-base
cmake -S desktop -B build/desktop -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build/desktop
./build/desktop/aditya-desktop
```

Press `Esc` to leave full-screen preview mode.

## Project structure

- `desktop/` — native desktop UI prototype.
- `docs/` — architecture and language boundaries.
- `archiso/` — distribution image profile (planned).

See [the language map](docs/language-map.md) for the intended responsibilities of C, C3, C++, C#, Rust, and Python.
