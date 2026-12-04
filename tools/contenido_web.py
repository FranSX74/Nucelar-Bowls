#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Las cifras estan medidas sobre los ocho listados: CODIGO y DATOS con el trazado (suman los 59.798 bytes de los ocho
ficheros de codigo maquina de la cinta), RUTINAS las etiquetas de los listados, INSTRUCCIONES y COMENTARIOS las
lineas de instruccion y las que llevan comentario. tests/test_web.py las vuelve a medir.
"""

NOMBRE = "Nuclear Bowls"
EMPRESA = "Diabolic / Zigurat"
ANIO = 1986
REPOSITORIO = "https://github.com/antxiko/NuclearBowls-disassembly"

CODIGO = 7709
DATOS = 52089
RUTINAS = 747
INSTRUCCIONES = 3849
COMENTARIOS = 2937


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


CIFRAS_EXTRA = {
    "es": [("45", "salas en el mapa, montadas por el c&oacute;digo del juego"),
           ("143", "dibujos comprobados con la rutina del juego"),
           ("0", "cuadros distintos de openMSX en la m&uacute;sica")],
    "en": [("45", "rooms on the map, built by the game's own code"),
           ("143", "drawings checked against the game's routine"),
           ("0", "frames different from openMSX in the music")],
}

PIE_LEGAL = {
    "es": "<em>Nuclear Bowls</em> lo hizo Diabolic y lo public&oacute; Zigurat para MSX en 1986, en cinta. Todos los "
          "derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y "
          "documentaci&oacute;n, y la cinta no se distribuye.",
    "en": "<em>Nuclear Bowls</em> was made by Diabolic and published by Zigurat for the MSX in 1986, on tape. All "
          "rights in the game remain with their holders. This is preservation, study and documentation work, and the "
          "tape is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Nuclear Bowls - desensamblado comentado de la cinta",
        claim="Bowls, el ingeniero jefe de una central nuclear, tiene que arreglar el reactor antes de que se acabe "
              "el reloj: la cinta entera desmontada y rehecha byte a byte, del cargador en BASIC a los ocho ficheros "
              "de c&oacute;digo m&aacute;quina. El mapa de las <b>45 salas</b> montado por el propio juego, los 143 "
              "dibujos y todos los sprites, la m&uacute;sica id&eacute;ntica a openMSX, la <b>voz</b> que dice la "
              "carga, y el camino entero hasta el final: qu&eacute; objeto abre qu&eacute;, el ascensor, el reactor "
              "y los <b>ocho interruptores</b> con su combinaci&oacute;n al azar.",
        ficha=["Diabolic / Zigurat - <b>1986</b>", "Cinta: <b>BASIC + 8 ficheros</b> de c&oacute;digo",
               "<b>MSX</b> de 64 KB", "Volcado <b>5d806a96...</b>"],
        aviso="<b>Aqu&iacute; no hay capturas del juego.</b> Las im&aacute;genes est&aacute;n dibujadas desde los "
              "bytes de la cinta o montadas por el c&oacute;digo del propio juego, y los GIF son la cinta <b>ejecutada "
              "por un emulador propio</b> (<code>tools/nb_run.py</code>, con la BIOS de verdad); todo est&aacute; "
              "cotejado con openMSX (ver Por dentro).",
    ),
    "en": dict(
        titulo="Nuclear Bowls - commented disassembly of the tape",
        claim="Bowls, the chief engineer of a nuclear power plant, has to mend the reactor before the clock runs out: "
              "the whole tape taken apart and rebuilt byte by byte, from the BASIC loader to the eight machine code "
              "files. The map of the <b>45 rooms</b> built by the game itself, the 143 drawings and every sprite, the "
              "music identical to openMSX, the <b>voice</b> the loading speaks, and the whole way to the end: which "
              "object opens what, the lift, the reactor and the <b>eight switches</b> with their random combination.",
        ficha=["Diabolic / Zigurat - <b>1986</b>", "Tape: <b>BASIC + 8 files</b> of code",
               "<b>MSX</b> with 64 KB", "Dump <b>5d806a96...</b>"],
        aviso="<b>There are no screenshots of the game here.</b> The pictures are drawn from the bytes of the tape or "
              "built by the game's own code, and the GIFs are the tape <b>run by our own emulator</b> "
              "(<code>tools/nb_run.py</code>, with the real BIOS); everything is checked against openMSX (see Under "
              "the hood).",
    ),
}

# Los tres bloques: el juego | curiosidades | por dentro.
PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "what it is about, how it is played, a game in GIF, the two endings",
      "de qu&eacute; va, c&oacute;mo se juega, una partida en GIF, los dos finales"),
     ("THE-MAP.html", "EL-MAPA.html", "The map", "El mapa",
      "the 45 rooms built by the game, what is in each", "las 45 salas montadas por el juego, qu&eacute; hay en cada una"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music and the voice", "La m&uacute;sica y la voz",
      "the song played by the tape's own engine, and the voice of the loading",
      "el tema tocado por el motor de la cinta, y la voz de la carga"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "every text on the tape", "todos los textos de la cinta"),
     ("THE-GRAPHICS.html", "LOS-GRAFICOS.html", "The graphics", "Los gr&aacute;ficos",
      "loading screen, menu, every sprite with who uses it, the 143 drawings, the letters",
      "pantalla de carga, men&uacute;, todos los sprites con qui&eacute;n los usa, los 143 dibujos, las letras")],
    [("SECRETS.html", "SECRETOS.html", "Secrets", "Secretos",
      "the way to the end: objects, lift, reactor and the eight switches",
      "el camino hasta el final: objetos, ascensor, reactor y los ocho interruptores"),
     ("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "bytes that never arrive, code nobody calls, 1987 at the end, a hidden room",
      "bytes que nunca llegan, c&oacute;digo que nadie llama, 1987 en el final, una sala escondida")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the tape, the loading, the engine, the checks against openMSX, the tools",
      "rehacer la cinta, la carga, el motor, los cotejos con openMSX, las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "carga.png"

SOPORTE = {"es": ("La cinta", "cinta"), "en": ("The tape", "tape")}
