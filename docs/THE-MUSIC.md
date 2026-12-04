# The music and the voice

## The song

There is **a single song**, on two PSG channels (A and B), the same on the menu and on both ending screens. The game hooks `call 0xDD00` into H.KEYI and on every interrupt the routine checks whether the note of each channel has frames left; if not, it plays the next one: four bytes, period (two), volume and length. A volume of 0xFF ends the song: H.KEYI becomes `ret` again and both channels go quiet (0xDD78). The scripts are in NBMUSC: channel A at 0x2000 (596 notes) and B at 0x2A00 (429), 4,919 frames each.

<audio controls src="musica/musica.mp3"></audio>

Played by the tape's engine in our emulator (`tools/musica.py`) and checked against openMSX register by register: **4,923 frames, 0 different** (`tools/coteja_psg.py`, `medidas/omsx_psg.txt`).

There is no music during the game: the sounds (steps, shot, death, enemies falling apart) go through the keyboard click bit of the PPI, with two half periods each routine leaves at 0xE919 (0xCE99).

## The voice

While loading, NB2 (0xC52C) says something through the same click bit: 0x5A0 bytes at one bit per sample, from bit 7 to 0, waiting 30 turns of `djnz` between samples, with interrupts off. It lasts 1.76 seconds.

<audio controls src="musica/voz.mp3"></audio>

Taken from our emulator: every change of the bit with its clock cycle, turned into 44.1 kHz.
