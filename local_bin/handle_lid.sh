#!/usr/bin/env bash
# ~/.local/bin/handle_lid.sh
# Controla acción al abrir/cerrar la tapa en la laptop ROG Strix G16

case "$1" in
  closed)
    # Apaga pantalla externa y bloquea sesión
    hyprctl dispatch dpms off
    pidof hyprlock || hyprlock
    ;;
  open)
    # Enciende pantalla y reactiva sesión
    hyprctl dispatch dpms on
    ;;
  *)
    echo "Uso: $0 {closed|open}"
    ;;
esac

