#!/bin/bash

CHOICE=$(echo -e "⏻ Shutdown\n Reboot\n󰍃 Logout\n󰤄 Suspend" | wofi --dmenu \
--width 300 --height 210 \
--prompt "Power Menu")

case "$CHOICE" in
  "⏻ Shutdown")
    systemctl poweroff
    ;;
  " Reboot")
    systemctl reboot
    ;;
  "󰍃 Logout")
    hyprctl dispatch exit
    ;;
  "󰤄 Suspend")
    systemctl suspend
    ;;
esac
