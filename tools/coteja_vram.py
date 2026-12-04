#!/usr/bin/env python3
"""Imagen y ritmo de nuestro emulador contra openMSX.

tools/omsx_vram.tcl carga la cinta en openMSX, pulsa 0 en el menu y, contando interrupciones desde que el juego
entra en 0xC200 (las atendidas: con las interrupciones cortadas en el volcado se pierde alguna), vuelca la VRAM y apunta cuantas vueltas lleva el bucle (0xC27F). Aqui lo mismo con la cinta en
tools/nb_run.py: se comparan los 16 KB de VRAM byte a byte y las vueltas.

Uso: coteja_vram.py <prefijo> <cuadro> [...]      (prefijo: medidas/omsx_vram)
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from nb_run import NuclearBowls, pulsa  # noqa: E402


def nuestro(cuadros):
    g = NuclearBowls()
    g.carga()
    vueltas = [0]
    g.ganchos[0xC27F] = lambda g: vueltas.__setitem__(0, vueltas[0] + 1)
    pulsa(g, ["0"])
    while 0xC200 not in g.ejecutado:
        g.paso()
        g._interrumpe()
    pulsa(g, [])
    out = {}
    n = 0
    hecho = 0
    while n < max(cuadros):
        c = g.atendidas
        g.paso()
        g._interrumpe()
        if g.atendidas != c:
            n += 1
            if n in cuadros:
                out[n] = (bytes(g.vdp.vram), vueltas[0])
    return out


def main():
    pre = sys.argv[1]
    cuadros = [int(x) for x in sys.argv[2:]]
    om = {}
    for ln in open(pre + ".txt"):
        c, v = map(int, ln.split())
        om[c] = (open("%s_%d.bin" % (pre, c), "rb").read(), v)
    nu = nuestro(cuadros)
    mal = 0
    for c in cuadros:
        a, va = om[c]
        b, vb = nu[c]
        d = sum(x != y for x, y in zip(a, b))
        mal += d
        print("cuadro %4d: VRAM %5d bytes distintos de 16384; vueltas del bucle openMSX %d, nuestro %d (%+.1f %%)"
              % (c, d, va, vb, 100.0 * (vb - va) / va if va else 0))
    sys.exit(1 if mal else 0)


if __name__ == "__main__":
    main()
