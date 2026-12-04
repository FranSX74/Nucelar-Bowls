# Secretos

Lo marcado como **medido** se comprueba ejecutando la rutina del juego en nuestro emulador (`tools/repaso.py`, `tests/test_repaso.py`); lo dem&aacute;s est&aacute; le&iacute;do del c&oacute;digo, con su direcci&oacute;n.

## Los 16 objetos

Hay 16 objetos que se cogen, cada uno con su sala, Y y X en la tabla de 0xE950 (la partida nueva la copia de 0xE32B). Bowls lleva tres como mucho (0xE94D): coge el que est&eacute; a menos de tres caracteres de sus pies (0xCD93) y con abajo suelta el primero, si debajo hay suelo (0xCEFE). El objeto 6 no est&aacute; en ninguna sala al empezar.

## Lo que pide cada sitio

- **El ascensor** (salas 2, 7 y 12) solo sube a Bowls si lleva el **objeto 4** (0xD6D6). **Medido**: sin &eacute;l no se monta, con &eacute;l s&iacute;.
- **La puerta del ascensor** se abre con el interruptor de la sala 24, llevando el **objeto 3** (0xD337).
- **La puerta de la sala 45** no deja pasar de la columna 0x1C sin el **objeto 2** (0xD366).
- **La sala 9**: con el **objeto 5** encima de la cerradura, el **objeto 6** aparece en la sala (0xD3A1). **Medido**: el 6 pasa de no estar en ninguna sala a estar en la 9.
- **La sala 21**: con el **objeto 7**, **5 balas** (0xD3EC). **Medido**.
- **El reactor**, en la sala 12, pide primero el **objeto 8** y despu&eacute;s el **6**: cada uno se queda puesto y desaparece del inventario (0xD410, 0xE94B pasa a 1 y a 2), y el dibujo del reactor cambia (0xD720: la instrucci&oacute;n de 0xD736 se reescribe de `cpl` a `nop`).
- **El enemigo de tipo 13** no mata a Bowls si este lleva el **objeto 1**: se deshace al tocarlo (0xD009).

## Los ocho interruptores

En la sala 44, ocho interruptores en fila (X = 0x50, 0x60... 0xC0, a la altura Y = 0x10). Cada uno cambia un bit de una combinaci&oacute;n que se saca al azar al empezar la partida con el registro R (0xC20E): el de la izquierda, el bit 7. Cuando los ocho est&aacute;n encendidos y Bowls se pone a la derecha del &uacute;ltimo, el juego mira el reactor (0xD7B7):

- con las dos piezas, **el final** (0xEED8);
- sin ellas, **se acaba la partida** (0xD7CD), como si se hubiera acabado el tiempo.

**Medido** las tres cosas: cada interruptor cambia su bit, y con la combinaci&oacute;n completa se llega a 0xEED8 o a 0xD7CD seg&uacute;n el reactor.

## Las balas

Solo hay balas tras pasar por la sala 21 con el objeto 7, y una en el aire cada vez (0xD1DA). Deshacen a cualquier enemigo menos a la piedra, el tipo 6 (0xD274).

## Sin trucos

El juego no lee m&aacute;s teclado que la palanca (GTSTCK y GTTRIG del teclado o del mando), la fila 7 para STOP y BREAKX para CTRL+STOP; en el men&uacute;, la fila 0 para 1, 2 y 0. No hay combinaciones escondidas.
