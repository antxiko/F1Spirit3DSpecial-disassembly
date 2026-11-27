# El juego

*F-1 Spirit 3D Special* es un juego de Fórmula 1 para **MSX2+**, de 1988, hecho **a medias entre Konami y
Panasoft** (la marca de software de Panasonic): por eso lleva dos números de catálogo, el **RA005** de Konami y
el **SW-M007** de Panasoft. La carrera se ve desde
detrás del coche, con la carretera dibujada en tres dimensiones. Viene en **tres discos de 720 KB**: el
*Opening Disk*, que solo sirve de presentación, y dos discos de juego, el *Game Disk A* (los menús) y el
*Game Disk B* (la carrera).

Todas las imágenes de esta web salen de **ejecutar el juego** desde los discos en un Z80 y un V9958 escritos
para este proyecto (tools/f1run.py) y de **pintar cada cuadro con código nuestro** desde la memoria de vídeo y
los registros de cada línea (tools/foto.py). No son capturas; las animaciones van a la velocidad del MSX (60
cuadros por segundo, una imagen cada 4 cuadros).

## El disco de apertura

Empieza con un **dibujo del coche en SCREEN 12**, un modo de pantalla que solo tiene el MSX2+ (19.268 colores,
con el color compartido entre grupos de cuatro puntos). El Game Disk A trae otra versión del mismo dibujo. Los
dos están pintados aquí directamente desde los sectores del disco (tools/yjk.py):

<img src="../imagenes/dibujo_disco1.png" alt="El coche en SCREEN 12, disco de apertura" width="512">
<img src="../imagenes/dibujo_disco2.png" alt="El coche en SCREEN 12, Game Disk A" width="512">

Luego recorre solo los menús del juego, como presentación: la ficha de un Fórmula 1 de 1988, los modos, la
elección del circuito con su plano y su récord, la carrocería y sus colores y los seis ajustes del coche:

<img src="../imagenes/intro.gif" alt="El disco de apertura recorriendo los menús" width="512">

Y después una **carrera de demostración**, siempre en Francia, que conduce el ordenador:

<img src="../imagenes/demo.gif" alt="La carrera de demostración, Francia" width="512">

## El título y los modos

El Game Disk A empieza con el título:

<img src="../imagenes/titulo.png" alt="El título" width="512">

Hay cuatro modos: **FREE RUN A** y **FREE RUN B** (una carrera suelta en el circuito que se elija), **GRAND
PRIX** (la temporada) y **BATTLE MODE** (dos jugadores).

## El Gran Premio

La temporada tiene las **16 carreras del campeonato de 1988**, en su orden, de Brasil a Australia (están todas
en [Los circuitos](LOS-CIRCUITOS.html)). Se empieza una temporada nueva o se sigue una, se escribe el nombre,
se elige si cambiar los ajustes del coche y, en cada carrera, **PRACTICE** (entrenamiento) o **RACE** (carrera).
Los puntos se reparten como en la Fórmula 1 de verdad aquel año: **9, 6, 4, 3, 2 y 1** a los seis primeros.

Tras cada carrera el juego **graba la temporada en el Game Disk A** (sector 1088): hasta **cuatro partidas**,
cada una con el nombre, la carrera siguiente, los ajustes del coche, el orden de los pilotos y sus puntos. Con
las cuatro ocupadas, pregunta cuál borrar.

Al acabar una carrera, la pantalla de resultados:

<img src="../imagenes/resultados.png" alt="La pantalla de resultados" width="512">

Si se acaba entre los tres primeros, antes de la tabla hay una escena con el puesto. Esta es la del ganador
(*You won the first prize*) y la tabla que la sigue. Para grabarla se acabó la carrera con el atajo de siempre
(0xC420 = 2) y se puso el puesto a mano: 0xC103 = 1, la casilla que mira rs_primero (res3 0x0875)
(tools/gif_resultados.py):

<img src="../imagenes/podio.gif" alt="El podio del ganador y la tabla" width="512">

Tras la última carrera viene la clasificación del campeonato y, después, una de dos escenas. Si el jugador va
primero (0xC140 = 0, rs_campeon en res3 0x08DB), la del **campeón del mundo**; aquí ese 0 también se puso a
mano:

<img src="../imagenes/campeon.gif" alt="La escena del campeón del mundo" width="512">

Si no, la otra (rs_fin, 0x0903), que acaba en **«Fin»** y vuelve al título sin grabar nada:

<img src="../imagenes/fin.gif" alt="El fin de la temporada sin ser campeón" width="512">

## El coche

Antes de correr, el coche se ajusta pieza a pieza:

| Pieza | Qué se elige |
|---|---|
| ENGINE (motor) | *V6 turbo 1500 cc 700 CV* o *V8 turbo 1496 cc 650 CV*; con la temporada empezada el motor no se cambia, y en su lugar sale *TORQUE SETTING* (el par, de 1 a 4) |
| TIRES (neumáticos) | de *seco* (slick) o de *lluvia*, cada uno de blando a duro |
| SUSPENSION (suspensión) | de blanda a dura |
| BRAKES (frenos) | tres ajustes |
| GEAR (cambio) | *HI GEAR*, *BALANCED* o *LOW GEAR* (marchas largas, equilibradas o cortas), y cambio manual o automático |
| WING (alerón) | la *carga aerodinámica*, de poca a mucha |

También se eligen la carrocería y sus colores. Estos son los textos que enseña el juego; lo que hace cada uno
en el coche está en el código de la carrera (*Por dentro*).

## La carrera

La pantalla está partida en dos: arriba el paisaje y la carretera, abajo la cabina (el plano del circuito con
los coches, la velocidad, la gasolina, el cuentarrevoluciones, el cambio y el coche con las piezas gastadas).
Abajo del todo, la vuelta, el tiempo de la vuelta, la diferencia con el de delante y el puesto.

<img src="../imagenes/parrilla_00.png" alt="En la parrilla de Brasil" width="512">

La carretera se curva porque el juego **cambia el desplazamiento horizontal del V9958 en cada línea** de la
pantalla, y el paisaje gira con ella.

Una salida en España, jugada desde la parrilla: el semáforo y los primeros 20 segundos. Conduce un piloto
automático que solo mira las variables del juego (el lado del coche, 0xC403, y la curva que viene, 0xC41C) y
no cambia de marcha, así que no pasa de unos 80 km/h (tools/gif_carrera.py):

<img src="../imagenes/carrera.gif" alt="Una salida en España" width="512">

## Los boxes

Al final de cada vuelta, pegado a la derecha, el coche entra en boxes. Un menú de ocho líneas pregunta qué
arreglar (alerón delantero, alerón trasero, frenos, suspensión, motor, cambio, neumáticos y *OK*); con los
neumáticos, si poner de *seco* o de *lluvia*. Mientras trabajan los mecánicos, **los rivales pasan**: el puesto
empeora, y el tiempo de la parada se suma a la vuelta. Luego se acelera para salir.

<img src="../imagenes/boxes.gif" alt="Una parada en boxes" width="512">

Para grabar esta, la entrada a boxes se provocó en el emulador escribiendo los dos valores que escribe el juego
cuando entra el coche (0xC020 = 1 y 0xC44E = 24, código de la carrera 0x27C9); todo lo de después es del propio
juego, con las teclas pulsadas por un guion.

## Dos jugadores

El **BATTLE MODE** es para **dos MSX unidos por un cable** en los puertos del mando: los dos ordenadores se
saludan por las líneas del puerto del chip de sonido, y la pantalla pone *WAITING* hasta que el otro contesta.
El que llega primero manda al otro el circuito, y en la carrera se cruzan en cada cuadro la posición, el lado y
la postura del coche, un bit cada vez y con acuse de recibo (carr3b 0x4385). El cable cruza el puerto 2 de los
dos: la patilla 6 de uno a la 1 del otro, la 7 a la 2 y la 8 a la 3: el cableado más sencillo que cumple el protocolo del listado.

<img src="../imagenes/cable_es.svg" alt="El cable de BATTLE: patillas 6, 7 y 8 de un MSX a las 1, 2 y 3 del otro" width="640">

Para cada bit, quien manda pone el dato en la patilla 8 (verde) y baja la 6 (naranja) para avisar; el otro lee
el dato por su patilla 3, contesta bajando su 7 (azul), que llega a la 2 del que manda, y los dos vuelven a
subirlas para el bit siguiente (manda8, carr3b 0x447A; recibe8, 0x44BD). La masa no aparece en el programa: la
lleva cualquier cable.

Para grabarlo se corrieron **dos copias del juego a la vez**, unidas así instrucción a instrucción
(tools/battle.py), las dos con el piloto automático. A la izquierda el MSX que esperaba; a la derecha el que
llegó después, que ve al otro coche en su carretera:

<img src="../imagenes/battle.gif" alt="BATTLE con dos MSX unidos por el cable" width="520">
