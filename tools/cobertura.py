#!/usr/bin/env python3
"""Lo que se ejecuta del juego jugando: carga la cinta en el emulador (tools/nb_run.py), elige teclado y juega con
teclas al azar (una semilla), volviendo a empezar cada vez que acaba la partida. Apunta cada direccion ejecutada del
juego (desde que entra en 0xE980) y, para cada una que llega por un salto, de donde viene.

Salida: work/cob_<semilla>.json  {"ejecutado": [...], "llegadas": {destino: [origenes]}}

Uso: cobertura.py <semilla> <cuadros>
"""
import json
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from nb_run import NuclearBowls, pulsa, RAIZ  # noqa: E402

TECLAS = [[], ["der"], ["izq"], ["arriba"], ["abajo"], ["espacio"], ["der", "espacio"], ["izq", "espacio"],
          ["der", "arriba"], ["izq", "arriba"], ["der", "abajo"], ["izq", "abajo"]]


def main():
    sem, n = int(sys.argv[1]), int(sys.argv[2])
    random.seed(sem)
    g = NuclearBowls()
    g.carga()
    g.ejecutado = set()
    llegadas = {}
    prev = [None, None]

    def vigila(pc):
        p = prev[0]
        if p is not None and not (0 < pc - p <= 4) and g.ver[pc >> 14] == 3:
            llegadas.setdefault(pc, set()).add(p)
        prev[0] = pc
    g.vigila = vigila
    for i in range(n):
        if i % 12 == 0:
            k = random.choice(TECLAS)
            if i % 600 == 0:
                k = ["1"] if (i // 600) % 2 == 0 else ["0"]
            pulsa(g, k)
        g.un_cuadro()
    out = os.path.join(RAIZ, "work", "cob_%d.json" % sem)
    json.dump({"ejecutado": sorted(g.ejecutado),
               "llegadas": {str(k): sorted(v) for k, v in llegadas.items()}}, open(out, "w"))
    print("semilla %d: %d cuadros, %d direcciones" % (sem, n, len(g.ejecutado)))


if __name__ == "__main__":
    main()
