#!/usr/bin/env python3
"""Lo ejecutado en el emulador (tools/cobertura.py) que el trazado estatico no ve como codigo: el comienzo de cada
tramo, con la instruccion desde la que se llega (el jp (hl), el ret o el salto que lo explica). Son las entradas
que hay que declarar en src/juego.entries, cada una con su porque.

Uso: semillas.py work/cob_1.json [...]
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MODULOS = ("musica", "movdec", "mpdbpp", "stinpr")


def main():
    cod = set()
    for m in MODULOS:
        for k, a, b in json.load(open(os.path.join(RAIZ, "work", m + ".trace.json")))["blocks"]:
            if k == "c":
                cod.update(range(a, b))
    ex, lleg = set(), {}
    for f in sys.argv[1:]:
        j = json.load(open(f))
        ex.update(j["ejecutado"])
        for k, v in j["llegadas"].items():
            lleg.setdefault(int(k), set()).update(v)
    fuera = sorted(e for e in ex if e not in cod and 0x2000 <= e < 0xF101)
    fs = set(fuera)
    ini = [e for e in fuera if not any((e - k) in fs for k in range(1, 5))]
    print("ejecutadas fuera del trazado: %d, tramos: %d" % (len(fuera), len(ini)))
    for e in ini:
        print("0x%04X  desde %s" % (e, " ".join("0x%04X" % o for o in sorted(lleg.get(e, ())))))


main()
