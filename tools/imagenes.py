#!/usr/bin/env python3
"""Las imagenes de la web de Nuclear Bowls. De cada una, la real (1:1, o 2:1 en las hojas) y una reducida.

Desde los datos, con codigo propio (y cotejadas con lo que pinta el juego en tests/test_imagenes.py):
    carga        la pantalla de carga: los 0x3800 bytes de NB1 tal cual van a la VRAM
    sprites      todos los sprites de objeto, cuadro a cuadro, con el tipo y la rutina que los usa
    dibujos      los 143 dibujos de las salas y del marcador (tabla 0x7338): patrones y colores
    fuente       las letras (0xBFD9)
Ejecutando el codigo del juego en el emulador (tools/nb_run.py):
    menu         el menu tal como queda (0xE9BD)
    mapa         las 45 salas, cada una montada por 0xC51A y volcada por 0xC840, colocadas por sus vecinas
    fin_mal / fin_bien   las dos pantallas de fin (0xD7CD, que acaba en 0xEEA8, y 0xEED8)

Uso: imagenes.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import salas as S  # noqa: E402
import datos as D  # noqa: E402
import vdp  # noqa: E402

M = S.memoria()
PALETA = vdp.PALETA


def guarda(im, sal, nombre, reducir=2):
    from PIL import Image
    im.save(os.path.join(sal, nombre + ".png"))
    if reducir > 1:
        im.resize((im.width // reducir, im.height // reducir), Image.NEAREST).save(
            os.path.join(sal, nombre + "_peq.png"))


def color_doble(c):
    """El color de un caracter tal como lo convierte 0xC7ED: tinta con los bits 0-2 y fondo con los 3-5, cada uno por
    su tabla (0xC825, o 0xC82D con el bit 6)."""
    t = 0xC82D if c & 0x40 else 0xC825
    return M[t + (c & 7)], M[t + ((c >> 3) & 7)]


def pinta_dibujo(n):
    """El dibujo n de la tabla 0x7338 como lista de filas de colores (indices de la paleta), sin voltear.
    Los compuestos se montan con sus partes. Devuelve (ancho_px, alto_px, filas)."""
    p = M[0x7338 + 2 * n] | M[0x7339 + 2 * n] << 8
    if M[p + 1] & 0x80:
        partes = [(0, 0, M[p])]
        a = p + 1
        x = y = 0
        while True:
            off = M[a]
            x += S.s8(off)
            y += S.s8(off >> 3)
            partes.append((x, y, M[a + 1]))
            a += 2
            if off & 0x40:
                break
        piezas = [(x, y, pinta_dibujo(k)) for x, y, k in partes]
        x0 = min(x for x, _, _ in piezas)
        y0 = min(y for _, y, _ in piezas)
        an = max((x - x0) * 8 + d[0] for x, _, d in piezas)
        al = max((y - y0) * 8 + d[1] for _, y, d in piezas)
        filas = [[None] * an for _ in range(al)]
        for x, y, (w, h, f) in piezas:
            for j in range(h):
                for i in range(w):
                    if f[j][i] is not None:
                        filas[(y - y0) * 8 + j][(x - x0) * 8 + i] = f[j][i]
        return an, al, filas
    al, an = M[p], M[p + 1]          # alto y ancho en caracteres (0xC697: C = alto, B = ancho)
    pat = p + 2
    col = pat + an * al * 8
    filas = []
    for y in range(al * 8):
        fila = []
        for cx in range(an):
            b = M[pat + y * an + cx]
            c = M[col] & 0x7F if M[col] & 0x80 else M[col + (y // 8) * an + cx]
            tinta, fondo = color_doble(c)
            for bit in range(8):
                fila.append(tinta if b >> (7 - bit) & 1 else fondo)
        filas.append(fila)
    return an * 8, al * 8, filas


def lienzo(w, h, fondo=1):
    from PIL import Image
    im = Image.new("P", (w, h), fondo)
    pal = []
    for c in PALETA:
        pal += list(c)
    im.putpalette(pal + [0] * (768 - len(pal)))
    return im


def texto(im, x, y, s, color=15):
    """Escribe s con la fuente del juego (0xBED9 + 8 x letra; las minusculas como mayusculas)."""
    for k, ch in enumerate(s.upper()):
        o = ord(ch)
        if ch == " " or not (0x2C <= o <= 0x5A):
            continue
        for j in range(8):
            b = M[0xBED9 + 8 * o + j]
            for i in range(8):
                if b >> (7 - i) & 1:
                    im.putpixel((x + 8 * k + i, y + j), color)


def hoja_dibujos():
    n = 143
    col = 8
    celda_w, celda_h = 8 * 8, 8 * 6
    filas = (n + col - 1) // col
    im = lienzo(col * (celda_w + 8) + 8, filas * (celda_h + 18) + 8)
    for k in range(n):
        w, h, f = pinta_dibujo(k)
        cx = 8 + (k % col) * (celda_w + 8)
        cy = 8 + (k // col) * (celda_h + 18)
        texto(im, cx, cy, "%02X" % k, 15)
        for y in range(min(h, celda_h)):
            for x in range(min(w, celda_w)):
                c = f[y][x]
                if c:
                    im.putpixel((cx + x, cy + 10 + y), c)
    return im


def sprites():
    """[(tipo, rutina, base, cuadros, ancho, alto)] de todos los objetos con dibujo."""
    out = []
    for a, b, t, c, an, al, bw in D.sprites_tipos():
        h = M[0xCF7E + 2 * t] | M[0xCF7F + 2 * t] << 8
        out.append((t, h, a, c, an, al))
    out += [(0, 0xC8C5, 0x7098, 9, 16, 32), (22, 0xD44F, 0x7038, 1, 16, 16), (23, 0xD5BC, 0x7068, 1, 16, 24),
            (24, 0xD237, 0x7058, 1, 16, 8), (27, 0xD4A4, 0x6F78, 2, 24, 32)]
    return sorted(out)


def hoja_sprites():
    lista = sprites()
    im = lienzo(8 + 200 + 10 * 28, 8 + len(lista) * 40)
    for r, (t, h, base, cuadros, an, al) in enumerate(lista):
        y0 = 8 + r * 40
        texto(im, 8, y0, "TIPO %d" % t, 11)
        texto(im, 8, y0 + 12, "%04X" % h, 7)
        bw = an // 8
        for f in range(cuadros):
            a = base + f * bw * al
            for y in range(al):
                for x in range(an):
                    if M[a + y * bw + x // 8] >> (7 - x % 8) & 1:
                        im.putpixel((8 + 200 + f * 28 + x, y0 + y), 15)
    return im


def hoja_fuente():
    im = lienzo(8 + 16 * 10, 8 + 4 * 12)
    for k, o in enumerate(range(0x20, 0x5B)):
        for j in range(8):
            b = M[0xBED9 + 8 * o + j]
            for i in range(8):
                if b >> (7 - i) & 1:
                    im.putpixel((8 + (k % 16) * 10 + i, 8 + (k // 16) * 12 + j), 15)
    return im


def carga():
    d = open(os.path.join(S.RAIZ, "work", "nb1.raw"), "rb").read()[:0x3800]
    vram = bytes(d) + bytes(0x800)
    return vdp.imagen(vram, bytes([0x02, 0xE0, 0x06, 0xFF, 0x03, 0x36, 0x07, 0x01]), escala=1)


def emulador():
    from nb_run import NuclearBowls, pulsa
    g = NuclearBowls()
    g.carga()
    g.cuadros(150)
    menu = vdp.imagen(bytes(g.vdp.vram), bytes(g.vdp.regs), escala=1)
    pulsa(g, ["0"])
    while 0xC25B not in g.ejecutado:
        g.cuadros(1)
    pulsa(g, [])
    g.cuadros(20)
    return g, menu


def sala(g, n):
    """La sala n montada y volcada por el codigo del juego (sin objetos); la zona de juego, 256x160."""
    g.pon_ram(0xE911, [n])
    g.llama(0xC891)
    g.a, g.f = n, 1
    g._push(0x7FFE)
    g.pc = 0xC51A
    while g.pc != 0x7FFE:
        g.paso()
    g.llama(0xC840)
    return vdp.imagen(bytes(g.vdp.vram), bytes(g.vdp.regs), escala=1).crop((0, 32, 256, 192))


def posiciones():
    v = S.vecinos(None, 46)
    pos = {1: (0, 0)}
    cola = [1]
    dirs = [(-1, 0), (1, 0), (0, -1), (0, 1)]
    while cola:
        n = cola.pop(0)
        for k, m in enumerate(v[n]):
            if m and m not in pos:
                pos[m] = (pos[n][0] + dirs[k][0], pos[n][1] + dirs[k][1])
                cola.append(m)
    x0 = min(p[0] for p in pos.values())
    y0 = min(p[1] for p in pos.values())
    return {n: (x - x0, y - y0) for n, (x, y) in pos.items()}


def mapa(g):
    from PIL import Image
    pos = posiciones()
    w = max(p[0] for p in pos.values()) + 1
    h = max(p[1] for p in pos.values()) + 1
    im = Image.new("RGB", (w * 260, h * 164), (24, 24, 24))
    for n in range(1, 46):
        s = sala(g, n).convert("RGB")
        x, y = pos[n]
        im.paste(s, (x * 260 + 2, y * 164 + 2))
    return im


def fin(g, rutina):
    g.llama(0xC891)
    g.llama(0xC840)
    g._push(0x7FFE)
    g.pc = rutina
    while g.pc != 0x009F:          # hasta que espera la tecla (CHGET)
        g.paso()
        g._interrumpe()
    return vdp.imagen(bytes(g.vdp.vram), bytes(g.vdp.regs), escala=1)


def main():
    sal = sys.argv[1] if len(sys.argv) > 1 else "docs/imagenes"
    os.makedirs(sal, exist_ok=True)
    guarda(carga(), sal, "carga")
    guarda(hoja_sprites().resize, sal, "sprites") if False else None
    hs = hoja_sprites()
    guarda(hs.resize((hs.width * 2, hs.height * 2)), sal, "sprites")
    hd = hoja_dibujos()
    guarda(hd.resize((hd.width * 2, hd.height * 2)), sal, "dibujos")
    hf = hoja_fuente()
    guarda(hf.resize((hf.width * 2, hf.height * 2)), sal, "fuente", reducir=1)
    g, menu = emulador()
    guarda(menu, sal, "menu", reducir=1)
    guarda(mapa(g), sal, "mapa", reducir=3)
    s16 = sala(g, 16)
    guarda(s16, sal, "sala_16", reducir=1)
    guarda(fin(g, 0xD7CD), sal, "fin_mal", reducir=1)
    g2, _ = emulador()
    guarda(fin(g2, 0xEED8), sal, "fin_bien", reducir=1)
    print("hecho")


if __name__ == "__main__":
    main()
