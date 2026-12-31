#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_PROFILE="$ROOT_DIR/archiso"
OUT_DIR="${OUT_DIR:-$ROOT_DIR/out}"
WORK_DIR="${WORK_DIR:-$ROOT_DIR/work}"
RELENG_PROFILE="${ARCHISO_RELENG_PROFILE:-/usr/share/archiso/configs/releng}"

[[ "$(uname -m)" == "x86_64" ]] || { echo "Aditya Linux currently targets x86_64." >&2; exit 1; }
command -v mkarchiso >/dev/null 2>&1 || { echo "Install archiso first." >&2; exit 1; }
command -v zig >/dev/null 2>&1 || { echo "Install zig to build the desktop diagnostics." >&2; exit 1; }
command -v gcc >/dev/null 2>&1 || { echo "Install gcc and gcc-objc to build the Objective-C diagnostics." >&2; exit 1; }
command -v luac >/dev/null 2>&1 || { echo "Install Lua to validate the Hyprland configuration." >&2; exit 1; }\n[[ -x "$SOURCE_PROFILE/airootfs/usr/local/bin/aditya-dock" ]] || { echo "Build and stage the Swift dock first: bash scripts/build-swift-dock.sh, then copy it to archiso/airootfs/usr/local/bin/aditya-dock." >&2; exit 1; }
[[ -d "$RELENG_PROFILE" ]] || { echo "Archiso releng profile not found: $RELENG_PROFILE" >&2; exit 1; }
mkdir -p "$OUT_DIR" "$WORK_DIR"
STAGED_PROFILE="$(mktemp -d "${TMPDIR:-/tmp}/aditya-archiso.XXXXXX")"
trap 'rm -rf -- "$STAGED_PROFILE"' EXIT

# Upstream releng supplies the complete BIOS/UEFI boot trees and live defaults.
cp -a "$RELENG_PROFILE/." "$STAGED_PROFILE/"
cp -a "$SOURCE_PROFILE/." "$STAGED_PROFILE/"

# Parse every module before staging it. This catches Lua syntax errors even
# when CI has no graphical session in which to start Hyprland.
for config in "$SOURCE_PROFILE"/airootfs/etc/skel/.config/hypr/*.lua; do
  luac -p "$config"
done

# Compilers remain in the build container; only executables and libobjc ship.
zig build-exe "$ROOT_DIR/desktop-tools/aditya-hypr-check.zig" \
  -lc -O ReleaseFast -femit-bin="$WORK_DIR/aditya-hypr-check"
gcc -x objective-c -O2 -Wall -Wextra \
  "$ROOT_DIR/desktop-tools/aditya-session-report.m" \
  -o "$WORK_DIR/aditya-session-report" -lobjc

install -Dm755 "$WORK_DIR/aditya-hypr-check" \
  "$STAGED_PROFILE/airootfs/usr/local/bin/aditya-hypr-check"
install -Dm755 "$WORK_DIR/aditya-session-report" \
  "$STAGED_PROFILE/airootfs/usr/local/bin/aditya-session-report"

# Validate the staged configuration tree before a full ISO build.
HOME="$ROOT_DIR/archiso/airootfs/etc/skel" "$WORK_DIR/aditya-hypr-check"

BUILD_LOG="$WORK_DIR/mkarchiso.log"
if [[ "$EUID" -eq 0 ]]; then
  mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$STAGED_PROFILE" 2>&1 | tee "$BUILD_LOG"
else
  sudo mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$STAGED_PROFILE" 2>&1 | tee "$BUILD_LOG"
fi

# mkarchiso can continue after mkinitcpio hook errors and still emit an ISO.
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
