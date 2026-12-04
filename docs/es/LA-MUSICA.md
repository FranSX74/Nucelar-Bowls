# La m&uacute;sica y la voz

## El tema

Hay **un solo tema**, de dos canales del PSG (A y B), el mismo en el men&uacute; y en las dos pantallas de fin. El juego engancha `call 0xDD00` en H.KEYI y en cada interrupci&oacute;n la rutina mira si a la nota de cada canal le quedan cuadros; si no, pone la siguiente: cuatro bytes, periodo (dos), volumen y duraci&oacute;n. Un volumen 0xFF acaba el tema: H.KEYI vuelve a ser `ret` y los dos canales se callan (0xDD78). Los guiones est&aacute;n en NBMUSC: el canal A en 0x2000 (596 notas) y el B en 0x2A00 (429), 4.919 cuadros cada uno.

<audio controls src="../musica/musica.mp3"></audio>

Tocado por el motor de la cinta en nuestro emulador (`tools/musica.py`) y cotejado con openMSX registro a registro: **4.923 cuadros, 0 distintos** (`tools/coteja_psg.py`, `medidas/omsx_psg.txt`).

Durante la partida no hay m&uacute;sica: los sonidos (pasos, disparo, la muerte, los enemigos al deshacerse) van por el bit del clic del teclado del PPI, con dos semiperiodos que deja cada rutina en 0xE919 (0xCE99).

## La voz

Mientras carga, NB2 (0xC52C) dice algo por el mismo bit del clic: 0x5A0 bytes a un bit por muestra, del bit 7 al 0, con una espera de 30 vueltas de `djnz` entre muestra y muestra, sin interrupciones. Son 1,76 segundos.

<audio controls src="../musica/voz.mp3"></audio>

Sacada de nuestro emulador: cada cambio del bit con su ciclo de reloj, pasado a 44,1 kHz.
