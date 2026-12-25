# ADITYA LINUX

**UNLEASH THE POWER.**

Aditya Linux is an experimental x86_64 Arch-based distribution focused on a Hyprland desktop, PGlove browser integration, an optional security-learning toolkit and a guided installation experience.

## What it is

- Arch Linux base, pacman and systemd.
- Hyprland Wayland desktop with Waybar and a translucent nwg-dock.
- Archiso live image built on top of the official Arch Linux releng profile.
- Guided installation launched from the live desktop using Archinstall.
- PGlove installed as a native Arch package with a launcher entry and bundled CEF runtime.
- Optional defensive network diagnostics and system-audit tools.

This is an early development distribution, not a stable release. Test in a virtual machine first and keep backups before installing to physical hardware.

## Build the ISO

On an x86_64 Arch Linux host:

```sh
sudo pacman -Syu --needed archiso base-devel
git clone https://github.com/TechAdityaBRO/AdityaLinux.git
cd AdityaLinux
bash scripts/build-iso.sh
```

The ISO is written to `out/`; temporary files are written to `work/`. The build script stages custom files over Archiso's official `releng` profile so upstream BIOS and UEFI boot assets are retained. The BIOS profile requires the `syslinux` package.

GitHub Actions builds the ISO in a privileged Arch Linux container and uploads it as a workflow artifact when successful.

## Install

Boot the ISO and open **Install Aditya Linux** from the application launcher. It opens the guided Archinstall interface. Read [the installation guide](docs/installation.md) carefully; selecting a disk layout can erase data on that disk.

After installing the Arch base and rebooting, clone this repository and run:

```sh
sudo bash scripts/aditya-post-install.sh
```

This installs the Hyprland desktop packages and applies Aditya's configuration to your user account. Then install PGlove:

```sh
sudo bash scripts/install-pglove.sh
```

PGlove is installed as a pacman-managed application and appears in the application launcher. See [PGlove integration and validation](docs/pglove.md).

## Optional security toolkit

```sh
sudo bash scripts/install-security-tools.sh
```

See [the security toolkit guide](docs/security-toolkit.md). BlackArch is a separate repository and is not enabled automatically. Kali's Debian package repositories are not used on this Arch-based system.

## Project structure

- `archiso/` — Aditya Archiso overlay and live-session configuration.
- `desktop/` — installed desktop package profile and native C++ / Qt UI prototype.
- `packaging/pglove/` — reproducible Arch package definition for PGlove.
- `docs/` — architecture, installation, desktop, PGlove and security documentation.
- `security/` — optional package profile.
- `scripts/` — ISO build, installer and post-install scripts.

See [the language map](docs/language-map.md) for the intended responsibilities of C, C3, C++, C#, Rust and Python.
