#!/usr/bin/env python3
"""La musica de nuestro emulador contra la de openMSX, registro a registro y cuadro a cuadro.

tools/omsx_psg.tcl apunta en openMSX (Philips VG-8020, la cinta con RUN"CAS:") los registros 0-13 del PSG cada vez
que sale la rutina de la musica (0xDD76) con H.KEYI enganchado; tools/musica.py hace lo mismo con la cinta en
nuestro emulador. Se cotejan los registros de la musica (0-3 tono de A y B, 7 mezclador, 8-9 volumen) desde el
principio.

Uso: coteja_psg.py <omsx_psg.txt>      (sale con error si algun cuadro difiere)
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import musica  # noqa: E402

REGS = (0, 1, 2, 3, 7, 8, 9)


def main():
    o = [list(map(int, ln.split()[1:])) for ln in open(sys.argv[1])]
    n = musica.cuadros_musica()
    k = min(len(o), len(n))
    mal = [i for i in range(k) if [o[i][r] for r in REGS] != [n[i][r] for r in REGS]]
    print("openMSX %d cuadros, nuestro %d; cotejados %d: %d distintos" % (len(o), len(n), k, len(mal)))
    for i in mal[:10]:
        print("  cuadro %d: openMSX %s  nuestro %s" % (i, [o[i][r] for r in REGS], [n[i][r] for r in REGS]))
    sys.exit(1 if mal else 0)


if __name__ == "__main__":
    main()
