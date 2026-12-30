# ADITYA LINUX

**UNLEASH THE POWER.**

Project website: [adityalinux.isroot.in](https://adityalinux.isroot.in/)

![Aditya Linux liquid-glass visual identity](docs/liquid-glass-artwork.svg)

> Desktop concept artwork below is an illustration of the intended interface, not a screenshot of a running system.

![Aditya Linux desktop concept — illustrative, not a live screenshot](docs/desktop-concept.svg)

Aditya Linux is an experimental x86_64 Arch-based distribution focused on a Hyprland desktop, PGlove browser integration, developer tooling, cross-ecosystem package workflows and a guided installation experience.

## What it is

- Arch Linux base with **Pacman** as the native system package manager.
- Optional **AUR** support through the user-installed `paru` helper; AUR build scripts remain community-maintained and must be reviewed.
- **APT compatibility** through a Debian Distrobox container. Debian packages stay inside the container, not the Arch host.
- Python with pip and pipx, plus Node.js with npm and pnpm.
- Optional Linux **Homebrew** installation for users who need its formula ecosystem.
- Hyprland Wayland desktop with Waybar and a translucent nwg-dock.
- Archiso live image built on top of the official Arch Linux releng profile.
- Guided installation launched from the live desktop using Archinstall.
- PGlove installed as a native Arch package with a launcher entry and bundled CEF runtime.
- Optional defensive network diagnostics and system-audit tools.

Chocolatey is Windows-only and is not installed on Aditya Linux. See [package management](docs/package-management.md) for the role and safe use of each tool.

This is an experimental distribution, not a stable release. The [v0.1.1 ISO](https://github.com/TechAdityaBRO/AdityaLinux/releases/tag/v0.1.1) is a prerelease for virtual-machine testing; boot and hardware compatibility are not yet broadly verified. Test in a disposable VM first and keep backups before installing to physical hardware.

## Package management and developer tools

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

AUR packages are community-submitted build recipes, not official Arch binaries. Read each PKGBUILD and its sources before building.

### APT — Debian container

```sh
apt update
apt search package-name
apt install package-name
apt shell
```

APT runs inside a persistent Debian stable Distrobox container. It does not install .deb packages into the Arch host.

### Python — pip and pipx

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install package-name
pipx install application-name
```

Use virtual environments for project dependencies and pipx for standalone CLI apps. Do not use `sudo pip` or modify the system Python.

### JavaScript — npm and pnpm

```sh
npm install
npm run dev

pnpm install
pnpm run dev
```

Use one package manager and its matching lockfile per project.

### Homebrew — optional Linuxbrew

```sh
bash scripts/install-homebrew.sh
brew doctor
brew install package-name
```

Homebrew is optional and user-managed; Pacman remains responsible for system packages. Do not run Homebrew with sudo or use it to replace core OS libraries.

See [the complete package management guide](docs/package-management.md).

## Build and release the ISO

On an x86_64 Arch Linux host:

```sh
sudo pacman -Syu --needed archiso base-devel
git clone https://github.com/TechAdityaBRO/AdityaLinux.git
cd AdityaLinux
bash scripts/build-iso.sh
```

The local ISO is written to `out/`; temporary files are written to `work/`. The build script stages custom files over Archiso's official `releng` profile so upstream BIOS and UEFI boot assets are retained.

The **Build and publish Aditya Linux ISO** workflow builds the ISO in a privileged Arch Linux container. On successful pushes to `main`, it generates a version tag (`v0.1.RUN_NUMBER`), creates a GitHub Release, and uploads the actual `.iso` plus `SHA256SUMS.txt`. Releases are marked prerelease until a stable release process is validated. A manual workflow run can specify a semantic version.

A workflow artifact is retained briefly for CI handoff; the GitHub Release is the long-term public download location. A release is only created if the ISO build and checksum staging succeed.

## Install

Boot the ISO and open **Install Aditya Linux** from the application launcher. It opens the guided Archinstall interface. Read [the installation guide](docs/installation.md) carefully; selecting a disk layout can erase data on that disk.

After installing the Arch base and rebooting, clone this repository and run the guided setup as your normal user:

```sh
bash scripts/aditya-setup.sh
```

The setup checks the required project files and permissions, explains the changes, and asks for confirmation before requesting administrator access. It then installs the desktop packages in one Pacman transaction, applies Aditya's Hyprland, Waybar and dock configuration, enables NetworkManager and AppArmor, configures Debian APT compatibility through Distrobox, and installs PGlove. No disk partitioning is performed by this post-install setup.

For unattended runs, use `bash scripts/aditya-setup.sh --yes`.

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
