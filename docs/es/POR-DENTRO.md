# Por dentro

## Rehacer los tres discos

    make verify     # reensambla los 19 módulos con pasmo y rehace los tres .dsk, comparados por sha1
    make test       # tests/: la tabla de módulos, el arranque y lo que dice la web, comprobado en los discos

Hacen falta las tres imágenes de los discos, que no se distribuyen, en `disk/` como `disco1.dsk`, `disco2.dsk`
y `disco3.dsk`, con estos sha1:

| Disco | sha1 |
|---|---|
| 1, Opening Disk | 155702d3d41b8f8b3d4659d42aa474ce12f4d3c9 |
| 2, Game Disk A | 9877150e691d41b615683684cf0b78fc84649d37 |
| 3, Game Disk B | 9ab94b449cb3b2c7ea7f87c2f03eebfacddc4019 |

`tools/rehace_dsk.py` monta cada disco con los módulos reensamblados y el resto de sus sectores: los tres salen
idénticos byte a byte.

## Discos sin ficheros

Los discos **no tienen sistema de ficheros**: el sector 0 empieza por `EB 05 00` y no lleva la tabla de
MSX-DOS. La ROM de disco del MSX lo lee en 0xC000 y llama a 0xC01E, y a partir de ahí todo se lee **por número
de sector**, con la función 0x2F del sistema de disco (DE = primer sector, H = cuántos) a direcciones fijas. Qué
hay en cada sector solo se sabe por el código que lo pide, así que cada lectura se siguió en el código y se
midió ejecutando (`tools/cobertura.py`): en los discos 2 y 3 **no queda ningún sector sin explicar**; en el
disco 1 quedan 10 sin lector ([Curiosidades](CURIOSIDADES.html)).

- **Los discos 1 y 2** tienen cada uno su cargador: el sector 0 lee los sectores 4-11 en 0x8000 y salta allí.
- **El disco 3** no tiene cargador: su sector 0 pide el Game Disk A (*PLEASE SET DISK A*) y lee el cargador
  **de ese** disco. Durante la carrera, el cargador del disco A se queda en memoria y sirve a los dos discos.

El cargador lleva la pantalla, el teclado, la música y el disco, y el resto lo hace con una tabla de pasos;
cada programa se carga en 0x0200 (y en 0x4000 si va en dos piezas), encima del anterior; los resultados, en
0x0800, encima de la carrera.

## Los 19 módulos

| Módulo | Disco | Sectores | Se ejecuta en | Bytes | Qué es |
|---|---|---|---|---|---|
| arr1, arr2 | 1, 2 | 0 | 0xC000 | 512 | el sector 0: lee el cargador |
| arr3 | 3 | 0 | 0xC000 | 512 | el sector 0 del disco B: pide el disco A y lee su cargador |
| carg1 | 1 | 4-11 | 0x8000 | 4.096 | **el cargador** del disco de apertura |
| carg2 | 2 | 4-11 | 0x8000 | 4.096 | **el cargador** del juego, también para el disco B |
| pre1, pre2 | 1, 2 | 2-3 | 0x4000 | 1.024 | el logotipo de Konami |
| tit1, tit2 | 1, 2 | 1424-1426, 880-883 | 0x0200 | 1.536 / 2.048 | la pantalla del título |
| intro1 | 1 | 16-47 | 0x0200 | 16.384 | el recorrido por los menús |
| demo1a, demo1b | 1 | 1040-1102 | 0x0200, 0x4000 | 32.256 | la carrera de demostración |
| son1 | 1 | 912-927 | 0x9000 | 8.192 | la música del disco de apertura (FM) |
| son2fm | 2 | 768-783 | 0x9000 | 8.192 | la música del juego con MSX-MUSIC (FM) |
| son2 | 2 | 800-812 | 0x9000 | 6.656 | la música del juego sin él (PSG) |
| juego2 | 2 | 16-46 | 0x0200 | 15.872 | **los menús**: modos, circuitos, coche, Gran Premio |
| carr3a, carr3b | 3 | 24-86 | 0x0200, 0x4000 | 32.256 | **la carrera** |
| res3 | 3 | 960-978 | 0x0800 | 9.728 | los resultados, que graban la temporada en el disco A |

El cargador elige la música solo: busca MSX-MUSIC en las ranuras (los textos *APRL* y *OPLL* de su ROM) y lee
son2fm si lo encuentra, y son2 si no.

En total, 77.378 bytes de código y 67.518 de datos dentro de los módulos; 5.011 rutinas y 39.025 instrucciones, con 15.720 comentarios (40,3 %).

## La pantalla partida

La pantalla de la carrera son dos pantallas en una. El chip de vídeo interrumpe al programa en una línea de la
pantalla (interrupción de línea, registro 19): arriba, el paisaje y la carretera; abajo, la cabina, con otra
página de la memoria de vídeo y otro desplazamiento. Durante la parte de la carretera el programa **cambia el
desplazamiento horizontal (registros 26 y 27, que solo tiene el V9958 del MSX2+) en cada línea**, y esa es la
curva. Con la pantalla de dos páginas de ancho (registro 25), el paisaje da la vuelta sin volver a dibujarlo.

## El Gran Premio en el disco

Al final de cada carrera de la temporada, res3 graba el **sector 1088 del disco A** con la función 0x30 del
sistema de disco: un byte con las partidas ocupadas y hasta cuatro partidas de 128 bytes (la carrera siguiente,
los ajustes, el nombre, el orden de los pilotos y sus puntos, en BCD). El programa de los menús lo vuelve a leer
para seguir la temporada.

## Las herramientas

| Herramienta | Qué hace |
|---|---|
| tools/f1run.py | el juego funcionando: un Z80 (tools/z80run.py), un V9958 (tools/msx2run.py), las ranuras, las interrupciones y los discos servidos desde los .dsk, escrituras incluidas |
| tools/foto.py, tools/gif.py | pintan un cuadro como lo hace el MSX (pantalla partida, desplazamiento por línea, sprites) y graban GIF jugados |
| tools/yjk.py | pinta los dibujos en SCREEN 12 desde los sectores del disco |
| tools/planos.py, tools/circuitos.py | los planos de los circuitos (descomprimidos como lo hace el juego) y la tabla de circuitos |
| tools/modulos.py, cruce.py, vivo.py, mkasm.py | la tabla de módulos, el trazado (con lo ejecutado en f1run) y el listado comentado |
| tools/rehace_dsk.py | rehace los tres discos desde los listados |
| tools/cobertura.py | qué sectores lee el juego y qué son los que no |

La carrera y los dibujos se cotejaron con openMSX: la mitad de arriba de la pantalla de la carrera da **0 puntos
distintos** en 5 de 6 cuadros comparados; la memoria de vídeo del título, **0 bytes distintos** de 131.072.
