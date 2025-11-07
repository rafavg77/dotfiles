#!/usr/bin/env bash
# ~/.local/bin/switch_desktops.sh
# Adaptado para Rafa / ROG Strix G16 (3 monitores)
# Usa currentDesktop.var para saber en qué bloque estás

stateFile="$HOME/.local/state/currentDesktop.var"
mkdir -p "$(dirname "$stateFile")"

# Si no existe, inicializa
if [ ! -f "$stateFile" ]; then
  echo "currentDesktop=1" > "$stateFile"
fi

# Carga el valor actual
. "$stateFile"

# Asegura parámetro válido (+1 o -1)
if [ "$1" != "1" ] && [ "$1" != "-1" ]; then
  exit 1
fi

# Limita rango 1-4
if [ "$currentDesktop" -le 1 ] && [ "$1" -eq -1 ]; then
  exit 0
fi
if [ "$currentDesktop" -ge 4 ] && [ "$1" -eq 1 ]; then
  exit 0
fi

nextDesktop=$((currentDesktop + $1))

# Obtén workspace activo
workspaceId=$(hyprctl activeworkspace -j | jq '.id')

# Detecta monitor enfocado
focusedMonitor=$(hyprctl activeworkspace -j | jq -r '.monitor')

# Cambia workspaces según monitor activo
case "$focusedMonitor" in
  DP-1)
    hyprctl dispatch workspace $((nextDesktop*3 - 2))
    ;;
  DP-3)
    hyprctl dispatch workspace $((nextDesktop*3 - 1))
    ;;
  eDP-1)
    hyprctl dispatch workspace $((nextDesktop*3))
    ;;
  *)
    echo "Monitor no reconocido: $focusedMonitor" >&2
    ;;
esac

# Guarda el nuevo valor
echo "currentDesktop=$nextDesktop" > "$stateFile"

exit 0

