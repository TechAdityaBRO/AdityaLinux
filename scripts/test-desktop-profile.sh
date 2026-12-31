#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE_COMMAND="$ROOT_DIR/archiso/airootfs/usr/local/bin/aditya-desktop-profile"
TEMP_DIR="$(mktemp -d)"
trap 'rm -rf -- "$TEMP_DIR"' EXIT

export HOME="$TEMP_DIR/home"
export XDG_CONFIG_HOME="$TEMP_DIR/custom-config"
mkdir -p "$HOME"

[[ "$(bash "$PROFILE_COMMAND" show)" == "Current desktop profile: balanced" ]]
[[ "$(bash "$PROFILE_COMMAND" list)" == $'balanced\nfocus\nshowcase\nlow-power' ]]

bash "$PROFILE_COMMAND" set showcase >/dev/null
[[ "$(cat "$XDG_CONFIG_HOME/aditya-desktop/profile")" == "showcase" ]]
[[ "$(bash "$PROFILE_COMMAND" show)" == "Current desktop profile: showcase" ]]
[[ "$(stat -c '%a' "$XDG_CONFIG_HOME/aditya-desktop/profile")" == "600" ]]

if bash "$PROFILE_COMMAND" set invalid >/dev/null 2>&1; then
  echo "Invalid profile was unexpectedly accepted." >&2
  exit 1
fi
if bash "$PROFILE_COMMAND" set focus unexpected >/dev/null 2>&1; then
  echo "Unexpected extra argument was accepted." >&2
  exit 1
fi
[[ "$(cat "$XDG_CONFIG_HOME/aditya-desktop/profile")" == "showcase" ]]

echo "Desktop profile command tests passed."
