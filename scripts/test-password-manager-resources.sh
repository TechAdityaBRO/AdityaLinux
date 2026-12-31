#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/update-password-manager-resources.sh"
bash -n "$SCRIPT"
grep -q 'https://raw.githubusercontent.com/apple/password-manager-resources/main' "$SCRIPT"
grep -q 'jq -e' "$SCRIPT"
if grep -q 'pacman' "$SCRIPT"; then
  echo "Password resource updater must not modify the package database." >&2
  exit 1
fi
echo "Password resource updater static checks passed."
