#!/usr/bin/env bash
set -Eeuo pipefail

if [[ "$EUID" -eq 0 ]]; then
  echo "Do not run this script as root. Run it as your normal desktop user." >&2
  exit 1
fi
command -v git >/dev/null || { echo "Install git first: sudo pacman -S --needed git" >&2; exit 1; }
command -v makepkg >/dev/null || { echo "Install base-devel first: sudo pacman -S --needed base-devel" >&2; exit 1; }

BUILD_ROOT="${XDG_CACHE_HOME:-$HOME/.cache}/aditya-linux/aur"
BUILD_DIR="$BUILD_ROOT/paru"
install -d -m 0755 "$BUILD_ROOT"

if [[ -e "$BUILD_DIR" ]]; then
  echo "Build directory already exists: $BUILD_DIR" >&2
  echo "Review or remove it manually before retrying; this script will not overwrite it." >&2
  exit 1
fi

git clone https://aur.archlinux.org/paru.git "$BUILD_DIR"
cd "$BUILD_DIR"

echo
echo "Review the AUR PKGBUILD and source files before continuing:"
printf '  %s/PKGBUILD\n' "$BUILD_DIR"
read -r -p "Build and install paru from this community recipe? [y/N] " answer
case "$answer" in
  y|Y|yes|YES) ;;
  *) echo "Cancelled. The checked-out files remain at $BUILD_DIR for review."; exit 0 ;;
esac

makepkg -si --cleanbuild
echo "paru installation finished. Use 'paru -S package-name' for AUR packages."
