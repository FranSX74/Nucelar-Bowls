#!/usr/bin/env python3
"""Los GIF de la web, jugados en nuestro emulador (tools/nb_run.py) con la cinta cargada y teclas de verdad. El ritmo
es el del MSX: el emulador cuenta ciclos y el coste de cada paso del bucle coincide con openMSX dentro del 1 %
(tools/coteja_vram.py). Una imagen cada 2 cuadros de 50 Hz (40 ms).

    partida   desde que empieza: Bowls anda a la derecha saltando, pasa a la sala 17 y alli le matan los rombos
    menu      el menu cuando acaba la musica: el camion se pone en marcha (0xEC84)

Uso: gifs.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from nb_run import NuclearBowls, pulsa  # noqa: E402
import vdp  # noqa: E402

CADA = 2


def foto(g):
    return vdp.imagen(bytes(g.vdp.vram), bytes(g.vdp.regs), escala=1).convert("RGB")


def guarda(fotos, ruta):
    fotos[0].save(ruta, save_all=True, append_images=fotos[1:], duration=20 * CADA, loop=0, optimize=True)


def partida(cuadros=560):
    g = NuclearBowls()
    g.carga()
    pulsa(g, ["0"])
    while 0xC25B not in g.ejecutado:
        g.cuadros(1)
    fotos = []
    for i in range(cuadros):
        pulsa(g, ["der", "arriba"] if i % 40 < 3 else ["der"])
        g.un_cuadro()
        if i % CADA == 0:
            fotos.append(foto(g))
    return fotos


def menu(cuadros=400):
    g = NuclearBowls()
    g.carga()
    while not (0xEB8B in g.ejecutado and g.ram_entera()[0xFD9A] == 0xC9):
        g.cuadros(10)
    fotos = []
    for i in range(cuadros):
        g.un_cuadro()
        if i % CADA == 0:
            fotos.append(foto(g))
    return fotos


def main():
    sal = sys.argv[1] if len(sys.argv) > 1 else "docs/imagenes"
    os.makedirs(sal, exist_ok=True)
    guarda(partida(), os.path.join(sal, "partida.gif"))
    guarda(menu(), os.path.join(sal, "menu.gif"))
    print("hecho")


if __name__ == "__main__":
    main()
