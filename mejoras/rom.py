#!/usr/bin/env python3
"""Nuclear Bowls mejorado en ROM: una MegaROM ASCII8 de 64 KB que arranca sola, sin cinta.
Uso: rom.py [trucos]   (despues de build.py [trucos]) -> mejoras/out/NuclearBowls_mejorado.rom (o _trucos.rom)
El banco 0 es el arranque (src/rom.asm, con sjasmplus) y la pantalla de carga (NB1) en ZX0 (zx0.py). Los datos van
en los bancos 1 y siguientes: el arte de Bowls (lo que llevaba NBSPR), STINPR, MPDBPP, MOVDEC y la musica, como los
deja NB4."""
import os, subprocess, sys
import zx0
AQUI = os.path.dirname(os.path.abspath(__file__))
TRUCOS = "trucos" in sys.argv[1:]
VARIANTE = next((a for a in sys.argv[1:] if a in ("musica1", "musica2", "musica3")), "")   # rom.py musica1|musica2: otras canciones
OUT = os.path.join(AQUI, "out", "trucos") if TRUCOS else os.path.join(AQUI, "out", VARIANTE) if VARIANTE else os.path.join(AQUI, "out")
NOMBRE = "NuclearBowls_trucos" if TRUCOS else "NuclearBowls_mejorado" + ("_" + VARIANTE if VARIANTE else "")
BANCO, TAM = 0x2000, 64 * 1024
PANTALLA = ((0x0000, 0x1800), (0x1800, 0x2000), (0x2000, 0x3800))   # patrones, nombres y sprites, colores


def lee(n, d=OUT):
    return open(os.path.join(d, n + ".bin"), "rb").read()


def main():
    nb1, img = lee("nb1"), lee("imagen", os.path.join(AQUI, "out"))
    stinpr, mpdbpp, movdec, musica = lee("stinpr"), lee("mpdbpp"), lee("movdec"), lee("musica")
    assert len(stinpr) == 0x1640 and len(mpdbpp) == 0x3186 and len(movdec) == 0x4CBB and len(musica) == 0x3000
    # la voz de NB2: 0x5A0 bytes desde 0xCF7A, dentro de NB1 (0x9088); el fichero acaba 0x36 antes: ceros
    voz = nb1[0xCF7A - 0x9088:][:0x5A0]
    voz += bytes(0x5A0 - len(voz))
    open(os.path.join(AQUI, "out", "rom_voz.bin"), "wb").write(voz)
    datos = bytearray()

    def mete(b):
        while len(datos) % 256:          # cada trozo empieza en un multiplo de 256: no cruza la ventana
            datos.append(0)
        p = len(datos)
        datos.extend(b)
        return 1 + p // BANCO, 0x6000 + p % BANCO

    def entrada(b, destino, tipo):
        banco, dir_ = mete(b)
        return (banco, dir_, destino, len(b), tipo)

    # la pantalla de carga, en ZX0 en el banco 0: tres trozos, cada uno cabe en la RAM 0xC000-0xD7FF
    with open(os.path.join(AQUI, "out", "rom_pantalla.inc"), "w") as f:
        f.write("T_ZX:\n")
        for k, (a, b) in enumerate(PANTALLA):
            f.write("        dw ZX%d,0%04Xh,0%04Xh\n" % (k, a, b - a))
        f.write("        dw 0\n")
        for k, (a, b) in enumerate(PANTALLA):
            c = zx0.comprime(nb1[a:b])
            assert zx0.descomprime(c) == nb1[a:b]
            open(os.path.join(AQUI, "out", "pantalla%d.zx0" % k), "wb").write(c)
            f.write('ZX%d:    incbin "../out/pantalla%d.zx0"\n' % (k, k))
    resto = [entrada(img[:2048], 0x3800, 1), entrada(img[2048:], 0x1B80, 1),
             entrada(stinpr[:0x163F], 0xDC00, 0),      # NB4 copia 0x163F bytes
             entrada(mpdbpp, 0xA88B, 0), entrada(movdec, 0x5BD0, 0), entrada(musica, 0x0100, 0),
             (0xFF, 0, 0x0000, 0x0100, 0), (0xFF, 0, 0x3100, 0x5BD0 - 0x3100, 0)]
    with open(os.path.join(AQUI, "out", "rom_tabla.inc"), "w") as f:
        for nombre, t in (("T_RESTO", resto),):
            f.write(nombre + ":\n")
            for banco, dir_, destino, lon, tipo in t:
                f.write("        db 0%02Xh\n        dw 0%04Xh,0%04Xh,0%04Xh\n        db %d\n" % (banco, dir_, destino, lon, tipo))
            f.write("        db 0FEh\n")
    r = subprocess.run(["sjasmplus", "--nologo", "--raw=" + os.path.join(AQUI, "out", "rom0.bin"), "rom.asm"],
                       cwd=os.path.join(AQUI, "src"), capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stdout + r.stderr)
    b0 = open(os.path.join(AQUI, "out", "rom0.bin"), "rb").read()
    assert len(b0) <= BANCO, len(b0)
    rom = b0 + bytes(BANCO - len(b0)) + bytes(datos)
    assert len(rom) <= TAM, len(rom)
    rom += b"\xFF" * (TAM - len(rom))
    open(os.path.join(AQUI, "out", NOMBRE + ".rom"), "wb").write(rom)
    print("out/%s.rom: arranque %d bytes, datos %d bytes (%d bancos de 8 KB), %d KB" % (NOMBRE, len(b0), len(datos),
          1 + (len(datos) + BANCO - 1) // BANCO, TAM // 1024))


if __name__ == "__main__":
    main()
