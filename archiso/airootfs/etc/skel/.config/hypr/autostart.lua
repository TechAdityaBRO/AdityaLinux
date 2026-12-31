-- Session startup. Each service is started independently.
hl.on("hyprland.start", function()
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE")
  -- Prefer the original Swift/GTK4 dock; keep nwg-dock as a safe fallback.
  hl.exec_cmd("sh -lc 'if command -v aditya-dock >/dev/null 2>&1; then aditya-dock; else nwg-dock-hyprland -d -i 48 -mb 14 -ml 24 -mr 24 -x; fi'")
  hl.exec_cmd("waybar")
  hl.exec_cmd("hyprpolkitagent")
  hl.exec_cmd("nm-applet --indicator")
  hl.exec_cmd("swaybg -c '#11131d'")
  hl.exec_cmd("hypridle")
end)
