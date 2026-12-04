# Curiosidades

## Bytes que nunca llegan

NB4 (0xF97F) sube cada fichero a donde se ejecuta, y tres de sus cuentas se quedan cortas:

- MPDBPP se copia con `lddr` de 0x3185 bytes y el fichero tiene 0x3186: **su primer byte no llega** a 0xA88B, que se queda con lo que dej&oacute; el BLOAD.
- MOVDEC, igual: 0x4CBA bytes de 0x4CBB. Su primer byte es el primero del primer sprite (0x5BD0).
- De STINPR se copian 0x14FF bytes de 0x1501 (los dos &uacute;ltimos no llegan) y de la m&uacute;sica 0x1100 de 0x1101 (NB3, 0x8732).

Y el BASIC hace `POKE &HF992,&HFF` antes de llamar a NB4: es el byte bajo de esa cuenta de STINPR (`ld bc,0x14FF`), que **ya vale 0xFF**.

## La voz se pasa del fichero

NB2 dice 0x5A0 bytes desde 0xCF7A, pero NB1 acaba en 0xD4E4: los &uacute;ltimos 0x36 bytes de la voz son lo que hubiera en esa memoria.

## Lo que hab&iacute;a en la memoria

Entre la pantalla de carga y su rutina, NB1 lleva 0x6E4 bytes de `00 00 FF FF`: lo que ten&iacute;a la memoria del ordenador donde se grab&oacute; la cinta. En STINPR quedan otros restos as&iacute;.

## C&oacute;digo que nadie llama

Dos rutinas de STINPR que ninguna instrucci&oacute;n ni tabla nombra y que no se ejecutan en 45.000 cuadros de partidas: 0xEC68 (8 bytes a la VRAM, como la de 0xC835) y 0xEF51 (el color de la pantalla, la misma que hay en 0xE9E9).

## Texto en medio del c&oacute;digo

En 0xC3C5, entre dos rutinas de MPDBPP, siete bytes de texto: `POMOT:E`.

## 1986 y 1987

El men&uacute; dice &copy; DIABOLIC 1986, y el final, DIABOLIC SOFTWARE 1987. El final anuncia tambi&eacute;n la siguiente aventura: STAR BOWLS.

## Una sala escondida

Detr&aacute;s de la sala 45 hay una 46 que no es vecina de ninguna. El interruptor de la sala 13 la dibuja **encima** de la sala en la que est&aacute; (0xD31D, con la sala 0x2E y sin objetos): es como se a&ntilde;aden trozos a la sala sin cambiar de sala.

## C&oacute;digo que se reescribe

- El `jr` de 0xC3A2 no tiene salto fijo: 0xC316 le pone el desplazamiento para entrar en una serie de desplazamientos de bits por el sitio justo.
- La copia de 0xC421 mezcla (`or c`) o copia (`ld a,c`) seg&uacute;n lo que escriban 0xC406 y 0xC416 en 0xC426.
- Las cuatro copias de dibujos suman o restan 32 por fila seg&uacute;n el dibujo vaya volteado (0xC6AC).
- El altavoz lleva sus dos semiperiodos dentro de dos `ld` (0xCE9E).
- El dibujo del reactor se enmascara con `cpl` / `and (hl)` o con `nop` / `or (hl)` (0xD728).

## El juego pierde interrupciones

El volcado del b&uacute;fer a la VRAM (0xD82F) tiene las interrupciones cortadas casi cuadro y medio: el VDP pide la interrupci&oacute;n una vez por cuadro y, si no se atiende antes de la siguiente, una se pierde. Se ve al cotejar con openMSX: para casar las dos m&aacute;quinas hay que contar las interrupciones atendidas, no los cuadros. El reloj no lo nota, porque cuenta vueltas del bucle, y en la partida no suena m&uacute;sica.
