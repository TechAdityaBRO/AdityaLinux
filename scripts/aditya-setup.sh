#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
POST_INSTALL="$ROOT_DIR/scripts/aditya-post-install.sh"
ASSUME_YES=0

usage() {
  cat <<'HELP'
Aditya Linux first-run setup

Usage:
  bash scripts/aditya-setup.sh [--yes]

Run this from a normal user account after installing Arch Linux and cloning
the Aditya Linux repository. The setup installs the desktop, applies the
Aditya desktop configuration, and installs the PGlove package.

Options:
  --yes       Skip the final confirmation prompt.
  -h, --help  Show this help.
HELP
}

while (($#)); do
  case "$1" in
    --yes) ASSUME_YES=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

if [[ "$EUID" -eq 0 ]]; then
  echo "Start setup as your normal user, not with sudo." >&2
  echo "The wizard will request administrator permission when installation begins." >&2
  exit 1
fi

for required in "$POST_INSTALL" "$ROOT_DIR/desktop/packages.x86_64" \
  "$ROOT_DIR/archiso/airootfs/etc/skel/.bash_profile" \
  "$ROOT_DIR/archiso/airootfs/etc/skel/.config/hypr/hyprland.lua"; do
  if [[ ! -f "$required" ]]; then
    echo "Required project file is missing: $required" >&2
    exit 1
  fi
done

if ! command -v sudo >/dev/null 2>&1; then
  echo "sudo is required. Install it and add your account to the wheel group first." >&2
  exit 1
fi

if ! id -nG "$USER" | tr ' ' '\\n' | grep -qx wheel; then
  echo "Your account is not in the wheel group. Ask an administrator to grant access." >&2
  exit 1
fi

cat <<'WELCOME'
╭──────────────────────────────────────────────╮
│             ADITYA LINUX SETUP               │
╰──────────────────────────────────────────────╯

This guided setup will:
  1. Update the system and install the Aditya desktop packages.
  2. Apply the Aditya Hyprland, Waybar and dock configuration.
  3. Enable NetworkManager and AppArmor.
  4. Set up Debian APT compatibility in Distrobox.
  5. Install the PGlove browser package.

Pacman remains the host package manager. Disk partitions are not changed.
A network connection is required. The package installation may take a while.
WELCOME

if (( ! ASSUME_YES )); then
  read -r -p "Start setup? [y/N] " answer
  case "$answer" in
    y|Y|yes|YES) ;;
    *) echo "Setup cancelled. No system changes were made."; exit 0 ;;
  esac
fi

echo
echo "[1/2] Requesting administrator permission..."
sudo -v

echo
echo "[2/2] Installing and configuring Aditya Linux..."
sudo bash "$POST_INSTALL"

echo
echo "Setup command finished. Reboot to start the Aditya desktop."
