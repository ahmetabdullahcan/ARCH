#!/bin/bash

current=$(powerprofilesctl get)

case $current in
    performance) current_display="⚡ Performance" ;;
    balanced) current_display="⚖️ Balanced" ;;
    power-saver) current_display="🌿 Power Saver" ;;
esac

menu="󰓅 Performance\n󰾅 Balanced\n󰾆 Power Saver"

choice=$(printf "$menu" | \
wofi --dmenu \
--width 300 --height 170 \
-p "Current: $current_display")

case "$choice" in
    *Performance)
        powerprofilesctl set performance
        notify-send "⚡ Performance Mode"
        ;;
    *Balanced)
        powerprofilesctl set balanced
        notify-send "⚖️ Balanced Mode"
        ;;
    *Power*)
        powerprofilesctl set power-saver
        notify-send "🌿 Power Saver Mode"
        ;;
esac