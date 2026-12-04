"""La RAM de Nuclear Bowls: lo que se sabe de cada variable y de la ficha de objeto. Lo usa tools/anota.py para los
comentarios automaticos. Cada entrada sale de leer quien la escribe y quien la lee en el listado y de las lecturas
medidas jugando en el emulador (tools/cobertura.py).
"""

JUEGO = {
    0xE900: "final de la lista de lo que se dibuja en el cuadro (desde 0xE500)",
    0xE902: "lo que lleva BC la comprobacion de suelo de Bowls (0xCA09)",
    0xE904: "lo que lleva DE la comprobacion de suelo de Bowls",
    0xE906: "control elegido en el menu (0 teclado, 1 mando)",
    0xE911: "la sala actual",
    0xE912: "la ficha que se esta dibujando",
    0xE919: "el sonido del altavoz: dos semiperiodos (0 = callado; 0xCE99)",
    0xE91B: "la combinacion de los 8 interruptores del final (al azar con R al empezar)",
    0xE93B: "las vidas",
    0xE93C: "el reloj del marcador (H:MM en letras)",
    0xE93F: "las unidades de minuto del reloj",
    0xE940: "cuenta de 4 para el reloj",
    0xE941: "cuadros que le quedan al paso del reloj",
    0xE942: "la sala donde se vuelve a empezar al morir",
    0xE943: "la sala donde esta el ascensor",
    0xE944: "la altura del ascensor",
    0xE945: "la X de la vagoneta",
    0xE946: "la sala de la vagoneta (bit 7: mira a la izquierda)",
    0xE947: "las balas",
    0xE948: "el ascensor: 0 parado, 1 sube, 2 baja (y bit 1: llamado)",
    0xE949: "la puerta del ascensor, abierta o cerrada (0xD337)",
    0xE94A: "el ascensor ya colocado en la sala",
    0xE94B: "lo hecho en la sala del reactor: 0 nada, 1 la primera pieza, 2 las dos",
    0xE94C: "la puerta de la sala 10 ya abierta",
    0xE94D: "el inventario: tres objetos (0xFF hueco)",
    0xE950: "los 16 objetos del juego: sala, Y, X (0xFF en la sala = lo lleva Bowls)",
    0xE9BC: "la ranura de la RAM de las paginas 0 y 1",
    0xC5F5: "la SP guardada mientras se usa la lista de choques",
    0xC5F7: "el final de la lista de rectangulos solidos (baja desde 0x5B80)",
    0xDD9A: "musica: puntero del canal A",
    0xDD9C: "musica: puntero del canal B",
    0xDD9E: "musica: cuadros que le quedan a la nota del canal A",
    0xDD9F: "musica: cuadros que le quedan a la nota del canal B",
    0xF086: "la musica del menu suena",
    0xFD9A: "H.KEYI: aqui se engancha la musica (call 0xDD00, o ret para callarla)",
    0xFD9B: "H.KEYI: la direccion del call",
    0xF3E9: "FORCLR",
    0xF3EA: "BAKCLR",
    0xF3EB: "BDRCLR",
    0xFCAB: "CAPST (bloqueo de mayusculas)",
}
VARIABLES = {m: JUEGO for m in ("mpdbpp", "stinpr", "movdec", "musica")}
VARIABLES.update({"nb3": {0x87FF: "la ranura de la RAM de la pagina 0 (0x8706)"},
                  "nb4": {0x87FF: "la ranura de la RAM de la pagina 0 (la busco NB3)"}})

FICHA = {0x00: "tipo (0xFF fin de la lista, 0xFE libre)", 0x01: "X", 0x02: "Y", 0x03: "dx", 0x04: "dy",
         0x05: "cuadro del dibujo", 0x06: "donde esta en el bufer (bajo)", 0x07: "donde esta en el bufer (alto)",
         0x08: "ancho en bytes del dibujo", 0x09: "contador", 0x0A: "valor inicial del contador",
         0x0B: "alto en caracteres", 0x0C: "color", 0x0D: "banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, "
         "4 coge/lleva, 6 entra, 7 sin fondo)", 0x0E: "segundo contador / banderas", 0x0F: "cuenta del segundo contador",
         0x10: "la ficha siguiente: tipo", 0x11: "la ficha siguiente: X", 0x1D: "la ficha siguiente: banderas",
         0x20: "dos fichas mas alla: tipo"}
CANAL = {}
# Rangos donde IX es una ficha de objeto (todo el juego)
IX_FICHA = {"mpdbpp": [(0xC200, 0xDA11)], "stinpr": []}
IX_CANAL = {}
BIOS = {}
