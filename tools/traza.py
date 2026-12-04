#!/usr/bin/env python3
"""El trazado de flujo de Nuclear Bowls: el juego se traza ENTERO, como queda en memoria, y luego se reparte.

El juego son cuatro ficheros de la cinta que acaban juntos en la RAM (tools/prepara.py) y se llaman unos a otros:
la musica (0x2000), MOVDEC (0x5BD0), MPDBPP (0xA88B) y STINPR (0xDC00). Se monta esa memoria, se traza con
tools/z80trace.py desde las entradas de src/juego.entries (con las zonas de datos de src/<m>.nocode) y el
resultado se parte en un work/<m>.trace.json por modulo, que es lo que lee tools/mkasm.py.

Los cuatro pequenos de la carga (nb1-nb4) no se llaman entre si: cada uno se traza solo, con su src/<m>.entries.

Uso: traza.py
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from z80trace import Tracer, write_z80dasm_blocks  # noqa: E402

JUEGO = [("musica", 0x2000), ("movdec", 0x5BD0), ("mpdbpp", 0xA88B), ("stinpr", 0xDC00)]
CARGA = [("nb1", 0x9088), ("nb2", 0xC52C), ("nb3", 0x8700), ("nb4", 0xF97F)]
DESDE, HASTA = 0x2000, 0xF101


def lee_entradas(ruta):
    e, tablas = [], []
    for ln in open(ruta, encoding="utf-8"):
        ln = ln.split("#")[0].strip()
        if not ln:
            continue
        if ln.lower().startswith("!tabla"):
            _, a, n = ln.split()[:3]
            tablas.append((int(a, 0), int(n, 0)))
            continue
        e.append(int(ln.split()[0], 0))
    return e, tablas


def lee_nocode(ruta):
    z = []
    if os.path.exists(ruta):
        for ln in open(ruta, encoding="utf-8"):
            ln = ln.split("#")[0].strip()
            if ln:
                a, b = ln.split()[:2]
                z.append((int(a, 0), int(b, 0)))
    return z


def guarda(m, org, n, t, blocks):
    fin = org + n
    bl = [[k, max(a, org), min(b, fin)] for k, a, b in blocks if a < fin and b > org]
    cod = sum(b - a for k, a, b in bl if k == "c")
    ins = len([s for s in t.starts if org <= s < fin])
    ent = sorted(a for a in t.entries if org <= a < fin)
    r = dict(code_bytes=cod, data_bytes=n - cod, coverage=cod / n, instructions=ins, labels=len(ent),
             blind_jumps=len([1 for a, k in t.blind if org <= a < fin]))
    w = os.path.join(RAIZ, "work", m)
    write_z80dasm_blocks([tuple(x) for x in bl], w + ".blocks")
    json.dump(dict(report=r, entries=ent, blind=[[hex(a), k] for a, k in t.blind if org <= a < fin],
                   params=[], blocks=bl), open(w + ".trace.json", "w"), indent=1)
    print("  %-7s 0x%04X  %5d bytes  codigo %5d (%4.1f %%)  instrucciones %4d" % (m, org, n, cod, 100 * cod / n, ins))


def main():
    work = os.path.join(RAIZ, "work")
    src = os.path.join(RAIZ, "src")
    mem = bytearray(HASTA - DESDE)
    tam = {}
    nocode = []
    for m, org in JUEGO:
        d = open(os.path.join(work, m + ".raw"), "rb").read()
        mem[org - DESDE:org - DESDE + len(d)] = d
        tam[m] = len(d)
        nocode += lee_nocode(os.path.join(src, m + ".nocode"))
    ent, tablas = lee_entradas(os.path.join(src, "juego.entries"))
    for a, n in tablas:
        nocode.append((a, a + 2 * n))
        for k in range(n):
            o = a - DESDE + 2 * k
            ent.append(mem[o] | mem[o + 1] << 8)
    t = Tracer(bytes(mem), DESDE, nocode=nocode)
    t.trace(ent)
    blocks = t.blocks()
    print("el juego (0x%04X-0x%04X):" % (DESDE, HASTA))
    for m, org in JUEGO:
        guarda(m, org, tam[m], t, blocks)
    if t.rechazados:
        print("  semillas RECHAZADAS (caen en datos):", " ".join("0x%04X" % a for a in t.rechazados))
    if t.blind:
        print("  PUNTOS CIEGOS:", " ".join("0x%04X %s" % (a, k) for a, k in t.blind))
    print("la carga:")
    for m, org in CARGA:
        d = open(os.path.join(work, m + ".raw"), "rb").read()
        e, tb = lee_entradas(os.path.join(src, m + ".entries"))
        nc = lee_nocode(os.path.join(src, m + ".nocode"))
        t = Tracer(d, org, nocode=nc)
        t.trace(e)
        guarda(m, org, len(d), t, t.blocks())
        if t.blind:
            print("  PUNTOS CIEGOS:", " ".join("0x%04X %s" % (a, k) for a, k in t.blind))


if __name__ == "__main__":
    main()
