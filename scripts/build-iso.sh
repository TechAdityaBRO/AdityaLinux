#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_PROFILE="$ROOT_DIR/archiso"
OUT_DIR="${OUT_DIR:-$ROOT_DIR/out}"
WORK_DIR="${WORK_DIR:-$ROOT_DIR/work}"
RELENG_PROFILE="${ARCHISO_RELENG_PROFILE:-/usr/share/archiso/configs/releng}"

[[ "$(uname -m)" == "x86_64" ]] || { echo "Aditya Linux currently targets x86_64." >&2; exit 1; }
command -v mkarchiso >/dev/null 2>&1 || { echo "Install archiso first." >&2; exit 1; }
[[ -d "$RELENG_PROFILE" ]] || { echo "Archiso releng profile not found: $RELENG_PROFILE" >&2; exit 1; }
mkdir -p "$OUT_DIR" "$WORK_DIR"
STAGED_PROFILE="$(mktemp -d "${TMPDIR:-/tmp}/aditya-archiso.XXXXXX")"
trap 'rm -rf -- "$STAGED_PROFILE"' EXIT

# Upstream releng supplies the complete BIOS/UEFI boot trees and live defaults.
cp -a "$RELENG_PROFILE/." "$STAGED_PROFILE/"
cp -a "$SOURCE_PROFILE/." "$STAGED_PROFILE/"

if [[ "$EUID" -eq 0 ]]; then
  mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$STAGED_PROFILE"
else
  sudo mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$STAGED_PROFILE"
fi
echo "ISO build completed: $OUT_DIR"
