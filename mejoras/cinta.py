#!/usr/bin/env python3
"""La cinta del juego mejorado, en TSX (como la original, con sus bloques KCS) y en CAS, con los ocho modulos que
ensambla build.py en mejoras/out/."""
import json, os, struct
AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
BIN = [("nb1", "NB1   ", 0x9088, 0xD4E4, 0xCF6C), ("nb2", "NB2   ", 0xC52C, 0xC54F, 0xC52C),
       ("nb3", "NB3   ", 0x8700, 0x8770, 0x8700), ("musica", "NBMUSC", 0x8800, 0x9900, 0x8800),
       ("movdec", "MOVDEC", 0x8800, 0xD4BA, 0x8800), ("mpdbpp", "MPDBPP", 0x8800, 0xB985, 0x8800),
       ("stinpr", "STINPR", 0x8800, 0x9E3F, 0x8800), ("nb4", "NB4   ", 0xF97F, 0xF9E2, 0xF97F)]
# MEJORA: NBSPR (las capas de color de Bowls) va detras de la musica, con su linea 95 en el cargador
SPR = ("nbspr", "NBSPR ", 0x8800, None, 0x8800)


DIR, NOMBRE = os.path.join(AQUI, "out"), "NuclearBowls_mejorado"


def modulo(m):
    return open(os.path.join(DIR, m + ".bin"), "rb").read()


def datos():
    bas = open(os.path.join(AQUI, "src", "cargador.bas"), encoding="ascii").read().replace("\n", "\r\n").encode()
    bas += b"\x1a" * (512 - len(bas))
    d = [(0xEA, bytes([0xEA] * 10) + b"NBOWLS"), (None, bas[:256]), (None, bas[256:])]
    lista = list(BIN)
    lista.insert(4, SPR[:3] + (SPR[2] + len(modulo("nbspr")) - 1, SPR[4]))
    # MEJORA: la musica nueva (musica.py) es mas larga: el final del bloque sale de su tamano
    lista[3] = lista[3][:3] + (0x8800 + len(modulo("musica")) - 1, 0x8800)
    for m, nombre, c, f, e in lista:
        b = modulo(m)
        assert len(b) == f - c + 1, m
        d += [(0xD0, bytes([0xD0] * 10) + nombre.encode()), (None, struct.pack("<HHH", c, f, e) + b)]
    return d


def tsx(d):
    man = json.load(open(os.path.join(RAIZ, "src", "cinta.json")))
    man["blocks"][15:15] = man["blocks"][13:15]   # NBSPR: cabecera y datos como los de la musica
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    i = 0
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        pay = b""
        if b.get("data"):
            pay = d[i][1]
            i += 1
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head + pay
    return bytes(out)


def cas(d):
    CAB = bytes([0x1F, 0xA6, 0xDE, 0xBA, 0xCC, 0x13, 0x7D, 0x74])
    out = bytearray()
    for tipo, b in d:
        while len(out) % 8:
            out.append(0)
        out += CAB + b
    return bytes(out)


if __name__ == "__main__":
    import sys
    if "trucos" in sys.argv[1:]:
        DIR, NOMBRE = os.path.join(AQUI, "out", "trucos"), "NuclearBowls_trucos"
    for v in ("musica1", "musica2", "musica3"):            # MEJORA: la version con otras canciones (build.py musica1|musica2)
        if v in sys.argv[1:]:
            DIR, NOMBRE = os.path.join(AQUI, "out", v), "NuclearBowls_mejorado_" + v
    d = datos()
    os.makedirs(os.path.join(AQUI, "out"), exist_ok=True)
    open(os.path.join(AQUI, "out", NOMBRE + ".tsx"), "wb").write(tsx(d))
    open(os.path.join(AQUI, "out", NOMBRE + ".cas"), "wb").write(cas(d))
    print("out/%s.tsx y .cas" % NOMBRE)
