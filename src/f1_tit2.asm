; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - tit2 (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ======================================================================
; CODIGO 0x0200..0x0210  (16 bytes)
; ======================================================================


titulo:		; la pantalla de titulo del Game Disk A: el cargador la llama cada cuadro; ocho pasos (0xC00F) de la tabla 0x0210 y, desde el paso 1, el mando al volver
	ld hl,00220h		;0200   ; el mando, para luego
	ld a,(0c00fh)		;0203   ; en el paso 0...
	and a			;0206
	jr z,por_paso		;0207   ; ...no se mira
	push hl			;0209   ; a la vuelta del paso
por_paso:		; el paso
	ld a,(0c00fh)		;020a
	call 08075h		;020d   ; -> carg2 despacha | a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pasos: 0 = carga, 1 = la musica, 2 = el texto, 3 = espera y al
;   dibujo, 4 = espera, 5 = el texto, 6 = espera y a la escena, 7 = la escena
;   0x0210..0x0220  (16 bytes)
DATA_tabla_pasos:
	defb 059h,002h,077h,002h,07eh,002h,08dh,002h,0a0h,002h,0ach,002h,0b8h,002h,0cbh,002h	; 0210  Y.w.~...........

; ======================================================================
; CODIGO 0x0220..0x0334  (276 bytes)
; ======================================================================


mira_mando:		; una pulsacion nueva: con un disparo (o el espacio) en el paso 3 (el texto PUSH SPACE KEY) arranca el juego; cualquier otra, vuelta al texto
	call 08b50h		;0220   ; -> carg2 lee_mando | el mando
	ld hl,0c00ch		;0223   ; 0xC00C actual, 0xC00B recien pulsado
	call 08afbh		;0226   ; -> carg2 flancos | flancos
	or a			;0229   ; nada nuevo
	ret z			;022a
	ld hl,0c004h		;022b   ; 0xC004 = 0
	ld (hl),000h		;022e
	and 030h		;0230   ; un disparo...
	jr z,vuelta_texto		;0232
	ld a,(0c00fh)		;0234   ; ...en el paso 3?
	cp 003h		;0237
	jr z,arranca		;0239
vuelta_texto:		; pantalla negra, todo quieto y al paso 2
	call 08116h		;023b   ; -> carg2 apaga_pantalla | pantalla negra
	call quieto		;023e   ; sin desplazamiento, modo_normal
	ld a,002h		;0241   ; al paso 2
	ld (0c00fh),a		;0243
	ret			;0246
arranca:		; pantalla negra y el cargador al estado 3 (luego, el programa de los menus)
	call 08116h		;0247   ; -> carg2 apaga_pantalla | pantalla negra
	call quieto		;024a   ; sin desplazamiento, modo_normal
	ld a,040h		;024d   ; 0xC002 = 0x40
	ld (0c002h),a		;024f
	ld hl,00003h		;0252   ; 0xC000 = 3 y 0xC001 = 0
	ld (0c000h),hl		;0255
	ret			;0258
paso_carga:		; pantalla negra, comprueba el disco, borra la VRAM, carga las tres pantallas y lee el bloque de musica 2
	call 08116h		;0259   ; -> carg2 apaga_pantalla | pantalla negra
	call 08c3bh		;025c   ; -> carg2 mira_disco | mira_disco (da siempre bien)...
	jp c,0f380h		;025f   ; BIOS RDPRIM - Routine that reads from a primary slot | ...con acarreo saltaria a 0xF380
	call borra_vram		;0262   ; los 128 KB de VRAM a 0
	call carga_pantallas		;0265   ; los dibujos
	ld a,002h		;0268   ; bloque 2
	call 0897dh		;026a   ; -> carg2 lee_extra
	ld a,0c3h		;026d   ; 0xC3 (jp) en 0x9003, una de las entradas de la musica
	ld (09003h),a		;026f
paso_sig:		; 0xC00F + 1
	ld hl,0c00fh		;0272
	inc (hl)			;0275
	ret			;0276
paso_musica:		; la cancion 3 y al paso siguiente
	ld a,003h		;0277   ; orden 3 a la musica
	call 09003h		;0279   ; -> son2fm entrada_pide o son2 entrada_pide
	jr paso_sig		;027c
paso_texto:		; la pantalla del texto, visible, y la cuenta (0xC004 = 0)
	call 08116h		;027e   ; -> carg2 apaga_pantalla | pantalla negra
	call pon_texto		;0281   ; la pantalla del texto
	call 08109h		;0284   ; -> carg2 enciende_pantalla | se ve
	xor a			;0287   ; la cuenta
	ld (0c004h),a		;0288
	jr paso_sig		;028b
paso_espera_dibujo:		; un cuadro si y otro no baja 0xC004; a 0 (512 cuadros) pasa a la pantalla del dibujo
	ld a,(0c003h)		;028d   ; el contador de cuadros...
	rra			;0290   ; ...par o impar
	ret nc			;0291   ; impar: nada
	ld hl,0c004h		;0292   ; la cuenta
	dec (hl)			;0295
	ret nz			;0296
	call pon_dibujo		;0297   ; el dibujo
	xor a			;029a   ; otra cuenta
	ld (0c004h),a		;029b
	jr paso_sig		;029e
paso_espera:		; otros 512 cuadros con el dibujo
	ld a,(0c003h)		;02a0   ; el contador de cuadros...
	rra			;02a3   ; ...par o impar
	ret nc			;02a4   ; impar: nada
	ld hl,0c004h		;02a5   ; la cuenta
	dec (hl)			;02a8
	ret nz			;02a9
	jr paso_sig		;02aa
paso_texto2:		; otra vez la pantalla del texto
	call pon_texto		;02ac   ; la pantalla del texto
	call 08109h		;02af   ; -> carg2 enciende_pantalla | se ve
	xor a			;02b2   ; la cuenta
	ld (0c004h),a		;02b3
	jr paso_sig		;02b6
paso_espera_escena:		; 512 cuadros y pasa a la escena
	ld a,(0c003h)		;02b8   ; el contador de cuadros...
	rra			;02bb   ; ...par o impar
	ret nc			;02bc   ; impar: nada
	ld hl,0c004h		;02bd   ; la cuenta
	dec (hl)			;02c0
	ret nz			;02c1
	call pon_escena		;02c2   ; la escena
	xor a			;02c5   ; otra cuenta
	ld (0c004h),a		;02c6
	jr paso_sig		;02c9
paso_escena:		; la escena: se mueve cada cuadro; a los 1024 cuadros (cada 4 baja 0xC004) vuelve al paso 2
	call anima_escena		;02cb   ; la animacion
	ld a,(0c003h)		;02ce   ; el contador de cuadros...
	rra			;02d1   ; ...cada 4
	rra			;02d2
	ret nc			;02d3
	ld hl,0c004h		;02d4   ; la cuenta
	dec (hl)			;02d7
	ret nz			;02d8
	call quieto		;02d9   ; sin desplazamiento, modo_normal
	ld a,002h		;02dc   ; al paso 2
	ld (0c00fh),a		;02de
	ret			;02e1
borra_vram:		; sin sprites, los 128 KB de VRAM a 0 y el borde a 0
	call 0812bh		;02e2   ; -> carg2 apaga_sprites | sin sprites
	ld a,002h		;02e5   ; los 64 KB de arriba (bit 16 de la VRAM)...
	ld (0faf6h),a		;02e7
	ld hl,00000h		;02ea   ; ...desde 0...
	ld bc,00000h		;02ed   ; ...65536 bytes...
	xor a			;02f0   ; ...a 0
	call 08d1bh		;02f1   ; -> carg2 rellena_vram
	ld hl,00000h		;02f4   ; y los 64 KB de abajo
	ld bc,00000h		;02f7
	xor a			;02fa
	ld (0faf6h),a		;02fb
	call 08d1bh		;02fe   ; -> carg2 rellena_vram
	xor a			;0301   ; borde...
	ld (0f3ebh),a		;0302   ; ...color 0...
	call 08020h		;0305   ; -> carg2 chgclr | ...CHGCLR
	ret			;0308
pon_texto:		; la pantalla del texto: la paleta de 0x0334, SCREEN 5, R#1 con la pantalla negra, R#25 = 2 y la pagina 3
	ld hl,00334h		;0309   ; la paleta
	call 0818dh		;030c   ; -> carg2 paleta_lista | paleta_lista
	ld a,(0f3dfh)		;030f   ; R#0: SCREEN 5 (M3 y M4)
	res 3,a		;0312
	or 006h		;0314
	ld b,a			;0316
	ld c,000h		;0317
	call 08d95h		;0319   ; -> carg2 escribe_reg | R#0
	ld a,(0f3e0h)		;031c   ; R#1 sin M1, M2 ni la pantalla visible
	and 023h		;031f
	ld b,a			;0321
	ld c,001h		;0322
	call 08d95h		;0324   ; -> carg2 escribe_reg | R#1
	ld bc,00219h		;0327   ; R#25 = 2
	call 08d95h		;032a   ; -> carg2 escribe_reg
	ld bc,07f02h		;032d   ; R#2 = 0x7F: la pagina 3
	call 08d95h		;0330   ; -> carg2 escribe_reg
	ret			;0333

; ----------------------------------------------------------------------
; DATOS paleta_texto: los 16 colores de la pantalla del texto (color,
;   rojo-azul, verde) y 0xFF: los mismos del Opening Disk
;   0x0334..0x0365  (49 bytes)
DATA_paleta_texto:
	defb 000h,000h,000h,001h,063h,003h,002h,070h,000h,003h,040h,000h,004h,037h,004h,005h	; 0334  ....c..p..@..7..
	defb 007h,000h,006h,003h,000h,007h,070h,007h,008h,050h,004h,009h,030h,002h,00ah,020h	; 0344  ......p..P..0..
	defb 001h,00bh,077h,007h,00ch,056h,005h,00dh,034h,003h,00eh,023h,002h,00fh,000h,000h	; 0354  ..w..V..4..#....
	defb 0ffh	; 0364

; ======================================================================
; CODIGO 0x0365..0x03a3  (62 bytes)
; ======================================================================


pon_dibujo:		; la pantalla del dibujo: SCREEN 12 (R#0 con M3, M4 y M5; R#25 = 0x0A: YJK) en la pagina 0, sin sprites
	ld a,(0f3dfh)		;0365   ; R#0: modo de 256 colores...
	and 07eh		;0368
	or 00eh		;036a   ; ...M3, M4 y M5
	ld b,a			;036c
	ld c,000h		;036d
	call 08d95h		;036f   ; -> carg2 escribe_reg | R#0
	ld a,(0f3e0h)		;0372   ; R#1 sin M1 ni M2
	and 063h		;0375
	ld b,a			;0377
	ld c,001h		;0378
	call 08d95h		;037a   ; -> carg2 escribe_reg | R#1
	ld bc,00a19h		;037d   ; R#25 = 0x0A: YJK (SCREEN 12 del MSX2+)
	call 08d95h		;0380   ; -> carg2 escribe_reg
	ld bc,01f02h		;0383   ; R#2 = 0x1F: la pagina 0
	call 08d95h		;0386   ; -> carg2 escribe_reg
	call 0812bh		;0389   ; -> carg2 apaga_sprites | sin sprites
	ret			;038c
pon_escena:		; la escena: la paleta de 0x03A3 y modo_escena
	ld hl,003a3h		;038d   ; la paleta
	call 0818dh		;0390   ; -> carg2 paleta_lista | paleta_lista
	jp modo_escena		;0393   ; y el modo
quieto:		; sin desplazamiento horizontal (0xC022 = 0) y modo_normal
	ld hl,00000h		;0396   ; 0xC022 = 0
	ld (0c022h),hl		;0399
	call 087d2h		;039c   ; -> carg2 scroll_a_0 | R#26 y R#27 a 0
	call 08643h		;039f   ; -> carg2 modo_normal | sin interrupcion de linea
	ret			;03a2

; ----------------------------------------------------------------------
; DATOS paleta_escena: los 16 colores de la escena (color, rojo-azul, verde) y
;   0xFF
;   0x03a3..0x03d4  (49 bytes)
DATA_paleta_escena:
	defb 000h,000h,000h,001h,063h,003h,002h,037h,004h,003h,074h,004h,004h,055h,005h,005h	; 03a3  ....c..7..t..U..
	defb 007h,000h,006h,023h,002h,007h,050h,000h,008h,030h,000h,009h,003h,000h,00ah,070h	; 03b3  ...#..P..0.....p
	defb 004h,00bh,077h,007h,00ch,041h,002h,00dh,070h,007h,00eh,033h,003h,00fh,000h,000h	; 03c3  ..w..A..p..3....
	defb 0ffh	; 03d3

; ======================================================================
; CODIGO 0x03d4..0x03e7  (19 bytes)
; ======================================================================


carga_pantallas:		; la escena, el dibujo en SCREEN 12, la pantalla del texto, la fuente en color 11 y los textos
	call carga_escena		;03d4   ; la escena
	call carga_dibujo		;03d7   ; el dibujo
	call prepara_texto		;03da   ; el texto
	call 08e7ah		;03dd   ; -> carg2 fuente_11 | la fuente en color 11
	ld hl,003e7h		;03e0   ; los textos de 0x03E7...
	call escribe3		;03e3   ; ...en la pagina 3
	ret			;03e6

; ----------------------------------------------------------------------
; DATOS textos: (80, 96) ":1988" y "KONAMI" (los dos puntos son el caracter de
;   copyright); (72, 160) "PUSH SPACE KEY"; 0xFF fin: los mismos del Opening
;   Disk
;   0x03e7..0x0407  (32 bytes)
DATA_textos:
	defb 050h,060h,03ah,031h,039h,038h,038h,000h,04bh,04fh,04eh,041h,04dh,049h,0feh,048h	; 03e7  P`:1988.KONAMI.H
	defb 0a0h,050h,055h,053h,048h,000h,053h,050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 03f7  .PUSH.SPACE.KEY.

; ======================================================================
; CODIGO 0x0407..0x04c0  (185 bytes)
; ======================================================================


carga_dibujo:		; pasa a SCREEN 12 y lee el dibujo de 256 x 212 en cuatro tandas: los sectores 899, 931, 963 (32 cada uno) y 995 (11) por 0x4000 a la VRAM 0x0000-0xD3FF
	xor a			;0407   ; bit 16 de la VRAM a 0
	ld (0faf6h),a		;0408
	ld a,(0f3dfh)		;040b   ; R#0: modo de 256 colores
	and 07eh		;040e
	or 00eh		;0410
	ld b,a			;0412
	ld c,000h		;0413
	call 08d95h		;0415   ; -> carg2 escribe_reg | R#0
	ld a,(0f3e0h)		;0418   ; R#1 sin M1 ni M2
	and 063h		;041b
	ld b,a			;041d
	ld c,001h		;041e
	call 08d95h		;0420   ; -> carg2 escribe_reg | R#1
	ld bc,00a19h		;0423   ; R#25 = 0x0A: YJK
	call 08d95h		;0426   ; -> carg2 escribe_reg
	ld hl,02000h		;0429   ; 32 sectores...
	ld de,00383h		;042c   ; ...desde el 899...
	call 0893dh		;042f   ; -> carg2 lee_4000 | ...en 0x4000
	ld hl,04000h		;0432   ; y a la VRAM 0x0000...
	ld de,00000h		;0435
	ld bc,04000h		;0438   ; ...16 KB
	call 08d08h		;043b   ; -> carg2 ldirvm
	ld hl,02000h		;043e   ; 32 sectores...
	ld de,003a3h		;0441   ; ...desde el 931
	call 0893dh		;0444   ; -> carg2 lee_4000
	ld hl,04000h		;0447   ; a la VRAM 0x4000
	ld de,04000h		;044a
	ld bc,04000h		;044d
	call 08d08h		;0450   ; -> carg2 ldirvm
	ld hl,02000h		;0453   ; 32 sectores...
	ld de,003c3h		;0456   ; ...desde el 963
	call 0893dh		;0459   ; -> carg2 lee_4000
	ld hl,04000h		;045c   ; a la VRAM 0x8000
	ld de,08000h		;045f
	ld bc,04000h		;0462
	call 08d08h		;0465   ; -> carg2 ldirvm
	ld hl,00b00h		;0468   ; 11 sectores...
	ld de,003e3h		;046b   ; ...desde el 995
	call 0893dh		;046e   ; -> carg2 lee_4000
	ld hl,04000h		;0471   ; a la VRAM 0xC000...
	ld de,0c000h		;0474
	ld bc,01400h		;0477   ; ...5 KB: hasta la linea 212
	call 08d08h		;047a   ; -> carg2 ldirvm
	ret			;047d
prepara_texto:		; SCREEN 5 en la pagina 2 y los 256 bloques de 8 x 8 del fondo del texto (sectores 1027-1042) en la VRAM 0x18800 (la pagina 3 desde la linea 16)
	ld bc,00219h		;047e   ; R#25 = 2
	call 08d95h		;0481   ; -> carg2 escribe_reg
	ld a,(0f3dfh)		;0484   ; R#0: SCREEN 5
	res 3,a		;0487
	or 006h		;0489
	ld b,a			;048b
	ld c,000h		;048c
	call 08d95h		;048e   ; -> carg2 escribe_reg | R#0
	ld a,(0f3e0h)		;0491   ; R#1 sin M1 ni M2
	and 063h		;0494
	ld b,a			;0496
	ld c,001h		;0497
	call 08d95h		;0499   ; -> carg2 escribe_reg | R#1
	ld bc,05f02h		;049c   ; R#2 = 0x5F: la pagina 2
	call 08d95h		;049f   ; -> carg2 escribe_reg
	ld hl,01000h		;04a2   ; 16 sectores...
	ld de,00403h		;04a5   ; ...desde el 1027...
	call 0893dh		;04a8   ; -> carg2 lee_4000 | ...en 0x4000
	ld a,003h		;04ab   ; bit 16 de la VRAM a 1 (0xFAF6 = 3)
	ld (0faf6h),a		;04ad
	ld hl,04000h		;04b0   ; desde 0x4000...
	ld de,08800h		;04b3   ; ...a la VRAM 0x18800...
	ld b,000h		;04b6   ; ...256 bloques
	call 08437h		;04b8   ; -> carg2 copia_bloques
	ret			;04bb
escribe3:		; escribe la lista de textos HL (x, y, letras..., 0xFE otra posicion, 0xFF fin) en la pagina 3
	ld c,0ffh		;04bc   ; C = 0xFF: las letras se pintan
	jr $+4		;04be

; ----------------------------------------------------------------------
; DATOS resto_borra: ld c,0: la entrada que borraria; nadie salta aqui
;   0x04c0..0x04c2  (2 bytes)
DATA_resto_borra:
	defb 00eh,000h	; 04c0

; ======================================================================
; CODIGO 0x04c2..0x0519  (87 bytes)
; ======================================================================


escribe3_xy:		; D = x, E = y
	ld d,(hl)			;04c2
	inc hl			;04c3
	ld e,(hl)			;04c4
	inc hl			;04c5
escribe3_sig:		; una letra y la siguiente
	ld a,(hl)			;04c6
	inc hl			;04c7
	ld b,a			;04c8
	inc b			;04c9   ; 0xFF: fin
	ret z			;04ca
	inc b			;04cb   ; 0xFE: otra posicion
	jr z,escribe3_xy		;04cc
	cp 030h		;04ce   ; las letras desde el 0 (0x30) van 0x20 mas abajo
	jr c,L_04D4		;04d0
	sub 020h		;04d2
L_04D4:
	and c			;04d4   ; en blanco si C = 0
	call letra_p3		;04d5   ; a la pagina 3
	ld a,d			;04d8   ; 8 puntos a la derecha
	add a,008h		;04d9
	ld d,a			;04db
	jr escribe3_sig		;04dc
letra_p3:		; pinta el caracter A de la fuente (pagina 1) en (D, E) de la pagina 3
	push bc			;04de
	push hl			;04df
	push de			;04e0
	call 084e0h		;04e1   ; -> carg2 en_fuente | donde esta en la fuente
	ld bc,00808h		;04e4   ; 8 x 8
	ld a,00dh		;04e7   ; de la pagina 1 a la 3
	call 082afh		;04e9   ; -> carg2 copia
	pop de			;04ec
	pop hl			;04ed
	pop bc			;04ee
	ret			;04ef
anima_escena:		; la escena de cada cuadro: la franja se desplaza y cada 4 cuadros cambia la figura
	call desplaza		;04f0   ; desplaza
	call figura		;04f3   ; la figura
	ret			;04f6
desplaza:		; 0xC023 + 10: el desplazamiento horizontal de la franja, 10 puntos por cuadro
	ld a,(0c023h)		;04f7
	add a,00ah		;04fa
	ld (0c023h),a		;04fc
	ret			;04ff
figura:		; cada 4 cuadros, la figura (0xC003 / 4) mod 4 de la tabla 0x0519
	ld a,(0c003h)		;0500   ; el contador de cuadros
	ld b,a			;0503
	and 003h		;0504   ; cada 4
	ret nz			;0506
	ld a,b			;0507   ; la figura...
	rra			;0508
	rra			;0509
	and 003h		;050a   ; ...de 0 a 3
	ld hl,00519h		;050c   ; la tabla
	call 08062h		;050f   ; -> carg2 palabra_tabla | su lista
	push hl			;0512   ; en IX
	pop ix		;0513
	call copias		;0515   ; sus copias
	ret			;0518

; ----------------------------------------------------------------------
; DATOS figuras: 4 palabras (las listas de 0x0521, 0x0537, 0x054D, 0x0563) y
;   las listas: n = 3 copias de (SY, SX, DY, DX, alto, ancho, paginas) de la
;   pagina 3 a la 1, de 32 x 24
;   0x0519..0x0579  (96 bytes)
DATA_figuras:
	defb 021h,005h,037h,005h,04dh,005h,063h,005h,003h,0e0h,000h,08ch,06ch,018h,020h,007h	; 0519  !.7.M.c.....l. .
	defb 0e0h,080h,040h,040h,018h,020h,007h,0e0h,0c0h,040h,0b8h,018h,020h,007h,003h,0e0h	; 0529  ..@@. ...@.. ...
	defb 020h,08ch,06ch,018h,020h,007h,0e0h,0a0h,040h,040h,018h,020h,007h,0e0h,0e0h,040h	; 0539   .l. ...@@. ...@
	defb 0b8h,018h,020h,007h,003h,0e0h,040h,08ch,06ch,018h,020h,007h,0e0h,080h,040h,040h	; 0549  .. ...@.l. ...@@
	defb 018h,020h,007h,0e0h,0c0h,040h,0b8h,018h,020h,007h,003h,0e0h,060h,08ch,06ch,018h	; 0559  . ...@.. ...`.l.
	defb 020h,007h,0e0h,0a0h,040h,040h,018h,020h,007h,0e0h,0e0h,040h,0b8h,018h,020h,007h	; 0569   ...@@. ...@.. .

; ======================================================================
; CODIGO 0x0579..0x06d3  (346 bytes)
; ======================================================================


carga_escena:		; la escena: 19 sectores desde el 1043 y 21 desde el 1061; los manda a la pagina 1 (rectangulos de 64 x 80 con HMMC) y las figuras (96 bloques de 8 x 8) a la VRAM 0x1F000 (la pagina 3 desde la linea 224)
	ld hl,01300h		;0579   ; 19 sectores...
	ld de,00413h		;057c   ; ...desde el 1043...
	call 0893dh		;057f   ; -> carg2 lee_4000 | ...en 0x4000
	ld hl,04000h		;0582   ; desde 0x4000...
	ld de,03474h		;0585   ; ...a (52, 116)...
	ld bc,04050h		;0588   ; ...64 x 80...
	ld a,001h		;058b   ; ...en la pagina 1
	call 082f3h		;058d   ; -> carg2 manda_bytes
	ld hl,04a00h		;0590   ; desde 0x4A00 a (116, 116)
	ld de,07474h		;0593
	ld bc,04050h		;0596
	ld a,001h		;0599
	call 082f3h		;059b   ; -> carg2 manda_bytes
	ld hl,05400h		;059e   ; desde 0x5400 a (180, 116), 32 x 80
	ld de,0b474h		;05a1
	ld bc,02050h		;05a4
	ld a,001h		;05a7
	call 082f3h		;05a9   ; -> carg2 manda_bytes
	ld a,003h		;05ac   ; bit 16 de la VRAM a 1
	ld (0faf6h),a		;05ae
	ld hl,05900h		;05b1   ; desde 0x5900...
	ld de,0f000h		;05b4   ; ...a la VRAM 0x1F000...
	ld b,060h		;05b7   ; ...96 bloques
	call 08437h		;05b9   ; -> carg2 copia_bloques
	ld hl,01500h		;05bc   ; 21 sectores...
	ld de,00425h		;05bf   ; ...desde el 1061
	call 0893dh		;05c2   ; -> carg2 lee_4000
	ld hl,04100h		;05c5   ; desde 0x4100 a (0, 16), 64 x 80
	ld de,00010h		;05c8
	ld bc,04050h		;05cb
	ld a,001h		;05ce
	call 082f3h		;05d0   ; -> carg2 manda_bytes
	ld hl,04b00h		;05d3   ; desde 0x4B00 a (64, 16)
	ld de,04010h		;05d6
	ld bc,04050h		;05d9
	ld a,001h		;05dc
	call 082f3h		;05de   ; -> carg2 manda_bytes
	ld hl,05500h		;05e1   ; desde 0x5500 a (128, 16)
	ld de,08010h		;05e4
	ld bc,04050h		;05e7
	ld a,001h		;05ea
	call 082f3h		;05ec   ; -> carg2 manda_bytes
	ld hl,05f00h		;05ef   ; desde 0x5F00 a (192, 16)
	ld de,0c010h		;05f2
	ld bc,04050h		;05f5
	ld a,001h		;05f8
	call 082f3h		;05fa   ; -> carg2 manda_bytes
	ret			;05fd
copias:		; hace las n copias de la lista IX: (SY, SX, DY, DX, alto, ancho, paginas) cada una
	ld b,(ix+000h)		;05fe   ; n
	inc ix		;0601
copia_sig:		; una copia
	push ix		;0603
	push bc			;0605
	ld l,(ix+000h)		;0606   ; L = SY, H = SX
	ld h,(ix+001h)		;0609
	ld e,(ix+002h)		;060c   ; E = DY, D = DX
	ld d,(ix+003h)		;060f
	ld c,(ix+004h)		;0612   ; C = alto, B = ancho
	ld b,(ix+005h)		;0615
	ld a,(ix+006h)		;0618   ; las paginas
	call 082afh		;061b   ; -> carg2 copia | copia
	pop bc			;061e
	pop ix		;061f
	ld de,00007h		;0621   ; 7 bytes por copia
	add ix,de		;0624
	djnz copia_sig		;0626   ; las n
	ret			;0628
cuadro_escena:		; el gestor de la escena: en el cuadro, interrupcion en la linea 12 y sin desplazamiento; en la 12, el desplazamiento de 0xC023 e interrupcion en la 44; en la 44, otra vez sin desplazamiento
	di			;0629
	call 08007h		;062a   ; -> carg2 lee_s0 | S#0
	and a			;062d   ; de linea?
	jp p,escena_linea		;062e
	ld de,(0c02eh)		;0631   ; los puertos del VDP
	inc d			;0635
	inc e			;0636
	ld c,d			;0637   ; el de registros
	ld a,00ch		;0638   ; R#19 = 12
	out (c),a		;063a
	ld a,093h		;063c
	out (c),a		;063e
	call 0887dh		;0640   ; -> carg2 lee_s1 | calla S#1
	call 087d2h		;0643   ; -> carg2 scroll_a_0 | sin desplazamiento
	xor a			;0646   ; 0xC025 = 0: la proxima es la de la linea 12
	ld (0c025h),a		;0647
	jp 0870dh		;064a   ; -> carg2 cada_cuadro | y cada_cuadro
escena_linea:		; la interrupcion de linea
	ld de,(0c02eh)		;064d   ; los puertos del VDP
	inc d			;0651
	inc e			;0652
	ld a,(0c025h)		;0653   ; la de la linea 12?
	and a			;0656
	jr nz,escena_linea2		;0657
	call 0887dh		;0659   ; -> carg2 lee_s1 | calla S#1
	call scroll_franja		;065c   ; el desplazamiento de la franja
	ld c,d			;065f
	ld a,02ch		;0660   ; R#19 = 44
	out (c),a		;0662
	ld a,093h		;0664
	out (c),a		;0666
	call 08894h		;0668   ; -> carg2 r15_0 | R#15 = 0
	ei			;066b
	ld a,001h		;066c   ; 0xC025 = 1
	ld (0c025h),a		;066e
	ret			;0671
escena_linea2:		; la de la linea 44: sin desplazamiento
	call 0887dh		;0672   ; -> carg2 lee_s1 | calla S#1
	call 087d2h		;0675   ; -> carg2 scroll_a_0 | sin desplazamiento
	call 08894h		;0678   ; -> carg2 r15_0 | R#15 = 0
	ei			;067b
	ret			;067c
scroll_franja:		; R#26 = -(0xC023 / 8) and 0x1F y R#27 = 0xC023 and 7
	ld c,d			;067d
	ld hl,(0c022h)		;067e   ; el desplazamiento
	ld a,h			;0681   ; / 8
	rra			;0682
	rra			;0683
	rra			;0684
	and 01fh		;0685
	neg		;0687   ; hacia la izquierda
	ld l,a			;0689
	ld a,h			;068a   ; los finos
	and 007h		;068b
	ld h,a			;068d
	out (c),l		;068e   ; R#26
	ld a,09ah		;0690
	out (c),a		;0692
	nop			;0694
	out (c),h		;0695   ; R#27
	inc a			;0697
	out (c),a		;0698
	ret			;069a
modo_escena:		; interrupcion de linea, pagina 1, R#25 = 6 e interrupcion en la linea 12; gestor = cuadro_escena
	di			;069b   ; sin interrupciones mientras
	ld a,(0c02eh)		;069c   ; el puerto de lectura del VDP + 1: el mismo numero que el de registros
	ld c,a			;069f
	inc c			;06a0
	ld a,(0f3dfh)		;06a1   ; R#0 con IE1...
	set 4,a		;06a4
	out (c),a		;06a6   ; R#0...
	ld (0f3dfh),a		;06a8   ; ...y su copia
	ld a,080h		;06ab
	out (c),a		;06ad
	ld a,03fh		;06af   ; R#2 = 0x3F: la pagina 1
	out (c),a		;06b1
	ld a,082h		;06b3
	out (c),a		;06b5
	ld a,006h		;06b7   ; R#25 = 6: los 8 puntos de la izquierda tapados y WTE
	out (c),a		;06b9
	ld a,099h		;06bb
	out (c),a		;06bd
	ld a,00ch		;06bf   ; R#19 = 12
	out (c),a		;06c1
	ld a,093h		;06c3
	out (c),a		;06c5
	ld hl,cuadro_escena		;06c7   ; el gestor
	ld (0c016h),hl		;06ca
	ei			;06cd   ; con interrupciones
	xor a			;06ce   ; 0xC025 = 0
	ld (0c025h),a		;06cf
	ret			;06d2

; ----------------------------------------------------------------------
; DATOS resto: nadie lo lee: 302 de sus 813 bytes coinciden con el programa de
;   los menus en las mismas direcciones (lo que habia en la memoria al
;   grabarlo)
;   0x06d3..0x0a00  (813 bytes)
DATA_resto:
	defb 012h,0cdh,003h,090h,0afh,032h,05ch,0c0h,03eh,05ah,032h,006h,0c3h,03eh,004h,032h	; 06d3  .....2\.>Z2..>.2
	defb 001h,0c3h,0c9h,03ah,007h,0c0h,0e6h,030h,020h,024h,03ah,05ch,0c0h,03dh,0cdh,0abh	; 06e3  ...:...0 $:\.=..
	defb 03eh,03ch,021h,05ch,0c0h,0beh,0c8h,077h,03eh,010h,0cdh,003h,090h,0cdh,080h,008h	; 06f3  ><!\...w>.......
	defb 0c9h,03eh,012h,0cdh,003h,090h,03eh,0ffh,032h,05ch,0c0h,0c3h,09ch,007h,0e6h,010h	; 0703  .>....>.2\......
	defb 028h,0efh,03ah,05ch,0c0h,03dh,021h,000h,0d2h,0beh,0d0h,03eh,011h,0cdh,003h,090h	; 0713  (.:\.=!....>....
	defb 021h,008h,0c3h,036h,03ch,0c3h,091h,006h,0cdh,096h,008h,03ah,003h,0c0h,0cbh,057h	; 0723  !..6<......:...W
	defb 0c4h,080h,008h,021h,008h,0c3h,035h,0c0h,0cdh,080h,008h,03ah,05ch,0c0h,03dh,0e6h	; 0733  ...!..5....:\.=.
	defb 003h,00fh,00fh,026h,000h,06fh,029h,011h,001h,0d2h,019h,011h,001h,0d2h,001h,080h	; 0743  ...&.o).........
	defb 000h,0edh,0b0h,021h,006h,0d2h,011h,050h,0c3h,001h,00bh,000h,0edh,0b0h,021h,011h	; 0753  ...!...P......!.
	defb 0d2h,011h,070h,0c1h,001h,00ch,000h,0edh,0b0h,021h,001h,0d2h,07eh,032h,039h,0c0h	; 0763  ..p......!..~29.
	defb 023h,07eh,032h,039h,0c3h,023h,07eh,032h,03ah,0c3h,023h,05eh,023h,056h,0ebh,022h	; 0773  #~29.#~2:.#^#V."
	defb 050h,0c1h,021h,021h,0d2h,011h,040h,0c1h,001h,010h,000h,0edh,0b0h,011h,050h,0c1h	; 0783  P.!!..@.......P.
	defb 001h,020h,000h,0edh,0b0h,0afh,032h,052h,0c3h,03eh,001h,032h,010h,0c3h,0c9h,03ah	; 0793  . ....2R.>.2...:
	defb 006h,0c3h,047h,0e6h,007h,0cch,0b2h,007h,021h,006h,0c3h,035h,0c0h,018h,0eah,021h	; 07a3  ..G.....!..5...!
	defb 02ah,008h,0cbh,058h,0cah,00ah,018h,006h,008h,011h,0a0h,058h,048h,03eh,03fh,006h	; 07b3  *..X.......XH>?.
	defb 000h,0cdh,031h,018h,041h,07ah,0c6h,008h,057h,010h,0f1h,0c9h,030h,090h,000h,053h	; 07c3  ..1.Az..W...0..S
	defb 045h,04ch,045h,043h,054h,000h,045h,04eh,054h,052h,059h,000h,04eh,055h,04dh,042h	; 07d3  ELECT.ENTRY.NUMB
	defb 045h,052h,0feh,030h,0a0h,000h,031h,0feh,090h,0a0h,000h,052h,05bh,0feh,0c8h,0a0h	; 07e3  ER.0..1....R[...
	defb 000h,050h,05bh,0feh,030h,0a8h,000h,032h,0feh,090h,0a8h,000h,052h,0e5h,0e5h,0e5h	; 07f3  .P[.0..2....R...
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0803  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0813  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0823  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0833  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0843  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0853  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0863  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0873  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0883  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0893  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 08a3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 08b3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 08c3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 08d3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 08e3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 08f3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0903  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0913  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0923  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0933  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0943  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0953  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0963  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0973  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0983  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 0993  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 09a3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 09b3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 09c3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 09d3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 09e3  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; 09f3  .............
