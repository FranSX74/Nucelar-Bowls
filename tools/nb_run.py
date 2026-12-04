#!/usr/bin/env python3
"""Nuclear Bowls ejecutado entero, desde la cinta: el Z80 de tools/z80run.py con la BIOS de verdad.

La maquina es la de openMSX con la que se coteja todo, un Philips VG-8020 (MSX1 europeo, 50 Hz): la BIOS y el BASIC
(la ROM vg8020_basic-bios1.rom de openMSX, sha1 829c00c3...) en la ranura 0, paginas 0 y 1, y 64 KB de RAM en la
ranura 3. El puerto 0xA8 elige la ranura de cada pagina y aqui se cambia de verdad lo que ve el Z80. Las rutinas de la
BIOS se ejecutan, no se imitan: el VDP y el PSG van por sus puertos y el teclado por el PPI (0xA9/0xAA). Las
variables del sistema son las que deja el arranque de la maquina (medidas/omsx_sistema.bin, volcadas en openMSX en
el "Ok" del BASIC).

El cargador en BASIC (14 lineas, el primer fichero de la cinta) no se interpreta: sus pasos se hacen aqui uno a uno
(`carga`): COLOR y SCREEN con las rutinas de la BIOS, cada BLOAD poniendo el fichero de la cinta en su sitio, y los
`,R` y los USR llamando al codigo maquina de la cinta. Despues el juego entra por 0xE980.

La interrupcion: la del VDP, una por cuadro, con KEYINT de la BIOS (que llama a H.KEYI, donde el juego engancha su
musica). El cuadro: 313 lineas de 228 ciclos (71.364), con los ciclos de tools/ciclos.py.

Lo que se apunta: cada direccion ejecutada fuera de la BIOS (self.ejecutado), y los cambios del bit del sonido del
PPI con su ciclo (self.clics), que es como suena la voz de la carga.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from z80run import Z80, ParadaZ80  # noqa: E402
from ciclos import ciclos  # noqa: E402

CICLOS_CUADRO = 228 * 313


def _rom_bios():
    """La ROM de openMSX: NB_BIOS si se da; si no, en la carpeta de openMSX del usuario (bajo make, HOME puede ser el
    de msys: se prueban tambien USERPROFILE y HOMEDRIVE + HOMEPATH)."""
    if os.environ.get("NB_BIOS"):
        return os.environ["NB_BIOS"]
    casas = [os.environ.get("USERPROFILE"), (os.environ.get("HOMEDRIVE") or "") + (os.environ.get("HOMEPATH") or ""),
             os.path.expanduser("~")]
    for c in casas:
        for d in ("Documents/openMSX/share/systemroms", "AppData/Roaming/openMSX/share/systemroms"):
            r = os.path.join(c or "", d, "vg8020_basic-bios1.rom")
            if c and os.path.exists(r):
                return r
    raise FileNotFoundError("falta vg8020_basic-bios1.rom (la ROM de openMSX); se puede dar con NB_BIOS")


ROM_BIOS = None
RANURA_RAM = 3
FIN = 0x7FFE            # la vuelta de las llamadas a la BIOS y al codigo de la cinta hechas desde aqui (en el BASIC)
ESPERA_VDP = 0

TECLA = {"espacio": (8, 0), "izq": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "der": (8, 7),
         "f1": (6, 5), "f2": (6, 6), "f3": (6, 7), "f4": (7, 0), "f5": (7, 1), "shift": (6, 0),
         "ctrl": (6, 1), "graph": (6, 2), "stop": (7, 4), "esc": (7, 2), "ret": (7, 7), "bs": (7, 5),
         "tab": (7, 3), "sel": (7, 6), "ins": (8, 2), "supr": (8, 3), "home": (8, 1)}
for _i, _c in enumerate("01234567"):
    TECLA[_c] = (0, _i)
for _i, _c in enumerate("89"):
    TECLA[_c] = (1, _i)
for _i, _c in enumerate("abcdefghijklmnopqrstuvwxyz"):
    TECLA.setdefault(_c, (2 + (_i + 6) // 8, (_i + 6) % 8))


def fichero(nombre):
    """Un BIN de la cinta: (carga, fin, ejecucion, bytes)."""
    d = open(os.path.join(RAIZ, "extracted", nombre), "rb").read()
    w = [d[i] | d[i + 1] << 8 for i in (0, 2, 4)]
    return w[0], w[1], w[2], d[6:]


class NuclearBowls(Z80):
    def __init__(self):
        super().__init__()
        self.rom = open(ROM_BIOS or _rom_bios(), "rb").read()
        self.ram = bytearray(0x10000)
        sis = open(os.path.join(RAIZ, "medidas", "omsx_sistema.bin"), "rb").read()
        self.ram[0xF380:0x10000] = sis
        self.a8 = 0xF0                 # BIOS y BASIC en las paginas 0 y 1, RAM en la 2 y la 3
        self.ver = [0, 0, 3, 3]
        self.mem[:] = self.ram
        self.mem[0:0x8000] = self.rom
        self.maq.escribe = self._puerto_sale
        self.maq.lee = self._puerto_entra
        self.estado_vdp = 0
        self.iff = False
        self.pide = False
        self.ciclos = 0
        self.total = 0                 # ciclos desde el principio (para el sonido)
        self.cuadro = 0
        self.atendidas = 0             # interrupciones atendidas (con DI larga se pierde alguna: el VDP no espera)
        self.ejecutado = set()
        self.ganchos = {}
        self.vigila = None
        self.lee_de = None             # {direccion: set(pc)}: quien lee cada byte como dato (si se pide)
        self._pc0 = 0
        self.clics = []                # (ciclo, bit) de cada cambio del bit 7 del puerto C del PPI
        self.ppi_c = 0
        self.teclas = bytearray([0xFF] * 11)
        self.maq.teclado = self.teclas
        self.sp = 0xF0A0

    # ------------------------------------------------------------------ las ranuras
    def _pon_ranuras(self, v):
        nuevo = [(v >> (2 * p)) & 3 for p in range(4)]
        for p in range(4):
            if nuevo[p] == self.ver[p]:
                continue
            a = p * 0x4000
            if self.ver[p] == RANURA_RAM:
                self.ram[a:a + 0x4000] = self.mem[a:a + 0x4000]
            if nuevo[p] == RANURA_RAM:
                self.mem[a:a + 0x4000] = self.ram[a:a + 0x4000]
            elif nuevo[p] == 0 and p < 2:
                self.mem[a:a + 0x4000] = self.rom[a:a + 0x4000]
            else:
                self.mem[a:a + 0x4000] = bytes([0xFF]) * 0x4000
        self.ver = nuevo
        self.a8 = v

    def _leer(self, d):
        d &= 0xFFFF
        if self.lee_de is not None and not (self._pc0 <= d < self._pc0 + 4):
            self.lee_de.setdefault(d, set()).add(self._pc0)
        return self.mem[d]

    def _escribir(self, d, v):
        d &= 0xFFFF
        if self.ver[d >> 14] == RANURA_RAM:
            self.mem[d] = v & 0xFF

    def ram_entera(self):
        """Los 64 KB de la RAM, este o no puesta cada pagina."""
        r = bytearray(self.ram)
        for p in range(4):
            if self.ver[p] == RANURA_RAM:
                r[p * 0x4000:(p + 1) * 0x4000] = self.mem[p * 0x4000:(p + 1) * 0x4000]
        return r

    def pon_ram(self, desde, datos):
        for i, b in enumerate(datos):
            d = desde + i
            if self.ver[d >> 14] == RANURA_RAM:
                self.mem[d] = b
            else:
                self.ram[d] = b

    # ------------------------------------------------------------------ los puertos
    def _puerto_sale(self, p, v):
        p &= 0xFF
        m = self.maq
        if p == 0xA8:
            self._pon_ranuras(v)
        elif p in (0x98, 0x99):
            m.vdp.puerto(p, v)
        elif p == 0xA0:
            m.psg_reg = v & 0x0F
        elif p == 0xA1:
            m.psg[m.psg_reg] = v
        elif p == 0xAA:
            m.fila = v & 0x0F
            self._clic((v >> 7) & 1)
        elif p == 0xAB:
            if not v & 0x80:            # poner o quitar un bit del puerto C
                bit = (v >> 1) & 7
                c = (m.fila | (self.ppi_c & 0xF0))
                c = c | (1 << bit) if v & 1 else c & ~(1 << bit)
                m.fila = c & 0x0F
                self._clic((c >> 7) & 1)

    def _clic(self, b):
        if b != self.ppi_c >> 7:
            self.clics.append((self.total, b))
        self.ppi_c = (self.ppi_c & 0x7F) | (b << 7)

    def _puerto_entra(self, p):
        p &= 0xFF
        m = self.maq
        if p == 0xA8:
            return self.a8
        if p == 0x99:
            m.vdp.medio = None
            v = 0x80 if self.pide else 0
            self.pide = False
            return v | 0x1F
        if p == 0x98:
            return m.vdp.lee(p)
        if p == 0xA2:
            if m.psg_reg == 14:
                return 0x3F if m.psg[15] & 0x40 == 0 else 0x3F     # nada pulsado en los mandos
            return m.psg[m.psg_reg]
        if p == 0xA9:
            return self.teclas[m.fila] if m.fila < 11 else 0xFF
        if p == 0xAA:
            return m.fila | (self.ppi_c & 0xF0)
        return 0xFF

    # ------------------------------------------------------------------ correr
    def paso(self):
        pc = self.pc
        if pc in self.ganchos:
            self.ganchos[pc](self)
            pc = self.pc
        op = self.mem[pc]
        if op == 0xF3:
            self.iff = False
        elif op == 0xFB:
            self.iff = True
        if self.ver[pc >> 14] == RANURA_RAM:
            self.ejecutado.add(pc)
        if self.vigila:
            self.vigila(pc)
        self._pc0 = pc
        bc = self.bc
        self._una()
        c = ciclos(self.mem, pc, self.pc, bc, self.bc)
        if (op in (0xD3, 0xDB) and self.mem[(pc + 1) & 0xFFFF] in (0x98, 0x99)) or (
                op == 0xED and self.mem[(pc + 1) & 0xFFFF] in (0x41, 0x49, 0x51, 0x59, 0x61, 0x69, 0x79, 0x40, 0x48,
                                                                0x50, 0x58, 0x60, 0x68, 0x78) and (self.c & 0xFE) == 0x98):
            c += ESPERA_VDP
        self.ciclos += c
        self.total += c

    def _interrumpe(self):
        if self.ciclos >= CICLOS_CUADRO:
            self.ciclos -= CICLOS_CUADRO
            self.cuadro += 1
            self.pide = True
        if self.pide and self.iff and (self.maq.vdp.regs[1] & 0x20):
            self.iff = False
            self.atendidas += 1
            self._push(self.pc)
            self.pc = 0x0038

    def un_cuadro(self):
        n = self.cuadro
        while self.cuadro == n:
            self.paso()
            self._interrumpe()

    def cuadros(self, n, cada=None):
        for _ in range(n):
            self.un_cuadro()
            if cada:
                cada(self)

    def llama(self, dir_, a=None, tope=50_000_000):
        """Una llamada desde el BASIC (USR, el ,R de BLOAD o una rutina de la BIOS) hasta que vuelve."""
        if a is not None:
            self.a = a
        self._push(FIN)
        self.pc = dir_
        n = 0
        while self.pc != FIN:
            self.paso()
            self._interrumpe()
            n += 1
            if n > tope:
                raise ParadaZ80("0x%04X no vuelve" % dir_)

    def bload(self, nombre, desfase=0, r=False):
        c, f, e, d = fichero(nombre)
        self.pon_ram(c + desfase, d[:f - c + 1])
        if r:
            self.llama(e + desfase)

    def carga(self):
        """El cargador BASIC de la cinta, linea a linea; acaba con el juego en 0xE980."""
        self.sp = 0x86F0                                   # 5 CLEAR 10,&H86FF
        # 10-20: X=NOTPEEK(-1)... POKE-1,X  (las subranuras: esta maquina no tiene)
        self.ram[0xF3E9:0xF3EC] = bytes([15, 1, 1])        # 30 COLOR 15,1,1
        self.llama(0x0062)
        self.ram[0xF3E0] &= 0xFC                           # 40 SCREEN 2,0,0
        self.mem[0xF3E0] = self.ram[0xF3E0]
        self.llama(0x005F, a=2)
        self.bload("08_NB1.bin", r=True)                   # 50 BLOAD"cas:",R  la pantalla de carga
        self.bload("10_NB2.bin", r=True)                   # 60  la voz
        self.bload("12_NB3.bin", r=True)                   # 70  busca la RAM de la pagina 0
        self.bload("14_NBMUSC.bin")                        # 80
        self.llama(0x8732)                                 # 90 DEFUSR=&H8732:A=USR(0)
        self.bload("16_MOVDEC.bin")                        # 100
        self.llama(0x8748)                                 # 110 DEFUSR=&H8748:A=USR(0)
        self.bload("18_MPDBPP.bin")                        # 120
        self.bload("20_STINPR.bin", desfase=0x3800)        # 130 BLOAD"cas:",&H3800
        self.bload("22_NB4.bin")                           # 140
        self.pon_ram(0xF992, [0xFF])                       # POKE&HF992,&HFF
        self._push(FIN)
        self.pc = 0xF97F                                   # A=USR(0): ya no vuelve
        while self.pc != 0xE980:
            self.paso()
            self._interrumpe()


def pulsa(g, teclas):
    g.teclas[:] = bytes([0xFF] * 11)
    for k in teclas:
        if k in TECLA:
            f, b = TECLA[k]
            g.teclas[f] &= ~(1 << b) & 0xFF


if __name__ == "__main__":
    import vdp
    g = NuclearBowls()
    g.carga()
    print("cargado: ejecutadas", len(g.ejecutado), "clics", len(g.clics), "cuadro", g.cuadro)
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 300
    g.cuadros(n)
    im = vdp.imagen(bytes(g.vdp.vram), bytes(g.vdp.regs), escala=2)
    im.save(sys.argv[2] if len(sys.argv) > 2 else "work/cuadro.png")
    print("cuadro", g.cuadro, "ejecutadas", len(g.ejecutado), "pc", hex(g.pc), "a8", hex(g.a8))
