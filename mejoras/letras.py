#!/usr/bin/env python3
"""Las letras grandes del menu (16 de alto, como las de 1 TECLADO / 2 JOYSTICK / 0 JUGAR).
letras.py borrador -> arte/letras_menu.png: las letras sacadas del dibujo original (MPDBPP 0xBC95) mas F, N, M y P
                      nuevas, en casillas de 16x16 (x = 4 + 20 n, y = 4), blanco sobre negro, para retocar en Pinta.
letras.py          -> out/opciones.bin: las opciones (4 palabras de 2 filas x 10 caracteres) con FACIL, NORMAL,
                      DIFICIL y EPICO, a partir de arte/letras_menu.png. Lo mete build.py en MPDBPP (0xBC98)."""
import os, sys
from PIL import Image
AQUI = os.path.dirname(os.path.abspath(__file__))
ORDEN = "ACDEILORFNMP"
PALABRAS = ["FACIL", "NORMAL", "DIFICIL", "EPICO"]
PNG = os.path.join(AQUI, "arte", "letras_menu.png")

NUEVAS = {
"F": """
.....#...
.....##..
..#####..
..#####..
..##.....
.....#...
.....##..
..#####..
..#####..
..##.....
..##.....
..##.....
####.....
.###.....""",
"P": """
......#...
.......#..
..###..##.
..###..##.
..##...##.
.......##.
......###.
.......#..
..###.....
..###.....
..##......
..##......
####......
.###......""",
"N": """
..#......#.
..##.....##
..###....##
..####...##
..##.##..##
..##..##.##
..##...####
..##....###
..##.....##
..##.....##
..##.....##
..##.....##
####...####
.###....###""",
"M": """
..#.......#.
..##......##
..###....###
..####..####
..##.####.##
..##..##..##
..##......##
..##......##
..##......##
..##......##
..##......##
..##......##
####....####
.###.....###""",
}
# de donde salen las del dibujo original: (fila de la opcion, primera columna, ultima + 1)
VIEJAS = {"E": (0, 24, 32), "C": (0, 33, 43), "L": (0, 44, 53), "A": (0, 54, 67), "D": (0, 68, 78), "O": (0, 79, 88),
          "I": (1, 70, 78), "R": (2, 59, 68)}


def original():
    sys.path.insert(0, AQUI)
    mp = open(os.path.join(AQUI, "out", "orig", "mpdbpp.bin"), "rb").read()
    M = lambda a: mp[a - 0xA88B]
    c = M(0xBC96)
    return lambda x, y: (M(0xBC98 + y * c + x // 8) >> (7 - x % 8)) & 1


def borrador():
    px = original()
    im = Image.new("RGB", (4 + 20 * len(ORDEN), 24), (0, 0, 0))
    for n, l in enumerate(ORDEN):
        x0 = 4 + 20 * n
        if l in VIEJAS:
            o, a, b = VIEJAS[l]
            for y in range(16):
                for x in range(a, b):
                    if px(x, o * 16 + y):
                        im.putpixel((x0 + x - a, 4 + y), (255, 255, 255))
        else:
            for y, f in enumerate(NUEVAS[l].strip("\n").splitlines()):
                for x, ch in enumerate(f):
                    if ch == "#":
                        im.putpixel((x0 + x, 4 + y), (255, 255, 255))
    im.save(PNG)
    print(PNG)


def letras():
    im = Image.open(PNG).convert("RGB")
    g = {}
    for n, l in enumerate(ORDEN):
        x0 = 4 + 20 * n
        on = {(x, y) for x in range(16) for y in range(16) if sum(im.getpixel((x0 + x, 4 + y))) > 384}
        ancho = max(x for x, y in on) + 1 if on else 4
        g[l] = (ancho, on)
    return g


def opciones():
    """out/opciones.bin: 4 palabras de 2 filas de 10 caracteres, cada caracter con sus 8 lineas seguidas (como las
    pinta OPCIONES, STINPR: una fila de caracteres con un LDIRVM). La letra empieza en la linea 1 de las 16."""
    g = letras()
    out = bytearray()
    vista = Image.new("RGB", (80, 64 + 3 * 16))
    for k, p in enumerate(PALABRAS):
        pal = [[0] * 80 for _ in range(16)]
        x = 0
        for l in p:
            ancho, on = g[l]
            for a, b in on:
                pal[1 + b][x + a] = 1
            x += ancho + 1
        assert x <= 81, p
        for r in range(2):
            for c in range(10):
                for l in range(8):
                    out.append(sum(pal[r * 8 + l][c * 8 + i] << (7 - i) for i in range(8)))
        for y in range(16):
            for x in range(80):
                if pal[y][x]:
                    vista.putpixel((x, 32 * k + y), (255, 85, 84) if k == 1 else (201, 91, 186))
    assert len(out) == 640
    open(os.path.join(AQUI, "out", "opciones.bin"), "wb").write(out)
    os.makedirs(os.path.join(AQUI, "out", "cot"), exist_ok=True)
    vista.resize((320, 4 * vista.height), Image.NEAREST).save(os.path.join(AQUI, "out", "cot", "opciones_vista.png"))


if __name__ == "__main__":
    if "borrador" in sys.argv[1:]:
        borrador()
    else:
        opciones()
