#!/bin/bash

# Colores Tokyo Night Storm
BLUR="7"
BLANK='#00000000'
BG='#24283bee'          # Azul Tormenta con transparencia
FG='#c0caf5ff'          # Blanco Lunar
ACCENT='#7aa2f7ff'      # Azul Tokyo
WRONG='#f7768eff'       # Rojo Alerta
VERIFY='#bb9af7ff'      # Violeta

i3lock \
--insidever-color=$BG \
--ringver-color=$VERIFY \
\
--insidewrong-color=$BG \
--ringwrong-color=$WRONG \
\
--inside-color=$BG \
--ring-color=$ACCENT \
--line-color=$BLANK \
--separator-color=$ACCENT \
\
--verif-color=$FG \
--wrong-color=$FG \
--time-color=$FG \
--date-color=$FG \
--layout-color=$FG \
--keyhl-color=$VERIFY \
--bshl-color=$WRONG \
\
--screen 1 \
--blur $BLUR \
--clock \
--indicator \
--time-str="%H:%M:%S" \
--date-str="%A, %d %b" \
--verif-text="..." \
--wrong-text="Incorrecto"
