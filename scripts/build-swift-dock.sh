#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGE_DIR="$ROOT_DIR/dock-swift"
OUTPUT="${ADITYA_DOCK_OUTPUT:-$ROOT_DIR/out/aditya-dock}"

command -v swift >/dev/null 2>&1 || { echo "Swift 6.1 or newer is required." >&2; exit 1; }
command -v pkg-config >/dev/null 2>&1 || { echo "pkg-config is required." >&2; exit 1; }
pkg-config --exists gtk4-layer-shell-0 || { echo "GTK4 Layer Shell development files are missing." >&2; exit 1; }

swift build --package-path "$PACKAGE_DIR" --configuration release -Xswiftc -static-stdlib
BINARY="$PACKAGE_DIR/.build/release/aditya-dock"
[[ -x "$BINARY" ]] || { echo "SwiftPM did not produce the dock executable." >&2; exit 1; }

if ldd "$BINARY" 2>/dev/null | grep -q 'libswift'; then
  echo "Aditya Dock still depends on shared Swift runtime libraries." >&2
  ldd "$BINARY" >&2
  exit 1
fi

install -Dm755 "$BINARY" "$OUTPUT"
echo "Built Aditya Dock: $OUTPUT"
