"""El emulador del repositorio (tools/nb_run.py) con HALT, que el codigo nuevo usa para esperar al cuadro."""
import os, sys
AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(AQUI), "tools"))
os.environ.setdefault("NB_BIOS", os.path.expanduser(
    "~/.openMSX/share/systemroms/machines/philips/vg8020_basic-bios1.rom"))
import z80run  # noqa
from nb_run import NuclearBowls, pulsa  # noqa

_una = z80run.Z80._una
_int = NuclearBowls._interrumpe


def _una_halt(self):
    if self.mem[self.pc] == 0x76:
        return          # HALT: se queda en el sitio hasta la interrupcion
    return _una(self)


def _interrumpe_halt(self):
    pc = self.pc
    at = self.atendidas
    _int(self)
    if self.atendidas != at and self.mem[pc] == 0x76:
        # la interrupcion saca del HALT: la vuelta es a la instruccion de detras
        self.sp = (self.sp) & 0xFFFF
        d = (pc + 1) & 0xFFFF
        self.mem[self.sp] = d & 0xFF
        self.mem[(self.sp + 1) & 0xFFFF] = d >> 8


z80run.Z80._una = _una_halt
NuclearBowls._interrumpe = _interrumpe_halt
