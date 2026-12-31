#!/usr/bin/env bash
# Aditya Linux profile metadata; staged on top of Archiso upstream releng.
iso_name="adityalinux"
iso_label="ADITYA_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="Aditya Linux Project"
iso_application="Aditya Linux Live and Installer"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="aditya"
bootmodes=("bios.syslinux" "uefi.systemd-boot")
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=("-comp" "xz" "-b" "1M")
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/root/.automated_script.sh"]="0:0:755"
  ["/root/.gnupg"]="0:0:700"
  ["/usr/local/bin/choose-mirror"]="0:0:755"
  ["/usr/local/bin/Installation_guide"]="0:0:755"
  ["/usr/local/bin/livecd-sound"]="0:0:755"
  ["/etc/sudoers.d/99-aditya-live"]="0:0:440"
  ["/usr/local/bin/aditya-installer"]="0:0:755"
  ["/usr/local/bin/aditya-desktop-profile"]="0:0:755"
  ["/usr/local/bin/aditya-dock"]="0:0:755"
)
