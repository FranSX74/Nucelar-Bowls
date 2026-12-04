#!/usr/bin/env python3
"""Monta la cinta con lo que dan los listados ensamblados y comprueba que sale la original, byte a byte.

La cinta: los metadatos del volcado y los parametros de cada bloque KCS (src/cinta.json, tal cual), el cargador en
BASIC guardado como texto (src/cargador.bas: cabecera de 10 veces 0xEA y "NBOWLS", el texto con CR LF y relleno de
0x1A hasta 512 bytes, en dos bloques) y los ocho BIN: cada uno con su cabecera de cinta (10 veces 0xD0 y el nombre),
y sus datos con la cabecera del BIN (carga, fin, arranque) delante de lo que da su listado (work/<m>.bin).
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SHA = "5d806a966eee158ade85138bd282d3e581095d1285df87fda80e1a591ae1a3fb"
# (modulo, nombre en la cinta, carga, fin, arranque)
BIN = [("nb1", "NB1   ", 0x9088, 0xD4E4, 0xCF6C), ("nb2", "NB2   ", 0xC52C, 0xC54F, 0xC52C),
       ("nb3", "NB3   ", 0x8700, 0x8770, 0x8700), ("musica", "NBMUSC", 0x8800, 0x9900, 0x8800),
       ("movdec", "MOVDEC", 0x8800, 0xD4BA, 0x8800), ("mpdbpp", "MPDBPP", 0x8800, 0xB985, 0x8800),
       ("stinpr", "STINPR", 0x8800, 0x9D00, 0x8800), ("nb4", "NB4   ", 0xF97F, 0xF9DF, 0xF97F)]


def w(f):
    return open(os.path.join(RAIZ, "work", f), "rb").read()


def monta():
    man = json.load(open(os.path.join(RAIZ, "src", "cinta.json")))
    bas = open(os.path.join(RAIZ, "src", "cargador.bas"), encoding="ascii").read().replace("\n", "\r\n").encode()
    bas += b"\x1a" * (512 - len(bas))
    datos = [bytes([0xEA] * 10) + b"NBOWLS", bas[:256], bas[256:]]
    for m, nombre, c, f, e in BIN:
        d = w(m + ".bin")
        assert len(d) == f - c + 1, m
        datos += [bytes([0xD0] * 10) + nombre.encode(), struct.pack("<HHH", c, f, e) + d]
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    i = 0
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        pay = b""
        if b.get("data"):
            pay = datos[i]
            i += 1
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head + pay
    return bytes(out)


def main():
    t = monta()
    h = hashlib.sha256(t).hexdigest()
    ok = h == SHA
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if ok else "DISTINTA"))
    sys.exit(0 if ok else 1)


main()
