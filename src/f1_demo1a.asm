; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - demo1a (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_09D2:	equ 0x009d2
L_09F6:	equ 0x009f6
L_107A:	equ 0x0107a
L_109C:	equ 0x0109c

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l1057h:	equ 0x01057

; ======================================================================
; CODIGO 0x0200..0x0206  (6 bytes)
; ======================================================================


L_0200:
	ld a,(0c00fh)		;0200   ; el paso del programa
	call 0807eh		;0203   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0206..0x0216  (16 bytes)
DATA_0206:
	defb 016h,002h,02ah,002h,02fh,002h,049h,002h,024h,003h,028h,003h,043h,003h,056h,003h	; 0206  ..*./.I.$.(.C.V.

; ======================================================================
; CODIGO 0x0216..0x0300  (234 bytes)
; ======================================================================


paso_prepara:		; lo de 0x1CB1, la pantalla, demo1b 0x489F, los rivales a 0, demo1b 0x6808 y los sprites
	call L_1CB1		;0216
	call prepara_pantalla		;0219   ; la pantalla
	call 0489fh		;021c   ; -> demo1b L_489F
	call prepara_c5		;021f   ; los rivales a 0
	call 06808h		;0222   ; -> demo1b L_6808
	call 0813fh		;0225   ; -> carg1 enciende_sprites | los sprites
	jr L_0244		;0228
paso_carretera:		; el modo de la carretera
	call 08685h		;022a   ; -> carg1 modo_carretera | la carretera
	jr L_0244		;022d
paso_salida:		; 0xC02B, 0xC02C y 0xC043 a 0, lo de demo1b 0x7108, 0xC042 = 1 y pantalla
	xor a			;022f
	ld (0c02bh),a		;0230   ; 0xC02B = 0
	ld (0c02ch),a		;0233   ; 0xC02C = 0
	ld (0c043h),a		;0236   ; 0xC043 = 0
	call 07108h		;0239   ; -> demo1b L_7108
	ld a,001h		;023c
	ld (0c042h),a		;023e   ; 0xC042 = 1
	call 08112h		;0241   ; -> carg1 enciende_pantalla | pantalla
L_0244:
	ld hl,0c00fh		;0244   ; el paso del programa
	inc (hl)			;0247   ; + 1
	ret			;0248   ; y vuelve
cuadro_demo:		; la carrera de demostracion, cada cuadro: el cable de BATTLE (demo1b 0x7140, solo con 0xC047 = 3); el bit 4 de las teclas de funcion (0xC009) o el fin de la carrera la acaban; la pausa; luego todo lo de la carrera (pista, rivales, coche, paisaje, marcadores...)
	call 07140h		;0249   ; -> demo1b L_7140 | el cable (solo en BATTLE)
	ld a,(0c009h)		;024c   ; las teclas de funcion...
	bit 4,a		;024f   ; ...el bit 4?
	jp nz,L_02E5		;0251   ; si: se acaba
	call mira_pausa		;0254   ; la pausa
	ret c			;0257   ; en pausa: nada mas
	ld a,(0c420h)		;0258   ; la carrera acabada?
	cp 002h		;025b   ; 2?
	jp z,L_02E5		;025d   ; si: se acaba
	ld a,(0c009h)		;0260   ; el mando...
	bit 3,a		;0263   ; ...el bit 3?
	jp nz,L_0312		;0265
	ld a,(0c020h)		;0268   ; entrando en boxes?
	and a			;026b
	jp nz,L_0312		;026c
	call L_145D		;026f   ; la pista
	call L_2E6A		;0272
	call L_1006		;0275
	call mira_c043		;0278   ; la salida
	call 069a4h		;027b   ; -> demo1b L_69A4
	call L_15DD		;027e
	call L_16AE		;0281
	call rota_lineas		;0284   ; las lineas de los rivales
	call L_144C		;0287
	call L_21B0		;028a
	call 04d71h		;028d   ; -> demo1b L_4D71
	call L_21D2		;0290
	call 04fbah		;0293   ; -> demo1b L_4FBA
	call marcadores		;0296   ; los marcadores
	call L_0524		;0299
	call 04f73h		;029c   ; -> demo1b rival_cerca | un rival cerca
	call 04dd0h		;029f   ; -> demo1b linea_salida | la linea de salida
	call 0680dh		;02a2   ; -> demo1b L_680D
	call 04355h		;02a5   ; -> demo1b L_4355
	ret			;02a8   ; y vuelve
mira_pausa:		; la pausa: con el bit 0 de 0xC009 (recien pulsada la tecla) entra o sale; si no, acarreo mientras siga en pausa (0xC00D)
	ld hl,0c00dh		;02a9   ; en pausa?
	ld a,(0c009h)		;02ac   ; la tecla de pausa...
	rra			;02af   ; ...recien pulsada?
	jr c,cambia_pausa		;02b0
	ld a,(hl)			;02b2
	and a			;02b3
	ret z			;02b4   ; no y sin pausa: nada
	scf			;02b5   ; en pausa: acarreo
	ret			;02b6
cambia_pausa:		; sale de la pausa (0xC19A como estaba, 0xC042 = 1, la musica 0x80) o entra (0xC19A = 3, 0xC042 = 0, la musica 2)
	ld a,(hl)			;02b7   ; en pausa?
	and a			;02b8
	jr z,entra_pausa		;02b9   ; no: entra
	ld a,(0c19bh)		;02bb   ; sale: 0xC19A...
	ld (0c19ah),a		;02be   ; ...como estaba
	xor a			;02c1
	ld (hl),a			;02c2   ; sin pausa
	inc a			;02c3
	ld (0c042h),a		;02c4   ; 0xC042 = 1
	ld a,080h		;02c7   ; la musica 0x80
	call 09003h		;02c9   ; -> son1 entrada_pide
	xor a			;02cc   ; sin acarreo
	ret			;02cd
entra_pausa:		; guarda 0xC19A, 0xC19A = 3, 0xC042 = 0, en pausa y la musica 2
	ld a,(0c19ah)		;02ce   ; 0xC19A...
	ld (0c19bh),a		;02d1   ; ...guardado
	ld a,003h		;02d4   ; 0xC19A = 3
	ld (0c19ah),a		;02d6
	xor a			;02d9
	ld (0c042h),a		;02da   ; 0xC042 = 0
	inc (hl)			;02dd   ; en pausa
	ld a,002h		;02de   ; la musica 2
	call 09003h		;02e0   ; -> son1 entrada_pide
	scf			;02e3   ; acarreo
	ret			;02e4
L_02E5:
	xor a			;02e5   ; todo a 0
	ld (0c010h),a		;02e6   ; 0xC010 = 0: el cargador da la carrera por acabada
	ld (0c00fh),a		;02e9   ; el paso
	ld (0c001h),a		;02ec   ; el paso del cargador
	ld (0c042h),a		;02ef   ; 0xC042
	ld (0c039h),a		;02f2   ; el circuito
	ld a,001h		;02f5
	call 09003h		;02f7   ; -> son1 entrada_pide
	call 09000h		;02fa   ; -> son1 entrada_inicia
	jp 0863bh		;02fd   ; -> carg1 modo_normal

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0300..0x0312  (18 bytes)
DATA_0300:
	defb 0afh,032h,056h,0c0h,032h,042h,0c0h,03eh,001h,032h,057h,0c0h,03eh,005h,032h,00fh	; 0300  .2V.2B.>.2W.>.2.
	defb 0c0h,0c9h	; 0310

; ======================================================================
; CODIGO 0x0312..0x0397  (133 bytes)
; ======================================================================


L_0312:
	xor a			;0312
	ld (0c026h),a		;0313
	ld (0c042h),a		;0316
	jp L_0244		;0319
mira_c043:		; con 0xC043 = 0, 0x3101
	ld a,(0c043h)		;031c
	and a			;031f
	call z,L_3101		;0320
	ret			;0323
L_0324:
	call 05abah		;0324   ; -> demo1b L_5ABA
	ret			;0327
L_0328:
	call 07236h		;0328   ; -> demo1b L_7236
	ld a,(0c057h)		;032b
	and a			;032e
	ret nz			;032f
	ld hl,0c039h		;0330   ; el circuito
	inc (hl)			;0333
	ld a,(hl)			;0334
	cp 003h		;0335
	jr c,L_033B		;0337
	ld (hl),000h		;0339
L_033B:
	xor a			;033b
	ld (0c00fh),a		;033c   ; el paso del programa
	ld (0c018h),a		;033f
	ret			;0342   ; y vuelve
tras_pausa:		; 0xC042 = 0, lo de 0x1F25, 0x04EA, 0x3356 y 0x19FD, y otra vez el paso
	xor a			;0343
	ld (0c042h),a		;0344   ; 0xC042 = 0
	call repinta		;0347
	call L_04EA		;034a
	call prepara_aguja		;034d
	call sprite_plano		;0350
	jp L_0244		;0353   ; otra vez
L_0356:
	call 08685h		;0356   ; -> carg1 modo_carretera
	call 08112h		;0359   ; -> carg1 enciende_pantalla
	ld a,003h		;035c
	ld (0c00fh),a		;035e   ; el paso del programa
	xor a			;0361
	ld (0c020h),a		;0362
	inc a			;0365
	ld (0c042h),a		;0366
	ret			;0369
L_036A:
	call L_0374		;036a
	call bloques_coche		;036d
	call 089f7h		;0370   ; -> carg1 lee_demo
	ret			;0373
L_0374:
	ld hl,00397h		;0374
	call bloque		;0377
	ld hl,0039dh		;037a
	call bloque		;037d
	ret			;0380
bloques_coche:		; los dos bloques del coche segun 0xC40A (tabla 0x03A3: dos de 6 bytes)
	ld a,(0c40ah)		;0381   ; 0xC40A
	ld hl,003a3h		;0384   ; la tabla
	call 0806bh		;0387   ; -> carg1 palabra_tabla
	push hl			;038a   ; a salvo
	call bloque		;038b   ; el primero
	pop hl			;038e
	ld de,00006h		;038f   ; el siguiente...
	add hl,de			;0392
	call bloque		;0393   ; ...el segundo
	ret			;0396

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0397..0x03b7  (32 bytes)
DATA_0397:
	defb 010h,005h,014h,000h,000h,000h,022h,005h,002h,000h,060h,000h,0abh,003h,0abh,003h	; 0397  ......"...`.....
	defb 0abh,003h,0abh,003h,030h,005h,006h,001h,040h,000h,036h,005h,006h,001h,060h,000h	; 03a7  ....0...@.6...`.

; ======================================================================
; CODIGO 0x03b7..0x03bd  (6 bytes)
; ======================================================================


L_03B7:
	ld hl,003bdh		;03b7
	jp grandes		;03ba

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03bd..0x03c9  (12 bytes)
DATA_03BD:
	defb 050h,001h,000h,000h,000h,0feh,070h,001h,060h,000h,000h,0ffh	; 03bd  P.....p.`...

; ======================================================================
; CODIGO 0x03c9..0x03cf  (6 bytes)
; ======================================================================


L_03C9:
	ld hl,003cfh		;03c9
	jp grandes		;03cc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03cf..0x03db  (12 bytes)
DATA_03CF:
	defb 050h,001h,000h,000h,002h,0feh,070h,001h,080h,000h,002h,0ffh	; 03cf  P.....p.....

; ======================================================================
; CODIGO 0x03db..0x03ea  (15 bytes)
; ======================================================================


L_03DB:
	ld hl,003eah		;03db
	call cuadro_lee		;03de
	ld hl,003efh		;03e1
	call 00000h		;03e4   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	jp dibujo_coche		;03e7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03ea..0x03f4  (10 bytes)
DATA_03EA:
	defb 050h,001h,000h,000h,002h,060h,001h,000h,080h,002h	; 03ea  P....`....

; ======================================================================
; CODIGO 0x03f4..0x0400  (12 bytes)
; ======================================================================


L_03F4:
	ld hl,00400h		;03f4
	call cuadro_lee		;03f7
	ld hl,00405h		;03fa
	jp cuadro_lee		;03fd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0400..0x040a  (10 bytes)
DATA_0400:
	defb 050h,001h,000h,000h,002h,060h,001h,000h,080h,002h	; 0400  P....`....

; ======================================================================
; CODIGO 0x040a..0x0416  (12 bytes)
; ======================================================================


L_040A:
	ld hl,00416h		;040a
	call cuadro_lee		;040d
	ld hl,0041bh		;0410
	jp cuadro_lee		;0413

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0416..0x0420  (10 bytes)
DATA_0416:
	defb 050h,001h,000h,000h,002h,060h,001h,000h,080h,002h	; 0416  P....`....

; ======================================================================
; CODIGO 0x0420..0x0514  (244 bytes)
; ======================================================================


dibujo_coche:		; el dibujo del coche (2 sectores desde 0x210 + (carroceria x 4 + color) x 2) a (0, 0x80) de la pagina 2: 0x50 x 0x18
	ld a,(0c339h)		;0420   ; la carroceria...
	add a,a			;0423   ; ...x 4...
	add a,a			;0424
	ld b,a			;0425
	ld a,(0c33ah)		;0426   ; ...+ el color...
	add a,b			;0429
	add a,a			;042a   ; ...x 2
	ld hl,00210h		;042b   ; + 0x210
	call 08074h		;042e   ; -> carg1 suma_hl
	ex de,hl			;0431   ; es el sector
	call 08996h		;0432   ; -> carg1 lee_d000_2 | 2 a 0xD000
	ld hl,0d000h		;0435   ; desde 0xD000
	ld de,00080h		;0438   ; a (0, 0x80)
	ld bc,05018h		;043b   ; 0x50 x 0x18
	ld a,002h		;043e   ; de la pagina 2
	call 08312h		;0440   ; -> carg1 manda_bytes
	ret			;0443
cuadro_lee:		; lee 16 sectores desde el de la lista a 0x4000, manda el cuadro y lee_demo
	ld e,(hl)			;0444   ; el sector
	inc hl			;0445
	ld d,(hl)			;0446
	inc hl			;0447
	push hl			;0448
	ld hl,01000h		;0449   ; 16 sectores...
	call 08913h		;044c   ; -> carg1 lee_4000 | ...a 0x4000
	pop hl			;044f
	call cuadro_128		;0450   ; el cuadro
	call 089f7h		;0453   ; -> carg1 lee_demo | lee_demo
	ret			;0456
cuadro_128:		; cuatro trozos de 64 x 64 desde 0x4000 en (D, E) de la pagina A: DE + 0x4000, + 0xC040 y + 0x0140 entre uno y otro
	ld e,(hl)			;0457   ; y
	inc hl			;0458
	ld d,(hl)			;0459   ; x
	inc hl			;045a
	ld a,(hl)			;045b   ; la pagina
	ld hl,04000h		;045c   ; desde 0x4000
	call trozo_64		;045f   ; arriba a la izquierda
	ex de,hl			;0462
	ld bc,04000h		;0463
	add hl,bc			;0466   ; x + 64
	ex de,hl			;0467
	call trozo_64		;0468   ; arriba a la derecha
	ex de,hl			;046b
	ld bc,0c040h		;046c
	add hl,bc			;046f   ; x - 64, y + 64
	ex de,hl			;0470
	call trozo_64		;0471   ; abajo a la izquierda
	ex de,hl			;0474
	ld bc,00140h		;0475
	add hl,bc			;0478   ; DE + 0x0140
	ex de,hl			;0479
	call trozo_64		;047a   ; abajo a la derecha
	ret			;047d
trozo_64:		; un trozo de 64 x 64 desde HL; HL + 0x8000
	push af			;047e
	push de			;047f
	push hl			;0480
	ld bc,04040h		;0481   ; 64 x 64
	call 08312h		;0484   ; -> carg1 manda_bytes | lo manda
	pop hl			;0487
	ld a,h			;0488   ; HL...
	add a,080h		;0489   ; ...+ 0x8000
	ld h,a			;048b
	pop de			;048c
	pop af			;048d
	ret			;048e
grandes:		; dibujos de 256 x 128 de la lista HL: 32 sectores desde el suyo a 0x4000 y sus 8 trozos, hasta un 0xFF; luego lee_demo
	ld e,(hl)			;048f   ; el sector
	inc hl			;0490
	ld d,(hl)			;0491
	inc hl			;0492
	push hl			;0493
	ld hl,02000h		;0494   ; 32 sectores...
	call 08913h		;0497   ; -> carg1 lee_4000 | ...a 0x4000
	pop hl			;049a
	push hl			;049b
	call grande		;049c   ; el dibujo
	pop hl			;049f
	inc hl			;04a0   ; la entrada siguiente
	inc hl			;04a1
	inc hl			;04a2
	ld a,(hl)			;04a3   ; 0xFF?
	inc hl			;04a4
	inc a			;04a5
	jr nz,grandes		;04a6
	call 089f7h		;04a8   ; -> carg1 lee_demo | lee_demo
	ret			;04ab
grande:		; 8 trozos de 64 x 64 en (D, E) de la pagina de la entrada: cuatro a lo ancho y otra fila debajo
	ld e,(hl)			;04ac   ; y
	inc hl			;04ad
	ld d,(hl)			;04ae   ; x
	inc hl			;04af
	ld a,(hl)			;04b0   ; la pagina
	ld hl,04000h		;04b1   ; desde 0x4000
	ld b,008h		;04b4   ; 8 trozos
gr_uno:		; uno
	push bc			;04b6
	push af			;04b7
	push hl			;04b8
	push de			;04b9
	ld bc,04040h		;04ba   ; 64 x 64
	call 08312h		;04bd   ; -> carg1 manda_bytes | lo manda
	pop de			;04c0
	ld a,d			;04c1   ; x + 64...
	add a,040h		;04c2
	ld d,a			;04c4
	jr nc,gr_sig		;04c5   ; ...si da la vuelta...
	ld a,e			;04c7   ; ...y + 64
	add a,040h		;04c8
	ld e,a			;04ca
gr_sig:		; HL + 2 KB y los demas
	pop hl			;04cb
	ld a,h			;04cc   ; HL...
	add a,008h		;04cd   ; ...+ 2 KB
	ld h,a			;04cf
	pop af			;04d0
	pop bc			;04d1
	djnz gr_uno		;04d2   ; los 8
	ret			;04d4
prepara_c5:		; 0xC514 y 0xC515 a 0, 0xC518, 0xC51A y 0xC084 a 1, y lo de 0x04FE
	xor a			;04d5
	ld (0c514h),a		;04d6   ; 0xC514 = 0
	ld (0c515h),a		;04d9   ; 0xC515 = 0
	inc a			;04dc
	ld (0c518h),a		;04dd   ; 0xC518 = 1
	ld (0c51ah),a		;04e0   ; 0xC51A = 1
	ld (0c084h),a		;04e3   ; 0xC084 = 1
	call L_04FE		;04e6
	ret			;04e9
L_04EA:
	xor a			;04ea
	ld (0c519h),a		;04eb
	ld (0c512h),a		;04ee
	ld (0c550h),a		;04f1   ; el primer rival
	ld (0c590h),a		;04f4   ; el segundo rival
	ld (0c501h),a		;04f7
	ld (0c524h),a		;04fa
	ret			;04fd
L_04FE:
	ld a,000h		;04fe
	ld (0c53bh),a		;0500
	ld de,0c53dh		;0503
	ld hl,00514h		;0506
	ld bc,00010h		;0509
	ldir		;050c
	ld a,006h		;050e
	ld (0c103h),a		;0510   ; el puesto
	ret			;0513

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0514..0x0524  (16 bytes)
DATA_0514:
	defb 001h,001h,000h,000h,002h,001h,000h,000h,003h,001h,000h,000h,004h,001h,000h,000h	; 0514  ................

; ======================================================================
; CODIGO 0x0524..0x082d  (777 bytes)
; ======================================================================


L_0524:
	ld a,(0c047h)		;0524   ; el modo
	and a			;0527
	ret z			;0528
	cp 003h		;0529
	ret z			;052b
	ld a,(0c02ch)		;052c
	and a			;052f
	ret z			;0530
	ld a,(0c420h)		;0531   ; la carrera acabada?
	and a			;0534
	jp nz,L_04EA		;0535
	call mira_c502		;0538
	call rivales2		;053b
	call L_0831		;053e
	ret			;0541
rivales2:		; 0x07FD, 0x054D y, sin acarreo, 0x0625
	call L_07FD		;0542   ; la pista bajo el jugador
	call L_054D		;0545   ; las ternas
	ret c			;0548   ; aun no toca
	call L_0625		;0549   ; un rival nuevo
	ret			;054c   ; y vuelve
L_054D:
	call L_0557		;054d   ; el tramo de la pista
	call cada_16		;0550   ; la terna de cada 16 cuadros
	call L_05B0		;0553   ; y la de 0xC51A
	ret			;0556   ; y vuelve
L_0557:
	ld a,(0c039h)		;0557   ; el circuito
	ld hl,03558h		;055a
	call 0806bh		;055d   ; -> carg1 palabra_tabla
	ld a,(0c101h)		;0560   ; las vueltas que quedan
	cp 008h		;0563
	jr c,L_0569		;0565
	sub 008h		;0567
L_0569:
	call 08074h		;0569   ; -> carg1 suma_hl
	ld a,(hl)			;056c
	ld (0c516h),a		;056d
	ret			;0570
cada_16:		; cada 16 cuadros baja 0xC518; a 0, la siguiente terna de 0x0588 a 0xC517-0xC519
	ld a,(0c003h)		;0571   ; cada 16 cuadros
	and 00fh		;0574   ; de 0 a 15...
	ret nz			;0576   ; ...solo en el 0
	ld hl,0c518h		;0577   ; la cuenta
	dec (hl)			;057a   ; - 1
	ret nz			;057b   ; aun no
	call terna_c514		;057c   ; la terna siguiente
	ld hl,0c517h		;057f   ; a 0xC517-0xC519
	ld (hl),c			;0582   ; 0xC517 = C
	inc l			;0583   ; el siguiente
	ld (hl),b			;0584   ; 0xC518 = B
	inc l			;0585   ; el siguiente
	ld (hl),e			;0586   ; 0xC519 = E
	ret			;0587   ; y vuelve
terna_c514:		; la terna siguiente de la lista 0x3544[0xC516] (0xC515 + 1); con 0xFF detras, 0xC515 = 0xC514 = 0
	ld hl,03544h		;0588   ; las listas
	ld a,(0c516h)		;058b   ; la de 0xC516
	call 0806bh		;058e   ; -> carg1 palabra_tabla
	ld de,0c515h		;0591   ; la que toca...
	ld a,(de)			;0594
	inc a			;0595   ; ...y la siguiente
	ld (de),a			;0596
	dec a			;0597
	ld b,a			;0598
	add a,a			;0599   ; x 3
	add a,b			;059a
	call 08074h		;059b   ; -> carg1 suma_hl
	ld c,(hl)			;059e   ; C
	inc hl			;059f
	ld b,(hl)			;05a0   ; B
	inc hl			;05a1
	ld e,(hl)			;05a2   ; E
	inc hl			;05a3
	ld a,(hl)			;05a4
	cp 0ffh		;05a5   ; detras, 0xFF?
	ret nz			;05a7   ; no: vuelve
	xor a			;05a8
	ld (0c515h),a		;05a9   ; la lista acaba
	ld (0c514h),a		;05ac
	ret			;05af
L_05B0:
	ld hl,0c51ah		;05b0   ; la cuenta
	dec (hl)			;05b3   ; - 1
	jr nz,L_05CC		;05b4   ; aun no
	call L_05CE		;05b6   ; la terna siguiente
	ld hl,0c51ah		;05b9   ; a 0xC51A-0xC51C
	ld (hl),c			;05bc   ; 0xC51A = C
	inc l			;05bd   ; el siguiente
	ld (hl),b			;05be   ; 0xC51B = B
	inc l			;05bf   ; el siguiente
	ld (hl),e			;05c0   ; 0xC51C = E
	call L_0602		;05c1   ; hay sitio para otro rival?
	ret c			;05c4   ; no
	exx			;05c5   ; sin tocar HL
	ld hl,0c512h		;05c6   ; 0xC512 + 1: uno mas
	inc (hl)			;05c9   ; uno mas
	exx			;05ca   ; HL otra vez
	ret			;05cb   ; sin acarreo
L_05CC:
	scf			;05cc   ; acarreo...
	ret			;05cd   ; ...y vuelve
L_05CE:
	ld a,(0c103h)		;05ce   ; el puesto
	cp 006h		;05d1
	jr nc,L_05DA		;05d3
	ld hl,0377dh		;05d5
	jr L_05E3		;05d8
L_05DA:
	ld a,(0c517h)		;05da
	ld hl,03532h		;05dd
	call 0806bh		;05e0   ; -> carg1 palabra_tabla
L_05E3:
	ld de,0c514h		;05e3   ; la terna que toca...
	ld a,(de)			;05e6   ; su numero
	inc a			;05e7   ; ...y la siguiente
	ld (de),a			;05e8   ; guardado + 1
	dec a			;05e9   ; el de antes
	ld b,a			;05ea   ; x 3
	add a,a			;05eb   ; x 2...
	add a,b			;05ec   ; ...+ 1: x 3
	call 08074h		;05ed   ; -> carg1 suma_hl
	ld c,(hl)			;05f0   ; C
	inc hl			;05f1   ; siguiente
	ld b,(hl)			;05f2   ; B
	inc hl			;05f3   ; siguiente
	ld e,(hl)			;05f4   ; E
	inc hl			;05f5   ; siguiente
	ld a,(hl)			;05f6   ; detras, 0xFF?
	cp 0ffh		;05f7   ; 0xFF?
	jr z,L_05FC		;05f9   ; si: la lista acaba
	ret			;05fb   ; no: vuelve
L_05FC:
	ld a,000h		;05fc   ; 0...
	ld (0c514h),a		;05fe   ; ...en 0xC514
	ret			;0601   ; y vuelve
L_0602:
	ld hl,0c519h		;0602   ; el maximo
	ld a,(0c512h)		;0605   ; los que hay
	cp (hl)			;0608   ; ya estan todos
	jr nc,L_0623		;0609   ; si: acarreo
	ld hl,0c52bh		;060b
	ld a,001h		;060e
	add a,(hl)			;0610
	ld (hl),a			;0611
	jr nc,L_0616		;0612
	inc l			;0614
	inc (hl)			;0615
L_0616:
	ld hl,0c550h		;0616   ; el primero libre?
	ld a,(hl)			;0619   ; su tipo
	and a			;061a   ; 0?
	ret z			;061b   ; libre: el primero
	ld a,040h		;061c   ; el segundo (0x40 mas alla)
	add a,l			;061e   ; + 0x40...
	ld l,a			;061f   ; ...el segundo
	ld a,(hl)			;0620   ; su tipo
	and a			;0621   ; 0?
	ret z			;0622   ; libre: el segundo
L_0623:
	ccf			;0623   ; el acarreo al reves...
	ret			;0624   ; ...y vuelve
L_0625:
	call nuevo_rival		;0625   ; el rival a 0 con su tipo
	call calcula_c521		;0628   ; 0xC521
	ld a,(0c51ch)		;062b   ; 0xC51C?
	and a			;062e   ; 0?
	jr nz,L_0648		;062f   ; no: rivales6
	ld a,(0c51bh)		;0631   ; el tipo 0x80?
	cp 080h		;0634   ; 0x80?
	jr z,L_0654		;0636   ; si: rivales7
	call pon_velocidad		;0638
	call mira_c114		;063b
	call pon_15		;063e
	call pon_rival_lado		;0641
	call L_07E8		;0644
	ret			;0647
L_0648:
	call marca_c524		;0648
	jr nz,quita_rival		;064b
	call L_0682		;064d
	jr c,L_06C7		;0650
	jr quita_rival		;0652
L_0654:
	call marca_c524		;0654
	jr nz,quita_rival		;0657
	ld a,(0c103h)		;0659   ; el puesto
	cp 001h		;065c
	jr z,L_0665		;065e
	call elige_a		;0660
	jr nc,L_06C2		;0663
L_0665:
	ld a,(0c103h)		;0665   ; el puesto
	cp 005h		;0668
	jr z,quita_rival		;066a
	call L_0682		;066c
	jr c,L_06C7		;066f
	jr quita_rival		;0671
elige_a:		; la entrada de antes; con 0xC525, la velocidad y 0xC523
	call entrada_ant		;0673   ; la entrada de antes
	ld a,(0c525h)		;0676   ; 0xC525?
	and a			;0679
	jr z,L_06E8		;067a
	call pon_velocidad		;067c   ; la velocidad
	jp mira_c114		;067f   ; y 0xC523
L_0682:
	call L_06A3		;0682   ; la entrada
	ld a,(0c525h)		;0685
	and a			;0688   ; 0?
	jr nz,L_06E7		;0689   ; no: sin acarreo
	call pon_velocidad		;068b   ; la velocidad
	jp mira_c114		;068e   ; y 0xC523
quita_rival:		; el rival HL libre (tipo 0), uno menos y 0xC524 = 0
	xor a			;0691
	ld (hl),a			;0692   ; el tipo a 0
	ld hl,0c512h		;0693   ; los que hay...
	dec (hl)			;0696   ; ...uno menos
	ld (0c524h),a		;0697   ; 0xC524 = 0
	ret			;069a
entrada_ant:		; la entrada (0xC53B - 1) mod 4
	ld a,(0c53bh)		;069b   ; el contador de entradas...
	dec a			;069e   ; ...- 1...
	and 003h		;069f   ; ...de 0 a 3
	jr L_06A8		;06a1   ; a leerla
L_06A3:
	ld a,(0c53bh)		;06a3   ; el contador de entradas...
	and 003h		;06a6   ; ...de 0 a 3
L_06A8:
	exx			;06a8   ; HL a salvo
	ld (0c526h),a		;06a9
	ld hl,0c53dh		;06ac   ; las entradas
	add a,a			;06af   ; x 4
	add a,a			;06b0   ; por 4
	ld e,a			;06b1   ; en DE
	ld d,000h		;06b2
	add hl,de			;06b4   ; la entrada
	ld b,(hl)			;06b5   ; el primer byte
	inc hl			;06b6   ; el siguiente
	ld a,(hl)			;06b7   ; el segundo: la marca
	ld (0c525h),a		;06b8
	ld a,b			;06bb   ; el primero
	exx			;06bc   ; HL otra vez
	ld (hl),a			;06bd   ; el primero a (HL)...
	ld (0c51bh),a		;06be   ; ...y a 0xC51B
	ret			;06c1
L_06C2:
	call L_06D7		;06c2
	jr L_06CA		;06c5
L_06C7:
	call L_06DF		;06c7
L_06CA:
	call pon_15		;06ca
	call pon_rival_lado		;06cd
	call L_07E8		;06d0
	call pon_23		;06d3
	ret			;06d6   ; y vuelve
L_06D7:
	ld a,(0c53bh)		;06d7   ; el contador...
	dec a			;06da   ; ...- 1
	ld (0c53bh),a		;06db   ; guardado
	ret			;06de   ; y vuelve
L_06DF:
	ld a,(0c53bh)		;06df   ; el contador...
	inc a			;06e2   ; ...+ 1
	ld (0c53bh),a		;06e3   ; guardado
	ret			;06e6   ; y vuelve
L_06E7:
	scf			;06e7   ; acarreo...
L_06E8:
	ccf			;06e8   ; ...al reves
	ret			;06e9   ; y vuelve
marca_c524:		; 0xC524 = 1 si era 0
	ld a,(0c524h)		;06ea   ; 0xC524?
	and a			;06ed
	ret nz			;06ee   ; ya: nada
	ld a,001h		;06ef
	ld (0c524h),a		;06f1   ; 0xC524 = 1
	ret			;06f4
pon_23:		; en el rival HL, +0x23 = 0xC526 + 1, +0x24 = 0xC525 y +0x25 = 0xC523
	ld de,00023h		;06f5   ; HL + 0x23
	add hl,de			;06f8
	ld a,(0c526h)		;06f9
	inc a			;06fc
	ld (hl),a			;06fd   ; +0x23
	inc l			;06fe
	ld a,(0c525h)		;06ff
	ld (hl),a			;0702   ; +0x24
	inc l			;0703
	ld a,(0c523h)		;0704
	ld (hl),a			;0707   ; +0x25
	ret			;0708
nuevo_rival:		; borra los 64 bytes del rival HL, pone en +0 el tipo (0xC51B) y 0xFF en +0x23 y +0x2D
	push hl			;0709   ; el rival
	xor a			;070a   ; 64 bytes a 0
	ld (hl),a			;070b   ; el primero
	ld e,l			;070c   ; DE = HL + 1
	ld d,h			;070d   ; ...desde el siguiente
	ld bc,0003fh		;070e   ; 63 bytes mas
	inc e			;0711   ; DE + 1
	ldir		;0712   ; copia el 0 hacia delante
	pop hl			;0714   ; el rival
	ld a,(0c51bh)		;0715   ; +0 = 0xC51B
	ld (hl),a			;0718   ; a +0
	push hl			;0719   ; el rival a salvo
	ld de,00023h		;071a   ; +0x23...
	add hl,de			;071d   ; HL + 0x23
	ld c,0ffh		;071e   ; ...= 0xFF
	ld (hl),c			;0720   ; 0xFF
	ld de,0000ah		;0721   ; +0x2D = 0xFF
	add hl,de			;0724   ; HL + 0x0A
	ld (hl),c			;0725   ; +0x2D
	pop hl			;0726   ; el rival
	ret			;0727   ; y vuelve
calcula_c521:		; 0xC521 = 0 si 0xC51D y 0xC51E (5 bits) son 0; 1 si solo 0xC51E; 2 si 0xC51D; 0xC520 = 0
	ld de,00000h		;0728   ; D = E = 0
	ld a,(0c51dh)		;072b   ; 0xC51D...
	and 01fh		;072e   ; sus 5 bits
	ld b,a			;0730   ; en B
	ld a,(0c51eh)		;0731   ; ...y 0xC51E
	and 01fh		;0734   ; sus 5 bits
	ld c,a			;0736   ; en C
	add a,b			;0737   ; los dos juntos...
	and a			;0738   ; ...0?
	jr z,L_0744		;0739   ; los dos 0: 0
	inc d			;073b   ; 2...
	inc d			;073c   ; ...2
	ld a,b			;073d   ; 0xC51D...
	ld e,b			;073e   ; ...a E
	and a			;073f   ; 0?
	jr nz,L_0744		;0740   ; ...si 0xC51D no es 0
	ld e,c			;0742   ; E = 0xC51E
	dec d			;0743   ; ...1 si no
L_0744:
	ld a,d			;0744   ; el resultado
	ld (0c521h),a		;0745   ; 0xC521
	ld e,000h		;0748   ; 0...
	ld a,e			;074a   ; ...en A
	ld (0c520h),a		;074b   ; 0xC520 = 0
	ret			;074e   ; y vuelve
pon_velocidad:		; en el rival HL, +0x13/+0x14 = la velocidad de la tabla 0x37EC[0xC521][tipo - 1][0xC520]
	push hl			;074f   ; el rival a salvo
	ld de,00013h		;0750   ; HL + 0x13
	add hl,de			;0753
	push hl			;0754   ; a salvo
	ld hl,037ech		;0755   ; la tabla
	ld a,(0c521h)		;0758   ; por 0xC521
	call 0806bh		;075b   ; -> carg1 palabra_tabla
	ld a,(0c51bh)		;075e   ; por el tipo...
	dec a			;0761   ; ...- 1
	call 0806bh		;0762   ; -> carg1 palabra_tabla
	ld a,(0c520h)		;0765   ; por 0xC520
	call 0806bh		;0768   ; -> carg1 palabra_tabla
	ex de,hl			;076b   ; la velocidad en DE
	pop hl			;076c
	ld (hl),e			;076d   ; +0x13
	inc l			;076e
	ld (hl),d			;076f   ; +0x14
	pop hl			;0770   ; el rival
	ret			;0771   ; y vuelve
mira_c114:		; 0xC523 = 0 si 0xC114 < DE (la posicion que dejo pon_13), 1 si no
	push hl			;0772   ; HL a salvo
	ld hl,(0c114h)		;0773   ; 0xC114
	call compara		;0776   ; con DE
	ld a,000h		;0779   ; 0...
	jr c,L_077E		;077b   ; ...si es menor
	inc a			;077d   ; 1 si no
L_077E:
	ld (0c523h),a		;077e   ; guardado
	pop hl			;0781   ; HL otra vez
	ret			;0782   ; y vuelve
pon_15:		; en el rival HL, +0x15..+0x18 = 4 bytes de 0xC535 (con 0xC523) o de 0xC110
	push hl			;0783   ; el rival a salvo
	ld de,00015h		;0784   ; +0x15
	add hl,de			;0787   ; HL + 0x15...
	ex de,hl			;0788   ; ...en DE
	ld a,(0c523h)		;0789   ; 0xC523?
	and a			;078c   ; 0?
	ld hl,0c535h		;078d   ; si no: desde 0xC535
	jr nz,L_0795		;0790   ; no es 0
	ld hl,0c110h		;0792   ; si es 0: desde 0xC110
L_0795:
	ld bc,00004h		;0795   ; 4 bytes
	ldir		;0798   ; copiados
	pop hl			;079a   ; el rival
	ret			;079b   ; y vuelve
pon_rival_lado:		; en el rival HL (+0x1A): segun 0xC523, la velocidad y 0x07CB
	push hl			;079c   ; el rival a salvo
	ld de,0001ah		;079d   ; HL + 0x1A
	add hl,de			;07a0
	ld a,(0c523h)		;07a1   ; 0xC523?
	and a			;07a4
	jr nz,L_07B3		;07a5
	ld a,(0c115h)		;07a7   ; la velocidad (byte alto)
	cp 010h		;07aa   ; 16 o mas?
	jr c,L_07B3		;07ac
	call mira_pista_c51d		;07ae   ; mira la pista
	jr c,L_07E4		;07b1
L_07B3:
	ld a,(0c502h)		;07b3
	ld de,00080h		;07b6
	and 0f0h		;07b9
	jr nz,L_07C0		;07bb
	ld de,0ff80h		;07bd
L_07C0:
	ld (hl),e			;07c0   ; +0x1A
	inc l			;07c1   ; el siguiente
	ld (hl),d			;07c2   ; +0x1B
	inc l			;07c3   ; el siguiente
	ld a,(0c101h)		;07c4   ; las vueltas que quedan
	inc l			;07c7   ; el siguiente
	ld (hl),a			;07c8   ; +0x1D
	pop hl			;07c9   ; el rival
	ret			;07ca
mira_pista_c51d:		; acarreo si 0xC51D (sin el bit 5) tiene el bit 7 y prueba_c502b, o si no, si 0xC502 tiene los bits 0-1
	ld a,(0c51dh)		;07cb   ; 0xC51D...
	and 0dfh		;07ce   ; ...sin el bit 5
	ret z			;07d0   ; 0: sin acarreo
	rla			;07d1   ; el bit 7?
	jr c,prueba_c502b		;07d2
	ld a,(0c502h)		;07d4   ; 0xC502...
	and 003h		;07d7   ; ...bits 0-1
	ret z			;07d9
	scf			;07da   ; acarreo
	ret			;07db
prueba_c502b:		; 0xC502 bits 6-7
	ld a,(0c502h)		;07dc   ; 0xC502 bits 6-7
	and 0c0h		;07df   ; los bits 6 y 7
	ret z			;07e1   ; sin ellos: sin acarreo
	scf			;07e2   ; acarreo
	ret			;07e3   ; y vuelve
L_07E4:
	pop hl			;07e4
	jp quita_rival		;07e5
L_07E8:
	ld a,(hl)			;07e8   ; el tipo
	dec a			;07e9   ; - 1
	ld de,0000ah		;07ea   ; +0x0A
	add hl,de			;07ed   ; HL + 0x0A
	push hl			;07ee   ; a salvo
	ld hl,0379ch		;07ef
	call 0806bh		;07f2   ; -> carg1 palabra_tabla
	pop de			;07f5   ; a donde
	ld bc,00008h		;07f6   ; 8 bytes
	ldir		;07f9   ; copiados
	ex de,hl			;07fb   ; HL detras
	ret			;07fc   ; y vuelve
L_07FD:
	ld hl,(0c110h)		;07fd   ; copia de 0xC110...
	ld (0c535h),hl		;0800   ; ...a 0xC535
	ld hl,(0c112h)		;0803   ; ...y 0xC112
	ld (0c537h),hl		;0806   ; ...a 0xC537
	ld a,000h		;0809   ; A = 0...
	call mira_pista_hl		;080b   ; la pista
	ld (0c51dh),a		;080e   ; ...0xC51D
	ld a,003h		;0811   ; A = 3...
	call mira_pista_hl		;0813   ; la pista
	ld (0c51eh),a		;0816   ; ...0xC51E
	ld a,00dh		;0819
	call 08074h		;081b   ; -> carg1 suma_hl
	call dentro		;081e   ; dentro?
	ld a,000h		;0821   ; 0...
	jr c,L_0826		;0823   ; ...si
	inc a			;0825   ; 1 si no
L_0826:
	ld (0c533h),a		;0826   ; 0xC533
	ld (0c537h),hl		;0829   ; 0xC537 = HL
	ret			;082c   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x082d..0x0831  (4 bytes)
DATA_082D:
	defb 0c9h,0edh,05fh,0c9h	; 082d

; ======================================================================
; CODIGO 0x0831..0x08bc  (139 bytes)
; ======================================================================


L_0831:
	ld ix,0c550h		;0831   ; el primer rival
	call L_0840		;0835
	ld ix,0c590h		;0838   ; el segundo rival
	call L_0840		;083c
	ret			;083f
L_0840:
	inc (ix+028h)		;0840   ; + 1 cada cuadro
	ld a,(ix+000h)		;0843   ; activo?
	and a			;0846   ; 0?
	ret z			;0847   ; no esta: nada
	call pon_29		;0848   ; +0x29
	ld a,006h		;084b
	call mira_pista_rival		;084d
	ld (ix+008h),a		;0850
	ld b,a			;0853
	ld a,000h		;0854
	call mira_pista_rival		;0856
	ld (ix+02ch),a		;0859
	call pon_c51d		;085c   ; los lados
	call baja_0d		;085f   ; +0x0D
	jr nz,L_0873		;0862   ; aun no
	or (ix+002h)		;0864
	and 0c0h		;0867
	jr z,L_0870		;0869
	call L_08AB		;086b
	jr L_0873		;086e
L_0870:
	call L_08C2		;0870   ; y la hace
L_0873:
	call L_0B49		;0873   ; la aceleracion
	call tope_9		;0876   ; lo torcido, con tope
	call rival_mueve		;0879   ; se mueve
	call empujon		;087c   ; los empujones
	call L_0F94		;087f   ; lo de su tipo
	call L_11EC		;0882   ; se ve?
	call L_133A		;0885   ; adelanta o le adelantan
	ret			;0888   ; y vuelve
pon_c51d:		; 0xC51E = A, 0xC51D = B, 0xC521 y el rival +0x30 = 0xC521, +0x31 = 0xC520
	ld (0c51eh),a		;0889   ; 0xC51E
	ld a,b			;088c
	ld (0c51dh),a		;088d   ; 0xC51D
	ex af,af'			;0890
	call calcula_c521		;0891   ; 0xC521
	ld a,(0c521h)		;0894
	ld (ix+030h),a		;0897   ; a +0x30
	ld a,(0c520h)		;089a
	ld (ix+031h),a		;089d   ; a +0x31
	ex af,af'			;08a0
	ret			;08a1
baja_0d:		; +0x0D - 1 sin bajar de 1 (Z cuando ya era 1)
	ld a,(ix+00dh)		;08a2   ; +0x0D
	dec a			;08a5   ; - 1
	ret z			;08a6   ; a 1 se queda
	ld (ix+00dh),a		;08a7   ; guardado
	ret			;08aa   ; y vuelve (NZ)
L_08AB:
	ld (ix+002h),080h		;08ab
	ld a,(ix+00ah)		;08af
	cp 003h		;08b2
	jr c,L_08B9		;08b4
	ld (0c52ah),a		;08b6
L_08B9:
	call 0807eh		;08b9   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x08bc..0x08c2  (6 bytes)
DATA_08BC:
	defb 0d9h,008h,0f4h,008h,00bh,009h	; 08bc

; ======================================================================
; CODIGO 0x08c2..0x08d3  (17 bytes)
; ======================================================================


L_08C2:
	ld (ix+002h),020h		;08c2
	ld a,(ix+00bh)		;08c6
	cp 003h		;08c9
	jr c,L_08D0		;08cb
	ld (0c52ah),a		;08cd
L_08D0:
	call 0807eh		;08d0   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x08d3..0x08d9  (6 bytes)
DATA_08D3:
	defb 01eh,009h,01fh,009h,036h,009h	; 08d3

; ======================================================================
; CODIGO 0x08d9..0x08e6  (13 bytes)
; ======================================================================


L_08D9:
	ld a,(ix+001h)		;08d9
	cp 007h		;08dc
	jr c,L_08E3		;08de
	ld (0c52ah),a		;08e0
L_08E3:
	call 0807eh		;08e3   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x08e6..0x08f4  (14 bytes)
DATA_08E6:
	defb 049h,009h,04eh,009h,054h,009h,064h,009h,06ah,009h,06fh,009h,07ch,009h	; 08e6  I.N.T.d.j.o.|.

; ======================================================================
; CODIGO 0x08f4..0x0901  (13 bytes)
; ======================================================================


L_08F4:
	ld a,(ix+001h)		;08f4
	cp 005h		;08f7
	jr c,L_08FE		;08f9
	ld (0c52ah),a		;08fb
L_08FE:
	call 0807eh		;08fe   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0901..0x090b  (10 bytes)
DATA_0901:
	defb 049h,009h,04eh,009h,054h,009h,064h,009h,07ch,009h	; 0901  I.N.T.d.|.

; ======================================================================
; CODIGO 0x090b..0x0918  (13 bytes)
; ======================================================================


L_090B:
	ld a,(ix+001h)		;090b
	cp 003h		;090e
	jr c,L_0915		;0910
	ld (0c52ah),a		;0912
L_0915:
	call 0807eh		;0915   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0918..0x091e  (6 bytes)
DATA_0918:
	defb 049h,009h,04eh,009h,07ch,009h	; 0918

; ======================================================================
; CODIGO 0x091e..0x0930  (18 bytes)
; ======================================================================


L_091E:
	ret			;091e   ; y vuelve
L_091F:
	call L_0A73		;091f   ; la mitad de las veces...
	ret z			;0922   ; ...nada
	ld a,(ix+001h)		;0923   ; el paso
	cp 003h		;0926
	jr c,L_092D		;0928
	ld (0c52ah),a		;092a
L_092D:
	call 0807eh		;092d   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0930..0x0936  (6 bytes)
DATA_0930:
	defb 089h,009h,094h,009h,09dh,009h	; 0930

; ======================================================================
; CODIGO 0x0936..0x0943  (13 bytes)
; ======================================================================


L_0936:
	ld a,(ix+001h)		;0936
	cp 003h		;0939
	jr c,L_0940		;093b
	ld (0c52ah),a		;093d
L_0940:
	call 0807eh		;0940   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0943..0x0949  (6 bytes)
DATA_0943:
	defb 089h,009h,0a4h,009h,0adh,009h	; 0943

; ======================================================================
; CODIGO 0x0949..0x0ab0  (359 bytes)
; ======================================================================


L_0949:
	call L_09C3		;0949
	jr L_09BF		;094c
L_094E:
	call mueve		;094e
	ret nc			;0951
	jr L_09BF		;0952
paso_vuelve:		; 0x0A4D y, si 0x0A79 (A = 3) no tiene los bits 6-7, el otro lado y paso siguiente
	call mueve2		;0954   ; hacia el lado
	ld a,003h		;0957   ; la columna 3 de la pista
	call mira_pista_rival		;0959   ; que hay alli
	and 0c0h		;095c   ; libre?
	ret nz			;095e   ; no: espera
	call L_09E7		;095f   ; al otro lado
	jr L_09BF		;0962   ; y paso siguiente
L_0964:
	call mueve		;0964   ; se mueve
	ret nc			;0967   ; aun no llega
	jr L_09BF		;0968   ; llego: paso siguiente
L_096A:
	call L_09C3		;096a   ; al lado
	jr L_09BF		;096d   ; y paso siguiente
paso_c68:		; 0x0A57 y, sin el bit 5 de 0x0A79 (A = 2), paso siguiente
	call frena_y_mueve		;096f   ; frena y vuelve
	ld a,002h		;0972   ; la columna 2
	call mira_pista_rival		;0974   ; que hay alli
	and 020h		;0977   ; bit 5?
	ret nz			;0979   ; si: espera
	jr L_09BF		;097a   ; no: paso siguiente
paso_fin:		; 0x0A4D y, con el bit 5 de 0x0A79 (A = 0), se acaba la maniobra
	call mueve2		;097c   ; hacia el lado
	ld a,000h		;097f   ; la columna 0
	call mira_pista_rival		;0981   ; que hay alli
	and 020h		;0984   ; bit 5?
	ret z			;0986   ; no: sigue
	jr L_09B4		;0987   ; si: se acaba
paso_c82:		; con +0x23 >= 0x58 se acaba; si no, paso siguiente
	ld a,(ix+023h)		;0989   ; +0x23...
	cp 058h		;098c   ; ...>= 0x58?
	jp nc,L_09B4		;098e   ; si: se acaba
	jp L_09BF		;0991   ; no: paso siguiente
L_0994:
	call bit_azar		;0994   ; un bit al azar...
	ld (ix+006h),a		;0997   ; ...a +6
	jp L_09BF		;099a   ; y paso siguiente
L_099D:
	call mueve		;099d   ; se mueve
	ret nc			;09a0   ; aun no
	jp L_09B4		;09a1   ; llego: se acaba
L_09A4:
	ld a,(0c502h)		;09a4   ; 0xC502...
	ld (ix+006h),a		;09a7   ; ...a +6
	jp L_09BF		;09aa   ; y paso siguiente
L_09AD:
	call mueve		;09ad   ; se mueve
	ret nc			;09b0   ; aun no
	jp L_09B4		;09b1   ; llego: se acaba
L_09B4:
	xor a			;09b4   ; todo a 0
	ld (ix+001h),a		;09b5   ; el paso
	ld (ix+002h),a		;09b8   ; la maniobra
	ld (ix+006h),a		;09bb   ; el lado objetivo
	ret			;09be   ; y vuelve
L_09BF:
	inc (ix+001h)		;09bf   ; el paso + 1
	ret			;09c2   ; y vuelve
L_09C3:
	ld bc,0030ch		;09c3   ; B = 0x03, C = 0x0C
	ld d,007h		;09c6   ; D = 7
	ld a,(ix+008h)		;09c8   ; +8
	rla			;09cb   ; el bit 7...
	jr c,$+6		;09cc
	ld bc,0c030h		;09ce   ; B = 0xC0, C = 0x30
	ld d,0e0h		;09d1   ; D = 0xE0
	ld a,(ix+023h)		;09d3   ; +0x23
	cp 058h		;09d6   ; ...>= 0x58?
	jr c,L_09E2		;09d8   ; no: el primero
	ld a,(0c502h)		;09da   ; 0xC502
	and d			;09dd   ; con los bits D?
	and a			;09de   ; 0?
	jr z,L_09E2		;09df   ; no: el primero
	ld b,c			;09e1   ; el segundo
L_09E2:
	ld a,b			;09e2   ; el elegido...
	ld (ix+006h),a		;09e3   ; ...a +6
	ret			;09e6   ; y vuelve
L_09E7:
	ld bc,0c030h		;09e7   ; B = 0xC0, C = 0x30
	ld d,0e0h		;09ea   ; D = 0xE0
	ld a,(ix+008h)		;09ec   ; +8
	rla			;09ef   ; el bit 7...
	jr c,$+6		;09f0
	ld bc,0030ch		;09f2   ; B = 0x03, C = 0x0C
	ld d,007h		;09f5   ; D = 7
	ld a,(ix+023h)		;09f7   ; +0x23
	cp 058h		;09fa   ; ...>= 0x58?
	jr c,L_0A06		;09fc   ; no: el primero
	ld a,(0c502h)		;09fe   ; 0xC502
	and d			;0a01   ; con los bits D?
	and a			;0a02   ; 0?
	jr z,L_0A06		;0a03   ; no: el primero
	ld b,c			;0a05   ; el segundo
L_0A06:
	ld a,b			;0a06   ; el elegido...
	ld (ix+006h),a		;0a07   ; ...a +6
	ret			;0a0a   ; y vuelve
mueve:		; si +6 y +7 no tienen bits en comun, +9 += +0x0C (o -, segun cual es mayor) y sin acarreo; si los tienen, frena +9 (0x0A27)
	ld a,(ix+006h)		;0a0b   ; el objetivo
	ld b,a			;0a0e   ; guardado
	and (ix+007h)		;0a0f   ; ya alli?
	jr nz,frena_9		;0a12   ; si: frena
acelera_9:		; +9 += +0x0C (o -= si +6 < +7)
	ld a,b			;0a14   ; el objetivo
	cp (ix+007h)		;0a15   ; +6 < +7?
	ld a,(ix+00ch)		;0a18   ; el paso
	jr c,L_0A1F		;0a1b   ; si: hacia arriba
	neg		;0a1d   ; si no, hacia abajo
L_0A1F:
	add a,(ix+009h)		;0a1f   ; + +9
	ld (ix+009h),a		;0a22   ; guardado
	or a			;0a25   ; sin acarreo
	ret			;0a26   ; y vuelve
frena_9:		; +9 hacia 0 en +0x0C; a 0, acarreo
	ld a,(ix+009h)		;0a27   ; +9
	ld b,a			;0a2a   ; guardado
	and a			;0a2b   ; 0?
	jr z,L_0A47		;0a2c   ; ya 0
	ld c,000h		;0a2e   ; C = 0: positivo
	rl b		;0a30   ; el signo
	jr nc,L_0A37		;0a32   ; positivo?
	neg		;0a34   ; sin signo
	inc c			;0a36   ; C = 1: era negativo
L_0A37:
	sub (ix+00ch)		;0a37   ; menos el paso
	jr c,L_0A47		;0a3a   ; pasa de 0
	srl c		;0a3c   ; el signo otra vez
	jr nc,L_0A42		;0a3e   ; positivo?
	neg		;0a40   ; negativo otra vez
L_0A42:
	ld (ix+009h),a		;0a42   ; guardado
	or a			;0a45   ; sin acarreo
	ret			;0a46   ; y vuelve
L_0A47:
	ld (ix+009h),000h		;0a47   ; +9 = 0
	scf			;0a4b   ; acarreo
	ret			;0a4c   ; y vuelve
mueve2:		; si +7 y +6 no tienen bits en comun, acelera_9
	ld a,(ix+007h)		;0a4d   ; la franja de ahora
	ld b,a			;0a50   ; guardada
	and (ix+006h)		;0a51   ; ya en el objetivo?
	ret nz			;0a54   ; si: nada
	jr acelera_9		;0a55   ; si no, hacia el
frena_y_mueve:		; frena_9 y acelera_9 hacia +6
	call frena_9		;0a57   ; frena
	ld a,(ix+006h)		;0a5a   ; el objetivo
	call acelera_9		;0a5d   ; hacia el
	ret			;0a60   ; y vuelve
bit_azar:		; A = 1 << (R and 7) (0 = +7)
	call L_0B2B		;0a61   ; R
	and 007h		;0a64   ; de 0 a 7
	jr z,L_0A6F		;0a66   ; 0: la franja de ahora
	ld b,a			;0a68   ; cuantas vueltas
	ld a,001h		;0a69   ; desde 1
L_0A6B:
	rla			;0a6b   ; un bit a la izquierda
	djnz L_0A6B		;0a6c   ; las que toque
	ret			;0a6e   ; y vuelve
L_0A6F:
	ld a,(ix+007h)		;0a6f   ; la franja de ahora
	ret			;0a72   ; y vuelve
L_0A73:
	call L_0B2B		;0a73   ; R
	and 001h		;0a76   ; el bit 0
	ret			;0a78   ; y vuelve
mira_pista_rival:		; A = byte de la pista en la posicion del rival (+0x29) + la columna A
	exx			;0a79   ; a salvo
	call L_0A99		;0a7a   ; la columna
	ld l,(ix+029h)		;0a7d   ; +0x29
	ld h,(ix+02ah)		;0a80   ; ...su posicion en la pista
	call pista_en		;0a83   ; el byte
	call pista_bits		;0a86   ; sus bits
	exx			;0a89   ; otra vez
	ret			;0a8a   ; y vuelve
mira_pista_hl:		; A = byte de la pista en la posicion HL + la columna A
	push hl			;0a8b   ; HL a salvo
	ex de,hl			;0a8c   ; HL = la columna
	call L_0A99		;0a8d   ; columna
	ex de,hl			;0a90   ; la posicion en HL, la columna en DE
	call pista_en		;0a91   ; el byte
	call pista_bits		;0a94   ; sus bits
	pop hl			;0a97   ; HL otra vez
	ret			;0a98   ; y vuelve
L_0A99:
	ld hl,00ab0h		;0a99   ; la tabla
	call 08074h		;0a9c   ; -> carg1 suma_hl
	ld a,(hl)			;0a9f   ; la columna
	ret			;0aa0   ; y vuelve
pista_bits:		; los 6 bits de abajo del byte de la pista, con el signo de 0x0AB7
	and 03fh		;0aa1   ; 6 bits
	ld c,a			;0aa3   ; guardados
	call pista_signo		;0aa4   ; el signo
	cp c			;0aa7   ; igual?
	jr z,L_0AAC		;0aa8   ; si: tal cual
	neg		;0aaa   ; si no, en negativo
L_0AAC:
	and 01fh		;0aac   ; 5 bits
	or b			;0aae   ; con B
	ret			;0aaf   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0ab0..0x0ab7  (7 bytes)
DATA_0AB0:
	defb 000h,003h,006h,008h,00ah,00ch,00eh	; 0ab0

; ======================================================================
; CODIGO 0x0ab7..0x0cc1  (522 bytes)
; ======================================================================


pista_signo:		; B = 0x20, 0x40 o 0x80 segun A
	ld b,020h		;0ab7   ; 0x20
	and a			;0ab9   ; 0?
	ret z			;0aba   ; A = 0: ya
	sla b		;0abb   ; 0x40
	bit 5,a		;0abd   ; bit 5?
	ret z			;0abf   ; no: 0x40
	or 0e0h		;0ac0   ; negativo...
	sla b		;0ac2   ; ...0x80
	ret			;0ac4   ; y vuelve
pista_en:		; el byte de la pista en el tramo HL + A (dando la vuelta)
	call 08074h		;0ac5   ; -> carg1 suma_hl | + A
	call dentro		;0ac8   ; dando la vuelta
	ex de,hl			;0acb
	ld hl,0cc02h		;0acc   ; la pista
	add hl,de			;0acf
	ld a,(hl)			;0ad0   ; el byte
	ret			;0ad1
dentro:		; si HL >= la palabra de 0xCC00 (el largo de la pista), HL - ese largo
	push de			;0ad2   ; DE a salvo
	ld de,(0cc00h)		;0ad3   ; el largo
	call compara		;0ad7   ; por debajo: ya
	jr c,L_0ADF		;0ada   ; por debajo: tal cual
	and a			;0adc   ; sin acarreo
	sbc hl,de		;0add   ; menos el largo
L_0ADF:
	pop de			;0adf   ; DE otra vez
	ret			;0ae0   ; y vuelve
mira_c502:		; 0xC507 y 0xC502 (0x0AEB)
	call mira_c112		;0ae1   ; 0xC507
	call lado_c404		;0ae4   ; el bit del lado
	ld (0c502h),a		;0ae7   ; a 0xC502
	ret			;0aea   ; y vuelve
lado_c404:		; A = un bit segun 0xC404 - 0x80: de 16 en 16 hacia un lado u otro; desde 64, 0x80 o 0x01
	ld c,000h		;0aeb   ; C = 0: cuantas veces 16
	ld a,(0c404h)		;0aed   ; 0xC404 - 0x80
	sub 080h		;0af0   ; ...- 0x80
	ld d,a			;0af2   ; guardado
	rla			;0af3   ; negativo?
	ld a,d			;0af4   ; el lado
	jr nc,L_0AF9		;0af5   ; positivo?
	neg		;0af7   ; sin signo
L_0AF9:
	cp 040h		;0af9   ; 64 o mas?
	jr nc,extremo		;0afb   ; si: un extremo
cuenta16:		; cuantas veces 16
	sub 010h		;0afd   ; - 16
	inc c			;0aff   ; una mas
	jr nc,cuenta16		;0b00   ; aun cabe otra
	ld b,c			;0b02   ; B = cuantas
	ld a,d			;0b03   ; el lado
	and 080h		;0b04   ; hacia donde?
	jr nz,rota_i		;0b06   ; a la izquierda
	ld a,010h		;0b08   ; desde 0x10
L_0B0A:
	rra			;0b0a   ; un bit a la derecha
	djnz L_0B0A		;0b0b   ; B veces
	ret			;0b0d   ; y vuelve
rota_i:		; hacia la izquierda
	ld a,008h		;0b0e   ; desde 0x08
L_0B10:
	rlca			;0b10   ; un bit a la izquierda
	djnz L_0B10		;0b11   ; B veces
	ret			;0b13   ; y vuelve
extremo:		; 0x80 o 0x01
	ld c,080h		;0b14   ; 0x80...
	ld a,d			;0b16   ; el lado
	and 080h		;0b17   ; ...hacia un lado
	jr nz,L_0B1D		;0b19   ; negativo: 0x80
	ld c,001h		;0b1b   ; 0x01 hacia el otro
L_0B1D:
	ld a,c			;0b1d   ; el bit
	ret			;0b1e   ; y vuelve
mira_c112:		; 0xC507 = byte de la pista en 0xC112
	ld a,000h		;0b1f   ; columna 0
	ld hl,(0c112h)		;0b21   ; el tramo del jugador
	call mira_pista_hl		;0b24   ; el byte
	ld (0c507h),a		;0b27   ; 0xC507
	ret			;0b2a   ; y vuelve
L_0B2B:
	ld a,r		;0b2b   ; el registro de refresco: al azar
	ret			;0b2d   ; y vuelve
tope_9:		; +9 entre -16 y 16
	ld a,(ix+009h)		;0b2e   ; lo torcido
	ld b,a			;0b31   ; guardado
	and 080h		;0b32   ; el signo
	ld c,a			;0b34   ; en C
	ld a,b			;0b35   ; lo torcido
	jr z,tope16		;0b36   ; positivo: tal cual
	neg		;0b38   ; sin signo
tope16:		; 16 como mucho
	ld b,010h		;0b3a   ; 16
	cp b			;0b3c   ; pasa de 16?
	ret c			;0b3d   ; menos: ya
	ld a,c			;0b3e   ; el signo
	and a			;0b3f   ; positivo?
	ld a,b			;0b40   ; 16
	jr z,L_0B45		;0b41   ; si
	neg		;0b43   ; negativo
L_0B45:
	ld (ix+009h),a		;0b45   ; guardado
	ret			;0b48   ; y vuelve
L_0B49:
	call L_0B71		;0b49
	call rival_aceleracion		;0b4c
	ret			;0b4f
rival_aceleracion:		; la aceleracion del rival segun su tipo y si acelera (+0x0F): de la tabla 0x428F
	ld c,(ix+000h)		;0b50   ; el tipo...
	dec c			;0b53   ; ...- 1
	ld a,(ix+00fh)		;0b54   ; acelera?
	and a			;0b57
	jr z,L_0B63		;0b58   ; no
	ld a,c			;0b5a
	ld hl,0428fh		;0b5b   ; la tabla
	call 0806bh		;0b5e   ; -> carg1 palabra_tabla
	jr L_0B6A		;0b61
L_0B63:
	ld a,c			;0b63
	ld hl,0429fh		;0b64
	call 0806bh		;0b67   ; -> carg1 palabra_tabla
L_0B6A:
	ld (ix+010h),l		;0b6a   ; +0x10 = L
	ld (ix+011h),h		;0b6d   ; +0x11 = H
	ret			;0b70   ; y vuelve
L_0B71:
	ld a,(ix+033h)		;0b71
	and a			;0b74
	ld a,000h		;0b75
	jr nz,L_0B90		;0b77
mira_objetivo:		; calcula la velocidad objetivo (0x0B94) y +0x0F = 1 si la velocidad (+0x13) no la pasa, 0 si la pasa
	call velocidad_objetivo		;0b79   ; el objetivo
	ld e,(ix+013h)		;0b7c   ; la velocidad
	ld d,(ix+014h)		;0b7f   ; en DE
	ld l,(ix+02eh)		;0b82   ; el objetivo
	ld h,(ix+02fh)		;0b85   ; en HL
	call compara		;0b88   ; objetivo < velocidad?
	ld a,000h		;0b8b   ; frenar
	jr c,L_0B90		;0b8d   ; si: frenar
	inc a			;0b8f   ; acelerar
L_0B90:
	ld (ix+00fh),a		;0b90   ; +0x0F
	ret			;0b93   ; y vuelve
velocidad_objetivo:		; +0x2E/+0x2F = la palabra de 0x37EC[+0x30][tipo - 1] + (+0x31) x 256, - 0x1000 si va mas despacio (bit 0 de +0x3A)
	ld c,(ix+000h)		;0b94   ; el tipo
	ld a,(ix+030h)		;0b97   ; +0x30
	ld hl,037ech		;0b9a   ; la tabla
	call 0806bh		;0b9d   ; -> carg1 palabra_tabla
	ld a,c			;0ba0   ; el tipo...
	dec a			;0ba1   ; ...- 1
	call 0806bh		;0ba2   ; -> carg1 palabra_tabla
	call de_31		;0ba5   ; + (+0x31) x 256
	add hl,de			;0ba8
	ld e,(hl)			;0ba9   ; la palabra
	inc hl			;0baa
	ld d,(hl)			;0bab
	call menos_1000		;0bac   ; - 0x1000?
	add hl,de			;0baf   ; sumado
	ld (ix+02eh),l		;0bb0   ; +0x2E
	ld (ix+02fh),h		;0bb3   ; +0x2F
	ret			;0bb6
de_31:		; DE = (+0x31) x 256
	ld a,(ix+031h)		;0bb7   ; +0x31...
	ld d,a			;0bba   ; ...en D
	ld e,000h		;0bbb   ; E = 0
	ret			;0bbd   ; y vuelve
menos_1000:		; HL = 0xF000 (- 0x1000) si el bit 0 de +0x3A, 0 si no
	ld hl,00000h		;0bbe   ; 0
	ld a,(ix+03ah)		;0bc1   ; +0x3A
	rra			;0bc4   ; bit 0?
	ret nc			;0bc5   ; no: 0
	ld h,0f0h		;0bc6   ; - 0x1000
	ret			;0bc8
rival_mueve:		; velocidad, avance, lado, distancia al jugador, franja, linea de pantalla, x de pantalla y lo demas
	call acelera		;0bc9   ; velocidad += aceleracion
	call velocidad_x2		;0bcc   ; x 2 en +0x26
	call L_0C15		;0bcf   ; avance por la pista
	call L_0C65		;0bd2   ; movimiento de lado
	call distancia		;0bd5   ; distancia al jugador
	call pon_franja		;0bd8   ; la franja
	call L_0D8A		;0bdb   ; la linea de pantalla
	call L_0DAC		;0bde   ; la x de pantalla
	call figura		;0be1   ; su figura
	ret			;0be4   ; y vuelve
acelera:		; velocidad (+0x13/+0x14) += aceleracion (+0x10/+0x11); si pasa de 0xF000 (por debajo de 0), 0
	ld a,(ix+000h)		;0be5   ; el tipo
	ld e,(ix+013h)		;0be8   ; la velocidad
	ld d,(ix+014h)		;0beb   ; en DE
	ld l,(ix+010h)		;0bee   ; la aceleracion
	ld h,(ix+011h)		;0bf1   ; en HL
	add hl,de			;0bf4   ; sumadas
	ld de,0f000h		;0bf5   ; 0xF000 o mas...
	call compara		;0bf8   ; por debajo de 0xF000?
	jr c,L_0C00		;0bfb   ; si: vale
	ld hl,00000h		;0bfd   ; ...es negativa: 0
L_0C00:
	ld (ix+013h),l		;0c00   ; +0x13
	ld (ix+014h),h		;0c03   ; +0x14
	ret			;0c06   ; y vuelve
velocidad_x2:		; +0x26/+0x27 = velocidad x 2
	ld l,(ix+013h)		;0c07   ; la velocidad
	ld h,(ix+014h)		;0c0a   ; en HL
	add hl,hl			;0c0d   ; x 2
	ld (ix+026h),l		;0c0e   ; +0x26
	ld (ix+027h),h		;0c11   ; +0x27
	ret			;0c14   ; y vuelve
L_0C15:
	ld a,(ix+009h)		;0c15   ; lo torcido (+9)...
	call valor_abs		;0c18   ; ...sin signo
	ld b,a			;0c1b   ; en B
	ld a,05ah		;0c1c   ; 0x5A - |+9|
	sub b			;0c1e   ; menos lo torcido
	call L_0CD7		;0c1f   ; el factor de la tabla
	ld e,(ix+026h)		;0c22   ; la velocidad x 2
	ld d,(ix+027h)		;0c25   ; x el factor: A:H
	call L_1389		;0c28   ; la multiplicacion
	ld c,h			;0c2b   ; el avance en 4 bytes (0, H, A, 0)...
	ld b,a			;0c2c   ; B
	ld de,00000h		;0c2d   ; DE = 0
	ld hl,0cf00h		;0c30
	call guarda4		;0c33   ; guardado en 0xC5D0
	inc hl			;0c36   ; el siguiente
	ld c,(ix+015h)		;0c37   ; y la posicion del rival en 0xC5D4
	ld b,(ix+016h)		;0c3a   ; +0x16
	ld e,(ix+017h)		;0c3d   ; +0x17
	ld d,(ix+018h)		;0c40   ; +0x18
	call guarda4		;0c43   ; guardada
	call L_13A9		;0c46   ; sumados
	ld hl,0cf00h		;0c49
	call lee4		;0c4c   ; leido
	ex de,hl			;0c4f   ; la parte alta en HL
	call dentro		;0c50   ; da la vuelta a la pista?
	jr c,pon_posicion		;0c53   ; no: la misma vuelta
	dec (ix+01dh)		;0c55   ; una vuelta menos
pon_posicion:		; la posicion nueva en +0x15..+0x18
	ld (ix+015h),c		;0c58   ; +0x15
	ld (ix+016h),b		;0c5b   ; +0x16
	ld (ix+017h),l		;0c5e   ; +0x17
	ld (ix+018h),h		;0c61   ; +0x18
	ret			;0c64   ; y vuelve
L_0C65:
	ld a,(ix+009h)		;0c65   ; lo torcido
	ld b,a			;0c68   ; guardado
	ex af,af'			;0c69   ; en A'
	ld a,b			;0c6a   ; lo torcido
	and 080h		;0c6b   ; el signo
	ld a,b			;0c6d   ; lo torcido
	jr z,L_0C72		;0c6e   ; positivo?
	neg		;0c70   ; sin signo
L_0C72:
	call L_0CD7		;0c72   ; el factor
	ld e,(ix+026h)		;0c75   ; la velocidad x 2
	ld d,(ix+027h)		;0c78   ; en DE
	call L_1389		;0c7b   ; x la velocidad x 2
	ld l,h			;0c7e   ; A:H en HL
	ld h,a			;0c7f   ; en HL
	ex af,af'			;0c80   ; negativo?
	and 080h		;0c81   ; el signo
	ld b,000h		;0c83   ; B = 0
	ex af,af'			;0c85   ; en A'
	call L_0CC0		;0c86   ; (no hace nada)
	ex af,af'			;0c89   ; el signo
	jr z,L_0C91		;0c8a   ; positivo: tal cual
	ld b,0ffh		;0c8c   ; ...en negativo
	call negativo		;0c8e   ; HL en negativo
L_0C91:
	ld e,(ix+019h)		;0c91   ; la posicion lateral...
	ld d,(ix+01ah)		;0c94   ; ...en C:D:E
	ld c,(ix+01bh)		;0c97
	call suma24		;0c9a   ; sumada
	call mira_b000		;0c9d
	ld (ix+019h),l		;0ca0   ; la posicion lateral nueva
	ld (ix+01ah),h		;0ca3   ; +0x1A
	ld (ix+01bh),b		;0ca6   ; +0x1B
	ret			;0ca9
mira_b000:		; con B positivo, acarreo si HL < 0xB000
	ld a,b			;0caa
	ld de,0b000h		;0cab   ; 0xB000
	rla			;0cae   ; el signo de B
	jr c,L_0CB7		;0caf
	call compara		;0cb1   ; HL contra 0xB000
	ret c			;0cb4
	jr L_0CBE		;0cb5
L_0CB7:
	ld de,05000h		;0cb7
	call compara		;0cba
	ret nc			;0cbd
L_0CBE:
	ex de,hl			;0cbe
	ret			;0cbf
L_0CC0:
	ret			;0cc0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0cc1..0x0cd7  (22 bytes)
DATA_0CC1:
	defb 0ddh,07eh,008h,079h,0a7h,0c8h,079h,0e6h,01fh,0cbh,011h,01eh,000h,030h,002h,0edh	; 0cc1  .~.y..y......0..
	defb 044h,00fh,00fh,057h,019h,0c9h	; 0cd1

; ======================================================================
; CODIGO 0x0cd7..0x0e3b  (356 bytes)
; ======================================================================


L_0CD7:
	ld hl,0412fh		;0cd7
	call 08074h		;0cda   ; -> carg1 suma_hl
	ld c,(hl)			;0cdd
	ret			;0cde
distancia:		; +0x1F/+0x20 = lo que el rival va por delante del jugador (posicion del rival - 0xC110..0xC113, con las vueltas); en BATTLE, respecto a 0xC111/0xC112 y si va 8 o mas por delante se quita (tipo = 0)
	ld a,(0c047h)		;0cdf   ; BATTLE?
	cp 003h		;0ce2   ; 3?
	jr nz,distancia2		;0ce4   ; fuera de BATTLE
	ld a,(0c111h)		;0ce6   ; la posicion del otro (0xC111..)
	ld c,a			;0ce9   ; en C
	ld de,(0c112h)		;0cea   ; (0xC112)
	ld a,(ix+016h)		;0cee   ; la del rival
	ld l,(ix+017h)		;0cf1   ; +0x17
	ld h,(ix+018h)		;0cf4   ; +0x18
	sub c			;0cf7   ; la diferencia
	ld c,a			;0cf8   ; guardada
	sbc hl,de		;0cf9   ; la parte alta
	ld b,l			;0cfb   ; B = la baja
	ld a,h			;0cfc   ; la alta
	and a			;0cfd   ; 0?
	jr z,L_0D11		;0cfe   ; menos de 256
	jp p,L_0D0F		;0d00   ; negativa?
	ld de,(0cc00h)		;0d03   ; + el largo de la pista
	add hl,de			;0d07   ; sumado
	ld a,h			;0d08   ; la alta
	and a			;0d09   ; sigue lejos?
	jr nz,L_0D0F		;0d0a   ; si: lejos
	ld b,l			;0d0c   ; B
	jr L_0D11		;0d0d   ; a guardarla
L_0D0F:
	ld b,0ffh		;0d0f   ; B = 0xFF: muy lejos
L_0D11:
	ld (ix+01fh),c		;0d11
	ld (ix+020h),b		;0d14
	ret			;0d17
distancia2:		; fuera de BATTLE: la posicion del rival (con una vuelta mas si no va en la misma que el jugador) - la del jugador (0xC110..0xC113)
	ld c,(ix+015h)		;0d18   ; la posicion del rival
	ld b,(ix+016h)		;0d1b   ; +0x16
	ld e,(ix+017h)		;0d1e   ; +0x17
	ld d,(ix+018h)		;0d21   ; +0x18
	ld a,(0c101h)		;0d24   ; las vueltas que le quedan al jugador
	cp (ix+01dh)		;0d27   ; las mismas?
	jr z,L_0D31		;0d2a   ; si: tal cual
	ld hl,(0cc00h)		;0d2c   ; si no, + el largo de la pista
	add hl,de			;0d2f   ; sumado
	ex de,hl			;0d30   ; en DE
L_0D31:
	ld hl,0cf00h		;0d31
	call guarda4		;0d34
	ld bc,(0c110h)		;0d37
	ld de,(0c112h)		;0d3b   ; el tramo del jugador
	ld hl,0cf00h		;0d3f
	call resta4		;0d42
	ld (ix+01fh),b		;0d45
	ld (ix+020h),e		;0d48
	ret			;0d4b
pon_franja:		; +0x21/+0x22 = la posicion lateral y +7 = su franja
	ld l,(ix+01ah)		;0d4c   ; la posicion lateral
	ld h,(ix+01bh)		;0d4f   ; +0x1B
	ld (ix+021h),l		;0d52   ; a +0x21/+0x22
	ld (ix+022h),h		;0d55   ; +0x22
	call franja		;0d58   ; su franja
	ld (ix+007h),c		;0d5b   ; a +7
	ret			;0d5e   ; y vuelve
franja:		; C = un bit por franja de 0x30 de la posicion lateral HL: hacia un lado 0x08, 0x04, 0x02, 0x01; hacia el otro 0x10, 0x20, 0x40, 0x80
	ld a,h			;0d5f   ; negativa?
	rla			;0d60   ; el signo
	ld a,l			;0d61   ; la baja
	jr nc,L_0D66		;0d62   ; positiva?
	neg		;0d64   ; sin signo
L_0D66:
	ld e,000h		;0d66   ; cuantas franjas de 0x30...
	ld b,003h		;0d68   ; ...hasta 3
L_0D6A:
	sub 040h		;0d6a
	jr c,elige_bit		;0d6c
	inc e			;0d6e
	djnz L_0D6A		;0d6f
elige_bit:		; el bit
	ld b,e			;0d71   ; B = cuantas
	ld a,h			;0d72   ; el signo
	rla			;0d73   ; el signo
	jr c,bit_arriba		;0d74   ; negativa: hacia arriba
	ld c,008h		;0d76   ; positiva: desde 0x08 hacia abajo
	ld a,e			;0d78   ; ninguna: 0x08
	and a			;0d79   ; ninguna?
	ret z			;0d7a   ; 0x08
L_0D7B:
	srl c		;0d7b   ; un bit a la derecha
	djnz L_0D7B		;0d7d   ; B veces
	ret			;0d7f   ; y vuelve
bit_arriba:		; negativa: desde 0x10 hacia arriba
	ld c,010h		;0d80   ; desde 0x10
	ld a,e			;0d82   ; cuantas
	and a			;0d83   ; ninguna?
	ret z			;0d84   ; 0x10
L_0D85:
	sla c		;0d85   ; un bit a la izquierda
	djnz L_0D85		;0d87   ; B veces
	ret			;0d89   ; y vuelve
L_0D8A:
	ld a,(ix+023h)		;0d8a   ; la de antes
	ld (ix+02dh),a		;0d8d   ; a +0x2D
	ld e,(ix+01fh)		;0d90   ; la distancia
	ld d,(ix+020h)		;0d93   ; en DE
	ld hl,001f4h		;0d96
	add hl,de			;0d99   ; sumada
	ld b,h			;0d9a   ; el divisor...
	ld c,l			;0d9b   ; ...en BC
	ld de,08ca0h		;0d9c
	call L_13BA		;0d9f   ; ...entre eso
	ld a,e			;0da2   ; + 0x38
	add a,038h		;0da3   ; + 0x38
	exx			;0da5   ; tambien en D de reserva
	ld d,a			;0da6   ; en D'
	exx			;0da7   ; otra vez
	ld (ix+023h),a		;0da8   ; la linea
	ret			;0dab   ; y vuelve
L_0DAC:
	call L_0DF7		;0dac   ; la escala de la linea
	ld l,(ix+021h)		;0daf   ; la posicion lateral
	ld h,(ix+022h)		;0db2   ; en HL
	ld a,h			;0db5   ; el signo
	and 080h		;0db6   ; el signo
	push af			;0db8   ; guardado
	call nz,negativo		;0db9   ; sin signo
	ld c,e			;0dbc   ; C = la escala
	ex de,hl			;0dbd   ; el lado en DE
	call L_1389		;0dbe   ; x la escala
	ld d,a			;0dc1   ; DE = el resultado / 256
	ld e,h			;0dc2   ; / 256
	ld c,075h		;0dc3   ; x 0x75
	call L_1389		;0dc5   ; la multiplicacion
	ld l,h			;0dc8   ; / 256
	ld h,000h		;0dc9   ; en HL
	pop af			;0dcb   ; el signo
	call nz,negativo		;0dcc   ; con su signo
	push hl			;0dcf   ; guardado
	ld hl,0d820h		;0dd0   ; la tabla de la carretera (una palabra por linea)
	exx			;0dd3   ; la linea...
	ld a,d			;0dd4   ; la linea (de reserva)
	exx			;0dd5   ; ...de D'
	sub 040h		;0dd6   ; la linea - 0x40
	call 0806bh		;0dd8   ; -> carg1 palabra_tabla
	ld a,h			;0ddb   ; su desplazamiento x 2...
	add hl,hl			;0ddc   ; x 2
	and 080h		;0ddd   ; el signo
	ld l,h			;0ddf   ; la alta...
	ld h,000h		;0de0   ; ...en HL
	jr z,L_0DE6		;0de2   ; ...con signo
	ld h,0ffh		;0de4   ; negativa
L_0DE6:
	pop de			;0de6   ; el lado
	add hl,de			;0de7   ; sumados
	ld de,00080h		;0de8
	add hl,de			;0deb   ; + 0x82
	ld (ix+024h),l		;0dec   ; la x de pantalla
	ld (ix+025h),h		;0def   ; +0x25
	xor a			;0df2
	ld (0c506h),a		;0df3
	ret			;0df6
L_0DF7:
	exx			;0df7   ; la linea
	ld a,d			;0df8   ; D'
	exx			;0df9   ; otra vez
	sub 040h		;0dfa   ; - 0x40
	ld b,a			;0dfc   ; B = la fila de la tabla
	ld a,(0c190h)		;0dfd   ; 0xC190
	and a			;0e00   ; 0?
	jr z,L_0E1B		;0e01   ; si: la normal
	cp 00fh		;0e03   ; 14 o menos?
	jr nc,L_0E1B		;0e05   ; 15 o mas: la normal
	ld d,a			;0e07   ; D = 0xC190
	dec a			;0e08   ; de 0 a 13
	ld hl,00e3bh		;0e09   ; hasta que linea
	call 08074h		;0e0c   ; -> carg1 suma_hl
	ld c,(hl)			;0e0f   ; la ultima linea
	inc c			;0e10   ; + 1
	call tabla_empujon		;0e11   ; la tabla
	ld a,b			;0e14   ; la fila
	cp c			;0e15   ; por debajo?
	jr nc,L_0E1B		;0e16   ; si: la normal
	ld b,a			;0e18   ; la fila
	jr L_0E1E		;0e19   ; su escala
L_0E1B:
	ld hl,0418ah		;0e1b
L_0E1E:
	ld a,b			;0e1e
	call 08074h		;0e1f   ; -> carg1 suma_hl
	ld e,(hl)			;0e22
	ret			;0e23
tabla_empujon:		; HL = la tabla por D: 0x41E6 (menos de 3), 0x41F2 (menos de 5), 0x4207 (menos de 8) o 0x422A
	ld a,d			;0e24
	ld hl,041e6h		;0e25   ; la primera
	cp 003h		;0e28   ; menos de 3?
	ret c			;0e2a
	ld hl,041f2h		;0e2b   ; la segunda
	cp 005h		;0e2e   ; menos de 5?
	ret c			;0e30
	ld hl,04207h		;0e31   ; la tercera
	cp 008h		;0e34   ; menos de 8?
	ret c			;0e36
	ld hl,0422ah		;0e37   ; la cuarta
	ret			;0e3a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0e3b..0x0e49  (14 bytes)
DATA_0E3B:
	defb 00bh,00bh,014h,014h,020h,020h,020h,024h,024h,024h,024h,024h,024h,024h	; 0e3b  ....   $$$$$$$

; ======================================================================
; CODIGO 0x0e49..0x0e75  (44 bytes)
; ======================================================================


pon_29:		; +0x29/+0x2A = la posicion en la pista (+0x17/+0x18), la que mira mira_pista_rival
	ld l,(ix+017h)		;0e49   ; la posicion
	ld h,(ix+018h)		;0e4c   ; en HL
	ld (ix+029h),l		;0e4f   ; a +0x29/+0x2A
	ld (ix+02ah),h		;0e52   ; +0x2A
	ret			;0e55   ; y vuelve
empujon:		; con +0x33 o +0x32 del rival (12 o mas: 0xC52A)
	ld a,(ix+033h)		;0e56   ; +0x33?
	and a			;0e59
	jr nz,L_0E71		;0e5a
	ld a,(ix+032h)		;0e5c   ; +0x32?
	and a			;0e5f
	ret z			;0e60   ; 0: nada
	cp 00ch		;0e61   ; 12 o mas?
	jr c,L_0E68		;0e63
	ld (0c52ah),a		;0e65   ; a 0xC52A
L_0E68:
	ld (ix+033h),a		;0e68
	ld a,008h		;0e6b
	ld (ix+034h),a		;0e6d
	ret			;0e70
L_0E71:
	dec a			;0e71
	call 0807eh		;0e72   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0e75..0x0e8f  (26 bytes)
DATA_0E75:
	defb 0a1h,00eh,0aeh,00eh,0b6h,00eh,09ch,00eh,09ch,00eh,0b6h,00eh,0a1h,00eh,0aeh,00eh	; 0e75  ................
	defb 0a9h,00eh,08fh,00eh,094h,00eh,0b6h,00eh,0b6h,00eh	; 0e85  ..........

; ======================================================================
; CODIGO 0x0e8f..0x0ebb  (44 bytes)
; ======================================================================


L_0E8F:
	call L_0ECF		;0e8f
	jr $+47		;0e92
L_0E94:
	call L_0ECF		;0e94
	call L_0EE5		;0e97
	jr $+39		;0e9a
L_0E9C:
	call L_0EE5		;0e9c
	jr $+34		;0e9f
L_0EA1:
	call L_0ED4		;0ea1
	call L_0EE5		;0ea4
	jr $+26		;0ea7
L_0EA9:
	call L_0ED4		;0ea9
	jr $+21		;0eac
L_0EAE:
	call L_0ED4		;0eae
	call L_0EEC		;0eb1
	jr $+13		;0eb4
L_0EB6:
	call L_0EEC		;0eb6
	jr $+8		;0eb9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0ebb..0x0ec1  (6 bytes)
DATA_0EBB:
	defb 0cdh,0cfh,00eh,0cdh,0ech,00eh	; 0ebb

; ======================================================================
; CODIGO 0x0ec1..0x0f9e  (221 bytes)
; ======================================================================


baja_34:		; +0x34 - 1; a 0, +0x32 y +0x33 a 0
	dec (ix+034h)		;0ec1   ; - 1
	ld a,(ix+034h)		;0ec4
	ret nz			;0ec7   ; aun no
	ld (ix+032h),a		;0ec8   ; +0x32 = 0
	ld (ix+033h),a		;0ecb   ; +0x33 = 0
	ret			;0ece
L_0ECF:
	ld de,00020h		;0ecf   ; + 0x20
	jr suma_16		;0ed2   ; a sumar
L_0ED4:
	ld de,0ffd0h		;0ed4   ; - 0x30
suma_16:		; +0x16/+0x17 += DE
	ld l,(ix+016h)		;0ed7   ; la posicion
	ld h,(ix+017h)		;0eda   ; en HL
	add hl,de			;0edd   ; + DE
	ld (ix+016h),l		;0ede   ; +0x16
	ld (ix+017h),h		;0ee1   ; +0x17
	ret			;0ee4   ; y vuelve
L_0EE5:
	ld de,00040h		;0ee5
	ld c,020h		;0ee8
	jr L_0EF1		;0eea
L_0EEC:
	ld c,040h		;0eec
	ld de,0ffc0h		;0eee
L_0EF1:
	ld l,(ix+01ah)		;0ef1   ; el lado
	ld h,(ix+01bh)		;0ef4   ; en HL
	add hl,de			;0ef7   ; + DE
	ld (ix+01ah),l		;0ef8   ; +0x1A
	ld (ix+01bh),h		;0efb   ; +0x1B
	ld a,(ix+004h)		;0efe   ; la figura...
	or c			;0f01   ; ...con el bit de C
	ld (ix+004h),a		;0f02   ; guardado
	ret			;0f05   ; y vuelve
figura:		; +4 = el tamano segun la linea (0x0F17) + el giro (0x0F4E)
	call tamano		;0f06   ; el tamano
	ld (ix+004h),b		;0f09   ; el tamano
	call L_0F4E		;0f0c   ; el giro
	ld a,(ix+004h)		;0f0f   ; la figura
	add a,c			;0f12   ; + el giro
	ld (ix+004h),a		;0f13   ; guardada
	ret			;0f16   ; y vuelve
tamano:		; B = 0 (linea >= 0x70), 1 (>= 0x60), 2 (>= 0x54), 3 (>= 0x48) o 4: mas pequeno cuanto mas lejos; con 0xC190 entre 4 y 14, solo hasta 2
	ld a,(0c190h)		;0f17   ; 0xC190
	cp 004h		;0f1a   ; menos de 4?
	jr c,tamano5		;0f1c   ; si: de 0 a 4
	cp 00fh		;0f1e   ; menos de 15?
	jr c,tamano3		;0f20   ; si: de 0 a 2
tamano5:		; B de 0 a 4 por la linea
	ld a,(ix+023h)		;0f22   ; la linea de pantalla
	ld b,000h		;0f25   ; 0
	cp 070h		;0f27   ; muy abajo: 0
	ret nc			;0f29   ; si
	ld b,001h		;0f2a   ; 1
	cp 060h		;0f2c   ; 1
	ret nc			;0f2e   ; si
	ld b,002h		;0f2f   ; 2
	cp 054h		;0f31   ; 2
	ret nc			;0f33   ; si
	ld b,003h		;0f34   ; 3
	cp 048h		;0f36   ; 3
	ret nc			;0f38   ; si
	ld b,004h		;0f39   ; 4: el mas pequeno
	ret			;0f3b   ; y vuelve
tamano3:		; solo 0, 1 o 2
	ld a,(ix+023h)		;0f3c   ; la linea
	ld b,000h		;0f3f   ; 0
	cp 070h		;0f41   ; 0
	ret nc			;0f43   ; si
	ld b,001h		;0f44   ; 1
	cp 060h		;0f46   ; 1
	ret nc			;0f48   ; si
	ld b,002h		;0f49   ; 2
	cp 054h		;0f4b   ; 2 como mucho
	ret			;0f4d   ; y vuelve
L_0F4E:
	ld c,000h		;0f4e
	ld a,(ix+033h)		;0f50
	and a			;0f53
	ret nz			;0f54
	ld a,(ix+02ch)		;0f55
	ld b,a			;0f58
	and 0c0h		;0f59
	jr nz,giro_fuerte		;0f5b
	ld a,(0c507h)		;0f5d
	ld b,a			;0f60
	and 0c0h		;0f61
	jr nz,giro_curva		;0f63
	ld a,(0c408h)		;0f65   ; la x del jugador
	ld d,(ix+024h)		;0f68   ; la del rival
	cp d			;0f6b   ; cual es mayor?
	jr nc,L_0F71		;0f6c   ; A
	ld b,a			;0f6e   ; si no, se cambian
	ld a,d			;0f6f   ; el mayor
	ld d,b			;0f70   ; el menor
L_0F71:
	sub d			;0f71   ; la diferencia
	cp 018h		;0f72   ; menos de 24: de frente
	ret c			;0f74   ; si
	set 4,c		;0f75
	ld a,b			;0f77
	rla			;0f78
	ret c			;0f79
	sla c		;0f7a   ; 0x20
	ret			;0f7c   ; y vuelve
giro_curva:		; 0x10 o 0x20 segun el bit 7 de A
	set 4,c		;0f7d   ; 0x10
	rla			;0f7f   ; el bit 7 de A
	ret c			;0f80   ; 0x10
	sla c		;0f81   ; 0x20
	ret			;0f83   ; y vuelve
giro_fuerte:		; con mucha curva (5 bits >= 7), 0x20 mas
	call giro_curva		;0f84   ; hacia un lado
	ld a,b			;0f87   ; cuanta curva
	and 01fh		;0f88   ; 5 bits
	cp 007h		;0f8a   ; 7 o mas?
	ret c			;0f8c   ; no: tal cual
	ld a,c			;0f8d   ; + 0x20
	add a,010h		;0f8e   ; + 0x10...
	add a,010h		;0f90   ; ...+ 0x10
	ld c,a			;0f92   ; guardado
	ret			;0f93   ; y vuelve
L_0F94:
	ld a,(ix+000h)		;0f94   ; el tipo
	cp 005h		;0f97   ; 5 o mas?
	ret nc			;0f99   ; si: nada
	dec a			;0f9a   ; de 0 a 3
	call 0807eh		;0f9b   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0f9e..0x0fa6  (8 bytes)
DATA_0F9E:
	defb 0a6h,00fh,0dfh,00fh,004h,010h,005h,010h	; 0f9e  ........

; ======================================================================
; CODIGO 0x0fa6..0x1186  (480 bytes)
; ======================================================================


tipo_1:		; si esta a menos de 32 lineas del jugador (0xC407) 48 cuadros seguidos, +0x3A = 3 (va mas despacio); lejos 16 cuadros, vuelve a 0
	ld a,(0c407h)		;0fa6   ; la linea del jugador
	sub (ix+023h)		;0fa9   ; menos la del rival
	bit 7,a		;0fac   ; negativa?
	jr z,L_0FB2		;0fae   ; no
	neg		;0fb0   ; sin signo
L_0FB2:
	cp 020h		;0fb2   ; cerca?
	jr c,cerca		;0fb4   ; si
	ld a,(ix+038h)		;0fb6   ; lejos: un cuadro mas
	inc a			;0fb9   ; + 1
	cp 010h		;0fba   ; 16?
	jr c,L_0FC5		;0fbc   ; aun no
	xor a			;0fbe   ; 16: se olvida
	ld (ix+039h),a		;0fbf   ; +0x39 = 0...
	ld (ix+03ah),a		;0fc2   ; ...y +0x3A = 0
L_0FC5:
	ld (ix+038h),a		;0fc5   ; la cuenta
	ret			;0fc8   ; y vuelve
cerca:		; un cuadro mas cerca; a 48, +0x3A = 3
	ld a,(ix+039h)		;0fc9   ; la cuenta
	inc a			;0fcc   ; + 1
	cp 030h		;0fcd   ; 48?
	jr c,pon_39		;0fcf   ; aun no
	ld a,003h		;0fd1   ; +0x3A = 3
	ld (ix+03ah),a		;0fd3   ; guardado
	xor a			;0fd6   ; la cuenta a 0
pon_39:		; +0x39 y +0x38 = 0
	ld (ix+039h),a		;0fd7   ; +0x39
	xor a			;0fda   ; 0...
	ld (ix+038h),a		;0fdb   ; ...a +0x38
	ret			;0fde   ; y vuelve
tipo_2:		; +0x3A = 1 (va mas despacio) si hay dos rivales y el otro esta mas arriba en la pantalla
	ld c,000h		;0fdf   ; C = 0
	ld a,(0c512h)		;0fe1   ; un solo rival?
	cp 001h		;0fe4   ; 1?
	jr z,L_1000		;0fe6   ; si: +0x3A = 0
	ld hl,0c590h		;0fe8   ; el otro
	ld a,(0c550h)		;0feb   ; el primer rival
	cp 002h		;0fee   ; es el 2?
	jr nz,L_0FF5		;0ff0   ; no: el otro es 0xC590
	ld hl,0c550h		;0ff2   ; el primer rival
L_0FF5:
	ld de,00023h		;0ff5   ; + 0x23...
	add hl,de			;0ff8   ; ...la linea del otro
	ld a,(hl)			;0ff9   ; su linea
	cp (ix+023h)		;0ffa   ; igual o mas abajo que la de este?
	jr nc,L_1000		;0ffd   ; si: 0
	inc c			;0fff   ; si no: 1
L_1000:
	ld (ix+03ah),c		;1000   ; +0x3A
	ret			;1003   ; y vuelve
L_1004:
	ret			;1004   ; y vuelve
L_1005:
	ret			;1005   ; y vuelve
L_1006:
	ld a,(0c047h)		;1006   ; el modo
	cp 003h		;1009
	jr nz,dibuja_rivales		;100b
	ld a,(0c1e1h)		;100d
	ld hl,(0c1e2h)		;1010
	add a,040h		;1013
	jr nc,pon_c566		;1015
	inc hl			;1017
pon_c566:		; 0xC566 = A, 0xC567 = HL y el lado de 0xC1E4 - 0x80
	ld (0c566h),a		;1018   ; 0xC566
	ld (0c567h),hl		;101b   ; 0xC567
	ld a,(0c1e4h)		;101e   ; 0xC1E4...
	sub 080h		;1021   ; ...- 0x80
	ld h,000h		;1023
	jr nc,rival_batalla		;1025
	dec h			;1027   ; negativo
rival_batalla:		; en BATTLE: 0xC571 = A x 3, el primer rival es el otro ordenador (tipo 0xC104), con su distancia, su linea, su x, su tamano y su giro (0xC1E5, tabla 0x1057)
	ld l,a			;1028
	ld e,l			;1029
	ld d,h			;102a
	add hl,hl			;102b   ; x 2...
	add hl,de			;102c   ; ...+ 1: x 3
	ld (0c571h),hl		;102d   ; 0xC571
	ld ix,0c550h		;1030   ; el primer rival
	ld a,(0c104h)		;1034   ; el tipo...
	ld (ix+000h),a		;1037   ; ...a +0
	call distancia		;103a   ; la distancia
	call L_0D8A		;103d   ; la linea
	call L_0DAC		;1040   ; la x
	call tamano		;1043   ; el tamano
	ld a,(0c1e5h)		;1046   ; el giro del otro
	ld hl,l1057h		;1049
	call 08074h		;104c   ; -> carg1 suma_hl
	ld a,(hl)			;104f   ; de la tabla
	or b			;1050   ; con el tamano
	ld (ix+004h),a		;1051   ; a +4
	call L_11EC		;1054
L_1057:
	nop			;1057
	djnz $+34		;1058
	jr nc,$+66		;105a
	jr nc,L_109E		;105c
	jr nc,L_10A0		;105e
dibuja_rivales:		; los dibujos de los dos rivales (0xC505 = 0 y 1)
	ld ix,0c550h		;1060   ; el primer rival
	ld b,000h		;1064   ; el 0
	call dibuja_rival		;1066   ; el primero
	ld ix,0c590h		;1069   ; el segundo rival
	ld b,001h		;106d   ; el 1
dibuja_rival:		; la figura, su dibujo si ha cambiado y sus sprites
	ld hl,0c505h		;106f   ; 0xC505 = cual
	ld (hl),b			;1072   ; 0xC505
	call num_figura		;1073   ; la figura
	call cambia_dibujo		;1076   ; su dibujo
	call pon_sprites		;1079   ; sus sprites
	ret			;107c   ; y vuelve
num_figura:		; +5 = la figura de antes; +0x2B = (+4 and 15) x 5 + (+4 / 16): la de ahora
	ld a,(ix+004h)		;107d   ; +4: tamano (bits 0-3) y giro (bits 4-7)
	ld b,a			;1080   ; guardado
	and 00fh		;1081   ; el tamano...
	ld c,a			;1083   ; guardado
	add a,a			;1084   ; ...x 5
	add a,a			;1085   ; x 4...
	add a,c			;1086   ; ...+ 1: x 5
	ld c,a			;1087   ; en C
	ld a,b			;1088   ; el giro...
	rra			;1089   ; / 16
	rra			;108a
	rra			;108b
	rra			;108c
	and 00fh		;108d   ; de 0 a 15
	add a,c			;108f   ; ...+
	ld c,(ix+02bh)		;1090   ; la de antes
	ld (ix+005h),c		;1093   ; a +5
	ld (ix+02bh),a		;1096   ; la de ahora
	ret			;1099   ; y vuelve
cambia_dibujo:		; si la figura ha cambiado, pinta sus dos partes (tiras de 64 x 1 y de 32 x 1 de las tablas de su tipo) donde van los dibujos de este rival
	ld a,(ix+000h)		;109a   ; activo?
	and a			;109d   ; 0?
L_109E:
	ret z			;109e   ; si: nada
	dec a			;109f   ; el tipo - 1
L_10A0:
	ld c,a			;10a0   ; en C
	ld a,(ix+005h)		;10a1   ; la de antes
	cp (ix+02bh)		;10a4   ; la misma: nada
	ret z			;10a7   ; la misma: nada
	call L_10DC		;10a8   ; donde (0x48C9[0xC505])
	push hl			;10ab   ; a salvo
	ld a,c			;10ac   ; el tipo - 1
	call L_10C6		;10ad   ; la lista de la parte grande
	pop de			;10b0   ; a donde
	call L_1133		;10b1   ; tiras de 64 x 1
	ld a,(ix+000h)		;10b4   ; el tipo - 1
	dec a			;10b7   ; - 1
	ld c,a			;10b8   ; en C
	call L_10E4		;10b9   ; donde la otra (0x48CD[0xC505])
	push hl			;10bc   ; a salvo
	ld a,c			;10bd   ; el tipo - 1
	call L_10D1		;10be   ; la lista de la parte pequena
	pop de			;10c1   ; a donde
	call L_118E		;10c2   ; tiras de 32 x 1
	ret			;10c5   ; y vuelve
L_10C6:
	ld hl,038aeh		;10c6
	call palabra_a		;10c9
	ld a,(ix+02bh)		;10cc
	jr palabra_a		;10cf
L_10D1:
	ld hl,038beh		;10d1
	call palabra_a		;10d4
	ld a,(ix+02bh)		;10d7
	jr palabra_a		;10da
L_10DC:
	ld a,(0c505h)		;10dc
	ld hl,038a2h		;10df
	jr palabra_a		;10e2
L_10E4:
	ld a,(0c505h)		;10e4
	ld hl,038a6h		;10e7
	jr palabra_a		;10ea
L_10EC:
	ld a,(ix+000h)		;10ec   ; el tipo
	dec a			;10ef   ; - 1
	ld hl,038ceh		;10f0
	call palabra_a		;10f3   ; la de su tipo
	ld a,(ix+02bh)		;10f6   ; la figura
	jr palabra_a		;10f9   ; la de su figura
L_10FB:
	ld a,(0c505h)		;10fb
	ld hl,038aah		;10fe
	jr palabra_a		;1101
palabra_a:		; HL = la palabra A de la tabla HL
	add a,a			;1103   ; x 2
	call 08074h		;1104   ; -> carg1 suma_hl
	ld e,(hl)			;1107   ; la palabra
	inc hl			;1108
	ld d,(hl)			;1109
	ex de,hl			;110a   ; en HL
	ret			;110b
pon_sprites:		; si se ve (+3), sus sprites: (dy, dx) de la lista + (linea, x) del rival en la tabla de atributos de 4 en 4
	ld a,(ix+000h)		;110c   ; activo?
	and a			;110f   ; 0?
	ret z			;1110   ; si: nada
	ld a,(ix+003h)		;1111   ; se ve?
	and a			;1114   ; 0?
	ret z			;1115   ; si: nada
	call L_10EC		;1116   ; la lista
	ld b,(hl)			;1119   ; cuantos
	inc hl			;111a   ; el primero
	push hl			;111b   ; a salvo
	call L_10FB		;111c   ; la tabla de atributos
	pop de			;111f   ; la lista en DE
sprite_sig:		; uno: Y = dy + linea, X = dx + x
	ld a,(de)			;1120   ; dy
	add a,(ix+023h)		;1121   ; + la linea
	ld (hl),a			;1124   ; Y
	inc hl			;1125   ; X
	inc de			;1126   ; el siguiente
	ld a,(de)			;1127   ; dx
	add a,(ix+024h)		;1128   ; + la x
	ld (hl),a			;112b   ; X
	inc hl			;112c   ; sin tocar el dibujo...
	inc hl			;112d   ; 4 bytes por sprite
	inc hl			;112e   ; ...ni el cuarto byte
	inc de			;112f   ; el siguiente
	djnz sprite_sig		;1130   ; los demas
	ret			;1132   ; y vuelve
L_1133:
	ld a,(hl)			;1133   ; la cabecera
	rrca			;1134   ; bits 4-7...
	rrca			;1135
	rrca			;1136
	rrca			;1137
	ld c,a			;1138   ; guardado
	and 003h		;1139   ; ...pagina (bits 4-5)
	or 004h		;113b   ; + 4
	ld (0c081h),a		;113d   ; 0xC081 = 4 + pagina
	ld a,c			;1140   ; bits 6-7...
	rrca			;1141   ; / 4
	rrca			;1142
	and 003h		;1143   ; ...la base
	exx			;1145   ; HL a salvo
	ld hl,01186h		;1146   ; la base de origen
	call palabra_a		;1149   ; la de su numero
	ex de,hl			;114c   ; DE = la base
	exx			;114d   ; HL otra vez
	ld a,(hl)			;114e   ; bits 0-3...
	and 00fh		;114f   ; bits 0-3
	ld (0c503h),a		;1151   ; n tiras
	ld b,a			;1154   ; en B
L_1155:
	inc hl			;1155   ; la siguiente
	push bc			;1156   ; a salvo
	push hl			;1157   ; la lista
	push de			;1158   ; la base de origen
	ld a,(hl)			;1159   ; la fila de origen
	exx			;115a   ; a los otros
	call fila_64		;115b   ; la fila de origen
	add hl,de			;115e   ; + la base
	push hl			;115f   ; a salvo
	exx			;1160   ; otra vez
	ld a,(0c503h)		;1161   ; la de destino: n - las que faltan
	sub b			;1164   ; - las que faltan
	call fila_64		;1165   ; la de destino
	add hl,de			;1168   ; + la base de destino
	ex de,hl			;1169   ; en DE
	pop hl			;116a   ; HL = origen
	ld a,(0c081h)		;116b   ; las paginas
	ld bc,04001h		;116e   ; 64 x 1
	call 082ceh		;1171   ; -> carg1 copia
	pop de			;1174   ; la base
	pop hl			;1175   ; la lista
	pop bc			;1176   ; la cuenta
	djnz L_1155		;1177   ; las n
	ret			;1179   ; y vuelve
fila_64:		; HL = posicion de la fila A en 64 de ancho
	ld c,a			;117a   ; la fila...
	rrca			;117b   ; ...los bits 0-1 x 64
	rrca			;117c
	and 0c0h		;117d   ; bits 6-7
	ld h,a			;117f   ; H
	ld l,c			;1180   ; la fila / 4
	srl l		;1181   ; / 2...
	srl l		;1183   ; ...y / 4
	ret			;1185   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1186..0x118e  (8 bytes)
DATA_1186:
	defb 000h,000h,040h,000h,0c0h,000h,080h,000h	; 1186  ..@.....

; ======================================================================
; CODIGO 0x118e..0x11e4  (86 bytes)
; ======================================================================


L_118E:
	ld a,(hl)			;118e   ; la cabecera
	rrca			;118f   ; bits 4-7...
	rrca			;1190   ; rotado
	rrca			;1191   ; rotado
	rrca			;1192   ; rotado
	ld c,a			;1193   ; guardado
	and 003h		;1194   ; ...pagina (bits 4-5)
	or 004h		;1196   ; + 4
	ld (0c081h),a		;1198   ; 0xC081 = 4 + pagina
	ld a,c			;119b   ; bits 6-7...
	rrca			;119c   ; / 4
	rrca			;119d   ; / 4
	and 003h		;119e   ; ...la base
	exx			;11a0   ; HL a salvo
	ld hl,011e4h		;11a1   ; la base de origen
	call palabra_a		;11a4   ; la de su numero
	ex de,hl			;11a7   ; DE = la base
	exx			;11a8   ; HL otra vez
	ld a,(hl)			;11a9   ; bits 0-3...
	and 00fh		;11aa   ; bits 0-3
	ld (0c503h),a		;11ac   ; n tiras
	ld b,a			;11af   ; en B
L_11B0:
	inc hl			;11b0   ; la siguiente
	push bc			;11b1   ; a salvo
	push hl			;11b2   ; la lista
	push de			;11b3   ; la base de destino
	ld a,(hl)			;11b4   ; la fila de origen
	exx			;11b5   ; la base de origen
	call fila_32		;11b6   ; su posicion
	add hl,de			;11b9   ; + la base
	push hl			;11ba   ; a salvo
	exx			;11bb   ; otra vez
	ld a,(0c503h)		;11bc   ; la de destino: n - las que faltan
	sub b			;11bf   ; - las que faltan
	call fila_32		;11c0   ; su posicion
	add hl,de			;11c3   ; + la base de destino
	ex de,hl			;11c4   ; en DE
	pop hl			;11c5   ; HL = origen, DE = destino
	ld a,(0c081h)		;11c6   ; las paginas
	ld bc,02001h		;11c9   ; 32 x 1
	call 082ceh		;11cc   ; -> carg1 copia
	pop de			;11cf   ; la base
	pop hl			;11d0   ; la lista
	pop bc			;11d1   ; la cuenta
	djnz L_11B0		;11d2   ; las n
	ret			;11d4   ; y vuelve
fila_32:		; HL = posicion de la fila A en 32 de ancho
	ld l,a			;11d5   ; la fila
	rrca			;11d6   ; los bits 0-2 x 32
	rrca			;11d7   ; rotada
	rrca			;11d8   ; rotada
	and 0e0h		;11d9   ; bits 5-7
	ld h,a			;11db   ; H
	ld a,l			;11dc   ; la fila / 8
	rra			;11dd   ; / 2
	rra			;11de   ; / 4
	rra			;11df   ; / 8
	and 01fh		;11e0   ; de 0 a 31
	ld l,a			;11e2   ; L
	ret			;11e3   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x11e4..0x11ec  (8 bytes)
DATA_11E4:
	defb 080h,000h,0a0h,000h,0e0h,000h,0a0h,000h	; 11e4  ........

; ======================================================================
; CODIGO 0x11ec..0x1261  (117 bytes)
; ======================================================================


L_11EC:
	ld a,(0c190h)		;11ec   ; 0xC190
	ld d,a			;11ef   ; guardado
	and a			;11f0   ; 0?
	jp z,por_linea		;11f1   ; sin evento: solo la linea
	cp 01fh		;11f4
	jp z,por_linea		;11f6
	cp 00fh		;11f9   ; 15?
	jp z,por_linea		;11fb   ; si: solo la linea
	jr c,L_1241		;11fe   ; 1-14
	cp 017h		;1200   ; 23 o mas?
	jr c,L_1206		;1202   ; si: de 16 a 22
	jr L_1217		;1204   ; 23-27
L_1206:
	call por_linea		;1206   ; por la linea
	ret nc			;1209   ; no se ve
	ld a,d			;120a   ; 0xC190 - 16
	sub 010h		;120b   ; - 16
	ld hl,01323h		;120d   ; la tabla de lineas
	call 08074h		;1210   ; -> carg1 suma_hl
	ld a,(hl)			;1213   ; la linea que tapa
	jp L_1287		;1214   ; por encima?
L_1217:
	call por_linea		;1217   ; por la linea
	ret nc			;121a   ; no se ve
	ld a,d			;121b   ; 0xC190 - 23
	sub 017h		;121c   ; - 23
	ld hl,0132ah		;121e   ; la tabla de parejas
	add a,a			;1221   ; x 2
	call 08074h		;1222   ; -> carg1 suma_hl
	ld c,(hl)			;1225   ; C
	inc hl			;1226   ; el siguiente
	ld b,(hl)			;1227   ; B
	ld a,c			;1228   ; C
	cp 0ffh		;1229   ; 0xFF: nada
	ret z			;122b   ; si: tal cual
	call L_1287		;122c   ; por encima?
	ret c			;122f   ; si: no se ve
	ld a,b			;1230   ; B contra la linea
	ld e,(ix+023h)		;1231   ; su linea
	cp e			;1234   ; B < linea?
	jr c,$+86		;1235   ; si: se ve tal cual
	ld a,c			;1237   ; la linea sube C - B
	sub b			;1238   ; - B
	add a,e			;1239   ; + la linea
	ld (ix+023h),a		;123a   ; la linea nueva
	ld a,001h		;123d   ; se ve
	jr $+77		;123f   ; a guardarlo
L_1241:
	ld a,d			;1241   ; 0xC190
	add a,a			;1242   ; x 2
	ld hl,01307h		;1243   ; la tabla de parejas
	call 08074h		;1246   ; -> carg1 suma_hl
	ld c,(hl)			;1249   ; C
	inc hl			;124a   ; el siguiente
	ld b,(hl)			;124b   ; B
	ld a,c			;124c   ; C
	call L_1287		;124d   ; por encima?
	jr c,$+64		;1250   ; si: no se ve
	ld a,001h		;1252   ; se ve
	ld (ix+003h),a		;1254   ; +3 = 1
	ld a,(ix+023h)		;1257   ; la linea...
	ld (0c527h),a		;125a
	ld e,a			;125d   ; en E
	sub c			;125e   ; - C
	jr $+49		;125f   ; a seguir

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1261..0x1287  (38 bytes)
DATA_1261:
	defb 0c9h,0ddh,07eh,014h,0d6h,002h,0ddh,077h,014h,0c9h,03ah,027h,0c5h,0cdh,07ah,012h	; 1261  ..~....w..:'..z.
	defb 047h,03ah,028h,0c5h,0cdh,07ah,012h,090h,0c9h,0d6h,040h,011h,000h,0d8h,06fh,026h	; 1271  G:(..z....@...o&
	defb 000h,029h,019h,023h,07eh,0c9h	; 1281

; ======================================================================
; CODIGO 0x1287..0x12e3  (92 bytes)
; ======================================================================


L_1287:
	cp (ix+023h)		;1287   ; A < la linea?
	ret c			;128a   ; si: acarreo
L_128B:
	xor a			;128b   ; 0
L_128C:
	ld (ix+003h),a		;128c   ; +3
	ret			;128f   ; y vuelve
por_linea:		; por la linea: por encima de 0x41 se ha ido por delante; desde 0x80 ha pasado por detras (efecto 0x19); en los dos casos el rival se quita; si no, se ve si su x esta en pantalla
	ld c,001h		;1290   ; C = 1 si la x esta en pantalla
	ld a,(ix+025h)		;1292   ; la x de pantalla (alta)
	and a			;1295   ; 0?
	jr z,L_1299		;1296   ; si: dentro
	dec c			;1298   ; fuera: C = 0
L_1299:
	ld a,(ix+023h)		;1299   ; la linea
	ld b,001h		;129c   ; B = 1
	cp 042h		;129e   ; por encima de 0x42?
	jr c,L_12AF		;12a0   ; si
	cp 080h		;12a2   ; por debajo de 0x80?
	jr c,L_12AD		;12a4   ; si: se ve
	ld a,019h		;12a6   ; efecto 0x19 de la musica
	call 09003h		;12a8   ; -> son1 entrada_pide
	jr L_12B5		;12ab   ; se quita
L_12AD:
	jr pon_visible		;12ad   ; se ve
L_12AF:
	cp 041h		;12af   ; 0x41 o mas?
	ld b,000h		;12b1   ; B = 0
	jr nc,pon_visible		;12b3   ; si: no se ve
L_12B5:
	ld d,000h		;12b5   ; D = 0: por delante
	jr c,quita_tipo		;12b7   ; con entrada
	inc d			;12b9   ; D = 1: por detras
quita_tipo:		; con el tipo 5 o mas, se quita; si no, 0xC524 = 0 y 0x12D8
	ld a,(ix+000h)		;12ba   ; el tipo
	cp 005h		;12bd   ; 5 o mas?
	ld a,000h		;12bf
	jr nc,quita2		;12c1   ; si: se quita
	ld (0c524h),a		;12c3   ; 0xC524 = 0
	call mira_d		;12c6
quita2:		; tipo = 0 y un rival menos
	xor a			;12c9   ; 0...
	ld (ix+000h),a		;12ca   ; ...el tipo: libre
	ld hl,0c512h		;12cd   ; los que hay...
	dec (hl)			;12d0   ; ...uno menos
pon_visible:		; +3 = B and C; acarreo si se ve
	ld a,b			;12d1   ; B...
	and c			;12d2   ; ...y C
	ld (ix+003h),a		;12d3   ; +3
	rra			;12d6   ; al acarreo
	ret			;12d7   ; y vuelve
mira_d:		; con D no 0, salta; con +0x37, sigue
	ld a,d			;12d8   ; D?
	and a			;12d9
	jr nz,$+29		;12da
	ld a,(ix+037h)		;12dc   ; +0x37?
	and a			;12df
	jr nz,$+4		;12e0
	ret			;12e2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x12e3..0x12e4  (1 bytes)
DATA_12E3:
	defb 0c9h	; 12e3

; ======================================================================
; CODIGO 0x12e4..0x12ec  (8 bytes)
; ======================================================================


L_12E4:
	ld a,(0c53bh)		;12e4
	inc a			;12e7
	ld (0c53bh),a		;12e8
	ret			;12eb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x12ec..0x12f7  (11 bytes)
DATA_12EC:
	defb 011h,03dh,0c5h,03dh,06fh,026h,000h,029h,029h,019h,0c9h	; 12ec  .=.=o&.))..

; ======================================================================
; CODIGO 0x12f7..0x12fe  (7 bytes)
; ======================================================================


L_12F7:
	ld a,(ix+037h)		;12f7   ; +0x37
	and a			;12fa   ; 0?
	jr z,$+4		;12fb
	ret			;12fd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x12fe..0x12ff  (1 bytes)
DATA_12FE:
	defb 0c9h	; 12fe

; ======================================================================
; CODIGO 0x12ff..0x1307  (8 bytes)
; ======================================================================


L_12FF:
	ld a,(0c53bh)		;12ff   ; 0xC53B - 1
	dec a			;1302   ; - 1
	ld (0c53bh),a		;1303   ; guardado
	ret			;1306   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1307..0x133a  (51 bytes)
DATA_1307:
	defb 048h,002h,04bh,002h,050h,003h,054h,003h,058h,004h,05bh,004h,060h,005h,064h,005h	; 1307  H.K.P.T.X.[.`.d.
	defb 064h,005h,064h,005h,064h,005h,064h,005h,064h,005h,064h,005h,044h,048h,049h,04fh	; 1317  d.d.d.d.d.d.DHIO
	defb 052h,054h,058h,05bh,044h,05bh,047h,05bh,04bh,05bh,04fh,05ch,054h,05ch,054h,05ch	; 1327  RTX[D[G[K[O\T\T\
	defb 054h,05eh,05ah	; 1337

; ======================================================================
; CODIGO 0x133a..0x1424  (234 bytes)
; ======================================================================


L_133A:
	call L_135F		;133a   ; sin linea de antes, nada
	ret c			;133d   ; si: nada
	ld a,(0c402h)		;133e   ; la linea de arriba
	ld d,a			;1341   ; en D
	ld a,(0c407h)		;1342   ; la de abajo
	ld e,a			;1345   ; en E
	ld a,(ix+023h)		;1346   ; ahora...
	cp d			;1349   ; por encima de la de arriba?
	jr c,L_1356		;134a   ; si: le adelantan
	ld a,(ix+02dh)		;134c   ; ...y antes
	cp e			;134f   ; antes, por encima de la de abajo?
	ret nc			;1350   ; no: nada
	ld a,001h		;1351   ; el jugador adelanta: puesto - 1
	jp 0482dh		;1353   ; -> demo1b L_482D
L_1356:
	ld a,(ix+02dh)		;1356   ; antes...
	cp e			;1359   ; ...por debajo de la de abajo?
	ret c			;135a   ; no: nada
	xor a			;135b   ; A = 0
	jp 0482dh		;135c   ; -> demo1b L_482D
L_135F:
	ld a,(ix+02dh)		;135f   ; sin linea de antes (0xFF)
	add a,001h		;1362   ; + 1
	ret c			;1364   ; 0xFF: acarreo
	ld c,000h		;1365   ; C = 0
	ld a,(ix+000h)		;1367   ; el tipo
	and a			;136a   ; 0?
	jr z,L_1371		;136b   ; si: sin acarreo
	cp 005h		;136d   ; 5 o mas
	ret nc			;136f   ; si: acarreo
	ld c,a			;1370
L_1371:
	ccf			;1371
	ret			;1372
compara:		; compara HL con DE: acarreo si HL < DE, Z si son iguales
	ld a,h			;1373   ; la parte alta
	cp d			;1374   ; contra D
	ret nz			;1375   ; distinta: ya esta
	ld a,l			;1376   ; la baja
	cp e			;1377   ; contra E
	ret			;1378   ; y vuelve
guarda4:		; (HL..HL+3) = C, B, E, D
	ld (hl),c			;1379   ; C
	inc hl			;137a   ; el siguiente
	ld (hl),b			;137b   ; B
	inc hl			;137c   ; el siguiente
	ld (hl),e			;137d   ; E
	inc hl			;137e   ; el siguiente
	ld (hl),d			;137f   ; D
	ret			;1380   ; y vuelve
lee4:		; C, B, E, D = (HL..HL+3)
	ld c,(hl)			;1381   ; C
	inc hl			;1382   ; el siguiente
	ld b,(hl)			;1383   ; B
	inc hl			;1384   ; el siguiente
	ld e,(hl)			;1385   ; E
	inc hl			;1386   ; el siguiente
	ld d,(hl)			;1387   ; D
	ret			;1388   ; y vuelve
L_1389:
	ld hl,00000h		;1389   ; 0
	xor a			;138c   ; A = 0...
	ld b,a			;138d   ; ...B = 0
mult_bit:		; un bit de C
	inc c			;138e   ; C = 0: acabado
	dec c			;138f   ; 0?
	jr z,L_13A0		;1390   ; si: acabado
	srl c		;1392   ; el bit de abajo
	jr nc,mult_dobla		;1394   ; 0: sin sumar
	add hl,de			;1396   ; + DE (y B arriba)
	adc a,b			;1397   ; con acarreo
mult_dobla:		; DE x 2
	sla e		;1398   ; DE...
	rl d		;139a   ; ...x 2...
	rl b		;139c   ; ...con B arriba
	jr mult_bit		;139e   ; el siguiente bit
L_13A0:
	ret			;13a0   ; y vuelve
negativo:		; HL = -HL
	ld a,l			;13a1   ; complemento a 1...
	cpl			;13a2   ; complemento...
	ld l,a			;13a3   ; L
	ld a,h			;13a4   ; la alta...
	cpl			;13a5   ; ...complemento a 1
	ld h,a			;13a6   ; H
	inc hl			;13a7   ; ...+ 1
	ret			;13a8   ; y vuelve
L_13A9:
	ld hl,0cf00h		;13a9
	ld de,0cf04h		;13ac
	ld b,004h		;13af
	or a			;13b1
suma4_byte:		; uno con el acarreo
	ld a,(de)			;13b2   ; el sumando
	inc de			;13b3   ; el siguiente
	adc a,(hl)			;13b4   ; + con acarreo
llena_e0:		; uno
	ld (hl),a			;13b5   ; guardado
	inc hl			;13b6   ; el siguiente
	djnz suma4_byte		;13b7   ; los 4
	ret			;13b9   ; y vuelve
L_13BA:
	ld hl,00000h		;13ba   ; HL = 0: el resto
	exx			;13bd   ; a los otros
	ld b,010h		;13be   ; 16 bits
div_bit:		; un bit
	exx			;13c0   ; los normales
	sla e		;13c1   ; DE x 2...
	rl d		;13c3   ; DE x 2...
	adc hl,hl		;13c5   ; ...al resto
	sbc hl,bc		;13c7   ; cabe?
	jr c,L_13CE		;13c9   ; no cabe
	inc e			;13cb   ; si: 1
	jr L_13CF		;13cc   ; al siguiente
L_13CE:
	add hl,bc			;13ce   ; + BC
L_13CF:
	exx			;13cf   ; a los otros
	djnz div_bit		;13d0   ; los 16
	exx			;13d2   ; otra vez
	ret			;13d3   ; y vuelve
suma24:		; B:H:L += C:D:E
	ld a,l			;13d4   ; L + E
	add a,e			;13d5   ; + E
	ld l,a			;13d6   ; L
	ld a,h			;13d7   ; H + D + acarreo
	adc a,d			;13d8   ; + D
	ld h,a			;13d9   ; H
	ld a,b			;13da   ; B + C + acarreo
	adc a,c			;13db   ; + C
	ld b,a			;13dc   ; B
	ret			;13dd   ; y vuelve
resta4:		; C, B, E, D = (HL..HL+3) - C, B, E, D (32 bits)
	ld a,(hl)			;13de   ; byte 0
	sub c			;13df   ; - C
	ld c,a			;13e0   ; C
	inc hl			;13e1   ; el siguiente
	ld a,(hl)			;13e2   ; byte 1, con el acarreo
	sbc a,b			;13e3   ; - B
	ld b,a			;13e4   ; B
	inc hl			;13e5   ; el siguiente
	ld a,(hl)			;13e6   ; byte 2
	sbc a,e			;13e7   ; - E
	ld e,a			;13e8   ; E
	inc hl			;13e9   ; el siguiente
	ld a,(hl)			;13ea   ; byte 3
	sbc a,d			;13eb   ; - D
	ld d,a			;13ec   ; D
	ret			;13ed   ; y vuelve
valor_abs:		; A = |A|; acarreo si era negativo
	ld b,a			;13ee   ; A en B
	rla			;13ef   ; el signo al acarreo
	ld a,b			;13f0   ; A otra vez
	jr nc,L_13F6		;13f1   ; positivo: tal cual
	scf			;13f3   ; negativo: acarreo...
	neg		;13f4   ; ...y sin signo
L_13F6:
	ret			;13f6   ; y vuelve
L_13F7:
	call coche_dibujo		;13f7   ; el dibujo
	call L_1417		;13fa   ; los sprites
	ret			;13fd   ; y vuelve
coche_dibujo:		; los dos bloques del coche segun 0xC40A (tablas 0x1424 y 0x142C) a la VRAM
	ld a,(0c40ah)		;13fe   ; 0xC40A
	ld hl,01424h		;1401   ; la primera tabla
	call 0806bh		;1404   ; -> carg1 palabra_tabla
	call bloque_vram		;1407   ; a la VRAM
	ld a,(0c40ah)		;140a
	ld hl,0142ch		;140d   ; la segunda
	call 0806bh		;1410   ; -> carg1 palabra_tabla
	call bloque_vram		;1413   ; a la VRAM
	ret			;1416
L_1417:
	ld hl,01440h		;1417
	call bloque_vram		;141a
	ld hl,01446h		;141d
	call bloque_vram		;1420
	ret			;1423

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1424..0x144c  (40 bytes)
DATA_1424:
	defb 034h,014h,034h,014h,034h,014h,034h,014h,03ah,014h,03ah,014h,03ah,014h,03ah,014h	; 1424  4.4.4.4.:.:.:.:.
	defb 03ch,005h,008h,003h,000h,0c0h,05ch,005h,008h,003h,000h,0d0h,06ch,005h,016h,002h	; 1434  <.....\.....l...
	defb 000h,000h,082h,005h,00ah,002h,000h,040h	; 1444  .......@

; ======================================================================
; CODIGO 0x144c..0x1529  (221 bytes)
; ======================================================================


L_144C:
	xor a			;144c   ; bit 16 a 0
	ld (0faf6h),a		;144d   ; 0xFAF6 = 0
	ld de,0f600h		;1450   ; a la VRAM 0xF600...
	ld hl,0c780h		;1453   ; ...desde 0xC780...
	ld bc,00080h		;1456   ; ...128 bytes
	call 08bdeh		;1459   ; -> carg1 ldirvm
	ret			;145c
L_145D:
	ld c,000h		;145d
	ld b,01dh		;145f
	ld hl,0c780h		;1461   ; la copia de los sprites
sprite_limpio:		; uno
	ld d,000h		;1464   ; D = 0
	ld a,0d5h		;1466   ; Y = 0xD5
	ld (hl),a			;1468   ; Y
	inc hl			;1469   ; la X
	inc hl			;146a   ; el patron
	ld a,c			;146b   ; patron 32 o mas?
	cp 020h		;146c   ; 32 o mas?
	jr c,pon_patron		;146e   ; no: tal cual
	ld d,020h		;1470   ; + 0x20
	cp 040h		;1472   ; 64 o mas?
	jr c,pon_patron		;1474   ; no
	ld d,040h		;1476   ; + 0x40
	cp 060h		;1478   ; 96 o mas?
	jr c,pon_patron		;147a   ; no
	ld d,060h		;147c   ; + 0x60
pon_patron:		; el patron + el salto
	add a,d			;147e   ; + el salto
	ld (hl),a			;147f   ; el patron
	ld a,004h		;1480   ; el siguiente: + 4
	add a,c			;1482   ; + 4
	ld c,a			;1483   ; el patron siguiente
	inc hl			;1484   ; 4 bytes por sprite
	inc hl			;1485   ; los otros 2
	djnz sprite_limpio		;1486   ; los demas
	ret			;1488   ; y vuelve
rota_lineas:		; salvo con un rival cerca (linea >= 0x58), 0xCA0B a 0; luego, segun 0xCA0B (que va de 0 a 1), copia tres lineas de la pagina 1 (224-226) a 232-234 en un orden u otro y cambia de sitio bloques de 32 bytes en 0xC780
	ld a,(0c550h)		;1489   ; el primero
	and a			;148c   ; activo?
	jr z,L_1496		;148d   ; no: el segundo
	ld a,(0c573h)		;148f   ; su linea
	cp 058h		;1492   ; cerca?
	jr nc,L_14A8		;1494   ; si: a rotar
L_1496:
	ld a,(0c590h)		;1496   ; el segundo
	and a			;1499   ; activo?
	jr z,L_14A3		;149a   ; no: ninguno cerca
	ld a,(0c5b3h)		;149c   ; su linea
	cp 058h		;149f   ; cerca?
	jr nc,L_14A8		;14a1   ; si: a rotar
L_14A3:
	ld a,000h		;14a3   ; 0...
	call L_151A		;14a5   ; ...a 0xCA0B
L_14A8:
	call cuenta_ca0b		;14a8   ; 0xCA0B + 1 (de 0 a 1)
	ld hl,01529h		;14ab   ; orden 0
	and a			;14ae   ; 0?
	push af			;14af   ; guardado
	jr z,L_14BB		;14b0   ; si: el orden 0
	ld hl,01535h		;14b2   ; orden 1
	dec a			;14b5   ; 1?
	jr nz,L_14BB		;14b6
	ld hl,01541h		;14b8   ; orden 2
L_14BB:
	exx			;14bb   ; a los otros
	ld b,003h		;14bc   ; 3 copias
L_14BE:
	exx			;14be   ; otra vez
	push hl			;14bf   ; la lista
	call lee_copia		;14c0   ; SY y DY
	ld a,005h		;14c3   ; de la pagina 1 a la 1
	call 08363h		;14c5   ; -> carg1 copia_lineas
	pop hl			;14c8   ; la lista
	ld de,00004h		;14c9   ; 4 bytes por copia
	add hl,de			;14cc   ; la siguiente
	exx			;14cd   ; a los otros
	djnz L_14BE		;14ce   ; las 3
	exx			;14d0   ; otra vez
	pop af			;14d1   ; orden 0: nada mas
	ret z			;14d2   ; si: vuelve
	ld hl,0154dh		;14d3   ; orden 1
	dec a			;14d6   ; 1?
	jr nz,L_14DC		;14d7
	ld hl,01555h		;14d9   ; orden 2
L_14DC:
	exx			;14dc   ; a los otros
	ld b,004h		;14dd   ; 4 movimientos
rota_bloque:		; uno
	exx			;14df   ; otra vez
	push hl			;14e0   ; la lista
	call dos_sitios		;14e1   ; desde y a donde
	ld bc,00020h		;14e4   ; 32 bytes
	ldir		;14e7   ; copia
	pop hl			;14e9   ; la lista
	inc hl			;14ea   ; la pareja siguiente
	inc hl			;14eb   ; ...de dos en dos
	exx			;14ec   ; a los otros
	djnz rota_bloque		;14ed   ; los 4
	exx			;14ef   ; otra vez
	ret			;14f0   ; y vuelve
dos_sitios:		; HL y DE de la pareja de bytes: 0xC780 + n (0xFF = 0xD000)
	ld a,(hl)			;14f1   ; el primero: origen
	call sitio		;14f2   ; en DE
	inc hl			;14f5   ; el siguiente
	ld a,(hl)			;14f6   ; el segundo: destino
	push de			;14f7   ; el origen a salvo
	call sitio		;14f8   ; en DE
	pop hl			;14fb   ; HL = el origen
	ret			;14fc   ; y vuelve
sitio:		; DE = 0xC780 + A (0xFF: 0xD000)
	push hl			;14fd   ; HL a salvo
	ld hl,0c780h		;14fe   ; la copia de los sprites
	ld de,00880h		;1501   ; 0xFF: + 0x880
	inc a			;1504   ; 0xFF?
	jr z,pon_sitio		;1505   ; 0xFF?
	dec a			;1507   ; n
	ld e,a			;1508   ; n
	ld d,000h		;1509   ; en DE
pon_sitio:		; el sitio
	add hl,de			;150b   ; sumado
	ex de,hl			;150c   ; en DE
	pop hl			;150d   ; HL otra vez
	ret			;150e   ; y vuelve
cuenta_ca0b:		; 0xCA0B + 1, de 0 a 1
	ld hl,0ca0bh		;150f   ; 0xCA0B + 1
	inc (hl)			;1512   ; + 1
	ld a,(hl)			;1513   ; el valor
	ld b,002h		;1514   ; de 0 a 1
	cp b			;1516   ; 2?
	jr c,L_151E		;1517   ; no: vale
	sub b			;1519   ; vuelve a 0
L_151A:
	ld hl,0ca0bh		;151a   ; 0xCA0B...
	ld (hl),a			;151d   ; ...= A
L_151E:
	ret			;151e   ; y vuelve
lee_copia:		; HL = la primera palabra (H = x, L = SY), DE = la segunda (D = lineas, E = DY)
	ld e,(hl)			;151f   ; E, D
	inc hl			;1520   ; el siguiente
	ld d,(hl)			;1521   ; D
	inc hl			;1522   ; el siguiente
	ld a,(hl)			;1523   ; L, H
	inc hl			;1524   ; el siguiente
	ld h,(hl)			;1525   ; H
	ld l,a			;1526   ; L
	ex de,hl			;1527   ; HL la primera, DE la segunda
	ret			;1528   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1529..0x155d  (52 bytes)
DATA_1529:
	defb 0e0h,000h,0e8h,001h,0e1h,000h,0e9h,001h,0e2h,000h,0eah,001h,0e0h,000h,0eah,001h	; 1529  ................
	defb 0e1h,000h,0e8h,001h,0e2h,000h,0e9h,001h,0e0h,000h,0e9h,001h,0e1h,000h,0eah,001h	; 1539  ................
	defb 0e2h,000h,0e8h,001h,000h,0ffh,020h,000h,040h,020h,0ffh,040h,000h,0ffh,040h,000h	; 1549  ...... .@ .@..@.
	defb 020h,040h,0ffh,020h	; 1559

; ======================================================================
; CODIGO 0x155d..0x15eb  (142 bytes)
; ======================================================================


bloque_vram:		; lee el bloque HL a 0x4000 y lo copia a la VRAM: sectores x 512 bytes, con su 0xFAF6
	call lee_bloque		;155d   ; el bloque
	push hl			;1560   ; la direccion de la VRAM
	ld a,(0c080h)		;1561   ; cuantos sectores
	ld h,a			;1564
	ld l,000h		;1565
	push hl			;1567
	call 08913h		;1568   ; -> carg1 lee_4000 | a 0x4000
	pop hl			;156b   ; sectores...
	add hl,hl			;156c   ; ...x 512
	ld c,l			;156d
	ld b,h			;156e
	ld a,(0c081h)		;156f   ; la parte de la VRAM
	ld (0faf6h),a		;1572
	pop de			;1575   ; a donde
	ld hl,04000h		;1576   ; desde 0x4000
	call 08bdeh		;1579   ; -> carg1 ldirvm | a la VRAM
	ret			;157c
bloque:		; lee el bloque HL a 0x4000 y lo manda a la VRAM en trozos de 64 x 32
	call lee_bloque		;157d   ; el bloque
	push hl			;1580
	ld a,(0c080h)		;1581   ; cuantos sectores
	ld h,a			;1584
	ld l,000h		;1585
	call 08913h		;1587   ; -> carg1 lee_4000 | a 0x4000
	pop de			;158a   ; la direccion de destino
	ld a,(0c080h)		;158b
	srl a		;158e   ; entre 2: los trozos
	ld b,a			;1590
	ld hl,04000h		;1591   ; desde 0x4000
bl_uno:		; un trozo de 64 x 32 a (D, E) de la pagina 0xC081
	push bc			;1594
	push de			;1595
	push hl			;1596
	ld a,(0c081h)		;1597   ; la pagina
	ld bc,04020h		;159a   ; 64 x 32
	call 08312h		;159d   ; -> carg1 manda_bytes | lo manda
	pop hl			;15a0
	call L_15BF		;15a1   ; HL siguiente
	pop de			;15a4
	call sig_64x32		;15a5   ; (D, E) siguiente
	pop bc			;15a8
	djnz bl_uno		;15a9   ; los demas
	ret			;15ab
lee_bloque:		; DE = sector, 0xC080 = sectores, 0xC081 = la pagina y HL = el destino
	ld e,(hl)			;15ac   ; el sector
	inc hl			;15ad
	ld d,(hl)			;15ae
	inc hl			;15af
	ld a,(hl)			;15b0   ; cuantos
	ld (0c080h),a		;15b1
	inc hl			;15b4
	ld a,(hl)			;15b5   ; la pagina
	ld (0c081h),a		;15b6
	inc hl			;15b9
	ld a,(hl)			;15ba   ; el destino...
	inc hl			;15bb
	ld h,(hl)			;15bc
	ld l,a			;15bd   ; ...en HL
	ret			;15be
L_15BF:
	ld de,00400h		;15bf
	add hl,de			;15c2
	ret			;15c3
sig_64x32:		; x + 64; al dar la vuelta, y + 32
	ld a,d			;15c4   ; x...
	add a,040h		;15c5   ; ...+ 64
	ld d,a			;15c7
	ret nc			;15c8   ; sin la vuelta: ya
	ld a,e			;15c9   ; y...
	add a,020h		;15ca   ; ...+ 32
	ld e,a			;15cc
	ret			;15cd
L_15CE:
	ld a,(0c039h)		;15ce   ; el circuito
	add a,a			;15d1
	ld hl,002f0h		;15d2
	call 08074h		;15d5   ; -> carg1 suma_hl
	ex de,hl			;15d8
	call 08a31h		;15d9   ; -> carg1 lee_cc00
	ret			;15dc
L_15DD:
	ld a,(0c405h)		;15dd   ; la postura del coche
	cp 00ch		;15e0
	jr nc,L_15E7		;15e2
	cp 005h		;15e4
	ret nc			;15e6
L_15E7:
	call L_165D		;15e7
	ret			;15ea

; ----------------------------------------------------------------------
; DATOS sin identificar  0x15eb..0x165d  (114 bytes)
DATA_15EB:
	defb 0cdh,021h,016h,03ah,015h,0c1h,0feh,00ah,03ah,003h,0c0h,00eh,001h,038h,005h,03ah	; 15eb  .!.:....:....8.:
	defb 011h,0c1h,00eh,008h,0a1h,028h,002h,023h,023h,05eh,023h,056h,0e5h,0ebh,011h,0e0h	; 15fb  .....(.##^#V....
	defb 000h,0cdh,018h,016h,0e1h,023h,05eh,023h,056h,0ebh,011h,0e0h,020h,03eh,002h,001h	; 160b  .....#^#V... >..
	defb 001h,020h,0cdh,0ceh,082h,0c9h,03ah,009h,0cah,006h,000h,0a7h,028h,007h,004h,03dh	; 161b  . ....:.....(..=
	defb 0e6h,002h,028h,001h,004h,078h,087h,021h,039h,016h,0cdh,06bh,080h,0c9h,045h,016h	; 162b  ..(..x.!9..k..E.
	defb 049h,016h,04dh,016h,051h,016h,055h,016h,059h,016h,0e0h,000h,0e0h,040h,0e0h,020h	; 163b  I.M.Q.U.Y....@.
	defb 0e0h,060h,0e1h,020h,0e1h,060h,0e1h,040h,0e1h,080h,0e2h,040h,0e2h,080h,0e2h,060h	; 164b  .`. .`.@...@...`
	defb 0e2h,0a0h	; 165b

; ======================================================================
; CODIGO 0x165d..0x168a  (45 bytes)
; ======================================================================


L_165D:
	ld a,(0c405h)		;165d   ; la postura del coche
	ld hl,0168ah		;1660
	call 0806bh		;1663   ; -> carg1 palabra_tabla
sprites_alterna:		; los dos bytes que tocan
	ld a,(0c115h)		;1666   ; la velocidad
	cp 00ah		;1669
	ld a,(0c003h)		;166b   ; el contador de cuadros
	ld c,001h		;166e
	jr nc,sprites_par		;1670
	ld a,(0c111h)		;1672   ; o la posicion
	ld c,010h		;1675
sprites_par:		; el par siguiente si toca
	and c			;1677
	jr z,pon_patrones		;1678
	inc hl			;167a
	inc hl			;167b
pon_patrones:		; en la tabla de sprites de 0xC780: el patron del primero (0xC782) y el del segundo (0xC786)
	ld de,0c782h		;167c   ; el patron del primero
	ex de,hl			;167f   ; HL = la tabla, DE = los patrones
	ld a,(de)			;1680
	ld (hl),a			;1681
	inc l			;1682   ; 4 bytes por sprite
	inc l			;1683
	inc l			;1684
	inc l			;1685
	inc de			;1686
	ld a,(de)			;1687   ; el del segundo
	ld (hl),a			;1688   ; a su sitio
	ret			;1689

; ----------------------------------------------------------------------
; DATOS sin identificar  0x168a..0x16ae  (36 bytes)
DATA_168A:
	defb 0a6h,016h,0a6h,016h,0a6h,016h,0a6h,016h,0a6h,016h,0a6h,016h,0a6h,016h,0a6h,016h	; 168a  ................
	defb 0a6h,016h,0a6h,016h,0a6h,016h,0a6h,016h,0a6h,016h,0aah,016h,000h,004h,01ch,020h	; 169a  ...............
	defb 000h,004h,018h,01ch	; 16aa

; ======================================================================
; CODIGO 0x16ae..0x16af  (1 bytes)
; ======================================================================


L_16AE:
	ret			;16ae

; ----------------------------------------------------------------------
; DATOS sin identificar  0x16af..0x177e  (207 bytes)
DATA_16AF:
	defb 03ah,003h,0c0h,00fh,00fh,0e6h,001h,032h,008h,0c5h,006h,000h,021h,050h,0c5h,07eh	; 16af  :......2....!P.~
	defb 0a7h,028h,008h,0cdh,0dah,016h,038h,003h,0cdh,01dh,017h,006h,001h,021h,090h,0c5h	; 16bf  .(....8......!..
	defb 07eh,0a7h,0c8h,0cdh,0dah,016h,0d8h,0cdh,01dh,017h,0c9h,03dh,032h,00ah,0c5h,078h	; 16cf  ~..........=2..x
	defb 032h,009h,0c5h,011h,02bh,000h,019h,07eh,032h,00bh,0c5h,0feh,014h,03fh,0c9h,03ah	; 16df  2...+..~2....?.:
	defb 00ah,0c5h,021h,0afh,042h,0cdh,06bh,080h,03ah,00bh,0c5h,087h,087h,087h,0cdh,074h	; 16ef  ..!.B.k.:......t
	defb 080h,03ah,008h,0c5h,047h,087h,080h,0cdh,074h,080h,0cdh,010h,017h,0cdh,08eh,011h	; 16ff  .:..G...t.......
	defb 0c9h,03ah,009h,0c5h,011h,000h,0e1h,0a7h,028h,003h,011h,000h,0e2h,0c9h,0cdh,045h	; 170f  .:......(......E
	defb 017h,0cdh,038h,017h,0ebh,03ah,008h,0c5h,0a7h,028h,002h,013h,013h,01ah,086h,077h	; 171f  ..8..:...(.....w
	defb 02ch,02ch,02ch,02ch,013h,01ah,086h,077h,0c9h,03ah,009h,0c5h,011h,0c2h,0c7h,0a7h	; 172f  ,,,,...w.:......
	defb 018h,003h,011h,0e2h,0c7h,0c9h,03ah,00ah,0c5h,021h,0aeh,038h,0cdh,06bh,080h,03ah	; 173f  ......:..!.8.k.:
	defb 00bh,0c5h,0cdh,06bh,080h,07eh,0e6h,00fh,0d6h,004h,087h,087h,021h,062h,017h,0cdh	; 174f  ...k.~......!b..
	defb 074h,080h,0c9h,000h,000h,008h,00ch,000h,000h,00ch,010h,000h,000h,010h,014h,000h	; 175f  t...............
	defb 000h,014h,018h,000h,000h,018h,01ch,000h,000h,01ch,020h,000h,000h,020h,024h	; 176f  .......... .. $

; ======================================================================
; CODIGO 0x177e..0x1805  (135 bytes)
; ======================================================================


plano_circuito:		; el plano del circuito (2 sectores desde 0x450 + circuito x 2), descomprimido en VRAM 0 (64 bytes de ancho) y copiado a (0x0E, 0x88): 0x48 x 0x30
	ld a,(0c039h)		;177e   ; el circuito
	add a,a			;1781   ; x 2
	ld hl,00450h		;1782   ; + 0x450
	call 08074h		;1785   ; -> carg1 suma_hl
	ex de,hl			;1788   ; es el sector
	call 08996h		;1789   ; -> carg1 lee_d000_2 | 2 a 0xD000
	ld de,0d000h		;178c   ; desde 0xD000...
	ld hl,00000h		;178f   ; ...a VRAM 0...
	ld a,040h		;1792   ; ...64 bytes de ancho
	call 08d09h		;1794   ; -> carg1 rle_caja
	ld hl,00000h		;1797   ; desde (0, 0)...
	ld de,00e88h		;179a   ; ...a (0x0E, 0x88)...
	ld bc,04830h		;179d   ; ...0x48 x 0x30
	ld a,000h		;17a0
	jp 082ceh		;17a2   ; -> carg1 copia
lee_cabina:		; los dibujos fijos del marcador, como en la carrera pero de otros sectores: 6 tandas de 2 sectores desde el 1232 y 6 desde el 1248 (rectangulos de 128 x 16 con HMMC, lista 0x1805) y 4 desde el 1264 (32 bloques de 8 x 8 cada una a la VRAM 0xC000, 0xC400, 0xC800 y 0xCC00)
	ld hl,01805h		;17a5   ; la lista
	ld de,004d0h		;17a8   ; desde el 1232...
	ld b,006h		;17ab   ; ...6 tandas
	call L_17DD		;17ad   ; los rectangulos
	ld de,004e0h		;17b0   ; desde el 1248
	ld b,006h		;17b3   ; 6 tandas
	call L_17DD		;17b5   ; los rectangulos
	ld hl,0c000h		;17b8   ; a la VRAM 0xC000
	ld de,004f0h		;17bb   ; desde el 1264...
	ld b,004h		;17be   ; ...4 tandas
L_17C0:
	push de			;17c0   ; el sector, el contador y la VRAM
	push bc			;17c1   ; a salvo
	push hl			;17c2   ; a salvo
	call 08996h		;17c3   ; -> carg1 lee_d000_2
	pop hl			;17c6   ; la VRAM
	push hl			;17c7   ; HL = la VRAM
	ex de,hl			;17c8   ; DE = la VRAM
	ld hl,0d000h		;17c9   ; desde lo leido
	ld b,020h		;17cc   ; 32 bloques
	call 08456h		;17ce   ; -> carg1 copia_bloques
	pop hl			;17d1   ; la VRAM
	ld a,h			;17d2   ; HL + 0x400
	add a,004h		;17d3   ; + 4...
	ld h,a			;17d5   ; ...x 256
	pop bc			;17d6   ; la cuenta
	pop de			;17d7   ; el sector
	inc de			;17d8   ; el sector siguiente (de 2 en 2)
	inc de			;17d9
	djnz L_17C0		;17da   ; las B tandas
	ret			;17dc   ; y vuelve
L_17DD:
	push de			;17dd   ; el sector, el contador y la lista
	push bc			;17de   ; a salvo
	push hl			;17df   ; a salvo
	call 08996h		;17e0   ; -> carg1 lee_d000_2
	pop hl			;17e3   ; la lista
	call L_17F3		;17e4   ; posicion y alto
	push hl			;17e7   ; la lista a salvo
	call L_17FE		;17e8   ; a la pagina 0
	pop hl			;17eb   ; la lista
	pop bc			;17ec   ; el sector siguiente
	pop de			;17ed   ; el sector
	inc de			;17ee   ; de 2 en 2
	inc de			;17ef
	djnz L_17DD		;17f0   ; las B tandas
	ret			;17f2   ; y vuelve
L_17F3:
	ld e,(hl)			;17f3   ; E: y
	inc hl			;17f4   ; el siguiente
	ld d,(hl)			;17f5   ; D: x
	inc hl			;17f6   ; el siguiente
	ld c,(hl)			;17f7   ; C = alto
	inc hl			;17f8   ; el siguiente
	ld b,(hl)			;17f9
	inc hl			;17fa
	ld a,(hl)			;17fb
	inc hl			;17fc
	ret			;17fd
L_17FE:
	ld hl,0d000h		;17fe
	call 08312h		;1801   ; -> carg1 manda_bytes
	ret			;1804

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1805..0x1841  (60 bytes)
DATA_1805:
	defb 080h,000h,010h,080h,000h,090h,000h,010h,080h,000h,0a0h,000h,010h,080h,000h,0b0h	; 1805  ................
	defb 000h,010h,080h,000h,0c0h,000h,010h,080h,000h,0d0h,000h,004h,080h,000h,080h,080h	; 1815  ................
	defb 010h,080h,000h,090h,080h,010h,080h,000h,0a0h,080h,010h,080h,000h,0b0h,080h,010h	; 1825  ................
	defb 080h,000h,0c0h,080h,010h,080h,000h,0d0h,080h,004h,080h,000h	; 1835  ............

; ======================================================================
; CODIGO 0x1841..0x1a1a  (473 bytes)
; ======================================================================


L_1841:
	call lee_cabina		;1841
	call plano_circuito		;1844
	call prepara_pista		;1847
	call L_184E		;184a
	ret			;184d
L_184E:
	call velocidad		;184e   ; la velocidad
	call prepara_aguja		;1851   ; la aguja
	call L_18AF		;1854   ; la marcha
	call testigos_a_0		;1857   ; los testigos a 0
	call L_19B5		;185a   ; el punto en el plano
	call prepara_gasolina		;185d   ; el indicador de 0xC41B
	call vuelta_pinta		;1860   ; la vuelta
	ret			;1863   ; y vuelve
marcadores:		; uno de cuatro cada cuadro: 0 = marcha y punto del plano, 1 = testigos, 2 = 0x3375, 3 = la velocidad
	ld a,(0c003h)		;1864   ; el contador de cuadros...
	and 003h		;1867   ; ...de 0 a 3
	cp 003h		;1869   ; 3?
	jr z,velocidad		;186b   ; la velocidad
	cp 001h		;186d   ; 1?
	jp z,testigos		;186f   ; los testigos
	cp 002h		;1872   ; 2?
	jp z,aguja		;1874   ; la aguja
	call marcha		;1877   ; la marcha
	call punto_plano		;187a   ; el punto del plano
	ret			;187d   ; y vuelve
velocidad:		; los km/h: 0xC114 x 8 / 256 en BCD, tres cifras en (0x6D, 0x88)
	xor a			;187e   ; A = 0: la parte alta
	ld hl,(0c114h)		;187f   ; 0xC114...
	add hl,hl			;1882   ; ...x 8...
	adc a,a			;1883   ; x 2...
	add hl,hl			;1884
	adc a,a			;1885   ; x 4...
	add hl,hl			;1886
	adc a,a			;1887   ; x 8
	ld l,h			;1888   ; .../ 256
	ld h,a			;1889   ; la alta
	call L_189E		;188a   ; a BCD
	ld (0d000h),de		;188d   ; en 0xD000
	ld hl,0d001h		;1891   ; la cifra mas alta
	ld b,003h		;1894   ; 3 cifras
	ld de,06d88h		;1896   ; en (0x6D, 0x88)
	ld a,050h		;1899   ; caracteres desde el 0x50
	jp L_1AE9		;189b   ; pintadas
L_189E:
	ld b,010h		;189e   ; 16 bits
	ld de,00000h		;18a0   ; DE = 0
bcd_bit:		; uno: DE x 2 + el bit, en decimal
	add hl,hl			;18a3   ; el bit de arriba de HL...
	ld a,e			;18a4   ; E...
	adc a,a			;18a5   ; ...entra en E, en decimal
	daa			;18a6   ; en decimal
	ld e,a			;18a7   ; E
	ld a,d			;18a8   ; D...
	adc a,a			;18a9   ; ...y en D
	daa			;18aa   ; en decimal
	ld d,a			;18ab   ; D
	djnz bcd_bit		;18ac   ; los 16
	ret			;18ae   ; y vuelve
L_18AF:
	ld a,(0c11eh)		;18af   ; la marcha
	ld (0c370h),a		;18b2   ; a 0xC370
	jr L_18CE		;18b5   ; y se pinta
marcha:		; si la marcha (0xC11E) ha cambiado, borra la de antes (0x1BA6) y pinta la nueva (0x1BB5)
	ld a,(0c11eh)		;18b7   ; la marcha
	ld hl,0c370h		;18ba   ; la de antes
	cp (hl)			;18bd   ; la misma: nada
	ret z			;18be   ; si
	ld b,a			;18bf   ; la nueva
	ld a,(hl)			;18c0   ; la de antes
	ld (hl),b			;18c1   ; se guarda
	ld hl,01ba6h		;18c2   ; la de antes...
	call L_1B64		;18c5   ; su entrada
	call L_1B4F		;18c8   ; ...en blanco
	ld a,(0c370h)		;18cb   ; la nueva
L_18CE:
	ld hl,01bb5h		;18ce   ; la tabla
	call L_1B64		;18d1   ; su entrada
	jp L_1B4F		;18d4   ; pintada
testigos_a_0:		; 0xC376-0xC37F a 0
	ld hl,0c376h		;18d7   ; desde 0xC376
	ld de,0c377h		;18da   ; al siguiente
	ld bc,00009h		;18dd   ; 10 bytes
	xor a			;18e0   ; 0
	ld (hl),a			;18e1   ; el primero
	ldir		;18e2   ; los demas
	ret			;18e4   ; y vuelve
testigos:		; los testigos de la cabina: los de 0xC135-0xC13E (0x1911) y tres sueltos (0xC139, 0xC13C, 0xC13D) que se encienden una vez
	call testigos_pares		;18e5   ; los pares
	ld hl,0c139h		;18e8   ; 0xC139
	ld de,0c37dh		;18eb   ; su marca
	call testigo_una_vez		;18ee   ; una vez
	ld hl,0c13ch		;18f1   ; 0xC13C
	ld de,0c37eh		;18f4   ; su marca
	ld c,016h		;18f7   ; el dibujo 0x16
	call testigo_una_vez6		;18f9   ; una vez (6 x 6)
	ld hl,0c13dh		;18fc   ; 0xC13D
	ld de,0c37fh		;18ff   ; su marca
	ld c,017h		;1902   ; el dibujo 0x17
testigo_una_vez:		; si (HL) no es 0 y su marca (DE) aun no, se marca y se pinta el dibujo C
	ld a,(hl)			;1904   ; encendido?
	and a			;1905   ; 0?
	ret z			;1906   ; si: nada
	ex de,hl			;1907   ; la marca
	ld a,(hl)			;1908   ; ya pintado?
	and a			;1909   ; 0?
	ret nz			;190a   ; no: ya
	ld (hl),001h		;190b   ; se marca
	ld a,c			;190d   ; el dibujo
	jp pinta_dibujo		;190e   ; pintado
testigos_pares:		; cada testigo de 0xC376 (IX) segun dos variables (0xC135 con 0xC13B, ...): 4 + 1 + 2 pares
	ld ix,0c376h		;1911   ; los estados
	ld hl,0c135h		;1915   ; las primeras...
	ld de,0c13bh		;1918   ; ...y las segundas
	ld c,000h		;191b   ; dibujo 0
	ld b,004h		;191d   ; 4 pares
	call testigo_par		;191f   ; los 4
	ld a,(0c13eh)		;1922   ; 0xC13E - 5...
	sub 005h		;1925   ; - 5
	ld de,0d000h		;1927   ; ...en 0xD000 como segunda
	ld (de),a			;192a   ; guardado
	ld hl,0c13ah		;192b   ; 0xC13A
	ld b,001h		;192e   ; 1 par
	call testigo_par		;1930   ; el par
	ld hl,0c137h		;1933   ; 0xC137 con 0xC139
	ld de,0c139h		;1936   ; los testigos
	ld b,002h		;1939   ; 2 pares
testigo_par:		; uno y el siguiente (dibujo + 3)
	push hl			;193b   ; a salvo
	push de			;193c   ; a salvo
	push bc			;193d   ; a salvo
	ld b,c			;193e   ; B = el dibujo
	call testigo		;193f   ; testigo
	pop bc			;1942   ; la cuenta
	pop de			;1943   ; la segunda
	pop hl			;1944   ; la primera
	ld a,c			;1945   ; el dibujo + 3
	add a,003h		;1946   ; + 3
	ld c,a			;1948   ; en C
	inc ix		;1949   ; el estado siguiente
	inc hl			;194b   ; la variable siguiente
	djnz testigo_par		;194c   ; los B
	ret			;194e   ; y vuelve
testigo:		; C = 1 (la primera) + 2 (la segunda); si cambia y el estado no es ya 3, se suma y se pinta su dibujo
	ld c,000h		;194f   ; la primera?
	ld a,(hl)			;1951   ; la primera
	and a			;1952   ; 0?
	jr z,L_1956		;1953   ; si
	inc c			;1955   ; + 1
L_1956:
	ex de,hl			;1956   ; la segunda?
	ld a,(hl)			;1957   ; la segunda
	and a			;1958   ; 0?
	jr z,L_195D		;1959   ; si
	set 1,c		;195b   ; + 2
L_195D:
	ld a,c			;195d   ; ninguna: nada
	and a			;195e   ; 0?
	ret z			;195f   ; si: nada
	ld a,(ix+000h)		;1960   ; el estado
	cp 003h		;1963   ; 3: ya todo
	ret z			;1965   ; si: nada
	cp c			;1966   ; igual?
	ret z			;1967   ; si: nada
	or c			;1968   ; se suma
	ld (ix+000h),a		;1969   ; el estado nuevo
	dec a			;196c   ; el dibujo: estado - 1 + B
	add a,b			;196d   ; + B
pinta_dibujo:		; el dibujo A de la tabla 0x1BC4: n piezas de 8 x 8 (caracter, y, x)
	ld hl,01bc4h		;196e   ; la tabla de dibujos
	call palabra_b		;1971   ; su lista
	ex de,hl			;1974   ; en HL
	ld b,(hl)			;1975   ; n
	ld a,b			;1976   ; 0?
	and a			;1977   ; 0: nada
	ret z			;1978   ; si: nada
	inc hl			;1979   ; la primera
L_197A:
	ld a,(hl)			;197a   ; el caracter
	inc hl			;197b   ; el siguiente
	ld e,(hl)			;197c   ; E: y
	inc hl			;197d   ; el siguiente
	ld d,(hl)			;197e   ; D: x
	inc hl			;197f   ; el siguiente
	call L_1B72		;1980   ; 8 x 8
	djnz L_197A		;1983   ; las n
	ret			;1985   ; y vuelve
testigo_una_vez6:		; como testigo_una_vez con piezas de 6 x 6
	ld a,(hl)			;1986   ; encendido?
	and a			;1987   ; 0?
	ret z			;1988   ; si: nada
	ex de,hl			;1989   ; la marca
	ld a,(hl)			;198a   ; ya pintado?
	and a			;198b   ; 0?
	ret nz			;198c   ; no: ya
	ld (hl),001h		;198d   ; se marca
	ld a,c			;198f   ; el dibujo
	ld hl,01bc4h		;1990   ; la tabla
	call palabra_b		;1993   ; su lista
	ex de,hl			;1996   ; en HL
	ld b,(hl)			;1997   ; n piezas
	inc hl			;1998   ; la primera
L_1999:
	ld a,(hl)			;1999   ; el caracter
	inc hl			;199a   ; el siguiente
	ld e,(hl)			;199b   ; E: y
	inc hl			;199c   ; el siguiente
	ld d,(hl)			;199d   ; D: x
	inc hl			;199e   ; el siguiente
	call L_1B84		;199f   ; 6 x 6
	djnz L_1999		;19a2   ; las n
	ret			;19a4   ; y vuelve
L_19A5:
	call dibujo_214c		;19a5   ; el dibujo
	call testigos_a_0		;19a8   ; los testigos a 0
	jp testigos		;19ab   ; y otra vez
dibujo_214c:		; las piezas de 0x1C74
	ld hl,01c74h		;19ae   ; la lista
	ld b,(hl)			;19b1   ; n
	inc hl			;19b2   ; la primera
	jr L_197A		;19b3   ; a pintar
L_19B5:
	ld hl,(0cc00h)		;19b5   ; el largo de la pista
	ld de,0cc12h		;19b8   ; + 0xCC12
	add hl,de			;19bb   ; sumado
	ld a,(hl)			;19bc   ; el byte
	ld (0c374h),a		;19bd   ; 0xC374
	inc hl			;19c0   ; detras
	ld (0c044h),hl		;19c1   ; la tabla de puntos
	call sprite_plano		;19c4   ; los sprites del plano
	ld a,0ffh		;19c7
	ld (0c371h),a		;19c9
punto_plano:		; el punto del jugador en el plano: por lo recorrido (0xC111, x 2 si 0xC374) cuando cambia (0xC371), su (y, x) de la tabla 0xC044 al sprite 31
	ld hl,(0c111h)		;19cc   ; lo recorrido
	ld a,(0c374h)		;19cf   ; 0xC374?
	and a			;19d2
	jr z,pp_normal		;19d3   ; 0: tal cual
	ld a,000h		;19d5
	add hl,hl			;19d7   ; x 2
	adc a,a			;19d8
	ld e,h			;19d9
	ld d,a			;19da
	ld a,e			;19db
	ld hl,0c371h		;19dc   ; el de antes
	cp (hl)			;19df
	ret z			;19e0   ; el mismo: nada
	ld (hl),a			;19e1   ; se guarda
	ex de,hl			;19e2
	jr pp_pon		;19e3
pp_normal:		; sin 0xC374: la parte alta
	ld a,h			;19e5
	ld hl,0c371h		;19e6   ; el de antes
	cp (hl)			;19e9
	ret z			;19ea   ; el mismo: nada
	ld (hl),a			;19eb   ; se guarda
	ld h,000h		;19ec
	ld l,a			;19ee
pp_pon:		; la palabra n de la tabla 0xC044 al sprite 31
	add hl,hl			;19ef   ; x 2
	ex de,hl			;19f0
	ld hl,(0c044h)		;19f1   ; la tabla
	add hl,de			;19f4
	ld e,(hl)			;19f5   ; la palabra
	inc hl			;19f6
	ld d,(hl)			;19f7
	ex de,hl			;19f8
	ld (0c7fch),hl		;19f9   ; al sprite 31
	ret			;19fc
sprite_plano:		; el sprite 31 sin dibujo (0xC7FE = 0xFF), su dibujo (32 bytes de 0x1A1A) a VRAM 0xFFE0 y sus colores (11)
	ld a,0ffh		;19fd   ; 0xFF...
	ld (0c7feh),a		;19ff   ; ...el dibujo del sprite 31
	ld hl,01a1ah		;1a02   ; desde 0x1A1A...
	ld de,0ffe0h		;1a05   ; ...a 0xFFE0...
	ld bc,00020h		;1a08   ; ...32 bytes
	call 08bdeh		;1a0b   ; -> carg1 ldirvm
	ld hl,0f5f0h		;1a0e   ; sus colores...
	ld bc,00010h		;1a11
	ld a,00bh		;1a14   ; ...11
	call 08bf1h		;1a16   ; -> carg1 rellena_vram
	ret			;1a19

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1a1a..0x1a3a  (32 bytes)
DATA_1A1A:
	defb 000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,000h,000h,000h,000h,000h,000h	; 1a1a  ................
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h	; 1a2a  ................

; ======================================================================
; CODIGO 0x1a3a..0x1a57  (29 bytes)
; ======================================================================


prepara_gasolina:		; el sprite 29 (0x1A57), sus colores (7) y el indicador desde 7
	ld hl,01a57h		;1a3a   ; desde 0x1A57...
	ld de,0c7f4h		;1a3d   ; ...al sprite 29
	ld bc,00004h		;1a40
	ldir		;1a43
	ld hl,0f5d0h		;1a45   ; sus colores...
	ld bc,00010h		;1a48
	ld a,007h		;1a4b   ; ...7
	call 08bf1h		;1a4d   ; -> carg1 rellena_vram
	ld a,007h		;1a50   ; 7...
	ld hl,0c372h		;1a52   ; ...a 0xC372
	jr $+19		;1a55

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1a57..0x1a5b  (4 bytes)
DATA_1A57:
	defb 000h,000h,0f4h,000h	; 1a57

; ======================================================================
; CODIGO 0x1a5b..0x1a8a  (47 bytes)
; ======================================================================


L_1A5B:
	ld a,(0c41bh)		;1a5b   ; 0xC41B...
	rlca			;1a5e   ; ...los 3 bits altos
	rlca			;1a5f   ; rotado
	rlca			;1a60   ; rotado
	and 007h		;1a61   ; de 0 a 7
	ld hl,0c372h		;1a63
	cp (hl)			;1a66   ; el mismo: nada
	ret z			;1a67   ; si
indicador_pon:		; la posicion del indicador de la gasolina (0x1A8A) al sprite 29 y su dibujo (32 bytes de 0x6CA8 + 0xC372 x 32) a VRAM 0xFFA0
	ld (hl),a			;1a68   ; guardado
	ld hl,01a8ah		;1a69   ; la tabla
	call 0806bh		;1a6c   ; -> carg1 palabra_tabla
	ld (0c7f4h),hl		;1a6f   ; al sprite 29
	ld a,(0c372h)		;1a72   ; el dibujo
	ld l,a			;1a75
	ld h,000h		;1a76
	add hl,hl			;1a78   ; x 32
	add hl,hl			;1a79
	add hl,hl			;1a7a
	add hl,hl			;1a7b
	add hl,hl			;1a7c
	ld de,06ca8h		;1a7d   ; desde 0x6CA8
	add hl,de			;1a80
	ld de,0ffa0h		;1a81   ; a 0xFFA0...
	ld bc,00020h		;1a84   ; ...32 bytes
	jp 08bdeh		;1a87   ; -> carg1 ldirvm

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1a8a..0x1a9a  (16 bytes)
DATA_1A8A:
	defb 08bh,0aah,08bh,0ach,08bh,0aeh,08bh,0b0h,08bh,0b3h,08bh,0b3h,08bh,0b3h,08bh,0b3h	; 1a8a  ................

; ======================================================================
; CODIGO 0x1a9a..0x1ab9  (31 bytes)
; ======================================================================


puesto_pinta:		; el puesto (0xC103) en (0xD8, 0xC8)
	ld a,(0c103h)		;1a9a   ; el puesto
	ld hl,0d000h		;1a9d   ; a 0xD000
	call pon_hl		;1aa0
	ld de,0d8c8h		;1aa3   ; en (0xD8, 0xC8)
	jp L_1B1C		;1aa6
pon_hl:		; (HL) = A
	ld (hl),a			;1aa9
	ret			;1aaa
vuelta_pinta:		; la vuelta: las que quedan (0xC101) + 1 en (0x18, 0xC8)
	ld hl,0d000h		;1aab
	ld a,(0c101h)		;1aae   ; las vueltas que quedan
	ld (hl),a			;1ab1
	inc (hl)			;1ab2   ; + 1
	ld de,018c8h		;1ab3   ; en (0x18, 0xC8)
	jp dos_cifras_b		;1ab6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ab9..0x1ac9  (16 bytes)
DATA_1AB9:
	defb 021h,005h,0d0h,011h,0c8h,0a8h,0cdh,01ch,01bh,023h,011h,0c8h,090h,0c3h,01ch,01bh	; 1ab9  !........#......

; ======================================================================
; CODIGO 0x1ac9..0x1aee  (37 bytes)
; ======================================================================


tiempo_vuelta:		; el tiempo de la vuelta (0xC183-0xC185) en y 0xC8, si 0xC185 es menos de 10
	call L_343A		;1ac9   ; lo de 0x343A
	ld a,(0c185h)		;1acc   ; 10 o mas?
	cp 00ah		;1acf
	ret nc			;1ad1   ; si: nada
	ld hl,0c183h		;1ad2   ; desde 0xC183
	ld de,068c8h		;1ad5   ; en x 0x68
	call L_1B1C		;1ad8
	inc hl			;1adb
	ld de,050c8h		;1adc   ; en x 0x50
	call L_1B1C		;1adf
	inc hl			;1ae2
	ld de,038c8h		;1ae3   ; en x 0x38
	jp dos_cifras_b		;1ae6
L_1AE9:
	ld c,000h		;1ae9   ; en blanco hasta la primera que no sea 0
	jp cifra_baja		;1aeb   ; a la baja

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1aee..0x1af0  (2 bytes)
DATA_1AEE:
	defb 00eh,000h	; 1aee

; ======================================================================
; CODIGO 0x1af0..0x1b56  (102 bytes)
; ======================================================================


cifras_par:		; las dos de un byte
	dec b			;1af0   ; la ultima?
	jr nz,L_1AF5		;1af1   ; no: tal cual
	ld c,0ffh		;1af3   ; ...el 0 se pinta
L_1AF5:
	ld a,(hl)			;1af5   ; la cifra
	rra			;1af6   ; la alta
	rra			;1af7   ; rotada
	rra			;1af8   ; rotada
	rra			;1af9   ; rotada
	call L_1B0B		;1afa   ; pintada
cifra_baja:		; la baja
	ld a,(hl)			;1afd   ; la cifra
	dec b			;1afe   ; la ultima?
	jr nz,cifra_baja2		;1aff   ; no
	ld c,0ffh		;1b01   ; si: el 0 se pinta
cifra_baja2:		; sigue
	inc b			;1b03   ; otra vez
	call L_1B0B		;1b04   ; pintada
	dec hl			;1b07   ; el byte anterior
	djnz cifras_par		;1b08   ; las demas
	ret			;1b0a   ; y vuelve
L_1B0B:
	and 00fh		;1b0b   ; la cifra
	jr z,cifra_car		;1b0d   ; una cifra distinta de 0...
	ld c,0ffh		;1b0f   ; ...las de detras se pintan
cifra_car:		; el caracter 0x50 + cifra
	add a,050h		;1b11   ; el caracter
	and c			;1b13   ; en blanco si C = 0
	call L_1B72		;1b14   ; pintada
	ld a,d			;1b17   ; x...
	add a,008h		;1b18   ; ...+ 8
	ld d,a			;1b1a   ; guardada
	ret			;1b1b   ; y vuelve
L_1B1C:
	ld a,(hl)			;1b1c   ; el byte
	rra			;1b1d   ; la alta
	rra			;1b1e   ; rotada
	rra			;1b1f   ; rotada
	rra			;1b20   ; rotada
	call cifra40		;1b21   ; pintada
	ld a,(hl)			;1b24   ; la baja
cifra40:		; el caracter 0x40 + cifra y avanza 8
	and 00fh		;1b25   ; la cifra
	add a,040h		;1b27   ; + 0x40
	call L_1B72		;1b29   ; pinta_car
	ld a,d			;1b2c   ; 8 a la derecha
	add a,008h		;1b2d   ; + 8
	ld d,a			;1b2f   ; guardada
	ret			;1b30   ; y vuelve
dos_cifras_b:		; igual, con la alta en blanco si es 0
	ld c,000h		;1b31   ; C = 0: aun en blanco
	ld a,(hl)			;1b33   ; la cifra alta
	rra			;1b34   ; rotada
	rra			;1b35   ; rotada
	rra			;1b36   ; rotada
	rra			;1b37   ; rotada
	and 00fh		;1b38   ; de 0 a 9
	jr z,L_1B3E		;1b3a   ; la alta 0: en blanco
	ld c,0ffh		;1b3c   ; C = 0xFF
L_1B3E:
	call cifra40c		;1b3e   ; la alta
	ld a,(hl)			;1b41   ; la baja...
	ld c,0ffh		;1b42   ; ...siempre
cifra40c:		; el caracter, en blanco si C = 0
	add a,040h		;1b44   ; + 0x40
	and c			;1b46   ; en blanco si C = 0
	call L_1B72		;1b47   ; pinta_car
	ld a,d			;1b4a   ; 8 a la derecha
	add a,008h		;1b4b   ; + 8
	ld d,a			;1b4d   ; guardada
	ret			;1b4e   ; y vuelve
L_1B4F:
	call lee_pieza		;1b4f   ; el caracter y donde
	call L_1B72		;1b52   ; pintado
	ret			;1b55   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1b56..0x1b5d  (7 bytes)
DATA_1B56:
	defb 0cdh,05dh,01bh,0cdh,084h,01bh,0c9h	; 1b56

; ======================================================================
; CODIGO 0x1b5d..0x1ba6  (73 bytes)
; ======================================================================


lee_pieza:		; A = caracter, DE = (x, y)
	ld a,(hl)			;1b5d   ; el caracter
	inc hl			;1b5e   ; el siguiente
	ld e,(hl)			;1b5f   ; E: y
	inc hl			;1b60   ; el siguiente
	ld d,(hl)			;1b61   ; D: x
	inc hl			;1b62   ; el siguiente
	ret			;1b63   ; y vuelve
L_1B64:
	ld b,a			;1b64   ; A...
	add a,a			;1b65   ; ...x 2...
	add a,b			;1b66   ; ...+ A: x 3
	jp 08074h		;1b67   ; -> carg1 suma_hl
palabra_b:		; DE = la palabra A de la tabla HL
	add a,a			;1b6a   ; x 2
	call 08074h		;1b6b   ; -> carg1 suma_hl
	ld e,(hl)			;1b6e   ; la palabra
	inc hl			;1b6f
	ld d,(hl)			;1b70
	ret			;1b71
L_1B72:
	push bc			;1b72   ; guarda...
	push hl			;1b73
	push de			;1b74
	call en_fuente_m		;1b75   ; en la fuente
	ld bc,00808h		;1b78   ; 8 x 8
	ld a,001h		;1b7b   ; de la pagina 1 a la 0
	call 082ceh		;1b7d   ; -> carg1 copia
	pop de			;1b80   ; ...y vuelve
	pop hl			;1b81
	pop bc			;1b82
	ret			;1b83   ; y vuelve
L_1B84:
	push bc			;1b84   ; guarda...
	push hl			;1b85
	push de			;1b86
	call en_fuente_m		;1b87   ; donde esta en la fuente
	ld bc,00606h		;1b8a   ; 6 x 6
	ld a,001h		;1b8d   ; de la pagina 1 a la 0
	call 082ceh		;1b8f   ; -> carg1 copia
	pop de			;1b92   ; ...y vuelve
	pop hl			;1b93
	pop bc			;1b94
	ret			;1b95   ; y vuelve
en_fuente_m:		; H, L = el caracter A en la fuente del marcador: (A mod 32) x 8, 0x80 + (A / 32) x 8
	ld b,a			;1b96   ; guardado
	and 01fh		;1b97   ; columna
	add a,a			;1b99   ; x 8
	add a,a			;1b9a
	add a,a			;1b9b
	ld h,a			;1b9c   ; H = x
	ld a,b			;1b9d   ; el caracter
	and 0e0h		;1b9e   ; fila
	rrca			;1ba0   ; / 4: x 8 por fila
	rrca			;1ba1
	add a,080h		;1ba2   ; + 0x80
	ld l,a			;1ba4   ; L = y
	ret			;1ba5   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ba6..0x1cb1  (267 bytes)
DATA_1BA6:
	defb 041h,0a3h,0aah,042h,0b3h,0aah,043h,0a3h,0b4h,044h,0b3h,0b4h,045h,0a3h,0c0h,04ah	; 1ba6  A..B..C..D..E..J
	defb 0a3h,0aah,04bh,0b3h,0aah,04ch,0a3h,0b4h,04dh,0b3h,0b4h,04eh,0a3h,0c0h,042h,01ch	; 1bb6  ..K..L..M..N..B.
	defb 04dh,01ch,058h,01ch,03bh,01ch,049h,01ch,051h,01ch,017h,01ch,023h,01ch,02bh,01ch	; 1bc6  M.X...I.Q...#.+.
	defb 00fh,01ch,01fh,01ch,027h,01ch,063h,01ch,05fh,01ch,06ah,01ch,01bh,01ch,0f4h,01bh	; 1bd6  ....'.c._.j.....
	defb 033h,01ch,013h,01ch,0f4h,01bh,02fh,01ch,0f5h,01bh,0fch,01bh,037h,01ch,000h,002h	; 1be6  3...../.....7...
	defb 001h,084h,0dfh,002h,084h,0eah,006h,00bh,08ch,0e0h,00ch,092h,0e0h,00dh,08ch,0eah	; 1bf6  ................
	defb 00eh,092h,0eah,00fh,0adh,0e0h,010h,0adh,0eah,001h,004h,08dh,0d8h,001h,003h,085h	; 1c06  ................
	defb 0d8h,001h,008h,08dh,0f0h,001h,007h,085h,0f0h,001h,005h,08dh,0d8h,001h,009h,08dh	; 1c16  ................
	defb 0f0h,001h,006h,08dh,0d8h,001h,00ah,08dh,0f0h,001h,034h,085h,0d8h,001h,035h,085h	; 1c26  ..........4...5.
	defb 0f0h,001h,019h,0a5h,0e4h,002h,011h,0a5h,0d8h,012h,0adh,0d8h,002h,015h,0a5h,0f0h	; 1c36  ................
	defb 016h,0adh,0f0h,001h,013h,0adh,0d8h,001h,017h,0adh,0f0h,002h,011h,0a5h,0d8h,014h	; 1c46  ................
	defb 0adh,0d8h,002h,015h,0a5h,0f0h,018h,0adh,0f0h,001h,01ah,0adh,0e4h,002h,01bh,0b3h	; 1c56  ................
	defb 0e0h,01ch,0b3h,0e8h,003h,01ah,0adh,0e4h,01dh,0b3h,0e0h,01eh,0b3h,0e8h,014h,022h	; 1c66  ..............."
	defb 085h,0d8h,023h,08dh,0d8h,024h,085h,0f0h,025h,08dh,0f0h,020h,084h,0dfh,021h,084h	; 1c76  ..#..$..%.. ..!.
	defb 0eah,026h,08ch,0e0h,027h,094h,0e0h,028h,08ch,0e8h,029h,094h,0e8h,02ah,0adh,0e0h	; 1c86  .&..'..(..)..*..
	defb 02bh,0adh,0eah,030h,0a5h,0e4h,02ch,0a5h,0d8h,02dh,0adh,0d8h,02eh,0a5h,0f0h,02fh	; 1c96  +..0..,..-...../
	defb 0adh,0f0h,031h,0adh,0e4h,032h,0b3h,0e0h,033h,0b3h,0e8h	; 1ca6  ..1..2..3..

; ======================================================================
; CODIGO 0x1cb1..0x1d68  (183 bytes)
; ======================================================================


L_1CB1:
	ld a,006h		;1cb1
	ld (0c039h),a		;1cb3   ; el circuito
	call L_1E49		;1cb6
	ld hl,0c100h		;1cb9
	ld de,0c101h		;1cbc   ; las vueltas que quedan
	ld bc,0003fh		;1cbf
	ld (hl),000h		;1cc2
	ldir		;1cc4
	ld hl,0c400h		;1cc6
	ld de,0c401h		;1cc9
	ld bc,00bffh		;1ccc
	ld (hl),000h		;1ccf
	ldir		;1cd1
	xor a			;1cd3
	ld (0c190h),a		;1cd4
	ld (0c029h),a		;1cd7   ; el desplazamiento vertical
	ld (0c03ah),a		;1cda
	ld (0c432h),a		;1cdd
	inc a			;1ce0
	ld (0c433h),a		;1ce1
	ld (0c103h),a		;1ce4   ; el puesto
	ld a,0ffh		;1ce7
	ld (0c053h),a		;1ce9
	call L_1D3A		;1cec
	call L_1D9C		;1cef
	call prepara_cambio		;1cf2
	call L_1DF3		;1cf5
	ld a,(0c059h)		;1cf8
	and a			;1cfb
	jr z,L_1D03		;1cfc
	ld a,002h		;1cfe
	ld (0c101h),a		;1d00   ; las vueltas que quedan
L_1D03:
	ld a,(0c047h)		;1d03   ; el modo
	cp 003h		;1d06
	ret nz			;1d08
	ld a,001h		;1d09
	ld (0c550h),a		;1d0b   ; el primer rival
	ld (0c104h),a		;1d0e
	ld a,(0c049h)		;1d11
	and a			;1d14
	jr z,L_1D1D		;1d15
	ld a,060h		;1d17
	ld (0c404h),a		;1d19   ; el lado del coche
	ret			;1d1c
L_1D1D:
	ld a,0a0h		;1d1d
	ld (0c404h),a		;1d1f   ; el lado del coche
	ld hl,(0c116h)		;1d22
	dec hl			;1d25
	ld (0c112h),hl		;1d26   ; el tramo del jugador
	ld a,001h		;1d29
	ld (0c432h),a		;1d2b
	ld hl,001c0h		;1d2e
	ld (0c427h),hl		;1d31
	ld a,030h		;1d34
	ld (0c425h),a		;1d36
	ret			;1d39
L_1D3A:
	ld a,(0c353h)		;1d3a   ; la dureza del neumatico
	ld hl,01d68h		;1d3d
	call 0806bh		;1d40   ; -> carg1 palabra_tabla
	ex de,hl			;1d43
	ld a,(0c355h)		;1d44   ; la suspension
	ld hl,01d7ch		;1d47
	call 0806bh		;1d4a   ; -> carg1 palabra_tabla
	ex de,hl			;1d4d
	ld c,l			;1d4e
	ld b,e			;1d4f
	call 05a7dh		;1d50   ; -> demo1b resta_f
	ex de,hl			;1d53
	ld a,(0c357h)		;1d54   ; el aleron
	ld hl,01d8ch		;1d57
	call 0806bh		;1d5a   ; -> carg1 palabra_tabla
	ex de,hl			;1d5d
	ld c,l			;1d5e
	ld b,e			;1d5f
	ld hl,0f008h		;1d60
	nop			;1d63
	ld (0c11fh),hl		;1d64
	ret			;1d67

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1d68..0x1d9c  (52 bytes)
DATA_1D68:
	defb 00ch,0b0h,00ch,0a0h,00ch,090h,00ch,080h,00bh,0f0h,00bh,0e0h,00bh,0d0h,00bh,0c0h	; 1d68  ................
	defb 009h,0b0h,009h,0a0h,005h,0f0h,005h,0e0h,005h,0d0h,005h,0c0h,005h,0b0h,005h,0a0h	; 1d78  ................
	defb 005h,090h,005h,080h,007h,080h,007h,090h,007h,0a0h,007h,0b0h,007h,0c0h,007h,0d0h	; 1d88  ................
	defb 007h,0e0h,007h,0f0h	; 1d98

; ======================================================================
; CODIGO 0x1d9c..0x1da9  (13 bytes)
; ======================================================================


L_1D9C:
	ld a,(0c357h)		;1d9c   ; el aleron
	ld hl,01da9h		;1d9f
	call 0806bh		;1da2   ; -> carg1 palabra_tabla
	ld (0c36ch),hl		;1da5
	ret			;1da8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1da9..0x1db9  (16 bytes)
DATA_1DA9:
	defb 0feh,080h,0feh,0a0h,0feh,0c0h,0ffh,080h,0ffh,0a0h,0ffh,0c0h,0ffh,0e0h,000h,080h	; 1da9  ................

; ======================================================================
; CODIGO 0x1db9..0x1dd5  (28 bytes)
; ======================================================================


prepara_cambio:		; 0xC13E = 5 y los 10 bytes del cambio (por las marchas, tabla 0x1DD5) a 0xC360
	ld a,005h		;1db9   ; 5...
	ld (0c13eh),a		;1dbb   ; ...a 0xC13E
	ld a,(0c358h)		;1dbe   ; las marchas
	ld c,a			;1dc1   ; guardado
	add a,a			;1dc2   ; x 4...
	add a,a			;1dc3
	add a,c			;1dc4   ; ...+ 1: x 5...
	add a,a			;1dc5   ; ...x 2: x 10
	ld hl,01dd5h		;1dc6   ; la tabla
	call 08074h		;1dc9   ; -> carg1 suma_hl
	ld de,0c360h		;1dcc   ; a 0xC360...
	ld bc,0000ah		;1dcf   ; ...10 bytes
	ldir		;1dd2
	ret			;1dd4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1dd5..0x1df3  (30 bytes)
DATA_1DD5:
	defb 001h,0f8h,001h,0a0h,000h,0c0h,000h,098h,0ffh,0f0h,001h,0e4h,001h,083h,000h,0b1h	; 1dd5  ................
	defb 000h,080h,0ffh,0d9h,001h,0c8h,000h,0f0h,000h,090h,0ffh,0f0h,0ffh,0c0h	; 1de5  ..............

; ======================================================================
; CODIGO 0x1df3..0x1e5f  (108 bytes)
; ======================================================================


L_1DF3:
	call L_2E69		;1df3   ; nada
	call prepara_coche		;1df6   ; lo demas
	ret			;1df9   ; y vuelve
L_1DFA:
	ld hl,(0c116h)		;1dfa   ; el largo de la pista...
	ld de,0ffeeh		;1dfd   ; ...- 18
	add hl,de			;1e00   ; restado
	ld (0c121h),hl		;1e01   ; 0xC121: la entrada de boxes
	ld de,0000fh		;1e04   ; + 15
	add hl,de			;1e07   ; sumado
	ld (0c429h),hl		;1e08   ; 0xC429
	call prepara_paisaje		;1e0b   ; el paisaje
	ld hl,001c0h		;1e0e   ; 0xC427 = 0x1C0
	ld (0c427h),hl		;1e11   ; guardado
	ld a,001h		;1e14   ; 0xC423 = 1
	ld (0c423h),a		;1e16   ; guardado
	ld a,038h		;1e19   ; 0xC425 = 0x38
	ld (0c425h),a		;1e1b   ; guardado
	ld hl,00800h		;1e1e   ; 0xC421 = 0x800
	ld (0c421h),hl		;1e21   ; guardado
	ld hl,00000h		;1e24   ; HL = 0...
	ld d,h			;1e27   ; ...DE = 0
	ld e,l			;1e28
	ld ix,0c4feh		;1e29   ; la tabla de detras a delante
	ld bc,0000ch		;1e2d
	exx			;1e30   ; a los otros
	ld b,050h		;1e31   ; 80 palabras
parrilla_sig:		; una palabra
	exx			;1e33   ; otra vez
	ld a,c			;1e34   ; el paso += 8
	add a,e			;1e35   ; + E
	ld e,a			;1e36   ; E
	ld a,b			;1e37   ; + D
	adc a,d			;1e38   ; con acarreo
	ld d,a			;1e39   ; D
	add hl,de			;1e3a   ; la curva += paso
	ld (ix+000h),l		;1e3b   ; a la tabla
	ld (ix+001h),h		;1e3e   ; la alta
	dec ix		;1e41   ; la palabra de antes
	dec ix		;1e43
	exx			;1e45   ; a los otros
	djnz parrilla_sig		;1e46   ; las 80
	ret			;1e48   ; y vuelve
L_1E49:
	call 081a6h		;1e49   ; -> carg1 espera_vdp
	ld b,005h		;1e4c
	ld hl,01e5fh		;1e4e
L_1E51:
	push bc			;1e51   ; a salvo
	ld c,(hl)			;1e52   ; C = registro
	inc hl			;1e53   ; el siguiente
	ld b,(hl)			;1e54   ; B = valor
	inc hl			;1e55   ; el siguiente
	push hl			;1e56   ; a salvo
	call 08c6bh		;1e57   ; -> carg1 escribe_reg
	pop hl			;1e5a   ; la lista
	pop bc			;1e5b   ; la cuenta
	djnz L_1E51		;1e5c   ; los 5
	ret			;1e5e   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1e5f..0x1e69  (10 bytes)
DATA_1E5F:
	defb 001h,062h,005h,0efh,006h,01fh,00bh,001h,019h,003h	; 1e5f  .b........

; ======================================================================
; CODIGO 0x1e69..0x1ebd  (84 bytes)
; ======================================================================


prepara_coche:		; el coche de salida: 7 bytes de 0x1EBD a 0xC400, el volante en el centro (8), 0xC40C = 0xC411 = 3, el tiempo a 0, las vueltas (tabla 0x1ED4[0xC510]), los neumaticos nuevos (0x1EC4[0xC36F]), 800 revoluciones y la gasolina llena (0xC41B = 0xFF)
	ld hl,01ebdh		;1e69   ; desde 0x1EBD...
	ld de,0c400h		;1e6c   ; ...a 0xC400...
	ld bc,00007h		;1e6f   ; ...7 bytes
	ldir		;1e72
	ld a,008h		;1e74   ; 8: en el centro
	ld (0c40bh),a		;1e76   ; el volante
	ld a,003h		;1e79   ; 3...
	ld (0c40ch),a		;1e7b   ; ...0xC40C...
	ld (0c411h),a		;1e7e   ; ...y 0xC411
	ld hl,00000h		;1e81   ; el tiempo...
	ld (0c180h),hl		;1e84   ; ...a 0
	ld (0c182h),hl		;1e87
	ld (0c184h),hl		;1e8a
	ld de,01ed4h		;1e8d   ; la tabla de vueltas
	ld hl,(0c510h)		;1e90   ; 0xC510...
	ld h,000h		;1e93
	add hl,hl			;1e95   ; ...x 2
	add hl,de			;1e96
	ld a,(hl)			;1e97   ; las vueltas
	ld (0c101h),a		;1e98   ; las vueltas que quedan
	ld a,(0c36fh)		;1e9b   ; el neumatico
	ld hl,01ec4h		;1e9e
	call 0806bh		;1ea1   ; -> carg1 palabra_tabla | su dureza
	ld (0c129h),hl		;1ea4   ; los cuatro...
	ld (0c12bh),hl		;1ea7
	ld (0c12dh),hl		;1eaa
	ld (0c12fh),hl		;1ead   ; ...neumaticos
	ld hl,00320h		;1eb0   ; 800
	ld (0c11ah),hl		;1eb3   ; las revoluciones
	ld a,0ffh		;1eb6   ; 0xFF...
	ld (0c41bh),a		;1eb8   ; ...la gasolina llena
	jr $+41		;1ebb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ebd..0x1ee4  (39 bytes)
DATA_1EBD:
	defb 001h,000h,070h,000h,080h,000h,0ffh,000h,000h,000h,004h,000h,008h,000h,00ch,000h	; 1ebd  ..p.............
	defb 010h,000h,014h,000h,018h,000h,01ch,007h,006h,006h,006h,007h,007h,007h,007h,007h	; 1ecd  ................
	defb 007h,007h,007h,007h,007h,007h,007h	; 1edd

; ======================================================================
; CODIGO 0x1ee4..0x1ef6  (18 bytes)
; ======================================================================


nombre_demo:		; el nombre de la demo (7 bytes de 0x1EF6) a 0xC170 y 0xC36A = 0xF009
	ld hl,01ef6h		;1ee4   ; desde 0x1EF6...
	ld de,0c170h		;1ee7   ; ...al nombre...
	ld bc,00007h		;1eea   ; ...7 bytes
	ldir		;1eed
	ld hl,0f009h		;1eef
	ld (0c36ah),hl		;1ef2   ; 0xC36A = 0xF009
	ret			;1ef5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ef6..0x1efd  (7 bytes)
DATA_1EF6:
	defb 04bh,04fh,04eh,041h,04dh,049h,0ffh	; 1ef6

; ======================================================================
; CODIGO 0x1efd..0x1f67  (106 bytes)
; ======================================================================


prepara_pantalla:		; pantalla negra, los dibujos de la cabina, el paisaje, la carretera, los rellenos y lo demas de la pantalla de la carrera; lee_demo y pantalla
	call 0811fh		;1efd   ; -> carg1 apaga_pantalla | pantalla negra
	call L_1F55		;1f00
	call L_1841		;1f03
	call L_1DFA		;1f06
	call L_2104		;1f09
	call L_292F		;1f0c
	call L_2147		;1f0f
	call pinta_c19f		;1f12
	call L_13F7		;1f15
	call bloques_marcador		;1f18   ; los bloques del marcador
	call 089f7h		;1f1b   ; -> carg1 lee_demo | lee_demo
	call L_2146		;1f1e
	call 08112h		;1f21   ; -> carg1 enciende_pantalla | pantalla
	ret			;1f24
repinta:		; lo de 0x1F55, 0x2104, 0x292F y pinta_c19f
	call L_1F55		;1f25
	call L_2104		;1f28
	call L_292F		;1f2b
	jp pinta_c19f		;1f2e
bloques_marcador:		; lee 16 sectores desde el 976 a 0x4000: 192 bloques de 8 x 8 a VRAM 0x6800 y 64 a la 0
	ld de,003d0h		;1f31   ; desde el 976...
	ld hl,01000h		;1f34   ; ...16 sectores...
	call 08913h		;1f37   ; -> carg1 lee_4000 | ...a 0x4000
	xor a			;1f3a   ; 0xFAF6 = 0
	ld (0faf6h),a		;1f3b
	ld hl,04000h		;1f3e   ; desde 0x4000
	ld de,06800h		;1f41   ; a 0x6800...
	ld b,0c0h		;1f44   ; ...192 bloques
	call 08456h		;1f46   ; -> carg1 copia_bloques
	ld hl,05800h		;1f49   ; desde 0x5800
	ld de,00000h		;1f4c   ; a 0...
	ld b,040h		;1f4f   ; ...64 bloques
	call 08456h		;1f51   ; -> carg1 copia_bloques
	ret			;1f54
L_1F55:
	ld hl,01f67h		;1f55
	call 08198h		;1f58   ; -> carg1 paleta_lista
	ld a,(0c039h)		;1f5b   ; el circuito
	ld hl,01f83h		;1f5e
	call 0806bh		;1f61   ; -> carg1 palabra_tabla
	jp 08198h		;1f64   ; -> carg1 paleta_lista

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1f67..0x20c5  (350 bytes)
DATA_1F67:
	defb 000h,000h,000h,003h,000h,004h,005h,007h,000h,007h,060h,000h,00ah,070h,003h,00bh	; 1f67  ..........`..p..
	defb 077h,007h,00dh,070h,006h,00eh,025h,003h,00fh,000h,000h,0ffh,0a3h,01fh,0bah,01fh	; 1f77  w..p..%.........
	defb 0d0h,01fh,0e6h,01fh,0f9h,01fh,006h,020h,013h,020h,020h,020h,02dh,020h,040h,020h	; 1f87  ....... .   - @
	defb 053h,020h,066h,020h,079h,020h,08ch,020h,09fh,020h,0b2h,020h,001h,070h,000h,002h	; 1f97  S f y . . . .p..
	defb 077h,007h,004h,007h,004h,006h,056h,005h,008h,000h,003h,009h,077h,007h,00ch,000h	; 1fa7  w.....V.....w...
	defb 002h,0ffh,0ffh,001h,070h,000h,002h,077h,007h,004h,007h,004h,006h,056h,005h,008h	; 1fb7  ....p..w.....V..
	defb 000h,003h,009h,000h,006h,00ch,000h,002h,0ffh,001h,007h,000h,002h,077h,007h,004h	; 1fc7  .............w..
	defb 007h,004h,006h,056h,005h,008h,000h,003h,009h,077h,007h,00ch,062h,004h,0ffh,001h	; 1fd7  ...V.....w..b...
	defb 070h,000h,002h,077h,007h,004h,007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h	; 1fe7  p..w.....V......
	defb 002h,0ffh,004h,007h,003h,006h,045h,004h,008h,023h,002h,00ch,000h,003h,0ffh,004h	; 1ff7  ......E..#......
	defb 007h,003h,006h,045h,004h,008h,023h,002h,00ch,000h,003h,0ffh,004h,007h,004h,006h	; 2007  ...E..#.........
	defb 045h,004h,008h,030h,002h,00ch,010h,002h,0ffh,004h,007h,004h,006h,045h,004h,008h	; 2017  E..0.........E..
	defb 000h,003h,00ch,000h,002h,0ffh,001h,070h,000h,002h,077h,007h,004h,007h,004h,006h	; 2027  .......p..w.....
	defb 056h,005h,008h,000h,003h,00ch,000h,002h,0ffh,001h,070h,000h,002h,077h,007h,004h	; 2037  V.........p..w..
	defb 007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h,002h,0ffh,001h,070h,000h,002h	; 2047  ...V.........p..
	defb 077h,007h,004h,007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h,002h,0ffh,001h	; 2057  w.....V.........
	defb 070h,000h,002h,077h,007h,004h,007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h	; 2067  p..w.....V......
	defb 002h,0ffh,001h,070h,000h,002h,077h,007h,004h,007h,004h,006h,056h,005h,008h,000h	; 2077  ...p..w.....V...
	defb 003h,00ch,000h,002h,0ffh,001h,070h,000h,002h,077h,007h,004h,007h,004h,006h,056h	; 2087  ......p..w.....V
	defb 005h,008h,000h,003h,00ch,000h,002h,0ffh,001h,070h,000h,002h,077h,007h,004h,007h	; 2097  .........p..w...
	defb 004h,006h,056h,005h,008h,000h,003h,00ch,000h,002h,0ffh,001h,070h,000h,002h,077h	; 20a7  ..V.........p..w
	defb 007h,004h,007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h,002h,0ffh	; 20b7  .....V........

; ======================================================================
; CODIGO 0x20c5..0x2190  (203 bytes)
; ======================================================================


pinta_c19f:		; dos copias de 128 x 32 segun 0xC19F y 0xC1A0 a (0, 0x10) y (0x80, 0x10)
	ld hl,0c19fh		;20c5   ; 0xC19F
	ld c,000h		;20c8   ; C = 0
	ld de,00010h		;20ca   ; a (0, 0x10)
	call L_20D9		;20cd   ; la primera
	ld c,000h		;20d0   ; C = 0
	ld de,08010h		;20d2   ; a (0x80, 0x10)
	call L_20D9		;20d5   ; la segunda
	ret			;20d8   ; y vuelve
L_20D9:
	ld a,(hl)			;20d9   ; el valor
	push hl			;20da   ; a salvo
	ld h,000h		;20db   ; x 0
	bit 0,a		;20dd   ; bit 0: x = 128
	jr z,L_20E3		;20df   ; no: 0
	ld h,080h		;20e1   ; x 128
L_20E3:
	and 006h		;20e3   ; bits 1-2...
	add a,a			;20e5   ; x 16
	add a,a			;20e6
	add a,a			;20e7
	add a,a			;20e8
	ld l,a			;20e9   ; ...la y
	ld a,c			;20ea   ; de la pagina 3
	or 003h		;20eb   ; + 3
	ld bc,08020h		;20ed   ; 128 x 32
	call 082ceh		;20f0   ; -> carg1 copia
	pop hl			;20f3   ; HL otra vez
	inc hl			;20f4   ; el siguiente
	ret			;20f5   ; y vuelve
prepara_pista:		; lee la pista (0xCC00) y su largo (la primera palabra) en 0xC116
	call L_15CE		;20f6   ; lee_pista
	ld hl,0cc00h		;20f9   ; el largo
	ld c,(hl)			;20fc   ; la baja
	inc hl			;20fd   ; el siguiente
	ld b,(hl)			;20fe   ; la alta
	ld (0c116h),bc		;20ff   ; a 0xC116
	ret			;2103   ; y vuelve
L_2104:
	ld hl,00000h		;2104   ; desde (0, 0)...
	ld bc,00030h		;2107   ; ...48 lineas...
	ld a,044h		;210a   ; ...color 0x44...
	ld d,000h		;210c   ; ...pagina 0
	call 08292h		;210e   ; -> carg1 rellena
	ld hl,000d4h		;2111   ; desde (0, 0xD4), 44 lineas
	ld bc,0002ch		;2114   ; 256 x 44
	ld a,044h		;2117   ; color 0x44
	ld d,000h		;2119   ; pagina 0
	call 08292h		;211b   ; -> carg1 rellena
	ld hl,00030h		;211e   ; desde (0, 0x30), 80 lineas, color 0x88
	ld bc,00050h		;2121   ; 256 x 80
	ld a,088h		;2124   ; color 0x88
	ld d,000h		;2126   ; pagina 0
	call 08292h		;2128   ; -> carg1 rellena
	ld hl,00000h		;212b   ; pagina 1, 128 lineas
	ld bc,00080h		;212e   ; 256 x 128
	ld a,088h		;2131   ; color 0x88
	ld d,001h		;2133   ; pagina 1
	call 08292h		;2135   ; -> carg1 rellena
	ld hl,000a0h		;2138   ; pagina 1, desde 0xA0, 64 lineas
	ld bc,00040h		;213b   ; 256 x 64
	ld a,088h		;213e   ; color 0x88
	ld d,001h		;2140   ; pagina 1
	call 08292h		;2142   ; -> carg1 rellena
	ret			;2145
L_2146:
	ret			;2146   ; y vuelve
L_2147:
	ld a,003h		;2147
	ld (0faf6h),a		;2149
	ld a,(0c039h)		;214c   ; el circuito
	ld hl,02190h		;214f
	call 0806bh		;2152   ; -> carg1 palabra_tabla
	ex de,hl			;2155
	call 08a1eh		;2156   ; -> carg1 lee_32
	ld b,010h		;2159
	ld hl,04000h		;215b
paisaje_pieza:		; una: en la VRAM 0x18000 + (n / 4) x 0x1000 + (n mod 4) x 0x20, es decir x = (n mod 4) x 64, y = (n / 4) x 32 de la pagina 3
	ld a,010h		;215e   ; n
	sub b			;2160   ; - las que faltan
	and 003h		;2161   ; la columna (n mod 4)...
	rrca			;2163   ; ...x 0x20
	rrca			;2164
	rrca			;2165
	ld e,a			;2166   ; E
	ld a,010h		;2167   ; la fila
	sub b			;2169   ; - las que faltan
	and 0fch		;216a   ; la fila (n / 4)...
	add a,a			;216c   ; ...x 0x10...
	add a,a			;216d
	add a,080h		;216e   ; ...+ 0x80
	ld d,a			;2170   ; D
	ld (0c452h),de		;2171   ; la direccion de VRAM
	push bc			;2175   ; a salvo
	call L_217D		;2176   ; la pieza
	pop bc			;2179   ; la cuenta
	djnz paisaje_pieza		;217a   ; las 16
	ret			;217c   ; y vuelve
L_217D:
	ld b,020h		;217d   ; 32 filas
L_217F:
	push bc			;217f   ; a salvo
	ld bc,00020h		;2180   ; 32 bytes
	call 08bdeh		;2183   ; -> carg1 ldirvm
	ex de,hl			;2186   ; en HL
	ld bc,00080h		;2187   ; la fila siguiente de la VRAM
	add hl,bc			;218a   ; sumada
	ex de,hl			;218b   ; en DE
	pop bc			;218c   ; la cuenta
	djnz L_217F		;218d   ; las demas
	ret			;218f   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2190..0x21b0  (32 bytes)
DATA_2190:
	defb 070h,004h,090h,004h,0b0h,004h,0c3h,001h,0e3h,001h,070h,004h,090h,004h,0b0h,004h	; 2190  p.........p.....
	defb 0b0h,004h,083h,002h,0a3h,002h,0c3h,002h,0e3h,002h,003h,003h,023h,003h,043h,003h	; 21a0  ............#.C.

; ======================================================================
; CODIGO 0x21b0..0x2210  (96 bytes)
; ======================================================================


L_21B0:
	ld hl,0c180h		;21b0
	call cronometro		;21b3
	ld hl,0c183h		;21b6
cronometro:		; el primer byte + 6 en BCD; al pasar de 99, el segundo + 1 (de 0 a 59); al pasar de 59, el tercero + 1 (sin pasar de 99)
	ld a,006h		;21b9   ; + 6...
	add a,(hl)			;21bb   ; + el byte
	daa			;21bc   ; ...en BCD
	ld (hl),a			;21bd   ; guardado
	ret nc			;21be   ; sin pasar de 99: ya esta
	inc l			;21bf   ; el segundo + 1
	ld a,(hl)			;21c0   ; el segundo...
	add a,001h		;21c1   ; ...+ 1...
	daa			;21c3   ; ...en BCD
	ld (hl),a			;21c4   ; guardado
	cp 060h		;21c5   ; 60?
	ret c			;21c7   ; no: ya esta
	ld (hl),000h		;21c8   ; a 0...
	inc l			;21ca   ; ...y el tercero + 1
	ld a,(hl)			;21cb   ; el tercero...
	add a,001h		;21cc   ; ...+ 1...
	daa			;21ce   ; ...en BCD
	ret c			;21cf   ; 99: se queda
	ld (hl),a			;21d0   ; guardado
	ret			;21d1   ; y vuelve
L_21D2:
	call L_232A		;21d2
	ld a,(0c420h)		;21d5   ; la carrera acabada?
	and a			;21d8
	ret nz			;21d9
	call L_21EA		;21da
	call carretera_pista		;21dd
	call L_2AFD		;21e0
	call L_2231		;21e3
	call L_2577		;21e6
	ret			;21e9
L_21EA:
	ld a,(0c047h)		;21ea   ; BATTLE: no hay boxes
	cp 003h		;21ed   ; 3?
	ret z			;21ef   ; si: nada
	ld hl,(0c112h)		;21f0   ; el tramo del jugador
	ld de,(0c121h)		;21f3   ; el de la entrada
	and a			;21f7   ; sin acarreo
	sbc hl,de		;21f8   ; la diferencia
	ld de,0000eh		;21fa
	call compara		;21fd
	jr nc,L_220F		;2200
	ld hl,0c40fh		;2202   ; ya marcado?
	ld a,(hl)			;2205   ; la marca
	and a			;2206   ; 0?
	ret nz			;2207   ; no: ya
	ld (hl),001h		;2208   ; 0xC40F = 1
	xor a			;220a   ; 0xC123 = 0
	ld (0c123h),a		;220b   ; guardado
	ret			;220e   ; y vuelve
L_220F:
	ret			;220f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2210..0x2231  (33 bytes)
DATA_2210:
	defb 03ah,059h,0c0h,0a7h,0c0h,03ah,00fh,0c4h,0a7h,0c8h,03ah,004h,0c4h,0feh,090h,038h	; 2210  :Y...:....:....8
	defb 00bh,03ah,008h,0c0h,0e6h,008h,0c8h,03eh,001h,032h,020h,0c0h,0afh,032h,00fh,0c4h	; 2220  .:.....>.2 ..2..
	defb 0c9h	; 2230

; ======================================================================
; CODIGO 0x2231..0x2256  (37 bytes)
; ======================================================================


L_2231:
	ld a,(0c039h)		;2231   ; el circuito
	ld hl,02256h		;2234   ; sus listas
	call 0806bh		;2237   ; -> carg1 palabra_tabla
	ld a,(0c111h)		;223a   ; dentro del tramo
	and 07fh		;223d   ; de 0 a 127
	ld de,00014h		;223f   ; la tercera
	cp 02ah		;2242   ; menos de 0x2A?
	jp c,L_2252		;2244   ; si
	ld de,0000ah		;2247   ; la segunda
	cp 054h		;224a   ; menos de 0x54?
	jp c,L_2252		;224c   ; si
	ld de,00000h		;224f   ; la primera
L_2252:
	add hl,de			;2252
	jp 08198h		;2253   ; -> carg1 paleta_lista

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2256..0x232a  (212 bytes)
DATA_2256:
	defb 076h,022h,094h,022h,0b2h,022h,076h,022h,076h,022h,0d0h,022h,0eeh,022h,00ch,023h	; 2256  v"."."v"v".".".#
	defb 076h,022h,076h,022h,076h,022h,076h,022h,076h,022h,076h,022h,076h,022h,076h,022h	; 2266  v"v"v"v"v"v"v"v"
	defb 001h,070h,000h,002h,077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,070h,000h	; 2276  .p..w..w...w..p.
	defb 009h,077h,007h,0ffh,001h,077h,007h,002h,077h,007h,009h,070h,000h,0ffh,001h,070h	; 2286  .w...w..w..p...p
	defb 000h,002h,077h,007h,009h,000h,006h,0ffh,001h,000h,006h,002h,070h,000h,009h,077h	; 2296  ..w.........p..w
	defb 007h,0ffh,001h,077h,007h,002h,000h,006h,009h,070h,000h,0ffh,001h,007h,000h,002h	; 22a6  ...w.....p......
	defb 077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,007h,000h,009h,077h,007h,0ffh	; 22b6  w..w...w.....w..
	defb 001h,077h,007h,002h,077h,007h,009h,007h,000h,0ffh,001h,070h,000h,002h,070h,000h	; 22c6  .w..w......p..p.
	defb 009h,077h,007h,0ffh,001h,077h,007h,002h,070h,000h,009h,070h,000h,0ffh,001h,070h	; 22d6  .w...w..p..p...p
	defb 000h,002h,077h,007h,009h,070h,000h,0ffh,001h,017h,002h,002h,077h,007h,009h,077h	; 22e6  ..w..p......w..w
	defb 007h,0ffh,001h,077h,007h,002h,017h,002h,009h,077h,007h,0ffh,001h,077h,007h,002h	; 22f6  ...w.....w...w..
	defb 077h,007h,009h,017h,002h,0ffh,001h,070h,003h,002h,077h,007h,009h,077h,007h,0ffh	; 2306  w......p..w..w..
	defb 001h,077h,007h,002h,070h,003h,009h,077h,007h,0ffh,001h,070h,003h,002h,077h,007h	; 2316  .w..p..w...p..w.
	defb 009h,077h,007h,0ffh	; 2326

; ======================================================================
; CODIGO 0x232a..0x245a  (304 bytes)
; ======================================================================


L_232A:
	ld de,(0c110h)		;232a
	ld hl,(0c114h)		;232e   ; la velocidad
	add hl,hl			;2331
	add hl,de			;2332
	ld (0c110h),hl		;2333
	ret nc			;2336
	ld hl,(0c112h)		;2337   ; el tramo del jugador
	inc hl			;233a
	ld (0c112h),hl		;233b   ; el tramo del jugador
	ld de,(0c116h)		;233e
	call compara		;2342
	ret c			;2345
	ld hl,0c432h		;2346
	ld a,(hl)			;2349
	and a			;234a
	jr z,L_234F		;234b
	dec (hl)			;234d
	ret			;234e
L_234F:
	ld hl,00000h		;234f
	ld (0c112h),hl		;2352   ; el tramo del jugador
	call tiempo_vuelta		;2355
	ld hl,00000h		;2358
	ld (0c183h),hl		;235b
	ld (0c184h),hl		;235e
	ld hl,0c101h		;2361   ; las vueltas que quedan
	ld a,(hl)			;2364
	sub 001h		;2365
	daa			;2367
	ld (hl),a			;2368
	jp nc,vuelta_pinta		;2369
	ld a,001h		;236c
	ld (0c420h),a		;236e   ; la carrera acabada?
	ld a,060h		;2371
	ld (0c19ch),a		;2373
	ld a,002h		;2376
	ld (0c19ah),a		;2378
	ret			;237b
carretera_pista:		; las curvas de los 15 tramos de delante a 0xD002
	ld a,(0c40fh)		;237c   ; en el carril de boxes?
	and a			;237f   ; 0?
	jp nz,L_24C2		;2380   ; no: la del carril de boxes
	ld hl,(0c112h)		;2383   ; el tramo
	ld de,0cc02h		;2386   ; + la pista
	add hl,de			;2389   ; la direccion
	ld de,0d002h		;238a   ; a 0xD002
	ld bc,0000fh		;238d   ; 15 tramos
	ldir		;2390   ; copiados
	xor a			;2392   ; 0xD040 = 0
	ld (0d040h),a		;2393   ; guardado
	ld ix,0d002h		;2396   ; las curvas
	ld iy,0d89fh		;239a   ; la tabla, desde abajo
	ld a,(0c111h)		;239e   ; el punto dentro del tramo...
	rra			;23a1   ; / 8
	rra			;23a2
	rra			;23a3
	and 01fh		;23a4   ; ...en 32 partes
	ld hl,02462h		;23a6   ; la linea donde empieza el siguiente
	call 08074h		;23a9   ; -> carg1 suma_hl
	ld a,(hl)			;23ac   ; la linea
	ld (ix-002h),a		;23ad   ; a 0xD000
	ld hl,00000h		;23b0   ; a 0
	ld e,l			;23b3   ; E = 0...
	ld d,l			;23b4   ; ...D = 0...
	ld c,l			;23b5   ; ...C = 0...
	ld b,l			;23b6   ; ...B = 0
	ld a,(ix+000h)		;23b7   ; la curva del tramo
	and 03fh		;23ba   ; 6 bits
	ld (ix-001h),a		;23bc   ; a 0xD001
	bit 5,a		;23bf   ; negativa?
	jr z,L_23C6		;23c1   ; no
	or 0c0h		;23c3   ; con signo
	dec b			;23c5   ; B = 0xFF
L_23C6:
	ld c,a			;23c6   ; C = la curva
	exx			;23c7   ; a los otros
	call paso_perspectiva		;23c8   ; el paso de perspectiva
	exx			;23cb   ; otra vez
	ld a,04eh		;23cc   ; 78 lineas
carretera_linea:		; una linea: la pendiente += curva; el desplazamiento += pendiente; a la tabla
	ex af,af'			;23ce   ; la cuenta a salvo
	ld a,c			;23cf   ; pendiente...
	add a,e			;23d0   ; + E
	ld e,a			;23d1   ; E
	ld a,b			;23d2   ; la alta...
	adc a,d			;23d3   ; ...con acarreo
	ld d,a			;23d4   ; D
	add hl,de			;23d5   ; ...desplazamiento
	exx			;23d6   ; a los otros
	ld a,h			;23d7   ; la parte alta de la curva de la parrilla (registros de reserva)
	exx			;23d8   ; a los otros
	add a,l			;23d9   ; + la baja
	ld (iy-001h),a		;23da   ; la parte baja
	exx			;23dd   ; a los otros
	ld a,h			;23de   ; su parte alta
	add hl,bc			;23df   ; la curva de reserva += su paso
	exx			;23e0   ; otra vez
	add a,h			;23e1   ; + la alta
	ld (iy+000h),a		;23e2   ; la alta
	dec iy		;23e5   ; la linea de arriba
	dec iy		;23e7   ; dos bytes por linea
	ex af,af'			;23e9   ; el contador de lineas
	cp (ix-002h)		;23ea   ; empieza otro tramo aqui?
	jr nz,L_2436		;23ed   ; no: la siguiente
	ex af,af'			;23ef   ; se guarda
	push hl			;23f0   ; a salvo
	push de			;23f1   ; a salvo
	ld hl,0d040h		;23f2   ; cuantos tramos
	ld a,(hl)			;23f5   ; cuantos
	cp 005h		;23f6   ; los 5 primeros: de la tabla 0x245A
	jr c,linea_tramo		;23f8   ; si
	cp 00fh		;23fa   ; del 5 al 14: la linea del siguiente
	jr nc,L_2404		;23fc   ; 15 o mas: nada
	ex af,af'			;23fe   ; la linea de este tramo...
	ld e,a			;23ff   ; en E
	ex af,af'			;2400   ; otra vez
	ld a,e			;2401   ; ...= la de ahora
	jr tramo_sig		;2402   ; al siguiente
L_2404:
	ex af,af'			;2404   ; el contador
	jr L_2436		;2405   ; la siguiente
linea_tramo:		; la linea del siguiente cambio: de 0x245A[n] + 0xC111 / 16
	inc (hl)			;2407   ; uno mas
	add a,a			;2408   ; x 2
	ld e,a			;2409   ; en DE
	ld d,000h		;240a
	ld hl,0245ah		;240c   ; la tabla de 0x245A
	add hl,de			;240f   ; sumado
	ld e,(hl)			;2410   ; la tabla de ese tramo
	inc hl			;2411   ; el siguiente
	ld d,(hl)			;2412   ; la alta
	ld a,(0c111h)		;2413   ; el punto dentro del tramo
	rra			;2416   ; / 16
	rra			;2417
	rra			;2418
	rra			;2419
	and 00fh		;241a   ; de 0 a 15
	add a,e			;241c   ; + la tabla
	ld e,a			;241d   ; guardado
	jr nc,L_2421		;241e   ; sin acarreo
	inc d			;2420   ; + 256
L_2421:
	ld a,(de)			;2421   ; la linea
	inc hl			;2422   ; sin uso: HL se recupera
tramo_sig:		; el tramo siguiente; si su curva es otra, se pone
	inc ix		;2423   ; la curva siguiente
	ld (ix-002h),a		;2425   ; la linea donde cambia
	pop de			;2428   ; DE otra vez
	pop hl			;2429   ; HL otra vez
	ld a,(ix+000h)		;242a   ; la curva del tramo
	and 03fh		;242d   ; 6 bits
	cp (ix-001h)		;242f   ; otra?
	call nz,curva_signo		;2432   ; si: la nueva
	ex af,af'			;2435   ; el contador
L_2436:
	dec a			;2436   ; una menos
	jp nz,carretera_linea		;2437   ; las demas
	ret			;243a   ; y vuelve
curva_signo:		; BC = la curva A con signo
	ld c,a			;243b   ; positiva
	ld b,000h		;243c   ; B = 0
	bit 5,a		;243e   ; negativa?
	ret z			;2440   ; no: ya
	dec b			;2441   ; B = 0xFF
	or 0c0h		;2442   ; C con el signo
	ld c,a			;2444   ; C
	ret			;2445   ; y vuelve
paso_perspectiva:		; BC = -0xC118 (lo que la carretera se aparta del coche, que pone la camara), HL = 0xC118 x 64: la carretera se corre linea a linea en perspectiva
	ld bc,(0c118h)		;2446   ; 0xC118
	ld h,b			;244a   ; HL = 0xC118
	ld l,c			;244b
	ld a,b			;244c   ; negativo
	cpl			;244d   ; complemento...
	ld b,a			;244e   ; B
	ld a,c			;244f
	cpl			;2450   ; ...de las dos partes
	ld c,a			;2451   ; C
	inc bc			;2452   ; BC = -0xC118
	add hl,hl			;2453   ; x 64
	add hl,hl			;2454
	add hl,hl			;2455
	add hl,hl			;2456
	add hl,hl			;2457
	add hl,hl			;2458
	ret			;2459   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x245a..0x24c2  (104 bytes)
DATA_245A:
	defb 082h,024h,092h,024h,0a2h,024h,0b2h,024h,032h,032h,033h,033h,034h,034h,035h,035h	; 245a  .$.$.$.$22334455
	defb 036h,036h,037h,037h,038h,039h,039h,039h,03ah,03ah,03bh,03bh,03ch,03dh,03eh,03fh	; 246a  66778999::..<=>?
	defb 040h,041h,042h,043h,044h,045h,046h,047h,027h,027h,028h,028h,029h,029h,02ah,02ah	; 247a  @ABCDEFG''(())**
	defb 02bh,02bh,02ch,02dh,02eh,02fh,030h,031h,021h,021h,021h,022h,022h,022h,023h,023h	; 248a  ++,-./01!!!"""##
	defb 024h,024h,025h,025h,026h,026h,027h,027h,01dh,01dh,01dh,01dh,01dh,01dh,01eh,01eh	; 249a  $$%%&&''........
	defb 01eh,01eh,01eh,01fh,01fh,01fh,020h,020h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; 24aa  ......  ........
	defb 01bh,01bh,01bh,01bh,01bh,01ch,01ch,01ch	; 24ba  ........

; ======================================================================
; CODIGO 0x24c2..0x2537  (117 bytes)
; ======================================================================


L_24C2:
	call paso_perspectiva		;24c2   ; el paso
	ld de,0d89fh		;24c5   ; la tabla
	ld a,04eh		;24c8   ; 78 lineas
L_24CA:
	ex de,hl			;24ca   ; a la tabla...
	ld (hl),d			;24cb   ; ...la parte alta
	dec l			;24cc   ; el byte de antes
	ld (hl),e			;24cd   ; ...la baja
	dec l			;24ce   ; la palabra de antes
	ex de,hl			;24cf   ; HL otra vez
	add hl,bc			;24d0   ; + el paso
	dec a			;24d1   ; las 78
	jr nz,L_24CA		;24d2   ; las demas
	ld a,(0c121h)		;24d4   ; el tramo de la entrada
	ld d,a			;24d7   ; en D...
	ld e,000h		;24d8   ; ...x 256
	ld hl,(0c111h)		;24da   ; lo que se ha avanzado desde ella...
	and a			;24dd   ; sin acarreo
	sbc hl,de		;24de   ; la diferencia
	add hl,hl			;24e0   ; ...x 16
	add hl,hl			;24e1
	add hl,hl			;24e2
	add hl,hl			;24e3
	ld c,h			;24e4   ; C = la linea a la que se ha llegado
	ld hl,0c123h		;24e5   ; la linea de 0xC123
	ld a,(hl)			;24e8   ; la linea
	ld de,02537h		;24e9   ; la tabla de lineas
	call 08079h		;24ec   ; -> carg1 suma_de
boxes_linea:		; sube 0xC123 mientras la tabla lo pida (hasta 0x50)
	ld a,(hl)			;24ef   ; la linea de 0xC123
	cp 050h		;24f0   ; al final: se acabo el carril
	jr nc,L_24FC		;24f2   ; si
	ld a,(de)			;24f4   ; la de la tabla
	cp c			;24f5   ; aun por debajo?
	jr nc,boxes_tabla		;24f6   ; no: a la segunda tabla
	inc (hl)			;24f8   ; una mas
	inc de			;24f9   ; la siguiente de la tabla
	jr boxes_linea		;24fa   ; otra vez
L_24FC:
	xor a			;24fc   ; 0...
	ld (0c40fh),a		;24fd   ; ...fuera del carril
	ret			;2500   ; y vuelve
boxes_tabla:		; la segunda tabla: copia de la primera y, desde la linea 0xC123, + la curva de 0xC4FE
	ld a,(hl)			;2501   ; la linea a la que se llega
	ld hl,0d89fh		;2502   ; la primera tabla
	ld de,0c69fh		;2505   ; la segunda tabla
	sub 050h		;2508   ; desde la linea 0x50...
	jr z,boxes_suma		;250a   ; 0x50: nada que copiar
	neg		;250c   ; ...hacia atras: las que se copian
	add a,a			;250e   ; x 2 bytes
	ld c,a			;250f   ; en BC
	ld b,000h		;2510
	lddr		;2512   ; copia
boxes_suma:		; 0xC123 lineas con la curva sumada
	ld a,(0c123h)		;2514   ; lineas con la curva sumada
	and a			;2517   ; 0?
	ret z			;2518   ; ninguna
	ld bc,0c4feh		;2519   ; la curva
	dec e			;251c   ; la palabra de arriba
	dec l			;251d   ; la de la primera tabla
	exx			;251e   ; a los otros
	ld b,a			;251f   ; B = las lineas
boxes_suma1:		; una linea (16 bits)
	exx			;2520   ; BC = 0xC4FE, HL = la primera tabla, DE = la segunda
	ld a,(bc)			;2521   ; la curva de 0xC4FE...
	add a,(hl)			;2522   ; ...+ la de la carretera...
	ld (de),a			;2523   ; ...a la segunda tabla
	inc c			;2524   ; el byte alto
	inc l			;2525   ; el siguiente
	inc e			;2526   ; el siguiente
	ld a,(bc)			;2527   ; la parte alta
	adc a,(hl)			;2528   ; con acarreo
	ld (de),a			;2529   ; a la segunda tabla
	dec c			;252a   ; la palabra de antes
	dec c			;252b
	dec c			;252c
	dec l			;252d   ; la de antes
	dec l			;252e
	dec l			;252f
	dec e			;2530   ; la de antes
	dec e			;2531
	dec e			;2532
	exx			;2533   ; a los otros
	djnz boxes_suma1		;2534   ; las lineas
	ret			;2536   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2537..0x2577  (64 bytes)
DATA_2537:
	defb 000h,010h,020h,030h,040h,050h,060h,068h,070h,078h,080h,088h,090h,096h,09ch,09eh	; 2537  .. 0@P`hpx......
	defb 0a0h,0a5h,0aah,0ach,0b0h,0b2h,0b4h,0b6h,0b8h,0bah,0bch,0beh,0c0h,0c2h,0c4h,0c6h	; 2547  ................
	defb 0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 2557  ................
	defb 0d8h,0d8h,0d9h,0d9h,0dah,0dah,0dbh,0dbh,0dch,0dch,0deh,0deh,0dfh,0dfh,0dfh,0e0h	; 2567  ................

; ======================================================================
; CODIGO 0x2577..0x27a7  (560 bytes)
; ======================================================================


L_2577:
	ld hl,(0c022h)		;2577   ; el de antes
	ld (0d001h),hl		;257a   ; se guarda
	call L_271A		;257d   ; se mueve
	ld hl,(0c022h)		;2580   ; el de ahora
	ld de,(0d001h)		;2583   ; el de antes
	and a			;2587   ; sin acarreo
	sbc hl,de		;2588   ; - el de antes
	ld (0c436h),hl		;258a   ; 0xC436
	ld a,(0c023h)		;258d   ; la columna de antes...
	ld c,a			;2590   ; en C
	ld a,(0d002h)		;2591   ; ...y la de ahora
	xor c			;2594   ; hacia el otro lado?
	jp m,L_25B4		;2595   ; si
	call piezas_cuantas		;2598   ; cuantas columnas
	ld a,b			;259b   ; cuantas
	dec a			;259c   ; una sola columna: nada
	ret z			;259d   ; si
	call L_261B		;259e   ; la pieza del borde
	call pieza_y		;25a1   ; su fila
	call pieza_x		;25a4   ; la x de origen
	call pieza_dx		;25a7   ; la de destino
	ld e,010h		;25aa   ; a la fila 0x10, 32 de alto...
	ld c,020h		;25ac
	ld a,003h		;25ae   ; ...de la pagina 3 a la 0
	call 082ceh		;25b0   ; -> carg1 copia
	ret			;25b3   ; y vuelve
L_25B4:
	call piezas_borde		;25b4   ; cuanto falta
	ld a,b			;25b7   ; cuantas
	dec a			;25b8   ; una sola?
	jr z,L_25D0		;25b9   ; si: la segunda
	call L_261B		;25bb   ; la pieza del borde
	call pieza_y		;25be   ; su fila
	call pieza_x3		;25c1   ; la x de origen
	call pieza_dx3		;25c4   ; la de destino
	ld e,010h		;25c7   ; a la fila 16, 32 de alto
	ld c,020h		;25c9
	ld a,003h		;25cb   ; de la pagina 3 a la 0
	call 082ceh		;25cd   ; -> carg1 copia
L_25D0:
	call L_2699		;25d0   ; la pieza nueva
	call borde3		;25d3   ; cuanto
	call L_261B		;25d6   ; la del borde
	call pieza_y		;25d9   ; su fila
	call pieza_x4		;25dc   ; la x de origen
	call pieza_dx4		;25df   ; la de destino
	ld e,010h		;25e2   ; a la fila 16, 32 de alto
	ld c,020h		;25e4
	ld a,003h		;25e6   ; de la pagina 3 a la 0
	call 082ceh		;25e8   ; -> carg1 copia
	ret			;25eb
prepara_paisaje:		; la pieza siguiente 2 (0xC19E), el giro 0 (0xC19D) y las tres piezas de salida (0xC19F-) de la lista del circuito (0x27E7)
	ld a,002h		;25ec   ; 2...
	ld (0c19eh),a		;25ee   ; ...la pieza siguiente
	xor a			;25f1
	ld (0c19dh),a		;25f2   ; el giro 0
	ld a,(0c039h)		;25f5   ; el circuito
	ld hl,027e7h		;25f8   ; las listas
	call 0806bh		;25fb   ; -> carg1 palabra_tabla | la del circuito
	ld de,0c19fh		;25fe   ; a 0xC19F...
	ld bc,00003h		;2601   ; ...tres
	ldir		;2604
	ret			;2606
piezas_cuantas:		; B = las columnas que se ha movido el paisaje + 1 (+ 1 mas hacia la derecha)
	ld a,(0c023h)		;2607   ; la columna de ahora
	ld hl,0d002h		;260a   ; menos la de antes
	sub (hl)			;260d   ; la diferencia
	jr nc,L_2612		;260e   ; positiva?
	neg		;2610   ; sin signo
L_2612:
	inc a			;2612   ; + 1
	ld b,a			;2613   ; en B
	ld a,(0d000h)		;2614   ; hacia que lado (0xD000)
	and a			;2617   ; 0?
	ret z			;2618   ; si: tal cual
	inc b			;2619   ; + 1
	ret			;261a   ; y vuelve
L_261B:
	ld a,(0d000h)		;261b   ; el lado
	and a			;261e   ; 0?
	ld a,(0c19dh)		;261f   ; el giro
	jr nz,L_2626		;2622   ; no: este borde
	add a,002h		;2624   ; el otro borde
L_2626:
	and 003h		;2626   ; de 0 a 3
	ld hl,0c19fh		;2628   ; las piezas
	call 08074h		;262b   ; -> carg1 suma_hl
	ld c,(hl)			;262e   ; la pieza
	ret			;262f   ; y vuelve
pieza_y:		; L = (bits 1-2 de la pieza) x 32: la fila en la pagina 3
	ld a,c			;2630   ; la pieza
	and 006h		;2631   ; bits 1-2
	add a,a			;2633   ; x 32
	add a,a			;2634
	add a,a			;2635
	add a,a			;2636
	ld l,a			;2637   ; L
	ret			;2638   ; y vuelve
pieza_x:		; H = la x de origen: la columna (de antes o de ahora, segun el lado) + 128 si la pieza tiene el bit 0
	ld a,c			;2639   ; bit 0 de la pieza: 128
	and 001h		;263a   ; el bit 0
	rrca			;263c   ; x 128
	ld e,a			;263d   ; en E
	ld a,(0d000h)		;263e   ; el lado
	and a			;2641   ; 0?
	jr nz,pieza_x2		;2642   ; no: la de ahora
	ld a,(0d002h)		;2644   ; la columna de antes
	and 07fh		;2647   ; de 0 a 127
	add a,e			;2649   ; + el bit
	ld h,a			;264a   ; H
	ret			;264b   ; y vuelve
pieza_x2:		; la de ahora
	ld a,(0c023h)		;264c   ; la columna de ahora
	and 07fh		;264f   ; de 0 a 127
	add a,e			;2651   ; + el bit
	ld h,a			;2652   ; H
	ret			;2653   ; y vuelve
pieza_dx:		; D = la x de destino: la columna de antes (o la de ahora)
	ld a,(0d000h)		;2654   ; el lado
	and a			;2657   ; 0?
	jr nz,L_265F		;2658   ; no: la de ahora
	ld a,(0d002h)		;265a   ; la de antes
	ld d,a			;265d   ; D
	ret			;265e   ; y vuelve
L_265F:
	ld a,(0c023h)		;265f   ; la columna de ahora
	ld d,a			;2662   ; D
	ret			;2663   ; y vuelve
piezas_borde:		; B = lo que falta hasta el borde de la pieza (hacia un lado u otro)
	ld a,(0d002h)		;2664   ; la columna de antes
	and 07fh		;2667   ; de 0 a 127
	ld b,a			;2669   ; en B
	ld a,(0d000h)		;266a   ; el lado
	and a			;266d   ; 0?
	jr nz,L_2676		;266e   ; no: al otro lado
	ld a,080h		;2670   ; hasta 128
	sub b			;2672   ; - la columna
	inc a			;2673   ; + 1
	ld b,a			;2674   ; B
	ret			;2675   ; y vuelve
L_2676:
	inc b			;2676
	inc b			;2677
	ret			;2678   ; y vuelve
pieza_x3:		; la x de origen para la segunda copia
	ld a,c			;2679   ; bit 0 de la pieza: 128
	and 001h		;267a   ; el bit 0
	rrca			;267c   ; x 128
	ld h,a			;267d   ; H
	ld a,(0d000h)		;267e   ; el lado
	and a			;2681   ; 0?
	ret nz			;2682   ; no: tal cual
	ld a,(0d002h)		;2683   ; la columna de antes
	and 07fh		;2686   ; de 0 a 127
	add a,h			;2688   ; + H
	ld h,a			;2689   ; H
	ret			;268a   ; y vuelve
pieza_dx3:		; la x de destino para la segunda copia
	ld a,(0d002h)		;268b   ; la de antes
	ld d,a			;268e   ; D
	ld a,(0d000h)		;268f   ; el lado
	and a			;2692   ; 0?
	ret z			;2693   ; si: tal cual
	ld a,d			;2694   ; solo el bit 7
	and 080h		;2695   ; el bit 7
	ld d,a			;2697   ; D
	ret			;2698   ; y vuelve
L_2699:
	ld a,(0d000h)		;2699
	ld c,001h		;269c
	and a			;269e
	jr z,pieza_nueva		;269f
	ld c,0ffh		;26a1
pieza_nueva:		; el giro (0xC19D) + C y la pieza siguiente (0xC19E) de la lista del circuito (0x27E7); con 0xFF, vuelta a la primera (0xC435 = 1)
	ld hl,0c19dh		;26a3   ; el giro...
	ld a,(hl)			;26a6
	add a,c			;26a7   ; ...+ C...
	and 003h		;26a8   ; ...de 0 a 3
	ld (hl),a			;26aa
	ld c,a			;26ab
	ld hl,0c19eh		;26ac   ; la pieza...
	inc (hl)			;26af   ; ...siguiente
	ld e,(hl)			;26b0
	ld d,000h		;26b1
	ld hl,027e7h		;26b3   ; las listas
	ld a,(0c039h)		;26b6   ; el circuito
	push de			;26b9
	call 0806bh		;26ba   ; -> carg1 palabra_tabla | la del circuito
	pop de			;26bd
	add hl,de			;26be   ; + la pieza
	ld a,(hl)			;26bf
	cp 0ffh		;26c0   ; 0xFF: fin
	jr nz,pieza_pon		;26c2
	ld a,001h		;26c4   ; vuelta...
	ld (0c435h),a		;26c6
	ld (0c19eh),a		;26c9   ; ...a la primera
	and a			;26cc
	sbc hl,de		;26cd   ; el principio de la lista
	inc hl			;26cf
	ld a,(hl)			;26d0
pieza_pon:		; en el hueco del borde
	ld b,a			;26d1   ; B = la pieza
	ld a,(0d000h)		;26d2   ; el lado
	and a			;26d5   ; 0?
	ld a,c			;26d6   ; el giro
	jr nz,L_26DB		;26d7   ; no: este borde
	add a,002h		;26d9   ; el otro borde
L_26DB:
	and 003h		;26db   ; de 0 a 3
	ld hl,0c19fh		;26dd   ; las piezas
	call 08074h		;26e0   ; -> carg1 suma_hl
	ld (hl),b			;26e3   ; la pieza nueva
	ret			;26e4   ; y vuelve
borde3:		; B = lo que falta hasta el borde (la columna de ahora)
	ld a,(0c023h)		;26e5   ; la columna de ahora
	and 07fh		;26e8   ; de 0 a 127
	ld b,a			;26ea   ; en B
	ld a,(0d000h)		;26eb   ; el lado
	and a			;26ee   ; 0?
	jr nz,borde4		;26ef   ; no: al otro lado
	inc b			;26f1   ; + 2
	inc b			;26f2
	ret			;26f3   ; y vuelve
borde4:		; hacia el otro lado
	ld a,080h		;26f4   ; hasta 128
	sub b			;26f6   ; - la columna
	ld b,a			;26f7   ; B
	inc b			;26f8   ; + 1
	ret			;26f9   ; y vuelve
pieza_x4:		; la x de origen de la pieza nueva
	ld a,c			;26fa   ; bit 0 de la pieza: 128
	and 001h		;26fb   ; el bit 0
	rrca			;26fd   ; x 128
	ld h,a			;26fe   ; H
	ld a,(0d000h)		;26ff   ; el lado
	and a			;2702   ; 0?
	ret z			;2703   ; si: tal cual
	ld a,(0c023h)		;2704   ; la columna de ahora
	and 07fh		;2707   ; de 0 a 127
	add a,h			;2709   ; + H
	ld h,a			;270a   ; H
	ret			;270b   ; y vuelve
pieza_dx4:		; la x de destino de la pieza nueva
	ld a,(0c023h)		;270c   ; la de ahora
	ld d,a			;270f   ; D
	ld a,(0d000h)		;2710   ; el lado
	and a			;2713   ; 0?
	ret nz			;2714   ; no: tal cual
	ld a,d			;2715   ; solo el bit 7
	and 080h		;2716   ; el bit 7
	ld d,a			;2718   ; D
	ret			;2719   ; y vuelve
L_271A:
	ld hl,(0c112h)		;271a   ; el tramo del jugador
	ld de,0cc02h		;271d
	add hl,de			;2720
	ld a,(hl)			;2721
	and 03fh		;2722
	jr nz,desplaza_neg		;2724
	ld a,(0c435h)		;2726
	and a			;2729
	jr nz,L_276E		;272a
	ret			;272c
desplaza_neg:		; con curva negativa (bit 5): 0xD000 = 1 y el desplazamiento horizontal = guardado - ...
	bit 5,a		;272d   ; negativa?
	jr z,L_2745		;272f
	or 0c0h		;2731   ; con signo...
	neg		;2733   ; ...sin signo
	call L_2752		;2735
	ld a,001h		;2738
	ld (0d000h),a		;273a   ; 0xD000 = 1
	and a			;273d
	ld a,h			;273e
	sbc hl,de		;273f   ; la diferencia
	ld (0c022h),hl		;2741   ; el desplazamiento horizontal
	ret			;2744
L_2745:
	call L_2752		;2745
	xor a			;2748
	ld (0d000h),a		;2749
	ld a,h			;274c
	add hl,de			;274d
	ld (0c022h),hl		;274e   ; el desplazamiento horizontal
	ret			;2751
L_2752:
	dec a			;2752
	ld hl,027a7h		;2753
	call 0806bh		;2756   ; -> carg1 palabra_tabla
	push hl			;2759
	ld hl,(0c114h)		;275a   ; la velocidad
	call 05a18h		;275d   ; -> demo1b L_5A18
	pop de			;2760
	ld b,e			;2761
	call 05a27h		;2762   ; -> demo1b multiplica_f
	call 059efh		;2765   ; -> demo1b a_entero
	ld de,(0c022h)		;2768   ; el desplazamiento horizontal
	ex de,hl			;276c
	ret			;276d
L_276E:
	ld de,(0c022h)		;276e   ; el desplazamiento horizontal
	ld hl,(0c436h)		;2772
	xor a			;2775
	bit 7,h		;2776
	jr z,L_277B		;2778
	inc a			;277a
L_277B:
	ld (0d000h),a		;277b
	ld c,h			;277e
	add hl,de			;277f
	ld a,h			;2780
	xor d			;2781
	and 080h		;2782
	jr nz,desplaza_lado		;2784
	ld (0c022h),hl		;2786   ; el desplazamiento horizontal
	ret			;2789
desplaza_lado:		; 0xC435 = 0; con el bit 7 de C, 0xC022 = H con el bit 7 cambiado
	xor a			;278a
	ld (0c435h),a		;278b   ; 0xC435 = 0
	bit 7,c		;278e   ; el bit 7?
	jr z,L_279E		;2790
	ld l,000h		;2792   ; L = 0
	ld a,h			;2794
	xor 080h		;2795   ; el bit 7 cambiado
	and 080h		;2797
	ld h,a			;2799
	ld (0c022h),hl		;279a   ; el desplazamiento horizontal
	ret			;279d
L_279E:
	ld l,000h		;279e
	ld a,h			;27a0
	and 080h		;27a1
	ld (0c022h),hl		;27a3   ; el desplazamiento horizontal
	ret			;27a6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x27a7..0x292f  (392 bytes)
DATA_27A7:
	defb 004h,080h,004h,0a0h,004h,0c0h,004h,0e0h,005h,080h,005h,0a0h,005h,0c0h,005h,0e0h	; 27a7  ................
	defb 006h,080h,006h,0a0h,006h,0c0h,006h,0e0h,007h,080h,007h,0a0h,007h,0c0h,007h,0e0h	; 27b7  ................
	defb 008h,080h,008h,0a0h,008h,0c0h,008h,0e0h,009h,080h,009h,0a0h,009h,0c0h,009h,0e0h	; 27c7  ................
	defb 00ah,080h,00ah,0a0h,00ah,0c0h,00ah,0e0h,00bh,080h,00bh,0a0h,00bh,0c0h,00bh,0e0h	; 27d7  ................
	defb 007h,028h,025h,028h,036h,028h,047h,028h,058h,028h,069h,028h,07ah,028h,096h,028h	; 27e7  .(%(6(G(X(i(z(.(
	defb 0a7h,028h,0b8h,028h,0c9h,028h,0dah,028h,0ebh,028h,0fch,028h,00dh,029h,01eh,029h	; 27f7  .(.(.(.(.(.(.).)
	defb 001h,002h,006h,006h,004h,004h,006h,006h,006h,003h,008h,008h,008h,005h,004h,006h	; 2807  ................
	defb 006h,006h,006h,004h,005h,004h,005h,004h,003h,007h,007h,007h,001h,0ffh,000h,004h	; 2817  ................
	defb 004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h,007h,007h,0ffh,000h	; 2827  ................
	defb 004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h,007h,007h,0ffh	; 2837  ................
	defb 000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h,007h,007h	; 2847  ................
	defb 0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h,007h	; 2857  ................
	defb 007h,0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h	; 2867  ................
	defb 007h,007h,0ffh,003h,004h,004h,005h,004h,004h,004h,005h,000h,001h,007h,006h,007h	; 2877  ................
	defb 006h,003h,004h,002h,004h,003h,002h,005h,005h,002h,003h,002h,002h,003h,0ffh,000h	; 2887  ................
	defb 004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h,007h,007h,0ffh	; 2897  ................
	defb 000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h,007h,007h	; 28a7  ................
	defb 0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h,007h	; 28b7  ................
	defb 007h,0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h,007h	; 28c7  ................
	defb 007h,007h,0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h,007h	; 28d7  ................
	defb 007h,007h,007h,0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h,003h	; 28e7  ................
	defb 007h,007h,007h,007h,0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h,006h,006h	; 28f7  ................
	defb 003h,007h,007h,007h,007h,0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h,006h	; 2907  ................
	defb 006h,003h,007h,007h,007h,007h,0ffh,000h,004h,004h,001h,005h,005h,005h,002h,006h	; 2917  ................
	defb 006h,006h,003h,007h,007h,007h,007h,0ffh	; 2927  ........

; ======================================================================
; CODIGO 0x292f..0x294c  (29 bytes)
; ======================================================================


L_292F:
	ld hl,0d010h		;292f   ; los colores
	ld b,040h		;2932   ; 64 lineas
color_6:		; uno
	ld (hl),006h		;2934   ; color 6
	inc hl			;2936   ; el siguiente
	djnz color_6		;2937   ; los demas
	ld b,010h		;2939   ; 16 trozos
	ld hl,0294ch		;293b   ; sus listas
trozo_sig:		; uno
	push bc			;293e   ; a salvo
	push hl			;293f   ; la lista
	call trozo		;2940   ; un trozo
	pop hl			;2943   ; la lista
	ld de,0000dh		;2944   ; 13 bytes por trozo
	add hl,de			;2947   ; la siguiente
	pop bc			;2948   ; la cuenta
	djnz trozo_sig		;2949   ; los 16
	ret			;294b   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x294c..0x2a1c  (208 bytes)
DATA_294C:
	defb 000h,080h,020h,0feh,000h,001h,054h,000h,05dh,02ah,000h,040h,040h,000h,087h,06ch	; 294c  .. ...T.]*.@@..l
	defb 001h,000h,001h,054h,000h,05dh,02ah,000h,040h,040h,000h,081h,074h,0feh,000h,006h	; 295c  ...T.]*.@@..t...
	defb 0f4h,002h,010h,0d0h,000h,040h,040h,000h,082h,06ah,0ffh,000h,001h,01eh,000h,09dh	; 296c  .....@@..j......
	defb 02ah,000h,037h,00fh,000h,086h,05ah,000h,000h,001h,01eh,000h,09dh,02ah,000h,037h	; 297c  *.7...Z......*.7
	defb 00fh,000h,084h,088h,0ffh,000h,002h,0d2h,000h,010h,0d0h,000h,037h,00fh,000h,080h	; 298c  ............7...
	defb 020h,0feh,000h,001h,054h,000h,05dh,02ah,001h,000h,030h,000h,087h,06ch,001h,000h	; 299c   ...T.]*..0..l..
	defb 001h,054h,000h,05dh,02ah,001h,000h,030h,000h,081h,074h,0feh,000h,006h,0f4h,002h	; 29ac  .T.]*..0..t.....
	defb 010h,0d0h,001h,000h,030h,000h,03fh,024h,0ffh,000h,001h,03ch,000h,09dh,02ah,001h	; 29bc  ....0.?$...<..*.
	defb 0a0h,040h,000h,048h,0a0h,000h,000h,001h,03ch,000h,09dh,02ah,001h,0a0h,040h,000h	; 29cc  .@.H....<..*..@.
	defb 040h,060h,0ffh,000h,008h,040h,001h,010h,0d0h,001h,0a0h,040h,000h,0f7h,060h,0fbh	; 29dc  @`...@.....@..`.
	defb 000h,001h,0f6h,0ffh,0ddh,02ah,001h,0a8h,018h,000h,0f8h,000h,0fch,000h,008h,000h	; 29ec  .....*..........
	defb 004h,010h,0d0h,001h,0a8h,018h,000h,088h,000h,004h,000h,001h,0a0h,000h,0ddh,02ah	; 29fc  ...............*
	defb 001h,0c8h,018h,000h,080h,000h,000h,000h,008h,000h,004h,010h,0d0h,001h,0c8h,018h	; 2a0c  ................

; ======================================================================
; CODIGO 0x2a1c..0x2a5d  (65 bytes)
; ======================================================================


trozo:		; un trozo: sus 13 bytes a 0xD000 y una raya por linea; la x y el ancho crecen con su paso cada linea
	ld de,0d000h		;2a1c   ; a 0xD000
	ld bc,0000dh		;2a1f   ; 13 bytes
	ldir		;2a22   ; copiados
	ld de,(0d008h)		;2a24   ; los colores de cada linea
	ld bc,(0d00bh)		;2a28   ; B = lineas, C = la primera
L_2A2C:
	push bc			;2a2c   ; las lineas
	ld l,c			;2a2d   ; L = la linea
	ld a,(0d001h)		;2a2e   ; H = la x
	ld h,a			;2a31   ; H
	ld a,(0d005h)		;2a32   ; B = el ancho
	ld b,a			;2a35   ; B
	ld a,(de)			;2a36   ; C = el color
	ld c,a			;2a37   ; C
	push de			;2a38   ; los colores a salvo
	ld a,(0d00ah)		;2a39   ; E = la pagina
	ld e,a			;2a3c   ; E
	call 081d2h		;2a3d   ; -> carg1 raya_h_pag
	ld hl,(0d000h)		;2a40   ; x += su paso
	ld de,(0d002h)		;2a43   ; su paso
	add hl,de			;2a47   ; sumado
	ld (0d000h),hl		;2a48   ; guardado
	ld hl,(0d004h)		;2a4b   ; ancho += su paso
	ld de,(0d006h)		;2a4e   ; su paso
	add hl,de			;2a52   ; sumado
	ld (0d004h),hl		;2a53   ; guardado
	pop de			;2a56   ; los colores
	inc de			;2a57   ; el color de la linea siguiente
	pop bc			;2a58   ; las lineas
	inc c			;2a59   ; la linea siguiente
	djnz L_2A2C		;2a5a   ; las demas
	ret			;2a5c   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2a5d..0x2afd  (160 bytes)
DATA_2A5D:
	defb 001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,009h,002h	; 2a5d  ................
	defb 002h,001h,001h,009h,009h,002h,002h,002h,001h,001h,009h,009h,009h,002h,002h,002h	; 2a6d  ................
	defb 001h,001h,001h,001h,009h,009h,009h,002h,002h,002h,002h,002h,001h,001h,001h,001h	; 2a7d  ................
	defb 001h,009h,009h,009h,009h,009h,009h,009h,002h,002h,002h,002h,002h,002h,002h,002h	; 2a8d  ................
	defb 001h,009h,002h,002h,001h,001h,009h,009h,002h,002h,001h,001h,001h,009h,009h,009h	; 2a9d  ................
	defb 002h,002h,002h,001h,001h,001h,001h,001h,009h,009h,009h,009h,009h,009h,002h,002h	; 2aad  ................
	defb 002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,009h,009h,009h,009h	; 2abd  ................
	defb 009h,009h,009h,009h,009h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 2acd  ................
	defb 001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h	; 2add  ................
	defb 009h,002h,001h,009h,002h,001h,001h,009h,009h,002h,002h,001h,001h,009h,009h,002h	; 2aed  ................

; ======================================================================
; CODIGO 0x2afd..0x2b0a  (13 bytes)
; ======================================================================


L_2AFD:
	call L_2B04		;2afd   ; el paso del evento
	call L_2C82		;2b00   ; su dibujo
	ret			;2b03   ; y vuelve
L_2B04:
	ld a,(0c196h)		;2b04
	call 0807eh		;2b07   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2b0a..0x2b1a  (16 bytes)
DATA_2B0A:
	defb 01ah,02bh,037h,02bh,048h,02bh,051h,02bh,065h,02bh,07dh,02bh,088h,02bh,08eh,02bh	; 2b0a  .+7+H+Q+e+}+.+.+

; ======================================================================
; CODIGO 0x2b1a..0x2bbe  (164 bytes)
; ======================================================================


evento_espera:		; 0xC190 = 0; si el tramo de delante tiene el bit 6, al paso 1; con el bit 7, al 4; las cuentas a 0
	xor a			;2b1a   ; 0...
	ld (0c190h),a		;2b1b   ; ...0xC190
	call tramo_marca		;2b1e   ; el tramo + 6
	ret z			;2b21   ; nada
	ld hl,00000h		;2b22   ; las cuentas a 0
	ld (0c193h),hl		;2b25   ; 0xC193-0xC194...
	ld (0c194h),hl		;2b28   ; ...0xC194-0xC195
	and 040h		;2b2b   ; el bit 6?
	ld a,001h		;2b2d   ; paso 1...
	jr nz,L_2B33		;2b2f   ; ...con el bit 6
	ld a,004h		;2b31   ; el bit 7: paso 4
L_2B33:
	ld (0c196h),a		;2b33   ; el paso del evento
	ret			;2b36   ; y vuelve
evento_1:		; avanza la animacion (tabla 0x2C5C) y cada 4 cuadros baja el desplazamiento vertical; desde el paso 9 de la animacion, al paso 2
	call L_2C3A		;2b37   ; la animacion
	call L_2BFB		;2b3a   ; el desplazamiento
	ld a,(0c190h)		;2b3d   ; 9 o mas?
	cp 009h		;2b40   ; 9?
	ret c			;2b42   ; no: sigue
L_2B43:
	ld hl,0c196h		;2b43   ; el paso...
	inc (hl)			;2b46   ; ...+ 1
	ret			;2b47   ; y vuelve
evento_2:		; baja el desplazamiento vertical mientras el tramo siga marcado; al acabar, al paso 3
	call desplaz_baja		;2b48   ; baja
	call tramo_marca		;2b4b   ; marcado?
	ret nz			;2b4e   ; si: sigue
	jr L_2B43		;2b4f   ; no: el siguiente
evento_3:		; baja, avanza la animacion y las lineas tapadas; a los 15 pasos, vuelta a esperar
	call desplaz_baja		;2b51   ; baja
	call L_2C3A		;2b54   ; la animacion
	call lineas_tapadas		;2b57   ; las lineas tapadas
	ld a,(0c190h)		;2b5a   ; 15?
	cp 00fh		;2b5d   ; 15?
	ret c			;2b5f   ; no: sigue
	xor a			;2b60   ; vuelta a esperar
	ld (0c196h),a		;2b61   ; 0xC196 = 0
	ret			;2b64   ; y vuelve
evento_4:		; avanza la animacion (tabla 0x2C6F): hasta el paso 23, las lineas tapadas; desde el 23, el desplazamiento vertical en negativo; a los 29, paso 5
	call L_2C35		;2b65   ; la animacion
	ld a,(0c190h)		;2b68   ; 23?
	cp 017h		;2b6b   ; 23?
	push af			;2b6d   ; guardado
	call c,lineas_tapadas		;2b6e   ; antes: las lineas tapadas
	pop af			;2b71   ; otra vez
	call nc,desplaz_neg		;2b72   ; desde el 23: en negativo
	ld a,(0c190h)		;2b75   ; 29?
	cp 01dh		;2b78   ; 29?
	ret c			;2b7a   ; no: sigue
	jr L_2B43		;2b7b   ; si: el siguiente
evento_5:		; sube el desplazamiento vertical (hasta 13); a 13, paso 6
	call desplaz_sube		;2b7d   ; sube
	ld a,(0c029h)		;2b80   ; el desplazamiento vertical
	cp 00dh		;2b83   ; 13?
	ret c			;2b85   ; no: sigue
	jr L_2B43		;2b86   ; si: el siguiente
L_2B88:
	call tramo_marca		;2b88   ; marcado?
	ret nz			;2b8b   ; si: espera
	jr L_2B43		;2b8c   ; no: el siguiente
evento_7:		; baja el desplazamiento vertical hasta 0 y vuelta a esperar
	call desplaz_baja0		;2b8e   ; baja
	ld a,(0c029h)		;2b91   ; 0 ya?
	and a			;2b94   ; 0?
	ret nz			;2b95   ; no: sigue
	xor a			;2b96   ; vuelta a esperar
	ld (0c196h),a		;2b97   ; 0xC196 = 0
	ret			;2b9a   ; y vuelve
desplaz_neg:		; si las lineas tapadas no cambian, el desplazamiento vertical = - lo de la tabla
	call lineas_tapadas		;2b9b   ; las lineas
	ret c			;2b9e   ; si: nada
	neg		;2b9f   ; en negativo
	ld (0c029h),a		;2ba1   ; el desplazamiento vertical
	ret			;2ba4   ; y vuelve
lineas_tapadas:		; con la animacion en el paso 16 o mas: 0xC03A = 0x2BBE[paso - 16] si es mayor que - desplazamiento; acarreo si no
	ld a,(0c190h)		;2ba5   ; el paso
	sub 010h		;2ba8   ; menos de 16: nada
	ret c			;2baa   ; si
	ld hl,02bbeh		;2bab   ; la tabla
	ld e,a			;2bae   ; el paso - 16...
	ld d,000h		;2baf   ; ...en DE
	add hl,de			;2bb1   ; la entrada
	ld a,(0c029h)		;2bb2   ; - el desplazamiento
	neg		;2bb5   ; sin signo
	cp (hl)			;2bb7   ; contra la tabla
	ret c			;2bb8   ; por debajo: nada
	ld a,(hl)			;2bb9   ; la de la tabla
	ld (0c03ah),a		;2bba   ; las lineas tapadas
	ret			;2bbd   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2bbe..0x2bce  (16 bytes)
DATA_2BBE:
	defb 004h,008h,00ch,00fh,013h,017h,01ah,018h,014h,010h,00ch,008h,004h,000h,000h,000h	; 2bbe  ................

; ======================================================================
; CODIGO 0x2bce..0x2be7  (25 bytes)
; ======================================================================


desplaz_sube:		; cuando toca (0x2C0F), el desplazamiento vertical + 1 hasta 13
	call toca		;2bce   ; toca?
	ret nc			;2bd1   ; no: nada
	ld hl,0c029h		;2bd2   ; el desplazamiento vertical
	ld a,(hl)			;2bd5   ; el valor
	cp 00dh		;2bd6   ; 13?
	ret nc			;2bd8   ; si: nada
	inc (hl)			;2bd9   ; + 1
	ret			;2bda   ; y vuelve
desplaz_baja0:		; cuando toca, - 1 hasta 0
	call toca		;2bdb   ; toca?
	ret nc			;2bde   ; no: nada
	ld hl,0c029h		;2bdf   ; el desplazamiento vertical
	ld a,(hl)			;2be2   ; el valor
	and a			;2be3   ; 0?
	ret z			;2be4   ; 0: ya
	dec (hl)			;2be5   ; - 1
	ret			;2be6   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2be7..0x2bfb  (20 bytes)
DATA_2BE7:
	defb 03ah,090h,0c1h,0feh,017h,0d8h,0cdh,00fh,02ch,0d0h,021h,029h,0c0h,07eh,03ch,077h	; 2be7  :.......,.!).~<w
	defb 03dh,0c0h,077h,0c9h	; 2bf7

; ======================================================================
; CODIGO 0x2bfb..0x2c5c  (97 bytes)
; ======================================================================


L_2BFB:
	ld a,(0c003h)		;2bfb   ; el contador de cuadros
	and 003h		;2bfe   ; cada 4
	ret nz			;2c00   ; no toca
desplaz_baja:		; cuando toca, - 1 sin bajar de -24
	call toca		;2c01   ; toca?
	ret nc			;2c04   ; no: nada
	ld hl,0c029h		;2c05   ; el desplazamiento vertical
	ld a,(hl)			;2c08   ; el valor
	dec a			;2c09   ; - 1
	cp 0e8h		;2c0a   ; -24?
	ret c			;2c0c   ; si: se queda
	ld (hl),a			;2c0d   ; guardado
	ret			;2c0e   ; y vuelve
toca:		; 0xC197 += velocidad x 8; acarreo al pasar de 65535 (cada cierto camino recorrido)
	ld hl,(0c114h)		;2c0f   ; la velocidad
	ld de,(0c197h)		;2c12   ; lo acumulado
	add hl,hl			;2c16   ; x 8
	add hl,hl			;2c17
	add hl,hl			;2c18
	jr c,toca_si		;2c19   ; pasa de 65535?
	add hl,de			;2c1b   ; + lo acumulado
	ld (0c197h),hl		;2c1c   ; guardado
	ret			;2c1f   ; y vuelve: acarreo si la suma pasa de 65535
toca_si:		; acarreo
	add hl,de			;2c20   ; + lo acumulado
	ld (0c197h),hl		;2c21   ; guardado
	scf			;2c24   ; acarreo
	ret			;2c25   ; y vuelve
tramo_marca:		; A = bits 6-7 del byte del tramo + 6 (Z si no hay marca)
	ld hl,(0c112h)		;2c26   ; el tramo del jugador
	ld de,0cc02h		;2c29   ; + la pista
	add hl,de			;2c2c
	ld de,00006h		;2c2d   ; + 6
	add hl,de			;2c30   ; sumado
	ld a,(hl)			;2c31   ; el byte
	and 0c0h		;2c32   ; los bits 6 y 7
	ret			;2c34   ; y vuelve
L_2C35:
	ld bc,02c6fh		;2c35   ; la tabla
	jr anima		;2c38   ; a animar
L_2C3A:
	ld bc,02c5ch		;2c3a   ; la tabla
anima:		; 0xC193-0xC195 += velocidad; 0xC190 = el byte de la tabla por lo recorrido (0xC194 x 2 / 256)
	ld hl,(0c114h)		;2c3d   ; la velocidad
	ld de,(0c193h)		;2c40   ; lo recorrido
	add hl,de			;2c44   ; sumado
	ld (0c193h),hl		;2c45   ; guardado
	ld hl,0c195h		;2c48   ; el byte alto...
	ld a,(hl)			;2c4b
	adc a,000h		;2c4c   ; ...con el acarreo
	ld (hl),a			;2c4e   ; guardado
	ld hl,(0c194h)		;2c4f   ; lo recorrido...
	add hl,hl			;2c52   ; x 2
	ld l,h			;2c53   ; .../ 128
	ld h,000h		;2c54   ; en HL
	add hl,bc			;2c56   ; + la tabla
	ld a,(hl)			;2c57   ; el paso
	ld (0c190h),a		;2c58   ; 0xC190
	ret			;2c5b   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2c5c..0x2c82  (38 bytes)
DATA_2C5C:
	defb 001h,001h,002h,002h,003h,003h,004h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch	; 2c5c  ................
	defb 00dh,00eh,00fh,010h,010h,010h,011h,011h,012h,012h,013h,013h,014h,015h,016h,017h	; 2c6c  ................
	defb 018h,019h,01ah,01bh,01ch,01dh	; 2c7c

; ======================================================================
; CODIGO 0x2c82..0x2cbc  (58 bytes)
; ======================================================================


L_2C82:
	ld hl,(0c190h)		;2c82   ; el paso y el de antes
	ld a,l			;2c85   ; el paso
	and a			;2c86   ; 0?
	ret z			;2c87   ; 0: nada
	cp h			;2c88   ; el mismo: nada
	ret z			;2c89   ; si
	dec a			;2c8a   ; - 1
	ret m			;2c8b   ; negativo: nada
	ld hl,02cbch		;2c8c   ; la lista
	call 0806bh		;2c8f   ; -> carg1 palabra_tabla
	ld b,(hl)			;2c92   ; n
	inc hl			;2c93   ; la primera
	push hl			;2c94   ; en IX
	pop ix		;2c95
L_2C97:
	push bc			;2c97   ; la cuenta
	ld h,(ix+000h)		;2c98   ; SX
	ld l,(ix+001h)		;2c9b   ; SY
	ld d,(ix+002h)		;2c9e   ; DX
	ld e,(ix+003h)		;2ca1   ; DY
	ld b,(ix+004h)		;2ca4   ; ancho
	ld c,(ix+005h)		;2ca7   ; alto
	ld a,001h		;2caa   ; de la pagina 1 a la 0
	push ix		;2cac   ; IX a salvo
	call 082ceh		;2cae   ; -> carg1 copia
	pop ix		;2cb1   ; IX otra vez
	ld de,00006h		;2cb3   ; 6 bytes
	add ix,de		;2cb6   ; la siguiente
	pop bc			;2cb8   ; la cuenta
	djnz L_2C97		;2cb9   ; las demas
	ret			;2cbb   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2cbc..0x2e69  (429 bytes)
DATA_2CBC:
	defb 0f6h,02ch,003h,02dh,010h,02dh,01dh,02dh,02ah,02dh,037h,02dh,044h,02dh,051h,02dh	; 2cbc  .,.-.-.-*-7-D-Q-
	defb 05eh,02dh,06bh,02dh,078h,02dh,085h,02dh,092h,02dh,09fh,02dh,0ach,02dh,0b9h,02dh	; 2ccc  ^-k-x-.-.-.-.-.-
	defb 0c6h,02dh,0d9h,02dh,0ech,02dh,0ffh,02dh,012h,02eh,025h,02eh,038h,02eh,03fh,02eh	; 2cdc  .-.-.-.-..%.8.?.
	defb 046h,02eh,04dh,02eh,054h,02eh,05bh,02eh,062h,02eh,002h,038h,0a4h,072h,044h,010h	; 2cec  F.M.T.[.b..8.rD.
	defb 004h,040h,0a4h,086h,044h,010h,004h,002h,031h,0a7h,06bh,044h,010h,007h,049h,0a7h	; 2cfc  .@..D...1.kD..I.
	defb 08dh,044h,010h,007h,002h,02eh,0a7h,062h,044h,016h,00ch,046h,0a7h,08fh,044h,016h	; 2d0c  .D.....bD..F..D.
	defb 00ch,002h,026h,0ach,05bh,044h,01ch,010h,046h,0ach,091h,044h,01ch,010h,002h,024h	; 2d1c  ..&.[D..F..D...$
	defb 0ach,054h,044h,020h,014h,046h,0ach,094h,044h,020h,014h,002h,01dh,0b0h,04ch,044h	; 2d2c  .TD .F..D ....LD
	defb 020h,018h,04bh,0b0h,098h,044h,020h,018h,002h,016h,0b4h,045h,044h,024h,01ch,04eh	; 2d3c   .K..D ....ED$.N
	defb 0b4h,09dh,044h,024h,01ch,002h,013h,0b4h,03eh,044h,02ah,01fh,04bh,0b4h,09ah,044h	; 2d4c  ..D$....>D*.K..D
	defb 02ah,01fh,002h,05eh,00fh,056h,044h,018h,004h,092h,00fh,098h,044h,018h,004h,002h	; 2d5c  *..^.VD.....D...
	defb 05dh,00bh,052h,044h,024h,008h,08bh,00bh,093h,044h,024h,008h,002h,054h,00bh,04eh	; 2d6c  ].RD$....D$..T.N
	defb 044h,024h,00ch,090h,00bh,096h,044h,024h,00ch,002h,04ah,00dh,04bh,044h,02dh,010h	; 2d7c  D$....D$..J.KD-.
	defb 091h,00eh,090h,044h,02dh,010h,002h,045h,00ch,048h,044h,033h,014h,090h,00bh,08eh	; 2d8c  ...D-..E.HD3....
	defb 044h,033h,014h,002h,043h,009h,044h,044h,03ah,018h,08bh,009h,088h,044h,03ah,018h	; 2d9c  D3..C.DD:....D:.
	defb 002h,03eh,004h,03eh,044h,045h,01fh,081h,004h,081h,044h,045h,01fh,002h,0e4h,0a8h	; 2dac  .>.>DE....DE....
	defb 072h,044h,014h,004h,08bh,0c8h,086h,044h,011h,004h,003h,0d2h,0ach,06ah,048h,015h	; 2dbc  rD.....D.....jH.
	defb 004h,080h,0a0h,071h,044h,02fh,004h,095h,0cch,089h,048h,015h,004h,003h,0c9h,0aeh	; 2dcc  ...qD/....H.....
	defb 063h,04ch,016h,004h,080h,0a0h,06ah,048h,03eh,004h,0a1h,0ceh,08fh,04ch,016h,004h	; 2ddc  cL....jH>....L..
	defb 003h,0c0h,0afh,05bh,04fh,013h,005h,080h,0a0h,061h,04bh,042h,006h,0adh,0cfh,098h	; 2dec  ...[O....aKB....
	defb 050h,013h,005h,003h,0b7h,0b1h,054h,053h,01dh,005h,080h,0a0h,063h,04dh,045h,006h	; 2dfc  P.....TS....cME.
	defb 0ach,0d1h,097h,053h,01dh,005h,003h,0b2h,0b2h,04ch,057h,01eh,005h,080h,0a0h,054h	; 2e0c  ...S.....LW....T
	defb 052h,066h,005h,0b0h,0d2h,09eh,057h,01eh,005h,003h,0adh,0b4h,045h,05bh,020h,005h	; 2e1c  Rf....W.....E[ .
	defb 080h,0a0h,04bh,055h,070h,006h,0b3h,0d4h,0a0h,05bh,020h,005h,001h,07bh,000h,07bh	; 2e2c  ..KUp....[ ..{.{
	defb 058h,012h,003h,001h,073h,000h,073h,054h,022h,007h,001h,06ch,000h,06ch,050h,030h	; 2e3c  X...s.sT"..l.lP0
	defb 00bh,001h,063h,000h,063h,04ch,042h,00fh,001h,058h,000h,058h,048h,062h,014h,001h	; 2e4c  ..c.cLB..X.XHb..
	defb 050h,004h,050h,044h,072h,01ah,001h,042h,004h,042h,044h,082h,01ch	; 2e5c  P.PDr..B.BD..

; ======================================================================
; CODIGO 0x2e69..0x2ee2  (121 bytes)
; ======================================================================


L_2E69:
	ret			;2e69   ; y vuelve
L_2E6A:
	call coche_dibujo2		;2e6a
	call L_2E71		;2e6d
	ret			;2e70
L_2E71:
	ld a,(0c408h)		;2e71
	ld b,a			;2e74
	ld a,(0c407h)		;2e75
	ld c,a			;2e78
	ld hl,(0c405h)		;2e79   ; la postura del coche
	ld h,000h		;2e7c
	add hl,hl			;2e7e
	ld de,02f32h		;2e7f
	add hl,de			;2e82
	ld e,(hl)			;2e83
	inc hl			;2e84
	ld d,(hl)			;2e85
	ex de,hl			;2e86
	ld a,(hl)			;2e87
	push af			;2e88
	inc hl			;2e89
	ld de,0c780h		;2e8a   ; la copia de los sprites
	exx			;2e8d
	ld b,a			;2e8e
coche_sprite:		; uno
	exx			;2e8f   ; HL = la lista
	ld a,(hl)			;2e90   ; Y = linea + dy
	inc hl			;2e91   ; el siguiente
	add a,c			;2e92   ; + la linea
	ld (de),a			;2e93   ; a la tabla
	inc e			;2e94   ; el siguiente
	ld a,(hl)			;2e95   ; X = x + dx
	inc hl			;2e96   ; el siguiente
	add a,b			;2e97   ; + la x
	ld (de),a			;2e98   ; a la tabla
	inc e			;2e99   ; 4 bytes por sprite
	inc e			;2e9a
	inc e			;2e9b
	exx			;2e9c   ; a los otros
	djnz coche_sprite		;2e9d   ; las n
	exx			;2e9f   ; otra vez
	pop af			;2ea0   ; n
	sub 008h		;2ea1   ; los que faltan hasta 8
	neg		;2ea3   ; 8 - n
	and a			;2ea5   ; 0?
	ret z			;2ea6   ; si: ya
	ld b,a			;2ea7   ; B = cuantos
	ld a,0e0h		;2ea8   ; Y = 0xE0
esconde4:		; Y = 0xE0
	ld (de),a			;2eaa   ; Y = 0xE0
	inc e			;2eab   ; 4 bytes por sprite
	inc e			;2eac
	inc e			;2ead
	inc e			;2eae
	djnz esconde4		;2eaf   ; los demas
	ret			;2eb1   ; y vuelve
coche_dibujo2:		; si la postura (0xC405) ha cambiado (0xC406): las tiras de 64 x 1 (0x2EE2[postura]: en la demo no cuentan los ajustes) a la fila 0xF0 y las de 32 x 1 (0x2F12) a la 0xE0
	ld hl,0c405h		;2eb2   ; la postura
	ld a,(hl)			;2eb5   ; la de antes
	inc l			;2eb6   ; la de ahora
	cp (hl)			;2eb7   ; la misma: nada
	ret z			;2eb8   ; si
	ld (hl),a			;2eb9
	ld l,a			;2eba
	ld h,000h		;2ebb
	add hl,hl			;2ebd
	ld de,02ee2h		;2ebe
	add hl,de			;2ec1
	ld e,(hl)			;2ec2
	inc hl			;2ec3
	ld d,(hl)			;2ec4
	ex de,hl			;2ec5
	ld de,000f0h		;2ec6
	call L_1133		;2ec9
	ld hl,0c405h		;2ecc   ; la postura del coche
	ld a,(hl)			;2ecf
	ld h,000h		;2ed0
	ld l,a			;2ed2
	add hl,hl			;2ed3
	ld de,02f12h		;2ed4
	add hl,de			;2ed7
	ld e,(hl)			;2ed8
	inc hl			;2ed9
	ld d,(hl)			;2eda
	ex de,hl			;2edb
	ld de,000e0h		;2edc
	jp L_118E		;2edf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2ee2..0x3101  (543 bytes)
DATA_2EE2:
	defb 052h,02fh,05ch,02fh,066h,02fh,070h,02fh,07ah,02fh,084h,02fh,08dh,02fh,096h,02fh	; 2ee2  R/\/f/p/z/./././
	defb 09fh,02fh,0a7h,02fh,0afh,02fh,0b6h,02fh,0b9h,02fh,0c3h,02fh,0cch,02fh,0cch,02fh	; 2ef2  ././././././././
	defb 0b9h,02fh,0c3h,02fh,0cch,02fh,0cch,02fh,0b9h,02fh,0c3h,02fh,0cch,02fh,0cch,02fh	; 2f02  ././././././././
	defb 0d6h,02fh,0deh,02fh,0deh,02fh,0e6h,02fh,0e6h,02fh,0eeh,02fh,0f7h,02fh,000h,030h	; 2f12  ./././././././.0
	defb 009h,030h,00fh,030h,015h,030h,01ah,030h,01dh,030h,025h,030h,02ch,030h,02ch,030h	; 2f22  .0.0.0.0.0%0,0,0
	defb 034h,030h,043h,030h,052h,030h,061h,030h,070h,030h,07fh,030h,090h,030h,0a1h,030h	; 2f32  40C0R0a0p0.0.0.0
	defb 0b2h,030h,0bdh,030h,0c8h,030h,0d1h,030h,0d6h,030h,0e5h,030h,0f2h,030h,0f2h,030h	; 2f42  .0.0.0.0.0.0.0.0
	defb 0f9h,000h,002h,004h,005h,006h,007h,008h,001h,003h,0f9h,009h,00bh,00dh,00eh,00fh	; 2f52  ................
	defb 010h,011h,00ah,00ch,0f9h,012h,014h,016h,017h,018h,019h,01ah,013h,015h,0f9h,01bh	; 2f62  ................
	defb 01dh,01fh,020h,021h,022h,023h,01ch,01eh,0f9h,024h,026h,028h,029h,02ah,02bh,02ch	; 2f72  .. !"#...$&()*+,
	defb 025h,027h,0f8h,02dh,02eh,02fh,030h,031h,032h,033h,034h,0f8h,035h,036h,037h,038h	; 2f82  %'.-./01234.5678
	defb 039h,03ah,03bh,03ch,0f8h,03dh,03eh,03fh,040h,041h,042h,043h,044h,0f7h,045h,047h	; 2f92  9:.<.=>?@ABCD.EG
	defb 049h,04ah,04bh,046h,048h,0f7h,04ch,04dh,04eh,04fh,050h,04ch,04dh,0f6h,051h,0ffh	; 2fa2  IJKFH.LMNOPLM.Q.
	defb 052h,053h,051h,0ffh,0f2h,054h,055h,0f9h,056h,058h,05ah,05bh,05ch,05dh,05eh,057h	; 2fb2  RSQ..TU.VXZ[\]^W
	defb 059h,0f8h,05fh,061h,063h,064h,065h,066h,060h,062h,0f9h,000h,002h,004h,005h,006h	; 2fc2  Y._acdef`b......
	defb 007h,008h,001h,003h,0f7h,000h,002h,004h,005h,006h,007h,008h,0f7h,009h,00bh,00dh	; 2fd2  ................
	defb 00eh,00fh,010h,011h,0f7h,012h,014h,016h,017h,018h,019h,01ah,0f8h,01bh,01ch,01dh	; 2fe2  ................
	defb 01eh,01fh,020h,021h,022h,0f8h,023h,024h,025h,026h,026h,027h,028h,029h,0f8h,01bh	; 2ff2  .. !".#$%&&'()..
	defb 01ch,01dh,01eh,01fh,020h,021h,022h,0f5h,02ah,02ch,02eh,02eh,02fh,0f5h,030h,032h	; 3002  .... !".*,../.02
	defb 034h,034h,035h,0f4h,036h,0ffh,038h,039h,0f2h,03ah,03bh,0f7h,03ch,03eh,040h,041h	; 3012  445.6.89.:..<>@A
	defb 042h,043h,044h,0f6h,045h,047h,049h,04ah,04bh,04ch,0f7h,000h,002h,004h,005h,006h	; 3022  BCD.EGIJKL......
	defb 007h,008h,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f6h,0f8h,0efh,0f8h,0ffh	; 3032  ................
	defb 0f8h,007h,0f7h,0edh,0f7h,006h,0f8h,0edh,0f8h,006h,0f6h,0fah,0f1h,0fah,001h,0fah	; 3042  ................
	defb 007h,0f7h,003h,0f7h,0eah,0f8h,003h,0f8h,0eah,0f6h,0f6h,0f1h,0f6h,001h,0f6h,007h	; 3052  ................
	defb 0f9h,0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f6h,0f8h,0f1h,0f8h,001h,0f8h,007h,0f9h	; 3062  ................
	defb 007h,0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f6h,0f8h,0f1h,0f8h,001h,0f8h,008h,0fah,005h	; 3072  ................
	defb 0f2h,005h,0f8h,0e6h,0f7h,0e9h,0f9h,0f6h,0f8h,0f6h,0e9h,0f8h,0e9h,0feh,008h,0f9h	; 3082  ................
	defb 0ech,0eah,0f0h,0f9h,004h,0f9h,004h,0f9h,0ech,0eah,000h,0fah,0f8h,0f9h,0f8h,008h	; 3092  ................
	defb 0fah,0ebh,0f2h,0ebh,0f8h,00ah,0f7h,007h,0f9h,0fah,0f8h,0fah,0e9h,0f8h,0e9h,0f2h	; 30a2  ................
	defb 005h,0f9h,0f0h,0f9h,000h,0f9h,0f0h,0f9h,000h,0f7h,0f8h,005h,0f8h,0f0h,0f8h,000h	; 30b2  ................
	defb 0f8h,0f0h,0f8h,000h,0f8h,0f8h,004h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,002h	; 30c2  ................
	defb 0f8h,0f8h,0f8h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h,004h,0f3h,0f8h,0f6h	; 30d2  ................
	defb 0f8h,003h,0f8h,006h,0f6h,0ech,0f6h,004h,0f7h,0ech,0f7h,004h,0f4h,0f8h,0f6h,0f8h	; 30e2  ................
	defb 007h,0f7h,0ebh,0f7h,006h,0f9h,0ebh,0f9h,006h,0f8h,0f9h,0f3h,0f8h,0f5h,0f8h	; 30f2  ...............

; ======================================================================
; CODIGO 0x3101..0x3107  (6 bytes)
; ======================================================================


L_3101:
	ld a,(0c02bh)		;3101
	call 0807eh		;3104   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3107..0x3111  (10 bytes)
DATA_3107:
	defb 011h,031h,01ch,031h,02eh,031h,040h,031h,05ah,031h	; 3107  .1.1.1@1Z1

; ======================================================================
; CODIGO 0x3111..0x320e  (253 bytes)
; ======================================================================


L_3111:
	call semaforo_dibujos		;3111   ; los dibujos
	call L_317B		;3114   ; la cuenta
L_3117:
	ld hl,0c02bh		;3117   ; el paso...
	inc (hl)			;311a   ; ...+ 1
	ret			;311b   ; y vuelve
L_311C:
	call semaforo_sprites		;311c   ; sus sprites
	ld hl,0c02dh		;311f   ; la cuenta
	dec (hl)			;3122   ; - 1
	ret nz			;3123   ; aun no
	call L_3195		;3124   ; los colores
	ld a,01eh		;3127   ; el pitido
	call 09003h		;3129   ; -> son1 entrada_pide
	jr L_3117		;312c   ; y el paso siguiente
L_312E:
	call semaforo_sprites		;312e   ; sus sprites
	ld hl,0c02dh		;3131   ; la cuenta
	dec (hl)			;3134   ; - 1
	ret nz			;3135   ; aun no
	call L_319C		;3136   ; los colores
	ld a,01eh		;3139   ; el pitido
	call 09003h		;313b   ; -> son1 entrada_pide
	jr L_3117		;313e   ; y el paso siguiente
semaforo_3:		; 60 cuadros; los colores de 0x3256, el efecto 0x1F y la carrera en marcha (0xC02C = 1, 0xC19A = 1)
	call semaforo_sprites		;3140   ; sus sprites
	ld hl,0c02dh		;3143   ; la cuenta
	dec (hl)			;3146   ; - 1
	ret nz			;3147   ; aun no
	call L_31A3		;3148   ; los colores
	ld a,01fh		;314b   ; el pitido de salida
	call 09003h		;314d   ; -> son1 entrada_pide
	ld a,001h		;3150   ; 0xC02C = 1: en marcha
	ld (0c02ch),a		;3152   ; 0xC02C = 1
	ld (0c19ah),a		;3155   ; 0xC19A = 1
	jr L_3117		;3158   ; y el paso siguiente
L_315A:
	call semaforo_sprites		;315a
	ld hl,0c02dh		;315d
	dec (hl)			;3160
	ret nz			;3161
	ld a,008h		;3162
	call 09003h		;3164   ; -> son1 entrada_pide
	ld hl,0c7d8h		;3167   ; desde el sprite 22
	ld a,0e0h		;316a   ; Y = 0xE0
	ld b,006h		;316c   ; 6
quita_uno:		; uno
	ld (hl),a			;316e   ; Y = 0xE0
	inc hl			;316f   ; 4 bytes por sprite
	inc hl			;3170
	inc hl			;3171
	inc hl			;3172
	djnz quita_uno		;3173   ; los 6
	ld a,001h		;3175   ; 0xC043 = 1: se acabo
	ld (0c043h),a		;3177   ; 0xC043
	ret			;317a   ; y vuelve
L_317B:
	ld a,03ch		;317b   ; 60 cuadros
	ld (0c02dh),a		;317d   ; 0xC02D
	xor a			;3180   ; bit 16 a 0
	ld (0faf6h),a		;3181   ; 0xFAF6 = 0
	ld hl,0f160h		;3184   ; los colores...
	ld bc,00020h		;3187   ; 32 bytes
	ld a,00eh		;318a   ; ...0x0E
	call 08bf1h		;318c   ; -> carg1 rellena_vram
	ld a,001h		;318f   ; 0xFAF6...
	ld (0faf6h),a		;3191   ; ...= 1
	ret			;3194   ; y vuelve
L_3195:
	ld a,03ch		;3195   ; 60 cuadros
	ld hl,03226h		;3197   ; la lista
	jr L_31A8		;319a   ; a ponerlos
L_319C:
	ld a,03ch		;319c   ; 60 cuadros
	ld hl,0323eh		;319e   ; la lista
	jr L_31A8		;31a1   ; a ponerlos
L_31A3:
	ld a,01eh		;31a3   ; 30 cuadros
	ld hl,03256h		;31a5   ; la lista
L_31A8:
	ld (0c02dh),a		;31a8   ; la cuenta
	xor a			;31ab   ; bit 16 a 0
	ld (0faf6h),a		;31ac   ; 0xFAF6 = 0
	push hl			;31af   ; a salvo
	ld de,0f160h		;31b0   ; a 0xF160
	ld bc,00020h		;31b3   ; 32 bytes
	call 08bdeh		;31b6   ; -> carg1 ldirvm
	pop hl			;31b9   ; la lista
	ld a,001h		;31ba   ; 0xFAF6 = 1
	ld (0faf6h),a		;31bc   ; guardado
	ret			;31bf   ; y vuelve
semaforo_sprites:		; los 6 sprites (24 bytes de 0x320E) a 0xC7D8
	ld hl,0320eh		;31c0   ; desde 0x320E...
	ld de,0c7d8h		;31c3   ; ...a 0xC7D8...
	ld bc,00018h		;31c6   ; ...24 bytes
	ldir		;31c9   ; copiados
	ret			;31cb   ; y vuelve
semaforo_dibujos:		; los dibujos del semaforo (0xC0 bytes de 0x3296) a VRAM 0xFE00, los colores de tres juegos de sprites (0x0E, 0x0F y 0x06) y sus sprites
	xor a			;31cc
	ld (0faf6h),a		;31cd   ; 0xFAF6 = 0
	ld de,0fe00h		;31d0   ; a 0xFE00...
	ld bc,000c0h		;31d3   ; ...0xC0 bytes...
	ld hl,03296h		;31d6   ; ...desde 0x3296
	call 08bdeh		;31d9   ; -> carg1 ldirvm
	ld a,00eh		;31dc   ; 0x0E...
	ld bc,00020h		;31de
	ld hl,0f160h		;31e1   ; ...desde 0xF160
	call 08bf1h		;31e4   ; -> carg1 rellena_vram
	ld a,00fh		;31e7   ; 0x0F...
	ld bc,00020h		;31e9
	ld hl,0f580h		;31ec   ; ...desde 0xF580
	call 08bf1h		;31ef   ; -> carg1 rellena_vram
	ld a,006h		;31f2   ; 0x06...
	ld bc,00020h		;31f4
	ld hl,0f5a0h		;31f7   ; ...desde 0xF5A0
	call 08bf1h		;31fa   ; -> carg1 rellena_vram
semaforo_copia:		; a 0xC7D8
	ld hl,0320eh		;31fd   ; los 6 sprites...
	ld de,0c7d8h		;3200   ; ...a 0xC7D8...
	ld bc,00018h		;3203   ; ...24 bytes
	ldir		;3206   ; copiados
	ld a,001h		;3208   ; 0xFAF6 = 1
	ld (0faf6h),a		;320a   ; guardado
	ret			;320d   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x320e..0x3356  (328 bytes)
DATA_320E:
	defb 044h,040h,0c0h,000h,054h,040h,0c4h,000h,044h,040h,0c8h,000h,054h,040h,0cch,000h	; 320e  D@..T@..D@..T@..
	defb 044h,040h,0d0h,000h,054h,040h,0d4h,000h,00eh,00eh,00eh,00eh,007h,007h,007h,007h	; 321e  D@..T@..........
	defb 007h,007h,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 322e  ................
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh	; 323e  ................
	defb 00dh,00dh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 324e  ................
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,005h,005h,005h,005h	; 325e  ................
	defb 005h,005h,00eh,00eh,00eh,00eh,00eh,00eh,000h,000h,000h,000h,003h,007h,007h,006h	; 326e  ................
	defb 007h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,060h,060h	; 327e  ..............``
	defb 0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,006h	; 328e  ................
	defb 007h,003h,000h,000h,003h,007h,007h,006h,000h,000h,000h,000h,0c0h,0e0h,060h,060h	; 329e  ..............``
	defb 0e0h,0c0h,000h,000h,0c0h,0e0h,060h,060h,007h,003h,000h,000h,003h,007h,007h,006h	; 32ae  ......``........
	defb 007h,003h,000h,000h,000h,000h,000h,000h,0e0h,0c0h,000h,000h,0c0h,0e0h,060h,060h	; 32be  ..............``
	defb 0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,01ch,01bh,01fh,01fh,01fh	; 32ce  ................
	defb 01fh,01fh,01fh,01ch,01bh,01fh,01fh,01fh,000h,000h,0f8h,038h,0d8h,0f8h,0f8h,0f8h	; 32de  ...........8....
	defb 0f8h,0f8h,0f8h,038h,0d8h,0f8h,0f8h,0f8h,01fh,01fh,01fh,01ch,01bh,01fh,01fh,01fh	; 32ee  ...8............
	defb 01fh,01fh,01fh,01fh,000h,000h,000h,000h,0f8h,0f8h,0f8h,038h,0d8h,0f8h,0f8h,0f8h	; 32fe  ...........8....
	defb 0f8h,0f8h,0f8h,0f8h,000h,000h,000h,000h,03fh,03fh,03fh,03fh,03ch,038h,038h,039h	; 330e  ........????<889
	defb 038h,03ch,03fh,03fh,03ch,038h,038h,039h,0fch,0fch,0fch,0fch,03ch,01ch,09ch,09ch	; 331e  8<??<889....<...
	defb 01ch,03ch,0fch,0fch,03ch,01ch,09ch,09ch,038h,03ch,03fh,03fh,03ch,038h,038h,039h	; 332e  .<..<...8<??<889
	defb 038h,03ch,03fh,03fh,03fh,000h,000h,000h,01ch,03ch,0fch,0fch,03ch,01ch,09ch,09ch	; 333e  8<???....<..<...
	defb 01ch,03ch,0fch,0fch,0fch,000h,000h,000h	; 334e  .<......

; ======================================================================
; CODIGO 0x3356..0x3371  (27 bytes)
; ======================================================================


prepara_aguja:		; el sprite 30 (0x3371), sus colores (7) y 0xC375 = 0
	ld hl,03371h		;3356   ; desde 0x3371...
	ld de,0c7f8h		;3359   ; ...al sprite 30
	ld bc,00004h		;335c
	ldir		;335f
	ld hl,0f5e0h		;3361   ; sus colores...
	ld bc,00010h		;3364
	ld a,007h		;3367   ; ...7
	call 08bf1h		;3369   ; -> carg1 rellena_vram
	xor a			;336c
	ld (0c375h),a		;336d   ; 0xC375 = 0
	ret			;3370

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3371..0x3375  (4 bytes)
DATA_3371:
	defb 0adh,068h,0f8h,000h	; 3371

; ======================================================================
; CODIGO 0x3375..0x339c  (39 bytes)
; ======================================================================


aguja:		; si las revoluciones (0xC11B) han cambiado (0xC375), la posicion de la aguja
	ld a,(0c11bh)		;3375   ; 0xC11B
	ld hl,0c375h		;3378   ; la de antes
	cp (hl)			;337b   ; la misma: nada
	ret z			;337c   ; si
	ld (hl),a			;337d   ; se guarda
	call aguja_punto		;337e   ; el punto
	call aguja_sprite		;3381   ; el sprite
	ret			;3384   ; y vuelve
aguja_punto:		; 0xD000 = 0x339C[min(0xC11B / 2, 0x22)]
	ld a,(0c11bh)		;3385   ; las revoluciones
	rra			;3388   ; / 2
	and 07fh		;3389   ; de 0 a 127
	cp 022h		;338b   ; hasta 0x22
	jr c,L_3391		;338d   ; menos: vale
	ld a,022h		;338f   ; 0x22
L_3391:
	ld hl,0339ch		;3391   ; la tabla
	call 08074h		;3394   ; -> carg1 suma_hl
	ld a,(hl)			;3397   ; el punto
	ld (0d000h),a		;3398   ; 0xD000
	ret			;339b   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x339c..0x33bf  (35 bytes)
DATA_339C:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 339c  ................
	defb 010h,011h,012h,012h,013h,013h,014h,014h,015h,015h,016h,016h,017h,017h,018h,018h	; 33ac  ................
	defb 019h,019h,01ah	; 33bc

; ======================================================================
; CODIGO 0x33bf..0x33e9  (42 bytes)
; ======================================================================


aguja_sprite:		; el sprite 30 en la posicion de la aguja (0x33E9[0xD000]: dibujo, y, x) y su dibujo (32 bytes de 0x6DA8 + dibujo x 32) a VRAM 0xFFC0
	ld a,(0d000h)		;33bf   ; el punto
	ld b,a			;33c2
	add a,a			;33c3   ; x 3
	add a,b			;33c4
	ld hl,033e9h		;33c5   ; la tabla
	call 08074h		;33c8   ; -> carg1 suma_hl
	ld a,(hl)			;33cb   ; el dibujo
	inc hl			;33cc
	ld e,(hl)			;33cd   ; y, x...
	inc hl			;33ce
	ld d,(hl)			;33cf
	ex de,hl			;33d0
	ld (0c7f8h),hl		;33d1   ; ...al sprite 30
	ld l,a			;33d4
	ld h,000h		;33d5
	add hl,hl			;33d7   ; x 32
	add hl,hl			;33d8
	add hl,hl			;33d9
	add hl,hl			;33da
	add hl,hl			;33db
	ld de,06da8h		;33dc   ; desde 0x6DA8
	add hl,de			;33df
	ld de,0ffc0h		;33e0   ; a 0xFFC0...
	ld bc,00020h		;33e3   ; ...32 bytes
	jp 08bdeh		;33e6   ; -> carg1 ldirvm

; ----------------------------------------------------------------------
; DATOS sin identificar  0x33e9..0x343a  (81 bytes)
DATA_33E9:
	defb 00dh,0adh,068h,000h,0adh,068h,00eh,0ach,068h,001h,0abh,06ah,00fh,0abh,06bh,002h	; 33e9  ..h..h..h..j..k.
	defb 0aah,06dh,010h,0a9h,06dh,003h,0a9h,06eh,011h,0a8h,070h,004h,0a8h,074h,012h,0a8h	; 33f9  .m..m..n..p..t..
	defb 076h,005h,0a7h,078h,013h,0a7h,07bh,006h,0a7h,07dh,014h,0a7h,07dh,007h,0a7h,07eh	; 3409  v..x..{..}..}..~
	defb 015h,0a8h,07fh,008h,0a8h,080h,016h,0a8h,081h,009h,0a9h,081h,017h,0a9h,082h,00ah	; 3419  ................
	defb 0a9h,081h,018h,0abh,082h,00bh,0abh,082h,019h,0ach,083h,00ch,0adh,083h,01ah,0adh	; 3429  ................
	defb 083h	; 3439

; ======================================================================
; CODIGO 0x343a..0x3479  (63 bytes)
; ======================================================================


L_343A:
	call L_3447		;343a
	call L_3461		;343d
	call diferencia_vuelta		;3440
	call pinta_diferencia		;3443
	ret			;3446
L_3447:
	ld hl,0c183h		;3447
	ld de,0cb95h		;344a
	ld b,003h		;344d
separa_cifras:		; B bytes BCD de HL a dos cifras cada uno en DE (la baja primero)
	ld a,00fh		;344f   ; la baja...
	and (hl)			;3451
	ld (de),a			;3452   ; ...a DE
	inc de			;3453
	ld a,(hl)			;3454   ; la alta...
	rlca			;3455
	rlca			;3456
	rlca			;3457
	rlca			;3458
	and 00fh		;3459   ; ...de 0 a 9
	ld (de),a			;345b   ; a DE
	inc de			;345c
	inc hl			;345d
	djnz separa_cifras		;345e   ; los B
	ret			;3460
L_3461:
	ld a,(0c103h)		;3461   ; el puesto
	cp 00bh		;3464
	jr c,tiempos_tabla		;3466
	ld a,00bh		;3468
tiempos_tabla:		; 6 bytes de la entrada A de la tabla 0x34D4 a 0xCB9B
	ld hl,034d4h		;346a   ; la tabla
	call 0806bh		;346d   ; -> carg1 palabra_tabla
	ld bc,00006h		;3470   ; 6 bytes...
	ld de,0cb9bh		;3473   ; ...a 0xCB9B
	ldir		;3476
	ret			;3478

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3479..0x348c  (19 bytes)
DATA_3479:
	defb 021h,083h,0c1h,011h,095h,0cbh,01ah,0beh,038h,002h,023h,013h,021h,083h,0c1h,011h	; 3479  !.......8.#.!...
	defb 095h,0cbh,0c9h	; 3489

; ======================================================================
; CODIGO 0x348c..0x34d4  (72 bytes)
; ======================================================================


diferencia_vuelta:		; la diferencia entre los tiempos de 0xCB95 y 0xCB9B: dos pares de cifras (de 10 y de 6) a 0xCBA1 y 0xCBA2
	ld de,0cb95h		;348c   ; uno...
	ld hl,0cb9bh		;348f   ; ...menos el otro
	ld b,00ah		;3492   ; de 10
	call resta_cifra		;3494
	ld (0cba1h),a		;3497   ; 0xCBA1
	ld b,006h		;349a   ; de 6
	call resta_cifra		;349c
	ld (0cba2h),a		;349f   ; 0xCBA2
	ret			;34a2
resta_cifra:		; una cifra menos otra (con acarreo en base B) y la siguiente; las dos juntas en A
	ld a,(de)			;34a3   ; una menos otra
	sub (hl)			;34a4
	inc hl			;34a5
	inc de			;34a6
	jr nc,resta_cifra2		;34a7   ; sin acarreo?
	dec (hl)			;34a9   ; se lleva una
	add a,00ah		;34aa   ; + 10
resta_cifra2:		; la segunda
	ld c,a			;34ac   ; la primera en C
	ld a,(de)			;34ad   ; una menos otra
	sub (hl)			;34ae
	inc hl			;34af
	inc de			;34b0
	jr nc,junta		;34b1   ; sin acarreo?
	dec (hl)			;34b3   ; se lleva una
	add a,b			;34b4   ; + la base
junta:		; la segunda arriba y la primera abajo
	rla			;34b5   ; x 16
	rla			;34b6
	rla			;34b7
	rla			;34b8
	and 0f0h		;34b9   ; arriba...
	or c			;34bb   ; ...y la primera abajo
	ret			;34bc
pinta_diferencia:		; la diferencia (0xCBA1-0xCBA2) en y 0xC8, si 0xCBA3 es menos de 10
	ld a,(0cba3h)		;34bd   ; 0xCBA3...
	cp 00ah		;34c0   ; ...10 o mas?
	ret nc			;34c2   ; si: nada
	ld hl,0cba1h		;34c3   ; desde 0xCBA1
	ld de,0a8c8h		;34c6   ; en x 0xA8
	call L_1B1C		;34c9
	inc hl			;34cc
	ld de,090c8h		;34cd   ; en x 0x90
	call L_1B1C		;34d0
	ret			;34d3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x34d4..0x4000  (2860 bytes)
DATA_34D4:
	defb 0eah,034h,0f0h,034h,0f6h,034h,0fch,034h,002h,035h,008h,035h,00eh,035h,014h,035h	; 34d4  .4.4.4.4.5.5.5.5
	defb 01ah,035h,020h,035h,026h,035h,001h,001h,001h,001h,000h,000h,001h,001h,001h,001h	; 34e4  .5 5&5..........
	defb 000h,000h,001h,001h,001h,001h,000h,000h,002h,001h,001h,001h,000h,000h,001h,001h	; 34f4  ................
	defb 001h,001h,000h,000h,001h,001h,001h,001h,000h,000h,000h,000h,004h,004h,000h,000h	; 3504  ................
	defb 004h,004h,004h,004h,000h,000h,003h,003h,003h,003h,000h,000h,002h,002h,002h,002h	; 3514  ................
	defb 000h,000h,002h,002h,002h,002h,000h,000h,001h,001h,001h,001h,000h,000h,0b7h,036h	; 3524  ...............6
	defb 0cdh,036h,0e3h,036h,0f9h,036h,00fh,037h,025h,037h,03bh,037h,051h,037h,067h,037h	; 3534  .6.6.6.7%7.7Q7g7
	defb 008h,036h,01bh,036h,02eh,036h,041h,036h,054h,036h,067h,036h,07ah,036h,08dh,036h	; 3544  .6.6.6A6T6g6z6.6
	defb 0a0h,036h,0b3h,036h,078h,035h,081h,035h,08ah,035h,093h,035h,09ch,035h,0a5h,035h	; 3554  .6.6x5.5.5.5.5.5
	defb 0aeh,035h,0b7h,035h,0c0h,035h,0c9h,035h,0d2h,035h,0dbh,035h,0e4h,035h,0edh,035h	; 3564  .5.5.5.5.5.5.5.5
	defb 0f6h,035h,0ffh,035h,000h,001h,002h,003h,004h,005h,006h,007h,008h,008h,007h,006h	; 3574  .5.5............
	defb 005h,006h,007h,005h,006h,007h,008h,008h,008h,000h,000h,000h,000h,000h,000h,006h	; 3584  ................
	defb 005h,004h,003h,002h,006h,007h,008h,004h,008h,008h,008h,007h,007h,007h,006h,006h	; 3594  ................
	defb 006h,005h,006h,003h,002h,001h,008h,007h,006h,005h,005h,008h,007h,004h,005h,006h	; 35a4  ................
	defb 007h,003h,004h,008h,008h,008h,000h,000h,000h,000h,000h,000h,008h,008h,008h,000h	; 35b4  ................
	defb 000h,000h,000h,000h,000h,008h,008h,008h,000h,000h,000h,000h,000h,000h,008h,008h	; 35c4  ................
	defb 008h,000h,000h,000h,000h,000h,000h,008h,008h,008h,000h,000h,000h,000h,000h,000h	; 35d4  ................
	defb 008h,008h,008h,000h,000h,000h,000h,000h,000h,008h,008h,008h,000h,000h,000h,000h	; 35e4  ................
	defb 000h,000h,008h,008h,008h,000h,000h,000h,000h,000h,000h,008h,008h,008h,000h,000h	; 35f4  ................
	defb 000h,000h,000h,000h,000h,014h,001h,000h,005h,001h,000h,00ah,002h,000h,014h,001h	; 3604  ................
	defb 000h,00ah,001h,000h,00ah,002h,0ffh,001h,014h,001h,001h,005h,001h,001h,00ah,002h	; 3614  ................
	defb 001h,014h,001h,001h,00ah,001h,001h,00ah,002h,0ffh,002h,014h,001h,002h,005h,001h	; 3624  ................
	defb 002h,00ah,002h,002h,014h,001h,002h,00ah,001h,002h,00ah,002h,0ffh,003h,014h,001h	; 3634  ................
	defb 003h,005h,001h,003h,00ah,002h,003h,014h,001h,003h,00ah,001h,003h,00ah,002h,0ffh	; 3644  ................
	defb 004h,014h,001h,004h,005h,001h,004h,00ah,002h,004h,014h,001h,004h,00ah,001h,004h	; 3654  ................
	defb 00ah,002h,0ffh,005h,014h,001h,005h,005h,001h,005h,00ah,002h,005h,014h,001h,005h	; 3664  ................
	defb 00ah,001h,005h,00ah,002h,0ffh,006h,014h,001h,006h,005h,001h,006h,00ah,002h,006h	; 3674  ................
	defb 014h,001h,006h,00ah,001h,006h,00ah,002h,0ffh,007h,014h,001h,007h,005h,001h,007h	; 3684  ................
	defb 00ah,002h,007h,014h,001h,007h,00ah,001h,007h,00ah,002h,0ffh,008h,014h,001h,008h	; 3694  ................
	defb 005h,001h,008h,00ah,002h,008h,014h,001h,008h,00ah,001h,008h,00ah,002h,0ffh,000h	; 36a4  ................
	defb 000h,000h,0ffh,032h,007h,000h,054h,007h,000h,02ch,007h,000h,00eh,007h,000h,036h	; 36b4  ...2..T..,.....6
	defb 006h,000h,052h,007h,000h,050h,007h,000h,0ffh,03ch,008h,000h,054h,008h,000h,054h	; 36c4  ..R..P...<..T..T
	defb 008h,000h,00eh,008h,000h,036h,008h,000h,052h,008h,000h,050h,008h,000h,0ffh,03ch	; 36d4  .....6..R..P...<
	defb 007h,001h,054h,007h,000h,054h,005h,000h,00eh,006h,000h,036h,006h,001h,052h,006h	; 36e4  ..T..T.....6..R.
	defb 001h,050h,006h,000h,0ffh,03ch,005h,001h,054h,006h,001h,054h,005h,000h,00eh,005h	; 36f4  .P...<..T..T....
	defb 000h,036h,005h,000h,052h,008h,001h,050h,008h,001h,0ffh,03ch,005h,000h,054h,005h	; 3704  .6..R..P...<..T.
	defb 000h,054h,007h,001h,00eh,006h,001h,036h,007h,000h,052h,005h,000h,050h,005h,001h	; 3714  .T.....6..R..P..
	defb 0ffh,03ch,006h,000h,054h,006h,000h,054h,007h,000h,00eh,007h,001h,036h,005h,001h	; 3724  .<..T..T.....6..
	defb 052h,005h,001h,014h,006h,001h,0ffh,03ch,006h,000h,054h,005h,000h,054h,005h,000h	; 3734  R......<..T..T..
	defb 00eh,007h,001h,036h,007h,001h,052h,007h,001h,014h,006h,001h,0ffh,03ch,006h,001h	; 3744  ...6..R......<..
	defb 054h,007h,001h,054h,006h,001h,00eh,007h,000h,036h,006h,000h,052h,007h,001h,050h	; 3754  T..T.....6..R..P
	defb 005h,001h,0ffh,03ch,006h,000h,054h,006h,001h,054h,006h,000h,00eh,007h,001h,036h	; 3764  ...<..T..T.....6
	defb 007h,001h,050h,005h,001h,014h,005h,001h,0ffh,01eh,080h,000h,01eh,080h,000h,01eh	; 3774  ..P.............
	defb 080h,000h,01eh,006h,000h,01eh,006h,000h,03ch,007h,000h,054h,080h,000h,054h,080h	; 3784  ........<..T..T.
	defb 000h,00eh,080h,000h,014h,008h,000h,0ffh,0ach,037h,0b4h,037h,0bch,037h,0c4h,037h	; 3794  .........7.7.7.7
	defb 0cch,037h,0d4h,037h,0dch,037h,0e4h,037h,000h,002h,003h,010h,001h,001h,000h,001h	; 37a4  .7.7.7.7........
	defb 000h,000h,001h,010h,002h,001h,000h,001h,000h,000h,004h,015h,003h,001h,000h,001h	; 37b4  ................
	defb 000h,002h,003h,015h,004h,001h,000h,001h,001h,002h,001h,020h,005h,001h,000h,001h	; 37c4  ........... ....
	defb 001h,000h,001h,020h,006h,001h,000h,001h,000h,000h,001h,020h,007h,001h,000h,001h	; 37d4  ... ....... ....
	defb 001h,000h,001h,020h,008h,001h,000h,001h,0f2h,037h,002h,038h,012h,038h,026h,038h	; 37e4  ... .....7.8.8&8
	defb 026h,038h,02ah,038h,02ch,038h,02ch,038h,03ch,038h,03ch,038h,03ch,038h,02ch,038h	; 37f4  &8*8,8,8<8<8<8,8
	defb 02ah,038h,02eh,038h,042h,038h,042h,038h,042h,038h,042h,038h,042h,038h,03ah,038h	; 3804  *8.8B8B8B8B8B8:8
	defb 042h,038h,04ah,038h,052h,038h,05ah,038h,052h,038h,05ah,038h,052h,038h,000h,024h	; 3814  B8J8R8Z8R8Z8R8.$
	defb 000h,024h,000h,024h,000h,024h,000h,023h,000h,023h,000h,023h,000h,023h,000h,023h	; 3824  .$.$.$.#.#.#.#.#
	defb 000h,023h,000h,022h,000h,022h,000h,021h,000h,021h,000h,020h,000h,020h,000h,019h	; 3834  .#.".".!.!. . ..
	defb 000h,019h,000h,019h,000h,019h,000h,018h,000h,018h,000h,018h,000h,018h,000h,017h	; 3844  ................
	defb 000h,017h,000h,017h,000h,017h,000h,016h,000h,016h,000h,016h,000h,016h,000h,016h	; 3854  ................
	defb 000h,016h,000h,016h,000h,016h,000h,014h,000h,014h,000h,014h,000h,014h,000h,012h	; 3864  ................
	defb 000h,012h,000h,012h,000h,012h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h	; 3874  ................
	defb 000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h	; 3884  ................
	defb 000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,0f4h,000h	; 3894  ................
	defb 0f8h,000h,0e1h,000h,0e2h,000h,0a0h,0c7h,0c0h,0c7h,053h,03ah,053h,03ah,053h,03ah	; 38a4  ..........S:S:S:
	defb 053h,03ah,053h,03ah,053h,03ah,053h,03ah,053h,03ah,00bh,03ch,03dh,03ch,06fh,03ch	; 38b4  S:S:S:S:S:.<=<o<
	defb 00bh,03ch,00bh,03ch,03dh,03ch,06fh,03ch,03dh,03ch,067h,040h,067h,040h,067h,040h	; 38c4  .<.<=<o<=<g@g@g@
	defb 067h,040h,067h,040h,067h,040h,067h,040h,067h,040h,026h,000h,002h,004h,005h,001h	; 38d4  g@g@g@g@g@&.....
	defb 003h,027h,006h,008h,00ah,00bh,00ch,007h,009h,027h,00dh,00fh,011h,012h,013h,00eh	; 38e4  .'.......'......
	defb 010h,026h,014h,016h,018h,019h,015h,017h,027h,01ah,01ch,01eh,01fh,020h,01bh,01dh	; 38f4  .&......'.... ..
	defb 027h,021h,023h,025h,026h,027h,022h,024h,026h,028h,029h,02ah,02bh,028h,029h,026h	; 3904  '!#%&'"$&()*+()&
	defb 02ch,02dh,02eh,02fh,02ch,02dh,026h,030h,031h,032h,033h,030h,031h,026h,034h,036h	; 3914  ,-./,-&012301&46
	defb 037h,038h,035h,036h,026h,039h,03bh,03ch,03dh,03ah,03bh,025h,03eh,0ffh,03fh,03eh	; 3924  7856&9.<=:.%>.?>
	defb 0ffh,026h,040h,041h,042h,043h,040h,041h,026h,044h,045h,046h,047h,044h,045h,026h	; 3934  .&@ABC@A&DEFGDE&
	defb 048h,049h,04ah,04bh,048h,049h,026h,04ch,04dh,04eh,04fh,04ch,04dh,022h,050h,051h	; 3944  HIJKHI&LMNOLM"PQ
	defb 022h,052h,053h,022h,054h,055h,022h,056h,057h,022h,058h,059h,026h,000h,002h,004h	; 3954  "RS"TU"VW"XY&...
	defb 005h,001h,003h,027h,006h,008h,00ah,00bh,00ch,007h,009h,027h,00dh,00fh,011h,012h	; 3964  ...'.......'....
	defb 013h,00eh,010h,026h,014h,016h,018h,019h,015h,017h,027h,01ah,01ch,01eh,01fh,020h	; 3974  ...&......'....
	defb 01bh,01dh,027h,021h,023h,025h,026h,027h,022h,024h,026h,028h,029h,02ah,02bh,028h	; 3984  ..'!#%&'"$&()*+(
	defb 029h,026h,02ch,02dh,02eh,02fh,02ch,02dh,026h,030h,031h,032h,033h,030h,031h,026h	; 3994  )&,-./,-&012301&
	defb 034h,036h,037h,038h,035h,036h,026h,039h,03bh,03ch,03dh,03ah,03bh,026h,000h,002h	; 39a4  467856&9.<=:.&..
	defb 004h,005h,001h,003h,027h,006h,008h,00ah,00bh,00ch,007h,009h,027h,00dh,00fh,011h	; 39b4  ....'.......'...
	defb 012h,013h,00eh,010h,026h,014h,016h,018h,019h,015h,017h,027h,01ah,01ch,01eh,01fh	; 39c4  ....&......'....
	defb 020h,01bh,01dh,027h,021h,023h,025h,026h,027h,022h,024h,026h,028h,029h,02ah,02bh	; 39d4   ..'!#%&'"$&()*+
	defb 028h,029h,026h,02ch,02dh,02eh,02fh,02ch,02dh,026h,030h,031h,032h,033h,030h,031h	; 39e4  ()&,-./,-&012301
	defb 026h,034h,036h,037h,038h,035h,036h,026h,039h,03bh,03ch,03dh,03ah,03bh,026h,000h	; 39f4  &467856&9.<=:.&.
	defb 002h,004h,005h,001h,003h,027h,006h,008h,00ah,00bh,00ch,007h,009h,027h,00dh,00fh	; 3a04  .....'.......'..
	defb 011h,012h,013h,00eh,010h,026h,014h,016h,018h,019h,015h,017h,027h,01ah,01ch,01eh	; 3a14  .....&......'...
	defb 01fh,020h,01bh,01dh,027h,021h,023h,025h,026h,027h,022h,024h,026h,028h,029h,02ah	; 3a24  . ..'!#%&'"$&()*
	defb 02bh,028h,029h,026h,02ch,02dh,02eh,02fh,02ch,02dh,026h,030h,031h,032h,033h,030h	; 3a34  +()&,-./,-&01230
	defb 031h,026h,034h,036h,037h,038h,035h,036h,026h,039h,03bh,03ch,03dh,03ah,03bh,0deh	; 3a44  1&467856&9.<=:..
	defb 038h,0e5h,038h,0edh,038h,0e5h,038h,0edh,038h,0f5h,038h,0fch,038h,004h,039h,0fch	; 3a54  8.8.8.8.8.8.8.9.
	defb 038h,004h,039h,00ch,039h,013h,039h,01ah,039h,021h,039h,028h,039h,02fh,039h,035h	; 3a64  8.9.9.9.9!9(9/95
	defb 039h,03ch,039h,043h,039h,04ah,039h,051h,039h,054h,039h,057h,039h,05ah,039h,05dh	; 3a74  9<9C9J9Q9T9W9Z9]
	defb 039h,060h,039h,067h,039h,06fh,039h,067h,039h,06fh,039h,077h,039h,07eh,039h,086h	; 3a84  9`9g9o9g9o9w9~9.
	defb 039h,07eh,039h,086h,039h,08eh,039h,095h,039h,09ch,039h,0a3h,039h,0aah,039h,02fh	; 3a94  9~9.9.9.9.9.9.9/
	defb 039h,035h,039h,03ch,039h,043h,039h,04ah,039h,051h,039h,054h,039h,057h,039h,05ah	; 3aa4  959<9C9J9Q9T9W9Z
	defb 039h,05dh,039h,0b1h,039h,0b8h,039h,0c0h,039h,0b8h,039h,0c0h,039h,0c8h,039h,0cfh	; 3ab4  9]9.9.9.9.9.9.9.
	defb 039h,0d7h,039h,0cfh,039h,0d7h,039h,0dfh,039h,0e6h,039h,0edh,039h,0f4h,039h,0fbh	; 3ac4  9.9.9.9.9.9.9.9.
	defb 039h,02fh,039h,035h,039h,03ch,039h,043h,039h,04ah,039h,051h,039h,054h,039h,057h	; 3ad4  9/959<9C9J9Q9T9W
	defb 039h,05ah,039h,05dh,039h,002h,03ah,009h,03ah,011h,03ah,009h,03ah,011h,03ah,019h	; 3ae4  9Z9]9.:.:.:.:.:.
	defb 03ah,020h,03ah,028h,03ah,020h,03ah,028h,03ah,030h,03ah,037h,03ah,03eh,03ah,045h	; 3af4  : :(: :(:0:7:>:E
	defb 03ah,04ch,03ah,02fh,039h,035h,039h,03ch,039h,043h,039h,04ah,039h,051h,039h,054h	; 3b04  :L:/959<9C9J9Q9T
	defb 039h,057h,039h,05ah,039h,05dh,039h,024h,000h,001h,002h,003h,025h,000h,088h,004h	; 3b14  9W9Z9]9$....%...
	defb 005h,006h,024h,007h,009h,00bh,00bh,025h,000h,001h,00ch,00dh,00eh,024h,00fh,011h	; 3b24  ..$....%.....$..
	defb 013h,013h,024h,014h,016h,018h,019h,024h,01ah,016h,01ch,01dh,023h,01eh,0ffh,020h	; 3b34  ..$....$....#..
	defb 024h,021h,023h,025h,026h,024h,027h,023h,029h,02ah,022h,02bh,02ch,022h,02dh,02eh	; 3b44  $!#%&$'#)*"+,"-.
	defb 022h,02fh,02eh,024h,000h,001h,030h,031h,025h,000h,088h,032h,033h,034h,024h,035h	; 3b54  "/.$..01%..234$5
	defb 037h,039h,039h,025h,000h,001h,03ah,03bh,03ch,024h,03dh,03fh,041h,041h,024h,042h	; 3b64  799%..:.<$=?AA$B
	defb 044h,046h,047h,024h,048h,044h,04ah,04bh,023h,04ch,0ffh,04eh,024h,04fh,051h,053h	; 3b74  DFG$HDJK#L.N$OQS
	defb 054h,024h,055h,051h,057h,058h,022h,02bh,059h,022h,02dh,05ah,022h,02fh,05ah,024h	; 3b84  T$UQWX"+Y"-Z"/Z$
	defb 000h,001h,05bh,05ch,025h,000h,088h,05dh,05eh,05fh,024h,060h,062h,064h,064h,025h	; 3b94  ..[\%..]^_$`bdd%
	defb 000h,001h,065h,066h,067h,024h,068h,06ah,06ch,06ch,024h,06dh,06fh,071h,072h,024h	; 3ba4  ..efg$hjll$moqr$
	defb 073h,06fh,075h,076h,023h,077h,0ffh,079h,024h,07ah,07ch,07eh,07fh,024h,080h,07ch	; 3bb4  souv#w.y$z|~.$.|
	defb 082h,083h,022h,084h,085h,022h,086h,087h,022h,086h,087h,024h,000h,000h,002h,003h	; 3bc4  .."..".."..$....
	defb 025h,000h,000h,004h,005h,006h,024h,007h,009h,00bh,00bh,025h,000h,001h,00ch,00dh	; 3bd4  %.....$....%....
	defb 00eh,024h,00fh,011h,013h,013h,024h,014h,016h,018h,019h,024h,01ah,016h,01ch,01dh	; 3be4  .$....$....$....
	defb 023h,01eh,0ffh,020h,024h,021h,023h,025h,026h,024h,027h,023h,029h,02ah,022h,02bh	; 3bf4  #.. $!#%&$'#)*"+
	defb 0ffh,022h,02dh,0ffh,022h,02fh,0ffh,01bh,03bh,020h,03bh,020h,03bh,020h,03bh,020h	; 3c04  ."-."/... . . .
	defb 03bh,026h,03bh,02bh,03bh,02bh,03bh,02bh,03bh,02bh,03bh,031h,03bh,036h,03bh,036h	; 3c14  .&.+.+.+.+.1.6.6
	defb 03bh,03bh,03bh,03bh,03bh,040h,03bh,044h,03bh,044h,03bh,049h,03bh,049h,03bh,04eh	; 3c24  .....@.D.D.I.I.N
	defb 03bh,051h,03bh,051h,03bh,054h,03bh,054h,03bh,057h,03bh,05ch,03bh,05ch,03bh,05ch	; 3c34  .Q.Q.T.T.W.\.\.\
	defb 03bh,05ch,03bh,062h,03bh,067h,03bh,067h,03bh,067h,03bh,067h,03bh,06dh,03bh,072h	; 3c44  .\.b.g.g.g.g.m.r
	defb 03bh,072h,03bh,077h,03bh,077h,03bh,07ch,03bh,080h,03bh,080h,03bh,085h,03bh,085h	; 3c54  .r.w.w.|........
	defb 03bh,08ah,03bh,08dh,03bh,08dh,03bh,090h,03bh,090h,03bh,093h,03bh,098h,03bh,098h	; 3c64  ................
	defb 03bh,098h,03bh,098h,03bh,09eh,03bh,0a3h,03bh,0a3h,03bh,0a3h,03bh,0a3h,03bh,0a9h	; 3c74  ................
	defb 03bh,0aeh,03bh,0aeh,03bh,0b3h,03bh,0b3h,03bh,0b8h,03bh,0bch,03bh,0bch,03bh,0c1h	; 3c84  ................
	defb 03bh,0c1h,03bh,0c6h,03bh,0c9h,03bh,0c9h,03bh,0cch,03bh,0cch,03bh,0cfh,03bh,0d4h	; 3c94  ................
	defb 03bh,0d4h,03bh,0d4h,03bh,0d4h,03bh,0dah,03bh,0dfh,03bh,0dfh,03bh,0dfh,03bh,0dfh	; 3ca4  ................
	defb 03bh,0e5h,03bh,0eah,03bh,0eah,03bh,0efh,03bh,0efh,03bh,0f4h,03bh,0f8h,03bh,0f8h	; 3cb4  ................
	defb 03bh,0fdh,03bh,0fdh,03bh,002h,03ch,005h,03ch,005h,03ch,008h,03ch,008h,03ch,024h	; 3cc4  ......<.<.<.<.<$
	defb 000h,000h,002h,003h,025h,000h,000h,004h,005h,006h,024h,007h,009h,00bh,00bh,025h	; 3cd4  ....%.....$....%
	defb 000h,001h,00ch,00dh,00eh,024h,00fh,011h,013h,013h,024h,014h,016h,018h,019h,024h	; 3ce4  .....$....$....$
	defb 01ah,016h,01ch,01dh,023h,01eh,0ffh,020h,024h,021h,023h,025h,026h,024h,027h,023h	; 3cf4  ....#.. $!#%&$'#
	defb 029h,02ah,022h,02bh,0ffh,022h,02dh,0ffh,022h,02fh,0ffh,024h,000h,000h,002h,003h	; 3d04  )*"+."-."/.$....
	defb 025h,000h,000h,004h,005h,006h,024h,007h,009h,00bh,00bh,025h,000h,001h,00ch,00dh	; 3d14  %.....$....%....
	defb 00eh,024h,00fh,011h,013h,013h,024h,014h,016h,018h,019h,024h,01ah,016h,01ch,01dh	; 3d24  .$....$....$....
	defb 023h,01eh,0ffh,020h,024h,021h,023h,025h,026h,024h,027h,023h,029h,02ah,022h,02bh	; 3d34  #.. $!#%&$'#)*"+
	defb 0ffh,022h,02dh,0ffh,022h,02fh,0ffh,024h,000h,000h,002h,003h,025h,000h,000h,004h	; 3d44  ."-."/.$....%...
	defb 005h,006h,024h,007h,009h,00bh,00bh,025h,000h,001h,00ch,00dh,00eh,024h,00fh,011h	; 3d54  ..$....%.....$..
	defb 013h,013h,024h,014h,016h,018h,019h,024h,01ah,016h,01ch,01dh,023h,01eh,0ffh,020h	; 3d64  ..$....$....#..
	defb 024h,021h,023h,025h,026h,024h,027h,023h,029h,02ah,022h,02bh,0ffh,022h,02dh,0ffh	; 3d74  $!#%&$'#)*"+."-.
	defb 022h,02fh,0ffh,024h,000h,000h,002h,003h,025h,000h,000h,004h,005h,006h,024h,007h	; 3d84  "/.$....%.....$.
	defb 009h,00bh,00bh,025h,000h,001h,00ch,00dh,00eh,024h,00fh,011h,013h,013h,024h,014h	; 3d94  ...%.....$....$.
	defb 016h,018h,019h,024h,01ah,016h,01ch,01dh,023h,01eh,0ffh,020h,024h,021h,023h,025h	; 3da4  ...$....#.. $!#%
	defb 026h,024h,027h,023h,029h,02ah,022h,02bh,0ffh,022h,02dh,0ffh,022h,02fh,0ffh,0d3h	; 3db4  &$'#)*"+."-."/..
	defb 03ch,0d8h,03ch,0d8h,03ch,0d8h,03ch,0d8h,03ch,0deh,03ch,0e3h,03ch,0e3h,03ch,0e3h	; 3dc4  <.<.<.<.<.<.<.<.
	defb 03ch,0e3h,03ch,0e9h,03ch,0eeh,03ch,0eeh,03ch,0f3h,03ch,0f3h,03ch,0f8h,03ch,0fch	; 3dd4  <.<.<.<.<.<.<.<.
	defb 03ch,0fch,03ch,001h,03dh,001h,03dh,006h,03dh,009h,03dh,009h,03dh,00ch,03dh,00ch	; 3de4  <.<.=.=.=.=.=.=.
	defb 03dh,00fh,03dh,014h,03dh,014h,03dh,014h,03dh,014h,03dh,01ah,03dh,01fh,03dh,01fh	; 3df4  =.=.=.=.=.=.=.=.
	defb 03dh,01fh,03dh,01fh,03dh,025h,03dh,02ah,03dh,02ah,03dh,02fh,03dh,02fh,03dh,034h	; 3e04  =.=.=%=*=*=/=/=4
	defb 03dh,038h,03dh,038h,03dh,03dh,03dh,03dh,03dh,042h,03dh,045h,03dh,045h,03dh,048h	; 3e14  =8=8=====B=E=E=H
	defb 03dh,048h,03dh,04bh,03dh,050h,03dh,050h,03dh,050h,03dh,050h,03dh,056h,03dh,05bh	; 3e24  =H=K=P=P=P=P=V=[
	defb 03dh,05bh,03dh,05bh,03dh,05bh,03dh,061h,03dh,066h,03dh,066h,03dh,06bh,03dh,06bh	; 3e34  =[=[=[=a=f=f=k=k
	defb 03dh,070h,03dh,074h,03dh,074h,03dh,079h,03dh,079h,03dh,07eh,03dh,081h,03dh,081h	; 3e44  =p=t=t=y=y=~=.=.
	defb 03dh,084h,03dh,084h,03dh,087h,03dh,08ch,03dh,08ch,03dh,08ch,03dh,08ch,03dh,092h	; 3e54  =.=.=.=.=.=.=.=.
	defb 03dh,097h,03dh,097h,03dh,097h,03dh,097h,03dh,09dh,03dh,0a2h,03dh,0a2h,03dh,0a7h	; 3e64  =.=.=.=.=.=.=.=.
	defb 03dh,0a7h,03dh,0ach,03dh,0b0h,03dh,0b0h,03dh,0b5h,03dh,0b5h,03dh,0bah,03dh,0bdh	; 3e74  =.=.=.=.=.=.=.=.
	defb 03dh,0bdh,03dh,0c0h,03dh,0c0h,03dh,004h,0f0h,0ech,0f0h,004h,0efh,0f5h,0eeh,0fbh	; 3e84  =.=.=.=.........
	defb 005h,0f1h,0e9h,0f0h,008h,0eeh,0f1h,0eeh,001h,0efh,0f8h,005h,0f1h,007h,0f0h,0e8h	; 3e94  ................
	defb 0eeh,0ffh,0eeh,0efh,0efh,0f8h,004h,0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,000h,005h	; 3ea4  ................
	defb 0f1h,0edh,0f1h,005h,0f0h,0f0h,0f0h,000h,0f0h,0f8h,005h,0f1h,003h,0f1h,0ebh,0f0h	; 3eb4  ................
	defb 000h,0f0h,0f0h,0f0h,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h	; 3ec4  ................
	defb 0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h	; 3ed4  ................
	defb 004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h	; 3ee4  ................
	defb 0f1h,0f0h,003h,0f1h,0f8h,0f1h,0f8h,0f1h,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h	; 3ef4  ................
	defb 0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,004h,0f1h,0f0h,0f1h,000h	; 3f04  ................
	defb 0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,002h,0f1h,0f8h	; 3f14  ................
	defb 0f1h,0f8h,004h,0f0h,0ech,0f0h,004h,0efh,0f5h,0eeh,0fbh,005h,0f1h,0e9h,0f0h,008h	; 3f24  ................
	defb 0eeh,0f1h,0eeh,001h,0efh,0f8h,005h,0f1h,007h,0f0h,0e8h,0eeh,0ffh,0eeh,0efh,0efh	; 3f34  ................
	defb 0f8h,004h,0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,000h,005h,0f1h,0edh,0f1h,005h,0f0h	; 3f44  ................
	defb 0f0h,0f0h,000h,0f0h,0f8h,005h,0f1h,003h,0f1h,0ebh,0f0h,000h,0f0h,0f0h,0f0h,0f8h	; 3f54  ................
	defb 004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h	; 3f64  ................
	defb 0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,004h,0f1h,0f0h,0f1h,000h	; 3f74  ................
	defb 0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,004h,0f0h,0ech	; 3f84  ................
	defb 0f0h,004h,0efh,0f5h,0eeh,0fbh,005h,0f1h,0e9h,0f0h,008h,0eeh,0f1h,0eeh,001h,0efh	; 3f94  ................
	defb 0f8h,005h,0f1h,007h,0f0h,0e8h,0eeh,0ffh,0eeh,0efh,0efh,0f8h,004h,0f0h,0f0h,0f0h	; 3fa4  ................
	defb 000h,0f0h,0f0h,0f0h,000h,005h,0f1h,0edh,0f1h,005h,0f0h,0f0h,0f0h,000h,0f0h,0f8h	; 3fb4  ................
	defb 005h,0f1h,003h,0f1h,0ebh,0f0h,000h,0f0h,0f0h,0f0h,0f8h,004h,0f1h,0f0h,0f1h,000h	; 3fc4  ................
	defb 0f1h,0f0h,0f1h,000h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h	; 3fd4  ................
	defb 0f1h,0f0h,0f1h,000h,0f1h,0f0h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h	; 3fe4  ................
	defb 0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,004h,0f0h,0ech,0f0h	; 3ff4  ............
