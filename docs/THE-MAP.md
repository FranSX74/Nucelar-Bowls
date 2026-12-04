# The map

The 45 rooms, each built in the buffer by the game's routine (0xC51A), sent to the VRAM by its own (0xC840) in our emulator and placed by its neighbours (the table at 0xE448: left, right, up and down of each room; all of them reciprocal). They make a 9 x 8 grid.

[![The map](imagenes/mapa_peq.png)](imagenes/mapa.png)

The grid, with the number of each room:

|   |   |   |   |   |   |   |   |   |
|---|---|---|---|---|---|---|---|---|
|   |   |   | 1 | 2 | 3 | 4 | 5 |   |
|   |   |   | 6 | 7 | 8 | 9 | 10 |   |
|   |   |   | 11 | 12 | 13 | 14 | 15 |   |
| 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 |
| 25 | 26 | 27 | 28 | 29 | 30 | 31 | 32 |   |
| 33 | 34 |   | 35 | 36 | 37 | 38 |   |   |
|   | 39 | 40 | 41 |   |   | 42 | 43 |   |
|   |   |   |   |   |   | 44 | 45 |   |

## How a room is stored

The list of rooms starts at 0xA88B and each one ends in 0xFF. Each entry is a drawing or an object:

- **Drawing** (first byte below 0xE0): the drawing number in the table at 0x7338, the column, the row and how many times it repeats and which way (rows or columns), with a fourth byte when the count does not fit. If the drawing is solid (bit 6 of its header), its rectangle goes to a list written with the stack from 0x5B80 downwards (0xC630): Bowls and his bullets collide with it.
- **Object** (0xE0 + type): Y, X, counters, colour and flags, 5 bytes.

## What is in the rooms

- Room **16** is the starting one.
- The **lift** (type 23) runs along the shaft of rooms 2, 7 and 12, five rooms at a time; it is called with the switch in room 1.
- The **wagon** (type 27) starts in room 39.
- The **reactor** is in room 12 and the **eight switches** of the ending in 44.
- Doors and locks (type 26) in rooms 3, 9, 12, 21 and 45; switches (type 25) in 1, 13 and 24.
- Passages without an edge (type 21) in rooms 14, 15, 22, 23, 29, 30, 36 and 37: they lead to the next room when Bowls goes through a given spot.
