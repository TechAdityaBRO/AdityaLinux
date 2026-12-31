#!/usr/bin/env bash
set -Eeuo pipefail
if [[ "$EUID" -ne 0 ]]; then
  echo "Run with sudo: sudo $0" >&2
  exit 1
fi
command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { echo "jq is required." >&2; exit 1; }

BASE_URL="https://raw.githubusercontent.com/apple/password-manager-resources/main"
PARENT_DIR="/usr/share/aditya"
DEST_DIR="$PARENT_DIR/password-manager-resources"
FILES=(
  "quirks/password-rules.json"
  "quirks/shared-credentials.json"
  "quirks/shared-credentials-historical.json"
  "quirks/change-password-URLs.json"
  "quirks/websites-that-append-2fa-to-password.json"
  "quirks/apple-appIDs-to-domains-shared-credentials.json"
  "quirks/web-browser-extension-distribution-information.json"
  "quirks/websites-that-ask-for-credentials-for-other-services-when-embedded-as-third-party.json"
)

install -d -m 0755 "$PARENT_DIR"
tmp_dir="$(mktemp -d "$PARENT_DIR/.password-resources.XXXXXX")"
backup="$PARENT_DIR/.password-resources-backup.$$"
cleanup() {
  rm -rf -- "$tmp_dir"
  if [[ -d "$backup" && ! -d "$DEST_DIR" ]]; then
    mv -- "$backup" "$DEST_DIR"
  fi
}
trap cleanup EXIT

for relative_path in "${FILES[@]}"; do
  destination="$tmp_dir/$relative_path"
  mkdir -p "$(dirname "$destination")"
  curl --fail --location --retry 3 --proto '=https' --tlsv1.2 \
    "$BASE_URL/$relative_path" --output "$destination"
  jq -e 'type == "object"' "$destination" >/dev/null || {
    echo "Invalid JSON object from upstream: $relative_path" >&2
    exit 1
  }
done

if [[ -d "$DEST_DIR" ]]; then
  mv -- "$DEST_DIR" "$backup"
fi
if ! mv -- "$tmp_dir" "$DEST_DIR"; then
  echo "Could not install the new password-manager dataset." >&2
  exit 1
fi
rm -rf -- "$backup"
trap - EXIT
echo "Updated Apple Password Manager Resources in $DEST_DIR"
