# The graphics

The screen is SCREEN 2, but the game draws everything in a **linear buffer** in the RAM of page 1 (0x4000-0x5BCF): 0x280 colour bytes (one per character, 32 x 20) and from 0x4280 the patterns, 32 bytes per pixel row. Rooms and sprites go to that buffer and from there to the VRAM, turning the buffer into SCREEN 2 order in the RAM of page 0 (0xC840, 0xD82F). There are no VDP sprites.

## The loading screen

The 0x3800 bytes of NB1, which its own routine (0xCF6C) copies as they are to the VRAM: patterns, names and colours.

![The loading screen](imagenes/carga.png)

## The menu

![The menu](imagenes/menu.png)

The truck (0xB553, 8 x 29 characters) goes to the buffer and from there to the VRAM so that it can move; the big options (0xBC95) and Diabolic's devil (0xB2D1) go straight to the VRAM.

## The sprites

Each object type has its routine (the table at 0xCF7E) and its picture in MOVDEC: one bit per pixel, 16 or 24 pixels wide depending on the routine that paints it (0xC31B or 0xCC0B), with the height from the table at 0xC45F. Facing left, each byte goes through the table at 0xE800, which reverses its bits. Each row of the sheet gives the type and the routine that uses it.

[![The sprites](imagenes/sprites_peq.png)](imagenes/sprites.png)

## The room drawings

The 143 drawings of the table at 0x7338: height and width in characters, the patterns and the colours (one byte per character, or a single one for all with bit 7). The colours are in a 7-bit format of the game's own that 0xC7ED turns into SCREEN 2 colours with the tables at 0xC825 and 0xC82D. Drawings 0x7C to 0x8B are the 16 objects that can be picked up, and 0x8C-0x8E the fixed figures of the scoreboard. Each one is checked against what the game's routine (0xC680) paints: identical (`tests/test_imagenes.py`).

[![The drawings](imagenes/dibujos_peq.png)](imagenes/dibujos.png)

## The letters

![The letters](imagenes/fuente.png)
