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
	ld a,(0c00fh)		;0200
	call 0807eh		;0203   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0206..0x0216  (16 bytes)
DATA_0206:
	defb 016h,002h,02ah,002h,02fh,002h,049h,002h,024h,003h,028h,003h,043h,003h,056h,003h	; 0206  ..*./.I.$.(.C.V.

; ======================================================================
; CODIGO 0x0216..0x0300  (234 bytes)
; ======================================================================


L_0216:
	call L_1CB1		;0216
	call L_1EFD		;0219
	call 0489fh		;021c   ; -> demo1b L_489F
	call L_04D5		;021f
	call 06808h		;0222   ; -> demo1b L_6808
	call 0813fh		;0225   ; -> carg1 enciende_sprites
	jr L_0244		;0228
L_022A:
	call 08685h		;022a   ; -> carg1 modo_carretera
	jr L_0244		;022d
L_022F:
	xor a			;022f
	ld (0c02bh),a		;0230
	ld (0c02ch),a		;0233
	ld (0c043h),a		;0236
	call 07108h		;0239   ; -> demo1b L_7108
	ld a,001h		;023c
	ld (0c042h),a		;023e
	call 08112h		;0241   ; -> carg1 enciende_pantalla
L_0244:
	ld hl,0c00fh		;0244
	inc (hl)			;0247
	ret			;0248
L_0249:
	call 07140h		;0249   ; -> demo1b L_7140
	ld a,(0c009h)		;024c
	bit 4,a		;024f
	jp nz,L_02E5		;0251
	call L_02A9		;0254
	ret c			;0257
	ld a,(0c420h)		;0258
	cp 002h		;025b
	jp z,L_02E5		;025d
	ld a,(0c009h)		;0260
	bit 3,a		;0263
	jp nz,L_0312		;0265
	ld a,(0c020h)		;0268
	and a			;026b
	jp nz,L_0312		;026c
	call L_145D		;026f
	call L_2E6A		;0272
	call L_1006		;0275
	call mira_c043		;0278
	call 069a4h		;027b   ; -> demo1b L_69A4
	call L_15DD		;027e
	call L_16AE		;0281
	call rota_lineas		;0284
	call L_144C		;0287
	call L_21B0		;028a
	call 04d71h		;028d   ; -> demo1b L_4D71
	call L_21D2		;0290
	call 04fbah		;0293   ; -> demo1b L_4FBA
	call marcadores		;0296
	call L_0524		;0299
	call 04f73h		;029c   ; -> demo1b rival_cerca
	call 04dd0h		;029f   ; -> demo1b linea_salida
	call 0680dh		;02a2   ; -> demo1b L_680D
	call 04355h		;02a5   ; -> demo1b L_4355
	ret			;02a8
L_02A9:
	ld hl,0c00dh		;02a9
	ld a,(0c009h)		;02ac
	rra			;02af
	jr c,L_02B7		;02b0
	ld a,(hl)			;02b2
	and a			;02b3
	ret z			;02b4
	scf			;02b5
	ret			;02b6
L_02B7:
	ld a,(hl)			;02b7
	and a			;02b8
	jr z,L_02CE		;02b9
	ld a,(0c19bh)		;02bb
	ld (0c19ah),a		;02be
	xor a			;02c1
	ld (hl),a			;02c2
	inc a			;02c3
	ld (0c042h),a		;02c4
	ld a,080h		;02c7
	call 09003h		;02c9   ; -> son1 entrada_pide
	xor a			;02cc
	ret			;02cd
L_02CE:
	ld a,(0c19ah)		;02ce
	ld (0c19bh),a		;02d1
	ld a,003h		;02d4
	ld (0c19ah),a		;02d6
	xor a			;02d9
	ld (0c042h),a		;02da
	inc (hl)			;02dd
	ld a,002h		;02de
	call 09003h		;02e0   ; -> son1 entrada_pide
	scf			;02e3
	ret			;02e4
L_02E5:
	xor a			;02e5   ; todo a 0
	ld (0c010h),a		;02e6   ; 0xC010 = 0: el cargador da la carrera por acabada
	ld (0c00fh),a		;02e9   ; el paso
	ld (0c001h),a		;02ec   ; el paso del cargador
	ld (0c042h),a		;02ef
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
	ld hl,0c039h		;0330
	inc (hl)			;0333
	ld a,(hl)			;0334
	cp 003h		;0335
	jr c,L_033B		;0337
	ld (hl),000h		;0339
L_033B:
	xor a			;033b
	ld (0c00fh),a		;033c
	ld (0c018h),a		;033f
	ret			;0342
L_0343:
	xor a			;0343
	ld (0c042h),a		;0344
	call L_1F25		;0347
	call L_04EA		;034a
	call L_3356		;034d
	call L_19FD		;0350
	jp L_0244		;0353
L_0356:
	call 08685h		;0356   ; -> carg1 modo_carretera
	call 08112h		;0359   ; -> carg1 enciende_pantalla
	ld a,003h		;035c
	ld (0c00fh),a		;035e
	xor a			;0361
	ld (0c020h),a		;0362
	inc a			;0365
	ld (0c042h),a		;0366
	ret			;0369
L_036A:
	call L_0374		;036a
	call L_0381		;036d
	call 089f7h		;0370   ; -> carg1 lee_demo
	ret			;0373
L_0374:
	ld hl,00397h		;0374
	call L_157D		;0377
	ld hl,0039dh		;037a
	call L_157D		;037d
	ret			;0380
L_0381:
	ld a,(0c40ah)		;0381
	ld hl,003a3h		;0384
	call 0806bh		;0387   ; -> carg1 palabra_tabla
	push hl			;038a
	call L_157D		;038b
	pop hl			;038e
	ld de,00006h		;038f
	add hl,de			;0392
	call L_157D		;0393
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
	jp L_048F		;03ba

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03bd..0x03c9  (12 bytes)
DATA_03BD:
	defb 050h,001h,000h,000h,000h,0feh,070h,001h,060h,000h,000h,0ffh	; 03bd  P.....p.`...

; ======================================================================
; CODIGO 0x03c9..0x03cf  (6 bytes)
; ======================================================================


L_03C9:
	ld hl,003cfh		;03c9
	jp L_048F		;03cc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03cf..0x03db  (12 bytes)
DATA_03CF:
	defb 050h,001h,000h,000h,002h,0feh,070h,001h,080h,000h,002h,0ffh	; 03cf  P.....p.....

; ======================================================================
; CODIGO 0x03db..0x03ea  (15 bytes)
; ======================================================================


L_03DB:
	ld hl,003eah		;03db
	call L_0444		;03de
	ld hl,003efh		;03e1
	call 00000h		;03e4   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	jp L_0420		;03e7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03ea..0x03f4  (10 bytes)
DATA_03EA:
	defb 050h,001h,000h,000h,002h,060h,001h,000h,080h,002h	; 03ea  P....`....

; ======================================================================
; CODIGO 0x03f4..0x0400  (12 bytes)
; ======================================================================


L_03F4:
	ld hl,00400h		;03f4
	call L_0444		;03f7
	ld hl,00405h		;03fa
	jp L_0444		;03fd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0400..0x040a  (10 bytes)
DATA_0400:
	defb 050h,001h,000h,000h,002h,060h,001h,000h,080h,002h	; 0400  P....`....

; ======================================================================
; CODIGO 0x040a..0x0416  (12 bytes)
; ======================================================================


L_040A:
	ld hl,00416h		;040a
	call L_0444		;040d
	ld hl,0041bh		;0410
	jp L_0444		;0413

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0416..0x0420  (10 bytes)
DATA_0416:
	defb 050h,001h,000h,000h,002h,060h,001h,000h,080h,002h	; 0416  P....`....

; ======================================================================
; CODIGO 0x0420..0x0514  (244 bytes)
; ======================================================================


L_0420:
	ld a,(0c339h)		;0420
	add a,a			;0423
	add a,a			;0424
	ld b,a			;0425
	ld a,(0c33ah)		;0426
	add a,b			;0429
	add a,a			;042a
	ld hl,00210h		;042b
	call 08074h		;042e   ; -> carg1 suma_hl
	ex de,hl			;0431
	call 08996h		;0432   ; -> carg1 lee_d000_2
	ld hl,0d000h		;0435
	ld de,00080h		;0438
	ld bc,05018h		;043b
	ld a,002h		;043e
	call 08312h		;0440   ; -> carg1 manda_bytes
	ret			;0443
L_0444:
	ld e,(hl)			;0444
	inc hl			;0445
	ld d,(hl)			;0446
	inc hl			;0447
	push hl			;0448
	ld hl,01000h		;0449
	call 08913h		;044c   ; -> carg1 lee_4000
	pop hl			;044f
	call L_0457		;0450
	call 089f7h		;0453   ; -> carg1 lee_demo
	ret			;0456
L_0457:
	ld e,(hl)			;0457
	inc hl			;0458
	ld d,(hl)			;0459
	inc hl			;045a
	ld a,(hl)			;045b
	ld hl,04000h		;045c
	call L_047E		;045f
	ex de,hl			;0462
	ld bc,04000h		;0463
	add hl,bc			;0466
	ex de,hl			;0467
	call L_047E		;0468
	ex de,hl			;046b
	ld bc,0c040h		;046c
	add hl,bc			;046f
	ex de,hl			;0470
	call L_047E		;0471
	ex de,hl			;0474
	ld bc,00140h		;0475
	add hl,bc			;0478
	ex de,hl			;0479
	call L_047E		;047a
	ret			;047d
L_047E:
	push af			;047e
	push de			;047f
	push hl			;0480
	ld bc,04040h		;0481
	call 08312h		;0484   ; -> carg1 manda_bytes
	pop hl			;0487
	ld a,h			;0488
	add a,080h		;0489
	ld h,a			;048b
	pop de			;048c
	pop af			;048d
	ret			;048e
L_048F:
	ld e,(hl)			;048f
	inc hl			;0490
	ld d,(hl)			;0491
	inc hl			;0492
	push hl			;0493
	ld hl,02000h		;0494
	call 08913h		;0497   ; -> carg1 lee_4000
	pop hl			;049a
	push hl			;049b
	call L_04AC		;049c
	pop hl			;049f
	inc hl			;04a0
	inc hl			;04a1
	inc hl			;04a2
	ld a,(hl)			;04a3
	inc hl			;04a4
	inc a			;04a5
	jr nz,L_048F		;04a6
	call 089f7h		;04a8   ; -> carg1 lee_demo
	ret			;04ab
L_04AC:
	ld e,(hl)			;04ac
	inc hl			;04ad
	ld d,(hl)			;04ae
	inc hl			;04af
	ld a,(hl)			;04b0
	ld hl,04000h		;04b1
	ld b,008h		;04b4
L_04B6:
	push bc			;04b6
	push af			;04b7
	push hl			;04b8
	push de			;04b9
	ld bc,04040h		;04ba
	call 08312h		;04bd   ; -> carg1 manda_bytes
	pop de			;04c0
	ld a,d			;04c1
	add a,040h		;04c2
	ld d,a			;04c4
	jr nc,L_04CB		;04c5
	ld a,e			;04c7
	add a,040h		;04c8
	ld e,a			;04ca
L_04CB:
	pop hl			;04cb
	ld a,h			;04cc
	add a,008h		;04cd
	ld h,a			;04cf
	pop af			;04d0
	pop bc			;04d1
	djnz L_04B6		;04d2
	ret			;04d4
L_04D5:
	xor a			;04d5
	ld (0c514h),a		;04d6
	ld (0c515h),a		;04d9
	inc a			;04dc
	ld (0c518h),a		;04dd
	ld (0c51ah),a		;04e0
	ld (0c084h),a		;04e3
	call L_04FE		;04e6
	ret			;04e9
L_04EA:
	xor a			;04ea
	ld (0c519h),a		;04eb
	ld (0c512h),a		;04ee
	ld (0c550h),a		;04f1
	ld (0c590h),a		;04f4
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
	ld (0c103h),a		;0510
	ret			;0513

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0514..0x0524  (16 bytes)
DATA_0514:
	defb 001h,001h,000h,000h,002h,001h,000h,000h,003h,001h,000h,000h,004h,001h,000h,000h	; 0514  ................

; ======================================================================
; CODIGO 0x0524..0x082d  (777 bytes)
; ======================================================================


L_0524:
	ld a,(0c047h)		;0524
	and a			;0527
	ret z			;0528
	cp 003h		;0529
	ret z			;052b
	ld a,(0c02ch)		;052c
	and a			;052f
	ret z			;0530
	ld a,(0c420h)		;0531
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
	ret			;054c
L_054D:
	call L_0557		;054d
	call cada_16		;0550
	call L_05B0		;0553
	ret			;0556
L_0557:
	ld a,(0c039h)		;0557
	ld hl,03558h		;055a
	call 0806bh		;055d   ; -> carg1 palabra_tabla
	ld a,(0c101h)		;0560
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
	and 00fh		;0574
	ret nz			;0576
	ld hl,0c518h		;0577   ; la cuenta
	dec (hl)			;057a   ; - 1
	ret nz			;057b   ; aun no
	call L_0588		;057c   ; la terna siguiente
	ld hl,0c517h		;057f   ; a 0xC517-0xC519
	ld (hl),c			;0582
	inc l			;0583
	ld (hl),b			;0584
	inc l			;0585
	ld (hl),e			;0586
	ret			;0587
L_0588:
	ld hl,03544h		;0588
	ld a,(0c516h)		;058b
	call 0806bh		;058e   ; -> carg1 palabra_tabla
	ld de,0c515h		;0591
	ld a,(de)			;0594
	inc a			;0595
	ld (de),a			;0596
	dec a			;0597
	ld b,a			;0598
	add a,a			;0599
	add a,b			;059a
	call 08074h		;059b   ; -> carg1 suma_hl
	ld c,(hl)			;059e
	inc hl			;059f
	ld b,(hl)			;05a0
	inc hl			;05a1
	ld e,(hl)			;05a2
	inc hl			;05a3
	ld a,(hl)			;05a4
	cp 0ffh		;05a5
	ret nz			;05a7
	xor a			;05a8
	ld (0c515h),a		;05a9
	ld (0c514h),a		;05ac
	ret			;05af
L_05B0:
	ld hl,0c51ah		;05b0   ; la cuenta
	dec (hl)			;05b3
	jr nz,L_05CC		;05b4
	call L_05CE		;05b6   ; la terna siguiente
	ld hl,0c51ah		;05b9   ; a 0xC51A-0xC51C
	ld (hl),c			;05bc
	inc l			;05bd
	ld (hl),b			;05be
	inc l			;05bf
	ld (hl),e			;05c0
	call L_0602		;05c1   ; hay sitio para otro rival?
	ret c			;05c4   ; no
	exx			;05c5
	ld hl,0c512h		;05c6   ; 0xC512 + 1: uno mas
	inc (hl)			;05c9
	exx			;05ca
	ret			;05cb
L_05CC:
	scf			;05cc
	ret			;05cd
L_05CE:
	ld a,(0c103h)		;05ce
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
	ld a,(de)			;05e6
	inc a			;05e7   ; ...y la siguiente
	ld (de),a			;05e8
	dec a			;05e9
	ld b,a			;05ea   ; x 3
	add a,a			;05eb
	add a,b			;05ec
	call 08074h		;05ed   ; -> carg1 suma_hl
	ld c,(hl)			;05f0   ; C
	inc hl			;05f1
	ld b,(hl)			;05f2   ; B
	inc hl			;05f3
	ld e,(hl)			;05f4   ; E
	inc hl			;05f5
	ld a,(hl)			;05f6   ; detras, 0xFF?
	cp 0ffh		;05f7
	jr z,L_05FC		;05f9
	ret			;05fb
L_05FC:
	ld a,000h		;05fc
	ld (0c514h),a		;05fe
	ret			;0601
L_0602:
	ld hl,0c519h		;0602   ; el maximo
	ld a,(0c512h)		;0605   ; los que hay
	cp (hl)			;0608   ; ya estan todos
	jr nc,L_0623		;0609
	ld hl,0c52bh		;060b
	ld a,001h		;060e
	add a,(hl)			;0610
	ld (hl),a			;0611
	jr nc,L_0616		;0612
	inc l			;0614
	inc (hl)			;0615
L_0616:
	ld hl,0c550h		;0616   ; el primero libre?
	ld a,(hl)			;0619
	and a			;061a
	ret z			;061b
	ld a,040h		;061c   ; el segundo (0x40 mas alla)
	add a,l			;061e
	ld l,a			;061f
	ld a,(hl)			;0620
	and a			;0621
	ret z			;0622
L_0623:
	ccf			;0623
	ret			;0624
L_0625:
	call nuevo_rival		;0625   ; el rival a 0 con su tipo
	call calcula_c521		;0628   ; 0xC521
	ld a,(0c51ch)		;062b   ; 0xC51C?
	and a			;062e
	jr nz,L_0648		;062f
	ld a,(0c51bh)		;0631   ; el tipo 0x80?
	cp 080h		;0634
	jr z,L_0654		;0636
	call L_074F		;0638
	call mira_c114		;063b
	call pon_15		;063e
	call L_079C		;0641
	call L_07E8		;0644
	ret			;0647
L_0648:
	call L_06EA		;0648
	jr nz,L_0691		;064b
	call L_0682		;064d
	jr c,L_06C7		;0650
	jr L_0691		;0652
L_0654:
	call L_06EA		;0654
	jr nz,L_0691		;0657
	ld a,(0c103h)		;0659
	cp 001h		;065c
	jr z,L_0665		;065e
	call L_0673		;0660
	jr nc,L_06C2		;0663
L_0665:
	ld a,(0c103h)		;0665
	cp 005h		;0668
	jr z,L_0691		;066a
	call L_0682		;066c
	jr c,L_06C7		;066f
	jr L_0691		;0671
L_0673:
	call entrada_ant		;0673
	ld a,(0c525h)		;0676
	and a			;0679
	jr z,L_06E8		;067a
	call L_074F		;067c
	jp mira_c114		;067f
L_0682:
	call L_06A3		;0682
	ld a,(0c525h)		;0685
	and a			;0688
	jr nz,L_06E7		;0689
	call L_074F		;068b   ; la velocidad
	jp mira_c114		;068e
L_0691:
	xor a			;0691
	ld (hl),a			;0692
	ld hl,0c512h		;0693
	dec (hl)			;0696
	ld (0c524h),a		;0697
	ret			;069a
entrada_ant:		; la entrada (0xC53B - 1) mod 4
	ld a,(0c53bh)		;069b
	dec a			;069e
	and 003h		;069f
	jr L_06A8		;06a1
L_06A3:
	ld a,(0c53bh)		;06a3
	and 003h		;06a6
L_06A8:
	exx			;06a8
	ld (0c526h),a		;06a9
	ld hl,0c53dh		;06ac   ; las entradas
	add a,a			;06af   ; x 4
	add a,a			;06b0
	ld e,a			;06b1
	ld d,000h		;06b2
	add hl,de			;06b4
	ld b,(hl)			;06b5   ; el primer byte
	inc hl			;06b6
	ld a,(hl)			;06b7   ; el segundo: la marca
	ld (0c525h),a		;06b8
	ld a,b			;06bb
	exx			;06bc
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
	call L_079C		;06cd
	call L_07E8		;06d0
	call L_06F5		;06d3
	ret			;06d6
L_06D7:
	ld a,(0c53bh)		;06d7
	dec a			;06da
	ld (0c53bh),a		;06db
	ret			;06de
L_06DF:
	ld a,(0c53bh)		;06df
	inc a			;06e2
	ld (0c53bh),a		;06e3
	ret			;06e6
L_06E7:
	scf			;06e7
L_06E8:
	ccf			;06e8
	ret			;06e9
L_06EA:
	ld a,(0c524h)		;06ea
	and a			;06ed
	ret nz			;06ee
	ld a,001h		;06ef
	ld (0c524h),a		;06f1
	ret			;06f4
L_06F5:
	ld de,00023h		;06f5
	add hl,de			;06f8
	ld a,(0c526h)		;06f9
	inc a			;06fc
	ld (hl),a			;06fd
	inc l			;06fe
	ld a,(0c525h)		;06ff
	ld (hl),a			;0702
	inc l			;0703
	ld a,(0c523h)		;0704
	ld (hl),a			;0707
	ret			;0708
nuevo_rival:		; borra los 64 bytes del rival HL, pone en +0 el tipo (0xC51B) y 0xFF en +0x23 y +0x2D
	push hl			;0709   ; el rival
	xor a			;070a   ; 64 bytes a 0
	ld (hl),a			;070b
	ld e,l			;070c   ; DE = HL + 1
	ld d,h			;070d
	ld bc,0003fh		;070e   ; 63 bytes mas
	inc e			;0711
	ldir		;0712
	pop hl			;0714
	ld a,(0c51bh)		;0715   ; +0 = 0xC51B
	ld (hl),a			;0718
	push hl			;0719
	ld de,00023h		;071a   ; +0x23...
	add hl,de			;071d
	ld c,0ffh		;071e   ; ...= 0xFF
	ld (hl),c			;0720
	ld de,0000ah		;0721   ; +0x2D = 0xFF
	add hl,de			;0724
	ld (hl),c			;0725   ; +0x2D
	pop hl			;0726
	ret			;0727
calcula_c521:		; 0xC521 = 0 si 0xC51D y 0xC51E (5 bits) son 0; 1 si solo 0xC51E; 2 si 0xC51D; 0xC520 = 0
	ld de,00000h		;0728
	ld a,(0c51dh)		;072b   ; 0xC51D...
	and 01fh		;072e
	ld b,a			;0730
	ld a,(0c51eh)		;0731   ; ...y 0xC51E
	and 01fh		;0734
	ld c,a			;0736
	add a,b			;0737
	and a			;0738
	jr z,L_0744		;0739   ; los dos 0: 0
	inc d			;073b   ; 2...
	inc d			;073c
	ld a,b			;073d
	ld e,b			;073e
	and a			;073f
	jr nz,L_0744		;0740   ; ...si 0xC51D no es 0
	ld e,c			;0742
	dec d			;0743   ; ...1 si no
L_0744:
	ld a,d			;0744
	ld (0c521h),a		;0745   ; 0xC521
	ld e,000h		;0748
	ld a,e			;074a
	ld (0c520h),a		;074b   ; 0xC520 = 0
	ret			;074e
L_074F:
	push hl			;074f
	ld de,00013h		;0750
	add hl,de			;0753
	push hl			;0754
	ld hl,037ech		;0755
	ld a,(0c521h)		;0758
	call 0806bh		;075b   ; -> carg1 palabra_tabla
	ld a,(0c51bh)		;075e
	dec a			;0761
	call 0806bh		;0762   ; -> carg1 palabra_tabla
	ld a,(0c520h)		;0765
	call 0806bh		;0768   ; -> carg1 palabra_tabla
	ex de,hl			;076b
	pop hl			;076c
	ld (hl),e			;076d
	inc l			;076e
	ld (hl),d			;076f
	pop hl			;0770
	ret			;0771
mira_c114:		; 0xC523 = 0 si 0xC114 < DE (la posicion que dejo pon_13), 1 si no
	push hl			;0772
	ld hl,(0c114h)		;0773   ; 0xC114
	call compara		;0776
	ld a,000h		;0779
	jr c,L_077E		;077b
	inc a			;077d
L_077E:
	ld (0c523h),a		;077e
	pop hl			;0781
	ret			;0782
pon_15:		; en el rival HL, +0x15..+0x18 = 4 bytes de 0xC535 (con 0xC523) o de 0xC110
	push hl			;0783
	ld de,00015h		;0784   ; +0x15
	add hl,de			;0787
	ex de,hl			;0788
	ld a,(0c523h)		;0789   ; 0xC523?
	and a			;078c
	ld hl,0c535h		;078d
	jr nz,L_0795		;0790
	ld hl,0c110h		;0792
L_0795:
	ld bc,00004h		;0795   ; 4 bytes
	ldir		;0798
	pop hl			;079a
	ret			;079b
L_079C:
	push hl			;079c
	ld de,0001ah		;079d
	add hl,de			;07a0
	ld a,(0c523h)		;07a1
	and a			;07a4
	jr nz,L_07B3		;07a5
	ld a,(0c115h)		;07a7
	cp 010h		;07aa
	jr c,L_07B3		;07ac
	call L_07CB		;07ae
	jr c,L_07E4		;07b1
L_07B3:
	ld a,(0c502h)		;07b3
	ld de,00080h		;07b6
	and 0f0h		;07b9
	jr nz,L_07C0		;07bb
	ld de,0ff80h		;07bd
L_07C0:
	ld (hl),e			;07c0   ; +0x1A
	inc l			;07c1
	ld (hl),d			;07c2   ; +0x1B
	inc l			;07c3
	ld a,(0c101h)		;07c4   ; las vueltas que quedan
	inc l			;07c7
	ld (hl),a			;07c8   ; +0x1D
	pop hl			;07c9
	ret			;07ca
L_07CB:
	ld a,(0c51dh)		;07cb
	and 0dfh		;07ce
	ret z			;07d0
	rla			;07d1
	jr c,prueba_c502b		;07d2
	ld a,(0c502h)		;07d4
	and 003h		;07d7
	ret z			;07d9
	scf			;07da
	ret			;07db
prueba_c502b:		; 0xC502 bits 6-7
	ld a,(0c502h)		;07dc   ; 0xC502 bits 6-7
	and 0c0h		;07df
	ret z			;07e1   ; sin ellos: sin acarreo
	scf			;07e2   ; acarreo
	ret			;07e3
L_07E4:
	pop hl			;07e4
	jp L_0691		;07e5
L_07E8:
	ld a,(hl)			;07e8   ; el tipo
	dec a			;07e9
	ld de,0000ah		;07ea   ; +0x0A
	add hl,de			;07ed
	push hl			;07ee
	ld hl,0379ch		;07ef
	call 0806bh		;07f2   ; -> carg1 palabra_tabla
	pop de			;07f5
	ld bc,00008h		;07f6   ; 8 bytes
	ldir		;07f9
	ex de,hl			;07fb
	ret			;07fc
L_07FD:
	ld hl,(0c110h)		;07fd   ; copia de 0xC110...
	ld (0c535h),hl		;0800
	ld hl,(0c112h)		;0803   ; ...y 0xC112
	ld (0c537h),hl		;0806
	ld a,000h		;0809   ; A = 0...
	call mira_pista_hl		;080b
	ld (0c51dh),a		;080e   ; ...0xC51D
	ld a,003h		;0811   ; A = 3...
	call mira_pista_hl		;0813
	ld (0c51eh),a		;0816   ; ...0xC51E
	ld a,00dh		;0819
	call 08074h		;081b   ; -> carg1 suma_hl
	call dentro		;081e
	ld a,000h		;0821
	jr c,L_0826		;0823
	inc a			;0825
L_0826:
	ld (0c533h),a		;0826
	ld (0c537h),hl		;0829
	ret			;082c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x082d..0x0831  (4 bytes)
DATA_082D:
	defb 0c9h,0edh,05fh,0c9h	; 082d

; ======================================================================
; CODIGO 0x0831..0x08bc  (139 bytes)
; ======================================================================


L_0831:
	ld ix,0c550h		;0831
	call L_0840		;0835
	ld ix,0c590h		;0838
	call L_0840		;083c
	ret			;083f
L_0840:
	inc (ix+028h)		;0840   ; + 1 cada cuadro
	ld a,(ix+000h)		;0843   ; activo?
	and a			;0846
	ret z			;0847
	call pon_29		;0848
	ld a,006h		;084b
	call mira_pista_rival		;084d
	ld (ix+008h),a		;0850
	ld b,a			;0853
	ld a,000h		;0854
	call mira_pista_rival		;0856
	ld (ix+02ch),a		;0859
	call L_0889		;085c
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
	call L_0E56		;087c   ; los empujones
	call L_0F94		;087f   ; lo de su tipo
	call L_11EC		;0882   ; se ve?
	call L_133A		;0885   ; adelanta o le adelantan
	ret			;0888
L_0889:
	ld (0c51eh),a		;0889
	ld a,b			;088c
	ld (0c51dh),a		;088d
	ex af,af'			;0890
	call calcula_c521		;0891
	ld a,(0c521h)		;0894
	ld (ix+030h),a		;0897
	ld a,(0c520h)		;089a
	ld (ix+031h),a		;089d
	ex af,af'			;08a0
	ret			;08a1
baja_0d:		; +0x0D - 1 sin bajar de 1 (Z cuando ya era 1)
	ld a,(ix+00dh)		;08a2   ; +0x0D
	dec a			;08a5   ; - 1
	ret z			;08a6   ; a 1 se queda
	ld (ix+00dh),a		;08a7
	ret			;08aa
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
	ret			;091e
L_091F:
	call L_0A73		;091f
	ret z			;0922
	ld a,(ix+001h)		;0923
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
	call mira_pista_rival		;0959
	and 0c0h		;095c   ; libre?
	ret nz			;095e
	call L_09E7		;095f   ; al otro lado
	jr L_09BF		;0962
L_0964:
	call mueve		;0964
	ret nc			;0967
	jr L_09BF		;0968
L_096A:
	call L_09C3		;096a
	jr L_09BF		;096d
paso_c68:		; 0x0A57 y, sin el bit 5 de 0x0A79 (A = 2), paso siguiente
	call frena_y_mueve		;096f   ; frena y vuelve
	ld a,002h		;0972   ; la columna 2
	call mira_pista_rival		;0974
	and 020h		;0977   ; bit 5?
	ret nz			;0979
	jr L_09BF		;097a
paso_fin:		; 0x0A4D y, con el bit 5 de 0x0A79 (A = 0), se acaba la maniobra
	call mueve2		;097c   ; hacia el lado
	ld a,000h		;097f   ; la columna 0
	call mira_pista_rival		;0981
	and 020h		;0984   ; bit 5?
	ret z			;0986
	jr L_09B4		;0987
paso_c82:		; con +0x23 >= 0x58 se acaba; si no, paso siguiente
	ld a,(ix+023h)		;0989
	cp 058h		;098c
	jp nc,L_09B4		;098e
	jp L_09BF		;0991
L_0994:
	call bit_azar		;0994
	ld (ix+006h),a		;0997
	jp L_09BF		;099a
L_099D:
	call mueve		;099d
	ret nc			;09a0
	jp L_09B4		;09a1
L_09A4:
	ld a,(0c502h)		;09a4
	ld (ix+006h),a		;09a7
	jp L_09BF		;09aa
L_09AD:
	call mueve		;09ad
	ret nc			;09b0
	jp L_09B4		;09b1
L_09B4:
	xor a			;09b4   ; todo a 0
	ld (ix+001h),a		;09b5   ; el paso
	ld (ix+002h),a		;09b8   ; la maniobra
	ld (ix+006h),a		;09bb   ; el lado objetivo
	ret			;09be
L_09BF:
	inc (ix+001h)		;09bf
	ret			;09c2
L_09C3:
	ld bc,0030ch		;09c3   ; B = 0x03, C = 0x0C
	ld d,007h		;09c6
	ld a,(ix+008h)		;09c8   ; +8
	rla			;09cb
	jr c,$+6		;09cc
	ld bc,0c030h		;09ce   ; B = 0xC0, C = 0x30
	ld d,0e0h		;09d1
	ld a,(ix+023h)		;09d3   ; +0x23
	cp 058h		;09d6
	jr c,L_09E2		;09d8
	ld a,(0c502h)		;09da   ; 0xC502
	and d			;09dd
	and a			;09de
	jr z,L_09E2		;09df
	ld b,c			;09e1
L_09E2:
	ld a,b			;09e2
	ld (ix+006h),a		;09e3
	ret			;09e6
L_09E7:
	ld bc,0c030h		;09e7   ; B = 0xC0, C = 0x30
	ld d,0e0h		;09ea
	ld a,(ix+008h)		;09ec   ; +8
	rla			;09ef
	jr c,$+6		;09f0
	ld bc,0030ch		;09f2   ; B = 0x03, C = 0x0C
	ld d,007h		;09f5
	ld a,(ix+023h)		;09f7   ; +0x23
	cp 058h		;09fa
	jr c,L_0A06		;09fc
	ld a,(0c502h)		;09fe   ; 0xC502
	and d			;0a01
	and a			;0a02
	jr z,L_0A06		;0a03
	ld b,c			;0a05   ; el segundo
L_0A06:
	ld a,b			;0a06
	ld (ix+006h),a		;0a07
	ret			;0a0a
mueve:		; si +6 y +7 no tienen bits en comun, +9 += +0x0C (o -, segun cual es mayor) y sin acarreo; si los tienen, frena +9 (0x0A27)
	ld a,(ix+006h)		;0a0b   ; el objetivo
	ld b,a			;0a0e
	and (ix+007h)		;0a0f   ; ya alli?
	jr nz,frena_9		;0a12
acelera_9:		; +9 += +0x0C (o -= si +6 < +7)
	ld a,b			;0a14
	cp (ix+007h)		;0a15   ; +6 < +7?
	ld a,(ix+00ch)		;0a18   ; el paso
	jr c,L_0A1F		;0a1b
	neg		;0a1d
L_0A1F:
	add a,(ix+009h)		;0a1f   ; + +9
	ld (ix+009h),a		;0a22
	or a			;0a25
	ret			;0a26
frena_9:		; +9 hacia 0 en +0x0C; a 0, acarreo
	ld a,(ix+009h)		;0a27   ; +9
	ld b,a			;0a2a
	and a			;0a2b
	jr z,L_0A47		;0a2c   ; ya 0
	ld c,000h		;0a2e
	rl b		;0a30   ; el signo
	jr nc,L_0A37		;0a32
	neg		;0a34
	inc c			;0a36
L_0A37:
	sub (ix+00ch)		;0a37   ; menos el paso
	jr c,L_0A47		;0a3a   ; pasa de 0
	srl c		;0a3c   ; el signo otra vez
	jr nc,L_0A42		;0a3e
	neg		;0a40
L_0A42:
	ld (ix+009h),a		;0a42
	or a			;0a45
	ret			;0a46
L_0A47:
	ld (ix+009h),000h		;0a47
	scf			;0a4b
	ret			;0a4c
mueve2:		; si +7 y +6 no tienen bits en comun, acelera_9
	ld a,(ix+007h)		;0a4d   ; la franja de ahora
	ld b,a			;0a50
	and (ix+006h)		;0a51   ; ya en el objetivo?
	ret nz			;0a54
	jr acelera_9		;0a55   ; si no, hacia el
frena_y_mueve:		; frena_9 y acelera_9 hacia +6
	call frena_9		;0a57
	ld a,(ix+006h)		;0a5a
	call acelera_9		;0a5d
	ret			;0a60
bit_azar:		; A = 1 << (R and 7) (0 = +7)
	call L_0B2B		;0a61   ; R
	and 007h		;0a64   ; de 0 a 7
	jr z,L_0A6F		;0a66   ; 0: la franja de ahora
	ld b,a			;0a68
	ld a,001h		;0a69   ; desde 1
L_0A6B:
	rla			;0a6b
	djnz L_0A6B		;0a6c
	ret			;0a6e
L_0A6F:
	ld a,(ix+007h)		;0a6f
	ret			;0a72
L_0A73:
	call L_0B2B		;0a73
	and 001h		;0a76
	ret			;0a78
mira_pista_rival:		; A = byte de la pista en la posicion del rival (+0x29) + la columna A
	exx			;0a79
	call L_0A99		;0a7a   ; la columna
	ld l,(ix+029h)		;0a7d   ; +0x29
	ld h,(ix+02ah)		;0a80
	call L_0AC5		;0a83
	call pista_bits		;0a86
	exx			;0a89
	ret			;0a8a
mira_pista_hl:		; A = byte de la pista en la posicion HL + la columna A
	push hl			;0a8b
	ex de,hl			;0a8c   ; HL = la columna
	call L_0A99		;0a8d   ; columna
	ex de,hl			;0a90
	call L_0AC5		;0a91   ; el byte
	call pista_bits		;0a94   ; sus bits
	pop hl			;0a97
	ret			;0a98
L_0A99:
	ld hl,00ab0h		;0a99
	call 08074h		;0a9c   ; -> carg1 suma_hl
	ld a,(hl)			;0a9f
	ret			;0aa0
pista_bits:		; los 6 bits de abajo del byte de la pista, con el signo de 0x0AB7
	and 03fh		;0aa1   ; 6 bits
	ld c,a			;0aa3
	call pista_signo		;0aa4   ; el signo
	cp c			;0aa7
	jr z,L_0AAC		;0aa8
	neg		;0aaa
L_0AAC:
	and 01fh		;0aac
	or b			;0aae
	ret			;0aaf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0ab0..0x0ab7  (7 bytes)
DATA_0AB0:
	defb 000h,003h,006h,008h,00ah,00ch,00eh	; 0ab0

; ======================================================================
; CODIGO 0x0ab7..0x0cc1  (522 bytes)
; ======================================================================


pista_signo:		; B = 0x20, 0x40 o 0x80 segun A
	ld b,020h		;0ab7   ; 0x20
	and a			;0ab9
	ret z			;0aba   ; A = 0: ya
	sla b		;0abb   ; 0x40
	bit 5,a		;0abd   ; bit 5?
	ret z			;0abf
	or 0e0h		;0ac0   ; negativo...
	sla b		;0ac2   ; ...0x80
	ret			;0ac4
L_0AC5:
	call 08074h		;0ac5   ; -> carg1 suma_hl
	call dentro		;0ac8
	ex de,hl			;0acb
	ld hl,0cc02h		;0acc
	add hl,de			;0acf
	ld a,(hl)			;0ad0
	ret			;0ad1
dentro:		; si HL >= la palabra de 0xCC00 (el largo de la pista), HL - ese largo
	push de			;0ad2
	ld de,(0cc00h)		;0ad3   ; el largo
	call compara		;0ad7   ; por debajo: ya
	jr c,L_0ADF		;0ada
	and a			;0adc
	sbc hl,de		;0add   ; menos el largo
L_0ADF:
	pop de			;0adf
	ret			;0ae0
mira_c502:		; 0xC507 y 0xC502 (0x0AEB)
	call mira_c112		;0ae1
	call lado_c404		;0ae4
	ld (0c502h),a		;0ae7
	ret			;0aea
lado_c404:		; A = un bit segun 0xC404 - 0x80: de 16 en 16 hacia un lado u otro; desde 64, 0x80 o 0x01
	ld c,000h		;0aeb
	ld a,(0c404h)		;0aed   ; 0xC404 - 0x80
	sub 080h		;0af0
	ld d,a			;0af2
	rla			;0af3   ; negativo?
	ld a,d			;0af4
	jr nc,L_0AF9		;0af5
	neg		;0af7
L_0AF9:
	cp 040h		;0af9   ; 64 o mas?
	jr nc,extremo		;0afb
cuenta16:		; cuantas veces 16
	sub 010h		;0afd   ; - 16
	inc c			;0aff   ; una mas
	jr nc,cuenta16		;0b00
	ld b,c			;0b02   ; B = cuantas
	ld a,d			;0b03   ; el lado
	and 080h		;0b04
	jr nz,rota_i		;0b06
	ld a,010h		;0b08   ; desde 0x10
L_0B0A:
	rra			;0b0a
	djnz L_0B0A		;0b0b
	ret			;0b0d
rota_i:		; hacia la izquierda
	ld a,008h		;0b0e
L_0B10:
	rlca			;0b10
	djnz L_0B10		;0b11
	ret			;0b13
extremo:		; 0x80 o 0x01
	ld c,080h		;0b14   ; 0x80...
	ld a,d			;0b16
	and 080h		;0b17   ; ...hacia un lado
	jr nz,L_0B1D		;0b19
	ld c,001h		;0b1b   ; 0x01 hacia el otro
L_0B1D:
	ld a,c			;0b1d
	ret			;0b1e
mira_c112:		; 0xC507 = byte de la pista en 0xC112
	ld a,000h		;0b1f   ; columna 0
	ld hl,(0c112h)		;0b21   ; el tramo del jugador
	call mira_pista_hl		;0b24
	ld (0c507h),a		;0b27   ; 0xC507
	ret			;0b2a
L_0B2B:
	ld a,r		;0b2b
	ret			;0b2d
tope_9:		; +9 entre -16 y 16
	ld a,(ix+009h)		;0b2e   ; lo torcido
	ld b,a			;0b31
	and 080h		;0b32   ; el signo
	ld c,a			;0b34
	ld a,b			;0b35
	jr z,tope16		;0b36
	neg		;0b38   ; sin signo
tope16:		; 16 como mucho
	ld b,010h		;0b3a   ; 16
	cp b			;0b3c
	ret c			;0b3d   ; menos: ya
	ld a,c			;0b3e   ; el signo
	and a			;0b3f
	ld a,b			;0b40
	jr z,L_0B45		;0b41
	neg		;0b43   ; negativo
L_0B45:
	ld (ix+009h),a		;0b45
	ret			;0b48
L_0B49:
	call L_0B71		;0b49
	call L_0B50		;0b4c
	ret			;0b4f
L_0B50:
	ld c,(ix+000h)		;0b50
	dec c			;0b53
	ld a,(ix+00fh)		;0b54
	and a			;0b57
	jr z,L_0B63		;0b58
	ld a,c			;0b5a
	ld hl,0428fh		;0b5b
	call 0806bh		;0b5e   ; -> carg1 palabra_tabla
	jr L_0B6A		;0b61
L_0B63:
	ld a,c			;0b63
	ld hl,0429fh		;0b64
	call 0806bh		;0b67   ; -> carg1 palabra_tabla
L_0B6A:
	ld (ix+010h),l		;0b6a
	ld (ix+011h),h		;0b6d
	ret			;0b70
L_0B71:
	ld a,(ix+033h)		;0b71
	and a			;0b74
	ld a,000h		;0b75
	jr nz,L_0B90		;0b77
mira_objetivo:		; calcula la velocidad objetivo (0x0B94) y +0x0F = 1 si la velocidad (+0x13) no la pasa, 0 si la pasa
	call L_0B94		;0b79   ; el objetivo
	ld e,(ix+013h)		;0b7c   ; la velocidad
	ld d,(ix+014h)		;0b7f
	ld l,(ix+02eh)		;0b82   ; el objetivo
	ld h,(ix+02fh)		;0b85
	call compara		;0b88   ; objetivo < velocidad?
	ld a,000h		;0b8b   ; frenar
	jr c,L_0B90		;0b8d
	inc a			;0b8f   ; acelerar
L_0B90:
	ld (ix+00fh),a		;0b90
	ret			;0b93
L_0B94:
	ld c,(ix+000h)		;0b94
	ld a,(ix+030h)		;0b97
	ld hl,037ech		;0b9a
	call 0806bh		;0b9d   ; -> carg1 palabra_tabla
	ld a,c			;0ba0
	dec a			;0ba1
	call 0806bh		;0ba2   ; -> carg1 palabra_tabla
	call de_31		;0ba5
	add hl,de			;0ba8
	ld e,(hl)			;0ba9
	inc hl			;0baa
	ld d,(hl)			;0bab
	call menos_1000		;0bac
	add hl,de			;0baf
	ld (ix+02eh),l		;0bb0
	ld (ix+02fh),h		;0bb3
	ret			;0bb6
de_31:		; DE = (+0x31) x 256
	ld a,(ix+031h)		;0bb7
	ld d,a			;0bba
	ld e,000h		;0bbb
	ret			;0bbd
menos_1000:		; HL = 0xF000 (- 0x1000) si el bit 0 de +0x3A, 0 si no
	ld hl,00000h		;0bbe   ; 0
	ld a,(ix+03ah)		;0bc1   ; +0x3A
	rra			;0bc4   ; bit 0?
	ret nc			;0bc5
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
	call figura		;0be1
	ret			;0be4
acelera:		; velocidad (+0x13/+0x14) += aceleracion (+0x10/+0x11); si pasa de 0xF000 (por debajo de 0), 0
	ld a,(ix+000h)		;0be5
	ld e,(ix+013h)		;0be8   ; la velocidad
	ld d,(ix+014h)		;0beb
	ld l,(ix+010h)		;0bee   ; la aceleracion
	ld h,(ix+011h)		;0bf1
	add hl,de			;0bf4
	ld de,0f000h		;0bf5   ; 0xF000 o mas...
	call compara		;0bf8
	jr c,L_0C00		;0bfb
	ld hl,00000h		;0bfd   ; ...es negativa: 0
L_0C00:
	ld (ix+013h),l		;0c00
	ld (ix+014h),h		;0c03
	ret			;0c06
velocidad_x2:		; +0x26/+0x27 = velocidad x 2
	ld l,(ix+013h)		;0c07   ; la velocidad
	ld h,(ix+014h)		;0c0a
	add hl,hl			;0c0d   ; x 2
	ld (ix+026h),l		;0c0e
	ld (ix+027h),h		;0c11
	ret			;0c14
L_0C15:
	ld a,(ix+009h)		;0c15   ; lo torcido (+9)...
	call valor_abs		;0c18   ; ...sin signo
	ld b,a			;0c1b
	ld a,05ah		;0c1c   ; 0x5A - |+9|
	sub b			;0c1e
	call L_0CD7		;0c1f   ; el factor de la tabla 0x5335
	ld e,(ix+026h)		;0c22   ; la velocidad x 2
	ld d,(ix+027h)		;0c25   ; x el factor: A:H
	call L_1389		;0c28
	ld c,h			;0c2b   ; el avance en 4 bytes (0, H, A, 0)...
	ld b,a			;0c2c
	ld de,00000h		;0c2d
	ld hl,0cf00h		;0c30
	call guarda4		;0c33
	inc hl			;0c36
	ld c,(ix+015h)		;0c37   ; y la posicion del rival en 0xC5D4
	ld b,(ix+016h)		;0c3a
	ld e,(ix+017h)		;0c3d
	ld d,(ix+018h)		;0c40
	call guarda4		;0c43
	call L_13A9		;0c46   ; sumados
	ld hl,0cf00h		;0c49
	call lee4		;0c4c
	ex de,hl			;0c4f
	call dentro		;0c50   ; da la vuelta a la pista?
	jr c,pon_posicion		;0c53
	dec (ix+01dh)		;0c55   ; una vuelta menos
pon_posicion:		; la posicion nueva en +0x15..+0x18
	ld (ix+015h),c		;0c58   ; +0x15
	ld (ix+016h),b		;0c5b   ; +0x16
	ld (ix+017h),l		;0c5e   ; +0x17
	ld (ix+018h),h		;0c61   ; +0x18
	ret			;0c64
L_0C65:
	ld a,(ix+009h)		;0c65   ; lo torcido
	ld b,a			;0c68
	ex af,af'			;0c69
	ld a,b			;0c6a
	and 080h		;0c6b   ; el signo
	ld a,b			;0c6d
	jr z,L_0C72		;0c6e
	neg		;0c70
L_0C72:
	call L_0CD7		;0c72   ; el factor
	ld e,(ix+026h)		;0c75   ; la velocidad x 2
	ld d,(ix+027h)		;0c78
	call L_1389		;0c7b   ; x la velocidad x 2
	ld l,h			;0c7e   ; A:H en HL
	ld h,a			;0c7f
	ex af,af'			;0c80   ; negativo?
	and 080h		;0c81
	ld b,000h		;0c83
	ex af,af'			;0c85
	call L_0CC0		;0c86   ; (no hace nada)
	ex af,af'			;0c89
	jr z,L_0C91		;0c8a
	ld b,0ffh		;0c8c   ; ...en negativo
	call negativo		;0c8e
L_0C91:
	ld e,(ix+019h)		;0c91
	ld d,(ix+01ah)		;0c94
	ld c,(ix+01bh)		;0c97
	call suma24		;0c9a
	call L_0CAA		;0c9d
	ld (ix+019h),l		;0ca0   ; la posicion lateral nueva
	ld (ix+01ah),h		;0ca3
	ld (ix+01bh),b		;0ca6
	ret			;0ca9
L_0CAA:
	ld a,b			;0caa
	ld de,0b000h		;0cab
	rla			;0cae
	jr c,L_0CB7		;0caf
	call compara		;0cb1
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
	cp 003h		;0ce2
	jr nz,distancia2		;0ce4   ; fuera de BATTLE
	ld a,(0c111h)		;0ce6   ; la posicion del otro (0xC111..)
	ld c,a			;0ce9
	ld de,(0c112h)		;0cea   ; (0xC112)
	ld a,(ix+016h)		;0cee   ; la del rival
	ld l,(ix+017h)		;0cf1
	ld h,(ix+018h)		;0cf4
	sub c			;0cf7   ; la diferencia
	ld c,a			;0cf8
	sbc hl,de		;0cf9   ; la parte alta
	ld b,l			;0cfb   ; B = la baja
	ld a,h			;0cfc
	and a			;0cfd
	jr z,L_0D11		;0cfe   ; menos de 256
	jp p,L_0D0F		;0d00   ; negativa?
	ld de,(0cc00h)		;0d03   ; + el largo de la pista
	add hl,de			;0d07
	ld a,h			;0d08
	and a			;0d09   ; sigue lejos?
	jr nz,L_0D0F		;0d0a
	ld b,l			;0d0c   ; B
	jr L_0D11		;0d0d
L_0D0F:
	ld b,0ffh		;0d0f
L_0D11:
	ld (ix+01fh),c		;0d11
	ld (ix+020h),b		;0d14
	ret			;0d17
distancia2:		; fuera de BATTLE: la posicion del rival (con una vuelta mas si no va en la misma que el jugador) - la del jugador (0xC110..0xC113)
	ld c,(ix+015h)		;0d18   ; la posicion del rival
	ld b,(ix+016h)		;0d1b
	ld e,(ix+017h)		;0d1e
	ld d,(ix+018h)		;0d21
	ld a,(0c101h)		;0d24   ; las vueltas que le quedan al jugador
	cp (ix+01dh)		;0d27   ; las mismas?
	jr z,L_0D31		;0d2a
	ld hl,(0cc00h)		;0d2c   ; si no, + el largo de la pista
	add hl,de			;0d2f
	ex de,hl			;0d30
L_0D31:
	ld hl,0cf00h		;0d31
	call guarda4		;0d34
	ld bc,(0c110h)		;0d37
	ld de,(0c112h)		;0d3b
	ld hl,0cf00h		;0d3f
	call resta4		;0d42
	ld (ix+01fh),b		;0d45
	ld (ix+020h),e		;0d48
	ret			;0d4b
pon_franja:		; +0x21/+0x22 = la posicion lateral y +7 = su franja
	ld l,(ix+01ah)		;0d4c   ; la posicion lateral
	ld h,(ix+01bh)		;0d4f
	ld (ix+021h),l		;0d52   ; a +0x21/+0x22
	ld (ix+022h),h		;0d55
	call franja		;0d58   ; su franja
	ld (ix+007h),c		;0d5b   ; a +7
	ret			;0d5e
franja:		; C = un bit por franja de 0x30 de la posicion lateral HL: hacia un lado 0x08, 0x04, 0x02, 0x01; hacia el otro 0x10, 0x20, 0x40, 0x80
	ld a,h			;0d5f   ; negativa?
	rla			;0d60
	ld a,l			;0d61
	jr nc,L_0D66		;0d62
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
	rla			;0d73
	jr c,bit_arriba		;0d74
	ld c,008h		;0d76   ; positiva: desde 0x08 hacia abajo
	ld a,e			;0d78   ; ninguna: 0x08
	and a			;0d79
	ret z			;0d7a
L_0D7B:
	srl c		;0d7b
	djnz L_0D7B		;0d7d
	ret			;0d7f
bit_arriba:		; negativa: desde 0x10 hacia arriba
	ld c,010h		;0d80
	ld a,e			;0d82
	and a			;0d83
	ret z			;0d84
L_0D85:
	sla c		;0d85
	djnz L_0D85		;0d87
	ret			;0d89
L_0D8A:
	ld a,(ix+023h)		;0d8a   ; la de antes
	ld (ix+02dh),a		;0d8d
	ld e,(ix+01fh)		;0d90   ; la distancia
	ld d,(ix+020h)		;0d93
	ld hl,001f4h		;0d96
	add hl,de			;0d99
	ld b,h			;0d9a
	ld c,l			;0d9b
	ld de,08ca0h		;0d9c
	call L_13BA		;0d9f   ; ...entre eso
	ld a,e			;0da2   ; + 0x38
	add a,038h		;0da3
	exx			;0da5   ; tambien en D de reserva
	ld d,a			;0da6
	exx			;0da7
	ld (ix+023h),a		;0da8
	ret			;0dab
L_0DAC:
	call L_0DF7		;0dac   ; la escala de la linea
	ld l,(ix+021h)		;0daf   ; la posicion lateral
	ld h,(ix+022h)		;0db2
	ld a,h			;0db5   ; el signo
	and 080h		;0db6
	push af			;0db8
	call nz,negativo		;0db9   ; sin signo
	ld c,e			;0dbc   ; C = la escala
	ex de,hl			;0dbd
	call L_1389		;0dbe   ; x la escala
	ld d,a			;0dc1   ; DE = el resultado / 256
	ld e,h			;0dc2
	ld c,075h		;0dc3   ; x 0x75
	call L_1389		;0dc5
	ld l,h			;0dc8   ; / 256
	ld h,000h		;0dc9
	pop af			;0dcb
	call nz,negativo		;0dcc   ; con su signo
	push hl			;0dcf
	ld hl,0d820h		;0dd0   ; la tabla de la carretera (una palabra por linea)
	exx			;0dd3
	ld a,d			;0dd4   ; la linea (de reserva)
	exx			;0dd5
	sub 040h		;0dd6   ; la linea - 0x40
	call 0806bh		;0dd8   ; -> carg1 palabra_tabla
	ld a,h			;0ddb   ; su desplazamiento x 2...
	add hl,hl			;0ddc
	and 080h		;0ddd
	ld l,h			;0ddf
	ld h,000h		;0de0
	jr z,L_0DE6		;0de2   ; ...con signo
	ld h,0ffh		;0de4
L_0DE6:
	pop de			;0de6
	add hl,de			;0de7
	ld de,00080h		;0de8
	add hl,de			;0deb
	ld (ix+024h),l		;0dec   ; la x de pantalla
	ld (ix+025h),h		;0def
	xor a			;0df2
	ld (0c506h),a		;0df3
	ret			;0df6
L_0DF7:
	exx			;0df7   ; la linea
	ld a,d			;0df8
	exx			;0df9
	sub 040h		;0dfa   ; - 0x40
	ld b,a			;0dfc   ; B = la fila de la tabla
	ld a,(0c190h)		;0dfd   ; 0xC190
	and a			;0e00
	jr z,L_0E1B		;0e01
	cp 00fh		;0e03   ; 14 o menos?
	jr nc,L_0E1B		;0e05
	ld d,a			;0e07   ; D = 0xC190
	dec a			;0e08
	ld hl,00e3bh		;0e09   ; hasta que linea
	call 08074h		;0e0c   ; -> carg1 suma_hl
	ld c,(hl)			;0e0f   ; la ultima linea
	inc c			;0e10
	call L_0E24		;0e11   ; la tabla
	ld a,b			;0e14
	cp c			;0e15   ; por debajo?
	jr nc,L_0E1B		;0e16
	ld b,a			;0e18
	jr L_0E1E		;0e19   ; su escala
L_0E1B:
	ld hl,0418ah		;0e1b
L_0E1E:
	ld a,b			;0e1e
	call 08074h		;0e1f   ; -> carg1 suma_hl
	ld e,(hl)			;0e22
	ret			;0e23
L_0E24:
	ld a,d			;0e24
	ld hl,041e6h		;0e25
	cp 003h		;0e28
	ret c			;0e2a
	ld hl,041f2h		;0e2b
	cp 005h		;0e2e
	ret c			;0e30
	ld hl,04207h		;0e31
	cp 008h		;0e34
	ret c			;0e36
	ld hl,0422ah		;0e37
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
	ld h,(ix+018h)		;0e4c
	ld (ix+029h),l		;0e4f   ; a +0x29/+0x2A
	ld (ix+02ah),h		;0e52
	ret			;0e55
L_0E56:
	ld a,(ix+033h)		;0e56
	and a			;0e59
	jr nz,L_0E71		;0e5a
	ld a,(ix+032h)		;0e5c
	and a			;0e5f
	ret z			;0e60
	cp 00ch		;0e61
	jr c,L_0E68		;0e63
	ld (0c52ah),a		;0e65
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


L_0EC1:
	dec (ix+034h)		;0ec1
	ld a,(ix+034h)		;0ec4
	ret nz			;0ec7
	ld (ix+032h),a		;0ec8
	ld (ix+033h),a		;0ecb
	ret			;0ece
L_0ECF:
	ld de,00020h		;0ecf
	jr suma_16		;0ed2
L_0ED4:
	ld de,0ffd0h		;0ed4
suma_16:		; +0x16/+0x17 += DE
	ld l,(ix+016h)		;0ed7   ; la posicion
	ld h,(ix+017h)		;0eda
	add hl,de			;0edd   ; + DE
	ld (ix+016h),l		;0ede
	ld (ix+017h),h		;0ee1
	ret			;0ee4
L_0EE5:
	ld de,00040h		;0ee5
	ld c,020h		;0ee8
	jr L_0EF1		;0eea
L_0EEC:
	ld c,040h		;0eec
	ld de,0ffc0h		;0eee
L_0EF1:
	ld l,(ix+01ah)		;0ef1   ; el lado
	ld h,(ix+01bh)		;0ef4
	add hl,de			;0ef7   ; + DE
	ld (ix+01ah),l		;0ef8
	ld (ix+01bh),h		;0efb
	ld a,(ix+004h)		;0efe   ; la figura...
	or c			;0f01   ; ...con el bit de C
	ld (ix+004h),a		;0f02
	ret			;0f05
figura:		; +4 = el tamano segun la linea (0x0F17) + el giro (0x0F4E)
	call tamano		;0f06
	ld (ix+004h),b		;0f09   ; el tamano
	call L_0F4E		;0f0c   ; el giro
	ld a,(ix+004h)		;0f0f
	add a,c			;0f12
	ld (ix+004h),a		;0f13
	ret			;0f16
tamano:		; B = 0 (linea >= 0x70), 1 (>= 0x60), 2 (>= 0x54), 3 (>= 0x48) o 4: mas pequeno cuanto mas lejos; con 0xC190 entre 4 y 14, solo hasta 2
	ld a,(0c190h)		;0f17   ; 0xC190
	cp 004h		;0f1a
	jr c,tamano5		;0f1c
	cp 00fh		;0f1e
	jr c,tamano3		;0f20
tamano5:		; B de 0 a 4 por la linea
	ld a,(ix+023h)		;0f22   ; la linea de pantalla
	ld b,000h		;0f25
	cp 070h		;0f27   ; muy abajo: 0
	ret nc			;0f29
	ld b,001h		;0f2a
	cp 060h		;0f2c   ; 1
	ret nc			;0f2e
	ld b,002h		;0f2f
	cp 054h		;0f31   ; 2
	ret nc			;0f33
	ld b,003h		;0f34
	cp 048h		;0f36   ; 3
	ret nc			;0f38
	ld b,004h		;0f39   ; 4: el mas pequeno
	ret			;0f3b
tamano3:		; solo 0, 1 o 2
	ld a,(ix+023h)		;0f3c   ; la linea
	ld b,000h		;0f3f
	cp 070h		;0f41   ; 0
	ret nc			;0f43
	ld b,001h		;0f44
	cp 060h		;0f46   ; 1
	ret nc			;0f48
	ld b,002h		;0f49
	cp 054h		;0f4b   ; 2 como mucho
	ret			;0f4d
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
	cp d			;0f6b
	jr nc,L_0F71		;0f6c
	ld b,a			;0f6e
	ld a,d			;0f6f
	ld d,b			;0f70
L_0F71:
	sub d			;0f71
	cp 018h		;0f72   ; menos de 24: de frente
	ret c			;0f74
	set 4,c		;0f75
	ld a,b			;0f77
	rla			;0f78
	ret c			;0f79
	sla c		;0f7a
	ret			;0f7c
giro_curva:		; 0x10 o 0x20 segun el bit 7 de A
	set 4,c		;0f7d   ; 0x10
	rla			;0f7f   ; el bit 7 de A
	ret c			;0f80
	sla c		;0f81   ; 0x20
	ret			;0f83
giro_fuerte:		; con mucha curva (5 bits >= 7), 0x20 mas
	call giro_curva		;0f84   ; hacia un lado
	ld a,b			;0f87   ; cuanta curva
	and 01fh		;0f88
	cp 007h		;0f8a   ; 7 o mas?
	ret c			;0f8c
	ld a,c			;0f8d   ; + 0x20
	add a,010h		;0f8e
	add a,010h		;0f90
	ld c,a			;0f92
	ret			;0f93
L_0F94:
	ld a,(ix+000h)		;0f94
	cp 005h		;0f97
	ret nc			;0f99
	dec a			;0f9a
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
	bit 7,a		;0fac
	jr z,L_0FB2		;0fae
	neg		;0fb0
L_0FB2:
	cp 020h		;0fb2   ; cerca?
	jr c,cerca		;0fb4
	ld a,(ix+038h)		;0fb6   ; lejos: un cuadro mas
	inc a			;0fb9
	cp 010h		;0fba
	jr c,L_0FC5		;0fbc
	xor a			;0fbe   ; 16: se olvida
	ld (ix+039h),a		;0fbf
	ld (ix+03ah),a		;0fc2
L_0FC5:
	ld (ix+038h),a		;0fc5
	ret			;0fc8
cerca:		; un cuadro mas cerca; a 48, +0x3A = 3
	ld a,(ix+039h)		;0fc9   ; la cuenta
	inc a			;0fcc
	cp 030h		;0fcd   ; 48?
	jr c,pon_39		;0fcf
	ld a,003h		;0fd1   ; +0x3A = 3
	ld (ix+03ah),a		;0fd3
	xor a			;0fd6
pon_39:		; +0x39 y +0x38 = 0
	ld (ix+039h),a		;0fd7
	xor a			;0fda
	ld (ix+038h),a		;0fdb
	ret			;0fde
tipo_2:		; +0x3A = 1 (va mas despacio) si hay dos rivales y el otro esta mas arriba en la pantalla
	ld c,000h		;0fdf
	ld a,(0c512h)		;0fe1   ; un solo rival?
	cp 001h		;0fe4
	jr z,L_1000		;0fe6
	ld hl,0c590h		;0fe8   ; el otro
	ld a,(0c550h)		;0feb
	cp 002h		;0fee
	jr nz,L_0FF5		;0ff0
	ld hl,0c550h		;0ff2
L_0FF5:
	ld de,00023h		;0ff5
	add hl,de			;0ff8
	ld a,(hl)			;0ff9   ; su linea
	cp (ix+023h)		;0ffa
	jr nc,L_1000		;0ffd
	inc c			;0fff
L_1000:
	ld (ix+03ah),c		;1000
	ret			;1003
L_1004:
	ret			;1004
L_1005:
	ret			;1005
L_1006:
	ld a,(0c047h)		;1006
	cp 003h		;1009
	jr nz,dibuja_rivales		;100b
	ld a,(0c1e1h)		;100d
	ld hl,(0c1e2h)		;1010
	add a,040h		;1013
	jr nc,L_1018		;1015
	inc hl			;1017
L_1018:
	ld (0c566h),a		;1018
	ld (0c567h),hl		;101b
	ld a,(0c1e4h)		;101e
	sub 080h		;1021
	ld h,000h		;1023
	jr nc,L_1028		;1025
	dec h			;1027
L_1028:
	ld l,a			;1028
	ld e,l			;1029
	ld d,h			;102a
	add hl,hl			;102b
	add hl,de			;102c
	ld (0c571h),hl		;102d
	ld ix,0c550h		;1030
	ld a,(0c104h)		;1034
	ld (ix+000h),a		;1037
	call distancia		;103a
	call L_0D8A		;103d
	call L_0DAC		;1040
	call tamano		;1043
	ld a,(0c1e5h)		;1046
	ld hl,l1057h		;1049
	call 08074h		;104c   ; -> carg1 suma_hl
	ld a,(hl)			;104f
	or b			;1050
	ld (ix+004h),a		;1051
	call L_11EC		;1054
L_1057:
	nop			;1057
	djnz $+34		;1058
	jr nc,$+66		;105a
	jr nc,L_109E		;105c
	jr nc,L_10A0		;105e
dibuja_rivales:		; los dibujos de los dos rivales (0xC505 = 0 y 1)
	ld ix,0c550h		;1060
	ld b,000h		;1064
	call dibuja_rival		;1066
	ld ix,0c590h		;1069
	ld b,001h		;106d
dibuja_rival:		; la figura, su dibujo si ha cambiado y sus sprites
	ld hl,0c505h		;106f   ; 0xC505 = cual
	ld (hl),b			;1072
	call num_figura		;1073
	call cambia_dibujo		;1076
	call pon_sprites		;1079
	ret			;107c
num_figura:		; +5 = la figura de antes; +0x2B = (+4 and 15) x 5 + (+4 / 16): la de ahora
	ld a,(ix+004h)		;107d   ; +4: tamano (bits 0-3) y giro (bits 4-7)
	ld b,a			;1080
	and 00fh		;1081   ; el tamano...
	ld c,a			;1083
	add a,a			;1084   ; ...x 5
	add a,a			;1085
	add a,c			;1086
	ld c,a			;1087
	ld a,b			;1088   ; el giro...
	rra			;1089
	rra			;108a
	rra			;108b
	rra			;108c
	and 00fh		;108d
	add a,c			;108f   ; ...+
	ld c,(ix+02bh)		;1090   ; la de antes
	ld (ix+005h),c		;1093   ; a +5
	ld (ix+02bh),a		;1096   ; la de ahora
	ret			;1099
cambia_dibujo:		; si la figura ha cambiado, pinta sus dos partes (tiras de 64 x 1 y de 32 x 1 de las tablas de su tipo) donde van los dibujos de este rival
	ld a,(ix+000h)		;109a   ; activo?
	and a			;109d
L_109E:
	ret z			;109e
	dec a			;109f   ; el tipo - 1
L_10A0:
	ld c,a			;10a0
	ld a,(ix+005h)		;10a1   ; la de antes
	cp (ix+02bh)		;10a4   ; la misma: nada
	ret z			;10a7
	call L_10DC		;10a8   ; donde (0x48C9[0xC505])
	push hl			;10ab
	ld a,c			;10ac
	call L_10C6		;10ad   ; la lista de la parte grande
	pop de			;10b0
	call L_1133		;10b1   ; tiras de 64 x 1
	ld a,(ix+000h)		;10b4   ; el tipo - 1
	dec a			;10b7
	ld c,a			;10b8
	call L_10E4		;10b9   ; donde la otra (0x48CD[0xC505])
	push hl			;10bc
	ld a,c			;10bd
	call L_10D1		;10be   ; la lista de la parte pequena
	pop de			;10c1
	call L_118E		;10c2   ; tiras de 32 x 1
	ret			;10c5
L_10C6:
	ld hl,038aeh		;10c6
	call L_1103		;10c9
	ld a,(ix+02bh)		;10cc
	jr L_1103		;10cf
L_10D1:
	ld hl,038beh		;10d1
	call L_1103		;10d4
	ld a,(ix+02bh)		;10d7
	jr L_1103		;10da
L_10DC:
	ld a,(0c505h)		;10dc
	ld hl,038a2h		;10df
	jr L_1103		;10e2
L_10E4:
	ld a,(0c505h)		;10e4
	ld hl,038a6h		;10e7
	jr L_1103		;10ea
L_10EC:
	ld a,(ix+000h)		;10ec   ; el tipo
	dec a			;10ef
	ld hl,038ceh		;10f0
	call L_1103		;10f3
	ld a,(ix+02bh)		;10f6   ; la figura
	jr L_1103		;10f9
L_10FB:
	ld a,(0c505h)		;10fb
	ld hl,038aah		;10fe
	jr L_1103		;1101
L_1103:
	add a,a			;1103
	call 08074h		;1104   ; -> carg1 suma_hl
	ld e,(hl)			;1107
	inc hl			;1108
	ld d,(hl)			;1109
	ex de,hl			;110a
	ret			;110b
pon_sprites:		; si se ve (+3), sus sprites: (dy, dx) de la lista + (linea, x) del rival en la tabla de atributos de 4 en 4
	ld a,(ix+000h)		;110c   ; activo?
	and a			;110f
	ret z			;1110
	ld a,(ix+003h)		;1111   ; se ve?
	and a			;1114
	ret z			;1115
	call L_10EC		;1116   ; la lista
	ld b,(hl)			;1119   ; cuantos
	inc hl			;111a
	push hl			;111b
	call L_10FB		;111c   ; la tabla de atributos
	pop de			;111f
sprite_sig:		; uno: Y = dy + linea, X = dx + x
	ld a,(de)			;1120   ; dy
	add a,(ix+023h)		;1121   ; + la linea
	ld (hl),a			;1124   ; Y
	inc hl			;1125
	inc de			;1126
	ld a,(de)			;1127   ; dx
	add a,(ix+024h)		;1128   ; + la x
	ld (hl),a			;112b   ; X
	inc hl			;112c
	inc hl			;112d   ; 4 bytes por sprite
	inc hl			;112e
	inc de			;112f
	djnz sprite_sig		;1130
	ret			;1132
L_1133:
	ld a,(hl)			;1133   ; la cabecera
	rrca			;1134   ; bits 4-7...
	rrca			;1135
	rrca			;1136
	rrca			;1137
	ld c,a			;1138
	and 003h		;1139   ; ...pagina (bits 4-5)
	or 004h		;113b
	ld (0c081h),a		;113d   ; 0xC081 = 4 + pagina
	ld a,c			;1140   ; bits 6-7...
	rrca			;1141
	rrca			;1142
	and 003h		;1143   ; ...la base
	exx			;1145
	ld hl,01186h		;1146   ; la base de origen
	call L_1103		;1149
	ex de,hl			;114c   ; DE = la base
	exx			;114d
	ld a,(hl)			;114e   ; bits 0-3...
	and 00fh		;114f
	ld (0c503h),a		;1151   ; n tiras
	ld b,a			;1154
L_1155:
	inc hl			;1155   ; la siguiente
	push bc			;1156
	push hl			;1157
	push de			;1158
	ld a,(hl)			;1159   ; la fila de origen
	exx			;115a
	call fila_64		;115b   ; la fila de origen
	add hl,de			;115e
	push hl			;115f
	exx			;1160
	ld a,(0c503h)		;1161   ; la de destino: n - las que faltan
	sub b			;1164
	call fila_64		;1165   ; la de destino
	add hl,de			;1168
	ex de,hl			;1169
	pop hl			;116a
	ld a,(0c081h)		;116b   ; las paginas
	ld bc,04001h		;116e   ; 64 x 1
	call 082ceh		;1171   ; -> carg1 copia
	pop de			;1174
	pop hl			;1175
	pop bc			;1176
	djnz L_1155		;1177   ; las n
	ret			;1179
fila_64:		; HL = posicion de la fila A en 64 de ancho
	ld c,a			;117a   ; la fila...
	rrca			;117b   ; ...los bits 0-1 x 64
	rrca			;117c
	and 0c0h		;117d
	ld h,a			;117f
	ld l,c			;1180   ; la fila / 4
	srl l		;1181
	srl l		;1183
	ret			;1185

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
	rrca			;1190
	rrca			;1191
	rrca			;1192
	ld c,a			;1193
	and 003h		;1194   ; ...pagina (bits 4-5)
	or 004h		;1196
	ld (0c081h),a		;1198   ; 0xC081 = 4 + pagina
	ld a,c			;119b   ; bits 6-7...
	rrca			;119c
	rrca			;119d
	and 003h		;119e   ; ...la base
	exx			;11a0
	ld hl,011e4h		;11a1   ; la base de origen
	call L_1103		;11a4
	ex de,hl			;11a7   ; DE = la base
	exx			;11a8
	ld a,(hl)			;11a9   ; bits 0-3...
	and 00fh		;11aa
	ld (0c503h),a		;11ac   ; n tiras
	ld b,a			;11af
L_11B0:
	inc hl			;11b0   ; la siguiente
	push bc			;11b1
	push hl			;11b2
	push de			;11b3
	ld a,(hl)			;11b4   ; la fila de origen
	exx			;11b5   ; la base de origen
	call fila_32		;11b6   ; su posicion
	add hl,de			;11b9   ; + la base
	push hl			;11ba
	exx			;11bb
	ld a,(0c503h)		;11bc   ; la de destino: n - las que faltan
	sub b			;11bf
	call fila_32		;11c0   ; su posicion
	add hl,de			;11c3   ; + la base de destino
	ex de,hl			;11c4
	pop hl			;11c5   ; HL = origen, DE = destino
	ld a,(0c081h)		;11c6   ; las paginas
	ld bc,02001h		;11c9   ; 32 x 1
	call 082ceh		;11cc   ; -> carg1 copia
	pop de			;11cf
	pop hl			;11d0
	pop bc			;11d1
	djnz L_11B0		;11d2   ; las n
	ret			;11d4
fila_32:		; HL = posicion de la fila A en 32 de ancho
	ld l,a			;11d5   ; la fila
	rrca			;11d6   ; los bits 0-2 x 32
	rrca			;11d7
	rrca			;11d8
	and 0e0h		;11d9
	ld h,a			;11db   ; H
	ld a,l			;11dc   ; la fila / 8
	rra			;11dd
	rra			;11de
	rra			;11df
	and 01fh		;11e0
	ld l,a			;11e2   ; L
	ret			;11e3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x11e4..0x11ec  (8 bytes)
DATA_11E4:
	defb 080h,000h,0a0h,000h,0e0h,000h,0a0h,000h	; 11e4  ........

; ======================================================================
; CODIGO 0x11ec..0x1261  (117 bytes)
; ======================================================================


L_11EC:
	ld a,(0c190h)		;11ec   ; 0xC190
	ld d,a			;11ef
	and a			;11f0
	jp z,por_linea		;11f1   ; sin evento: solo la linea
	cp 01fh		;11f4
	jp z,por_linea		;11f6
	cp 00fh		;11f9   ; 15?
	jp z,por_linea		;11fb
	jr c,L_1241		;11fe   ; 1-14
	cp 017h		;1200   ; 23 o mas?
	jr c,L_1206		;1202
	jr L_1217		;1204   ; 23-27
L_1206:
	call por_linea		;1206   ; por la linea
	ret nc			;1209   ; no se ve
	ld a,d			;120a   ; 0xC190 - 16
	sub 010h		;120b
	ld hl,01323h		;120d   ; la tabla de lineas
	call 08074h		;1210   ; -> carg1 suma_hl
	ld a,(hl)			;1213   ; la linea que tapa
	jp L_1287		;1214
L_1217:
	call por_linea		;1217   ; por la linea
	ret nc			;121a   ; no se ve
	ld a,d			;121b   ; 0xC190 - 23
	sub 017h		;121c
	ld hl,0132ah		;121e   ; la tabla de parejas
	add a,a			;1221
	call 08074h		;1222   ; -> carg1 suma_hl
	ld c,(hl)			;1225   ; C
	inc hl			;1226
	ld b,(hl)			;1227   ; B
	ld a,c			;1228
	cp 0ffh		;1229   ; 0xFF: nada
	ret z			;122b
	call L_1287		;122c   ; por encima?
	ret c			;122f
	ld a,b			;1230   ; B contra la linea
	ld e,(ix+023h)		;1231
	cp e			;1234
	jr c,$+86		;1235
	ld a,c			;1237   ; la linea sube C - B
	sub b			;1238
	add a,e			;1239
	ld (ix+023h),a		;123a
	ld a,001h		;123d   ; se ve
	jr $+77		;123f
L_1241:
	ld a,d			;1241   ; 0xC190
	add a,a			;1242
	ld hl,01307h		;1243   ; la tabla de parejas
	call 08074h		;1246   ; -> carg1 suma_hl
	ld c,(hl)			;1249   ; C
	inc hl			;124a
	ld b,(hl)			;124b   ; B
	ld a,c			;124c
	call L_1287		;124d   ; por encima?
	jr c,$+64		;1250
	ld a,001h		;1252   ; se ve
	ld (ix+003h),a		;1254
	ld a,(ix+023h)		;1257   ; la linea...
	ld (0c527h),a		;125a
	ld e,a			;125d
	sub c			;125e   ; - C
	jr $+49		;125f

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
	cp (ix+023h)		;1287
	ret c			;128a
L_128B:
	xor a			;128b
L_128C:
	ld (ix+003h),a		;128c
	ret			;128f
por_linea:		; por la linea: por encima de 0x41 se ha ido por delante; desde 0x80 ha pasado por detras (efecto 0x19); en los dos casos el rival se quita; si no, se ve si su x esta en pantalla
	ld c,001h		;1290   ; C = 1 si la x esta en pantalla
	ld a,(ix+025h)		;1292
	and a			;1295
	jr z,L_1299		;1296
	dec c			;1298
L_1299:
	ld a,(ix+023h)		;1299   ; la linea
	ld b,001h		;129c
	cp 042h		;129e   ; por encima de 0x42?
	jr c,L_12AF		;12a0
	cp 080h		;12a2   ; por debajo de 0x80?
	jr c,L_12AD		;12a4
	ld a,019h		;12a6   ; efecto 0x19 de la musica
	call 09003h		;12a8   ; -> son1 entrada_pide
	jr L_12B5		;12ab
L_12AD:
	jr pon_visible		;12ad
L_12AF:
	cp 041h		;12af
	ld b,000h		;12b1
	jr nc,pon_visible		;12b3
L_12B5:
	ld d,000h		;12b5
	jr c,L_12BA		;12b7
	inc d			;12b9
L_12BA:
	ld a,(ix+000h)		;12ba
	cp 005h		;12bd
	ld a,000h		;12bf
	jr nc,quita2		;12c1
	ld (0c524h),a		;12c3
	call L_12D8		;12c6
quita2:		; tipo = 0 y un rival menos
	xor a			;12c9
	ld (ix+000h),a		;12ca
	ld hl,0c512h		;12cd
	dec (hl)			;12d0
pon_visible:		; +3 = B and C; acarreo si se ve
	ld a,b			;12d1
	and c			;12d2
	ld (ix+003h),a		;12d3
	rra			;12d6
	ret			;12d7
L_12D8:
	ld a,d			;12d8
	and a			;12d9
	jr nz,$+29		;12da
	ld a,(ix+037h)		;12dc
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
	and a			;12fa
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
	dec a			;1302
	ld (0c53bh),a		;1303
	ret			;1306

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
	ret c			;133d
	ld a,(0c402h)		;133e   ; la linea de arriba
	ld d,a			;1341
	ld a,(0c407h)		;1342   ; la de abajo
	ld e,a			;1345
	ld a,(ix+023h)		;1346   ; ahora...
	cp d			;1349
	jr c,L_1356		;134a
	ld a,(ix+02dh)		;134c   ; ...y antes
	cp e			;134f
	ret nc			;1350
	ld a,001h		;1351   ; el jugador adelanta: puesto - 1
	jp 0482dh		;1353   ; -> demo1b L_482D
L_1356:
	ld a,(ix+02dh)		;1356
	cp e			;1359
	ret c			;135a
	xor a			;135b
	jp 0482dh		;135c   ; -> demo1b L_482D
L_135F:
	ld a,(ix+02dh)		;135f   ; sin linea de antes (0xFF)
	add a,001h		;1362
	ret c			;1364
	ld c,000h		;1365   ; C = 0
	ld a,(ix+000h)		;1367   ; el tipo
	and a			;136a
	jr z,L_1371		;136b
	cp 005h		;136d   ; 5 o mas
	ret nc			;136f
	ld c,a			;1370
L_1371:
	ccf			;1371
	ret			;1372
compara:		; compara HL con DE: acarreo si HL < DE, Z si son iguales
	ld a,h			;1373   ; la parte alta
	cp d			;1374
	ret nz			;1375   ; distinta: ya esta
	ld a,l			;1376   ; la baja
	cp e			;1377
	ret			;1378
guarda4:		; (HL..HL+3) = C, B, E, D
	ld (hl),c			;1379   ; C
	inc hl			;137a
	ld (hl),b			;137b   ; B
	inc hl			;137c
	ld (hl),e			;137d   ; E
	inc hl			;137e
	ld (hl),d			;137f   ; D
	ret			;1380
lee4:		; C, B, E, D = (HL..HL+3)
	ld c,(hl)			;1381   ; C
	inc hl			;1382
	ld b,(hl)			;1383   ; B
	inc hl			;1384
	ld e,(hl)			;1385   ; E
	inc hl			;1386
	ld d,(hl)			;1387   ; D
	ret			;1388
L_1389:
	ld hl,00000h		;1389   ; 0
	xor a			;138c
	ld b,a			;138d
mult_bit:		; un bit de C
	inc c			;138e   ; C = 0: acabado
	dec c			;138f
	jr z,L_13A0		;1390
	srl c		;1392   ; el bit de abajo
	jr nc,mult_dobla		;1394
	add hl,de			;1396   ; + DE (y B arriba)
	adc a,b			;1397
mult_dobla:		; DE x 2
	sla e		;1398
	rl d		;139a
	rl b		;139c
	jr mult_bit		;139e
L_13A0:
	ret			;13a0
negativo:		; HL = -HL
	ld a,l			;13a1   ; complemento a 1...
	cpl			;13a2   ; complemento...
	ld l,a			;13a3
	ld a,h			;13a4
	cpl			;13a5
	ld h,a			;13a6
	inc hl			;13a7   ; ...+ 1
	ret			;13a8
L_13A9:
	ld hl,0cf00h		;13a9
	ld de,0cf04h		;13ac
	ld b,004h		;13af
	or a			;13b1
suma4_byte:		; uno con el acarreo
	ld a,(de)			;13b2   ; el sumando
	inc de			;13b3
	adc a,(hl)			;13b4   ; + con acarreo
llena_e0:		; uno
	ld (hl),a			;13b5
	inc hl			;13b6
	djnz suma4_byte		;13b7   ; los 4
	ret			;13b9
L_13BA:
	ld hl,00000h		;13ba
	exx			;13bd
	ld b,010h		;13be   ; 16 bits
div_bit:		; un bit
	exx			;13c0   ; los normales
	sla e		;13c1   ; DE x 2...
	rl d		;13c3
	adc hl,hl		;13c5   ; ...al resto
	sbc hl,bc		;13c7   ; cabe?
	jr c,L_13CE		;13c9   ; no cabe
	inc e			;13cb   ; si: 1
	jr L_13CF		;13cc
L_13CE:
	add hl,bc			;13ce
L_13CF:
	exx			;13cf
	djnz div_bit		;13d0
	exx			;13d2
	ret			;13d3
suma24:		; B:H:L += C:D:E
	ld a,l			;13d4   ; L + E
	add a,e			;13d5
	ld l,a			;13d6
	ld a,h			;13d7   ; H + D + acarreo
	adc a,d			;13d8
	ld h,a			;13d9
	ld a,b			;13da   ; B + C + acarreo
	adc a,c			;13db
	ld b,a			;13dc
	ret			;13dd
resta4:		; C, B, E, D = (HL..HL+3) - C, B, E, D (32 bits)
	ld a,(hl)			;13de   ; byte 0
	sub c			;13df   ; - C
	ld c,a			;13e0
	inc hl			;13e1
	ld a,(hl)			;13e2   ; byte 1, con el acarreo
	sbc a,b			;13e3   ; - B
	ld b,a			;13e4
	inc hl			;13e5
	ld a,(hl)			;13e6   ; byte 2
	sbc a,e			;13e7   ; - E
	ld e,a			;13e8
	inc hl			;13e9
	ld a,(hl)			;13ea   ; byte 3
	sbc a,d			;13eb   ; - D
	ld d,a			;13ec
	ret			;13ed
valor_abs:		; A = |A|; acarreo si era negativo
	ld b,a			;13ee   ; A en B
	rla			;13ef   ; el signo al acarreo
	ld a,b			;13f0
	jr nc,L_13F6		;13f1
	scf			;13f3   ; negativo: acarreo...
	neg		;13f4   ; ...y sin signo
L_13F6:
	ret			;13f6
L_13F7:
	call L_13FE		;13f7
	call L_1417		;13fa
	ret			;13fd
L_13FE:
	ld a,(0c40ah)		;13fe
	ld hl,01424h		;1401
	call 0806bh		;1404   ; -> carg1 palabra_tabla
	call L_155D		;1407
	ld a,(0c40ah)		;140a
	ld hl,0142ch		;140d
	call 0806bh		;1410   ; -> carg1 palabra_tabla
	call L_155D		;1413
	ret			;1416
L_1417:
	ld hl,01440h		;1417
	call L_155D		;141a
	ld hl,01446h		;141d
	call L_155D		;1420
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
	ld (0faf6h),a		;144d
	ld de,0f600h		;1450   ; a la VRAM 0xF600...
	ld hl,0c780h		;1453   ; ...desde 0xC780...
	ld bc,00080h		;1456   ; ...128 bytes
	call 08bdeh		;1459   ; -> carg1 ldirvm
	ret			;145c
L_145D:
	ld c,000h		;145d
	ld b,01dh		;145f
	ld hl,0c780h		;1461
sprite_limpio:		; uno
	ld d,000h		;1464
	ld a,0d5h		;1466   ; Y = 0xD5
	ld (hl),a			;1468   ; Y
	inc hl			;1469
	inc hl			;146a   ; el patron
	ld a,c			;146b   ; patron 32 o mas?
	cp 020h		;146c
	jr c,pon_patron		;146e
	ld d,020h		;1470   ; + 0x20
	cp 040h		;1472   ; 64 o mas?
	jr c,pon_patron		;1474
	ld d,040h		;1476   ; + 0x40
	cp 060h		;1478   ; 96 o mas?
	jr c,pon_patron		;147a
	ld d,060h		;147c   ; + 0x60
pon_patron:		; el patron + el salto
	add a,d			;147e
	ld (hl),a			;147f
	ld a,004h		;1480   ; el siguiente: + 4
	add a,c			;1482
	ld c,a			;1483
	inc hl			;1484   ; 4 bytes por sprite
	inc hl			;1485
	djnz sprite_limpio		;1486
	ret			;1488
rota_lineas:		; salvo con un rival cerca (linea >= 0x58), 0xCA0B a 0; luego, segun 0xCA0B (que va de 0 a 1), copia tres lineas de la pagina 1 (224-226) a 232-234 en un orden u otro y cambia de sitio bloques de 32 bytes en 0xC780
	ld a,(0c550h)		;1489   ; el primero
	and a			;148c
	jr z,L_1496		;148d
	ld a,(0c573h)		;148f   ; su linea
	cp 058h		;1492   ; cerca?
	jr nc,L_14A8		;1494
L_1496:
	ld a,(0c590h)		;1496   ; el segundo
	and a			;1499
	jr z,L_14A3		;149a
	ld a,(0c5b3h)		;149c   ; su linea
	cp 058h		;149f
	jr nc,L_14A8		;14a1
L_14A3:
	ld a,000h		;14a3
	call L_151A		;14a5
L_14A8:
	call cuenta_ca0b		;14a8   ; 0xCA0B + 1 (de 0 a 1)
	ld hl,01529h		;14ab   ; orden 0
	and a			;14ae
	push af			;14af
	jr z,L_14BB		;14b0
	ld hl,01535h		;14b2   ; orden 1
	dec a			;14b5
	jr nz,L_14BB		;14b6
	ld hl,01541h		;14b8   ; orden 2
L_14BB:
	exx			;14bb
	ld b,003h		;14bc
L_14BE:
	exx			;14be
	push hl			;14bf
	call lee_copia		;14c0   ; SY y DY
	ld a,005h		;14c3   ; de la pagina 1 a la 1
	call 08363h		;14c5   ; -> carg1 copia_lineas
	pop hl			;14c8
	ld de,00004h		;14c9   ; 4 bytes por copia
	add hl,de			;14cc
	exx			;14cd
	djnz L_14BE		;14ce
	exx			;14d0
	pop af			;14d1   ; orden 0: nada mas
	ret z			;14d2
	ld hl,0154dh		;14d3   ; orden 1
	dec a			;14d6
	jr nz,L_14DC		;14d7
	ld hl,01555h		;14d9   ; orden 2
L_14DC:
	exx			;14dc
	ld b,004h		;14dd
rota_bloque:		; uno
	exx			;14df
	push hl			;14e0   ; la lista
	call dos_sitios		;14e1   ; desde y a donde
	ld bc,00020h		;14e4   ; 32 bytes
	ldir		;14e7   ; copia
	pop hl			;14e9
	inc hl			;14ea   ; la pareja siguiente
	inc hl			;14eb
	exx			;14ec
	djnz rota_bloque		;14ed   ; los 4
	exx			;14ef
	ret			;14f0
dos_sitios:		; HL y DE de la pareja de bytes: 0xC780 + n (0xFF = 0xD000)
	ld a,(hl)			;14f1   ; el primero: origen
	call sitio		;14f2
	inc hl			;14f5
	ld a,(hl)			;14f6   ; el segundo: destino
	push de			;14f7
	call sitio		;14f8
	pop hl			;14fb
	ret			;14fc
sitio:		; DE = 0xC780 + A (0xFF: 0xD000)
	push hl			;14fd
	ld hl,0c780h		;14fe
	ld de,00880h		;1501   ; 0xFF: + 0x880
	inc a			;1504
	jr z,pon_sitio		;1505   ; 0xFF?
	dec a			;1507
	ld e,a			;1508   ; n
	ld d,000h		;1509
pon_sitio:		; el sitio
	add hl,de			;150b
	ex de,hl			;150c
	pop hl			;150d
	ret			;150e
cuenta_ca0b:		; 0xCA0B + 1, de 0 a 1
	ld hl,0ca0bh		;150f   ; 0xCA0B + 1
	inc (hl)			;1512
	ld a,(hl)			;1513
	ld b,002h		;1514   ; de 0 a 1
	cp b			;1516
	jr c,L_151E		;1517
	sub b			;1519   ; vuelve a 0
L_151A:
	ld hl,0ca0bh		;151a
	ld (hl),a			;151d
L_151E:
	ret			;151e
lee_copia:		; HL = la primera palabra (H = x, L = SY), DE = la segunda (D = lineas, E = DY)
	ld e,(hl)			;151f   ; E, D
	inc hl			;1520
	ld d,(hl)			;1521
	inc hl			;1522
	ld a,(hl)			;1523   ; L, H
	inc hl			;1524
	ld h,(hl)			;1525
	ld l,a			;1526
	ex de,hl			;1527   ; HL la primera, DE la segunda
	ret			;1528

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


L_155D:
	call L_15AC		;155d
	push hl			;1560
	ld a,(0c080h)		;1561
	ld h,a			;1564
	ld l,000h		;1565
	push hl			;1567
	call 08913h		;1568   ; -> carg1 lee_4000
	pop hl			;156b
	add hl,hl			;156c
	ld c,l			;156d
	ld b,h			;156e
	ld a,(0c081h)		;156f
	ld (0faf6h),a		;1572
	pop de			;1575
	ld hl,04000h		;1576
	call 08bdeh		;1579   ; -> carg1 ldirvm
	ret			;157c
L_157D:
	call L_15AC		;157d
	push hl			;1580
	ld a,(0c080h)		;1581
	ld h,a			;1584
	ld l,000h		;1585
	call 08913h		;1587   ; -> carg1 lee_4000
	pop de			;158a
	ld a,(0c080h)		;158b
	srl a		;158e
	ld b,a			;1590
	ld hl,04000h		;1591
L_1594:
	push bc			;1594
	push de			;1595
	push hl			;1596
	ld a,(0c081h)		;1597
	ld bc,04020h		;159a
	call 08312h		;159d   ; -> carg1 manda_bytes
	pop hl			;15a0
	call L_15BF		;15a1
	pop de			;15a4
	call L_15C4		;15a5
	pop bc			;15a8
	djnz L_1594		;15a9
	ret			;15ab
L_15AC:
	ld e,(hl)			;15ac
	inc hl			;15ad
	ld d,(hl)			;15ae
	inc hl			;15af
	ld a,(hl)			;15b0
	ld (0c080h),a		;15b1
	inc hl			;15b4
	ld a,(hl)			;15b5
	ld (0c081h),a		;15b6
	inc hl			;15b9
	ld a,(hl)			;15ba
	inc hl			;15bb
	ld h,(hl)			;15bc
	ld l,a			;15bd
	ret			;15be
L_15BF:
	ld de,00400h		;15bf
	add hl,de			;15c2
	ret			;15c3
L_15C4:
	ld a,d			;15c4
	add a,040h		;15c5
	ld d,a			;15c7
	ret nc			;15c8
	ld a,e			;15c9
	add a,020h		;15ca
	ld e,a			;15cc
	ret			;15cd
L_15CE:
	ld a,(0c039h)		;15ce
	add a,a			;15d1
	ld hl,002f0h		;15d2
	call 08074h		;15d5   ; -> carg1 suma_hl
	ex de,hl			;15d8
	call 08a31h		;15d9   ; -> carg1 lee_cc00
	ret			;15dc
L_15DD:
	ld a,(0c405h)		;15dd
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
	ld a,(0c405h)		;165d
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


L_177E:
	ld a,(0c039h)		;177e
	add a,a			;1781
	ld hl,00450h		;1782
	call 08074h		;1785   ; -> carg1 suma_hl
	ex de,hl			;1788
	call 08996h		;1789   ; -> carg1 lee_d000_2
	ld de,0d000h		;178c
	ld hl,00000h		;178f
	ld a,040h		;1792
	call 08d09h		;1794   ; -> carg1 rle_caja
	ld hl,00000h		;1797
	ld de,00e88h		;179a
	ld bc,04830h		;179d
	ld a,000h		;17a0
	jp 082ceh		;17a2   ; -> carg1 copia
lee_cabina:		; los dibujos fijos del marcador: 6 tandas de 2 sectores desde el 600 y 6 desde el 616 (rectangulos de 128 x 16 con HMMC, lista 0x1805) y 4 desde el 632 (32 bloques de 8 x 8 cada una a la VRAM 0xC000, 0xC400, 0xC800 y 0xCC00)
	ld hl,01805h		;17a5   ; la lista
	ld de,004d0h		;17a8   ; desde el 600...
	ld b,006h		;17ab   ; ...6 tandas
	call L_17DD		;17ad
	ld de,004e0h		;17b0   ; desde el 616
	ld b,006h		;17b3
	call L_17DD		;17b5
	ld hl,0c000h		;17b8   ; a la VRAM 0xC000
	ld de,004f0h		;17bb   ; desde el 632...
	ld b,004h		;17be   ; ...4 tandas
L_17C0:
	push de			;17c0   ; el sector, el contador y la VRAM
	push bc			;17c1
	push hl			;17c2
	call 08996h		;17c3   ; -> carg1 lee_d000_2
	pop hl			;17c6
	push hl			;17c7   ; HL = la VRAM
	ex de,hl			;17c8   ; DE = la VRAM
	ld hl,0d000h		;17c9   ; desde lo leido
	ld b,020h		;17cc   ; 32 bloques
	call 08456h		;17ce   ; -> carg1 copia_bloques
	pop hl			;17d1
	ld a,h			;17d2   ; HL + 0x400
	add a,004h		;17d3
	ld h,a			;17d5
	pop bc			;17d6
	pop de			;17d7
	inc de			;17d8   ; el sector siguiente (de 2 en 2)
	inc de			;17d9
	djnz L_17C0		;17da
	ret			;17dc
L_17DD:
	push de			;17dd   ; el sector, el contador y la lista
	push bc			;17de
	push hl			;17df
	call 08996h		;17e0   ; -> carg1 lee_d000_2
	pop hl			;17e3
	call L_17F3		;17e4   ; posicion y alto
	push hl			;17e7
	call L_17FE		;17e8   ; a la pagina 0
	pop hl			;17eb
	pop bc			;17ec   ; el sector siguiente
	pop de			;17ed
	inc de			;17ee   ; de 2 en 2
	inc de			;17ef
	djnz L_17DD		;17f0   ; las B tandas
	ret			;17f2
L_17F3:
	ld e,(hl)			;17f3   ; E = x
	inc hl			;17f4
	ld d,(hl)			;17f5   ; D = y
	inc hl			;17f6
	ld c,(hl)			;17f7   ; C = alto
	inc hl			;17f8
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
	call L_177E		;1844
	call prepara_pista		;1847
	call L_184E		;184a
	ret			;184d
L_184E:
	call velocidad		;184e   ; la velocidad
	call L_3356		;1851
	call L_18AF		;1854   ; la marcha
	call testigos_a_0		;1857   ; los testigos a 0
	call L_19B5		;185a   ; el punto en el plano
	call L_1A3A		;185d   ; el indicador de 0xC41B
	call L_1AAB		;1860   ; la vuelta
	ret			;1863
marcadores:		; uno de cuatro cada cuadro: 0 = marcha y punto del plano, 1 = testigos, 2 = 0x3375, 3 = la velocidad
	ld a,(0c003h)		;1864   ; el contador de cuadros...
	and 003h		;1867   ; ...de 0 a 3
	cp 003h		;1869
	jr z,velocidad		;186b
	cp 001h		;186d
	jp z,testigos		;186f
	cp 002h		;1872
	jp z,aguja		;1874
	call marcha		;1877   ; la marcha
	call L_19CC		;187a   ; el punto del plano
	ret			;187d
velocidad:		; los km/h: 0xC114 x 8 / 256 en BCD, tres cifras en (0x6D, 0x88)
	xor a			;187e
	ld hl,(0c114h)		;187f   ; 0xC114...
	add hl,hl			;1882   ; ...x 8...
	adc a,a			;1883
	add hl,hl			;1884
	adc a,a			;1885
	add hl,hl			;1886
	adc a,a			;1887
	ld l,h			;1888   ; .../ 256
	ld h,a			;1889
	call L_189E		;188a   ; a BCD
	ld (0d000h),de		;188d   ; en 0xD000
	ld hl,0d001h		;1891   ; la cifra mas alta
	ld b,003h		;1894   ; 3 cifras
	ld de,06d88h		;1896   ; en (0x6D, 0x88)
	ld a,050h		;1899   ; caracteres desde el 0x50
	jp L_1AE9		;189b
L_189E:
	ld b,010h		;189e   ; 16 bits
	ld de,00000h		;18a0
bcd_bit:		; uno: DE x 2 + el bit, en decimal
	add hl,hl			;18a3   ; el bit de arriba de HL...
	ld a,e			;18a4
	adc a,a			;18a5   ; ...entra en E, en decimal
	daa			;18a6
	ld e,a			;18a7
	ld a,d			;18a8
	adc a,a			;18a9   ; ...y en D
	daa			;18aa
	ld d,a			;18ab
	djnz bcd_bit		;18ac   ; los 16
	ret			;18ae
L_18AF:
	ld a,(0c11eh)		;18af
	ld (0c370h),a		;18b2
	jr L_18CE		;18b5
marcha:		; si la marcha (0xC11E) ha cambiado, borra la de antes (0x1BA6) y pinta la nueva (0x1BB5)
	ld a,(0c11eh)		;18b7   ; la marcha
	ld hl,0c370h		;18ba   ; la de antes
	cp (hl)			;18bd   ; la misma: nada
	ret z			;18be
	ld b,a			;18bf
	ld a,(hl)			;18c0
	ld (hl),b			;18c1   ; se guarda
	ld hl,01ba6h		;18c2   ; la de antes...
	call L_1B64		;18c5
	call L_1B4F		;18c8   ; ...en blanco
	ld a,(0c370h)		;18cb
L_18CE:
	ld hl,01bb5h		;18ce
	call L_1B64		;18d1
	jp L_1B4F		;18d4
testigos_a_0:		; 0xC376-0xC37F a 0
	ld hl,0c376h		;18d7   ; desde 0xC376
	ld de,0c377h		;18da
	ld bc,00009h		;18dd   ; 10 bytes
	xor a			;18e0
	ld (hl),a			;18e1
	ldir		;18e2
	ret			;18e4
testigos:		; los testigos de la cabina: los de 0xC135-0xC13E (0x1911) y tres sueltos (0xC139, 0xC13C, 0xC13D) que se encienden una vez
	call testigos_pares		;18e5
	ld hl,0c139h		;18e8   ; 0xC139
	ld de,0c37dh		;18eb   ; su marca
	call testigo_una_vez		;18ee
	ld hl,0c13ch		;18f1   ; 0xC13C
	ld de,0c37eh		;18f4   ; su marca
	ld c,016h		;18f7   ; el dibujo 0x16
	call testigo_una_vez6		;18f9
	ld hl,0c13dh		;18fc   ; 0xC13D
	ld de,0c37fh		;18ff
	ld c,017h		;1902   ; el dibujo 0x17
testigo_una_vez:		; si (HL) no es 0 y su marca (DE) aun no, se marca y se pinta el dibujo C
	ld a,(hl)			;1904   ; encendido?
	and a			;1905
	ret z			;1906
	ex de,hl			;1907
	ld a,(hl)			;1908   ; ya pintado?
	and a			;1909
	ret nz			;190a
	ld (hl),001h		;190b   ; se marca
	ld a,c			;190d
	jp pinta_dibujo		;190e
testigos_pares:		; cada testigo de 0xC376 (IX) segun dos variables (0xC135 con 0xC13B, ...): 4 + 1 + 2 pares
	ld ix,0c376h		;1911   ; los estados
	ld hl,0c135h		;1915   ; las primeras...
	ld de,0c13bh		;1918   ; ...y las segundas
	ld c,000h		;191b   ; dibujo 0
	ld b,004h		;191d   ; 4 pares
	call testigo_par		;191f
	ld a,(0c13eh)		;1922   ; 0xC13E - 5...
	sub 005h		;1925
	ld de,0d000h		;1927   ; ...en 0xD000 como segunda
	ld (de),a			;192a
	ld hl,0c13ah		;192b   ; 0xC13A
	ld b,001h		;192e
	call testigo_par		;1930
	ld hl,0c137h		;1933   ; 0xC137 con 0xC139
	ld de,0c139h		;1936
	ld b,002h		;1939
testigo_par:		; uno y el siguiente (dibujo + 3)
	push hl			;193b
	push de			;193c
	push bc			;193d
	ld b,c			;193e   ; B = el dibujo
	call testigo		;193f   ; testigo
	pop bc			;1942
	pop de			;1943
	pop hl			;1944
	ld a,c			;1945   ; el dibujo + 3
	add a,003h		;1946
	ld c,a			;1948
	inc ix		;1949   ; el estado siguiente
	inc hl			;194b   ; la variable siguiente
	djnz testigo_par		;194c   ; los B
	ret			;194e
testigo:		; C = 1 (la primera) + 2 (la segunda); si cambia y el estado no es ya 3, se suma y se pinta su dibujo
	ld c,000h		;194f   ; la primera?
	ld a,(hl)			;1951
	and a			;1952
	jr z,L_1956		;1953
	inc c			;1955
L_1956:
	ex de,hl			;1956   ; la segunda?
	ld a,(hl)			;1957
	and a			;1958
	jr z,L_195D		;1959
	set 1,c		;195b
L_195D:
	ld a,c			;195d   ; ninguna: nada
	and a			;195e
	ret z			;195f
	ld a,(ix+000h)		;1960   ; el estado
	cp 003h		;1963   ; 3: ya todo
	ret z			;1965
	cp c			;1966
	ret z			;1967
	or c			;1968   ; se suma
	ld (ix+000h),a		;1969
	dec a			;196c   ; el dibujo: estado - 1 + B
	add a,b			;196d
pinta_dibujo:		; el dibujo A de la tabla 0x1BC4: n piezas de 8 x 8 (caracter, x, y)
	ld hl,01bc4h		;196e   ; la tabla de dibujos
	call L_1B6A		;1971   ; su lista
	ex de,hl			;1974
	ld b,(hl)			;1975   ; n
	ld a,b			;1976
	and a			;1977   ; 0: nada
	ret z			;1978
	inc hl			;1979
L_197A:
	ld a,(hl)			;197a   ; el caracter
	inc hl			;197b
	ld e,(hl)			;197c   ; x
	inc hl			;197d
	ld d,(hl)			;197e   ; y
	inc hl			;197f
	call L_1B72		;1980   ; 8 x 8
	djnz L_197A		;1983   ; las n
	ret			;1985
testigo_una_vez6:		; como testigo_una_vez con piezas de 6 x 6
	ld a,(hl)			;1986   ; encendido?
	and a			;1987
	ret z			;1988
	ex de,hl			;1989
	ld a,(hl)			;198a   ; ya pintado?
	and a			;198b
	ret nz			;198c
	ld (hl),001h		;198d   ; se marca
	ld a,c			;198f
	ld hl,01bc4h		;1990   ; la tabla
	call L_1B6A		;1993
	ex de,hl			;1996
	ld b,(hl)			;1997   ; n piezas
	inc hl			;1998
L_1999:
	ld a,(hl)			;1999   ; el caracter
	inc hl			;199a
	ld e,(hl)			;199b   ; x
	inc hl			;199c
	ld d,(hl)			;199d   ; y
	inc hl			;199e
	call L_1B84		;199f   ; 6 x 6
	djnz L_1999		;19a2
	ret			;19a4
L_19A5:
	call dibujo_214c		;19a5
	call testigos_a_0		;19a8
	jp testigos		;19ab
dibujo_214c:		; las piezas de 0x1C74
	ld hl,01c74h		;19ae
	ld b,(hl)			;19b1
	inc hl			;19b2
	jr L_197A		;19b3
L_19B5:
	ld hl,(0cc00h)		;19b5   ; el largo de la pista
	ld de,0cc12h		;19b8   ; + 0xCC12
	add hl,de			;19bb
	ld a,(hl)			;19bc
	ld (0c374h),a		;19bd   ; 0xC374
	inc hl			;19c0
	ld (0c044h),hl		;19c1   ; la tabla de puntos
	call L_19FD		;19c4   ; los sprites del plano
	ld a,0ffh		;19c7
	ld (0c371h),a		;19c9
L_19CC:
	ld hl,(0c111h)		;19cc
	ld a,(0c374h)		;19cf
	and a			;19d2
	jr z,L_19E5		;19d3
	ld a,000h		;19d5
	add hl,hl			;19d7
	adc a,a			;19d8
	ld e,h			;19d9
	ld d,a			;19da
	ld a,e			;19db
	ld hl,0c371h		;19dc
	cp (hl)			;19df
	ret z			;19e0
	ld (hl),a			;19e1
	ex de,hl			;19e2
	jr L_19EF		;19e3
L_19E5:
	ld a,h			;19e5
	ld hl,0c371h		;19e6
	cp (hl)			;19e9
	ret z			;19ea
	ld (hl),a			;19eb
	ld h,000h		;19ec
	ld l,a			;19ee
L_19EF:
	add hl,hl			;19ef
	ex de,hl			;19f0
	ld hl,(0c044h)		;19f1
	add hl,de			;19f4
	ld e,(hl)			;19f5
	inc hl			;19f6
	ld d,(hl)			;19f7
	ex de,hl			;19f8
	ld (0c7fch),hl		;19f9
	ret			;19fc
L_19FD:
	ld a,0ffh		;19fd
	ld (0c7feh),a		;19ff
	ld hl,01a1ah		;1a02
	ld de,0ffe0h		;1a05
	ld bc,00020h		;1a08
	call 08bdeh		;1a0b   ; -> carg1 ldirvm
	ld hl,0f5f0h		;1a0e
	ld bc,00010h		;1a11
	ld a,00bh		;1a14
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


L_1A3A:
	ld hl,01a57h		;1a3a
	ld de,0c7f4h		;1a3d
	ld bc,00004h		;1a40
	ldir		;1a43
	ld hl,0f5d0h		;1a45
	ld bc,00010h		;1a48
	ld a,007h		;1a4b
	call 08bf1h		;1a4d   ; -> carg1 rellena_vram
	ld a,007h		;1a50
	ld hl,0c372h		;1a52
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
	rlca			;1a5f
	rlca			;1a60
	and 007h		;1a61
	ld hl,0c372h		;1a63
	cp (hl)			;1a66   ; el mismo: nada
	ret z			;1a67
L_1A68:
	ld (hl),a			;1a68
	ld hl,01a8ah		;1a69
	call 0806bh		;1a6c   ; -> carg1 palabra_tabla
	ld (0c7f4h),hl		;1a6f
	ld a,(0c372h)		;1a72
	ld l,a			;1a75
	ld h,000h		;1a76
	add hl,hl			;1a78
	add hl,hl			;1a79
	add hl,hl			;1a7a
	add hl,hl			;1a7b
	add hl,hl			;1a7c
	ld de,06ca8h		;1a7d
	add hl,de			;1a80
	ld de,0ffa0h		;1a81
	ld bc,00020h		;1a84
	jp 08bdeh		;1a87   ; -> carg1 ldirvm

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1a8a..0x1a9a  (16 bytes)
DATA_1A8A:
	defb 08bh,0aah,08bh,0ach,08bh,0aeh,08bh,0b0h,08bh,0b3h,08bh,0b3h,08bh,0b3h,08bh,0b3h	; 1a8a  ................

; ======================================================================
; CODIGO 0x1a9a..0x1ab9  (31 bytes)
; ======================================================================


L_1A9A:
	ld a,(0c103h)		;1a9a
	ld hl,0d000h		;1a9d
	call L_1AA9		;1aa0
	ld de,0d8c8h		;1aa3
	jp L_1B1C		;1aa6
L_1AA9:
	ld (hl),a			;1aa9
	ret			;1aaa
L_1AAB:
	ld hl,0d000h		;1aab
	ld a,(0c101h)		;1aae
	ld (hl),a			;1ab1
	inc (hl)			;1ab2
	ld de,018c8h		;1ab3
	jp dos_cifras_b		;1ab6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ab9..0x1ac9  (16 bytes)
DATA_1AB9:
	defb 021h,005h,0d0h,011h,0c8h,0a8h,0cdh,01ch,01bh,023h,011h,0c8h,090h,0c3h,01ch,01bh	; 1ab9  !........#......

; ======================================================================
; CODIGO 0x1ac9..0x1aee  (37 bytes)
; ======================================================================


L_1AC9:
	call L_343A		;1ac9
	ld a,(0c185h)		;1acc
	cp 00ah		;1acf
	ret nc			;1ad1
	ld hl,0c183h		;1ad2
	ld de,068c8h		;1ad5
	call L_1B1C		;1ad8
	inc hl			;1adb
	ld de,050c8h		;1adc
	call L_1B1C		;1adf
	inc hl			;1ae2
	ld de,038c8h		;1ae3
	jp dos_cifras_b		;1ae6
L_1AE9:
	ld c,000h		;1ae9
	jp cifra_baja		;1aeb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1aee..0x1af0  (2 bytes)
DATA_1AEE:
	defb 00eh,000h	; 1aee

; ======================================================================
; CODIGO 0x1af0..0x1b56  (102 bytes)
; ======================================================================


cifras_par:		; las dos de un byte
	dec b			;1af0   ; la ultima?
	jr nz,L_1AF5		;1af1
	ld c,0ffh		;1af3   ; ...el 0 se pinta
L_1AF5:
	ld a,(hl)			;1af5
	rra			;1af6   ; la alta
	rra			;1af7
	rra			;1af8
	rra			;1af9
	call L_1B0B		;1afa
cifra_baja:		; la baja
	ld a,(hl)			;1afd
	dec b			;1afe
	jr nz,cifra_baja2		;1aff
	ld c,0ffh		;1b01
cifra_baja2:		; sigue
	inc b			;1b03
	call L_1B0B		;1b04
	dec hl			;1b07   ; el byte anterior
	djnz cifras_par		;1b08
	ret			;1b0a
L_1B0B:
	and 00fh		;1b0b
	jr z,cifra_car		;1b0d   ; una cifra distinta de 0...
	ld c,0ffh		;1b0f   ; ...las de detras se pintan
cifra_car:		; el caracter 0x50 + cifra
	add a,050h		;1b11   ; el caracter
	and c			;1b13
	call L_1B72		;1b14
	ld a,d			;1b17
	add a,008h		;1b18
	ld d,a			;1b1a
	ret			;1b1b
L_1B1C:
	ld a,(hl)			;1b1c
	rra			;1b1d   ; la alta
	rra			;1b1e
	rra			;1b1f
	rra			;1b20
	call cifra40		;1b21
	ld a,(hl)			;1b24   ; la baja
cifra40:		; el caracter 0x40 + cifra y avanza 8
	and 00fh		;1b25   ; la cifra
	add a,040h		;1b27   ; + 0x40
	call L_1B72		;1b29   ; pinta_car
	ld a,d			;1b2c   ; 8 a la derecha
	add a,008h		;1b2d
	ld d,a			;1b2f
	ret			;1b30
dos_cifras_b:		; igual, con la alta en blanco si es 0
	ld c,000h		;1b31   ; C = 0: aun en blanco
	ld a,(hl)			;1b33   ; la cifra alta
	rra			;1b34
	rra			;1b35
	rra			;1b36
	rra			;1b37
	and 00fh		;1b38
	jr z,L_1B3E		;1b3a   ; la alta 0: en blanco
	ld c,0ffh		;1b3c   ; C = 0xFF
L_1B3E:
	call cifra40c		;1b3e
	ld a,(hl)			;1b41
	ld c,0ffh		;1b42
cifra40c:		; el caracter, en blanco si C = 0
	add a,040h		;1b44   ; + 0x40
	and c			;1b46   ; en blanco si C = 0
	call L_1B72		;1b47   ; pinta_car
	ld a,d			;1b4a   ; 8 a la derecha
	add a,008h		;1b4b
	ld d,a			;1b4d
	ret			;1b4e
L_1B4F:
	call lee_pieza		;1b4f
	call L_1B72		;1b52
	ret			;1b55

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1b56..0x1b5d  (7 bytes)
DATA_1B56:
	defb 0cdh,05dh,01bh,0cdh,084h,01bh,0c9h	; 1b56

; ======================================================================
; CODIGO 0x1b5d..0x1ba6  (73 bytes)
; ======================================================================


lee_pieza:		; A = caracter, DE = (x, y)
	ld a,(hl)			;1b5d   ; el caracter
	inc hl			;1b5e
	ld e,(hl)			;1b5f   ; E: y
	inc hl			;1b60
	ld d,(hl)			;1b61   ; D: x
	inc hl			;1b62
	ret			;1b63
L_1B64:
	ld b,a			;1b64
	add a,a			;1b65
	add a,b			;1b66
	jp 08074h		;1b67   ; -> carg1 suma_hl
L_1B6A:
	add a,a			;1b6a
	call 08074h		;1b6b   ; -> carg1 suma_hl
	ld e,(hl)			;1b6e
	inc hl			;1b6f
	ld d,(hl)			;1b70
	ret			;1b71
L_1B72:
	push bc			;1b72
	push hl			;1b73
	push de			;1b74
	call en_fuente_m		;1b75   ; en la fuente
	ld bc,00808h		;1b78   ; 8 x 8
	ld a,001h		;1b7b   ; de la pagina 1 a la 0
	call 082ceh		;1b7d   ; -> carg1 copia
	pop de			;1b80
	pop hl			;1b81
	pop bc			;1b82
	ret			;1b83
L_1B84:
	push bc			;1b84
	push hl			;1b85
	push de			;1b86
	call en_fuente_m		;1b87   ; donde esta en la fuente
	ld bc,00606h		;1b8a   ; 6 x 6
	ld a,001h		;1b8d   ; de la pagina 1 a la 0
	call 082ceh		;1b8f   ; -> carg1 copia
	pop de			;1b92
	pop hl			;1b93
	pop bc			;1b94
	ret			;1b95
en_fuente_m:		; H, L = el caracter A en la fuente del marcador: (A mod 32) x 8, 0x80 + (A / 32) x 8
	ld b,a			;1b96
	and 01fh		;1b97   ; columna
	add a,a			;1b99   ; x 8
	add a,a			;1b9a
	add a,a			;1b9b
	ld h,a			;1b9c   ; H = x
	ld a,b			;1b9d
	and 0e0h		;1b9e   ; fila
	rrca			;1ba0   ; / 4: x 8 por fila
	rrca			;1ba1
	add a,080h		;1ba2   ; + 0x80
	ld l,a			;1ba4   ; L = y
	ret			;1ba5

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
	ld (0c039h),a		;1cb3
	call L_1E49		;1cb6
	ld hl,0c100h		;1cb9
	ld de,0c101h		;1cbc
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
	ld (0c029h),a		;1cd7
	ld (0c03ah),a		;1cda
	ld (0c432h),a		;1cdd
	inc a			;1ce0
	ld (0c433h),a		;1ce1
	ld (0c103h),a		;1ce4
	ld a,0ffh		;1ce7
	ld (0c053h),a		;1ce9
	call L_1D3A		;1cec
	call L_1D9C		;1cef
	call L_1DB9		;1cf2
	call L_1DF3		;1cf5
	ld a,(0c059h)		;1cf8
	and a			;1cfb
	jr z,L_1D03		;1cfc
	ld a,002h		;1cfe
	ld (0c101h),a		;1d00
L_1D03:
	ld a,(0c047h)		;1d03
	cp 003h		;1d06
	ret nz			;1d08
	ld a,001h		;1d09
	ld (0c550h),a		;1d0b
	ld (0c104h),a		;1d0e
	ld a,(0c049h)		;1d11
	and a			;1d14
	jr z,L_1D1D		;1d15
	ld a,060h		;1d17
	ld (0c404h),a		;1d19
	ret			;1d1c
L_1D1D:
	ld a,0a0h		;1d1d
	ld (0c404h),a		;1d1f
	ld hl,(0c116h)		;1d22
	dec hl			;1d25
	ld (0c112h),hl		;1d26
	ld a,001h		;1d29
	ld (0c432h),a		;1d2b
	ld hl,001c0h		;1d2e
	ld (0c427h),hl		;1d31
	ld a,030h		;1d34
	ld (0c425h),a		;1d36
	ret			;1d39
L_1D3A:
	ld a,(0c353h)		;1d3a
	ld hl,01d68h		;1d3d
	call 0806bh		;1d40   ; -> carg1 palabra_tabla
	ex de,hl			;1d43
	ld a,(0c355h)		;1d44
	ld hl,01d7ch		;1d47
	call 0806bh		;1d4a   ; -> carg1 palabra_tabla
	ex de,hl			;1d4d
	ld c,l			;1d4e
	ld b,e			;1d4f
	call 05a7dh		;1d50   ; -> demo1b resta_f
	ex de,hl			;1d53
	ld a,(0c357h)		;1d54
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
	ld a,(0c357h)		;1d9c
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


L_1DB9:
	ld a,005h		;1db9
	ld (0c13eh),a		;1dbb
	ld a,(0c358h)		;1dbe
	ld c,a			;1dc1
	add a,a			;1dc2
	add a,a			;1dc3
	add a,c			;1dc4
	add a,a			;1dc5
	ld hl,01dd5h		;1dc6
	call 08074h		;1dc9   ; -> carg1 suma_hl
	ld de,0c360h		;1dcc
	ld bc,0000ah		;1dcf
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
	call L_2E69		;1df3
	call L_1E69		;1df6
	ret			;1df9
L_1DFA:
	ld hl,(0c116h)		;1dfa   ; el largo de la pista...
	ld de,0ffeeh		;1dfd   ; ...- 18
	add hl,de			;1e00
	ld (0c121h),hl		;1e01
	ld de,0000fh		;1e04   ; + 15
	add hl,de			;1e07
	ld (0c429h),hl		;1e08
	call L_25EC		;1e0b
	ld hl,001c0h		;1e0e   ; 0xC427 = 0x1C0
	ld (0c427h),hl		;1e11
	ld a,001h		;1e14   ; 0xC423 = 1
	ld (0c423h),a		;1e16
	ld a,038h		;1e19   ; 0xC425 = 0x38
	ld (0c425h),a		;1e1b
	ld hl,00800h		;1e1e   ; 0xC421 = 0x800
	ld (0c421h),hl		;1e21
	ld hl,00000h		;1e24
	ld d,h			;1e27
	ld e,l			;1e28
	ld ix,0c4feh		;1e29   ; la tabla de detras a delante
	ld bc,0000ch		;1e2d
	exx			;1e30
	ld b,050h		;1e31   ; 80 palabras
parrilla_sig:		; una palabra
	exx			;1e33
	ld a,c			;1e34   ; el paso += 8
	add a,e			;1e35
	ld e,a			;1e36
	ld a,b			;1e37
	adc a,d			;1e38
	ld d,a			;1e39
	add hl,de			;1e3a   ; la curva += paso
	ld (ix+000h),l		;1e3b   ; a la tabla
	ld (ix+001h),h		;1e3e
	dec ix		;1e41   ; la palabra de antes
	dec ix		;1e43
	exx			;1e45
	djnz parrilla_sig		;1e46   ; las 80
	ret			;1e48
L_1E49:
	call 081a6h		;1e49   ; -> carg1 espera_vdp
	ld b,005h		;1e4c
	ld hl,01e5fh		;1e4e
L_1E51:
	push bc			;1e51
	ld c,(hl)			;1e52   ; C = registro
	inc hl			;1e53
	ld b,(hl)			;1e54   ; B = valor
	inc hl			;1e55
	push hl			;1e56
	call 08c6bh		;1e57   ; -> carg1 escribe_reg
	pop hl			;1e5a
	pop bc			;1e5b
	djnz L_1E51		;1e5c   ; los 5
	ret			;1e5e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1e5f..0x1e69  (10 bytes)
DATA_1E5F:
	defb 001h,062h,005h,0efh,006h,01fh,00bh,001h,019h,003h	; 1e5f  .b........

; ======================================================================
; CODIGO 0x1e69..0x1ebd  (84 bytes)
; ======================================================================


L_1E69:
	ld hl,01ebdh		;1e69
	ld de,0c400h		;1e6c
	ld bc,00007h		;1e6f
	ldir		;1e72
	ld a,008h		;1e74
	ld (0c40bh),a		;1e76
	ld a,003h		;1e79
	ld (0c40ch),a		;1e7b
	ld (0c411h),a		;1e7e
	ld hl,00000h		;1e81
	ld (0c180h),hl		;1e84
	ld (0c182h),hl		;1e87
	ld (0c184h),hl		;1e8a
	ld de,01ed4h		;1e8d
	ld hl,(0c510h)		;1e90
	ld h,000h		;1e93
	add hl,hl			;1e95
	add hl,de			;1e96
	ld a,(hl)			;1e97
	ld (0c101h),a		;1e98
	ld a,(0c36fh)		;1e9b
	ld hl,01ec4h		;1e9e
	call 0806bh		;1ea1   ; -> carg1 palabra_tabla
	ld (0c129h),hl		;1ea4
	ld (0c12bh),hl		;1ea7
	ld (0c12dh),hl		;1eaa
	ld (0c12fh),hl		;1ead
	ld hl,00320h		;1eb0
	ld (0c11ah),hl		;1eb3
	ld a,0ffh		;1eb6
	ld (0c41bh),a		;1eb8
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


L_1EE4:
	ld hl,01ef6h		;1ee4
	ld de,0c170h		;1ee7
	ld bc,00007h		;1eea
	ldir		;1eed
	ld hl,0f009h		;1eef
	ld (0c36ah),hl		;1ef2
	ret			;1ef5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ef6..0x1efd  (7 bytes)
DATA_1EF6:
	defb 04bh,04fh,04eh,041h,04dh,049h,0ffh	; 1ef6

; ======================================================================
; CODIGO 0x1efd..0x1f67  (106 bytes)
; ======================================================================


L_1EFD:
	call 0811fh		;1efd   ; -> carg1 apaga_pantalla
	call L_1F55		;1f00
	call L_1841		;1f03
	call L_1DFA		;1f06
	call L_2104		;1f09
	call L_292F		;1f0c
	call L_2147		;1f0f
	call pinta_c19f		;1f12
	call L_13F7		;1f15
	call L_1F31		;1f18
	call 089f7h		;1f1b   ; -> carg1 lee_demo
	call L_2146		;1f1e
	call 08112h		;1f21   ; -> carg1 enciende_pantalla
	ret			;1f24
L_1F25:
	call L_1F55		;1f25
	call L_2104		;1f28
	call L_292F		;1f2b
	jp pinta_c19f		;1f2e
L_1F31:
	ld de,003d0h		;1f31
	ld hl,01000h		;1f34
	call 08913h		;1f37   ; -> carg1 lee_4000
	xor a			;1f3a
	ld (0faf6h),a		;1f3b
	ld hl,04000h		;1f3e
	ld de,06800h		;1f41
	ld b,0c0h		;1f44
	call 08456h		;1f46   ; -> carg1 copia_bloques
	ld hl,05800h		;1f49
	ld de,00000h		;1f4c
	ld b,040h		;1f4f
	call 08456h		;1f51   ; -> carg1 copia_bloques
	ret			;1f54
L_1F55:
	ld hl,01f67h		;1f55
	call 08198h		;1f58   ; -> carg1 paleta_lista
	ld a,(0c039h)		;1f5b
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
	ld c,000h		;20c8
	ld de,00010h		;20ca   ; a (0, 0x10)
	call L_20D9		;20cd
	ld c,000h		;20d0
	ld de,08010h		;20d2   ; a (0x80, 0x10)
	call L_20D9		;20d5
	ret			;20d8
L_20D9:
	ld a,(hl)			;20d9   ; el valor
	push hl			;20da
	ld h,000h		;20db
	bit 0,a		;20dd   ; bit 0: x = 128
	jr z,L_20E3		;20df
	ld h,080h		;20e1
L_20E3:
	and 006h		;20e3   ; bits 1-2...
	add a,a			;20e5
	add a,a			;20e6
	add a,a			;20e7
	add a,a			;20e8
	ld l,a			;20e9   ; ...la y
	ld a,c			;20ea   ; de la pagina 3
	or 003h		;20eb
	ld bc,08020h		;20ed   ; 128 x 32
	call 082ceh		;20f0   ; -> carg1 copia
	pop hl			;20f3
	inc hl			;20f4
	ret			;20f5
prepara_pista:		; lee la pista (0xCC00) y su largo (la primera palabra) en 0xC116
	call L_15CE		;20f6   ; lee_pista
	ld hl,0cc00h		;20f9   ; el largo
	ld c,(hl)			;20fc
	inc hl			;20fd
	ld b,(hl)			;20fe
	ld (0c116h),bc		;20ff
	ret			;2103
L_2104:
	ld hl,00000h		;2104   ; desde (0, 0)...
	ld bc,00030h		;2107   ; ...48 lineas...
	ld a,044h		;210a   ; ...color 0x44...
	ld d,000h		;210c   ; ...pagina 0
	call 08292h		;210e   ; -> carg1 rellena
	ld hl,000d4h		;2111   ; desde (0, 0xD4), 44 lineas
	ld bc,0002ch		;2114
	ld a,044h		;2117   ; color 0x44
	ld d,000h		;2119
	call 08292h		;211b   ; -> carg1 rellena
	ld hl,00030h		;211e   ; desde (0, 0x30), 80 lineas, color 0x88
	ld bc,00050h		;2121
	ld a,088h		;2124   ; color 0x88
	ld d,000h		;2126
	call 08292h		;2128   ; -> carg1 rellena
	ld hl,00000h		;212b   ; pagina 1, 128 lineas
	ld bc,00080h		;212e
	ld a,088h		;2131   ; color 0x88
	ld d,001h		;2133
	call 08292h		;2135   ; -> carg1 rellena
	ld hl,000a0h		;2138   ; pagina 1, desde 0xA0, 64 lineas
	ld bc,00040h		;213b
	ld a,088h		;213e   ; color 0x88
	ld d,001h		;2140
	call 08292h		;2142   ; -> carg1 rellena
	ret			;2145
L_2146:
	ret			;2146
L_2147:
	ld a,003h		;2147
	ld (0faf6h),a		;2149
	ld a,(0c039h)		;214c
	ld hl,02190h		;214f
	call 0806bh		;2152   ; -> carg1 palabra_tabla
	ex de,hl			;2155
	call 08a1eh		;2156   ; -> carg1 lee_32
	ld b,010h		;2159
	ld hl,04000h		;215b
paisaje_pieza:		; una: en la VRAM 0x18000 + (n / 4) x 0x1000 + (n mod 4) x 0x20, es decir x = (n mod 4) x 64, y = (n / 4) x 32 de la pagina 3
	ld a,010h		;215e   ; n
	sub b			;2160
	and 003h		;2161   ; la columna (n mod 4)...
	rrca			;2163   ; ...x 0x20
	rrca			;2164
	rrca			;2165
	ld e,a			;2166
	ld a,010h		;2167   ; la fila
	sub b			;2169
	and 0fch		;216a   ; la fila (n / 4)...
	add a,a			;216c   ; ...x 0x10...
	add a,a			;216d
	add a,080h		;216e   ; ...+ 0x80
	ld d,a			;2170
	ld (0c452h),de		;2171   ; la direccion de VRAM
	push bc			;2175
	call L_217D		;2176   ; la pieza
	pop bc			;2179
	djnz paisaje_pieza		;217a   ; las 16
	ret			;217c
L_217D:
	ld b,020h		;217d   ; 32 filas
L_217F:
	push bc			;217f
	ld bc,00020h		;2180   ; 32 bytes
	call 08bdeh		;2183   ; -> carg1 ldirvm
	ex de,hl			;2186
	ld bc,00080h		;2187   ; la fila siguiente de la VRAM
	add hl,bc			;218a
	ex de,hl			;218b
	pop bc			;218c
	djnz L_217F		;218d
	ret			;218f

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
	add a,(hl)			;21bb
	daa			;21bc   ; ...en BCD
	ld (hl),a			;21bd
	ret nc			;21be   ; sin pasar de 99: ya esta
	inc l			;21bf   ; el segundo + 1
	ld a,(hl)			;21c0
	add a,001h		;21c1
	daa			;21c3
	ld (hl),a			;21c4
	cp 060h		;21c5   ; 60?
	ret c			;21c7
	ld (hl),000h		;21c8   ; a 0...
	inc l			;21ca   ; ...y el tercero + 1
	ld a,(hl)			;21cb
	add a,001h		;21cc
	daa			;21ce
	ret c			;21cf   ; 99: se queda
	ld (hl),a			;21d0
	ret			;21d1
L_21D2:
	call L_232A		;21d2
	ld a,(0c420h)		;21d5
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
	cp 003h		;21ed
	ret z			;21ef
	ld hl,(0c112h)		;21f0   ; el tramo del jugador
	ld de,(0c121h)		;21f3   ; el de la entrada
	and a			;21f7
	sbc hl,de		;21f8
	ld de,0000eh		;21fa
	call compara		;21fd
	jr nc,L_220F		;2200
	ld hl,0c40fh		;2202   ; ya marcado?
	ld a,(hl)			;2205
	and a			;2206
	ret nz			;2207
	ld (hl),001h		;2208   ; 0xC40F = 1
	xor a			;220a   ; 0xC123 = 0
	ld (0c123h),a		;220b
	ret			;220e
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
	and 07fh		;223d
	ld de,00014h		;223f   ; la tercera
	cp 02ah		;2242
	jp c,L_2252		;2244
	ld de,0000ah		;2247   ; la segunda
	cp 054h		;224a
	jp c,L_2252		;224c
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
	ld hl,(0c114h)		;232e
	add hl,hl			;2331
	add hl,de			;2332
	ld (0c110h),hl		;2333
	ret nc			;2336
	ld hl,(0c112h)		;2337
	inc hl			;233a
	ld (0c112h),hl		;233b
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
	ld (0c112h),hl		;2352
	call L_1AC9		;2355
	ld hl,00000h		;2358
	ld (0c183h),hl		;235b
	ld (0c184h),hl		;235e
	ld hl,0c101h		;2361
	ld a,(hl)			;2364
	sub 001h		;2365
	daa			;2367
	ld (hl),a			;2368
	jp nc,L_1AAB		;2369
	ld a,001h		;236c
	ld (0c420h),a		;236e
	ld a,060h		;2371
	ld (0c19ch),a		;2373
	ld a,002h		;2376
	ld (0c19ah),a		;2378
	ret			;237b
carretera_pista:		; las curvas de los 15 tramos de delante a 0xD002
	ld a,(0c40fh)		;237c   ; en el carril de boxes?
	and a			;237f
	jp nz,L_24C2		;2380
	ld hl,(0c112h)		;2383   ; el tramo
	ld de,0cc02h		;2386   ; + la pista
	add hl,de			;2389
	ld de,0d002h		;238a   ; a 0xD002
	ld bc,0000fh		;238d   ; 15 tramos
	ldir		;2390
	xor a			;2392   ; 0xD040 = 0
	ld (0d040h),a		;2393
	ld ix,0d002h		;2396   ; las curvas
	ld iy,0d89fh		;239a   ; la tabla, desde abajo
	ld a,(0c111h)		;239e   ; el punto dentro del tramo...
	rra			;23a1
	rra			;23a2
	rra			;23a3
	and 01fh		;23a4   ; ...en 32 partes
	ld hl,02462h		;23a6   ; la linea donde empieza el siguiente
	call 08074h		;23a9   ; -> carg1 suma_hl
	ld a,(hl)			;23ac
	ld (ix-002h),a		;23ad
	ld hl,00000h		;23b0   ; a 0
	ld e,l			;23b3
	ld d,l			;23b4
	ld c,l			;23b5
	ld b,l			;23b6
	ld a,(ix+000h)		;23b7   ; la curva del tramo
	and 03fh		;23ba   ; 6 bits
	ld (ix-001h),a		;23bc
	bit 5,a		;23bf   ; negativa?
	jr z,L_23C6		;23c1
	or 0c0h		;23c3   ; con signo
	dec b			;23c5
L_23C6:
	ld c,a			;23c6
	exx			;23c7
	call paso_perspectiva		;23c8   ; el paso de perspectiva
	exx			;23cb
	ld a,04eh		;23cc   ; 78 lineas
carretera_linea:		; una linea: la pendiente += curva; el desplazamiento += pendiente; a la tabla
	ex af,af'			;23ce
	ld a,c			;23cf   ; pendiente...
	add a,e			;23d0
	ld e,a			;23d1   ; E
	ld a,b			;23d2
	adc a,d			;23d3
	ld d,a			;23d4   ; D
	add hl,de			;23d5   ; ...desplazamiento
	exx			;23d6
	ld a,h			;23d7   ; la parte alta de la curva de la parrilla (registros de reserva)
	exx			;23d8
	add a,l			;23d9   ; + la baja
	ld (iy-001h),a		;23da   ; la parte baja
	exx			;23dd
	ld a,h			;23de   ; su parte alta
	add hl,bc			;23df   ; la curva de reserva += su paso
	exx			;23e0
	add a,h			;23e1   ; + la alta
	ld (iy+000h),a		;23e2   ; la alta
	dec iy		;23e5   ; la linea de arriba
	dec iy		;23e7
	ex af,af'			;23e9   ; el contador de lineas
	cp (ix-002h)		;23ea   ; empieza otro tramo aqui?
	jr nz,L_2436		;23ed
	ex af,af'			;23ef   ; se guarda
	push hl			;23f0
	push de			;23f1
	ld hl,0d040h		;23f2   ; cuantos tramos
	ld a,(hl)			;23f5
	cp 005h		;23f6   ; los 5 primeros: de la tabla 0x245A
	jr c,linea_tramo		;23f8
	cp 00fh		;23fa   ; del 5 al 14: la linea del siguiente
	jr nc,L_2404		;23fc
	ex af,af'			;23fe   ; la linea de este tramo...
	ld e,a			;23ff
	ex af,af'			;2400
	ld a,e			;2401   ; ...= la de ahora
	jr tramo_sig		;2402
L_2404:
	ex af,af'			;2404
	jr L_2436		;2405
linea_tramo:		; la linea del siguiente cambio: de 0x245A[n] + 0xC111 / 16
	inc (hl)			;2407   ; uno mas
	add a,a			;2408   ; x 2
	ld e,a			;2409
	ld d,000h		;240a
	ld hl,0245ah		;240c   ; la tabla de 0x245A
	add hl,de			;240f
	ld e,(hl)			;2410   ; la tabla de ese tramo
	inc hl			;2411
	ld d,(hl)			;2412
	ld a,(0c111h)		;2413   ; el punto dentro del tramo
	rra			;2416   ; / 16
	rra			;2417
	rra			;2418
	rra			;2419
	and 00fh		;241a
	add a,e			;241c   ; + la tabla
	ld e,a			;241d
	jr nc,L_2421		;241e
	inc d			;2420
L_2421:
	ld a,(de)			;2421
	inc hl			;2422
tramo_sig:		; el tramo siguiente; si su curva es otra, se pone
	inc ix		;2423   ; la curva siguiente
	ld (ix-002h),a		;2425   ; la linea donde cambia
	pop de			;2428
	pop hl			;2429
	ld a,(ix+000h)		;242a   ; la curva del tramo
	and 03fh		;242d
	cp (ix-001h)		;242f   ; otra?
	call nz,curva_signo		;2432
	ex af,af'			;2435
L_2436:
	dec a			;2436
	jp nz,carretera_linea		;2437
	ret			;243a
curva_signo:		; BC = la curva A con signo
	ld c,a			;243b   ; positiva
	ld b,000h		;243c
	bit 5,a		;243e   ; negativa?
	ret z			;2440
	dec b			;2441   ; B = 0xFF
	or 0c0h		;2442   ; C con el signo
	ld c,a			;2444
	ret			;2445
paso_perspectiva:		; BC = -0xC118 (lo que la carretera se aparta del coche, que pone la camara), HL = 0xC118 x 64: la carretera se corre linea a linea en perspectiva
	ld bc,(0c118h)		;2446   ; 0xC118
	ld h,b			;244a   ; HL = 0xC118
	ld l,c			;244b
	ld a,b			;244c   ; negativo
	cpl			;244d   ; complemento...
	ld b,a			;244e
	ld a,c			;244f
	cpl			;2450   ; ...de las dos partes
	ld c,a			;2451
	inc bc			;2452   ; BC = -0xC118
	add hl,hl			;2453   ; x 64
	add hl,hl			;2454
	add hl,hl			;2455
	add hl,hl			;2456
	add hl,hl			;2457
	add hl,hl			;2458
	ret			;2459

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
	dec l			;24cc
	ld (hl),e			;24cd   ; ...la baja
	dec l			;24ce
	ex de,hl			;24cf
	add hl,bc			;24d0   ; + el paso
	dec a			;24d1   ; las 78
	jr nz,L_24CA		;24d2
	ld a,(0c121h)		;24d4   ; el tramo de la entrada
	ld d,a			;24d7
	ld e,000h		;24d8
	ld hl,(0c111h)		;24da   ; lo que se ha avanzado desde ella...
	and a			;24dd
	sbc hl,de		;24de
	add hl,hl			;24e0   ; ...x 16
	add hl,hl			;24e1
	add hl,hl			;24e2
	add hl,hl			;24e3
	ld c,h			;24e4   ; C = la linea a la que se ha llegado
	ld hl,0c123h		;24e5   ; la linea de 0xC123
	ld a,(hl)			;24e8
	ld de,02537h		;24e9   ; la tabla de lineas
	call 08079h		;24ec   ; -> carg1 suma_de
boxes_linea:		; sube 0xC123 mientras la tabla lo pida (hasta 0x50)
	ld a,(hl)			;24ef   ; la linea de 0xC123
	cp 050h		;24f0   ; al final: se acabo el carril
	jr nc,L_24FC		;24f2
	ld a,(de)			;24f4   ; la de la tabla
	cp c			;24f5   ; aun por debajo?
	jr nc,boxes_tabla		;24f6
	inc (hl)			;24f8   ; una mas
	inc de			;24f9
	jr boxes_linea		;24fa
L_24FC:
	xor a			;24fc
	ld (0c40fh),a		;24fd
	ret			;2500
boxes_tabla:		; la segunda tabla: copia de la primera y, desde la linea 0xC123, + la curva de 0xC4FE
	ld a,(hl)			;2501   ; la linea a la que se llega
	ld hl,0d89fh		;2502   ; la primera tabla
	ld de,0c69fh		;2505   ; la segunda tabla
	sub 050h		;2508   ; desde la linea 0x50...
	jr z,boxes_suma		;250a
	neg		;250c   ; ...hacia atras: las que se copian
	add a,a			;250e   ; x 2 bytes
	ld c,a			;250f
	ld b,000h		;2510
	lddr		;2512   ; copia
boxes_suma:		; 0xC123 lineas con la curva sumada
	ld a,(0c123h)		;2514   ; lineas con la curva sumada
	and a			;2517
	ret z			;2518   ; ninguna
	ld bc,0c4feh		;2519   ; la curva
	dec e			;251c   ; la palabra de arriba
	dec l			;251d
	exx			;251e
	ld b,a			;251f   ; B = las lineas
boxes_suma1:		; una linea (16 bits)
	exx			;2520   ; BC = 0xC4FE, HL = la primera tabla, DE = la segunda
	ld a,(bc)			;2521   ; la curva de 0xC4FE...
	add a,(hl)			;2522   ; ...+ la de la carretera...
	ld (de),a			;2523   ; ...a la segunda tabla
	inc c			;2524   ; el byte alto
	inc l			;2525
	inc e			;2526
	ld a,(bc)			;2527   ; la parte alta
	adc a,(hl)			;2528
	ld (de),a			;2529
	dec c			;252a   ; la palabra de antes
	dec c			;252b
	dec c			;252c
	dec l			;252d
	dec l			;252e
	dec l			;252f
	dec e			;2530
	dec e			;2531
	dec e			;2532
	exx			;2533
	djnz boxes_suma1		;2534   ; las lineas
	ret			;2536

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
	ld de,(0d001h)		;2583
	and a			;2587
	sbc hl,de		;2588   ; - el de antes
	ld (0c436h),hl		;258a   ; 0xC436
	ld a,(0c023h)		;258d   ; la columna de antes...
	ld c,a			;2590
	ld a,(0d002h)		;2591   ; ...y la de ahora
	xor c			;2594   ; hacia el otro lado?
	jp m,L_25B4		;2595
	call piezas_cuantas		;2598
	ld a,b			;259b   ; cuantas
	dec a			;259c   ; una sola columna: nada
	ret z			;259d
	call L_261B		;259e   ; la pieza del borde
	call pieza_y		;25a1   ; su fila
	call pieza_x		;25a4   ; la x de origen
	call pieza_dx		;25a7   ; la de destino
	ld e,010h		;25aa   ; a la fila 0x10, 32 de alto...
	ld c,020h		;25ac
	ld a,003h		;25ae   ; ...de la pagina 3 a la 0
	call 082ceh		;25b0   ; -> carg1 copia
	ret			;25b3
L_25B4:
	call piezas_borde		;25b4   ; cuanto falta
	ld a,b			;25b7
	dec a			;25b8   ; una sola?
	jr z,L_25D0		;25b9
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
L_25EC:
	ld a,002h		;25ec
	ld (0c19eh),a		;25ee
	xor a			;25f1
	ld (0c19dh),a		;25f2
	ld a,(0c039h)		;25f5
	ld hl,027e7h		;25f8
	call 0806bh		;25fb   ; -> carg1 palabra_tabla
	ld de,0c19fh		;25fe
	ld bc,00003h		;2601
	ldir		;2604
	ret			;2606
piezas_cuantas:		; B = las columnas que se ha movido el paisaje + 1 (+ 1 mas hacia la derecha)
	ld a,(0c023h)		;2607   ; la columna de ahora
	ld hl,0d002h		;260a   ; menos la de antes
	sub (hl)			;260d
	jr nc,L_2612		;260e
	neg		;2610   ; sin signo
L_2612:
	inc a			;2612
	ld b,a			;2613
	ld a,(0d000h)		;2614   ; hacia que lado (0xD000)
	and a			;2617
	ret z			;2618
	inc b			;2619
	ret			;261a
L_261B:
	ld a,(0d000h)		;261b   ; el lado
	and a			;261e
	ld a,(0c19dh)		;261f   ; el giro
	jr nz,L_2626		;2622
	add a,002h		;2624   ; el otro borde
L_2626:
	and 003h		;2626
	ld hl,0c19fh		;2628   ; las piezas
	call 08074h		;262b   ; -> carg1 suma_hl
	ld c,(hl)			;262e
	ret			;262f
pieza_y:		; L = (bits 1-2 de la pieza) x 32: la fila en la pagina 3
	ld a,c			;2630   ; la pieza
	and 006h		;2631   ; bits 1-2
	add a,a			;2633   ; x 32
	add a,a			;2634
	add a,a			;2635
	add a,a			;2636
	ld l,a			;2637
	ret			;2638
pieza_x:		; H = la x de origen: la columna (de antes o de ahora, segun el lado) + 128 si la pieza tiene el bit 0
	ld a,c			;2639   ; bit 0 de la pieza: 128
	and 001h		;263a
	rrca			;263c   ; x 128
	ld e,a			;263d
	ld a,(0d000h)		;263e   ; el lado
	and a			;2641
	jr nz,pieza_x2		;2642
	ld a,(0d002h)		;2644   ; la columna de antes
	and 07fh		;2647
	add a,e			;2649   ; + el bit
	ld h,a			;264a   ; H
	ret			;264b
pieza_x2:		; la de ahora
	ld a,(0c023h)		;264c
	and 07fh		;264f
	add a,e			;2651
	ld h,a			;2652
	ret			;2653
pieza_dx:		; D = la x de destino: la columna de antes (o la de ahora)
	ld a,(0d000h)		;2654   ; el lado
	and a			;2657
	jr nz,L_265F		;2658
	ld a,(0d002h)		;265a   ; la de antes
	ld d,a			;265d
	ret			;265e
L_265F:
	ld a,(0c023h)		;265f
	ld d,a			;2662
	ret			;2663
piezas_borde:		; B = lo que falta hasta el borde de la pieza (hacia un lado u otro)
	ld a,(0d002h)		;2664   ; la columna de antes
	and 07fh		;2667
	ld b,a			;2669
	ld a,(0d000h)		;266a   ; el lado
	and a			;266d
	jr nz,L_2676		;266e
	ld a,080h		;2670   ; hasta 128
	sub b			;2672
	inc a			;2673
	ld b,a			;2674
	ret			;2675
L_2676:
	inc b			;2676
	inc b			;2677
	ret			;2678
pieza_x3:		; la x de origen para la segunda copia
	ld a,c			;2679   ; bit 0 de la pieza: 128
	and 001h		;267a
	rrca			;267c   ; x 128
	ld h,a			;267d
	ld a,(0d000h)		;267e   ; el lado
	and a			;2681
	ret nz			;2682
	ld a,(0d002h)		;2683   ; la columna de antes
	and 07fh		;2686
	add a,h			;2688
	ld h,a			;2689   ; H
	ret			;268a
pieza_dx3:		; la x de destino para la segunda copia
	ld a,(0d002h)		;268b   ; la de antes
	ld d,a			;268e
	ld a,(0d000h)		;268f   ; el lado
	and a			;2692
	ret z			;2693
	ld a,d			;2694   ; solo el bit 7
	and 080h		;2695
	ld d,a			;2697
	ret			;2698
L_2699:
	ld a,(0d000h)		;2699
	ld c,001h		;269c
	and a			;269e
	jr z,L_26A3		;269f
	ld c,0ffh		;26a1
L_26A3:
	ld hl,0c19dh		;26a3
	ld a,(hl)			;26a6
	add a,c			;26a7
	and 003h		;26a8
	ld (hl),a			;26aa
	ld c,a			;26ab
	ld hl,0c19eh		;26ac
	inc (hl)			;26af
	ld e,(hl)			;26b0
	ld d,000h		;26b1
	ld hl,027e7h		;26b3
	ld a,(0c039h)		;26b6
	push de			;26b9
	call 0806bh		;26ba   ; -> carg1 palabra_tabla
	pop de			;26bd
	add hl,de			;26be
	ld a,(hl)			;26bf
	cp 0ffh		;26c0
	jr nz,pieza_pon		;26c2
	ld a,001h		;26c4
	ld (0c435h),a		;26c6
	ld (0c19eh),a		;26c9
	and a			;26cc
	sbc hl,de		;26cd
	inc hl			;26cf
	ld a,(hl)			;26d0
pieza_pon:		; en el hueco del borde
	ld b,a			;26d1   ; B = la pieza
	ld a,(0d000h)		;26d2   ; el lado
	and a			;26d5
	ld a,c			;26d6
	jr nz,L_26DB		;26d7
	add a,002h		;26d9   ; el otro borde
L_26DB:
	and 003h		;26db
	ld hl,0c19fh		;26dd
	call 08074h		;26e0   ; -> carg1 suma_hl
	ld (hl),b			;26e3
	ret			;26e4
borde3:		; B = lo que falta hasta el borde (la columna de ahora)
	ld a,(0c023h)		;26e5   ; la columna de ahora
	and 07fh		;26e8
	ld b,a			;26ea
	ld a,(0d000h)		;26eb   ; el lado
	and a			;26ee
	jr nz,borde4		;26ef
	inc b			;26f1   ; + 2
	inc b			;26f2
	ret			;26f3
borde4:		; hacia el otro lado
	ld a,080h		;26f4
	sub b			;26f6
	ld b,a			;26f7
	inc b			;26f8
	ret			;26f9
pieza_x4:		; la x de origen de la pieza nueva
	ld a,c			;26fa   ; bit 0 de la pieza: 128
	and 001h		;26fb
	rrca			;26fd   ; x 128
	ld h,a			;26fe
	ld a,(0d000h)		;26ff   ; el lado
	and a			;2702
	ret z			;2703
	ld a,(0c023h)		;2704   ; la columna de ahora
	and 07fh		;2707
	add a,h			;2709
	ld h,a			;270a   ; H
	ret			;270b
pieza_dx4:		; la x de destino de la pieza nueva
	ld a,(0c023h)		;270c   ; la de ahora
	ld d,a			;270f
	ld a,(0d000h)		;2710   ; el lado
	and a			;2713
	ret nz			;2714
	ld a,d			;2715   ; solo el bit 7
	and 080h		;2716
	ld d,a			;2718
	ret			;2719
L_271A:
	ld hl,(0c112h)		;271a
	ld de,0cc02h		;271d
	add hl,de			;2720
	ld a,(hl)			;2721
	and 03fh		;2722
	jr nz,L_272D		;2724
	ld a,(0c435h)		;2726
	and a			;2729
	jr nz,L_276E		;272a
	ret			;272c
L_272D:
	bit 5,a		;272d
	jr z,L_2745		;272f
	or 0c0h		;2731
	neg		;2733
	call L_2752		;2735
	ld a,001h		;2738
	ld (0d000h),a		;273a
	and a			;273d
	ld a,h			;273e
	sbc hl,de		;273f
	ld (0c022h),hl		;2741
	ret			;2744
L_2745:
	call L_2752		;2745
	xor a			;2748
	ld (0d000h),a		;2749
	ld a,h			;274c
	add hl,de			;274d
	ld (0c022h),hl		;274e
	ret			;2751
L_2752:
	dec a			;2752
	ld hl,027a7h		;2753
	call 0806bh		;2756   ; -> carg1 palabra_tabla
	push hl			;2759
	ld hl,(0c114h)		;275a
	call 05a18h		;275d   ; -> demo1b L_5A18
	pop de			;2760
	ld b,e			;2761
	call 05a27h		;2762   ; -> demo1b multiplica_f
	call 059efh		;2765   ; -> demo1b a_entero
	ld de,(0c022h)		;2768
	ex de,hl			;276c
	ret			;276d
L_276E:
	ld de,(0c022h)		;276e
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
	jr nz,L_278A		;2784
	ld (0c022h),hl		;2786
	ret			;2789
L_278A:
	xor a			;278a
	ld (0c435h),a		;278b
	bit 7,c		;278e
	jr z,L_279E		;2790
	ld l,000h		;2792
	ld a,h			;2794
	xor 080h		;2795
	and 080h		;2797
	ld h,a			;2799
	ld (0c022h),hl		;279a
	ret			;279d
L_279E:
	ld l,000h		;279e
	ld a,h			;27a0
	and 080h		;27a1
	ld (0c022h),hl		;27a3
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
	ld (hl),006h		;2934
	inc hl			;2936
	djnz color_6		;2937
	ld b,010h		;2939   ; 16 trozos
	ld hl,0294ch		;293b   ; sus listas
trozo_sig:		; uno
	push bc			;293e
	push hl			;293f
	call trozo		;2940   ; un trozo
	pop hl			;2943
	ld de,0000dh		;2944   ; 13 bytes por trozo
	add hl,de			;2947
	pop bc			;2948
	djnz trozo_sig		;2949   ; los 16
	ret			;294b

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
	ld bc,0000dh		;2a1f
	ldir		;2a22
	ld de,(0d008h)		;2a24   ; los colores de cada linea
	ld bc,(0d00bh)		;2a28   ; B = lineas, C = la primera
L_2A2C:
	push bc			;2a2c   ; las lineas
	ld l,c			;2a2d   ; L = la linea
	ld a,(0d001h)		;2a2e   ; H = la x
	ld h,a			;2a31
	ld a,(0d005h)		;2a32   ; B = el ancho
	ld b,a			;2a35
	ld a,(de)			;2a36   ; C = el color
	ld c,a			;2a37
	push de			;2a38
	ld a,(0d00ah)		;2a39   ; E = la pagina
	ld e,a			;2a3c
	call 081d2h		;2a3d   ; -> carg1 raya_h_pag
	ld hl,(0d000h)		;2a40   ; x += su paso
	ld de,(0d002h)		;2a43
	add hl,de			;2a47
	ld (0d000h),hl		;2a48
	ld hl,(0d004h)		;2a4b   ; ancho += su paso
	ld de,(0d006h)		;2a4e
	add hl,de			;2a52
	ld (0d004h),hl		;2a53
	pop de			;2a56
	inc de			;2a57   ; el color de la linea siguiente
	pop bc			;2a58
	inc c			;2a59   ; la linea siguiente
	djnz L_2A2C		;2a5a
	ret			;2a5c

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
	ret			;2b03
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
	xor a			;2b1a
	ld (0c190h),a		;2b1b
	call tramo_marca		;2b1e   ; el tramo + 6
	ret z			;2b21   ; nada
	ld hl,00000h		;2b22   ; las cuentas a 0
	ld (0c193h),hl		;2b25
	ld (0c194h),hl		;2b28
	and 040h		;2b2b   ; el bit 6?
	ld a,001h		;2b2d
	jr nz,L_2B33		;2b2f
	ld a,004h		;2b31   ; el bit 7: paso 4
L_2B33:
	ld (0c196h),a		;2b33
	ret			;2b36
evento_1:		; avanza la animacion (tabla 0x2C5C) y cada 4 cuadros baja el desplazamiento vertical; desde el paso 9 de la animacion, al paso 2
	call L_2C3A		;2b37   ; la animacion
	call L_2BFB		;2b3a   ; el desplazamiento
	ld a,(0c190h)		;2b3d   ; 9 o mas?
	cp 009h		;2b40
	ret c			;2b42
L_2B43:
	ld hl,0c196h		;2b43
	inc (hl)			;2b46
	ret			;2b47
evento_2:		; baja el desplazamiento vertical mientras el tramo siga marcado; al acabar, al paso 3
	call desplaz_baja		;2b48   ; baja
	call tramo_marca		;2b4b   ; marcado?
	ret nz			;2b4e
	jr L_2B43		;2b4f
evento_3:		; baja, avanza la animacion y las lineas tapadas; a los 15 pasos, vuelta a esperar
	call desplaz_baja		;2b51
	call L_2C3A		;2b54
	call lineas_tapadas		;2b57
	ld a,(0c190h)		;2b5a   ; 15?
	cp 00fh		;2b5d
	ret c			;2b5f
	xor a			;2b60   ; vuelta a esperar
	ld (0c196h),a		;2b61
	ret			;2b64
evento_4:		; avanza la animacion (tabla 0x2C6F): hasta el paso 23, las lineas tapadas; desde el 23, el desplazamiento vertical en negativo; a los 29, paso 5
	call L_2C35		;2b65   ; la animacion
	ld a,(0c190h)		;2b68   ; 23?
	cp 017h		;2b6b
	push af			;2b6d
	call c,lineas_tapadas		;2b6e
	pop af			;2b71
	call nc,desplaz_neg		;2b72
	ld a,(0c190h)		;2b75   ; 29?
	cp 01dh		;2b78
	ret c			;2b7a
	jr L_2B43		;2b7b
evento_5:		; sube el desplazamiento vertical (hasta 13); a 13, paso 6
	call desplaz_sube		;2b7d
	ld a,(0c029h)		;2b80
	cp 00dh		;2b83
	ret c			;2b85
	jr L_2B43		;2b86
L_2B88:
	call tramo_marca		;2b88
	ret nz			;2b8b
	jr L_2B43		;2b8c
evento_7:		; baja el desplazamiento vertical hasta 0 y vuelta a esperar
	call desplaz_baja0		;2b8e   ; baja
	ld a,(0c029h)		;2b91   ; 0 ya?
	and a			;2b94
	ret nz			;2b95
	xor a			;2b96   ; vuelta a esperar
	ld (0c196h),a		;2b97
	ret			;2b9a
desplaz_neg:		; si las lineas tapadas no cambian, el desplazamiento vertical = - lo de la tabla
	call lineas_tapadas		;2b9b
	ret c			;2b9e
	neg		;2b9f
	ld (0c029h),a		;2ba1
	ret			;2ba4
lineas_tapadas:		; con la animacion en el paso 16 o mas: 0xC03A = 0x2BBE[paso - 16] si es mayor que - desplazamiento; acarreo si no
	ld a,(0c190h)		;2ba5   ; el paso
	sub 010h		;2ba8   ; menos de 16: nada
	ret c			;2baa
	ld hl,02bbeh		;2bab   ; la tabla
	ld e,a			;2bae
	ld d,000h		;2baf
	add hl,de			;2bb1
	ld a,(0c029h)		;2bb2   ; - el desplazamiento
	neg		;2bb5
	cp (hl)			;2bb7
	ret c			;2bb8   ; por debajo: nada
	ld a,(hl)			;2bb9
	ld (0c03ah),a		;2bba   ; las lineas tapadas
	ret			;2bbd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2bbe..0x2bce  (16 bytes)
DATA_2BBE:
	defb 004h,008h,00ch,00fh,013h,017h,01ah,018h,014h,010h,00ch,008h,004h,000h,000h,000h	; 2bbe  ................

; ======================================================================
; CODIGO 0x2bce..0x2be7  (25 bytes)
; ======================================================================


desplaz_sube:		; cuando toca (0x2C0F), el desplazamiento vertical + 1 hasta 13
	call toca		;2bce   ; toca?
	ret nc			;2bd1
	ld hl,0c029h		;2bd2   ; el desplazamiento vertical
	ld a,(hl)			;2bd5
	cp 00dh		;2bd6   ; 13?
	ret nc			;2bd8
	inc (hl)			;2bd9   ; + 1
	ret			;2bda
desplaz_baja0:		; cuando toca, - 1 hasta 0
	call toca		;2bdb   ; toca?
	ret nc			;2bde
	ld hl,0c029h		;2bdf   ; el desplazamiento vertical
	ld a,(hl)			;2be2
	and a			;2be3
	ret z			;2be4   ; 0: ya
	dec (hl)			;2be5   ; - 1
	ret			;2be6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2be7..0x2bfb  (20 bytes)
DATA_2BE7:
	defb 03ah,090h,0c1h,0feh,017h,0d8h,0cdh,00fh,02ch,0d0h,021h,029h,0c0h,07eh,03ch,077h	; 2be7  :.......,.!).~<w
	defb 03dh,0c0h,077h,0c9h	; 2bf7

; ======================================================================
; CODIGO 0x2bfb..0x2c5c  (97 bytes)
; ======================================================================


L_2BFB:
	ld a,(0c003h)		;2bfb
	and 003h		;2bfe
	ret nz			;2c00
desplaz_baja:		; cuando toca, - 1 sin bajar de -24
	call toca		;2c01   ; toca?
	ret nc			;2c04
	ld hl,0c029h		;2c05   ; el desplazamiento vertical
	ld a,(hl)			;2c08
	dec a			;2c09   ; - 1
	cp 0e8h		;2c0a   ; -24?
	ret c			;2c0c
	ld (hl),a			;2c0d
	ret			;2c0e
toca:		; 0xC197 += velocidad x 8; acarreo al pasar de 65535 (cada cierto camino recorrido)
	ld hl,(0c114h)		;2c0f   ; la velocidad
	ld de,(0c197h)		;2c12   ; lo acumulado
	add hl,hl			;2c16   ; x 8
	add hl,hl			;2c17
	add hl,hl			;2c18
	jr c,toca_si		;2c19
	add hl,de			;2c1b
	ld (0c197h),hl		;2c1c
	ret			;2c1f
toca_si:		; acarreo
	add hl,de			;2c20
	ld (0c197h),hl		;2c21
	scf			;2c24
	ret			;2c25
tramo_marca:		; A = bits 6-7 del byte del tramo + 6 (Z si no hay marca)
	ld hl,(0c112h)		;2c26   ; el tramo del jugador
	ld de,0cc02h		;2c29
	add hl,de			;2c2c
	ld de,00006h		;2c2d   ; + 6
	add hl,de			;2c30
	ld a,(hl)			;2c31
	and 0c0h		;2c32
	ret			;2c34
L_2C35:
	ld bc,02c6fh		;2c35
	jr anima		;2c38
L_2C3A:
	ld bc,02c5ch		;2c3a
anima:		; 0xC193-0xC195 += velocidad; 0xC190 = el byte de la tabla por lo recorrido (0xC194 x 2 / 256)
	ld hl,(0c114h)		;2c3d   ; la velocidad
	ld de,(0c193h)		;2c40   ; lo recorrido
	add hl,de			;2c44
	ld (0c193h),hl		;2c45
	ld hl,0c195h		;2c48
	ld a,(hl)			;2c4b
	adc a,000h		;2c4c
	ld (hl),a			;2c4e
	ld hl,(0c194h)		;2c4f   ; lo recorrido...
	add hl,hl			;2c52
	ld l,h			;2c53   ; .../ 128
	ld h,000h		;2c54
	add hl,bc			;2c56
	ld a,(hl)			;2c57   ; el paso
	ld (0c190h),a		;2c58
	ret			;2c5b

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
	ld a,l			;2c85
	and a			;2c86
	ret z			;2c87   ; 0: nada
	cp h			;2c88   ; el mismo: nada
	ret z			;2c89
	dec a			;2c8a
	ret m			;2c8b
	ld hl,02cbch		;2c8c   ; la lista
	call 0806bh		;2c8f   ; -> carg1 palabra_tabla
	ld b,(hl)			;2c92   ; n
	inc hl			;2c93
	push hl			;2c94
	pop ix		;2c95
L_2C97:
	push bc			;2c97
	ld h,(ix+000h)		;2c98   ; SX
	ld l,(ix+001h)		;2c9b   ; SY
	ld d,(ix+002h)		;2c9e   ; DX
	ld e,(ix+003h)		;2ca1   ; DY
	ld b,(ix+004h)		;2ca4   ; ancho
	ld c,(ix+005h)		;2ca7   ; alto
	ld a,001h		;2caa   ; de la pagina 1 a la 0
	push ix		;2cac
	call 082ceh		;2cae   ; -> carg1 copia
	pop ix		;2cb1
	ld de,00006h		;2cb3   ; 6 bytes
	add ix,de		;2cb6
	pop bc			;2cb8
	djnz L_2C97		;2cb9
	ret			;2cbb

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
	ret			;2e69
L_2E6A:
	call coche_dibujo2		;2e6a
	call L_2E71		;2e6d
	ret			;2e70
L_2E71:
	ld a,(0c408h)		;2e71
	ld b,a			;2e74
	ld a,(0c407h)		;2e75
	ld c,a			;2e78
	ld hl,(0c405h)		;2e79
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
	ld de,0c780h		;2e8a
	exx			;2e8d
	ld b,a			;2e8e
coche_sprite:		; uno
	exx			;2e8f   ; HL = la lista
	ld a,(hl)			;2e90   ; Y = linea + dy
	inc hl			;2e91
	add a,c			;2e92
	ld (de),a			;2e93   ; a la tabla
	inc e			;2e94
	ld a,(hl)			;2e95   ; X = x + dx
	inc hl			;2e96
	add a,b			;2e97
	ld (de),a			;2e98   ; a la tabla
	inc e			;2e99   ; 4 bytes por sprite
	inc e			;2e9a
	inc e			;2e9b
	exx			;2e9c
	djnz coche_sprite		;2e9d   ; las n
	exx			;2e9f
	pop af			;2ea0   ; n
	sub 008h		;2ea1   ; los que faltan hasta 8
	neg		;2ea3
	and a			;2ea5
	ret z			;2ea6
	ld b,a			;2ea7   ; B = cuantos
	ld a,0e0h		;2ea8   ; Y = 0xE0
esconde4:		; Y = 0xE0
	ld (de),a			;2eaa   ; Y = 0xE0
	inc e			;2eab   ; 4 bytes por sprite
	inc e			;2eac
	inc e			;2ead
	inc e			;2eae
	djnz esconde4		;2eaf
	ret			;2eb1
coche_dibujo2:		; si la postura (0xC405) ha cambiado (0xC406): las tiras de 64 x 1 (0x2EE2[postura]: en la demo no cuentan los ajustes) a la fila 0xF0 y las de 32 x 1 (0x2F12) a la 0xE0
	ld hl,0c405h		;2eb2   ; la postura
	ld a,(hl)			;2eb5   ; la de antes
	inc l			;2eb6
	cp (hl)			;2eb7   ; la misma: nada
	ret z			;2eb8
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
	ld hl,0c405h		;2ecc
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
	call L_31CC		;3111
	call L_317B		;3114
L_3117:
	ld hl,0c02bh		;3117
	inc (hl)			;311a
	ret			;311b
L_311C:
	call semaforo_sprites		;311c   ; sus sprites
	ld hl,0c02dh		;311f   ; la cuenta
	dec (hl)			;3122
	ret nz			;3123
	call L_3195		;3124   ; los colores
	ld a,01eh		;3127   ; el pitido
	call 09003h		;3129   ; -> son1 entrada_pide
	jr L_3117		;312c
L_312E:
	call semaforo_sprites		;312e
	ld hl,0c02dh		;3131
	dec (hl)			;3134
	ret nz			;3135
	call L_319C		;3136   ; los colores
	ld a,01eh		;3139   ; el pitido
	call 09003h		;313b   ; -> son1 entrada_pide
	jr L_3117		;313e
semaforo_3:		; 60 cuadros; los colores de 0x3256, el efecto 0x1F y la carrera en marcha (0xC02C = 1, 0xC19A = 1)
	call semaforo_sprites		;3140
	ld hl,0c02dh		;3143
	dec (hl)			;3146
	ret nz			;3147
	call L_31A3		;3148   ; los colores
	ld a,01fh		;314b   ; el pitido de salida
	call 09003h		;314d   ; -> son1 entrada_pide
	ld a,001h		;3150   ; 0xC02C = 1: en marcha
	ld (0c02ch),a		;3152
	ld (0c19ah),a		;3155
	jr L_3117		;3158
L_315A:
	call semaforo_sprites		;315a
	ld hl,0c02dh		;315d
	dec (hl)			;3160
	ret nz			;3161
	ld a,008h		;3162
	call 09003h		;3164   ; -> son1 entrada_pide
	ld hl,0c7d8h		;3167
	ld a,0e0h		;316a
	ld b,006h		;316c
quita_uno:		; uno
	ld (hl),a			;316e   ; Y = 0xE0
	inc hl			;316f   ; 4 bytes por sprite
	inc hl			;3170
	inc hl			;3171
	inc hl			;3172
	djnz quita_uno		;3173   ; los 6
	ld a,001h		;3175   ; 0xC043 = 1: se acabo
	ld (0c043h),a		;3177
	ret			;317a
L_317B:
	ld a,03ch		;317b   ; 60 cuadros
	ld (0c02dh),a		;317d
	xor a			;3180   ; bit 16 a 0
	ld (0faf6h),a		;3181
	ld hl,0f160h		;3184   ; los colores...
	ld bc,00020h		;3187
	ld a,00eh		;318a   ; ...0x0E
	call 08bf1h		;318c   ; -> carg1 rellena_vram
	ld a,001h		;318f
	ld (0faf6h),a		;3191
	ret			;3194
L_3195:
	ld a,03ch		;3195
	ld hl,03226h		;3197
	jr L_31A8		;319a
L_319C:
	ld a,03ch		;319c
	ld hl,0323eh		;319e
	jr L_31A8		;31a1
L_31A3:
	ld a,01eh		;31a3
	ld hl,03256h		;31a5
L_31A8:
	ld (0c02dh),a		;31a8   ; la cuenta
	xor a			;31ab   ; bit 16 a 0
	ld (0faf6h),a		;31ac
	push hl			;31af
	ld de,0f160h		;31b0   ; a 0xF160
	ld bc,00020h		;31b3   ; 32 bytes
	call 08bdeh		;31b6   ; -> carg1 ldirvm
	pop hl			;31b9
	ld a,001h		;31ba   ; 0xFAF6 = 1
	ld (0faf6h),a		;31bc
	ret			;31bf
semaforo_sprites:		; los 6 sprites (24 bytes de 0x320E) a 0xC7D8
	ld hl,0320eh		;31c0
	ld de,0c7d8h		;31c3
	ld bc,00018h		;31c6
	ldir		;31c9
	ret			;31cb
L_31CC:
	xor a			;31cc
	ld (0faf6h),a		;31cd
	ld de,0fe00h		;31d0
	ld bc,000c0h		;31d3
	ld hl,03296h		;31d6
	call 08bdeh		;31d9   ; -> carg1 ldirvm
	ld a,00eh		;31dc
	ld bc,00020h		;31de
	ld hl,0f160h		;31e1
	call 08bf1h		;31e4   ; -> carg1 rellena_vram
	ld a,00fh		;31e7
	ld bc,00020h		;31e9
	ld hl,0f580h		;31ec
	call 08bf1h		;31ef   ; -> carg1 rellena_vram
	ld a,006h		;31f2
	ld bc,00020h		;31f4
	ld hl,0f5a0h		;31f7
	call 08bf1h		;31fa   ; -> carg1 rellena_vram
semaforo_copia:		; a 0xC7D8
	ld hl,0320eh		;31fd   ; los 6 sprites...
	ld de,0c7d8h		;3200   ; ...a 0xC7D8...
	ld bc,00018h		;3203   ; ...24 bytes
	ldir		;3206
	ld a,001h		;3208   ; 0xFAF6 = 1
	ld (0faf6h),a		;320a
	ret			;320d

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


L_3356:
	ld hl,03371h		;3356
	ld de,0c7f8h		;3359
	ld bc,00004h		;335c
	ldir		;335f
	ld hl,0f5e0h		;3361
	ld bc,00010h		;3364
	ld a,007h		;3367
	call 08bf1h		;3369   ; -> carg1 rellena_vram
	xor a			;336c
	ld (0c375h),a		;336d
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
	ld hl,0c375h		;3378
	cp (hl)			;337b   ; la misma: nada
	ret z			;337c
	ld (hl),a			;337d
	call aguja_punto		;337e   ; el punto
	call L_33BF		;3381   ; el sprite
	ret			;3384
aguja_punto:		; 0xD000 = 0x339C[min(0xC11B / 2, 0x22)]
	ld a,(0c11bh)		;3385
	rra			;3388   ; / 2
	and 07fh		;3389
	cp 022h		;338b   ; hasta 0x22
	jr c,L_3391		;338d
	ld a,022h		;338f
L_3391:
	ld hl,0339ch		;3391
	call 08074h		;3394   ; -> carg1 suma_hl
	ld a,(hl)			;3397
	ld (0d000h),a		;3398
	ret			;339b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x339c..0x33bf  (35 bytes)
DATA_339C:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 339c  ................
	defb 010h,011h,012h,012h,013h,013h,014h,014h,015h,015h,016h,016h,017h,017h,018h,018h	; 33ac  ................
	defb 019h,019h,01ah	; 33bc

; ======================================================================
; CODIGO 0x33bf..0x33e9  (42 bytes)
; ======================================================================


L_33BF:
	ld a,(0d000h)		;33bf
	ld b,a			;33c2
	add a,a			;33c3
	add a,b			;33c4
	ld hl,033e9h		;33c5
	call 08074h		;33c8   ; -> carg1 suma_hl
	ld a,(hl)			;33cb
	inc hl			;33cc
	ld e,(hl)			;33cd
	inc hl			;33ce
	ld d,(hl)			;33cf
	ex de,hl			;33d0
	ld (0c7f8h),hl		;33d1
	ld l,a			;33d4
	ld h,000h		;33d5
	add hl,hl			;33d7
	add hl,hl			;33d8
	add hl,hl			;33d9
	add hl,hl			;33da
	add hl,hl			;33db
	ld de,06da8h		;33dc
	add hl,de			;33df
	ld de,0ffc0h		;33e0
	ld bc,00020h		;33e3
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
	call L_348C		;3440
	call L_34BD		;3443
	ret			;3446
L_3447:
	ld hl,0c183h		;3447
	ld de,0cb95h		;344a
	ld b,003h		;344d
L_344F:
	ld a,00fh		;344f
	and (hl)			;3451
	ld (de),a			;3452
	inc de			;3453
	ld a,(hl)			;3454
	rlca			;3455
	rlca			;3456
	rlca			;3457
	rlca			;3458
	and 00fh		;3459
	ld (de),a			;345b
	inc de			;345c
	inc hl			;345d
	djnz L_344F		;345e
	ret			;3460
L_3461:
	ld a,(0c103h)		;3461
	cp 00bh		;3464
	jr c,L_346A		;3466
	ld a,00bh		;3468
L_346A:
	ld hl,034d4h		;346a
	call 0806bh		;346d   ; -> carg1 palabra_tabla
	ld bc,00006h		;3470
	ld de,0cb9bh		;3473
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


L_348C:
	ld de,0cb95h		;348c
	ld hl,0cb9bh		;348f
	ld b,00ah		;3492
	call L_34A3		;3494
	ld (0cba1h),a		;3497
	ld b,006h		;349a
	call L_34A3		;349c
	ld (0cba2h),a		;349f
	ret			;34a2
L_34A3:
	ld a,(de)			;34a3
	sub (hl)			;34a4
	inc hl			;34a5
	inc de			;34a6
	jr nc,L_34AC		;34a7
	dec (hl)			;34a9
	add a,00ah		;34aa
L_34AC:
	ld c,a			;34ac
	ld a,(de)			;34ad
	sub (hl)			;34ae
	inc hl			;34af
	inc de			;34b0
	jr nc,L_34B5		;34b1
	dec (hl)			;34b3
	add a,b			;34b4
L_34B5:
	rla			;34b5
	rla			;34b6
	rla			;34b7
	rla			;34b8
	and 0f0h		;34b9
	or c			;34bb
	ret			;34bc
L_34BD:
	ld a,(0cba3h)		;34bd
	cp 00ah		;34c0
	ret nc			;34c2
	ld hl,0cba1h		;34c3
	ld de,0a8c8h		;34c6
	call L_1B1C		;34c9
	inc hl			;34cc
	ld de,090c8h		;34cd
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
