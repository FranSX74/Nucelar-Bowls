# Nucelar Bowls: an improved Nuclear Bowls for the MSX

*(Tambien [en castellano](README.es.md).)*

An improved version of *Nuclear Bowls* (Diabolic / Zigurat, 1986) for the MSX. The rooms, the enemies and the rules
are those of the original. The speed, the graphics of Bowls, the music, the menu and the loading change.

## Downloads

[Releases](../../releases) has the tape (CAS and TSX) and the ROM:

- `NuclearBowls_mejorado.rom`: a 64 KB ASCII8 MegaROM. It runs on MSX1, MSX2, MSX2+ and turbo R with 64 KB of RAM.
- `NuclearBowls_mejorado.cas` and `.tsx`: the tape. Load it with `RUN"CAS:"`.
- `NuclearBowls_trucos.*`: the same, with an immune Bowls and the room number on the score panel.
- `NuclearBowls_mejorado_musica1.*`, `_musica2.*` and `_musica3.*`: the same as the normal version, with different songs.
  `musica3` has more songs, compressed: the game stops for a moment when the song changes.

## What changes

- A fixed speed, with four levels: FÁCIL, NORMAL, DIFÍCIL and ÉPICO.
- Control in the air, bullets and hitbox by level.
- Bowls in coloured sprites.
- A new menu. The cursor keys and the joystick always work. STOP pauses the game.
- New PT3 music. F3 turns it off and on. On the menu, F1 opens the music mode: left and right change the song.
- Cheats: F4 infinite lives, F5 immunity.
- "NUCELAR BOWLS" on the truck, on the loading screen and in the voice.
- The loading screen waits for a key.

The full list, the measurements and how each change works are in [mejoras/LEEME.md](mejoras/LEEME.md) (in Spanish).

## Build

You need `pasmo`, `sjasmplus`, `ffmpeg` and Python 3 with numpy and Pillow. You do not need the original tape.

    python3 mejoras/build.py       # the modules, in mejoras/out/
    python3 mejoras/cinta.py       # the tape: mejoras/out/NuclearBowls_mejorado.tsx and .cas
    python3 mejoras/rom.py         # the ROM: mejoras/out/NuclearBowls_mejorado.rom

Add `trucos` after each command to get the cheat versions. Add `musica1`, `musica2` or `musica3` to get the versions with
different songs. Build the normal version last.

## Credits

- **The game:** Diabolic (Spectrum: Manuel Arana, Amadeo Campos and Mario de Luis; MSX: Germán Salvador and
  Francisco Paz), published by Zigurat in 1986.
- **The commented disassembly** that the improvements are made on is by Antxiko Gorjón:
  [antxiko/NuclearBowls-disassembly](https://github.com/antxiko/NuclearBowls-disassembly), with its web at
  https://antxiko.github.io/NuclearBowls-disassembly/. It is still in `src/`, `docs/` and `tools/`.
- **The ZX0 decompressor** in the ROM is by Einar Saukas (BSD licence, `mejoras/src/LICENSE_ZX0.txt`).
- **The loading voice** is made with TTSMaker.

See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
