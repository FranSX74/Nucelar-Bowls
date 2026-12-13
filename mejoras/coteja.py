#!/usr/bin/env python3
"""Coteja el juego original y el mejorado vuelta a vuelta: mismas teclas por vuelta del bucle (no por cuadro), y en
cada vuelta (al pasar por 0xC25B) la VRAM de patrones y color y la RAM del juego (0xE300-0xE9FF).

Uso: coteja.py <vueltas> <semilla> parche.bin@dir [...]
"""
import os, sys, random, hashlib, pickle
AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from emu import NuclearBowls, pulsa  # noqa

TECLAS = [[], ["der"], ["izq"], ["arriba"], ["der", "arriba"], ["izq", "arriba"], ["der"], ["izq"], ["espacio"],
          ["abajo"]]

def corre(vueltas, sem, parches):
    random.seed(sem)
    g = NuclearBowls()
    g.carga()
    for p in parches:
        f, d = p.split("@"); g.pon_ram(int(d, 16), open(os.path.join(AQUI, f), "rb").read())
    pulsa(g, ["0"])
    while g.pc != 0xC233:
        g.paso(); g._interrumpe()
    if os.environ.get("SALA"):
        g.pon_ram(0xE942, [int(os.environ["SALA"])])
    pulsa(g, [])
    res = []
    n = 0
    t0 = g.total
    while n < vueltas:
        if g.pc == 0xC25B:
            if n % 10 == 0:
                pulsa(g, random.choice(TECLAS))
            vram = bytes(g.vdp.vram[0:0x1800]) + bytes(g.vdp.vram[0x2000:0x3800])
            ram = bytes(g.ram_entera()[0xE32B:0xE9B0])
            res.append((hashlib.md5(vram).hexdigest(), hashlib.md5(ram).hexdigest(), g.total, vram, ram))
            n += 1
        g.paso(); g._interrumpe()
    return res, g.total - t0

def main():
    v, s = int(sys.argv[1]), int(sys.argv[2])
    a, ta = corre(v, s, [])
    b, tb = corre(v, s, sys.argv[3:])
    mal = 0
    for i, (x, y) in enumerate(zip(a, b)):
        if x[0] != y[0] or x[1] != y[1]:
            mal += 1
            if mal <= 5:
                dv = [k for k in range(len(x[3])) if x[3][k] != y[3][k]]
                dr = [hex(0xE32B + k) for k in range(len(x[4])) if x[4][k] != y[4][k]]
                print("vuelta %d: vram %d bytes distintos (%s) ram %s" % (i, len(dv), [hex(k) for k in dv[:5]], dr[:10]))
    print("vueltas %d, distintas %d; ciclos original %d, mejorado %d (%.1f %%); cuadros por vuelta %.2f -> %.2f" % (
        v, mal, ta, tb, 100.0 * (tb - ta) / ta, ta / v / 71364, tb / v / 71364))

main()
