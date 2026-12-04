# The game

*Nuclear Bowls* is Diabolic's first game, published by Zigurat in 1986. The game's listings say that Bowls is the chief engineer of the most powerful nuclear power plant in the world and that, when he gets to work, the reactor has melted down. On the tape that is a plant of **45 rooms** walked screen by screen, a clock running down and a reactor missing two parts.

![The menu](imagenes/menu.png)

## The menu

**1** keyboard (cursors and space), **2** joystick, **0** play (0xEB8B reads row 0 of the keyboard). While the music plays the truck stands still; when it ends the truck starts moving: each turn of the menu shifts its picture one bit (0xEC84).

![The menu truck moving](imagenes/menu.gif)

## The game

Bowls starts in room 16 with **5 lives**, the clock at **1:31** and nothing in his hands. He walks left and right, jumps with up, fires with space (if he has bullets), drops the first object he carries with down and picks up the ones he finds at his feet. Touching an enemy kills; after dying you go back to the last room you entered, as you entered it (0xC8B3). **STOP** pauses the game until a key is pressed, and **CTRL+STOP** ends it.

The clock goes down a minute every 4 x 256 turns of the game loop (0xC27F). In the starting room each turn takes 1.99 frames: **a minute of the clock is 40.9 seconds** (measured, `tools/repaso.py`), and the 1:31 last a bit over an hour, less in rooms with more objects, where each turn takes longer.

A real game in our emulator, with keys: right and a jump now and then. Bowls goes into room 17 and there the diamonds finish him.

![A game](imagenes/partida.gif)

## The goal

Put the two parts of the reactor in place (room 12) and switch on the eight switches of room 44. The whole way is in [Secrets](SECRETS.html).

## The two endings

If the time runs out, all lives are lost, CTRL+STOP is pressed or the switches are turned on without mending the reactor, the skull banner comes up (0xD7CD); with the reactor mended, the congratulations and the announcement of the next adventure (0xEED8). Both screens, painted by the game's code:

![The end](imagenes/fin_mal.png) ![The ending](imagenes/fin_bien.png)
