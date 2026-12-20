#!/bin/bash

current=$(powerprofilesctl get)
turbo_ctl=/sys/devices/system/cpu/intel_pstate/no_turbo

set_turbo() {
    value="$1"
    label="$2"

    if [ ! -e "$turbo_ctl" ]; then
        notify-send -u critical "Turbo ayarı bulunamadı" "$turbo_ctl mevcut değil"
        return 1
    fi

    if ! printf '%s\n' "$value" | sudo -n tee "$turbo_ctl" >/dev/null; then
        notify-send -u critical "Turbo ayarlanamadı" "$label için sudo doğrulaması başarısız"
        return 1
    fi
}

case $current in
    performance) current_display="⚡ Performance" ;;
    balanced) current_display="⚖️ Balanced" ;;
    power-saver) current_display="🌿 Power Saver" ;;
esac

menu="󰓅 Performance\n󰾅 Balanced\n󰾆 Power Saver"

choice=$(printf '%b\n' "$menu" | \
wofi --dmenu \
--width 300 --height 190 \
-p "Current: $current_display")

case "$choice" in
    *Performance)
        if set_turbo 0 "Performance" && powerprofilesctl set performance; then
            notify-send "⚡ Performance Mode"
        fi
        ;;
    *Balanced)
        if set_turbo 1 "Balanced" && powerprofilesctl set balanced; then
            notify-send "⚖️ Balanced Mode"
        fi
        ;;
    *Power*)
        if set_turbo 1 "Power Saver" && powerprofilesctl set power-saver; then
            notify-send "🌿 Power Saver Mode"
        fi
        ;;
esac
