"""Lo que tiene que cumplir el desensamblado: cada listado da su fichero, la cinta sale identica, no queda un byte
sin explicar ni un dato leido como codigo, los comentarios llegan al 40 % sin rutinas flojas, todo lo que se ejecuta
jugando esta trazado, y el emulador carga la cinta como el MSX: la memoria del juego es la de los ficheros y el
menu aparece."""
import glob
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
MODULOS = ("nb1", "nb2", "nb3", "musica", "movdec", "mpdbpp", "stinpr", "nb4")
CON_CODIGO = ("nb1", "nb2", "nb3", "nb4", "mpdbpp", "stinpr")


def py(*a):
    return subprocess.run([sys.executable] + list(a), cwd=RAIZ, capture_output=True, text=True)


class TestCinta(unittest.TestCase):
    def test_cada_listado_da_su_fichero(self):
        for m in MODULOS:
            out = os.path.join(RAIZ, "work", "test_%s.bin" % m)
            r = subprocess.run(["pasmo", "--bin", os.path.join(RAIZ, "src", m + ".asm"), out], capture_output=True)
            self.assertEqual(r.returncode, 0, m)
            self.assertEqual(open(out, "rb").read(), open(os.path.join(RAIZ, "work", m + ".raw"), "rb").read(), m)

    def test_la_cinta_sale_identica(self):
        for m in MODULOS:
            subprocess.run(["pasmo", "--bin", os.path.join(RAIZ, "src", m + ".asm"),
                            os.path.join(RAIZ, "work", m + ".bin")], capture_output=True)
        r = py("tools/monta_cinta.py")
        self.assertEqual(r.returncode, 0, r.stdout)
        self.assertIn("IDENTICA", r.stdout)

    def test_ni_un_byte_sin_explicar(self):
        r = py("tools/presupuesto.py", "work", "src")
        self.assertEqual(r.returncode, 0, r.stdout)
        self.assertIn("ni un byte sin explicar", r.stdout)

    def test_ningun_dato_como_codigo(self):
        r = py("tools/check_datos_como_codigo.py", "work", "src")
        self.assertEqual(r.returncode, 0, r.stdout)

    def test_densidad_y_cero_flojas(self):
        for m in CON_CODIGO:
            r = py("tools/densidad.py", os.path.join("src", m + ".asm"))
            flojas = int(re.search(r"(\d+) rutinas por debajo", r.stdout).group(1))
            dens = float(re.search(r"comentarios, ([\d.]+) %", r.stdout).group(1))
            self.assertEqual(flojas, 0, m)
            self.assertGreaterEqual(dens, 40.0, m)

    def test_comentarios_en_su_sitio(self):
        for m in CON_CODIGO:
            r = py("tools/valida_c.py", os.path.join("src", m + ".asm"), os.path.join("src", m + ".notes"))
            self.assertIn("0 fuera de sitio, 0 repetidos", r.stdout, m)

    def test_lo_ejecutado_esta_trazado(self):
        cob = sorted(glob.glob(os.path.join(RAIZ, "work", "cob_*.json")))
        if not cob:
            self.skipTest("sin partidas (tools/cobertura.py)")
        r = py("tools/semillas.py", *cob)
        self.assertIn("ejecutadas fuera del trazado: 0", r.stdout)

    def test_el_emulador_deja_la_memoria_de_los_ficheros(self):
        from nb_run import NuclearBowls
        import salas
        g = NuclearBowls()
        g.carga()
        self.assertEqual(g.pc, 0xE980)
        ram = g.ram_entera()
        m = salas.memoria()
        # cada fichero en su sitio, salvo los bytes que NB4 no copia (el primero de MOVDEC y de MPDBPP, los dos
        # ultimos de STINPR y el ultimo de la musica)
        self.assertEqual(ram[0x2000:0x3100], m[0x2000:0x3100])
        self.assertEqual(ram[0x5BD1:0xA88B], m[0x5BD1:0xA88B])
        self.assertEqual(ram[0xA88C:0xDA11], m[0xA88C:0xDA11])
        self.assertEqual(ram[0xDC00:0xF0FF], m[0xDC00:0xF0FF])
        self.assertEqual(set(ram[0x0000:0x2000]), {0})
        self.assertEqual(set(ram[0x3100:0x5BD0]), {0})

    def test_el_menu_aparece(self):
        from nb_run import NuclearBowls
        g = NuclearBowls()
        g.carga()
        g.cuadros(100)
        self.assertIn(0xEB8B, g.ejecutado)          # el bucle del menu
        self.assertEqual(g.ram_entera()[0xFD9A], 0xCD)    # con la musica enganchada


if __name__ == "__main__":
    unittest.main()
