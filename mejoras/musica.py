#!/usr/bin/env python3
"""La musica en PT3: el reproductor (src/pt3.asm, con sjasmplus) y las canciones de ../music, en una imagen de la
RAM de la pagina 0 desde 0x0100 hasta 0x30FF (out/musica.bin, que NB3 deja en 0x0100). Lo demas de la pagina 0 lo usa el
juego: 0x0000-0x00FF (los volcados a la VRAM, columna a columna), 0x1800-0x187F (VA_COPIA) y desde 0x3100 (el arte de
Bowls). Las tablas del reproductor van en 0x2F00-0x30FF. La cancion 0 es la del menu; despues, las de la partida, que
suenan una detras de otra. La que no cabe en ningun hueco se deja fuera.
Uso: musica.py [musica1|musica2]: las canciones de cada version (CONJUNTOS).
Escribe tambien out/musica.inc (las entradas del reproductor, las mismas en todas las versiones)."""
import os, re, subprocess, sys
import zx0
AQUI = os.path.dirname(os.path.abspath(__file__))
MUS = os.path.join(AQUI, "..", "music")
OUT = os.path.join(AQUI, "out")
# las canciones de cada version: la primera, la del menu
CONJUNTOS = {"": ["song4.pt3", "song1.pt3", "song2.pt3", "song3.pt3"],
             "musica1": ["new_menu.pt3", "new_song1.pt3", "new_song2.pt3", "new_song3.pt3"],
             "musica2": ["new_menu2.pt3", "new_song4.pt3", "new_song5.pt3", "new_song6.pt3"],
             "musica3": ["new_menu2.pt3", "new_song1.pt3", "new_song2.pt3", "new_song3.pt3", "new_song4.pt3",
                         "new_song5.pt3", "new_song6.pt3", "UINARMY.pt3", "UINARMY.pt3"]}
# (una cancion dos veces seguidas: suena dos vueltas; se guarda una vez)
# las versiones con las canciones comprimidas en ZX0 (zx0.py): sin comprimir no caben. El reproductor descomprime la
# que empieza en PT_BUF (0x0100, del tamano de la mayor); las comprimidas van detras y en el otro hueco
COMPRIMIDAS = {"musica3"}
VARIANTE = next((a for a in sys.argv[1:] if a in CONJUNTOS), "")
CANCIONES = CONJUNTOS[VARIANTE]
# la velocidad (cuadros por linea, byte 0x64 de la cabecera) que se cambia, por cancion. Vacia: cada una con la suya
# (song4 se probo a 6 cuando el menu perdia ticks; con eso arreglado, el usuario la quiere a 7, la suya)
VELOCIDAD = {}
BASE, ORG, FIN = 0x0100, 0x1880, 0x3100
HUECOS = [[0x0100, 0x1800], [None, 0x2F00]]   # el segundo, desde el final del reproductor

def main():
    zx = VARIANTE in COMPRIMIDAS
    r = subprocess.run(["sjasmplus", "--nologo", "-DPT_ZX0=%d" % zx, "-DPT_BUF=0%04Xh" % BASE,
                        "--raw=" + os.path.join(OUT, "pt3.bin"), "--sym=" + os.path.join(OUT, "pt3.sym"),
                        "pt3.asm"], cwd=os.path.join(AQUI, "src"), capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stdout + r.stderr)
    sym = {m.group(1): int(m.group(2), 16) for m in re.finditer(r"^(\w+): EQU 0x([0-9A-F]+)", open(os.path.join(OUT, "pt3.sym")).read(), re.M)}
    img = bytearray(FIN - BASE)
    pt = open(os.path.join(OUT, "pt3.bin"), "rb").read()
    img[ORG - BASE:ORG - BASE + len(pt)] = pt
    HUECOS[1][0] = ORG + len(pt)
    donde = {}
    canciones = []
    for n in dict.fromkeys(CANCIONES):
        d = bytearray(open(os.path.join(MUS, n), "rb").read())
        if n in VELOCIDAD:
            d[0x64] = VELOCIDAD[n]
        canciones.append((n, d))
    if zx:
        HUECOS[0][0] += max(len(d) for _, d in canciones)     # PT_BUF
        c = [(n, bytes(zx0.comprime(bytes(d)))) for n, d in canciones]
        assert all(bytes(zx0.descomprime(z)) == bytes(d) for (_, z), (_, d) in zip(c, canciones))
        canciones = c
    for n, d in canciones:
        h = next((h for h in HUECOS if h[1] - h[0] >= len(d)), None)
        if h is None:
            print("musica: AVISO: %s (%d bytes) no cabe, queda fuera; libres: %s" % (n, len(d), [b - a for a, b in HUECOS]))
            continue
        img[h[0] - BASE:h[0] - BASE + len(d)] = d
        donde[n] = h[0]
        h[0] += len(d)
    if CANCIONES[0] not in donde:
        sys.exit("musica: no cabe la del menu")
    bases = [donde[n] for n in CANCIONES if n in donde]
    assert len(bases) <= (11 if zx else 7)           # PT_LISTA, con un 0 detras
    for i, b in enumerate(bases):
        a = sym["PT_LISTA"] - BASE + 2 * i
        img[a:a + 2] = b.to_bytes(2, "little")
    open(os.path.join(OUT, "musica.bin"), "wb").write(img)
    with open(os.path.join(OUT, "musica.inc"), "w") as f:
        for k in ("PT_START", "PT_FRAME", "PT_CALLA"):
            f.write("%s\t\tequ 0%04Xh\n" % (k, sym[k]))
        # las canciones distintas (el modo musica, F1 en el menu); las repetidas van al final de la lista
        n = len(set(CANCIONES[:len(bases)]))
        assert CANCIONES[:n] == list(dict.fromkeys(CANCIONES[:len(bases)]))
        f.write("PT_CANTAS\t\tequ %d\n" % n)
    print("musica: %s reproductor %d bytes, %d canciones (%s), libres: %s" % (VARIANTE or "normal", len(pt), len(bases),
          ", ".join(CANCIONES[:len(bases)]), [b - a for a, b in HUECOS]))
    return bases

if __name__ == "__main__":
    main()
