; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - juego2 (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l02ffh:	equ 0x002ff

; ======================================================================
; CODIGO 0x0200..0x020c  (12 bytes)
; ======================================================================


menus:		; el programa de los menus del Game Disk A: el cargador lo llama cada cuadro; pone los sprites, lee el mando con repeticion y hace el paso 0xC00F de la tabla 0x020C
	call sprites_vram		;0200   ; los sprites a la VRAM
	call mando_rep		;0203   ; el mando con repeticion (0xC304)
	ld a,(0c00fh)		;0206   ; el paso
	call 08075h		;0209   ; -> carg2 despacha | a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pasos: 0 = prepara, 1 = de vuelta, 2 = elige modo, 3 = GRAND
;   PRIX, 4 = FREE RUN A, 5 = FREE RUN B (los dos 0x0425), 6 = BATTLE MODE, 7
;   = la musica, 8 = prepara la carrera, 9 = espera el disco B
;   0x020c..0x0220  (20 bytes)
DATA_tabla_pasos:
	defb 02fh,002h,0d6h,002h,02dh,003h,045h,003h,025h,004h,025h,004h,055h,004h,075h,004h	; 020c  /...-.E.%.%.U.u.
	defb 080h,004h,0d5h,004h	; 021c

; ----------------------------------------------------------------------
; DATOS resto_paso: 15 bytes de codigo (ld a,(0xC00F) / cp 3 / ret c / call
;   0x2948 / 0xC00F = 7) al que no salta nada del trazado
;   0x0220..0x022f  (15 bytes)
DATA_resto_paso:
	defb 03ah,00fh,0c0h,0feh,003h,0d8h,0cdh,048h,029h,03eh,007h,032h,00fh,0c0h,0c9h	; 0220  :......H)>.2...

; ======================================================================
; CODIGO 0x022f..0x034b  (284 bytes)
; ======================================================================


prepara:		; paso 0: borra lo que toque, pinta la fuente, la pantalla de fondo y las paletas, y al paso 1
	xor a			;022f   ; 0xC05A = 0
	ld (0c05ah),a		;0230
	call sin_partida		;0233   ; sin partida si es el disco de apertura
	call mando_cero		;0236   ; el mando a 0
	call borra_c300		;0239   ; 0xC300-0xC5FF a 0 si no hay partida
	call ajustes_salida		;023c   ; los ajustes de salida
	call 08116h		;023f   ; -> carg2 apaga_pantalla
	call borra_paginas		;0242   ; las dos paginas a 0
	ld a,001h		;0245
	call pagina_vista		;0247   ; la pagina 1 a la vista
	call fuente		;024a   ; la fuente
	call paleta_menus		;024d   ; la paleta de los menus
	call pantalla_limpia		;0250   ; pantalla limpia
	call loading_p1		;0253   ; LOADING en la pagina 1
	call fondos		;0256   ; los dibujos de fondo
	call sprites_menu		;0259   ; lo de la pantalla
paso_sig:		; 0xC00F + 1 y el menu al principio
	ld hl,0c00fh		;025c   ; el paso...
	inc (hl)			;025f   ; ...siguiente
menu_cero:		; 0xC300 = 0xC301 = 0: el menu al principio
	xor a			;0260
	ld (0c300h),a		;0261   ; el menu...
	ld (0c301h),a		;0264   ; ...y su paso
	ret			;0267
sin_partida:		; en el disco de apertura (0xC059 = 1) no hay partida: 0xC058 = 0
	ld a,(0c059h)		;0268   ; el disco no lee el mando?
	and a			;026b
	ret z			;026c
	xor a			;026d
	ld (0c058h),a		;026e
	ret			;0271
borra_c300:		; sin partida en marcha (0xC058 = 0), los 0x300 bytes desde 0xC300 a 0
	ld a,(0c058h)		;0272   ; hay partida?
	and a			;0275
	ret nz			;0276
	ld hl,0c300h		;0277   ; desde 0xC300...
	ld de,0c301h		;027a
	ld bc,l02ffh		;027d   ; ...0x300 bytes
	ld (hl),000h		;0280   ; a 0
	ldir		;0282
	ret			;0284
ajustes_salida:		; 0xC05D-0xC05F y el tipo de neumatico a 0; sin partida, los ajustes del coche de salida, el circuito 0, el nombre vacio y la clasificacion y los puntos a 0
	ld hl,00000h		;0285   ; el tiempo de la carrera...
	ld (0c05dh),hl		;0288   ; ...a 0
	ld a,h			;028b
	ld (0c05fh),a		;028c
	ld (0c352h),a		;028f   ; el neumatico de seco
	ld hl,0c058h		;0292   ; hay partida?
	ld a,(hl)			;0295
	and a			;0296
	ld (0c320h),a		;0297   ; copiado en 0xC320
	ret nz			;029a   ; si: se queda como esta
	xor a			;029b
	ld (0c350h),a		;029c   ; el motor V6
	ld (0c351h),a		;029f   ; la carroceria
	ld (0c35ah),a		;02a2   ; cambio manual
	ld (0c039h),a		;02a5   ; el primer circuito
	ld (0c322h),a		;02a8   ; 0xC322 = 0
	ld a,001h		;02ab   ; 1...
	ld (0c356h),a		;02ad   ; ...los frenos
	ld (0c358h),a		;02b0   ; ...HI GEAR
	ld (0c359h),a		;02b3   ; ...el par
	ld a,003h		;02b6   ; 3...
	ld (0c355h),a		;02b8   ; ...la suspension
	ld (0c357h),a		;02bb   ; ...el aleron
	ld a,004h		;02be   ; 4...
	ld (0c353h),a		;02c0   ; ...la dureza del neumatico
	ld a,0ffh		;02c3   ; el nombre vacio
	ld (0c170h),a		;02c5
	ld hl,0c140h		;02c8   ; la clasificacion y los puntos...
	ld de,0c141h		;02cb
	ld bc,0002fh		;02ce   ; ...48 bytes...
	ld (hl),000h		;02d1   ; ...a 0
	ldir		;02d3
	ret			;02d5
de_vuelta:		; paso 1: de vuelta de una carrera del GRAND PRIX, a la pantalla del circuito (tras RACE) o a la pregunta de los ajustes (tras PRACTICE); si no, al menu de los modos
	ld a,(0c320h)		;02d6   ; venia de una carrera?
	and a			;02d9
	jr nz,L_02DE		;02da
	jr a_modos		;02dc
L_02DE:
	ld a,(0c047h)		;02de   ; el modo
	and a			;02e1
	jr nz,a_modos		;02e2   ; no es el GRAND PRIX
	ld a,(0c04eh)		;02e4   ; RACE?
	and a			;02e7
	jr z,tras_entreno		;02e8
	ld a,003h		;02ea   ; al GRAND PRIX...
	ld (0c00fh),a		;02ec
	ld a,002h		;02ef   ; ...en el paso 2 (el circuito)
	ld (0c300h),a		;02f1
	xor a			;02f4
	ld (0c301h),a		;02f5
	call 08116h		;02f8   ; -> carg2 apaga_pantalla | pantalla negra
	xor a			;02fb   ; la pagina 0 a la vista
	call pagina_vista		;02fc
L_02FF:
	ret			;02ff
tras_entreno:		; tras PRACTICE: al GRAND PRIX en el paso 4 (cambiar los ajustes?) con el mismo tiempo (0xC323 a 0xC05D)
	ld a,003h		;0300   ; al GRAND PRIX...
	ld (0c00fh),a		;0302
	ld a,004h		;0305   ; ...en el paso 4
	ld (0c300h),a		;0307
	xor a			;030a
	ld (0c301h),a		;030b
	ld hl,0c323h		;030e   ; el tiempo...
	ld de,0c05dh		;0311   ; ...de la carrera...
	ld bc,00003h		;0314   ; ...los tres
	ldir		;0317
	call 08116h		;0319   ; -> carg2 apaga_pantalla | pantalla negra
	xor a			;031c
	call pagina_vista		;031d   ; la pagina 0 a la vista
	ret			;0320
a_modos:		; la musica de los menus y al paso 2
	xor a			;0321
	call pagina_vista		;0322   ; la pagina 0 a la vista
	ld a,004h		;0325   ; la musica 4
	call 09003h		;0327   ; -> son2fm entrada_pide o son2 entrada_pide
	jp paso_sig		;032a   ; al paso siguiente
elige_modo:		; paso 2: el menu de los modos; elegido, hay partida (0xC058 = 1) y se va al paso del modo (0xC047 + 3)
	call modos		;032d   ; el menu
	ld a,(0c310h)		;0330   ; elegido?
	and a			;0333
	ret z			;0334
	ld a,001h		;0335   ; hay partida
	ld (0c058h),a		;0337
	ld a,(0c047h)		;033a   ; el modo...
	add a,003h		;033d   ; ...mas 3...
	ld (0c00fh),a		;033f   ; ...es el paso
	jp menu_cero		;0342
gran_premio:		; paso 3: el GRAND PRIX, por el paso 0xC300 de la tabla 0x034B
	ld a,(0c300h)		;0345   ; el paso del GRAND PRIX
	call 08075h		;0348   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_gp: 0 = NEW SEASON / CONTINUE, 1 = el nombre, 2 = el circuito, 3
;   = espera, 4 = cambiar los ajustes?, 5 = la carroceria, 6 = los ajustes, 7
;   = PRACTICE / RACE, 8 = la partida grabada
;   0x034b..0x035d  (18 bytes)
DATA_tabla_gp:
	defb 05dh,003h,0bch,003h,0c2h,003h,0c8h,003h,0f7h,003h,011h,004h,016h,004h,01bh,004h	; 034b  ]...............
	defb 08ah,003h	; 035b

; ======================================================================
; CODIGO 0x035d..0x042b  (206 bytes)
; ======================================================================


gp_temporada:		; NEW SEASON o CONTINUE: con CONTINUE al paso 8 (las partidas grabadas); con NEW SEASON el primer circuito y al paso 1 (el nombre)
	call temporada		;035d   ; el menu
	ld a,(0c310h)		;0360   ; elegido?
	and a			;0363
	ret z			;0364
	ld a,(0c33ch)		;0365   ; CONTINUE?
	and a			;0368
	jr z,temporada_nueva		;0369
	ld a,008h		;036b   ; al paso 8
	ld (0c300h),a		;036d
	xor a			;0370
	ld (0c301h),a		;0371
	ret			;0374
temporada_nueva:		; el primer circuito, ninguna partida y al paso siguiente
	xor a			;0375
	ld (0c039h),a		;0376   ; el circuito 0
	xor a			;0379
	ld (0c05ch),a		;037a   ; ninguna partida
	jp paso_menu		;037d
gp_salta2:		; 0xC300 + 2
	ld hl,0c300h		;0380
	inc (hl)			;0383   ; dos pasos mas
	inc (hl)			;0384
	xor a			;0385
	ld (0c301h),a		;0386
	ret			;0389
gp_partida:		; paso 8: la partida grabada elegida; sin ninguna, temporada nueva; con el disparo 2, al paso 0; si no, al paso 2 (el circuito)
	call partidas		;038a   ; el menu de las partidas
	ld a,(0c310h)		;038d   ; elegido?
	and a			;0390
	ret z			;0391
	ld a,(0c05ch)		;0392   ; la partida
	and a			;0395
	jr z,sin_partidas		;0396   ; 0: no hay
	inc a			;0398   ; 0xFF: vuelta atras
	jr z,vuelta_temporada		;0399
	ld a,002h		;039b   ; al paso 2
	ld (0c300h),a		;039d
	xor a			;03a0
	ld (0c301h),a		;03a1
	ret			;03a4
sin_partidas:		; ninguna grabada: como NEW SEASON
	xor a			;03a5
	ld (0c33ch),a		;03a6   ; NEW SEASON
	ld (0c300h),a		;03a9
	jr temporada_nueva		;03ac
vuelta_temporada:		; al paso 0 del GRAND PRIX
	xor a			;03ae
	ld (0c05ch),a		;03af   ; ninguna partida...
	ld (0c33ch),a		;03b2   ; ...NEW SEASON...
	ld (0c300h),a		;03b5   ; ...y el GRAND PRIX desde su paso 0
	ld (0c301h),a		;03b8
	ret			;03bb
gp_nombre:		; paso 1: el nombre
	call nombre		;03bc   ; escribe el nombre
	jp si_hecho		;03bf
gp_circuito:		; paso 2: la pantalla del circuito de la carrera siguiente
	call circuito_gp		;03c2   ; la pantalla
	jp si_hecho		;03c5
gp_espera:		; paso 3: espera un disparo y 60 cuadros; con la temporada empezada al paso 4 (cambiar los ajustes?), en la primera carrera al 5 (la carroceria)
	ld a,(0c301h)		;03c8   ; ya se pulso?
	and a			;03cb
	jr nz,L_03EA		;03cc
	ld a,(0c007h)		;03ce   ; un disparo?
	and 030h		;03d1
	ret z			;03d3
	ld a,011h		;03d4   ; el sonido de aceptar
	call 09003h		;03d6   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,03ch		;03d9   ; 60 cuadros
	ld (0c308h),a		;03db
	ld a,(0c039h)		;03de   ; la temporada empezada?
	and a			;03e1
	call nz,loading_abajo		;03e2   ; si: LOADING abajo
	ld hl,0c301h		;03e5
	inc (hl)			;03e8
	ret			;03e9
L_03EA:
	ld hl,0c308h		;03ea   ; la espera
	dec (hl)			;03ed
	ret nz			;03ee
	ld a,(0c039h)		;03ef   ; la temporada empezada?
	and a			;03f2
	jr nz,$+70		;03f3   ; si: al paso 4
	jr gp_salta2		;03f5   ; no: al paso 5
gp_cambia:		; paso 4: CHANGE SETTING o no: cambiar va al paso 6 (los ajustes), no cambiar al 7 (PRACTICE / RACE)
	call cambia_ajustes		;03f7   ; el menu
	ld a,(0c310h)		;03fa   ; elegido?
	and a			;03fd
	ret z			;03fe
	ld a,(0c33bh)		;03ff   ; cambiar?
	and a			;0402
	jp z,gp_salta2		;0403   ; si: al paso 6
	ld hl,0c300h		;0406   ; no: tres pasos mas, al 7
	inc (hl)			;0409
	inc (hl)			;040a
	inc (hl)			;040b
	xor a			;040c
	ld (0c301h),a		;040d
	ret			;0410
gp_carroceria:		; paso 5: la carroceria
	call carroceria		;0411   ; la carroceria; elegida, al paso siguiente
	jr $+32		;0414
gp_ajustes:		; paso 6: los ajustes del coche
	call ajustes		;0416   ; los ajustes; hechos, al paso siguiente
	jr $+27		;0419
gp_carrera:		; paso 7: PRACTICE o RACE; elegido, al paso 7 del programa
	call practica_carrera		;041b   ; el menu
	ld a,(0c310h)		;041e   ; elegido?
	and a			;0421
	ret z			;0422
	jr $+44		;0423   ; al paso 7
free_run:		; pasos 4 y 5: FREE RUN A y B, por el paso 0xC300 de la tabla 0x042B
	ld a,(0c300h)		;0425   ; el paso
	call 08075h		;0428   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_free: 0 = el circuito, 1 = la carroceria, 2 = los ajustes
;   0x042b..0x0431  (6 bytes)
DATA_tabla_free:
	defb 031h,004h,042h,004h,047h,004h	; 042b

; ======================================================================
; CODIGO 0x0431..0x045b  (42 bytes)
; ======================================================================


free_circuito:		; el circuito; elegido, al paso siguiente
	call elige_circuito		;0431   ; elige circuito
si_hecho:		; si el menu acabo (0xC310), al paso siguiente
	ld a,(0c310h)		;0434   ; acabo?
	and a			;0437
	ret z			;0438
paso_menu:		; 0xC300 + 1 y su paso a 0
	ld hl,0c300h		;0439   ; el paso...
	inc (hl)			;043c   ; ...siguiente
	xor a			;043d
	ld (0c301h),a		;043e
	ret			;0441
free_carroceria:		; la carroceria
	call carroceria		;0442
	jr si_hecho		;0445
free_ajustes:		; los ajustes; hechos, al paso 7 del programa
	call ajustes		;0447   ; los ajustes
	ld a,(0c310h)		;044a   ; hechos?
	and a			;044d
	ret z			;044e
a_musica:		; 0xC00F = 7
	ld a,007h		;044f   ; al paso 7
	ld (0c00fh),a		;0451
	ret			;0454
batalla:		; paso 6: el BATTLE MODE, por el paso 0xC300 de la tabla 0x045B
	ld a,(0c300h)		;0455   ; el paso
	call 08075h		;0458   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_batalla: 0 = el circuito, 1 = 0x26B5, 2 = los ajustes, 3 = al
;   paso 7
;   0x045b..0x0463  (8 bytes)
DATA_tabla_batalla:
	defb 063h,004h,069h,004h,06eh,004h,073h,004h	; 045b  c.i.n.s.

; ======================================================================
; CODIGO 0x0463..0x04ac  (73 bytes)
; ======================================================================


bat_circuito:		; el circuito
	call elige_circuito		;0463
	jp si_hecho		;0466
bat_espera:		; lo de 0x26B5 y, acabado, al paso siguiente
	call coche_batalla		;0469
	jr $-56		;046c
bat_ajustes:		; los ajustes y, hechos, al paso siguiente
	call ajustes		;046e
	jr $-61		;0471
bat_fin:		; al paso 7
	jr $-36		;0473
musica_sig:		; paso 7: la paleta, la musica 1 y al paso 8
	call paleta_menus		;0475   ; la paleta de los menus
	ld a,001h		;0478   ; la musica 1
	call 09003h		;047a   ; -> son2fm entrada_pide o son2 entrada_pide
	jp paso_sig		;047d   ; al paso 8
prepara_carrera:		; paso 8: el dibujo del coche (0xC060 = carroceria x 4 + color), los datos para la carrera y "PLEASE SET DISK B AND PUSH SPACE KEY"
	call loading_abajo		;0480   ; LOADING abajo
	call curva_carrera		;0483   ; lo que lleva a la carrera
	ld a,(0c339h)		;0486   ; la carroceria...
	add a,a			;0489   ; ...por 4...
	add a,a			;048a
	ld b,a			;048b
	ld a,(0c33ah)		;048c   ; ...mas el color
	add a,b			;048f
	ld (0c060h),a		;0490   ; es el coche que se pinta
	ld a,(0c322h)		;0493   ; 0xC322...
	ld (0c0a3h),a		;0496   ; ...a 0xC0A3
	call coche_carrera		;0499   ; lo de 0x21B8
	xor a			;049c   ; sin desplazamiento
	ld (0c022h),a		;049d
	call limpia		;04a0   ; sin sprites y pantalla limpia
	ld hl,004ach		;04a3   ; PLEASE SET DISK B...
	call 08476h		;04a6   ; -> carg2 escribe
	jp paso_sig		;04a9   ; al paso 9

; ----------------------------------------------------------------------
; DATOS texto_disco_b: (32, 64) "PLEASE SET DISK B" y (48, 80) "AND PUSH SPACE
;   KEY"; 0xFF fin
;   0x04ac..0x04d5  (41 bytes)
DATA_texto_disco_b:
	defb 020h,040h,050h,04ch,045h,041h,053h,045h,000h,053h,045h,054h,000h,044h,049h,053h	; 04ac   @PLEASE.SET.DIS
	defb 04bh,000h,042h,0feh,030h,050h,041h,04eh,044h,000h,050h,055h,053h,048h,000h,053h	; 04bc  K.B.0PAND.PUSH.S
	defb 050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 04cc  PACE.KEY.

; ======================================================================
; CODIGO 0x04d5..0x0503  (46 bytes)
; ======================================================================


pide_disco_b:		; paso 9: con un disparo mira que el disco puesto sea el B (0xC08F = '2'); si lo es, borra el texto y pone LOADING (0xC018 = 0: el cargador sigue); si no, pantalla encendida y a esperar otra vez
	ld a,(0c007h)		;04d5   ; un disparo?
	and 030h		;04d8
	ret z			;04da
	call 08116h		;04db   ; -> carg2 apaga_pantalla | pantalla negra
	ld a,032h		;04de   ; el disco 2...
	ld (0c08fh),a		;04e0
	call 08f8bh		;04e3   ; -> carg2 que_disco | ...es el puesto?
	ld a,(0c08eh)		;04e6   ; no?
	and a			;04e9
	jr z,L_04EF		;04ea
	jp 08109h		;04ec   ; -> carg2 enciende_pantalla | no: pantalla otra vez y a esperar
L_04EF:
	ld hl,004ach		;04ef   ; borra el texto
	call 0847ah		;04f2   ; -> carg2 borra_texto
	call 08109h		;04f5   ; -> carg2 enciende_pantalla | pantalla
	ld hl,00503h		;04f8   ; LOADING
	call 08476h		;04fb   ; -> carg2 escribe
	xor a			;04fe   ; 0xC018 = 0: el cargador sigue
	ld (0c018h),a		;04ff
	ret			;0502

; ----------------------------------------------------------------------
; DATOS texto_loading: (100, 96) "LOADING"; 0xFF fin
;   0x0503..0x050d  (10 bytes)
DATA_texto_loading:
	defb 064h,060h,04ch,04fh,041h,044h,049h,04eh,047h,0ffh	; 0503  d`LOADING.

; ======================================================================
; CODIGO 0x050d..0x0513  (6 bytes)
; ======================================================================


practica_carrera:		; el menu PRACTICE / RACE por su paso (0xC301, tabla 0x0513)
	ld a,(0c301h)		;050d   ; el paso
	call 08075h		;0510   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_pr: 0 = empieza, 1 = pinta, 2 = mueve, 3 = espera
;   0x0513..0x051b  (8 bytes)
DATA_tabla_pr:
	defb 01bh,005h,032h,005h,0c2h,005h,0efh,005h	; 0513  ..2.....

; ======================================================================
; CODIGO 0x051b..0x055c  (65 bytes)
; ======================================================================


pr_empieza:		; sin cambiar los ajustes (0xC33B), la musica 1 y a pintarlo; tras cambiarlos, sigue sin borrar la pantalla
	xor a			;051b
	ld (0c310h),a		;051c   ; sin acabar
	ld a,(0c33bh)		;051f   ; cambio los ajustes?
	and a			;0522
	jr nz,L_052D		;0523
	ld a,001h		;0525   ; no: la musica 1
	call 09003h		;0527   ; -> son2fm entrada_pide o son2 entrada_pide
	jp menu_paso		;052a   ; y al paso siguiente
L_052D:
	call menu_paso		;052d   ; al paso siguiente...
	jr pr_menu		;0530   ; ...y lo pinta
pr_pinta:		; pantalla negra, las letras, los fondos y la paleta; la musica 4 y PRACTICE / RACE
	call 08116h		;0532   ; -> carg2 apaga_pantalla | pantalla negra
	call color_fondo		;0535   ; un color (lista 0x1774)
	call fondos		;0538   ; los dibujos de fondo
	call paleta_menus		;053b   ; la paleta de los menus
	ld a,004h		;053e   ; la musica 4
	call 09003h		;0540   ; -> son2fm entrada_pide o son2 entrada_pide
	call 08109h		;0543   ; -> carg2 enciende_pantalla | pantalla
pr_menu:		; el texto 0x0641 y la eleccion en 0xC04E (0 = PRACTICE)
	ld hl,00641h		;0546   ; los textos
	ld (0c313h),hl		;0549
	ld hl,0c04eh		;054c   ; la eleccion...
	ld (hl),000h		;054f   ; ...a 0...
	ld (0c315h),hl		;0551   ; ...en 0xC04E
	jr $+89		;0554
cambia_ajustes:		; el menu CHANGE SETTING / NOT CHANGE por su paso (0xC301, tabla 0x055C)
	ld a,(0c301h)		;0556   ; el paso
	call 08075h		;0559   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_cs: 0 = empieza, 1 = pinta, 2 = mueve, 3 = espera (0x05EB)
;   0x055c..0x0564  (8 bytes)
DATA_tabla_cs:
	defb 064h,005h,06fh,005h,0c2h,005h,0ebh,005h	; 055c  d.o.....

; ======================================================================
; CODIGO 0x0564..0x0599  (53 bytes)
; ======================================================================


cs_empieza:		; la musica 1 y al paso siguiente
	ld a,001h		;0564   ; la musica 1
	call 09003h		;0566   ; -> son2fm entrada_pide o son2 entrada_pide
	xor a			;0569   ; sin acabar
	ld (0c310h),a		;056a
	jr $+80		;056d
cs_pinta:		; la pantalla y la eleccion en 0xC33B (0 = cambiar)
	ld hl,00622h		;056f   ; los textos
	ld (0c313h),hl		;0572
	ld hl,0c33bh		;0575   ; la eleccion...
	ld (hl),000h		;0578   ; ...a 0...
	ld (0c315h),hl		;057a   ; ...en 0xC33B
	call 08116h		;057d   ; -> carg2 apaga_pantalla | pantalla negra
	call color_fondo		;0580   ; un color (lista 0x1774)
	call fondos		;0583   ; los dibujos de fondo
	call paleta_menus		;0586   ; la paleta de los menus
	ld a,004h		;0589   ; la musica 4
	call 09003h		;058b   ; -> son2fm entrada_pide o son2 entrada_pide
	call 08109h		;058e   ; -> carg2 enciende_pantalla | pantalla
	jr $+35		;0591
temporada:		; el menu NEW SEASON / CONTINUE por su paso (0xC301, tabla 0x0599)
	ld a,(0c301h)		;0593   ; el paso
	call 08075h		;0596   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_ts: 0 = pinta, 1 = mueve, 2 = espera
;   0x0599..0x059f  (6 bytes)
DATA_tabla_ts:
	defb 09fh,005h,0c2h,005h,0efh,005h	; 0599

; ======================================================================
; CODIGO 0x059f..0x0608  (105 bytes)
; ======================================================================


ts_pinta:		; los textos 0x0608 y la eleccion en 0xC33C (0 = NEW SEASON)
	ld hl,00608h		;059f   ; los textos
	ld (0c313h),hl		;05a2
	ld hl,0c33ch		;05a5   ; la eleccion...
	ld (hl),000h		;05a8   ; ...a 0...
	ld (0c315h),hl		;05aa   ; ...en 0xC33C
menu_dos:		; pinta un menu de dos lineas: el texto (0xC313) y la flecha en la eleccion (0xC315)
	xor a			;05ad
	ld (0c310h),a		;05ae   ; sin acabar
	call caja_texto		;05b1   ; sin sprites y la caja del texto
L_05B4:
	ld hl,(0c313h)		;05b4   ; el texto
	call escribe_lista		;05b7
	call flecha_dos		;05ba   ; la flecha
menu_paso:		; 0xC301 + 1
	ld hl,0c301h		;05bd
	inc (hl)			;05c0
	ret			;05c1
menu_mueve:		; arriba o abajo cambian la eleccion (0 o 1) con su sonido; un disparo la acepta: el sonido de aceptar y 60 cuadros de espera
	ld a,(0c007h)		;05c2   ; un disparo?
	and 030h		;05c5
	jr nz,menu_acepta		;05c7
	ld hl,(0c315h)		;05c9   ; la eleccion...
	ld a,(hl)			;05cc
	call arriba_abajo_1		;05cd   ; ...arriba o abajo, 0 o 1
	ld hl,(0c315h)		;05d0
	cp (hl)			;05d3   ; cambio?
	ret z			;05d4
	ld (hl),a			;05d5   ; la nueva
	call flecha_dos		;05d6   ; la flecha
	ld a,010h		;05d9   ; el sonido de mover
	call 09003h		;05db   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;05de
menu_acepta:		; el sonido de aceptar, 60 cuadros y al paso siguiente
	ld a,011h		;05df   ; el sonido de aceptar
	call 09003h		;05e1   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,03ch		;05e4   ; 60 cuadros
	ld (0c308h),a		;05e6
	jr menu_paso		;05e9
cs_espera:		; 0xC321 = 0 y espera como los demas
	xor a			;05eb
	ld (0c321h),a		;05ec   ; 0xC321 = 0
menu_espera:		; la flecha parpadea (cada 4 cuadros) durante la espera; al acabar, el menu acabo (0xC310 = 1)
	call flecha_fuera		;05ef   ; la flecha fuera
	ld a,(0c003h)		;05f2   ; el contador de cuadros...
	bit 2,a		;05f5   ; ...en su bit 2...
	call nz,flecha_dos		;05f7   ; ...la pone
	ld hl,0c308h		;05fa   ; la espera
	dec (hl)			;05fd
	ret nz			;05fe
	call flecha_dos		;05ff   ; la flecha
	ld a,001h		;0602   ; acabo
	ld (0c310h),a		;0604
	ret			;0607

; ----------------------------------------------------------------------
; DATOS textos_menus: (88, 144) "NEW SEASON" y (88, 168) "CONTINUE" en 0x0608;
;   CHANGE SETTING / NOT CHANGE en 0x0622; PRACTICE / RACE en 0x0641
;   0x0608..0x0660  (88 bytes)
DATA_textos_menus:
	defb 058h,090h,000h,04eh,045h,057h,000h,053h,045h,041h,053h,04fh,04eh,0feh,058h,0a8h	; 0608  X..NEW.SEASON.X.
	defb 000h,043h,04fh,04eh,054h,049h,04eh,055h,045h,0ffh,058h,090h,000h,043h,048h,041h	; 0618  .CONTINUE.X..CHA
	defb 04eh,047h,045h,000h,053h,045h,054h,054h,049h,04eh,047h,0feh,058h,0a8h,000h,04eh	; 0628  NGE.SETTING.X..N
	defb 04fh,000h,043h,048h,041h,04eh,047h,045h,0ffh,058h,090h,000h,050h,052h,041h,043h	; 0638  O.CHANGE.X..PRAC
	defb 054h,049h,043h,045h,0feh,058h,0a8h,000h,052h,041h,043h,045h,0ffh,030h,060h,059h	; 0648  TICE.X..RACE.0`Y
	defb 045h,053h,0feh,030h,070h,04eh,04fh,0ffh	; 0658  ES.0pNO.

; ======================================================================
; CODIGO 0x0660..0x066e  (14 bytes)
; ======================================================================


flecha_dos:		; el sprite 0 (la flecha) en la linea de la eleccion: (y, x) de la tabla 0x066E
	ld hl,(0c315h)		;0660   ; la eleccion
	ld a,(hl)			;0663
	ld hl,0066eh		;0664   ; la posicion...
	call 08062h		;0667   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;066a   ; ...al sprite 0
	ret			;066d

; ----------------------------------------------------------------------
; DATOS flecha_pos: la flecha de un menu de dos lineas: y 0x90 (144) o 0xA8
;   (168), x 0x50
;   0x066e..0x0672  (4 bytes)
DATA_flecha_pos:
	defb 090h,050h,0a8h,050h	; 066e

; ======================================================================
; CODIGO 0x0672..0x067e  (12 bytes)
; ======================================================================


flecha_fuera:		; el sprite 0 a y = 0xE0: fuera de la pantalla
	ld hl,0c780h		;0672   ; la flecha...
	ld (hl),0e0h		;0675   ; ...fuera
	ret			;0677
partidas:		; el menu de las partidas grabadas por su paso (0xC301, tabla 0x067E)
	ld a,(0c301h)		;0678   ; el paso
	call 08075h		;067b   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_partidas: 0 = empieza, 1 = lee el sector, 2 = mueve, 3 = espera
;   y carga, 4 = NO ENTRY
;   0x067e..0x0688  (10 bytes)
DATA_tabla_partidas:
	defb 088h,006h,096h,006h,0e6h,006h,02bh,007h,0a2h,007h	; 067e  ......+...

; ======================================================================
; CODIGO 0x0688..0x07cf  (327 bytes)
; ======================================================================


pt_empieza:		; la musica 1 y al paso siguiente
	xor a			;0688
	ld (0c310h),a		;0689   ; sin acabar
	ld a,001h		;068c   ; la musica 1
	call 09003h		;068e   ; -> son2fm entrada_pide o son2 entrada_pide
pt_sig:		; 0xC301 + 1
	ld hl,0c301h		;0691
	inc (hl)			;0694
	ret			;0695
pt_lee:		; lee el sector 1088 (las partidas) y lo deja en 0xD200; con 1 a 4 partidas las pinta con SELECT ENTRY NUMBER; con ninguna, NO ENTRY durante 90 cuadros
	ld hl,00100h		;0696   ; un sector...
	ld de,00440h		;0699   ; ...el 1088...
	call 0892bh		;069c   ; -> carg2 lee_d000 | ...a 0xD000
	ld hl,0d1ffh		;069f   ; y se corre...
	ld de,0d3ffh		;06a2   ; ...a 0xD200...
	ld bc,00200h		;06a5   ; ...entero
	lddr		;06a8
	ld a,004h		;06aa   ; la musica 4
	call 09003h		;06ac   ; -> son2fm entrada_pide o son2 entrada_pide
	call caja_texto		;06af   ; sin sprites y la caja del texto
	ld a,(0d200h)		;06b2   ; cuantas partidas?
	and a			;06b5   ; ninguna
	jr z,pt_ninguna		;06b6
	cp 005h		;06b8   ; mas de 4: tampoco
	jr nc,pt_ninguna		;06ba
	ld a,001h		;06bc   ; la primera
	ld (0c05ch),a		;06be
	call flecha_partida		;06c1
	call sprites_vram		;06c4   ; los sprites
	ld hl,007cfh		;06c7   ; SELECT ENTRY NUMBER
	call escribe_lista		;06ca
	call pinta_partidas		;06cd   ; las partidas
	jr pt_sig		;06d0
pt_ninguna:		; el sonido 0x12, ninguna partida y NO ENTRY parpadeando 90 cuadros
	ld a,012h		;06d2   ; el sonido 0x12
	call 09003h		;06d4   ; -> son2fm entrada_pide o son2 entrada_pide
	xor a			;06d7   ; ninguna
	ld (0c05ch),a		;06d8
	ld a,05ah		;06db   ; 90 cuadros
	ld (0c306h),a		;06dd
	ld a,004h		;06e0   ; al paso 4
	ld (0c301h),a		;06e2
	ret			;06e5
pt_mueve:		; arriba o abajo cambian la partida (1 a 4); el disparo 1 elige (si existe), el disparo 2 vuelve atras
	ld a,(0c007h)		;06e6   ; un disparo?
	and 030h		;06e9
	jr nz,pt_elige		;06eb
	ld a,(0c05ch)		;06ed   ; la partida...
	dec a			;06f0   ; ...de 0 a 3...
	call arriba_abajo_4		;06f1   ; ...arriba o abajo...
	inc a			;06f4   ; ...de 1 a 4
	ld hl,0c05ch		;06f5
	cp (hl)			;06f8   ; cambio?
	ret z			;06f9
	ld (hl),a			;06fa   ; la nueva
	ld a,010h		;06fb   ; el sonido de mover
	call 09003h		;06fd   ; -> son2fm entrada_pide o son2 entrada_pide
	call flecha_partida		;0700   ; la flecha
	ret			;0703
pt_atras:		; el sonido 0x12 y 0xC05C = 0xFF: vuelta atras
	ld a,012h		;0704   ; el sonido 0x12
	call 09003h		;0706   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,0ffh		;0709   ; 0xFF...
	ld (0c05ch),a		;070b   ; ...vuelta atras
	jp menu_acabo		;070e
pt_elige:		; con el disparo 1, si la partida existe: el sonido de aceptar, 60 cuadros y al paso siguiente
	and 010h		;0711   ; el disparo 1?
	jr z,pt_atras		;0713
	ld a,(0c05ch)		;0715   ; la partida...
	dec a			;0718   ; ...de 0 a 3...
	ld hl,0d200h		;0719   ; ...existe?
	cp (hl)			;071c
	ret nc			;071d
	ld a,011h		;071e   ; el sonido de aceptar
	call 09003h		;0720   ; -> son2fm entrada_pide o son2 entrada_pide
	ld hl,0c308h		;0723   ; 60 cuadros
	ld (hl),03ch		;0726
	jp pt_sig		;0728
pt_carga:		; la flecha parpadea 60 cuadros; luego la partida elegida (128 bytes) pasa a 0xD201 y de ahi el circuito, la carroceria, el color, los ajustes, el nombre, la clasificacion y los puntos
	call flecha_fuera2		;072b   ; la flecha fuera
	ld a,(0c003h)		;072e   ; el contador de cuadros...
	bit 2,a		;0731   ; ...en su bit 2...
	call nz,flecha_partida		;0733   ; ...la pone
	ld hl,0c308h		;0736   ; la espera
	dec (hl)			;0739
	ret nz			;073a
	call flecha_partida		;073b   ; la flecha
	ld a,(0c05ch)		;073e   ; la partida...
	dec a			;0741   ; ...de 0 a 3...
	and 003h		;0742
	rrca			;0744   ; ...por 64...
	rrca			;0745
	ld h,000h		;0746
	ld l,a			;0748
	add hl,hl			;0749   ; ...por 128
	ld de,0d201h		;074a   ; desde 0xD201
	add hl,de			;074d
	ld de,0d201h		;074e   ; a la primera
	ld bc,00080h		;0751   ; los 128 bytes
	ldir		;0754
	ld hl,0d206h		;0756   ; +05...
	ld de,0c350h		;0759   ; ...los ajustes del coche...
	ld bc,0000bh		;075c   ; ...11 bytes
	ldir		;075f
	ld hl,0d211h		;0761   ; +10...
	ld de,0c170h		;0764   ; ...el nombre...
	ld bc,0000ch		;0767   ; ...12 letras
	ldir		;076a
	ld hl,0d201h		;076c   ; +00...
	ld a,(hl)			;076f   ; ...la carrera siguiente
	ld (0c039h),a		;0770
	inc hl			;0773
	ld a,(hl)			;0774   ; +01: la carroceria
	ld (0c339h),a		;0775
	inc hl			;0778
	ld a,(hl)			;0779   ; +02: el color
	ld (0c33ah),a		;077a
	inc hl			;077d
	ld e,(hl)			;077e   ; +03, +04: una palabra...
	inc hl			;077f
	ld d,(hl)			;0780
	ex de,hl			;0781
	ld (0c150h),hl		;0782   ; ...a 0xC150 (la pisa lo de abajo)
	ld hl,0d221h		;0785   ; +20...
	ld de,0c140h		;0788   ; ...la clasificacion...
	ld bc,00010h		;078b   ; ...16 bytes
	ldir		;078e
	ld de,0c150h		;0790   ; +30: los puntos...
	ld bc,00020h		;0793   ; ...16 palabras
	ldir		;0796
	xor a			;0798   ; el neumatico de seco
	ld (0c352h),a		;0799
menu_acabo:		; 0xC310 = 1: el menu acabo
	ld a,001h		;079c   ; acabo
	ld (0c310h),a		;079e
	ret			;07a1
pt_no_hay:		; NO ENTRY parpadea (8 cuadros si, 8 no) y, pasados los 90 cuadros, el menu acaba
	ld a,(0c306h)		;07a2   ; la cuenta
	ld b,a			;07a5
	and 007h		;07a6   ; cada 8 cuadros...
	call z,no_entry		;07a8   ; ...lo pinta o lo borra
	ld hl,0c306h		;07ab   ; la espera
	dec (hl)			;07ae
	ret nz			;07af
	jr menu_acabo		;07b0
no_entry:		; con el bit 3 de la cuenta escribe NO ENTRY; sin el, lo borra con 8 caracteres en blanco
	ld hl,0082ah		;07b2   ; NO ENTRY
	bit 3,b		;07b5   ; el bit 3?
	jp z,escribe_lista		;07b7   ; si: lo escribe
	ld b,008h		;07ba   ; 8 letras...
	ld de,058a0h		;07bc   ; ...desde (88, 160)
L_07BF:
	ld c,b			;07bf
	ld a,03fh		;07c0   ; el caracter en blanco
	ld b,000h		;07c2   ; en la pagina 0
	call pinta_opaco		;07c4
	ld b,c			;07c7
	ld a,d			;07c8   ; la x...
	add a,008h		;07c9   ; ...+ 8
	ld d,a			;07cb
	djnz L_07BF		;07cc
	ret			;07ce

; ----------------------------------------------------------------------
; DATOS texto_partidas: (48, 144) "SELECT ENTRY NUMBER" y las cuatro lineas
;   "1" a "4" con "R." (la carrera) en x 144 y "P." (los puntos) en x 200
;   0x07cf..0x082a  (91 bytes)
DATA_texto_partidas:
	defb 030h,090h,000h,053h,045h,04ch,045h,043h,054h,000h,045h,04eh,054h,052h,059h,000h	; 07cf  0..SELECT.ENTRY.
	defb 04eh,055h,04dh,042h,045h,052h,0feh,030h,0a0h,000h,031h,0feh,090h,0a0h,000h,052h	; 07df  NUMBER.0..1....R
	defb 05bh,0feh,0c8h,0a0h,000h,050h,05bh,0feh,030h,0a8h,000h,032h,0feh,090h,0a8h,000h	; 07ef  [....P[.0..2....
	defb 052h,05bh,0feh,0c8h,0a8h,000h,050h,05bh,0feh,030h,0b0h,000h,033h,0feh,090h,0b0h	; 07ff  R[....P[.0..3...
	defb 000h,052h,05bh,0feh,0c8h,0b0h,000h,050h,05bh,0feh,030h,0b8h,000h,034h,0feh,090h	; 080f  .R[....P[.0..4..
	defb 0b8h,000h,052h,05bh,0feh,0c8h,0b8h,000h,050h,05bh,0ffh	; 081f  ..R[....P[.

; ----------------------------------------------------------------------
; DATOS texto_no_entry: (88, 160) "NO ENTRY"
;   0x082a..0x0836  (12 bytes)
DATA_texto_no_entry:
	defb 058h,0a0h,000h,04eh,04fh,000h,045h,04eh,054h,052h,059h,0ffh	; 082a  X..NO.ENTRY.

; ======================================================================
; CODIGO 0x0836..0x088e  (88 bytes)
; ======================================================================


pinta_partidas:		; cada partida grabada en una linea desde y = 160: el nombre, la carrera (en x 0xA0) y los puntos (en x 0xD8)
	ld a,(0d200h)		;0836   ; cuantas
	ld b,a			;0839
	ld hl,0d201h		;083a   ; la primera
	ld e,0a0h		;083d   ; y = 160
pp_una:		; una
	push bc			;083f
	ld (0d010h),hl		;0840   ; la partida
	ld a,e			;0843   ; la y
	ld (0d012h),a		;0844
	ld d,0a0h		;0847   ; x 0xA0...
	call numero_carrera		;0849   ; ...la carrera
	ld hl,(0d010h)		;084c
	ld bc,00003h		;084f   ; +03...
	add hl,bc			;0852
	ld d,0d8h		;0853   ; ...x 0xD8...
	ld a,(0d012h)		;0855
	ld e,a			;0858
	call puntos		;0859   ; ...los puntos
	ld hl,(0d010h)		;085c
	ld bc,00010h		;085f   ; +10...
	add hl,bc			;0862
	ld d,040h		;0863   ; ...x 0x40...
	ld a,(0d012h)		;0865
	ld e,a			;0868
	ld bc,000ffh		;0869   ; ...el nombre
	call escribe_letras		;086c
	ld a,(0d012h)		;086f   ; la linea...
	add a,008h		;0872   ; ...siguiente
	ld e,a			;0874
	ld hl,(0d010h)		;0875
	ld bc,00080h		;0878   ; +128...
	add hl,bc			;087b   ; ...la partida siguiente
	pop bc			;087c
	djnz pp_una		;087d
	ret			;087f
flecha_partida:		; el sprite 0 en la linea de la partida 0xC05C (tabla 0x088E)
	ld a,(0c05ch)		;0880   ; la partida...
	dec a			;0883   ; ...de 0 a 3
	ld hl,0088eh		;0884
	call 08062h		;0887   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;088a   ; al sprite 0
	ret			;088d

; ----------------------------------------------------------------------
; DATOS flecha_partidas: (y, x): y 0xA0, 0xA8, 0xB0, 0xB8 con x 0x28
;   0x088e..0x0896  (8 bytes)
DATA_flecha_partidas:
	defb 0a0h,028h,0a8h,028h,0b0h,028h,0b8h,028h	; 088e  .(.(.(.(

; ======================================================================
; CODIGO 0x0896..0x08ab  (21 bytes)
; ======================================================================


flecha_fuera2:		; el sprite 0 fuera de la pantalla
	ld hl,0c780h		;0896
	ld (hl),0e0h		;0899
	ret			;089b
fondos:		; los dibujos de fondo de los menus: la lista 0x08AB (256 x 128) y la 0x08B1 (rectangulos)
	ld ix,008abh		;089c   ; lista de dibujos grandes
	call dibujo_grande		;08a0
	ld ix,008b1h		;08a3   ; lista de rectangulos
	call dibujos		;08a7
	ret			;08aa

; ----------------------------------------------------------------------
; DATOS listas_fondo: dos listas de dibujos: la de 0x08AB para dibujo_grande y
;   la de 0x08B1 para dibujos (sector, entradas, 0xFE otro sector, 0xFF fin)
;   0x08ab..0x08ec  (65 bytes)
DATA_listas_fondo:
	defb 030h,000h,000h,000h,000h,0ffh,050h,000h,020h,000h,080h,000h,040h,040h,000h,080h	; 08ab  0.....P. ...@@..
	defb 040h,040h,040h,000h,080h,080h,040h,040h,000h,080h,0c0h,040h,040h,000h,0c0h,000h	; 08bb  @@@...@@...@@...
	defb 014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,040h,014h,040h,002h,000h,000h,02ch	; 08cb  .@...,@..@.@...,
	defb 040h,000h,0c0h,080h,014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,0c0h,014h,040h	; 08db  @....@...,@....@
	defb 0ffh	; 08eb

; ======================================================================
; CODIGO 0x08ec..0x096a  (126 bytes)
; ======================================================================


dibujos_coche:		; la pantalla de los ajustes: LOADING, y los dibujos del coche de las listas 0x09EE, 0x0A10, 0x096A y la del tipo de carroceria; las dos ramas acaban la lista 0x096A justo antes de pinta_resto, que sigue con lo que queda en 0x4000
	call loading_abajo		;08ec   ; LOADING abajo
	call 08109h		;08ef   ; -> carg2 enciende_pantalla | pantalla
	ld a,(0c321h)		;08f2   ; la carroceria elegida...
	cp 002h		;08f5   ; ...la 2 o la 3?
	jr nc,dc_otra		;08f7
	call dibujo_tipo		;08f9   ; la del tipo
	ld ix,009eeh		;08fc   ; la lista 0x09EE
	call dibujos		;0900
	call 08116h		;0903   ; -> carg2 apaga_pantalla | pantalla negra
	call color_fondo		;0906   ; el color 0
	ld ix,00a10h		;0909   ; la lista 0x0A10
	call dibujos		;090d
	ld ix,0096ah		;0910   ; la lista 0x096A
	call dibujos		;0914
	call pinta_resto		;0917   ; y lo que queda
	ret			;091a
dc_otra:		; con la carroceria 2 o 3: primero 0x096A y lo que queda, luego 0x09EE, 0x0A10 y la del tipo
	ld ix,0096ah		;091b   ; la lista 0x096A
	call dibujos		;091f
	push hl			;0922   ; donde se quedo
	call 08116h		;0923   ; -> carg2 apaga_pantalla | pantalla negra
	call color_fondo		;0926   ; el color 0
	pop hl			;0929
	call pinta_resto		;092a   ; lo que queda
	ld ix,009eeh		;092d   ; la lista 0x09EE
	call dibujos		;0931
	ld ix,00a10h		;0934   ; la lista 0x0A10
	call dibujos		;0938
	call dibujo_tipo		;093b   ; la del tipo
	ret			;093e
pinta_resto:		; sigue en el HL que dejo la ultima lista: 242 caracteres de 8 x 8 a VRAM 0xD800 (la pagina 1 desde la fila 0xB0: las letras de los ajustes) y los trozos de la suspension, 0x20 x 0x15 en (0xA0, 0x50) de la pagina 3
	ld a,001h		;093f   ; 0xFAF6 = 1
	ld (0faf6h),a		;0941
	ld de,0d800h		;0944   ; a 0xD800...
	ld b,0f2h		;0947   ; ...242 caracteres
	call 08437h		;0949   ; -> carg2 copia_bloques
	ld de,0a050h		;094c   ; en (0xA0, 0x50)...
	ld bc,02015h		;094f   ; ...0x20 x 0x15...
	ld a,003h		;0952   ; ...de la pagina 3
	call 082f3h		;0954   ; -> carg2 manda_bytes
	ret			;0957
dibujo_tipo:		; la lista de dibujos del tipo de carroceria: 0x0A5E si 0xC351 no es 0, 0x0A8A si es 0
	ld ix,00a5eh		;0958   ; con el tipo 1
	ld a,(0c351h)		;095c   ; el tipo
	and a			;095f
	jr nz,L_0966		;0960
	ld ix,00a8ah		;0962   ; con el 0
L_0966:
	call dibujos		;0966   ; los dibujos
	ret			;0969

; ----------------------------------------------------------------------
; DATOS listas_coche: cinco listas de dibujos (sector, cuantos sectores;
;   pagina, y, x, alto, ancho; 0xFE otro sector; 0xFF fin): 0x096A, 0x09EE,
;   0x0A10, 0x0A5E (tipo 1) y 0x0A8A (tipo 0)
;   0x096a..0x0ab6  (332 bytes)
DATA_listas_coche:
	defb 0f0h,001h,020h,000h,000h,000h,040h,040h,000h,000h,040h,040h,040h,000h,000h,080h	; 096a  .. ...@@..@@@...
	defb 040h,040h,000h,000h,0c0h,040h,040h,000h,040h,000h,040h,040h,000h,040h,040h,040h	; 097a  @@...@@.@.@@.@@@
	defb 040h,000h,040h,080h,040h,040h,000h,040h,0c0h,040h,040h,0feh,010h,002h,020h,000h	; 098a  @.@.@@.@.@@... .
	defb 080h,000h,040h,040h,000h,080h,040h,040h,040h,000h,080h,080h,040h,040h,000h,080h	; 099a  ..@@..@@@...@@..
	defb 0c0h,040h,040h,001h,000h,000h,040h,040h,001h,000h,040h,040h,040h,001h,000h,080h	; 09aa  .@@...@@..@@@...
	defb 040h,040h,001h,000h,0c0h,040h,040h,0feh,0d0h,002h,01dh,000h,0c0h,000h,014h,040h	; 09ba  @@...@@........@
	defb 000h,0c0h,040h,014h,040h,000h,0c0h,080h,014h,040h,000h,0c0h,0c0h,014h,040h,001h	; 09ca  ..@.@....@....@.
	defb 040h,000h,020h,040h,001h,040h,040h,020h,040h,001h,040h,080h,020h,040h,001h,040h	; 09da  @. @.@@ @.@. @.@
	defb 0c0h,020h,040h,0ffh,030h,002h,019h,003h,0a0h,000h,050h,030h,003h,0a0h,030h,050h	; 09ea  . @.0.....P0..0P
	defb 030h,003h,0a0h,060h,050h,040h,002h,000h,000h,050h,030h,002h,000h,030h,050h,030h	; 09fa  0..`P@...P0..0P0
	defb 002h,000h,060h,050h,040h,0ffh,050h,002h,01dh,003h,000h,000h,050h,030h,003h,000h	; 0a0a  ..`P@.P.....P0..
	defb 030h,050h,030h,003h,000h,060h,050h,040h,002h,050h,000h,050h,030h,002h,050h,030h	; 0a1a  0P0..`P@.P.P0.P0
	defb 050h,030h,002h,050h,060h,050h,040h,001h,060h,0a0h,050h,030h,0feh,070h,002h,01dh	; 0a2a  P0.P`P@.`.P0.p..
	defb 002h,0a0h,000h,050h,030h,002h,0a0h,030h,050h,030h,002h,0a0h,060h,050h,040h,003h	; 0a3a  ...P0..0P0..`P@.
	defb 050h,000h,050h,030h,003h,050h,030h,050h,030h,003h,050h,060h,050h,040h,001h,060h	; 0a4a  P.P0.P0P0.P`P@.`
	defb 0d0h,050h,030h,0ffh,0b0h,002h,01ch,003h,000h,0a0h,050h,030h,003h,000h,0d0h,050h	; 0a5a  .P0.......P0...P
	defb 030h,002h,0a0h,0a0h,050h,030h,002h,0a0h,0d0h,050h,030h,002h,000h,0a0h,050h,028h	; 0a6a  0...P0...P0...P(
	defb 002h,000h,0c8h,050h,028h,002h,050h,0a0h,050h,028h,002h,050h,0c8h,050h,028h,0ffh	; 0a7a  ...P(.P.P(.P.P(.
	defb 090h,002h,01ch,002h,0a0h,0a0h,050h,030h,002h,0a0h,0d0h,050h,030h,003h,000h,0a0h	; 0a8a  ......P0...P0...
	defb 050h,030h,003h,000h,0d0h,050h,030h,002h,000h,0a0h,050h,028h,002h,000h,0c8h,050h	; 0a9a  P0...P0...P(...P
	defb 028h,002h,050h,0a0h,050h,028h,002h,050h,0c8h,050h,028h,0ffh	; 0aaa  (.P.P(.P.P(.

; ======================================================================
; CODIGO 0x0ab6..0x0b02  (76 bytes)
; ======================================================================


pantalla_batalla:		; la pantalla del coche del BATTLE MODE: LOADING, los dibujos de 256 x 128 de 0x0B70 y 0x0B6A, los rectangulos de 0x0B7C y las copias de 0x0BB0
	call loading_abajo		;0ab6   ; LOADING abajo
	call 08109h		;0ab9   ; -> carg2 enciende_pantalla | pantalla
	ld ix,00b70h		;0abc   ; sectores 0x170 y 0x190: paginas 2 y 3
	call dibujo_grande		;0ac0
	call 08116h		;0ac3   ; -> carg2 apaga_pantalla | pantalla negra
	ld ix,00b6ah		;0ac6   ; sector 0x130: pagina 0
	call dibujo_grande		;0aca
	ld ix,00b7ch		;0acd   ; los rectangulos
	call dibujos		;0ad1
	ld ix,00bb0h		;0ad4   ; las copias
	call copias		;0ad8
	ret			;0adb
pantalla_carroceria:		; la pantalla de la carroceria: LOADING, las cuatro carrocerias de 256 x 128 en las paginas 0 a 3 (0x0B08 y 0x0B02), los rectangulos de 0x0B1A y las copias de 0x0B54
	call loading_abajo		;0adc   ; LOADING abajo
	call 08109h		;0adf   ; -> carg2 enciende_pantalla | pantalla
	ld ix,00b08h		;0ae2   ; sectores 0x150, 0x170 y 0x190: paginas 1, 2 y 3
	call dibujo_grande		;0ae6
	call 08116h		;0ae9   ; -> carg2 apaga_pantalla | pantalla negra
	ld ix,00b02h		;0aec   ; sector 0x130: pagina 0
	call dibujo_grande		;0af0
	ld ix,00b1ah		;0af3   ; los rectangulos
	call dibujos		;0af7
	ld ix,00b54h		;0afa   ; las copias
	call copias		;0afe
	ret			;0b01

; ----------------------------------------------------------------------
; DATOS listas_carroceria: las listas de las dos pantallas: dibujos de 256 x
;   128 (sector; pagina, y, x), rectangulos (pagina, y, x, alto, ancho) y
;   copias (cuantas; 7 bytes cada una)
;   0x0b02..0x0bbf  (189 bytes)
DATA_listas_carroceria:
	defb 030h,001h,000h,000h,000h,0ffh,050h,001h,001h,000h,000h,0feh,070h,001h,002h,000h	; 0b02  0.....P.....p...
	defb 000h,0feh,090h,001h,003h,000h,000h,0ffh,0b0h,001h,01fh,000h,080h,008h,054h,040h	; 0b12  ..............T@
	defb 000h,080h,048h,054h,040h,001h,080h,008h,054h,040h,001h,080h,048h,054h,040h,000h	; 0b22  ..HT@...T@..HT@.
	defb 080h,088h,054h,040h,000h,080h,0c8h,054h,038h,0feh,0d0h,001h,015h,002h,080h,008h	; 0b32  ..T@...T8.......
	defb 054h,040h,002h,080h,048h,054h,040h,003h,080h,008h,054h,040h,003h,080h,048h,054h	; 0b42  T@..HT@...T@..HT
	defb 040h,0ffh,003h,080h,088h,080h,088h,054h,078h,004h,080h,088h,080h,088h,054h,078h	; 0b52  @......Tx.....Tx
	defb 008h,080h,088h,080h,088h,054h,078h,00ch,030h,001h,000h,000h,000h,0ffh,070h,001h	; 0b62  .....Tx.0.....p.
	defb 002h,000h,000h,0feh,090h,001h,003h,000h,000h,0ffh,0b0h,001h,00bh,000h,080h,008h	; 0b72  ................
	defb 054h,040h,000h,080h,048h,054h,040h,0feh,070h,004h,00ah,000h,080h,088h,054h,040h	; 0b82  T@..HT@.p.....T@
	defb 000h,080h,0c8h,054h,038h,0feh,0d0h,001h,015h,002h,080h,008h,054h,040h,002h,080h	; 0b92  ...T8.......T@..
	defb 048h,054h,040h,003h,080h,008h,054h,040h,003h,080h,048h,054h,040h,0ffh,002h,080h	; 0ba2  HT@...T@..HT@...
	defb 088h,080h,088h,054h,078h,008h,080h,088h,080h,088h,054h,078h,00ch	; 0bb2  ...Tx.....Tx.

; ======================================================================
; CODIGO 0x0bbf..0x0c14  (85 bytes)
; ======================================================================


dg_otro:		; 0xFE: el sector va en el byte siguiente
	inc ix		;0bbf
dibujo_grande:		; lee 32 sectores desde el sector de la lista (IX) a 0x4000 y manda a la VRAM cada dibujo de 256 x 128 (pagina, y, x) hasta un 0xFF
	ld e,(ix+000h)		;0bc1   ; el sector
	ld d,(ix+001h)		;0bc4
	inc ix		;0bc7
	inc ix		;0bc9
	push ix		;0bcb
	ld hl,02000h		;0bcd   ; 32 sectores...
	call 08a33h		;0bd0   ; -> carg2 lee_4000_hl | ...a 0x4000
	pop ix		;0bd3
	ld hl,04000h		;0bd5   ; desde el principio
dg_sig:		; el siguiente
	ld a,(ix+000h)		;0bd8
	inc a			;0bdb   ; 0xFF: fin
	jr z,L_0BF8		;0bdc
	inc a			;0bde   ; 0xFE: otro sector
	jr z,dg_otro		;0bdf
	ld a,(ix+000h)		;0be1   ; la pagina
	ld e,(ix+001h)		;0be4   ; y
	ld d,(ix+002h)		;0be7   ; x
	push ix		;0bea
	call manda_256x128		;0bec   ; lo manda
	pop ix		;0bef
	ld bc,00003h		;0bf1
	add ix,bc		;0bf4
	jr dg_sig		;0bf6
L_0BF8:
	ret			;0bf8
manda_256x128:		; 8 rectangulos de 64 x 64: cuatro a lo ancho y otra fila de cuatro debajo
	ld b,008h		;0bf9   ; 8 trozos
L_0BFB:
	push bc			;0bfb
	push af			;0bfc
	push de			;0bfd
	ld bc,04040h		;0bfe   ; de 64 x 64
	call 082f3h		;0c01   ; -> carg2 manda_bytes
	pop de			;0c04
	ld a,d			;0c05   ; x + 64...
	add a,040h		;0c06
	ld d,a			;0c08
	jr nc,L_0C0F		;0c09   ; ...si da la vuelta...
	ld a,e			;0c0b   ; ...y + 64
	add a,040h		;0c0c
	ld e,a			;0c0e
L_0C0F:
	pop af			;0c0f
	pop bc			;0c10
	djnz L_0BFB		;0c11
	ret			;0c13

; ----------------------------------------------------------------------
; DATOS otro_dibujo_grande: 61 bytes de codigo al que no salta nada del
;   trazado: como dibujo_grande, pero cada entrada es un solo trozo de 64 x 64
;   (manda_bytes directo)
;   0x0c14..0x0c51  (61 bytes)
DATA_otro_dibujo_grande:
	defb 0ddh,023h,0ddh,05eh,000h,0ddh,056h,001h,0ddh,023h,0ddh,023h,0ddh,0e5h,021h,000h	; 0c14  .#.^..V..#.#..!.
	defb 020h,0cdh,033h,08ah,0ddh,0e1h,021h,000h,040h,0ddh,07eh,000h,03ch,028h,01dh,03ch	; 0c24   .3...!.@.~.<(.<
	defb 028h,0deh,0ddh,07eh,000h,0ddh,05eh,001h,0ddh,056h,002h,001h,040h,040h,0ddh,0e5h	; 0c34  (..~..^..V..@@..
	defb 0cdh,0f3h,082h,0ddh,0e1h,001h,003h,000h,0ddh,009h,018h,0ddh,0c9h	; 0c44  .............

; ======================================================================
; CODIGO 0x0c51..0x0c95  (68 bytes)
; ======================================================================


dr_otro:		; 0xFE: el sector va en el byte siguiente
	inc ix		;0c51
dibujos:		; lee los sectores de la lista (IX: sector, cuantos) a 0x4000 y manda a la VRAM cada rectangulo (pagina, y, x, alto, ancho) seguidos, hasta un 0xFF
	ld e,(ix+000h)		;0c53   ; el sector...
	ld d,(ix+001h)		;0c56
	ld l,000h		;0c59
	ld h,(ix+002h)		;0c5b   ; ...cuantos
	inc ix		;0c5e
	inc ix		;0c60
	inc ix		;0c62
	push ix		;0c64
	call 08a33h		;0c66   ; -> carg2 lee_4000_hl | a 0x4000
	pop ix		;0c69
	ld hl,04000h		;0c6b   ; desde el principio
L_0C6E:
	ld a,(ix+000h)		;0c6e   ; el siguiente
	inc a			;0c71   ; 0xFF: fin
	jr z,L_0C94		;0c72
	inc a			;0c74   ; 0xFE: otro sector
	jr z,dr_otro		;0c75
	ld a,(ix+000h)		;0c77   ; la pagina
	ld e,(ix+001h)		;0c7a   ; y
	ld d,(ix+002h)		;0c7d   ; x
	ld c,(ix+003h)		;0c80   ; alto
	ld b,(ix+004h)		;0c83   ; ancho
	push ix		;0c86
	call 082f3h		;0c88   ; -> carg2 manda_bytes | lo manda
	pop ix		;0c8b
	ld bc,00005h		;0c8d
	add ix,bc		;0c90
	jr L_0C6E		;0c92
L_0C94:
	ret			;0c94

; ----------------------------------------------------------------------
; DATOS otros_dibujos: 71 bytes de codigo al que no salta nada del trazado:
;   como dibujos, pero copiando con ldirvm (0xFAF6 = 1 mientras)
;   0x0c95..0x0cdc  (71 bytes)
DATA_otros_dibujos:
	defb 0ddh,023h,0ddh,05eh,000h,0ddh,056h,001h,0ddh,023h,0ddh,023h,0ddh,0e5h,021h,000h	; 0c95  .#.^..V..#.#..!.
	defb 020h,0cdh,033h,08ah,0ddh,0e1h,021h,000h,040h,0ddh,07eh,000h,03ch,028h,023h,03ch	; 0ca5   .3...!.@.~.<(#<
	defb 028h,0deh,0ddh,07eh,000h,0ddh,05eh,001h,0ddh,056h,002h,0ddh,04eh,003h,0ddh,046h	; 0cb5  (..~..^..V..N..F
	defb 004h,032h,0f6h,0fah,0ddh,0e5h,0cdh,008h,08dh,0ddh,0e1h,001h,005h,000h,0ddh,009h	; 0cc5  .2..............
	defb 018h,0d7h,0afh,032h,0f6h,0fah,0c9h	; 0cd5

; ======================================================================
; CODIGO 0x0cdc..0x0ce2  (6 bytes)
; ======================================================================


modos:		; el menu de los modos por su paso (0xC301, tabla 0x0CE2)
	ld a,(0c301h)		;0cdc   ; el paso
	call 08075h		;0cdf   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_modos: 0 = pinta, 1 = mueve, 2 = espera
;   0x0ce2..0x0ce8  (6 bytes)
DATA_tabla_modos:
	defb 0e8h,00ch,018h,00dh,052h,00dh	; 0ce2

; ======================================================================
; CODIGO 0x0ce8..0x0d7b  (147 bytes)
; ======================================================================


md_pinta:		; FREE RUN A, FREE RUN B, GRAND PRIX y, con 0xC048 (que se pone aqui a 1: siempre), BATTLE MODE
	xor a			;0ce8
	ld (0c310h),a		;0ce9   ; sin acabar
	call caja_texto		;0cec   ; sin sprites y la caja del texto
	ld hl,00d9ah		;0cef   ; los tres primeros
	call escribe_lista		;0cf2
	ld a,001h		;0cf5   ; 0xC048 = 1...
	ld (0c048h),a		;0cf7
	ld b,003h		;0cfa   ; tres
	ld a,(0c048h)		;0cfc   ; ...BATTLE MODE?
	and a			;0cff
	jr z,L_0D0C		;0d00
	ld b,004h		;0d02   ; cuatro...
	push bc			;0d04
	ld hl,00dc4h		;0d05   ; ...y BATTLE MODE
	call escribe_lista		;0d08
	pop bc			;0d0b
L_0D0C:
	ld a,b			;0d0c
	ld (0c338h),a		;0d0d   ; cuantos hay
	call flecha_modo		;0d10   ; la flecha
md_sig:		; 0xC301 + 1
	ld hl,0c301h		;0d13
	inc (hl)			;0d16
	ret			;0d17
md_mueve:		; arriba o abajo cambian la linea (de 0 a 0xC338 - 1, dando la vuelta); un disparo la acepta y pone el modo
	ld a,(0c007h)		;0d18   ; un disparo?
	and 030h		;0d1b
	jr nz,md_acepta		;0d1d
	ld a,(0c337h)		;0d1f   ; la linea...
	call arriba_abajo		;0d22   ; ...arriba o abajo
	ld hl,0c338h		;0d25
	and a			;0d28
	jp m,md_ultima		;0d29   ; menos de 0?
	cp (hl)			;0d2c   ; pasada la ultima?
	jr c,md_cambia		;0d2d
	xor a			;0d2f   ; a la primera
	jr md_cambia		;0d30
md_ultima:		; a la ultima
	ld a,(hl)			;0d32
	dec a			;0d33
md_cambia:		; si cambio, la flecha y el sonido de mover
	ld hl,0c337h		;0d34
	cp (hl)			;0d37
	ret z			;0d38   ; igual
	ld (hl),a			;0d39   ; la nueva
	call flecha_modo		;0d3a   ; la flecha
	ld a,010h		;0d3d   ; el sonido de mover
	call 09003h		;0d3f   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;0d42
md_acepta:		; el sonido de aceptar, 60 cuadros, el modo y al paso siguiente
	ld a,011h		;0d43   ; el sonido de aceptar
	call 09003h		;0d45   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,03ch		;0d48   ; 60 cuadros
	ld (0c308h),a		;0d4a
	call pon_modo		;0d4d   ; el modo
	jr md_sig		;0d50
md_espera:		; la flecha parpadea durante la espera y luego el menu acaba
	call flecha_fuera3		;0d52   ; la flecha fuera
	ld a,(0c003h)		;0d55   ; el contador de cuadros...
	bit 2,a		;0d58   ; ...en su bit 2...
	call nz,flecha_modo		;0d5a   ; ...la pone
	ld hl,0c308h		;0d5d   ; la espera
	dec (hl)			;0d60
	ret nz			;0d61
	call flecha_modo		;0d62   ; la flecha
	ld a,001h		;0d65   ; acabo
	ld (0c310h),a		;0d67
	ret			;0d6a
pon_modo:		; 0xC047 = tabla 0x0D7B[linea]: FREE RUN A = 1, FREE RUN B = 2, GRAND PRIX = 0, BATTLE = 3
	ld a,(0c337h)		;0d6b   ; la linea
	and 003h		;0d6e
	ld hl,00d7bh		;0d70   ; en la tabla
	call 0806bh		;0d73   ; -> carg2 suma_hl
	ld a,(hl)			;0d76   ; el modo
	ld (0c047h),a		;0d77
	ret			;0d7a

; ----------------------------------------------------------------------
; DATOS linea_modo: 1, 2, 0, 3: el modo de cada linea del menu
;   0x0d7b..0x0d7f  (4 bytes)
DATA_linea_modo:
	defb 001h,002h,000h,003h	; 0d7b

; ======================================================================
; CODIGO 0x0d7f..0x0d8c  (13 bytes)
; ======================================================================


flecha_modo:		; el sprite 0 en la linea elegida (tabla 0x0D8C)
	ld a,(0c337h)		;0d7f   ; la linea
	ld hl,00d8ch		;0d82   ; su (y, x)
	call 08062h		;0d85   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;0d88   ; al sprite 0
	ret			;0d8b

; ----------------------------------------------------------------------
; DATOS flecha_modos: (y, x): y 0x88, 0x98, 0xA8, 0xB8 con x 0x50
;   0x0d8c..0x0d94  (8 bytes)
DATA_flecha_modos:
	defb 088h,050h,098h,050h,0a8h,050h,0b8h,050h	; 0d8c  .P.P.P.P

; ======================================================================
; CODIGO 0x0d94..0x0d9a  (6 bytes)
; ======================================================================


flecha_fuera3:		; el sprite 0 fuera de la pantalla
	ld hl,0c780h		;0d94
	ld (hl),0e0h		;0d97
	ret			;0d99

; ----------------------------------------------------------------------
; DATOS texto_modos: (88, 136) "FREE RUN A", (88, 152) "FREE RUN B", (88, 168)
;   "GRAND PRIX"; en 0x0DC4 (88, 184) "BATTLE MODE"
;   0x0d9a..0x0dd3  (57 bytes)
DATA_texto_modos:
	defb 058h,088h,000h,046h,052h,045h,045h,000h,052h,055h,04eh,000h,041h,0feh,058h,098h	; 0d9a  X..FREE.RUN.A.X.
	defb 000h,046h,052h,045h,045h,000h,052h,055h,04eh,000h,042h,0feh,058h,0a8h,000h,047h	; 0daa  .FREE.RUN.B.X..G
	defb 052h,041h,04eh,044h,000h,050h,052h,049h,058h,0ffh,058h,0b8h,000h,042h,041h,054h	; 0dba  RAND.PRIX.X..BAT
	defb 054h,04ch,045h,000h,04dh,04fh,044h,045h,0ffh	; 0dca  TLE.MODE.

; ======================================================================
; CODIGO 0x0dd3..0x0dd9  (6 bytes)
; ======================================================================


nombre:		; escribir el nombre por su paso (0xC301, tabla 0x0DD9)
	ld a,(0c301h)		;0dd3   ; el paso
	call 08075h		;0dd6   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_nombre: 0 = pinta, 1 = mueve, 2 = END, 3 = espera
;   0x0dd9..0x0de1  (8 bytes)
DATA_tabla_nombre:
	defb 0e1h,00dh,003h,00eh,034h,00eh,046h,00eh	; 0dd9  ....4.F.

; ======================================================================
; CODIGO 0x0de1..0x0eff  (286 bytes)
; ======================================================================


nb_pinta:		; ENTRY YOUR NAME, las letras, la letra 0 y el nombre desde 0xC170 (0xC31A apunta a la letra de antes)
	xor a			;0de1
	ld (0c310h),a		;0de2   ; sin acabar
	call caja_texto		;0de5   ; sin sprites y la caja del texto
	ld hl,00effh		;0de8   ; ENTRY YOUR NAME y las letras
	call escribe_lista		;0deb
	xor a			;0dee   ; la letra 0...
	ld (0c317h),a		;0def
	ld (0c318h),a		;0df2   ; ...y ninguna escrita
	ld hl,0c16fh		;0df5   ; antes del nombre...
	ld (0c31ah),hl		;0df8   ; ...el puntero
	call cuadro_letra		;0dfb   ; el cuadro de la letra
nb_sig:		; 0xC301 + 1
	ld hl,0c301h		;0dfe
	inc (hl)			;0e01
	ret			;0e02
nb_mueve:		; el disparo 1 pone la letra (o acaba con END), el disparo 2 borra la ultima; las cuatro direcciones mueven el cuadro por las 30 letras
	ld a,(0c007h)		;0e03   ; el mando
	bit 4,a		;0e06   ; el disparo 1?
	jr nz,nb_pon		;0e08
	bit 5,a		;0e0a   ; el disparo 2?
	jp nz,nb_borra		;0e0c
	ld a,(0c317h)		;0e0f   ; la letra...
	call mueve_letra		;0e12   ; ...movida
	ld hl,0c317h		;0e15
	cp (hl)			;0e18   ; igual
	ret z			;0e19   ; la nueva
	ld (hl),a			;0e1a
	call cuadro_letra		;0e1b   ; el cuadro
	ld a,010h		;0e1e   ; el sonido de mover
	call 09003h		;0e20   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;0e23
nb_pon:		; la 29 (END) acaba; las otras se escriben, con el sonido
	ld a,(0c317h)		;0e24   ; la letra
	cp 01dh		;0e27   ; END?
	jp z,nb_sig		;0e29
	ld a,012h		;0e2c   ; el sonido 0x12
	call 09003h		;0e2e   ; -> son2fm entrada_pide o son2 entrada_pide
	jp nb_letra		;0e31   ; la pone
nb_end:		; el sonido de aceptar, 60 cuadros y el nombre se cierra con un 0xFF
	ld a,011h		;0e34   ; el sonido de aceptar
	call 09003h		;0e36   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,03ch		;0e39   ; 60 cuadros
	ld (0c308h),a		;0e3b
	ld hl,(0c31ah)		;0e3e   ; detras de la ultima...
	inc hl			;0e41
	ld (hl),0ffh		;0e42   ; ...el fin
	jr nb_sig		;0e44
nb_espera:		; el cuadro parpadea durante la espera y luego acaba
	call cuadro_fuera		;0e46   ; el cuadro fuera
	ld a,(0c003h)		;0e49   ; el contador de cuadros...
	bit 2,a		;0e4c   ; ...en su bit 2...
	call nz,cuadro_letra		;0e4e   ; ...lo pone
	ld hl,0c308h		;0e51   ; la espera
	dec (hl)			;0e54
	ret nz			;0e55
	call cuadro_letra		;0e56   ; el cuadro
	ld a,001h		;0e59   ; acabo
	ld (0c310h),a		;0e5b
	ret			;0e5e
cuadro_letra:		; el sprite 1 sobre la letra 0xC317 (tabla 0x0F65)
	ld a,(0c317h)		;0e5f   ; la letra
	ld hl,00f65h		;0e62   ; su (y, x)
	call 08062h		;0e65   ; -> carg2 palabra_tabla
	ld (0c784h),hl		;0e68   ; al sprite 1
	ret			;0e6b
cuadro_fuera:		; el sprite 1 fuera de la pantalla
	ld hl,0c784h		;0e6c
	ld (hl),0e0h		;0e6f
	ret			;0e71
mueve_letra:		; la letra A segun el mando (0xC304): arriba -10, abajo +10, izquierda -1, derecha +1, dando la vuelta en 30
	ld hl,0c304h		;0e72   ; el mando
	ld b,(hl)			;0e75
	rr b		;0e76   ; arriba?
	jr nc,L_0E7C		;0e78
	sub 00ah		;0e7a   ; una fila menos
L_0E7C:
	rr b		;0e7c   ; abajo?
	jr nc,L_0E82		;0e7e
	add a,00ah		;0e80   ; una fila mas
L_0E82:
	rr b		;0e82   ; izquierda?
	jr nc,L_0E87		;0e84
	dec a			;0e86
L_0E87:
	rr b		;0e87   ; derecha?
	jr nc,L_0E8C		;0e89
	inc a			;0e8b
L_0E8C:
	and a			;0e8c   ; menos de 0?
	jp m,ml_vuelta		;0e8d
	cp 01eh		;0e90   ; menos de 30: vale
	ret c			;0e92
	sub 01eh		;0e93   ; desde el principio
	ret			;0e95
ml_vuelta:		; +30
	add a,01eh		;0e96
	ret			;0e98
nb_letra:		; la letra (0x41 + n: A-Z y las tres de despues) al nombre y a la pantalla, en la casilla siguiente
	call nb_casilla		;0e99   ; la casilla siguiente
	ld a,(0c317h)		;0e9c   ; la letra...
	add a,041h		;0e9f   ; ...en ASCII...
	ld hl,(0c31ah)		;0ea1   ; ...al nombre
	ld (hl),a			;0ea4
	sub 020h		;0ea5   ; su caracter
	push de			;0ea7
	push af			;0ea8
	ld a,03fh		;0ea9   ; la casilla en blanco
	ld b,000h		;0eab   ; pagina 0
	call pinta_opaco		;0ead
	pop af			;0eb0
	pop de			;0eb1
	ld b,000h		;0eb2   ; y la letra
	jp pinta_letra		;0eb4
nb_casilla:		; hasta 8 letras: la x de la siguiente (desde 0xA8 + 8), y el puntero del nombre + 1
	ld de,0a888h		;0eb7   ; (0xA8, 0x88)
	ld a,(0c318h)		;0eba   ; las escritas x 8
	cp 040h		;0ebd   ; ya 8?
	jr nc,L_0ECA		;0ebf
	add a,008h		;0ec1   ; una mas
	ld (0c318h),a		;0ec3
	ld hl,0c31ah		;0ec6   ; el puntero...
	inc (hl)			;0ec9   ; ...+ 1
L_0ECA:
	add a,d			;0eca   ; la x
	ld d,a			;0ecb
	ret			;0ecc
nb_borra:		; el sonido, la ultima letra en blanco y el puntero atras (sin pasar del principio)
	ld a,012h		;0ecd   ; el sonido 0x12
	call 09003h		;0ecf   ; -> son2fm entrada_pide o son2 entrada_pide
	ld de,0a888h		;0ed2   ; (0xA8, 0x88)
	ld a,(0c318h)		;0ed5   ; ninguna escrita?
	and a			;0ed8
	jr z,L_0EE4		;0ed9
	add a,d			;0edb   ; la x de la ultima
	ld d,a			;0edc
	ld a,03fh		;0edd   ; en blanco
	ld b,000h		;0edf
	call pinta_opaco		;0ee1
L_0EE4:
	ld hl,(0c31ah)		;0ee4   ; el puntero...
	dec hl			;0ee7   ; ...atras
	ld (0c31ah),hl		;0ee8
	ld a,(0c318h)		;0eeb   ; una menos
	sub 008h		;0eee
	ld (0c318h),a		;0ef0
	ret p			;0ef3   ; aun hay?
	xor a			;0ef4   ; no: al principio
	ld (0c318h),a		;0ef5
	ld hl,0c16fh		;0ef8
	ld (0c31ah),hl		;0efb
	ret			;0efe

; ----------------------------------------------------------------------
; DATOS texto_nombre: (24, 136) "ENTRY YOUR NAME", la raya del nombre en (176,
;   144), las letras A-J, K-T, U-Z y END en tres filas; desde 0x0F65 la (y, x)
;   del cuadro de cada una de las 30
;   0x0eff..0x0fa1  (162 bytes)
DATA_texto_nombre:
	defb 018h,088h,000h,045h,04eh,054h,052h,059h,000h,059h,04fh,055h,052h,000h,04eh,041h	; 0eff  ...ENTRY.YOUR.NA
	defb 04dh,045h,0feh,0b0h,090h,000h,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,0feh,038h	; 0f0f  ME....^^^^^^^^.8
	defb 098h,000h,041h,000h,042h,000h,043h,000h,044h,000h,045h,000h,046h,000h,047h,000h	; 0f1f  ..A.B.C.D.E.F.G.
	defb 048h,000h,049h,000h,04ah,0feh,038h,0a8h,000h,04bh,000h,04ch,000h,04dh,000h,04eh	; 0f2f  H.I.J.8..K.L.M.N
	defb 000h,04fh,000h,050h,000h,051h,000h,052h,000h,053h,000h,054h,0feh,038h,0b8h,000h	; 0f3f  .O.P.Q.R.S.T.8..
	defb 055h,000h,056h,000h,057h,000h,058h,000h,059h,000h,05ah,000h,05bh,000h,05ch,000h	; 0f4f  U.V.W.X.Y.Z.[.\.
	defb 05dh,000h,045h,04eh,044h,0ffh,098h,038h,098h,048h,098h,058h,098h,068h,098h,078h	; 0f5f  ].END..8.H.X.h.x
	defb 098h,088h,098h,098h,098h,0a8h,098h,0b8h,098h,0c8h,0a8h,038h,0a8h,048h,0a8h,058h	; 0f6f  ...........8.H.X
	defb 0a8h,068h,0a8h,078h,0a8h,088h,0a8h,098h,0a8h,0a8h,0a8h,0b8h,0a8h,0c8h,0b8h,038h	; 0f7f  .h.x...........8
	defb 0b8h,048h,0b8h,058h,0b8h,068h,0b8h,078h,0b8h,088h,0b8h,098h,0b8h,0a8h,0b8h,0b8h	; 0f8f  .H.X.h.x........
	defb 0b8h,0c8h	; 0f9f

; ======================================================================
; CODIGO 0x0fa1..0x0fe2  (65 bytes)
; ======================================================================


circuito_gp:		; la pantalla del circuito del GRAND PRIX: paso 0 la musica 1; paso 1 la pinta con la musica 4 y acaba
	ld a,(0c301h)		;0fa1   ; el paso
	and a			;0fa4
	jr nz,cg_pinta		;0fa5
	xor a			;0fa7   ; sin acabar
	ld (0c310h),a		;0fa8
	ld a,001h		;0fab   ; la musica 1
	call 09003h		;0fad   ; -> son2fm entrada_pide o son2 entrada_pide
	jr $+98		;0fb0
cg_pinta:		; pantalla negra, la pantalla del circuito, pantalla, la musica 4 y acaba
	call 08116h		;0fb2   ; -> carg2 apaga_pantalla | pantalla negra
	call flechas_fuera		;0fb5   ; las flechas fuera
	call color_fondo		;0fb8   ; un color (lista 0x1774)
	call pinta_circuito		;0fbb   ; la pantalla
	call 08109h		;0fbe   ; -> carg2 enciende_pantalla | pantalla
	ld a,004h		;0fc1   ; la musica 4
	call 09003h		;0fc3   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,001h		;0fc6   ; acabo
	ld (0c310h),a		;0fc8
	ret			;0fcb
pinta_circuito:		; fondo, plano del circuito, las rayas del marco, la ficha y la paleta
	call fondo_circuito		;0fcc   ; el fondo
	call dibujo_circuito		;0fcf   ; el plano del circuito
	call marco_plano		;0fd2   ; el marco
	call ficha_carrera		;0fd5   ; la ficha
	call paleta_circuito		;0fd8   ; la paleta
	ret			;0fdb
elige_circuito:		; elegir el circuito (FREE RUN y BATTLE) por su paso (0xC301, tabla 0x0FE2)
	ld a,(0c301h)		;0fdc   ; el paso
	call 08075h		;0fdf   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_circuito: 0 = empieza, 1 = pinta, 2 = mueve, 3 = espera
;   0x0fe2..0x0fea  (8 bytes)
DATA_tabla_circuito:
	defb 0eah,00fh,0f5h,00fh,017h,010h,044h,010h	; 0fe2  ......D.

; ======================================================================
; CODIGO 0x0fea..0x1065  (123 bytes)
; ======================================================================


ec_empieza:		; la musica 1 y al paso siguiente
	xor a			;0fea
	ld (0c310h),a		;0feb   ; sin acabar
	ld a,001h		;0fee   ; la musica 1
	call 09003h		;0ff0   ; -> son2fm entrada_pide o son2 entrada_pide
	jr ec_sig		;0ff3
ec_pinta:		; los fondos, la lista de los 16 circuitos, el plano y la ficha del elegido y la musica 4
	call planos		;0ff5   ; los fondos
	call caja_ficha		;0ff8   ; la caja de la ficha
	call ficha_plano		;0ffb   ; la ficha y el plano
	call caja_texto		;0ffe   ; sin sprites y la caja del texto
	call flecha_circuito		;1001   ; la flecha
	call sprites_vram		;1004   ; los sprites
	ld hl,01371h		;1007   ; los 16 nombres
	call escribe_lista		;100a
	ld a,004h		;100d   ; la musica 4
	call 09003h		;100f   ; -> son2fm entrada_pide o son2 entrada_pide
ec_sig:		; 0xC301 + 1
	ld hl,0c301h		;1012
	inc (hl)			;1015
	ret			;1016
ec_mueve:		; arriba o abajo cambian el circuito (0-15, dando la vuelta) con su ficha y su plano; un disparo lo acepta
	ld a,(0c007h)		;1017   ; un disparo?
	and 030h		;101a
	jr nz,ec_acepta		;101c
	ld a,(0c039h)		;101e   ; el circuito...
	call arriba_abajo		;1021   ; ...arriba o abajo...
	and 00fh		;1024   ; ...de 0 a 15
	ld hl,0c039h		;1026
	cp (hl)			;1029   ; cambio?
	ret z			;102a
	ld (hl),a			;102b   ; el nuevo
	call ficha_plano		;102c   ; la ficha y el plano
	call flecha_circuito		;102f   ; la flecha
	ld a,010h		;1032   ; el sonido de mover
	call 09003h		;1034   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;1037
ec_acepta:		; el sonido de aceptar, 60 cuadros y al paso siguiente
	ld a,011h		;1038   ; el sonido de aceptar
	call 09003h		;103a   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,03ch		;103d   ; 60 cuadros
	ld (0c308h),a		;103f
	jr ec_sig		;1042
ec_espera:		; la flecha parpadea durante la espera; al acabar, con el circuito 14 o 15 (JAPAN, AUSTRALIA) se quitan las flechas
	call flechas_fuera		;1044   ; las flechas fuera
	ld a,(0c003h)		;1047   ; el contador de cuadros...
	bit 2,a		;104a   ; ...en su bit 2...
	call nz,flecha_circuito		;104c   ; ...la pone
	ld hl,0c308h		;104f   ; la espera
	dec (hl)			;1052
	ret nz			;1053
	call flecha_circuito		;1054   ; la flecha
	ld a,(0c039h)		;1057   ; el circuito
	cp 00eh		;105a   ; 14 o mas?
	call nc,flechas_fuera		;105c   ; la quita
	ld a,001h		;105f   ; acabo
	ld (0c310h),a		;1061
	ret			;1064

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1065..0x1083  (30 bytes)
DATA_1065:
	defb 021h,002h,00ah,011h,000h,000h,001h,07ch,074h,03eh,004h,0cdh,0afh,082h,0c9h,021h	; 1065  !......|t>.....!
	defb 000h,000h,011h,002h,00ah,001h,07ch,074h,03eh,001h,0cdh,0afh,082h,0c9h	; 1075  ......|t>.....

; ======================================================================
; CODIGO 0x1083..0x10e7  (100 bytes)
; ======================================================================


caja_ficha:		; borra la caja de la ficha: 0x74 x 0x7C desde (0x0A, 0x02) a 0
	ld hl,00a02h		;1083   ; desde (0x0A, 0x02)...
	ld bc,0747ch		;1086   ; ...0x74 x 0x7C...
	ld a,000h		;1089   ; ...a 0...
	ld d,000h		;108b   ; ...en la pagina 0
	call 08273h		;108d   ; -> carg2 rellena
	ret			;1090
ficha_plano:		; la ficha y el plano del circuito
	call ficha		;1091   ; la ficha
	call plano		;1094   ; el plano
	ret			;1097
ficha:		; el nombre, LENGTH y COURSE RECORD del circuito 0xC039, de la tabla 0x1426
	ld hl,01111h		;1098   ; borra la anterior
	call 08476h		;109b   ; -> carg2 escribe
	ld hl,010e7h		;109e   ; LENGTH y COURSE RECORD
	call escribe_lista		;10a1
	ld a,(0c039h)		;10a4   ; el circuito
	ld hl,01426h		;10a7   ; su ficha
	call 08062h		;10aa   ; -> carg2 palabra_tabla
	ld de,01040h		;10ad   ; (16, 64)...
	ld bc,000ffh		;10b0   ; ...el nombre
	call escribe_letras		;10b3
	inc hl			;10b6   ; detras...
	ld de,04850h		;10b7   ; ...(72, 80)...
	ld bc,000ffh		;10ba   ; ...los km
	call escribe_letras		;10bd
	inc hl			;10c0   ; detras...
	ld de,03868h		;10c1   ; ...(56, 104)...
	ld bc,000ffh		;10c4   ; ...el record
	call escribe_letras		;10c7
	ret			;10ca
plano:		; copia el plano del circuito 0xC039 (tabla 0x2102: de donde y la pagina) a (0x20, 0x08): 0x47 x 0x2D
	ld a,(0c039h)		;10cb   ; el circuito...
	ld b,a			;10ce
	add a,a			;10cf   ; ...por 3
	add a,b			;10d0
	ld hl,02102h		;10d1   ; en la tabla
	call 0806bh		;10d4   ; -> carg2 suma_hl
	ld e,(hl)			;10d7   ; de donde...
	inc hl			;10d8
	ld d,(hl)			;10d9
	inc hl			;10da
	ld a,(hl)			;10db   ; ...y la pagina
	ex de,hl			;10dc
	ld de,02008h		;10dd   ; a (0x20, 0x08)
	ld bc,0472dh		;10e0   ; 0x47 x 0x2D
	call 082afh		;10e3   ; -> carg2 copia
	ret			;10e6

; ----------------------------------------------------------------------
; DATOS texto_ficha: (16, 80) "LENGTH . KM", (16, 96) "COURSE RECORD", (64,
;   104) ". ."
;   0x10e7..0x1111  (42 bytes)
DATA_texto_ficha:
	defb 010h,050h,000h,04ch,045h,04eh,047h,054h,048h,000h,000h,05bh,000h,000h,04bh,04dh	; 10e7  .P.LENGTH..[..KM
	defb 0feh,010h,060h,000h,043h,04fh,055h,052h,053h,045h,000h,052h,045h,043h,04fh,052h	; 10f7  ..`.COURSE.RECOR
	defb 044h,0feh,040h,068h,000h,05bh,000h,000h,05bh,0ffh	; 1107  D.@h.[..[.

; ----------------------------------------------------------------------
; DATOS borra_ficha: la lista de escribe con caracteres en blanco sobre el
;   nombre, los km y el record
;   0x1111..0x1133  (34 bytes)
DATA_borra_ficha:
	defb 010h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh	; 1111  .@..............
	defb 048h,050h,000h,05bh,000h,000h,0feh,038h,068h,000h,05bh,000h,000h,05bh,000h,000h	; 1121  HP.[...8h.[..[..
	defb 000h,0ffh	; 1131

; ======================================================================
; CODIGO 0x1133..0x11b7  (132 bytes)
; ======================================================================


flecha_circuito:		; el sprite 0 en el circuito 0xC039 (tabla 0x1351)
	ld a,(0c039h)		;1133   ; el circuito
	ld hl,01351h		;1136   ; su (y, x)
	call 08062h		;1139   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;113c   ; al sprite 0
	ret			;113f
flechas_fuera:		; los sprites 0 y 1 fuera de la pantalla
	ld hl,0c780h		;1140   ; el 0...
	ld (hl),0e0h		;1143
	ld hl,0c784h		;1145   ; ...y el 1
	ld (hl),0e0h		;1148
	ret			;114a
fondo_circuito:		; las dos paginas de fondo (0xD4 lineas) con el byte 0x66
	ld hl,00000h		;114b   ; desde (0, 0)...
	ld bc,000d4h		;114e   ; ...256 x 212...
	ld a,066h		;1151   ; ...0x66...
	ld d,000h		;1153   ; ...pagina 0
	call 08273h		;1155   ; -> carg2 rellena
	ret			;1158
caja_circuito:		; 0xD8 x 0x40 desde (0x18, 0x88) con 0x11
	ld hl,01888h		;1159   ; desde (0x18, 0x88)...
	ld bc,0d840h		;115c   ; ...0xD8 x 0x40...
	ld a,011h		;115f   ; ...0x11...
	ld d,000h		;1161   ; ...pagina 0
	call 08273h		;1163   ; -> carg2 rellena
	ret			;1166
dibujo_circuito:		; el dibujo del circuito 0xC039 en tres trozos comprimidos: cada uno lee 2 sectores (0x70 + tabla 0x11B7[circuito x 3 + n]) en 0xD000 y los descomprime en un rectangulo de la VRAM
	call circuito_x3		;1167   ; circuito x 3
	call lee_trozo		;116a   ; sus sectores
	ld hl,00414h		;116d   ; a 0x0414...
	ld de,0d000h		;1170   ; ...desde 0xD000...
	ld a,01ch		;1173   ; ...0x1C bytes de ancho
	call 08e0bh		;1175   ; -> carg2 rle_caja
	call circuito_x3		;1178   ; circuito x 3...
	inc a			;117b   ; ...+ 1
	call lee_trozo		;117c
	ld hl,01824h		;117f   ; a 0x1824...
	ld de,0d000h		;1182
	ld a,020h		;1185   ; ...0x20 de ancho
	call 08e0bh		;1187   ; -> carg2 rle_caja
	call circuito_x3		;118a   ; circuito x 3...
	add a,002h		;118d   ; ...+ 2
	call lee_trozo		;118f
	ld hl,01844h		;1192   ; a 0x1844...
	ld de,0d000h		;1195
	ld a,020h		;1198   ; ...0x20 de ancho
	call 08e0bh		;119a   ; -> carg2 rle_caja
	ret			;119d
circuito_x3:		; A = circuito x 3
	ld a,(0c039h)		;119e   ; el circuito
	ld b,a			;11a1
	add a,a			;11a2   ; por 3
	add a,b			;11a3
	ret			;11a4
lee_trozo:		; lee los 2 sectores del trozo A (0x70 + tabla 0x11B7[A]) en 0xD000
	ld hl,011b7h		;11a5   ; en la tabla
	call 0806bh		;11a8   ; -> carg2 suma_hl
	ld a,(hl)			;11ab   ; su numero...
	ld hl,00070h		;11ac   ; ...+ 0x70...
	call 0806bh		;11af   ; -> carg2 suma_hl
	ex de,hl			;11b2   ; ...es el sector
	call 08a20h		;11b3   ; -> carg2 lee_d000_2 | 2 a 0xD000
	ret			;11b6

; ----------------------------------------------------------------------
; DATOS trozos_circuito: 48 bytes, tres por circuito: el sector de cada trozo
;   del dibujo, menos 0x70
;   0x11b7..0x11e7  (48 bytes)
DATA_trozos_circuito:
	defb 000h,001h,003h,005h,006h,007h,009h,00ah,00bh,00dh,00eh,010h,011h,012h,013h,014h	; 11b7  ................
	defb 015h,016h,017h,018h,019h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,024h,025h,026h	; 11c7  .......... !"$%&
	defb 027h,029h,02ah,02ch,02dh,02eh,02fh,030h,031h,033h,035h,036h,038h,039h,03ah,03bh	; 11d7  ')*,-./0135689:.

; ======================================================================
; CODIGO 0x11e7..0x11f0  (9 bytes)
; ======================================================================


marco_plano:		; las 16 rayas de la tabla 0x11F0: cuatro marcos, uno dentro de otro, alrededor del plano
	ld ix,011f0h		;11e7   ; la tabla
	ld b,010h		;11eb   ; 16 rayas
	jp rayas		;11ed

; ----------------------------------------------------------------------
; DATOS rayas_plano: 16 rayas de 5 bytes: y, x, largo, color (1, 3, 5, 5) y 0
;   = horizontal o 1 = vertical
;   0x11f0..0x1240  (80 bytes)
DATA_rayas_plano:
	defb 030h,048h,04fh,001h,001h,031h,049h,04dh,003h,001h,032h,04ah,04bh,005h,001h,033h	; 11f0  0HO..1IM..2JK..3
	defb 04bh,049h,005h,001h,030h,048h,07fh,001h,000h,031h,049h,07dh,003h,000h,032h,04ah	; 1200  KI..0H...1I}..2J
	defb 07bh,005h,000h,033h,04bh,079h,005h,000h,030h,0c7h,04fh,001h,001h,031h,0c6h,04dh	; 1210  {..3Ky..0.O..1.M
	defb 003h,001h,032h,0c5h,04bh,005h,001h,033h,0c4h,049h,005h,001h,07fh,048h,07fh,001h	; 1220  ..2.K..3.I...H..
	defb 000h,07eh,049h,07dh,003h,000h,07dh,04ah,07bh,005h,000h,07ch,04bh,079h,005h,000h	; 1230  .~I}..}J{..|Ky..

; ======================================================================
; CODIGO 0x1240..0x1247  (7 bytes)
; ======================================================================


paleta_circuito:		; los 16 colores de la pantalla del circuito (lista 0x1247)
	ld hl,01247h		;1240
	call 0818dh		;1243   ; -> carg2 paleta_lista
	ret			;1246

; ----------------------------------------------------------------------
; DATOS colores_circuito: los 16 colores (color, rojo-azul, verde) y 0xFF
;   0x1247..0x1278  (49 bytes)
DATA_colores_circuito:
	defb 000h,002h,001h,001h,000h,000h,002h,055h,005h,003h,044h,004h,004h,033h,003h,005h	; 1247  .......U..D..3..
	defb 022h,002h,006h,002h,001h,007h,060h,000h,008h,042h,003h,009h,064h,006h,00ah,003h	; 1257  ".....`..B..d...
	defb 000h,00bh,047h,007h,00ch,003h,005h,00dh,070h,007h,00eh,007h,000h,00fh,077h,007h	; 1267  ..G.....p.....w.
	defb 0ffh	; 1277

; ======================================================================
; CODIGO 0x1278..0x12b8  (64 bytes)
; ======================================================================


ficha_carrera:		; la ficha del GRAND PRIX: la caja, sus rayas, LENGTH, RACE DISTANCE y RACE WEATHER con el nombre, los km y las vueltas del circuito; y el tiempo
	call caja_circuito		;1278   ; la caja
	call rayas_caja		;127b   ; sus rayas
	ld hl,012b8h		;127e   ; los textos
	call escribe_lista		;1281
	ld a,(0c039h)		;1284   ; el circuito
	ld hl,01426h		;1287   ; su ficha
	call 08062h		;128a   ; -> carg2 palabra_tabla
	ld de,07018h		;128d   ; (112, 24)...
	ld bc,000ffh		;1290   ; ...el nombre
	call escribe_letras		;1293
	inc hl			;1296   ; detras...
	ld de,06890h		;1297   ; ...(104, 144)...
	ld bc,000ffh		;129a   ; ...los km
	call escribe_letras		;129d
	inc hl			;12a0   ; detras...
	ld de,000d4h		;12a1   ; ...fuera de la vista (y = 212)...
	ld bc,00000h		;12a4   ; ...y con mascara 0: el record se salta
	call escribe_letras		;12a7
	inc hl			;12aa   ; detras...
	ld de,0a0a0h		;12ab   ; ...(160, 160)...
	ld bc,000ffh		;12ae   ; ...las vueltas
	call escribe_letras		;12b1
	call tiempo		;12b4   ; el tiempo
	ret			;12b7

; ----------------------------------------------------------------------
; DATOS texto_carrera: (40, 144) "LENGTH ... KM", (40, 160) "RACE DISTANCE ...
;   LAPS", (40, 176) "RACE WEATHER" y dos flechas en (166, 176) y (198, 176),
;   entre los tres dibujos del tiempo
;   0x12b8..0x12fc  (68 bytes)
DATA_texto_carrera:
	defb 028h,090h,000h,04ch,045h,04eh,047h,054h,048h,071h,000h,000h,073h,000h,000h,04bh	; 12b8  (..LENGTHq..s..K
	defb 072h,0feh,028h,0a0h,000h,052h,041h,043h,045h,000h,044h,049h,053h,054h,041h,04eh	; 12c8  r.(..RACE.DISTAN
	defb 043h,045h,071h,000h,000h,04ch,041h,050h,053h,0feh,028h,0b0h,000h,052h,041h,043h	; 12d8  CEq..LAPS.(..RAC
	defb 045h,000h,057h,045h,041h,054h,048h,045h,052h,0feh,0a6h,0b0h,000h,070h,0feh,0c6h	; 12e8  E.WEATHER....p..
	defb 0b0h,000h,070h,0ffh	; 12f8

; ======================================================================
; CODIGO 0x12fc..0x1329  (45 bytes)
; ======================================================================


rayas_caja:		; las 8 rayas de la tabla 0x1329: el marco de la caja de la ficha
	ld ix,01329h		;12fc   ; la tabla
	ld b,008h		;1300   ; 8 rayas
rayas:		; B rayas de la tabla IX (y, x, largo, color, direccion)
	push bc			;1302
	push ix		;1303
	ld l,(ix+000h)		;1305   ; y...
	ld h,(ix+001h)		;1308   ; ...x
	ld b,(ix+002h)		;130b   ; el largo
	ld c,(ix+003h)		;130e   ; el color
	ld a,(ix+004h)		;1311   ; 0 = horizontal
	call raya		;1314   ; la raya
	pop ix		;1317
	ld bc,00005h		;1319   ; 5 bytes...
	add ix,bc		;131c   ; ...la siguiente
	pop bc			;131e
	djnz rayas		;131f
	ret			;1321
raya:		; horizontal con A = 0, vertical si no
	and a			;1322   ; horizontal?
	jp z,081c5h		;1323   ; -> carg2 raya_h
	jp 081ffh		;1326   ; -> carg2 raya_v | vertical

; ----------------------------------------------------------------------
; DATOS rayas_caja_t: 8 rayas de 5 bytes: el marco doble de la caja (color 3)
;   0x1329..0x1351  (40 bytes)
DATA_rayas_caja_t:
	defb 088h,018h,03fh,003h,001h,088h,019h,03fh,003h,001h,088h,018h,0d7h,003h,000h,089h	; 1329  ..?....?........
	defb 018h,0d7h,003h,000h,088h,0efh,03fh,003h,001h,088h,0eeh,03fh,003h,001h,0c6h,018h	; 1339  ......?....?....
	defb 0d7h,003h,000h,0c7h,018h,0d7h,003h,000h	; 1349  ........

; ----------------------------------------------------------------------
; DATOS flecha_circuitos: (y, x) de la flecha de cada circuito: los 8 primeros
;   con x 0x18, los otros 8 con x 0x90
;   0x1351..0x1371  (32 bytes)
DATA_flecha_circuitos:
	defb 088h,018h,090h,018h,098h,018h,0a0h,018h,0a8h,018h,0b0h,018h,0b8h,018h,0c0h,018h	; 1351  ................
	defb 088h,090h,090h,090h,098h,090h,0a0h,090h,0a8h,090h,0b0h,090h,0b8h,090h,0c0h,090h	; 1361  ................

; ----------------------------------------------------------------------
; DATOS nombres_circuitos: la lista de escribe con los 16 nombres en dos
;   columnas: BRAZIL ... GREAT BRITAIN en x 32 y WEST GERMANY ... AUSTRALIA en
;   x 152
;   0x1371..0x1426  (181 bytes)
DATA_nombres_circuitos:
	defb 020h,088h,000h,042h,052h,041h,05ah,049h,04ch,0feh,020h,090h,000h,053h,041h,04eh	; 1371   ..BRAZIL. ..SAN
	defb 000h,04dh,041h,052h,049h,04eh,04fh,0feh,020h,098h,000h,04dh,04fh,04eh,041h,043h	; 1381  .MARINO. ..MONAC
	defb 04fh,0feh,020h,0a0h,000h,04dh,045h,058h,049h,043h,04fh,0feh,020h,0a8h,000h,043h	; 1391  O. ..MEXICO. ..C
	defb 041h,04eh,041h,044h,041h,0feh,020h,0b0h,000h,055h,05bh,053h,05bh,041h,05bh,0feh	; 13a1  ANADA. ..U[S[A[.
	defb 020h,0b8h,000h,046h,052h,041h,04eh,043h,045h,0feh,020h,0c0h,000h,047h,052h,045h	; 13b1   ..FRANCE. ..GRE
	defb 041h,054h,000h,042h,052h,049h,054h,041h,049h,04eh,0feh,098h,088h,000h,057h,045h	; 13c1  AT.BRITAIN....WE
	defb 053h,054h,000h,047h,045h,052h,04dh,041h,04eh,059h,0feh,098h,090h,000h,048h,055h	; 13d1  ST.GERMANY....HU
	defb 04eh,047h,041h,052h,059h,0feh,098h,098h,000h,042h,045h,04ch,047h,049h,055h,04dh	; 13e1  NGARY....BELGIUM
	defb 0feh,098h,0a0h,000h,049h,054h,041h,04ch,059h,0feh,098h,0a8h,000h,050h,04fh,052h	; 13f1  ....ITALY....POR
	defb 054h,055h,047h,041h,04ch,0feh,098h,0b0h,000h,053h,050h,041h,049h,04eh,0feh,098h	; 1401  TUGAL....SPAIN..
	defb 0b8h,000h,04ah,041h,050h,041h,04eh,0feh,098h,0c0h,000h,041h,055h,053h,054h,052h	; 1411  ..JAPAN....AUSTR
	defb 041h,04ch,049h,041h,0ffh	; 1421

; ----------------------------------------------------------------------
; DATOS fichas: 16 punteros, uno por circuito, a su ficha: nombre, km, record
;   y vueltas, cada uno acabado en 0xFF
;   0x1426..0x1446  (32 bytes)
DATA_fichas:
	defb 046h,014h,05ch,014h,076h,014h,08ch,014h,0a2h,014h,0b8h,014h,0ceh,014h,0e4h,014h	; 1426  F.\.v...........
	defb 001h,015h,01dh,015h,034h,015h,04bh,015h,060h,015h,078h,015h,08dh,015h,0a2h,015h	; 1436  ....4.K.`.x.....

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1446..0x15bb  (373 bytes)
DATA_1446:
	defb 042h,052h,041h,05ah,049h,04ch,0ffh,035h,000h,030h,033h,0ffh,031h,000h,030h,032h	; 1446  BRAZIL.5.03.1.02
	defb 000h,033h,036h,0ffh,038h,0ffh,053h,041h,04eh,000h,04dh,041h,052h,049h,04eh,04fh	; 1456  .36.8.SAN.MARINO
	defb 0ffh,035h,000h,030h,034h,0ffh,031h,000h,030h,035h,000h,031h,038h,0ffh,037h,0ffh	; 1466  .5.04.1.05.18.7.
	defb 04dh,04fh,04eh,041h,043h,04fh,0ffh,033h,000h,033h,033h,0ffh,030h,000h,035h,038h	; 1476  MONACO.3.33.0.58
	defb 000h,034h,038h,0ffh,038h,0ffh,04dh,045h,058h,049h,043h,04fh,0ffh,034h,000h,034h	; 1486  .48.8.MEXICO.4.4
	defb 032h,0ffh,030h,000h,034h,038h,000h,030h,030h,0ffh,038h,0ffh,043h,041h,04eh,041h	; 1496  2.0.48.00.8.CANA
	defb 044h,041h,0ffh,034h,000h,034h,031h,0ffh,031h,000h,030h,033h,000h,035h,034h,0ffh	; 14a6  DA.4.41.1.03.54.
	defb 037h,0ffh,055h,05bh,053h,05bh,041h,05bh,0ffh,034h,000h,030h,032h,0ffh,031h,000h	; 14b6  7.U[S[A[.4.02.1.
	defb 031h,034h,000h,030h,031h,0ffh,038h,0ffh,046h,052h,041h,04eh,043h,045h,0ffh,033h	; 14c6  14.01.8.FRANCE.3
	defb 000h,038h,031h,0ffh,030h,000h,035h,037h,000h,035h,038h,0ffh,038h,0ffh,047h,052h	; 14d6  .81.0.57.58.8.GR
	defb 045h,041h,054h,000h,042h,052h,049h,054h,041h,049h,04eh,0ffh,034h,000h,037h,038h	; 14e6  EAT.BRITAIN.4.78
	defb 0ffh,030h,000h,035h,033h,000h,032h,030h,0ffh,037h,0ffh,057h,045h,053h,054h,000h	; 14f6  .0.53.20.7.WEST.
	defb 047h,045h,052h,04dh,041h,04eh,059h,0ffh,036h,000h,038h,030h,0ffh,031h,000h,033h	; 1506  GERMANY.6.80.1.3
	defb 039h,000h,031h,030h,0ffh,036h,0ffh,048h,055h,04eh,047h,041h,052h,059h,0ffh,034h	; 1516  9.10.6.HUNGARY.4
	defb 000h,030h,031h,0ffh,031h,000h,030h,033h,000h,032h,038h,0ffh,038h,0ffh,042h,045h	; 1526  .01.1.03.28.8.BE
	defb 04ch,047h,049h,055h,04dh,0ffh,036h,000h,039h,034h,0ffh,031h,000h,033h,030h,000h	; 1536  LGIUM.6.94.1.30.
	defb 032h,033h,0ffh,036h,0ffh,049h,054h,041h,04ch,059h,0ffh,035h,000h,038h,030h,0ffh	; 1546  23.6.ITALY.5.80.
	defb 031h,000h,030h,030h,000h,036h,035h,0ffh,037h,0ffh,050h,04fh,052h,054h,055h,047h	; 1556  1.00.65.7.PORTUG
	defb 041h,04ch,0ffh,034h,000h,033h,035h,0ffh,031h,000h,030h,031h,000h,034h,035h,0ffh	; 1566  AL.4.35.1.01.45.
	defb 038h,0ffh,053h,050h,041h,049h,04eh,0ffh,034h,000h,032h,032h,0ffh,031h,000h,030h	; 1576  8.SPAIN.4.22.1.0
	defb 033h,000h,030h,038h,0ffh,038h,0ffh,04ah,041h,050h,041h,04eh,0ffh,035h,000h,038h	; 1586  3.08.8.JAPAN.5.8
	defb 036h,0ffh,031h,000h,031h,030h,000h,031h,032h,0ffh,037h,0ffh,041h,055h,053h,054h	; 1596  6.1.10.12.7.AUST
	defb 052h,041h,04ch,049h,041h,0ffh,033h,000h,037h,038h,0ffh,031h,000h,030h,032h,000h	; 15a6  RALIA.3.78.1.02.
	defb 034h,030h,0ffh,038h,0ffh	; 15b6

; ======================================================================
; CODIGO 0x15bb..0x163e  (131 bytes)
; ======================================================================


tiempo:		; el tiempo de la carrera (0xC323-0xC325, tres tramos) a suertes y sus tres dibujos de 16 x 16 en y = 172; se copia en 0xC05D-0xC05F
	call echa_tiempo		;15bb   ; a suertes
	ld a,(0c323h)		;15be   ; el primero...
	ld de,090ach		;15c1   ; ...en x 144
	call dibujo_tiempo		;15c4
	ld a,(0c324h)		;15c7   ; el segundo...
	ld de,0b0ach		;15ca   ; ...en x 176
	call dibujo_tiempo		;15cd
	ld a,(0c325h)		;15d0   ; el tercero...
	ld de,0d0ach		;15d3   ; ...en x 208
	call dibujo_tiempo		;15d6
	ld hl,0c323h		;15d9   ; los tres...
	ld de,0c05dh		;15dc   ; ...a 0xC05D...
	ld bc,00003h		;15df   ; ...para la carrera
	ldir		;15e2
	ret			;15e4
dibujo_tiempo:		; el dibujo A del tiempo: los caracteres 0x40 + A x 4 a 0x43 + A x 4 en un cuadrado de 2 x 2
	add a,a			;15e5   ; por 4...
	add a,a			;15e6
	add a,040h		;15e7   ; ...+ 0x40
	ld b,a			;15e9
	call car_sig		;15ea   ; arriba a la izquierda
	ld a,d			;15ed   ; x + 8
	add a,008h		;15ee
	ld d,a			;15f0
	call car_sig		;15f1   ; arriba a la derecha
	ld a,d			;15f4   ; x - 8
	sub 008h		;15f5
	ld d,a			;15f7
	ld a,e			;15f8   ; y + 8
	add a,008h		;15f9
	ld e,a			;15fb
	call car_sig		;15fc   ; abajo a la izquierda
	ld a,d			;15ff   ; x + 8
	add a,008h		;1600
	ld d,a			;1602
	call car_sig		;1603   ; abajo a la derecha
	ret			;1606
car_sig:		; el caracter B en (D, E) de la pagina 0 y B + 1
	push bc			;1607
	push de			;1608
	ld a,b			;1609   ; el caracter
	ld b,000h		;160a   ; pagina 0
	call pinta_opaco		;160c   ; pintado
	pop de			;160f
	pop bc			;1610
	inc b			;1611   ; el siguiente
	ret			;1612
echa_tiempo:		; 0xC323-0xC325 = los tres bytes 0x1684 + 3 x tabla 0x164E[tabla 0x163E[circuito] + contador de cuadros & 31]: cada circuito tira de su trozo de la lista
	ld a,(0c039h)		;1613   ; el circuito
	ld hl,0163eh		;1616   ; su sitio...
	call 0806bh		;1619   ; -> carg2 suma_hl
	ld a,(hl)			;161c   ; ...en la lista
	ld hl,0164eh		;161d
	call 0806bh		;1620   ; -> carg2 suma_hl
	ld a,(0c003h)		;1623   ; el contador de cuadros...
	and 01fh		;1626   ; ...de 0 a 31...
	call 0806bh		;1628   ; -> carg2 suma_hl | ...es la suerte
	ld a,(hl)			;162b   ; el tiempo que sale...
	ld b,a			;162c   ; ...por 3
	add a,a			;162d
	add a,b			;162e
	ld hl,01684h		;162f   ; en la tabla de los tres tramos
	call 0806bh		;1632   ; -> carg2 suma_hl
	ld de,0c323h		;1635   ; a 0xC323
	ld bc,00003h		;1638
	ldir		;163b
	ret			;163d

; ----------------------------------------------------------------------
; DATOS sitio_tiempo: 16 bytes, uno por circuito: donde empiezan sus 32 en la
;   lista 0x164E
;   0x163e..0x164e  (16 bytes)
DATA_sitio_tiempo:
	defb 000h,00ah,00ah,000h,000h,000h,000h,00ch,00eh,00eh,016h,00ch,002h,000h,00eh,000h	; 163e  ................

; ----------------------------------------------------------------------
; DATOS lista_tiempo: la lista de los tiempos que pueden salir (de 0 a 14)
;   0x164e..0x1684  (54 bytes)
DATA_lista_tiempo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 164e  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,003h,003h,003h,003h,003h,003h	; 165e  ................
	defb 004h,005h,004h,005h,005h,008h,00ah,00ah,00ch,00ch,00dh,00dh,00eh,00eh,00bh,00bh	; 166e  ................
	defb 009h,009h,007h,007h,000h,000h	; 167e

; ----------------------------------------------------------------------
; DATOS tramos_tiempo: 15 tiempos de tres bytes: el dibujo de cada tramo de la
;   carrera
;   0x1684..0x16b1  (45 bytes)
DATA_tramos_tiempo:
	defb 000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,000h,000h,000h,001h,002h,000h	; 1684  ................
	defb 003h,002h,001h,002h,002h,001h,002h,003h,003h,001h,002h,003h,002h,000h,003h,002h	; 1694  ................
	defb 002h,003h,000h,001h,002h,002h,002h,002h,002h,003h,002h,002h,000h	; 16a4  .............

; ======================================================================
; CODIGO 0x16b1..0x16d0  (31 bytes)
; ======================================================================


limpia:		; sin sprites y pantalla limpia
	call 08123h		;16b1   ; -> carg2 esconde_sprites | sin sprites
pantalla_limpia:		; pantalla negra, la pagina 0 entera a 0, sin desplazamiento vertical (R#23 = 0) y pantalla
	call 08116h		;16b4   ; -> carg2 apaga_pantalla | pantalla negra
	ld hl,00000h		;16b7   ; desde (0, 0)...
	ld bc,00000h		;16ba   ; ...256 x 256...
	xor a			;16bd   ; ...a 0...
	ld d,000h		;16be   ; ...en la pagina 0
	call 08273h		;16c0   ; -> carg2 rellena
	call 0819bh		;16c3   ; -> carg2 espera_vdp | a que acabe
	ld b,000h		;16c6   ; R#23...
	ld c,017h		;16c8   ; ...= 0
	call 08d95h		;16ca   ; -> carg2 escribe_reg
	jp 08109h		;16cd   ; -> carg2 enciende_pantalla | pantalla

; ----------------------------------------------------------------------
; DATOS borra_23: 10 bytes de codigo al que no salta nada del trazado: las
;   paginas 3 y 2 enteras a 0 (con 0x1709)
;   0x16d0..0x16da  (10 bytes)
DATA_borra_23:
	defb 016h,003h,0cdh,009h,017h,016h,002h,0cdh,009h,017h	; 16d0  ..........

; ======================================================================
; CODIGO 0x16da..0x1709  (47 bytes)
; ======================================================================


borra_paginas:		; las paginas 1 y 0 a 0 y el resto de prepara_pantalla
	ld d,001h		;16da   ; la pagina 1
	call borra_pagina		;16dc
	ld d,000h		;16df   ; la pagina 0
	call borra_pagina		;16e1
prepara_pantalla:		; sprites fuera, la paleta de los menus, sin desplazamiento (0xC022, 0xC023 y R#23 a 0) y 0xFAF6 = 0
	call sprites_fuera		;16e4   ; sprites fuera
	call paleta_menus		;16e7   ; la paleta
	xor a			;16ea
	ld hl,0c022h		;16eb   ; el desplazamiento...
	ld (hl),a			;16ee
	inc hl			;16ef   ; ...a 0
	ld (hl),a			;16f0
	ld b,000h		;16f1   ; R#23...
	ld c,017h		;16f3   ; ...= 0
	call 08d95h		;16f5   ; -> carg2 escribe_reg
	xor a			;16f8   ; 0xFAF6 = 0
	ld (0faf6h),a		;16f9
	ret			;16fc
borra_pagina:		; la pagina D: 256 x 212 a 0
	ld hl,00000h		;16fd   ; desde (0, 0)...
	ld bc,000d4h		;1700   ; ...256 x 212...
	ld a,000h		;1703   ; ...a 0
	call 08273h		;1705   ; -> carg2 rellena
	ret			;1708

; ----------------------------------------------------------------------
; DATOS borra_256: 12 bytes de codigo al que no salta nada del trazado:
;   rellena 256 x 256 desde (0, 0) con 0
;   0x1709..0x1715  (12 bytes)
DATA_borra_256:
	defb 021h,000h,000h,001h,000h,000h,03eh,000h,0cdh,073h,082h,0c9h	; 1709  !.....>..s..

; ======================================================================
; CODIGO 0x1715..0x173c  (39 bytes)
; ======================================================================


sprites_fuera:		; los 32 sprites de la copia (0xC780) con y = 0xE0, fuera de la vista
	ld hl,0c780h		;1715   ; la copia
	ld b,020h		;1718   ; 32 sprites
	ld a,0e0h		;171a   ; y = 0xE0
L_171C:
	ld (hl),a			;171c
	inc hl			;171d   ; cuatro bytes...
	inc hl			;171e
	inc hl			;171f
	inc hl			;1720
	djnz L_171C		;1721   ; ...cada uno
	ret			;1723
caja_texto:		; sprites fuera y la caja de los menus: 0xF0 x 0x48 desde (0x0C, 0x84) con 0x22
	call sprites_fuera		;1724   ; sprites fuera
	ld hl,00c84h		;1727   ; desde (0x0C, 0x84)...
	ld bc,0f048h		;172a   ; ...0xF0 x 0x48...
	ld a,022h		;172d   ; ...0x22...
	ld d,000h		;172f   ; ...pagina 0
	call 08273h		;1731   ; -> carg2 rellena
	ret			;1734
paleta_menus:		; los 16 colores de los menus (lista 0x173C)
	ld hl,0173ch		;1735   ; la lista
	call 0818dh		;1738   ; -> carg2 paleta_lista
	ret			;173b

; ----------------------------------------------------------------------
; DATOS colores_menus: los 16 colores de los menus (color, rojo-azul, verde) y
;   0xFF
;   0x173c..0x176d  (49 bytes)
DATA_colores_menus:
	defb 000h,003h,001h,001h,000h,000h,002h,023h,002h,003h,045h,004h,004h,056h,005h,005h	; 173c  .......#..E..V..
	defb 067h,006h,006h,030h,000h,007h,050h,000h,008h,070h,000h,009h,074h,004h,00ah,060h	; 174c  g..0..P..p..t..`
	defb 003h,00bh,070h,004h,00ch,074h,006h,00dh,004h,003h,00eh,007h,006h,00fh,077h,007h	; 175c  ..p..t........w.
	defb 0ffh	; 176c

; ======================================================================
; CODIGO 0x176d..0x1774  (7 bytes)
; ======================================================================


color_fondo:		; el color 0 a azul oscuro (lista 0x1774)
	ld hl,01774h		;176d   ; la lista
	call 0818dh		;1770   ; -> carg2 paleta_lista
	ret			;1773

; ----------------------------------------------------------------------
; DATOS color_0: el color 0 = rojo-azul 0x03, verde 1; 0xFF
;   0x1774..0x1778  (4 bytes)
DATA_color_0:
	defb 000h,003h,001h,0ffh	; 1774

; ======================================================================
; CODIGO 0x1778..0x17a1  (41 bytes)
; ======================================================================


loading_abajo:		; la caja y LOADING en (100, 192) de las cuatro paginas
	ld b,004h		;1778   ; 4 paginas
	ld d,000h		;177a
L_177C:
	push bc			;177c   ; la pagina
	push de			;177d
	push de			;177e
	ld hl,05ebdh		;177f   ; desde (0x5E, 0xBD)...
	ld bc,0440fh		;1782   ; ...0x44 x 0x0F...
	ld a,0ffh		;1785   ; ...0xFF: el borde
	call 08273h		;1787   ; -> carg2 rellena
	pop de			;178a
	ld hl,060beh		;178b   ; desde (0x60, 0xBE)...
	ld bc,0400dh		;178e   ; ...0x40 x 0x0D...
	xor a			;1791   ; ...0: el fondo
	call 08273h		;1792   ; -> carg2 rellena
	pop de			;1795
	inc d			;1796   ; la pagina siguiente
	pop bc			;1797
	djnz L_177C		;1798
	ld hl,017a1h		;179a   ; LOADING en las cuatro
	call escribe_lista		;179d
	ret			;17a0

; ----------------------------------------------------------------------
; DATOS texto_loading4: (100, 192) "LOADING" en las paginas 0, 1, 2 y 3
;   0x17a1..0x17cd  (44 bytes)
DATA_texto_loading4:
	defb 064h,0c0h,000h,04ch,04fh,041h,044h,049h,04eh,047h,0feh,064h,0c0h,001h,04ch,04fh	; 17a1  d..LOADING.d..LO
	defb 041h,044h,049h,04eh,047h,0feh,064h,0c0h,002h,04ch,04fh,041h,044h,049h,04eh,047h	; 17b1  ADING.d..LOADING
	defb 0feh,064h,0c0h,003h,04ch,04fh,041h,044h,049h,04eh,047h,0ffh	; 17c1  .d..LOADING.

; ======================================================================
; CODIGO 0x17cd..0x17d4  (7 bytes)
; ======================================================================


loading_p1:		; LOADING en (100, 96) de la pagina 1
	ld hl,017d4h		;17cd   ; el texto
	call escribe_lista		;17d0
	ret			;17d3

; ----------------------------------------------------------------------
; DATOS texto_loading_p1: (100, 96) "LOADING" en la pagina 1 y lo que sigue
;   0x17d4..0x180a  (54 bytes)
DATA_texto_loading_p1:
	defb 064h,060h,001h,04ch,04fh,041h,044h,049h,04eh,047h,0ffh,0ddh,046h,000h,0ddh,023h	; 17d4  d`.LOADING..F..#
	defb 0ddh,0e5h,0c5h,0ddh,06eh,000h,0ddh,066h,001h,0ddh,05eh,002h,0ddh,056h,003h,0ddh	; 17e4  ....n..f..^..V..
	defb 04eh,004h,0ddh,046h,005h,0ddh,07eh,006h,0cdh,0afh,082h,0c1h,0ddh,0e1h,011h,007h	; 17f4  N..F..~.........
	defb 000h,0ddh,019h,010h,0dbh,0c9h	; 1804

; ======================================================================
; CODIGO 0x180a..0x180e  (4 bytes)
; ======================================================================


escribe_lista:		; escribe la lista de textos HL: (x, y, pagina, letras...), 0xFE = otro, 0xFF = fin; transparente, con la mascara C = 0xFF
	ld c,0ffh		;180a   ; mascara 0xFF
	jr $+7		;180c   ; a la primera

; ----------------------------------------------------------------------
; DATOS con_mascara: 4 bytes de codigo al que no salta nada del trazado: ld
;   c,0 y a la primera (escribiria en blanco)
;   0x180e..0x1812  (4 bytes)
DATA_con_mascara:
	defb 00eh,000h,018h,001h	; 180e

; ======================================================================
; CODIGO 0x1812..0x18a0  (142 bytes)
; ======================================================================


el_sig:		; 0xFE: el siguiente
	inc hl			;1812
escribe_uno:		; (x, y, pagina) y sus letras
	ld d,(hl)			;1813   ; x
	inc hl			;1814
	ld e,(hl)			;1815   ; y
	inc hl			;1816
	ld b,(hl)			;1817   ; la pagina
	inc hl			;1818
escribe_letras:		; letras hasta 0xFF (fin) o 0xFE (otro); las que van desde '0' son el caracter - 0x20 de la fuente
	ld a,(hl)			;1819   ; la letra
	inc a			;181a   ; 0xFF: fin
	ret z			;181b
	inc a			;181c   ; 0xFE: otro
	jr z,el_sig		;181d
	ld a,(hl)			;181f   ; la letra
	inc hl			;1820
	cp 030h		;1821   ; desde '0'...
	jr c,L_1827		;1823
	sub 020h		;1825   ; ...- 0x20
L_1827:
	and c			;1827   ; la mascara
	call pinta_letra		;1828   ; pintada
	ld a,d			;182b   ; x...
	add a,008h		;182c   ; ...+ 8
	ld d,a			;182e
	jr escribe_letras		;182f
pinta_opaco:		; el caracter A de la fuente en (D, E) de la pagina B, tapando lo de debajo
	push bc			;1831
	push hl			;1832
	push de			;1833
	push bc			;1834
	call 084e0h		;1835   ; -> carg2 en_fuente | donde esta
	ld bc,00808h		;1838   ; 8 x 8
	pop af			;183b   ; la pagina...
	add a,a			;183c   ; ...x 4...
	add a,a			;183d
	or 001h		;183e   ; ...y desde la 1
	call 082afh		;1840   ; -> carg2 copia | copia
	pop de			;1843
	pop hl			;1844
	pop bc			;1845
	ret			;1846
pinta_letra:		; el caracter A de la fuente en (D, E) de la pagina B, transparente (LMMM con TIMP)
	push bc			;1847
	push hl			;1848
	push de			;1849
	push bc			;184a
	call 084e0h		;184b   ; -> carg2 en_fuente | donde esta
	ld bc,00808h		;184e   ; 8 x 8
	pop af			;1851   ; la pagina...
	rlca			;1852   ; ...x 16...
	rlca			;1853
	rlca			;1854
	rlca			;1855
	or 048h		;1856   ; ...desde la 1 y TIMP
	call 08386h		;1858   ; -> carg2 copia_logica | copia
	pop de			;185b
	pop hl			;185c
	pop bc			;185d
	ret			;185e
sprites_vram:		; la copia de los sprites (0xC780, 128 bytes) a la tabla de atributos (VRAM 0x7600)
	ld de,07600h		;185f   ; a 0x7600...
	ld hl,0c780h		;1862   ; ...desde 0xC780...
	ld bc,00080h		;1865   ; ...32 sprites
	call 08d08h		;1868   ; -> carg2 ldirvm
	ret			;186b
fuente:		; la fuente: borra las filas 0xD4-0xFF de la pagina 1, pinta los 46 caracteres en color 15, dos mas de 1 bit (0x18A0) en colores 15 y 2, y los 20 caracteres de color (0x18DB, los dibujos del tiempo) desde VRAM 0xF200
	ld hl,000d4h		;186c   ; desde (0, 0xD4)...
	ld bc,0002ch		;186f   ; ...256 x 0x2C...
	xor a			;1872   ; ...a 0...
	ld d,001h		;1873   ; ...en la pagina 1
	call 08273h		;1875   ; -> carg2 rellena
	call 08e58h		;1878   ; -> carg2 fuente_15 | la fuente del disco
	ld a,001h		;187b   ; 0xFAF6 = 1
	ld (0faf6h),a		;187d
	ld hl,018a0h		;1880   ; el primero...
	ld de,0f0dch		;1883   ; ...en (0xF0, 0xDC)...
	ld c,00fh		;1886   ; ...color 15
	ld b,001h		;1888
	call 083d2h		;188a   ; -> carg2 pinta_letras
	ld c,002h		;188d   ; el segundo...
	ld b,001h		;188f   ; ...color 2
	call 083d2h		;1891   ; -> carg2 pinta_letras
	ld hl,018dbh		;1894   ; los 20...
	ld de,0f200h		;1897   ; ...a 0xF200...
	ld b,014h		;189a   ; ...de 8 x 8
	call 08437h		;189c   ; -> carg2 copia_bloques
	ret			;189f

; ----------------------------------------------------------------------
; DATOS dos_letras: dos caracteres de 1 bit: una raya arriba (0xFF y siete 0)
;   y un cuadro lleno (ocho 0xFF)
;   0x18a0..0x18b0  (16 bytes)
DATA_dos_letras:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 18a0  ................

; ======================================================================
; CODIGO 0x18b0..0x18db  (43 bytes)
; ======================================================================


mando_rep:		; 0xC304 = lo recien pulsado del mando; si una direccion se mantiene 16 cuadros, se repite (0xC008 & 0x0F)
	ld hl,0c305h		;18b0   ; la cuenta
	ld a,(0c007h)		;18b3   ; lo recien pulsado...
	ld (0c304h),a		;18b6   ; ...es lo que vale
	and 00fh		;18b9   ; una direccion nueva?
	jr z,L_18C0		;18bb
	xor a			;18bd   ; la cuenta a 0
	ld (hl),a			;18be
	ret			;18bf
L_18C0:
	inc (hl)			;18c0   ; un cuadro mas
	ld a,(hl)			;18c1
	and 00fh		;18c2   ; cada 16...
	ret nz			;18c4
	ld a,(0c304h)		;18c5   ; ...se suman...
	ld b,a			;18c8
	ld a,(0c008h)		;18c9   ; ...las direcciones mantenidas
	and 00fh		;18cc
	or b			;18ce
	ld (0c304h),a		;18cf   ; 0xC304
	ret			;18d2
mando_cero:		; la cuenta y 0xC304 a 0
	xor a			;18d3
	ld (0c305h),a		;18d4
	ld (0c304h),a		;18d7
	ret			;18da

; ----------------------------------------------------------------------
; DATOS dibujos_tiempo: 20 caracteres de 8 x 8 en color (32 bytes cada uno):
;   los dibujos del tiempo, cuatro por dibujo
;   0x18db..0x1b5b  (640 bytes)
DATA_dibujos_tiempo:
	defb 011h,011h,011h,017h,011h,011h,011h,017h,011h,071h,011h,011h,011h,017h,011h,017h	; 18db  .........q......
	defb 011h,011h,017h,077h,011h,011h,077h,077h,011h,011h,077h,077h,077h,017h,077h,077h	; 18eb  ...w..ww..www.ww
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,071h,011h,011h,017h,011h,011h	; 18fb  ..........q.....
	defb 077h,011h,011h,011h,077h,071h,011h,011h,077h,071h,011h,011h,077h,077h,017h,071h	; 190b  w...wq..wq..ww.q
	defb 011h,011h,077h,077h,011h,011h,077h,077h,011h,011h,017h,077h,011h,017h,011h,017h	; 191b  ..ww..ww...w....
	defb 011h,071h,011h,011h,011h,011h,011h,017h,011h,011h,011h,017h,011h,011h,011h,011h	; 192b  .q..............
	defb 077h,071h,011h,011h,077h,071h,011h,011h,077h,011h,011h,011h,011h,017h,011h,011h	; 193b  wq..wq..w.......
	defb 011h,011h,071h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 194b  ..q.............
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 195b  ................
	defb 011h,011h,011h,011h,011h,011h,044h,044h,011h,044h,044h,044h,014h,044h,044h,044h	; 196b  ......DD.DDD.DDD
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 197b  ................
	defb 011h,011h,011h,011h,044h,011h,011h,011h,045h,044h,011h,011h,044h,044h,044h,011h	; 198b  ....D...ED..DDD.
	defb 054h,044h,044h,044h,055h,054h,044h,044h,015h,055h,055h,055h,011h,015h,055h,055h	; 199b  TDDDUTDD.UUU..UU
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 19ab  ................
	defb 044h,044h,044h,044h,044h,044h,044h,055h,055h,055h,055h,051h,055h,051h,011h,011h	; 19bb  DDDDDDDUUUUQUQ..
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 19cb  ................
	defb 011h,0b1h,01bh,011h,01bh,011h,0b1h,011h,0b1h,01bh,011h,011h,011h,011h,01eh,0eeh	; 19db  ................
	defb 011h,01eh,0e2h,022h,011h,0eeh,02eh,0eeh,011h,0eeh,0eeh,0eeh,01eh,0eeh,0eeh,0eeh	; 19eb  ..."............
	defb 011h,011h,0b1h,01bh,021h,01bh,011h,0b1h,021h,0b1h,01bh,011h,0eeh,0eeh,011h,011h	; 19fb  ....!...!.......
	defb 0eeh,0eeh,0eeh,011h,0eeh,0eeh,0eeh,0e1h,0eeh,0eeh,0eeh,0e1h,0eeh,0eeh,0eeh,0eeh	; 1a0b  ................
	defb 01eh,0e1h,01eh,0e1h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 1a1b  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,01eh,011h,011h,011h,011h,0eeh	; 1a2b  ................
	defb 021h,0eeh,011h,0eeh,021h,011h,011h,011h,021h,011h,011h,011h,021h,011h,011h,011h	; 1a3b  !...!...!...!...
	defb 021h,011h,011h,011h,0e1h,011h,011h,011h,0e1h,011h,011h,011h,011h,011h,011h,011h	; 1a4b  !...............
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,017h,011h,011h	; 1a5b  ................
	defb 011h,011h,071h,011h,011h,011h,011h,011h,011h,011h,011h,077h,011h,011h,044h,044h	; 1a6b  ..q........w..DD
	defb 011h,011h,011h,011h,011h,011h,011h,011h,071h,011h,011h,011h,071h,011h,017h,011h	; 1a7b  ........q...q...
	defb 011h,011h,071h,011h,071h,011h,011h,011h,077h,071h,011h,011h,044h,077h,011h,011h	; 1a8b  ..q.q...wq..Dw..
	defb 011h,044h,044h,044h,014h,044h,044h,044h,054h,044h,044h,044h,055h,054h,044h,044h	; 1a9b  .DDD.DDDTDDDUTDD
	defb 015h,055h,055h,055h,011h,015h,055h,055h,011h,011h,011h,011h,011h,011h,011h,011h	; 1aab  .UUU..UU........
	defb 045h,044h,011h,011h,044h,044h,044h,077h,044h,044h,044h,044h,044h,044h,044h,055h	; 1abb  ED..DDDwDDDDDDDU
	defb 055h,055h,055h,051h,055h,051h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 1acb  UUUQUQ..........
	defb 0d1h,011h,011h,011h,0ddh,011h,011h,011h,0ddh,0d1h,011h,011h,0ddh,0ddh,011h,011h	; 1adb  ................
	defb 0ddh,0d1h,011h,011h,0ddh,011h,011h,011h,0d1h,011h,011h,011h,011h,011h,011h,011h	; 1aeb  ................
	defb 011h,011h,011h,011h,011h,01fh,0f1h,011h,011h,01fh,0f1h,011h,011h,011h,011h,011h	; 1afb  ................
	defb 011h,011h,011h,011h,011h,01fh,0f1h,011h,011h,01fh,0f1h,011h,011h,011h,011h,011h	; 1b0b  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0ffh,0ffh,0f1h	; 1b1b  ................
	defb 0ffh,01fh,0f1h,0f1h,0ffh,01fh,0f1h,0f1h,0ffh,01fh,0f1h,0f1h,011h,011h,011h,011h	; 1b2b  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 1b3b  ................
	defb 011h,011h,011h,011h,011h,01fh,0f1h,011h,011h,01fh,0f1h,011h,011h,011h,011h,011h	; 1b4b  ................

; ======================================================================
; CODIGO 0x1b5b..0x1b9a  (63 bytes)
; ======================================================================


pagina_vista:		; la pagina A a la vista (R#2 = A x 32 + 0x3F), R#25 = 7 y el desplazamiento R#26 = 0 (A par) o 0xE0 (A impar), R#27 = 0; acaba con di (sin ei)
	push af			;1b5b   ; A...
	add a,a			;1b5c   ; ...x 32...
	add a,a			;1b5d
	add a,a			;1b5e
	add a,a			;1b5f
	add a,a			;1b60
	or 03fh		;1b61   ; ...+ 0x3F
	ld b,a			;1b63
	pop af			;1b64
	and 001h		;1b65   ; par?
	ld l,000h		;1b67   ; R#26 = 0...
	jr z,L_1B6D		;1b69
	ld l,0e0h		;1b6b   ; ...o 0xE0
L_1B6D:
	ld h,000h		;1b6d   ; R#27 = 0
	di			;1b6f
	ld a,(0c02fh)		;1b70   ; el puerto del VDP...
	ld c,a			;1b73
	inc c			;1b74   ; ...+ 1
	ld a,b			;1b75
	out (c),a		;1b76   ; R#2
	ld a,082h		;1b78
	out (c),a		;1b7a
	ld a,007h		;1b7c   ; R#25 = 7
	out (c),a		;1b7e
	ld a,099h		;1b80
	out (c),a		;1b82
	out (c),l		;1b84   ; R#26
	ld a,09ah		;1b86
	out (c),a		;1b88
	nop			;1b8a
	out (c),h		;1b8b   ; R#27
	inc a			;1b8d
	out (c),a		;1b8e
	di			;1b90   ; sin interrupciones
	ret			;1b91
puntos:		; tres cifras BCD (las centenas en HL + 1 y las dos de HL) en (D, E), sin ceros a la izquierda
	inc hl			;1b92   ; la alta primero
	ld b,003h		;1b93   ; tres cifras
	ld c,000h		;1b95   ; en blanco hasta la primera que no sea 0
	jp L_1BA9		;1b97

; ----------------------------------------------------------------------
; DATOS c_cero: ld c,0: dos bytes que no se ejecutan
;   0x1b9a..0x1b9c  (2 bytes)
DATA_c_cero:
	defb 00eh,000h	; 1b9a

; ======================================================================
; CODIGO 0x1b9c..0x1bcc  (48 bytes)
; ======================================================================


cifras_par:		; las dos de un byte
	dec b			;1b9c   ; la ultima?
	jr nz,dos_cifras		;1b9d
	ld c,0ffh		;1b9f   ; ...el 0 se pinta
dos_cifras:		; las dos cifras BCD de (HL) en (D, E), en blanco los ceros de la izquierda (C = 0) hasta la ultima
	ld a,(hl)			;1ba1
	rra			;1ba2   ; la alta
	rra			;1ba3
	rra			;1ba4
	rra			;1ba5
	call cifra		;1ba6
L_1BA9:
	ld a,(hl)			;1ba9   ; la baja
	dec b			;1baa   ; la ultima?
	jr nz,L_1BAF		;1bab
	ld c,0ffh		;1bad   ; si: el 0 se pinta
L_1BAF:
	inc b			;1baf
	call cifra		;1bb0   ; pintada
	dec hl			;1bb3   ; el byte de antes
	djnz cifras_par		;1bb4
	ret			;1bb6
cifra:		; la cifra A (0x10 + A en la fuente: '0'-'9'); en blanco si es un 0 de la izquierda (C = 0)
	and 00fh		;1bb7   ; la cifra
	jr z,L_1BBD		;1bb9   ; 0: sigue la mascara
	ld c,0ffh		;1bbb   ; las de despues se pintan
L_1BBD:
	add a,010h		;1bbd   ; su caracter
	and c			;1bbf   ; la mascara
	push bc			;1bc0
	ld b,000h		;1bc1   ; pagina 0
	call pinta_letra		;1bc3   ; pintada
	pop bc			;1bc6
	ld a,d			;1bc7   ; x...
	add a,008h		;1bc8   ; ...+ 8
	ld d,a			;1bca
	ret			;1bcb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1bcc..0x1bf8  (44 bytes)
DATA_1BCC:
	defb 07eh,01fh,01fh,01fh,01fh,0cdh,0d5h,01bh,07eh,0e6h,00fh,0c6h,010h,006h,000h,0cdh	; 1bcc  ~.......~.......
	defb 047h,018h,07ah,0c6h,008h,057h,0c9h,00eh,000h,07eh,01fh,01fh,01fh,01fh,0e6h,00fh	; 1bdc  G.z..W...~......
	defb 028h,002h,00eh,0ffh,0cdh,0f8h,01bh,07eh,0e6h,00fh,00eh,0ffh	; 1bec  (......~....

; ======================================================================
; CODIGO 0x1bf8..0x1cd0  (216 bytes)
; ======================================================================


cifra_b:		; el caracter 0x10 + A con la mascara C en (D, E) de la pagina 0 y x + 8
	add a,010h		;1bf8   ; su caracter
	and c			;1bfa   ; la mascara
	ld b,000h		;1bfb   ; pagina 0
	call pinta_letra		;1bfd   ; pintada
	ld a,d			;1c00   ; x...
	add a,008h		;1c01   ; ...+ 8
	ld d,a			;1c03
	ret			;1c04
numero_carrera:		; el byte (HL) (de 0 a 15) pasado a BCD en 0xD000 y sus dos cifras
	ld a,(hl)			;1c05   ; el numero
	add a,000h		;1c06   ; a BCD...
	daa			;1c08
	ld hl,0d000h		;1c09   ; ...en 0xD000
	ld (hl),a			;1c0c
dos_cifras_b:		; igual, con la alta en blanco si es 0
	ld c,000h		;1c0d   ; C = 0: aun en blanco
	ld a,(hl)			;1c0f   ; la cifra alta
	rra			;1c10
	rra			;1c11
	rra			;1c12
	rra			;1c13
	and 00fh		;1c14
	jr z,L_1C1A		;1c16   ; la alta 0: en blanco
	ld c,0ffh		;1c18   ; C = 0xFF
L_1C1A:
	call cifra_b		;1c1a   ; la alta
	ld a,(hl)			;1c1d   ; la baja...
	and 00fh		;1c1e
	ld c,0ffh		;1c20   ; ...siempre
	call cifra_b		;1c22
	ret			;1c25
sprites_menu:		; los dibujos y los colores de los sprites de los menus: la flecha (0), el cuadro de las letras (1), los sprites 2, 3, 4 y 31
	xor a			;1c26   ; 0xFAF6 = 0
	ld (0faf6h),a		;1c27
	call sprite1		;1c2a   ; el sprite 1
sprites_resto:		; los demas
	call dibujo_flecha		;1c2d   ; el dibujo 0: la flecha
	call sprite0		;1c30   ; el sprite 0, color 15
	call sprite2		;1c33   ; el sprite 2, color 12
	call sprite3		;1c36   ; el sprite 3, color 12
	call sprite4		;1c39   ; el sprite 4, color 10
	call dibujo_abajo		;1c3c   ; el dibujo 60: un triangulo hacia abajo
	call sprite31		;1c3f   ; el sprite 31, color 10
	ret			;1c42
dibujo_flecha:		; el dibujo 0 de los sprites (0x2082, 32 bytes: un triangulo hacia la derecha) a VRAM 0x7800
	ld hl,02082h		;1c43   ; desde 0x2082...
	ld de,07800h		;1c46   ; ...a 0x7800...
	ld bc,00020h		;1c49   ; ...un dibujo de 16 x 16
	call 08d08h		;1c4c   ; -> carg2 ldirvm
	ret			;1c4f
dibujo_abajo:		; el dibujo 60 (0x20A2: un triangulo hacia abajo) a VRAM 0x7F80
	ld hl,020a2h		;1c50   ; desde 0x20A2...
	ld de,07f80h		;1c53   ; ...a 0x7F80...
	ld bc,00020h		;1c56   ; ...un dibujo
	call 08d08h		;1c59   ; -> carg2 ldirvm
	ret			;1c5c
sprite0:		; el sprite 0 (0x1CD0: fuera de la vista, dibujo 0) a la copia y sus 16 lineas en color 15
	ld hl,01cd0h		;1c5d   ; desde 0x1CD0...
	ld de,0c780h		;1c60   ; ...al sprite 0...
	ld bc,00004h		;1c63   ; ...4 bytes
	ldir		;1c66
	ld hl,07400h		;1c68   ; sus colores...
	ld bc,00010h		;1c6b   ; ...16 lineas...
	ld a,00fh		;1c6e   ; ...color 15
	call 08d1bh		;1c70   ; -> carg2 rellena_vram
	ret			;1c73
sprite2:		; el sprite 2 (0x1CD4) con color 12
	ld hl,01cd4h		;1c74   ; desde 0x1CD4...
	ld de,0c788h		;1c77   ; ...al sprite 2
	ld bc,00004h		;1c7a
	ldir		;1c7d
	ld hl,07420h		;1c7f   ; sus colores...
	ld bc,00010h		;1c82
	ld a,00ch		;1c85   ; ...color 12
	call 08d1bh		;1c87   ; -> carg2 rellena_vram
	ret			;1c8a
sprite3:		; el sprite 3 (0x1CD4) con color 12
	ld hl,01cd4h		;1c8b   ; desde 0x1CD4...
	ld de,0c78ch		;1c8e   ; ...al sprite 3
	ld bc,00004h		;1c91
	ldir		;1c94
	ld hl,07430h		;1c96   ; sus colores...
	ld bc,00010h		;1c99
	ld a,00ch		;1c9c   ; ...color 12
	call 08d1bh		;1c9e   ; -> carg2 rellena_vram
	ret			;1ca1
sprite4:		; el sprite 4 (0x1CD4) con color 10
	ld hl,01cd4h		;1ca2   ; desde 0x1CD4...
	ld de,0c790h		;1ca5   ; ...al sprite 4
	ld bc,00004h		;1ca8
	ldir		;1cab
	ld hl,07440h		;1cad   ; sus colores...
	ld bc,00010h		;1cb0
	ld a,00ah		;1cb3   ; ...color 10
	call 08d1bh		;1cb5   ; -> carg2 rellena_vram
	ret			;1cb8
sprite31:		; el sprite 31 (0x1CD8: dibujo 0xF0, el 60) con color 10
	ld hl,01cd8h		;1cb9   ; desde 0x1CD8...
	ld de,0c7fch		;1cbc   ; ...al sprite 31
	ld bc,00004h		;1cbf
	ldir		;1cc2
	ld hl,075f0h		;1cc4   ; sus colores...
	ld bc,00010h		;1cc7
	ld a,00ah		;1cca   ; ...color 10
	call 08d1bh		;1ccc   ; -> carg2 rellena_vram
	ret			;1ccf

; ----------------------------------------------------------------------
; DATOS atributos: tres sprites (y, x, dibujo, 0): fuera de la vista con el
;   dibujo 0, otra vez, y con el dibujo 0xF0
;   0x1cd0..0x1cdc  (12 bytes)
DATA_atributos:
	defb 0e0h,000h,000h,000h,0e0h,000h,000h,000h,0e0h,000h,0f0h,000h	; 1cd0  ............

; ======================================================================
; CODIGO 0x1cdc..0x1cff  (35 bytes)
; ======================================================================


sprite1:		; el dibujo 1 (0x1D03) a VRAM 0x7820, sus colores en 8 y el sprite 1 (0x1CFF: fuera de la vista, dibujo 4)
	ld hl,01d03h		;1cdc   ; desde 0x1D03...
	ld de,07820h		;1cdf   ; ...a 0x7820
	ld bc,00020h		;1ce2
	call 08d08h		;1ce5   ; -> carg2 ldirvm
	ld hl,07410h		;1ce8   ; sus colores...
	ld bc,00010h		;1ceb
	ld a,008h		;1cee   ; ...color 8
	call 08d1bh		;1cf0   ; -> carg2 rellena_vram
	ld hl,01cffh		;1cf3   ; desde 0x1CFF...
	ld de,0c784h		;1cf6   ; ...al sprite 1
	ld bc,00004h		;1cf9
	ldir		;1cfc
	ret			;1cfe

; ----------------------------------------------------------------------
; DATOS sprite1_datos: el sprite 1 (y 0xE0, x 0, dibujo 4) y el dibujo 1 (32
;   bytes)
;   0x1cff..0x1d23  (36 bytes)
DATA_sprite1_datos:
	defb 0e0h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,038h,07ch,0feh	; 1cff  .............8|.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d0f  ................
	defb 000h,000h,000h,000h	; 1d1f

; ======================================================================
; CODIGO 0x1d23..0x1d46  (35 bytes)
; ======================================================================


sprites_neumatico:		; los dibujos 8 y 9 de los sprites (0x1DE2) a VRAM 0x7900, los sprites 23 a 27 en color 0x4A y su posicion (0x1D46): la barra de la dureza
	ld hl,01de2h		;1d23   ; desde 0x1DE2...
	ld de,07900h		;1d26   ; ...a 0x7900...
	ld bc,00040h		;1d29   ; ...dos dibujos
	call 08d08h		;1d2c   ; -> carg2 ldirvm
	ld hl,07570h		;1d2f   ; los colores de los sprites 23 a 27...
	ld bc,00050h		;1d32   ; ...5 x 16 lineas...
	ld a,04ah		;1d35   ; ...0x4A
	call 08d1bh		;1d37   ; -> carg2 rellena_vram
	ld hl,01d46h		;1d3a   ; desde 0x1D46...
	ld de,0c7dch		;1d3d   ; ...al sprite 23...
	ld bc,00014h		;1d40   ; ...cinco
	ldir		;1d43
	ret			;1d45

; ----------------------------------------------------------------------
; DATOS atributos_neumatico: cinco sprites (y, x, dibujo, 0): y 0xE0 (fuera de
;   la vista), x 0x94 a 0xC4 de 12 en 12
;   0x1d46..0x1d5a  (20 bytes)
DATA_atributos_neumatico:
	defb 0e0h,094h,000h,000h,0e0h,0a0h,000h,000h,0e0h,0ach,000h,000h,0e0h,0b8h,000h,000h	; 1d46  ................
	defb 0e0h,0c4h,000h,000h	; 1d56

; ======================================================================
; CODIGO 0x1d5a..0x1d88  (46 bytes)
; ======================================================================


sprites_aleron:		; los dibujos 8 a 19 (0x1F02) a VRAM 0x7900, los colores de los sprites 23-24 (0x40) y 25-30 (0x4A) y los ocho sprites desde el 23 (0x1D88)
	ld hl,01f02h		;1d5a   ; desde 0x1F02...
	ld de,07900h		;1d5d   ; ...a 0x7900...
	ld bc,00180h		;1d60   ; ...12 dibujos
	call 08d08h		;1d63   ; -> carg2 ldirvm
	ld hl,07570h		;1d66   ; los sprites 23 y 24...
	ld bc,00020h		;1d69
	ld a,040h		;1d6c   ; ...0x40
	call 08d1bh		;1d6e   ; -> carg2 rellena_vram
	ld hl,07590h		;1d71   ; los 25 a 30...
	ld bc,00060h		;1d74
	ld a,04ah		;1d77   ; ...0x4A
	call 08d1bh		;1d79   ; -> carg2 rellena_vram
	ld hl,01d88h		;1d7c   ; desde 0x1D88...
	ld de,0c7dch		;1d7f   ; ...al sprite 23...
	ld bc,00020h		;1d82   ; ...ocho
	ldir		;1d85
	ret			;1d87

; ----------------------------------------------------------------------
; DATOS atributos_aleron: ocho sprites (y, x, dibujo, 0) del aleron
;   0x1d88..0x1da8  (32 bytes)
DATA_atributos_aleron:
	defb 036h,0a3h,020h,000h,046h,0a3h,024h,000h,02dh,0d8h,0fch,000h,02dh,0ceh,0fch,000h	; 1d88  6. .F.$.-...-...
	defb 017h,090h,0fch,000h,017h,0a0h,0fch,000h,017h,0b0h,0fch,000h,017h,0c0h,0fch,000h	; 1d98  ................

; ======================================================================
; CODIGO 0x1da8..0x1de2  (58 bytes)
; ======================================================================


sprites_piezas:		; los dibujos 2 a 7 (0x1E22) a VRAM 0x7840, los sprites 5 a 22 en color 10 y el dibujo 62 (0x1EE2)
	ld hl,01e22h		;1da8   ; desde 0x1E22...
	ld de,07840h		;1dab   ; ...a 0x7840...
	ld bc,000c0h		;1dae   ; ...seis dibujos
	call 08d08h		;1db1   ; -> carg2 ldirvm
	ld hl,07450h		;1db4   ; los colores de los sprites 5 a 22...
	ld bc,00120h		;1db7   ; ...18 x 16 lineas...
	ld a,00ah		;1dba   ; ...color 10
	call 08d1bh		;1dbc   ; -> carg2 rellena_vram
	ld hl,01ee2h		;1dbf   ; desde 0x1EE2...
	ld de,07fc0h		;1dc2   ; ...el dibujo 62
	ld bc,00020h		;1dc5
	call 08d08h		;1dc8   ; -> carg2 ldirvm
	ret			;1dcb
dibujo63_cero:		; el dibujo 63 de los sprites a 0
	ld hl,07fe0h		;1dcc   ; VRAM 0x7FE0...
	ld bc,00020h		;1dcf   ; ...32 bytes...
	ld a,000h		;1dd2   ; ...a 0
	call 08d1bh		;1dd4   ; -> carg2 rellena_vram
	ret			;1dd7
sprites_ajustes:		; los sprites de los menus, el dibujo 63 vacio y los de las piezas del coche
	call sprites_menu		;1dd8   ; los de los menus
	call dibujo63_cero		;1ddb   ; el 63 vacio
	call sprites_piezas		;1dde   ; los de las piezas
	ret			;1de1

; ----------------------------------------------------------------------
; DATOS dibujos_sprites: los dibujos de los sprites: 0x1DE2 (2, de 0x1D23),
;   0x1E22 (6, de 0x1DA8), 0x1EE2 (el 62) y 0x1F02 (12, de 0x1D5A)
;   0x1de2..0x2082  (672 bytes)
DATA_dibujos_sprites:
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,000h,000h,000h,000h	; 1de2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1df2  ................
	defb 0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,000h,000h,000h,000h	; 1e02  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h,000h,000h	; 1e12  ................
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 1e22  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e32  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e42  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e52  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e62  ................
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 1e72  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 1e82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e92  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh	; 1ea2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 1eb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 1ec2  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0ffh	; 1ed2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 1ee2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 1ef2  ................
	defb 0ffh,03fh,000h,0ffh,03fh,000h,0ffh,03fh,000h,0ffh,03fh,000h,0ffh,03fh,000h,0ffh	; 1f02  .?..?..?..?..?..
	defb 0fch,0f0h,000h,0fch,0f0h,000h,0fch,0f0h,000h,0fch,0f0h,000h,0fch,0f0h,000h,0fch	; 1f12  ................
	defb 03fh,000h,0ffh,03fh,000h,0ffh,03fh,00fh,003h,000h,000h,000h,000h,000h,000h,000h	; 1f22  ?..?..?.........
	defb 0f0h,000h,0fch,0f0h,000h,0fch,0f0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f42  ................
	defb 010h,018h,01ch,01eh,01eh,01ch,018h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f62  ................
	defb 090h,0d8h,0dch,0deh,0deh,0dch,0d8h,090h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f72  ................
	defb 004h,006h,006h,006h,006h,006h,006h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f82  ................
	defb 090h,0d8h,0dch,0deh,0deh,0dch,0d8h,090h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fa2  ................
	defb 008h,00ch,00ch,00ch,00ch,00ch,00ch,008h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fc2  ................
	defb 048h,06ch,06ch,06ch,06ch,06ch,06ch,048h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fd2  HllllllH........
	defb 002h,003h,003h,003h,003h,003h,003h,002h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fe2  ................
	defb 048h,06ch,06ch,06ch,06ch,06ch,06ch,048h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ff2  HllllllH........
	defb 012h,01bh,01bh,01bh,01bh,01bh,01bh,012h,000h,000h,000h,000h,000h,000h,000h,000h	; 2002  ................
	defb 048h,06ch,06ch,06ch,06ch,06ch,06ch,048h,000h,000h,000h,000h,000h,000h,000h,000h	; 2012  HllllllH........
	defb 092h,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,092h,000h,000h,000h,000h,000h,000h,000h,000h	; 2022  ................
	defb 048h,06ch,06ch,06ch,06ch,06ch,06ch,048h,000h,000h,000h,000h,000h,000h,000h,000h	; 2032  HllllllH........
	defb 07eh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2042  ~~..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2052  ................
	defb 07eh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2062  ~~..............
	defb 07eh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2072  ~~..............

; ----------------------------------------------------------------------
; DATOS dibujos_flechas: el dibujo 0 (un triangulo hacia la derecha) y el 60
;   (hacia abajo) de los sprites
;   0x2082..0x20c2  (64 bytes)
DATA_dibujos_flechas:
	defb 080h,0c0h,0e0h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2082  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2092  ................
	defb 0feh,07ch,038h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20a2  .|8.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20b2  ................

; ======================================================================
; CODIGO 0x20c2..0x2102  (64 bytes)
; ======================================================================


planos:		; los planos de los 16 circuitos: cada uno lee 2 sectores (0x450 + 2 x circuito), lo descomprime en VRAM 0x8000 (la pagina 1, 128 puntos de ancho) y copia el trozo de 0x48 x 0x30 a su sitio de la tabla 0x2102
	call loading_abajo		;20c2   ; LOADING abajo
	xor a			;20c5   ; el circuito 0
	ld b,010h		;20c6   ; 16
	ld hl,02102h		;20c8   ; donde va cada uno
L_20CB:
	push af			;20cb
	push bc			;20cc
	push hl			;20cd
	push hl			;20ce
	add a,a			;20cf   ; circuito x 2...
	ld hl,00450h		;20d0   ; ...+ 0x450...
	call 0806bh		;20d3   ; -> carg2 suma_hl
	ex de,hl			;20d6   ; ...es el sector
	call 08a20h		;20d7   ; -> carg2 lee_d000_2 | 2 a 0xD000
	ld hl,08000h		;20da   ; a VRAM 0x8000...
	ld de,0d000h		;20dd   ; ...desde 0xD000...
	ld a,040h		;20e0   ; ...64 bytes de ancho
	call rle_colores		;20e2
	pop hl			;20e5
	ld e,(hl)			;20e6   ; E: y
	inc hl			;20e7
	ld d,(hl)			;20e8   ; D: x
	inc hl			;20e9
	ld a,(hl)			;20ea   ; la pagina...
	add a,a			;20eb   ; ...x 4...
	add a,a			;20ec
	or 001h		;20ed   ; ...y desde la 1
	ld hl,00000h		;20ef   ; desde (0, 0)...
	ld bc,04830h		;20f2   ; ...0x48 x 0x30
	call 082afh		;20f5   ; -> carg2 copia
	pop hl			;20f8
	pop bc			;20f9
	pop af			;20fa
	inc hl			;20fb   ; el sitio siguiente
	inc hl			;20fc
	inc hl			;20fd
	inc a			;20fe   ; el circuito siguiente
	djnz L_20CB		;20ff
	ret			;2101

; ----------------------------------------------------------------------
; DATOS sitio_planos: 16 sitios (y, x, pagina): 15 en la pagina 2 (tres
;   columnas en x 0, 0x48, 0x90 y cinco filas de 0x30) y el ultimo en (0, 0)
;   de la 3
;   0x2102..0x2132  (48 bytes)
DATA_sitio_planos:
	defb 000h,000h,002h,000h,048h,002h,000h,090h,002h,030h,000h,002h,030h,048h,002h,030h	; 2102  ....H....0..0H.0
	defb 090h,002h,060h,000h,002h,060h,048h,002h,060h,090h,002h,090h,000h,002h,090h,048h	; 2112  ..`..`H.`......H
	defb 002h,090h,090h,002h,0c0h,000h,002h,0c0h,048h,002h,0c0h,090h,002h,000h,000h,003h	; 2122  ........H.......

; ======================================================================
; CODIGO 0x2132..0x2214  (226 bytes)
; ======================================================================


rle_caja_dir:		; lee la direccion de VRAM de DE y sigue en rle_caja
	ex de,hl			;2132   ; los dos bytes...
	ld e,(hl)			;2133
	inc hl			;2134
	ld d,(hl)			;2135
	inc hl			;2136
	ex de,hl			;2137   ; ...en HL
rle_colores:		; descomprime DE en la VRAM HL como rle_caja (A = bytes de ancho), cambiando los colores de cada punto (0x21A6)
	ex af,af'			;2138   ; el ancho...
	call 08d51h		;2139   ; -> carg2 dir_vram | ...y la direccion
	exx			;213c
	ld a,(0c02fh)		;213d   ; el puerto del VDP...
	ld c,a			;2140   ; ...en el C de los otros
	exx			;2141
	ex af,af'			;2142
	ld c,a			;2143   ; C = la cuenta de la fila
	ex af,af'			;2144
rle_sig:		; el siguiente codigo
	ld a,(de)			;2145
	and a			;2146   ; 0: fin
	ret z			;2147
	inc de			;2148   ; al siguiente
	ld b,a			;2149
	and 07fh		;214a   ; sin el bit 7...
	cp b			;214c
	jr z,L_2164		;214d   ; ...es una repeticion
	and a			;214f   ; 0x80: otra direccion
	jr z,rle_dir		;2150
	ld b,a			;2152   ; B = n
L_2153:
	call byte_de		;2153   ; el byte
	exx			;2156
	call colores_byte		;2157   ; sus colores
	out (c),a		;215a   ; a la VRAM
	exx			;215c
	call cuenta_fila		;215d   ; cuenta la fila
	djnz L_2153		;2160
	jr rle_sig		;2162
L_2164:
	call byte_de		;2164   ; el byte...
	exx			;2167
	call colores_byte		;2168   ; ...con sus colores, n veces
	exx			;216b
caja_bucle:		; uno
	exx			;216c
	out (c),a		;216d   ; a la VRAM
	exx			;216f
	call cuenta_fila		;2170   ; cuenta la fila
	djnz caja_bucle		;2173   ; n veces
	jr rle_sig		;2175
rle_dir:		; 0x80: otra direccion
	ex af,af'			;2177
	jr rle_caja_dir		;2178
byte_de:		; A = (DE) y DE + 1
	ld a,(de)			;217a
	inc de			;217b
	ret			;217c
cuenta_fila:		; al acabar la fila, HL + 128 (la siguiente) y la cuenta otra vez
	dec c			;217d   ; un byte menos
	ret nz			;217e
	ld c,a			;217f   ; guarda el byte
	ld a,080h		;2180   ; la fila...
	call 0806bh		;2182   ; -> carg2 suma_hl | ...siguiente
	call 08d51h		;2185   ; -> carg2 dir_vram | la direccion
	ld a,c			;2188   ; el byte
	ex af,af'			;2189   ; la cuenta...
	ld c,a			;218a   ; ...otra vez
	ex af,af'			;218b
	ret			;218c
colores_byte:		; los dos puntos del byte A con sus colores cambiados
	ld b,a			;218d   ; el byte
	rra			;218e   ; el punto de la izquierda
	rra			;218f
	rra			;2190
	rra			;2191
	and 00fh		;2192
	call cambia_color		;2194   ; cambiado
	add a,a			;2197   ; a su sitio
	add a,a			;2198
	add a,a			;2199
	add a,a			;219a
	push af			;219b
	ld a,b			;219c   ; el de la derecha
	and 00fh		;219d
	call cambia_color		;219f   ; cambiado
	ld b,a			;21a2
	pop af			;21a3
	or b			;21a4   ; juntos
	ret			;21a5
cambia_color:		; el color 7 pasa a 8, el 15 a 1 y el 11 a 15
	cp 007h		;21a6   ; 7?
	jr nz,L_21AB		;21a8
	inc a			;21aa   ; 8
L_21AB:
	cp 00fh		;21ab   ; 15?
	jr nz,L_21B1		;21ad
	ld a,001h		;21af   ; 1
L_21B1:
	cp 00bh		;21b1   ; 11?
	jr nz,L_21B7		;21b3
	ld a,00fh		;21b5   ; 15
L_21B7:
	ret			;21b7
coche_carrera:		; los dibujos del coche para la carrera: los dos de la carroceria y el color (0xC060), dos trozos a 0 y cuatro bloques fijos, todo a la VRAM alta
	call coche_dibujos		;21b8   ; los del coche
	call trozos_cero		;21bb   ; los trozos a 0
	call bloques1		;21be   ; dos bloques
	call bloques2		;21c1   ; otros dos
	ret			;21c4
coche_dibujos:		; el bloque de la tabla 0x2214[coche] y el de la 0x2234[coche]
	nop			;21c5
	ld a,(0c060h)		;21c6   ; el coche...
	ld hl,02214h		;21c9   ; ...su primer bloque
	call 08062h		;21cc   ; -> carg2 palabra_tabla
	call bloque		;21cf   ; a la VRAM
	ld a,(0c060h)		;21d2   ; el coche...
	ld hl,02234h		;21d5   ; ...el segundo
	call 08062h		;21d8   ; -> carg2 palabra_tabla
	call bloque		;21db   ; a la VRAM
	ret			;21de
bloques1:		; los bloques 0x22CC y 0x22D2
	ld hl,022cch		;21df   ; sector 0x550...
	call bloque		;21e2
	ld hl,022d2h		;21e5   ; sector 0x570...
	call bloque		;21e8
	ret			;21eb
bloques2:		; los bloques 0x22D8 y 0x22DE
	ld hl,022d8h		;21ec   ; sector 0x580...
	call bloque		;21ef
	ld hl,022deh		;21f2   ; sector 0x587...
	call bloque		;21f5
	ret			;21f8
trozos_cero:		; en la VRAM alta (0xFAF6 = 3): 16 bytes desde 0xDFF0 con 0x60 y 32 bytes desde 0xCFE0 a 0
	ld a,003h		;21f9   ; la VRAM alta
	ld (0faf6h),a		;21fb
	ld a,060h		;21fe   ; 0x60...
	ld bc,00010h		;2200   ; ...16 bytes...
	ld hl,0dff0h		;2203   ; ...desde 0xDFF0
	call 08d1bh		;2206   ; -> carg2 rellena_vram
	xor a			;2209   ; 0...
	ld bc,00020h		;220a   ; ...32 bytes...
	ld hl,0cfe0h		;220d   ; ...desde 0xCFE0
	call 08d1bh		;2210   ; -> carg2 rellena_vram
	ret			;2213

; ----------------------------------------------------------------------
; DATOS tablas_coche: dos tablas de 16 punteros a bloques: 0x2214 por la
;   carroceria (los cuatro colores igual) y 0x2234 por carroceria y color
;   0x2214..0x2254  (64 bytes)
DATA_tablas_coche:
	defb 054h,022h,054h,022h,054h,022h,054h,022h,05ah,022h,05ah,022h,05ah,022h,05ah,022h	; 2214  T"T"T"T"Z"Z"Z"Z"
	defb 060h,022h,060h,022h,060h,022h,060h,022h,066h,022h,066h,022h,066h,022h,066h,022h	; 2224  `"`"`"`"f"f"f"f"
	defb 06ch,022h,072h,022h,078h,022h,07eh,022h,084h,022h,08ah,022h,090h,022h,096h,022h	; 2234  l"r"x"~"."."."."
	defb 09ch,022h,0a2h,022h,0a8h,022h,0aeh,022h,0b4h,022h,0bah,022h,0c0h,022h,0c6h,022h	; 2244  ."."."."."."."."

; ----------------------------------------------------------------------
; DATOS bloques: bloques de 6 bytes (sector, sectores, 0xFAF6, direccion de la
;   VRAM): los del coche desde el sector 0x500 y los cuatro fijos (0x550,
;   0x570, 0x580, 0x587)
;   0x2254..0x22e4  (144 bytes)
DATA_bloques:
	defb 000h,005h,008h,003h,000h,0c0h,007h,005h,008h,003h,000h,0c0h,00eh,005h,008h,003h	; 2254  ................
	defb 000h,0c0h,015h,005h,008h,003h,000h,0c0h,020h,005h,008h,003h,000h,0d0h,023h,005h	; 2264  ........ .....#.
	defb 008h,003h,000h,0d0h,026h,005h,008h,003h,000h,0d0h,029h,005h,008h,003h,000h,0d0h	; 2274  ....&.....).....
	defb 02ch,005h,008h,003h,000h,0d0h,02fh,005h,008h,003h,000h,0d0h,032h,005h,008h,003h	; 2284  ,...../.....2...
	defb 000h,0d0h,035h,005h,008h,003h,000h,0d0h,038h,005h,008h,003h,000h,0d0h,03bh,005h	; 2294  ..5.....8.......
	defb 008h,003h,000h,0d0h,03eh,005h,008h,003h,000h,0d0h,041h,005h,008h,003h,000h,0d0h	; 22a4  ....>.....A.....
	defb 044h,005h,008h,003h,000h,0d0h,047h,005h,008h,003h,000h,0d0h,04ah,005h,008h,003h	; 22b4  D.....G.....J...
	defb 000h,0d0h,04dh,005h,008h,003h,000h,0d0h,050h,005h,020h,002h,000h,000h,070h,005h	; 22c4  ..M.....P. ...p.
	defb 010h,002h,000h,040h,080h,005h,007h,002h,000h,060h,087h,005h,002h,002h,000h,070h	; 22d4  ...@.....`.....p

; ======================================================================
; CODIGO 0x22e4..0x2304  (32 bytes)
; ======================================================================


bloque:		; lee el bloque HL a 0x4000 y lo copia a la VRAM: sectores x 512 bytes, con su 0xFAF6
	call lee_bloque		;22e4   ; el bloque
	push hl			;22e7   ; la direccion de la VRAM
	ld a,(0c080h)		;22e8   ; cuantos sectores
	ld h,a			;22eb
	ld l,000h		;22ec
	push hl			;22ee
	call 0893dh		;22ef   ; -> carg2 lee_4000 | a 0x4000
	pop hl			;22f2   ; sectores...
	add hl,hl			;22f3   ; ...x 512...
	ld c,l			;22f4   ; ...son los bytes
	ld b,h			;22f5
	ld a,(0c081h)		;22f6   ; la parte de la VRAM
	ld (0faf6h),a		;22f9
	pop de			;22fc   ; a donde
	ld hl,04000h		;22fd   ; desde 0x4000
	call 08d08h		;2300   ; -> carg2 ldirvm | a la VRAM
	ret			;2303

; ----------------------------------------------------------------------
; DATOS otro_bloque (tramo): 85 bytes de codigo al que no salta nada del
;   trazado: el mismo bloque mandado a trozos con manda_bytes
;   0x2304..0x2337  (51 bytes)  de 0x2304..0x2359 (85 bytes)
DATA_otro_bloque:
	defb 0cdh,037h,023h,0cdh,022h,023h,0c5h,0d5h,0e5h,03ah,081h,0c0h,001h,020h,040h,0cdh	; 2304  .7#."#...:... @.
	defb 0f3h,082h,0e1h,0cdh,04ah,023h,0d1h,0cdh,04fh,023h,0c1h,010h,0e9h,0c9h,0e5h,03ah	; 2314  ....J#..O#.....:
	defb 080h,0c0h,067h,02eh,000h,0cdh,03dh,089h,0d1h,03ah,080h,0c0h,0cbh,03fh,047h,021h	; 2324  ..g...=..:...?G!
	defb 000h,040h,0c9h	; 2334

; ======================================================================
; CODIGO 0x2337..0x234a  (19 bytes)
; ======================================================================


lee_bloque:		; DE = sector, 0xC080 = sectores, 0xC081 = la parte de la VRAM y HL = la direccion de la VRAM
	ld e,(hl)			;2337   ; el sector
	inc hl			;2338
	ld d,(hl)			;2339
	inc hl			;233a
	ld a,(hl)			;233b   ; cuantos
	ld (0c080h),a		;233c
	inc hl			;233f
	ld a,(hl)			;2340   ; la parte de la VRAM
	ld (0c081h),a		;2341
	inc hl			;2344
	ld a,(hl)			;2345   ; la direccion...
	inc hl			;2346
	ld h,(hl)			;2347
	ld l,a			;2348   ; ...en HL
	ret			;2349

; ----------------------------------------------------------------------
; DATOS otro_bloque (tramo): 85 bytes de codigo al que no salta nada del
;   trazado: el mismo bloque mandado a trozos con manda_bytes
;   0x234a..0x2359  (15 bytes)  de 0x2304..0x2359 (85 bytes)
DATA_otro_bloque_234A:
	defb 011h,000h,004h,019h,0c9h,07ah,0c6h,040h,057h,0d0h,07bh,0c6h,020h,05fh,0c9h	; 234a  .....z.@W.{. _.

; ======================================================================
; CODIGO 0x2359..0x235f  (6 bytes)
; ======================================================================


carroceria:		; elegir la carroceria y el color por su paso (0xC301, tabla 0x235F)
	ld a,(0c301h)		;2359   ; el paso
	call 08075h		;235c   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_carroceria: 0 = empieza, 1 = pinta, 2 = sigue, 3 = mueve, 4 =
;   acepta, 5 = espera
;   0x235f..0x236b  (12 bytes)
DATA_tabla_carroceria:
	defb 06bh,023h,076h,023h,0ach,023h,0afh,023h,0f5h,023h,002h,024h	; 235f  k#v#.#.#.#.$

; ======================================================================
; CODIGO 0x236b..0x239c  (49 bytes)
; ======================================================================


cr_empieza:		; la musica 1 y al paso siguiente
	xor a			;236b
	ld (0c310h),a		;236c   ; sin acabar
	ld a,001h		;236f   ; la musica 1
	call 09003h		;2371   ; -> son2fm entrada_pide o son2 entrada_pide
	jr cr_sig		;2374
cr_pinta:		; la pantalla de las carrocerias, la linea 0, la carroceria a la vista con su color y la musica 4
	call 08116h		;2376   ; -> carg2 apaga_pantalla | pantalla negra
	xor a			;2379
	ld (0c340h),a		;237a   ; la linea 0
	call flecha_carroceria		;237d   ; la flecha
	call pantalla_carroceria		;2380   ; los dibujos
	ld hl,0243eh		;2383   ; los colores...
	call 0818dh		;2386   ; -> carg2 paleta_lista
	call cr_vista		;2389   ; la carroceria y su color
	call cr_colores		;238c   ; otra vez el color
	call 08109h		;238f   ; -> carg2 enciende_pantalla | pantalla
	ld a,004h		;2392   ; la musica 4
	call 09003h		;2394   ; -> son2fm entrada_pide o son2 entrada_pide
cr_sig:		; 0xC301 + 1
	ld hl,0c301h		;2397
	inc (hl)			;239a
	ret			;239b

; ----------------------------------------------------------------------
; DATOS otra_linea: 16 bytes de codigo al que no salta nada del trazado: R#19
;   = 0xD0 (la interrupcion en la linea 208)
;   0x239c..0x23ac  (16 bytes)
DATA_otra_linea:
	defb 0f3h,03ah,02fh,0c0h,04fh,00ch,03eh,0d0h,0edh,079h,03eh,093h,0edh,079h,0fbh,0c9h	; 239c  .:/.O.>..y>..y..

; ======================================================================
; CODIGO 0x23ac..0x243e  (146 bytes)
; ======================================================================


cr_sigue:		; al paso siguiente
	jp cr_sig		;23ac
cr_mueve:		; arriba o abajo cambian la linea (0 = color, 1 = carroceria, 2 = OK); un disparo en el color o la carroceria pasa a la siguiente (de 4); en OK acepta
	ld a,(0c007h)		;23af   ; un disparo?
	and 030h		;23b2
	jr nz,cr_disparo		;23b4
	ld a,(0c340h)		;23b6   ; la linea...
	call arriba_abajo_3		;23b9   ; ...arriba o abajo, de 0 a 2
	ld hl,0c340h		;23bc
	cp (hl)			;23bf   ; cambio?
	ret z			;23c0
	ld (hl),a			;23c1   ; la nueva
	ld a,010h		;23c2   ; el sonido de mover
	call 09003h		;23c4   ; -> son2fm entrada_pide o son2 entrada_pide
	call flecha_carroceria		;23c7   ; la flecha
	ret			;23ca
cr_disparo:		; en OK, a aceptar; en la carroceria, la siguiente y a la vista; en el color, el siguiente
	ld a,(0c340h)		;23cb   ; la linea
	cp 002h		;23ce   ; OK?
	jr z,cr_ok		;23d0
	ld a,012h		;23d2   ; el sonido 0x12
	call 09003h		;23d4   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,(0c340h)		;23d7   ; la linea...
	and a			;23da   ; ...el color?
	jr z,cr_color		;23db
	ld hl,0c339h		;23dd   ; la carroceria...
	ld a,(hl)			;23e0
	inc a			;23e1   ; ...la siguiente...
	and 003h		;23e2   ; ...de 4
	ld (hl),a			;23e4
	call cr_vista		;23e5   ; a la vista
	ret			;23e8
cr_color:		; el color siguiente (de 4) y sus colores
	ld hl,0c33ah		;23e9   ; el color...
	ld a,(hl)			;23ec
	inc a			;23ed   ; ...el siguiente...
	and 003h		;23ee   ; ...de 4
	ld (hl),a			;23f0
	call cr_colores		;23f1   ; sus colores
	ret			;23f4
cr_acepta:		; el sonido de aceptar, 60 cuadros y al paso siguiente
	ld a,011h		;23f5   ; el sonido de aceptar
	call 09003h		;23f7   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,03ch		;23fa   ; 60 cuadros
	ld (0c308h),a		;23fc
	jp cr_sig		;23ff
cr_espera:		; la flecha parpadea durante la espera; al acabar 0xC321 = la carroceria y el menu acaba
	call flecha_fuera4		;2402   ; la flecha fuera
	ld a,(0c003h)		;2405   ; el contador de cuadros...
	bit 2,a		;2408   ; ...en su bit 2...
	call nz,flecha_carroceria		;240a   ; ...la pone
	ld hl,0c308h		;240d   ; la espera
	dec (hl)			;2410
	ret nz			;2411
	call flecha_fuera4		;2412   ; la flecha
	ld a,(0c339h)		;2415   ; la carroceria...
	ld (0c321h),a		;2418   ; ...a 0xC321
	ld a,001h		;241b   ; acabo
	ld (0c310h),a		;241d
	ret			;2420
cr_ok:		; OK: al paso 4
	ld a,004h		;2421   ; al paso 4
	ld (0c301h),a		;2423
	ret			;2426
cr_vista:		; la pagina de la carroceria a la vista y sus colores
	call carroceria_vista		;2427   ; la pagina
cr_colores:		; los colores de la carroceria y el color elegidos: la lista 0x2451[carroceria x 4 + color]
	ld a,(0c33ah)		;242a   ; el color
	ld b,a			;242d
	ld a,(0c339h)		;242e   ; la carroceria...
	add a,a			;2431   ; ...x 4...
	add a,a			;2432
	add a,b			;2433   ; ...+ el color
	ld hl,02451h		;2434   ; su lista
	call 08062h		;2437   ; -> carg2 palabra_tabla
	call 0818dh		;243a   ; -> carg2 paleta_lista | los colores
	ret			;243d

; ----------------------------------------------------------------------
; DATOS colores_carroceria: los colores de la pantalla (color, rojo-azul,
;   verde) y 0xFF
;   0x243e..0x2451  (19 bytes)
DATA_colores_carroceria:
	defb 000h,003h,001h,001h,000h,000h,002h,022h,002h,003h,044h,004h,004h,066h,006h,00fh	; 243e  ......."..D..f..
	defb 077h,007h,0ffh	; 244e

; ----------------------------------------------------------------------
; DATOS colores_coche: 16 punteros (carroceria x 4 + color) a sus listas de
;   colores, y las listas
;   0x2451..0x2661  (528 bytes)
DATA_colores_coche:
	defb 071h,024h,090h,024h,0afh,024h,0ceh,024h,0edh,024h,00ch,025h,02bh,025h,04ah,025h	; 2451  q$.$.$.$.$.%+%J%
	defb 069h,025h,088h,025h,0a7h,025h,0c6h,025h,0e5h,025h,004h,026h,023h,026h,042h,026h	; 2461  i%.%.%.%.%.&#&B&
	defb 005h,030h,000h,006h,040h,000h,007h,050h,000h,008h,070h,000h,009h,073h,003h,00ah	; 2471  .0..@..P..p..s..
	defb 034h,003h,00bh,045h,004h,00ch,056h,005h,00dh,067h,006h,00eh,077h,007h,0ffh,005h	; 2481  4..E..V..g..w...
	defb 003h,000h,006h,004h,001h,007h,005h,001h,008h,007h,002h,009h,007h,004h,00ah,033h	; 2491  ...............3
	defb 003h,00bh,044h,004h,00ch,055h,005h,00dh,066h,006h,00eh,077h,007h,0ffh,005h,030h	; 24a1  ..D..U..f..w...0
	defb 000h,006h,040h,000h,007h,050h,000h,008h,070h,000h,009h,073h,003h,00ah,040h,002h	; 24b1  ..@..P..p..s..@.
	defb 00bh,050h,003h,00ch,060h,004h,00dh,070h,005h,00eh,074h,006h,0ffh,005h,030h,001h	; 24c1  .P..`..p..t...0.
	defb 006h,040h,001h,007h,050h,002h,008h,070h,003h,009h,073h,005h,00ah,003h,000h,00bh	; 24d1  .@..P..p..s.....
	defb 004h,000h,00ch,005h,001h,00dh,007h,002h,00eh,027h,004h,0ffh,005h,050h,004h,006h	; 24e1  .........'...P..
	defb 060h,005h,007h,070h,006h,008h,004h,000h,009h,005h,000h,00ah,007h,000h,00bh,045h	; 24f1  `..p...........E
	defb 004h,00ch,056h,005h,00dh,067h,006h,00eh,077h,007h,0ffh,005h,040h,000h,006h,050h	; 2501  ..V..g..w...@..P
	defb 000h,007h,070h,000h,008h,040h,000h,009h,050h,000h,00ah,070h,000h,00bh,020h,000h	; 2511  ..p..@..P..p.. .
	defb 00ch,030h,000h,00dh,050h,000h,00eh,070h,000h,0ffh,005h,004h,000h,006h,006h,000h	; 2521  .0..P..p........
	defb 007h,017h,002h,008h,056h,005h,009h,067h,006h,00ah,077h,007h,00bh,030h,000h,00ch	; 2531  ....V..g..w..0..
	defb 040h,000h,00dh,050h,000h,00eh,070h,000h,0ffh,005h,056h,005h,006h,067h,006h,007h	; 2541  @..P..p...V..g..
	defb 077h,007h,008h,025h,003h,009h,036h,004h,00ah,047h,005h,00bh,030h,002h,00ch,050h	; 2551  w..%..6..G..0..P
	defb 003h,00dh,070h,005h,00eh,072h,006h,0ffh,005h,020h,000h,006h,030h,000h,007h,040h	; 2561  ..p..r... ..0..@
	defb 000h,008h,060h,000h,009h,072h,002h,00ah,001h,000h,00bh,012h,001h,00ch,023h,002h	; 2571  ..`..r........#.
	defb 00dh,034h,003h,00eh,056h,005h,0ffh,005h,040h,002h,006h,050h,003h,007h,060h,004h	; 2581  .4..V...@..P..`.
	defb 008h,070h,005h,009h,073h,006h,00ah,040h,002h,00bh,050h,003h,00ch,060h,004h,00dh	; 2591  .p..s..@..P..`..
	defb 070h,005h,00eh,073h,006h,0ffh,005h,033h,003h,006h,044h,004h,007h,055h,005h,008h	; 25a1  p..s...3..D..U..
	defb 066h,006h,009h,077h,007h,00ah,022h,002h,00bh,033h,003h,00ch,044h,004h,00dh,066h	; 25b1  f..w.."..3..D..f
	defb 006h,00eh,077h,007h,0ffh,005h,004h,001h,006h,005h,002h,007h,006h,003h,008h,007h	; 25c1  ..w.............
	defb 004h,009h,027h,005h,00ah,000h,001h,00bh,000h,002h,00ch,000h,003h,00dh,000h,004h	; 25d1  ..'.............
	defb 00eh,002h,006h,0ffh,005h,010h,004h,006h,030h,006h,007h,040h,000h,008h,060h,000h	; 25e1  ........0..@..`.
	defb 009h,072h,002h,00ah,060h,004h,00bh,070h,005h,00ch,004h,002h,00dh,006h,004h,00eh	; 25f1  .r..`..p........
	defb 007h,005h,0ffh,005h,015h,002h,006h,037h,004h,007h,015h,002h,008h,026h,003h,009h	; 2601  .......7.....&..
	defb 037h,004h,00ah,015h,002h,00bh,037h,004h,00ch,015h,002h,00dh,026h,003h,00eh,037h	; 2611  7.....7.....&..7
	defb 004h,0ffh,005h,056h,005h,006h,077h,007h,007h,030h,000h,008h,050h,000h,009h,070h	; 2621  ...V..w..0..P..p
	defb 000h,00ah,040h,000h,00bh,070h,000h,00ch,030h,000h,00dh,050h,000h,00eh,070h,000h	; 2631  ..@..p..0..P..p.
	defb 0ffh,005h,005h,002h,006h,007h,003h,007h,050h,003h,008h,070h,005h,009h,070h,006h	; 2641  ........P..p..p.
	defb 00ah,045h,004h,00bh,077h,007h,00ch,050h,003h,00dh,070h,005h,00eh,070h,006h,0ffh	; 2651  .E..w..P..p..p..

; ======================================================================
; CODIGO 0x2661..0x266e  (13 bytes)
; ======================================================================


flecha_carroceria:		; el sprite 0 en la linea 0xC340 (tabla 0x266E)
	ld a,(0c340h)		;2661   ; la linea
	ld hl,0266eh		;2664   ; su (y, x)
	call 08062h		;2667   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;266a   ; al sprite 0
	ret			;266d

; ----------------------------------------------------------------------
; DATOS flecha_cr: (y, x): y 0x98, 0xA8, 0xB8 con x 0x90
;   0x266e..0x2674  (6 bytes)
DATA_flecha_cr:
	defb 098h,090h,0a8h,090h,0b8h,090h	; 266e

; ======================================================================
; CODIGO 0x2674..0x26bb  (71 bytes)
; ======================================================================


flecha_fuera4:		; el sprite 0 fuera de la vista
	ld hl,0c780h		;2674
	ld (hl),0e0h		;2677
	ret			;2679
carroceria_vista:		; como pagina_vista con la carroceria (0xC339): su pagina a la vista (R#2), R#25 = 7, R#26 = 0 o 0xE0 y R#27 = 0; acaba con di (sin ei)
	ld a,(0c339h)		;267a   ; la carroceria...
	add a,a			;267d   ; ...x 32...
	add a,a			;267e
	add a,a			;267f
	add a,a			;2680
	add a,a			;2681
	or 03fh		;2682   ; ...+ 0x3F
	ld b,a			;2684
	ld a,(0c339h)		;2685   ; par?
	and 001h		;2688
	ld l,000h		;268a   ; R#26 = 0...
	jr z,L_2690		;268c
	ld l,0e0h		;268e   ; ...o 0xE0
L_2690:
	ld h,000h		;2690   ; R#27 = 0
	di			;2692
	ld a,(0c02fh)		;2693   ; el puerto del VDP...
	ld c,a			;2696
	inc c			;2697   ; ...+ 1
	ld a,b			;2698
	out (c),a		;2699   ; R#2
	ld a,082h		;269b
	out (c),a		;269d
	ld a,007h		;269f   ; R#25 = 7
	out (c),a		;26a1
	ld a,099h		;26a3
	out (c),a		;26a5
	out (c),l		;26a7   ; R#26
	ld a,09ah		;26a9
	out (c),a		;26ab
	nop			;26ad
	out (c),h		;26ae   ; R#27
	inc a			;26b0
	out (c),a		;26b1
	di			;26b3   ; sin interrupciones
	ret			;26b4
coche_batalla:		; el coche del BATTLE MODE por su paso (0xC301, tabla 0x26BB): cuatro coches hechos para elegir
	ld a,(0c301h)		;26b5   ; el paso
	call 08075h		;26b8   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_cb: 0 = empieza, 1 = pinta, 2 = sigue, 3 = mueve, 4 = acepta, 5
;   = espera
;   0x26bb..0x26c7  (12 bytes)
DATA_tabla_cb:
	defb 0c7h,026h,0d2h,026h,0f8h,026h,0fbh,026h,046h,027h,053h,027h	; 26bb  .&.&.&.&F'S'

; ======================================================================
; CODIGO 0x26c7..0x273e  (119 bytes)
; ======================================================================


cb_empieza:		; la musica 1 y al paso siguiente
	xor a			;26c7
	ld (0c310h),a		;26c8   ; sin acabar
	ld a,001h		;26cb   ; la musica 1
	call 09003h		;26cd   ; -> son2fm entrada_pide o son2 entrada_pide
	jr cb_sig		;26d0
cb_pinta:		; la pantalla, la linea 0, el coche 0xC322 y la musica 4
	call 08116h		;26d2   ; -> carg2 apaga_pantalla | pantalla negra
	xor a			;26d5
	ld (0c340h),a		;26d6   ; la linea 0
	call flecha_cb		;26d9   ; la flecha
	call pantalla_batalla		;26dc   ; los dibujos
	ld hl,0243eh		;26df   ; los colores
	call 0818dh		;26e2   ; -> carg2 paleta_lista
	ld a,(0c322h)		;26e5   ; el coche
	call pon_coche		;26e8
	call 08109h		;26eb   ; -> carg2 enciende_pantalla | pantalla
	ld a,004h		;26ee   ; la musica 4
	call 09003h		;26f0   ; -> son2fm entrada_pide o son2 entrada_pide
cb_sig:		; 0xC301 + 1
	ld hl,0c301h		;26f3
	inc (hl)			;26f6
	ret			;26f7
cb_sigue:		; al paso siguiente
	jp cb_sig		;26f8
cb_mueve:		; arriba o abajo cambian la linea (0 = el coche, 1 = OK); un disparo en el coche pasa al siguiente (de 4), en OK acepta
	ld a,(0c007h)		;26fb   ; un disparo?
	and 030h		;26fe
	jr nz,cb_disparo		;2700
	ld a,(0c340h)		;2702   ; la linea...
	call arriba_abajo_1		;2705   ; ...0 o 1
	ld hl,0c340h		;2708
	cp (hl)			;270b   ; cambio?
	ret z			;270c
	ld (hl),a			;270d   ; la nueva
	ld a,010h		;270e   ; el sonido de mover
	call 09003h		;2710   ; -> son2fm entrada_pide o son2 entrada_pide
	call flecha_cb		;2713   ; la flecha
	ret			;2716
cb_disparo:		; en OK, a aceptar; si no, el coche siguiente
	ld a,(0c340h)		;2717   ; la linea
	cp 001h		;271a   ; OK?
	jr z,$+86		;271c   ; si: al paso 4
	ld a,012h		;271e   ; el sonido 0x12
	call 09003h		;2720   ; -> son2fm entrada_pide o son2 entrada_pide
	ld hl,0c322h		;2723   ; el coche...
	ld a,(hl)			;2726
	inc a			;2727   ; ...el siguiente...
	and 003h		;2728   ; ...de 4
	ld (hl),a			;272a
pon_coche:		; la carroceria y el color del coche A (tabla 0x273E), a la vista con sus colores
	ld hl,0273eh		;272b   ; la tabla
	call 08062h		;272e   ; -> carg2 palabra_tabla
	ld a,l			;2731   ; la carroceria
	ld (0c339h),a		;2732
	ld a,h			;2735   ; el color
	ld (0c33ah),a		;2736
	ld a,l			;2739   ; la carroceria...
	call cr_vista		;273a   ; ...a la vista
	ret			;273d

; ----------------------------------------------------------------------
; DATOS coches_batalla: los cuatro coches (carroceria, color): (0, 0), (2, 0),
;   (2, 1), (3, 0)
;   0x273e..0x2746  (8 bytes)
DATA_coches_batalla:
	defb 000h,000h,002h,000h,002h,001h,003h,000h	; 273e  ........

; ======================================================================
; CODIGO 0x2746..0x2785  (63 bytes)
; ======================================================================


cb_acepta:		; el sonido de aceptar, 60 cuadros y al paso siguiente
	ld a,011h		;2746   ; el sonido de aceptar
	call 09003h		;2748   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,03ch		;274b   ; 60 cuadros
	ld (0c308h),a		;274d
	jp cb_sig		;2750
cb_espera:		; la flecha parpadea durante la espera; al acabar 0xC321 = la carroceria y el menu acaba
	call flecha_fuera5		;2753   ; la flecha fuera
	ld a,(0c003h)		;2756   ; el contador de cuadros...
	bit 2,a		;2759   ; ...en su bit 2...
	call nz,flecha_cb		;275b   ; ...la pone
	ld hl,0c308h		;275e   ; la espera
	dec (hl)			;2761
	ret nz			;2762
	call flecha_fuera5		;2763   ; la flecha
	ld a,(0c339h)		;2766   ; la carroceria...
	ld (0c321h),a		;2769   ; ...a 0xC321
	ld a,001h		;276c   ; acabo
	ld (0c310h),a		;276e
	ret			;2771
cb_ok:		; OK: al paso 4
	ld a,004h		;2772   ; al paso 4
	ld (0c301h),a		;2774
	ret			;2777
flecha_cb:		; el sprite 0 en la linea 0xC340 (tabla 0x2785)
	ld a,(0c340h)		;2778   ; la linea
	ld hl,02785h		;277b   ; su (y, x)
	call 08062h		;277e   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;2781   ; al sprite 0
	ret			;2784

; ----------------------------------------------------------------------
; DATOS flecha_cbt: (y, x): y 0xA0 o 0xB8 con x 0x90
;   0x2785..0x2789  (4 bytes)
DATA_flecha_cbt:
	defb 0a0h,090h,0b8h,090h	; 2785

; ======================================================================
; CODIGO 0x2789..0x2795  (12 bytes)
; ======================================================================


flecha_fuera5:		; el sprite 0 fuera de la vista
	ld hl,0c780h		;2789
	ld (hl),0e0h		;278c
	ret			;278e
ajustes:		; la pantalla NOW SETTING por su paso (0xC301, tabla 0x2795): las lineas ENGINE, TIRES, SUSPENSION, BRAKES, GEAR, WING y OK
	ld a,(0c301h)		;278f   ; el paso
	call 08075h		;2792   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_ajustes: 0 = empieza, 1 = pinta, 2 = enciende, 3 = mueve, 4 =
;   desplaza, 5 = el ajuste, 6 = linea siguiente, 7 = OK, 8 = acaba
;   0x2795..0x27a7  (18 bytes)
DATA_tabla_ajustes:
	defb 0a7h,027h,0ceh,027h,0f6h,027h,0feh,027h,043h,028h,054h,028h,062h,028h,06dh,028h	; 2795  .'.'.'.'C(T(b(m(
	defb 09ah,028h	; 27a5

; ======================================================================
; CODIGO 0x27a7..0x27ca  (35 bytes)
; ======================================================================


aj_empieza:		; el tipo de carroceria (0xC351 = tabla 0x27CA[carroceria]), la linea 0 y la musica 1
	xor a			;27a7
	ld (0c310h),a		;27a8   ; sin acabar
	ld a,(0c339h)		;27ab   ; la carroceria...
	ld hl,027cah		;27ae   ; ...su tipo
	call 0806bh		;27b1   ; -> carg2 suma_hl
	ld a,(hl)			;27b4
	ld (0c351h),a		;27b5   ; a 0xC351
	xor a			;27b8   ; la linea 0...
	ld (0c33dh),a		;27b9
	ld (0c33eh),a		;27bc   ; ...la ultima pieza 0...
	ld (0c31fh),a		;27bf   ; ...y la de antes 0
	ld a,001h		;27c2   ; la musica 1
	call 09003h		;27c4   ; -> son2fm entrada_pide o son2 entrada_pide
	jp aj_sig		;27c7

; ----------------------------------------------------------------------
; DATOS tipo_carroceria: 1, 0, 1, 0: el tipo de cada carroceria (0xC351)
;   0x27ca..0x27ce  (4 bytes)
DATA_tipo_carroceria:
	defb 001h,000h,001h,000h	; 27ca

; ======================================================================
; CODIGO 0x27ce..0x2941  (371 bytes)
; ======================================================================


aj_pinta:		; pantalla negra, los dibujos del coche, el motor, los sprites, la flecha, las piezas, el nombre de la linea, la paleta y la musica 4
	call 08116h		;27ce   ; -> carg2 apaga_pantalla | pantalla negra
	call dibujos_coche		;27d1   ; los dibujos
	call prepara_pantalla		;27d4   ; sin desplazamiento
	call dibujo_motor		;27d7   ; el motor elegido
	call sprites_ajustes		;27da   ; los sprites
	call flecha_linea		;27dd   ; la flecha
	call piezas		;27e0   ; las piezas de la linea
	call nombre_linea		;27e3   ; el nombre de la linea
	call paleta_ajustes		;27e6   ; la paleta
	call desplaza_cero		;27e9   ; desplazamiento 0
	ld a,004h		;27ec   ; la musica 4
	call 09003h		;27ee   ; -> son2fm entrada_pide o son2 entrada_pide
aj_sig:		; 0xC301 + 1
	ld hl,0c301h		;27f1
	inc (hl)			;27f4
	ret			;27f5
aj_enciende:		; la pantalla partida (modo_intro: interrupcion en la linea 86, pagina 1 a la vista) y pantalla
	call 08c74h		;27f6   ; -> carg2 modo_intro | la pantalla partida
	call 08109h		;27f9   ; -> carg2 enciende_pantalla | pantalla
	jr aj_sig		;27fc
aj_mueve:		; un disparo entra en la linea; arriba o abajo la cambian (de 0 a 6, dando la vuelta) con el desplazamiento de la pantalla hasta esa pieza
	ld a,(0c007h)		;27fe   ; un disparo?
	and 030h		;2801
	jp nz,aj_disparo		;2803
	ld a,(0c33dh)		;2806   ; la linea...
	call arriba_abajo		;2809   ; ...arriba o abajo
aj_linea:		; la linea A, dando la vuelta en 7; si cambio: la ultima pieza, el desplazamiento, la flecha, los nombres, el sonido y al paso 4
	ld (0d000h),a		;280c   ; guardada
	and a			;280f   ; menos de 0?
	jp p,L_2817		;2810
	ld a,006h		;2813   ; a la 6
	jr L_281C		;2815
L_2817:
	cp 007h		;2817   ; pasada la 6?
	jr c,L_281C		;2819
	xor a			;281b   ; a la 0
L_281C:
	ld hl,0c33dh		;281c
	cp (hl)			;281f   ; cambio?
	ret z			;2820
	ld (hl),a			;2821   ; la nueva
	call ultima_pieza		;2822   ; la pieza
	call a_donde		;2825   ; a donde desplazar
	call flecha_linea		;2828   ; la flecha
	call nombres_linea		;282b   ; los nombres
	ld a,010h		;282e   ; el sonido de mover
	call 09003h		;2830   ; -> son2fm entrada_pide o son2 entrada_pide
	call piezas_fuera		;2833   ; las piezas fuera
	ld a,004h		;2836   ; al paso 4
	ld (0c301h),a		;2838
	ret			;283b
ultima_pieza:		; 0xC33E = la linea, si no es OK
	cp 006h		;283c   ; OK?
	ret z			;283e
	ld (0c33eh),a		;283f   ; la pieza
	ret			;2842
aj_desplaza:		; mueve la pantalla hasta la pieza; al llegar, sus sprites y al paso 3
	call desplaza_paso		;2843   ; un paso
	ld a,(0c311h)		;2846   ; llego?
	and a			;2849
	ret z			;284a
	call piezas		;284b   ; las piezas
	ld a,003h		;284e   ; al paso 3
	ld (0c301h),a		;2850
	ret			;2853
aj_ajuste:		; el ajuste de la linea (0xC303); hecho, al paso 6
	call un_ajuste		;2854   ; el ajuste
	ld a,(0c311h)		;2857   ; hecho?
	and a			;285a
	ret z			;285b
	ld a,006h		;285c   ; al paso 6
	ld (0c301h),a		;285e
	ret			;2861
aj_linea_sig:		; tras un ajuste, a la linea siguiente y al paso 3
	ld a,003h		;2862   ; al paso 3...
	ld (0c301h),a		;2864
	ld a,(0c33dh)		;2867   ; ...con la linea...
	inc a			;286a   ; ...siguiente
	jr aj_linea		;286b
aj_ok:		; OK: 90 cuadros con la ventana de 0x2999 o 0x29A2 abriendose y la flecha parpadeando; luego la musica 1 y al paso 8
	ld hl,0c308h		;286d   ; la espera
	dec (hl)			;2870
	jr z,aj_fin		;2871   ; acabo
	ld a,(0c311h)		;2873   ; la ventana abierta?
	and a			;2876
	ret nz			;2877
	call flecha_fuera6		;2878   ; la flecha fuera
	ld a,(0c003h)		;287b   ; el contador de cuadros...
	bit 2,a		;287e   ; ...en su bit 2...
	call nz,flecha_linea		;2880   ; ...la pone
	call ventana_paso		;2883   ; un paso de la ventana
	ld a,(0c311h)		;2886   ; abierta?
	and a			;2889
	ret z			;288a
	call flecha_linea		;288b   ; la flecha
	call piezas		;288e   ; las piezas
	ret			;2891
aj_fin:		; la musica 1 y al paso siguiente
	ld a,001h		;2892   ; la musica 1
	call 09003h		;2894   ; -> son2fm entrada_pide o son2 entrada_pide
	jp aj_sig		;2897
aj_acaba:		; pantalla negra, la paleta de los menus, la fuente otra vez, sin desplazamiento y el menu acaba
	call 08116h		;289a   ; -> carg2 apaga_pantalla | pantalla negra
	call paleta_menus		;289d   ; la paleta
	ld hl,000d4h		;28a0   ; desde (0, 0xD4)...
	ld bc,0002ch		;28a3   ; ...256 x 0x2C...
	xor a			;28a6   ; ...a 0...
	ld d,001h		;28a7   ; ...en la pagina 1
	call 08273h		;28a9   ; -> carg2 rellena
	call 08e58h		;28ac   ; -> carg2 fuente_15 | la fuente
	call sin_desplazar		;28af   ; sin desplazamiento
	ld a,001h		;28b2   ; acabo
	ld (0c310h),a		;28b4
	ret			;28b7
aj_disparo:		; en OK, a aceptar; si no, el sonido y al paso 5 con el ajuste de la linea; el motor en un GRAND PRIX empezado (0xC047 = 0 y circuito no 0) es el 6: TORQUE SETTING
	ld a,(0c33dh)		;28b8   ; la linea
	cp 006h		;28bb   ; OK?
	jr z,aj_acepta		;28bd
	ld a,012h		;28bf   ; el sonido 0x12
	call 09003h		;28c1   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,005h		;28c4   ; al paso 5...
	ld (0c301h),a		;28c6
	xor a			;28c9   ; ...desde su paso 0
	ld (0c302h),a		;28ca
	ld a,(0c33dh)		;28cd   ; la linea...
	ld b,a			;28d0   ; ...es el ajuste
	ld hl,0c047h		;28d1   ; el modo...
	or (hl)			;28d4   ; ...y la linea 0?
	jr nz,L_28DF		;28d5   ; no: el ajuste de la linea
	ld a,(0c039h)		;28d7   ; el circuito
	and a			;28da   ; el primero: el motor
	jr z,L_28DF		;28db
	ld b,006h		;28dd   ; si no: el par
L_28DF:
	ld a,b			;28df   ; el ajuste...
	ld (0c303h),a		;28e0   ; ...a 0xC303
	ret			;28e3
aj_acepta:		; OK: el sonido de aceptar, las piezas fuera, la ventana, 90 cuadros y al paso 7
	ld a,011h		;28e4   ; el sonido de aceptar
	call 09003h		;28e6   ; -> son2fm entrada_pide o son2 entrada_pide
	call piezas_fuera		;28e9   ; las piezas fuera
	call ventana_ok		;28ec   ; la ventana
	ld a,007h		;28ef   ; al paso 7
	ld (0c301h),a		;28f1
	ld a,05ah		;28f4   ; 90 cuadros
	ld (0c308h),a		;28f6
	xor a			;28f9   ; sin abrir
	ld (0c311h),a		;28fa
	ret			;28fd
a_donde:		; el desplazamiento hasta la linea nueva (0xC31D = tabla 0x2941[linea], el destino): con una linea mas, de 2 en 2 (0xC31C = -2); con una menos, al reves (+2); en OK, solo 5 cuadros de espera; con un salto, 1 cuadro
	ld a,(0c31fh)		;28fe   ; la de antes
	ld b,a			;2901
	ld a,(0c33dh)		;2902   ; la nueva
	cp 006h		;2905   ; OK?
	jr z,ad_ok		;2907
	ld (0c31fh),a		;2909   ; ahora es la de antes
	sub b			;290c   ; cuanto cambio
	cp 001h		;290d   ; una mas?
	jr z,ad_menos		;290f
	cp 0fbh		;2911   ; de WING a ENGINE pasando por OK?
	jr z,ad_menos		;2913
	cp 0ffh		;2915   ; una menos?
	jr z,ad_mas		;2917
	cp 005h		;2919   ; de ENGINE a WING pasando por OK?
	jr nz,ad_salto		;291b
ad_mas:		; el paso +2
	ld c,002h		;291d
	jr L_2923		;291f
ad_menos:		; el paso -2
	ld c,0feh		;2921
L_2923:
	ld hl,02941h		;2923   ; el destino...
	ld a,(0c33dh)		;2926
	call 0806bh		;2929   ; -> carg2 suma_hl | ...de la linea
	ld a,(hl)			;292c
ad_pon:		; 0xC31D = A y 0xC31C = C
	ld (0c31dh),a		;292d   ; destino o espera
	ld a,c			;2930   ; el paso
	ld (0c31ch),a		;2931
	ret			;2934
ad_ok:		; OK: 5 cuadros sin moverse
	ld a,005h		;2935
	ld c,000h		;2937
	jr ad_pon		;2939
ad_salto:		; un salto: 1 cuadro sin moverse
	ld a,001h		;293b
	ld c,000h		;293d
	jr ad_pon		;293f

; ----------------------------------------------------------------------
; DATOS destino_lineas: el desplazamiento vertical de cada linea: 0x00, 0xD6,
;   0xAC, 0x80, 0x56, 0x2C y 0 (OK)
;   0x2941..0x2948  (7 bytes)
DATA_destino_lineas:
	defb 000h,0d6h,0ach,080h,056h,02ch,000h	; 2941

; ======================================================================
; CODIGO 0x2948..0x2985  (61 bytes)
; ======================================================================


sin_desplazar:		; 0xC022 = 0xC023 = 0 y modo_normal
	ld hl,00000h		;2948   ; los dos...
	ld (0c022h),hl		;294b   ; ...a 0
	jp 08643h		;294e   ; -> carg2 modo_normal | el modo
dibujo_motor:		; copia el dibujo del motor elegido (0xC350: lista de copias 0x2985)
	ld a,(0c350h)		;2951   ; el motor
	ld hl,02985h		;2954   ; su lista
	call 08062h		;2957   ; -> carg2 palabra_tabla
	push hl			;295a
	pop ix		;295b
	call copias		;295d   ; las copias
	ret			;2960
ventana_ok:		; la ventana de OK: 0x2999, o 0x29A2 si la ultima pieza no es el motor; 9 pasos
	ld hl,02999h		;2961   ; con el motor
	ld a,(0c33eh)		;2964   ; la ultima pieza
	and a			;2967
	jr z,L_296D		;2968
	ld hl,029a2h		;296a   ; si no
L_296D:
	ld (0c330h),hl		;296d   ; la ventana
	nop			;2970
	ld a,009h		;2971   ; 9 pasos
	ld (0c333h),a		;2973
	xor a			;2976   ; desde 0
	ld (0c332h),a		;2977
	ret			;297a
ventana_paso:		; un paso de la ventana; 0xC311 = abierta
	call ventana_abre		;297b   ; un paso
	ld a,(0c312h)		;297e   ; abierta...
	ld (0c311h),a		;2981   ; ...0xC311
	ret			;2984

; ----------------------------------------------------------------------
; DATOS copias_motor: dos punteros (V6 y V8) a sus listas de copias, y las dos
;   ventanas de OK (0x2999 y 0x29A2)
;   0x2985..0x29b3  (46 bytes)
DATA_copias_motor:
	defb 089h,029h,091h,029h,001h,0a0h,0a0h,00ch,008h,04ah,056h,002h,001h,000h,0a0h,00ch	; 2985  .).).....JV.....
	defb 008h,04ah,056h,003h,001h,060h,0a6h,04ah,04ah,001h,00ch,00eh,000h,002h,060h,0a6h	; 2995  .JV..`.JJ.....`.
	defb 04ah,04bh,001h,00ch,0b9h,001h,060h,0edh,04ah,003h,001h,00ch,000h,000h	; 29a5  JK....`.J.....

; ======================================================================
; CODIGO 0x29b3..0x29ba  (7 bytes)
; ======================================================================


paleta_ajustes:		; los 16 colores de la pantalla de los ajustes (0x29BA)
	ld hl,029bah		;29b3   ; la lista
	call 0818dh		;29b6   ; -> carg2 paleta_lista
	ret			;29b9

; ----------------------------------------------------------------------
; DATOS colores_ajustes: los 16 colores (color, rojo-azul, verde) y 0xFF
;   0x29ba..0x29eb  (49 bytes)
DATA_colores_ajustes:
	defb 000h,000h,000h,001h,012h,001h,002h,023h,002h,003h,034h,003h,004h,045h,004h,005h	; 29ba  .......#..4..E..
	defb 056h,005h,006h,067h,006h,007h,067h,007h,008h,030h,000h,009h,040h,000h,00ah,070h	; 29ca  V..g..g..0..@..p
	defb 000h,00bh,074h,004h,00ch,077h,007h,00dh,002h,000h,00eh,004h,005h,00fh,013h,001h	; 29da  ..t..w..........
	defb 0ffh	; 29ea

; ======================================================================
; CODIGO 0x29eb..0x29f8  (13 bytes)
; ======================================================================


flecha_linea:		; el sprite 2 en la linea 0xC33D (tabla 0x29F8)
	ld a,(0c33dh)		;29eb   ; la linea
	ld hl,029f8h		;29ee   ; su (y, x)
	call 08062h		;29f1   ; -> carg2 palabra_tabla
	ld (0c788h),hl		;29f4   ; al sprite 2
	ret			;29f7

; ----------------------------------------------------------------------
; DATOS flecha_lineas: (y, x) de las 7 lineas: y 0x78 a 0xA0 de 8 en 8 y 0xB0
;   (OK), con x 0x12
;   0x29f8..0x2a06  (14 bytes)
DATA_flecha_lineas:
	defb 078h,012h,080h,012h,088h,012h,090h,012h,098h,012h,0a0h,012h,0b0h,012h	; 29f8  x.............

; ======================================================================
; CODIGO 0x2a06..0x2a1e  (24 bytes)
; ======================================================================


flecha_fuera6:		; el sprite 2 fuera de la vista
	ld hl,0c788h		;2a06
	ld (hl),0e0h		;2a09
	ret			;2a0b
piezas:		; los 18 sprites desde el 5 (72 bytes) de la pieza 0xC33E: tabla 0x2A1E (el motor, los frenos y el cambio con la lista 0x2A2A; los neumaticos, la suspension y el aleron con la 0x2A72)
	ld a,(0c33eh)		;2a0c   ; la pieza
	ld hl,02a1eh		;2a0f   ; su lista
	call 08062h		;2a12   ; -> carg2 palabra_tabla
	ld de,0c794h		;2a15   ; al sprite 5...
	ld bc,00048h		;2a18   ; ...18 sprites
	ldir		;2a1b
	ret			;2a1d

; ----------------------------------------------------------------------
; DATOS piezas_sprites: 6 punteros y las dos listas de 18 sprites (y, x,
;   dibujo, 0) que marcan la pieza en el coche
;   0x2a1e..0x2aba  (156 bytes)
DATA_piezas_sprites:
	defb 02ah,02ah,072h,02ah,072h,02ah,02ah,02ah,02ah,02ah,072h,02ah,00eh,00ah,008h,000h	; 2a1e  **r*r*****r*....
	defb 0ffh,01ah,0f8h,000h,0ffh,02ah,0f8h,000h,0ffh,03ah,0f8h,000h,0ffh,04ah,0f8h,000h	; 2a2e  .....*...:...J..
	defb 00eh,04bh,010h,000h,01eh,00ah,014h,000h,02eh,00ah,014h,000h,032h,00ah,014h,000h	; 2a3e  .K..........2...
	defb 042h,00ah,018h,000h,01eh,05ah,014h,000h,02eh,05ah,014h,000h,032h,05ah,014h,000h	; 2a4e  B....Z...Z..2Z..
	defb 042h,04bh,01ch,000h,051h,01ah,00ch,000h,051h,02ah,00ch,000h,051h,03ah,00ch,000h	; 2a5e  BK..Q...Q*..Q:..
	defb 051h,04ah,00ch,000h,00eh,00ch,008h,000h,0ffh,01ch,0f8h,000h,0ffh,02ch,0f8h,000h	; 2a6e  QJ...........,..
	defb 0ffh,03ch,0f8h,000h,0ffh,04ch,0f8h,000h,00eh,04dh,010h,000h,01eh,00ch,014h,000h	; 2a7e  .<...L...M......
	defb 02eh,00ch,014h,000h,032h,00ch,014h,000h,042h,00ch,018h,000h,01eh,05ch,014h,000h	; 2a8e  ....2...B....\..
	defb 02eh,05ch,014h,000h,032h,05ch,014h,000h,042h,04dh,01ch,000h,051h,01ch,00ch,000h	; 2a9e  .\..2\..BM..Q...
	defb 051h,02ch,00ch,000h,051h,03ch,00ch,000h,051h,04ch,00ch,000h	; 2aae  Q,..Q<..QL..

; ======================================================================
; CODIGO 0x2aba..0x2b40  (134 bytes)
; ======================================================================


piezas_fuera:		; los 18 sprites desde el 5 fuera de la vista
	ld hl,0c794h		;2aba   ; desde el 5
	ld b,048h		;2abd   ; el contador
L_2ABF:
	ld (hl),0e0h		;2abf   ; fuera
	inc hl			;2ac1   ; cuatro bytes...
	inc hl			;2ac2
	inc hl			;2ac3
	inc hl			;2ac4
	djnz L_2ABF		;2ac5   ; ...cada uno
	ret			;2ac7
desplaza_cero:		; 0xC022 = 0xC023 = 0
	ld hl,00000h		;2ac8   ; los dos...
	ld (0c022h),hl		;2acb   ; ...a 0
	ret			;2ace
desplaza_paso:		; un paso: con 0xC31C, el desplazamiento vertical (0xC023) + 0xC31C hasta el destino; sin el, cuenta 0xC31D cuadros; 0xC311 = 1 al llegar
	ld a,(0c31ch)		;2acf   ; hay paso?
	and a			;2ad2
	jr z,dp_espera		;2ad3
	call dp_mueve		;2ad5   ; se mueve
	jr nz,dp_sigue		;2ad8   ; aun no llega
	jr dp_llego		;2ada
dp_espera:		; sin moverse: un cuadro menos
	ld hl,0c31dh		;2adc   ; la cuenta...
	dec (hl)			;2adf   ; ...menos 1
	jr z,dp_llego		;2ae0
dp_sigue:		; 0xC311 = 0
	xor a			;2ae2
	ld (0c311h),a		;2ae3
	ret			;2ae6
dp_llego:		; 0xC311 = 1
	ld a,001h		;2ae7
	ld (0c311h),a		;2ae9
	ret			;2aec
dp_mueve:		; sin desplazamiento horizontal y el vertical + 0xC31C; Z si llego al destino
	xor a			;2aed   ; sin el horizontal
	ld (0c022h),a		;2aee
	ld a,(0c023h)		;2af1   ; el vertical...
	ld hl,0c31ch		;2af4   ; ...mas el paso
	add a,(hl)			;2af7
	ld (0c023h),a		;2af8
	ld hl,0c31dh		;2afb   ; el destino
	cp (hl)			;2afe   ; llego?
	ret			;2aff
nombre_linea:		; el nombre de la linea elegida, encendido
	call nombre_enciende		;2b00   ; pintarlo
	ret			;2b03
nombres_linea:		; el nombre de la linea de antes, apagado, y el de la nueva, encendido
	call nombre_apaga		;2b04   ; el de antes
	call nombre_enciende		;2b07   ; el nuevo
	ret			;2b0a
nombre_apaga:		; el nombre de la linea 0xC31E con los caracteres + 0x79 (los apagados)
	ld a,(0c31eh)		;2b0b   ; la de antes
	ld hl,02b40h		;2b0e   ; su nombre
	call 08062h		;2b11   ; -> carg2 palabra_tabla
	jr na_lista		;2b14
nombre_enciende:		; 0xC31E = la linea y su nombre: los caracteres de la lista 0x2B40 (cuantos y (caracter, y, x))
	ld a,(0c33dh)		;2b16   ; la linea...
	ld (0c31eh),a		;2b19   ; ...para luego
	ld hl,02b40h		;2b1c   ; su nombre
	call 08062h		;2b1f   ; -> carg2 palabra_tabla
	ld b,(hl)			;2b22   ; cuantos
	inc hl			;2b23
	ld a,b			;2b24   ; ninguno?
	and a			;2b25
	ret z			;2b26
ne_uno:		; uno
	call lee_pieza		;2b27   ; el caracter y donde
	call pinta_car		;2b2a   ; pintado
	djnz ne_uno		;2b2d   ; los demas
	ret			;2b2f
na_lista:		; cuantos
	ld b,(hl)			;2b30   ; cuantos
	inc hl			;2b31
	ld a,b			;2b32   ; ninguno?
	and a			;2b33
	ret z			;2b34
na_uno:		; uno apagado
	call lee_pieza		;2b35   ; el caracter y donde
	add a,079h		;2b38   ; el apagado
	call pinta_car		;2b3a   ; pintado
	djnz na_uno		;2b3d   ; los demas
	ret			;2b3f

; ----------------------------------------------------------------------
; DATOS nombres_lineas: 7 punteros y las listas de los nombres (cuantos
;   caracteres y cada uno (caracter, y, x)): ENGINE, TIRES, SUSPENSION,
;   BRAKES, GEAR y WING; la de OK (0x2CBC) tiene 0
;   0x2b40..0x2cbd  (381 bytes)
DATA_nombres_lineas:
	defb 04eh,02bh,073h,02bh,0d4h,02bh,01ah,02ch,04bh,02ch,058h,02ch,0bch,02ch,00ch,05dh	; 2b40  N+s+.+.,K,X,.,.]
	defb 088h,0c0h,05eh,090h,0c0h,05fh,098h,0c0h,060h,088h,0c8h,061h,090h,0c8h,062h,098h	; 2b50  ..^.._..`..a..b.
	defb 0c8h,063h,088h,0d0h,064h,090h,0d0h,065h,098h,0d0h,066h,088h,0d8h,067h,090h,0d8h	; 2b60  .c..d..e..f..g..
	defb 068h,098h,0d8h,020h,016h,070h,080h,017h,078h,080h,018h,080h,080h,019h,070h,088h	; 2b70  h.. .p..x.....p.
	defb 01ah,080h,088h,01bh,070h,090h,01ch,078h,090h,01dh,080h,090h,01eh,0a8h,080h,01fh	; 2b80  ....p..x........
	defb 0b0h,080h,020h,0b8h,080h,021h,0a8h,088h,022h,0b8h,088h,023h,0a8h,090h,024h,0b0h	; 2b90  .. ..!.."..#..$.
	defb 090h,025h,0b8h,090h,026h,070h,0d8h,027h,078h,0d8h,028h,080h,0d8h,029h,070h,0e0h	; 2ba0  .%..&p.'x.(..)p.
	defb 02ah,080h,0e0h,02bh,070h,0e8h,02ch,078h,0e8h,02dh,080h,0e8h,02eh,0a8h,0d8h,02fh	; 2bb0  *..+p.,x.-...../
	defb 0b0h,0d8h,030h,0b8h,0d8h,031h,0a8h,0e0h,032h,0b8h,0e0h,033h,0a8h,0e8h,034h,0b0h	; 2bc0  ..0..1..2..3..4.
	defb 0e8h,035h,0b8h,0e8h,017h,046h,080h,088h,047h,080h,090h,048h,088h,080h,049h,088h	; 2bd0  .5...F..G..H..I.
	defb 088h,04ah,088h,090h,04bh,088h,098h,04ch,090h,080h,04dh,090h,088h,04eh,098h,080h	; 2be0  .J..K..L..M..N..
	defb 04fh,098h,088h,050h,098h,090h,051h,098h,098h,052h,0a0h,080h,053h,0a0h,088h,054h	; 2bf0  O..P..Q..R..S..T
	defb 0a0h,090h,055h,0a8h,088h,056h,080h,0d8h,057h,088h,0d8h,058h,080h,0e0h,059h,088h	; 2c00  ..U..V..W..X..Y.
	defb 0e0h,05ah,098h,0e0h,05bh,0a0h,0d8h,05ch,0a0h,0e0h,010h,036h,078h,080h,037h,078h	; 2c10  .Z..[..\...6x.7x
	defb 088h,038h,078h,090h,039h,0a8h,080h,03ah,0b0h,080h,03bh,0a8h,088h,03ch,0b0h,088h	; 2c20  .8x.9..:.....<..
	defb 03dh,0a8h,090h,03eh,0b0h,090h,03fh,078h,0d8h,040h,078h,0e0h,041h,080h,0e0h,042h	; 2c30  =..>..?x.@x.A..B
	defb 078h,0e8h,043h,0a8h,0d8h,044h,0a8h,0e0h,045h,0a8h,0e8h,004h,069h,090h,0d8h,06ah	; 2c40  x.C..D..E...i..j
	defb 098h,0d8h,06bh,090h,0e0h,06ch,098h,0e0h,021h,001h,078h,070h,002h,080h,070h,003h	; 2c50  ..k..l..!.xp..p.
	defb 088h,070h,004h,090h,070h,005h,098h,070h,006h,0a0h,070h,007h,0a8h,070h,008h,078h	; 2c60  .p..p..p..p..p.x
	defb 078h,009h,080h,078h,00ah,088h,078h,00bh,090h,078h,00ch,098h,078h,00dh,0a0h,078h	; 2c70  x..x..x..x..x..x
	defb 00eh,0a8h,078h,00fh,078h,080h,010h,080h,080h,011h,088h,080h,012h,090h,080h,013h	; 2c80  ..x.x...........
	defb 098h,080h,014h,0a0h,080h,015h,0a8h,080h,06dh,080h,0e0h,06eh,0a0h,0e0h,06fh,080h	; 2c90  ........m..n..o.
	defb 0e8h,070h,088h,0e8h,071h,090h,0e8h,072h,098h,0e8h,073h,0a0h,0e8h,074h,080h,0f0h	; 2ca0  .p..q..r..s..t..
	defb 075h,088h,0f0h,076h,090h,0f0h,077h,098h,0f0h,078h,0a0h,0f0h,000h	; 2cb0  u..v..w..x...

; ======================================================================
; CODIGO 0x2cbd..0x2cd6  (25 bytes)
; ======================================================================


lee_pieza:		; A = caracter, DE = (x, y)
	ld a,(hl)			;2cbd   ; el caracter
	inc hl			;2cbe
	ld e,(hl)			;2cbf   ; E: y
	inc hl			;2cc0
	ld d,(hl)			;2cc1   ; D: x
	inc hl			;2cc2
	ret			;2cc3
pinta_car:		; el caracter A (8 x 8) de la fuente de la pagina 1 (32 por fila desde la fila 0xB0, 0x2CE8) en (D, E) de la pagina 0
	push bc			;2cc4   ; guarda...
	push hl			;2cc5
	push de			;2cc6
	call en_fuente_b		;2cc7   ; en la fuente
	ld bc,00808h		;2cca   ; 8 x 8
	ld a,001h		;2ccd   ; de la pagina 1 a la 0
	call 082afh		;2ccf   ; -> carg2 copia
	pop de			;2cd2   ; ...y vuelve
	pop hl			;2cd3
	pop bc			;2cd4
	ret			;2cd5

; ----------------------------------------------------------------------
; DATOS otro_pinta: 18 bytes de codigo al que no salta nada del trazado:
;   pinta_car copiando de la pagina 1 a la 1
;   0x2cd6..0x2ce8  (18 bytes)
DATA_otro_pinta:
	defb 0c5h,0e5h,0d5h,0cdh,0e8h,02ch,001h,008h,008h,03eh,005h,0cdh,0afh,082h,0d1h,0e1h	; 2cd6  .....,...>......
	defb 0c1h,0c9h	; 2ce6

; ======================================================================
; CODIGO 0x2ce8..0x2d6b  (131 bytes)
; ======================================================================


en_fuente_b:		; H, L = donde esta el caracter A: 32 por fila, x = (A & 31) x 8, y = 0xB0 + (A / 32) x 8
	ld b,a			;2ce8   ; el caracter
	and 01fh		;2ce9   ; la columna...
	add a,a			;2ceb   ; ...x 8...
	add a,a			;2cec
	add a,a			;2ced
	ld h,a			;2cee   ; ...es la x
	ld a,b			;2cef
	and 0e0h		;2cf0   ; la fila...
	rrca			;2cf2   ; ...x 8...
	rrca			;2cf3
	add a,0b0h		;2cf4   ; ...desde 0xB0
	ld l,a			;2cf6   ; es la y
	ret			;2cf7
raya_libre:		; orden LINE del VDP en la pagina 0 desde (H, L) con B = dx y C = dy (con signo), color A: el eje mayor y los sentidos en ARG
	ld e,000h		;2cf8   ; la pagina 0
	and 00fh		;2cfa   ; el color
	ld d,a			;2cfc
	ld a,b			;2cfd   ; dx
	rl b		;2cfe   ; negativo?
	jr nc,L_2D06		;2d00
	set 4,d		;2d02   ; a la izquierda
	neg		;2d04   ; lo que mide
L_2D06:
	ld b,a			;2d06
	ld a,c			;2d07   ; dy
	rl c		;2d08   ; negativo?
	jr nc,L_2D10		;2d0a
	set 5,d		;2d0c   ; hacia arriba
	neg		;2d0e   ; lo que mide
L_2D10:
	ld c,a			;2d10
	ld a,b			;2d11   ; cual es mas largo?
	cp c			;2d12
	jr z,rl_y		;2d13
	jr c,rl_y		;2d15
	ld a,d			;2d17   ; x el mayor
	jr rl_manda		;2d18
rl_y:		; y el mayor: se cambian y bit de eje
	ld a,c			;2d1a   ; el largo...
	ld c,b			;2d1b   ; ...y el corto
	ld b,a			;2d1c
	ld a,d			;2d1d
	or 080h		;2d1e   ; eje mayor y
rl_manda:		; los registros 36 a 46 del VDP y LINE
	push af			;2d20
	push bc			;2d21
	push de			;2d22
	call 0819bh		;2d23   ; -> carg2 espera_vdp | a que acabe
	pop de			;2d26
	ld a,(0c02fh)		;2d27   ; el puerto del VDP...
	inc a			;2d2a   ; ...+ 1
	ld c,a			;2d2b
	ld a,024h		;2d2c   ; desde R#36...
	di			;2d2e   ; sin interrupciones
	out (c),a		;2d2f
	ld a,091h		;2d31   ; ...seguidos
	out (c),a		;2d33
	inc c			;2d35   ; al puerto 3
	inc c			;2d36
	out (c),h		;2d37   ; x
	xor a			;2d39
	out (c),a		;2d3a
	out (c),l		;2d3c   ; y
	out (c),e		;2d3e   ; la pagina
	pop hl			;2d40
	out (c),h		;2d41   ; el largo
	xor a			;2d43
	out (c),a		;2d44
	out (c),l		;2d46   ; el corto
	xor a			;2d48
	out (c),a		;2d49
	pop af			;2d4b   ; el color...
	ld d,a			;2d4c
	and 00fh		;2d4d
	out (c),a		;2d4f   ; ...R#44
	ld a,d			;2d51   ; los sentidos...
	and 0b0h		;2d52
	rra			;2d54
	rra			;2d55
	bit 5,a		;2d56
	jr z,L_2D5B		;2d58
	inc a			;2d5a
L_2D5B:
	and 00dh		;2d5b
	out (c),a		;2d5d   ; ...R#45
	ld a,070h		;2d5f   ; LINE
	out (c),a		;2d61
	ei			;2d63   ; con interrupciones
	ret			;2d64
un_ajuste:		; el ajuste 0xC303 (tabla 0x2D6B)
	ld a,(0c303h)		;2d65   ; el ajuste
	call 08075h		;2d68   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_ajuste: 0 = ENGINE, 1 = TIRES, 2 = SUSPENSION, 3 = BRAKES, 4 =
;   GEAR, 5 = WING, 6 = TORQUE SETTING
;   0x2d6b..0x2d79  (14 bytes)
DATA_tabla_ajuste:
	defb 079h,02dh,0dfh,02dh,05fh,02eh,0c3h,02eh,01fh,02fh,08eh,02fh,0f3h,02fh	; 2d6b  y-.-_..../././

; ======================================================================
; CODIGO 0x2d79..0x2d7f  (6 bytes)
; ======================================================================


motor:		; ENGINE por su paso (0xC302, tabla 0x2D7F); al cerrar, sigue con TORQUE SETTING
	ld a,(0c302h)		;2d79   ; el paso
	call 08075h		;2d7c   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_motor: 0 = abre, 1 = se abre, 2 = mueve, 3 = se cierra
;   0x2d7f..0x2d87  (8 bytes)
DATA_tabla_motor:
	defb 087h,02dh,097h,02dh,0a4h,02dh,0cdh,02dh	; 2d7f  .-.-.-.-

; ======================================================================
; CODIGO 0x2d87..0x2de5  (94 bytes)
; ======================================================================


mo_abre:		; la ventana 0x3259
	xor a			;2d87
	ld (0c311h),a		;2d88   ; sin acabar
	ld ix,03259h		;2d8b   ; la ventana
	call ventana		;2d8f
aj_paso:		; 0xC302 + 1
	ld hl,0c302h		;2d92
	inc (hl)			;2d95
	ret			;2d96
mo_se_abre:		; un paso de la ventana; abierta, la flecha en el motor
	call ventana_abre		;2d97   ; un paso
	ld a,(0c312h)		;2d9a   ; abierta?
	and a			;2d9d
	ret z			;2d9e
	call flecha_motor		;2d9f   ; la flecha
	jr aj_paso		;2da2
mo_mueve:		; arriba o abajo eligen V6 (0) o V8 (1) con su dibujo; un disparo cierra
	ld a,(0c007h)		;2da4   ; un disparo?
	and 030h		;2da7
	jr nz,aj_cierra		;2da9
	ld a,(0c350h)		;2dab   ; el motor...
	call arriba_abajo_1		;2dae   ; ...0 o 1
	ld hl,0c350h		;2db1
	cp (hl)			;2db4   ; cambio?
	ret z			;2db5
	ld (hl),a			;2db6   ; el nuevo
	call dibujo_motor		;2db7   ; su dibujo
	call flecha_motor		;2dba   ; la flecha
	ld a,010h		;2dbd   ; el sonido de mover
	call 09003h		;2dbf   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;2dc2
aj_cierra:		; el sonido 0x12 y a cerrar la ventana
	ld a,012h		;2dc3   ; el sonido 0x12
	call 09003h		;2dc5   ; -> son2fm entrada_pide o son2 entrada_pide
	call ventana_cierra		;2dc8   ; a cerrar
	jr aj_paso		;2dcb
mo_se_cierra:		; un paso de cerrar; cerrada, al ajuste 6 (TORQUE SETTING) desde su paso 0
	call ventana_borra		;2dcd   ; un paso
	ld a,(0c312h)		;2dd0   ; cerrada?
	and a			;2dd3
	ret z			;2dd4
	ld hl,0c303h		;2dd5   ; el par...
	ld (hl),006h		;2dd8
	xor a			;2dda   ; ...desde el principio
	ld (0c302h),a		;2ddb
	ret			;2dde
neumaticos:		; TIRES por su paso (0xC302, tabla 0x2DE5)
	ld a,(0c302h)		;2ddf   ; el paso
	call 08075h		;2de2   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_neum: 0 = abre, 1 = se abre, 2 = mueve, 3 = se cierra
;   0x2de5..0x2ded  (8 bytes)
DATA_tabla_neum:
	defb 0edh,02dh,0fdh,02dh,00dh,02eh,051h,02eh	; 2de5  .-.-..Q.

; ======================================================================
; CODIGO 0x2ded..0x2e65  (120 bytes)
; ======================================================================


ne_abre:		; los sprites de la barra y la ventana 0x326A
	xor a			;2ded
	ld (0c311h),a		;2dee   ; sin acabar
	call sprites_neumatico		;2df1   ; los sprites
	ld ix,0326ah		;2df4   ; la ventana
	call ventana		;2df8
	jr $-105		;2dfb   ; y al paso siguiente
ne_se_abre:		; un paso; abierta, la barra y la flecha
	call ventana_abre		;2dfd   ; un paso
	ld a,(0c312h)		;2e00   ; abierta?
	and a			;2e03
	ret z			;2e04
	call barra_dureza		;2e05   ; la barra
	call flecha_neum		;2e08   ; la flecha
	jr $-121		;2e0b   ; y al paso siguiente
ne_mueve:		; arriba o abajo eligen SLICK (0) o RAIN (1), que vuelve la dureza a 4; izquierda o derecha la dureza (0 a 9); un disparo cierra
	ld a,(0c007h)		;2e0d   ; un disparo?
	and 030h		;2e10
	jr nz,ne_cierra		;2e12
	ld a,(0c352h)		;2e14   ; el tipo...
	call arriba_abajo_1		;2e17   ; ...0 o 1
	ld hl,0c352h		;2e1a
	cp (hl)			;2e1d   ; cambio?
	jr z,ne_dureza		;2e1e
	ld (hl),a			;2e20   ; el nuevo
	ld a,010h		;2e21   ; el sonido de mover
	call 09003h		;2e23   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,004h		;2e26   ; la dureza...
	ld (0c353h),a		;2e28   ; ...a 4
ne_dureza:		; la flecha y la dureza con izquierda / derecha
	call flecha_neum		;2e2b   ; la flecha
	ld a,(0c353h)		;2e2e   ; la dureza...
	call izq_der_09		;2e31   ; ...de 0 a 9
	ld hl,0c353h		;2e34
	cp (hl)			;2e37   ; cambio?
	jr z,ne_barra		;2e38
	ld (hl),a			;2e3a   ; la nueva
	ld a,010h		;2e3b   ; el sonido de mover
	call 09003h		;2e3d   ; -> son2fm entrada_pide o son2 entrada_pide
ne_barra:		; la barra
	call barra_dureza		;2e40   ; pintada
	ret			;2e43
ne_cierra:		; el sonido, a cerrar y la barra fuera
	ld a,012h		;2e44   ; el sonido 0x12
	call 09003h		;2e46   ; -> son2fm entrada_pide o son2 entrada_pide
	call ventana_cierra		;2e49   ; a cerrar
	call barra_fuera		;2e4c   ; la barra fuera
	jr $+97		;2e4f   ; y al paso siguiente
aj_se_cierra:		; un paso de cerrar; cerrada, el ajuste acabo (0xC311 = 1)
	call ventana_borra		;2e51   ; un paso
	ld a,(0c312h)		;2e54   ; cerrada?
	and a			;2e57
	ret z			;2e58
	ld a,001h		;2e59   ; acabo
	ld (0c311h),a		;2e5b
	ret			;2e5e
suspension:		; SUSPENSION por su paso (0xC302, tabla 0x2E65)
	ld a,(0c302h)		;2e5f   ; el paso
	call 08075h		;2e62   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_susp: 0 = abre, 1 = se abre, 2 = mueve, 3 = se cierra
;   0x2e65..0x2e6d  (8 bytes)
DATA_tabla_susp:
	defb 06dh,02eh,07ah,02eh,088h,02eh,0b5h,02eh	; 2e65  m.z.....

; ======================================================================
; CODIGO 0x2e6d..0x2ec9  (92 bytes)
; ======================================================================


su_abre:		; la ventana 0x327B
	xor a			;2e6d
	ld (0c311h),a		;2e6e   ; sin acabar
	ld ix,0327bh		;2e71   ; la ventana
	call ventana		;2e75
	jr aj_paso2		;2e78
su_se_abre:		; un paso; abierta, la barra de 8 trozos encendida hasta la dureza
	call ventana_abre		;2e7a   ; un paso
	ld a,(0c312h)		;2e7d   ; abierta?
	and a			;2e80
	ret z			;2e81
	call barra_susp		;2e82   ; la barra
	jp aj_paso2		;2e85
su_mueve:		; izquierda o derecha la dureza (0 a 7): al bajar se apaga el trozo de arriba, al subir se enciende el nuevo; un disparo cierra
	ld a,(0c007h)		;2e88   ; un disparo?
	and 030h		;2e8b
	jr nz,su_cierra		;2e8d
	ld a,(0c355h)		;2e8f   ; la dureza...
	call izq_der_07		;2e92   ; ...de 0 a 7
	ld hl,0c355h		;2e95
	cp (hl)			;2e98   ; cambio?
	ret z			;2e99
	ld (hl),a			;2e9a   ; la nueva
	push af			;2e9b
	ld a,010h		;2e9c   ; el sonido de mover
	call 09003h		;2e9e   ; -> son2fm entrada_pide o son2 entrada_pide
	pop af			;2ea1
	jp c,trozo_apaga		;2ea2   ; bajo: apaga uno
	jp trozo_enciende		;2ea5   ; subio: enciende uno
su_cierra:		; el sonido y a cerrar
	ld a,012h		;2ea8   ; el sonido 0x12
	call 09003h		;2eaa   ; -> son2fm entrada_pide o son2 entrada_pide
	call ventana_cierra		;2ead   ; a cerrar
aj_paso2:		; 0xC302 + 1
	ld hl,0c302h		;2eb0
	inc (hl)			;2eb3
	ret			;2eb4
su_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;2eb5   ; un paso
	ld a,(0c312h)		;2eb8   ; cerrada?
	and a			;2ebb
	ret z			;2ebc
	ld a,001h		;2ebd   ; acabo
	ld (0c311h),a		;2ebf
	ret			;2ec2
frenos:		; BRAKES por su paso (0xC302, tabla 0x2EC9)
	ld a,(0c302h)		;2ec3   ; el paso
	call 08075h		;2ec6   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_frenos: 0 = abre, 1 = se abre, 2 = mueve, 3 = se cierra
;   0x2ec9..0x2ed1  (8 bytes)
DATA_tabla_frenos:
	defb 0d1h,02eh,0deh,02eh,0ebh,02eh,011h,02fh	; 2ec9  ......./

; ======================================================================
; CODIGO 0x2ed1..0x2f25  (84 bytes)
; ======================================================================


fr_abre:		; la ventana 0x3284
	xor a			;2ed1
	ld (0c311h),a		;2ed2   ; sin acabar
	ld ix,03284h		;2ed5   ; la ventana
	call ventana		;2ed9
	jr $-44		;2edc
fr_se_abre:		; un paso; abierta, la flecha
	call ventana_abre		;2ede   ; un paso
	ld a,(0c312h)		;2ee1   ; abierta?
	and a			;2ee4
	ret z			;2ee5
	call flecha_frenos		;2ee6   ; la flecha
	jr $-57		;2ee9
fr_mueve:		; arriba o abajo eligen la curva de los frenos (0 a 2); un disparo cierra
	ld a,(0c007h)		;2eeb   ; un disparo?
	and 030h		;2eee
	jr nz,fr_cierra		;2ef0
	ld a,(0c356h)		;2ef2   ; los frenos...
	call arriba_abajo_3		;2ef5   ; ...de 0 a 2
	ld hl,0c356h		;2ef8
	cp (hl)			;2efb   ; cambio?
	ret z			;2efc
	ld (hl),a			;2efd   ; el nuevo
	call flecha_frenos		;2efe   ; la flecha
	ld a,010h		;2f01   ; el sonido de mover
	call 09003h		;2f03   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;2f06
fr_cierra:		; el sonido y a cerrar
	ld a,012h		;2f07   ; el sonido 0x12
	call 09003h		;2f09   ; -> son2fm entrada_pide o son2 entrada_pide
	call ventana_cierra		;2f0c   ; a cerrar
	jr $-95		;2f0f
fr_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;2f11   ; un paso
	ld a,(0c312h)		;2f14   ; cerrada?
	and a			;2f17
	ret z			;2f18
	ld a,001h		;2f19   ; acabo
	ld (0c311h),a		;2f1b
	ret			;2f1e
cambio:		; GEAR por su paso (0xC302, tabla 0x2F25)
	ld a,(0c302h)		;2f1f   ; el paso
	call 08075h		;2f22   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_cambio: 0 = abre, 1 = se abre, 2 = mueve, 3 = se cierra
;   0x2f25..0x2f2d  (8 bytes)
DATA_tabla_cambio:
	defb 02dh,02fh,03ah,02fh,047h,02fh,080h,02fh	; 2f25  -/:/G/./

; ======================================================================
; CODIGO 0x2f2d..0x2f94  (103 bytes)
; ======================================================================


ca_abre:		; la ventana 0x3295
	xor a			;2f2d
	ld (0c311h),a		;2f2e   ; sin acabar
	ld ix,03295h		;2f31   ; la ventana
	call ventana		;2f35
	jr $+127		;2f38
ca_se_abre:		; un paso; abierta, las dos flechas
	call ventana_abre		;2f3a   ; un paso
	ld a,(0c312h)		;2f3d   ; abierta?
	and a			;2f40
	ret z			;2f41
	call flechas_cambio		;2f42   ; las flechas
	jr $+114		;2f45
ca_mueve:		; izquierda o derecha eligen MANUAL o AUTOMATIC; arriba o abajo las marchas (HI GEAR, BALANCED, LOW GEAR); un disparo cierra
	ld a,(0c007h)		;2f47   ; un disparo?
	and 030h		;2f4a
	jr nz,ca_cierra		;2f4c
	ld a,(0c35ah)		;2f4e   ; manual o automatico...
	call izq_der_1		;2f51   ; ...0 o 1
	ld hl,0c35ah		;2f54
	cp (hl)			;2f57   ; cambio?
	jr z,ca_marchas		;2f58
	ld (hl),a			;2f5a   ; el nuevo
	ld a,010h		;2f5b   ; el sonido de mover
	call 09003h		;2f5d   ; -> son2fm entrada_pide o son2 entrada_pide
ca_marchas:		; las marchas con arriba / abajo
	ld a,(0c358h)		;2f60   ; las marchas...
	call arriba_abajo_3		;2f63   ; ...de 0 a 2
	ld hl,0c358h		;2f66
	cp (hl)			;2f69   ; cambio?
	jr z,ca_flechas		;2f6a
	ld (hl),a			;2f6c   ; las nuevas
	ld a,010h		;2f6d   ; el sonido de mover
	call 09003h		;2f6f   ; -> son2fm entrada_pide o son2 entrada_pide
ca_flechas:		; las dos flechas
	call flechas_cambio		;2f72   ; pintadas
	ret			;2f75
ca_cierra:		; el sonido y a cerrar
	ld a,012h		;2f76   ; el sonido 0x12
	call 09003h		;2f78   ; -> son2fm entrada_pide o son2 entrada_pide
	call ventana_cierra		;2f7b   ; a cerrar
	jr $+57		;2f7e
ca_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;2f80   ; un paso
	ld a,(0c312h)		;2f83   ; cerrada?
	and a			;2f86
	ret z			;2f87
	ld a,001h		;2f88   ; acabo
	ld (0c311h),a		;2f8a
	ret			;2f8d
aleron:		; WING por su paso (0xC302, tabla 0x2F94)
	ld a,(0c302h)		;2f8e   ; el paso
	call 08075h		;2f91   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_aleron: 0 = abre, 1 = se abre, 2 = mueve, 3 = se cierra
;   0x2f94..0x2f9c  (8 bytes)
DATA_tabla_aleron:
	defb 09ch,02fh,0ach,02fh,0bch,02fh,0e5h,02fh	; 2f94  ././././

; ======================================================================
; CODIGO 0x2f9c..0x2ff9  (93 bytes)
; ======================================================================


al_abre:		; los sprites del aleron y la ventana 0x32A6
	xor a			;2f9c
	ld (0c311h),a		;2f9d   ; sin acabar
	call sprites_aleron		;2fa0   ; los sprites
	ld ix,032a6h		;2fa3   ; la ventana
	call ventana		;2fa7
	jr aj_paso3		;2faa
al_se_abre:		; un paso; abierta, el aleron
	call ventana_abre		;2fac   ; un paso
	ld a,(0c312h)		;2faf   ; abierta?
	and a			;2fb2
	ret z			;2fb3
	call dibujo_aleron		;2fb4   ; el aleron
aj_paso3:		; 0xC302 + 1
	ld hl,0c302h		;2fb7
	inc (hl)			;2fba
	ret			;2fbb
al_mueve:		; izquierda o derecha la carga (0 a 7) con su dibujo; un disparo cierra
	ld a,(0c007h)		;2fbc   ; un disparo?
	and 030h		;2fbf
	jr nz,al_cierra		;2fc1
	ld a,(0c357h)		;2fc3   ; la carga...
	call izq_der_07		;2fc6   ; ...de 0 a 7
	ld hl,0c357h		;2fc9
	cp (hl)			;2fcc   ; cambio?
	ret z			;2fcd
	ld (hl),a			;2fce   ; la nueva
	call dibujo_aleron		;2fcf   ; su dibujo
	ld a,010h		;2fd2   ; el sonido de mover
	call 09003h		;2fd4   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;2fd7
al_cierra:		; el sonido, a cerrar y los sprites fuera
	ld a,012h		;2fd8   ; el sonido 0x12
	call 09003h		;2fda   ; -> son2fm entrada_pide o son2 entrada_pide
	call ventana_cierra		;2fdd   ; a cerrar
	call aleron_fuera		;2fe0   ; los sprites fuera
	jr aj_paso3		;2fe3
al_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;2fe5   ; un paso
	ld a,(0c312h)		;2fe8   ; cerrada?
	and a			;2feb
	ret z			;2fec
	ld a,001h		;2fed   ; acabo
	ld (0c311h),a		;2fef
	ret			;2ff2
par:		; TORQUE SETTING por su paso (0xC302, tabla 0x2FF9)
	ld a,(0c302h)		;2ff3   ; el paso
	call 08075h		;2ff6   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_par: 0 = abre, 1 = se abre, 2 = mueve, 3 = se cierra
;   0x2ff9..0x3001  (8 bytes)
DATA_tabla_par:
	defb 001h,030h,00eh,030h,01eh,030h,048h,030h	; 2ff9  .0.0.0H0

; ======================================================================
; CODIGO 0x3001..0x3063  (98 bytes)
; ======================================================================


pa_abre:		; la ventana 0x32AF
	xor a			;3001
	ld (0c311h),a		;3002   ; sin acabar
	ld ix,032afh		;3005   ; la ventana
	call ventana		;3009
	jr $-85		;300c
pa_se_abre:		; un paso; abierta, la curva y la flecha
	call ventana_abre		;300e   ; un paso
	ld a,(0c312h)		;3011   ; abierta?
	and a			;3014
	ret z			;3015
	call curva		;3016   ; la curva
	call flecha_par		;3019   ; la flecha
	jr $-101		;301c
pa_mueve:		; arriba o abajo el par (0 a 3, arriba sube) con su curva; un disparo cierra
	ld a,(0c007h)		;301e   ; un disparo?
	and 030h		;3021
	jr nz,pa_cierra		;3023
	ld a,(0c359h)		;3025   ; el par...
	call abajo_arriba_4		;3028   ; ...de 0 a 3
	ld hl,0c359h		;302b
	cp (hl)			;302e   ; cambio?
	ret z			;302f
	ld (hl),a			;3030   ; el nuevo
	call curva		;3031   ; la curva
	call flecha_par		;3034   ; la flecha
	ld a,010h		;3037   ; el sonido de mover
	call 09003h		;3039   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;303c
pa_cierra:		; el sonido y a cerrar
	ld a,012h		;303d   ; el sonido 0x12
	call 09003h		;303f   ; -> son2fm entrada_pide o son2 entrada_pide
	call ventana_cierra		;3042   ; a cerrar
	jp aj_paso3		;3045
pa_se_cierra:		; un paso de cerrar; cerrada, acabo
	call ventana_borra		;3048   ; un paso
	ld a,(0c312h)		;304b   ; cerrada?
	and a			;304e
	ret z			;304f
	ld a,001h		;3050   ; acabo
	ld (0c311h),a		;3052
	ret			;3055
flecha_motor:		; el sprite 3 en el motor elegido (tabla 0x3063)
	ld a,(0c350h)		;3056   ; el motor
	ld hl,03063h		;3059   ; su (y, x)
	call 08062h		;305c   ; -> carg2 palabra_tabla
	ld (0c78ch),hl		;305f   ; al sprite 3
	ret			;3062

; ----------------------------------------------------------------------
; DATOS flecha_motores: (y, x): (0x1D, 0x70) y (0x3D, 0x70)
;   0x3063..0x3067  (4 bytes)
DATA_flecha_motores:
	defb 01dh,070h,03dh,070h	; 3063

; ======================================================================
; CODIGO 0x3067..0x3074  (13 bytes)
; ======================================================================


flecha_neum:		; el sprite 3 en el tipo de neumatico (tabla 0x3074)
	ld a,(0c352h)		;3067   ; el tipo
	ld hl,03074h		;306a   ; su (y, x)
	call 08062h		;306d   ; -> carg2 palabra_tabla
	ld (0c78ch),hl		;3070   ; al sprite 3
	ret			;3073

; ----------------------------------------------------------------------
; DATOS flecha_neums: (y, x): (0x15, 0x70) y (0x35, 0x70)
;   0x3074..0x3078  (4 bytes)
DATA_flecha_neums:
	defb 015h,070h,035h,070h	; 3074

; ======================================================================
; CODIGO 0x3078..0x30da  (98 bytes)
; ======================================================================


barra_dureza:		; la barra de la dureza con los sprites 23 a 27: en y 0x20 (SLICK) o 0x40 (RAIN); dureza / 2 llenos (dibujo 0x24), uno con 0x24 o 0x20 (impar o par) y el resto vacios (0xFC: el dibujo 63, a 0)
	ld a,(0c352h)		;3078   ; el tipo
	and a			;307b
	ld a,020h		;307c   ; SLICK: y 0x20
	jr z,L_3082		;307e
	ld a,040h		;3080   ; RAIN: y 0x40
L_3082:
	ld hl,0c7dch		;3082   ; el sprite 23...
	ld b,005h		;3085   ; ...cinco
	call byte_sprites		;3087   ; todos a esa y
	ld hl,0c353h		;308a   ; la dureza...
	xor a			;308d
	ld b,(hl)			;308e   ; ...entre 2 son los llenos...
	srl b		;308f
	rl a		;3091   ; ...y el resto el de la mitad
	add a,008h		;3093   ; el del medio: 0x20 o 0x24
	add a,a			;3095
	add a,a			;3096
	ld c,a			;3097
	ld a,004h		;3098   ; los vacios...
	sub b			;309a
	ld d,a			;309b   ; ...4 - llenos
	ld hl,0c7deh		;309c   ; desde el sprite 23
	ld a,b			;309f
	and a			;30a0   ; ninguno lleno?
	jr z,bd_mitad		;30a1
	ld a,024h		;30a3   ; los llenos: 0x24
	push de			;30a5
	call byte_sprites		;30a6
	pop de			;30a9
bd_mitad:		; el trozo de la mitad y los vacios (dibujo 0xFC)
	ld (hl),c			;30aa   ; el de la mitad
	inc hl			;30ab   ; el sprite siguiente
	inc hl			;30ac
	inc hl			;30ad
	inc hl			;30ae
	ld b,d			;30af   ; los vacios
	ld a,b			;30b0
	and a			;30b1   ; ninguno?
	ret z			;30b2
	ld a,0fch		;30b3   ; dibujo 0xFC
byte_sprites:		; el byte A en B sprites seguidos desde HL (su y o su dibujo)
	push bc			;30b5
ds_uno:		; uno
	ld (hl),a			;30b6   ; el byte
	inc hl			;30b7   ; cuatro bytes...
	inc hl			;30b8
	inc hl			;30b9
	inc hl			;30ba
	djnz ds_uno		;30bb   ; ...cada uno
	pop bc			;30bd
	ret			;30be
barra_fuera:		; los sprites 23 a 27 fuera de la vista
	ld hl,0c7dch		;30bf   ; desde el 23...
	ld b,005h		;30c2   ; ...cinco
sprites_fuera_b:		; B sprites desde HL fuera de la vista
	ld (hl),0e0h		;30c4   ; y 0xE0
	inc hl			;30c6   ; cuatro bytes...
	inc hl			;30c7
	inc hl			;30c8
	inc hl			;30c9
	djnz sprites_fuera_b		;30ca   ; ...cada uno
	ret			;30cc
flecha_frenos:		; el sprite 3 en la curva de los frenos (tabla 0x30DA)
	ld a,(0c356h)		;30cd   ; los frenos
	ld hl,030dah		;30d0   ; su (y, x)
	call 08062h		;30d3   ; -> carg2 palabra_tabla
	ld (0c78ch),hl		;30d6   ; al sprite 3
	ret			;30d9

; ----------------------------------------------------------------------
; DATOS flecha_frenoss: (y, x): y 0x1D, 0x2D y 0x3D con x 0x70
;   0x30da..0x30e0  (6 bytes)
DATA_flecha_frenoss:
	defb 01dh,070h,02dh,070h,03dh,070h	; 30da

; ======================================================================
; CODIGO 0x30e0..0x312a  (74 bytes)
; ======================================================================


barra_susp:		; la barra de la suspension: los trozos 0 a la dureza encendidos
	ld a,(0c355h)		;30e0   ; la dureza
	ld b,a			;30e3   ; dureza + 1 trozos
	inc b			;30e4
	xor a			;30e5   ; desde el 0
bs_uno:		; uno
	push bc			;30e6
	push af			;30e7
	call trozo		;30e8   ; encendido
	pop af			;30eb
	pop bc			;30ec
	inc a			;30ed   ; el siguiente
	djnz bs_uno		;30ee
	ret			;30f0
trozo_apaga:		; el trozo de encima de la dureza, apagado: de la tabla 0x312A, copiado de (0xA8, 0x50) o (0xB8, 0x50) de la pagina 3
	ld a,(0c355h)		;30f1   ; la dureza...
	inc a			;30f4   ; ...el de encima
	ld hl,0312ah		;30f5
	call tabla3_b		;30f8   ; su sitio y su tipo
	ex de,hl			;30fb   ; a donde
	and a			;30fc   ; el tipo
	ld hl,0a850h		;30fd   ; apagado (0xA8, 0x50)
	jr z,L_3105		;3100
	ld hl,0b850h		;3102   ; o (0xB8, 0x50)
L_3105:
	ld bc,00815h		;3105   ; 8 x 0x15
	ld a,007h		;3108   ; de la pagina 3 a la 1
	call 082afh		;310a   ; -> carg2 copia
	ret			;310d
trozo_enciende:		; el trozo de la dureza, encendido
	ld a,(0c355h)		;310e   ; la dureza
trozo:		; el trozo A encendido: de (0xA0, 0x50) o (0xB0, 0x50) de la pagina 3 a su sitio
	ld hl,0312ah		;3111   ; la tabla
	call tabla3_b		;3114   ; su sitio y su tipo
	ex de,hl			;3117   ; a donde
	and a			;3118   ; el tipo
	ld hl,0a050h		;3119   ; encendido (0xA0, 0x50)
	jr z,L_3121		;311c
	ld hl,0b050h		;311e   ; o (0xB0, 0x50)
L_3121:
	ld bc,00815h		;3121   ; 8 x 0x15
	ld a,007h		;3124   ; de la pagina 3 a la 1
	call 082afh		;3126   ; -> carg2 copia
	ret			;3129

; ----------------------------------------------------------------------
; DATOS trozos_susp: los 8 trozos de la barra (tipo, y, x): los tres primeros
;   del tipo 1, los otros del 0, en y 0x33 y x desde 0x2D hasta 0x74
;   0x312a..0x3142  (24 bytes)
DATA_trozos_susp:
	defb 001h,033h,02dh,001h,033h,037h,001h,033h,041h,000h,033h,04dh,000h,033h,057h,000h	; 312a  .3-.37.3A.3M.3W.
	defb 033h,061h,000h,033h,06bh,000h,033h,074h	; 313a  3a.3k.3t

; ======================================================================
; CODIGO 0x3142..0x3168  (38 bytes)
; ======================================================================


tabla3_b:		; A = byte 0 y HL = palabra de la entrada A (de 3 bytes) de la tabla HL
	ld b,a			;3142   ; A...
	add a,a			;3143   ; ...x 3
	add a,b			;3144
	call 0806bh		;3145   ; -> carg2 suma_hl | la entrada
	ld a,(hl)			;3148   ; el byte
	inc hl			;3149
	ld e,(hl)			;314a   ; la palabra...
	inc hl			;314b
	ld d,(hl)			;314c
	ex de,hl			;314d   ; ...en HL
	ret			;314e
flechas_cambio:		; el sprite 4 en las marchas (tabla 0x3168) y el 31 en manual o automatico (tabla 0x316E)
	ld a,(0c358h)		;314f   ; las marchas
	ld hl,03168h		;3152   ; su (y, x)
	call 08062h		;3155   ; -> carg2 palabra_tabla
	ld (0c790h),hl		;3158   ; al sprite 4
	ld a,(0c35ah)		;315b   ; manual o automatico
	ld hl,0316eh		;315e   ; su (y, x)
	call 08062h		;3161   ; -> carg2 palabra_tabla
	ld (0c7fch),hl		;3164   ; al sprite 31
	ret			;3167

; ----------------------------------------------------------------------
; DATOS flecha_cambios: (y, x) de las marchas: y 0x30, 0x3C y 0x48 con x 0x72;
;   y de manual (0x18, 0xCC) y automatico (0x18, 0x84)
;   0x3168..0x3172  (10 bytes)
DATA_flecha_cambios:
	defb 030h,072h,03ch,072h,048h,072h,018h,0cch,018h,084h	; 3168  0r<rHr....

; ======================================================================
; CODIGO 0x3172..0x3190  (30 bytes)
; ======================================================================


dibujo_aleron:		; el aleron segun la carga: los colores, los dibujos de dos sprites y los de otros cuatro
	call al_colores		;3172   ; los colores
	call al_dos		;3175   ; dos dibujos
	call al_cuatro		;3178   ; cuatro dibujos
	ret			;317b
al_dos:		; el dibujo de los sprites 25 y 26: la pareja de la tabla 0x3190[carga]
	ld a,(0c357h)		;317c   ; la carga
	ld hl,03190h		;317f   ; su pareja
	call 08062h		;3182   ; -> carg2 palabra_tabla
	ld de,0c7e6h		;3185   ; el sprite 25
	ex de,hl			;3188
	ld (hl),e			;3189   ; su dibujo
	inc hl			;318a   ; el 26
	inc hl			;318b
	inc hl			;318c
	inc hl			;318d
	ld (hl),d			;318e   ; su dibujo
	ret			;318f

; ----------------------------------------------------------------------
; DATOS dibujos_aleron: 8 parejas de dibujos para los sprites 25 y 26 (0xFF:
;   ninguno)
;   0x3190..0x31a0  (16 bytes)
DATA_dibujos_aleron:
	defb 028h,0ffh,02ch,0ffh,030h,0ffh,030h,034h,030h,038h,030h,03ch,030h,040h,030h,044h	; 3190  (.,.0.04080<0@0D

; ======================================================================
; CODIGO 0x31a0..0x31e3  (67 bytes)
; ======================================================================


al_colores:		; los sprites 23 y 24 en el color 0x40 y, segun la carga, las primeras carga x 3 + 3 lineas (una mas con la 7) en 0x4A
	ld hl,07570h		;31a0   ; los colores de los sprites 23 y 24...
	ld bc,00020h		;31a3   ; ...32 lineas...
	ld a,040h		;31a6   ; ...0x40
	call 08d1bh		;31a8   ; -> carg2 rellena_vram
	ld a,(0c357h)		;31ab   ; la carga...
	ld b,a			;31ae
	add a,a			;31af   ; ...x 3...
	add a,b			;31b0
	add a,003h		;31b1   ; ...+ 3
	ld c,a			;31b3
	ld b,000h		;31b4
	ld a,(0c357h)		;31b6   ; la 7?
	cp 007h		;31b9
	jr nz,L_31BE		;31bb
	inc c			;31bd   ; una mas
L_31BE:
	ld hl,07570h		;31be   ; desde la primera...
	ld a,04ah		;31c1   ; ...0x4A
	call 08d1bh		;31c3   ; -> carg2 rellena_vram
	ret			;31c6
al_cuatro:		; los dibujos de los sprites 27 a 30: los cuatro bytes de 0x31E3 + carga x 4
	ld a,(0c357h)		;31c7   ; la carga...
	add a,a			;31ca   ; ...x 4
	add a,a			;31cb
	ld hl,031e3h		;31cc   ; en la tabla
	call 0806bh		;31cf   ; -> carg2 suma_hl
	ld de,0c7eeh		;31d2   ; el dibujo del sprite 27
	ld b,004h		;31d5   ; cuatro
ac_uno:		; uno
	ld a,(hl)			;31d7   ; el dibujo
	ex de,hl			;31d8
	ld (hl),a			;31d9   ; al sprite
	ex de,hl			;31da
	inc hl			;31db
	inc de			;31dc   ; el siguiente
	inc de			;31dd
	inc de			;31de
	inc de			;31df
	djnz ac_uno		;31e0
	ret			;31e2

; ----------------------------------------------------------------------
; DATOS dibujos_aleron4: 8 x 4 dibujos para los sprites 27 a 30 (0x48, 0x4C y
;   0xFF: ninguno): se llenan de uno en uno con la carga
;   0x31e3..0x3203  (32 bytes)
DATA_dibujos_aleron4:
	defb 048h,0ffh,0ffh,0ffh,04ch,0ffh,0ffh,0ffh,04ch,048h,0ffh,0ffh,04ch,04ch,0ffh,0ffh	; 31e3  H...L...LH..LL..
	defb 04ch,04ch,048h,0ffh,04ch,04ch,04ch,0ffh,04ch,04ch,04ch,048h,04ch,04ch,04ch,04ch	; 31f3  LLH.LLL.LLLHLLLL

; ======================================================================
; CODIGO 0x3203..0x323b  (56 bytes)
; ======================================================================


aleron_fuera:		; los sprites 23 a 30 fuera de la vista
	ld hl,0c7dch		;3203   ; desde el 23...
	ld b,008h		;3206   ; ...ocho
	jp sprites_fuera_b		;3208
curva_carrera:		; la curva del motor para la carrera: los 128 bytes de 0x34EC + ((tipo x 2 + motor) x 4 + par) x 128 a 0xC200
	ld a,(0c351h)		;320b   ; el tipo...
	add a,a			;320e   ; ...x 2...
	ld hl,0c350h		;320f
	add a,(hl)			;3212   ; ...+ el motor...
	add a,a			;3213   ; ...x 4
	add a,a			;3214
	ld b,a			;3215
	ld a,(0c359h)		;3216   ; + el par
	add a,b			;3219
	ld l,000h		;321a   ; por 128...
	srl a		;321c
	rr l		;321e
	ld h,a			;3220   ; ...en HL
	ld de,034ech		;3221   ; desde 0x34EC
	add hl,de			;3224
	ld de,0c200h		;3225   ; a 0xC200...
	ld bc,00080h		;3228   ; ...128 bytes
	ldir		;322b
	ret			;322d
flecha_par:		; el sprite 3 en el par (tabla 0x323B)
	ld a,(0c359h)		;322e   ; el par
	ld hl,0323bh		;3231   ; su (y, x)
	call 08062h		;3234   ; -> carg2 palabra_tabla
	ld (0c78ch),hl		;3237   ; al sprite 3
	ret			;323a

; ----------------------------------------------------------------------
; DATOS flecha_pares: (y, x): y 0x3C, 0x35, 0x2C y 0x25 con x 0x7B
;   0x323b..0x3243  (8 bytes)
DATA_flecha_pares:
	defb 03ch,07bh,035h,07bh,02ch,07bh,025h,07bh	; 323b  <{5{,{%{

; ======================================================================
; CODIGO 0x3243..0x3259  (22 bytes)
; ======================================================================


curva:		; borra el cuadro y pinta la curva del par
	call borra_curva		;3243   ; borrado
	call pinta_curva		;3246   ; la curva
	ret			;3249
borra_curva:		; copia el fondo de (0x30, 0xB7) de la pagina 3 a (0x90, 0x20) de la 0: 0x61 x 0x30
	ld hl,030b7h		;324a   ; desde (0x30, 0xB7)...
	ld de,09020h		;324d   ; ...a (0x90, 0x20)...
	ld bc,06130h		;3250   ; ...0x61 x 0x30...
	ld a,003h		;3253   ; ...de la pagina 3 a la 0
	call 082afh		;3255   ; -> carg2 copia
	ret			;3258

; ----------------------------------------------------------------------
; DATOS ventanas: las ventanas de los ajustes (cuantas tiras; cada una 8
;   bytes: y, x de donde, alto, ancho, su pagina, y, x de destino, su pagina):
;   0x3259 ENGINE, 0x326A TIRES, 0x327B SUSPENSION, 0x3284 BRAKES, 0x3295
;   GEAR, 0x32A6 WING, 0x32AF TORQUE
;   0x3259..0x32b8  (95 bytes)
DATA_ventanas:
	defb 002h,000h,0a0h,050h,050h,002h,009h,060h,000h,050h,0a0h,050h,048h,002h,009h,0b0h	; 3259  ...PP..`.P.PH...
	defb 000h,002h,000h,000h,050h,04ch,002h,009h,0b4h,000h,000h,04ch,050h,04ch,002h,009h	; 3269  ....PL.....LPL..
	defb 000h,001h,001h,050h,000h,050h,098h,002h,009h,008h,001h,002h,0a0h,000h,050h,050h	; 3279  ...P.P........PP
	defb 002h,009h,060h,001h,0a0h,050h,050h,048h,002h,009h,0b0h,001h,002h,000h,000h,050h	; 3289  ..`..PPH.......P
	defb 04ch,003h,009h,0b4h,001h,000h,04ch,050h,04ch,003h,009h,000h,000h,001h,050h,000h	; 3299  L.....LPL.....P.
	defb 050h,098h,003h,009h,008h,000h,001h,0a0h,000h,050h,098h,003h,009h,060h,000h	; 32a9  P........P...`.

; ======================================================================
; CODIGO 0x32b8..0x32f2  (58 bytes)
; ======================================================================


pinta_curva:		; las rayas de la curva (tipo x 2 + motor) x 4 + par de la tabla 0x32F2: el primer punto y luego (y, x) hasta un 0xFF, en color 10
	ld a,(0c351h)		;32b8   ; el tipo...
	add a,a			;32bb   ; ...x 2...
	ld hl,0c350h		;32bc
	add a,(hl)			;32bf   ; ...+ el motor...
	add a,a			;32c0   ; ...x 4
	add a,a			;32c1
	ld b,a			;32c2
	ld a,(0c359h)		;32c3   ; + el par
	add a,b			;32c6
	ld hl,032f2h		;32c7   ; su lista
	call 08062h		;32ca   ; -> carg2 palabra_tabla
	ld e,(hl)			;32cd   ; E: y
	inc hl			;32ce
	ld d,(hl)			;32cf   ; D: x
	inc hl			;32d0
pc_raya:		; hasta el punto siguiente
	ld a,(hl)			;32d1   ; y
	ld c,a			;32d2
	inc a			;32d3   ; 0xFF: fin
	ret z			;32d4
	inc hl			;32d5
	ld b,(hl)			;32d6   ; x
	inc hl			;32d7
	push hl			;32d8
	ex de,hl			;32d9   ; desde el de antes...
	ld d,b			;32da   ; ...al nuevo
	ld e,c			;32db
	push de			;32dc
	push hl			;32dd
	call diferencia		;32de   ; dx y dy
	pop hl			;32e1
	ld a,00ah		;32e2   ; color 10
	call raya_libre		;32e4   ; la raya
	pop de			;32e7
	pop hl			;32e8
	jr pc_raya		;32e9
diferencia:		; B = D - H y C = E - L
	ld a,d			;32eb   ; dx
	sub h			;32ec
	ld b,a			;32ed
	ld a,e			;32ee   ; dy
	sub l			;32ef
	ld c,a			;32f0
	ret			;32f1

; ----------------------------------------------------------------------
; DATOS curvas: 16 punteros (tipo, motor y par) y las listas de puntos de cada
;   curva del par
;   0x32f2..0x34ec  (506 bytes)
DATA_curvas:
	defb 012h,033h,02dh,033h,046h,033h,061h,033h,080h,033h,09bh,033h,0b8h,033h,0d3h,033h	; 32f2  .3-3F3a3.3.3.3.3
	defb 0f4h,033h,013h,034h,034h,034h,057h,034h,07ch,034h,091h,034h,0ach,034h,0cbh,034h	; 3302  .3.444W4|4.4.4.4
	defb 045h,090h,045h,098h,043h,0a0h,03eh,0a8h,038h,0aeh,035h,0b1h,034h,0b4h,02bh,0cdh	; 3312  E.E.C.>.8.5.4.+.
	defb 02bh,0d2h,02ch,0d4h,02fh,0d8h,030h,0dbh,033h,0e1h,0ffh,046h,090h,046h,098h,045h	; 3322  +.,./.0.3..F.F.E
	defb 0a0h,041h,0a8h,03ah,0b0h,031h,0b9h,030h,0bah,029h,0cfh,029h,0d3h,02ch,0dah,02eh	; 3332  .A.:.1.0.).).,..
	defb 0dch,033h,0e2h,0ffh,046h,090h,046h,098h,045h,0a0h,043h,0a8h,03fh,0b0h,036h,0b8h	; 3342  .3..F.F.E.C.?.6.
	defb 02fh,0beh,02eh,0c0h,027h,0d0h,027h,0d4h,028h,0d7h,02ah,0dbh,033h,0e2h,0ffh,047h	; 3352  /...'.'.(.*.3..G
	defb 090h,047h,098h,046h,0a0h,045h,0a8h,042h,0b0h,03dh,0b8h,039h,0bbh,02ah,0c6h,027h	; 3362  .G.F.E.B.=.9.*.'
	defb 0cbh,025h,0d0h,025h,0d3h,026h,0d6h,029h,0dbh,02bh,0deh,033h,0e4h,0ffh,049h,090h	; 3372  .%.%.&.).+.3..I.
	defb 047h,098h,045h,0a0h,041h,0a8h,03ch,0b0h,037h,0b8h,034h,0c2h,032h,0c8h,02eh,0d0h	; 3382  G.E.A.<.7.4.2...
	defb 02ch,0d5h,02ch,0dch,02dh,0dfh,035h,0e9h,0ffh,04ah,090h,049h,098h,047h,0a0h,044h	; 3392  ,.,.-.5..J.I.G.D
	defb 0a8h,040h,0b0h,03ah,0b6h,038h,0bah,035h,0bch,033h,0c0h,02ah,0d8h,02ah,0dah,02bh	; 33a2  .@.:.8.5.3.*.*.+
	defb 0dch,02ch,0dfh,034h,0e9h,0ffh,04ah,090h,04ah,098h,049h,0a0h,047h,0a8h,044h,0b0h	; 33b2  .,.4..J.J.I.G.D.
	defb 03dh,0b8h,038h,0c0h,02fh,0cch,029h,0d8h,029h,0dbh,02ah,0dfh,02dh,0e3h,034h,0e9h	; 33c2  =.8./.).).*.-.4.
	defb 0ffh,04ah,090h,04ah,098h,049h,0a0h,048h,0a8h,046h,0b0h,043h,0b8h,03eh,0c0h,03ah	; 33d2  .J.J.I.H.F.C.>.:
	defb 0c4h,036h,0c8h,02ch,0d0h,028h,0d5h,027h,0d9h,028h,0ddh,029h,0dfh,02ch,0e4h,035h	; 33e2  .6.,.(.'.(.).,.5
	defb 0ebh,0ffh,04dh,090h,04dh,098h,04ch,0a0h,04ah,0a8h,048h,0b0h,044h,0b8h,03eh,0c0h	; 33f2  ..M.M.L.J.H.D.>.
	defb 036h,0c8h,035h,0cah,02fh,0d5h,02ah,0dfh,02ah,0e1h,02bh,0e4h,02eh,0e8h,033h,0edh	; 3402  6.5./.*.*.+...3.
	defb 0ffh,04dh,090h,04dh,098h,04ch,0a0h,04bh,0a8h,049h,0b0h,046h,0b8h,041h,0c0h,03ah	; 3412  .M.M.L.K.I.F.A.:
	defb 0c8h,033h,0d0h,030h,0d2h,02eh,0d5h,029h,0deh,028h,0e0h,028h,0e2h,029h,0e5h,02fh	; 3422  .3.0...).(.(.)./
	defb 0eah,0ffh,04dh,090h,04dh,098h,04ch,0a0h,04bh,0a8h,04ah,0b0h,047h,0b8h,044h,0c0h	; 3432  ..M.M.L.K.J.G.D.
	defb 03fh,0c8h,037h,0d0h,034h,0d3h,02ah,0d8h,027h,0dbh,025h,0e0h,024h,0e2h,024h,0e3h	; 3442  ?.7.4.*.'.%.$.$.
	defb 027h,0e7h,02eh,0eah,0ffh,04dh,090h,04dh,098h,04ch,0a0h,04bh,0a8h,04ah,0b0h,048h	; 3452  '....M.M.L.K.J.H
	defb 0b8h,046h,0c0h,042h,0c8h,03fh,0cch,03ah,0d1h,02fh,0d8h,028h,0dbh,025h,0deh,023h	; 3462  .F.B.?.:./.(.%.#
	defb 0e2h,023h,0e3h,024h,0e7h,028h,0eah,031h,0eeh,0ffh,04dh,090h,04dh,098h,04bh,0a0h	; 3472  .#.$.(.1..M.M.K.
	defb 048h,0a8h,044h,0b0h,036h,0c0h,02ch,0dch,02ch,0e0h,02eh,0e4h,035h,0ebh,0ffh,04dh	; 3482  H.D.6.,.,...5..M
	defb 090h,04dh,098h,04ch,0a0h,04ah,0a8h,046h,0b0h,041h,0b8h,038h,0c4h,030h,0cch,02fh	; 3492  .M.L.J.F.A.8.0./
	defb 0cfh,02ah,0ddh,02ah,0dfh,02bh,0e3h,033h,0e9h,0ffh,04dh,090h,04dh,098h,04ch,0a0h	; 34a2  .*.*.+.3..M.M.L.
	defb 04ah,0a8h,048h,0b0h,045h,0b8h,040h,0c0h,03ah,0c8h,037h,0cah,02dh,0d5h,02ah,0d8h	; 34b2  J.H.E.@.:.7.-.*.
	defb 028h,0ddh,029h,0e1h,02ch,0e6h,033h,0ebh,0ffh,04dh,090h,04dh,098h,04ch,0a0h,04ch	; 34c2  (.).,.3..M.M.L.L
	defb 0a8h,04ah,0b0h,048h,0b8h,045h,0c0h,03fh,0c8h,038h,0d0h,032h,0d4h,028h,0dbh,026h	; 34d2  .J.H.E.?.8.2.(.&
	defb 0deh,026h,0e1h,028h,0e4h,02bh,0e7h,033h,0eah,0ffh	; 34e2  .&.(.+.3..

; ----------------------------------------------------------------------
; DATOS tablas_par: 16 tablas de 128 bytes: la curva del motor que se lleva la
;   carrera (0xC200)
;   0x34ec..0x3cec  (2048 bytes)
DATA_tablas_par:
	defb 07eh,07eh,080h,080h,082h,082h,084h,084h,086h,086h,086h,086h,08ah,08ah,08ah,08eh	; 34ec  ~~..............
	defb 08eh,092h,096h,09ah,09eh,09eh,09eh,09eh,0aeh,0aeh,0aeh,0ach,0aah,0a8h,0a6h,0a6h	; 34fc  ................
	defb 0a6h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ach,0ach,0ach,0ach,0aeh,0aeh,0aeh,0aeh	; 350c  ................
	defb 0aeh,0aeh,0b0h,0b0h,0b0h,0b2h,0b2h,0b2h,0b4h,0b4h,0b6h,0b6h,0bah,0bah,0bch,0bch	; 351c  ................
	defb 0c0h,0c0h,0c6h,0cch,0cch,0d0h,0d0h,0d0h,0cah,0c6h,0c2h,0c0h,0beh,0beh,0b6h,0aeh	; 352c  ................
	defb 0aah,0a6h,0a2h,09eh,09eh,09eh,09eh,09eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 353c  ................
	defb 096h,096h,096h,096h,092h,08eh,08eh,08eh,07eh,07eh,07eh,07eh,05eh,05eh,05eh,05eh	; 354c  ........~~~~^^^^
	defb 03eh,03eh,03eh,02eh,02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 355c  >>>.............
	defb 076h,076h,076h,076h,076h,078h,07ah,07eh,080h,080h,080h,080h,082h,082h,082h,082h	; 356c  vvvvvxz~........
	defb 084h,084h,084h,084h,086h,086h,086h,086h,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 357c  ................
	defb 09eh,09eh,09eh,09eh,0a2h,0a6h,0a6h,0aah,0aah,0aeh,0aeh,0b2h,0b2h,0b6h,0bah,0bah	; 358c  ................
	defb 0bah,0bah,0bah,0bch,0beh,0c0h,0c2h,0c4h,0c6h,0c8h,0cah,0cch,0ceh,0d0h,0d2h,0d4h	; 359c  ................
	defb 0d6h,0d6h,0d6h,0d6h,0d8h,0d6h,0d6h,0d6h,0d4h,0ceh,0c6h,0c2h,0beh,0b6h,0b2h,0aeh	; 35ac  ................
	defb 0aeh,0aah,0c6h,0a6h,0a2h,0a0h,09eh,096h,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 35bc  ................
	defb 08eh,08eh,08eh,086h,086h,086h,07eh,086h,086h,07eh,07eh,07eh,07eh,07eh,06eh,06eh	; 35cc  ......~..~~~~~nn
	defb 05eh,05eh,05eh,03eh,03eh,03eh,02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh	; 35dc  ^^^>>>..........
	defb 06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; 35ec  nnnnnnnnnnnnnnnn
	defb 070h,071h,072h,073h,074h,075h,076h,077h,078h,079h,079h,07bh,07ch,07dh,07eh,07eh	; 35fc  pqrstuvwxyy{|}~~
	defb 07fh,080h,081h,082h,083h,084h,085h,086h,087h,088h,089h,08ah,08eh,092h,096h,09ah	; 360c  ................
	defb 09eh,0a2h,0a6h,0aah,0aeh,0b2h,0b6h,0bah,0beh,0c2h,0c6h,0c6h,0c6h,0cah,0ceh,0ceh	; 361c  ................
	defb 0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0dah,0d6h,0d2h,0ceh,0c6h,0c2h,0beh,0beh	; 362c  ................
	defb 0bah,0b6h,0b2h,0aeh,0aah,0a6h,0a2h,09eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 363c  ................
	defb 07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; 364c  ~~~~~~~~nnnnnnnn
	defb 05eh,05eh,05eh,03eh,03eh,03eh,02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh	; 365c  ^^^>>>..........
	defb 066h,066h,066h,066h,066h,06ah,06ah,06ch,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; 366c  fffffjjlnnnnnnnn
	defb 070h,070h,070h,072h,072h,074h,074h,074h,076h,076h,076h,076h,078h,078h,07ah,07ah	; 367c  ppprrtttvvvvxxzz
	defb 07eh,07eh,080h,080h,080h,082h,082h,082h,082h,082h,082h,086h,086h,086h,086h,08ah	; 368c  ~~..............
	defb 08ah,08eh,092h,096h,09ah,09eh,0a6h,0aah,0b2h,0bah,0c2h,0c6h,0cah,0d2h,0d6h,0dah	; 369c  ................
	defb 0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0c2h,0c2h,0c1h,0c0h,0bfh	; 36ac  ................
	defb 0beh,0b6h,0b6h,0aeh,0aah,0a6h,0a6h,09eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 36bc  ................
	defb 08eh,08eh,08eh,08eh,08eh,08eh,000h,08eh,08eh,08eh,08eh,08eh,07eh,07eh,06eh,06eh	; 36cc  ............~~nn
	defb 05eh,05eh,05eh,03eh,03eh,03eh,02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh	; 36dc  ^^^>>>..........
	defb 06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,072h,072h,072h,075h,07ah,07ah,07ah,07eh	; 36ec  nnnnnnnnrrruzzz~
	defb 07eh,080h,080h,082h,082h,086h,086h,08ah,08eh,090h,092h,094h,096h,098h,09ah,09ch	; 36fc  ~...............
	defb 09eh,0a0h,0a2h,0a4h,0a6h,0a8h,0aah,0ach,0aeh,0b0h,0b2h,0b4h,0b6h,0b8h,0bah,0bch	; 370c  ................
	defb 0beh,0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh	; 371c  ................
	defb 0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d6h,0d6h,0d6h,0ceh,0c6h,0c6h,0beh	; 372c  ................
	defb 0beh,0beh,0bah,0b6h,0b2h,0aeh,0aeh,0aah,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 373c  ................
	defb 08eh,08eh,08eh,07eh,086h,086h,086h,07eh,07eh,07eh,07eh,07eh,05eh,05eh,05eh,05eh	; 374c  ...~...~~~~~^^^^
	defb 03eh,03eh,03eh,02eh,02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 375c  >>>.............
	defb 06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; 376c  jjjjjjjjnnnnnnnn
	defb 070h,070h,072h,072h,072h,070h,070h,076h,076h,076h,076h,076h,078h,078h,07ah,07ah	; 377c  pprrrppvvvvvxxzz
	defb 07eh,080h,082h,087h,086h,088h,08ah,08ch,08eh,090h,092h,094h,096h,09ah,09ch,09eh	; 378c  ~...............
	defb 0a0h,0a2h,0a4h,0a6h,0a8h,0aah,0ach,0aeh,0b2h,0b6h,0bah,0beh,0c2h,0c6h,0cah,0ceh	; 379c  ................
	defb 0ceh,0d0h,0d2h,0d4h,0d6h,0d8h,0dah,0dch,0deh,0deh,0deh,0deh,0d6h,0d6h,0ceh,0ceh	; 37ac  ................
	defb 0cah,0c6h,0c2h,0beh,0b6h,0b2h,0aeh,0aeh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 37bc  ................
	defb 08eh,08eh,08eh,08eh,086h,086h,086h,086h,086h,086h,086h,07eh,05eh,05eh,05eh,05eh	; 37cc  ...........~^^^^
	defb 03eh,03eh,03eh,02eh,02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 37dc  >>>.............
	defb 066h,066h,066h,066h,066h,066h,066h,066h,068h,068h,068h,068h,068h,068h,068h,068h	; 37ec  ffffffffhhhhhhhh
	defb 06ah,06ah,072h,072h,072h,06ah,06ah,076h,06ch,06ch,06ch,06ch,06eh,06eh,06eh,06eh	; 37fc  jjrrrjjvllllnnnn
	defb 06eh,070h,072h,074h,076h,078h,07ah,07ch,07eh,080h,082h,084h,086h,088h,08ah,0ach	; 380c  nprtvxz|~.......
	defb 08eh,090h,092h,094h,096h,098h,09ah,09ch,09eh,0a2h,0a6h,0aah,0aeh,0b2h,0b6h,0bah	; 381c  ................
	defb 0beh,0c2h,0c6h,0cah,0ceh,0d2h,0d6h,0dah,0deh,0e2h,0e6h,0e6h,0e6h,0deh,0deh,0d6h	; 382c  ................
	defb 0ceh,0c6h,0beh,0b6h,0aeh,0a6h,09eh,096h,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 383c  ................
	defb 08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,07eh,07eh,07eh,05eh,05eh,05eh,05eh	; 384c  .........~~~^^^^
	defb 03eh,03eh,03eh,02eh,02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 385c  >>>.............
	defb 062h,062h,062h,062h,062h,062h,062h,062h,066h,066h,066h,066h,066h,066h,066h,066h	; 386c  bbbbbbbbffffffff
	defb 068h,068h,068h,068h,068h,068h,068h,068h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah	; 387c  hhhhhhhhjjjjjjjj
	defb 06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06eh,070h,072h,074h,076h,078h,07ah,07ch	; 388c  llllllllnprtvxz|
	defb 07eh,080h,082h,084h,086h,088h,08ah,08ch,08eh,090h,092h,094h,096h,09eh,0a6h,0aeh	; 389c  ~...............
	defb 0b6h,0beh,0c6h,0ceh,0d6h,0deh,0e2h,0e2h,0e2h,0e6h,0e6h,0e6h,0e6h,0deh,0deh,0d6h	; 38ac  ................
	defb 0d2h,0ceh,0c6h,0c2h,0beh,0b6h,0aeh,0aeh,0aah,0a6h,0a2h,0a0h,09eh,08eh,08eh,08eh	; 38bc  ................
	defb 08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,07eh,07eh,06eh,05eh,05eh,05eh,05eh	; 38cc  .........~~n^^^^
	defb 03eh,03eh,03eh,02eh,02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 38dc  >>>.............
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 38ec  @@@@@@@@@@@@@@@@
	defb 040h,040h,042h,042h,044h,044h,046h,046h,048h,048h,04ah,04ah,04ch,04ch,04eh,04eh	; 38fc  @@BBDDFFHHJJLLNN
	defb 050h,052h,054h,056h,058h,05ah,05ch,05eh,060h,062h,064h,066h,068h,06ah,06ch,06eh	; 390c  PRTVXZ\^`bdfhjln
	defb 070h,072h,074h,076h,078h,07ah,07ch,07eh,080h,082h,084h,08ch,090h,098h,0a0h,0a8h	; 391c  prtvxz|~........
	defb 0b0h,0b4h,0b8h,0bch,0c0h,0c4h,0c8h,0cch,0e0h,0e4h,0e8h,0ech,0f0h,0f0h,0f0h,0f0h	; 392c  ................
	defb 0e8h,0e8h,0e4h,0e0h,0b8h,0b0h,0a8h,0a0h,090h,090h,090h,090h,090h,090h,090h,090h	; 393c  ................
	defb 090h,090h,090h,088h,080h,080h,080h,080h,070h,070h,070h,070h,070h,070h,060h,060h	; 394c  ........pppppp``
	defb 040h,040h,040h,030h,030h,030h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 395c  @@@000  ........
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 396c  8888888888888888
	defb 038h,039h,03ah,03bh,03ch,03dh,03eh,03fh,040h,041h,043h,044h,045h,046h,047h,048h	; 397c  89:.<=>?@ACDEFGH
	defb 048h,04ah,04ch,040h,042h,044h,048h,04eh,050h,052h,054h,056h,058h,05ah,05ch,05eh	; 398c  HJL@BDHNPRTVXZ\^
	defb 060h,061h,062h,063h,064h,065h,070h,074h,078h,07ch,080h,088h,090h,098h,0a0h,0a8h	; 399c  `abcdeptx|......
	defb 0b0h,0b8h,0c0h,0c8h,0d0h,0d4h,0d8h,0dch,0e0h,0e8h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 39ac  ................
	defb 0f0h,0f0h,0e8h,0e8h,0e4h,0e0h,0d8h,0c0h,0b4h,0a0h,090h,090h,090h,090h,090h,090h	; 39bc  ................
	defb 090h,08ch,088h,084h,080h,080h,080h,078h,070h,070h,070h,070h,070h,070h,060h,060h	; 39cc  .......xpppppp``
	defb 040h,040h,040h,030h,030h,030h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 39dc  @@@000  ........
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 39ec  8888888888888888
	defb 038h,038h,038h,038h,038h,038h,038h,038h,040h,041h,042h,043h,044h,044h,046h,047h	; 39fc  88888888@ABCDDFG
	defb 048h,049h,04ah,04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,055h,057h	; 3a0c  HIJKLMNOPQRSTUUW
	defb 058h,05ah,05ch,05eh,060h,062h,064h,066h,070h,074h,078h,07ch,080h,084h,088h,08ch	; 3a1c  XZ\^`bdfptx|....
	defb 090h,094h,098h,09ch,0a0h,0a8h,0b0h,0b8h,0c0h,0c8h,0d0h,0e0h,0f0h,0f8h,0f8h,0ffh	; 3a2c  ................
	defb 0ffh,0ffh,0f8h,0f8h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,090h,090h,090h,090h,090h	; 3a3c  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,070h,070h,070h,060h,060h	; 3a4c  ........pppppp``
	defb 040h,040h,040h,030h,030h,030h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 3a5c  @@@000  ........
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 3a6c  8888888888888888
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 3a7c  8888888888888888
	defb 039h,03ah,03bh,03ch,03dh,03eh,03fh,040h,040h,041h,042h,043h,044h,045h,046h,047h	; 3a8c  9:.<=>?@@ABCDEFG
	defb 048h,04ah,04ch,04eh,050h,052h,054h,058h,060h,064h,06ah,070h,074h,078h,07ch,07eh	; 3a9c  HJLNPRTX`djptx|~
	defb 080h,084h,088h,090h,098h,0a0h,0a8h,0b0h,0c0h,0c8h,0d8h,0d8h,0e0h,0e8h,0f0h,0ffh	; 3aac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0d8h,0d0h,0c0h,0b0h,0a0h,0a0h,090h,088h,088h	; 3abc  ................
	defb 080h,080h,080h,078h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,060h,060h	; 3acc  ...xpppppppppp``
	defb 040h,040h,040h,030h,030h,030h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 3adc  @@@000  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h,042h,044h,044h,046h,04ch,04ch,04ch,04eh	; 3aec  @@@@@@@@BDDFLLLN
	defb 050h,050h,052h,052h,054h,054h,056h,056h,058h,058h,05ah,05ah,05ch,05ch,05eh,05eh	; 3afc  PPRRTTVVXXZZ\\^^
	defb 060h,060h,062h,062h,064h,064h,066h,066h,068h,06ah,06ch,06eh,070h,072h,074h,076h	; 3b0c  ``bbddffhjlnprtv
	defb 078h,07ch,080h,084h,086h,088h,08ch,090h,098h,0a0h,0a2h,0a4h,0a6h,0a4h,0a8h,0ach	; 3b1c  x|..............
	defb 0b0h,0cch,0d0h,0d2h,0d4h,0d6h,0d8h,0dah,0dch,0deh,0e0h,0e0h,0e0h,0e0h,0deh,0deh	; 3b2c  ................
	defb 0deh,0dch,0dch,0d8h,0d4h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,090h,090h	; 3b3c  ................
	defb 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,080h,080h,060h,060h,060h,060h	; 3b4c  ............````
	defb 040h,040h,040h,030h,030h,030h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 3b5c  @@@000  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 3b6c  @@@@@@@@@@@@@@@@
	defb 042h,042h,044h,044h,048h,048h,04ah,04ah,04ch,04ch,04eh,04eh,070h,070h,072h,072h	; 3b7c  BBDDHHJJLLNNpprr
	defb 054h,054h,056h,056h,058h,058h,05ah,05ah,05ch,05ch,05eh,05eh,060h,060h,062h,062h	; 3b8c  TTVVXXZZ\\^^``bb
	defb 064h,068h,070h,078h,07ch,080h,082h,083h,084h,086h,088h,090h,098h,0a0h,0a0h,0a8h	; 3b9c  dhpx|...........
	defb 0a8h,0a8h,0b0h,0c0h,0c8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e0h	; 3bac  ................
	defb 0d8h,0d0h,0d0h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,090h,090h,090h,090h,090h,090h	; 3bbc  ................
	defb 090h,090h,090h,090h,090h,090h,088h,088h,080h,080h,080h,080h,060h,060h,060h,060h	; 3bcc  ............````
	defb 040h,040h,040h,030h,030h,030h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 3bdc  @@@000  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 3bec  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,042h,043h,044h,045h,046h,047h,048h,049h	; 3bfc  @@@@@@@@BCDEFGHI
	defb 04ah,04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h	; 3c0c  JKLMNOPQRSTUVWXY
	defb 05ah,05bh,05ch,05dh,05eh,05fh,060h,062h,070h,074h,07ch,080h,088h,090h,090h,0a0h	; 3c1c  Z[\]^_`bpt|.....
	defb 0a0h,0a0h,0a0h,0a0h,0a8h,0b0h,0c8h,0d0h,0e0h,0e8h,0e8h,0f0h,0f0h,0f0h,0f0h,0f0h	; 3c2c  ................
	defb 0e8h,0e8h,0e8h,0e8h,0e0h,0d8h,0d0h,0c0h,0b0h,0a0h,090h,090h,090h,090h,090h,090h	; 3c3c  ................
	defb 090h,090h,090h,090h,090h,090h,090h,090h,088h,088h,088h,080h,060h,060h,060h,060h	; 3c4c  ............````
	defb 040h,040h,040h,030h,030h,030h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 3c5c  @@@000  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 3c6c  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 3c7c  @@@@@@@@@@@@@@@@
	defb 042h,042h,044h,044h,046h,046h,048h,048h,04ah,04ah,04ch,04ch,04eh,04eh,050h,050h	; 3c8c  BBDDFFHHJJLLNNPP
	defb 060h,060h,060h,060h,060h,060h,068h,070h,080h,080h,088h,088h,090h,090h,0a0h,0a0h	; 3c9c  ``````hp........
	defb 0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 3cac  ................
	defb 0f8h,0f0h,0f0h,0e8h,0e4h,0e0h,0d8h,0d0h,0b8h,0b0h,090h,090h,090h,090h,090h,090h	; 3cbc  ................
	defb 088h,088h,080h,080h,078h,078h,070h,078h,078h,070h,070h,070h,060h,060h,060h,060h	; 3ccc  ....xxpxxppp````
	defb 040h,040h,040h,030h,030h,030h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 3cdc  @@@000  ........

; ======================================================================
; CODIGO 0x3cec..0x3e3c  (336 bytes)
; ======================================================================


ventana:		; abre la ventana IX: guarda lo que tapa y la cuenta a 10 pasos de 8 lineas
	ld (0c330h),ix		;3cec   ; la ventana
	call guarda_fondo		;3cf0   ; guarda el fondo
ventana_cuenta:		; 10 pasos desde la linea 0
	ld a,00ah		;3cf3   ; 10 pasos
	ld (0c333h),a		;3cf5
	xor a			;3cf8   ; desde 0
	ld (0c332h),a		;3cf9
	ret			;3cfc
ventana_abre:		; un paso: las 8 lineas siguientes de cada tira a su sitio
	ld ix,(0c330h)		;3cfd   ; la ventana
	call tiras_abre		;3d01   ; 8 lineas
ventana_sig:		; 8 lineas mas; 0xC312 = 1 en el ultimo paso
	ld hl,(0c332h)		;3d04   ; la linea...
	ld de,00008h		;3d07   ; ...+ 8
	add hl,de			;3d0a
	ld (0c332h),hl		;3d0b
	ld hl,0c333h		;3d0e   ; un paso menos
	dec (hl)			;3d11
	jr nz,vs_sigue		;3d12
	ld a,001h		;3d14   ; acabada
	ld (0c312h),a		;3d16
	ret			;3d19
vs_sigue:		; 0xC312 = 0
	xor a			;3d1a
	ld (0c312h),a		;3d1b
	ret			;3d1e
ventana_cierra:		; las flechas de los ajustes fuera y la cuenta otra vez
	call flechas_ajuste		;3d1f   ; las flechas fuera
	jr ventana_cuenta		;3d22   ; la cuenta
flechas_ajuste:		; los sprites 3, 4 y 31 fuera de la vista
	ld a,0e0h		;3d24   ; y 0xE0...
	ld (0c78ch),a		;3d26   ; ...el 3...
	ld (0c790h),a		;3d29   ; ...el 4...
	ld (0c7fch),a		;3d2c   ; ...y el 31
	ret			;3d2f
ventana_borra:		; un paso de cerrar: 8 lineas de lo guardado vuelven a su sitio
	xor a			;3d30   ; desde la primera tira
	ld (0c334h),a		;3d31
	ld ix,(0c330h)		;3d34   ; la ventana
	call tiras_borra		;3d38   ; 8 lineas
	jr ventana_sig		;3d3b
guarda_fondo:		; lo que tapa cada tira se copia a la pagina 1 en y = 0x60, una tira detras de otra (0xC334 = la x)
	xor a			;3d3d   ; x 0
	ld (0c334h),a		;3d3e
	ld b,(ix+000h)		;3d41   ; cuantas tiras
	inc ix		;3d44
gf_una:		; una
	push ix		;3d46
	push bc			;3d48
	ld l,(ix+005h)		;3d49   ; y...
	ld h,(ix+006h)		;3d4c   ; ...x de destino
	ld e,060h		;3d4f   ; a y 0x60...
	ld a,(0c334h)		;3d51   ; ...y la x...
	add a,000h		;3d54
	ld d,a			;3d56   ; ...que toque
	ld c,(ix+002h)		;3d57   ; alto
	ld b,(ix+003h)		;3d5a   ; ancho
	ld a,b			;3d5d   ; la x de la siguiente
	ld (0c334h),a		;3d5e
	ld a,(ix+007h)		;3d61   ; su pagina...
	or 004h		;3d64   ; ...a la 1
	call 082afh		;3d66   ; -> carg2 copia | copia
	pop bc			;3d69
	pop ix		;3d6a
	ld de,00008h		;3d6c   ; 8 bytes...
	add ix,de		;3d6f   ; ...la siguiente
	djnz gf_una		;3d71
	ret			;3d73
tiras_abre:		; cada tira: 8 lineas desde la linea 0xC332, de su sitio de origen al de destino
	ld b,(ix+000h)		;3d74   ; cuantas
	inc ix		;3d77
ta_una:		; una
	push ix		;3d79
	push bc			;3d7b
	ld a,(0c332h)		;3d7c   ; la linea...
	add a,(ix+000h)		;3d7f   ; ...+ y de donde
	ld l,a			;3d82
	ld h,(ix+001h)		;3d83   ; x de donde
	ld a,(0c332h)		;3d86   ; la linea...
	add a,(ix+005h)		;3d89   ; ...+ y de destino
	ld e,a			;3d8c
	ld d,(ix+006h)		;3d8d   ; x de destino
	ld c,008h		;3d90   ; 8 lineas
	ld b,(ix+003h)		;3d92   ; ancho
	ld a,(ix+007h)		;3d95   ; las paginas...
	add a,a			;3d98
	add a,a			;3d99
	or (ix+004h)		;3d9a   ; ...destino y origen
	call 082afh		;3d9d   ; -> carg2 copia | copia
	pop bc			;3da0
	pop ix		;3da1
	ld de,00008h		;3da3   ; 8 bytes...
	add ix,de		;3da6   ; ...la siguiente
	djnz ta_una		;3da8
	ret			;3daa
tiras_borra:		; cada tira: 8 lineas de lo guardado en la pagina 1 vuelven a su sitio
	ld b,(ix+000h)		;3dab   ; cuantas
	inc ix		;3dae
L_3DB0:
	push ix		;3db0
	push bc			;3db2
	ld a,(0c332h)		;3db3   ; la linea...
	add a,060h		;3db6   ; ...+ 0x60
	ld l,a			;3db8
	ld a,(0c334h)		;3db9   ; la x...
	add a,000h		;3dbc
	ld h,a			;3dbe   ; ...que toque
	ld a,(0c332h)		;3dbf   ; la linea...
	add a,(ix+005h)		;3dc2   ; ...+ y de destino
	ld e,a			;3dc5
	ld d,(ix+006h)		;3dc6   ; x de destino
	ld c,008h		;3dc9   ; 8 lineas
	ld b,(ix+003h)		;3dcb   ; ancho
	ld a,b			;3dce   ; la x de la siguiente
	ld (0c334h),a		;3dcf
	ld a,(ix+007h)		;3dd2   ; su pagina...
	add a,a			;3dd5
	add a,a			;3dd6
	or 001h		;3dd7   ; ...desde la 1
	call 082afh		;3dd9   ; -> carg2 copia
	pop bc			;3ddc
	pop ix		;3ddd
	ld de,00008h		;3ddf
	add ix,de		;3de2
	djnz L_3DB0		;3de4
	ret			;3de6
copias:		; B copias de 7 bytes desde IX (y, x de donde; y, x de destino; alto, ancho; paginas)
	ld b,(ix+000h)		;3de7   ; cuantas copias
	inc ix		;3dea
copia_sig:		; una copia
	push ix		;3dec
	push bc			;3dee
	ld l,(ix+000h)		;3def   ; L = SY, H = SX
	ld h,(ix+001h)		;3df2
	ld e,(ix+002h)		;3df5   ; E = DY, D = DX
	ld d,(ix+003h)		;3df8
	ld c,(ix+004h)		;3dfb   ; C = alto, B = ancho
	ld b,(ix+005h)		;3dfe
	ld a,(ix+006h)		;3e01   ; las paginas
	call 082afh		;3e04   ; -> carg2 copia | copia
	pop bc			;3e07
	pop ix		;3e08
	ld de,00007h		;3e0a   ; 7 bytes por copia
	add ix,de		;3e0d
	djnz copia_sig		;3e0f   ; las n
	ret			;3e11
arriba_abajo:		; A - 1 con arriba y A + 1 con abajo (lo recien pulsado de 0xC304)
	ld b,a			;3e12   ; el valor
	ld a,(0c304h)		;3e13   ; el mando
L_3E16:
	rra			;3e16   ; arriba?
	jr nc,L_3E1A		;3e17
	dec b			;3e19   ; menos 1
L_3E1A:
	rra			;3e1a   ; abajo?
	jr nc,L_3E1E		;3e1b
	inc b			;3e1d   ; mas 1
L_3E1E:
	ld a,b			;3e1e
	ret			;3e1f
abajo_arriba:		; al reves: A + 1 con arriba y A - 1 con abajo
	ld b,a			;3e20   ; el valor
	ld a,(0c304h)		;3e21   ; el mando
	rra			;3e24   ; arriba?
	jr nc,L_3E28		;3e25
	inc b			;3e27   ; mas 1
L_3E28:
	rra			;3e28   ; abajo?
	jr nc,L_3E2C		;3e29
	dec b			;3e2b   ; menos 1
L_3E2C:
	ld a,b			;3e2c
	ret			;3e2d
izq_der:		; A - 1 con la izquierda y A + 1 con la derecha
	ld b,a			;3e2e   ; el valor
	ld a,(0c304h)		;3e2f   ; el mando
	rra			;3e32   ; sin arriba...
	rra			;3e33   ; ...ni abajo
	jr L_3E16		;3e34
izq_der_1:		; izq_der en 0 o 1
	call izq_der		;3e36
	and 001h		;3e39
	ret			;3e3b

; ----------------------------------------------------------------------
; DATOS otras_mando: 40 bytes de codigo al que no salta nada del trazado: dos
;   rutinas mas de 0 y 1 con arriba / abajo
;   0x3e3c..0x3e64  (40 bytes)
DATA_otras_mando:
	defb 047h,03ah,004h,0c3h,01fh,0dch,04ah,03eh,01fh,0dch,04dh,03eh,078h,0c9h,006h,001h	; 3e3c  G:....J>..M>x...
	defb 0c9h,006h,000h,0c9h,047h,03ah,004h,0c3h,01fh,0dch,05eh,03eh,01fh,0dch,061h,03eh	; 3e4c  ....G:....^>..a>
	defb 078h,0c9h,006h,000h,0c9h,006h,001h,0c9h	; 3e5c  x.......

; ======================================================================
; CODIGO 0x3e64..0x3e79  (21 bytes)
; ======================================================================


arriba_abajo_1:		; arriba_abajo en 0 o 1
	call arriba_abajo		;3e64
	and 001h		;3e67
	ret			;3e69
izq_der_07:		; izq_der sin bajar de 0 ni pasar de 7
	call izq_der		;3e6a   ; izquierda o derecha
	and a			;3e6d   ; menos de 0?
	jp p,L_3E72		;3e6e
	xor a			;3e71   ; 0
L_3E72:
	cp 007h		;3e72   ; mas de 7?
	jr c,L_3E78		;3e74
	ld a,007h		;3e76   ; 7
L_3E78:
	ret			;3e78

; ----------------------------------------------------------------------
; DATOS otras_mando2: 20 bytes de codigo al que no salta nada del trazado:
;   arriba_abajo de 0 a 7 y de 0 a 2, sin dar la vuelta
;   0x3e79..0x3e8d  (20 bytes)
DATA_otras_mando2:
	defb 0cdh,012h,03eh,018h,0efh,0cdh,012h,03eh,0a7h,0f2h,086h,03eh,0afh,0feh,002h,038h	; 3e79  ..>....>...>...8
	defb 002h,03eh,002h,0c9h	; 3e89

; ======================================================================
; CODIGO 0x3e8d..0x3e9c  (15 bytes)
; ======================================================================


arriba_abajo_3:		; arriba_abajo dando la vuelta en 3 (0, 1, 2)
	call arriba_abajo		;3e8d   ; arriba o abajo
	and a			;3e90   ; menos de 0?
	jp p,L_3E96		;3e91
	ld a,002h		;3e94   ; al 2
L_3E96:
	cp 003h		;3e96   ; pasado?
	jr c,L_3E9B		;3e98
	xor a			;3e9a   ; al 0
L_3E9B:
	ret			;3e9b

; ----------------------------------------------------------------------
; DATOS otras_mando3: 15 bytes de codigo al que no salta nada del trazado:
;   arriba_abajo de 0 a 3, sin dar la vuelta
;   0x3e9c..0x3eab  (15 bytes)
DATA_otras_mando3:
	defb 0cdh,012h,03eh,0a7h,0f2h,0a4h,03eh,0afh,0feh,003h,038h,002h,03eh,003h,0c9h	; 3e9c  ..>...>...8.>..

; ======================================================================
; CODIGO 0x3eab..0x3eb1  (6 bytes)
; ======================================================================


arriba_abajo_4:		; arriba_abajo dando la vuelta en 4
	call arriba_abajo		;3eab
	and 003h		;3eae
	ret			;3eb0

; ----------------------------------------------------------------------
; DATOS otras_mando4: 5 bytes de codigo al que no salta nada del trazado:
;   abajo_arriba de 0 a 3
;   0x3eb1..0x3eb6  (5 bytes)
DATA_otras_mando4:
	defb 0cdh,020h,03eh,018h,0e9h	; 3eb1

; ======================================================================
; CODIGO 0x3eb6..0x3ebc  (6 bytes)
; ======================================================================


abajo_arriba_4:		; abajo_arriba dando la vuelta en 4
	call abajo_arriba		;3eb6
	and 003h		;3eb9
	ret			;3ebb

; ----------------------------------------------------------------------
; DATOS otras_mando5: 22 bytes de codigo al que no salta nada del trazado:
;   otra rutina de 0 y 1 con izquierda / derecha
;   0x3ebc..0x3ed2  (22 bytes)
DATA_otras_mando5:
	defb 047h,03ah,004h,0c3h,01fh,01fh,01fh,0dch,0cfh,03eh,01fh,0dch,0cch,03eh,078h,0c9h	; 3ebc  G:.......>...>x.
	defb 006h,000h,0c9h,006h,001h,0c9h	; 3ecc

; ======================================================================
; CODIGO 0x3ed2..0x3ee1  (15 bytes)
; ======================================================================


izq_der_09:		; izq_der sin bajar de 0 ni pasar de 9
	call izq_der		;3ed2   ; izquierda o derecha
	and a			;3ed5   ; menos de 0?
	jp p,L_3EDA		;3ed6
	xor a			;3ed9   ; 0
L_3EDA:
	cp 009h		;3eda   ; mas de 9?
	jr c,L_3EE0		;3edc
	ld a,009h		;3ede   ; 9
L_3EE0:
	ret			;3ee0

; ----------------------------------------------------------------------
; DATOS relleno_final: 287 bytes a 0 hasta el final del modulo
;   0x3ee1..0x4000  (287 bytes)
DATA_relleno_final:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ee1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ef1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fa1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fe1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ff1  ...............
