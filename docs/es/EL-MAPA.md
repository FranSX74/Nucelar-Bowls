# El mapa

Las 45 salas, cada una montada en el b&uacute;fer por la rutina del juego (0xC51A), volcada a la VRAM por la suya (0xC840) en nuestro emulador y colocada por sus vecinas (la tabla de 0xE448: izquierda, derecha, arriba y abajo de cada sala; todas son rec&iacute;procas). Salen en una rejilla de 9 x 8.

[![El mapa](../imagenes/mapa_peq.png)](../imagenes/mapa.png)

La rejilla, con el n&uacute;mero de cada sala:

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

## C&oacute;mo est&aacute; guardada una sala

La lista de salas empieza en 0xA88B y cada una acaba en 0xFF. Cada entrada es un dibujo o un objeto:

- **Dibujo** (primer byte por debajo de 0xE0): el n&uacute;mero de dibujo de la tabla de 0x7338, la columna, la fila y cu&aacute;ntas veces se repite y hacia d&oacute;nde (en filas o en columnas), con un cuarto byte si la cuenta no cabe. Si el dibujo es s&oacute;lido (bit 6 de su cabecera), su rect&aacute;ngulo va a una lista que se escribe con la pila desde 0x5B80 hacia abajo (0xC630): con ella se chocan Bowls y sus balas.
- **Objeto** (0xE0 + tipo): Y, X, contadores, color y banderas, 5 bytes.

## Lo que hay en las salas

- La sala **16** es la de salida.
- El **ascensor** (tipo 23) va por el pozo de las salas 2, 7 y 12, de cinco en cinco salas; se llama con el interruptor de la sala 1.
- La **vagoneta** (tipo 27) empieza en la sala 39.
- El **reactor** est&aacute; en la sala 12 y los **ocho interruptores** del final en la 44.
- Puertas y cerraduras (tipo 26) en las salas 3, 9, 12, 21 y 45; interruptores (tipo 25) en la 1, la 13 y la 24.
- Pasos sin borde (tipo 21) en las salas 14, 15, 22, 23, 29, 30, 36 y 37: llevan a la sala vecina al pasar por un sitio concreto.
