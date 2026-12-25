#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGE_FILE="$ROOT_DIR/security/arch-packages.txt"

if [[ "$EUID" -ne 0 ]]; then
  echo "Run this installer with sudo: sudo $0" >&2
  exit 1
fi

if [[ ! -f "$PACKAGE_FILE" ]]; then
  echo "Missing package profile: $PACKAGE_FILE" >&2
  exit 1
fi

mapfile -t packages < <(sed -e 's/#.*//' -e '/^[[:space:]]*$/d' "$PACKAGE_FILE")
if (( ${#packages[@]} == 0 )); then
  echo "The security package profile is empty." >&2
  exit 1
fi

pacman -Syu --needed "${packages[@]}"

echo "Security toolkit installed. Use scanning and testing tools only on systems you own or have explicit permission to assess."
