; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - intro1 (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ======================================================================
; CODIGO 0x0200..0x020c  (12 bytes)
; ======================================================================


menus:		; el recorrido de los menus del disco de apertura: el cargador lo llama cada cuadro; el mismo programa de los menus del Game Disk A, con el mando de un guion (0x021C) en lugar del jugador
	call sprites_vram		;0200   ; los sprites a la VRAM
	call mando_rep		;0203   ; el mando con repeticion (0xC304)
	ld a,(0c00fh)		;0206   ; el paso
	call 0807eh		;0209   ; -> carg1 despacha | a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pasos: 0 = prepara, 1 = de vuelta, 2 = elige modo, 3 = GRAND
;   PRIX, 4 y 5 = FREE RUN (0x0416), 6 = BATTLE MODE, 7 = acaba
;   0x020c..0x021c  (16 bytes)
DATA_tabla_pasos:
	defb 0beh,002h,040h,003h,061h,003h,07ch,003h,016h,004h,016h,004h,049h,004h,069h,004h	; 020c  ..@.a.|.....I.i.

; ======================================================================
; CODIGO 0x021c..0x0240  (36 bytes)
; ======================================================================


guion:		; sin mando (0xC059 = 1), lo pulsado es 0 salvo cada 32 cuadros, que es el byte siguiente de la tabla 0x0240: asi recorre solo los menus
	ld a,(0c059h)		;021c   ; el disco no lee el mando?
	and a			;021f
	ret z			;0220   ; si lo lee: nada
	ld hl,00000h		;0221   ; nada pulsado...
	ld (0c007h),hl		;0224   ; ...en 0xC007 y 0xC008
	ld a,(0c003h)		;0227   ; el contador de cuadros...
	and 01fh		;022a   ; ...cada 32
	ret nz			;022c
	ld hl,0c05ah		;022d   ; el paso del guion...
	ld a,(hl)			;0230
	inc (hl)			;0231   ; ...y el siguiente
	ld hl,00240h		;0232   ; en la tabla
	call 08074h		;0235   ; -> carg1 suma_hl
	ld a,(hl)			;0238   ; la tecla...
	ld (0c008h),a		;0239   ; ...mantenida...
	ld (0c007h),a		;023c   ; ...y recien pulsada
	ret			;023f

; ----------------------------------------------------------------------
; DATOS teclas_guion: 126 pulsaciones, una cada 32 cuadros: 0x01 arriba, 0x02
;   abajo, 0x04 izquierda, 0x08 derecha, 0x10 el disparo y 0 nada
;   0x0240..0x02be  (126 bytes)
DATA_teclas_guion:
	defb 000h,000h,002h,000h,010h,000h,000h,002h,002h,000h,002h,000h,002h,002h,002h,000h	; 0240  ................
	defb 010h,000h,000h,010h,010h,000h,010h,010h,000h,010h,010h,010h,000h,002h,000h,010h	; 0250  ................
	defb 010h,000h,000h,010h,000h,010h,000h,002h,000h,000h,010h,000h,000h,000h,000h,010h	; 0260  ................
	defb 002h,010h,001h,000h,002h,002h,000h,000h,010h,000h,000h,010h,002h,001h,000h,008h	; 0270  ................
	defb 008h,008h,008h,004h,004h,004h,004h,004h,004h,000h,010h,000h,010h,008h,008h,008h	; 0280  ................
	defb 004h,010h,000h,010h,002h,001h,001h,010h,000h,010h,002h,001h,001h,002h,010h,000h	; 0290  ................
	defb 010h,000h,008h,008h,008h,008h,008h,008h,000h,004h,004h,004h,004h,004h,004h,000h	; 02a0  ................
	defb 008h,008h,008h,008h,008h,008h,008h,010h,000h,000h,000h,000h,000h,010h	; 02b0  ..............

; ======================================================================
; CODIGO 0x02be..0x0382  (196 bytes)
; ======================================================================


prepara:		; paso 0: sin partida, el mando a 0, los ajustes de salida, la pantalla limpia, los fondos, la fuente, los sprites y la paleta
	xor a			;02be
	ld (0c05ah),a		;02bf   ; el paso del guion a 0
	call sin_partida		;02c2   ; sin partida
	call mando_cero		;02c5   ; el mando a 0
	call borra_c300		;02c8   ; 0xC300-0xC5FF a 0
	call ajustes_salida		;02cb   ; los ajustes de salida
	call 080fch		;02ce   ; -> carg1 limpia_pantalla | pantalla limpia
	call 0811fh		;02d1   ; -> carg1 apaga_pantalla | pantalla negra
	call fondos		;02d4   ; los dibujos de fondo
	call fuente		;02d7   ; la fuente
	call sprites_menu		;02da   ; los sprites
	call paleta_menus		;02dd   ; la paleta
	call 08112h		;02e0   ; -> carg1 enciende_pantalla | pantalla
paso_sig:		; 0xC00F + 1 y el menu al principio
	ld hl,0c00fh		;02e3   ; el paso...
	inc (hl)			;02e6   ; ...siguiente
menu_cero:		; 0xC300 = 0xC301 = 0: el menu al principio
	xor a			;02e7
	ld (0c300h),a		;02e8   ; el menu...
	ld (0c301h),a		;02eb   ; ...y su paso
	ret			;02ee
sin_partida:		; en el disco de apertura (0xC059 = 1) no hay partida: 0xC058 = 0
	ld a,(0c059h)		;02ef   ; el disco no lee el mando?
	and a			;02f2
	ret z			;02f3
	xor a			;02f4
	ld (0c058h),a		;02f5
	ret			;02f8
borra_c300:		; sin partida en marcha (0xC058 = 0), los 0x300 bytes desde 0xC300 a 0
	ld a,(0c058h)		;02f9   ; hay partida?
	and a			;02fc
	ret nz			;02fd
	ld hl,0c300h		;02fe   ; desde 0xC300...
	ld de,0c301h		;0301
	ld bc,002ffh		;0304   ; ...0x300 bytes
	ld (hl),000h		;0307   ; a 0
	ldir		;0309
	ret			;030b
ajustes_salida:		; como en el Game Disk A, sin el nombre ni la clasificacion: si no venia de una partida (0xC058, que se pone a 0), el coche de salida y el primer circuito
	ld hl,0c058h		;030c   ; hay partida?
	ld a,(hl)			;030f
	and a			;0310
	ld (hl),000h		;0311   ; ya no
	ld (0c320h),a		;0313   ; copiado en 0xC320
	ret nz			;0316   ; si: se queda como esta
	xor a			;0317   ; el motor V6
	ld (0c350h),a		;0318
	ld (0c351h),a		;031b   ; el tipo de carroceria
	ld (0c352h),a		;031e   ; el neumatico de seco
	ld (0c35ah),a		;0321   ; cambio manual
	ld (0c039h),a		;0324   ; el primer circuito
	ld a,001h		;0327   ; 1...
	ld (0c356h),a		;0329   ; ...los frenos
	ld (0c358h),a		;032c   ; ...HI GEAR
	ld (0c359h),a		;032f   ; ...el par
	ld a,003h		;0332   ; 3...
	ld (0c355h),a		;0334   ; ...la suspension
	ld (0c357h),a		;0337   ; ...el aleron
	ld a,004h		;033a   ; 4...
	ld (0c353h),a		;033c   ; ...la dureza del neumatico
	ret			;033f
de_vuelta:		; paso 1: la primera vez, al paso 2; de vuelta, sigue en 0x0348
	ld a,(0c320h)		;0340   ; venia de una partida?
	and a			;0343
	jr nz,otra_vuelta		;0344
	jr paso_sig		;0346   ; no: al paso 2
otra_vuelta:		; en el GRAND PRIX, el circuito siguiente y su pantalla (paso 2 del GRAND PRIX); en los otros modos, al paso 2
	ld a,(0c047h)		;0348   ; el modo
	and a			;034b
	jr nz,paso_sig		;034c   ; no es el GRAND PRIX
	ld hl,0c039h		;034e   ; el circuito...
	inc (hl)			;0351   ; ...siguiente
	ld a,003h		;0352   ; al GRAND PRIX...
	ld (0c00fh),a		;0354
	ld a,002h		;0357   ; ...en su paso 2
	ld (0c300h),a		;0359
	xor a			;035c
	ld (0c301h),a		;035d
	ret			;0360
elige_guion:		; paso 2: el guion y el menu de los modos
	call guion		;0361   ; el guion
elige_modo:		; paso 2: el menu de los modos; elegido, hay partida (0xC058 = 1) y se va al paso del modo (0xC047 + 3)
	call L_094E		;0364   ; el menu
	ld a,(0c310h)		;0367   ; elegido?
	and a			;036a
	ret z			;036b
	ld a,001h		;036c   ; hay partida
	ld (0c058h),a		;036e
	ld a,(0c047h)		;0371   ; el modo...
	add a,003h		;0374   ; ...mas 3...
	ld (0c00fh),a		;0376   ; ...es el paso
	jp menu_cero		;0379
gran_premio:		; paso 3: el GRAND PRIX, por el paso 0xC300 de la tabla 0x0382
	ld a,(0c300h)		;037c   ; el paso
	call 0807eh		;037f   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS tabla_gp: como en el Game Disk A: 0 = NEW SEASON / CONTINUE, 1 = el
;   nombre, 2 = el circuito, 3 = espera, 4 = cambiar?, 5 = la carroceria, 6 =
;   los ajustes, 7 = PRACTICE / RACE, 8 = partidas (0x03BD)
;   0x0382..0x0394  (18 bytes)
DATA_tabla_gp:
	defb 094h,003h,0cfh,003h,0d5h,003h,0dbh,003h,0e9h,003h,002h,004h,007h,004h,00ch,004h	; 0382  ................
	defb 0bdh,003h	; 0392

; ======================================================================
; CODIGO 0x0394..0x041f  (139 bytes)
; ======================================================================


gp_temporada:		; NEW SEASON o CONTINUE: con CONTINUE al paso 8 (las partidas grabadas); con NEW SEASON el primer circuito y al paso 1 (el nombre)
	call L_04DB		;0394   ; el menu
	ld a,(0c310h)		;0397   ; elegido?
	and a			;039a
	ret z			;039b
	ld a,(0c33ch)		;039c   ; CONTINUE?
	and a			;039f
	jr z,temporada_nueva		;03a0
	ld a,008h		;03a2   ; al paso 8
	ld (0c300h),a		;03a4
	xor a			;03a7
	ld (0c301h),a		;03a8
	ret			;03ab
temporada_nueva:		; el primer circuito y al paso siguiente
	xor a			;03ac
	ld (0c039h),a		;03ad   ; el circuito 0
	jp paso_menu		;03b0
gp_salta2:		; 0xC300 + 2
	ld hl,0c300h		;03b3
	inc (hl)			;03b6   ; dos pasos mas
	inc (hl)			;03b7
	xor a			;03b8
	ld (0c301h),a		;03b9
	ret			;03bc
gp_partida:		; paso 8: un menu de partidas sin partidas (0x05B9); acabado, al paso 2
	call partidas		;03bd   ; el menu
	ld a,(0c310h)		;03c0   ; acabado?
	and a			;03c3
	ret z			;03c4
	ld a,002h		;03c5   ; al paso 2
	ld (0c300h),a		;03c7
	xor a			;03ca
	ld (0c301h),a		;03cb
	ret			;03ce
gp_nombre:		; paso 1: el nombre
	call L_0A42		;03cf   ; escribe el nombre
	jp si_hecho		;03d2
gp_circuito:		; paso 2: la pantalla del circuito de la carrera siguiente
	call circuito_gp		;03d5   ; la pantalla
	jp si_hecho		;03d8
gp_espera:		; paso 3: con la temporada empezada, al paso 4; si no, con un disparo, al 5 (la carroceria)
	ld a,(0c039h)		;03db   ; la temporada empezada?
	and a			;03de
	jr nz,$+78		;03df   ; si: al paso 4
	ld a,(0c007h)		;03e1   ; un disparo?
	and 030h		;03e4
	ret z			;03e6
	jr gp_salta2		;03e7   ; al paso 5
gp_cambia:		; paso 4: CHANGE SETTING o no: cambiar va al paso 6 (los ajustes), no cambiar al 7 (PRACTICE / RACE)
	call L_04BE		;03e9   ; el menu
	ld a,(0c310h)		;03ec   ; elegido?
	and a			;03ef
	ret z			;03f0
	ld a,(0c33bh)		;03f1   ; cambiar?
	and a			;03f4
	jr z,gp_salta2		;03f5
	ld hl,0c300h		;03f7   ; no: tres pasos mas, al 7
	inc (hl)			;03fa
	inc (hl)			;03fb
	inc (hl)			;03fc
	xor a			;03fd
	ld (0c301h),a		;03fe
	ret			;0401
L_0402:
	call carroceria		;0402
	jr $+35		;0405
L_0407:
	call ajustes		;0407
	jr $+30		;040a
gp_carrera:		; paso 7: PRACTICE o RACE; elegido, al paso 7 del programa
	call practica_carrera		;040c   ; el menu
	ld a,(0c310h)		;040f   ; elegido?
	and a			;0412
	ret z			;0413
	jr $+47		;0414
free_run:		; pasos 4 y 5: el guion y el FREE RUN por el paso 0xC300 de la tabla 0x041F
	call guion		;0416   ; el guion
	ld a,(0c300h)		;0419   ; el paso
	call 0807eh		;041c   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS tabla_free: 0 = el circuito, 1 = la carroceria, 2 = los ajustes
;   0x041f..0x0425  (6 bytes)
DATA_tabla_free:
	defb 025h,004h,036h,004h,03bh,004h	; 041f

; ======================================================================
; CODIGO 0x0425..0x044f  (42 bytes)
; ======================================================================


free_circuito:		; el circuito; elegido, al paso siguiente
	call elige_circuito		;0425   ; elige circuito
si_hecho:		; si el menu acabo (0xC310), al paso siguiente
	ld a,(0c310h)		;0428   ; acabo?
	and a			;042b
	ret z			;042c
paso_menu:		; 0xC300 + 1 y su paso a 0
	ld hl,0c300h		;042d   ; el paso...
	inc (hl)			;0430   ; ...siguiente
	xor a			;0431
	ld (0c301h),a		;0432
	ret			;0435
free_carroceria:		; la carroceria
	call carroceria		;0436
	jr si_hecho		;0439
free_ajustes:		; los ajustes; hechos, al paso 7 del programa
	call ajustes		;043b   ; los ajustes
	ld a,(0c310h)		;043e   ; hechos?
	and a			;0441
	ret z			;0442
a_musica:		; 0xC00F = 7
	ld a,007h		;0443   ; al paso 7
	ld (0c00fh),a		;0445
	ret			;0448
batalla:		; paso 6: el BATTLE MODE por el paso 0xC300 de la tabla 0x044F
	ld a,(0c300h)		;0449   ; el paso
	call 0807eh		;044c   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS tabla_batalla: 0 = el circuito, 1 = la carroceria, 2 = los ajustes
;   0x044f..0x0457  (8 bytes)
DATA_tabla_batalla:
	defb 057h,004h,05dh,004h,062h,004h,067h,004h	; 044f  W.].b.g.

; ======================================================================
; CODIGO 0x0457..0x0481  (42 bytes)
; ======================================================================


bat_circuito:		; el circuito
	call elige_circuito		;0457
	jp si_hecho		;045a
bat_espera:		; lo de 0x1C0E y, acabado, al paso siguiente
	call carroceria		;045d
	jr $-56		;0460
bat_ajustes:		; los ajustes y, hechos, al paso siguiente
	call ajustes		;0462
	jr $-61		;0465
bat_fin:		; al paso 7
	jr $-36		;0467
acaba:		; paso 7: la musica 1, pantalla negra, 0xC07E = 1 y 0xC018 = 0: el cargador sigue (a la carrera de demostracion)
	ld a,001h		;0469   ; la musica 1
	call 09003h		;046b   ; -> son1 entrada_pide
	call 0811fh		;046e   ; -> carg1 apaga_pantalla | pantalla negra
	ld a,001h		;0471   ; 0xC07E = 1
	ld (0c07eh),a		;0473
	xor a			;0476   ; 0xC018 = 0: el cargador sigue
	ld (0c018h),a		;0477
	ret			;047a
practica_carrera:		; el menu PRACTICE / RACE por su paso (0xC301, tabla 0x0481)
	ld a,(0c301h)		;047b   ; el paso
	call 0807eh		;047e   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS tabla_pr: 0 = empieza, 1 = pinta, 2 = mueve, 3 = espera
;   0x0481..0x0489  (8 bytes)
DATA_tabla_pr:
	defb 089h,004h,094h,004h,00ah,005h,033h,005h	; 0481  ......3.

; ======================================================================
; CODIGO 0x0489..0x04c4  (59 bytes)
; ======================================================================


pr_empieza:		; la musica 0x85 y a pintarlo
	ld a,085h		;0489   ; la musica 0x85
	call 09003h		;048b   ; -> son1 entrada_pide
	xor a			;048e   ; sin acabar
	ld (0c310h),a		;048f
	jr $+115		;0492
pr_pinta:		; sin cambiar los ajustes (0xC33B = 0), pantalla negra, la paleta, los fondos y pantalla; la musica 0x86 y PRACTICE / RACE
	ld a,(0c33bh)		;0494   ; cambio los ajustes?
	and a			;0497
	jr nz,L_04A9		;0498
	call 0811fh		;049a   ; -> carg1 apaga_pantalla | pantalla negra
	call color_fondo		;049d   ; la paleta
	call fondos		;04a0   ; los fondos
	call paleta_menus		;04a3   ; la paleta de los menus
	call 08112h		;04a6   ; -> carg1 enciende_pantalla | pantalla
L_04A9:
	ld a,086h		;04a9   ; la musica 0x86
	call 09003h		;04ab   ; -> son1 entrada_pide
pr_menu:		; el texto 0x0582 y la eleccion en 0xC04E (0 = PRACTICE)
	ld hl,00582h		;04ae   ; los textos
	ld (0c313h),hl		;04b1
	ld hl,0c04eh		;04b4   ; la eleccion...
	ld (hl),000h		;04b7   ; ...a 0...
	ld (0c315h),hl		;04b9   ; ...en 0xC04E
	jr $+57		;04bc
L_04BE:
	ld a,(0c301h)		;04be
	call 0807eh		;04c1   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x04c4..0x04ca  (6 bytes)
DATA_04C4:
	defb 0cah,004h,00ah,005h,033h,005h	; 04c4

; ======================================================================
; CODIGO 0x04ca..0x04e1  (23 bytes)
; ======================================================================


cs_pinta:		; CHANGE SETTING / NO CHANGE (0x0563) con la eleccion en 0xC33B
	ld hl,00563h		;04ca   ; los textos
	ld (0c313h),hl		;04cd
	ld hl,0c33bh		;04d0   ; la eleccion...
	ld (hl),000h		;04d3   ; ...a 0...
	ld (0c315h),hl		;04d5   ; ...en 0xC33B
	jp menu_dos		;04d8   ; pintado
L_04DB:
	ld a,(0c301h)		;04db
	call 0807eh		;04de   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x04e1..0x04e7  (6 bytes)
DATA_04E1:
	defb 0e7h,004h,00ah,005h,033h,005h	; 04e1

; ======================================================================
; CODIGO 0x04e7..0x0549  (98 bytes)
; ======================================================================


ts_pinta:		; los textos 0x0549 y la eleccion en 0xC33C (0 = NEW SEASON)
	ld hl,00549h		;04e7   ; los textos
	ld (0c313h),hl		;04ea
	ld hl,0c33ch		;04ed   ; la eleccion...
	ld (hl),000h		;04f0   ; ...a 0...
	ld (0c315h),hl		;04f2   ; ...en 0xC33C
menu_dos:		; pinta un menu de dos lineas: el texto (0xC313) y la flecha en la eleccion (0xC315)
	xor a			;04f5
	ld (0c310h),a		;04f6   ; sin acabar
	call caja_texto		;04f9   ; sin sprites y la caja del texto
	ld hl,(0c313h)		;04fc   ; el texto
	call escribe_lista		;04ff
	call flecha_dos		;0502   ; la flecha
menu_paso:		; 0xC301 + 1
	ld hl,0c301h		;0505
	inc (hl)			;0508
	ret			;0509
menu_mueve:		; arriba o abajo cambian la eleccion (0 o 1) con su sonido; un disparo la acepta: el sonido de aceptar y 60 cuadros de espera
	ld a,(0c007h)		;050a   ; un disparo?
	and 030h		;050d
	jr nz,menu_acepta		;050f
	ld hl,(0c315h)		;0511   ; la eleccion...
	ld a,(hl)			;0514
	call arriba_abajo_01		;0515   ; ...arriba o abajo, 0 o 1
	ld hl,(0c315h)		;0518
	cp (hl)			;051b   ; cambio?
	ret z			;051c
	ld (hl),a			;051d   ; la nueva
	call flecha_dos		;051e   ; la flecha
	ld a,010h		;0521   ; el sonido de mover
	call 09003h		;0523   ; -> son1 entrada_pide
	ret			;0526
menu_acepta:		; el sonido de aceptar, 60 cuadros y al paso siguiente
	ld a,011h		;0527   ; el sonido de aceptar
	call 09003h		;0529   ; -> son1 entrada_pide
	ld a,03ch		;052c   ; 60 cuadros
	ld (0c308h),a		;052e
	jr menu_paso		;0531
menu_espera:		; la flecha parpadea (cada 4 cuadros) durante la espera; al acabar, el menu acabo (0xC310 = 1)
	call flecha_fuera		;0533   ; la flecha fuera
	ld a,(0c003h)		;0536   ; el contador de cuadros...
	bit 2,a		;0539   ; ...en su bit 2...
	call nz,flecha_dos		;053b   ; ...la pone
	ld hl,0c308h		;053e   ; la espera
	dec (hl)			;0541
	ret nz			;0542
	ld a,001h		;0543   ; acabo
	ld (0c310h),a		;0545
	ret			;0548

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0549..0x05a1  (88 bytes)
DATA_0549:
	defb 058h,090h,000h,04eh,045h,057h,000h,053h,045h,041h,053h,04fh,04eh,0feh,058h,0a8h	; 0549  X..NEW.SEASON.X.
	defb 000h,043h,04fh,04eh,054h,049h,04eh,055h,045h,0ffh,058h,090h,000h,043h,048h,041h	; 0559  .CONTINUE.X..CHA
	defb 04eh,047h,045h,000h,053h,045h,054h,054h,049h,04eh,047h,0feh,058h,0a8h,000h,04eh	; 0569  NGE.SETTING.X..N
	defb 04fh,000h,043h,048h,041h,04eh,047h,045h,0ffh,058h,090h,000h,050h,052h,041h,043h	; 0579  O.CHANGE.X..PRAC
	defb 054h,049h,043h,045h,0feh,058h,0a8h,000h,052h,041h,043h,045h,0ffh,030h,060h,059h	; 0589  TICE.X..RACE.0`Y
	defb 045h,053h,0feh,030h,070h,04eh,04fh,0ffh	; 0599  ES.0pNO.

; ======================================================================
; CODIGO 0x05a1..0x05af  (14 bytes)
; ======================================================================


flecha_dos:		; el sprite 0 (la flecha) en la linea de la eleccion: (y, x) de la tabla 0x05AF
	ld hl,(0c315h)		;05a1   ; la eleccion
	ld a,(hl)			;05a4
	ld hl,005afh		;05a5   ; la posicion...
	call 0806bh		;05a8   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;05ab   ; ...al sprite 0
	ret			;05ae

; ----------------------------------------------------------------------
; DATOS sin identificar  0x05af..0x05b3  (4 bytes)
DATA_05AF:
	defb 090h,050h,0a8h,050h	; 05af

; ======================================================================
; CODIGO 0x05b3..0x05bf  (12 bytes)
; ======================================================================


flecha_fuera:		; el sprite 0 a y = 0xE0: fuera de la pantalla
	ld hl,0c780h		;05b3   ; la flecha...
	ld (hl),0e0h		;05b6   ; ...fuera
	ret			;05b8
partidas:		; el menu de las partidas del disco de apertura por su paso (0xC301, tabla 0x05BF): solo la caja y una espera
	ld a,(0c301h)		;05b9   ; el paso
	call 0807eh		;05bc   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS tabla_partidas: 0 = la caja, 1 = sigue, 2 = espera
;   0x05bf..0x05c7  (8 bytes)
DATA_tabla_partidas:
	defb 0c7h,005h,0d1h,005h,0d4h,005h,0dah,005h	; 05bf  ........

; ======================================================================
; CODIGO 0x05c7..0x05f4  (45 bytes)
; ======================================================================


pt_caja:		; la caja del texto y al paso siguiente
	xor a			;05c7
	ld (0c310h),a		;05c8   ; sin acabar
	call caja_texto		;05cb   ; la caja
	jp menu_paso		;05ce
pt_sigue:		; al paso siguiente
	jp menu_paso		;05d1
menu_acabo:		; 0xC310 = 1: el menu acabo
	ld a,001h		;05d4   ; acabo
	ld (0c310h),a		;05d6
	ret			;05d9
pt_espera:		; la cuenta 0xC306; al acabar, el menu acaba
	ld hl,0c306h		;05da   ; la cuenta...
	dec (hl)			;05dd   ; ...menos 1
	ret nz			;05de
	ld a,001h		;05df   ; acabo
	ld (0c310h),a		;05e1
	ret			;05e4
fondos:		; los dibujos de fondo de los menus: la lista 0x05F4 (256 x 128) y la 0x05FA (rectangulos)
	ld ix,005f4h		;05e5   ; lista de dibujos grandes
	call dibujo_grande		;05e9
	ld ix,005fah		;05ec   ; lista de rectangulos
	call dibujos		;05f0
	ret			;05f3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x05f4..0x0635  (65 bytes)
DATA_05F4:
	defb 030h,000h,000h,000h,000h,0ffh,050h,000h,020h,000h,080h,000h,040h,040h,000h,080h	; 05f4  0.....P. ...@@..
	defb 040h,040h,040h,000h,080h,080h,040h,040h,000h,080h,0c0h,040h,040h,000h,0c0h,000h	; 0604  @@@...@@...@@...
	defb 014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,040h,014h,040h,002h,000h,000h,02ch	; 0614  .@...,@..@.@...,
	defb 040h,000h,0c0h,080h,014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,0c0h,014h,040h	; 0624  @....@...,@....@
	defb 0ffh	; 0634

; ======================================================================
; CODIGO 0x0635..0x0667  (50 bytes)
; ======================================================================


dibujos_coche:		; la lista de dibujos 0x0667 y sigue con pinta_resto
	ld ix,00667h		;0635   ; la lista
	call dibujos		;0639
pinta_resto:		; sigue en el HL que dejo la ultima lista: 242 caracteres de 8 x 8 a VRAM 0xD800 (la pagina 1 desde la fila 0xB0: las letras de los ajustes) y los trozos de la suspension, 0x20 x 0x15 en (0xA0, 0x50) de la pagina 3
	ld a,001h		;063c   ; 0xFAF6 = 1
	ld (0faf6h),a		;063e
	ld de,0d800h		;0641   ; a 0xD800...
	ld b,0f2h		;0644   ; ...242 caracteres
	call 08456h		;0646   ; -> carg1 copia_bloques
	ld de,0a050h		;0649   ; en (0xA0, 0x50)...
	ld bc,02015h		;064c   ; ...0x20 x 0x15...
	ld a,003h		;064f   ; ...de la pagina 3
	call 08312h		;0651   ; -> carg1 manda_bytes
	ret			;0654
dibujo_tipo:		; la lista de dibujos del tipo de carroceria: 0x075B si 0xC351 no es 0, 0x0787 si es 0
	ld ix,0075bh		;0655   ; con el tipo 1
	ld a,(0c351h)		;0659   ; el tipo
	and a			;065c
	jr nz,L_0663		;065d
	ld ix,00787h		;065f   ; con el 0
L_0663:
	call dibujos		;0663   ; los dibujos
	ret			;0666

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0667..0x07b3  (332 bytes)
DATA_0667:
	defb 0f0h,001h,020h,000h,000h,000h,040h,040h,000h,000h,040h,040h,040h,000h,000h,080h	; 0667  .. ...@@..@@@...
	defb 040h,040h,000h,000h,0c0h,040h,040h,000h,040h,000h,040h,040h,000h,040h,040h,040h	; 0677  @@...@@.@.@@.@@@
	defb 040h,000h,040h,080h,040h,040h,000h,040h,0c0h,040h,040h,0feh,010h,002h,020h,000h	; 0687  @.@.@@.@.@@... .
	defb 080h,000h,040h,040h,000h,080h,040h,040h,040h,000h,080h,080h,040h,040h,000h,080h	; 0697  ..@@..@@@...@@..
	defb 0c0h,040h,040h,001h,000h,000h,040h,040h,001h,000h,040h,040h,040h,001h,000h,080h	; 06a7  .@@...@@..@@@...
	defb 040h,040h,001h,000h,0c0h,040h,040h,0feh,030h,002h,019h,003h,0a0h,000h,050h,030h	; 06b7  @@...@@.0.....P0
	defb 003h,0a0h,030h,050h,030h,003h,0a0h,060h,050h,040h,002h,000h,000h,050h,030h,002h	; 06c7  ..0P0..`P@...P0.
	defb 000h,030h,050h,030h,002h,000h,060h,050h,040h,0feh,050h,002h,01dh,003h,000h,000h	; 06d7  .0P0..`P@.P.....
	defb 050h,030h,003h,000h,030h,050h,030h,003h,000h,060h,050h,040h,002h,050h,000h,050h	; 06e7  P0..0P0..`P@.P.P
	defb 030h,002h,050h,030h,050h,030h,002h,050h,060h,050h,040h,001h,060h,0a0h,050h,030h	; 06f7  0.P0P0.P`P@.`.P0
	defb 0feh,070h,002h,01dh,002h,0a0h,000h,050h,030h,002h,0a0h,030h,050h,030h,002h,0a0h	; 0707  .p.....P0..0P0..
	defb 060h,050h,040h,003h,050h,000h,050h,030h,003h,050h,030h,050h,030h,003h,050h,060h	; 0717  `P@.P.P0.P0P0.P`
	defb 050h,040h,001h,060h,0d0h,050h,030h,0feh,0d0h,002h,01dh,000h,0c0h,000h,014h,040h	; 0727  P@.`.P0........@
	defb 000h,0c0h,040h,014h,040h,000h,0c0h,080h,014h,040h,000h,0c0h,0c0h,014h,040h,001h	; 0737  ..@.@....@....@.
	defb 040h,000h,020h,040h,001h,040h,040h,020h,040h,001h,040h,080h,020h,040h,001h,040h	; 0747  @. @.@@ @.@. @.@
	defb 0c0h,020h,040h,0ffh,0b0h,002h,01ch,003h,000h,0a0h,050h,030h,003h,000h,0d0h,050h	; 0757  . @.......P0...P
	defb 030h,002h,0a0h,0a0h,050h,030h,002h,0a0h,0d0h,050h,030h,002h,000h,0a0h,050h,028h	; 0767  0...P0...P0...P(
	defb 002h,000h,0c8h,050h,028h,002h,050h,0a0h,050h,028h,002h,050h,0c8h,050h,028h,0ffh	; 0777  ...P(.P.P(.P.P(.
	defb 090h,002h,01ch,002h,0a0h,0a0h,050h,030h,002h,0a0h,0d0h,050h,030h,003h,000h,0a0h	; 0787  ......P0...P0...
	defb 050h,030h,003h,000h,0d0h,050h,030h,002h,000h,0a0h,050h,028h,002h,000h,0c8h,050h	; 0797  P0...P0...P(...P
	defb 028h,002h,050h,0a0h,050h,028h,002h,050h,0c8h,050h,028h,0ffh	; 07a7  (.P.P(.P.P(.

; ======================================================================
; CODIGO 0x07b3..0x07c9  (22 bytes)
; ======================================================================


pantalla_carroceria:		; las carrocerias de 256 x 128 (0x07C9), los rectangulos (0x07E1) y las copias (0x081B)
	ld ix,007c9h		;07b3   ; los dibujos grandes
	call dibujo_grande		;07b7
	ld ix,007e1h		;07ba   ; los rectangulos
	call dibujos		;07be
	ld ix,0081bh		;07c1   ; las copias
	call copias		;07c5
	ret			;07c8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x07c9..0x0831  (104 bytes)
DATA_07C9:
	defb 030h,001h,000h,000h,000h,0feh,050h,001h,001h,000h,000h,0feh,070h,001h,002h,000h	; 07c9  0.....P.....p...
	defb 000h,0feh,090h,001h,003h,000h,000h,0ffh,0b0h,001h,01fh,000h,080h,008h,054h,040h	; 07d9  ..............T@
	defb 000h,080h,048h,054h,040h,001h,080h,008h,054h,040h,001h,080h,048h,054h,040h,000h	; 07e9  ..HT@...T@..HT@.
	defb 080h,088h,054h,040h,000h,080h,0c8h,054h,038h,0feh,0d0h,001h,015h,002h,080h,008h	; 07f9  ..T@...T8.......
	defb 054h,040h,002h,080h,048h,054h,040h,003h,080h,008h,054h,040h,003h,080h,048h,054h	; 0809  T@..HT@...T@..HT
	defb 040h,0ffh,003h,080h,088h,080h,088h,054h,078h,004h,080h,088h,080h,088h,054h,078h	; 0819  @......Tx.....Tx
	defb 008h,080h,088h,080h,088h,054h,078h,00ch	; 0829  .....Tx.

; ======================================================================
; CODIGO 0x0831..0x0886  (85 bytes)
; ======================================================================


dg_otro:		; 0xFE: el sector va en el byte siguiente
	inc ix		;0831
dibujo_grande:		; lee 32 sectores desde el sector de la lista (IX) a 0x4000 y manda a la VRAM cada dibujo de 256 x 128 (pagina, y, x) hasta un 0xFF
	ld e,(ix+000h)		;0833   ; el sector
	ld d,(ix+001h)		;0836
	inc ix		;0839
	inc ix		;083b
	push ix		;083d
	ld hl,02000h		;083f   ; 32 sectores...
	call 089a9h		;0842   ; -> carg1 lee_4000_hl | ...a 0x4000
	pop ix		;0845
	ld hl,04000h		;0847   ; desde el principio
dg_sig:		; el siguiente
	ld a,(ix+000h)		;084a
	inc a			;084d   ; 0xFF: fin
	jr z,L_086A		;084e
	inc a			;0850   ; 0xFE: otro sector
	jr z,dg_otro		;0851
	ld a,(ix+000h)		;0853   ; la pagina
	ld e,(ix+001h)		;0856   ; y
	ld d,(ix+002h)		;0859   ; x
	push ix		;085c
	call manda_256x128		;085e   ; lo manda
	pop ix		;0861
	ld bc,00003h		;0863
	add ix,bc		;0866
	jr dg_sig		;0868
L_086A:
	ret			;086a
manda_256x128:		; 8 rectangulos de 64 x 64: cuatro a lo ancho y otra fila de cuatro debajo
	ld b,008h		;086b   ; 8 trozos
L_086D:
	push bc			;086d
	push af			;086e
	push de			;086f
	ld bc,04040h		;0870
	call 08312h		;0873   ; -> carg1 manda_bytes
	pop de			;0876
	ld a,d			;0877   ; x + 64...
	add a,040h		;0878
	ld d,a			;087a
	jr nc,L_0881		;087b   ; ...si da la vuelta...
	ld a,e			;087d   ; ...y + 64
	add a,040h		;087e
	ld e,a			;0880
L_0881:
	pop af			;0881
	pop bc			;0882
	djnz L_086D		;0883
	ret			;0885

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0886..0x08c3  (61 bytes)
DATA_0886:
	defb 0ddh,023h,0ddh,05eh,000h,0ddh,056h,001h,0ddh,023h,0ddh,023h,0ddh,0e5h,021h,000h	; 0886  .#.^..V..#.#..!.
	defb 020h,0cdh,0a9h,089h,0ddh,0e1h,021h,000h,040h,0ddh,07eh,000h,03ch,028h,01dh,03ch	; 0896   .....!.@.~.<(.<
	defb 028h,0deh,0ddh,07eh,000h,0ddh,05eh,001h,0ddh,056h,002h,001h,040h,040h,0ddh,0e5h	; 08a6  (..~..^..V..@@..
	defb 0cdh,012h,083h,0ddh,0e1h,001h,003h,000h,0ddh,009h,018h,0ddh,0c9h	; 08b6  .............

; ======================================================================
; CODIGO 0x08c3..0x0907  (68 bytes)
; ======================================================================


dr_otro:		; 0xFE: el sector va en el byte siguiente
	inc ix		;08c3
dibujos:		; lee los sectores de la lista (IX: sector, cuantos) a 0x4000 y manda a la VRAM cada rectangulo (pagina, y, x, alto, ancho) seguidos, hasta un 0xFF
	ld e,(ix+000h)		;08c5   ; el sector...
	ld d,(ix+001h)		;08c8
	ld l,000h		;08cb
	ld h,(ix+002h)		;08cd   ; ...cuantos
	inc ix		;08d0
	inc ix		;08d2
	inc ix		;08d4
	push ix		;08d6
	call 089a9h		;08d8   ; -> carg1 lee_4000_hl
	pop ix		;08db
	ld hl,04000h		;08dd
L_08E0:
	ld a,(ix+000h)		;08e0   ; el siguiente
	inc a			;08e3   ; 0xFF: fin
	jr z,L_0906		;08e4
	inc a			;08e6   ; 0xFE: otro sector
	jr z,dr_otro		;08e7
	ld a,(ix+000h)		;08e9   ; la pagina
	ld e,(ix+001h)		;08ec   ; y
	ld d,(ix+002h)		;08ef   ; x
	ld c,(ix+003h)		;08f2   ; alto
	ld b,(ix+004h)		;08f5   ; ancho
	push ix		;08f8
	call 08312h		;08fa   ; -> carg1 manda_bytes
	pop ix		;08fd
	ld bc,00005h		;08ff
	add ix,bc		;0902
	jr L_08E0		;0904
L_0906:
	ret			;0906

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0907..0x094e  (71 bytes)
DATA_0907:
	defb 0ddh,023h,0ddh,05eh,000h,0ddh,056h,001h,0ddh,023h,0ddh,023h,0ddh,0e5h,021h,000h	; 0907  .#.^..V..#.#..!.
	defb 020h,0cdh,0a9h,089h,0ddh,0e1h,021h,000h,040h,0ddh,07eh,000h,03ch,028h,023h,03ch	; 0917   .....!.@.~.<(#<
	defb 028h,0deh,0ddh,07eh,000h,0ddh,05eh,001h,0ddh,056h,002h,0ddh,04eh,003h,0ddh,046h	; 0927  (..~..^..V..N..F
	defb 004h,032h,0f6h,0fah,0ddh,0e5h,0cdh,0deh,08bh,0ddh,0e1h,001h,005h,000h,0ddh,009h	; 0937  .2..............
	defb 018h,0d7h,0afh,032h,0f6h,0fah,0c9h	; 0947

; ======================================================================
; CODIGO 0x094e..0x0954  (6 bytes)
; ======================================================================


L_094E:
	ld a,(0c301h)		;094e
	call 0807eh		;0951   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0954..0x095a  (6 bytes)
DATA_0954:
	defb 05ah,009h,08ah,009h,0c4h,009h	; 0954

; ======================================================================
; CODIGO 0x095a..0x09ea  (144 bytes)
; ======================================================================


md_pinta:		; FREE RUN A, FREE RUN B, GRAND PRIX y, con 0xC048 (que se pone aqui a 1: siempre), BATTLE MODE
	xor a			;095a
	ld (0c310h),a		;095b   ; sin acabar
	call caja_texto		;095e   ; sin sprites y la caja del texto
	ld hl,00a09h		;0961   ; los tres primeros
	call escribe_lista		;0964
	ld a,001h		;0967   ; 0xC048 = 1...
	ld (0c048h),a		;0969
	ld b,003h		;096c   ; tres
	ld a,(0c048h)		;096e   ; ...BATTLE MODE?
	and a			;0971
	jr z,L_097E		;0972
	ld b,004h		;0974   ; cuatro...
	push bc			;0976
	ld hl,00a33h		;0977   ; ...y BATTLE MODE
	call escribe_lista		;097a
	pop bc			;097d
L_097E:
	ld a,b			;097e
	ld (0c338h),a		;097f   ; cuantos hay
	call flecha_modo		;0982   ; la flecha
md_sig:		; 0xC301 + 1
	ld hl,0c301h		;0985
	inc (hl)			;0988
	ret			;0989
md_mueve:		; arriba o abajo cambian la linea (de 0 a 0xC338 - 1, dando la vuelta); un disparo la acepta y pone el modo
	ld a,(0c007h)		;098a   ; un disparo?
	and 030h		;098d
	jr nz,md_acepta		;098f
	ld a,(0c337h)		;0991   ; la linea...
	call arriba_abajo		;0994   ; ...arriba o abajo
	ld hl,0c338h		;0997
	and a			;099a
	jp m,md_ultima		;099b   ; menos de 0?
	cp (hl)			;099e   ; pasada la ultima?
	jr c,md_cambia		;099f
	xor a			;09a1   ; a la primera
	jr md_cambia		;09a2
md_ultima:		; a la ultima
	ld a,(hl)			;09a4
	dec a			;09a5
md_cambia:		; si cambio, la flecha y el sonido de mover
	ld hl,0c337h		;09a6
	cp (hl)			;09a9
	ret z			;09aa   ; igual
	ld (hl),a			;09ab   ; la nueva
	call flecha_modo		;09ac   ; la flecha
	ld a,010h		;09af   ; el sonido de mover
	call 09003h		;09b1   ; -> son1 entrada_pide
	ret			;09b4
md_acepta:		; el sonido de aceptar, 60 cuadros, el modo y al paso siguiente
	ld a,011h		;09b5   ; el sonido de aceptar
	call 09003h		;09b7   ; -> son1 entrada_pide
	ld a,03ch		;09ba   ; 60 cuadros
	ld (0c308h),a		;09bc
	call pon_modo		;09bf   ; el modo
	jr md_sig		;09c2
md_espera:		; la flecha parpadea durante la espera y luego el menu acaba
	call flecha_fuera3		;09c4   ; la flecha fuera
	ld a,(0c003h)		;09c7   ; el contador de cuadros...
	bit 2,a		;09ca   ; ...en su bit 2...
	call nz,flecha_modo		;09cc   ; ...la pone
	ld hl,0c308h		;09cf   ; la espera
	dec (hl)			;09d2
	ret nz			;09d3
	ld a,001h		;09d4   ; acabo
	ld (0c310h),a		;09d6
	ret			;09d9
pon_modo:		; 0xC047 = tabla 0x09EA[linea]: FREE RUN A = 1, FREE RUN B = 2, GRAND PRIX = 0, BATTLE = 3
	ld a,(0c337h)		;09da   ; la linea
	and 003h		;09dd
	ld hl,009eah		;09df   ; en la tabla
	call 08074h		;09e2   ; -> carg1 suma_hl
	ld a,(hl)			;09e5   ; el modo
	ld (0c047h),a		;09e6
	ret			;09e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x09ea..0x09ee  (4 bytes)
DATA_09EA:
	defb 001h,002h,000h,003h	; 09ea

; ======================================================================
; CODIGO 0x09ee..0x09fb  (13 bytes)
; ======================================================================


flecha_modo:		; el sprite 0 en la linea elegida (tabla 0x09FB)
	ld a,(0c337h)		;09ee   ; la linea
	ld hl,009fbh		;09f1   ; su (y, x)
	call 0806bh		;09f4   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;09f7   ; al sprite 0
	ret			;09fa

; ----------------------------------------------------------------------
; DATOS sin identificar  0x09fb..0x0a03  (8 bytes)
DATA_09FB:
	defb 088h,050h,098h,050h,0a8h,050h,0b8h,050h	; 09fb  .P.P.P.P

; ======================================================================
; CODIGO 0x0a03..0x0a09  (6 bytes)
; ======================================================================


flecha_fuera3:		; el sprite 0 fuera de la pantalla
	ld hl,0c780h		;0a03
	ld (hl),0e0h		;0a06
	ret			;0a08

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0a09..0x0a42  (57 bytes)
DATA_0A09:
	defb 058h,088h,000h,046h,052h,045h,045h,000h,052h,055h,04eh,000h,041h,0feh,058h,098h	; 0a09  X..FREE.RUN.A.X.
	defb 000h,046h,052h,045h,045h,000h,052h,055h,04eh,000h,042h,0feh,058h,0a8h,000h,047h	; 0a19  .FREE.RUN.B.X..G
	defb 052h,041h,04eh,044h,000h,050h,052h,049h,058h,0ffh,058h,0b8h,000h,042h,041h,054h	; 0a29  RAND.PRIX.X..BAT
	defb 054h,04ch,045h,000h,04dh,04fh,044h,045h,0ffh	; 0a39  TLE.MODE.

; ======================================================================
; CODIGO 0x0a42..0x0a48  (6 bytes)
; ======================================================================


L_0A42:
	ld a,(0c301h)		;0a42
	call 0807eh		;0a45   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0a48..0x0a50  (8 bytes)
DATA_0A48:
	defb 050h,00ah,072h,00ah,0a3h,00ah,0b5h,00ah	; 0a48  P.r.....

; ======================================================================
; CODIGO 0x0a50..0x0b6b  (283 bytes)
; ======================================================================


nb_pinta:		; ENTRY YOUR NAME, las letras, la letra 0 y el nombre desde 0xC170 (0xC31A apunta a la letra de antes)
	xor a			;0a50
	ld (0c310h),a		;0a51   ; sin acabar
	call caja_texto		;0a54   ; sin sprites y la caja del texto
	ld hl,00b6bh		;0a57   ; ENTRY YOUR NAME y las letras
	call escribe_lista		;0a5a
	xor a			;0a5d   ; la letra 0...
	ld (0c317h),a		;0a5e
	ld (0c318h),a		;0a61   ; ...y ninguna escrita
	ld hl,0c16fh		;0a64   ; antes del nombre...
	ld (0c31ah),hl		;0a67   ; ...el puntero
	call cuadro_letra		;0a6a   ; el cuadro de la letra
nb_sig:		; 0xC301 + 1
	ld hl,0c301h		;0a6d
	inc (hl)			;0a70
	ret			;0a71
nb_mueve:		; el disparo 1 pone la letra (o acaba con END), el disparo 2 borra la ultima; las cuatro direcciones mueven el cuadro por las 30 letras
	ld a,(0c007h)		;0a72   ; el mando
	bit 4,a		;0a75   ; el disparo 1?
	jr nz,nb_pon		;0a77
	bit 5,a		;0a79   ; el disparo 2?
	jp nz,nb_borra		;0a7b
	ld a,(0c317h)		;0a7e   ; la letra...
	call mueve_letra		;0a81   ; ...movida
	ld hl,0c317h		;0a84
	cp (hl)			;0a87   ; igual
	ret z			;0a88   ; la nueva
	ld (hl),a			;0a89
	call cuadro_letra		;0a8a   ; el cuadro
	ld a,010h		;0a8d   ; el sonido de mover
	call 09003h		;0a8f   ; -> son1 entrada_pide
	ret			;0a92
nb_pon:		; la 29 (END) acaba; las otras se escriben, con el sonido
	ld a,(0c317h)		;0a93   ; la letra
	cp 01dh		;0a96   ; END?
	jp z,nb_sig		;0a98
	ld a,012h		;0a9b   ; el sonido 0x12
	call 09003h		;0a9d   ; -> son1 entrada_pide
	jp nb_letra		;0aa0   ; la pone
nb_end:		; el sonido de aceptar, 60 cuadros y el nombre se cierra con un 0xFF
	ld a,011h		;0aa3   ; el sonido de aceptar
	call 09003h		;0aa5   ; -> son1 entrada_pide
	ld a,03ch		;0aa8   ; 60 cuadros
	ld (0c308h),a		;0aaa
	ld hl,(0c31ah)		;0aad   ; detras de la ultima...
	inc hl			;0ab0
	ld (hl),0ffh		;0ab1   ; ...el fin
	jr nb_sig		;0ab3
nb_espera:		; el cuadro parpadea durante la espera y luego acaba
	call cuadro_fuera		;0ab5   ; el cuadro fuera
	ld a,(0c003h)		;0ab8   ; el contador de cuadros...
	bit 2,a		;0abb   ; ...en su bit 2...
	call nz,cuadro_letra		;0abd   ; ...lo pone
	ld hl,0c308h		;0ac0   ; la espera
	dec (hl)			;0ac3
	ret nz			;0ac4
	ld a,001h		;0ac5   ; acabo
	ld (0c310h),a		;0ac7
	ret			;0aca
cuadro_letra:		; el sprite 1 sobre la letra 0xC317 (tabla 0x0BD1)
	ld a,(0c317h)		;0acb   ; la letra
	ld hl,00bd1h		;0ace   ; su (y, x)
	call 0806bh		;0ad1   ; -> carg1 palabra_tabla
	ld (0c784h),hl		;0ad4   ; al sprite 1
	ret			;0ad7
cuadro_fuera:		; el sprite 1 fuera de la pantalla
	ld hl,0c784h		;0ad8
	ld (hl),0e0h		;0adb
	ret			;0add
mueve_letra:		; la letra A segun el mando (0xC304): arriba -10, abajo +10, izquierda -1, derecha +1, dando la vuelta en 30
	ld hl,0c304h		;0ade   ; el mando
	ld b,(hl)			;0ae1
	rr b		;0ae2   ; arriba?
	jr nc,L_0AE8		;0ae4
	sub 00ah		;0ae6   ; una fila menos
L_0AE8:
	rr b		;0ae8   ; abajo?
	jr nc,L_0AEE		;0aea
	add a,00ah		;0aec   ; una fila mas
L_0AEE:
	rr b		;0aee   ; izquierda?
	jr nc,L_0AF3		;0af0
	dec a			;0af2
L_0AF3:
	rr b		;0af3   ; derecha?
	jr nc,L_0AF8		;0af5
	inc a			;0af7
L_0AF8:
	and a			;0af8   ; menos de 0?
	jp m,ml_vuelta		;0af9
	cp 01eh		;0afc   ; menos de 30: vale
	ret c			;0afe
	sub 01eh		;0aff   ; desde el principio
	ret			;0b01
ml_vuelta:		; +30
	add a,01eh		;0b02
	ret			;0b04
nb_letra:		; la letra (0x41 + n: A-Z y las tres de despues) al nombre y a la pantalla, en la casilla siguiente
	call nb_casilla		;0b05   ; la casilla siguiente
	ld a,(0c317h)		;0b08   ; la letra...
	add a,041h		;0b0b   ; ...en ASCII...
	ld hl,(0c31ah)		;0b0d   ; ...al nombre
	ld (hl),a			;0b10
	sub 020h		;0b11   ; su caracter
	push de			;0b13
	push af			;0b14
	ld a,03eh		;0b15
	ld b,000h		;0b17   ; pagina 0
	call pinta_opaco		;0b19
	pop af			;0b1c
	pop de			;0b1d
	ld b,000h		;0b1e   ; y la letra
	jp pinta_letra		;0b20
nb_casilla:		; hasta 8 letras: la x de la siguiente (desde 0xA8 + 8), y el puntero del nombre + 1
	ld de,0a888h		;0b23   ; (0xA8, 0x88)
	ld a,(0c318h)		;0b26   ; las escritas x 8
	cp 040h		;0b29   ; ya 8?
	jr nc,L_0B36		;0b2b
	add a,008h		;0b2d   ; una mas
	ld (0c318h),a		;0b2f
	ld hl,0c31ah		;0b32   ; el puntero...
	inc (hl)			;0b35   ; ...+ 1
L_0B36:
	add a,d			;0b36   ; la x
	ld d,a			;0b37
	ret			;0b38
nb_borra:		; el sonido, la ultima letra en blanco y el puntero atras (sin pasar del principio)
	ld a,012h		;0b39   ; el sonido 0x12
	call 09003h		;0b3b   ; -> son1 entrada_pide
	ld de,0a888h		;0b3e   ; (0xA8, 0x88)
	ld a,(0c318h)		;0b41   ; ninguna escrita?
	and a			;0b44
	jr z,L_0B50		;0b45
	add a,d			;0b47   ; la x de la ultima
	ld d,a			;0b48
	ld a,03eh		;0b49
	ld b,000h		;0b4b
	call pinta_opaco		;0b4d
L_0B50:
	ld hl,(0c31ah)		;0b50   ; el puntero...
	dec hl			;0b53   ; ...atras
	ld (0c31ah),hl		;0b54
	ld a,(0c318h)		;0b57   ; una menos
	sub 008h		;0b5a
	ld (0c318h),a		;0b5c
	ret p			;0b5f   ; aun hay?
	xor a			;0b60   ; no: al principio
	ld (0c318h),a		;0b61
	ld hl,0c16fh		;0b64
	ld (0c31ah),hl		;0b67
	ret			;0b6a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0b6b..0x0c0d  (162 bytes)
DATA_0B6B:
	defb 018h,088h,000h,045h,04eh,054h,052h,059h,000h,059h,04fh,055h,052h,000h,04eh,041h	; 0b6b  ...ENTRY.YOUR.NA
	defb 04dh,045h,0feh,0b0h,090h,000h,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,0feh,038h	; 0b7b  ME....\\\\\\\\.8
	defb 098h,000h,041h,000h,042h,000h,043h,000h,044h,000h,045h,000h,046h,000h,047h,000h	; 0b8b  ..A.B.C.D.E.F.G.
	defb 048h,000h,049h,000h,04ah,0feh,038h,0a8h,000h,04bh,000h,04ch,000h,04dh,000h,04eh	; 0b9b  H.I.J.8..K.L.M.N
	defb 000h,04fh,000h,050h,000h,051h,000h,052h,000h,053h,000h,054h,0feh,038h,0b8h,000h	; 0bab  .O.P.Q.R.S.T.8..
	defb 055h,000h,056h,000h,057h,000h,058h,000h,059h,000h,05ah,000h,05dh,000h,020h,000h	; 0bbb  U.V.W.X.Y.Z.]. .
	defb 020h,000h,045h,04eh,044h,0ffh,098h,038h,098h,048h,098h,058h,098h,068h,098h,078h	; 0bcb   .END..8.H.X.h.x
	defb 098h,088h,098h,098h,098h,0a8h,098h,0b8h,098h,0c8h,0a8h,038h,0a8h,048h,0a8h,058h	; 0bdb  ...........8.H.X
	defb 0a8h,068h,0a8h,078h,0a8h,088h,0a8h,098h,0a8h,0a8h,0a8h,0b8h,0a8h,0c8h,0b8h,038h	; 0beb  .h.x...........8
	defb 0b8h,048h,0b8h,058h,0b8h,068h,0b8h,078h,0b8h,088h,0b8h,098h,0b8h,0a8h,0b8h,0b8h	; 0bfb  .H.X.h.x........
	defb 0b8h,0c8h	; 0c0b

; ======================================================================
; CODIGO 0x0c0d..0x0c48  (59 bytes)
; ======================================================================


circuito_gp:		; la pantalla del circuito del GRAND PRIX: paso 0 la musica 0x85; paso 1 la pinta, la musica 0x86 y acaba
	ld a,(0c301h)		;0c0d   ; el paso
	and a			;0c10
	jr nz,cg_pinta		;0c11
	xor a			;0c13   ; sin acabar
	ld (0c310h),a		;0c14
	ld a,085h		;0c17   ; la musica 0x85
	call 09003h		;0c19   ; -> son1 entrada_pide
	jr $+95		;0c1c
cg_pinta:		; pantalla negra, la paleta, la pantalla del circuito, pantalla, la musica 0x86 y acaba
	call 0811fh		;0c1e   ; -> carg1 apaga_pantalla | pantalla negra
	call color_fondo		;0c21   ; la paleta
	call pinta_circuito		;0c24   ; la pantalla
	call 08112h		;0c27   ; -> carg1 enciende_pantalla | pantalla
	ld a,086h		;0c2a   ; la musica 0x86
	call 09003h		;0c2c   ; -> son1 entrada_pide
	ld a,001h		;0c2f   ; acabo
	ld (0c310h),a		;0c31
	ret			;0c34
pinta_circuito:		; el fondo, el dibujo del circuito, la ficha de la carrera y la paleta
	call fondo_circuito		;0c35   ; el fondo
	call dibujo_circuito		;0c38   ; el dibujo del circuito
	call ficha_carrera		;0c3b   ; la ficha
	call paleta_circuito		;0c3e   ; la paleta
	ret			;0c41
elige_circuito:		; elegir el circuito por su paso (0xC301, tabla 0x0C48)
	ld a,(0c301h)		;0c42   ; el paso
	call 0807eh		;0c45   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS tabla_circuito: 0 = empieza, 1 = pinta, 2 = mueve, 3 = espera
;   0x0c48..0x0c50  (8 bytes)
DATA_tabla_circuito:
	defb 050h,00ch,05bh,00ch,080h,00ch,0adh,00ch	; 0c48  P.[.....

; ======================================================================
; CODIGO 0x0c50..0x0cc3  (115 bytes)
; ======================================================================


ec_empieza:		; la musica 0x85 y al paso siguiente
	xor a			;0c50
	ld (0c310h),a		;0c51   ; sin acabar
	ld a,085h		;0c54   ; la musica 0x85
	call 09003h		;0c56   ; -> son1 entrada_pide
	jr ec_sig		;0c59
ec_pinta:		; la caja del texto, la flecha fuera, los sprites, los 16 planos, la caja y la ficha con el plano, los 16 nombres, la flecha y la musica 0x86
	call caja_texto		;0c5b   ; la caja del texto
	call flecha_fuera2		;0c5e   ; la flecha fuera
	call sprites_vram		;0c61   ; los sprites
	call planos		;0c64   ; los 16 planos
	call caja_ficha		;0c67   ; la caja de la ficha
	call ficha_plano		;0c6a   ; la ficha y el plano
	ld hl,00f6ch		;0c6d   ; los 16 nombres
	call escribe_lista		;0c70
	call flecha_circuito		;0c73   ; la flecha
	ld a,086h		;0c76   ; la musica 0x86
	call 09003h		;0c78   ; -> son1 entrada_pide
ec_sig:		; 0xC301 + 1
	ld hl,0c301h		;0c7b
	inc (hl)			;0c7e
	ret			;0c7f
ec_mueve:		; arriba o abajo cambian el circuito (0-15, dando la vuelta) con su ficha y su plano; un disparo lo acepta
	ld a,(0c007h)		;0c80   ; un disparo?
	and 030h		;0c83
	jr nz,ec_acepta		;0c85
	ld a,(0c039h)		;0c87   ; el circuito...
	call arriba_abajo		;0c8a   ; ...arriba o abajo...
	and 00fh		;0c8d   ; ...de 0 a 15
	ld hl,0c039h		;0c8f
	cp (hl)			;0c92   ; cambio?
	ret z			;0c93
	ld (hl),a			;0c94   ; el nuevo
	call ficha_plano		;0c95   ; la ficha y el plano
	call flecha_circuito		;0c98   ; la flecha
	ld a,010h		;0c9b   ; el sonido de mover
	call 09003h		;0c9d   ; -> son1 entrada_pide
	ret			;0ca0
ec_acepta:		; el sonido de aceptar, 60 cuadros y al paso siguiente
	ld a,011h		;0ca1   ; el sonido de aceptar
	call 09003h		;0ca3   ; -> son1 entrada_pide
	ld a,03ch		;0ca6   ; 60 cuadros
	ld (0c308h),a		;0ca8
	jr ec_sig		;0cab
ec_espera:		; la flecha parpadea durante la espera; al acabar, con el circuito 14 o 15 (JAPAN, AUSTRALIA) se quitan las flechas
	call flecha_fuera2		;0cad   ; las flechas fuera
	ld a,(0c003h)		;0cb0   ; el contador de cuadros...
	bit 2,a		;0cb3   ; ...en su bit 2...
	call nz,flecha_circuito		;0cb5   ; ...la pone
	ld hl,0c308h		;0cb8   ; la espera
	dec (hl)			;0cbb
	ret nz			;0cbc
	ld a,001h		;0cbd   ; acabo
	ld (0c310h),a		;0cbf
	ret			;0cc2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0cc3..0x0ce1  (30 bytes)
DATA_0CC3:
	defb 021h,002h,00ah,011h,000h,000h,001h,07ch,074h,03eh,004h,0cdh,0ceh,082h,0c9h,021h	; 0cc3  !......|t>.....!
	defb 000h,000h,011h,002h,00ah,001h,07ch,074h,03eh,001h,0cdh,0ceh,082h,0c9h	; 0cd3  ......|t>.....

; ======================================================================
; CODIGO 0x0ce1..0x0d45  (100 bytes)
; ======================================================================


caja_ficha:		; borra la caja de la ficha: 0x74 x 0x7C desde (0x0A, 0x02) a 0
	ld hl,00a02h		;0ce1   ; desde (0x0A, 0x02)...
	ld bc,0747ch		;0ce4   ; ...0x74 x 0x7C...
	ld a,000h		;0ce7   ; ...a 0...
	ld d,000h		;0ce9   ; ...en la pagina 0
	call 08292h		;0ceb   ; -> carg1 rellena
	ret			;0cee
ficha_plano:		; la ficha y el plano del circuito
	call ficha		;0cef   ; la ficha
	call plano		;0cf2   ; el plano
	ret			;0cf5
ficha:		; el nombre, LENGTH y COURSE RECORD del circuito 0xC039, de la tabla 0x1021
	ld hl,00d6fh		;0cf6   ; borra la anterior
	call 08495h		;0cf9   ; -> carg1 escribe
	ld hl,00d45h		;0cfc   ; LENGTH y COURSE RECORD
	call escribe_lista		;0cff
	ld a,(0c039h)		;0d02   ; el circuito
	ld hl,01021h		;0d05   ; su ficha
	call 0806bh		;0d08   ; -> carg1 palabra_tabla
	ld de,01040h		;0d0b   ; (16, 64)...
	ld bc,000ffh		;0d0e   ; ...el nombre
	call escribe_letras		;0d11
	inc hl			;0d14   ; detras...
	ld de,04850h		;0d15   ; ...(72, 80)...
	ld bc,000ffh		;0d18   ; ...los km
	call escribe_letras		;0d1b
	inc hl			;0d1e   ; detras...
	ld de,03868h		;0d1f   ; ...(56, 104)...
	ld bc,000ffh		;0d22   ; ...el record
	call escribe_letras		;0d25
	ret			;0d28
plano:		; copia el plano del circuito 0xC039 (tabla 0x1B58: de donde y la pagina) a (0x20, 0x08): 0x47 x 0x2D
	ld a,(0c039h)		;0d29   ; el circuito...
	ld b,a			;0d2c
	add a,a			;0d2d   ; ...por 3
	add a,b			;0d2e
	ld hl,01b58h		;0d2f   ; en la tabla
	call 08074h		;0d32   ; -> carg1 suma_hl
	ld e,(hl)			;0d35   ; de donde...
	inc hl			;0d36
	ld d,(hl)			;0d37
	inc hl			;0d38
	ld a,(hl)			;0d39   ; ...y la pagina
	ex de,hl			;0d3a
	ld de,02008h		;0d3b   ; a (0x20, 0x08)
	ld bc,0472dh		;0d3e   ; 0x47 x 0x2D
	call 082ceh		;0d41   ; -> carg1 copia
	ret			;0d44

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0d45..0x0d91  (76 bytes)
DATA_0D45:
	defb 010h,050h,000h,04ch,045h,04eh,047h,054h,048h,000h,000h,05dh,000h,000h,04bh,04dh	; 0d45  .P.LENGTH..]..KM
	defb 0feh,010h,060h,000h,043h,04fh,055h,052h,053h,045h,000h,052h,045h,043h,04fh,052h	; 0d55  ..`.COURSE.RECOR
	defb 044h,0feh,040h,068h,000h,05dh,000h,000h,05dh,0ffh,010h,040h,000h,000h,000h,000h	; 0d65  D.@h.]..]..@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,048h,050h,000h,05dh,000h,000h	; 0d75  ..........HP.]..
	defb 0feh,038h,068h,000h,05dh,000h,000h,05dh,000h,000h,000h,0ffh	; 0d85  .8h.]..]....

; ======================================================================
; CODIGO 0x0d91..0x0e10  (127 bytes)
; ======================================================================


flecha_circuito:		; el sprite 0 en el circuito 0xC039 (tabla 0x0F4C)
	ld a,(0c039h)		;0d91   ; el circuito
	ld hl,00f4ch		;0d94   ; su (y, x)
	call 0806bh		;0d97   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;0d9a   ; al sprite 0
	ret			;0d9d
flecha_fuera2:		; el sprite 0 fuera de la vista
	ld hl,0c780h		;0d9e   ; y 0xE0
	ld (hl),0e0h		;0da1
	ret			;0da3
fondo_circuito:		; la pagina 0 (256 x 212) con el byte 0x06
	ld hl,00000h		;0da4   ; desde (0, 0)...
	ld bc,000d4h		;0da7   ; ...256 x 212...
	ld a,006h		;0daa   ; ...0x06...
	ld d,000h		;0dac   ; ...pagina 0
	call 08292h		;0dae   ; -> carg1 rellena
	ret			;0db1
caja_circuito:		; 0xD8 x 0x40 desde (0x18, 0x88) con 0x01
	ld hl,01888h		;0db2   ; desde (0x18, 0x88)...
	ld bc,0d840h		;0db5   ; ...0xD8 x 0x40...
	ld a,001h		;0db8   ; ...0x01...
	ld d,000h		;0dba   ; ...pagina 0
	call 08292h		;0dbc   ; -> carg1 rellena
	ret			;0dbf
dibujo_circuito:		; el dibujo del circuito en tres trozos comprimidos, como en el Game Disk A pero en otro sitio de la VRAM (0x2808, 0x4830, 0x4858)
	call circuito_x3		;0dc0   ; circuito x 3
	call lee_trozo		;0dc3   ; sus sectores
	ld hl,02808h		;0dc6   ; a 0x2808...
	ld de,0d000h		;0dc9   ; ...desde 0xD000...
	ld a,01ch		;0dcc   ; ...0x1C bytes de ancho
	call 08d09h		;0dce   ; -> carg1 rle_caja
	call circuito_x3		;0dd1   ; circuito x 3...
	inc a			;0dd4   ; ...+ 1
	call lee_trozo		;0dd5
	ld hl,04830h		;0dd8   ; a 0x4830...
	ld de,0d000h		;0ddb
	ld a,020h		;0dde   ; ...0x20 de ancho
	call 08d09h		;0de0   ; -> carg1 rle_caja
	call circuito_x3		;0de3   ; circuito x 3...
	add a,002h		;0de6   ; ...+ 2
	call lee_trozo		;0de8
	ld hl,04858h		;0deb   ; a 0x4858...
	ld de,0d000h		;0dee
	ld a,020h		;0df1   ; ...0x20 de ancho
	call 08d09h		;0df3   ; -> carg1 rle_caja
	ret			;0df6
circuito_x3:		; A = circuito x 3
	ld a,(0c039h)		;0df7   ; el circuito
	ld b,a			;0dfa
	add a,a			;0dfb   ; por 3
	add a,b			;0dfc
	ret			;0dfd
lee_trozo:		; lee los 2 sectores del trozo A (0x70 + tabla 0x0E10[A]) en 0xD000
	ld hl,00e10h		;0dfe   ; en la tabla
	call 08074h		;0e01   ; -> carg1 suma_hl
	ld a,(hl)			;0e04   ; su numero...
	ld hl,00070h		;0e05   ; ...+ 0x70...
	call 08074h		;0e08   ; -> carg1 suma_hl
	ex de,hl			;0e0b   ; ...es el sector
	call 08996h		;0e0c   ; -> carg1 lee_d000_2 | 2 a 0xD000
	ret			;0e0f

; ----------------------------------------------------------------------
; DATOS trozos_circuito: 48 bytes, tres por circuito: el sector de cada trozo
;   del dibujo, menos 0x70 (los mismos del Game Disk A)
;   0x0e10..0x0e40  (48 bytes)
DATA_trozos_circuito:
	defb 000h,001h,003h,005h,006h,007h,009h,00ah,00bh,00dh,00eh,010h,011h,012h,013h,014h	; 0e10  ................
	defb 015h,016h,017h,018h,019h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,024h,025h,026h	; 0e20  .......... !"$%&
	defb 027h,029h,02ah,02ch,02dh,02eh,02fh,030h,031h,033h,035h,036h,038h,039h,03ah,03bh	; 0e30  ')*,-./0135689:.

; ======================================================================
; CODIGO 0x0e40..0x0e47  (7 bytes)
; ======================================================================


paleta_circuito:		; los colores de la pantalla del circuito (0x0E47)
	ld hl,00e47h		;0e40   ; la lista
	call 08198h		;0e43   ; -> carg1 paleta_lista
	ret			;0e46

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0e47..0x0e75  (46 bytes)
DATA_0E47:
	defb 001h,000h,000h,002h,055h,005h,003h,044h,004h,004h,033h,003h,005h,022h,002h,006h	; 0e47  ....U..D..3.."..
	defb 002h,001h,007h,060h,000h,008h,042h,003h,009h,064h,006h,00ah,003h,000h,00bh,047h	; 0e57  ...`..B..d.....G
	defb 007h,00ch,003h,005h,00dh,070h,007h,00eh,007h,000h,00fh,077h,007h,0ffh	; 0e67  .....p.....w..

; ======================================================================
; CODIGO 0x0e75..0x0eb5  (64 bytes)
; ======================================================================


ficha_carrera:		; la ficha del GRAND PRIX: la caja, sus rayas, LENGTH, RACE DISTANCE y RACE WEATHER con el nombre, los km y las vueltas del circuito; y el tiempo
	call caja_circuito		;0e75   ; la caja
	call rayas_caja		;0e78   ; sus rayas
	ld hl,00eb5h		;0e7b   ; los textos
	call escribe_lista		;0e7e
	ld a,(0c039h)		;0e81   ; el circuito
	ld hl,01021h		;0e84   ; su ficha
	call 0806bh		;0e87   ; -> carg1 palabra_tabla
	ld de,07018h		;0e8a   ; (112, 24)...
	ld bc,000ffh		;0e8d   ; ...el nombre
	call escribe_letras		;0e90
	inc hl			;0e93   ; detras...
	ld de,03890h		;0e94
	ld bc,000ffh		;0e97   ; ...los km
	call escribe_letras		;0e9a
	inc hl			;0e9d   ; detras...
	ld de,000d4h		;0e9e   ; ...fuera de la vista (y = 212)...
	ld bc,00000h		;0ea1   ; ...y con mascara 0: el record se salta
	call escribe_letras		;0ea4
	inc hl			;0ea7   ; detras...
	ld de,090a0h		;0ea8
	ld bc,000ffh		;0eab   ; ...las vueltas
	call escribe_letras		;0eae
	call tiempo		;0eb1   ; el tiempo
	ret			;0eb4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0eb5..0x0ef7  (66 bytes)
DATA_0EB5:
	defb 028h,090h,000h,04ch,045h,04eh,047h,054h,048h,070h,000h,000h,072h,000h,000h,04bh	; 0eb5  (..LENGTHp..r..K
	defb 071h,0feh,028h,0a0h,000h,052h,041h,043h,045h,000h,044h,049h,053h,054h,041h,04eh	; 0ec5  q.(..RACE.DISTAN
	defb 043h,045h,070h,000h,000h,04ch,041h,050h,053h,0feh,028h,0b0h,000h,052h,041h,043h	; 0ed5  CEp..LAPS.(..RAC
	defb 045h,000h,057h,045h,041h,054h,048h,045h,052h,0feh,0a6h,0b0h,06fh,0feh,0c6h,0b0h	; 0ee5  E.WEATHER...o...
	defb 06fh,0ffh	; 0ef5

; ======================================================================
; CODIGO 0x0ef7..0x0f24  (45 bytes)
; ======================================================================


rayas_caja:		; las 8 rayas de la tabla 0x0F24: el marco de la caja de la ficha
	ld ix,00f24h		;0ef7   ; la tabla
	ld b,008h		;0efb   ; 8 rayas
rayas:		; B rayas de la tabla IX (y, x, largo, color, direccion)
	push bc			;0efd
	push ix		;0efe
	ld l,(ix+000h)		;0f00   ; y...
	ld h,(ix+001h)		;0f03   ; ...x
	ld b,(ix+002h)		;0f06   ; el largo
	ld c,(ix+003h)		;0f09   ; el color
	ld a,(ix+004h)		;0f0c   ; 0 = horizontal
	call L_0F1D		;0f0f   ; la raya
	pop ix		;0f12
	ld bc,00005h		;0f14   ; 5 bytes...
	add ix,bc		;0f17   ; ...la siguiente
	pop bc			;0f19
	djnz rayas		;0f1a
	ret			;0f1c
L_0F1D:
	and a			;0f1d
	jp z,081d0h		;0f1e   ; -> carg1 raya_h
	jp 0820ah		;0f21   ; -> carg1 raya_v

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0f24..0x11b6  (658 bytes)
DATA_0F24:
	defb 088h,018h,040h,003h,001h,088h,019h,040h,003h,001h,088h,018h,0d8h,003h,000h,089h	; 0f24  ..@....@........
	defb 018h,0d8h,003h,000h,088h,0efh,040h,003h,001h,088h,0eeh,040h,003h,001h,0c6h,018h	; 0f34  ......@....@....
	defb 0d8h,003h,000h,0c7h,018h,0d8h,003h,000h,088h,018h,090h,018h,098h,018h,0a0h,018h	; 0f44  ................
	defb 0a8h,018h,0b0h,018h,0b8h,018h,0c0h,018h,088h,090h,090h,090h,098h,090h,0a0h,090h	; 0f54  ................
	defb 0a8h,090h,0b0h,090h,0b8h,090h,0c0h,090h,020h,088h,000h,042h,052h,041h,05ah,049h	; 0f64  ........ ..BRAZI
	defb 04ch,0feh,020h,090h,000h,053h,041h,04eh,000h,04dh,041h,052h,049h,04eh,04fh,0feh	; 0f74  L. ..SAN.MARINO.
	defb 020h,098h,000h,04dh,04fh,04eh,041h,043h,04fh,0feh,020h,0a0h,000h,04dh,045h,058h	; 0f84   ..MONACO. ..MEX
	defb 049h,043h,04fh,0feh,020h,0a8h,000h,043h,041h,04eh,041h,044h,041h,0feh,020h,0b0h	; 0f94  ICO. ..CANADA. .
	defb 000h,055h,05dh,053h,05dh,041h,05dh,0feh,020h,0b8h,000h,046h,052h,041h,04eh,043h	; 0fa4  .U]S]A]. ..FRANC
	defb 045h,0feh,020h,0c0h,000h,047h,052h,045h,041h,054h,000h,042h,052h,049h,054h,041h	; 0fb4  E. ..GREAT.BRITA
	defb 049h,04eh,0feh,098h,088h,000h,057h,045h,053h,054h,000h,047h,045h,052h,04dh,041h	; 0fc4  IN....WEST.GERMA
	defb 04eh,059h,0feh,098h,090h,000h,048h,055h,04eh,047h,041h,052h,059h,0feh,098h,098h	; 0fd4  NY....HUNGARY...
	defb 000h,042h,045h,04ch,047h,049h,055h,04dh,0feh,098h,0a0h,000h,049h,054h,041h,04ch	; 0fe4  .BELGIUM....ITAL
	defb 059h,0feh,098h,0a8h,000h,050h,04fh,052h,054h,055h,047h,041h,04ch,0feh,098h,0b0h	; 0ff4  Y....PORTUGAL...
	defb 000h,053h,050h,041h,049h,04eh,0feh,098h,0b8h,000h,04ah,041h,050h,041h,04eh,0feh	; 1004  .SPAIN....JAPAN.
	defb 098h,0c0h,000h,041h,055h,053h,054h,052h,041h,04ch,049h,041h,0ffh,041h,010h,057h	; 1014  ...AUSTRALIA.A.W
	defb 010h,071h,010h,087h,010h,09dh,010h,0b3h,010h,0c9h,010h,0dfh,010h,0fch,010h,018h	; 1024  .q..............
	defb 011h,02fh,011h,046h,011h,05bh,011h,073h,011h,088h,011h,09dh,011h,042h,052h,041h	; 1034  ./.F.[.s.....BRA
	defb 05ah,049h,04ch,0ffh,035h,000h,030h,033h,0ffh,031h,000h,030h,030h,000h,032h,035h	; 1044  ZIL.5.03.1.00.25
	defb 0ffh,037h,0ffh,053h,041h,04eh,000h,04dh,041h,052h,049h,04eh,04fh,0ffh,035h,000h	; 1054  .7.SAN.MARINO.5.
	defb 030h,034h,0ffh,031h,000h,031h,030h,000h,031h,038h,0ffh,036h,0ffh,04dh,04fh,04eh	; 1064  04.1.10.18.6.MON
	defb 041h,043h,04fh,0ffh,035h,000h,030h,033h,0ffh,031h,000h,030h,035h,000h,034h,030h	; 1074  ACO.5.03.1.05.40
	defb 0ffh,038h,0ffh,04dh,045h,058h,049h,043h,04fh,0ffh,034h,000h,034h,032h,0ffh,031h	; 1084  .8.MEXICO.4.42.1
	defb 000h,031h,031h,000h,030h,033h,0ffh,037h,0ffh,043h,041h,04eh,041h,044h,041h,0ffh	; 1094  .11.03.7.CANADA.
	defb 034h,000h,034h,031h,0ffh,031h,000h,032h,034h,000h,030h,030h,0ffh,038h,0ffh,055h	; 10a4  4.41.1.24.00.8.U
	defb 05dh,053h,05dh,041h,05dh,0ffh,034h,000h,030h,032h,0ffh,031h,000h,030h,035h,000h	; 10b4  ]S]A].4.02.1.05.
	defb 031h,030h,0ffh,039h,0ffh,046h,052h,041h,04eh,043h,045h,0ffh,033h,000h,038h,031h	; 10c4  10.9.FRANCE.3.81
	defb 0ffh,031h,000h,031h,030h,000h,033h,038h,0ffh,033h,0ffh,047h,052h,045h,041h,054h	; 10d4  .1.10.38.3.GREAT
	defb 000h,042h,052h,049h,054h,041h,049h,04eh,0ffh,034h,000h,037h,038h,0ffh,031h,000h	; 10e4  .BRITAIN.4.78.1.
	defb 032h,033h,000h,032h,030h,0ffh,034h,0ffh,057h,045h,053h,054h,000h,047h,045h,052h	; 10f4  23.20.4.WEST.GER
	defb 04dh,041h,04eh,059h,0ffh,036h,000h,038h,030h,0ffh,031h,000h,030h,039h,000h,031h	; 1104  MANY.6.80.1.09.1
	defb 030h,0ffh,037h,0ffh,048h,055h,04eh,047h,041h,052h,059h,0ffh,034h,000h,030h,031h	; 1114  0.7.HUNGARY.4.01
	defb 0ffh,031h,000h,030h,033h,000h,032h,038h,0ffh,035h,0ffh,042h,045h,04ch,047h,049h	; 1124  .1.03.28.5.BELGI
	defb 055h,04dh,0ffh,034h,000h,039h,034h,0ffh,031h,000h,031h,034h,000h,032h,033h,0ffh	; 1134  UM.4.94.1.14.23.
	defb 037h,0ffh,049h,054h,041h,04ch,059h,0ffh,035h,000h,038h,030h,0ffh,031h,000h,030h	; 1144  7.ITALY.5.80.1.0
	defb 035h,000h,036h,035h,0ffh,037h,0ffh,050h,04fh,052h,054h,055h,047h,041h,04ch,0ffh	; 1154  5.65.7.PORTUGAL.
	defb 034h,000h,033h,035h,0ffh,031h,000h,031h,031h,000h,034h,035h,0ffh,036h,0ffh,053h	; 1164  4.35.1.11.45.6.S
	defb 050h,041h,049h,04eh,0ffh,034h,000h,032h,032h,0ffh,031h,000h,030h,033h,000h,030h	; 1174  PAIN.4.22.1.03.0
	defb 038h,0ffh,037h,0ffh,04ah,041h,050h,041h,04eh,0ffh,035h,000h,038h,036h,0ffh,031h	; 1184  8.7.JAPAN.5.86.1
	defb 000h,032h,030h,000h,031h,032h,0ffh,037h,0ffh,041h,055h,053h,054h,052h,041h,04ch	; 1194  .20.12.7.AUSTRAL
	defb 049h,041h,0ffh,033h,000h,037h,038h,0ffh,031h,000h,031h,035h,000h,034h,030h,0ffh	; 11a4  IA.3.78.1.15.40.
	defb 037h,0ffh	; 11b4

; ======================================================================
; CODIGO 0x11b6..0x1221  (107 bytes)
; ======================================================================


tiempo:		; el tiempo a suertes (0xD000-0xD002) y sus tres dibujos en y = 172; aqui no se guarda para la carrera
	call echa_tiempo		;11b6   ; a suertes
	ld a,(0d000h)		;11b9   ; el primero...
	ld de,090ach		;11bc   ; ...en x 144
	call dibujo_tiempo		;11bf
	ld a,(0d001h)		;11c2   ; el segundo...
	ld de,0b0ach		;11c5   ; ...en x 176
	call dibujo_tiempo		;11c8
	ld a,(0d002h)		;11cb   ; el tercero...
	ld de,0d0ach		;11ce   ; ...en x 208
	call dibujo_tiempo		;11d1
	ret			;11d4
dibujo_tiempo:		; el dibujo A del tiempo: los caracteres 0x40 + A x 4 a 0x43 + A x 4 en un cuadrado de 2 x 2
	add a,a			;11d5   ; por 4...
	add a,a			;11d6
	add a,05fh		;11d7
	ld b,a			;11d9
	call car_sig		;11da   ; arriba a la izquierda
	ld a,d			;11dd   ; x + 8
	add a,008h		;11de
	ld d,a			;11e0
	call car_sig		;11e1   ; arriba a la derecha
	ld a,d			;11e4   ; x - 8
	sub 008h		;11e5
	ld d,a			;11e7
	ld a,e			;11e8   ; y + 8
	add a,008h		;11e9
	ld e,a			;11eb
	call car_sig		;11ec   ; abajo a la izquierda
	ld d,a			;11ef
	add a,008h		;11f0
	ld d,a			;11f2
	call car_sig		;11f3   ; abajo a la derecha
	ret			;11f6
car_sig:		; el caracter B en (D, E) de la pagina 0 y B + 1
	push bc			;11f7
	push de			;11f8
	ld a,b			;11f9   ; el caracter
	ld b,000h		;11fa   ; pagina 0
	call pinta_opaco		;11fc   ; pintado
	pop de			;11ff
	pop bc			;1200
	inc b			;1201   ; el siguiente
	ret			;1202
echa_tiempo:		; 0xD000-0xD002 = los tres bytes de 0x1241 + 3 x tabla 0x1221[contador de cuadros & 31]: una sola lista para todos los circuitos
	ld a,(0c003h)		;1203   ; el contador de cuadros...
	and 01fh		;1206   ; ...de 0 a 31
	ld hl,01221h		;1208   ; en la lista
	call 08074h		;120b   ; -> carg1 suma_hl
	ld a,(hl)			;120e   ; el tiempo que sale...
	ld b,a			;120f   ; ...por 3
	add a,a			;1210
	add a,b			;1211
	ld hl,01241h		;1212   ; en la tabla de los tres tramos
	call 08074h		;1215   ; -> carg1 suma_hl
	ld de,0d000h		;1218   ; a 0xD000
	ld bc,00003h		;121b
	ldir		;121e
	ret			;1220

; ----------------------------------------------------------------------
; DATOS lista_tiempo: 32 tiempos que pueden salir (de 0 a 9)
;   0x1221..0x1241  (32 bytes)
DATA_lista_tiempo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h	; 1221  ................
	defb 002h,002h,002h,002h,001h,001h,001h,001h,003h,003h,003h,004h,005h,005h,008h,008h	; 1231  ................

; ----------------------------------------------------------------------
; DATOS tramos_tiempo: 10 tiempos de tres bytes: el dibujo de cada tramo
;   0x1241..0x125f  (30 bytes)
DATA_tramos_tiempo:
	defb 000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,000h,000h,000h,001h,002h,000h	; 1241  ................
	defb 003h,002h,001h,002h,002h,001h,002h,003h,003h,001h,002h,003h,002h,000h	; 1251  ..............

; ----------------------------------------------------------------------
; DATOS borra_23: 10 bytes de codigo al que no salta nada del trazado: las
;   paginas 3 y 2 a 0 (con 0x1298)
;   0x125f..0x1269  (10 bytes)
DATA_borra_23:
	defb 016h,003h,0cdh,098h,012h,016h,002h,0cdh,098h,012h	; 125f  ..........

; ======================================================================
; CODIGO 0x1269..0x1298  (47 bytes)
; ======================================================================


borra_paginas:		; las paginas 1 y 0 a 0 y el resto de prepara_pantalla
	ld d,001h		;1269   ; la pagina 1
	call borra_pagina		;126b
	ld d,000h		;126e   ; la pagina 0
	call borra_pagina		;1270
prepara_pantalla:		; sprites fuera, la paleta de los menus, sin desplazamiento (0xC022, 0xC023 y R#23 a 0) y 0xFAF6 = 0
	call sprites_fuera		;1273   ; sprites fuera
	call paleta_menus		;1276   ; la paleta
	xor a			;1279
	ld hl,0c022h		;127a   ; el desplazamiento...
	ld (hl),a			;127d
	inc hl			;127e   ; ...a 0
	ld (hl),a			;127f
	ld b,000h		;1280   ; R#23...
	ld c,017h		;1282   ; ...= 0
	call 08c6bh		;1284   ; -> carg1 escribe_reg
	xor a			;1287   ; 0xFAF6 = 0
	ld (0faf6h),a		;1288
	ret			;128b
borra_pagina:		; la pagina D: 256 x 212 a 0
	ld hl,00000h		;128c   ; desde (0, 0)...
	ld bc,000d4h		;128f   ; ...256 x 212...
	ld a,000h		;1292   ; ...a 0
	call 08292h		;1294   ; -> carg1 rellena
	ret			;1297

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1298..0x12a4  (12 bytes)
DATA_1298:
	defb 021h,000h,000h,001h,000h,000h,03eh,000h,0cdh,092h,082h,0c9h	; 1298  !.....>.....

; ======================================================================
; CODIGO 0x12a4..0x12cb  (39 bytes)
; ======================================================================


sprites_fuera:		; los 32 sprites de la copia (0xC780) con y = 0xE0, fuera de la vista
	ld hl,0c780h		;12a4   ; la copia
	ld b,020h		;12a7   ; 32 sprites
	ld a,0e0h		;12a9   ; y = 0xE0
L_12AB:
	ld (hl),a			;12ab
	inc hl			;12ac   ; cuatro bytes...
	inc hl			;12ad
	inc hl			;12ae
	inc hl			;12af
	djnz L_12AB		;12b0   ; ...cada uno
	ret			;12b2
caja_texto:		; sprites fuera y la caja de los menus: 0xF0 x 0x48 desde (0x0C, 0x84) con 0x22
	call sprites_fuera		;12b3   ; sprites fuera
	ld hl,00c84h		;12b6   ; desde (0x0C, 0x84)...
	ld bc,0f048h		;12b9   ; ...0xF0 x 0x48...
	ld a,022h		;12bc   ; ...0x22...
	ld d,000h		;12be   ; ...pagina 0
	call 08292h		;12c0   ; -> carg1 rellena
	ret			;12c3
paleta_menus:		; los colores de los menus (lista 0x12CB)
	ld hl,012cbh		;12c4   ; la lista
	call 08198h		;12c7   ; -> carg1 paleta_lista
	ret			;12ca

; ----------------------------------------------------------------------
; DATOS sin identificar  0x12cb..0x12fc  (49 bytes)
DATA_12CB:
	defb 000h,003h,001h,001h,000h,000h,002h,023h,002h,003h,045h,004h,004h,056h,005h,005h	; 12cb  .......#..E..V..
	defb 067h,006h,006h,030h,000h,007h,050h,000h,008h,070h,000h,009h,074h,004h,00ah,060h	; 12db  g..0..P..p..t..`
	defb 003h,00bh,070h,004h,00ch,074h,006h,00dh,004h,003h,00eh,007h,006h,00fh,077h,007h	; 12eb  ..p..t........w.
	defb 0ffh	; 12fb

; ======================================================================
; CODIGO 0x12fc..0x1303  (7 bytes)
; ======================================================================


color_fondo:		; el color 0 a azul oscuro (lista 0x1303: rojo-azul 0x03, verde 1)
	ld hl,01303h		;12fc   ; la lista
	call 08198h		;12ff   ; -> carg1 paleta_lista
	ret			;1302

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1303..0x1332  (47 bytes)
DATA_1303:
	defb 000h,003h,001h,0ffh,0ddh,046h,000h,0ddh,023h,0ddh,0e5h,0c5h,0ddh,06eh,000h,0ddh	; 1303  .....F..#....n..
	defb 066h,001h,0ddh,05eh,002h,0ddh,056h,003h,0ddh,04eh,004h,0ddh,046h,005h,0ddh,07eh	; 1313  f..^..V..N..F..~
	defb 006h,0cdh,0ceh,082h,0c1h,0ddh,0e1h,011h,007h,000h,0ddh,019h,010h,0dbh,0c9h	; 1323  ...............

; ======================================================================
; CODIGO 0x1332..0x1336  (4 bytes)
; ======================================================================


escribe_lista:		; escribe la lista de textos HL: (x, y, pagina, letras...), 0xFE = otro, 0xFF = fin; transparente, con la mascara C = 0xFF
	ld c,0ffh		;1332   ; mascara 0xFF
	jr $+7		;1334   ; a la primera

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1336..0x133a  (4 bytes)
DATA_1336:
	defb 00eh,000h,018h,001h	; 1336

; ======================================================================
; CODIGO 0x133a..0x13bc  (130 bytes)
; ======================================================================


el_sig:		; 0xFE: el siguiente
	inc hl			;133a
escribe_uno:		; (x, y, pagina) y sus letras
	ld d,(hl)			;133b   ; x
	inc hl			;133c
	ld e,(hl)			;133d   ; y
	inc hl			;133e
	ld b,(hl)			;133f   ; la pagina
	inc hl			;1340
escribe_letras:		; letras hasta 0xFF (fin) o 0xFE (otro); las que van desde '0' son el caracter - 0x20 de la fuente
	ld a,(hl)			;1341   ; la letra
	inc a			;1342   ; 0xFF: fin
	ret z			;1343
	inc a			;1344   ; 0xFE: otro
	jr z,el_sig		;1345
	ld a,(hl)			;1347   ; la letra
	inc hl			;1348
	cp 030h		;1349   ; desde '0'...
	jr c,L_134F		;134b
	sub 020h		;134d   ; ...- 0x20
L_134F:
	and c			;134f   ; la mascara
	call pinta_letra		;1350   ; pintada
	ld a,d			;1353   ; x...
	add a,008h		;1354   ; ...+ 8
	ld d,a			;1356
	jr escribe_letras		;1357
pinta_opaco:		; el caracter A de la fuente en (D, E) de la pagina B, tapando lo de debajo
	push bc			;1359
	push hl			;135a
	push de			;135b
	push bc			;135c
	call 084ffh		;135d   ; -> carg1 en_fuente
	ld bc,00808h		;1360   ; 8 x 8
	pop af			;1363   ; la pagina...
	add a,a			;1364   ; ...x 4...
	add a,a			;1365
	or 001h		;1366   ; ...y desde la 1
	call 082ceh		;1368   ; -> carg1 copia
	pop de			;136b
	pop hl			;136c
	pop bc			;136d
	ret			;136e
pinta_letra:		; el caracter A de la fuente en (D, E) de la pagina B, transparente (LMMM con TIMP)
	push bc			;136f
	push hl			;1370
	push de			;1371
	push bc			;1372
	call 084ffh		;1373   ; -> carg1 en_fuente
	ld bc,00808h		;1376   ; 8 x 8
	pop af			;1379   ; la pagina...
	rlca			;137a   ; ...x 16...
	rlca			;137b
	rlca			;137c
	rlca			;137d
	or 048h		;137e   ; ...desde la 1 y TIMP
	call 083a5h		;1380   ; -> carg1 copia_logica
	pop de			;1383
	pop hl			;1384
	pop bc			;1385
	ret			;1386
sprites_vram:		; la copia de los sprites (0xC780, 128 bytes) a la tabla de atributos (VRAM 0x7600)
	ld de,07600h		;1387   ; a 0x7600...
	ld hl,0c780h		;138a   ; ...desde 0xC780...
	ld bc,00080h		;138d   ; ...32 sprites
	call 08bdeh		;1390   ; -> carg1 ldirvm
	ret			;1393
fuente:		; la fuente del disco en color 15, tres caracteres de 1 bit (0x13BC: dos en color 15 y uno en 2) en (0xE0, 0xDC), y 19 de color (0x13FF) desde VRAM 0xF200
	call 08d56h		;1394   ; -> carg1 fuente_15 | la fuente del disco
	ld a,001h		;1397   ; 0xFAF6 = 1
	ld (0faf6h),a		;1399
	ld hl,013bch		;139c   ; desde 0x13BC...
	ld de,0e0dch		;139f   ; ...en (0xE0, 0xDC)...
	ld c,00fh		;13a2   ; ...color 15...
	ld b,002h		;13a4   ; ...dos
	call 083f1h		;13a6   ; -> carg1 pinta_letras
	ld c,002h		;13a9   ; color 2...
	ld b,001h		;13ab   ; ...uno
	call 083f1h		;13ad   ; -> carg1 pinta_letras
	ld hl,013ffh		;13b0   ; desde 0x13FF...
	ld de,0f200h		;13b3   ; ...a 0xF200...
	ld b,013h		;13b6   ; ...19 de 8 x 8
	call 08456h		;13b8   ; -> carg1 copia_bloques
	ret			;13bb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x13bc..0x13d4  (24 bytes)
DATA_13BC:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,000h	; 13bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 13cc  ........

; ======================================================================
; CODIGO 0x13d4..0x13ff  (43 bytes)
; ======================================================================


mando_rep:		; 0xC304 = lo recien pulsado del mando; si una direccion se mantiene 16 cuadros, se repite (0xC008 & 0x0F)
	ld hl,0c305h		;13d4   ; la cuenta
	ld a,(0c007h)		;13d7   ; lo recien pulsado...
	ld (0c304h),a		;13da   ; ...es lo que vale
	and 00fh		;13dd   ; una direccion nueva?
	jr z,L_13E4		;13df
	xor a			;13e1   ; la cuenta a 0
	ld (hl),a			;13e2
	ret			;13e3
L_13E4:
	inc (hl)			;13e4   ; un cuadro mas
	ld a,(hl)			;13e5
	and 00fh		;13e6   ; cada 16...
	ret nz			;13e8
	ld a,(0c304h)		;13e9   ; ...se suman...
	ld b,a			;13ec
	ld a,(0c008h)		;13ed   ; ...las direcciones mantenidas
	and 00fh		;13f0
	or b			;13f2
	ld (0c304h),a		;13f3   ; 0xC304
	ret			;13f6
mando_cero:		; la cuenta y 0xC304 a 0
	xor a			;13f7
	ld (0c305h),a		;13f8
	ld (0c304h),a		;13fb
	ret			;13fe

; ----------------------------------------------------------------------
; DATOS sin identificar  0x13ff..0x167f  (640 bytes)
DATA_13FF:
	defb 011h,011h,011h,017h,011h,011h,011h,017h,011h,071h,011h,011h,011h,017h,011h,017h	; 13ff  .........q......
	defb 011h,011h,017h,077h,011h,011h,077h,077h,011h,011h,077h,077h,077h,017h,077h,077h	; 140f  ...w..ww..www.ww
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,071h,011h,011h,017h,011h,011h	; 141f  ..........q.....
	defb 077h,011h,011h,011h,077h,071h,011h,011h,077h,071h,011h,011h,077h,077h,017h,071h	; 142f  w...wq..wq..ww.q
	defb 011h,011h,077h,077h,011h,011h,077h,077h,011h,011h,017h,077h,011h,017h,011h,017h	; 143f  ..ww..ww...w....
	defb 011h,071h,011h,011h,011h,011h,011h,017h,011h,011h,011h,017h,011h,011h,011h,011h	; 144f  .q..............
	defb 077h,071h,011h,011h,077h,071h,011h,011h,077h,011h,011h,011h,011h,017h,011h,011h	; 145f  wq..wq..w.......
	defb 011h,011h,071h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 146f  ..q.............
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 147f  ................
	defb 011h,011h,011h,011h,011h,011h,044h,044h,011h,044h,044h,044h,014h,044h,044h,044h	; 148f  ......DD.DDD.DDD
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 149f  ................
	defb 011h,011h,011h,011h,044h,011h,011h,011h,045h,044h,011h,011h,044h,044h,044h,011h	; 14af  ....D...ED..DDD.
	defb 054h,044h,044h,044h,055h,054h,044h,044h,015h,055h,055h,055h,011h,015h,055h,055h	; 14bf  TDDDUTDD.UUU..UU
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 14cf  ................
	defb 044h,044h,044h,044h,044h,044h,044h,055h,055h,055h,055h,051h,055h,051h,011h,011h	; 14df  DDDDDDDUUUUQUQ..
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 14ef  ................
	defb 011h,0b1h,01bh,011h,01bh,011h,0b1h,011h,0b1h,01bh,011h,011h,011h,011h,01eh,0eeh	; 14ff  ................
	defb 011h,01eh,0e2h,022h,011h,0eeh,02eh,0eeh,011h,0eeh,0eeh,0eeh,01eh,0eeh,0eeh,0eeh	; 150f  ..."............
	defb 011h,011h,0b1h,01bh,021h,01bh,011h,0b1h,021h,0b1h,01bh,011h,0eeh,0eeh,011h,011h	; 151f  ....!...!.......
	defb 0eeh,0eeh,0eeh,011h,0eeh,0eeh,0eeh,0e1h,0eeh,0eeh,0eeh,0e1h,0eeh,0eeh,0eeh,0eeh	; 152f  ................
	defb 01eh,0e1h,01eh,0e1h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 153f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,01eh,011h,011h,011h,011h,0eeh	; 154f  ................
	defb 021h,0eeh,011h,0eeh,021h,011h,011h,011h,021h,011h,011h,011h,021h,011h,011h,011h	; 155f  !...!...!...!...
	defb 021h,011h,011h,011h,0e1h,011h,011h,011h,0e1h,011h,011h,011h,011h,011h,011h,011h	; 156f  !...............
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,017h,011h,011h	; 157f  ................
	defb 011h,011h,071h,011h,011h,011h,011h,011h,011h,011h,011h,077h,011h,011h,044h,044h	; 158f  ..q........w..DD
	defb 011h,011h,011h,011h,011h,011h,011h,011h,071h,011h,011h,011h,071h,011h,017h,011h	; 159f  ........q...q...
	defb 011h,011h,071h,011h,071h,011h,011h,011h,077h,071h,011h,011h,044h,077h,011h,011h	; 15af  ..q.q...wq..Dw..
	defb 011h,044h,044h,044h,014h,044h,044h,044h,054h,044h,044h,044h,055h,054h,044h,044h	; 15bf  .DDD.DDDTDDDUTDD
	defb 015h,055h,055h,055h,011h,015h,055h,055h,011h,011h,011h,011h,011h,011h,011h,011h	; 15cf  .UUU..UU........
	defb 045h,044h,011h,011h,044h,044h,044h,077h,044h,044h,044h,044h,044h,044h,044h,055h	; 15df  ED..DDDwDDDDDDDU
	defb 055h,055h,055h,051h,055h,051h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 15ef  UUUQUQ..........
	defb 0d1h,011h,011h,011h,0ddh,011h,011h,011h,0ddh,0d1h,011h,011h,0ddh,0ddh,011h,011h	; 15ff  ................
	defb 0ddh,0d1h,011h,011h,0ddh,011h,011h,011h,0d1h,011h,011h,011h,011h,011h,011h,011h	; 160f  ................
	defb 011h,011h,011h,011h,011h,01fh,0f1h,011h,011h,01fh,0f1h,011h,011h,011h,011h,011h	; 161f  ................
	defb 011h,011h,011h,011h,011h,01fh,0f1h,011h,011h,01fh,0f1h,011h,011h,011h,011h,011h	; 162f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0ffh,0ffh,0f1h	; 163f  ................
	defb 0ffh,01fh,0f1h,0f1h,0ffh,01fh,0f1h,0f1h,0ffh,01fh,0f1h,0f1h,011h,011h,011h,011h	; 164f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 165f  ................
	defb 011h,011h,011h,011h,011h,01fh,0f1h,011h,011h,01fh,0f1h,011h,011h,011h,011h,011h	; 166f  ................

; ======================================================================
; CODIGO 0x167f..0x1729  (170 bytes)
; ======================================================================


sprites_menu:		; los dibujos y los colores de los sprites de los menus: la flecha (0), el cuadro de las letras (1), los sprites 2, 3, 4 y 31
	xor a			;167f   ; 0xFAF6 = 0
	ld (0faf6h),a		;1680
	call sprite1		;1683   ; el sprite 1
sprites_resto:		; los demas
	call dibujo_flecha		;1686   ; el dibujo 0: la flecha
	call sprite0		;1689   ; el sprite 0, color 15
	call sprite2		;168c   ; el sprite 2, color 12
	call sprite3		;168f   ; el sprite 3, color 12
	call sprite4		;1692   ; el sprite 4, color 10
	call dibujo_abajo		;1695   ; el dibujo 60: un triangulo hacia abajo
	call sprite31		;1698   ; el sprite 31, color 10
	ret			;169b
dibujo_flecha:		; el dibujo 0 de los sprites (0x1ADB, 32 bytes: un triangulo hacia la derecha) a VRAM 0x7800
	ld hl,01adbh		;169c   ; desde 0x1ADB...
	ld de,07800h		;169f   ; ...a 0x7800...
	ld bc,00020h		;16a2   ; ...un dibujo de 16 x 16
	call 08bdeh		;16a5   ; -> carg1 ldirvm
	ret			;16a8
dibujo_abajo:		; el dibujo 60 (0x1AFB: un triangulo hacia abajo) a VRAM 0x7F80
	ld hl,01afbh		;16a9   ; desde 0x1AFB...
	ld de,07f80h		;16ac   ; ...a 0x7F80...
	ld bc,00020h		;16af   ; ...un dibujo
	call 08bdeh		;16b2   ; -> carg1 ldirvm
	ret			;16b5
sprite0:		; el sprite 0 (0x1729: fuera de la vista, dibujo 0) a la copia y sus 16 lineas en color 15
	ld hl,01729h		;16b6   ; desde 0x1729...
	ld de,0c780h		;16b9   ; ...al sprite 0...
	ld bc,00004h		;16bc   ; ...4 bytes
	ldir		;16bf
	ld hl,07400h		;16c1   ; sus colores...
	ld bc,00010h		;16c4   ; ...16 lineas...
	ld a,00fh		;16c7   ; ...color 15
	call 08bf1h		;16c9   ; -> carg1 rellena_vram
	ret			;16cc
sprite2:		; el sprite 2 (0x172D) con color 12
	ld hl,0172dh		;16cd   ; desde 0x172D...
	ld de,0c788h		;16d0   ; ...al sprite 2
	ld bc,00004h		;16d3
	ldir		;16d6
	ld hl,07420h		;16d8   ; sus colores...
	ld bc,00010h		;16db
	ld a,00ch		;16de   ; ...color 12
	call 08bf1h		;16e0   ; -> carg1 rellena_vram
	ret			;16e3
sprite3:		; el sprite 3 (0x172D) con color 12
	ld hl,0172dh		;16e4   ; desde 0x172D...
	ld de,0c78ch		;16e7   ; ...al sprite 3
	ld bc,00004h		;16ea
	ldir		;16ed
	ld hl,07430h		;16ef   ; sus colores...
	ld bc,00010h		;16f2
	ld a,00ch		;16f5   ; ...color 12
	call 08bf1h		;16f7   ; -> carg1 rellena_vram
	ret			;16fa
sprite4:		; el sprite 4 (0x172D) con color 10
	ld hl,0172dh		;16fb   ; desde 0x172D...
	ld de,0c790h		;16fe   ; ...al sprite 4
	ld bc,00004h		;1701
	ldir		;1704
	ld hl,07440h		;1706   ; sus colores...
	ld bc,00010h		;1709
	ld a,00ah		;170c   ; ...color 10
	call 08bf1h		;170e   ; -> carg1 rellena_vram
	ret			;1711
sprite31:		; el sprite 31 (0x1731: dibujo 0xF0, el 60) con color 10
	ld hl,01731h		;1712   ; desde 0x1731...
	ld de,0c7fch		;1715   ; ...al sprite 31
	ld bc,00004h		;1718
	ldir		;171b
	ld hl,075f0h		;171d   ; sus colores...
	ld bc,00010h		;1720
	ld a,00ah		;1723   ; ...color 10
	call 08bf1h		;1725   ; -> carg1 rellena_vram
	ret			;1728

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1729..0x1735  (12 bytes)
DATA_1729:
	defb 0e0h,000h,000h,000h,0e0h,000h,000h,000h,0e0h,000h,0f0h,000h	; 1729  ............

; ======================================================================
; CODIGO 0x1735..0x1758  (35 bytes)
; ======================================================================


sprite1:		; el dibujo 1 (0x175C) a VRAM 0x7820, sus colores en 3 y el sprite 1 (0x1758: fuera de la vista, dibujo 4)
	ld hl,0175ch		;1735   ; desde 0x175C...
	ld de,07820h		;1738   ; ...a 0x7820
	ld bc,00020h		;173b
	call 08bdeh		;173e   ; -> carg1 ldirvm
	ld hl,07410h		;1741   ; sus colores...
	ld bc,00010h		;1744
	ld a,003h		;1747   ; ...color 3
	call 08bf1h		;1749   ; -> carg1 rellena_vram
	ld hl,01758h		;174c   ; desde 0x1758...
	ld de,0c784h		;174f   ; ...al sprite 1
	ld bc,00004h		;1752
	ldir		;1755
	ret			;1757

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1758..0x177c  (36 bytes)
DATA_1758:
	defb 0e0h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h	; 1758  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1768  ................
	defb 000h,000h,000h,000h	; 1778

; ======================================================================
; CODIGO 0x177c..0x179f  (35 bytes)
; ======================================================================


sprites_neumatico:		; los dibujos 8 y 9 de los sprites (0x183B) a VRAM 0x7900, los sprites 23 a 27 en color 0x4A y su posicion (0x179F): la barra de la dureza
	ld hl,0183bh		;177c   ; desde 0x183B...
	ld de,07900h		;177f   ; ...a 0x7900...
	ld bc,00040h		;1782   ; ...dos dibujos
	call 08bdeh		;1785   ; -> carg1 ldirvm
	ld hl,07570h		;1788   ; los colores de los sprites 23 a 27...
	ld bc,00050h		;178b   ; ...5 x 16 lineas...
	ld a,04ah		;178e   ; ...0x4A
	call 08bf1h		;1790   ; -> carg1 rellena_vram
	ld hl,0179fh		;1793   ; desde 0x179F...
	ld de,0c7dch		;1796   ; ...al sprite 23...
	ld bc,00014h		;1799   ; ...cinco
	ldir		;179c
	ret			;179e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x179f..0x17b3  (20 bytes)
DATA_179F:
	defb 0e0h,094h,000h,000h,0e0h,0a0h,000h,000h,0e0h,0ach,000h,000h,0e0h,0b8h,000h,000h	; 179f  ................
	defb 0e0h,0c4h,000h,000h	; 17af

; ======================================================================
; CODIGO 0x17b3..0x17e1  (46 bytes)
; ======================================================================


sprites_aleron:		; los dibujos 8 a 19 (0x195B) a VRAM 0x7900, los colores de los sprites 23-24 (0x40) y 25-30 (0x4A) y los ocho sprites desde el 23 (0x17E1)
	ld hl,0195bh		;17b3   ; desde 0x195B...
	ld de,07900h		;17b6   ; ...a 0x7900...
	ld bc,00180h		;17b9   ; ...12 dibujos
	call 08bdeh		;17bc   ; -> carg1 ldirvm
	ld hl,07570h		;17bf   ; los sprites 23 y 24...
	ld bc,00020h		;17c2
	ld a,040h		;17c5   ; ...0x40
	call 08bf1h		;17c7   ; -> carg1 rellena_vram
	ld hl,07590h		;17ca   ; los 25 a 30...
	ld bc,00060h		;17cd
	ld a,04ah		;17d0   ; ...0x4A
	call 08bf1h		;17d2   ; -> carg1 rellena_vram
	ld hl,017e1h		;17d5   ; desde 0x17E1...
	ld de,0c7dch		;17d8   ; ...al sprite 23...
	ld bc,00020h		;17db   ; ...ocho
	ldir		;17de
	ret			;17e0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x17e1..0x1801  (32 bytes)
DATA_17E1:
	defb 036h,0a3h,020h,000h,046h,0a3h,024h,000h,02dh,0d8h,0fch,000h,02dh,0ceh,0fch,000h	; 17e1  6. .F.$.-...-...
	defb 017h,090h,0fch,000h,017h,0a0h,0fch,000h,017h,0b0h,0fch,000h,017h,0c0h,0fch,000h	; 17f1  ................

; ======================================================================
; CODIGO 0x1801..0x183b  (58 bytes)
; ======================================================================


sprites_piezas:		; los dibujos 2 a 7 (0x187B) a VRAM 0x7840, los sprites 5 a 22 en color 10 y el dibujo 62 (0x193B)
	ld hl,0187bh		;1801   ; desde 0x187B...
	ld de,07840h		;1804   ; ...a 0x7840...
	ld bc,000c0h		;1807   ; ...seis dibujos
	call 08bdeh		;180a   ; -> carg1 ldirvm
	ld hl,07450h		;180d   ; los colores de los sprites 5 a 22...
	ld bc,00120h		;1810   ; ...18 x 16 lineas...
	ld a,00ah		;1813   ; ...color 10
	call 08bf1h		;1815   ; -> carg1 rellena_vram
	ld hl,0193bh		;1818   ; desde 0x193B...
	ld de,07fc0h		;181b   ; ...el dibujo 62
	ld bc,00020h		;181e
	call 08bdeh		;1821   ; -> carg1 ldirvm
	ret			;1824
dibujo63_cero:		; el dibujo 63 de los sprites a 0
	ld hl,07fe0h		;1825   ; VRAM 0x7FE0...
	ld bc,00020h		;1828   ; ...32 bytes...
	ld a,000h		;182b   ; ...a 0
	call 08bf1h		;182d   ; -> carg1 rellena_vram
	ret			;1830
sprites_ajustes:		; los sprites de los menus, el dibujo 63 vacio y los de las piezas del coche
	call sprites_menu		;1831   ; los de los menus
	call dibujo63_cero		;1834   ; el 63 vacio
	call sprites_piezas		;1837   ; los de las piezas
	ret			;183a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x183b..0x1b1b  (736 bytes)
DATA_183B:
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,000h,000h,000h,000h	; 183b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 184b  ................
	defb 0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,000h,000h,000h,000h	; 185b  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h,000h,000h	; 186b  ................
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 187b  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 188b  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 189b  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18ab  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18bb  ................
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 18cb  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 18db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18eb  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh	; 18fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 190b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 191b  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0ffh	; 192b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 193b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 194b  ................
	defb 0ffh,03fh,000h,0ffh,03fh,000h,0ffh,03fh,000h,0ffh,03fh,000h,0ffh,03fh,000h,0ffh	; 195b  .?..?..?..?..?..
	defb 0fch,0f0h,000h,0fch,0f0h,000h,0fch,0f0h,000h,0fch,0f0h,000h,0fch,0f0h,000h,0fch	; 196b  ................
	defb 03fh,000h,0ffh,03fh,000h,0ffh,03fh,00fh,003h,000h,000h,000h,000h,000h,000h,000h	; 197b  ?..?..?.........
	defb 0f0h,000h,0fch,0f0h,000h,0fch,0f0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 198b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 199b  ................
	defb 010h,018h,01ch,01eh,01eh,01ch,018h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 19ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19bb  ................
	defb 090h,0d8h,0dch,0deh,0deh,0dch,0d8h,090h,000h,000h,000h,000h,000h,000h,000h,000h	; 19cb  ................
	defb 004h,006h,006h,006h,006h,006h,006h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; 19db  ................
	defb 090h,0d8h,0dch,0deh,0deh,0dch,0d8h,090h,000h,000h,000h,000h,000h,000h,000h,000h	; 19eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19fb  ................
	defb 008h,00ch,00ch,00ch,00ch,00ch,00ch,008h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a1b  ................
	defb 048h,06ch,06ch,06ch,06ch,06ch,06ch,048h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a2b  HllllllH........
	defb 002h,003h,003h,003h,003h,003h,003h,002h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a3b  ................
	defb 048h,06ch,06ch,06ch,06ch,06ch,06ch,048h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a4b  HllllllH........
	defb 012h,01bh,01bh,01bh,01bh,01bh,01bh,012h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a5b  ................
	defb 048h,06ch,06ch,06ch,06ch,06ch,06ch,048h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a6b  HllllllH........
	defb 092h,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,092h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a7b  ................
	defb 048h,06ch,06ch,06ch,06ch,06ch,06ch,048h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a8b  HllllllH........
	defb 07eh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a9b  ~~..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aab  ................
	defb 07eh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1abb  ~~..............
	defb 07eh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1acb  ~~..............
	defb 080h,0c0h,0e0h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1adb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aeb  ................
	defb 0feh,07ch,038h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1afb  .|8.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b0b  ................

; ======================================================================
; CODIGO 0x1b1b..0x1b58  (61 bytes)
; ======================================================================


planos:		; los planos de los 16 circuitos, como en el Game Disk A (sin el LOADING)
	xor a			;1b1b   ; el circuito 0
	ld b,010h		;1b1c   ; 16
	ld hl,01b58h		;1b1e   ; donde va cada uno
planos_uno:		; uno: 2 sectores (0x450 + 2 x circuito) a 0xD000, descomprimido en VRAM 0x8000 y copiado a su sitio
	push af			;1b21
	push bc			;1b22
	push hl			;1b23
	push hl			;1b24
	add a,a			;1b25   ; circuito x 2...
	ld hl,00450h		;1b26   ; ...+ 0x450...
	call 08074h		;1b29   ; -> carg1 suma_hl
	ex de,hl			;1b2c   ; ...es el sector
	call 08996h		;1b2d   ; -> carg1 lee_d000_2 | 2 a 0xD000
	ld hl,08000h		;1b30   ; a VRAM 0x8000...
	ld de,0d000h		;1b33   ; ...desde 0xD000...
	ld a,040h		;1b36   ; ...64 bytes de ancho
	call rle_colores		;1b38
	pop hl			;1b3b
	ld e,(hl)			;1b3c   ; E: y
	inc hl			;1b3d
	ld d,(hl)			;1b3e   ; D: x
	inc hl			;1b3f
	ld a,(hl)			;1b40   ; la pagina...
	add a,a			;1b41   ; ...x 4...
	add a,a			;1b42
	or 001h		;1b43   ; ...y desde la 1
	ld hl,00000h		;1b45   ; desde (0, 0)...
	ld bc,04830h		;1b48   ; ...0x48 x 0x30
	call 082ceh		;1b4b   ; -> carg1 copia
	pop hl			;1b4e
	pop bc			;1b4f
	pop af			;1b50
	inc hl			;1b51   ; el sitio siguiente
	inc hl			;1b52
	inc hl			;1b53
	inc a			;1b54   ; el circuito siguiente
	djnz planos_uno		;1b55
	ret			;1b57

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1b58..0x1b88  (48 bytes)
DATA_1B58:
	defb 000h,000h,002h,000h,048h,002h,000h,090h,002h,030h,000h,002h,030h,048h,002h,030h	; 1b58  ....H....0..0H.0
	defb 090h,002h,060h,000h,002h,060h,048h,002h,060h,090h,002h,090h,000h,002h,090h,048h	; 1b68  ..`..`H.`......H
	defb 002h,090h,090h,002h,0c0h,000h,002h,0c0h,048h,002h,0c0h,090h,002h,000h,000h,003h	; 1b78  ........H.......

; ======================================================================
; CODIGO 0x1b88..0x1c14  (140 bytes)
; ======================================================================


rle_caja_dir:		; lee la direccion de VRAM de DE y sigue en rle_caja
	ex de,hl			;1b88   ; los dos bytes...
	ld e,(hl)			;1b89
	inc hl			;1b8a
	ld d,(hl)			;1b8b
	inc hl			;1b8c
	ex de,hl			;1b8d   ; ...en HL
rle_colores:		; descomprime DE en la VRAM HL como rle_caja (A = bytes de ancho), cambiando los colores de cada punto (0x1BFC)
	ex af,af'			;1b8e   ; el ancho...
	call 08c27h		;1b8f   ; -> carg1 dir_vram
	exx			;1b92
	ld a,(0c02fh)		;1b93   ; el puerto del VDP...
	ld c,a			;1b96   ; ...en el C de los otros
	exx			;1b97
	ex af,af'			;1b98
	ld c,a			;1b99   ; C = la cuenta de la fila
	ex af,af'			;1b9a
rle_sig:		; el siguiente codigo
	ld a,(de)			;1b9b
	and a			;1b9c   ; 0: fin
	ret z			;1b9d
	inc de			;1b9e   ; al siguiente
	ld b,a			;1b9f
	and 07fh		;1ba0   ; sin el bit 7...
	cp b			;1ba2
	jr z,L_1BBA		;1ba3   ; ...es una repeticion
	and a			;1ba5   ; 0x80: otra direccion
	jr z,rle_dir		;1ba6
	ld b,a			;1ba8   ; B = n
L_1BA9:
	call byte_de		;1ba9   ; el byte
	exx			;1bac
	call colores_byte		;1bad   ; sus colores
	out (c),a		;1bb0   ; a la VRAM
	exx			;1bb2
	call cuenta_fila		;1bb3   ; cuenta la fila
	djnz L_1BA9		;1bb6
	jr rle_sig		;1bb8
L_1BBA:
	call byte_de		;1bba   ; el byte...
	exx			;1bbd
	call colores_byte		;1bbe   ; ...con sus colores, n veces
	exx			;1bc1
caja_bucle:		; uno
	exx			;1bc2
	out (c),a		;1bc3   ; a la VRAM
	exx			;1bc5
	call cuenta_fila		;1bc6   ; cuenta la fila
	djnz caja_bucle		;1bc9   ; n veces
	jr rle_sig		;1bcb
rle_dir:		; 0x80: otra direccion
	ex af,af'			;1bcd
	jr rle_caja_dir		;1bce
byte_de:		; A = (DE) y DE + 1
	ld a,(de)			;1bd0
	inc de			;1bd1
	ret			;1bd2
cuenta_fila:		; al acabar la fila, HL + 128 (la siguiente) y la cuenta otra vez
	dec c			;1bd3   ; un byte menos
	ret nz			;1bd4
	ld c,a			;1bd5   ; guarda el byte
	ld a,080h		;1bd6   ; la fila...
	call 08074h		;1bd8   ; -> carg1 suma_hl
	call 08c27h		;1bdb   ; -> carg1 dir_vram
	ld a,c			;1bde   ; el byte
	ex af,af'			;1bdf   ; la cuenta...
	ld c,a			;1be0   ; ...otra vez
	ex af,af'			;1be1
	ret			;1be2
colores_byte:		; los dos puntos del byte A con sus colores cambiados
	ld b,a			;1be3   ; el byte
	rra			;1be4   ; el punto de la izquierda
	rra			;1be5
	rra			;1be6
	rra			;1be7
	and 00fh		;1be8
	call cambia_color		;1bea   ; cambiado
	add a,a			;1bed   ; a su sitio
	add a,a			;1bee
	add a,a			;1bef
	add a,a			;1bf0
	push af			;1bf1
	ld a,b			;1bf2   ; el de la derecha
	and 00fh		;1bf3
	call cambia_color		;1bf5   ; cambiado
	ld b,a			;1bf8
	pop af			;1bf9
	or b			;1bfa   ; juntos
	ret			;1bfb
cambia_color:		; el color 7 pasa a 8, el 15 a 1 y el 11 a 15
	cp 007h		;1bfc   ; 7?
	jr nz,L_1C01		;1bfe
	inc a			;1c00   ; 8
L_1C01:
	cp 00fh		;1c01   ; 15?
	jr nz,L_1C07		;1c03
	ld a,001h		;1c05   ; 1
L_1C07:
	cp 00bh		;1c07   ; 11?
	jr nz,L_1C0D		;1c09
	ld a,00fh		;1c0b   ; 15
L_1C0D:
	ret			;1c0d
carroceria:		; elegir la carroceria por su paso (0xC301, tabla 0x1C14)
	ld a,(0c301h)		;1c0e   ; el paso
	call 0807eh		;1c11   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS tabla_carroceria: 0 = empieza, 1 = pinta, 2 = sigue, 3 = mueve, 4 =
;   acepta, 5 = espera
;   0x1c14..0x1c20  (12 bytes)
DATA_tabla_carroceria:
	defb 020h,01ch,02bh,01ch,061h,01ch,064h,01ch,0aah,01ch,0b7h,01ch	; 1c14   .+.a.d.....

; ======================================================================
; CODIGO 0x1c20..0x1c51  (49 bytes)
; ======================================================================


cr_empieza:		; la musica 0x85 y al paso siguiente
	xor a			;1c20
	ld (0c310h),a		;1c21   ; sin acabar
	ld a,085h		;1c24   ; la musica 0x85
	call 09003h		;1c26   ; -> son1 entrada_pide
	jr cr_sig		;1c29
cr_pinta:		; pantalla negra, la linea 0, los dibujos, la carroceria a la vista con sus colores y la musica 0x86
	call 0811fh		;1c2b   ; -> carg1 apaga_pantalla | pantalla negra
	xor a			;1c2e
	ld (0c340h),a		;1c2f   ; la linea 0
	call flecha_carroceria		;1c32   ; la flecha
	call pantalla_carroceria		;1c35   ; los dibujos
	ld hl,01ceah		;1c38   ; los colores...
	call 08198h		;1c3b   ; -> carg1 paleta_lista
	call cr_vista		;1c3e   ; la carroceria a la vista
	call cr_colores		;1c41   ; su color
	call 08112h		;1c44   ; -> carg1 enciende_pantalla | pantalla
	ld a,086h		;1c47   ; la musica 0x86
	call 09003h		;1c49   ; -> son1 entrada_pide
cr_sig:		; 0xC301 + 1
	ld hl,0c301h		;1c4c
	inc (hl)			;1c4f
	ret			;1c50

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1c51..0x1c61  (16 bytes)
DATA_1C51:
	defb 0f3h,03ah,02fh,0c0h,04fh,00ch,03eh,0d0h,0edh,079h,03eh,093h,0edh,079h,0fbh,0c9h	; 1c51  .:/.O.>..y>..y..

; ======================================================================
; CODIGO 0x1c61..0x1cea  (137 bytes)
; ======================================================================


cr_sigue:		; al paso siguiente
	jp cr_sig		;1c61
cr_mueve:		; arriba o abajo cambian la linea (0 = color, 1 = carroceria, 2 = OK); un disparo en el color o la carroceria pasa a la siguiente (de 4); en OK acepta
	ld a,(0c007h)		;1c64   ; un disparo?
	and 030h		;1c67
	jr nz,cr_disparo		;1c69
	ld a,(0c340h)		;1c6b   ; la linea...
	call arriba_abajo_02		;1c6e   ; ...arriba o abajo, de 0 a 2
	ld hl,0c340h		;1c71
	cp (hl)			;1c74   ; cambio?
	ret z			;1c75
	ld (hl),a			;1c76   ; la nueva
	ld a,010h		;1c77   ; el sonido de mover
	call 09003h		;1c79   ; -> son1 entrada_pide
	call flecha_carroceria		;1c7c   ; la flecha
	ret			;1c7f
cr_disparo:		; en OK, a aceptar; en la carroceria, la siguiente y a la vista; en el color, el siguiente
	ld a,(0c340h)		;1c80   ; la linea
	cp 002h		;1c83   ; OK?
	jr z,cr_ok		;1c85
	ld a,012h		;1c87   ; el sonido 0x12
	call 09003h		;1c89   ; -> son1 entrada_pide
	ld a,(0c340h)		;1c8c   ; la linea...
	and a			;1c8f   ; ...el color?
	jr z,cr_color		;1c90
	ld hl,0c339h		;1c92   ; la carroceria...
	ld a,(hl)			;1c95
	inc a			;1c96   ; ...la siguiente...
	and 003h		;1c97   ; ...de 4
	ld (hl),a			;1c99
	call cr_vista		;1c9a   ; a la vista
	ret			;1c9d
cr_color:		; el color siguiente (de 4) y sus colores
	ld hl,0c33ah		;1c9e   ; el color...
	ld a,(hl)			;1ca1
	inc a			;1ca2   ; ...el siguiente...
	and 003h		;1ca3   ; ...de 4
	ld (hl),a			;1ca5
	call cr_colores		;1ca6   ; sus colores
	ret			;1ca9
cr_acepta:		; el sonido de aceptar, 60 cuadros y al paso siguiente
	ld a,011h		;1caa   ; el sonido de aceptar
	call 09003h		;1cac   ; -> son1 entrada_pide
	ld a,03ch		;1caf   ; 60 cuadros
	ld (0c308h),a		;1cb1
	jp cr_sig		;1cb4
cr_espera:		; la flecha parpadea durante la espera; al acabar 0xC321 = la carroceria y el menu acaba
	call flecha_fuera4		;1cb7   ; la flecha fuera
	ld a,(0c003h)		;1cba   ; el contador de cuadros...
	bit 2,a		;1cbd   ; ...en su bit 2...
	call nz,flecha_carroceria		;1cbf   ; ...la pone
	ld hl,0c308h		;1cc2   ; la espera
	dec (hl)			;1cc5
	ret nz			;1cc6
	ld a,001h		;1cc7   ; acabo
	ld (0c310h),a		;1cc9
	ret			;1ccc
cr_ok:		; OK: al paso 4
	ld a,004h		;1ccd   ; al paso 4
	ld (0c301h),a		;1ccf
	ret			;1cd2
cr_vista:		; la pagina de la carroceria a la vista y sus colores
	call carroceria_vista		;1cd3   ; la pagina
cr_colores:		; los colores de la carroceria y el color elegidos: la lista 0x1CFD[carroceria x 4 + color]
	ld a,(0c33ah)		;1cd6   ; el color
	ld b,a			;1cd9
	ld a,(0c339h)		;1cda   ; la carroceria...
	add a,a			;1cdd   ; ...x 4...
	add a,a			;1cde
	add a,b			;1cdf   ; ...+ el color
	ld hl,01cfdh		;1ce0   ; su lista
	call 0806bh		;1ce3   ; -> carg1 palabra_tabla
	call 08198h		;1ce6   ; -> carg1 paleta_lista
	ret			;1ce9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1cea..0x1f0d  (547 bytes)
DATA_1CEA:
	defb 000h,003h,001h,001h,000h,000h,002h,022h,002h,003h,044h,004h,004h,066h,006h,00fh	; 1cea  ......."..D..f..
	defb 077h,007h,0ffh,01dh,01dh,03ch,01dh,05bh,01dh,07ah,01dh,099h,01dh,0b8h,01dh,0d7h	; 1cfa  w....<.[.z......
	defb 01dh,0f6h,01dh,015h,01eh,034h,01eh,053h,01eh,072h,01eh,091h,01eh,0b0h,01eh,0cfh	; 1d0a  .....4.S.r......
	defb 01eh,0eeh,01eh,005h,003h,000h,006h,004h,001h,007h,005h,001h,008h,007h,002h,009h	; 1d1a  ................
	defb 007h,004h,00ah,033h,003h,00bh,044h,004h,00ch,055h,005h,00dh,066h,006h,00eh,077h	; 1d2a  ...3..D..U..f..w
	defb 007h,0ffh,005h,030h,000h,006h,040h,000h,007h,050h,000h,008h,070h,000h,009h,073h	; 1d3a  ...0..@..P..p..s
	defb 003h,00ah,040h,002h,00bh,050h,003h,00ch,060h,004h,00dh,070h,005h,00eh,074h,006h	; 1d4a  ..@..P..`..p..t.
	defb 0ffh,005h,030h,001h,006h,040h,001h,007h,050h,002h,008h,070h,003h,009h,073h,005h	; 1d5a  ..0..@..P..p..s.
	defb 00ah,003h,000h,00bh,004h,000h,00ch,005h,001h,00dh,007h,002h,00eh,027h,004h,0ffh	; 1d6a  .............'..
	defb 005h,030h,000h,006h,040h,000h,007h,050h,000h,008h,070h,000h,009h,073h,003h,00ah	; 1d7a  .0..@..P..p..s..
	defb 034h,003h,00bh,045h,004h,00ch,056h,005h,00dh,067h,006h,00eh,077h,007h,0ffh,005h	; 1d8a  4..E..V..g..w...
	defb 050h,002h,006h,060h,003h,007h,070h,004h,008h,055h,005h,009h,066h,006h,00ah,077h	; 1d9a  P..`..p..U..f..w
	defb 007h,00bh,040h,000h,00ch,050h,000h,00dh,070h,000h,00eh,073h,003h,0ffh,005h,050h	; 1daa  ..@..P..p..s...P
	defb 004h,006h,060h,005h,007h,070h,006h,008h,004h,000h,009h,005h,000h,00ah,007h,000h	; 1dba  ..`..p..........
	defb 00bh,045h,004h,00ch,056h,005h,00dh,067h,006h,00eh,077h,007h,0ffh,005h,060h,004h	; 1dca  .E..V..g..w...`.
	defb 006h,070h,005h,007h,073h,006h,008h,060h,004h,009h,070h,005h,00ah,073h,006h,00bh	; 1dda  .p..s..`..p..s..
	defb 050h,003h,00ch,060h,004h,00dh,070h,005h,00eh,073h,006h,0ffh,005h,040h,000h,006h	; 1dea  P..`..p..s...@..
	defb 050h,000h,007h,070h,000h,008h,055h,005h,009h,066h,006h,00ah,077h,007h,00bh,004h	; 1dfa  P..p..U..f..w...
	defb 000h,00ch,005h,000h,00dh,007h,000h,00eh,007h,003h,0ffh,005h,030h,000h,006h,040h	; 1e0a  ............0..@
	defb 000h,007h,050h,000h,008h,070h,000h,009h,074h,004h,00ah,001h,000h,00bh,012h,001h	; 1e1a  ..P..p..t.......
	defb 00ch,023h,002h,00dh,034h,003h,00eh,056h,005h,0ffh,005h,040h,002h,006h,050h,003h	; 1e2a  .#..4..V...@..P.
	defb 007h,060h,004h,008h,070h,005h,009h,074h,006h,00ah,040h,002h,00bh,050h,003h,00ch	; 1e3a  .`..p..t..@..P..
	defb 060h,004h,00dh,070h,005h,00eh,074h,006h,0ffh,005h,003h,000h,006h,004h,000h,007h	; 1e4a  `..p..t.........
	defb 005h,000h,008h,007h,000h,009h,007h,003h,00ah,003h,000h,00bh,004h,000h,00ch,005h	; 1e5a  ................
	defb 000h,00dh,007h,000h,00eh,007h,003h,0ffh,005h,030h,000h,006h,040h,001h,007h,050h	; 1e6a  .........0..@..P
	defb 002h,008h,060h,003h,009h,072h,004h,00ah,001h,000h,00bh,012h,001h,00ch,023h,002h	; 1e7a  ..`..r........#.
	defb 00dh,034h,003h,00eh,067h,006h,0ffh,005h,010h,004h,006h,030h,006h,007h,040h,000h	; 1e8a  .4..g......0..@.
	defb 008h,060h,000h,009h,073h,003h,00ah,060h,004h,00bh,070h,005h,00ch,004h,002h,00dh	; 1e9a  .`..s..`..p.....
	defb 006h,004h,00eh,007h,005h,0ffh,005h,015h,002h,006h,037h,004h,007h,015h,002h,008h	; 1eaa  ..........7.....
	defb 026h,003h,009h,037h,004h,00ah,015h,002h,00bh,037h,004h,00ch,015h,002h,00dh,026h	; 1eba  &..7.....7.....&
	defb 003h,00eh,037h,004h,0ffh,005h,005h,000h,006h,007h,002h,007h,030h,000h,008h,060h	; 1eca  ..7.........0..`
	defb 000h,009h,073h,003h,00ah,050h,000h,00bh,070h,000h,00ch,050h,003h,00dh,070h,005h	; 1eda  ..s..P..p..P..p.
	defb 00eh,073h,006h,0ffh,005h,040h,000h,006h,070h,000h,007h,040h,000h,008h,060h,000h	; 1eea  .s...@..p..@..`.
	defb 009h,073h,003h,00ah,040h,000h,00bh,070h,000h,00ch,040h,000h,00dh,060h,000h,00eh	; 1efa  .s..@..p..@..`..
	defb 073h,003h,0ffh	; 1f0a

; ======================================================================
; CODIGO 0x1f0d..0x1f1a  (13 bytes)
; ======================================================================


flecha_carroceria:		; el sprite 0 en la linea 0xC340 (tabla 0x1F1A)
	ld a,(0c340h)		;1f0d   ; la linea
	ld hl,01f1ah		;1f10   ; su (y, x)
	call 0806bh		;1f13   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;1f16   ; al sprite 0
	ret			;1f19

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1f1a..0x1f20  (6 bytes)
DATA_1F1A:
	defb 098h,090h,0a8h,090h,0b8h,090h	; 1f1a

; ======================================================================
; CODIGO 0x1f20..0x1f67  (71 bytes)
; ======================================================================


flecha_fuera4:		; el sprite 0 fuera de la vista
	ld hl,0c780h		;1f20
	ld (hl),0e0h		;1f23
	ret			;1f25
carroceria_vista:		; como pagina_vista con la carroceria (0xC339): su pagina a la vista (R#2), R#25 = 7, R#26 = 0 o 0xE0 y R#27 = 0; acaba con di (sin ei)
	ld a,(0c339h)		;1f26   ; la carroceria...
	add a,a			;1f29   ; ...x 32...
	add a,a			;1f2a
	add a,a			;1f2b
	add a,a			;1f2c
	add a,a			;1f2d
	or 03fh		;1f2e   ; ...+ 0x3F
	ld b,a			;1f30
	ld a,(0c339h)		;1f31   ; par?
	and 001h		;1f34
	ld l,000h		;1f36   ; R#26 = 0...
	jr z,L_1F3C		;1f38
	ld l,0e0h		;1f3a   ; ...o 0xE0
L_1F3C:
	ld h,000h		;1f3c   ; R#27 = 0
	di			;1f3e
	ld a,(0c02fh)		;1f3f   ; el puerto del VDP...
	ld c,a			;1f42
	inc c			;1f43   ; ...+ 1
	ld a,b			;1f44
	out (c),a		;1f45   ; R#2
	ld a,082h		;1f47
	out (c),a		;1f49
	ld a,007h		;1f4b   ; R#25 = 7
	out (c),a		;1f4d
	ld a,099h		;1f4f
	out (c),a		;1f51
	out (c),l		;1f53   ; R#26
	ld a,09ah		;1f55
	out (c),a		;1f57
	nop			;1f59
	out (c),h		;1f5a   ; R#27
	inc a			;1f5c
	out (c),a		;1f5d
	di			;1f5f   ; sin interrupciones
	ret			;1f60
ajustes:		; la pantalla NOW SETTING por su paso (0xC301, tabla 0x1F67)
	ld a,(0c301h)		;1f61   ; el paso
	call 0807eh		;1f64   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS tabla_ajustes: 0 = empieza, 1 = enciende, 2 = pinta, 3 = mueve, 4 =
;   desplaza, 5 = el ajuste, 6 = linea siguiente, 7 = OK, 8 = acaba
;   0x1f67..0x1f79  (18 bytes)
DATA_tabla_ajustes:
	defb 079h,01fh,0a4h,01fh,0b3h,01fh,0e1h,01fh,026h,020h,037h,020h,045h,020h,050h,020h	; 1f67  y.......& 7 E P
	defb 06eh,020h	; 1f77

; ======================================================================
; CODIGO 0x1f79..0x1fa0  (39 bytes)
; ======================================================================


aj_empieza:		; pantalla negra, las paginas a 0, pantalla, el tipo de carroceria (tabla 0x1FA0) y la linea 0
	xor a			;1f79
	ld (0c310h),a		;1f7a   ; sin acabar
	call 0811fh		;1f7d   ; -> carg1 apaga_pantalla | pantalla negra
	call borra_paginas		;1f80   ; las paginas a 0
	call 08112h		;1f83   ; -> carg1 enciende_pantalla | pantalla
	ld a,(0c339h)		;1f86   ; la carroceria...
	ld hl,01fa0h		;1f89   ; ...su tipo
	call 08074h		;1f8c   ; -> carg1 suma_hl
	ld a,(hl)			;1f8f
	ld (0c351h),a		;1f90   ; a 0xC351
	xor a			;1f93   ; la linea 0...
	ld (0c33dh),a		;1f94
	ld (0c33eh),a		;1f97   ; ...la ultima pieza 0...
	ld (0c31fh),a		;1f9a   ; ...y la de antes 0
	jp aj_sig		;1f9d

; ----------------------------------------------------------------------
; DATOS tipo_carroceria: 1, 0, 1, 0: el tipo de cada carroceria (0xC351)
;   0x1fa0..0x1fa4  (4 bytes)
DATA_tipo_carroceria:
	defb 001h,000h,001h,000h	; 1fa0

; ======================================================================
; CODIGO 0x1fa4..0x2105  (353 bytes)
; ======================================================================


aj_enciende:		; la pantalla partida (modo_intro), 0xFAF6 = 1 y la musica 0x85
	call 08b4ah		;1fa4   ; -> carg1 modo_intro | la pantalla partida
	ld a,001h		;1fa7   ; 0xFAF6 = 1
	ld (0faf6h),a		;1fa9
	ld a,085h		;1fac   ; la musica 0x85
	call 09003h		;1fae   ; -> son1 entrada_pide
	jr aj_sig		;1fb1
aj_pinta:		; pantalla negra, el color 0, los dibujos del coche, el motor, los sprites, la flecha, las piezas, el nombre de la linea, la paleta y la musica 0x86
	call 0811fh		;1fb3   ; -> carg1 apaga_pantalla | pantalla negra
	call color_fondo		;1fb6   ; el color 0
	call dibujos_coche		;1fb9   ; los dibujos
	call dibujo_tipo		;1fbc   ; los del tipo
	call dibujo_motor		;1fbf   ; el motor elegido
	call sprites_ajustes		;1fc2   ; los sprites
	call flecha_linea		;1fc5   ; la flecha
	call piezas		;1fc8   ; las piezas
	call desplaza_cero		;1fcb   ; desplazamiento 0
	call nombre_linea		;1fce   ; el nombre de la linea
	call L_21A5		;1fd1   ; la paleta
	call 08112h		;1fd4   ; -> carg1 enciende_pantalla | pantalla
	ld a,086h		;1fd7   ; la musica 0x86
	call 09003h		;1fd9   ; -> son1 entrada_pide
aj_sig:		; 0xC301 + 1
	ld hl,0c301h		;1fdc
	inc (hl)			;1fdf
	ret			;1fe0
aj_mueve:		; un disparo entra en la linea; arriba o abajo la cambian (de 0 a 6, dando la vuelta) con el desplazamiento de la pantalla hasta esa pieza
	ld a,(0c007h)		;1fe1   ; un disparo?
	and 030h		;1fe4
	jp nz,aj_disparo		;1fe6
	ld a,(0c33dh)		;1fe9   ; la linea...
	call arriba_abajo		;1fec   ; ...arriba o abajo
aj_linea:		; la linea A, dando la vuelta en 7; si cambio: la ultima pieza, el desplazamiento, la flecha, los nombres, el sonido y al paso 4
	ld (0d000h),a		;1fef   ; guardada
	and a			;1ff2   ; menos de 0?
	jp p,L_1FFA		;1ff3
	ld a,006h		;1ff6   ; a la 6
	jr L_1FFF		;1ff8
L_1FFA:
	cp 007h		;1ffa   ; pasada la 6?
	jr c,L_1FFF		;1ffc
	xor a			;1ffe   ; a la 0
L_1FFF:
	ld hl,0c33dh		;1fff
	cp (hl)			;2002   ; cambio?
	ret z			;2003
	ld (hl),a			;2004   ; la nueva
	call ultima_pieza		;2005   ; la pieza
	call a_donde		;2008   ; a donde desplazar
	call flecha_linea		;200b   ; la flecha
	call nombres_linea		;200e   ; los nombres
	ld a,010h		;2011   ; el sonido de mover
	call 09003h		;2013   ; -> son1 entrada_pide
	call piezas_fuera		;2016   ; las piezas fuera
	ld a,004h		;2019   ; al paso 4
	ld (0c301h),a		;201b
	ret			;201e
ultima_pieza:		; 0xC33E = la linea, si no es OK
	cp 006h		;201f   ; OK?
	ret z			;2021
	ld (0c33eh),a		;2022   ; la pieza
	ret			;2025
aj_desplaza:		; mueve la pantalla hasta la pieza; al llegar, sus sprites y al paso 3
	call desplaza_paso		;2026   ; un paso
	ld a,(0c311h)		;2029   ; llego?
	and a			;202c
	ret z			;202d
	call piezas		;202e   ; las piezas
	ld a,003h		;2031   ; al paso 3
	ld (0c301h),a		;2033
	ret			;2036
aj_ajuste:		; el ajuste de la linea (0xC303); hecho, al paso 6
	call L_2557		;2037   ; el ajuste
	ld a,(0c311h)		;203a   ; hecho?
	and a			;203d
	ret z			;203e
	ld a,006h		;203f   ; al paso 6
	ld (0c301h),a		;2041
	ret			;2044
aj_linea_sig:		; tras un ajuste, a la linea siguiente y al paso 3
	ld a,003h		;2045   ; al paso 3...
	ld (0c301h),a		;2047
	ld a,(0c33dh)		;204a   ; ...con la linea...
	inc a			;204d   ; ...siguiente
	jr aj_linea		;204e
aj_ok:		; OK: la ventana abriendose con la flecha parpadeando; abierta, las piezas, 60 cuadros y al paso 8
	call flecha_fuera6		;2050   ; la flecha fuera
	ld a,(0c003h)		;2053   ; el contador de cuadros...
	bit 2,a		;2056   ; ...en su bit 2...
	call nz,flecha_linea		;2058   ; ...la pone
	call ventana_paso		;205b   ; un paso de la ventana
	ld a,(0c311h)		;205e   ; abierta?
	and a			;2061
	ret z			;2062
	call piezas		;2063   ; las piezas
	ld a,03ch		;2066   ; 60 cuadros
	ld (0c306h),a		;2068
	jp aj_sig		;206b   ; al paso 8
aj_acaba:		; pasada la espera: la pantalla normal, la curva del motor para la carrera, pantalla negra, la fuente y el menu acaba
	ld hl,0c306h		;206e   ; la espera...
	dec (hl)			;2071   ; ...menos 1
	ret nz			;2072
	call pantalla_normal		;2073   ; la pantalla normal
	call curva_carrera		;2076   ; la curva para la carrera
	call 0811fh		;2079   ; -> carg1 apaga_pantalla | pantalla negra
	call 08d56h		;207c   ; -> carg1 fuente_15 | la fuente
	ld a,001h		;207f   ; acabo
	ld (0c310h),a		;2081
	ret			;2084
aj_disparo:		; en OK, a aceptar; si no, el sonido y al paso 5 con el ajuste de la linea; el motor en un GRAND PRIX empezado (0xC047 = 0 y circuito no 0) es el 6: TORQUE SETTING
	ld a,(0c33dh)		;2085   ; la linea
	cp 006h		;2088   ; OK?
	jr z,aj_acepta		;208a
	ld a,012h		;208c   ; el sonido 0x12
	call 09003h		;208e   ; -> son1 entrada_pide
	ld a,005h		;2091   ; al paso 5...
	ld (0c301h),a		;2093
	xor a			;2096   ; ...desde su paso 0
	ld (0c302h),a		;2097
	ld a,(0c33dh)		;209a   ; la linea...
	ld b,a			;209d   ; ...es el ajuste
	ld hl,0c047h		;209e   ; el modo...
	or (hl)			;20a1   ; ...y la linea 0?
	jr nz,L_20AC		;20a2   ; no: el ajuste de la linea
	ld a,(0c039h)		;20a4   ; el circuito
	and a			;20a7   ; el primero: el motor
	jr z,L_20AC		;20a8
	ld b,006h		;20aa   ; si no: el par
L_20AC:
	ld a,b			;20ac   ; el ajuste...
	ld (0c303h),a		;20ad   ; ...a 0xC303
	ret			;20b0
aj_acepta:		; OK: el sonido de aceptar, las piezas fuera, la ventana y al paso 7
	ld a,011h		;20b1   ; el sonido de aceptar
	call 09003h		;20b3   ; -> son1 entrada_pide
	call piezas_fuera		;20b6   ; las piezas fuera
	call ventana_ok		;20b9   ; la ventana
	ld a,007h		;20bc   ; al paso 7
	ld (0c301h),a		;20be
	ret			;20c1
a_donde:		; el desplazamiento hasta la linea nueva (0xC31D = tabla 0x2105[linea], el destino): con una linea mas, de 2 en 2 (0xC31C = -2); con una menos, al reves (+2); en OK, solo 5 cuadros de espera; con un salto, 1 cuadro
	ld a,(0c31fh)		;20c2   ; la de antes
	ld b,a			;20c5
	ld a,(0c33dh)		;20c6   ; la nueva
	cp 006h		;20c9   ; OK?
	jr z,ad_ok		;20cb
	ld (0c31fh),a		;20cd   ; ahora es la de antes
	sub b			;20d0   ; cuanto cambio
	cp 001h		;20d1   ; una mas?
	jr z,ad_menos		;20d3
	cp 0fbh		;20d5   ; de WING a ENGINE pasando por OK?
	jr z,ad_menos		;20d7
	cp 0ffh		;20d9   ; una menos?
	jr z,ad_mas		;20db
	cp 005h		;20dd   ; de ENGINE a WING pasando por OK?
	jr nz,ad_salto		;20df
ad_mas:		; el paso +2
	ld c,002h		;20e1
	jr L_20E7		;20e3
ad_menos:		; el paso -2
	ld c,0feh		;20e5
L_20E7:
	ld hl,02105h		;20e7   ; el destino...
	ld a,(0c33dh)		;20ea
	call 08074h		;20ed   ; -> carg1 suma_hl
	ld a,(hl)			;20f0
ad_pon:		; 0xC31D = A y 0xC31C = C
	ld (0c31dh),a		;20f1   ; destino o espera
	ld a,c			;20f4   ; el paso
	ld (0c31ch),a		;20f5
	ret			;20f8
ad_ok:		; OK: 5 cuadros sin moverse
	ld a,005h		;20f9
	ld c,000h		;20fb
	jr ad_pon		;20fd
ad_salto:		; un salto: 1 cuadro sin moverse
	ld a,001h		;20ff
	ld c,000h		;2101
	jr ad_pon		;2103

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2105..0x210c  (7 bytes)
DATA_2105:
	defb 000h,0d6h,0ach,080h,056h,02ch,000h	; 2105

; ======================================================================
; CODIGO 0x210c..0x2177  (107 bytes)
; ======================================================================


pantalla_normal:		; sin la interrupcion de linea (R#0 sin el bit 4), la pagina 0 a la vista (R#2 = 0x1F), R#25 = 2, sin desplazamiento y el gestor cuadro_normal (0xC016)
	ld de,(0c02eh)		;210c   ; los puertos del VDP...
	inc d			;2110   ; ...+ 1
	inc e			;2111
	ld c,d			;2112
	di			;2113   ; sin interrupciones
	ld a,(0f3dfh)		;2114   ; R#0...
	res 4,a		;2117   ; ...sin la interrupcion de linea
	out (c),a		;2119
	ld (0f3dfh),a		;211b   ; tambien en la copia
	ld a,080h		;211e
	out (c),a		;2120
	ld a,01fh		;2122   ; R#2 = 0x1F
	out (c),a		;2124
	ld a,082h		;2126
	out (c),a		;2128
	ld a,002h		;212a   ; R#25 = 2
	out (c),a		;212c
	ld a,099h		;212e
	out (c),a		;2130
	call 0877eh		;2132   ; -> carg1 scroll_a_0 | R#26 = R#27 = 0
	ld hl,00000h		;2135   ; sin desplazamiento
	ld (0c022h),hl		;2138
	ld hl,08673h		;213b   ; el gestor de cada cuadro
	ld (0c016h),hl		;213e
	ei			;2141   ; con interrupciones
	ret			;2142
dibujo_motor:		; copia el dibujo del motor elegido (0xC350: lista de copias 0x2177)
	ld a,(0c350h)		;2143   ; el motor
	ld hl,02177h		;2146   ; su lista
	call 0806bh		;2149   ; -> carg1 palabra_tabla
	push hl			;214c
	pop ix		;214d
	call copias		;214f   ; las copias
	ret			;2152
ventana_ok:		; la ventana de OK: 0x218B, o 0x2194 si la ultima pieza no es el motor; 9 pasos
	ld hl,0218bh		;2153   ; con el motor
	ld a,(0c33eh)		;2156   ; la ultima pieza
	and a			;2159
	jr z,L_215F		;215a
	ld hl,02194h		;215c   ; si no
L_215F:
	ld (0c330h),hl		;215f   ; la ventana
	nop			;2162
	ld a,009h		;2163   ; 9 pasos
	ld (0c333h),a		;2165
	xor a			;2168   ; desde 0
	ld (0c332h),a		;2169
	ret			;216c
ventana_paso:		; un paso de la ventana; 0xC311 = abierta
	call ventana_abre		;216d   ; un paso
	ld a,(0c312h)		;2170   ; abierta...
	ld (0c311h),a		;2173   ; ...0xC311
	ret			;2176

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2177..0x21a5  (46 bytes)
DATA_2177:
	defb 07bh,021h,083h,021h,001h,0a0h,0a0h,00ch,008h,04ah,056h,002h,001h,000h,0a0h,00ch	; 2177  {!.!.....JV.....
	defb 008h,04ah,056h,003h,001h,060h,0a6h,04ah,04ah,001h,00ch,00eh,000h,002h,060h,0a6h	; 2187  .JV..`.JJ.....`.
	defb 04ah,04bh,001h,00ch,0b9h,001h,060h,0edh,04ah,003h,001h,00ch,000h,000h	; 2197  JK....`.J.....

; ======================================================================
; CODIGO 0x21a5..0x21ac  (7 bytes)
; ======================================================================


L_21A5:
	ld hl,021ach		;21a5
	call 08198h		;21a8   ; -> carg1 paleta_lista
	ret			;21ab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21ac..0x21dd  (49 bytes)
DATA_21AC:
	defb 000h,000h,000h,001h,012h,001h,002h,023h,002h,003h,034h,003h,004h,045h,004h,005h	; 21ac  .......#..4..E..
	defb 056h,005h,006h,067h,006h,007h,067h,007h,008h,030h,000h,009h,040h,000h,00ah,070h	; 21bc  V..g..g..0..@..p
	defb 000h,00bh,074h,004h,00ch,077h,007h,00dh,002h,000h,00eh,004h,005h,00fh,013h,001h	; 21cc  ..t..w..........
	defb 0ffh	; 21dc

; ======================================================================
; CODIGO 0x21dd..0x21ea  (13 bytes)
; ======================================================================


flecha_linea:		; el sprite 2 en la linea 0xC33D (tabla 0x21EA)
	ld a,(0c33dh)		;21dd   ; la linea
	ld hl,021eah		;21e0   ; su (y, x)
	call 0806bh		;21e3   ; -> carg1 palabra_tabla
	ld (0c788h),hl		;21e6   ; al sprite 2
	ret			;21e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21ea..0x21f8  (14 bytes)
DATA_21EA:
	defb 078h,012h,080h,012h,088h,012h,090h,012h,098h,012h,0a0h,012h,0b0h,012h	; 21ea  x.............

; ======================================================================
; CODIGO 0x21f8..0x2210  (24 bytes)
; ======================================================================


flecha_fuera6:		; el sprite 2 fuera de la vista
	ld hl,0c788h		;21f8
	ld (hl),0e0h		;21fb
	ret			;21fd
piezas:		; los 18 sprites desde el 5 (72 bytes) de la pieza 0xC33E: tabla 0x2210 (el motor, los frenos y el cambio con la lista 0x221C; los neumaticos, la suspension y el aleron con la 0x2264)
	ld a,(0c33eh)		;21fe   ; la pieza
	ld hl,02210h		;2201   ; su lista
	call 0806bh		;2204   ; -> carg1 palabra_tabla
	ld de,0c794h		;2207   ; al sprite 5...
	ld bc,00048h		;220a   ; ...18 sprites
	ldir		;220d
	ret			;220f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2210..0x22ac  (156 bytes)
DATA_2210:
	defb 01ch,022h,064h,022h,064h,022h,01ch,022h,01ch,022h,064h,022h,00eh,00ah,008h,000h	; 2210  ."d"d"."."d"....
	defb 0ffh,01ah,0f8h,000h,0ffh,02ah,0f8h,000h,0ffh,03ah,0f8h,000h,0ffh,04ah,0f8h,000h	; 2220  .....*...:...J..
	defb 00eh,04bh,010h,000h,01eh,00ah,014h,000h,02eh,00ah,014h,000h,032h,00ah,014h,000h	; 2230  .K..........2...
	defb 042h,00ah,018h,000h,01eh,05ah,014h,000h,02eh,05ah,014h,000h,032h,05ah,014h,000h	; 2240  B....Z...Z..2Z..
	defb 042h,04bh,01ch,000h,051h,01ah,00ch,000h,051h,02ah,00ch,000h,051h,03ah,00ch,000h	; 2250  BK..Q...Q*..Q:..
	defb 051h,04ah,00ch,000h,00eh,00ch,008h,000h,0ffh,01ch,0f8h,000h,0ffh,02ch,0f8h,000h	; 2260  QJ...........,..
	defb 0ffh,03ch,0f8h,000h,0ffh,04ch,0f8h,000h,00eh,04dh,010h,000h,01eh,00ch,014h,000h	; 2270  .<...L...M......
	defb 02eh,00ch,014h,000h,032h,00ch,014h,000h,042h,00ch,018h,000h,01eh,05ch,014h,000h	; 2280  ....2...B....\..
	defb 02eh,05ch,014h,000h,032h,05ch,014h,000h,042h,04dh,01ch,000h,051h,01ch,00ch,000h	; 2290  .\..2\..BM..Q...
	defb 051h,02ch,00ch,000h,051h,03ch,00ch,000h,051h,04ch,00ch,000h	; 22a0  Q,..Q<..QL..

; ======================================================================
; CODIGO 0x22ac..0x2332  (134 bytes)
; ======================================================================


piezas_fuera:		; los 18 sprites desde el 5 fuera de la vista
	ld hl,0c794h		;22ac   ; desde el 5
	ld b,048h		;22af   ; el contador
L_22B1:
	ld (hl),0e0h		;22b1   ; fuera
	inc hl			;22b3   ; cuatro bytes...
	inc hl			;22b4
	inc hl			;22b5
	inc hl			;22b6
	djnz L_22B1		;22b7   ; ...cada uno
	ret			;22b9
desplaza_cero:		; 0xC022 = 0xC023 = 0
	ld hl,00000h		;22ba   ; los dos...
	ld (0c022h),hl		;22bd   ; ...a 0
	ret			;22c0
desplaza_paso:		; un paso: con 0xC31C, el desplazamiento vertical (0xC023) + 0xC31C hasta el destino; sin el, cuenta 0xC31D cuadros; 0xC311 = 1 al llegar
	ld a,(0c31ch)		;22c1   ; hay paso?
	and a			;22c4
	jr z,dp_espera		;22c5
	call dp_mueve		;22c7   ; se mueve
	jr nz,dp_sigue		;22ca   ; aun no llega
	jr dp_llego		;22cc
dp_espera:		; sin moverse: un cuadro menos
	ld hl,0c31dh		;22ce   ; la cuenta...
	dec (hl)			;22d1   ; ...menos 1
	jr z,dp_llego		;22d2
dp_sigue:		; 0xC311 = 0
	xor a			;22d4
	ld (0c311h),a		;22d5
	ret			;22d8
dp_llego:		; 0xC311 = 1
	ld a,001h		;22d9
	ld (0c311h),a		;22db
	ret			;22de
dp_mueve:		; sin desplazamiento horizontal y el vertical + 0xC31C; Z si llego al destino
	xor a			;22df   ; sin el horizontal
	ld (0c022h),a		;22e0
	ld a,(0c023h)		;22e3   ; el vertical...
	ld hl,0c31ch		;22e6   ; ...mas el paso
	add a,(hl)			;22e9
	ld (0c023h),a		;22ea
	ld hl,0c31dh		;22ed   ; el destino
	cp (hl)			;22f0   ; llego?
	ret			;22f1
nombre_linea:		; el nombre de la linea elegida, encendido
	call nombre_enciende		;22f2   ; pintarlo
	ret			;22f5
nombres_linea:		; el nombre de la linea de antes, apagado, y el de la nueva, encendido
	call nombre_apaga		;22f6   ; el de antes
	call nombre_enciende		;22f9   ; el nuevo
	ret			;22fc
nombre_apaga:		; el nombre de la linea 0xC31E con los caracteres + 0x79 (los apagados)
	ld a,(0c31eh)		;22fd   ; la de antes
	ld hl,02332h		;2300   ; su nombre
	call 0806bh		;2303   ; -> carg1 palabra_tabla
	jr na_lista		;2306
nombre_enciende:		; 0xC31E = la linea y su nombre: los caracteres de la lista 0x2332 (cuantos y (caracter, y, x))
	ld a,(0c33dh)		;2308   ; la linea...
	ld (0c31eh),a		;230b   ; ...para luego
	ld hl,02332h		;230e   ; su nombre
	call 0806bh		;2311   ; -> carg1 palabra_tabla
	ld b,(hl)			;2314   ; cuantos
	inc hl			;2315
	ld a,b			;2316   ; ninguno?
	and a			;2317
	ret z			;2318
ne_uno:		; uno
	call lee_pieza		;2319   ; el caracter y donde
	call pinta_car		;231c   ; pintado
	djnz ne_uno		;231f   ; los demas
	ret			;2321
na_lista:		; cuantos
	ld b,(hl)			;2322   ; cuantos
	inc hl			;2323
	ld a,b			;2324   ; ninguno?
	and a			;2325
	ret z			;2326
na_uno:		; uno apagado
	call lee_pieza		;2327   ; el caracter y donde
	add a,079h		;232a   ; el apagado
	call pinta_car		;232c   ; pintado
	djnz na_uno		;232f   ; los demas
	ret			;2331

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2332..0x24af  (381 bytes)
DATA_2332:
	defb 040h,023h,065h,023h,0c6h,023h,00ch,024h,03dh,024h,04ah,024h,0aeh,024h,00ch,05dh	; 2332  @#e#.#.$=$J$.$.]
	defb 088h,0c0h,05eh,090h,0c0h,05fh,098h,0c0h,060h,088h,0c8h,061h,090h,0c8h,062h,098h	; 2342  ..^.._..`..a..b.
	defb 0c8h,063h,088h,0d0h,064h,090h,0d0h,065h,098h,0d0h,066h,088h,0d8h,067h,090h,0d8h	; 2352  .c..d..e..f..g..
	defb 068h,098h,0d8h,020h,016h,070h,080h,017h,078h,080h,018h,080h,080h,019h,070h,088h	; 2362  h.. .p..x.....p.
	defb 01ah,080h,088h,01bh,070h,090h,01ch,078h,090h,01dh,080h,090h,01eh,0a8h,080h,01fh	; 2372  ....p..x........
	defb 0b0h,080h,020h,0b8h,080h,021h,0a8h,088h,022h,0b8h,088h,023h,0a8h,090h,024h,0b0h	; 2382  .. ..!.."..#..$.
	defb 090h,025h,0b8h,090h,026h,070h,0d8h,027h,078h,0d8h,028h,080h,0d8h,029h,070h,0e0h	; 2392  .%..&p.'x.(..)p.
	defb 02ah,080h,0e0h,02bh,070h,0e8h,02ch,078h,0e8h,02dh,080h,0e8h,02eh,0a8h,0d8h,02fh	; 23a2  *..+p.,x.-...../
	defb 0b0h,0d8h,030h,0b8h,0d8h,031h,0a8h,0e0h,032h,0b8h,0e0h,033h,0a8h,0e8h,034h,0b0h	; 23b2  ..0..1..2..3..4.
	defb 0e8h,035h,0b8h,0e8h,017h,046h,080h,088h,047h,080h,090h,048h,088h,080h,049h,088h	; 23c2  .5...F..G..H..I.
	defb 088h,04ah,088h,090h,04bh,088h,098h,04ch,090h,080h,04dh,090h,088h,04eh,098h,080h	; 23d2  .J..K..L..M..N..
	defb 04fh,098h,088h,050h,098h,090h,051h,098h,098h,052h,0a0h,080h,053h,0a0h,088h,054h	; 23e2  O..P..Q..R..S..T
	defb 0a0h,090h,055h,0a8h,088h,056h,080h,0d8h,057h,088h,0d8h,058h,080h,0e0h,059h,088h	; 23f2  ..U..V..W..X..Y.
	defb 0e0h,05ah,098h,0e0h,05bh,0a0h,0d8h,05ch,0a0h,0e0h,010h,036h,078h,080h,037h,078h	; 2402  .Z..[..\...6x.7x
	defb 088h,038h,078h,090h,039h,0a8h,080h,03ah,0b0h,080h,03bh,0a8h,088h,03ch,0b0h,088h	; 2412  .8x.9..:.....<..
	defb 03dh,0a8h,090h,03eh,0b0h,090h,03fh,078h,0d8h,040h,078h,0e0h,041h,080h,0e0h,042h	; 2422  =..>..?x.@x.A..B
	defb 078h,0e8h,043h,0a8h,0d8h,044h,0a8h,0e0h,045h,0a8h,0e8h,004h,069h,090h,0d8h,06ah	; 2432  x.C..D..E...i..j
	defb 098h,0d8h,06bh,090h,0e0h,06ch,098h,0e0h,021h,001h,078h,070h,002h,080h,070h,003h	; 2442  ..k..l..!.xp..p.
	defb 088h,070h,004h,090h,070h,005h,098h,070h,006h,0a0h,070h,007h,0a8h,070h,008h,078h	; 2452  .p..p..p..p..p.x
	defb 078h,009h,080h,078h,00ah,088h,078h,00bh,090h,078h,00ch,098h,078h,00dh,0a0h,078h	; 2462  x..x..x..x..x..x
	defb 00eh,0a8h,078h,00fh,078h,080h,010h,080h,080h,011h,088h,080h,012h,090h,080h,013h	; 2472  ..x.x...........
	defb 098h,080h,014h,0a0h,080h,015h,0a8h,080h,06dh,080h,0e0h,06eh,0a0h,0e0h,06fh,080h	; 2482  ........m..n..o.
	defb 0e8h,070h,088h,0e8h,071h,090h,0e8h,072h,098h,0e8h,073h,0a0h,0e8h,074h,080h,0f0h	; 2492  .p..q..r..s..t..
	defb 075h,088h,0f0h,076h,090h,0f0h,077h,098h,0f0h,078h,0a0h,0f0h,000h	; 24a2  u..v..w..x...

; ======================================================================
; CODIGO 0x24af..0x24c8  (25 bytes)
; ======================================================================


lee_pieza:		; A = caracter, DE = (x, y)
	ld a,(hl)			;24af   ; el caracter
	inc hl			;24b0
	ld e,(hl)			;24b1   ; E: y
	inc hl			;24b2
	ld d,(hl)			;24b3   ; D: x
	inc hl			;24b4
	ret			;24b5
pinta_car:		; el caracter A (8 x 8) de la fuente de la pagina 1 (32 por fila desde la fila 0xB0, 0x24DA) en (D, E) de la pagina 0
	push bc			;24b6   ; guarda...
	push hl			;24b7
	push de			;24b8
	call en_fuente_b		;24b9   ; en la fuente
	ld bc,00808h		;24bc   ; 8 x 8
	ld a,001h		;24bf   ; de la pagina 1 a la 0
	call 082ceh		;24c1   ; -> carg1 copia
	pop de			;24c4   ; ...y vuelve
	pop hl			;24c5
	pop bc			;24c6
	ret			;24c7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x24c8..0x24da  (18 bytes)
DATA_24C8:
	defb 0c5h,0e5h,0d5h,0cdh,0dah,024h,001h,008h,008h,03eh,005h,0cdh,0ceh,082h,0d1h,0e1h	; 24c8  .....$...>......
	defb 0c1h,0c9h	; 24d8

; ======================================================================
; CODIGO 0x24da..0x255d  (131 bytes)
; ======================================================================


en_fuente_b:		; H, L = donde esta el caracter A: 32 por fila, x = (A & 31) x 8, y = 0xB0 + (A / 32) x 8
	ld b,a			;24da   ; el caracter
	and 01fh		;24db   ; la columna...
	add a,a			;24dd   ; ...x 8...
	add a,a			;24de
	add a,a			;24df
	ld h,a			;24e0   ; ...es la x
	ld a,b			;24e1
	and 0e0h		;24e2   ; la fila...
	rrca			;24e4   ; ...x 8...
	rrca			;24e5
	add a,0b0h		;24e6   ; ...desde 0xB0
	ld l,a			;24e8   ; es la y
	ret			;24e9
raya_libre:		; orden LINE del VDP en la pagina 0 desde (H, L) con B = dx y C = dy (con signo), color A: el eje mayor y los sentidos en ARG
	ld e,000h		;24ea   ; la pagina 0
	and 00fh		;24ec   ; el color
	ld d,a			;24ee
	ld a,b			;24ef   ; dx
	rl b		;24f0   ; negativo?
	jr nc,L_24F8		;24f2
	set 4,d		;24f4   ; a la izquierda
	neg		;24f6   ; lo que mide
L_24F8:
	ld b,a			;24f8
	ld a,c			;24f9   ; dy
	rl c		;24fa   ; negativo?
	jr nc,L_2502		;24fc
	set 5,d		;24fe   ; hacia arriba
	neg		;2500   ; lo que mide
L_2502:
	ld c,a			;2502
	ld a,b			;2503   ; cual es mas largo?
	cp c			;2504
	jr z,rl_y		;2505
	jr c,rl_y		;2507
	ld a,d			;2509   ; x el mayor
	jr rl_manda		;250a
rl_y:		; y el mayor: se cambian y bit de eje
	ld a,c			;250c   ; el largo...
	ld c,b			;250d   ; ...y el corto
	ld b,a			;250e
	ld a,d			;250f
	or 080h		;2510   ; eje mayor y
rl_manda:		; los registros 36 a 46 del VDP y LINE
	push af			;2512
	push bc			;2513
	push de			;2514
	call 081a6h		;2515   ; -> carg1 espera_vdp
	pop de			;2518
	ld a,(0c02fh)		;2519   ; el puerto del VDP...
	inc a			;251c   ; ...+ 1
	ld c,a			;251d
	ld a,024h		;251e   ; desde R#36...
	di			;2520   ; sin interrupciones
	out (c),a		;2521
	ld a,091h		;2523   ; ...seguidos
	out (c),a		;2525
	inc c			;2527   ; al puerto 3
	inc c			;2528
	out (c),h		;2529   ; x
	xor a			;252b
	out (c),a		;252c
	out (c),l		;252e   ; y
	out (c),e		;2530   ; la pagina
	pop hl			;2532
	out (c),h		;2533   ; el largo
	xor a			;2535
	out (c),a		;2536
	out (c),l		;2538   ; el corto
	xor a			;253a
	out (c),a		;253b
	pop af			;253d   ; el color...
	ld d,a			;253e
	and 00fh		;253f
	out (c),a		;2541   ; ...R#44
	ld a,d			;2543   ; los sentidos...
	and 0b0h		;2544
	rra			;2546
	rra			;2547
	bit 5,a		;2548
	jr z,L_254D		;254a
	inc a			;254c
L_254D:
	and 00dh		;254d
	out (c),a		;254f   ; ...R#45
	ld a,070h		;2551   ; LINE
	out (c),a		;2553
	ei			;2555   ; con interrupciones
	ret			;2556
L_2557:
	ld a,(0c303h)		;2557
	call 0807eh		;255a   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x255d..0x256b  (14 bytes)
DATA_255D:
	defb 06bh,025h,0d1h,025h,051h,026h,0b5h,026h,011h,027h,080h,027h,0e5h,027h	; 255d  k%.%Q&.&.'.'.'

; ======================================================================
; CODIGO 0x256b..0x2571  (6 bytes)
; ======================================================================


L_256B:
	ld a,(0c302h)		;256b
	call 0807eh		;256e   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2571..0x2579  (8 bytes)
DATA_2571:
	defb 079h,025h,089h,025h,096h,025h,0bfh,025h	; 2571  y%.%.%.%

; ======================================================================
; CODIGO 0x2579..0x25d7  (94 bytes)
; ======================================================================


mo_abre:		; la ventana 0x2A4B
	xor a			;2579
	ld (0c311h),a		;257a   ; sin acabar
	ld ix,02a4bh		;257d   ; la ventana
	call ventana		;2581
aj_paso:		; 0xC302 + 1
	ld hl,0c302h		;2584
	inc (hl)			;2587
	ret			;2588
mo_se_abre:		; un paso de la ventana; abierta, la flecha en el motor
	call ventana_abre		;2589   ; un paso
	ld a,(0c312h)		;258c   ; abierta?
	and a			;258f
	ret z			;2590
	call L_2848		;2591   ; la flecha
	jr aj_paso		;2594
mo_mueve:		; arriba o abajo eligen V6 (0) o V8 (1) con su dibujo; un disparo cierra
	ld a,(0c007h)		;2596   ; un disparo?
	and 030h		;2599
	jr nz,aj_cierra		;259b
	ld a,(0c350h)		;259d   ; el motor...
	call arriba_abajo_01		;25a0   ; ...0 o 1
	ld hl,0c350h		;25a3
	cp (hl)			;25a6   ; cambio?
	ret z			;25a7
	ld (hl),a			;25a8   ; el nuevo
	call dibujo_motor		;25a9   ; su dibujo
	call L_2848		;25ac   ; la flecha
	ld a,010h		;25af   ; el sonido de mover
	call 09003h		;25b1   ; -> son1 entrada_pide
	ret			;25b4
aj_cierra:		; el sonido 0x12 y a cerrar la ventana
	ld a,012h		;25b5   ; el sonido 0x12
	call 09003h		;25b7   ; -> son1 entrada_pide
	call ventana_cierra		;25ba   ; a cerrar
	jr aj_paso		;25bd
mo_se_cierra:		; un paso de cerrar; cerrada, al ajuste 6 (TORQUE SETTING) desde su paso 0
	call ventana_borra		;25bf   ; un paso
	ld a,(0c312h)		;25c2   ; cerrada?
	and a			;25c5
	ret z			;25c6
	ld hl,0c303h		;25c7   ; el par...
	ld (hl),006h		;25ca
	xor a			;25cc   ; ...desde el principio
	ld (0c302h),a		;25cd
	ret			;25d0
L_25D1:
	ld a,(0c302h)		;25d1
	call 0807eh		;25d4   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x25d7..0x25df  (8 bytes)
DATA_25D7:
	defb 0dfh,025h,0efh,025h,0ffh,025h,043h,026h	; 25d7  .%.%.%C&

; ======================================================================
; CODIGO 0x25df..0x2657  (120 bytes)
; ======================================================================


ne_abre:		; los sprites de la barra y la ventana 0x2A5C
	xor a			;25df
	ld (0c311h),a		;25e0   ; sin acabar
	call sprites_neumatico		;25e3   ; los sprites
	ld ix,02a5ch		;25e6   ; la ventana
	call ventana		;25ea
	jr $-105		;25ed   ; y al paso siguiente
ne_se_abre:		; un paso; abierta, la barra y la flecha
	call ventana_abre		;25ef   ; un paso
	ld a,(0c312h)		;25f2   ; abierta?
	and a			;25f5
	ret z			;25f6
	call barra_dureza		;25f7   ; la barra
	call L_2859		;25fa   ; la flecha
	jr $-121		;25fd   ; y al paso siguiente
ne_mueve:		; arriba o abajo eligen SLICK (0) o RAIN (1), que vuelve la dureza a 4; izquierda o derecha la dureza (0 a 9); un disparo cierra
	ld a,(0c007h)		;25ff   ; un disparo?
	and 030h		;2602
	jr nz,ne_cierra		;2604
	ld a,(0c381h)		;2606
	call arriba_abajo_01		;2609
	ld hl,0c381h		;260c
	cp (hl)			;260f   ; cambio?
	jr z,ne_dureza		;2610
	ld (hl),a			;2612   ; el nuevo
	ld a,010h		;2613   ; el sonido de mover
	call 09003h		;2615   ; -> son1 entrada_pide
	ld a,004h		;2618   ; la dureza...
	ld (0c353h),a		;261a   ; ...a 4
ne_dureza:		; la flecha y la dureza con izquierda / derecha
	call L_2859		;261d   ; la flecha
	ld a,(0c353h)		;2620   ; la dureza...
	call izq_der_09		;2623   ; ...de 0 a 9
	ld hl,0c353h		;2626
	cp (hl)			;2629   ; cambio?
	jr z,ne_barra		;262a
	ld (hl),a			;262c   ; la nueva
	ld a,010h		;262d   ; el sonido de mover
	call 09003h		;262f   ; -> son1 entrada_pide
ne_barra:		; la barra
	call barra_dureza		;2632   ; pintada
	ret			;2635
ne_cierra:		; el sonido, a cerrar y la barra fuera
	ld a,012h		;2636   ; el sonido 0x12
	call 09003h		;2638   ; -> son1 entrada_pide
	call ventana_cierra		;263b   ; a cerrar
	call barra_fuera		;263e   ; la barra fuera
	jr $+97		;2641   ; y al paso siguiente
aj_se_cierra:		; un paso de cerrar; cerrada, el ajuste acabo (0xC311 = 1)
	call ventana_borra		;2643   ; un paso
	ld a,(0c312h)		;2646   ; cerrada?
	and a			;2649
	ret z			;264a
	ld a,001h		;264b   ; acabo
	ld (0c311h),a		;264d
	ret			;2650
L_2651:
	ld a,(0c302h)		;2651
	call 0807eh		;2654   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2657..0x265f  (8 bytes)
DATA_2657:
	defb 05fh,026h,06ch,026h,07ah,026h,0a7h,026h	; 2657  _&l&z&.&

; ======================================================================
; CODIGO 0x265f..0x26bb  (92 bytes)
; ======================================================================


su_abre:		; la ventana 0x2A6D
	xor a			;265f
	ld (0c311h),a		;2660   ; sin acabar
	ld ix,02a6dh		;2663   ; la ventana
	call ventana		;2667
	jr aj_paso2		;266a
su_se_abre:		; un paso; abierta, la barra de 8 trozos encendida hasta la dureza
	call ventana_abre		;266c   ; un paso
	ld a,(0c312h)		;266f   ; abierta?
	and a			;2672
	ret z			;2673
	call barra_susp		;2674   ; la barra
	jp aj_paso2		;2677
su_mueve:		; izquierda o derecha la dureza (0 a 7): al bajar se apaga el trozo de arriba, al subir se enciende el nuevo; un disparo cierra
	ld a,(0c007h)		;267a   ; un disparo?
	and 030h		;267d
	jr nz,su_cierra		;267f
	ld a,(0c355h)		;2681   ; la dureza...
	call izq_der_07		;2684   ; ...de 0 a 7
	ld hl,0c355h		;2687
	cp (hl)			;268a   ; cambio?
	ret z			;268b
	ld (hl),a			;268c   ; la nueva
	push af			;268d
	ld a,010h		;268e   ; el sonido de mover
	call 09003h		;2690   ; -> son1 entrada_pide
	pop af			;2693
	jp c,trozo_apaga		;2694   ; bajo: apaga uno
	jp trozo_enciende		;2697   ; subio: enciende uno
su_cierra:		; el sonido y a cerrar
	ld a,012h		;269a   ; el sonido 0x12
	call 09003h		;269c   ; -> son1 entrada_pide
	call ventana_cierra		;269f   ; a cerrar
aj_paso2:		; 0xC302 + 1
	ld hl,0c302h		;26a2
	inc (hl)			;26a5
	ret			;26a6
su_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;26a7   ; un paso
	ld a,(0c312h)		;26aa   ; cerrada?
	and a			;26ad
	ret z			;26ae
	ld a,001h		;26af   ; acabo
	ld (0c311h),a		;26b1
	ret			;26b4
L_26B5:
	ld a,(0c302h)		;26b5
	call 0807eh		;26b8   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x26bb..0x26c3  (8 bytes)
DATA_26BB:
	defb 0c3h,026h,0d0h,026h,0ddh,026h,003h,027h	; 26bb  .&.&.&.'

; ======================================================================
; CODIGO 0x26c3..0x2717  (84 bytes)
; ======================================================================


fr_abre:		; la ventana 0x2A76
	xor a			;26c3
	ld (0c311h),a		;26c4   ; sin acabar
	ld ix,02a76h		;26c7   ; la ventana
	call ventana		;26cb
	jr $-44		;26ce
fr_se_abre:		; un paso; abierta, la flecha
	call ventana_abre		;26d0   ; un paso
	ld a,(0c312h)		;26d3   ; abierta?
	and a			;26d6
	ret z			;26d7
	call flecha_frenos		;26d8   ; la flecha
	jr $-57		;26db
fr_mueve:		; arriba o abajo eligen la curva de los frenos (0 a 2); un disparo cierra
	ld a,(0c007h)		;26dd   ; un disparo?
	and 030h		;26e0
	jr nz,fr_cierra		;26e2
	ld a,(0c356h)		;26e4   ; los frenos...
	call arriba_abajo_02		;26e7   ; ...de 0 a 2
	ld hl,0c356h		;26ea
	cp (hl)			;26ed   ; cambio?
	ret z			;26ee
	ld (hl),a			;26ef   ; el nuevo
	call flecha_frenos		;26f0   ; la flecha
	ld a,010h		;26f3   ; el sonido de mover
	call 09003h		;26f5   ; -> son1 entrada_pide
	ret			;26f8
fr_cierra:		; el sonido y a cerrar
	ld a,012h		;26f9   ; el sonido 0x12
	call 09003h		;26fb   ; -> son1 entrada_pide
	call ventana_cierra		;26fe   ; a cerrar
	jr $-95		;2701
fr_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;2703   ; un paso
	ld a,(0c312h)		;2706   ; cerrada?
	and a			;2709
	ret z			;270a
	ld a,001h		;270b   ; acabo
	ld (0c311h),a		;270d
	ret			;2710
L_2711:
	ld a,(0c302h)		;2711
	call 0807eh		;2714   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2717..0x271f  (8 bytes)
DATA_2717:
	defb 01fh,027h,02ch,027h,039h,027h,072h,027h	; 2717  .','9'r'

; ======================================================================
; CODIGO 0x271f..0x2786  (103 bytes)
; ======================================================================


ca_abre:		; la ventana 0x2A87
	xor a			;271f
	ld (0c311h),a		;2720   ; sin acabar
	ld ix,02a87h		;2723   ; la ventana
	call ventana		;2727
	jr $+127		;272a
ca_se_abre:		; un paso; abierta, las dos flechas
	call ventana_abre		;272c   ; un paso
	ld a,(0c312h)		;272f   ; abierta?
	and a			;2732
	ret z			;2733
	call flechas_cambio		;2734   ; las flechas
	jr $+114		;2737
ca_mueve:		; izquierda o derecha eligen MANUAL o AUTOMATIC; arriba o abajo las marchas (HI GEAR, BALANCED, LOW GEAR); un disparo cierra
	ld a,(0c007h)		;2739   ; un disparo?
	and 030h		;273c
	jr nz,ca_cierra		;273e
	ld a,(0c100h)		;2740
	call izq_der_01		;2743
	ld hl,0c100h		;2746
	cp (hl)			;2749   ; cambio?
	jr z,ca_marchas		;274a
	ld (hl),a			;274c   ; el nuevo
	ld a,010h		;274d   ; el sonido de mover
	call 09003h		;274f   ; -> son1 entrada_pide
ca_marchas:		; las marchas con arriba / abajo
	ld a,(0c358h)		;2752   ; las marchas...
	call arriba_abajo_02		;2755   ; ...de 0 a 2
	ld hl,0c358h		;2758
	cp (hl)			;275b   ; cambio?
	jr z,ca_flechas		;275c
	ld (hl),a			;275e   ; las nuevas
	ld a,010h		;275f   ; el sonido de mover
	call 09003h		;2761   ; -> son1 entrada_pide
ca_flechas:		; las dos flechas
	call flechas_cambio		;2764   ; pintadas
	ret			;2767
ca_cierra:		; el sonido y a cerrar
	ld a,012h		;2768   ; el sonido 0x12
	call 09003h		;276a   ; -> son1 entrada_pide
	call ventana_cierra		;276d   ; a cerrar
	jr $+57		;2770
ca_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;2772   ; un paso
	ld a,(0c312h)		;2775   ; cerrada?
	and a			;2778
	ret z			;2779
	ld a,001h		;277a   ; acabo
	ld (0c311h),a		;277c
	ret			;277f
L_2780:
	ld a,(0c302h)		;2780
	call 0807eh		;2783   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2786..0x278e  (8 bytes)
DATA_2786:
	defb 08eh,027h,09eh,027h,0aeh,027h,0d7h,027h	; 2786  .'.'.'.'

; ======================================================================
; CODIGO 0x278e..0x27eb  (93 bytes)
; ======================================================================


al_abre:		; los sprites del aleron y la ventana 0x2A98
	xor a			;278e
	ld (0c311h),a		;278f   ; sin acabar
	call sprites_aleron		;2792   ; los sprites
	ld ix,02a98h		;2795   ; la ventana
	call ventana		;2799
	jr aj_paso3		;279c
al_se_abre:		; un paso; abierta, el aleron
	call ventana_abre		;279e   ; un paso
	ld a,(0c312h)		;27a1   ; abierta?
	and a			;27a4
	ret z			;27a5
	call dibujo_aleron		;27a6   ; el aleron
aj_paso3:		; 0xC302 + 1
	ld hl,0c302h		;27a9
	inc (hl)			;27ac
	ret			;27ad
al_mueve:		; izquierda o derecha la carga (0 a 7) con su dibujo; un disparo cierra
	ld a,(0c007h)		;27ae   ; un disparo?
	and 030h		;27b1
	jr nz,al_cierra		;27b3
	ld a,(0c357h)		;27b5   ; la carga...
	call izq_der_07		;27b8   ; ...de 0 a 7
	ld hl,0c357h		;27bb
	cp (hl)			;27be   ; cambio?
	ret z			;27bf
	ld (hl),a			;27c0   ; la nueva
	call dibujo_aleron		;27c1   ; su dibujo
	ld a,010h		;27c4   ; el sonido de mover
	call 09003h		;27c6   ; -> son1 entrada_pide
	ret			;27c9
al_cierra:		; el sonido, a cerrar y los sprites fuera
	ld a,012h		;27ca   ; el sonido 0x12
	call 09003h		;27cc   ; -> son1 entrada_pide
	call ventana_cierra		;27cf   ; a cerrar
	call aleron_fuera		;27d2   ; los sprites fuera
	jr aj_paso3		;27d5
al_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;27d7   ; un paso
	ld a,(0c312h)		;27da   ; cerrada?
	and a			;27dd
	ret z			;27de
	ld a,001h		;27df   ; acabo
	ld (0c311h),a		;27e1
	ret			;27e4
L_27E5:
	ld a,(0c302h)		;27e5
	call 0807eh		;27e8   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x27eb..0x27f3  (8 bytes)
DATA_27EB:
	defb 0f3h,027h,000h,028h,010h,028h,03ah,028h	; 27eb  .'.(.(:(

; ======================================================================
; CODIGO 0x27f3..0x2855  (98 bytes)
; ======================================================================


pa_abre:		; la ventana 0x2AA1
	xor a			;27f3
	ld (0c311h),a		;27f4   ; sin acabar
	ld ix,02aa1h		;27f7   ; la ventana
	call ventana		;27fb
	jr $-85		;27fe
pa_se_abre:		; un paso; abierta, la curva y la flecha
	call ventana_abre		;2800   ; un paso
	ld a,(0c312h)		;2803   ; abierta?
	and a			;2806
	ret z			;2807
	call curva		;2808   ; la curva
	call flecha_par		;280b   ; la flecha
	jr $-101		;280e
pa_mueve:		; arriba o abajo el par (0 a 3, arriba sube) con su curva; un disparo cierra
	ld a,(0c007h)		;2810   ; un disparo?
	and 030h		;2813
	jr nz,pa_cierra		;2815
	ld a,(0c359h)		;2817   ; el par...
	call arriba_abajo_03		;281a   ; ...de 0 a 3
	ld hl,0c359h		;281d
	cp (hl)			;2820   ; cambio?
	ret z			;2821
	ld (hl),a			;2822   ; el nuevo
	call curva		;2823   ; la curva
	call flecha_par		;2826   ; la flecha
	ld a,010h		;2829   ; el sonido de mover
	call 09003h		;282b   ; -> son1 entrada_pide
	ret			;282e
pa_cierra:		; el sonido y a cerrar
	ld a,012h		;282f   ; el sonido 0x12
	call 09003h		;2831   ; -> son1 entrada_pide
	call ventana_cierra		;2834   ; a cerrar
	jp aj_paso3		;2837
pa_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;283a   ; un paso
	ld a,(0c312h)		;283d   ; cerrada?
	and a			;2840
	ret z			;2841
	ld a,001h		;2842   ; acabo
	ld (0c311h),a		;2844
	ret			;2847
L_2848:
	ld a,(0c350h)		;2848
	ld hl,02855h		;284b
	call 0806bh		;284e   ; -> carg1 palabra_tabla
	ld (0c78ch),hl		;2851
	ret			;2854

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2855..0x2859  (4 bytes)
DATA_2855:
	defb 01dh,070h,03dh,070h	; 2855

; ======================================================================
; CODIGO 0x2859..0x2866  (13 bytes)
; ======================================================================


L_2859:
	ld a,(0c381h)		;2859
	ld hl,02866h		;285c
	call 0806bh		;285f   ; -> carg1 palabra_tabla
	ld (0c78ch),hl		;2862
	ret			;2865

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2866..0x286a  (4 bytes)
DATA_2866:
	defb 015h,070h,035h,070h	; 2866

; ======================================================================
; CODIGO 0x286a..0x28cc  (98 bytes)
; ======================================================================


barra_dureza:		; la barra de la dureza con los sprites 23 a 27, como en el Game Disk A, y el tipo de neumatico va en 0xC381 (tambien en ne_mueve y flecha_neum), no en 0xC352
	ld a,(0c381h)		;286a   ; 0xC381, no 0xC352
	and a			;286d
	ld a,020h		;286e   ; y 0x20
	jr z,bd_barra		;2870
	ld a,040h		;2872   ; o 0x40
bd_barra:		; los cinco sprites a esa y, y sus dibujos por la dureza
	ld hl,0c7dch		;2874   ; el sprite 23...
	ld b,005h		;2877   ; ...cinco
	call byte_sprites		;2879
	ld hl,0c353h		;287c   ; la dureza...
	xor a			;287f
	ld b,(hl)			;2880   ; ...entre 2 son los llenos...
	srl b		;2881
	rl a		;2883   ; ...y el resto el de la mitad
	add a,008h		;2885   ; el del medio: 0x20 o 0x24
	add a,a			;2887
	add a,a			;2888
	ld c,a			;2889
	ld a,004h		;288a   ; los vacios...
	sub b			;288c   ; ...4 - llenos
	ld d,a			;288d
	ld hl,0c7deh		;288e   ; desde el sprite 23
	ld a,b			;2891   ; ninguno lleno?
	and a			;2892
	jr z,bd_mitad		;2893
	ld a,024h		;2895   ; los llenos: 0x24
	push de			;2897
	call byte_sprites		;2898
	pop de			;289b
bd_mitad:		; el trozo de la mitad y los vacios (dibujo 0xFC)
	ld (hl),c			;289c   ; el de la mitad
	inc hl			;289d   ; el sprite siguiente
	inc hl			;289e
	inc hl			;289f
	inc hl			;28a0
	ld b,d			;28a1   ; los vacios
	ld a,b			;28a2
	and a			;28a3   ; ninguno?
	ret z			;28a4
	ld a,0fch		;28a5   ; dibujo 0xFC
byte_sprites:		; el byte A en B sprites seguidos desde HL (su y o su dibujo)
	push bc			;28a7
ds_uno:		; uno
	ld (hl),a			;28a8   ; el byte
	inc hl			;28a9   ; cuatro bytes...
	inc hl			;28aa
	inc hl			;28ab
	inc hl			;28ac
	djnz ds_uno		;28ad   ; ...cada uno
	pop bc			;28af
	ret			;28b0
barra_fuera:		; los sprites 23 a 27 fuera de la vista
	ld hl,0c7dch		;28b1   ; desde el 23...
	ld b,005h		;28b4   ; ...cinco
sprites_fuera_b:		; B sprites desde HL fuera de la vista
	ld (hl),0e0h		;28b6   ; y 0xE0
	inc hl			;28b8   ; cuatro bytes...
	inc hl			;28b9
	inc hl			;28ba
	inc hl			;28bb
	djnz sprites_fuera_b		;28bc   ; ...cada uno
	ret			;28be
flecha_frenos:		; el sprite 3 en la curva de los frenos (tabla 0x28CC)
	ld a,(0c356h)		;28bf   ; los frenos
	ld hl,028cch		;28c2   ; su (y, x)
	call 0806bh		;28c5   ; -> carg1 palabra_tabla
	ld (0c78ch),hl		;28c8   ; al sprite 3
	ret			;28cb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x28cc..0x28d2  (6 bytes)
DATA_28CC:
	defb 01dh,070h,02dh,070h,03dh,070h	; 28cc

; ======================================================================
; CODIGO 0x28d2..0x291c  (74 bytes)
; ======================================================================


barra_susp:		; la barra de la suspension: los trozos 0 a la dureza encendidos
	ld a,(0c355h)		;28d2   ; la dureza
	ld b,a			;28d5   ; dureza + 1 trozos
	inc b			;28d6
	xor a			;28d7   ; desde el 0
bs_uno:		; uno
	push bc			;28d8
	push af			;28d9
	call trozo		;28da   ; encendido
	pop af			;28dd
	pop bc			;28de
	inc a			;28df   ; el siguiente
	djnz bs_uno		;28e0
	ret			;28e2
trozo_apaga:		; el trozo de encima de la dureza, apagado: de la tabla 0x291C, copiado de (0xA8, 0x50) o (0xB8, 0x50) de la pagina 3
	ld a,(0c355h)		;28e3   ; la dureza...
	inc a			;28e6   ; ...el de encima
	ld hl,0291ch		;28e7
	call tabla3_b		;28ea   ; su sitio y su tipo
	ex de,hl			;28ed   ; a donde
	and a			;28ee   ; el tipo
	ld hl,0a850h		;28ef   ; apagado (0xA8, 0x50)
	jr z,L_28F7		;28f2
	ld hl,0b850h		;28f4   ; o (0xB8, 0x50)
L_28F7:
	ld bc,00815h		;28f7   ; 8 x 0x15
	ld a,007h		;28fa   ; de la pagina 3 a la 1
	call 082ceh		;28fc   ; -> carg1 copia
	ret			;28ff
trozo_enciende:		; el trozo de la dureza, encendido
	ld a,(0c355h)		;2900   ; la dureza
trozo:		; el trozo A encendido: de (0xA0, 0x50) o (0xB0, 0x50) de la pagina 3 a su sitio
	ld hl,0291ch		;2903   ; la tabla
	call tabla3_b		;2906   ; su sitio y su tipo
	ex de,hl			;2909   ; a donde
	and a			;290a   ; el tipo
	ld hl,0a050h		;290b   ; encendido (0xA0, 0x50)
	jr z,L_2913		;290e
	ld hl,0b050h		;2910   ; o (0xB0, 0x50)
L_2913:
	ld bc,00815h		;2913   ; 8 x 0x15
	ld a,007h		;2916   ; de la pagina 3 a la 1
	call 082ceh		;2918   ; -> carg1 copia
	ret			;291b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x291c..0x2934  (24 bytes)
DATA_291C:
	defb 001h,033h,02dh,001h,033h,037h,001h,033h,041h,000h,033h,04dh,000h,033h,057h,000h	; 291c  .3-.37.3A.3M.3W.
	defb 033h,061h,000h,033h,06bh,000h,033h,074h	; 292c  3a.3k.3t

; ======================================================================
; CODIGO 0x2934..0x295a  (38 bytes)
; ======================================================================


tabla3_b:		; A = byte 0 y HL = palabra de la entrada A (de 3 bytes) de la tabla HL
	ld b,a			;2934   ; A...
	add a,a			;2935   ; ...x 3
	add a,b			;2936
	call 08074h		;2937   ; -> carg1 suma_hl
	ld a,(hl)			;293a   ; el byte
	inc hl			;293b
	ld e,(hl)			;293c   ; la palabra...
	inc hl			;293d
	ld d,(hl)			;293e
	ex de,hl			;293f   ; ...en HL
	ret			;2940
flechas_cambio:		; el sprite 4 en las marchas (tabla 0x295A) y el 31 en manual o automatico; en el disco de apertura manual o automatico va en 0xC100 (tambien en ca_mueve), no en 0xC35A
	ld a,(0c358h)		;2941   ; las marchas
	ld hl,0295ah		;2944   ; su (y, x)
	call 0806bh		;2947   ; -> carg1 palabra_tabla
	ld (0c790h),hl		;294a   ; al sprite 4
	ld a,(0c100h)		;294d   ; 0xC100, no 0xC35A
	ld hl,02960h		;2950   ; su (y, x)
	call 0806bh		;2953   ; -> carg1 palabra_tabla
	ld (0c7fch),hl		;2956   ; al sprite 31
	ret			;2959

; ----------------------------------------------------------------------
; DATOS sin identificar  0x295a..0x2964  (10 bytes)
DATA_295A:
	defb 030h,072h,03ch,072h,048h,072h,018h,0cch,018h,084h	; 295a  0r<rHr....

; ======================================================================
; CODIGO 0x2964..0x2982  (30 bytes)
; ======================================================================


dibujo_aleron:		; el aleron segun la carga: los colores, los dibujos de dos sprites y los de otros cuatro
	call al_colores		;2964   ; los colores
	call al_dos		;2967   ; dos dibujos
	call al_cuatro		;296a   ; cuatro dibujos
	ret			;296d
al_dos:		; el dibujo de los sprites 25 y 26: la pareja de la tabla 0x2982[carga]
	ld a,(0c357h)		;296e   ; la carga
	ld hl,02982h		;2971   ; su pareja
	call 0806bh		;2974   ; -> carg1 palabra_tabla
	ld de,0c7e6h		;2977   ; el sprite 25
	ex de,hl			;297a
	ld (hl),e			;297b   ; su dibujo
	inc hl			;297c   ; el 26
	inc hl			;297d
	inc hl			;297e
	inc hl			;297f
	ld (hl),d			;2980   ; su dibujo
	ret			;2981

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2982..0x2992  (16 bytes)
DATA_2982:
	defb 028h,0ffh,02ch,0ffh,030h,0ffh,030h,034h,030h,038h,030h,03ch,030h,040h,030h,044h	; 2982  (.,.0.04080<0@0D

; ======================================================================
; CODIGO 0x2992..0x29d5  (67 bytes)
; ======================================================================


al_colores:		; los sprites 23 y 24 en el color 0x40 y, segun la carga, las primeras carga x 3 + 3 lineas (una mas con la 7) en 0x4A
	ld hl,07570h		;2992   ; los colores de los sprites 23 y 24...
	ld bc,00020h		;2995   ; ...32 lineas...
	ld a,040h		;2998   ; ...0x40
	call 08bf1h		;299a   ; -> carg1 rellena_vram
	ld a,(0c357h)		;299d   ; la carga...
	ld b,a			;29a0
	add a,a			;29a1   ; ...x 3...
	add a,b			;29a2
	add a,003h		;29a3   ; ...+ 3
	ld c,a			;29a5
	ld b,000h		;29a6
	ld a,(0c357h)		;29a8   ; la 7?
	cp 007h		;29ab
	jr nz,L_29B0		;29ad
	inc c			;29af   ; una mas
L_29B0:
	ld hl,07570h		;29b0   ; desde la primera...
	ld a,04ah		;29b3   ; ...0x4A
	call 08bf1h		;29b5   ; -> carg1 rellena_vram
	ret			;29b8
al_cuatro:		; los dibujos de los sprites 27 a 30: los cuatro bytes de 0x29D5 + carga x 4
	ld a,(0c357h)		;29b9   ; la carga...
	add a,a			;29bc   ; ...x 4
	add a,a			;29bd
	ld hl,029d5h		;29be   ; en la tabla
	call 08074h		;29c1   ; -> carg1 suma_hl
	ld de,0c7eeh		;29c4   ; el dibujo del sprite 27
	ld b,004h		;29c7   ; cuatro
ac_uno:		; uno
	ld a,(hl)			;29c9   ; el dibujo
	ex de,hl			;29ca
	ld (hl),a			;29cb   ; al sprite
	ex de,hl			;29cc
	inc hl			;29cd
	inc de			;29ce   ; el siguiente
	inc de			;29cf
	inc de			;29d0
	inc de			;29d1
	djnz ac_uno		;29d2
	ret			;29d4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x29d5..0x29f5  (32 bytes)
DATA_29D5:
	defb 048h,0ffh,0ffh,0ffh,04ch,0ffh,0ffh,0ffh,04ch,048h,0ffh,0ffh,04ch,04ch,0ffh,0ffh	; 29d5  H...L...LH..LL..
	defb 04ch,04ch,048h,0ffh,04ch,04ch,04ch,0ffh,04ch,04ch,04ch,048h,04ch,04ch,04ch,04ch	; 29e5  LLH.LLL.LLLHLLLL

; ======================================================================
; CODIGO 0x29f5..0x2a2d  (56 bytes)
; ======================================================================


aleron_fuera:		; los sprites 23 a 30 fuera de la vista
	ld hl,0c7dch		;29f5   ; desde el 23...
	ld b,008h		;29f8   ; ...ocho
	jp sprites_fuera_b		;29fa
curva_carrera:		; la curva del motor para la carrera: los 128 bytes de 0x2CDE + ((tipo x 2 + motor) x 4 + par) x 128 a 0xC200
	ld a,(0c351h)		;29fd   ; el tipo...
	add a,a			;2a00   ; ...x 2...
	ld hl,0c350h		;2a01
	add a,(hl)			;2a04   ; ...+ el motor...
	add a,a			;2a05   ; ...x 4
	add a,a			;2a06
	ld b,a			;2a07
	ld a,(0c359h)		;2a08   ; + el par
	add a,b			;2a0b
	ld l,000h		;2a0c   ; por 128...
	srl a		;2a0e
	rr l		;2a10
	ld h,a			;2a12   ; ...en HL
	ld de,02cdeh		;2a13   ; desde 0x2CDE
	add hl,de			;2a16
	ld de,0c200h		;2a17   ; a 0xC200...
	ld bc,00080h		;2a1a   ; ...128 bytes
	ldir		;2a1d
	ret			;2a1f
flecha_par:		; el sprite 3 en el par (tabla 0x2A2D)
	ld a,(0c359h)		;2a20   ; el par
	ld hl,02a2dh		;2a23   ; su (y, x)
	call 0806bh		;2a26   ; -> carg1 palabra_tabla
	ld (0c78ch),hl		;2a29   ; al sprite 3
	ret			;2a2c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2a2d..0x2a35  (8 bytes)
DATA_2A2D:
	defb 025h,07bh,02ch,07bh,035h,07bh,03ch,07bh	; 2a2d  %{,{5{<{

; ======================================================================
; CODIGO 0x2a35..0x2a4b  (22 bytes)
; ======================================================================


curva:		; borra el cuadro y pinta la curva del par
	call borra_curva		;2a35   ; borrado
	call pinta_curva		;2a38   ; la curva
	ret			;2a3b
borra_curva:		; copia el fondo de (0x30, 0xB7) de la pagina 3 a (0x90, 0x20) de la 0: 0x61 x 0x30
	ld hl,030b7h		;2a3c   ; desde (0x30, 0xB7)...
	ld de,09020h		;2a3f   ; ...a (0x90, 0x20)...
	ld bc,06130h		;2a42   ; ...0x61 x 0x30...
	ld a,003h		;2a45   ; ...de la pagina 3 a la 0
	call 082ceh		;2a47   ; -> carg1 copia
	ret			;2a4a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2a4b..0x2aaa  (95 bytes)
DATA_2A4B:
	defb 002h,000h,0a0h,050h,050h,002h,009h,060h,000h,050h,0a0h,050h,048h,002h,009h,0b0h	; 2a4b  ...PP..`.P.PH...
	defb 000h,002h,000h,000h,050h,04ch,002h,009h,0b4h,000h,000h,04ch,050h,04ch,002h,009h	; 2a5b  ....PL.....LPL..
	defb 000h,001h,001h,050h,000h,050h,098h,002h,009h,008h,001h,002h,0a0h,000h,050h,050h	; 2a6b  ...P.P........PP
	defb 002h,009h,060h,001h,0a0h,050h,050h,048h,002h,009h,0b0h,001h,002h,000h,000h,050h	; 2a7b  ..`..PPH.......P
	defb 04ch,003h,009h,0b4h,001h,000h,04ch,050h,04ch,003h,009h,000h,000h,001h,050h,000h	; 2a8b  L.....LPL.....P.
	defb 050h,098h,003h,009h,008h,000h,001h,0a0h,000h,050h,098h,003h,009h,060h,000h	; 2a9b  P........P...`.

; ======================================================================
; CODIGO 0x2aaa..0x2ae4  (58 bytes)
; ======================================================================


pinta_curva:		; las rayas de la curva (tipo x 2 + motor) x 4 + par de la tabla 0x2AE4: el primer punto y luego (y, x) hasta un 0xFF, en color 10
	ld a,(0c351h)		;2aaa   ; el tipo...
	add a,a			;2aad   ; ...x 2...
	ld hl,0c350h		;2aae
	add a,(hl)			;2ab1   ; ...+ el motor...
	add a,a			;2ab2   ; ...x 4
	add a,a			;2ab3
	ld b,a			;2ab4
	ld a,(0c359h)		;2ab5   ; + el par
	add a,b			;2ab8
	ld hl,02ae4h		;2ab9   ; su lista
	call 0806bh		;2abc   ; -> carg1 palabra_tabla
	ld e,(hl)			;2abf   ; E: y
	inc hl			;2ac0
	ld d,(hl)			;2ac1   ; D: x
	inc hl			;2ac2
pc_raya:		; hasta el punto siguiente
	ld a,(hl)			;2ac3   ; y
	ld c,a			;2ac4
	inc a			;2ac5   ; 0xFF: fin
	ret z			;2ac6
	inc hl			;2ac7
	ld b,(hl)			;2ac8   ; x
	inc hl			;2ac9
	push hl			;2aca
	ex de,hl			;2acb   ; desde el de antes...
	ld d,b			;2acc   ; ...al nuevo
	ld e,c			;2acd
	push de			;2ace
	push hl			;2acf
	call diferencia		;2ad0   ; dx y dy
	pop hl			;2ad3
	ld a,002h		;2ad4
	call raya_libre		;2ad6   ; la raya
	pop de			;2ad9
	pop hl			;2ada
	jr pc_raya		;2adb
diferencia:		; B = D - H y C = E - L
	ld a,d			;2add   ; dx
	sub h			;2ade
	ld b,a			;2adf
	ld a,e			;2ae0   ; dy
	sub l			;2ae1
	ld c,a			;2ae2
	ret			;2ae3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2ae4..0x34de  (2554 bytes)
DATA_2AE4:
	defb 004h,02bh,01fh,02bh,038h,02bh,053h,02bh,072h,02bh,08dh,02bh,0aah,02bh,0c5h,02bh	; 2ae4  .+.+8+S+r+.+.+.+
	defb 0e6h,02bh,005h,02ch,026h,02ch,049h,02ch,06eh,02ch,083h,02ch,09eh,02ch,0bdh,02ch	; 2af4  .+.,&,I,n,.,.,.,
	defb 045h,090h,045h,098h,043h,0a0h,03eh,0a8h,038h,0aeh,035h,0b1h,034h,0b4h,02bh,0cdh	; 2b04  E.E.C.>.8.5.4.+.
	defb 02bh,0d2h,02ch,0d4h,02fh,0d8h,030h,0dbh,033h,0e1h,0ffh,046h,090h,046h,098h,045h	; 2b14  +.,./.0.3..F.F.E
	defb 0a0h,041h,0a8h,03ah,0b0h,031h,0b9h,030h,0bah,029h,0cfh,029h,0d3h,02ch,0dah,02eh	; 2b24  .A.:.1.0.).).,..
	defb 0dch,033h,0e2h,0ffh,046h,090h,046h,098h,045h,0a0h,043h,0a8h,03fh,0b0h,036h,0b8h	; 2b34  .3..F.F.E.C.?.6.
	defb 02fh,0beh,02eh,0c0h,027h,0d0h,027h,0d4h,028h,0d7h,02ah,0dbh,033h,0e2h,0ffh,047h	; 2b44  /...'.'.(.*.3..G
	defb 090h,047h,098h,046h,0a0h,045h,0a8h,042h,0b0h,03dh,0b8h,039h,0bbh,02ah,0c6h,027h	; 2b54  .G.F.E.B.=.9.*.'
	defb 0cbh,025h,0d0h,025h,0d3h,026h,0d6h,029h,0dbh,02bh,0deh,033h,0e4h,0ffh,049h,090h	; 2b64  .%.%.&.).+.3..I.
	defb 047h,098h,045h,0a0h,041h,0a8h,03ch,0b0h,037h,0b8h,034h,0c2h,032h,0c8h,02eh,0d0h	; 2b74  G.E.A.<.7.4.2...
	defb 02ch,0d5h,02ch,0dch,02dh,0dfh,035h,0e9h,0ffh,04ah,090h,049h,098h,047h,0a0h,044h	; 2b84  ,.,.-.5..J.I.G.D
	defb 0a8h,040h,0b0h,03ah,0b6h,038h,0bah,035h,0bch,033h,0c0h,02ah,0d8h,02ah,0dah,02bh	; 2b94  .@.:.8.5.3.*.*.+
	defb 0dch,02ch,0dfh,034h,0e9h,0ffh,04ah,090h,04ah,098h,049h,0a0h,047h,0a8h,044h,0b0h	; 2ba4  .,.4..J.J.I.G.D.
	defb 03dh,0b8h,038h,0c0h,02fh,0cch,029h,0d8h,029h,0dbh,02ah,0dfh,02dh,0e3h,034h,0e9h	; 2bb4  =.8./.).).*.-.4.
	defb 0ffh,04ah,090h,04ah,098h,049h,0a0h,048h,0a8h,046h,0b0h,043h,0b8h,03eh,0c0h,03ah	; 2bc4  .J.J.I.H.F.C.>.:
	defb 0c4h,036h,0c8h,02ch,0d0h,028h,0d5h,027h,0d9h,028h,0ddh,029h,0dfh,02ch,0e4h,035h	; 2bd4  .6.,.(.'.(.).,.5
	defb 0ebh,0ffh,04dh,090h,04dh,098h,04ch,0a0h,04ah,0a8h,048h,0b0h,044h,0b8h,03eh,0c0h	; 2be4  ..M.M.L.J.H.D.>.
	defb 036h,0c8h,035h,0cah,02fh,0d5h,02ah,0dfh,02ah,0e1h,02bh,0e4h,02eh,0e8h,033h,0edh	; 2bf4  6.5./.*.*.+...3.
	defb 0ffh,04dh,090h,04dh,098h,04ch,0a0h,04bh,0a8h,049h,0b0h,046h,0b8h,041h,0c0h,03ah	; 2c04  .M.M.L.K.I.F.A.:
	defb 0c8h,033h,0d0h,030h,0d2h,02eh,0d5h,029h,0deh,028h,0e0h,028h,0e2h,029h,0e5h,02fh	; 2c14  .3.0...).(.(.)./
	defb 0eah,0ffh,04dh,090h,04dh,098h,04ch,0a0h,04bh,0a8h,04ah,0b0h,047h,0b8h,044h,0c0h	; 2c24  ..M.M.L.K.J.G.D.
	defb 03fh,0c8h,037h,0d0h,034h,0d3h,02ah,0d8h,027h,0dbh,025h,0e0h,024h,0e2h,024h,0e3h	; 2c34  ?.7.4.*.'.%.$.$.
	defb 027h,0e7h,02eh,0eah,0ffh,04dh,090h,04dh,098h,04ch,0a0h,04bh,0a8h,04ah,0b0h,048h	; 2c44  '....M.M.L.K.J.H
	defb 0b8h,046h,0c0h,042h,0c8h,03fh,0cch,03ah,0d1h,02fh,0d8h,028h,0dbh,025h,0deh,023h	; 2c54  .F.B.?.:./.(.%.#
	defb 0e2h,023h,0e3h,024h,0e7h,028h,0eah,031h,0eeh,0ffh,04dh,090h,04dh,098h,04bh,0a0h	; 2c64  .#.$.(.1..M.M.K.
	defb 048h,0a8h,044h,0b0h,036h,0c0h,02ch,0dch,02ch,0e0h,02eh,0e4h,035h,0ebh,0ffh,04dh	; 2c74  H.D.6.,.,...5..M
	defb 090h,04dh,098h,04ch,0a0h,04ah,0a8h,046h,0b0h,041h,0b8h,038h,0c4h,030h,0cch,02fh	; 2c84  .M.L.J.F.A.8.0./
	defb 0cfh,02ah,0ddh,02ah,0dfh,02bh,0e3h,033h,0e9h,0ffh,04dh,090h,04dh,098h,04ch,0a0h	; 2c94  .*.*.+.3..M.M.L.
	defb 04ah,0a8h,048h,0b0h,045h,0b8h,040h,0c0h,03ah,0c8h,037h,0cah,02dh,0d5h,02ah,0d8h	; 2ca4  J.H.E.@.:.7.-.*.
	defb 028h,0ddh,029h,0e1h,02ch,0e6h,033h,0ebh,0ffh,04dh,090h,04dh,098h,04ch,0a0h,04ch	; 2cb4  (.).,.3..M.M.L.L
	defb 0a8h,04ah,0b0h,048h,0b8h,045h,0c0h,03fh,0c8h,038h,0d0h,032h,0d4h,028h,0dbh,026h	; 2cc4  .J.H.E.?.8.2.(.&
	defb 0deh,026h,0e1h,028h,0e4h,02bh,0e7h,033h,0eah,0ffh,030h,030h,030h,030h,030h,030h	; 2cd4  .&.(.+.3..000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,060h,060h,060h,060h,060h,060h	; 2ce4  0000000000``````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,080h,080h,080h,080h,080h,080h	; 2cf4  ``````````......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 2d04  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 2d14  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,040h,040h,040h,040h,040h,040h	; 2d24  ..........@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 2d34  @@@@@@@@@@@@@@@@
	defb 040h,040h,030h,030h,030h,030h,030h,030h,030h,030h,020h,020h,020h,020h,020h,020h	; 2d44  @@00000000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,020h,020h,020h,020h,020h,020h	; 2d54    ........
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 2d64
	defb 020h,020h,040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h	; 2d74    @@@@@@@@``````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,080h,080h,080h,080h,080h,080h	; 2d84  ``````````......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 2d94  ................
	defb 080h,080h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h	; 2da4  ................
	defb 098h,098h,060h,060h,060h,060h,060h,060h,060h,060h,050h,050h,050h,050h,050h,050h	; 2db4  ..````````PPPPPP
	defb 050h,050h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 2dc4  PP@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 2dd4    ..............
	defb 010h,010h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; 2de4  ................
	defb 018h,018h,020h,020h,020h,020h,020h,020h,020h,020h,040h,040h,040h,040h,040h,040h	; 2df4  ..        @@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h	; 2e04  @@@@@@@@@@``````
	defb 060h,060h,080h,080h,080h,080h,0b0h,0b0h,0b0h,0b0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 2e14  ``..............
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,090h,090h,090h,090h,090h,090h	; 2e24  ................
	defb 090h,090h,080h,080h,080h,080h,080h,080h,080h,080h,060h,060h,060h,060h,060h,060h	; 2e34  ..........``````
	defb 060h,060h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 2e44  ``@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h,008h,008h	; 2e54    ..............
	defb 008h,008h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 2e64  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,020h,020h,020h,020h,020h,020h	; 2e74  ..........
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,040h,040h,040h,040h,040h,040h	; 2e84            @@@@@@
	defb 040h,040h,080h,080h,080h,080h,080h,080h,080h,080h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 2e94  @@..............
	defb 0a0h,0a0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h	; 2ea4  ................
	defb 0d0h,0d0h,080h,080h,080h,080h,080h,080h,080h,080h,060h,060h,060h,060h,060h,060h	; 2eb4  ..........``````
	defb 060h,060h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 2ec4  ``@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,018h,018h,018h,018h,018h,018h	; 2ed4    ..............
	defb 018h,018h,020h,020h,020h,020h,020h,020h,020h,020h,040h,040h,040h,040h,040h,040h	; 2ee4  ..        @@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h	; 2ef4  @@@@@@@@@@``````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,080h,080h,080h,080h,080h,080h	; 2f04  ``````````......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,090h,090h,090h,090h,090h,090h	; 2f14  ................
	defb 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,060h,060h,060h,060h,060h,060h	; 2f24  ..........``````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,040h,040h,040h,040h,040h,040h	; 2f34  ``````````@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 2f44  @@@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 2f54    ..............
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,020h,020h,020h,020h,020h,020h	; 2f64  ..........
	defb 020h,020h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 2f74    @@@@@@@@@@@@@@
	defb 040h,040h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 2f84  @@``````````````
	defb 060h,060h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 2f94  ``..............
	defb 080h,080h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h,098h	; 2fa4  ................
	defb 098h,098h,080h,080h,080h,080h,080h,080h,080h,080h,060h,060h,060h,060h,060h,060h	; 2fb4  ..........``````
	defb 060h,060h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 2fc4  ``@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h,008h,008h	; 2fd4    ..............
	defb 008h,008h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 2fe4  ................
	defb 010h,010h,020h,020h,020h,020h,020h,020h,020h,020h,040h,040h,040h,040h,040h,040h	; 2ff4  ..        @@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h	; 3004  @@@@@@@@@@``````
	defb 060h,060h,080h,080h,080h,080h,0b0h,0b0h,0b0h,0b0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 3014  ``..............
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 3024  ................
	defb 0a0h,0a0h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 3034  ................
	defb 080h,080h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 3044  ..@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h,008h,008h	; 3054    ..............
	defb 008h,008h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 3064  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,020h,020h,020h,020h,020h,020h	; 3074  ..........
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,040h,040h,040h,040h,040h,040h	; 3084            @@@@@@
	defb 040h,040h,080h,080h,080h,080h,080h,080h,080h,080h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; 3094  @@..............
	defb 0b0h,0b0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 30a4  ................
	defb 0f0h,0f0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,080h,080h,080h,080h,080h,080h	; 30b4  ................
	defb 080h,080h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 30c4  ..@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h,008h,008h	; 30d4    ..............
	defb 008h,008h,010h,010h,010h,010h,010h,010h,010h,010h,020h,020h,020h,020h,020h,020h	; 30e4  ..........
	defb 020h,020h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 30f4    @@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h	; 3104  @@@@@@@@@@``````
	defb 060h,060h,080h,080h,080h,080h,080h,080h,080h,080h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 3114  ``..............
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,060h,060h,060h,060h,060h,060h	; 3124  ..........``````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,040h,040h,040h,040h,040h,040h	; 3134  ``````````@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 3144  @@@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h,008h,008h	; 3154    ..............
	defb 008h,008h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 3164  ................
	defb 010h,010h,020h,020h,020h,020h,020h,020h,020h,020h,040h,040h,040h,040h,040h,040h	; 3174  ..        @@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 3184  @@@@@@@@@@@@@@@@
	defb 040h,040h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 3194  @@..............
	defb 080h,080h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 31a4  ................
	defb 0a0h,0a0h,080h,080h,080h,080h,080h,080h,080h,080h,060h,060h,060h,060h,060h,060h	; 31b4  ..........``````
	defb 060h,060h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 31c4  ``@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h,008h,008h	; 31d4    ..............
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h	; 31e4  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 31f4  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,040h,040h,040h,040h,040h,040h	; 3204  ..........@@@@@@
	defb 040h,040h,080h,080h,080h,080h,0c0h,0c0h,0c0h,0c0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 3214  @@..............
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 3224  ................
	defb 0a0h,0a0h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 3234  ................
	defb 080h,080h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 3244  ..@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h,008h,008h	; 3254    ..............
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h	; 3264  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 3274  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,040h,040h,040h,040h,040h,040h	; 3284  ..........@@@@@@
	defb 040h,040h,080h,080h,080h,080h,080h,080h,080h,080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 3294  @@..............
	defb 0c0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 32a4  ................
	defb 0ffh,0ffh,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,080h,080h,080h,080h,080h,080h	; 32b4  ................
	defb 080h,080h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 32c4  ..@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 32d4    ..............
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,040h,040h,040h,040h,040h,040h	; 32e4  ..........@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h	; 32f4  @@@@@@@@@@``````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 3304  ````````````````
	defb 060h,060h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 3314  ``..............
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,060h,060h,060h,060h,060h,060h	; 3324  ..........``````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,040h,040h,040h,040h,040h,040h	; 3334  ``````````@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 3344  @@@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 3354    ..............
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 3364  ................
	defb 010h,010h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 3374  ..@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h	; 3384  @@@@@@@@@@``````
	defb 060h,060h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 3394  ``..............
	defb 080h,080h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h	; 33a4  ................
	defb 090h,090h,080h,080h,080h,080h,080h,080h,080h,080h,060h,060h,060h,060h,060h,060h	; 33b4  ..........``````
	defb 060h,060h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 33c4  ``@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,070h,070h,070h,070h,070h,070h	; 33d4    ........pppppp
	defb 070h,070h,080h,080h,080h,080h,080h,080h,080h,080h,090h,090h,090h,090h,090h,090h	; 33e4  pp..............
	defb 090h,090h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; 33f4  ................
	defb 0b0h,0b0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 3404  ................
	defb 0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 3414  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 3424  ................
	defb 0c0h,0c0h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 3434  ................
	defb 080h,080h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 3444  ..@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h,008h,008h	; 3454    ..............
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h	; 3464  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 3474  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,040h,040h,040h,040h,040h,040h	; 3484  ..........@@@@@@
	defb 040h,040h,080h,080h,080h,080h,080h,080h,080h,080h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 3494  @@..............
	defb 0a0h,0a0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 34a4  ................
	defb 0e0h,0e0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,080h,080h,080h,080h,080h,080h	; 34b4  ................
	defb 080h,080h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h	; 34c4  ..@@@@@@@@
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 34d4    ........

; ======================================================================
; CODIGO 0x34de..0x361a  (316 bytes)
; ======================================================================


ventana:		; abre la ventana IX: guarda lo que tapa y la cuenta a 10 pasos de 8 lineas
	ld (0c330h),ix		;34de   ; la ventana
	call guarda_fondo		;34e2   ; guarda el fondo
ventana_cuenta:		; 10 pasos desde la linea 0
	ld a,00ah		;34e5   ; 10 pasos
	ld (0c333h),a		;34e7
	xor a			;34ea   ; desde 0
	ld (0c332h),a		;34eb
	ret			;34ee
ventana_abre:		; un paso: las 8 lineas siguientes de cada tira a su sitio
	ld ix,(0c330h)		;34ef   ; la ventana
	call tiras_abre		;34f3   ; 8 lineas
ventana_sig:		; 8 lineas mas; 0xC312 = 1 en el ultimo paso
	ld hl,(0c332h)		;34f6   ; la linea...
	ld de,00008h		;34f9   ; ...+ 8
	add hl,de			;34fc
	ld (0c332h),hl		;34fd
	ld hl,0c333h		;3500   ; un paso menos
	dec (hl)			;3503
	jr nz,vs_sigue		;3504
	ld a,001h		;3506   ; acabada
	ld (0c312h),a		;3508
	ret			;350b
vs_sigue:		; 0xC312 = 0
	xor a			;350c
	ld (0c312h),a		;350d
	ret			;3510
ventana_cierra:		; las flechas de los ajustes fuera y la cuenta otra vez
	call flechas_ajuste		;3511   ; las flechas fuera
	jr ventana_cuenta		;3514   ; la cuenta
flechas_ajuste:		; los sprites 3, 4 y 31 fuera de la vista
	ld a,0e0h		;3516   ; y 0xE0...
	ld (0c78ch),a		;3518   ; ...el 3...
	ld (0c790h),a		;351b   ; ...el 4...
	ld (0c7fch),a		;351e   ; ...y el 31
	ret			;3521
ventana_borra:		; un paso de cerrar: 8 lineas de lo guardado vuelven a su sitio
	xor a			;3522   ; desde la primera tira
	ld (0c334h),a		;3523
	ld ix,(0c330h)		;3526   ; la ventana
	call tiras_borra		;352a   ; 8 lineas
	jr ventana_sig		;352d
guarda_fondo:		; lo que tapa cada tira se copia a la pagina 1 en y = 0x60, una tira detras de otra (0xC334 = la x)
	xor a			;352f   ; x 0
	ld (0c334h),a		;3530
	ld b,(ix+000h)		;3533   ; cuantas tiras
	inc ix		;3536
gf_una:		; una
	push ix		;3538
	push bc			;353a
	ld l,(ix+005h)		;353b   ; y...
	ld h,(ix+006h)		;353e   ; ...x de destino
	ld e,060h		;3541   ; a y 0x60...
	ld a,(0c334h)		;3543   ; ...y la x...
	add a,000h		;3546
	ld d,a			;3548   ; ...que toque
	ld c,(ix+002h)		;3549   ; alto
	ld b,(ix+003h)		;354c   ; ancho
	ld a,b			;354f   ; la x de la siguiente
	ld (0c334h),a		;3550
	ld a,(ix+007h)		;3553   ; su pagina...
	or 004h		;3556   ; ...a la 1
	call 082ceh		;3558   ; -> carg1 copia
	pop bc			;355b
	pop ix		;355c
	ld de,00008h		;355e   ; 8 bytes...
	add ix,de		;3561   ; ...la siguiente
	djnz gf_una		;3563
	ret			;3565
tiras_abre:		; cada tira: 8 lineas desde la linea 0xC332, de su sitio de origen al de destino
	ld b,(ix+000h)		;3566   ; cuantas
	inc ix		;3569
ta_una:		; una
	push ix		;356b
	push bc			;356d
	ld a,(0c332h)		;356e   ; la linea...
	add a,(ix+000h)		;3571   ; ...+ y de donde
	ld l,a			;3574
	ld h,(ix+001h)		;3575   ; x de donde
	ld a,(0c332h)		;3578   ; la linea...
	add a,(ix+005h)		;357b   ; ...+ y de destino
	ld e,a			;357e
	ld d,(ix+006h)		;357f   ; x de destino
	ld c,008h		;3582   ; 8 lineas
	ld b,(ix+003h)		;3584   ; ancho
	ld a,(ix+007h)		;3587   ; las paginas...
	add a,a			;358a
	add a,a			;358b
	or (ix+004h)		;358c   ; ...destino y origen
	call 082ceh		;358f   ; -> carg1 copia
	pop bc			;3592
	pop ix		;3593
	ld de,00008h		;3595   ; 8 bytes...
	add ix,de		;3598   ; ...la siguiente
	djnz ta_una		;359a
	ret			;359c
tiras_borra:		; cada tira: 8 lineas de lo guardado en la pagina 1 vuelven a su sitio
	ld b,(ix+000h)		;359d   ; cuantas
	inc ix		;35a0
L_35A2:
	push ix		;35a2
	push bc			;35a4
	ld a,(0c332h)		;35a5   ; la linea...
	add a,060h		;35a8   ; ...+ 0x60
	ld l,a			;35aa
	ld a,(0c334h)		;35ab   ; la x...
	add a,000h		;35ae
	ld h,a			;35b0   ; ...que toque
	ld a,(0c332h)		;35b1   ; la linea...
	add a,(ix+005h)		;35b4   ; ...+ y de destino
	ld e,a			;35b7
	ld d,(ix+006h)		;35b8   ; x de destino
	ld c,008h		;35bb   ; 8 lineas
	ld b,(ix+003h)		;35bd   ; ancho
	ld a,b			;35c0   ; la x de la siguiente
	ld (0c334h),a		;35c1
	ld a,(ix+007h)		;35c4   ; su pagina...
	add a,a			;35c7
	add a,a			;35c8
	or 001h		;35c9   ; ...desde la 1
	call 082ceh		;35cb   ; -> carg1 copia
	pop bc			;35ce
	pop ix		;35cf
	ld de,00008h		;35d1
	add ix,de		;35d4
	djnz L_35A2		;35d6
	ret			;35d8
copias:		; B copias de 7 bytes desde IX (y, x de donde; y, x de destino; alto, ancho; paginas)
	ld b,(ix+000h)		;35d9   ; cuantas copias
	inc ix		;35dc
copia_sig:		; una copia
	push ix		;35de
	push bc			;35e0
	ld l,(ix+000h)		;35e1   ; L = SY, H = SX
	ld h,(ix+001h)		;35e4
	ld e,(ix+002h)		;35e7   ; E = DY, D = DX
	ld d,(ix+003h)		;35ea
	ld c,(ix+004h)		;35ed   ; C = alto, B = ancho
	ld b,(ix+005h)		;35f0
	ld a,(ix+006h)		;35f3   ; las paginas
	call 082ceh		;35f6   ; -> carg1 copia
	pop bc			;35f9
	pop ix		;35fa
	ld de,00007h		;35fc   ; 7 bytes por copia
	add ix,de		;35ff
	djnz copia_sig		;3601   ; las n
	ret			;3603
arriba_abajo:		; A - 1 con arriba y A + 1 con abajo (lo recien pulsado de 0xC304)
	ld b,a			;3604   ; el valor
	ld a,(0c304h)		;3605   ; el mando
L_3608:
	rra			;3608   ; arriba?
	jr nc,L_360C		;3609
	dec b			;360b   ; menos 1
L_360C:
	rra			;360c   ; abajo?
	jr nc,L_3610		;360d
	inc b			;360f   ; mas 1
L_3610:
	ld a,b			;3610
	ret			;3611
izq_der:		; A - 1 con la izquierda y A + 1 con la derecha
	ld b,a			;3612   ; el valor
	ld a,(0c304h)		;3613   ; el mando
	rra			;3616   ; sin arriba...
	rra			;3617   ; ...ni abajo
	jr L_3608		;3618

; ----------------------------------------------------------------------
; DATOS sin identificar  0x361a..0x362e  (20 bytes)
DATA_361A:
	defb 047h,03ah,004h,0c3h,01fh,0dch,028h,036h,01fh,0dch,02bh,036h,078h,0c9h,006h,001h	; 361a  G:....(6..+6x...
	defb 0c9h,006h,000h,0c9h	; 362a

; ======================================================================
; CODIGO 0x362e..0x3651  (35 bytes)
; ======================================================================


arriba_abajo_01:		; 0 con arriba, 1 con abajo (si no, A como estaba)
	ld b,a			;362e   ; el valor
	ld a,(0c304h)		;362f   ; el mando
	rra			;3632   ; arriba?
	call c,pon_0		;3633
	rra			;3636   ; abajo?
	call c,pon_1		;3637
	ld a,b			;363a   ; el resultado
	ret			;363b
pon_0:		; B = 0
	ld b,000h		;363c
	ret			;363e
pon_1:		; B = 1
	ld b,001h		;363f
	ret			;3641
izq_der_07:		; izq_der sin bajar de 0 ni pasar de 7
	call izq_der		;3642   ; izquierda o derecha
	and a			;3645   ; menos de 0?
	jp p,L_364A		;3646
	xor a			;3649   ; 0
L_364A:
	cp 007h		;364a   ; mas de 7?
	jr c,L_3650		;364c
	ld a,007h		;364e   ; 7
L_3650:
	ret			;3650

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3651..0x3656  (5 bytes)
DATA_3651:
	defb 0cdh,004h,036h,018h,0efh	; 3651

; ======================================================================
; CODIGO 0x3656..0x3699  (67 bytes)
; ======================================================================


arriba_abajo_02:		; arriba_abajo sin bajar de 0 ni pasar de 2
	call arriba_abajo		;3656   ; arriba o abajo
	and a			;3659   ; menos de 0?
	jp p,L_365E		;365a
	xor a			;365d   ; 0
L_365E:
	cp 002h		;365e   ; mas de 2?
	jr c,L_3664		;3660
	ld a,002h		;3662   ; 2
L_3664:
	ret			;3664
arriba_abajo_03:		; arriba_abajo sin bajar de 0 ni pasar de 3
	call arriba_abajo		;3665   ; arriba o abajo
	and a			;3668   ; menos de 0?
	jp p,L_366D		;3669
	xor a			;366c   ; 0
L_366D:
	cp 003h		;366d
	jr c,L_3673		;366f
	ld a,003h		;3671
L_3673:
	ret			;3673
izq_der_01:		; 1 con la izquierda, 0 con la derecha (si no, A como estaba)
	ld b,a			;3674   ; el valor
	ld a,(0c304h)		;3675   ; el mando
	rra			;3678   ; sin arriba...
	rra			;3679   ; ...ni abajo...
	rra			;367a   ; ...la izquierda?
	call c,L_3687		;367b
	rra			;367e   ; la derecha?
	call c,L_3684		;367f
	ld a,b			;3682   ; el resultado
	ret			;3683
L_3684:
	ld b,000h		;3684
	ret			;3686
L_3687:
	ld b,001h		;3687
	ret			;3689
izq_der_09:		; izq_der sin bajar de 0 ni pasar de 9
	call izq_der		;368a   ; izquierda o derecha
	and a			;368d   ; menos de 0?
	jp p,L_3692		;368e
	xor a			;3691   ; 0
L_3692:
	cp 009h		;3692   ; mas de 9?
	jr c,L_3698		;3694
	ld a,009h		;3696   ; 9
L_3698:
	ret			;3698

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3699..0x4200  (2919 bytes)
DATA_3699:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3699  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3709  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3719  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3729  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3739  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3749  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3759  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3769  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3779  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3789  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3799  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3809  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3819  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3829  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3839  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3849  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3859  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3869  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3879  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3889  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3899  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3909  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3919  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3929  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3939  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3949  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3959  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3969  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3979  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3989  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3999  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a09  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a19  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a29  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a39  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a49  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a59  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a69  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3aa9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ab9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ac9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ad9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ae9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3af9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b09  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b19  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b29  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b39  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b49  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b59  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b69  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ba9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3be9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bf9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c09  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c19  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c29  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c39  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c49  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c59  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c69  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ca9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ce9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cf9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d09  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d19  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d29  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d39  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d49  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d59  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d69  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3da9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3db9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3dc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3dd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3de9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3df9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e09  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e19  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e29  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e39  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e49  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e59  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e69  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ea9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3eb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ec9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ed9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ee9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ef9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f09  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f19  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f29  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f39  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f49  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f59  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f69  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fa9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fe9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,076h,066h,066h,066h,066h,066h,066h,066h,066h	; 3ff9  .......vffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,076h	; 4009  fffffffffffffffv
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; 4019  ffffffffffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,064h,044h,044h,044h,044h,044h,044h,044h,044h	; 4029  fffffffdDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,064h	; 4039  DDDDDDDDDDDDDDDd
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4049  ................
	defb 000h,000h,000h,000h,000h,000h,000h,064h,002h,022h,022h,022h,022h,022h,022h,022h	; 4059  .......d."""""""
	defb 022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,064h	; 4069  """""""""""""""d
	defb 002h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 4079  .333333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,064h,002h,033h,033h,033h,033h,033h,033h,033h	; 4089  3333333d.3333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,064h	; 4099  333333333333333d
	defb 002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 40a9  .?..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h,002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 40b9  .......d.?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h	; 40c9  ...............d
	defb 002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 40d9  .?..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h,002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 40e9  .......d.?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h	; 40f9  ...............d
	defb 002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4109  .?..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h,002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4119  .......d.?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h	; 4129  ...............d
	defb 002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4139  .?..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h,002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,077h	; 4149  .......d.?.....w
	defb 00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h	; 4159  ...............d
	defb 002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,007h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4169  .?..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h,002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; 4179  .......d.?......
	defb 005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,064h	; 4189  .UUUUUUUUUUUUUUd
	defb 002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,07ch,007h,077h,077h,077h,077h,077h,077h,077h	; 4199  .?.....|.wwwwwww
	defb 077h,077h,077h,077h,077h,077h,077h,064h,002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,00ch	; 41a9  wwwwwwwd.?......
	defb 006h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,064h	; 41b9  .ffffffffffffffd
	defb 002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,004h,044h,044h,044h,044h,044h,044h,044h	; 41c9  .?.......DDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,064h,002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,077h	; 41d9  DDDDDDDd.?.....w
	defb 002h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,064h	; 41e9  .""""""""""""""d
	defb 002h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41f9
