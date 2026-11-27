# The pictures

The game is bitmapped (SCREEN 5 and, for the big pictures, the MSX2+'s SCREEN 12). Each screen reads its pictures from the disk and leaves them in the **video memory pages that are not on view**, the store the video chip copies each piece from. Here are those stores, taken from running the game (tools/f1run.py): each picture is the four pages (0 and 1 on top, 2 and 3 below) with **only what that screen's program has written**; what is left from earlier screens shows as black (tools/vram_sello.py stamps every byte with the frame it was written in). SCREEN 12 is painted as YJK.

## Game Disk A's title

Top left, the car picture in SCREEN 12, painted as YJK; in SCREEN 12 the memory is interleaved and half its bytes fall on page 2 (in grey). Page 1: the pieces of the scene (the passing car, the driver) and the font. Page 3: the logo, © 1988 KONAMI and PUSH SPACE KEY.

<img src="imagenes/vram_titulo.png" alt="Game Disk A's title" width="512">

## The opening disk

The card of a 1988 Formula 1 (turbo and normally aspirated) and the modes menu, as the presentation shows them, and on page 1 the digits and the font.

<img src="imagenes/vram_apertura.png" alt="The opening disk" width="512">

## The menus and the circuits

Page 0: the circuit choice, on view. Page 2: the circuit maps, which planos (juego2 0x20C2) unpacks on page 1 and copies to their place. Pages 1 and 3: LOADING, the font and the chosen map.

<img src="imagenes/vram_menus.png" alt="The menus and the circuits" width="512">

## The bodies

The four bodies, turbo and normally aspirated in two colours, with their cards and the COLOR CHANGE / BODY CHANGE menu.

<img src="imagenes/vram_carrocerias.png" alt="The bodies" width="512">

## The car settings

The pieces of the settings screen: engine, tyres, suspension, brakes, gearbox, wing and the torque curve. Some are half covered by the ones loaded later, and the strip of loose dots on page 1 is bytes the menu program writes there that make no picture.

<img src="imagenes/vram_ajustes.png" alt="The car settings" width="512">

## The race

Page 0: what you see, the road at the top and the cockpit at the bottom. Page 1: the road in perspective drawn by pinta_carretera (carr3a 0x3032) and the dashboard font. Page 2: the sky. Page 3: the 16 landscape pieces (paisaje, carr3a 0x26D2), where the wrapping horizon comes from.

<img src="imagenes/vram_carrera.png" alt="The race" width="512">

## The pits

Page 0: the pits, on view. Page 1: the font in three colours (fuentes_boxes, carr3b 0x74B6), the car with the mechanics in their postures and the billboards.

<img src="imagenes/vram_boxes.png" alt="The pits" width="512">

## The podium

Page 1: the winner's scene, on view. Page 2: the frames of its animation.

<img src="imagenes/vram_podio.png" alt="The podium" width="512">

## The end of the season

The sunset with the driver sitting by the car and, on the pages below, the frames of the setting sun.

<img src="imagenes/vram_fin.png" alt="The end of the season" width="512">

## The sprites

The race has two sets of 64 sprites of 16 × 16, one for each half of the split screen. The bottom ones (the cockpit) are read once from the disk. The top ones **change while racing**: anima_rivales (carr3a 0x19E0) copies the rivals' pictures in 32 × 1 strips to rows 0xE1 and 0xE2 of page 1, which fall in the pattern table, and the arrows of the curve signs are put at the start; their sheet is a moment with rivals nearby. In yellow, the patterns some slot of the table used with its Y on screen when running 49 saved games of disks A and B for 400 frames each (tools/sprites_uso.py); in grey, the ones that showed up in none. Not showing up there does not mean they are not used.

### The road (top half of the race), at a moment with rivals nearby (0xF800)

<img src="imagenes/sprites_F800.png" alt="The road (top half of the race), at a moment with rivals nearby" width="496">

<!-- 0xF800 -->

| Patterns | Who puts them |
|---|---|
| 0-8 | the rivals (pon_sprites, carr3a 0x14F6, with the lists at carr3b 0x48F5); 7 and 8 also the player's car (slots 0 and 1: coche_sprites, carr3a 0x1945, tables 0x1990 and 0x1994) |
| 16-22 | the rivals and, 16, 17 and 20-22, the player's car in other postures |
| 32-38 | the rivals (pon_sprites) |
| 48-53 | the arrows of the curve signs, three big and three small: copied from 0x3845 to VRAM 0xFE00 by the routine the listing calls semaforo_dibujos (carr3a 0x3761) |
| 9-15, 23-31, 39-47, 54-63 | Showed up in no saved game |

<!-- fin -->

### The cockpit (bottom half), from sectors 1104-1105 (0x1F800)

<img src="imagenes/sprites_1F800.png" alt="The cockpit (bottom half), from sectors 1104-1105" width="496">

<!-- 0x1F800 -->

| Patterns | Who puts them |
|---|---|
| 8-32 | the rev counter needle, slot 0 (prepara_aguja, carr3a 0x3F61; one pattern per position) (seen: 8-12, 14-19, 21-27, 30-32) |
| 7 | the fuel gauge, slot 1 (prepara_gasolina, carr3a 0x1F19; the pattern is written at 0x1F58) |
| 35 | the player's dot on the map, slot 2 (sprites_plano, carr3a 0x1EED: pattern 0x8C) |
| 0 | seen on screen, no routine noted here |
| 1-6, 33-34, 36-63 | Showed up in no saved game |

<!-- fin -->

## What is read from the disk

Every place in the listing that reads from the disk, with the routine that does it and what it brings (tools/lecturas.py; the test checks that none is missing). The ones that read a list (IX or HL) bring several pictures. The descriptions are the listing's notes, in Spanish.

| Module | Address | Routine | Reads with | What it brings |
|---|---|---|---|---|
| carg1 | 0x8578 | prepara | lee_musica | borra la RAM del juego, guarda el gancho del reloj, lee los puertos del VDP, pone su interrupcion y se queda esperando: todo lo demas va por interrupcion |
| carg1 | 0x8ACA | intro_lee | lee_intro | lee la introduccion y el bloque extra 3 y pasa a correrla |
| carg1 | 0x8ACF | intro_lee | lee_extra | lee la introduccion y el bloque extra 3 y pasa a correrla |
| carg1 | 0x8B06 | demo_lee | lee_demo | para la musica, lee la demostracion y el bloque extra 5 y pasa a correrla |
| carg1 | 0x8B0B | demo_lee | lee_extra | para la musica, lee la demostracion y el bloque extra 5 y pasa a correrla |
| carg1 | 0x8B36 | pre_lee | lee_pre | lee la primera pantalla (sectores 2-3 en 0x4000) y pasa a correrla |
| carg1 | 0x8D64 | fuente_c | lee_d000 | la fuente en el color C |
| carg1 | 0x8E58 | titulo_lee | lee_titulo | lee el titulo y pasa a correrlo |
| tit1 | 0x021B | carga_musica | lee_extra | el bloque 2 (sector 928) de lee_extra, 0xC3 en 0x9003 y la pantalla visible |
| tit1 | 0x0369 | carga_dibujo | lee_4000 | pasa a SCREEN 12 y lee el dibujo de 256 x 212 (53 KB) en cuatro tandas: los sectores 784, 816, 848 (32 cada uno) y 880 (11) por 0x4000 a la VRAM 0x0000-0xD3FF |
| tit1 | 0x037E | carga_dibujo | lee_4000 | pasa a SCREEN 12 y lee el dibujo de 256 x 212 (53 KB) en cuatro tandas: los sectores 784, 816, 848 (32 cada uno) y 880 (11) por 0x4000 a la VRAM 0x0000-0xD3FF |
| tit1 | 0x0393 | carga_dibujo | lee_4000 | pasa a SCREEN 12 y lee el dibujo de 256 x 212 (53 KB) en cuatro tandas: los sectores 784, 816, 848 (32 cada uno) y 880 (11) por 0x4000 a la VRAM 0x0000-0xD3FF |
| tit1 | 0x03A8 | carga_dibujo | lee_4000 | pasa a SCREEN 12 y lee el dibujo de 256 x 212 (53 KB) en cuatro tandas: los sectores 784, 816, 848 (32 cada uno) y 880 (11) por 0x4000 a la VRAM 0x0000-0xD3FF |
| tit1 | 0x03E2 | prepara_texto | lee_4000 | SCREEN 5 en la pagina 2 y los 256 bloques de 8 x 8 del fondo del texto (sectores 1296-1311) en la VRAM 0x18800 (la pagina 3 desde la linea 16) |
| intro1 | 0x0842 | dibujo_grande | lee_4000_hl | lee 32 sectores desde el sector de la lista (IX) a 0x4000 y manda a la VRAM cada dibujo de 256 x 128 (pagina, y, x) hasta un 0xFF |
| intro1 | 0x08D8 | dibujos | lee_4000_hl | lee los sectores de la lista (IX: sector, cuantos) a 0x4000 y manda a la VRAM cada rectangulo (pagina, y, x, alto, ancho) seguidos, hasta un 0xFF |
| intro1 | 0x0E0C | lee_trozo | lee_d000_2 | lee los 2 sectores del trozo A (0x70 + tabla 0x0E10[A]) en 0xD000 |
| intro1 | 0x1B2D | planos_uno | lee_d000_2 | uno: 2 sectores (0x450 + 2 x circuito) a 0xD000, descomprimido en VRAM 0x8000 y copiado a su sitio |
| demo1a | 0x0370 | tras_pausa | lee_demo | 0xC042 = 0, lo de 0x1F25, 0x04EA, 0x3356 y 0x19FD, y otra vez el paso |
| demo1a | 0x0432 | dibujo_coche | lee_d000_2 | el dibujo del coche (2 sectores desde 0x210 + (carroceria x 4 + color) x 2) a (0, 0x80) de la pagina 2: 0x50 x 0x18 |
| demo1a | 0x044C | cuadro_lee | lee_4000 | lee 16 sectores desde el de la lista a 0x4000, manda el cuadro y lee_demo |
| demo1a | 0x0453 | cuadro_lee | lee_demo | lee 16 sectores desde el de la lista a 0x4000, manda el cuadro y lee_demo |
| demo1a | 0x0497 | grandes | lee_4000 | dibujos de 256 x 128 de la lista HL: 32 sectores desde el suyo a 0x4000 y sus 8 trozos, hasta un 0xFF; luego lee_demo |
| demo1a | 0x04A8 | grandes | lee_demo | dibujos de 256 x 128 de la lista HL: 32 sectores desde el suyo a 0x4000 y sus 8 trozos, hasta un 0xFF; luego lee_demo |
| demo1a | 0x1568 | bloque_vram | lee_4000 | lee el bloque HL a 0x4000 y lo copia a la VRAM: sectores x 512 bytes, con su 0xFAF6 |
| demo1a | 0x1587 | bloque | lee_4000 | lee el bloque HL a 0x4000 y lo manda a la VRAM en trozos de 64 x 32 |
| demo1a | 0x15D9 | sig_64x32 | lee_cc00 | x + 64; al dar la vuelta, y + 32 |
| demo1a | 0x1789 | plano_circuito | lee_d000_2 | el plano del circuito (2 sectores desde 0x450 + circuito x 2), descomprimido en VRAM 0 (64 bytes de ancho) y copiado a (0x0E, 0x88): 0x48 x 0x30 |
| demo1a | 0x17C3 | lee_cabina | lee_d000_2 | los dibujos fijos del marcador, como en la carrera pero de otros sectores: 6 tandas de 2 sectores desde el 1232 y 6 desde el 1248 (rectangulos de 128 x 16 con HMMC, lista 0x1805) y 4 desde el 1264 (32 bloques de 8 x 8 cada una a la VRAM 0xC000, 0xC400, 0xC800 y 0xCC00) |
| demo1a | 0x17E0 | lee_cabina | lee_d000_2 | los dibujos fijos del marcador, como en la carrera pero de otros sectores: 6 tandas de 2 sectores desde el 1232 y 6 desde el 1248 (rectangulos de 128 x 16 con HMMC, lista 0x1805) y 4 desde el 1264 (32 bloques de 8 x 8 cada una a la VRAM 0xC000, 0xC400, 0xC800 y 0xCC00) |
| demo1a | 0x1F1B | prepara_pantalla | lee_demo | pantalla negra, los dibujos de la cabina, el paisaje, la carretera, los rellenos y lo demas de la pantalla de la carrera; lee_demo y pantalla |
| demo1a | 0x1F37 | bloques_marcador | lee_4000 | lee 16 sectores desde el 976 a 0x4000: 192 bloques de 8 x 8 a VRAM 0x6800 y 64 a la 0 |
| demo1a | 0x2156 | prepara_pista | lee_32 | lee la pista (0xCC00) y su largo (la primera palabra) en 0xC116 |
| demo1b | 0x4962 | tablas_demo | lee_extra | la tabla de resultados de la demostracion: pantalla limpia, la pantalla normal, la fuente, el dibujo y los colores del circuito, el jugador en su puesto, el nombre cerrado, lee_extra 9 y la musica 6 |
| demo1b | 0x4B8E | dibujo_circuito | lee_4000 | 49 bloques de 8 x 8 (4 sectores desde el 1424) a VRAM 0xEA04 y otros 49 (3 sectores desde el 1428) a 0xEE48, con 0xFAF6 = 1 |
| demo1b | 0x4BA2 | dibujo_circuito | lee_4000 | 49 bloques de 8 x 8 (4 sectores desde el 1424) a VRAM 0xEA04 y otros 49 (3 sectores desde el 1428) a 0xEE48, con 0xFAF6 = 1 |
| carg2 | 0x853D | prepara | lee_musica | borra la RAM del juego, pone el gestor de errores de disco, guarda el gancho del reloj, lee los puertos del VDP, busca la FM, lee la musica y pone su interrupcion; luego todo va por interrupcion |
| carg2 | 0x8BB6 | juego_lee | lee_juego | lee el programa de los menus y el bloque extra 3 y pasa a correrlo |
| carg2 | 0x8BBB | juego_lee | lee_extra | lee el programa de los menus y el bloque extra 3 y pasa a correrlo |
| carg2 | 0x8BF2 | carrera_lee | lee_carrera | para la musica, lee la carrera y el bloque extra 5 + 0xC090 y pasa a correrla |
| carg2 | 0x8BFA | carrera_lee | lee_extra | para la musica, lee la carrera y el bloque extra 5 + 0xC090 y pasa a correrla |
| carg2 | 0x8C2B | pre_lee | lee_pre | lee la primera pantalla (sectores 2-3 en 0x4000) y pasa a correrla |
| carg2 | 0x8E66 | fuente_c | lee_d000 | la fuente en el color C |
| carg2 | 0x8F7F | titulo_lee | lee_titulo | lee el titulo y pasa a correrlo |
| carg2 | 0x8F94 | que_disco | lee_d000 | lee el sector 0 del disco puesto en 0xD000 y mira que lleve "NO." y la cifra de 0xC08F; si no, 0xC08E = 1 |
| tit2 | 0x026A | paso_carga | lee_extra | pantalla negra, comprueba el disco, borra la VRAM, carga las tres pantallas y lee el bloque de musica 2 |
| tit2 | 0x042F | carga_dibujo | lee_4000 | pasa a SCREEN 12 y lee el dibujo de 256 x 212 en cuatro tandas: los sectores 899, 931, 963 (32 cada uno) y 995 (11) por 0x4000 a la VRAM 0x0000-0xD3FF |
| tit2 | 0x0444 | carga_dibujo | lee_4000 | pasa a SCREEN 12 y lee el dibujo de 256 x 212 en cuatro tandas: los sectores 899, 931, 963 (32 cada uno) y 995 (11) por 0x4000 a la VRAM 0x0000-0xD3FF |
| tit2 | 0x0459 | carga_dibujo | lee_4000 | pasa a SCREEN 12 y lee el dibujo de 256 x 212 en cuatro tandas: los sectores 899, 931, 963 (32 cada uno) y 995 (11) por 0x4000 a la VRAM 0x0000-0xD3FF |
| tit2 | 0x046E | carga_dibujo | lee_4000 | pasa a SCREEN 12 y lee el dibujo de 256 x 212 en cuatro tandas: los sectores 899, 931, 963 (32 cada uno) y 995 (11) por 0x4000 a la VRAM 0x0000-0xD3FF |
| tit2 | 0x04A8 | prepara_texto | lee_4000 | SCREEN 5 en la pagina 2 y los 256 bloques de 8 x 8 del fondo del texto (sectores 1027-1042) en la VRAM 0x18800 (la pagina 3 desde la linea 16) |
| tit2 | 0x057F | carga_escena | lee_4000 | la escena: 19 sectores desde el 1043 y 21 desde el 1061; los manda a la pagina 1 (rectangulos de 64 x 80 con HMMC) y las figuras (96 bloques de 8 x 8) a la VRAM 0x1F000 (la pagina 3 desde la linea 224) |
| tit2 | 0x05C2 | carga_escena | lee_4000 | la escena: 19 sectores desde el 1043 y 21 desde el 1061; los manda a la pagina 1 (rectangulos de 64 x 80 con HMMC) y las figuras (96 bloques de 8 x 8) a la VRAM 0x1F000 (la pagina 3 desde la linea 224) |
| juego2 | 0x069C | pt_lee | lee_d000 | lee el sector 1088 (las partidas) y lo deja en 0xD200; con 1 a 4 partidas las pinta con SELECT ENTRY NUMBER; con ninguna, NO ENTRY durante 90 cuadros |
| juego2 | 0x0BD0 | dibujo_grande | lee_4000_hl | lee 32 sectores desde el sector de la lista (IX) a 0x4000 y manda a la VRAM cada dibujo de 256 x 128 (pagina, y, x) hasta un 0xFF |
| juego2 | 0x0C66 | dibujos | lee_4000_hl | lee los sectores de la lista (IX: sector, cuantos) a 0x4000 y manda a la VRAM cada rectangulo (pagina, y, x, alto, ancho) seguidos, hasta un 0xFF |
| juego2 | 0x11B3 | lee_trozo | lee_d000_2 | lee los 2 sectores del trozo A (0x70 + tabla 0x11B7[A]) en 0xD000 |
| juego2 | 0x20D7 | planos | lee_d000_2 | los planos de los 16 circuitos: cada uno lee 2 sectores (0x450 + 2 x circuito), lo descomprime en VRAM 0x8000 (la pagina 1, 128 puntos de ancho) y copia el trozo de 0x48 x 0x30 a su sitio de la tabla 0x2102 |
| juego2 | 0x22EF | bloque | lee_4000 | lee el bloque HL a 0x4000 y lo copia a la VRAM: sectores x 512 bytes, con su 0xFAF6 |
| carr3a | 0x02E9 | paso_relee | lee_carrera | vuelve a leer la carrera del disco y su musica (bloque 5 + 0xC090) y pasa al paso siguiente |
| carr3a | 0x02F1 | paso_relee | lee_extra | vuelve a leer la carrera del disco y su musica (bloque 5 + 0xC090) y pasa al paso siguiente |
| carr3a | 0x03C8 | acaba2 | lee_resultados | 0xC402 = 0xE0; en BATTLE, 0x5EC2 decide; para la musica y lee los resultados (disco 3, 960 x 19 en 0x0800): paso 5 |
| carr3a | 0x0465 | lee_fuente | lee_d000 | el sector 1 en 0xD000 |
| carr3a | 0x046F | lee_todo | lee_carrera | los dibujos del modo (0x0473), los de los ajustes (0x0494) y otra vez la carrera |
| carr3a | 0x0483 | lee_fondo2 | lee_4000 | 16 sectores en 0x4000 y a la pagina 0 |
| carr3a | 0x048F | lee_fondo2 | lee_4000 | 16 sectores en 0x4000 y a la pagina 0 |
| carr3a | 0x04A1 | lee_ajustes | lee_4000 | 7 sectores desde 0x400 + tabla 0x0519[0xC060] y tres piezas de 48 x 48 a la pagina 1 |
| carr3a | 0x0546 | lee_cabecera | lee_d000 | el sector 740 + circuito (0xC039) en 0xD000 y sus 512 bytes a 0xC800 |
| carr3a | 0x18E7 | lee_pista | lee_cc00 | los dos sectores de la pista del circuito (768 + circuito x 2) en 0xCC00 |
| carr3a | 0x1C2B | lee_plano | lee_d000_2 | el plano del circuito del marcador: 2 sectores desde el 648 + circuito x 2 en 0xD000, descomprimidos (rle_caja de 64 bytes de ancho) en (0, 0) de la pagina 0 y copiados (72 x 48) a (14, 136) |
| carr3a | 0x1C65 | lee_bloques | lee_d000_2 | una tanda: 2 sectores y 32 bloques a la VRAM HL; HL + 0x400 |
| carr3a | 0x1C82 | lee_rectangulos | lee_d000_2 | B tandas: 2 sectores y un rectangulo de la lista HL |
| carr3a | 0x24C0 | prepara_todo | lee_carrera | el fondo de la pantalla, pantalla negra, la paleta, la cabina, la parrilla, los rellenos, 0x3032, 0x2651, los dibujos de 864, la cabecera del circuito, otra vez la carrera y 0x7FE0 |
| carr3a | 0x24E2 | lee_sprites | lee_d000 | los dibujos de los sprites: 2 sectores desde el 1104 descomprimidos en la VRAM 0x1F800, y la tabla de abajo (0xC700) con Y = 0xE0 |
| carr3a | 0x2505 | lee_864 | lee_4000 | 16 sectores desde el 864: 192 bloques de 8 x 8 a la VRAM 0x6800 y 64 desde 0x5800 a la 0; y un relleno de 4 lineas desde (0, 0xD0) |
| carr3a | 0x26E1 | paisaje | lee_32 | el paisaje del circuito: 32 sectores (tabla 0x271B[circuito]) en 0x4000 y 16 piezas de 64 x 32 a la pagina 3 |
| carr3b | 0x6B15 | boxes_prepara | lee_extra | pantalla negra, modo_carrera, los dibujos de boxes y de los ajustes, la pantalla, la musica (bloque 10 y cancion 5) y la pantalla visible |
| res3 | 0x081F | rs_empieza | lee_extra | paso 0: la pantalla normal, la musica 11, los registros del VDP, la memoria de las escenas a 0; segun el modo: GRAND PRIX con RACE a las escenas (paso 1), con PRACTICE o en FREE RUN al disco A (paso 7), BATTLE a las tablas (paso 4) |
| res3 | 0x08C9 | rs_tablas | lee_extra | paso 4: la tabla de resultados (y en el GRAND PRIX la del campeonato) hasta que acabe (0xC028 = 0); luego la musica 4 y, en el GRAND PRIX, al paso 5; en BATTLE acaba |
| res3 | 0x0B24 | cuadro | lee_4000 | lee 16 sectores desde el de HL a 0x4000 y manda un cuadro de 128 x 128 |
| res3 | 0x0B6C | grandes | lee_4000 | dibujos de 256 x 128 de la lista HL: cada uno, 32 sectores desde el suyo a 0x4000 y sus 8 trozos; hasta un 0xFF |
| res3 | 0x17F6 | dibujo_grande | lee_4000_hl | lee 32 sectores desde el sector de la lista (IX) a 0x4000 y manda a la VRAM cada dibujo de 256 x 128 (pagina, y, x) hasta un 0xFF |
| res3 | 0x184F | dibujos | lee_4000_hl | lee los sectores de la lista (IX: sector, cuantos) a 0x4000 y manda a la VRAM cada rectangulo (pagina, y, x, alto, ancho) seguidos, hasta un 0xFF |
| res3 | 0x1C7B | lee_partidas | lee_d000 | lee el sector 1088 en 0xD000 y lo corre a 0xD200 |
| res3 | 0x1F49 | tb_pinta | lee_extra | limpia, la pantalla normal, la fuente, el dibujo del circuito, sus colores, su marco, el jugador en su puesto del orden de la carrera, el nombre cerrado y lee_extra 9 |
| res3 | 0x245D | dibujo_circuito | lee_4000 | 49 bloques de 8 x 8 (4 sectores desde el 2) a VRAM 0xEA04 y los 49 del circuito (3 sectores desde el de la tabla 0x248B) a 0xEE48, con 0xFAF6 = 1 |
| res3 | 0x2478 | dibujo_circuito | lee_4000 | 49 bloques de 8 x 8 (4 sectores desde el 2) a VRAM 0xEA04 y los 49 del circuito (3 sectores desde el de la tabla 0x248B) a 0xEE48, con 0xFAF6 = 1 |
