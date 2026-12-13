#!/usr/bin/env python3
"""Las capas de color de Bowls, de arte/bowls_color.png (9 cuadros de 16x32 en x = 4 + 20 * n, y = 4) a
out/arte.bin y out/arte.inc. Los pixels con alfa < 128 no cuentan (el suavizado del pincel). Cada pixel va al
color MSX1 mas cercano. Cada mitad (filas 0-15 y 16-31) lleva como mucho 4 colores: si hay mas, el que menos
pixels tiene pasa al color mas cercano de los que quedan.

out/arte.bin, tal como queda en la RAM 0x3100 (ARTE):
  9 x 16 bytes: por cuadro, la direccion de su primer patron (2), capas arriba (1), capas abajo (1), y los
  colores, primero los de arriba (8)
  NPAT x 32 bytes: los patrones de 16x16, en el orden de los sprites (izquierda: filas 0-15, derecha: 16-31)
Detras va SB0 (src/sb0.asm, ARTE_FIN). Las zonas por las que Bowls pasa por detras (out/zonas.inc) salen de la
lista de salas del MPDBPP original: las cortinas (piezas 45 y 46 no solidas, y la senal 114) y las tuberias (pieza 113)."""
import os
from PIL import Image
AQUI = os.path.dirname(os.path.abspath(__file__))
PAL = [None, (0, 0, 0), (33, 200, 66), (94, 220, 120), (84, 85, 237), (125, 118, 252), (212, 82, 77), (66, 235, 245),
       (252, 85, 84), (255, 121, 120), (212, 193, 84), (230, 206, 128), (33, 176, 59), (201, 91, 186), (204, 204, 204),
       (255, 255, 255)]
ARTE, NCUADROS, MAXCAPAS = 0x3100, 9, 4


def d2(a, b):
    return sum((x - y) ** 2 for x, y in zip(a, b))


def cerca(p):
    return min(range(1, 16), key=lambda i: d2(p, PAL[i]))


def capas():
    im = Image.open(os.path.join(AQUI, "arte", "bowls_color.png")).convert("RGBA")
    res = []
    for f in range(NCUADROS):
        x0, y0 = 4 + 20 * f, 4
        mitades = []
        for h in (0, 1):
            pix = {}
            for y in range(16):
                for x in range(16):
                    p = im.getpixel((x0 + x, y0 + 16 * h + y))
                    if p[3] >= 128:
                        pix[(x, y)] = cerca(p[:3])
            cuenta = {}
            for c in pix.values():
                cuenta[c] = cuenta.get(c, 0) + 1
            while len(cuenta) > MAXCAPAS:
                poco = min(cuenta, key=lambda c: cuenta[c])
                del cuenta[poco]
                otro = min(cuenta, key=lambda c: d2(PAL[poco], PAL[c]))
                for k, c in pix.items():
                    if c == poco:
                        pix[k] = otro
                cuenta[otro] = sum(1 for c in pix.values() if c == otro)
            orden = sorted(cuenta, key=lambda c: -cuenta[c])
            lista = []
            for c in orden:
                pat = bytearray(32)
                for (x, y), cc in pix.items():
                    if cc == c:
                        pat[y + 16 * (x // 8)] |= 0x80 >> (x % 8)
                lista.append((c, bytes(pat)))
            mitades.append(lista)
        res.append(mitades)
    return res


def zonas(out):
    """Las zonas: sala, fila, columna, fila fin, columna fin (sin incluir), tipo (1 cortina, 2 tuberia)."""
    import subprocess, sys
    orig = os.path.join(out, "orig")
    os.makedirs(orig, exist_ok=True)
    for n in ("mpdbpp", "movdec"):
        subprocess.run(["pasmo", "--bin", n + ".asm", os.path.join(orig, n + ".bin")], check=True,
                       cwd=os.path.join(AQUI, "..", "src"), capture_output=True)
    sys.path.insert(0, AQUI)
    import piezas
    piezas.MP = open(os.path.join(orig, "mpdbpp.bin"), "rb").read()
    mv = open(os.path.join(orig, "movdec.bin"), "rb").read()

    def tam(n):
        a = mv[0x7338 + 2 * n - 0x5BD0] | mv[0x7338 + 2 * n + 1 - 0x5BD0] << 8
        return mv[a - 0x5BD0], mv[a + 1 - 0x5BD0]        # alto, ancho en caracteres
    lineas = []
    for r in range(1, 46):
        for n, f, c, k, b2 in piezas.sala(r):
            if n in (45, 46) and not b2 & 0x40:
                h, w = tam(n)
                lineas.append((r, f, c, f + h, c + w * k, 1))
            elif n == 113:
                h, w = tam(n)
                lineas.append((r, f, c, f + h, c + w, 2))
            elif n == 114:                   # la senal del camion (sala 41): tapa el hueco entre los dos pisos
                h, w = tam(n)
                lineas.append((r, f, c, f + h, c + w, 1))
    lineas.sort()
    idx = [0xFF] * 46
    for i, z in enumerate(reversed(lineas)):
        idx[z[0]] = len(lineas) - 1 - i
    with open(os.path.join(out, "zidx.inc"), "w") as fz:
        fz.write("\tdefb " + ",".join(str(v) for v in idx) + "\n")
    with open(os.path.join(out, "zonas.inc"), "w") as fz:
        for z in lineas:
            fz.write("\tdefb %d,%d,%d,%d,%d,%d\n" % z)
    print("zonas:", len(lineas))


def main():
    cs = capas()
    pats, desc = b"", b""
    npat = 0
    for arriba, abajo in cs:
        d = bytes([(ARTE + 16 * NCUADROS + 32 * npat) & 255, (ARTE + 16 * NCUADROS + 32 * npat) >> 8,
                   len(arriba), len(abajo)]) + bytes(c for c, _ in arriba + abajo)
        desc += d + bytes(16 - len(d))
        for _, p in arriba + abajo:
            pats += p
            npat += 1
    blob = desc + pats
    assert ARTE + len(blob) < 0x3A00
    out = os.path.join(AQUI, "out")
    open(os.path.join(out, "arte.bin"), "wb").write(blob)
    open(os.path.join(out, "arte.inc"), "w").write(
        "ARTE\t\tequ 0%04Xh\nARTE_FIN\tequ 0%04Xh\nNPAT\t\tequ %d\n" % (ARTE, ARTE + len(blob), npat))
    zonas(out)
    print("arte: %d patrones, %d bytes" % (npat, len(blob)),
          " ".join("%d:%d+%d" % (f, len(a), len(b)) for f, (a, b) in enumerate(cs)))


if __name__ == "__main__":
    main()
