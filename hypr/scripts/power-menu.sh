#!/bin/bash

chosen=$(printf "Shutdown\nReboot\nLogout\nLock" | wofi \
    --dmenu \
    --no-input \
    --style ~/.config/hypr/scripts/power-menu.css \
    --width 300 \
    --height 200 \
    --prompt "" \
    --hide-scroll \
    --no-actions\
    --no-history )

case $chosen in
  Shutdown)
    systemctl poweroff
    ;;
  Reboot)
    systemctl reboot
    ;;
  Logout)
    hyprctl dispatch exit
    ;;
  Lock)
    hyprlock
    ;;
esac
