# Curiosidades

## Una comprobación del disco que siempre pasa

Al arrancar el Game Disk A, su cargador comprueba el disco (rutina 0x8C3B): llama a una rutina y espera un 4.
Esa rutina es solo `ld a,4 / ret`, así que la comprobación pasa siempre. La de verdad está **justo detrás y
nadie la llama**: 43 bytes que leen el sector 14 en 0xD000 con la rutina de disco de la propia BIOS (PHYDIO).

## …y otra escondida en la carrera

El programa de la carrera sí mira esa comprobación, de otra manera. Cada vez que calcula cuánto empuja una curva
al coche hacia fuera (0x63A4), lee el **primer byte de la comprobación del cargador** (0x8C3B) y mira que siga
siendo un `call` (0xCD). Si alguien ha cambiado la comprobación para saltársela, la carrera **corre la tabla del
empuje en curva** (0x6437): copia 64 bytes de 0x6463 a 0x6443. La tabla tiene 32 palabras, una por curva, así
que la primera vez cada curva empuja como la que es 16 pasos más cerrada; y como la copia se repite en cada
llamada y su mitad alta se llena con **los bytes del código del freno** que hay detrás (0x6483), desde la
segunda llamada la tabla entera es código. La copia funciona, pero el coche ya no toma las curvas como debe.

## Un freno que mira el neumático equivocado

Los neumáticos se gastan en cuatro contadores, uno por neumático (0xC135-0xC138), y gastados frenan menos. La
frenada (0x6483) resta el desgaste desde 0x64ED: 0xC137 y 0xC138 cuentan dos cada uno, y luego **0xC135 se mira
dos veces** (0x64FF y otra vez 0x6506). **0xC136 no cuenta nunca**: un neumático puede estar gastado del todo y
los frenos no se enteran.

## La diferencia con el de delante es inventada

En el Gran Premio, la casilla *DIFFERENCE* enseña el tiempo hasta el coche de delante. Las centésimas son **dos
cifras al azar** sacadas del registro de refresco del Z80 (R, en 0x409A y 0x40A5): cambian cada vez y no
significan nada.

## *BREAK* en los boxes

El menú de los ajustes pone *BRAKES* (frenos); el de los boxes, que es un dibujo, pone **BREAK** (romper).

<img src="../imagenes/boxes.gif" alt="El menú de boxes" width="512">

## Otro campeonato en el disco de apertura

El disco de apertura, en su recorrido por los menús, enseña los circuitos con **una tabla propia**, distinta de
la del disco de juego (0x1426) en casi todas las entradas. **Mónaco** tiene 5,03 km, la longitud de Brasil, en
vez de 3,33; **Bélgica**, 4,94 en vez de 6,94; los récords son otros (Francia, 1'10"38 en vez de 0'57"58) y el
último número de cada entrada, que en el disco de juego son las vueltas, también cambia (Francia, 3 en vez de
8). Parece una versión anterior de los datos.

## Boxes en la demostración, pero cerrados

La carrera de demostración (disco de apertura) lleva el mismo código que la carrera de verdad para marcar el
carril de boxes (0x21EA)… pero la parte que deja entrar al coche (0x2210-0x2230) se quedó en bytes que **nadie
ejecuta**. La demostración nunca para en boxes.

## Dibujos viejos debajo de los nuevos

Los discos 1 y 2 comparten **607 sectores idénticos**. En los dos, nadie lee los sectores 173-303: guardan los
dibujos comprimidos de las entradas 16-47 de la tabla de dibujos de los circuitos (0x11B7) **en una disposición
más vieja** (1 KB cada uno, ocho por bloque de 16 KB), con la cola del búfer anterior detrás. La versión
compactada, la que lee el juego (sectores 112-172), tapó los primeros.

## Código desconectado

- El cargador del disco de apertura nunca lee el mando: su rutina de cada cuadro (0x8A44) carga un valor y
  vuelve con una condición que se cumple siempre; detrás están los bytes de un `call` corridos uno.
- En la carrera, una rutina que va cada 256 cuadros compara A con 1 cuando A vale siempre 0 (0x1798): el salto
  a 0x17B5 no se da nunca.
- Otra rutina de la carrera (0x1055) empieza con un `ret`: los 22 bytes de detrás no se ejecutan nunca.

## Lo que aún no se sabe

- Los sectores **1024-1031** del disco de apertura guardan un juego de losetas de 8 x 8 para el marcador de la
  carrera (cifras, casillas del puesto, piezas del panel) que no está en ningún otro disco, y los **1380-1381**
  un trozo de circuito casi igual al del Game Disk A. Nadie los lee en dos vueltas enteras del disco de
  apertura (introducción, título y demostración) y ninguna fórmula de su código apunta allí.
- Los ajustes del coche tienen un byte (0xC354) que ningún listado lee ni escribe.
