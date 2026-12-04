"""Las reglas escondidas del juego, ejecutando su codigo en el emulador (tools/repaso.py)."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "tools"))
import repaso as R  # noqa: E402


class TestRepaso(unittest.TestCase):
    def test_final_con_el_reactor(self):
        self.assertEqual(R.final(reactor=2, combinacion=0xFF, interruptor=None), (0xFF, 0xEED8))

    def test_final_sin_el_reactor_acaba_la_partida(self):
        self.assertEqual(R.final(reactor=0, combinacion=0xFF, interruptor=None), (0xFF, 0xD7CD))

    def test_cada_interruptor_cambia_su_bit(self):
        self.assertEqual(R.final(reactor=2, combinacion=0x00, interruptor=0)[0], 0x80)

    def test_ascensor_pide_el_objeto_4(self):
        self.assertFalse(R.ascensor(False))
        self.assertTrue(R.ascensor(True))

    def test_municion(self):
        self.assertEqual(R.municion(), 5)

    def test_objeto_6(self):
        self.assertEqual(R.objeto_6(), (0xFF, 9, 1))

    def test_reloj(self):
        v, minuto = R.reloj(1000)
        self.assertTrue(1.5 < v < 2.5, v)


if __name__ == "__main__":
    unittest.main()
