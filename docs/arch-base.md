# Arch Linux base

Aditya Linux is an Arch Linux derivative. We use the official **Archiso** tooling and package repositories rather than maintaining a fork of the Arch package manager or base system.

## First image target

- Architecture: x86_64
- Firmware: legacy BIOS and UEFI
- Kernel: official Arch `linux` package
- Init/system manager: systemd from the Arch base system
- Package manager: pacman
- Filesystem utilities: Btrfs, ext4, FAT, exFAT, NTFS and XFS tools
- Networking: NetworkManager and iwd
- Default desktop: Hyprland (Wayland), Lua configuration, Waybar and nwg-dock-hyprland

The ISO is a live development environment. It is not yet an installer with an Aditya-branded guided installation flow. The default desktop configuration is under `archiso/airootfs/etc/skel/.config/`; see [the Hyprland desktop guide](hyprland-desktop.md).

## Build on Arch Linux

Install the build dependencies:

```sh
sudo pacman -Syu --needed archiso base-devel cmake ninja qt6-base
```

Build the image:

```sh
./scripts/build-iso.sh
```

The resulting ISO is written to `out/`. Temporary build files are written to `work/`.

The script must run on an x86_64 Arch Linux host with root privileges available through sudo. Building an Arch ISO inside a normal Ubuntu environment is not supported by this script.

## Test before distributing

Boot the ISO in a virtual machine first. Verify both UEFI and BIOS boot paths, networking, storage visibility, keyboard layout, and the live environment. Do not install it on a primary machine until those checks have passed.

## Upstream references

- [Archiso project](https://github.com/archlinux/archiso)
- [Archiso wiki guide](https://wiki.archlinux.org/title/Archiso)
- [Arch Linux package repositories](https://archlinux.org/packages/)
