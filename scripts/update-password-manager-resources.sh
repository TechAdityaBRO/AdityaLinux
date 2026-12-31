#!/usr/bin/env bash
set -Eeuo pipefail
if [[ "$EUID" -ne 0 ]]; then
  echo "Run with sudo: sudo $0" >&2
  exit 1
fi
command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { echo "jq is required." >&2; exit 1; }

BASE_URL="https://raw.githubusercontent.com/apple/password-manager-resources/main"
DEST_DIR="/usr/share/aditya/password-manager-resources"
FILES=(
  "quirks/password-rules.json"
  "quirks/shared-credentials.json"
  "quirks/shared-credentials-historical.json"
  "quirks/change-password-URLs.json"
  "quirks/two-factor-authentication-append-password.json"
  "apple-appIDs-to-domains-shared-credentials.json"
  "web-browser-extension-distribution-information.json"
)
tmp_dir="$(mktemp -d)"
trap 'rm -rf -- "$tmp_dir"' EXIT

for relative_path in "${FILES[@]}"; do
  destination="$tmp_dir/$relative_path"
  mkdir -p "$(dirname "$destination")"
  curl --fail --location --retry 3 --proto '=https' --tlsv1.2 "$BASE_URL/$relative_path" --output "$destination"
  jq -e 'type == "object"' "$destination" >/dev/null || {
    echo "Invalid JSON object from upstream: $relative_path" >&2
    exit 1
  }
done

install -d -m 0755 "$DEST_DIR"
for relative_path in "${FILES[@]}"; do
  install -D -m 0644 "$tmp_dir/$relative_path" "$DEST_DIR/$relative_path"
done
printf '%s\n' "Updated Apple Password Manager Resources in $DEST_DIR"
