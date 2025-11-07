#!/usr/bin/env bash
# ~/.local/bin/on_login.sh
# Inicia servicios esenciales al iniciar Hyprland

LOGFILE="$HOME/.local/state/hypr_onlogin.log"
{
  echo "──── $(date) ────"
  echo "✅ on_login.sh iniciado desde Hyprland"
  env
} >> "$LOGFILE"

# Evita ejecución múltiple
[ "$(pgrep -f on_login.sh | wc -l)" -gt 2 ] && exit 0

# Asegurar red y bluetooth
echo "→ Ejecutando nm-applet" >> "$LOGFILE"
nm-applet &

echo "→ Ejecutando blueman-applet" >> "$LOGFILE"
blueman-applet &

# Portapapeles
echo "→ Ejecutando cliphist wipe" >> "$LOGFILE"
cliphist wipe &

# Polkit
echo "→ Iniciando hyprpolkitagent" >> "$LOGFILE"
systemctl --user start hyprpolkitagent.service 2>/dev/null

# Restaurar brillo
echo "→ Restaurando brillo" >> "$LOGFILE"
brightnessctl -r

# Ajuste de frecuencia de pantalla
echo "→ Ajustando frecuencia de eDP-1" >> "$LOGFILE"
hyprctl keyword monitor eDP-1,1920x1200@165,3000x0,1.5 2>/dev/null

# Espera antes de lanzar Waybar (Ly a veces tarda en iniciar el compositor)
echo "→ Esperando entorno gráfico (3s)" >> "$LOGFILE"
sleep 3

# Lanzar notificaciones y Waybar
echo "→ Lanzando dunst" >> "$LOGFILE"
pgrep -x dunst >/dev/null || (dunst > ~/.local/state/dunst_autostart.log 2>&1 &)

echo "→ Lanzando waybar" >> "$LOGFILE"
pgrep -x waybar >/dev/null || (waybar > ~/.local/state/waybar_autostart.log 2>&1 &)

echo "✅ on_login.sh completado (después de Waybar)" >> "$LOGFILE"
exit 0

