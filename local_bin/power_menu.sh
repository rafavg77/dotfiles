#!/usr/bin/env bash
# ~/.local/bin/powermenu.sh

chosen=$(echo -e "🔒 Bloquear\n💤 Suspender\n🔁 Reiniciar\n⏻ Apagar" | rofi -dmenu -p "Power Menu")

case "$chosen" in
  "🔒 Bloquear") pidof hyprlock || hyprlock ;;
  "💤 Suspender") systemctl suspend ;;
  "🔁 Reiniciar") systemctl reboot ;;
  "⏻ Apagar") systemctl poweroff ;;
esac

