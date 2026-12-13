#!/bin/sh
# mide.sh <cinta> <salida.txt> <segundos> [maquina]
D=$(dirname "$0")
NB_SAL="$2" NB_SEG="$3" NB_PNG="${2%.txt}.png" SDL_VIDEODRIVER=offscreen SDL_AUDIODRIVER=dummy \
  openmsx -machine "${4:-Philips_VG_8020}" -cassetteplayer "$1" -script "$D/mide.tcl" >/dev/null 2>&1
