# Curiosities

## Bytes that never arrive

NB4 (0xF97F) moves each file to where it runs, and three of its counts fall short:

- MPDBPP is copied with an `lddr` of 0x3185 bytes and the file has 0x3186: **its first byte never reaches** 0xA88B, which keeps what the BLOAD left there.
- MOVDEC, the same: 0x4CBA bytes out of 0x4CBB. Its first byte is the first of the first sprite (0x5BD0).
- Of STINPR 0x14FF bytes out of 0x1501 are copied (the last two never arrive), and of the music 0x1100 out of 0x1101 (NB3, 0x8732).

And the BASIC does `POKE &HF992,&HFF` before calling NB4: it is the low byte of that STINPR count (`ld bc,0x14FF`), which **is already 0xFF**.

## The voice runs past the file

NB2 says 0x5A0 bytes from 0xCF7A, but NB1 ends at 0xD4E4: the last 0x36 bytes of the voice are whatever was in that memory.

## What was in the memory

Between the loading screen and its routine, NB1 carries 0x6E4 bytes of `00 00 FF FF`: what the memory of the computer the tape was recorded on held. STINPR has more leftovers like that.

## Code nobody calls

Two STINPR routines that no instruction or table names and that never run in 45,000 frames of games: 0xEC68 (8 bytes to the VRAM, like the one at 0xC835) and 0xEF51 (the screen colour, the same as at 0xE9E9).

## Text in the middle of the code

At 0xC3C5, between two MPDBPP routines, seven bytes of text: `POMOT:E`.

## 1986 and 1987

The menu says &copy; DIABOLIC 1986, and the ending, DIABOLIC SOFTWARE 1987. The ending also announces the next adventure: STAR BOWLS.

## A hidden room

Behind room 45 there is a 46 that is nobody's neighbour. The switch in room 13 draws it **on top of** the room it is in (0xD31D, with room 0x2E and no objects): that is how pieces are added to a room without changing room.

## Code that rewrites itself

- The `jr` at 0xC3A2 has no fixed jump: 0xC316 sets its displacement to enter a series of bit shifts at the right place.
- The copy at 0xC421 mixes (`or c`) or copies (`ld a,c`) depending on what 0xC406 and 0xC416 write at 0xC426.
- The four drawing copies add or subtract 32 per row depending on whether the drawing is flipped (0xC6AC).
- The speaker keeps its two half periods inside two `ld` (0xCE9E).
- The reactor picture is masked with `cpl` / `and (hl)` or with `nop` / `or (hl)` (0xD728).

## The game loses interrupts

Sending the buffer to the VRAM (0xD82F) keeps interrupts off for almost a frame and a half: the VDP asks for the interrupt once per frame and, if it is not served before the next one, one is lost. It shows when checking against openMSX: to match both machines you have to count the interrupts served, not the frames. The clock does not notice, because it counts turns of the loop, and there is no music during the game.
