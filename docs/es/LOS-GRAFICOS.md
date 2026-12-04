# Los gr&aacute;ficos

La pantalla es SCREEN 2, pero el juego dibuja todo en un **b&uacute;fer lineal** en la RAM de la p&aacute;gina 1 (0x4000-0x5BCF): 0x280 bytes de color (un byte por car&aacute;cter, 32 x 20) y desde 0x4280 los patrones, 32 bytes por fila de p&iacute;xeles. Las salas y los sprites van a ese b&uacute;fer y de ah&iacute; a la VRAM, pasando el b&uacute;fer al orden de SCREEN 2 en la RAM de la p&aacute;gina 0 (0xC840, 0xD82F). No hay sprites del VDP.

## La pantalla de carga

Los 0x3800 bytes de NB1, que su propia rutina (0xCF6C) copia tal cual a la VRAM: patrones, nombres y colores.

![La pantalla de carga](../imagenes/carga.png)

## El men&uacute;

![El men&uacute;](../imagenes/menu.png)

El cami&oacute;n (0xB553, 8 x 29 caracteres) va al b&uacute;fer y de ah&iacute; a la VRAM para poder moverlo; las opciones grandes (0xBC95) y el diablo de Diabolic (0xB2D1) van directos a la VRAM.

## Los sprites

Cada tipo de objeto tiene su rutina (la tabla de 0xCF7E) y su dibujo en MOVDEC: un bit por p&iacute;xel, 16 o 24 p&iacute;xeles de ancho seg&uacute;n la rutina que lo pinta (0xC31B o 0xCC0B), con el alto de la tabla 0xC45F. Mirando a la izquierda, cada byte pasa por la tabla de 0xE800, que invierte sus bits. Cada fila de la hoja da el tipo y la rutina que lo usa.

[![Los sprites](../imagenes/sprites_peq.png)](../imagenes/sprites.png)

## Los dibujos de las salas

Los 143 dibujos de la tabla de 0x7338: alto y ancho en caracteres, los patrones y los colores (un byte por car&aacute;cter, o uno solo para todo si lleva el bit 7). Los colores est&aacute;n en un formato propio de 7 bits que 0xC7ED convierte con las tablas de 0xC825 y 0xC82D. Los dibujos 0x7C a 0x8B son los 16 objetos que se cogen, y 0x8C-0x8E las figuras fijas del marcador. Cada uno est&aacute; cotejado con lo que pinta la rutina del juego (0xC680): id&eacute;nticos (`tests/test_imagenes.py`).

[![Los dibujos](../imagenes/dibujos_peq.png)](../imagenes/dibujos.png)

## Las letras

![Las letras](../imagenes/fuente.png)
