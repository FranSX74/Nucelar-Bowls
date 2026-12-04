"""Las imagenes dibujadas con codigo propio son las que pinta el juego: cada dibujo de la tabla 0x7338 se pinta con
la rutina del juego (0xC680) en el bufer vacio y se compara con tools/imagenes.py, patron y color de cada caracter;
y la pantalla de carga sale de los bytes de NB1 igual que la deja NB1 en la VRAM."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import imagenes as I  # noqa: E402
from nb_run import NuclearBowls  # noqa: E402


class TestImagenes(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        g = NuclearBowls()
        g.carga()
        g.cuadros(5)                                   # el juego pone la RAM en la pagina 1 (0xE9B7)
        cls.g = g

    def test_los_dibujos_son_los_del_juego(self):
        g = self.g
        g.pon_ram(0xFD9A, [0xC9])                      # sin musica: nada mas toca el bufer
        for n in range(143):
            p = I.M[0x7338 + 2 * n] | I.M[0x7339 + 2 * n] << 8
            if I.M[p + 1] & 0x80:
                continue                               # compuestos: sus partes ya salen sueltas
            for a in range(0x4000, 0x5A80):
                g.pon_ram(a, [0])
            g.iy = 0
            g.d, g.e = 0, 0
            g.a = n
            g.llama(0xC680)
            ram = g.ram_entera()
            w, h, filas = I.pinta_dibujo(n)
            for y in range(h):
                for cx in range(w // 8):
                    b = ram[0x4280 + y * 32 + cx]
                    tinta, fondo = I.color_doble(ram[0x4000 + (y // 8) * 32 + cx] & 0x7F)
                    for bit in range(8):
                        esperado = tinta if b >> (7 - bit) & 1 else fondo
                        self.assertEqual(filas[y][cx * 8 + bit], esperado, "dibujo %d (%d,%d)" % (n, cx, y))

    def test_la_pantalla_de_carga(self):
        g = NuclearBowls()
        g.bload("08_NB1.bin")
        g.llama(0xCF6C)
        d = open(os.path.join(RAIZ, "work", "nb1.raw"), "rb").read()[:0x3800]
        self.assertEqual(bytes(g.vdp.vram[:0x3800]), d)


if __name__ == "__main__":
    unittest.main()
