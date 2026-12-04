#!/usr/bin/env python3
"""La musica y la voz de Nuclear Bowls, sacadas de la cinta cargada en nuestro emulador (tools/nb_run.py).

La musica: un solo tema de dos canales del PSG (A y B), el mismo en el menu y en las dos pantallas de fin. El juego
engancha 0xDD00 en H.KEYI y en cada interrupcion pone la nota que toca; aqui se deja correr el menu y se apuntan los
registros 0-13 cada vez que sale esa rutina (0xDD76), hasta que el tema acaba (volumen 0xFF: H.KEYI vuelve a ser
ret). Durante la partida no hay musica: los sonidos van por el bit del clic (0xCE99) y no se incluyen.

La voz: la que dice NB2 durante la carga (0xC52C), 0x5A0 bytes a un bit por muestra por el bit del clic del PPI. El
emulador apunta cada cambio de ese bit con su ciclo de reloj (3,58 MHz); de ahi a 44,1 kHz.

Uso: musica.py <carpeta>      -> musica.mp3, voz.mp3 (y voz.wav)
"""
import os
import sys
import wave

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from nb_run import NuclearBowls  # noqa: E402
import psg  # noqa: E402

HZ = 50
RELOJ = 3579545


def cuadros_musica(g=None, tope=6000):
    """Los registros del PSG en cada salida de 0xDD00, desde que el menu pone la musica hasta que acaba."""
    g = g or NuclearBowls()
    if g.pc != 0xE980 and not g.ejecutado:
        g.carga()
    filas = []

    def apunta(g):
        if g.ram_entera()[0xFD9A] == 0xCD:
            filas.append(list(g.maq.psg[:14]))
    g.ganchos[0xDD76] = apunta
    sonaba = False
    for _ in range(tope):
        g.un_cuadro()
        suena = g.ram_entera()[0xFD9A] == 0xCD
        if sonaba and not suena:
            break
        sonaba = sonaba or suena
    del g.ganchos[0xDD76]
    return filas


def voz(g):
    """Muestras de 44,1 kHz de la voz: de los cambios del bit del clic durante la carga."""
    import numpy as np
    c = [x for x in g.clics]
    ini, fin = c[0][0], c[-1][0] + RELOJ // 20
    n = int((fin - ini) * psg.MUESTREO / RELOJ) + 1
    m = np.zeros(n)
    nivel = 0
    j = 0
    for k, (ciclo, bit) in enumerate(c):
        i = int((ciclo - ini) * psg.MUESTREO / RELOJ)
        m[j:i] = nivel
        j, nivel = i, bit
    m[j:] = 0
    m = (m - 0.5) * 2 * 12000
    m[j:] = 0
    return m


def main():
    sal = sys.argv[1] if len(sys.argv) > 1 else "docs/musica"
    os.makedirs(sal, exist_ok=True)
    g = NuclearBowls()
    g.carga()
    v = voz(g)
    psg.a_mp3(v, os.path.join(sal, "voz.mp3"))
    print("voz: %d cambios del bit, %.2f s" % (len(g.clics), len(v) / psg.MUESTREO))
    filas = cuadros_musica(g)
    cuadros = [list(enumerate(f)) for f in filas]
    m = psg.sintetiza(cuadros, hz=HZ)
    psg.a_mp3(m, os.path.join(sal, "musica.mp3"))
    print("musica: %d cuadros (%.1f s)" % (len(filas), len(filas) / HZ))


if __name__ == "__main__":
    main()
