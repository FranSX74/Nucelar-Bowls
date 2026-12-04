# El juego

*Nuclear Bowls* es el primer juego de Diabolic, publicado por Zigurat en 1986. Las fichas del juego cuentan que Bowls es el ingeniero jefe de la central nuclear m&aacute;s potente del mundo y que, al llegar al trabajo, el reactor se ha fundido. En la cinta eso es una central de **45 salas** que se recorren pantalla a pantalla, un reloj que baja y un reactor al que le faltan dos piezas.

![El men&uacute;](../imagenes/menu.png)

## El men&uacute;

**1** teclado (cursores y espacio), **2** mando, **0** jugar (0xEB8B lee la fila 0 del teclado). Mientras suena la m&uacute;sica el cami&oacute;n est&aacute; parado; cuando acaba, el cami&oacute;n arranca: cada vuelta del men&uacute; desplaza un bit su dibujo (0xEC84).

![El cami&oacute;n del men&uacute; en marcha](../imagenes/menu.gif)

## La partida

Bowls empieza en la sala 16 con **5 vidas**, el reloj en **1:31** y nada en las manos. Anda a izquierda y derecha, salta con arriba, dispara con el espacio (si tiene balas), suelta con abajo el primer objeto que lleva y coge los que encuentra a sus pies. Tocar a un enemigo mata; al morir se vuelve a la &uacute;ltima sala en la que entr&oacute;, tal como entr&oacute; (0xC8B3). **STOP** para el juego hasta pulsar una tecla, y **CTRL+STOP** lo acaba.

El reloj baja un minuto cada 4 x 256 vueltas del bucle del juego (0xC27F). En la sala de salida cada vuelta dura 1,99 cuadros: **un minuto del reloj son 40,9 segundos** (medido, `tools/repaso.py`), y las 1:31 dan para algo m&aacute;s de una hora, menos en las salas con m&aacute;s objetos, donde cada vuelta tarda m&aacute;s.

Una partida de verdad en nuestro emulador, con teclas: derecha y un salto de vez en cuando. Bowls pasa a la sala 17 y all&iacute; los rombos acaban con &eacute;l.

![Una partida](../imagenes/partida.gif)

## El objetivo

Poner las dos piezas del reactor (sala 12) y encender los ocho interruptores de la sala 44. El camino entero est&aacute; en [Secretos](SECRETOS.html).

## Los dos finales

Si se acaba el tiempo, se pierden todas las vidas, se pulsa CTRL+STOP o se encienden los interruptores sin haber arreglado el reactor, sale el cartel de la calavera (0xD7CD); con el reactor arreglado, la felicitaci&oacute;n y el anuncio de la siguiente aventura (0xEED8). Las dos pantallas, pintadas por el c&oacute;digo del juego:

![El fin](../imagenes/fin_mal.png) ![El final](../imagenes/fin_bien.png)
