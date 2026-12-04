#!/usr/bin/env python3
"""De los ficheros de la cinta (extracted/, de tools/tsx_parse.py) a los binarios de cada modulo, en work/.

Cada BIN se desensambla en la direccion donde se EJECUTA, no donde lo deja el BLOAD:

    work/basic.raw     el cargador en BASIC, guardado como texto (los dos bloques de 256 bytes)
    work/nb1.raw       0x9088  la pantalla de carga, su volcado a la VRAM (0xCF6C) y la voz
    work/nb2.raw       0xC52C  la rutina que dice la voz
    work/nb3.raw       0x8700  busca la RAM de la pagina 0 y copia la musica y MOVDEC alli
    work/musica.raw    0x2000  NBMUSC: la copia 0x8732 la pone en 0x0000 y NB4 en 0x2000
    work/movdec.raw    0x5BD0  MOVDEC: 0x8748 la pone en 0x1200 y NB4 en 0x5BD0
    work/mpdbpp.raw    0xA88B  MPDBPP: NB4 la sube de 0x8800 a 0xA88B (su primer byte no llega)
    work/stinpr.raw    0xDC00  STINPR: el BLOAD lo deja en 0xC000 y NB4 en 0xDC00 (sus dos ultimos bytes no llegan)
    work/nb4.raw       0xF97F  el que lo coloca todo y salta al juego (0xE980)

Sin la cabecera de 6 bytes de cada BIN (carga, fin, arranque), que va aparte en el montaje de la cinta.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MODULOS = [("nb1", "08_NB1.bin", 0x9088), ("nb2", "10_NB2.bin", 0xC52C), ("nb3", "12_NB3.bin", 0x8700),
           ("musica", "14_NBMUSC.bin", 0x2000), ("movdec", "16_MOVDEC.bin", 0x5BD0),
           ("mpdbpp", "18_MPDBPP.bin", 0xA88B), ("stinpr", "20_STINPR.bin", 0xDC00), ("nb4", "22_NB4.bin", 0xF97F)]


def main():
    e = os.path.join(RAIZ, "extracted")
    w = os.path.join(RAIZ, "work")
    os.makedirs(w, exist_ok=True)
    bas = open(os.path.join(e, "05_NBOWLS.ascii"), "rb").read() + open(os.path.join(e, "06_raw_4b.bin"), "rb").read()
    open(os.path.join(w, "basic.raw"), "wb").write(bas)
    for m, f, org in MODULOS:
        d = open(os.path.join(e, f), "rb").read()
        c, fin = d[0] | d[1] << 8, d[2] | d[3] << 8
        assert len(d) - 6 == fin - c + 1, m
        open(os.path.join(w, m + ".raw"), "wb").write(d[6:])


if __name__ == "__main__":
    main()
