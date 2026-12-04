#!/usr/bin/env python3
"""Las reglas escondidas de Nuclear Bowls, comprobadas ejecutando el propio codigo del juego en el emulador
(tools/nb_run.py): se carga la cinta, se empieza una partida y se prepara a mano lo justo (la sala, donde esta Bowls,
lo que lleva) para llamar a la rutina del juego que decide.

    final(...)        los 8 interruptores de la sala 44 (0xD77B)
    ascensor(...)     subirse al ascensor pide el objeto 4 (0xD6D6)
    municion()        el objeto 7 en la sala 21 da 5 balas (0xD3EC)
    objeto_6()        el objeto 5 en la puerta de la sala 9 hace aparecer el 6 (0xD3A1)
    reloj()           cuantos cuadros dura un minuto del reloj (0xC27F)

Uso: repaso.py  (imprime cada prueba y si se cumple)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from nb_run import NuclearBowls, pulsa  # noqa: E402

FIN = 0x7FFE


def partida():
    """La cinta cargada, el menu, 0 (jugar) y unos cuadros de juego: Bowls en la sala 16."""
    g = NuclearBowls()
    g.carga()
    pulsa(g, ["0"])
    while 0xC25B not in g.ejecutado:
        g.cuadros(1)
        assert g.cuadro < 2000, "el menu no da paso a la partida"
    pulsa(g, [])
    g.cuadros(20)
    return g


def r(g, a):
    return g.ram_entera()[a]


def corre(g, pc, ix=None, hasta=(), tope=3_000_000):
    """Llama a la rutina pc del juego (con IX si se da) y corre hasta que vuelve o llega a una de `hasta`."""
    if ix is not None:
        g.ix = ix
    g._push(FIN)
    g.pc = pc
    n = 0
    while g.pc != FIN and g.pc not in hasta and n < tope:
        g.paso()
        g._interrumpe()
        n += 1
    return g.pc


def ficha(g, n, **campos):
    """Escribe campos de la ficha n (0 = Bowls) en 0xE3A0."""
    pos = {"tipo": 0, "x": 1, "y": 2, "c": 0x0C, "d": 0x0D, "contador": 0x0A}
    for k, v in campos.items():
        g.pon_ram(0xE3A0 + 16 * n + pos[k], [v])


def final(reactor, combinacion=0x7F, interruptor=7):
    """Bowls arriba (Y 0x10) delante del interruptor `interruptor` (X 0x50 + 16 n; None: a la derecha del ultimo,
    X 0xD0, donde se mira si estan todos); la ficha 1 es el tipo 28.
    Devuelve la combinacion despues y a donde salta el juego (0xEED8 el final bueno, 0xD7CD el fin)."""
    g = partida()
    g.pon_ram(0xE94B, [reactor])
    g.pon_ram(0xE91B, [combinacion])
    ficha(g, 0, y=0x10, x=0x50 + 16 * interruptor if interruptor is not None else 0xD0)
    ficha(g, 1, tipo=28, c=0, x=0x58, y=0x00)
    pc = corre(g, 0xD77B, ix=0xE3B0, hasta=(0xEED8, 0xD7CD))
    return r(g, 0xE91B), pc


def ascensor(con_objeto_4):
    """Bowls encima del ascensor (ficha 1, tipo 23) con o sin el objeto 4: va montado (bit 4) o no."""
    g = partida()
    g.pon_ram(0xE94D, [4 if con_objeto_4 else 0xFF, 0xFF, 0xFF])
    ficha(g, 1, tipo=23, x=0x80, y=0x60)
    ficha(g, 0, x=0x80, y=0x60 - 0x20, d=0x01)
    corre(g, 0xD6D6, ix=0xE3B0)
    return bool(r(g, 0xE3AD) & 0x10)


def municion():
    """La puerta de clase 3 (sala 21) con Bowls encima y el objeto 7: las balas."""
    g = partida()
    g.pon_ram(0xE947, [0])
    g.pon_ram(0xE94D, [7, 0xFF, 0xFF])
    ficha(g, 1, tipo=26, contador=3, x=0xA0, y=0x70)
    ficha(g, 0, x=0xA0, y=0x70)
    corre(g, 0xD360, ix=0xE3B0)
    return r(g, 0xE947)


def objeto_6():
    """La puerta de clase 2 (sala 9) con Bowls encima y el objeto 5: donde queda el objeto 6 (0xE962)."""
    g = partida()
    g.pon_ram(0xE911, [9])
    g.pon_ram(0xE94D, [5, 0xFF, 0xFF])
    ficha(g, 1, tipo=26, contador=2, x=0x68, y=0x70)
    ficha(g, 0, x=0x68, y=0x70)
    antes = r(g, 0xE962)
    corre(g, 0xD360, ix=0xE3B0)
    return antes, r(g, 0xE962), r(g, 0xE94C)


def reloj(cuadros=3000):
    """Cuadros de 50 Hz por minuto del reloj: vueltas del bucle (0xC25B) contadas en `cuadros` cuadros."""
    g = partida()
    vueltas = [0]
    g.ganchos[0xC27F] = lambda g: vueltas.__setitem__(0, vueltas[0] + 1)
    g.cuadros(cuadros)
    por_vuelta = cuadros / vueltas[0]
    return por_vuelta, por_vuelta * 4 * 256


def main():
    pruebas = []
    c, pc = final(reactor=2, combinacion=0xFF, interruptor=None)
    pruebas.append(("final: todos encendidos y Bowls a la derecha del ultimo, con el reactor -> FELICIDADES",
                    c == 0xFF and pc == 0xEED8, "combinacion 0x%02X, salta a 0x%04X" % (c, pc)))
    c, pc = final(reactor=0, combinacion=0xFF, interruptor=None)
    pruebas.append(("final: todos los interruptores sin el reactor -> fin de la partida (0xD7CD)",
                    c == 0xFF and pc == 0xD7CD, "combinacion 0x%02X, salta a 0x%04X" % (c, pc)))
    c, pc = final(reactor=2, combinacion=0x00, interruptor=0)
    pruebas.append(("final: cada interruptor cambia su bit (el primero, el bit 7)", c == 0x80, "0x%02X" % c))
    a, b = ascensor(False), ascensor(True)
    pruebas.append(("ascensor: sin el objeto 4 no se sube; con el, si", (a, b) == (False, True), "%s %s" % (a, b)))
    m = municion()
    pruebas.append(("municion: el objeto 7 en la sala 21 da 5 balas", m == 5, str(m)))
    a, b, p = objeto_6()
    pruebas.append(("objeto 6: el 5 en la puerta de la sala 9 lo pone en la sala 9", (a, b, p) == (0xFF, 9, 1),
                    "%d -> %d, puerta %d" % (a, b, p)))
    for t, ok, que in pruebas:
        print("%-80s %s  (%s)" % (t, "SE CUMPLE" if ok else "NO", que))
    v, mi = reloj()
    print("reloj: %.2f cuadros por vuelta del bucle; un minuto del reloj = %.0f cuadros (%.1f s)" % (v, mi, mi / 50))


if __name__ == "__main__":
    main()
