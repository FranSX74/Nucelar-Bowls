#!/usr/bin/env python3
"""Catalogo de las piezas con que se dibujan las salas (tabla 0x7338, numero < 0xE0 en la lista de salas de
0xA88B). Lee la lista de salas de out/mpdbpp.bin y pone el numero de cada pieza encima de las capturas de
out/cot/salas/sala_NN.png (openMSX, 320x240 con borde). Salida: arte/piezas/sala_NN.png."""
import os
from PIL import Image, ImageDraw
AQUI = os.path.dirname(os.path.abspath(__file__))
MP = None   # la lista de salas: main() lee out/mpdbpp.bin; arte.py pone aqui la del MPDBPP original


def mp(a):
    return MP[a - 0xA88B]


def sala(r):
    a = 0xA88B
    for _ in range(r):
        while mp(a) != 0xFF:
            a += 1
        a += 1
    ent = []
    while mp(a) != 0xFF:
        n = mp(a)
        if n >= 0xE0:
            a += 5
            continue
        b1, b2 = mp(a + 1), mp(a + 2)
        cuenta = ((b1 >> 5) & 7 | (8 if b2 & 0x20 else 0)) + 1
        tam = 3
        if cuenta == 1 and b2 & 0x80:
            cuenta = ((mp(a + 3) >> 3) & 7) + 1
            tam = 4
        ent.append((n, b1 & 0x1F, b2 & 0x1F, cuenta, b2))
        a += tam
    return ent


def main():
    global MP
    MP = open(os.path.join(AQUI, "out", "mpdbpp.bin"), "rb").read()
    out = os.path.join(AQUI, "arte", "piezas")
    os.makedirs(out, exist_ok=True)
    todas = {}
    for r in range(1, 46):
        im = Image.open(os.path.join(AQUI, "out", "cot", "salas", "sala_%02d.png" % r)).convert("RGB")
        im = im.resize((im.width * 3, im.height * 3), Image.NEAREST)
        dr = ImageDraw.Draw(im)
        for n, f, c, k, b2 in sala(r):
            x, y = (32 + 8 * c) * 3, (24 + 32 + 8 * f) * 3
            t = str(n) + ("x%d" % k if k > 1 else "")
            dr.rectangle([x, y, x + 7 * len(t) + 2, y + 11], fill=(0, 0, 0))
            dr.text((x + 1, y), t, fill=(255, 0, 255))
            todas.setdefault(n, []).append(r)
        dr.text((6, 6), "sala %d" % r, fill=(255, 255, 0))
        im.save(os.path.join(out, "sala_%02d.png" % r))
    with open(os.path.join(out, "piezas.txt"), "w") as f:
        for n in sorted(todas):
            f.write("%3d: salas %s\n" % (n, sorted(set(todas[n]))))


if __name__ == "__main__":
    main()
