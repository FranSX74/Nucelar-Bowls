# Nucelar Bowls: Nuclear Bowls mejorado para MSX

*(Also [in English](README.md).)*

Versión mejorada de *Nuclear Bowls* (Diabolic / Zigurat, 1986) para MSX. Las salas, los enemigos y las reglas son
los del original. Cambian el ritmo, los gráficos de Bowls, la música, el menú y la carga.

## Descargas

En [Releases](../../releases) están la cinta (CAS y TSX) y la ROM:

- `NuclearBowls_mejorado.rom`: MegaROM ASCII8 de 64 KB. Funciona en MSX1, MSX2, MSX2+ y turbo R con 64 KB de RAM.
- `NuclearBowls_mejorado.cas` y `.tsx`: la cinta. Se carga con `RUN"CAS:"`.
- `NuclearBowls_trucos.*`: lo mismo, con Bowls inmune y el número de sala en el marcador.
- `NuclearBowls_mejorado_musica1.*`, `_musica2.*` y `_musica3.*`: lo mismo que la normal, con otras canciones.
  `musica3` lleva más canciones, comprimidas: al cambiar de canción el juego se para un momento.

## Qué cambia

- Ritmo fijo, con cuatro niveles: FÁCIL, NORMAL, DIFÍCIL y ÉPICO.
- Control en el aire, balas y hitbox según el nivel.
- Bowls en sprites de colores.
- Menú nuevo. Los cursores y el mando valen siempre. Pausa con STOP.
- Música nueva en PT3. F3 la apaga y la enciende. En el menú, F1 abre el modo música: izquierda y derecha cambian la canción.
- Trucos: F4 vidas infinitas, F5 inmunidad.
- «NUCELAR BOWLS» en el camión, en la pantalla de carga y en la voz.
- La pantalla de carga espera a una tecla.

La lista completa, las medidas y cómo se hace cada cambio están en [mejoras/LEEME.md](mejoras/LEEME.md).

## Construir

Hace falta `pasmo`, `sjasmplus`, `ffmpeg` y Python 3 con numpy y Pillow. No hace falta la cinta original.

    python3 mejoras/build.py       # los módulos, en mejoras/out/
    python3 mejoras/cinta.py       # la cinta: mejoras/out/NuclearBowls_mejorado.tsx y .cas
    python3 mejoras/rom.py         # la ROM: mejoras/out/NuclearBowls_mejorado.rom

Con `trucos` detrás de cada orden salen las versiones de trucos. Con `musica1`, `musica2` o `musica3` salen las versiones con
otras canciones. Construye la normal la última.

## De dónde sale

- **El juego:** Diabolic (Spectrum: Manuel Arana, Amadeo Campos y Mario de Luis; MSX: Germán Salvador y Francisco
  Paz), publicado por Zigurat en 1986.
- **El desensamblado comentado** sobre el que se hacen las mejoras es de Antxiko Gorjón:
  [antxiko/NuclearBowls-disassembly](https://github.com/antxiko/NuclearBowls-disassembly), con su web en
  https://antxiko.github.io/NuclearBowls-disassembly/es/. Sigue en `src/`, `docs/` y `tools/`.
- **El descompresor ZX0** de la ROM es de Einar Saukas (licencia BSD, `mejoras/src/LICENSE_ZX0.txt`).
- **La voz** de la carga está hecha con TTSMaker.

Ver [AVISO-LEGAL.md](AVISO-LEGAL.md).
