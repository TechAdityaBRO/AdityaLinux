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

BUILD_LOG="$WORK_DIR/mkarchiso.log"
if [[ "$EUID" -eq 0 ]]; then
  mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$STAGED_PROFILE" 2>&1 | tee "$BUILD_LOG"
else
  sudo mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$STAGED_PROFILE" 2>&1 | tee "$BUILD_LOG"
fi

# mkarchiso can continue after mkinitcpio hook errors and still emit an ISO.
# Treat those messages as a failed build instead of publishing a broken image.
if grep -E '^(==> ERROR:|error:|\[mkarchiso\] ERROR:)' "$BUILD_LOG"; then
  echo "ISO build reported initramfs or package errors; refusing to accept this image." >&2
  exit 1
fi

ISO_FILE="$(find "$OUT_DIR" -maxdepth 1 -type f -name '*.iso' -print -quit)"
[[ -n "$ISO_FILE" && -s "$ISO_FILE" ]] || {
  echo "mkarchiso did not produce a non-empty ISO." >&2
  exit 1
}
echo "ISO build completed and passed log validation: $ISO_FILE"
