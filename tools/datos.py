#!/usr/bin/env python3
"""Las zonas de datos de cada modulo, sacadas de su estructura: escribe src/<m>.datos con directivas D (rango con
nombre y que es) y F (anchura de fila del listado). tools/anota.py las junta con lo escrito a mano.

Cada estructura se lee como la lee el juego:
  - las salas, con tools/salas.py (0xC51A);
  - los dibujos de la tabla de 0x7338 (0xC680): alto y ancho en caracteres, ancho x alto x 8 bytes de dibujo y los
    colores (uno solo si el primero lleva el bit 7); los compuestos, una lista de (desplazamiento, dibujo);
  - los sprites de cada tipo de objeto: la direccion y los cuadros de su manejador (tabla 0xCF7E), el alto de la
    tabla 0xC45F y el ancho de la rutina que lo pinta (0xCC0B: 3 bytes, 0xC31B: 2);
  - la musica: pasos de 4 bytes hasta el volumen 0xFF (0xDD00).

Uso: datos.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import salas as S  # noqa: E402

M = S.memoria()


def w(a):
    return M[a] | M[a + 1] << 8


def texto(a, n):
    return "".join(chr(M[x]) if 0x20 <= M[x] < 0x7F else "." for x in range(a, a + n)).replace("+", " ")


TIPOS = {1: "rombo", 2: "robot con antena", 3: "conejo", 4: "cara", 5: "robot con antorcha", 6: "piedra",
         7: "gusano", 8: "planta", 10: "rana", 11: "seta", 12: "platillo", 13: "platillo pequeno", 14: "erizo",
         15: "murcielago", 16: "pulpo", 17: "capsula", 18: "chispa", 20: "carrito"}


def sprites_tipos():
    out = []
    H = M[0xC45F:0xC478]
    for t in range(29):
        h = w(0xCF7E + 2 * t)
        if M[h] != 0x21 or M[h + 3] != 0x01:
            continue
        base, cuadros = w(h + 1), M[h + 5]
        salto = w(h + 7) if M[h + 6] == 0xC3 else h + 8 + (M[h + 7] - 256 if M[h + 7] > 127 else M[h + 7])
        bw = 2 if salto == 0xD0F2 else 3
        n = bw * 8 * H[t]
        out.append((base + n, base + n * (cuadros + 1), t, cuadros, bw * 8, H[t] * 8, bw))
    return out


def dibujos():
    """{n: (ini, fin, clase, ancho, alto)} de la tabla 0x7338 (143 dibujos; el 144 es 0x0000)."""
    d = {}
    for i in range(143):
        p = w(0x7338 + 2 * i)
        if M[p + 1] & 0x80:
            a = p + 1
            while True:
                fin = M[a] & 0x40
                a += 2
                if fin:
                    break
            d[i] = (p, a, "compuesto", 0, 0)
        else:
            al, an = M[p], M[p + 1]
            c = p + 2 + an * al * 8
            d[i] = (p, c + (1 if M[c] & 0x80 else an * al), "relleno" if M[c] & 0x80 else "colores", an, al)
    return d


def musica():
    L = []
    for base, canal in ((0x2000, "A"), (0x2A00, "B")):
        a = base
        while M[a + 2] != 0xFF:
            a += 4
        L.append("D 0x%04X 0x%04X canal_%s  La musica del canal %s del PSG: %d pasos de 4 bytes (periodo bajo, alto, "
                 "volumen, cuadros), %d cuadros en total; el volumen 0xFF acaba (0xDD78)"
                 % (base, a + 4, canal, canal, (a - base) // 4, sum(M[x + 3] for x in range(base, a, 4))))
        L.append("F 0x%04X 4" % base)
    L.insert(2, "D 0x2954 0x2A00 relleno_a  Ceros hasta el canal B (0x2A00)")
    L.append("D 0x30B8 0x3101 relleno_b  Ceros y dos 0xFF hasta el final del fichero (el ultimo byte no lo copia 0x8732)")
    return L


def movdec():
    L = []
    for a, b, t, c, an, al, bw in sprites_tipos():
        L.append("D 0x%04X 0x%04X sprites_tipo_%d  Los %d cuadros del tipo %d (%s), de %dx%d pixeles: %d bytes por "
                 "fila, 1 bit por pixel%s" % (a, b, t, c, t, TIPOS.get(t, "?"), an, al, bw, "; el primer byte del "
                 "fichero no llega aqui (el lddr de NB4 copia uno menos) y queda el 0x49D0 de MOVDEC" if a == 0x5BD0 else ""))
        L.append("F 0x%04X %d" % (a, bw))
    L += ["D 0x6F78 0x7038 sprites_vagoneta  La vagoneta (tipo 27, 0xD4A4): sus dos cuadros de 24x32, la parte de "
          "delante (la de detras va en 0x72D8)", "F 0x6F78 3",
          "D 0x7038 0x7058 sprite_tipo_22  El tipo 22 (0xD44F): un cuadro de 16x16 (base 0x7018)", "F 0x7038 2",
          "D 0x7058 0x7068 sprite_disparo  El disparo (tipo 24, 0xD1D4): un cuadro de 16x8 (base 0x7048)",
          "F 0x7058 2",
          "D 0x7068 0x7098 sprite_ascensor  El ascensor (tipo 23, 0xD5BC): un cuadro de 16x24 (base 0x7038)",
          "F 0x7068 2",
          "D 0x7098 0x72D8 sprites_bowls  Bowls (tipo 0, 0xC8C5): 9 cuadros de 16x32 (base 0x7058); 0-5 andar, "
          "6-8 la muerte", "F 0x7098 2",
          "D 0x72D8 0x7338 sprite_vagoneta_2  La parte de detras de la vagoneta (24x32, base 0x7278, 0xD50E)",
          "F 0x72D8 3",
          "D 0x7338 0x7458 tabla_dibujos  144 punteros a los dibujos de las salas y del marcador (0xC680, 0xCE0B); "
          "el ultimo es 0x0000", "F 0x7338 w8"]
    d = dibujos()
    vistos = {}
    for i, (a, b, k, an, al) in sorted(d.items()):
        if a in vistos:
            continue
        vistos[a] = i
        if k == "compuesto":
            desc = "compuesto: el dibujo %d y una lista de (desplazamiento, dibujo)" % M[a]
        else:
            desc = "%d de ancho por %d de alto en caracteres, %d bytes de dibujo y %s" % (an, al, an * al * 8, "un color para todo (bit 7)"
                                                                 if k == "relleno" else "%d de color" % (an * al))
        L.append("D 0x%04X 0x%04X dibujo_%d  El dibujo %d%s: %s" % (
            a, b, i, i, " (en el marcador: objeto %d)" % (i - 0x7C) if i >= 0x7C else "", desc))
    for a, b in ((0x87B8, 0x87BF), (0x8BD5, 0x8BDA), (0x8BED, 0x8BEE)):
        L.append("D 0x%04X 0x%04X suelto_%04X  Bytes entre dos dibujos que ninguno usa" % (a, b, a))
    return L


def mpdbpp():
    L = ["D 0xA88B 0xA88C perdido  El primer byte de MPDBPP: el lddr de NB4 (0xF9A0) no lo copia y aqui queda "
         "el que dejo el BLOAD (el byte 0x208B del fichero)"]
    for i, (a, b, e) in enumerate(S.salas()[:46]):
        if i == 0:
            a = 0xA88C
        v = S.vecinos(M, 46)[i]
        L.append("D 0x%04X 0x%04X sala_%d  La sala %d: %d dibujos y %d objetos; vecinas %s (izquierda, derecha, "
                 "arriba, abajo; 0 = ninguna)" % (a, b, i, i, sum(x[0] == "p" for x in e),
                                                  sum(x[0] == "o" for x in e), "/".join(str(x) for x in v)))
    L += ["D 0xB2B7 0xB2D1 sala_46  La sala 46: no es vecina de ninguna; es lo que el interruptor 0xD31D dibuja encima de "
          "la sala donde esta (y ceros)",
          "D 0xB2D1 0xB553 dibujo_diablo  El diablo de Diabolic, abajo a la izquierda del menu: 8x10 caracteres (0xEA2F, a "
          "la VRAM en 0x1008)",
          "F 0xB2D3 8",
          "D 0xB553 0xBC95 dibujo_camion  El camion del menu: 8x29 caracteres, que 0xEDA0 copia al bufer (64 filas "
          "de 29 bytes)", "F 0xB555 8",
          "D 0xBC95 0xBFD9 dibujo_opciones  Las opciones grandes del menu (1 TECLADO, 2 JOYSTICK, 0 JUGAR): 8x13 caracteres "
          "(0xEA20, a la VRAM en 0x0914; el tercer byte no se usa)",
          "F 0xBC98 8",
          "D 0xBFD9 0xC1B1 fuente  Las letras: 8 bytes por caracter, del 0x20 al 0x5A (0xEC3F lee en 0xBED9 + 8 x "
          "codigo); 0x20-0x24 y 0x27-0x2B son tambien las dos figuras de las esquinas del marcador (0xEE32)", "F 0xBFD9 8",
          "D 0xC1B1 0xC200 sobra_c1b1  Restos: cuatro bytes y un relleno de 00 00 FF FF y ceros",
          "D 0xC5F5 0xC5F9 pila_choques  La SP guardada mientras se usa la pila para la lista de rectangulos solidos "
          "(0xC630) y el puntero a esa lista, que baja desde 0x5B80 (0xC51C)",
          "D 0xC3C5 0xC3CC texto_pomot  Siete bytes de texto en medio del codigo: 'POMOT:E', un resto del fuente",
          "D 0xC45F 0xC478 alto_tipo  El alto (en caracteres) de cada tipo de objeto, del 0 al 24 (0xC553)",
          "D 0xC825 0xC835 colores  Las dos tablas de color de 0xC7ED: 8 colores para el dibujo y 8 para el fondo",
          "D 0xCAFB 0xCB04 palanca  Lo que da cada direccion de GTSTCK (0-8): bit 0 derecha, 1 izquierda, 2 "
          "arriba, 3 abajo (0xCAE2)",
          "D 0xCF7E 0xCFB8 tabla_tipos  Los manejadores de los 29 tipos de objeto (0xCCAC, cada cuadro)",
          "F 0xCF7E w8",
          "D 0xD317 0xD31D tabla_interruptor  Lo que hace cada clase de interruptor (0xD30C)",
          "D 0xD35F 0xD360 suelto_d35f  Un byte entre dos rutinas",
          "D 0xD44A 0xD44F cifras_municion  Las 5 balas del marcador (0xD3FC)",
          "D 0xD9F3 0xDA11 vars_volcado  Variables del volcado de los objetos a la VRAM (0xD82F) y su lista"]
    return L


def stinpr():
    L = ["D 0xDC00 0xDD00 rotulo_star_bowls  El rotulo STAR BOWLS del final (0xEF39): cabecera de 8x13 caracteres, datos desde "
         "0xDC02 (0xEF39 lo pinta con A = 3 en 0xEA40)",
         "D 0xDD9A 0xDDA0 vars_musica  La musica: puntero de cada canal y cuadros que le quedan a cada nota",
         "D 0xDDA0 0xE32B libre_dda0  Ceros (y unos restos de 00 00 FF FF)",
         "D 0xE32B 0xE370 vars_iniciales  Las variables de una partida nueva, que 0xC200 copia a 0xE93B: vidas, "
         "tiempo, sala de salida, ascensor, vagoneta, balas, inventario y los 16 objetos (sala, Y, X)",
         "F 0xE32B 8",
         "D 0xE370 0xE3A0 ficha_bowls  Las fichas de Bowls: la de partida nueva (0xE370), la de vuelta tras morir "
         "(0xE380) y la de la entrada en la sala (0xE390)", "F 0xE370 8",
         "D 0xE3A0 0xE448 objetos  Las fichas de los objetos de la sala, 16 bytes cada una; 0xFF acaba",
         "F 0xE3A0 8",
         "D 0xE448 0xE500 vecinos  Las salas vecinas de cada sala (4 bytes: izquierda, derecha, arriba, abajo), "
         "de la 0 a la 45 (0xCBD1)", "F 0xE448 4",
         "D 0xE500 0xE800 lista_dibujo  La lista de lo que hay que dibujar en el cuadro (0xE900 apunta al final)",
         "D 0xE800 0xE900 inversion  Cada byte con sus bits al reves: los sprites mirando a la izquierda",
         "F 0xE800 16",
         "D 0xE900 0xE980 vars  Variables del juego", "F 0xE900 16",
         "D 0xE9BC 0xE9BD ranura_ram  La ranura de la RAM (0xE9AD); entre el arranque y el bucle, la otra",
         "D 0xEAB9 0xEABA cuenta_filas  Contador de 0xEA40",
         "D 0xEC68 0xEC75 sin_llamar_ec68  Una rutina que nadie llama: 8 bytes de HL a la VRAM en DE (como la de "
         "0xC835)",
         "D 0xEC75 0xEC80 sobra_ec75  Restos",
         "D 0xED7B 0xED7C cuenta_ed7b  Contador de 0xEC26",
         "D 0xED7C 0xED9E flecha  La flecha del menu: 3 filas de 2 caracteres (0xEBBB)",
         "D 0xED9E 0xEDA0 blancos  Dos espacios para borrar la otra flecha"]
    for a, n, que in ((0xED0A, 18, "menu"), (0xED1C, 3, "menu"), (0xED1F, 12, "menu"), (0xED2B, 13, "menu"),
                      (0xED38, 13, "menu"), (0xED45, 15, "menu"), (0xED54, 11, "menu"), (0xED5F, 15, "menu"),
                      (0xED6E, 13, "menu"), (0xEE08, 30, "marcador"), (0xEE73, 6, "marcador"),
                      (0xEF68, 17, "fin"), (0xEF79, 26, "fin"), (0xEF93, 20, "fin"), (0xEFA7, 13, "fin"),
                      (0xEFB4, 28, "final"), (0xEFD0, 13, "final"), (0xEFDD, 12, "final"), (0xEFE9, 18, "final"),
                      (0xEFFB, 17, "final"), (0xF00C, 22, "final"), (0xF022, 22, "final"), (0xF038, 29, "final")):
        L.append("D 0x%04X 0x%04X texto_%04X  Texto (%s): '%s'" % (a, a + n, a, que, texto(a, n).strip() or "-"))
    L += ["D 0xEF51 0xEF68 sin_llamar_ef51  Una rutina que nadie llama: el color de la pantalla (la misma que "
          "0xE9E9)",
          "D 0xF055 0xF05B sobra_f055  Restos del texto",
          "D 0xF086 0xF087 musica_encendida  1 mientras suena la musica del menu (0xF05B)",
          "D 0xF087 0xF101 sobra_f087  Restos y ceros (los dos ultimos bytes del fichero no llegan: 0xF98F)"]
    return L


def carga():
    return {"nb1": ["D 0x9088 0xA888 carga_patrones  La pantalla de carga: los patrones (0x1800 bytes a la VRAM 0)",
                    "F 0x9088 8",
                    "D 0xA888 0xAB88 carga_nombres  Los nombres, seguidos (0x1800)",
                    "D 0xAB88 0xB088 carga_sprites  Lo que va a 0x1B00-0x1FFF: los atributos de sprite y relleno",
                    "D 0xB088 0xC888 carga_colores  Los colores (0x2000)", "F 0xB088 8",
                    "D 0xC888 0xCF6C relleno  Lo que habia en la memoria del MSX donde se grabo: 00 00 FF FF",
                    "D 0xCF79 0xD4E5 voz  La voz: 1 bit por muestra, del bit 7 al 0 (0xC52C); el fichero acaba "
                    "antes que lo que dice NB2 (0x5A0 bytes desde 0xCF7A)"],
            "nb2": [],
            "nb3": ["D 0x8761 0x8771 ceros  Ceros hasta el final del fichero"],
            "nb4": ["D 0xF9D8 0xF9E0 ceros  Ceros hasta el final del fichero"]}


def main():
    hechos = {"musica": musica(), "movdec": movdec(), "mpdbpp": mpdbpp(), "stinpr": stinpr()}
    hechos.update(carga())
    for m, L in hechos.items():
        with open(os.path.join(RAIZ, "src", m + ".datos"), "w", encoding="utf-8") as f:
            f.write("# Generado por tools/datos.py desde la estructura de los datos: no tocar a mano.\n")
            f.write("\n".join(L) + ("\n" if L else ""))
        print("%-7s %d lineas" % (m, len(L)))


if __name__ == "__main__":
    main()
