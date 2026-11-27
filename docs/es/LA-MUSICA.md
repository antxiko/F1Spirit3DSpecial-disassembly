# La música

El juego trae **dos versiones de cada música**: una para MSX-MUSIC, el chip de sonido FM que llevan dentro casi todos los MSX2+ japoneses, y otra para el PSG, el chip de sonido de todos los MSX. Al arrancar, el cargador busca MSX-MUSIC en las ranuras y lee una u otra. Además, cada pantalla lee del disco **las partituras de su música** (lee_extra, en 0xB000), así que las músicas están repartidas por los tres discos.

## Cómo se ha grabado

Cada MP3 es el **sonido de openMSX** (Panasonic FS-A1GT, que lleva MSX-MUSIC de serie) tocando las partituras de los discos con el programa de música del propio juego. Una sonda (tools/omsx_musica.tcl) deja el juego en el título y, para cada música, pone en memoria las partituras que leería el juego y le pide el número que pide el juego en esa pantalla. Para la versión sin MSX-MUSIC, la sonda le dice al cargador que no la hay.

Lo que el programa de música manda al chip FM y al PSG se ha comparado, cuadro a cuadro, con el mismo programa ejecutado en Python (tools/musicas.py): en el título con MSX-MUSIC (560 cuadros), en el título sin ella (1.970) y en la del disco de apertura (1.770), los dos chips quedan igual en **todos los cuadros**. Con eso también se mide dónde vuelve a empezar cada música: cada MP3 es la pieza entera hasta ahí, una vuelta más y 3 segundos apagándose; las que se acaban, hasta el final.

## El disco de apertura

El *Opening Disk* trae su propio programa de música (son1) y una sola pieza: la pide el título y sigue sonando durante el recorrido por los menús. Las dos peticiones que hace la presentación entre escena y escena (0x85 y 0x86) **no hacen nada** en son1.

### El título y la presentación (0:31)

La música 3, con las partituras del sector 928.

<audio controls preload="none" src="../audio/d1_titulo.mp3?v=1a89e3e4"></audio>

## Con MSX-MUSIC

Con MSX-MUSIC suenan a la vez los 3 canales del PSG, 6 de FM y la batería del chip FM.

### El título (0:35)

La música 3 del Game Disk A (sector 784).

<audio controls preload="none" src="../audio/titulo.mp3?v=702cc61a"></audio>

### Los menús (0:28)

La 4 (sector 791): los modos, los circuitos, la carrocería, los ajustes y la temporada.

<audio controls preload="none" src="../audio/menus.mp3?v=6409a387"></audio>

### La carrera, 1 (1:29)

Hay cuatro músicas de carrera y **se turnan**: al acabar cada carrera, 0xC090 sube uno (de 0 a 3 y vuelta a empezar), y la siguiente lee el bloque 5 + 0xC090 y pide la música 8 + 0xC090. Esta es la primera, y también la de la carrera de demostración del disco de apertura.

<audio controls preload="none" src="../audio/carrera_1.mp3?v=456b3df2"></audio>

### La carrera, 2 (1:33)

La 9 (sector 887 del Game Disk B).

<audio controls preload="none" src="../audio/carrera_2.mp3?v=20074177"></audio>

### La carrera, 3 (1:05)

La 10 (sector 894).

<audio controls preload="none" src="../audio/carrera_3.mp3?v=717d5820"></audio>

### La carrera, 4 (0:41)

La 11 (sector 901).

<audio controls preload="none" src="../audio/carrera_4.mp3?v=55bfc5e7"></audio>

### Los boxes (0:34)

La 5 (sector 922).

<audio controls preload="none" src="../audio/boxes.mp3?v=668108e8"></audio>

### El podio: el ganador (0:32)

La 13 (sector 934), en la escena del primero tras una carrera del Gran Premio.

<audio controls preload="none" src="../audio/res11_d.mp3?v=bdafedd6"></audio>

### El podio: el segundo y el tercero (0:13)

La 14 (sector 934).

<audio controls preload="none" src="../audio/res11_e.mp3?v=f8be1d58"></audio>

### La tabla de resultados (0:50)

La 6 (sector 908).

<audio controls preload="none" src="../audio/tabla.mp3?v=a087c4e9"></audio>

### Campeón del mundo (1:07)

La 7 (sector 915): al acabar la temporada primero de la clasificación.

<audio controls preload="none" src="../audio/res_7.mp3?v=822fa8a7"></audio>

### El fin de la temporada (0:43)

La 12 (sector 915): al acabarla sin ser el primero.

<audio controls preload="none" src="../audio/res_c.mp3?v=54f7781d"></audio>

## Sin MSX-MUSIC

Sin MSX-MUSIC el cargador lee el otro programa (son2), que solo usa el PSG, y otras partituras. Para **la carrera y los boxes no lee ninguna** (extra_psg, 0x89C3, solo tiene bloques para el título, los menús y los resultados): sin MSX-MUSIC se corre sin música.

### El título (1:34)

Sectores 813-816.

<audio controls preload="none" src="../audio/psg_titulo.mp3?v=7d046e50"></audio>

### Los menús (2:30)

Sectores 817-825. El estado del programa de música no se repite ni en 12 horas de música ejecutada, así que no hay un punto de vuelta: aquí van 2 minutos y medio.

<audio controls preload="none" src="../audio/psg_menus.mp3?v=2410675c"></audio>

### El podio: el ganador (0:31)

Sectores 1168-1173.

<audio controls preload="none" src="../audio/psg_res_d.mp3?v=ddf8c82a"></audio>

### El podio: el segundo y el tercero (0:12)

Los mismos sectores.

<audio controls preload="none" src="../audio/psg_res_e.mp3?v=75c3d594"></audio>

### La tabla de resultados (1:03)

Sectores 1173-1176.

<audio controls preload="none" src="../audio/psg_tabla.mp3?v=d21d7c71"></audio>

### Campeón del mundo (1:06)

Sectores 929-933.

<audio controls preload="none" src="../audio/psg_res_7.mp3?v=f8c15f9b"></audio>

### El fin de la temporada (0:43)

Los mismos sectores.

<audio controls preload="none" src="../audio/psg_res_c.mp3?v=0d5d0653"></audio>
