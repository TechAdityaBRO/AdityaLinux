#!/usr/bin/env bash
set -Eeuo pipefail
if [[ "$EUID" -ne 0 ]]; then
  echo "Run with sudo: sudo $0" >&2
  exit 1
fi
command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; exit 1; }
command -v pacman >/dev/null 2>&1 || { echo "This installer requires pacman." >&2; exit 1; }
tmp_dir="$(mktemp -d)"
trap 'rm -rf -- "$tmp_dir"' EXIT
package="$tmp_dir/aditya-dock.pkg.tar.zst"
url="https://github.com/TechAdityaBRO/AdityaLinux/releases/latest/download/aditya-dock.pkg.tar.zst"
curl --fail --location --retry 3 --proto '=https' --tlsv1.2 "$url" --output "$package"
[[ -s "$package" ]] || { echo "The stable release has no Aditya Dock package." >&2; exit 1; }
pacman -U --needed --noconfirm "$package"
