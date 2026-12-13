#!/usr/bin/env python3
"""Coste de cada sala: Bowls aparece en la sala R (0xE942) y se queda quieto; se mide la vuelta del bucle con los
enemigos de la sala moviendose. Uso: salas.py <vueltas> [parche.bin@dir ...]  (SALAS=1,2,3 para elegir)"""
import os, sys, copy
AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from emu import NuclearBowls, pulsa  # noqa
import pickle, bisect, collections, re
def etiquetas():
    out = {}
    for m in ("mejoras/out/mpdbpp.sym", "mejoras/out/stinpr.sym"):
        for l in open(os.path.join(os.path.dirname(AQUI), m)):
            r = re.match(r"(\w+)\s+EQU\s+0?([0-9A-Fa-f]+)H", l)
            if r and not r.group(1).startswith(("L_", "DATA_", "l")) :
                d = int(r.group(2), 16)
                if 0xA88B <= d < 0xF200:
                    out[d] = r.group(1)
    return sorted(out.items())
ETI = etiquetas(); DIRS = [e[0] for e in ETI]
PERFIL = os.environ.get("PERFIL")
V = int(sys.argv[1])
g0 = NuclearBowls(); g0.carga()
for p in sys.argv[2:]:
    f, d = p.split("@"); g0.pon_ram(int(d, 16), open(f, "rb").read())
if os.environ.get("SINLIMITE"):
    lim = [int(l.split()[2][1:-1], 16) for l in open(os.path.join(AQUI, "out/stinpr.sym")) if l.startswith("LIMITE\t") or l.startswith("LIMITE ")][0]
    g0.pon_ram(lim, [0])
pulsa(g0, ["0"])
while g0.pc != 0xC233:
    g0.paso(); g0._interrumpe()
pulsa(g0, [])
estado = pickle.dumps(g0)
salas = [int(x) for x in os.environ.get("SALAS", ",".join(str(i) for i in range(1, 47))).split(",")]
for r in salas:
    g = pickle.loads(estado)
    g.pon_ram(0xE942, [r])
    t = None; vs = []; obj = 0; muertes = 0; por = collections.Counter()
    try:
      while len(vs) < V:
        if g.pc == 0xC25B:
            if t is not None and not (g.mem[0xE3AD] & 2):
                vs.append((g.total - t) / 71364)
            t = g.total
        elif g.pc in (0xC233, 0xCE8E) and t is not None:
            t = None; muertes += 1
        pc = g.pc; t0 = g.total
        g.paso(); g._interrumpe()
        if PERFIL and len(vs) >= 10:
            if pc < 0x4000 and g.ver[0] != 3: k = "(BIOS)"
            else: k = ETI[bisect.bisect_right(DIRS, pc) - 1][1]
            por[k] += g.total - t0
    except Exception as e:
        print("sala %2d: fallo %s" % (r, e)); continue
    m = g.ram_entera(); a = 0xE3A0; n = 0
    while m[a] != 0xFF and a < 0xE500:
        if m[a] != 0xFE: n += 1
        a += 16
    vs = sorted(v for v in vs[10:] if v < 8)
    sala_fin = g.ram_entera()[0xE911]
    print("(acaba en %2d) " % sala_fin, end="")
    print("sala %2d fichas %d (cortes %d): media %.2f  p90 %.2f  max %.2f" % (r, n, muertes, sum(vs)/len(vs), vs[int(len(vs)*.9)], vs[-1]), flush=True)
    if PERFIL:
        tot = sum(por.values())
        for k, v in por.most_common(18):
            print("   %5.1f %%  %s" % (100.0 * v / tot, k))
