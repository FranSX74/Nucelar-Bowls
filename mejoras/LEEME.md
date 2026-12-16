# Nuclear Bowls mejorado (MSX)

Versión de *Nuclear Bowls* (Diabolic / Zigurat, 1986) sin ralentizaciones, hecha sobre el desensamblado de este
repositorio. El juego es el mismo: mismas salas, mismos enemigos, mismas reglas. Cambia cómo se pinta.

## Qué cambia

- **Ritmo fijo.** Cada vuelta del juego dura lo mismo con pocos o con muchos enemigos. El original iba a 40 ms en
  una sala vacía y hasta 200 ms en la sala de la vagoneta.
- **Cuatro niveles, elegidos en el menú:**

  | Nivel | Cuadros por vuelta | 50 Hz | 60 Hz | Control en el aire | Balas | Hitbox de Bowls |
  |---|---|---|---|---|---|---|
  | ÉPICO | 2 | 40 ms | 33 ms | no: el salto original | 5 | exacto |
  | DIFÍCIL | 3 | 60 ms | 50 ms | sí | 5 | exacto |
  | NORMAL (por defecto) | 3 | 60 ms | 50 ms | sí | 10 | 2 pixels menos por lado |
  | FÁCIL | 4 | 80 ms | 67 ms | sí | 15 | 3 pixels menos por lado |

- **Control en el aire.** En el original, el salto sigue con el avance del principio: vertical con arriba, largo
  con la diagonal. Con control en el aire, durante el salto o la caída Bowls avanza 3 pixels por vuelta hacia el
  lado pulsado y cae en vertical sin pulsar. La altura y el avance máximo son los del original.
- **Balas.** Al empezar y al recoger la munición, Bowls tiene las balas del nivel. En NORMAL y FÁCIL la barra del
  marcador se acorta por pixels, en proporción a las balas que quedan.
- **Hitbox.** El choque con los enemigos sigue siendo pixel a pixel, pero en NORMAL y FÁCIL se recorta el borde
  de fuera de Bowls: un pixel suyo cuenta si en su fila hay dibujo de Bowls 2 pixels o más (3 en FÁCIL) a cada
  lado, y en su columna otro tanto encima y debajo. Bowls está dibujado con líneas de 1 pixel: por eso no se
  puede quitar 1 pixel a todo el dibujo, porque casi no quedaría nada. El suelo y las paredes no cambian.
- **Bowls en sprites de colores.** Bowls va en sprites de 16x16: una mitad arriba y otra abajo, con hasta 4
  capas de un color cada una. Los colores salen de `arte/bowls_color.png` (9 cuadros: 0-5 andar, 6-8 la muerte;
  los dibujos miran como en el juego sin voltear). `arte.py` lo convierte: descarta los pixels con alfa < 50 % y
  lleva cada uno al color MSX1 más cercano. Los choques no cambian: el dibujo original sigue en la lista de
  dibujos, pero ya no se pinta en el búfer. Con `SPR_ON` = 0 (STINPR) Bowls se pinta como en el original.
- **Menú y mandos como en MSX.** Sin elegir teclado o mando: los cursores y el mando 1 valen siempre. El menú
  muestra FACIL, NORMAL, DIFICIL y EPICO con las letras grandes del original, en color 13, y la opción elegida en
  color 8. A la derecha, los créditos (SPECTRUM y sus autores en color 13, MSX y los suyos en color 4) y, abajo,
  ©1986 y el diablo. Arriba y abajo cambian el nivel; el disparo (espacio o botón 1) empieza la partida. Pausa: STOP o el
  botón 2 del mando 1, y otra vez para seguir. CTRL+STOP acaba la partida, como en el original. En las pantallas
  del final vale una tecla o el disparo.
- **Trucos: F4 vidas infinitas, F5 inmunidad.** Cada tecla los enciende y los apaga, en cualquier momento de la
  partida. Encendidos, se ven en el marcador: una V y una I a la derecha. Siguen encendidos en la partida
  siguiente.
- **Música en PT3.** La canción del menú es `music/song4.pt3`, y vuelve a empezar al acabar. En la partida suenan
  `song1`, `song2` y `song3`, una detrás de otra, y después otra vez la primera. Hay dos versiones con otras
  canciones (ver «Otras músicas»). F3 apaga y
  enciende la música de la partida. La pausa la calla. El camión del menú se mueve desde el principio: antes
  esperaba a que acabara la música. `vuelca_columnas` (STINPR 0xECA8) corta ahora las interrupciones columna a
  columna: antes las cortaba unos 3 cuadros seguidos y la música del menú perdía la mitad de los ticks.
- **Modo música.** En el menú, F1 escribe SONG 1 en verde (color 12) 24 pixels por debajo de FRANCISCO PAZ, en la
  columna de MSX: es la canción del menú, la
  que suena. Derecha e izquierda tocan la canción siguiente o la anterior, todas las de la versión, y cada una
  vuelve a empezar al acabar. Al empezar la partida se quita. `MM_TECLAS` (MPDBPP, desde `MENU_TECLAS`) va en
  trozos en los huecos de MPDBPP (0xD9BF, 0xD910, 0xC87D, 0xCAE5 y 0xC2BB). Llama a `MU_EMPIEZA` (STINPR) con
  C = 0x80 + la canción: `PT_START` la toca en el modo del menú, que ahora repite la que suena. `PT_CANTAS`
  (`musica.py`, en `out/musica.inc`) es el número de canciones distintas.
- **NUCELAR BOWLS.** En el camión del menú y en la chimenea de la pantalla de carga, la L y la E de NUCLEAR
  cambian de sitio. La voz de la carga también dice «Nucelar Bowls»: `voz.py` pasa `voz/nucelar_bowls.mp3`
  (hecho con TTSMaker) a 1 bit, a 6469 Hz, la frecuencia del bucle de NB2. Usa el signo de la voz filtrada
  (200-3000 Hz), con realce de agudos e histéresis. En silencio, el clic se queda en 1, como en la original.
- **La pantalla de carga espera.** Al acabar la carga, la pantalla se queda hasta una tecla o el disparo
  (`CARGA_ESPERA`, STINPR 0xEE8B). NB4 y la ROM saltan ahí en vez de a 0xE980.
- **Versión en ROM.** Una MegaROM ASCII8 de 64 KB que arranca sola: la pantalla de carga y la voz, y con una
  tecla el menú. Ver «La ROM».
- **El rombo, con su primer byte.** NB4 no copiaba el primer byte de MOVDEC (0x5BD0, un pixel del primer cuadro
  del enemigo rombo), que se quedaba con lo que hubiera en la RAM. Ahora lo copia.
- **Bowls se ve entero en el borde derecho.** El original no volcaba la columna 31 con Bowls pegado al borde.

## Medidas

openMSX, Philips VG-8020 (MSX1, 50 Hz), Bowls quieto en la sala, milisegundos por vuelta (media):

| Sala | Original | Mejorado sin límite | Mejorado (ÉPICO) |
|---|---|---|---|
| 16 (salida, 1 ficha) | 39 | 10 | 40 |
| 1 | 82 | 25 | 40 |
| 5 | 103 | 30 | 40 |
| 7 | 100 | 34 | 39 |
| 30 | 111 | 41 | 42 |
| 34 | 118 | 36 | 40 |
| 20 | 123 | 45 | 44 |
| 33 | 125 | 45 | 45 |
| 12 | 128 | 46 | 47 |
| 44 (interruptores) | 79 | 15 | 40 |
| 39 (vagoneta) | 199 | 49 | 49 |

En las salas 12, 20 y 33 la media incluye las muertes de Bowls (está quieto y le matan). La sala 39 es la única
que no llega a 40 ms: allí el juego va a 49 ms, cuatro veces más rápido que el original.

Probado también en Sony HB-20P (MSX1, 50 Hz) y Panasonic FS-A1WX (MSX2+, 60 Hz). El turbo R no tiene puerto de
cinta.

## Cómo funciona

El juego pinta todo por software en un búfer de RAM (0x4000) y manda a la VRAM lo que cambia. Cada vuelta: los
objetos se mueven, se pintan en el búfer, se vuelcan a la VRAM y se borran del búfer.

| Cambio | Dónde | Efecto |
|---|---|---|
| Volcado directo del búfer a la VRAM, sin las dos copias por la RAM de la página 0 | `VR_RECT` | −58 % de tiempo |
| Se vuelca la unión del rectángulo anterior y el actual de cada objeto, no un margen fijo (4 caracteres para la vagoneta) | `VUELCA_UNION` | −15 % |
| Pintar (OR) y reponer el fondo con bucles desenrollados; reponer con LDI | `REPONE_RAPIDO`, `PINTA_RAPIDO` | sala 39: −15 % |
| Dibujos desplazados sin registros índice; los de 24 píxeles se escriben con PUSH | `D24_RAPIDO`, `D16_RAPIDO` | sala 39: −11 % |
| En la sala de los interruptores solo se mandan los colores que cambian | `VA_RAPIDO` | sala 44: −72 % |
| Limitador por cuadros (JIFFY y HALT), con recuperación si una vuelta se pasa | `LIMITA` | ritmo fijo |
| El altavoz (pasos, disparo, muerte) suena dentro de la espera del limitador | `LIMITA` | su tiempo ya no se suma |
| Menú: arriba y abajo, disparo | `MENU_TECLAS` (MPDBPP 0xD960), `MT_PINTA` (STINPR) | elige el nivel y empieza |
| Cursores y mando 1 a la vez | `palanca` (MPDBPP 0xCAE2) → `PALANCA2` (STINPR) | sin elegir control |
| Pausa con STOP o botón 2 | `teclas_stop` (MPDBPP 0xC2B2) → `PAUSA` (STINPR) | pausa de ida y vuelta |
| En el aire, el avance sigue a la palanca | `AIRE` (MPDBPP 0xC323) | salto controlable |
| Balas por nivel | `BALAS_NIVEL` (MPDBPP 0xD7FD), `BALA_MARCA`, `MARCADOR` (MPDBPP 0xD870) | 5, 10 o 15 balas; barra por pixels |
| Bowls en sprites: del dibujo de la lista a los patrones 0 y 4 (VRAM 0x3800), atributos en 0x1B00, R1 = 0xE2 | `SPRITE_BOWLS` (STINPR 0xF105), `ES_BOWLS` (MPDBPP 0xC40D), `MT_SNS` | sin colour clash |
| Música PT3 en la interrupción | `musica` (STINPR 0xDD00) → `PT_FRAME` (`src/pt3.asm`, RAM de la página 0) | menú y partida |
| Bowls más pequeño para los choques | `TOCA_BYTE` (MPDBPP 0xCC13), `TB_CALC` (STINPR) | hitbox por nivel |

El código nuevo está en `src/nuevo.asm`. Va en el hueco libre de STINPR (0xDDA0-0xE32A: ceros que nadie lee ni
escribe, comprobado con puntos de observación en 6.000 cuadros) y en el sitio del volcado viejo de MPDBPP
(0xD82F-0xD8F7), del volcado directo (0xD960-0xD9D8), de los bucles viejos de `dibuja_16` (0xC321-0xC357) y `dibuja_24`
(0xCC11-0xCC4F) del cuerpo viejo de `vuelca_arriba` (0xD7FD-0xD82E) y lo que sobra tras `VA_RAPIDO` (0xD870-0xD8F7). El limitador (`LIMITA`) va en 0xD9D9-0xDA10, el sitio de `ficha_libre_volcado` y de las
variables del volcado viejo. La tabla de rectángulos de `VUELCA_UNION` (17 fichas) y las variables de
`margen_x` y `margen_y` van en la RAM libre de 0x5B84-0x5BCB, entre la lista de rectángulos sólidos y MOVDEC;
0x5B80-0x5B83 quedan a cero porque la lista de rectángulos acaba en el cero de 0x5B80.
`VA_RAPIDO` guarda su copia de 128 bytes en la RAM de la página 0 (0x1800), que el juego no usa.
Todas las direcciones del original siguen en su sitio: `build.py` comprueba el tamaño de cada módulo.

## Construir

Hace falta `pasmo`, `sjasmplus` (para la música), `ffmpeg` (para la voz) y Python 3 con numpy. La cinta original (`nuclearbowls.tsx` en la raíz) solo hace falta para las
pruebas: la cinta mejorada sale de los listados.

    python3 mejoras/build.py       # los ocho modulos en mejoras/out/ (STINPR y MPDBPP con las mejoras)
                                   # (la musica, con musica.py: hace falta sjasmplus)
    python3 mejoras/cinta.py       # mejoras/out/NuclearBowls_mejorado.tsx y .cas
    python3 mejoras/rom.py         # mejoras/out/NuclearBowls_mejorado.rom (despues de build.py)

Con `trucos` detrás de cada orden salen las de trucos (`NuclearBowls_trucos`). Con `musica1` o `musica2` salen
las versiones con otras canciones (`NuclearBowls_mejorado_musica1` y `_musica2`, módulos en `out/musica1` y
`out/musica2`). Si se construyen varias, la normal va la última: `out/` guarda algunos ficheros comunes.

Se carga con `RUN"CAS:"`, igual que la original.

## Probar

| Script | Qué hace |
|---|---|
| `coteja.py <vueltas> <semilla> parches` | Original y mejorado en el emulador del repositorio, con las mismas teclas por vuelta: compara VRAM y RAM del juego en cada vuelta. `SALA=n` empieza en otra sala. |
| `prueba_todo.sh` | `coteja.py` con 4 semillas y en 13 salas. Salida en `cotejo.txt`. |
| `salas.py <vueltas> parches` | Duración de la vuelta en cada sala (`SINLIMITE=1`, `PERFIL=1` para el reparto por rutina). |
| `perfil.py <cuadros>` | Reparto del tiempo por rutina jugando al azar. |
| `openmsx/mide.sh <cinta> <salida> <segundos> [máquina]` | La cinta en openMSX sin pantalla: apunta el tiempo de cada vuelta (`NB_SALA`, `NB_QUIETO`, `NB_LIMITE`). |
| `emu.py` | El emulador del repositorio con HALT, que usa el limitador. |

Resultado del cotejo en el nivel ÉPICO (el único igual que el original): VRAM idéntica vuelta a vuelta en todas
las salas probadas. Tres diferencias, las tres esperadas:

- 0xE919 (el sonido) tras una muerte: el tono de la muerte sale del registro R, que depende del tiempo.
- 0xE91B (la combinación de los interruptores del final): sale del registro R al empezar la partida.
- La columna 31 con Bowls en el borde derecho (ver arriba).

Para cotejar, el nivel ÉPICO se pone a mano en la copia de STINPR (`NIVEL` = 0, `LIMITE` = 2).

## Pendiente

- La sala 39 (vagoneta) va a 49 ms. Para bajar de 40 ms habría que acelerar el pintado de la vagoneta (dos fichas
  de 4x4 caracteres).
- Probar en un MSX real con cinta.

## STINPR más largo

STINPR crece de 0x1501 a 0x1640 bytes (0xDC00-0xF23F). El código nuevo de 0xF101-0xF23E (`alto.asm`) va en RAM
que el juego no usa: su pila está en 0xF2BC-0xF2FF. Para eso NB4 cambia (`src/nb4.asm`): copia 0x163F bytes en
vez de 0x14FF, y su pila pasa de 0xF200 a 0xF300 para no pisar lo copiado. El cargador propio ya no hace el
POKE &HF992,&HFF.

## Las capas de color en la cinta

La imagen (`out/imagen.bin`: los patrones de `arte.py` y el código `src/sb0.asm`) va en un bloque nuevo, NBSPR,
detrás de la música. El cargador BASIC propio (`src/cargador.bas`) lo carga con la línea 95 (`BLOAD"cas:",R`):
NBSPR deja 2 KB en la VRAM 0x3800 y el resto en 0x1B80. Antes de empezar el juego, NB4 llama a `INIT_ARTE` (MPDBPP
0xD8EC), que lo pasa todo a la RAM 0x3100, debajo de la BIOS, que el juego no usa. `SPRITE_BOWLS` (STINPR) pone la
RAM en la página 0 en cada vuelta, ya en el vblank, y llama a `SB0`, que sube las capas del cuadro de ese momento.
El volteo se hace al subirlas, con una tabla de 256 bytes (0x3F00).

## Bowls pasa por detrás

`arte.py` saca de la lista de salas del MPDBPP original las zonas por las que Bowls pasa por detrás
(`out/zonas.inc`, con un índice por sala en `out/zidx.inc`):

- Cortinas, las piezas 45 y 46 cuando no son sólidas: Bowls no se ve.
- Tuberías, la pieza 113: Bowls solo se ve donde el fondo es negro (color 0 o 1).
- La señal del camión de la sala 41, la pieza 114: Bowls no se ve, como en las cortinas. La señal tapa el hueco
  del piso de arriba por el que se pasa de un piso a otro.

Si Bowls toca una zona, `SB0` hace una máscara de 16x32 con la pantalla en RAM del juego (0x4000 y 0x4280) y la
aplica a cada capa al subirla. Las capturas de todas las salas con el número de cada pieza están en
`arte/piezas/` (`piezas.py`).

## La sala 0

A la derecha de la sala 41 está la sala 0 (la vecina 0 de la tabla 0xE448), como en Spectrum: un suelo, un murciélago
y una nube, que se repite hacia la derecha. El original se colgaba al entrar: NB4 no copiaba el primer byte de
MPDBPP (0xA88B), que es el principio de la sala 0, y la sala se leía mal. NB4 copia ahora 0x3186 bytes.

En Spectrum, la sala 0 no tiene salida: por la izquierda tampoco vuelve a la 41, y Bowls se queda allí hasta
perder todas las vidas. En la versión mejorada la sala 41 está cerrada por la derecha: en lugar de las tuberías
(pieza 62 x 5) tiene la columna cian de la sala 43 (pieza 79 x 4), que llega hasta el suelo. Ocupa los mismos
3 bytes (MPDBPP 0xB1BD). Con F1 y F2 de la cinta de trucos se puede ir aún a la sala 0.

## El menú y las letras

- `letras.py borrador` hace `arte/letras_menu.png`: las letras grandes del dibujo original (A, C, D, E, I, L, O, R)
  y un borrador de F, N, M y P, en casillas de 16x16 (x = 4 + 20 n, y = 4), blanco sobre negro. Se puede retocar
  en Pinta: cuenta como letra todo pixel claro, y el ancho de cada letra es el de su pixel más a la derecha.
- `letras.py` (lo llama `build.py`) compone FACIL, NORMAL, DIFICIL y EPICO en `out/opciones.bin`: 4 palabras de 2
  filas de 10 caracteres (640 bytes), que `build.py` pone en el sitio del dibujo de las opciones de MPDBPP
  (0xBC98). `OPCIONES` (STINPR) las pinta en las filas 9-10, 13-14, 17-18 y 21-22, desde la columna 2; `MT_PINTA`
  pone el color de cada una en sus dos filas: no hay choque de colores.
- `CREDITOS` (STINPR) escribe los créditos con la letra del juego (textos en 0xED0A) y sus colores. Sustituye a
  PROGRAMADO POR, VERSION MSX y © DIABOLIC 1986.
- El diablo va abajo a la derecha (VRAM 0x11B0, filas 17-23, columnas 22-31), con sus colores. `pinta_dibujo` hace
  una pasada de más que escribe una línea debajo del dibujo; ahí cae en la tabla de nombres y `DIABLO` repone
  esos 10 nombres.
- `build.py` cambia también la L y la E de NUCLEAR: en el camión (MPDBPP 0xB555, bytes 16-18 y 19-21 de cada
  línea) y en NB1 (la pantalla de carga: columna 12, líneas 60-67 y 69-76).
- `OPCIONES`, `CREDITOS`, `DIABLO` y `VIDA_MENOS` van en el sitio del código del menú que elegía teclado o mando
  (0xEB8B-0xEC25). `PALANCA2`, `PAUSA`, `ESPERA`, `MT_PINTA` y `TECLAS_TRUCO` van en `alto.asm`.

## La música en PT3

Antes, `vuelca` (MPDBPP 0xC840) pasaba los colores de la zona de juego por la RAM 0x0000-0x13FF, y
`vuelca_columnas` (STINPR 0xECA8) ponía allí las columnas de patrones una detrás de otra. Ahora `vuelca` manda los
colores derechos a la VRAM (8 bytes iguales por color, 31 ciclos entre OUT), y `vuelca_columnas` pasa todas las
columnas por los mismos 256 bytes. Lo que llega a la VRAM es igual, comparado en el emulador del repositorio. Así
quedan libres 0x0100-0x13FF para la música.

`vuelca` oculta también los sprites al empezar (0xD0 en la VRAM 0x1B00). Antes, mientras se redibujaba la sala
nueva, Bowls se veía un momento donde había salido de la anterior. `SPRITE_BOWLS` lo vuelve a poner en la vuelta
siguiente.

### Otras músicas

`musica.py` tiene las canciones de cada versión en `CONJUNTOS`:

| Versión | Menú | Partida |
|---|---|---|
| normal | `song4` | `song1`, `song2`, `song3` |
| `musica1` | `new_menu` | `new_song1`, `new_song2`, `new_song3` |
| `musica2` | `new_menu2` | `new_song4`, `new_song5`, `new_song6` |
| `musica3` | `new_menu2` | `new_song1` a `new_song6` y `UINARMY` (dos vueltas) |

Las tres primeras caben enteras. Las canciones de `musica3` ocupan 15.880 bytes y no caben: hay 9.315 libres. Por
eso van comprimidas en ZX0 (`COMPRIMIDAS` en `musica.py`): 5.903 bytes. El reproductor se ensambla con `PT_ZX0=1` y
descomprime la canción que empieza en `PT_BUF` (0x0100, 2.953 bytes, la mayor). Si la canción ya está allí (la del
menú al volver a empezar, o la misma dos veces seguidas en la lista), no la descomprime otra vez. Con `PT_ZX0=1`,
`PT_LISTA` tiene sitio para 11 canciones. Quedan libres unos 360 bytes. Descomprimir cuesta hasta unos 290.000 ciclos (80 ms): al
cambiar de canción en la partida el juego se para unos 4 cuadros. Las demás versiones no cambian (`PT_ZX0=0`).

Todas suenan en el reproductor igual que en el de referencia, tick a tick.

El reproductor (`src/pt3.asm`) sale de `z80/cfpt3.asm` de ChipForge. El cálculo es el mismo, comparado allí tick
a tick con el reproductor de S.V. Bulba. Aquí cambia cómo lee el fichero: `pt_rd` suma la dirección de la canción.
`musica.py` lo ensambla con `sjasmplus` y pone las canciones en los huecos de la RAM de la página 0:

| RAM de la página 0 | Qué hay |
|---|---|
| 0x0000-0x00FF | el juego: los volcados a la VRAM, columna a columna (`vuelca_columnas`) |
| 0x0100-0x17FF | canciones |
| 0x1800-0x187F | `VA_COPIA` |
| 0x1880-0x2EFF | el reproductor y canciones |
| 0x2F00-0x30FF | las tablas de notas y de volumen del reproductor |
| 0x3100- | el arte de Bowls, SB0, máscaras y `REV` |

`musica.py` pone cada canción en el primer hueco donde cabe. La imagen (0x0100-0x30FF, 12.288 bytes) va en el
bloque NBMUSC de la cinta. NB3 la copia a 0x0100 y deja MOVDEC en 0x3100. NB4 sube MOVDEC desde ahí. Antes la música ocupaba 0x1100 bytes: NB3 la dejaba en 0x0000 y NB4 la copiaba
a 0x2000.

`musica` (STINPR 0xDD00, el sitio del reproductor viejo) va en H.KEYI. Pone la RAM en las páginas 0 y 1 y llama a
`PT_FRAME`. En MSX2, MSX2+ y turbo R, la RAM y la sub-ROM pueden estar en la misma ranura expandida. Dentro de
una llamada a la sub-ROM (`CLRSPR` en `fin_partida`, `CHGMOD`), la subranura de la página 0 es la de la sub-ROM.
Por eso `RAM01` (STINPR, antes de 0xEB6A) pone también las subranuras de las páginas 0 y 1 a las de la RAM, y
`RAM_VUELVE` las deja como estaban. Sin esto, la música saltaba a la sub-ROM al acabar la partida y el juego se
colgaba tras la calavera. `MUS_MENU` empieza la canción del menú, también en las pantallas del final. `MUS_JUEGO` empieza las de
la partida, desde `juega`. A 60 Hz el reproductor se salta un tick de cada seis: la música va a su ritmo.

Coste: unos 7.500 ciclos por cuadro de media (un 10 % del cuadro). Al cambiar de canción se pierde un cuadro (el
reproductor calcula sus tablas). En NORMAL, DIFÍCIL y FÁCIL el ritmo no cambia. En ÉPICO las vueltas que pasan de
40 ms suben del 11 % al 19 % en la sala de salida, y la sala 39 va a 59 ms en vez de 53 ms (openMSX, VG-8020).

Prueba: el PSG que escribe el reproductor, tick a tick, es igual que el de `tools/omsx/pt3ref.ts` de ChipForge en
las canciones y al volver a empezar.

## La ROM

`rom.py` monta una MegaROM ASCII8 de 64 KB. El banco 0 (0x4000-0x5FFF) lleva el arranque (`src/rom.asm`), la voz
y la pantalla de carga en ZX0. Los bancos 1-6 llevan los datos y se leen por la ventana 0x6000-0x7FFF (registro
0x6800). El banco 7 queda libre. El arranque hace lo mismo que la cinta, sin el BASIC:

1. COLOR 15,1,1, SCREEN 2,0,0 (sin el clic de las teclas) y la pantalla de carga de NB1 en la VRAM. La pantalla
   va en tres trozos ZX0 (patrones, nombres y sprites, colores): 14.336 bytes ocupan 3.425. Cada trozo se descomprime en la RAM 0xC000 y pasa a la
   VRAM. El descompresor es `src/dzx0_standard.asm`, de Einar Saukas (licencia en `src/LICENSE_ZX0.txt`). El
   compresor es `zx0.py`: escribe el mismo formato y comprueba cada trozo al descomprimirlo.
2. La voz de NB2, con el mismo bucle.
3. El arte de Bowls en la VRAM 0x3800 y 0x1B80, como NBSPR.
4. STINPR, MPDBPP, MOVDEC y la música en su sitio, y la RAM a cero, como NB4.
5. `INIT_ARTE` y el salto a `CARGA_ESPERA` (0xEE8B), como el final de NB4.

Con el cartucho en la página 1 no se ve la RAM de las páginas 0 y 1. Por eso cada trozo de 256 bytes pasa por un
búfer en 0xDB00, y `PONE` (en la RAM, 0xDA20) lo copia con la RAM en todas las páginas. La RAM del juego es la de
la página 2, la que pone el MSX al arrancar un cartucho. En el Sony HB-10P la página 3 es la ranura 0, un espejo de
la RAM: se deja así. Si la ranura de la RAM está expandida, sus subranuras se ponen como el `POKE -1` del cargador
BASIC. En un turbo R pasa a Z80. H.TIMI queda en `ret`: si una disquetera ya se había enganchado, su RAM ya no está.

Prueba en openMSX: al llegar al menú, la RAM es igual que con la cinta, salvo las variables de la música, el
hueco del arranque (0xDA20-0xDBFF) y las del sistema. Al saltar al juego (0xE980), la RAM y la VRAM de la ROM de
64 KB son iguales que las de la de 128 KB anterior, salvo la pila libre y los contadores del sistema. En el Expert
GPC-1, la de 128 KB dejaba mal 256 bytes de colores de la pantalla de carga (VRAM 0x3400-0x34FF); la de 64 KB no.
Llega al menú y a la partida en VG-8020, HB-10P, HX-10, V-20, CF-3300, Expert GPC-1, SVI-728, NMS 8245, HB-F1XD,
FS-A1WSX y FS-A1GT (turbo R), con el tipo de ROM detectado por openMSX. No vale para el CX5M: tiene 32 KB de RAM, como para la cinta.

## Trucos F4 y F5

`TECLAS_TRUCO` (alto.asm) lo llama el bucle en 0xC27A, cada vuelta. Lee F4 y F5 (fila 7 del teclado) y cambia el
truco al pulsar. Con la inmunidad, quita a Bowls el bit de tocado (0xE3AD), como la cinta de trucos. Con vidas
infinitas, `VIDA_MENOS` (en 0xC94F) no resta la vida. La V y la I se escriben en el marcador (VRAM 0x02D8) al
cambiar y al empezar cada partida. La cinta de trucos no lleva F4 ni F5: ya es inmune y usa ese sitio para el
número de sala.
