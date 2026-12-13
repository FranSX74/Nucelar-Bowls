#!/bin/sh
# Coteja el juego mejorado con el original, vuelta a vuelta (VRAM y RAM del juego), en la sala de salida con
# varias semillas de teclas y en las salas pesadas. Salida: mejoras/cotejo.txt
cd "$(dirname "$0")/.."
OUT=mejoras/cotejo.txt
: > $OUT
P="out/mpdbpp.bin@a88b out/hueco.bin@dda0"
for s in 1 2 3 4; do
  echo "== salida, semilla $s" >> $OUT; python3 mejoras/coteja.py 300 $s $P 2>&1 | tail -3 >> $OUT &
done
for r in 39 12 20 33 7 10 30 44 34 1 25 5 16; do
  echo "== sala $r" >> $OUT.$r; SALA=$r python3 mejoras/coteja.py 120 $r $P 2>&1 | tail -3 >> $OUT.$r &
done
wait
cat $OUT.* >> $OUT; rm -f $OUT.*
