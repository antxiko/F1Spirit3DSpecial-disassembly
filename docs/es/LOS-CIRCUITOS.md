# Los circuitos

El Gran Premio corre las **16 carreras del campeonato de Fórmula 1 de 1988**, en su orden. El juego guarda los
datos de cada una en una tabla del programa de los menús (disco A, 0x1426): el nombre, la longitud, el récord (*COURSE
RECORD* en la pantalla) y las vueltas de la carrera (el contador *LAP* de la parrilla empieza ahí). La tabla de abajo sale de esa tabla.

El **plano** de cada circuito es el que enseña la cabina durante la carrera: está comprimido en el disco B
(sectores 648-679, dos por circuito) y aquí se descomprime con el método del propio juego (tools/planos.py), con
los colores de esa carrera. La **parrilla** es el primer cuadro de cada carrera, ejecutada desde los discos.

| # | Circuito | Longitud | Récord | Vueltas |
|---|---|---|---|---|
| 1 | Brasil | 5,03 km | 1'02"36 | 8 |
| 2 | San Marino | 5,04 km | 1'05"18 | 7 |
| 3 | Mónaco | 3,33 km | 0'58"48 | 8 |
| 4 | México | 4,42 km | 0'48"00 | 8 |
| 5 | Canadá | 4,41 km | 1'03"54 | 7 |
| 6 | Estados Unidos | 4,02 km | 1'14"01 | 8 |
| 7 | Francia | 3,81 km | 0'57"58 | 8 |
| 8 | Gran Bretaña | 4,78 km | 0'53"20 | 7 |
| 9 | Alemania Occidental | 6,80 km | 1'39"10 | 6 |
| 10 | Hungría | 4,01 km | 1'03"28 | 8 |
| 11 | Bélgica | 6,94 km | 1'30"23 | 6 |
| 12 | Italia | 5,80 km | 1'00"65 | 7 |
| 13 | Portugal | 4,35 km | 1'01"45 | 8 |
| 14 | España | 4,22 km | 1'03"08 | 8 |
| 15 | Japón | 5,86 km | 1'10"12 | 7 |
| 16 | Australia | 3,78 km | 1'02"40 | 8 |

## 1. Brasil

<img src="../imagenes/plano_00.png" alt="Plano: Brasil" width="144">
<img src="../imagenes/parrilla_00.png" alt="Parrilla: Brasil" width="384">

## 2. San Marino

<img src="../imagenes/plano_01.png" alt="Plano: San Marino" width="144">
<img src="../imagenes/parrilla_01.png" alt="Parrilla: San Marino" width="384">

## 3. Mónaco

<img src="../imagenes/plano_02.png" alt="Plano: Mónaco" width="144">
<img src="../imagenes/parrilla_02.png" alt="Parrilla: Mónaco" width="384">

## 4. México

<img src="../imagenes/plano_03.png" alt="Plano: México" width="144">
<img src="../imagenes/parrilla_03.png" alt="Parrilla: México" width="384">

## 5. Canadá

<img src="../imagenes/plano_04.png" alt="Plano: Canadá" width="144">
<img src="../imagenes/parrilla_04.png" alt="Parrilla: Canadá" width="384">

## 6. Estados Unidos

<img src="../imagenes/plano_05.png" alt="Plano: Estados Unidos" width="144">
<img src="../imagenes/parrilla_05.png" alt="Parrilla: Estados Unidos" width="384">

## 7. Francia

<img src="../imagenes/plano_06.png" alt="Plano: Francia" width="144">
<img src="../imagenes/parrilla_06.png" alt="Parrilla: Francia" width="384">

## 8. Gran Bretaña

<img src="../imagenes/plano_07.png" alt="Plano: Gran Bretaña" width="144">
<img src="../imagenes/parrilla_07.png" alt="Parrilla: Gran Bretaña" width="384">

## 9. Alemania Occidental

<img src="../imagenes/plano_08.png" alt="Plano: Alemania Occidental" width="144">
<img src="../imagenes/parrilla_08.png" alt="Parrilla: Alemania Occidental" width="384">

## 10. Hungría

<img src="../imagenes/plano_09.png" alt="Plano: Hungría" width="144">
<img src="../imagenes/parrilla_09.png" alt="Parrilla: Hungría" width="384">

## 11. Bélgica

<img src="../imagenes/plano_10.png" alt="Plano: Bélgica" width="144">
<img src="../imagenes/parrilla_10.png" alt="Parrilla: Bélgica" width="384">

## 12. Italia

<img src="../imagenes/plano_11.png" alt="Plano: Italia" width="144">
<img src="../imagenes/parrilla_11.png" alt="Parrilla: Italia" width="384">

## 13. Portugal

<img src="../imagenes/plano_12.png" alt="Plano: Portugal" width="144">
<img src="../imagenes/parrilla_12.png" alt="Parrilla: Portugal" width="384">

## 14. España

<img src="../imagenes/plano_13.png" alt="Plano: España" width="144">
<img src="../imagenes/parrilla_13.png" alt="Parrilla: España" width="384">

## 15. Japón

<img src="../imagenes/plano_14.png" alt="Plano: Japón" width="144">
<img src="../imagenes/parrilla_14.png" alt="Parrilla: Japón" width="384">

## 16. Australia

<img src="../imagenes/plano_15.png" alt="Plano: Australia" width="144">
<img src="../imagenes/parrilla_15.png" alt="Parrilla: Australia" width="384">
