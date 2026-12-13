#!/usr/bin/env python3
"""Compresor ZX0 (formato v2, el de dzx0_standard.asm de Einar Saukas) en Python, y un descompresor para la prueba.
Uso: zx0.py entrada salida
La division en literales y copias sale de una busqueda del camino mas corto (en bits) por la entrada. No es el
optimo de zx0 (no sigue el ultimo desplazamiento en la busqueda), pero el descompresor es el mismo."""
import sys

MAX_LIT = 256          # el literal mas largo que se prueba
MAX_CAND = 48          # los sitios anteriores que se miran por cada posicion
MAX_DIST = 32640       # el desplazamiento mas largo del formato


def elias_bits(n):
    return 2 * n.bit_length() - 1


class Escritor:
    def __init__(self):
        self.out = bytearray()
        self.pos_bits = -1
        self.mask = 0

    def bit(self, b):
        if not self.mask:
            self.pos_bits = len(self.out)
            self.out.append(0)
            self.mask = 0x80
        if b:
            self.out[self.pos_bits] |= self.mask
        self.mask >>= 1

    def elias(self, n, invertido=False, salta_primero=False):
        k = n.bit_length() - 1
        bits = []
        for i in range(k - 1, -1, -1):
            bits.append(0)
            b = (n >> i) & 1
            bits.append(b ^ 1 if invertido else b)
        bits.append(1)
        for b in bits[1:] if salta_primero else bits:
            self.bit(b)
        return bits[0]


def comprime(d):
    n = len(d)
    INF = float("inf")
    # coste[i][s]: bits hasta i; s = 0 tras literales, s = 1 tras copia
    coste = [[INF, INF] for _ in range(n + 1)]
    paso = [[None, None] for _ in range(n + 1)]
    coste[0][1] = 0                          # al empezar solo vale un literal, y sin bit de tipo
    cadenas = {}
    previos = [None] * n
    for i in range(n - 1):
        k = d[i:i + 2]
        previos[i] = cadenas.get(k)
        cadenas[k] = i
    for i in range(n):
        base = coste[i][1]
        if base < INF:                       # literales desde i
            extra = 0 if i == 0 else 1
            for L in range(1, n - i + 1):
                if L > MAX_LIT and coste[i + L][0] < INF:
                    break                    # mas alla, solo si no hay otro camino
                c = base + extra + elias_bits(L) + 8 * L
                if c < coste[i + L][0]:
                    coste[i + L][0] = c
                    paso[i + L][0] = ("L", i, 1, L)
        mejor = min(coste[i])
        if mejor == INF or i == 0:
            continue
        s_desde = 0 if coste[i][0] <= coste[i][1] else 1
        # copias desde un desplazamiento nuevo
        j, vistos = previos[i] if i + 1 < n else None, 0
        while j is not None and vistos < MAX_CAND and i - j <= MAX_DIST:
            dist = i - j
            m = ((dist - 1) >> 7) + 1
            lon = 0
            while i + lon < n and d[j + lon] == d[i + lon]:
                lon += 1
            if lon >= 2:
                fijo = mejor + 1 + elias_bits(m) + 8 - 1
                for L in list(range(2, min(lon, 32) + 1)) + ([lon] if lon > 32 else []):
                    c = fijo + elias_bits(L - 1)
                    if c < coste[i + L][1]:
                        coste[i + L][1] = c
                        paso[i + L][1] = ("N", i, s_desde, L, dist)
            j = previos[j]
            vistos += 1
    # el camino, al reves
    ops, i, s = [], n, 0 if coste[n][0] <= coste[n][1] else 1
    while i > 0:
        p = paso[i][s]
        ops.append(p)
        i, s = p[1], p[2]
    ops.reverse()
    # la salida
    w = Escritor()
    ultimo, tras_literal = 1, False
    for k, op in enumerate(ops):
        if op[0] == "L":
            if k:
                w.bit(0)                     # tras una copia: literales
            L = op[3]
            w.elias(L)
            i = op[1]
            w.out += d[i:i + L]
            tras_literal = True
        else:
            L, dist = op[3], op[4]
            if tras_literal and dist == ultimo:
                w.bit(0)                     # el mismo desplazamiento
                w.elias(L)
            else:
                w.bit(1)
                m = ((dist - 1) >> 7) + 1
                w.elias(m, invertido=True)
                lsb = (127 - ((dist - 1) & 127)) << 1
                b0 = w_primero(L - 1)
                w.out.append(lsb | b0)
                w.elias(L - 1, salta_primero=True)
            ultimo, tras_literal = dist, False
    w.bit(1)                                 # el final: desplazamiento nuevo con MSB 256
    w.elias(256, invertido=True)
    return bytes(w.out)


def w_primero(n):
    return 1 if n == 1 else 0


def descomprime(s):
    """Lo mismo que dzx0_standard, paso a paso."""
    out = bytearray()
    p = [0]
    st = {"a": 0x80}

    def bit():
        a = st["a"] << 1
        c = a >> 8
        a &= 0xFF
        if a == 0:
            a = (s[p[0]] << 1) | c
            p[0] += 1
            c = a >> 8
            a &= 0xFF
        st["a"] = a
        return c

    def elias(v=1):
        while not bit():
            v = (v << 1) | bit()
        return v

    ultimo = 1
    while True:
        L = elias()
        out += s[p[0]:p[0] + L]
        p[0] += L
        if not bit():
            L = elias()
            for _ in range(L):
                out.append(out[-ultimo])
            if not bit():
                continue
        while True:                          # desplazamiento nuevo
            m_inv = elias()
            k = m_inv.bit_length() - 1
            m = (1 << k) | ((~m_inv) & ((1 << k) - 1))
            if m == 256:
                return bytes(out)
            lsb = s[p[0]]
            p[0] += 1
            ultimo = m * 128 - (lsb >> 1)
            L = 1 if lsb & 1 else _backtrack(bit)
            L += 1
            for _ in range(L):
                out.append(out[-ultimo])
            if bit():
                continue
            break


def _backtrack(bit):
    v = 1
    v = (v << 1) | bit()
    while not bit():
        v = (v << 1) | bit()
    return v


def main():
    d = open(sys.argv[1], "rb").read()
    c = comprime(d)
    assert descomprime(c) == d, "zx0: la prueba de descompresion falla"
    open(sys.argv[2], "wb").write(c)
    print("zx0: %s %d -> %d bytes" % (sys.argv[1], len(d), len(c)))


if __name__ == "__main__":
    main()
