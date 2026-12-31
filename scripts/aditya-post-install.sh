#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGE_FILE="$ROOT_DIR/desktop/packages.x86_64"

if [[ "$EUID" -ne 0 ]]; then
  echo "Run with sudo: sudo $0" >&2
  exit 1
fi
TARGET_USER="${SUDO_USER:-}"
if [[ -z "$TARGET_USER" || "$TARGET_USER" == 'root' ]] || ! id "$TARGET_USER" >/dev/null 2>&1; then
  echo 'Run this script with sudo from the normal user account you want to configure.' >&2
  exit 1
fi
TARGET_HOME="$(getent passwd "$TARGET_USER" | cut -d: -f6)"
if [[ -z "$TARGET_HOME" || ! -d "$TARGET_HOME" ]]; then
  echo "Could not find home directory for $TARGET_USER." >&2
  exit 1
fi

mapfile -t packages < <(sed -e 's/#.*//' -e '/^[[:space:]]*$/d' "$PACKAGE_FILE")
(( ${#packages[@]} > 0 )) || { echo 'Desktop package list is empty.' >&2; exit 1; }
pacman -Syu --needed "${packages[@]}"

install -d -o "$TARGET_USER" -g "$TARGET_USER" "$TARGET_HOME/.config"
cp -a "$ROOT_DIR/archiso/airootfs/etc/skel/.config/." "$TARGET_HOME/.config/"
install -m 0644 "$ROOT_DIR/archiso/airootfs/etc/skel/.bash_profile" "$TARGET_HOME/.bash_profile"
install -d -o "$TARGET_USER" -g "$TARGET_USER" "$TARGET_HOME/.config/gtk-3.0"
cat > "$TARGET_HOME/.config/gtk-3.0/bookmarks" <<BOOKMARKS
file://$TARGET_HOME/Documents Documents
file://$TARGET_HOME/Downloads Downloads
file://$TARGET_HOME/Pictures Pictures
file://$TARGET_HOME/Videos Videos
file://$TARGET_HOME/Music Music
BOOKMARKS
chown -R "$TARGET_USER:$TARGET_USER" "$TARGET_HOME/.config" "$TARGET_HOME/.bash_profile"
install -Dm755 "$ROOT_DIR/archiso/airootfs/usr/local/bin/aditya-desktop-profile" /usr/local/bin/aditya-desktop-profile
usermod -aG wheel "$TARGET_USER"
systemctl enable NetworkManager.service
systemctl enable apparmor.service

install -Dm755 "$ROOT_DIR/scripts/update-password-manager-resources.sh" /usr/local/bin/aditya-update-password-resources\necho "Updating password-manager compatibility metadata..."\nif ! bash "$ROOT_DIR/scripts/update-password-manager-resources.sh"; then\n  echo "Password metadata update skipped; run aditya-update-password-resources later when online."\nfi\n\necho "Installing the Swift Aditya Dock from the latest stable release..."
if ! bash "$ROOT_DIR/scripts/install-aditya-dock.sh"; then
  echo "Stable dock package unavailable; the GTK dock fallback will be used for this install."
fi

echo "Setting up Debian APT compatibility..."
bash "$ROOT_DIR/scripts/install-apt-compat.sh"

echo "Installing the native PGlove browser package..."
bash "$ROOT_DIR/scripts/install-pglove.sh"

cat <<'DONE'
Aditya Linux desktop packages, PGlove, APT compatibility and configuration are installed.
Pacman remains the host package manager. The apt command runs inside a Debian
Distrobox container; it does not install .deb packages into the Arch host.
Distrobox is designed for integration, not as a security boundary.
Install the optional AUR helper with: bash scripts/install-paru.sh
Reboot to start Hyprland. If your GPU or display is unsupported, switch to a
TTY with Ctrl+Alt+F2 and inspect the system logs before changing settings.
DONE
