# Nuclear Bowls (Diabolic / Zigurat, 1986) - commented disassembly

*(Tambien [en castellano](README.es.md).)*

The tape of *Nuclear Bowls* for the MSX taken apart: the BASIC loader and the eight machine code files (loading
screen, voice, music, drawings, rooms and game), commented and rebuilt byte by byte. The web is at
**https://antxiko.github.io/NuclearBowls-disassembly/**.

- 100% of the 59,798 bytes of machine code explained (7,709 of code, 52,089 of data), 76.3% of the instructions
  commented and no routine below 10%.
- `make verify` rebuilds the tape identical to the original (sha256).
- The music, the pictures and the pace of the game checked against openMSX; the drawings and the rooms against what
  the game's own code paints.

You need your own tape (`nuclearbowls.tsx`, from Araubi's database), `make`, `pasmo` and Python 3 (with numpy, Pillow
and lameenc for the pictures and the music). See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
