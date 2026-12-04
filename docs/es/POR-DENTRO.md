# Por dentro

## Rehacer la cinta

Hace falta la cinta en la ra&iacute;z del repositorio como `nuclearbowls.tsx` (la de la base de datos de Araubi; el `Makefile` comprueba su sha256), `make`, `pasmo` y Python 3:

    make verify     # extrae los ficheros, traza, genera los listados y rehace la cinta
    make sanity     # ni un byte sin explicar, ning&uacute;n dato le&iacute;do como c&oacute;digo
    make test       # las pruebas, con nuestro emulador

`make verify` ensambla los ocho listados y monta la cinta con ellos y con el cargador en BASIC (`tools/monta_cinta.py`): sale **id&eacute;ntica a la original**, sha256 incluido.

| Fichero | Bytes | Se ejecuta en | C&oacute;digo | Comentado |
|---|---|---|---|---|
| `src/cargador.bas` | 512 | (BASIC) | - | - |
| `src/nb1.asm` (NB1) | 17.501 | 0x9088 | 13 | 100 % |
| `src/nb2.asm` (NB2) | 36 | 0xC52C | 36 | 91 % |
| `src/nb3.asm` (NB3) | 113 | 0x8700 | 97 | 98 % |
| `src/musica.asm` (NBMUSC) | 4.353 | 0x2000 | 0 | - |
| `src/movdec.asm` (MOVDEC) | 19.643 | 0x5BD0 | 0 | - |
| `src/mpdbpp.asm` (MPDBPP) | 12.678 | 0xA88B | 6.000 | 81,9 % |
| `src/stinpr.asm` (STINPR) | 5.377 | 0xDC00 | 1.474 | 48,6 % |
| `src/nb4.asm` (NB4) | 97 | 0xF97F | 89 | 100 % |

Ninguna rutina se queda por debajo del 10 % de comentarios, y todos los datos tienen nombre: las salas, los 143 dibujos, los sprites de cada tipo, los dos canales de la m&uacute;sica, las tablas y los textos.

## La carga

Un cargador en BASIC guardado como texto, de 14 l&iacute;neas (`src/cargador.bas`): SCREEN 2, tres `BLOAD"cas:",R` (la pantalla de carga, la voz y NB3, que busca la ranura con RAM en las p&aacute;ginas 0 y 1), y luego la m&uacute;sica y MOVDEC, que NB3 copia a la RAM de la p&aacute;gina 0 (0x0000 y 0x1200), MPDBPP, STINPR con `BLOAD"cas:",&H3800` (a 0xC000) y NB4, que lo sube todo a su sitio, borra lo que sobra y salta a 0xE980.

## El programa

- **El arranque** (0xE980): busca otra vez la RAM, deja la BIOS en la p&aacute;gina 0 y RAM en la 1, y monta el men&uacute;.
- **El bucle** (0xC25B): cada objeto su rutina (tabla 0xCF7E), los fondos que tapaban vuelven al b&uacute;fer, lo que ha cambiado va a la VRAM, los objetos se pintan en su sitio nuevo, los bordes de la sala, el reloj y el altavoz.
- **Los objetos**: fichas de 16 bytes desde 0xE3A0, Bowls la primera: tipo, X, Y, dx, dy, cuadro, su sitio en la lista de dibujo, ancho, contadores, alto, color y banderas.
- **Los choques**: con la lista de rect&aacute;ngulos s&oacute;lidos que deja el montaje de la sala (0xCB04), y entre objetos p&iacute;xel a p&iacute;xel sobre sus dibujos (0xCCC0).
- **La m&uacute;sica**: en H.KEYI, con la RAM puesta en la p&aacute;gina 0 mientras dura (0xDD00).

## Los cotejos

Nada de lo que muestra la web es una captura: nuestro emulador (`tools/nb_run.py`) es un Philips VG-8020 con su BIOS de verdad (la ROM de openMSX), las ranuras que cambia el puerto 0xA8 y la cinta, y hace los pasos del cargador en BASIC uno a uno. Todo se coteja con openMSX en la misma m&aacute;quina; lo medido est&aacute; en `medidas/`.

- **M&uacute;sica**: los registros del PSG cuadro a cuadro: 4.923 cuadros, **0 distintos**.
- **Imagen**: la VRAM entera a las 100, 300 y 600 interrupciones de empezar la partida: **0 bytes distintos** de 16.384.
- **Ritmo**: las vueltas del bucle en esas interrupciones, 50, 167 y 338 contra 50, 165 y 335 de openMSX (1 % m&aacute;s r&aacute;pido); y el coste de cada paso del bucle, dentro del 1 %. Los GIF van a ese ritmo.
- **Dibujos**: los 141 dibujos sencillos, id&eacute;nticos a lo que pinta la rutina del juego.

## Las herramientas

| Herramienta | Qu&eacute; hace |
|---|---|
| `tools/tsx_parse.py`, `prepara.py`, `monta_cinta.py` | de la cinta a los ficheros, y de los listados a la cinta |
| `tools/traza.py`, `z80trace.py`, `mkasm.py` | el trazado del juego entero y los listados |
| `tools/datos.py`, `salas.py`, `anota.py`, `variables.py` | los datos por su estructura y los comentarios autom&aacute;ticos |
| `tools/nb_run.py` | el emulador |
| `tools/musica.py`, `psg.py`, `coteja_psg.py` | la m&uacute;sica, la voz y su cotejo |
| `tools/gifs.py`, `imagenes.py`, `coteja_vram.py` | los GIF, las im&aacute;genes y su cotejo |
| `tools/repaso.py`, `cobertura.py`, `semillas.py` | las pruebas de los secretos; lo ejecutado jugando |
| `tools/omsx_*.tcl` | las sondas de openMSX |
