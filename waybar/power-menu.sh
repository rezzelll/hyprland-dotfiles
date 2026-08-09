#!/usr/bin/env bash
# power-menu.sh
# Menu kecil buat poweroff / reboot / logout.
# Prioritas: wlogout (kalau ada) -> fallback wofi/rofi custom menu.

if command -v wlogout &>/dev/null; then
  wlogout -b 3 --protocol layer-shell
  exit 0
fi

# fallback pakai wofi (ganti "wofi" ke "rofi -dmenu" kalau kamu pake rofi-wayland)
entries=" Shut Down\n Reboot\n Logout"

chosen=$(echo -e "$entries" | wofi --dmenu --width 220 --height 150 --prompt "Power" \
  --style ~/.config/waybar/scripts/power-menu.css 2>/dev/null)

case "$chosen" in
  *"Shut Down"*) systemctl poweroff ;;
  *"Reboot"*)    systemctl reboot ;;
  *"Logout"*)
    # sesuaikan sama compositor kamu:
    # Hyprland -> hyprctl dispatch exit
    # sway     -> swaymsg exit
    if command -v hyprctl &>/dev/null; then
      hyprctl dispatch exit
    elif command -v swaymsg &>/dev/null; then
      swaymsg exit
    fi
    ;;
esac
