# Los textos

Todo lo que el juego escribe con letras, sacado de los discos (tools/textos.py): cada lista se lee desde la instrucción que la usa (un `ld` del listado o una tabla de punteros) con el formato de las rutinas de letras del juego: x, y, letras, 0xFE para otra línea y 0xFF para acabar. El logotipo y los rótulos que forman parte de un dibujo no son letras: están en las imágenes. Las traducciones son nuestras.

Dos listas no las usa ninguna instrucción del listado: YES / NO del Game Disk A y CONTINUE / END de la demostración. No se ha medido si algo las lee de otra manera.

## El título

Los dos discos que tienen título (el de apertura y el A) escriben lo mismo. El signo de los dos puntos de la fuente es el ©.

| Texto | Traducción | Dónde | Quién lo escribe |
|---|---|---|---|
| © 1988 KONAMI | © 1988 KONAMI | tit1 0x0321 | 0x031A |
| PUSH SPACE KEY | PULSA LA BARRA ESPACIADORA | tit1 0x0321 | 0x031A |
| © 1988 KONAMI · PUSH SPACE KEY | lo mismo en el Game Disk A | tit2 0x03E7 | 0x03E0 |

## Los discos

Lo que pide el juego al cambiar de disquete. El primero lo escribe el sector 0 del Game Disk B, si se arranca con él.

| Texto | Traducción | Dónde | Quién lo escribe |
|---|---|---|---|
| PLEASE SET DISK A / AND PUSH SPACE KEY | POR FAVOR, PON EL DISCO A / Y PULSA LA BARRA ESPACIADORA | arr3 0xC06D | 0xC025, 0xC039 |
| PLEASE SET DISK B / AND PUSH SPACE KEY | POR FAVOR, PON EL DISCO B / Y PULSA LA BARRA ESPACIADORA | juego2 0x04AC | 0x04A3, 0x04EF |
| PLEASE SET DISK A / AND PUSH SPACE KEY | la misma, tras la carrera | carr3b 0x435C | 0x4303, 0x431F |
| PLEASE SET DISK A / AND PUSH SPACE KEY | la misma, tras los resultados | res3 0x0A44 | 0x0952, 0x0A3D |
| WRITE PROTECTED / PLEASE CORRECT DISK / AND PUSH SPACE KEY | PROTEGIDO CONTRA ESCRITURA / POR FAVOR, CORRIGE EL DISCO / Y PULSA LA BARRA ESPACIADORA | res3 0x09DD | 0x09D1 |
| LOADING | CARGANDO | juego2 0x0503 | 0x04F8 |
| LOADING (×4) | CARGANDO, en cuatro sitios | juego2 0x17A1 | 0x179A |
| LOADING | CARGANDO | juego2 0x17D4 | 0x17CD |
| LOADING | CARGANDO | carr3b 0x4352 | 0x422D, 0x4325 |
| LOADING | CARGANDO | res3 0x16F9 | 0x16ED |

## Los menús

Del Game Disk A (juego2). El disco de apertura (intro1) lleva copias de casi todas para su recorrido por los menús.

| Texto | Traducción | Dónde | Quién lo escribe |
|---|---|---|---|
| FREE RUN A / FREE RUN B / GRAND PRIX | CARRERA LIBRE A / CARRERA LIBRE B / GRAN PREMIO | juego2 0x0D9A | 0x0CEF |
| BATTLE MODE | MODO BATALLA | juego2 0x0DC4 | 0x0D05 |
| NEW SEASON / CONTINUE | TEMPORADA NUEVA / CONTINUAR | juego2 0x0608 | 0x059F |
| SELECT ENTRY NUMBER / 1 R. P. … 4 R. P. | ELIGE EL NÚMERO DE PARTIDA / las cuatro partidas: R. la carrera y P. los puntos | juego2 0x07CF | 0x06C7 |
| NO ENTRY | SIN PARTIDA (parpadea) | juego2 0x082A | 0x07B2 |
| ENTRY YOUR NAME / A … Z / END | ESCRIBE TU NOMBRE / A … Z / FIN | juego2 0x0EFF | 0x0DE8 |
| CHANGE SETTING / NO CHANGE | CAMBIAR LOS AJUSTES / SIN CAMBIOS | juego2 0x0622 | 0x056F |
| PRACTICE / RACE | ENTRENAMIENTO / CARRERA | juego2 0x0641 | 0x0546 |
| LENGTH  .  KM / COURSE RECORD | LONGITUD  .  KM / RÉCORD DEL CIRCUITO | juego2 0x10E7 | 0x109E |
| LENGTH / RACE DISTANCE … LAPS / RACE WEATHER | LONGITUD / DISTANCIA DE LA CARRERA … VUELTAS / EL TIEMPO EN LA CARRERA (con signos de la fuente, 0x71-0x73, entre las cifras) | juego2 0x12B8 | 0x127E |
| YES / NO | SÍ / NO | juego2 0x0655 | nadie en el listado |

## Los circuitos

Dos veces: una lista con su sitio en la pantalla (0x1371) y una tabla de 16 punteros a los nombres (0x1426).

| Texto | Traducción | Dónde | Quién lo escribe |
|---|---|---|---|
| BRAZIL / SAN MARINO / MONACO / MEXICO / CANADA / U.S.A. / FRANCE / GREAT BRITAIN | BRASIL / SAN MARINO / MÓNACO / MÉXICO / CANADÁ / EE. UU. / FRANCIA / GRAN BRETAÑA | juego2 0x1371 | 0x1007 |
| WEST GERMANY / HUNGARY / BELGIUM / ITALY / PORTUGAL / SPAIN / JAPAN / AUSTRALIA | ALEMANIA OCCIDENTAL / HUNGRÍA / BÉLGICA / ITALIA / PORTUGAL / ESPAÑA / JAPÓN / AUSTRALIA | juego2 0x1371 | 0x1007 |
| BRAZIL … AUSTRALIA | los mismos 16, sin posición | juego2 0x1446 | tabla 0x1426 |

## La carrera

En BATTLE los dos MSX se saludan por un cable en el puerto del mando antes de correr; el que llega primero espera al otro.

| Texto | Traducción | Dónde | Quién lo escribe |
|---|---|---|---|
| WAITING / CANCEL: STOP KEY | ESPERANDO / CANCELAR: TECLA STOP | carr3b 0x4336 | 0x4233, 0x42FD |

## Los resultados

| Texto | Traducción | Dónde | Quién lo escribe |
|---|---|---|---|
| RESULT / BEST LAP / TOTAL TIME | RESULTADO / VUELTA RÁPIDA / TIEMPO TOTAL | res3 0x23A5 | 0x1F6D |
| RETIRE | RETIRADO (sin tiempo) | res3 0x21A8 | 0x1F97 |
| WORLD CHAMPIONSHIP | CAMPEONATO DEL MUNDO | res3 0x23D4 | 0x208E |
| RANKING / POINT / 1 … 6 / 9 6 4 3 2 1 | CLASIFICACIÓN / PUNTOS: los seis primeros puntúan 9, 6, 4, 3, 2 y 1, como en 1988 | res3 0x2410 | 0x1F73, 0x2094 |
| NEXT RACE / GAME END | CARRERA SIGUIENTE / FIN DE LA PARTIDA | res3 0x23EC | 0x207E |
| PUSH SPACE | PULSA ESPACIO | res3 0x2403 | 0x2088 |
| YOU WON THE BATTLE | HAS GANADO LA BATALLA | res3 0x1FAC | 0x1F88 |
| YOU ARE DEFEATED | HAS PERDIDO | res3 0x1FC1 | 0x1F8D |
| YOUR RESULT / TIME / BEST LAP / OPPONENT / TIME / BEST LAP | TU RESULTADO / TIEMPO / VUELTA RÁPIDA / EL RIVAL / TIEMPO / VUELTA RÁPIDA | res3 0x1FD4 | 0x1F9D |
| FULL ENTRY / DELETE ANY ENTRY NUMBER | PARTIDAS LLENAS / BORRA UNA PARTIDA (las cuatro y la de ahora) | res3 0x1D1B | 0x1BFF |

## Los pilotos

Los 16 de la clasificación, en una tabla de punteros (res3 0x25A6).

| Texto | Traducción | Dónde | Quién lo escribe |
|---|---|---|---|
| S.SILVER / P.FROST / D.PIKE / M.NANINA / G.BELGAR / T.BOUTEN / K.AOBA / I.KAPELI | nombres: no se traducen | res3 0x25C6 | tabla 0x25A6 |
| N.NONSEL / M.ALBRET / E.CEEBAR / J.PARMAR / L.SOLO / R.ALNOU / C.FOSS / S.NAKAYA | nombres: no se traducen | res3 0x2609 | tabla 0x25B6 |

## La demostración

La carrera de demostración del disco de apertura (demo1b) trae su propia tabla de resultados, con pilotos sin nombre.

| Texto | Traducción | Dónde | Quién lo escribe |
|---|---|---|---|
| KONAMI | KONAMI | demo1a 0x1EF6 | 0x1EE4 |
| RESULT | RESULTADO | demo1b 0x4B20 | 0x4972 |
| WORLD CHAMPIONSHIP | CAMPEONATO DEL MUNDO | demo1b 0x4B29 | 0x498E |
| RANKING / POINT | CLASIFICACIÓN / PUNTOS | demo1b 0x4B41 | 0x4978 |
| DRIVER 1 … DRIVER 16 | PILOTO 1 … PILOTO 16 | demo1b 0x4CDA | tabla 0x4CBA |
| CONTINUE / END | CONTINUAR / FIN | demo1b 0x7D6D | nadie en el listado |
