#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$SCRIPT_DIR/aditya-apt"
TARGET="/usr/local/bin/aditya-apt"
APT_LINK="/usr/local/bin/apt"

if [[ "$EUID" -ne 0 ]]; then
  echo "Run with sudo: sudo $0" >&2
  exit 1
fi

command -v distrobox >/dev/null || { echo "Distrobox is not installed." >&2; exit 1; }
command -v podman >/dev/null || { echo "Podman is not installed." >&2; exit 1; }

if [[ -e "$APT_LINK" && ! -L "$APT_LINK" ]]; then
  echo "$APT_LINK already exists and is not a symlink; refusing to overwrite it." >&2
  exit 1
fi
if [[ -L "$APT_LINK" && "$(readlink "$APT_LINK")" != "$TARGET" ]]; then
  echo "$APT_LINK is already managed by another program; refusing to replace it." >&2
  exit 1
fi

install -D -m 0755 "$SOURCE" "$TARGET"
ln -sfn "$TARGET" "$APT_LINK"
echo "Installed apt compatibility command. It launches Debian stable in Distrobox on first use."
