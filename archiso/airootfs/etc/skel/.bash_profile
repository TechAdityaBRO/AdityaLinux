# Start the Aditya Hyprland session automatically on the first virtual terminal.
# Keep root logins in a shell; Hyprland should run as a regular user.
if [[ -z "${WAYLAND_DISPLAY:-}" && -z "${DISPLAY:-}" && "${XDG_VTNR:-0}" == "1" && "${EUID}" -ne 0 ]]; then
    exec start-hyprland
fi
