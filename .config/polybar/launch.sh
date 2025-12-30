#!/usr/bin/env bash

# Terminar las instancias de polybar que ya estén corriendo
killall -q polybar

# Esperar a que los procesos se cierren
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# Lanzar la barra usando tu archivo de config
polybar principal 2>&1 | tee -a /tmp/polybar.log & disown

echo "Polybar lanzada..."
