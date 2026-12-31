#!/usr/bin/env bash
set -Eeuo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PKGBUILD_SOURCE="${REPO_ROOT}/packaging/pglove/PKGBUILD"
THIRD_PARTY_NOTICES="${REPO_ROOT}/packaging/pglove/THIRD-PARTY-NOTICES.txt"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run with sudo: sudo bash scripts/install-pglove.sh" >&2
  exit 1
fi
TARGET_USER="${SUDO_USER:-}"
if [[ -z "${TARGET_USER}" || "${TARGET_USER}" == root ]] || ! id "${TARGET_USER}" >/dev/null 2>&1; then
  echo "Run this script with sudo from the normal desktop user account." >&2
  exit 1
fi
command -v makepkg >/dev/null || { echo "makepkg is missing; install base-devel first." >&2; exit 1; }
command -v pacman >/dev/null || { echo "This installer requires an Arch Linux system." >&2; exit 1; }

runtime_deps=(alsa-lib at-spi2-core at-spi2-atk cairo dbus expat fontconfig freetype2 gcc-libs glib2 gtk3 libcups libdrm libevent libffi libpulse libva libvpx libwebp libx11 libxcb libxcomposite libxdamage libxext libxfixes libxkbcommon libxrandr libxrender libxshmfence libxss libxtst mesa nspr nss opus pango re2 snappy systemd-libs wayland)
pacman -S --needed --noconfirm "${runtime_deps[@]}" desktop-file-utils curl licenses

BUILD_DIR="$(mktemp -d /var/tmp/pglove-package.XXXXXX)"
cleanup() { rm -rf -- "${BUILD_DIR}"; }
trap cleanup EXIT
install -d -o "${TARGET_USER}" -g "${TARGET_USER}" "${BUILD_DIR}"
install -m 0644 "${PKGBUILD_SOURCE}" "${BUILD_DIR}/PKGBUILD"
install -m 0644 "${THIRD_PARTY_NOTICES}" "${BUILD_DIR}/THIRD-PARTY-NOTICES.txt"
chown "${TARGET_USER}:${TARGET_USER}" "${BUILD_DIR}/PKGBUILD" "${BUILD_DIR}/THIRD-PARTY-NOTICES.txt"

echo "Building the pinned stable PGlove 2.0.0 Arch package as ${TARGET_USER}..."
runuser -u "${TARGET_USER}" -- bash -c 'cd "$1" && makepkg --nodeps --noconfirm --cleanbuild' _ "${BUILD_DIR}"

mapfile -t packages < <(find "${BUILD_DIR}" -maxdepth 1 -type f -name 'pglove-browser-*.pkg.tar.*' ! -name '*.sig' -print)
if [[ "${#packages[@]}" -ne 1 ]]; then
  echo "Expected exactly one PGlove package, found ${#packages[@]}." >&2
  exit 1
fi

pacman -U --noconfirm "${packages[0]}"
desktop-file-validate /usr/share/applications/pglove.desktop
test -x /opt/pglove/PGlove
test -x /usr/bin/pglove
test -u /opt/pglove/chrome-sandbox
test "$(stat -c '%U:%G' /opt/pglove/chrome-sandbox)" = "root:root"
update-desktop-database /usr/share/applications

echo "PGlove is installed. Open it from the application launcher or run: pglove"
