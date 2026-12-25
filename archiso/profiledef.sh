#!/usr/bin/env bash
# Archiso profile definition for Aditya Linux.
# Keep the image x86_64-only for the first hardware target.

iso_name="adityalinux"
iso_label="ADITYA_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="Aditya Linux Project"
iso_application="Aditya Linux Live Image"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="aditya"

bootmodes=('bios.syslinux'
           'uefi.systemd-boot')

pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-b' '1M')

file_permissions=()
