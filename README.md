# ADITYA LINUX

**UNLEASH THE POWER.**

Aditya Linux is an experimental x86_64 Arch-based distribution focused on a Hyprland desktop, PGlove browser integration, multi-package workflow compatibility, an optional security-learning toolkit and a guided installation experience.

## What it is

- Arch Linux base with **Pacman** as the native system package manager.
- Optional **AUR** support through the user-installed `paru` helper; AUR build scripts remain community-maintained and must be reviewed.
- **APT compatibility** through a Debian Distrobox container. The host remains Arch; Debian packages are not installed into the host filesystem.
- Hyprland Wayland desktop with Waybar and a translucent nwg-dock.
- Archiso live image built on top of the official Arch Linux releng profile.
- Guided installation launched from the live desktop using Archinstall.
- PGlove installed as a native Arch package with a launcher entry and bundled CEF runtime.
- Optional defensive network diagnostics and system-audit tools.

This is an early development distribution, not a stable release. Test in a virtual machine first and keep backups before installing to physical hardware.

## Package management

### Pacman — native host packages

```sh
sudo pacman -Syu
sudo pacman -S package-name
sudo pacman -Rns package-name
```

### AUR — optional community packages

After the desktop setup, review and install the `paru` helper as your normal user:

```sh
bash scripts/install-paru.sh
paru -S package-name
```

AUR packages are community-submitted build recipes, not official Arch binaries. Read each PKGBUILD and its sources before building; use AUR packages at your own risk.

### APT — Debian container

```sh
apt update
apt search package-name
apt install package-name
apt remove package-name
```

The first `apt` command creates a persistent Debian stable Distrobox container. APT installs packages inside that container only. To open its shell, run `apt shell`. This is compatibility for Debian userland applications and tools, not a way to install .deb packages into the Arch host. Distrobox integrates with the host and is not intended to be a security boundary.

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

This installs the Hyprland desktop packages, Debian APT compatibility, applies Aditya's configuration, builds and installs the verified PGlove Arch package, and registers PGlove in the application launcher. See [PGlove integration and validation](docs/pglove.md) and [package management](docs/package-management.md).

## Optional security toolkit

```sh
sudo bash scripts/install-security-tools.sh
```

See [the security toolkit guide](docs/security-toolkit.md). BlackArch is a separate repository and is not enabled automatically.

## Project structure

- `archiso/` — Aditya Archiso overlay and live-session configuration.
- `desktop/` — installed desktop package profile and native C++ / Qt UI prototype.
- `packaging/pglove/` — reproducible Arch package definition for PGlove.
- `docs/` — architecture, installation, desktop, package management, PGlove and security documentation.
- `security/` — optional package profile.
- `scripts/` — ISO build, installer, package compatibility and post-install scripts.

See [the language map](docs/language-map.md) for the intended responsibilities of C, C3, C++, C#, Rust and Python.
