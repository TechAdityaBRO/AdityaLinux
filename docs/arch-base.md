# Arch Linux base

Aditya Linux is an Arch Linux derivative. It uses official Arch package repositories, pacman, systemd and Archiso rather than maintaining a fork of the base system.

## First image target

- Architecture: x86_64
- Firmware: legacy BIOS and UEFI
- Kernel: official Arch `linux` package
- Init/system manager: systemd
- Package manager: pacman
- Filesystem utilities: Btrfs, ext4, FAT, exFAT, NTFS and XFS tools
- Live networking: Archiso releng defaults (iwd and systemd-networkd)
- Installed networking: NetworkManager
- Default desktop: Hyprland (Wayland), Lua configuration, Waybar and nwg-dock-hyprland
- Installer: Archinstall launched from the Aditya live desktop

## Image profile

The repository stores Aditya's packages and root-filesystem overlay in `archiso/`. The build stages this overlay on top of Archiso's upstream `releng` profile. Releng supplies the bootloader trees and live-system defaults required for a bootable BIOS/UEFI image; the project should not replace these upstream assets with an incomplete hand-written profile.

## Build on Arch Linux

```sh
sudo pacman -Syu --needed archiso base-devel
bash scripts/build-iso.sh
```

The ISO is written to `out/`; temporary build files are written to `work/`. The script stages the official releng profile before overlaying Aditya customizations.

The GitHub Actions workflow builds inside a privileged Arch Linux container because Archiso needs mount-related capabilities that a normal unprivileged job container does not provide.

## Installation

The live desktop launches Archinstall through `aditya-installer`. This delegates partitioning, filesystem creation, bootloader setup and base-system installation to Archinstall. See [installation.md](installation.md) for the complete workflow and post-install desktop setup.

## Test before distributing

Boot the ISO in a virtual machine first. Verify UEFI and BIOS boot, live-user creation, Hyprland startup, networking, installer launch, disk visibility and a complete installation to a disposable virtual disk. Do not install it on a primary machine until those checks have passed.

## Upstream references

- [Archiso project](https://github.com/archlinux/archiso)
- [Archiso profile documentation](https://github.com/archlinux/archiso/blob/master/docs/README.profile.rst)
- [Archinstall documentation](https://archinstall.readthedocs.io/)
- [Archiso wiki guide](https://wiki.archlinux.org/title/Archiso)
