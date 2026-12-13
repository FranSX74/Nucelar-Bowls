#!/usr/bin/env python3
"""Perfil del juego en el emulador del repositorio (tools/nb_run.py): ciclos por rutina y cuadros por vuelta.

Uso: perfil.py <cuadros> [semilla] [parche.bin@dir ...]
"""
import os, re, sys, random, time, collections
AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from nb_run import NuclearBowls, pulsa  # noqa
from ciclos import ciclos  # noqa

TECLAS = [[], ["der"], ["izq"], ["arriba"], ["der", "arriba"], ["izq", "arriba"], ["der"], ["izq"], ["espacio"]]

def etiquetas():
    out = []
    for m in ("mpdbpp", "stinpr"):
        for ln in open(os.path.join(RAIZ, "src", m + ".asm")):
            r = re.match(r"^([a-z][a-z0-9_]*):\s*;", ln)
            if r:
                d = re.search(r";([0-9a-f]{4})", ln[ln.index(":"):]) or None
            r2 = re.match(r"^([a-z][a-z0-9_]*):", ln)
            if r2 and not r2.group(1).startswith("l_"):
                nombre = r2.group(1)
                pend = nombre
                continue
            r3 = re.search(r";([0-9a-f]{4})\b", ln)
            if r3 and 'pend' in dir() and pend:
                out.append((int(r3.group(1), 16), pend))
                pend = None
    return sorted(set(out))

def main():
    n = int(sys.argv[1]); sem = int(sys.argv[2]) if len(sys.argv) > 2 else 1
    random.seed(sem)
    eti = etiquetas()
    import bisect
    dirs = [e[0] for e in eti]
    g = NuclearBowls()
    g.carga()
    for p in sys.argv[3:]:
        f, d = p.split("@"); g.pon_ram(int(d, 16), open(f, "rb").read())
    pulsa(g, ["0"])
    while 0xC200 not in g.ejecutado:
        g.paso(); g._interrumpe()
    pulsa(g, [])
    por = collections.Counter()
    vueltas = []
    t_ult = [None]
    def vigila(pc):
        if pc == 0xC25B:
            if t_ult[0] is not None:
                vueltas.append(g.total - t_ult[0])
            t_ult[0] = g.total
    g.vigila = vigila
    total0 = g.total
    t0 = time.time()
    f0 = g.cuadro
    ult = g.total
    pc_prev = g.pc
    solo = int(os.environ.get("SALA", "-1"))
    while g.cuadro - f0 < n:
        i = g.cuadro - f0
        if i % 15 == 0 and g.ciclos < 300:
            pulsa(g, random.choice(TECLAS))
        pc = g.pc
        g.paso(); g._interrumpe()
        c = g.total - ult; ult = g.total
        if solo >= 0 and g.mem[0xE911] != solo:
            continue
        if pc < 0x4000 and g.ver[0] != 3:
            por["(BIOS/interrupcion)"] += c
        else:
            k = bisect.bisect_right(dirs, pc) - 1
            por[eti[k][1] if k >= 0 else "?"] += c
    tot = sum(por.values())
    print("cuadros %d, %.0f s, vueltas %d, media %.2f cuadros por vuelta" % (
        n, time.time() - t0, len(vueltas), (sum(vueltas) / len(vueltas) / 71364) if vueltas else 0))
    if vueltas:
        vs = sorted(vueltas)
        print("vuelta min %.2f  mediana %.2f  max %.2f cuadros" % (vs[0]/71364, vs[len(vs)//2]/71364, vs[-1]/71364))
    for k, v in por.most_common(30):
        print("%6.2f %%  %s" % (100.0 * v / tot, k))

main()
