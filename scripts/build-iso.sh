#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE_DIR="$ROOT_DIR/archiso"
OUT_DIR="${OUT_DIR:-$ROOT_DIR/out}"
WORK_DIR="${WORK_DIR:-$ROOT_DIR/work}"

if [[ "$(uname -m)" != "x86_64" ]]; then
    echo "Aditya Linux currently targets x86_64; found: $(uname -m)" >&2
    exit 1
fi

if ! command -v mkarchiso >/dev/null 2>&1; then
    echo "mkarchiso is missing. Install the archiso package on Arch Linux." >&2
    exit 1
fi

mkdir -p "$OUT_DIR" "$WORK_DIR"
if [[ "$EUID" -eq 0 ]]; then
    mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$PROFILE_DIR"
else
    sudo mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$PROFILE_DIR"
fi
