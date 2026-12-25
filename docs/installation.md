# Installing Aditya Linux

Aditya Linux is an Arch Linux derivative. The ISO is built from the official Archiso **releng** profile and keeps its upstream BIOS and UEFI boot assets. The live desktop includes an **Install Aditya Linux** launcher that opens the guided Archinstall interface.

## Before installing

- Back up important files.
- Test the ISO in a virtual machine first.
- Connect to the internet.
- Identify the target disk by its model and capacity.
- Whole-disk layouts can erase existing data. The launcher does not partition disks itself; Archinstall presents the disk and partition choices and asks you to confirm them.

## Install

1. Boot the Aditya Linux USB or VM.
2. Open **Install Aditya Linux** from the application launcher, or run `aditya-installer` in a terminal.
3. Read the warning and type `INSTALL`.
4. In Archinstall, select the target disk and partition layout deliberately, then set locale, timezone, user account, bootloader and kernel.
5. Review the final summary before confirming installation.
6. Reboot into the installed Arch base.

The installer is a guided Archinstall frontend, not a custom partitioning engine. Disk setup, filesystem creation, bootloader installation and base-system installation are delegated to Archinstall rather than duplicated in an experimental disk-management script.

## Finish the Aditya desktop

The installer milestone lays down a bootable Arch base. To install the Aditya desktop and theme, clone this repository in the installed system and run:

```sh
git clone https://github.com/TechAdityaBRO/AdityaLinux.git
cd AdityaLinux
sudo bash scripts/aditya-post-install.sh
```

The post-install script installs the supported desktop package set, configures Debian APT compatibility through Distrobox, copies the Aditya Hyprland configuration into the invoking user's home directory, and enables NetworkManager and AppArmor. It does not automatically install a third-party AUR helper; see [package management](package-management.md) to review and install `paru` yourself. Reboot after it completes.

## Current limitations

- x86_64 is the first supported target.
- The ISO still needs UEFI and BIOS VM boot tests and a complete install-to-disk test before it can be called stable.
- Archinstall menus and configuration can change as Arch Linux rolls forward.
- APT packages live inside a Debian Distrobox container, not in the Arch host. Distrobox is not a security boundary; GUI integration and individual application compatibility vary.
- AUR packages are unofficial user-submitted build recipes and are not audited by the Aditya Linux project.
- Secure Boot, automatic dual-boot detection, encrypted custom layouts and recovery workflows are not certified by this project.
- Do not use this experimental image on a primary machine without backups.
