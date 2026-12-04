# Under the hood

## Rebuilding the tape

You need the tape in the root of the repository as `nuclearbowls.tsx` (the one in Araubi's database; the `Makefile` checks its sha256), `make`, `pasmo` and Python 3:

    make verify     # extracts the files, traces, generates the listings and rebuilds the tape
    make sanity     # not a byte unexplained, no data read as code
    make test       # the tests, with our own emulator

`make verify` assembles the eight listings and builds the tape with them and the BASIC loader (`tools/monta_cinta.py`): it comes out **identical to the original**, sha256 included.

| File | Bytes | Runs at | Code | Commented |
|---|---|---|---|---|
| `src/cargador.bas` | 512 | (BASIC) | - | - |
| `src/nb1.asm` (NB1) | 17,501 | 0x9088 | 13 | 100% |
| `src/nb2.asm` (NB2) | 36 | 0xC52C | 36 | 91% |
| `src/nb3.asm` (NB3) | 113 | 0x8700 | 97 | 98% |
| `src/musica.asm` (NBMUSC) | 4,353 | 0x2000 | 0 | - |
| `src/movdec.asm` (MOVDEC) | 19,643 | 0x5BD0 | 0 | - |
| `src/mpdbpp.asm` (MPDBPP) | 12,678 | 0xA88B | 6,000 | 81.9% |
| `src/stinpr.asm` (STINPR) | 5,377 | 0xDC00 | 1,474 | 48.6% |
| `src/nb4.asm` (NB4) | 97 | 0xF97F | 89 | 100% |

No routine stays below 10% of comments, and all the data is named: the rooms, the 143 drawings, the sprites of each type, the two channels of the music, the tables and the texts.

## The loading

A BASIC loader saved as text, 14 lines long (`src/cargador.bas`): SCREEN 2, three `BLOAD"cas:",R` (the loading screen, the voice and NB3, which looks for the slot with RAM in pages 0 and 1), and then the music and MOVDEC, which NB3 copies to the RAM of page 0 (0x0000 and 0x1200), MPDBPP, STINPR with `BLOAD"cas:",&H3800` (to 0xC000) and NB4, which moves everything to its place, clears what is left over and jumps to 0xE980.

## The program

- **Start-up** (0xE980): looks for the RAM again, leaves the BIOS in page 0 and RAM in page 1, and builds the menu.
- **The loop** (0xC25B): each object its routine (table 0xCF7E), the backgrounds they covered go back to the buffer, what has changed goes to the VRAM, the objects are painted in their new place, the room edges, the clock and the speaker.
- **The objects**: 16-byte slots from 0xE3A0, Bowls the first one: type, X, Y, dx, dy, frame, its place in the drawing list, width, counters, height, colour and flags.
- **Collisions**: against the list of solid rectangles left by building the room (0xCB04), and between objects pixel by pixel on their pictures (0xCCC0).
- **The music**: in H.KEYI, with RAM switched into page 0 while it runs (0xDD00).

## The checks

Nothing on this web is a screenshot: our emulator (`tools/nb_run.py`) is a Philips VG-8020 with its real BIOS (openMSX's ROM), the slots switched by port 0xA8 and the tape, and it does the steps of the BASIC loader one by one. Everything is checked against openMSX on the same machine; what was measured is in `medidas/`.

- **Music**: the PSG registers frame by frame: 4,923 frames, **0 different**.
- **Picture**: the whole VRAM 100, 300 and 600 interrupts after the game starts: **0 different bytes** out of 16,384.
- **Pace**: the turns of the loop at those interrupts, 50, 167 and 338 against openMSX's 50, 165 and 335 (1% fast); and the cost of each step of the loop, within 1%. The GIFs go at that pace.
- **Drawings**: the 141 simple drawings, identical to what the game's routine paints.

## The tools

| Tool | What it does |
|---|---|
| `tools/tsx_parse.py`, `prepara.py`, `monta_cinta.py` | from the tape to the files, and from the listings to the tape |
| `tools/traza.py`, `z80trace.py`, `mkasm.py` | the trace of the whole game and the listings |
| `tools/datos.py`, `salas.py`, `anota.py`, `variables.py` | the data by its structure and the automatic comments |
| `tools/nb_run.py` | the emulator |
| `tools/musica.py`, `psg.py`, `coteja_psg.py` | the music, the voice and their check |
| `tools/gifs.py`, `imagenes.py`, `coteja_vram.py` | the GIFs, the pictures and their check |
| `tools/repaso.py`, `cobertura.py`, `semillas.py` | the tests of the secrets; what runs when playing |
| `tools/omsx_*.tcl` | the openMSX probes |
