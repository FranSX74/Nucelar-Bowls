# Nuclear Bowls (Diabolic / Zigurat, 1986) - desensamblado comentado

*(Also [in English](README.md).)*

La cinta de *Nuclear Bowls* para MSX desmontada: el cargador en BASIC y los ocho ficheros de codigo maquina
(pantalla de carga, voz, musica, dibujos, salas y juego), comentados y rehechos byte a byte. La web esta en
**https://antxiko.github.io/NuclearBowls-disassembly/es/**.

- El 100 % de los 59.798 bytes de codigo maquina explicado (7.709 de codigo, 52.089 de datos), el 76,3 % de las
  instrucciones comentadas y ninguna rutina por debajo del 10 %.
- `make verify` rehace la cinta identica a la original (sha256).
- La musica, las imagenes y el ritmo del juego cotejados con openMSX; los dibujos y las salas con lo que pinta el
  propio codigo del juego.

Hace falta la cinta propia (`nuclearbowls.tsx`, de la base de datos de Araubi), `make`, `pasmo` y Python 3 (con
numpy, Pillow y lameenc para las imagenes y la musica). Ver [AVISO-LEGAL.md](AVISO-LEGAL.md).
