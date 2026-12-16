#!/usr/bin/env python3
"""Nuclear Bowls mejorado: ensambla los modulos tocados (src/) y monta la cinta.
Uso: build.py   -> mejoras/out/*.bin, y la cinta en mejoras/out/NuclearBowls_mejorado.tsx"""
import os, re, subprocess, sys
AQUI = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(AQUI, "src")
TRUCOS = "trucos" in sys.argv[1:]
# MEJORA: build.py musica1|musica2: la version con otras canciones (CONJUNTOS en musica.py), en out/musica1 o out/musica2
VARIANTE = next((a for a in sys.argv[1:] if a in ("musica1", "musica2", "musica3")), "")
assert not (TRUCOS and VARIANTE), "trucos y otra musica a la vez: no hecho"
OUT = os.path.join(AQUI, "out", "trucos") if TRUCOS else os.path.join(AQUI, "out", VARIANTE) if VARIANTE else os.path.join(AQUI, "out")
os.makedirs(OUT, exist_ok=True)

def pasmo(nombre, extra=()):
    r = subprocess.run(["pasmo", "--bin", "--equ", "TRUCOS=%d" % TRUCOS, *extra, nombre + ".asm", os.path.join(OUT, nombre + ".bin")],
                       cwd=SRC, capture_output=True, text=True)
    err = [l for l in (r.stderr + r.stdout).splitlines() if "WARNING" not in l and l.strip()]
    if r.returncode:
        sys.exit("\n".join(err))

subprocess.run([sys.executable, os.path.join(AQUI, "arte.py")], check=True)
subprocess.run([sys.executable, os.path.join(AQUI, "letras.py")], check=True)   # out/opciones.bin
# SB0 (en la RAM de la pagina 0, detras de los patrones) y la imagen que lleva NBSPR: patrones + SB0
r = subprocess.run(["pasmo", "--bin", "sb0.asm", os.path.join(AQUI, "out", "sb0.bin"), os.path.join(AQUI, "out", "sb0.sym")],
                   cwd=SRC, capture_output=True, text=True)
if r.returncode:
    sys.exit(r.stderr + r.stdout)
_sb0 = int(re.search(r"^SB0\s+EQU 0?([0-9A-F]+)H", open(os.path.join(AQUI, "out", "sb0.sym")).read(), re.M).group(1), 16)
_img = open(os.path.join(AQUI, "out", "arte.bin"), "rb").read() + open(os.path.join(AQUI, "out", "sb0.bin"), "rb").read()
open(os.path.join(AQUI, "out", "imagen.bin"), "wb").write(_img)
with open(os.path.join(AQUI, "out", "imagen.inc"), "w") as _f:
    _f.write(open(os.path.join(AQUI, "out", "arte.inc")).read() + "SB0\t\tequ 0%04Xh\nIMG_LEN\t\tequ %d\n" % (_sb0, len(_img)))
if not 2048 < len(_img) <= 2048 + 1152:
    sys.exit("imagen: %d bytes, no cabe en la VRAM 0x3800 + 0x1B80" % len(_img))
print("imagen: %d bytes, SB0 en %04X" % (len(_img), _sb0))
# MEJORA: la musica en PT3 (musica.py): el reproductor y las canciones, para la RAM de la pagina 0 en 0x0100-0x30FF.
# out/musica.inc lleva sus entradas, que usa STINPR
subprocess.run([sys.executable, os.path.join(AQUI, "musica.py")] + ([VARIANTE] if VARIANTE else []), check=True)
_mus = open(os.path.join(AQUI, "out", "musica.bin"), "rb").read()
if len(_mus) != 0x3000:
    sys.exit("musica: %d bytes, deberia tener 0x3000 (0x0100-0x30FF)" % len(_mus))
open(os.path.join(OUT, "musica.bin"), "wb").write(_mus)
# STINPR primero: sus simbolos publicos (las rutinas nuevas) los usa MPDBPP
pasmo("stinpr", ["--public"])
pub = os.path.join(OUT, "stinpr.pub")
subprocess.run(["pasmo", "--bin", "--equ", "TRUCOS=%d" % TRUCOS, "--public", "stinpr.asm", os.path.join(OUT, "stinpr.bin"), pub], cwd=SRC,
               capture_output=True)
sim = {}
for l in open(pub):
    m = re.match(r"(\w+)\s+EQU\s+0?([0-9A-Fa-f]+)H", l)
    if m:
        sim[m.group(1)] = int(m.group(2), 16)
with open(os.path.join(SRC, "simbolos.inc"), "w") as f:
    for k in sorted(sim):
        if k.isupper():
            f.write("%s\tequ 0%04Xh\n" % (k, sim[k]))
pasmo("mpdbpp")
# MEJORA: los dibujos del menu, sobre el binario de MPDBPP
_f = os.path.join(OUT, "mpdbpp.bin")
_d = bytearray(open(_f, "rb").read())
_o = lambda a: a - 0xA88B
assert _d[_o(0xBC95):_o(0xBC97)] == bytes([8, 13]) and _d[_o(0xB553):_o(0xB555)] == bytes([8, 29])
# las opciones grandes (0xBC98): FACIL, NORMAL, DIFICIL y EPICO (letras.py), 4 x 2 filas x 10 caracteres (640
# bytes, en el sitio de los 832 del dibujo de 8x13); las pinta OPCIONES (STINPR)
_op = open(os.path.join(AQUI, "out", "opciones.bin"), "rb").read()
assert len(_op) == 640
_d[_o(0xBC98):_o(0xBC98) + 832] = _op + bytes(832 - 640)
# el camion (0xB555, 29 bytes por linea): la L (bytes 16-18) y la E (19-21) de NUCLEAR cambian de sitio
for _y in range(23):
    _a = _o(0xB555) + 29 * _y
    _d[_a + 16:_a + 19], _d[_a + 19:_a + 22] = _d[_a + 19:_a + 22], _d[_a + 16:_a + 19]
open(_f, "wb").write(_d)
for n in ("stinpr", "mpdbpp"):
    subprocess.run(["pasmo", "--bin", "--equ", "TRUCOS=%d" % TRUCOS, n + ".asm", os.devnull, os.path.join(OUT, n + ".sym")], cwd=SRC,
                   capture_output=True)
for n, org, tam in (("stinpr", 0xDC00, 0x1640), ("mpdbpp", 0xA88B, 12678)):
    t = os.path.getsize(os.path.join(OUT, n + ".bin"))
    if t != tam:
        sys.exit("%s: %d bytes, deberia tener %d" % (n, t, tam))
s_mp = open(os.path.join(OUT, "mpdbpp.sym")).read()
if not re.search(r"^MENU_TECLAS\s+EQU 0D960H", s_mp, re.M):
    sys.exit("mpdbpp: MENU_TECLAS no esta en 0xD960, donde la llama STINPR")
if TRUCOS and not re.search(r"^TR_NUM\s+EQU 0D932H", s_mp, re.M):
    sys.exit("mpdbpp: TR_NUM no esta en 0xD932, donde la llama TR_VUELTA (STINPR)")
if not re.search(r"^INIT_ARTE\s+EQU 0D8ECH", s_mp, re.M):
    sys.exit("mpdbpp: INIT_ARTE no esta en 0xD8EC, donde la llama NB4")
if not re.search(r"^ES_BOWLS\s+EQU 0C40DH", s_mp, re.M):
    sys.exit("mpdbpp: ES_BOWLS no esta en 0xC40D, donde la llama STINPR")
if not re.search(r"^LIMITA\s+EQU 0D9D9H", s_mp, re.M):
    sys.exit("mpdbpp: LIMITA no esta en 0xD9D9, donde la llama STINPR")
print("ok:", ", ".join("%s=%04X" % (k, sim[k]) for k in ("VUELCA_UNION",) if k in sim))
# los modulos que no se tocan, tal cual del listado original (../src)
pasmo("nb4")
pasmo("nbspr")
for n in ("nb1", "nb2", "nb3", "movdec"):
    r = subprocess.run(["pasmo", "--bin", n + ".asm", os.path.join(OUT, n + ".bin")], cwd=os.path.join(AQUI, "..", "src"),
                       capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stderr)
# MEJORA: NB3 copia la musica nueva a 0x0100 (USR 0x8732) y MOVDEC a 0x3100, detras de ella (USR 0x8748).
# Antes: 0x1100 bytes de musica en 0x0000 y MOVDEC en 0x1200
_f = os.path.join(OUT, "nb3.bin")
_d = bytearray(open(_f, "rb").read())
assert _d[0x873E - 0x8700:0x8744 - 0x8700] == bytes([0x11, 0x00, 0x00, 0x01, 0x00, 0x11])
assert _d[0x8754 - 0x8700:0x8757 - 0x8700] == bytes([0x11, 0x00, 0x12])
_d[0x873F - 0x8700:0x8741 - 0x8700] = (0x0100).to_bytes(2, "little")
_d[0x8742 - 0x8700:0x8744 - 0x8700] = len(_mus).to_bytes(2, "little")
_d[0x8755 - 0x8700:0x8757 - 0x8700] = (0x3100).to_bytes(2, "little")
open(_f, "wb").write(_d)
# MEJORA: la pantalla de carga (NB1 = la VRAM desde 0): la L y la E de NUCLEAR, en la chimenea (columna 12,
# lineas 60-67 y 69-76), cambian de sitio
_f = os.path.join(OUT, "nb1.bin")
_d = bytearray(open(_f, "rb").read())
_pat = lambda y: (y >> 6) * 0x800 + _d[0x1800 + (y >> 3) * 32 + 12] * 8 + (y & 7)
_l, _e = [_pat(y) for y in range(60, 68)], [_pat(y) for y in range(69, 77)]
assert all(_d[0x2000 + a] == 0xB1 for a in _l + _e)
_vl, _ve = [_d[a] for a in _l], [_d[a] for a in _e]
for a, v in zip(_l + _e, _ve + _vl):
    _d[a] = v
# MEJORA: la voz de NB2 (0xCF7A, dentro de NB1) dice "Nucelar Bowls" (voz.py). NB1 lleva sus primeros 0x56B bytes
import voz
_v = voz.genera()
_d[0xCF7A - 0x9088:0xCF7A - 0x9088 + 0x56B] = _v[:0x56B]
open(_f, "wb").write(_d)
# para las pruebas en el emulador del repositorio: solo el hueco de STINPR
d = open(os.path.join(OUT, "stinpr.bin"), "rb").read()
open(os.path.join(OUT, "hueco.bin"), "wb").write(d[0xDDA0 - 0xDC00:0xE32B - 0xDC00])
open(os.path.join(OUT, "alto.bin"), "wb").write(d[0xF101 - 0xDC00:0xF240 - 0xDC00])
