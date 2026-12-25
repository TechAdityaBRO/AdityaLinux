# ADITYA LINUX

**UNLEASH THE POWER.**

Aditya Linux is an experimental x86_64 Linux distribution based on Arch Linux, focused on a distinct native desktop experience.

## Current foundation: Arch Linux

The distribution image is built with the official [Archiso](https://github.com/archlinux/archiso) tooling and Arch package repositories. The first profile targets x86_64 and includes BIOS and UEFI boot paths, the Arch Linux kernel, pacman, systemd, storage utilities, networking tools, and the Aditya Desktop preview runtime.

This is an experimental live development image, not a stable installer or finished desktop OS.

## Build the ISO

Build on an x86_64 Arch Linux host:

```sh
sudo pacman -Syu --needed archiso base-devel cmake ninja qt6-base
./scripts/build-iso.sh
```

The ISO is written to `out/`; temporary files go to `work/`.

GitHub Actions also builds an ISO artifact when the Archiso profile changes on `main`, and supports manual runs from the Actions tab.

See [Arch base and image build](docs/arch-base.md) for details and testing notes.

## Build the desktop UI separately

```sh
sudo pacman -S --needed base-devel cmake ninja qt6-base
cmake -S desktop -B build/desktop -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build/desktop
./build/desktop/aditya-desktop
```

Press `Esc` to leave full-screen preview mode.

## Project structure

- `archiso/` — Archiso profile and live-image configuration.
- `desktop/` — native C++ / Qt 6 desktop UI prototype.
- `docs/` — architecture, language boundaries, and build notes.
- `scripts/` — local developer build scripts.

See [the language map](docs/language-map.md) for the intended responsibilities of C, C3, C++, C#, Rust, and Python.
