# Secrets

What is marked **measured** is checked by running the game's routine in our emulator (`tools/repaso.py`, `tests/test_repaso.py`); the rest is read from the code, with its address.

## The 16 objects

There are 16 objects to pick up, each with its room, Y and X in the table at 0xE950 (a new game copies it from 0xE32B). Bowls carries three at most (0xE94D): he picks up the one less than three characters from his feet (0xCD93) and down drops the first one, if there is floor below (0xCEFE). Object 6 is in no room at the start.

## What each place asks for

- **The lift** (rooms 2, 7 and 12) only takes Bowls if he carries **object 4** (0xD6D6). **Measured**: without it he does not get on, with it he does.
- **The lift door** opens with the switch in room 24, carrying **object 3** (0xD337).
- **The door of room 45** does not let him past column 0x1C without **object 2** (0xD366).
- **Room 9**: with **object 5** on the lock, **object 6** appears in the room (0xD3A1). **Measured**: object 6 goes from no room to room 9.
- **Room 21**: with **object 7**, **5 bullets** (0xD3EC). **Measured**.
- **The reactor**, in room 12, asks first for **object 8** and then for **6**: each one stays there and leaves the inventory (0xD410, 0xE94B goes to 1 and then 2), and the picture of the reactor changes (0xD720: the instruction at 0xD736 is rewritten from `cpl` to `nop`).
- **The enemy of type 13** does not kill Bowls if he carries **object 1**: it falls apart when touched (0xD009).

## The eight switches

In room 44, eight switches in a row (X = 0x50, 0x60... 0xC0, at height Y = 0x10). Each one flips a bit of a combination drawn at random when the game starts, from the R register (0xC20E): the leftmost one, bit 7. When all eight are on and Bowls stands to the right of the last one, the game looks at the reactor (0xD7B7):

- with both parts, **the ending** (0xEED8);
- without them, **the game ends** (0xD7CD), as if the time had run out.

**Measured**, all three: each switch flips its bit, and with the full combination the game goes to 0xEED8 or to 0xD7CD depending on the reactor.

## The bullets

There are only bullets after visiting room 21 with object 7, and one in the air at a time (0xD1DA). They destroy any enemy except the rock, type 6 (0xD274).

## No cheats

The game reads no keyboard but the stick (GTSTCK and GTTRIG, keyboard or joystick), row 7 for STOP and BREAKX for CTRL+STOP; on the menu, row 0 for 1, 2 and 0. There are no hidden combinations.
