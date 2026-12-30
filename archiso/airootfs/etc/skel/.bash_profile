# Start the Aditya Linux graphical session on tty1 for the live user.
# The live image creates the unprivileged "aditya" account before autologin.
if [[ -z "${WAYLAND_DISPLAY:-}" && -z "${DISPLAY:-}" && "${XDG_VTNR:-0}" == "1" && "${EUID}" -ne 0 ]]; then
    exec start-hyprland
fi
