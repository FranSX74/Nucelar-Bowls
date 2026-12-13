#!/usr/bin/env python3
"""Duracion de cada vuelta del bucle (en cuadros) segun la sala y los objetos activos.
Uso: vueltas.py <cuadros> <semilla> [parche.bin@dir ...]"""
import os, sys, random, collections
AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(AQUI), "tools"))
from nb_run import NuclearBowls, pulsa  # noqa
TECLAS = [[], ["der"], ["izq"], ["arriba"], ["der", "arriba"], ["izq", "arriba"], ["der"], ["izq"], ["espacio"]]
n, sem = int(sys.argv[1]), int(sys.argv[2])
random.seed(sem)
g = NuclearBowls(); g.carga()
for p in sys.argv[3:]:
    f, d = p.split("@"); g.pon_ram(int(d, 16), open(f, "rb").read())
pulsa(g, ["0"])
while 0xC200 not in g.ejecutado:
    g.paso(); g._interrumpe()
pulsa(g, [])
f0 = g.cuadro; t = None; datos = []
sala = obj = None
while g.cuadro - f0 < n:
    if (g.cuadro - f0) % 15 == 0 and g.ciclos < 300:
        pulsa(g, random.choice(TECLAS))
    if g.pc == 0xC25B:
        if t is not None:
            datos.append((sala, obj, (g.total - t) / 71364))
        t = g.total
        m = g.mem
        sala = m[0xE911]
        obj = 0; a = 0xE3A0
        while m[a] != 0xFF and a < 0xE500:
            if m[a] != 0xFE and m[a + 7]:
                obj += 1
            a += 16
    if g.pc == 0xEE85 or g.pc == 0xC233:   # menu o vida nueva: no cuenta
        t = None
    g.paso(); g._interrumpe()
por = collections.defaultdict(list)
for s, o, c in datos:
    if c < 6:
        por[(s, o)].append(c)
for k in sorted(por):
    v = sorted(por[k])
    print("sala %2d objetos %d: %4d vueltas, media %.2f, p95 %.2f, max %.2f" % (k[0], k[1], len(v), sum(v)/len(v), v[int(len(v)*.95)], v[-1]))
