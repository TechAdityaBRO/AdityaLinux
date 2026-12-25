# ADITYA LINUX

**UNLEASH THE POWER.**

Aditya Linux is an experimental x86_64 Linux distribution based on Arch Linux, focused on a distinctive Hyprland desktop and an optional security-learning toolkit.

## Current foundation

The distribution image is built with the official [Archiso](https://github.com/archlinux/archiso) tooling and Arch package repositories. The first profile targets x86_64 with BIOS and UEFI boot paths, the Arch Linux kernel, storage utilities, networking tools and a Hyprland Wayland desktop.

This is an experimental live development image, not a stable installer or finished desktop OS.

## Build the ISO

Build on an x86_64 Arch Linux host:

```sh
sudo pacman -Syu --needed archiso base-devel
./scripts/build-iso.sh
```

The ISO is written to `out/`; temporary files go to `work/`. GitHub Actions also builds an ISO artifact when the Archiso profile changes on `main`, and supports manual runs from the Actions tab.

See [Arch base and image build](docs/arch-base.md) for details and testing notes.

## Desktop

Aditya Linux uses Hyprland, Waybar and nwg-dock-hyprland with a translucent indigo/violet/crimson theme. See [the desktop guide](docs/hyprland-desktop.md) for shortcuts and current limitations.

## Optional security toolkit

Install a curated set of network-diagnostics, packet-analysis and defensive-audit packages:

```sh
sudo ./scripts/install-security-tools.sh
```

See [the security toolkit guide](docs/security-toolkit.md). BlackArch repository support is documented as an opt-in integration; the full third-party package collection is never installed by default.

## Build the desktop UI prototype separately

```sh
sudo pacman -S --needed base-devel cmake ninja qt6-base
cmake -S desktop -B build/desktop -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build/desktop
./build/desktop/aditya-desktop
```

## Project structure

- `archiso/` — Archiso profile and live-image configuration.
- `desktop/` — native C++ / Qt 6 desktop UI prototype.
- `docs/` — architecture, desktop and security-toolkit notes.
- `security/` — optional package profile.
- `scripts/` — ISO and optional toolkit build/install scripts.

See [the language map](docs/language-map.md) for the intended responsibilities of C, C3, C++, C#, Rust and Python.
