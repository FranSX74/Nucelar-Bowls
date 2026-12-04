#!/usr/bin/env python3
"""Las salas de Nuclear Bowls leidas como las lee el juego (0xC51A): la lista de 0xA88B, una sala detras de otra
acabadas en 0xFF, y en cada una sus entradas:

    pieza (primer byte < 0xE0): n, X|cuenta, Y|banderas[, extra]  -> la pieza n de la tabla 0x7338, repetida
        `cuenta` veces con un paso (en filas o columnas) que dice el tercer byte; con cuenta 1 y el bit 7 del tercer
        byte, un cuarto byte da la cuenta de verdad
    objeto (primer byte >= 0xE0): tipo|0xE0, Y|dy, X|dx, contador|color, banderas  (5 bytes)

Y los vecinos de cada sala: 4 bytes por sala en 0xE448 (izquierda, derecha, arriba, abajo; 0xCBD1).
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def memoria():
    m = bytearray(0x10000)
    for n, o in (("musica", 0x2000), ("movdec", 0x5BD0), ("mpdbpp", 0xA88B), ("stinpr", 0xDC00)):
        d = open(os.path.join(RAIZ, "work", n + ".raw"), "rb").read()
        m[o:o + len(d)] = d
    return m


def s8(v):
    v &= 7
    return v - 8 if v >= 4 else v


def salas(m=None):
    """[(inicio, fin, [entradas])]; cada entrada ('p', dir, n, x, y, cuenta, paso, vertical) u ('o', dir, ...)."""
    m = m or memoria()
    a = 0xA88B
    out = []
    while True:
        ini = a
        ent = []
        while m[a] != 0xFF:
            b = m[a]
            if b >= 0xE0:
                ent.append(("o", a, b & 0x1F, m[a + 1] & 0xF8, s8(m[a + 1]), m[a + 2] & 0xF8, s8(m[a + 2]),
                            m[a + 3], m[a + 4]))
                a += 5
            else:
                h1, h2 = m[a + 1], m[a + 2]
                cuenta = ((h1 >> 5) & 7 | (8 if h2 & 0x20 else 0)) + 1
                c = h2
                n = 3
                if cuenta == 1 and c & 0x80:
                    cuenta = ((m[a + 3] >> 3) & 7) + 1
                    c &= 0x7F
                    n = 4
                ent.append(("p", a, b, h1 & 0x1F, h2 & 0x1F, cuenta, c & 0x1F, bool(c & 0x80), c & 0x40, n))
                a += n
        out.append((ini, a + 1, ent))
        a += 1
        if a >= 0xC200 or m[a] == 0xFF and m[a + 1] == 0xFF:
            break
    return out


def vecinos(m=None, n=None):
    m = m or memoria()
    return [tuple(m[0xE448 + 4 * i:0xE44C + 4 * i]) for i in range(n)]


if __name__ == "__main__":
    m = memoria()
    s = salas(m)
    print(len(s), "salas; la ultima acaba en 0x%04X" % s[-1][1])
    for i, (a, b, e) in enumerate(s):
        print("%2d 0x%04X-0x%04X piezas %2d objetos %d  vecinos %s" % (
            i, a, b, sum(x[0] == "p" for x in e), sum(x[0] == "o" for x in e), vecinos(m, len(s))[i]))
