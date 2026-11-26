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


L_0200:
	call L_185F		;0200
	call L_18B0		;0203
	ld a,(0c00fh)		;0206
	call 08075h		;0209   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x020c..0x022f  (35 bytes)
DATA_020C:
	defb 02fh,002h,0d6h,002h,02dh,003h,045h,003h,025h,004h,025h,004h,055h,004h,075h,004h	; 020c  /...-.E.%.%.U.u.
	defb 080h,004h,0d5h,004h,03ah,00fh,0c0h,0feh,003h,0d8h,0cdh,048h,029h,03eh,007h,032h	; 021c  ....:......H)>.2
	defb 00fh,0c0h,0c9h	; 022c

; ======================================================================
; CODIGO 0x022f..0x034b  (284 bytes)
; ======================================================================


L_022F:
	xor a			;022f
	ld (0c05ah),a		;0230
	call L_0268		;0233
	call L_18D3		;0236
	call L_0272		;0239
	call L_0285		;023c
	call 08116h		;023f   ; -> carg2 apaga_pantalla
	call L_16DA		;0242
	ld a,001h		;0245
	call L_1B5B		;0247
	call L_186C		;024a
	call L_1735		;024d
	call L_16B4		;0250
	call L_17CD		;0253
	call L_089C		;0256
	call L_1C26		;0259
L_025C:
	ld hl,0c00fh		;025c
	inc (hl)			;025f
L_0260:
	xor a			;0260
	ld (0c300h),a		;0261
	ld (0c301h),a		;0264
	ret			;0267
L_0268:
	ld a,(0c059h)		;0268
	and a			;026b
	ret z			;026c
	xor a			;026d
	ld (0c058h),a		;026e
	ret			;0271
L_0272:
	ld a,(0c058h)		;0272
	and a			;0275
	ret nz			;0276
	ld hl,0c300h		;0277
	ld de,0c301h		;027a
	ld bc,l02ffh		;027d
	ld (hl),000h		;0280
	ldir		;0282
	ret			;0284
L_0285:
	ld hl,00000h		;0285
	ld (0c05dh),hl		;0288
	ld a,h			;028b
	ld (0c05fh),a		;028c
	ld (0c352h),a		;028f
	ld hl,0c058h		;0292
	ld a,(hl)			;0295
	and a			;0296
	ld (0c320h),a		;0297
	ret nz			;029a
	xor a			;029b
	ld (0c350h),a		;029c
	ld (0c351h),a		;029f
	ld (0c35ah),a		;02a2
	ld (0c039h),a		;02a5
	ld (0c322h),a		;02a8
	ld a,001h		;02ab
	ld (0c356h),a		;02ad
	ld (0c358h),a		;02b0
	ld (0c359h),a		;02b3
	ld a,003h		;02b6
	ld (0c355h),a		;02b8
	ld (0c357h),a		;02bb
	ld a,004h		;02be
	ld (0c353h),a		;02c0
	ld a,0ffh		;02c3
	ld (0c170h),a		;02c5
	ld hl,0c140h		;02c8
	ld de,0c141h		;02cb
	ld bc,0002fh		;02ce
	ld (hl),000h		;02d1
	ldir		;02d3
	ret			;02d5
L_02D6:
	ld a,(0c320h)		;02d6
	and a			;02d9
	jr nz,L_02DE		;02da
	jr L_0321		;02dc
L_02DE:
	ld a,(0c047h)		;02de
	and a			;02e1
	jr nz,L_0321		;02e2
	ld a,(0c04eh)		;02e4
	and a			;02e7
	jr z,L_0300		;02e8
	ld a,003h		;02ea
	ld (0c00fh),a		;02ec
	ld a,002h		;02ef
	ld (0c300h),a		;02f1
	xor a			;02f4
	ld (0c301h),a		;02f5
	call 08116h		;02f8   ; -> carg2 apaga_pantalla
	xor a			;02fb
	call L_1B5B		;02fc
L_02FF:
	ret			;02ff
L_0300:
	ld a,003h		;0300
	ld (0c00fh),a		;0302
	ld a,004h		;0305
	ld (0c300h),a		;0307
	xor a			;030a
	ld (0c301h),a		;030b
	ld hl,0c323h		;030e
	ld de,0c05dh		;0311
	ld bc,00003h		;0314
	ldir		;0317
	call 08116h		;0319   ; -> carg2 apaga_pantalla
	xor a			;031c
	call L_1B5B		;031d
	ret			;0320
L_0321:
	xor a			;0321
	call L_1B5B		;0322
	ld a,004h		;0325
	call 09003h		;0327   ; -> son2fm entrada_pide o son2 L_9003
	jp L_025C		;032a
L_032D:
	call L_0CDC		;032d
	ld a,(0c310h)		;0330
	and a			;0333
	ret z			;0334
	ld a,001h		;0335
	ld (0c058h),a		;0337
	ld a,(0c047h)		;033a
	add a,003h		;033d
	ld (0c00fh),a		;033f
	jp L_0260		;0342
L_0345:
	ld a,(0c300h)		;0345
	call 08075h		;0348   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x034b..0x035d  (18 bytes)
DATA_034B:
	defb 05dh,003h,0bch,003h,0c2h,003h,0c8h,003h,0f7h,003h,011h,004h,016h,004h,01bh,004h	; 034b  ]...............
	defb 08ah,003h	; 035b

; ======================================================================
; CODIGO 0x035d..0x042b  (206 bytes)
; ======================================================================


L_035D:
	call L_0593		;035d
	ld a,(0c310h)		;0360
	and a			;0363
	ret z			;0364
	ld a,(0c33ch)		;0365
	and a			;0368
	jr z,L_0375		;0369
	ld a,008h		;036b
	ld (0c300h),a		;036d
	xor a			;0370
	ld (0c301h),a		;0371
	ret			;0374
L_0375:
	xor a			;0375
	ld (0c039h),a		;0376
	xor a			;0379
	ld (0c05ch),a		;037a
	jp L_0439		;037d
L_0380:
	ld hl,0c300h		;0380
	inc (hl)			;0383
	inc (hl)			;0384
	xor a			;0385
	ld (0c301h),a		;0386
	ret			;0389
L_038A:
	call L_0678		;038a
	ld a,(0c310h)		;038d
	and a			;0390
	ret z			;0391
	ld a,(0c05ch)		;0392
	and a			;0395
	jr z,L_03A5		;0396
	inc a			;0398
	jr z,L_03AE		;0399
	ld a,002h		;039b
	ld (0c300h),a		;039d
	xor a			;03a0
	ld (0c301h),a		;03a1
	ret			;03a4
L_03A5:
	xor a			;03a5
	ld (0c33ch),a		;03a6
	ld (0c300h),a		;03a9
	jr L_0375		;03ac
L_03AE:
	xor a			;03ae
	ld (0c05ch),a		;03af
	ld (0c33ch),a		;03b2
	ld (0c300h),a		;03b5
	ld (0c301h),a		;03b8
	ret			;03bb
L_03BC:
	call L_0DD3		;03bc
	jp L_0434		;03bf
L_03C2:
	call L_0FA1		;03c2
	jp L_0434		;03c5
L_03C8:
	ld a,(0c301h)		;03c8
	and a			;03cb
	jr nz,L_03EA		;03cc
	ld a,(0c007h)		;03ce
	and 030h		;03d1
	ret z			;03d3
	ld a,011h		;03d4
	call 09003h		;03d6   ; -> son2fm entrada_pide o son2 L_9003
	ld a,03ch		;03d9
	ld (0c308h),a		;03db
	ld a,(0c039h)		;03de
	and a			;03e1
	call nz,L_1778		;03e2
	ld hl,0c301h		;03e5
	inc (hl)			;03e8
	ret			;03e9
L_03EA:
	ld hl,0c308h		;03ea
	dec (hl)			;03ed
	ret nz			;03ee
	ld a,(0c039h)		;03ef
	and a			;03f2
	jr nz,$+70		;03f3
	jr L_0380		;03f5
L_03F7:
	call L_0556		;03f7
	ld a,(0c310h)		;03fa
	and a			;03fd
	ret z			;03fe
	ld a,(0c33bh)		;03ff
	and a			;0402
	jp z,L_0380		;0403
	ld hl,0c300h		;0406
	inc (hl)			;0409
	inc (hl)			;040a
	inc (hl)			;040b
	xor a			;040c
	ld (0c301h),a		;040d
	ret			;0410
L_0411:
	call L_2359		;0411
	jr $+32		;0414
L_0416:
	call L_278F		;0416
	jr $+27		;0419
L_041B:
	call L_050D		;041b
	ld a,(0c310h)		;041e
	and a			;0421
	ret z			;0422
	jr $+44		;0423
L_0425:
	ld a,(0c300h)		;0425
	call 08075h		;0428   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x042b..0x0431  (6 bytes)
DATA_042B:
	defb 031h,004h,042h,004h,047h,004h	; 042b

; ======================================================================
; CODIGO 0x0431..0x045b  (42 bytes)
; ======================================================================


L_0431:
	call L_0FDC		;0431
L_0434:
	ld a,(0c310h)		;0434
	and a			;0437
	ret z			;0438
L_0439:
	ld hl,0c300h		;0439
	inc (hl)			;043c
	xor a			;043d
	ld (0c301h),a		;043e
	ret			;0441
L_0442:
	call L_2359		;0442
	jr L_0434		;0445
L_0447:
	call L_278F		;0447
	ld a,(0c310h)		;044a
	and a			;044d
	ret z			;044e
L_044F:
	ld a,007h		;044f
	ld (0c00fh),a		;0451
	ret			;0454
L_0455:
	ld a,(0c300h)		;0455
	call 08075h		;0458   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x045b..0x0463  (8 bytes)
DATA_045B:
	defb 063h,004h,069h,004h,06eh,004h,073h,004h	; 045b  c.i.n.s.

; ======================================================================
; CODIGO 0x0463..0x04ac  (73 bytes)
; ======================================================================


L_0463:
	call L_0FDC		;0463
	jp L_0434		;0466
L_0469:
	call L_26B5		;0469
	jr $-56		;046c
L_046E:
	call L_278F		;046e
	jr $-61		;0471
L_0473:
	jr $-36		;0473
L_0475:
	call L_1735		;0475
	ld a,001h		;0478
	call 09003h		;047a   ; -> son2fm entrada_pide o son2 L_9003
	jp L_025C		;047d
L_0480:
	call L_1778		;0480
	call L_320B		;0483
	ld a,(0c339h)		;0486
	add a,a			;0489
	add a,a			;048a
	ld b,a			;048b
	ld a,(0c33ah)		;048c
	add a,b			;048f
	ld (0c060h),a		;0490
	ld a,(0c322h)		;0493
	ld (0c0a3h),a		;0496
	call L_21B8		;0499
	xor a			;049c
	ld (0c022h),a		;049d
	call L_16B1		;04a0
	ld hl,004ach		;04a3
	call 08476h		;04a6   ; -> carg2 escribe
	jp L_025C		;04a9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x04ac..0x04d5  (41 bytes)
DATA_04AC:
	defb 020h,040h,050h,04ch,045h,041h,053h,045h,000h,053h,045h,054h,000h,044h,049h,053h	; 04ac   @PLEASE.SET.DIS
	defb 04bh,000h,042h,0feh,030h,050h,041h,04eh,044h,000h,050h,055h,053h,048h,000h,053h	; 04bc  K.B.0PAND.PUSH.S
	defb 050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 04cc  PACE.KEY.

; ======================================================================
; CODIGO 0x04d5..0x0503  (46 bytes)
; ======================================================================


L_04D5:
	ld a,(0c007h)		;04d5
	and 030h		;04d8
	ret z			;04da
	call 08116h		;04db   ; -> carg2 apaga_pantalla
	ld a,032h		;04de
	ld (0c08fh),a		;04e0
	call 08f8bh		;04e3   ; -> carg2 que_disco
	ld a,(0c08eh)		;04e6
	and a			;04e9
	jr z,L_04EF		;04ea
	jp 08109h		;04ec   ; -> carg2 enciende_pantalla
L_04EF:
	ld hl,004ach		;04ef
	call 0847ah		;04f2   ; -> carg2 borra_texto
	call 08109h		;04f5   ; -> carg2 enciende_pantalla
	ld hl,00503h		;04f8
	call 08476h		;04fb   ; -> carg2 escribe
	xor a			;04fe
	ld (0c018h),a		;04ff
	ret			;0502

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0503..0x050d  (10 bytes)
DATA_0503:
	defb 064h,060h,04ch,04fh,041h,044h,049h,04eh,047h,0ffh	; 0503  d`LOADING.

; ======================================================================
; CODIGO 0x050d..0x0513  (6 bytes)
; ======================================================================


L_050D:
	ld a,(0c301h)		;050d
	call 08075h		;0510   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0513..0x051b  (8 bytes)
DATA_0513:
	defb 01bh,005h,032h,005h,0c2h,005h,0efh,005h	; 0513  ..2.....

; ======================================================================
; CODIGO 0x051b..0x055c  (65 bytes)
; ======================================================================


L_051B:
	xor a			;051b
	ld (0c310h),a		;051c
	ld a,(0c33bh)		;051f
	and a			;0522
	jr nz,L_052D		;0523
	ld a,001h		;0525
	call 09003h		;0527   ; -> son2fm entrada_pide o son2 L_9003
	jp L_05BD		;052a
L_052D:
	call L_05BD		;052d
	jr L_0546		;0530
L_0532:
	call 08116h		;0532   ; -> carg2 apaga_pantalla
	call L_176D		;0535
	call L_089C		;0538
	call L_1735		;053b
	ld a,004h		;053e
	call 09003h		;0540   ; -> son2fm entrada_pide o son2 L_9003
	call 08109h		;0543   ; -> carg2 enciende_pantalla
L_0546:
	ld hl,00641h		;0546
	ld (0c313h),hl		;0549
	ld hl,0c04eh		;054c
	ld (hl),000h		;054f
	ld (0c315h),hl		;0551
	jr $+89		;0554
L_0556:
	ld a,(0c301h)		;0556
	call 08075h		;0559   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x055c..0x0564  (8 bytes)
DATA_055C:
	defb 064h,005h,06fh,005h,0c2h,005h,0ebh,005h	; 055c  d.o.....

; ======================================================================
; CODIGO 0x0564..0x0599  (53 bytes)
; ======================================================================


L_0564:
	ld a,001h		;0564
	call 09003h		;0566   ; -> son2fm entrada_pide o son2 L_9003
	xor a			;0569
	ld (0c310h),a		;056a
	jr $+80		;056d
L_056F:
	ld hl,00622h		;056f
	ld (0c313h),hl		;0572
	ld hl,0c33bh		;0575
	ld (hl),000h		;0578
	ld (0c315h),hl		;057a
	call 08116h		;057d   ; -> carg2 apaga_pantalla
	call L_176D		;0580
	call L_089C		;0583
	call L_1735		;0586
	ld a,004h		;0589
	call 09003h		;058b   ; -> son2fm entrada_pide o son2 L_9003
	call 08109h		;058e   ; -> carg2 enciende_pantalla
	jr $+35		;0591
L_0593:
	ld a,(0c301h)		;0593
	call 08075h		;0596   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0599..0x059f  (6 bytes)
DATA_0599:
	defb 09fh,005h,0c2h,005h,0efh,005h	; 0599

; ======================================================================
; CODIGO 0x059f..0x0608  (105 bytes)
; ======================================================================


L_059F:
	ld hl,00608h		;059f
	ld (0c313h),hl		;05a2
	ld hl,0c33ch		;05a5
	ld (hl),000h		;05a8
	ld (0c315h),hl		;05aa
L_05AD:
	xor a			;05ad
	ld (0c310h),a		;05ae
	call L_1724		;05b1
L_05B4:
	ld hl,(0c313h)		;05b4
	call L_180A		;05b7
	call L_0660		;05ba
L_05BD:
	ld hl,0c301h		;05bd
	inc (hl)			;05c0
	ret			;05c1
L_05C2:
	ld a,(0c007h)		;05c2
	and 030h		;05c5
	jr nz,L_05DF		;05c7
	ld hl,(0c315h)		;05c9
	ld a,(hl)			;05cc
	call L_3E64		;05cd
	ld hl,(0c315h)		;05d0
	cp (hl)			;05d3
	ret z			;05d4
	ld (hl),a			;05d5
	call L_0660		;05d6
	ld a,010h		;05d9
	call 09003h		;05db   ; -> son2fm entrada_pide o son2 L_9003
	ret			;05de
L_05DF:
	ld a,011h		;05df
	call 09003h		;05e1   ; -> son2fm entrada_pide o son2 L_9003
	ld a,03ch		;05e4
	ld (0c308h),a		;05e6
	jr L_05BD		;05e9
L_05EB:
	xor a			;05eb
	ld (0c321h),a		;05ec
L_05EF:
	call L_0672		;05ef
	ld a,(0c003h)		;05f2
	bit 2,a		;05f5
	call nz,L_0660		;05f7
	ld hl,0c308h		;05fa
	dec (hl)			;05fd
	ret nz			;05fe
	call L_0660		;05ff
	ld a,001h		;0602
	ld (0c310h),a		;0604
	ret			;0607

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0608..0x0660  (88 bytes)
DATA_0608:
	defb 058h,090h,000h,04eh,045h,057h,000h,053h,045h,041h,053h,04fh,04eh,0feh,058h,0a8h	; 0608  X..NEW.SEASON.X.
	defb 000h,043h,04fh,04eh,054h,049h,04eh,055h,045h,0ffh,058h,090h,000h,043h,048h,041h	; 0618  .CONTINUE.X..CHA
	defb 04eh,047h,045h,000h,053h,045h,054h,054h,049h,04eh,047h,0feh,058h,0a8h,000h,04eh	; 0628  NGE.SETTING.X..N
	defb 04fh,000h,043h,048h,041h,04eh,047h,045h,0ffh,058h,090h,000h,050h,052h,041h,043h	; 0638  O.CHANGE.X..PRAC
	defb 054h,049h,043h,045h,0feh,058h,0a8h,000h,052h,041h,043h,045h,0ffh,030h,060h,059h	; 0648  TICE.X..RACE.0`Y
	defb 045h,053h,0feh,030h,070h,04eh,04fh,0ffh	; 0658  ES.0pNO.

; ======================================================================
; CODIGO 0x0660..0x066e  (14 bytes)
; ======================================================================


L_0660:
	ld hl,(0c315h)		;0660
	ld a,(hl)			;0663
	ld hl,0066eh		;0664
	call 08062h		;0667   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;066a
	ret			;066d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x066e..0x0672  (4 bytes)
DATA_066E:
	defb 090h,050h,0a8h,050h	; 066e

; ======================================================================
; CODIGO 0x0672..0x067e  (12 bytes)
; ======================================================================


L_0672:
	ld hl,0c780h		;0672
	ld (hl),0e0h		;0675
	ret			;0677
L_0678:
	ld a,(0c301h)		;0678
	call 08075h		;067b   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x067e..0x0688  (10 bytes)
DATA_067E:
	defb 088h,006h,096h,006h,0e6h,006h,02bh,007h,0a2h,007h	; 067e  ......+...

; ======================================================================
; CODIGO 0x0688..0x07cf  (327 bytes)
; ======================================================================


L_0688:
	xor a			;0688
	ld (0c310h),a		;0689
	ld a,001h		;068c
	call 09003h		;068e   ; -> son2fm entrada_pide o son2 L_9003
L_0691:
	ld hl,0c301h		;0691
	inc (hl)			;0694
	ret			;0695
L_0696:
	ld hl,00100h		;0696
	ld de,00440h		;0699
	call 0892bh		;069c   ; -> carg2 lee_d000
	ld hl,0d1ffh		;069f
	ld de,0d3ffh		;06a2
	ld bc,00200h		;06a5
	lddr		;06a8
	ld a,004h		;06aa
	call 09003h		;06ac   ; -> son2fm entrada_pide o son2 L_9003
	call L_1724		;06af
	ld a,(0d200h)		;06b2
	and a			;06b5
	jr z,L_06D2		;06b6
	cp 005h		;06b8
	jr nc,L_06D2		;06ba
	ld a,001h		;06bc
	ld (0c05ch),a		;06be
	call L_0880		;06c1
	call L_185F		;06c4
	ld hl,007cfh		;06c7
	call L_180A		;06ca
	call L_0836		;06cd
	jr L_0691		;06d0
L_06D2:
	ld a,012h		;06d2
	call 09003h		;06d4   ; -> son2fm entrada_pide o son2 L_9003
	xor a			;06d7
	ld (0c05ch),a		;06d8
	ld a,05ah		;06db
	ld (0c306h),a		;06dd
	ld a,004h		;06e0
	ld (0c301h),a		;06e2
	ret			;06e5
L_06E6:
	ld a,(0c007h)		;06e6
	and 030h		;06e9
	jr nz,L_0711		;06eb
	ld a,(0c05ch)		;06ed
	dec a			;06f0
	call L_3EAB		;06f1
	inc a			;06f4
	ld hl,0c05ch		;06f5
	cp (hl)			;06f8
	ret z			;06f9
	ld (hl),a			;06fa
	ld a,010h		;06fb
	call 09003h		;06fd   ; -> son2fm entrada_pide o son2 L_9003
	call L_0880		;0700
	ret			;0703
L_0704:
	ld a,012h		;0704
	call 09003h		;0706   ; -> son2fm entrada_pide o son2 L_9003
	ld a,0ffh		;0709
	ld (0c05ch),a		;070b
	jp L_079C		;070e
L_0711:
	and 010h		;0711
	jr z,L_0704		;0713
	ld a,(0c05ch)		;0715
	dec a			;0718
	ld hl,0d200h		;0719
	cp (hl)			;071c
	ret nc			;071d
	ld a,011h		;071e
	call 09003h		;0720   ; -> son2fm entrada_pide o son2 L_9003
	ld hl,0c308h		;0723
	ld (hl),03ch		;0726
	jp L_0691		;0728
L_072B:
	call L_0896		;072b
	ld a,(0c003h)		;072e
	bit 2,a		;0731
	call nz,L_0880		;0733
	ld hl,0c308h		;0736
	dec (hl)			;0739
	ret nz			;073a
	call L_0880		;073b
	ld a,(0c05ch)		;073e
	dec a			;0741
	and 003h		;0742
	rrca			;0744
	rrca			;0745
	ld h,000h		;0746
	ld l,a			;0748
	add hl,hl			;0749
	ld de,0d201h		;074a
	add hl,de			;074d
	ld de,0d201h		;074e
	ld bc,00080h		;0751
	ldir		;0754
	ld hl,0d206h		;0756
	ld de,0c350h		;0759
	ld bc,0000bh		;075c
	ldir		;075f
	ld hl,0d211h		;0761
	ld de,0c170h		;0764
	ld bc,0000ch		;0767
	ldir		;076a
	ld hl,0d201h		;076c
	ld a,(hl)			;076f
	ld (0c039h),a		;0770
	inc hl			;0773
	ld a,(hl)			;0774
	ld (0c339h),a		;0775
	inc hl			;0778
	ld a,(hl)			;0779
	ld (0c33ah),a		;077a
	inc hl			;077d
	ld e,(hl)			;077e
	inc hl			;077f
	ld d,(hl)			;0780
	ex de,hl			;0781
	ld (0c150h),hl		;0782
	ld hl,0d221h		;0785
	ld de,0c140h		;0788
	ld bc,00010h		;078b
	ldir		;078e
	ld de,0c150h		;0790
	ld bc,00020h		;0793
	ldir		;0796
	xor a			;0798
	ld (0c352h),a		;0799
L_079C:
	ld a,001h		;079c
	ld (0c310h),a		;079e
	ret			;07a1
L_07A2:
	ld a,(0c306h)		;07a2
	ld b,a			;07a5
	and 007h		;07a6
	call z,L_07B2		;07a8
	ld hl,0c306h		;07ab
	dec (hl)			;07ae
	ret nz			;07af
	jr L_079C		;07b0
L_07B2:
	ld hl,0082ah		;07b2
	bit 3,b		;07b5
	jp z,L_180A		;07b7
	ld b,008h		;07ba
	ld de,058a0h		;07bc
L_07BF:
	ld c,b			;07bf
	ld a,03fh		;07c0
	ld b,000h		;07c2
	call L_1831		;07c4
	ld b,c			;07c7
	ld a,d			;07c8
	add a,008h		;07c9
	ld d,a			;07cb
	djnz L_07BF		;07cc
	ret			;07ce

; ----------------------------------------------------------------------
; DATOS sin identificar  0x07cf..0x0836  (103 bytes)
DATA_07CF:
	defb 030h,090h,000h,053h,045h,04ch,045h,043h,054h,000h,045h,04eh,054h,052h,059h,000h	; 07cf  0..SELECT.ENTRY.
	defb 04eh,055h,04dh,042h,045h,052h,0feh,030h,0a0h,000h,031h,0feh,090h,0a0h,000h,052h	; 07df  NUMBER.0..1....R
	defb 05bh,0feh,0c8h,0a0h,000h,050h,05bh,0feh,030h,0a8h,000h,032h,0feh,090h,0a8h,000h	; 07ef  [....P[.0..2....
	defb 052h,05bh,0feh,0c8h,0a8h,000h,050h,05bh,0feh,030h,0b0h,000h,033h,0feh,090h,0b0h	; 07ff  R[....P[.0..3...
	defb 000h,052h,05bh,0feh,0c8h,0b0h,000h,050h,05bh,0feh,030h,0b8h,000h,034h,0feh,090h	; 080f  .R[....P[.0..4..
	defb 0b8h,000h,052h,05bh,0feh,0c8h,0b8h,000h,050h,05bh,0ffh,058h,0a0h,000h,04eh,04fh	; 081f  ..R[....P[.X..NO
	defb 000h,045h,04eh,054h,052h,059h,0ffh	; 082f

; ======================================================================
; CODIGO 0x0836..0x088e  (88 bytes)
; ======================================================================


L_0836:
	ld a,(0d200h)		;0836
	ld b,a			;0839
	ld hl,0d201h		;083a
	ld e,0a0h		;083d
L_083F:
	push bc			;083f
	ld (0d010h),hl		;0840
	ld a,e			;0843
	ld (0d012h),a		;0844
	ld d,0a0h		;0847
	call L_1C05		;0849
	ld hl,(0d010h)		;084c
	ld bc,00003h		;084f
	add hl,bc			;0852
	ld d,0d8h		;0853
	ld a,(0d012h)		;0855
	ld e,a			;0858
	call L_1B92		;0859
	ld hl,(0d010h)		;085c
	ld bc,00010h		;085f
	add hl,bc			;0862
	ld d,040h		;0863
	ld a,(0d012h)		;0865
	ld e,a			;0868
	ld bc,000ffh		;0869
	call L_1819		;086c
	ld a,(0d012h)		;086f
	add a,008h		;0872
	ld e,a			;0874
	ld hl,(0d010h)		;0875
	ld bc,00080h		;0878
	add hl,bc			;087b
	pop bc			;087c
	djnz L_083F		;087d
	ret			;087f
L_0880:
	ld a,(0c05ch)		;0880
	dec a			;0883
	ld hl,0088eh		;0884
	call 08062h		;0887   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;088a
	ret			;088d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x088e..0x0896  (8 bytes)
DATA_088E:
	defb 0a0h,028h,0a8h,028h,0b0h,028h,0b8h,028h	; 088e  .(.(.(.(

; ======================================================================
; CODIGO 0x0896..0x08ab  (21 bytes)
; ======================================================================


L_0896:
	ld hl,0c780h		;0896
	ld (hl),0e0h		;0899
	ret			;089b
L_089C:
	ld ix,008abh		;089c
	call L_0BC1		;08a0
	ld ix,008b1h		;08a3
	call L_0C53		;08a7
	ret			;08aa

; ----------------------------------------------------------------------
; DATOS sin identificar  0x08ab..0x08ec  (65 bytes)
DATA_08AB:
	defb 030h,000h,000h,000h,000h,0ffh,050h,000h,020h,000h,080h,000h,040h,040h,000h,080h	; 08ab  0.....P. ...@@..
	defb 040h,040h,040h,000h,080h,080h,040h,040h,000h,080h,0c0h,040h,040h,000h,0c0h,000h	; 08bb  @@@...@@...@@...
	defb 014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,040h,014h,040h,002h,000h,000h,02ch	; 08cb  .@...,@..@.@...,
	defb 040h,000h,0c0h,080h,014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,0c0h,014h,040h	; 08db  @....@...,@....@
	defb 0ffh	; 08eb

; ======================================================================
; CODIGO 0x08ec..0x096a  (126 bytes)
; ======================================================================


L_08EC:
	call L_1778		;08ec
	call 08109h		;08ef   ; -> carg2 enciende_pantalla
	ld a,(0c321h)		;08f2
	cp 002h		;08f5
	jr nc,L_091B		;08f7
	call L_0958		;08f9
	ld ix,009eeh		;08fc
	call L_0C53		;0900
	call 08116h		;0903   ; -> carg2 apaga_pantalla
	call L_176D		;0906
	ld ix,00a10h		;0909
	call L_0C53		;090d
	ld ix,0096ah		;0910
	call L_0C53		;0914
	call L_093F		;0917
	ret			;091a
L_091B:
	ld ix,0096ah		;091b
	call L_0C53		;091f
	push hl			;0922
	call 08116h		;0923   ; -> carg2 apaga_pantalla
	call L_176D		;0926
	pop hl			;0929
	call L_093F		;092a
	ld ix,009eeh		;092d
	call L_0C53		;0931
	ld ix,00a10h		;0934
	call L_0C53		;0938
	call L_0958		;093b
	ret			;093e
L_093F:
	ld a,001h		;093f
	ld (0faf6h),a		;0941
	ld de,0d800h		;0944
	ld b,0f2h		;0947
	call 08437h		;0949   ; -> carg2 copia_bloques
	ld de,0a050h		;094c
	ld bc,02015h		;094f
	ld a,003h		;0952
	call 082f3h		;0954   ; -> carg2 manda_bytes
	ret			;0957
L_0958:
	ld ix,00a5eh		;0958
	ld a,(0c351h)		;095c
	and a			;095f
	jr nz,L_0966		;0960
	ld ix,00a8ah		;0962
L_0966:
	call L_0C53		;0966
	ret			;0969

; ----------------------------------------------------------------------
; DATOS sin identificar  0x096a..0x0ab6  (332 bytes)
DATA_096A:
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


L_0AB6:
	call L_1778		;0ab6
	call 08109h		;0ab9   ; -> carg2 enciende_pantalla
	ld ix,00b70h		;0abc
	call L_0BC1		;0ac0
	call 08116h		;0ac3   ; -> carg2 apaga_pantalla
	ld ix,00b6ah		;0ac6
	call L_0BC1		;0aca
	ld ix,00b7ch		;0acd
	call L_0C53		;0ad1
	ld ix,00bb0h		;0ad4
	call L_3DE7		;0ad8
	ret			;0adb
L_0ADC:
	call L_1778		;0adc
	call 08109h		;0adf   ; -> carg2 enciende_pantalla
	ld ix,00b08h		;0ae2
	call L_0BC1		;0ae6
	call 08116h		;0ae9   ; -> carg2 apaga_pantalla
	ld ix,00b02h		;0aec
	call L_0BC1		;0af0
	ld ix,00b1ah		;0af3
	call L_0C53		;0af7
	ld ix,00b54h		;0afa
	call L_3DE7		;0afe
	ret			;0b01

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0b02..0x0bbf  (189 bytes)
DATA_0B02:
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


L_0BBF:
	inc ix		;0bbf
L_0BC1:
	ld e,(ix+000h)		;0bc1
	ld d,(ix+001h)		;0bc4
	inc ix		;0bc7
	inc ix		;0bc9
	push ix		;0bcb
	ld hl,02000h		;0bcd
	call 08a33h		;0bd0   ; -> carg2 lee_4000_hl
	pop ix		;0bd3
	ld hl,04000h		;0bd5
L_0BD8:
	ld a,(ix+000h)		;0bd8
	inc a			;0bdb
	jr z,L_0BF8		;0bdc
	inc a			;0bde
	jr z,L_0BBF		;0bdf
	ld a,(ix+000h)		;0be1
	ld e,(ix+001h)		;0be4
	ld d,(ix+002h)		;0be7
	push ix		;0bea
	call L_0BF9		;0bec
	pop ix		;0bef
	ld bc,00003h		;0bf1
	add ix,bc		;0bf4
	jr L_0BD8		;0bf6
L_0BF8:
	ret			;0bf8
L_0BF9:
	ld b,008h		;0bf9
L_0BFB:
	push bc			;0bfb
	push af			;0bfc
	push de			;0bfd
	ld bc,04040h		;0bfe
	call 082f3h		;0c01   ; -> carg2 manda_bytes
	pop de			;0c04
	ld a,d			;0c05
	add a,040h		;0c06
	ld d,a			;0c08
	jr nc,L_0C0F		;0c09
	ld a,e			;0c0b
	add a,040h		;0c0c
	ld e,a			;0c0e
L_0C0F:
	pop af			;0c0f
	pop bc			;0c10
	djnz L_0BFB		;0c11
	ret			;0c13

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c14..0x0c51  (61 bytes)
DATA_0C14:
	defb 0ddh,023h,0ddh,05eh,000h,0ddh,056h,001h,0ddh,023h,0ddh,023h,0ddh,0e5h,021h,000h	; 0c14  .#.^..V..#.#..!.
	defb 020h,0cdh,033h,08ah,0ddh,0e1h,021h,000h,040h,0ddh,07eh,000h,03ch,028h,01dh,03ch	; 0c24   .3...!.@.~.<(.<
	defb 028h,0deh,0ddh,07eh,000h,0ddh,05eh,001h,0ddh,056h,002h,001h,040h,040h,0ddh,0e5h	; 0c34  (..~..^..V..@@..
	defb 0cdh,0f3h,082h,0ddh,0e1h,001h,003h,000h,0ddh,009h,018h,0ddh,0c9h	; 0c44  .............

; ======================================================================
; CODIGO 0x0c51..0x0c95  (68 bytes)
; ======================================================================


L_0C51:
	inc ix		;0c51
L_0C53:
	ld e,(ix+000h)		;0c53
	ld d,(ix+001h)		;0c56
	ld l,000h		;0c59
	ld h,(ix+002h)		;0c5b
	inc ix		;0c5e
	inc ix		;0c60
	inc ix		;0c62
	push ix		;0c64
	call 08a33h		;0c66   ; -> carg2 lee_4000_hl
	pop ix		;0c69
	ld hl,04000h		;0c6b
L_0C6E:
	ld a,(ix+000h)		;0c6e
	inc a			;0c71
	jr z,L_0C94		;0c72
	inc a			;0c74
	jr z,L_0C51		;0c75
	ld a,(ix+000h)		;0c77
	ld e,(ix+001h)		;0c7a
	ld d,(ix+002h)		;0c7d
	ld c,(ix+003h)		;0c80
	ld b,(ix+004h)		;0c83
	push ix		;0c86
	call 082f3h		;0c88   ; -> carg2 manda_bytes
	pop ix		;0c8b
	ld bc,00005h		;0c8d
	add ix,bc		;0c90
	jr L_0C6E		;0c92
L_0C94:
	ret			;0c94

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c95..0x0cdc  (71 bytes)
DATA_0C95:
	defb 0ddh,023h,0ddh,05eh,000h,0ddh,056h,001h,0ddh,023h,0ddh,023h,0ddh,0e5h,021h,000h	; 0c95  .#.^..V..#.#..!.
	defb 020h,0cdh,033h,08ah,0ddh,0e1h,021h,000h,040h,0ddh,07eh,000h,03ch,028h,023h,03ch	; 0ca5   .3...!.@.~.<(#<
	defb 028h,0deh,0ddh,07eh,000h,0ddh,05eh,001h,0ddh,056h,002h,0ddh,04eh,003h,0ddh,046h	; 0cb5  (..~..^..V..N..F
	defb 004h,032h,0f6h,0fah,0ddh,0e5h,0cdh,008h,08dh,0ddh,0e1h,001h,005h,000h,0ddh,009h	; 0cc5  .2..............
	defb 018h,0d7h,0afh,032h,0f6h,0fah,0c9h	; 0cd5

; ======================================================================
; CODIGO 0x0cdc..0x0ce2  (6 bytes)
; ======================================================================


L_0CDC:
	ld a,(0c301h)		;0cdc
	call 08075h		;0cdf   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0ce2..0x0ce8  (6 bytes)
DATA_0CE2:
	defb 0e8h,00ch,018h,00dh,052h,00dh	; 0ce2

; ======================================================================
; CODIGO 0x0ce8..0x0d7b  (147 bytes)
; ======================================================================


L_0CE8:
	xor a			;0ce8
	ld (0c310h),a		;0ce9
	call L_1724		;0cec
	ld hl,00d9ah		;0cef
	call L_180A		;0cf2
	ld a,001h		;0cf5
	ld (0c048h),a		;0cf7
	ld b,003h		;0cfa
	ld a,(0c048h)		;0cfc
	and a			;0cff
	jr z,L_0D0C		;0d00
	ld b,004h		;0d02
	push bc			;0d04
	ld hl,00dc4h		;0d05
	call L_180A		;0d08
	pop bc			;0d0b
L_0D0C:
	ld a,b			;0d0c
	ld (0c338h),a		;0d0d
	call L_0D7F		;0d10
L_0D13:
	ld hl,0c301h		;0d13
	inc (hl)			;0d16
	ret			;0d17
L_0D18:
	ld a,(0c007h)		;0d18
	and 030h		;0d1b
	jr nz,L_0D43		;0d1d
	ld a,(0c337h)		;0d1f
	call L_3E12		;0d22
	ld hl,0c338h		;0d25
	and a			;0d28
	jp m,L_0D32		;0d29
	cp (hl)			;0d2c
	jr c,L_0D34		;0d2d
	xor a			;0d2f
	jr L_0D34		;0d30
L_0D32:
	ld a,(hl)			;0d32
	dec a			;0d33
L_0D34:
	ld hl,0c337h		;0d34
	cp (hl)			;0d37
	ret z			;0d38
	ld (hl),a			;0d39
	call L_0D7F		;0d3a
	ld a,010h		;0d3d
	call 09003h		;0d3f   ; -> son2fm entrada_pide o son2 L_9003
	ret			;0d42
L_0D43:
	ld a,011h		;0d43
	call 09003h		;0d45   ; -> son2fm entrada_pide o son2 L_9003
	ld a,03ch		;0d48
	ld (0c308h),a		;0d4a
	call L_0D6B		;0d4d
	jr L_0D13		;0d50
L_0D52:
	call L_0D94		;0d52
	ld a,(0c003h)		;0d55
	bit 2,a		;0d58
	call nz,L_0D7F		;0d5a
	ld hl,0c308h		;0d5d
	dec (hl)			;0d60
	ret nz			;0d61
	call L_0D7F		;0d62
	ld a,001h		;0d65
	ld (0c310h),a		;0d67
	ret			;0d6a
L_0D6B:
	ld a,(0c337h)		;0d6b
	and 003h		;0d6e
	ld hl,00d7bh		;0d70
	call 0806bh		;0d73   ; -> carg2 suma_hl
	ld a,(hl)			;0d76
	ld (0c047h),a		;0d77
	ret			;0d7a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0d7b..0x0d7f  (4 bytes)
DATA_0D7B:
	defb 001h,002h,000h,003h	; 0d7b

; ======================================================================
; CODIGO 0x0d7f..0x0d8c  (13 bytes)
; ======================================================================


L_0D7F:
	ld a,(0c337h)		;0d7f
	ld hl,00d8ch		;0d82
	call 08062h		;0d85   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;0d88
	ret			;0d8b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0d8c..0x0d94  (8 bytes)
DATA_0D8C:
	defb 088h,050h,098h,050h,0a8h,050h,0b8h,050h	; 0d8c  .P.P.P.P

; ======================================================================
; CODIGO 0x0d94..0x0d9a  (6 bytes)
; ======================================================================


L_0D94:
	ld hl,0c780h		;0d94
	ld (hl),0e0h		;0d97
	ret			;0d99

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0d9a..0x0dd3  (57 bytes)
DATA_0D9A:
	defb 058h,088h,000h,046h,052h,045h,045h,000h,052h,055h,04eh,000h,041h,0feh,058h,098h	; 0d9a  X..FREE.RUN.A.X.
	defb 000h,046h,052h,045h,045h,000h,052h,055h,04eh,000h,042h,0feh,058h,0a8h,000h,047h	; 0daa  .FREE.RUN.B.X..G
	defb 052h,041h,04eh,044h,000h,050h,052h,049h,058h,0ffh,058h,0b8h,000h,042h,041h,054h	; 0dba  RAND.PRIX.X..BAT
	defb 054h,04ch,045h,000h,04dh,04fh,044h,045h,0ffh	; 0dca  TLE.MODE.

; ======================================================================
; CODIGO 0x0dd3..0x0dd9  (6 bytes)
; ======================================================================


L_0DD3:
	ld a,(0c301h)		;0dd3
	call 08075h		;0dd6   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0dd9..0x0de1  (8 bytes)
DATA_0DD9:
	defb 0e1h,00dh,003h,00eh,034h,00eh,046h,00eh	; 0dd9  ....4.F.

; ======================================================================
; CODIGO 0x0de1..0x0eff  (286 bytes)
; ======================================================================


L_0DE1:
	xor a			;0de1
	ld (0c310h),a		;0de2
	call L_1724		;0de5
	ld hl,00effh		;0de8
	call L_180A		;0deb
	xor a			;0dee
	ld (0c317h),a		;0def
	ld (0c318h),a		;0df2
	ld hl,0c16fh		;0df5
	ld (0c31ah),hl		;0df8
	call L_0E5F		;0dfb
L_0DFE:
	ld hl,0c301h		;0dfe
	inc (hl)			;0e01
	ret			;0e02
L_0E03:
	ld a,(0c007h)		;0e03
	bit 4,a		;0e06
	jr nz,L_0E24		;0e08
	bit 5,a		;0e0a
	jp nz,L_0ECD		;0e0c
	ld a,(0c317h)		;0e0f
	call L_0E72		;0e12
	ld hl,0c317h		;0e15
	cp (hl)			;0e18
	ret z			;0e19
	ld (hl),a			;0e1a
	call L_0E5F		;0e1b
	ld a,010h		;0e1e
	call 09003h		;0e20   ; -> son2fm entrada_pide o son2 L_9003
	ret			;0e23
L_0E24:
	ld a,(0c317h)		;0e24
	cp 01dh		;0e27
	jp z,L_0DFE		;0e29
	ld a,012h		;0e2c
	call 09003h		;0e2e   ; -> son2fm entrada_pide o son2 L_9003
	jp L_0E99		;0e31
L_0E34:
	ld a,011h		;0e34
	call 09003h		;0e36   ; -> son2fm entrada_pide o son2 L_9003
	ld a,03ch		;0e39
	ld (0c308h),a		;0e3b
	ld hl,(0c31ah)		;0e3e
	inc hl			;0e41
	ld (hl),0ffh		;0e42
	jr L_0DFE		;0e44
L_0E46:
	call L_0E6C		;0e46
	ld a,(0c003h)		;0e49
	bit 2,a		;0e4c
	call nz,L_0E5F		;0e4e
	ld hl,0c308h		;0e51
	dec (hl)			;0e54
	ret nz			;0e55
	call L_0E5F		;0e56
	ld a,001h		;0e59
	ld (0c310h),a		;0e5b
	ret			;0e5e
L_0E5F:
	ld a,(0c317h)		;0e5f
	ld hl,00f65h		;0e62
	call 08062h		;0e65   ; -> carg2 palabra_tabla
	ld (0c784h),hl		;0e68
	ret			;0e6b
L_0E6C:
	ld hl,0c784h		;0e6c
	ld (hl),0e0h		;0e6f
	ret			;0e71
L_0E72:
	ld hl,0c304h		;0e72
	ld b,(hl)			;0e75
	rr b		;0e76
	jr nc,L_0E7C		;0e78
	sub 00ah		;0e7a
L_0E7C:
	rr b		;0e7c
	jr nc,L_0E82		;0e7e
	add a,00ah		;0e80
L_0E82:
	rr b		;0e82
	jr nc,L_0E87		;0e84
	dec a			;0e86
L_0E87:
	rr b		;0e87
	jr nc,L_0E8C		;0e89
	inc a			;0e8b
L_0E8C:
	and a			;0e8c
	jp m,L_0E96		;0e8d
	cp 01eh		;0e90
	ret c			;0e92
	sub 01eh		;0e93
	ret			;0e95
L_0E96:
	add a,01eh		;0e96
	ret			;0e98
L_0E99:
	call L_0EB7		;0e99
	ld a,(0c317h)		;0e9c
	add a,041h		;0e9f
	ld hl,(0c31ah)		;0ea1
	ld (hl),a			;0ea4
	sub 020h		;0ea5
	push de			;0ea7
	push af			;0ea8
	ld a,03fh		;0ea9
	ld b,000h		;0eab
	call L_1831		;0ead
	pop af			;0eb0
	pop de			;0eb1
	ld b,000h		;0eb2
	jp L_1847		;0eb4
L_0EB7:
	ld de,0a888h		;0eb7
	ld a,(0c318h)		;0eba
	cp 040h		;0ebd
	jr nc,L_0ECA		;0ebf
	add a,008h		;0ec1
	ld (0c318h),a		;0ec3
	ld hl,0c31ah		;0ec6
	inc (hl)			;0ec9
L_0ECA:
	add a,d			;0eca
	ld d,a			;0ecb
	ret			;0ecc
L_0ECD:
	ld a,012h		;0ecd
	call 09003h		;0ecf   ; -> son2fm entrada_pide o son2 L_9003
	ld de,0a888h		;0ed2
	ld a,(0c318h)		;0ed5
	and a			;0ed8
	jr z,L_0EE4		;0ed9
	add a,d			;0edb
	ld d,a			;0edc
	ld a,03fh		;0edd
	ld b,000h		;0edf
	call L_1831		;0ee1
L_0EE4:
	ld hl,(0c31ah)		;0ee4
	dec hl			;0ee7
	ld (0c31ah),hl		;0ee8
	ld a,(0c318h)		;0eeb
	sub 008h		;0eee
	ld (0c318h),a		;0ef0
	ret p			;0ef3
	xor a			;0ef4
	ld (0c318h),a		;0ef5
	ld hl,0c16fh		;0ef8
	ld (0c31ah),hl		;0efb
	ret			;0efe

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0eff..0x0fa1  (162 bytes)
DATA_0EFF:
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


L_0FA1:
	ld a,(0c301h)		;0fa1
	and a			;0fa4
	jr nz,L_0FB2		;0fa5
	xor a			;0fa7
	ld (0c310h),a		;0fa8
	ld a,001h		;0fab
	call 09003h		;0fad   ; -> son2fm entrada_pide o son2 L_9003
	jr $+98		;0fb0
L_0FB2:
	call 08116h		;0fb2   ; -> carg2 apaga_pantalla
	call L_1140		;0fb5
	call L_176D		;0fb8
	call L_0FCC		;0fbb
	call 08109h		;0fbe   ; -> carg2 enciende_pantalla
	ld a,004h		;0fc1
	call 09003h		;0fc3   ; -> son2fm entrada_pide o son2 L_9003
	ld a,001h		;0fc6
	ld (0c310h),a		;0fc8
	ret			;0fcb
L_0FCC:
	call L_114B		;0fcc
	call L_1167		;0fcf
	call L_11E7		;0fd2
	call L_1278		;0fd5
	call L_1240		;0fd8
	ret			;0fdb
L_0FDC:
	ld a,(0c301h)		;0fdc
	call 08075h		;0fdf   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0fe2..0x0fea  (8 bytes)
DATA_0FE2:
	defb 0eah,00fh,0f5h,00fh,017h,010h,044h,010h	; 0fe2  ......D.

; ======================================================================
; CODIGO 0x0fea..0x1065  (123 bytes)
; ======================================================================


L_0FEA:
	xor a			;0fea
	ld (0c310h),a		;0feb
	ld a,001h		;0fee
	call 09003h		;0ff0   ; -> son2fm entrada_pide o son2 L_9003
	jr L_1012		;0ff3
L_0FF5:
	call L_20C2		;0ff5
	call L_1083		;0ff8
	call L_1091		;0ffb
	call L_1724		;0ffe
	call L_1133		;1001
	call L_185F		;1004
	ld hl,01371h		;1007
	call L_180A		;100a
	ld a,004h		;100d
	call 09003h		;100f   ; -> son2fm entrada_pide o son2 L_9003
L_1012:
	ld hl,0c301h		;1012
	inc (hl)			;1015
	ret			;1016
L_1017:
	ld a,(0c007h)		;1017
	and 030h		;101a
	jr nz,L_1038		;101c
	ld a,(0c039h)		;101e
	call L_3E12		;1021
	and 00fh		;1024
	ld hl,0c039h		;1026
	cp (hl)			;1029
	ret z			;102a
	ld (hl),a			;102b
	call L_1091		;102c
	call L_1133		;102f
	ld a,010h		;1032
	call 09003h		;1034   ; -> son2fm entrada_pide o son2 L_9003
	ret			;1037
L_1038:
	ld a,011h		;1038
	call 09003h		;103a   ; -> son2fm entrada_pide o son2 L_9003
	ld a,03ch		;103d
	ld (0c308h),a		;103f
	jr L_1012		;1042
L_1044:
	call L_1140		;1044
	ld a,(0c003h)		;1047
	bit 2,a		;104a
	call nz,L_1133		;104c
	ld hl,0c308h		;104f
	dec (hl)			;1052
	ret nz			;1053
	call L_1133		;1054
	ld a,(0c039h)		;1057
	cp 00eh		;105a
	call nc,L_1140		;105c
	ld a,001h		;105f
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


L_1083:
	ld hl,00a02h		;1083
	ld bc,0747ch		;1086
	ld a,000h		;1089
	ld d,000h		;108b
	call 08273h		;108d   ; -> carg2 rellena
	ret			;1090
L_1091:
	call L_1098		;1091
	call L_10CB		;1094
	ret			;1097
L_1098:
	ld hl,01111h		;1098
	call 08476h		;109b   ; -> carg2 escribe
	ld hl,010e7h		;109e
	call L_180A		;10a1
	ld a,(0c039h)		;10a4
	ld hl,01426h		;10a7
	call 08062h		;10aa   ; -> carg2 palabra_tabla
	ld de,01040h		;10ad
	ld bc,000ffh		;10b0
	call L_1819		;10b3
	inc hl			;10b6
	ld de,04850h		;10b7
	ld bc,000ffh		;10ba
	call L_1819		;10bd
	inc hl			;10c0
	ld de,03868h		;10c1
	ld bc,000ffh		;10c4
	call L_1819		;10c7
	ret			;10ca
L_10CB:
	ld a,(0c039h)		;10cb
	ld b,a			;10ce
	add a,a			;10cf
	add a,b			;10d0
	ld hl,02102h		;10d1
	call 0806bh		;10d4   ; -> carg2 suma_hl
	ld e,(hl)			;10d7
	inc hl			;10d8
	ld d,(hl)			;10d9
	inc hl			;10da
	ld a,(hl)			;10db
	ex de,hl			;10dc
	ld de,02008h		;10dd
	ld bc,0472dh		;10e0
	call 082afh		;10e3   ; -> carg2 copia
	ret			;10e6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x10e7..0x1133  (76 bytes)
DATA_10E7:
	defb 010h,050h,000h,04ch,045h,04eh,047h,054h,048h,000h,000h,05bh,000h,000h,04bh,04dh	; 10e7  .P.LENGTH..[..KM
	defb 0feh,010h,060h,000h,043h,04fh,055h,052h,053h,045h,000h,052h,045h,043h,04fh,052h	; 10f7  ..`.COURSE.RECOR
	defb 044h,0feh,040h,068h,000h,05bh,000h,000h,05bh,0ffh,010h,040h,000h,000h,000h,000h	; 1107  D.@h.[..[..@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,048h,050h,000h,05bh,000h,000h	; 1117  ..........HP.[..
	defb 0feh,038h,068h,000h,05bh,000h,000h,05bh,000h,000h,000h,0ffh	; 1127  .8h.[..[....

; ======================================================================
; CODIGO 0x1133..0x11b7  (132 bytes)
; ======================================================================


L_1133:
	ld a,(0c039h)		;1133
	ld hl,01351h		;1136
	call 08062h		;1139   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;113c
	ret			;113f
L_1140:
	ld hl,0c780h		;1140
	ld (hl),0e0h		;1143
	ld hl,0c784h		;1145
	ld (hl),0e0h		;1148
	ret			;114a
L_114B:
	ld hl,00000h		;114b
	ld bc,000d4h		;114e
	ld a,066h		;1151
	ld d,000h		;1153
	call 08273h		;1155   ; -> carg2 rellena
	ret			;1158
L_1159:
	ld hl,01888h		;1159
	ld bc,0d840h		;115c
	ld a,011h		;115f
	ld d,000h		;1161
	call 08273h		;1163   ; -> carg2 rellena
	ret			;1166
L_1167:
	call L_119E		;1167
	call L_11A5		;116a
	ld hl,00414h		;116d
	ld de,0d000h		;1170
	ld a,01ch		;1173
	call 08e0bh		;1175   ; -> carg2 rle_caja
	call L_119E		;1178
	inc a			;117b
	call L_11A5		;117c
	ld hl,01824h		;117f
	ld de,0d000h		;1182
	ld a,020h		;1185
	call 08e0bh		;1187   ; -> carg2 rle_caja
	call L_119E		;118a
	add a,002h		;118d
	call L_11A5		;118f
	ld hl,01844h		;1192
	ld de,0d000h		;1195
	ld a,020h		;1198
	call 08e0bh		;119a   ; -> carg2 rle_caja
	ret			;119d
L_119E:
	ld a,(0c039h)		;119e
	ld b,a			;11a1
	add a,a			;11a2
	add a,b			;11a3
	ret			;11a4
L_11A5:
	ld hl,011b7h		;11a5
	call 0806bh		;11a8   ; -> carg2 suma_hl
	ld a,(hl)			;11ab
	ld hl,00070h		;11ac
	call 0806bh		;11af   ; -> carg2 suma_hl
	ex de,hl			;11b2
	call 08a20h		;11b3   ; -> carg2 lee_d000_2
	ret			;11b6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x11b7..0x11e7  (48 bytes)
DATA_11B7:
	defb 000h,001h,003h,005h,006h,007h,009h,00ah,00bh,00dh,00eh,010h,011h,012h,013h,014h	; 11b7  ................
	defb 015h,016h,017h,018h,019h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,024h,025h,026h	; 11c7  .......... !"$%&
	defb 027h,029h,02ah,02ch,02dh,02eh,02fh,030h,031h,033h,035h,036h,038h,039h,03ah,03bh	; 11d7  ')*,-./0135689:.

; ======================================================================
; CODIGO 0x11e7..0x11f0  (9 bytes)
; ======================================================================


L_11E7:
	ld ix,011f0h		;11e7
	ld b,010h		;11eb
	jp L_1302		;11ed

; ----------------------------------------------------------------------
; DATOS sin identificar  0x11f0..0x1240  (80 bytes)
DATA_11F0:
	defb 030h,048h,04fh,001h,001h,031h,049h,04dh,003h,001h,032h,04ah,04bh,005h,001h,033h	; 11f0  0HO..1IM..2JK..3
	defb 04bh,049h,005h,001h,030h,048h,07fh,001h,000h,031h,049h,07dh,003h,000h,032h,04ah	; 1200  KI..0H...1I}..2J
	defb 07bh,005h,000h,033h,04bh,079h,005h,000h,030h,0c7h,04fh,001h,001h,031h,0c6h,04dh	; 1210  {..3Ky..0.O..1.M
	defb 003h,001h,032h,0c5h,04bh,005h,001h,033h,0c4h,049h,005h,001h,07fh,048h,07fh,001h	; 1220  ..2.K..3.I...H..
	defb 000h,07eh,049h,07dh,003h,000h,07dh,04ah,07bh,005h,000h,07ch,04bh,079h,005h,000h	; 1230  .~I}..}J{..|Ky..

; ======================================================================
; CODIGO 0x1240..0x1247  (7 bytes)
; ======================================================================


L_1240:
	ld hl,01247h		;1240
	call 0818dh		;1243   ; -> carg2 paleta_lista
	ret			;1246

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1247..0x1278  (49 bytes)
DATA_1247:
	defb 000h,002h,001h,001h,000h,000h,002h,055h,005h,003h,044h,004h,004h,033h,003h,005h	; 1247  .......U..D..3..
	defb 022h,002h,006h,002h,001h,007h,060h,000h,008h,042h,003h,009h,064h,006h,00ah,003h	; 1257  ".....`..B..d...
	defb 000h,00bh,047h,007h,00ch,003h,005h,00dh,070h,007h,00eh,007h,000h,00fh,077h,007h	; 1267  ..G.....p.....w.
	defb 0ffh	; 1277

; ======================================================================
; CODIGO 0x1278..0x12b8  (64 bytes)
; ======================================================================


L_1278:
	call L_1159		;1278
	call L_12FC		;127b
	ld hl,012b8h		;127e
	call L_180A		;1281
	ld a,(0c039h)		;1284
	ld hl,01426h		;1287
	call 08062h		;128a   ; -> carg2 palabra_tabla
	ld de,07018h		;128d
	ld bc,000ffh		;1290
	call L_1819		;1293
	inc hl			;1296
	ld de,06890h		;1297
	ld bc,000ffh		;129a
	call L_1819		;129d
	inc hl			;12a0
	ld de,000d4h		;12a1
	ld bc,00000h		;12a4
	call L_1819		;12a7
	inc hl			;12aa
	ld de,0a0a0h		;12ab
	ld bc,000ffh		;12ae
	call L_1819		;12b1
	call L_15BB		;12b4
	ret			;12b7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x12b8..0x12fc  (68 bytes)
DATA_12B8:
	defb 028h,090h,000h,04ch,045h,04eh,047h,054h,048h,071h,000h,000h,073h,000h,000h,04bh	; 12b8  (..LENGTHq..s..K
	defb 072h,0feh,028h,0a0h,000h,052h,041h,043h,045h,000h,044h,049h,053h,054h,041h,04eh	; 12c8  r.(..RACE.DISTAN
	defb 043h,045h,071h,000h,000h,04ch,041h,050h,053h,0feh,028h,0b0h,000h,052h,041h,043h	; 12d8  CEq..LAPS.(..RAC
	defb 045h,000h,057h,045h,041h,054h,048h,045h,052h,0feh,0a6h,0b0h,000h,070h,0feh,0c6h	; 12e8  E.WEATHER....p..
	defb 0b0h,000h,070h,0ffh	; 12f8

; ======================================================================
; CODIGO 0x12fc..0x1329  (45 bytes)
; ======================================================================


L_12FC:
	ld ix,01329h		;12fc
	ld b,008h		;1300
L_1302:
	push bc			;1302
	push ix		;1303
	ld l,(ix+000h)		;1305
	ld h,(ix+001h)		;1308
	ld b,(ix+002h)		;130b
	ld c,(ix+003h)		;130e
	ld a,(ix+004h)		;1311
	call L_1322		;1314
	pop ix		;1317
	ld bc,00005h		;1319
	add ix,bc		;131c
	pop bc			;131e
	djnz L_1302		;131f
	ret			;1321
L_1322:
	and a			;1322
	jp z,081c5h		;1323   ; -> carg2 raya_h
	jp 081ffh		;1326   ; -> carg2 raya_v

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1329..0x15bb  (658 bytes)
DATA_1329:
	defb 088h,018h,03fh,003h,001h,088h,019h,03fh,003h,001h,088h,018h,0d7h,003h,000h,089h	; 1329  ..?....?........
	defb 018h,0d7h,003h,000h,088h,0efh,03fh,003h,001h,088h,0eeh,03fh,003h,001h,0c6h,018h	; 1339  ......?....?....
	defb 0d7h,003h,000h,0c7h,018h,0d7h,003h,000h,088h,018h,090h,018h,098h,018h,0a0h,018h	; 1349  ................
	defb 0a8h,018h,0b0h,018h,0b8h,018h,0c0h,018h,088h,090h,090h,090h,098h,090h,0a0h,090h	; 1359  ................
	defb 0a8h,090h,0b0h,090h,0b8h,090h,0c0h,090h,020h,088h,000h,042h,052h,041h,05ah,049h	; 1369  ........ ..BRAZI
	defb 04ch,0feh,020h,090h,000h,053h,041h,04eh,000h,04dh,041h,052h,049h,04eh,04fh,0feh	; 1379  L. ..SAN.MARINO.
	defb 020h,098h,000h,04dh,04fh,04eh,041h,043h,04fh,0feh,020h,0a0h,000h,04dh,045h,058h	; 1389   ..MONACO. ..MEX
	defb 049h,043h,04fh,0feh,020h,0a8h,000h,043h,041h,04eh,041h,044h,041h,0feh,020h,0b0h	; 1399  ICO. ..CANADA. .
	defb 000h,055h,05bh,053h,05bh,041h,05bh,0feh,020h,0b8h,000h,046h,052h,041h,04eh,043h	; 13a9  .U[S[A[. ..FRANC
	defb 045h,0feh,020h,0c0h,000h,047h,052h,045h,041h,054h,000h,042h,052h,049h,054h,041h	; 13b9  E. ..GREAT.BRITA
	defb 049h,04eh,0feh,098h,088h,000h,057h,045h,053h,054h,000h,047h,045h,052h,04dh,041h	; 13c9  IN....WEST.GERMA
	defb 04eh,059h,0feh,098h,090h,000h,048h,055h,04eh,047h,041h,052h,059h,0feh,098h,098h	; 13d9  NY....HUNGARY...
	defb 000h,042h,045h,04ch,047h,049h,055h,04dh,0feh,098h,0a0h,000h,049h,054h,041h,04ch	; 13e9  .BELGIUM....ITAL
	defb 059h,0feh,098h,0a8h,000h,050h,04fh,052h,054h,055h,047h,041h,04ch,0feh,098h,0b0h	; 13f9  Y....PORTUGAL...
	defb 000h,053h,050h,041h,049h,04eh,0feh,098h,0b8h,000h,04ah,041h,050h,041h,04eh,0feh	; 1409  .SPAIN....JAPAN.
	defb 098h,0c0h,000h,041h,055h,053h,054h,052h,041h,04ch,049h,041h,0ffh,046h,014h,05ch	; 1419  ...AUSTRALIA.F.\
	defb 014h,076h,014h,08ch,014h,0a2h,014h,0b8h,014h,0ceh,014h,0e4h,014h,001h,015h,01dh	; 1429  .v..............
	defb 015h,034h,015h,04bh,015h,060h,015h,078h,015h,08dh,015h,0a2h,015h,042h,052h,041h	; 1439  .4.K.`.x.....BRA
	defb 05ah,049h,04ch,0ffh,035h,000h,030h,033h,0ffh,031h,000h,030h,032h,000h,033h,036h	; 1449  ZIL.5.03.1.02.36
	defb 0ffh,038h,0ffh,053h,041h,04eh,000h,04dh,041h,052h,049h,04eh,04fh,0ffh,035h,000h	; 1459  .8.SAN.MARINO.5.
	defb 030h,034h,0ffh,031h,000h,030h,035h,000h,031h,038h,0ffh,037h,0ffh,04dh,04fh,04eh	; 1469  04.1.05.18.7.MON
	defb 041h,043h,04fh,0ffh,033h,000h,033h,033h,0ffh,030h,000h,035h,038h,000h,034h,038h	; 1479  ACO.3.33.0.58.48
	defb 0ffh,038h,0ffh,04dh,045h,058h,049h,043h,04fh,0ffh,034h,000h,034h,032h,0ffh,030h	; 1489  .8.MEXICO.4.42.0
	defb 000h,034h,038h,000h,030h,030h,0ffh,038h,0ffh,043h,041h,04eh,041h,044h,041h,0ffh	; 1499  .48.00.8.CANADA.
	defb 034h,000h,034h,031h,0ffh,031h,000h,030h,033h,000h,035h,034h,0ffh,037h,0ffh,055h	; 14a9  4.41.1.03.54.7.U
	defb 05bh,053h,05bh,041h,05bh,0ffh,034h,000h,030h,032h,0ffh,031h,000h,031h,034h,000h	; 14b9  [S[A[.4.02.1.14.
	defb 030h,031h,0ffh,038h,0ffh,046h,052h,041h,04eh,043h,045h,0ffh,033h,000h,038h,031h	; 14c9  01.8.FRANCE.3.81
	defb 0ffh,030h,000h,035h,037h,000h,035h,038h,0ffh,038h,0ffh,047h,052h,045h,041h,054h	; 14d9  .0.57.58.8.GREAT
	defb 000h,042h,052h,049h,054h,041h,049h,04eh,0ffh,034h,000h,037h,038h,0ffh,030h,000h	; 14e9  .BRITAIN.4.78.0.
	defb 035h,033h,000h,032h,030h,0ffh,037h,0ffh,057h,045h,053h,054h,000h,047h,045h,052h	; 14f9  53.20.7.WEST.GER
	defb 04dh,041h,04eh,059h,0ffh,036h,000h,038h,030h,0ffh,031h,000h,033h,039h,000h,031h	; 1509  MANY.6.80.1.39.1
	defb 030h,0ffh,036h,0ffh,048h,055h,04eh,047h,041h,052h,059h,0ffh,034h,000h,030h,031h	; 1519  0.6.HUNGARY.4.01
	defb 0ffh,031h,000h,030h,033h,000h,032h,038h,0ffh,038h,0ffh,042h,045h,04ch,047h,049h	; 1529  .1.03.28.8.BELGI
	defb 055h,04dh,0ffh,036h,000h,039h,034h,0ffh,031h,000h,033h,030h,000h,032h,033h,0ffh	; 1539  UM.6.94.1.30.23.
	defb 036h,0ffh,049h,054h,041h,04ch,059h,0ffh,035h,000h,038h,030h,0ffh,031h,000h,030h	; 1549  6.ITALY.5.80.1.0
	defb 030h,000h,036h,035h,0ffh,037h,0ffh,050h,04fh,052h,054h,055h,047h,041h,04ch,0ffh	; 1559  0.65.7.PORTUGAL.
	defb 034h,000h,033h,035h,0ffh,031h,000h,030h,031h,000h,034h,035h,0ffh,038h,0ffh,053h	; 1569  4.35.1.01.45.8.S
	defb 050h,041h,049h,04eh,0ffh,034h,000h,032h,032h,0ffh,031h,000h,030h,033h,000h,030h	; 1579  PAIN.4.22.1.03.0
	defb 038h,0ffh,038h,0ffh,04ah,041h,050h,041h,04eh,0ffh,035h,000h,038h,036h,0ffh,031h	; 1589  8.8.JAPAN.5.86.1
	defb 000h,031h,030h,000h,031h,032h,0ffh,037h,0ffh,041h,055h,053h,054h,052h,041h,04ch	; 1599  .10.12.7.AUSTRAL
	defb 049h,041h,0ffh,033h,000h,037h,038h,0ffh,031h,000h,030h,032h,000h,034h,030h,0ffh	; 15a9  IA.3.78.1.02.40.
	defb 038h,0ffh	; 15b9

; ======================================================================
; CODIGO 0x15bb..0x163e  (131 bytes)
; ======================================================================


L_15BB:
	call L_1613		;15bb
	ld a,(0c323h)		;15be
	ld de,090ach		;15c1
	call L_15E5		;15c4
	ld a,(0c324h)		;15c7
	ld de,0b0ach		;15ca
	call L_15E5		;15cd
	ld a,(0c325h)		;15d0
	ld de,0d0ach		;15d3
	call L_15E5		;15d6
	ld hl,0c323h		;15d9
	ld de,0c05dh		;15dc
	ld bc,00003h		;15df
	ldir		;15e2
	ret			;15e4
L_15E5:
	add a,a			;15e5
	add a,a			;15e6
	add a,040h		;15e7
	ld b,a			;15e9
	call L_1607		;15ea
	ld a,d			;15ed
	add a,008h		;15ee
	ld d,a			;15f0
	call L_1607		;15f1
	ld a,d			;15f4
	sub 008h		;15f5
	ld d,a			;15f7
	ld a,e			;15f8
	add a,008h		;15f9
	ld e,a			;15fb
	call L_1607		;15fc
	ld a,d			;15ff
	add a,008h		;1600
	ld d,a			;1602
	call L_1607		;1603
	ret			;1606
L_1607:
	push bc			;1607
	push de			;1608
	ld a,b			;1609
	ld b,000h		;160a
	call L_1831		;160c
	pop de			;160f
	pop bc			;1610
	inc b			;1611
	ret			;1612
L_1613:
	ld a,(0c039h)		;1613
	ld hl,0163eh		;1616
	call 0806bh		;1619   ; -> carg2 suma_hl
	ld a,(hl)			;161c
	ld hl,0164eh		;161d
	call 0806bh		;1620   ; -> carg2 suma_hl
	ld a,(0c003h)		;1623
	and 01fh		;1626
	call 0806bh		;1628   ; -> carg2 suma_hl
	ld a,(hl)			;162b
	ld b,a			;162c
	add a,a			;162d
	add a,b			;162e
	ld hl,01684h		;162f
	call 0806bh		;1632   ; -> carg2 suma_hl
	ld de,0c323h		;1635
	ld bc,00003h		;1638
	ldir		;163b
	ret			;163d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x163e..0x16b1  (115 bytes)
DATA_163E:
	defb 000h,00ah,00ah,000h,000h,000h,000h,00ch,00eh,00eh,016h,00ch,002h,000h,00eh,000h	; 163e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 164e  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,003h,003h,003h,003h,003h,003h	; 165e  ................
	defb 004h,005h,004h,005h,005h,008h,00ah,00ah,00ch,00ch,00dh,00dh,00eh,00eh,00bh,00bh	; 166e  ................
	defb 009h,009h,007h,007h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h	; 167e  ................
	defb 000h,000h,000h,001h,002h,000h,003h,002h,001h,002h,002h,001h,002h,003h,003h,001h	; 168e  ................
	defb 002h,003h,002h,000h,003h,002h,002h,003h,000h,001h,002h,002h,002h,002h,002h,003h	; 169e  ................
	defb 002h,002h,000h	; 16ae

; ======================================================================
; CODIGO 0x16b1..0x16d0  (31 bytes)
; ======================================================================


L_16B1:
	call 08123h		;16b1   ; -> carg2 esconde_sprites
L_16B4:
	call 08116h		;16b4   ; -> carg2 apaga_pantalla
	ld hl,00000h		;16b7
	ld bc,00000h		;16ba
	xor a			;16bd
	ld d,000h		;16be
	call 08273h		;16c0   ; -> carg2 rellena
	call 0819bh		;16c3   ; -> carg2 espera_vdp
	ld b,000h		;16c6
	ld c,017h		;16c8
	call 08d95h		;16ca   ; -> carg2 escribe_reg
	jp 08109h		;16cd   ; -> carg2 enciende_pantalla

; ----------------------------------------------------------------------
; DATOS sin identificar  0x16d0..0x16da  (10 bytes)
DATA_16D0:
	defb 016h,003h,0cdh,009h,017h,016h,002h,0cdh,009h,017h	; 16d0  ..........

; ======================================================================
; CODIGO 0x16da..0x1709  (47 bytes)
; ======================================================================


L_16DA:
	ld d,001h		;16da
	call L_16FD		;16dc
	ld d,000h		;16df
	call L_16FD		;16e1
L_16E4:
	call L_1715		;16e4
	call L_1735		;16e7
	xor a			;16ea
	ld hl,0c022h		;16eb
	ld (hl),a			;16ee
	inc hl			;16ef
	ld (hl),a			;16f0
	ld b,000h		;16f1
	ld c,017h		;16f3
	call 08d95h		;16f5   ; -> carg2 escribe_reg
	xor a			;16f8
	ld (0faf6h),a		;16f9
	ret			;16fc
L_16FD:
	ld hl,00000h		;16fd
	ld bc,000d4h		;1700
	ld a,000h		;1703
	call 08273h		;1705   ; -> carg2 rellena
	ret			;1708

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1709..0x1715  (12 bytes)
DATA_1709:
	defb 021h,000h,000h,001h,000h,000h,03eh,000h,0cdh,073h,082h,0c9h	; 1709  !.....>..s..

; ======================================================================
; CODIGO 0x1715..0x173c  (39 bytes)
; ======================================================================


L_1715:
	ld hl,0c780h		;1715
	ld b,020h		;1718
	ld a,0e0h		;171a
L_171C:
	ld (hl),a			;171c
	inc hl			;171d
	inc hl			;171e
	inc hl			;171f
	inc hl			;1720
	djnz L_171C		;1721
	ret			;1723
L_1724:
	call L_1715		;1724
	ld hl,00c84h		;1727
	ld bc,0f048h		;172a
	ld a,022h		;172d
	ld d,000h		;172f
	call 08273h		;1731   ; -> carg2 rellena
	ret			;1734
L_1735:
	ld hl,0173ch		;1735
	call 0818dh		;1738   ; -> carg2 paleta_lista
	ret			;173b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x173c..0x176d  (49 bytes)
DATA_173C:
	defb 000h,003h,001h,001h,000h,000h,002h,023h,002h,003h,045h,004h,004h,056h,005h,005h	; 173c  .......#..E..V..
	defb 067h,006h,006h,030h,000h,007h,050h,000h,008h,070h,000h,009h,074h,004h,00ah,060h	; 174c  g..0..P..p..t..`
	defb 003h,00bh,070h,004h,00ch,074h,006h,00dh,004h,003h,00eh,007h,006h,00fh,077h,007h	; 175c  ..p..t........w.
	defb 0ffh	; 176c

; ======================================================================
; CODIGO 0x176d..0x1774  (7 bytes)
; ======================================================================


L_176D:
	ld hl,01774h		;176d
	call 0818dh		;1770   ; -> carg2 paleta_lista
	ret			;1773

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1774..0x1778  (4 bytes)
DATA_1774:
	defb 000h,003h,001h,0ffh	; 1774

; ======================================================================
; CODIGO 0x1778..0x17a1  (41 bytes)
; ======================================================================


L_1778:
	ld b,004h		;1778
	ld d,000h		;177a
L_177C:
	push bc			;177c
	push de			;177d
	push de			;177e
	ld hl,05ebdh		;177f
	ld bc,0440fh		;1782
	ld a,0ffh		;1785
	call 08273h		;1787   ; -> carg2 rellena
	pop de			;178a
	ld hl,060beh		;178b
	ld bc,0400dh		;178e
	xor a			;1791
	call 08273h		;1792   ; -> carg2 rellena
	pop de			;1795
	inc d			;1796
	pop bc			;1797
	djnz L_177C		;1798
	ld hl,017a1h		;179a
	call L_180A		;179d
	ret			;17a0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x17a1..0x17cd  (44 bytes)
DATA_17A1:
	defb 064h,0c0h,000h,04ch,04fh,041h,044h,049h,04eh,047h,0feh,064h,0c0h,001h,04ch,04fh	; 17a1  d..LOADING.d..LO
	defb 041h,044h,049h,04eh,047h,0feh,064h,0c0h,002h,04ch,04fh,041h,044h,049h,04eh,047h	; 17b1  ADING.d..LOADING
	defb 0feh,064h,0c0h,003h,04ch,04fh,041h,044h,049h,04eh,047h,0ffh	; 17c1  .d..LOADING.

; ======================================================================
; CODIGO 0x17cd..0x17d4  (7 bytes)
; ======================================================================


L_17CD:
	ld hl,017d4h		;17cd
	call L_180A		;17d0
	ret			;17d3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x17d4..0x180a  (54 bytes)
DATA_17D4:
	defb 064h,060h,001h,04ch,04fh,041h,044h,049h,04eh,047h,0ffh,0ddh,046h,000h,0ddh,023h	; 17d4  d`.LOADING..F..#
	defb 0ddh,0e5h,0c5h,0ddh,06eh,000h,0ddh,066h,001h,0ddh,05eh,002h,0ddh,056h,003h,0ddh	; 17e4  ....n..f..^..V..
	defb 04eh,004h,0ddh,046h,005h,0ddh,07eh,006h,0cdh,0afh,082h,0c1h,0ddh,0e1h,011h,007h	; 17f4  N..F..~.........
	defb 000h,0ddh,019h,010h,0dbh,0c9h	; 1804

; ======================================================================
; CODIGO 0x180a..0x180e  (4 bytes)
; ======================================================================


L_180A:
	ld c,0ffh		;180a
	jr $+7		;180c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x180e..0x1812  (4 bytes)
DATA_180E:
	defb 00eh,000h,018h,001h	; 180e

; ======================================================================
; CODIGO 0x1812..0x18a0  (142 bytes)
; ======================================================================


L_1812:
	inc hl			;1812
L_1813:
	ld d,(hl)			;1813
	inc hl			;1814
	ld e,(hl)			;1815
	inc hl			;1816
	ld b,(hl)			;1817
	inc hl			;1818
L_1819:
	ld a,(hl)			;1819
	inc a			;181a
	ret z			;181b
	inc a			;181c
	jr z,L_1812		;181d
	ld a,(hl)			;181f
	inc hl			;1820
	cp 030h		;1821
	jr c,L_1827		;1823
	sub 020h		;1825
L_1827:
	and c			;1827
	call L_1847		;1828
	ld a,d			;182b
	add a,008h		;182c
	ld d,a			;182e
	jr L_1819		;182f
L_1831:
	push bc			;1831
	push hl			;1832
	push de			;1833
	push bc			;1834
	call 084e0h		;1835   ; -> carg2 en_fuente
	ld bc,00808h		;1838
	pop af			;183b
	add a,a			;183c
	add a,a			;183d
	or 001h		;183e
	call 082afh		;1840   ; -> carg2 copia
	pop de			;1843
	pop hl			;1844
	pop bc			;1845
	ret			;1846
L_1847:
	push bc			;1847
	push hl			;1848
	push de			;1849
	push bc			;184a
	call 084e0h		;184b   ; -> carg2 en_fuente
	ld bc,00808h		;184e
	pop af			;1851
	rlca			;1852
	rlca			;1853
	rlca			;1854
	rlca			;1855
	or 048h		;1856
	call 08386h		;1858   ; -> carg2 copia_logica
	pop de			;185b
	pop hl			;185c
	pop bc			;185d
	ret			;185e
L_185F:
	ld de,07600h		;185f
	ld hl,0c780h		;1862
	ld bc,00080h		;1865
	call 08d08h		;1868   ; -> carg2 ldirvm
	ret			;186b
L_186C:
	ld hl,000d4h		;186c
	ld bc,0002ch		;186f
	xor a			;1872
	ld d,001h		;1873
	call 08273h		;1875   ; -> carg2 rellena
	call 08e58h		;1878   ; -> carg2 fuente_15
	ld a,001h		;187b
	ld (0faf6h),a		;187d
	ld hl,018a0h		;1880
	ld de,0f0dch		;1883
	ld c,00fh		;1886
	ld b,001h		;1888
	call 083d2h		;188a   ; -> carg2 pinta_letras
	ld c,002h		;188d
	ld b,001h		;188f
	call 083d2h		;1891   ; -> carg2 pinta_letras
	ld hl,018dbh		;1894
	ld de,0f200h		;1897
	ld b,014h		;189a
	call 08437h		;189c   ; -> carg2 copia_bloques
	ret			;189f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x18a0..0x18b0  (16 bytes)
DATA_18A0:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 18a0  ................

; ======================================================================
; CODIGO 0x18b0..0x18db  (43 bytes)
; ======================================================================


L_18B0:
	ld hl,0c305h		;18b0
	ld a,(0c007h)		;18b3
	ld (0c304h),a		;18b6
	and 00fh		;18b9
	jr z,L_18C0		;18bb
	xor a			;18bd
	ld (hl),a			;18be
	ret			;18bf
L_18C0:
	inc (hl)			;18c0
	ld a,(hl)			;18c1
	and 00fh		;18c2
	ret nz			;18c4
	ld a,(0c304h)		;18c5
	ld b,a			;18c8
	ld a,(0c008h)		;18c9
	and 00fh		;18cc
	or b			;18ce
	ld (0c304h),a		;18cf
	ret			;18d2
L_18D3:
	xor a			;18d3
	ld (0c305h),a		;18d4
	ld (0c304h),a		;18d7
	ret			;18da

; ----------------------------------------------------------------------
; DATOS sin identificar  0x18db..0x1b5b  (640 bytes)
DATA_18DB:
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


L_1B5B:
	push af			;1b5b
	add a,a			;1b5c
	add a,a			;1b5d
	add a,a			;1b5e
	add a,a			;1b5f
	add a,a			;1b60
	or 03fh		;1b61
	ld b,a			;1b63
	pop af			;1b64
	and 001h		;1b65
	ld l,000h		;1b67
	jr z,L_1B6D		;1b69
	ld l,0e0h		;1b6b
L_1B6D:
	ld h,000h		;1b6d
	di			;1b6f
	ld a,(0c02fh)		;1b70
	ld c,a			;1b73
	inc c			;1b74
	ld a,b			;1b75
	out (c),a		;1b76
	ld a,082h		;1b78
	out (c),a		;1b7a
	ld a,007h		;1b7c
	out (c),a		;1b7e
	ld a,099h		;1b80
	out (c),a		;1b82
	out (c),l		;1b84
	ld a,09ah		;1b86
	out (c),a		;1b88
	nop			;1b8a
	out (c),h		;1b8b
	inc a			;1b8d
	out (c),a		;1b8e
	di			;1b90
	ret			;1b91
L_1B92:
	inc hl			;1b92
	ld b,003h		;1b93
	ld c,000h		;1b95
	jp L_1BA9		;1b97

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1b9a..0x1b9c  (2 bytes)
DATA_1B9A:
	defb 00eh,000h	; 1b9a

; ======================================================================
; CODIGO 0x1b9c..0x1bcc  (48 bytes)
; ======================================================================


L_1B9C:
	dec b			;1b9c
	jr nz,L_1BA1		;1b9d
	ld c,0ffh		;1b9f
L_1BA1:
	ld a,(hl)			;1ba1
	rra			;1ba2
	rra			;1ba3
	rra			;1ba4
	rra			;1ba5
	call L_1BB7		;1ba6
L_1BA9:
	ld a,(hl)			;1ba9
	dec b			;1baa
	jr nz,L_1BAF		;1bab
	ld c,0ffh		;1bad
L_1BAF:
	inc b			;1baf
	call L_1BB7		;1bb0
	dec hl			;1bb3
	djnz L_1B9C		;1bb4
	ret			;1bb6
L_1BB7:
	and 00fh		;1bb7
	jr z,L_1BBD		;1bb9
	ld c,0ffh		;1bbb
L_1BBD:
	add a,010h		;1bbd
	and c			;1bbf
	push bc			;1bc0
	ld b,000h		;1bc1
	call L_1847		;1bc3
	pop bc			;1bc6
	ld a,d			;1bc7
	add a,008h		;1bc8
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


L_1BF8:
	add a,010h		;1bf8
	and c			;1bfa
	ld b,000h		;1bfb
	call L_1847		;1bfd
	ld a,d			;1c00
	add a,008h		;1c01
	ld d,a			;1c03
	ret			;1c04
L_1C05:
	ld a,(hl)			;1c05
	add a,000h		;1c06
	daa			;1c08
	ld hl,0d000h		;1c09
	ld (hl),a			;1c0c
	ld c,000h		;1c0d
	ld a,(hl)			;1c0f
	rra			;1c10
	rra			;1c11
	rra			;1c12
	rra			;1c13
	and 00fh		;1c14
	jr z,L_1C1A		;1c16
	ld c,0ffh		;1c18
L_1C1A:
	call L_1BF8		;1c1a
	ld a,(hl)			;1c1d
	and 00fh		;1c1e
	ld c,0ffh		;1c20
	call L_1BF8		;1c22
	ret			;1c25
L_1C26:
	xor a			;1c26
	ld (0faf6h),a		;1c27
	call L_1CDC		;1c2a
	call L_1C43		;1c2d
	call L_1C5D		;1c30
	call L_1C74		;1c33
	call L_1C8B		;1c36
	call L_1CA2		;1c39
	call L_1C50		;1c3c
	call L_1CB9		;1c3f
	ret			;1c42
L_1C43:
	ld hl,02082h		;1c43
	ld de,07800h		;1c46
	ld bc,00020h		;1c49
	call 08d08h		;1c4c   ; -> carg2 ldirvm
	ret			;1c4f
L_1C50:
	ld hl,020a2h		;1c50
	ld de,07f80h		;1c53
	ld bc,00020h		;1c56
	call 08d08h		;1c59   ; -> carg2 ldirvm
	ret			;1c5c
L_1C5D:
	ld hl,01cd0h		;1c5d
	ld de,0c780h		;1c60
	ld bc,00004h		;1c63
	ldir		;1c66
	ld hl,07400h		;1c68
	ld bc,00010h		;1c6b
	ld a,00fh		;1c6e
	call 08d1bh		;1c70   ; -> carg2 rellena_vram
	ret			;1c73
L_1C74:
	ld hl,01cd4h		;1c74
	ld de,0c788h		;1c77
	ld bc,00004h		;1c7a
	ldir		;1c7d
	ld hl,07420h		;1c7f
	ld bc,00010h		;1c82
	ld a,00ch		;1c85
	call 08d1bh		;1c87   ; -> carg2 rellena_vram
	ret			;1c8a
L_1C8B:
	ld hl,01cd4h		;1c8b
	ld de,0c78ch		;1c8e
	ld bc,00004h		;1c91
	ldir		;1c94
	ld hl,07430h		;1c96
	ld bc,00010h		;1c99
	ld a,00ch		;1c9c
	call 08d1bh		;1c9e   ; -> carg2 rellena_vram
	ret			;1ca1
L_1CA2:
	ld hl,01cd4h		;1ca2
	ld de,0c790h		;1ca5
	ld bc,00004h		;1ca8
	ldir		;1cab
	ld hl,07440h		;1cad
	ld bc,00010h		;1cb0
	ld a,00ah		;1cb3
	call 08d1bh		;1cb5   ; -> carg2 rellena_vram
	ret			;1cb8
L_1CB9:
	ld hl,01cd8h		;1cb9
	ld de,0c7fch		;1cbc
	ld bc,00004h		;1cbf
	ldir		;1cc2
	ld hl,075f0h		;1cc4
	ld bc,00010h		;1cc7
	ld a,00ah		;1cca
	call 08d1bh		;1ccc   ; -> carg2 rellena_vram
	ret			;1ccf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1cd0..0x1cdc  (12 bytes)
DATA_1CD0:
	defb 0e0h,000h,000h,000h,0e0h,000h,000h,000h,0e0h,000h,0f0h,000h	; 1cd0  ............

; ======================================================================
; CODIGO 0x1cdc..0x1cff  (35 bytes)
; ======================================================================


L_1CDC:
	ld hl,01d03h		;1cdc
	ld de,07820h		;1cdf
	ld bc,00020h		;1ce2
	call 08d08h		;1ce5   ; -> carg2 ldirvm
	ld hl,07410h		;1ce8
	ld bc,00010h		;1ceb
	ld a,008h		;1cee
	call 08d1bh		;1cf0   ; -> carg2 rellena_vram
	ld hl,01cffh		;1cf3
	ld de,0c784h		;1cf6
	ld bc,00004h		;1cf9
	ldir		;1cfc
	ret			;1cfe

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1cff..0x1d23  (36 bytes)
DATA_1CFF:
	defb 0e0h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,038h,07ch,0feh	; 1cff  .............8|.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d0f  ................
	defb 000h,000h,000h,000h	; 1d1f

; ======================================================================
; CODIGO 0x1d23..0x1d46  (35 bytes)
; ======================================================================


L_1D23:
	ld hl,01de2h		;1d23
	ld de,07900h		;1d26
	ld bc,00040h		;1d29
	call 08d08h		;1d2c   ; -> carg2 ldirvm
	ld hl,07570h		;1d2f
	ld bc,00050h		;1d32
	ld a,04ah		;1d35
	call 08d1bh		;1d37   ; -> carg2 rellena_vram
	ld hl,01d46h		;1d3a
	ld de,0c7dch		;1d3d
	ld bc,00014h		;1d40
	ldir		;1d43
	ret			;1d45

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1d46..0x1d5a  (20 bytes)
DATA_1D46:
	defb 0e0h,094h,000h,000h,0e0h,0a0h,000h,000h,0e0h,0ach,000h,000h,0e0h,0b8h,000h,000h	; 1d46  ................
	defb 0e0h,0c4h,000h,000h	; 1d56

; ======================================================================
; CODIGO 0x1d5a..0x1d88  (46 bytes)
; ======================================================================


L_1D5A:
	ld hl,01f02h		;1d5a
	ld de,07900h		;1d5d
	ld bc,00180h		;1d60
	call 08d08h		;1d63   ; -> carg2 ldirvm
	ld hl,07570h		;1d66
	ld bc,00020h		;1d69
	ld a,040h		;1d6c
	call 08d1bh		;1d6e   ; -> carg2 rellena_vram
	ld hl,07590h		;1d71
	ld bc,00060h		;1d74
	ld a,04ah		;1d77
	call 08d1bh		;1d79   ; -> carg2 rellena_vram
	ld hl,01d88h		;1d7c
	ld de,0c7dch		;1d7f
	ld bc,00020h		;1d82
	ldir		;1d85
	ret			;1d87

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1d88..0x1da8  (32 bytes)
DATA_1D88:
	defb 036h,0a3h,020h,000h,046h,0a3h,024h,000h,02dh,0d8h,0fch,000h,02dh,0ceh,0fch,000h	; 1d88  6. .F.$.-...-...
	defb 017h,090h,0fch,000h,017h,0a0h,0fch,000h,017h,0b0h,0fch,000h,017h,0c0h,0fch,000h	; 1d98  ................

; ======================================================================
; CODIGO 0x1da8..0x1de2  (58 bytes)
; ======================================================================


L_1DA8:
	ld hl,01e22h		;1da8
	ld de,07840h		;1dab
	ld bc,000c0h		;1dae
	call 08d08h		;1db1   ; -> carg2 ldirvm
	ld hl,07450h		;1db4
	ld bc,00120h		;1db7
	ld a,00ah		;1dba
	call 08d1bh		;1dbc   ; -> carg2 rellena_vram
	ld hl,01ee2h		;1dbf
	ld de,07fc0h		;1dc2
	ld bc,00020h		;1dc5
	call 08d08h		;1dc8   ; -> carg2 ldirvm
	ret			;1dcb
L_1DCC:
	ld hl,07fe0h		;1dcc
	ld bc,00020h		;1dcf
	ld a,000h		;1dd2
	call 08d1bh		;1dd4   ; -> carg2 rellena_vram
	ret			;1dd7
L_1DD8:
	call L_1C26		;1dd8
	call L_1DCC		;1ddb
	call L_1DA8		;1dde
	ret			;1de1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1de2..0x20c2  (736 bytes)
DATA_1DE2:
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
	defb 080h,0c0h,0e0h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2082  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2092  ................
	defb 0feh,07ch,038h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20a2  .|8.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20b2  ................

; ======================================================================
; CODIGO 0x20c2..0x2102  (64 bytes)
; ======================================================================


L_20C2:
	call L_1778		;20c2
	xor a			;20c5
	ld b,010h		;20c6
	ld hl,02102h		;20c8
L_20CB:
	push af			;20cb
	push bc			;20cc
	push hl			;20cd
	push hl			;20ce
	add a,a			;20cf
	ld hl,00450h		;20d0
	call 0806bh		;20d3   ; -> carg2 suma_hl
	ex de,hl			;20d6
	call 08a20h		;20d7   ; -> carg2 lee_d000_2
	ld hl,08000h		;20da
	ld de,0d000h		;20dd
	ld a,040h		;20e0
	call L_2138		;20e2
	pop hl			;20e5
	ld e,(hl)			;20e6
	inc hl			;20e7
	ld d,(hl)			;20e8
	inc hl			;20e9
	ld a,(hl)			;20ea
	add a,a			;20eb
	add a,a			;20ec
	or 001h		;20ed
	ld hl,00000h		;20ef
	ld bc,04830h		;20f2
	call 082afh		;20f5   ; -> carg2 copia
	pop hl			;20f8
	pop bc			;20f9
	pop af			;20fa
	inc hl			;20fb
	inc hl			;20fc
	inc hl			;20fd
	inc a			;20fe
	djnz L_20CB		;20ff
	ret			;2101

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2102..0x2132  (48 bytes)
DATA_2102:
	defb 000h,000h,002h,000h,048h,002h,000h,090h,002h,030h,000h,002h,030h,048h,002h,030h	; 2102  ....H....0..0H.0
	defb 090h,002h,060h,000h,002h,060h,048h,002h,060h,090h,002h,090h,000h,002h,090h,048h	; 2112  ..`..`H.`......H
	defb 002h,090h,090h,002h,0c0h,000h,002h,0c0h,048h,002h,0c0h,090h,002h,000h,000h,003h	; 2122  ........H.......

; ======================================================================
; CODIGO 0x2132..0x2214  (226 bytes)
; ======================================================================


L_2132:
	ex de,hl			;2132
	ld e,(hl)			;2133
	inc hl			;2134
	ld d,(hl)			;2135
	inc hl			;2136
	ex de,hl			;2137
L_2138:
	ex af,af'			;2138
	call 08d51h		;2139   ; -> carg2 dir_vram
	exx			;213c
	ld a,(0c02fh)		;213d
	ld c,a			;2140
	exx			;2141
	ex af,af'			;2142
	ld c,a			;2143
	ex af,af'			;2144
L_2145:
	ld a,(de)			;2145
	and a			;2146
	ret z			;2147
	inc de			;2148
	ld b,a			;2149
	and 07fh		;214a
	cp b			;214c
	jr z,L_2164		;214d
	and a			;214f
	jr z,L_2177		;2150
	ld b,a			;2152
L_2153:
	call L_217A		;2153
	exx			;2156
	call L_218D		;2157
	out (c),a		;215a
	exx			;215c
	call L_217D		;215d
	djnz L_2153		;2160
	jr L_2145		;2162
L_2164:
	call L_217A		;2164
	exx			;2167
	call L_218D		;2168
	exx			;216b
L_216C:
	exx			;216c
	out (c),a		;216d
	exx			;216f
	call L_217D		;2170
	djnz L_216C		;2173
	jr L_2145		;2175
L_2177:
	ex af,af'			;2177
	jr L_2132		;2178
L_217A:
	ld a,(de)			;217a
	inc de			;217b
	ret			;217c
L_217D:
	dec c			;217d
	ret nz			;217e
	ld c,a			;217f
	ld a,080h		;2180
	call 0806bh		;2182   ; -> carg2 suma_hl
	call 08d51h		;2185   ; -> carg2 dir_vram
	ld a,c			;2188
	ex af,af'			;2189
	ld c,a			;218a
	ex af,af'			;218b
	ret			;218c
L_218D:
	ld b,a			;218d
	rra			;218e
	rra			;218f
	rra			;2190
	rra			;2191
	and 00fh		;2192
	call L_21A6		;2194
	add a,a			;2197
	add a,a			;2198
	add a,a			;2199
	add a,a			;219a
	push af			;219b
	ld a,b			;219c
	and 00fh		;219d
	call L_21A6		;219f
	ld b,a			;21a2
	pop af			;21a3
	or b			;21a4
	ret			;21a5
L_21A6:
	cp 007h		;21a6
	jr nz,L_21AB		;21a8
	inc a			;21aa
L_21AB:
	cp 00fh		;21ab
	jr nz,L_21B1		;21ad
	ld a,001h		;21af
L_21B1:
	cp 00bh		;21b1
	jr nz,L_21B7		;21b3
	ld a,00fh		;21b5
L_21B7:
	ret			;21b7
L_21B8:
	call L_21C5		;21b8
	call L_21F9		;21bb
	call L_21DF		;21be
	call L_21EC		;21c1
	ret			;21c4
L_21C5:
	nop			;21c5
	ld a,(0c060h)		;21c6
	ld hl,02214h		;21c9
	call 08062h		;21cc   ; -> carg2 palabra_tabla
	call L_22E4		;21cf
	ld a,(0c060h)		;21d2
	ld hl,02234h		;21d5
	call 08062h		;21d8   ; -> carg2 palabra_tabla
	call L_22E4		;21db
	ret			;21de
L_21DF:
	ld hl,022cch		;21df
	call L_22E4		;21e2
	ld hl,022d2h		;21e5
	call L_22E4		;21e8
	ret			;21eb
L_21EC:
	ld hl,022d8h		;21ec
	call L_22E4		;21ef
	ld hl,022deh		;21f2
	call L_22E4		;21f5
	ret			;21f8
L_21F9:
	ld a,003h		;21f9
	ld (0faf6h),a		;21fb
	ld a,060h		;21fe
	ld bc,00010h		;2200
	ld hl,0dff0h		;2203
	call 08d1bh		;2206   ; -> carg2 rellena_vram
	xor a			;2209
	ld bc,00020h		;220a
	ld hl,0cfe0h		;220d
	call 08d1bh		;2210   ; -> carg2 rellena_vram
	ret			;2213

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2214..0x22e4  (208 bytes)
DATA_2214:
	defb 054h,022h,054h,022h,054h,022h,054h,022h,05ah,022h,05ah,022h,05ah,022h,05ah,022h	; 2214  T"T"T"T"Z"Z"Z"Z"
	defb 060h,022h,060h,022h,060h,022h,060h,022h,066h,022h,066h,022h,066h,022h,066h,022h	; 2224  `"`"`"`"f"f"f"f"
	defb 06ch,022h,072h,022h,078h,022h,07eh,022h,084h,022h,08ah,022h,090h,022h,096h,022h	; 2234  l"r"x"~"."."."."
	defb 09ch,022h,0a2h,022h,0a8h,022h,0aeh,022h,0b4h,022h,0bah,022h,0c0h,022h,0c6h,022h	; 2244  ."."."."."."."."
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


L_22E4:
	call L_2337		;22e4
	push hl			;22e7
	ld a,(0c080h)		;22e8
	ld h,a			;22eb
	ld l,000h		;22ec
	push hl			;22ee
	call 0893dh		;22ef   ; -> carg2 lee_4000
	pop hl			;22f2
	add hl,hl			;22f3
	ld c,l			;22f4
	ld b,h			;22f5
	ld a,(0c081h)		;22f6
	ld (0faf6h),a		;22f9
	pop de			;22fc
	ld hl,04000h		;22fd
	call 08d08h		;2300   ; -> carg2 ldirvm
	ret			;2303

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2304..0x2337  (51 bytes)
DATA_2304:
	defb 0cdh,037h,023h,0cdh,022h,023h,0c5h,0d5h,0e5h,03ah,081h,0c0h,001h,020h,040h,0cdh	; 2304  .7#."#...:... @.
	defb 0f3h,082h,0e1h,0cdh,04ah,023h,0d1h,0cdh,04fh,023h,0c1h,010h,0e9h,0c9h,0e5h,03ah	; 2314  ....J#..O#.....:
	defb 080h,0c0h,067h,02eh,000h,0cdh,03dh,089h,0d1h,03ah,080h,0c0h,0cbh,03fh,047h,021h	; 2324  ..g...=..:...?G!
	defb 000h,040h,0c9h	; 2334

; ======================================================================
; CODIGO 0x2337..0x234a  (19 bytes)
; ======================================================================


L_2337:
	ld e,(hl)			;2337
	inc hl			;2338
	ld d,(hl)			;2339
	inc hl			;233a
	ld a,(hl)			;233b
	ld (0c080h),a		;233c
	inc hl			;233f
	ld a,(hl)			;2340
	ld (0c081h),a		;2341
	inc hl			;2344
	ld a,(hl)			;2345
	inc hl			;2346
	ld h,(hl)			;2347
	ld l,a			;2348
	ret			;2349

; ----------------------------------------------------------------------
; DATOS sin identificar  0x234a..0x2359  (15 bytes)
DATA_234A:
	defb 011h,000h,004h,019h,0c9h,07ah,0c6h,040h,057h,0d0h,07bh,0c6h,020h,05fh,0c9h	; 234a  .....z.@W.{. _.

; ======================================================================
; CODIGO 0x2359..0x235f  (6 bytes)
; ======================================================================


L_2359:
	ld a,(0c301h)		;2359
	call 08075h		;235c   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x235f..0x236b  (12 bytes)
DATA_235F:
	defb 06bh,023h,076h,023h,0ach,023h,0afh,023h,0f5h,023h,002h,024h	; 235f  k#v#.#.#.#.$

; ======================================================================
; CODIGO 0x236b..0x239c  (49 bytes)
; ======================================================================


L_236B:
	xor a			;236b
	ld (0c310h),a		;236c
	ld a,001h		;236f
	call 09003h		;2371   ; -> son2fm entrada_pide o son2 L_9003
	jr L_2397		;2374
L_2376:
	call 08116h		;2376   ; -> carg2 apaga_pantalla
	xor a			;2379
	ld (0c340h),a		;237a
	call L_2661		;237d
	call L_0ADC		;2380
	ld hl,0243eh		;2383
	call 0818dh		;2386   ; -> carg2 paleta_lista
	call L_2427		;2389
	call L_242A		;238c
	call 08109h		;238f   ; -> carg2 enciende_pantalla
	ld a,004h		;2392
	call 09003h		;2394   ; -> son2fm entrada_pide o son2 L_9003
L_2397:
	ld hl,0c301h		;2397
	inc (hl)			;239a
	ret			;239b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x239c..0x23ac  (16 bytes)
DATA_239C:
	defb 0f3h,03ah,02fh,0c0h,04fh,00ch,03eh,0d0h,0edh,079h,03eh,093h,0edh,079h,0fbh,0c9h	; 239c  .:/.O.>..y>..y..

; ======================================================================
; CODIGO 0x23ac..0x243e  (146 bytes)
; ======================================================================


L_23AC:
	jp L_2397		;23ac
L_23AF:
	ld a,(0c007h)		;23af
	and 030h		;23b2
	jr nz,L_23CB		;23b4
	ld a,(0c340h)		;23b6
	call L_3E8D		;23b9
	ld hl,0c340h		;23bc
	cp (hl)			;23bf
	ret z			;23c0
	ld (hl),a			;23c1
	ld a,010h		;23c2
	call 09003h		;23c4   ; -> son2fm entrada_pide o son2 L_9003
	call L_2661		;23c7
	ret			;23ca
L_23CB:
	ld a,(0c340h)		;23cb
	cp 002h		;23ce
	jr z,L_2421		;23d0
	ld a,012h		;23d2
	call 09003h		;23d4   ; -> son2fm entrada_pide o son2 L_9003
	ld a,(0c340h)		;23d7
	and a			;23da
	jr z,L_23E9		;23db
	ld hl,0c339h		;23dd
	ld a,(hl)			;23e0
	inc a			;23e1
	and 003h		;23e2
	ld (hl),a			;23e4
	call L_2427		;23e5
	ret			;23e8
L_23E9:
	ld hl,0c33ah		;23e9
	ld a,(hl)			;23ec
	inc a			;23ed
	and 003h		;23ee
	ld (hl),a			;23f0
	call L_242A		;23f1
	ret			;23f4
L_23F5:
	ld a,011h		;23f5
	call 09003h		;23f7   ; -> son2fm entrada_pide o son2 L_9003
	ld a,03ch		;23fa
	ld (0c308h),a		;23fc
	jp L_2397		;23ff
L_2402:
	call L_2674		;2402
	ld a,(0c003h)		;2405
	bit 2,a		;2408
	call nz,L_2661		;240a
	ld hl,0c308h		;240d
	dec (hl)			;2410
	ret nz			;2411
	call L_2674		;2412
	ld a,(0c339h)		;2415
	ld (0c321h),a		;2418
	ld a,001h		;241b
	ld (0c310h),a		;241d
	ret			;2420
L_2421:
	ld a,004h		;2421
	ld (0c301h),a		;2423
	ret			;2426
L_2427:
	call L_267A		;2427
L_242A:
	ld a,(0c33ah)		;242a
	ld b,a			;242d
	ld a,(0c339h)		;242e
	add a,a			;2431
	add a,a			;2432
	add a,b			;2433
	ld hl,02451h		;2434
	call 08062h		;2437   ; -> carg2 palabra_tabla
	call 0818dh		;243a   ; -> carg2 paleta_lista
	ret			;243d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x243e..0x2661  (547 bytes)
DATA_243E:
	defb 000h,003h,001h,001h,000h,000h,002h,022h,002h,003h,044h,004h,004h,066h,006h,00fh	; 243e  ......."..D..f..
	defb 077h,007h,0ffh,071h,024h,090h,024h,0afh,024h,0ceh,024h,0edh,024h,00ch,025h,02bh	; 244e  w..q$.$.$.$.$.%+
	defb 025h,04ah,025h,069h,025h,088h,025h,0a7h,025h,0c6h,025h,0e5h,025h,004h,026h,023h	; 245e  %J%i%.%.%.%.%.&#
	defb 026h,042h,026h,005h,030h,000h,006h,040h,000h,007h,050h,000h,008h,070h,000h,009h	; 246e  &B&.0..@..P..p..
	defb 073h,003h,00ah,034h,003h,00bh,045h,004h,00ch,056h,005h,00dh,067h,006h,00eh,077h	; 247e  s..4..E..V..g..w
	defb 007h,0ffh,005h,003h,000h,006h,004h,001h,007h,005h,001h,008h,007h,002h,009h,007h	; 248e  ................
	defb 004h,00ah,033h,003h,00bh,044h,004h,00ch,055h,005h,00dh,066h,006h,00eh,077h,007h	; 249e  ..3..D..U..f..w.
	defb 0ffh,005h,030h,000h,006h,040h,000h,007h,050h,000h,008h,070h,000h,009h,073h,003h	; 24ae  ..0..@..P..p..s.
	defb 00ah,040h,002h,00bh,050h,003h,00ch,060h,004h,00dh,070h,005h,00eh,074h,006h,0ffh	; 24be  .@..P..`..p..t..
	defb 005h,030h,001h,006h,040h,001h,007h,050h,002h,008h,070h,003h,009h,073h,005h,00ah	; 24ce  .0..@..P..p..s..
	defb 003h,000h,00bh,004h,000h,00ch,005h,001h,00dh,007h,002h,00eh,027h,004h,0ffh,005h	; 24de  ............'...
	defb 050h,004h,006h,060h,005h,007h,070h,006h,008h,004h,000h,009h,005h,000h,00ah,007h	; 24ee  P..`..p.........
	defb 000h,00bh,045h,004h,00ch,056h,005h,00dh,067h,006h,00eh,077h,007h,0ffh,005h,040h	; 24fe  ..E..V..g..w...@
	defb 000h,006h,050h,000h,007h,070h,000h,008h,040h,000h,009h,050h,000h,00ah,070h,000h	; 250e  ..P..p..@..P..p.
	defb 00bh,020h,000h,00ch,030h,000h,00dh,050h,000h,00eh,070h,000h,0ffh,005h,004h,000h	; 251e  . ..0..P..p.....
	defb 006h,006h,000h,007h,017h,002h,008h,056h,005h,009h,067h,006h,00ah,077h,007h,00bh	; 252e  .......V..g..w..
	defb 030h,000h,00ch,040h,000h,00dh,050h,000h,00eh,070h,000h,0ffh,005h,056h,005h,006h	; 253e  0..@..P..p...V..
	defb 067h,006h,007h,077h,007h,008h,025h,003h,009h,036h,004h,00ah,047h,005h,00bh,030h	; 254e  g..w..%..6..G..0
	defb 002h,00ch,050h,003h,00dh,070h,005h,00eh,072h,006h,0ffh,005h,020h,000h,006h,030h	; 255e  ..P..p..r... ..0
	defb 000h,007h,040h,000h,008h,060h,000h,009h,072h,002h,00ah,001h,000h,00bh,012h,001h	; 256e  ..@..`..r.......
	defb 00ch,023h,002h,00dh,034h,003h,00eh,056h,005h,0ffh,005h,040h,002h,006h,050h,003h	; 257e  .#..4..V...@..P.
	defb 007h,060h,004h,008h,070h,005h,009h,073h,006h,00ah,040h,002h,00bh,050h,003h,00ch	; 258e  .`..p..s..@..P..
	defb 060h,004h,00dh,070h,005h,00eh,073h,006h,0ffh,005h,033h,003h,006h,044h,004h,007h	; 259e  `..p..s...3..D..
	defb 055h,005h,008h,066h,006h,009h,077h,007h,00ah,022h,002h,00bh,033h,003h,00ch,044h	; 25ae  U..f..w.."..3..D
	defb 004h,00dh,066h,006h,00eh,077h,007h,0ffh,005h,004h,001h,006h,005h,002h,007h,006h	; 25be  ..f..w..........
	defb 003h,008h,007h,004h,009h,027h,005h,00ah,000h,001h,00bh,000h,002h,00ch,000h,003h	; 25ce  .....'..........
	defb 00dh,000h,004h,00eh,002h,006h,0ffh,005h,010h,004h,006h,030h,006h,007h,040h,000h	; 25de  ...........0..@.
	defb 008h,060h,000h,009h,072h,002h,00ah,060h,004h,00bh,070h,005h,00ch,004h,002h,00dh	; 25ee  .`..r..`..p.....
	defb 006h,004h,00eh,007h,005h,0ffh,005h,015h,002h,006h,037h,004h,007h,015h,002h,008h	; 25fe  ..........7.....
	defb 026h,003h,009h,037h,004h,00ah,015h,002h,00bh,037h,004h,00ch,015h,002h,00dh,026h	; 260e  &..7.....7.....&
	defb 003h,00eh,037h,004h,0ffh,005h,056h,005h,006h,077h,007h,007h,030h,000h,008h,050h	; 261e  ..7...V..w..0..P
	defb 000h,009h,070h,000h,00ah,040h,000h,00bh,070h,000h,00ch,030h,000h,00dh,050h,000h	; 262e  ..p..@..p..0..P.
	defb 00eh,070h,000h,0ffh,005h,005h,002h,006h,007h,003h,007h,050h,003h,008h,070h,005h	; 263e  .p.........P..p.
	defb 009h,070h,006h,00ah,045h,004h,00bh,077h,007h,00ch,050h,003h,00dh,070h,005h,00eh	; 264e  .p..E..w..P..p..
	defb 070h,006h,0ffh	; 265e

; ======================================================================
; CODIGO 0x2661..0x266e  (13 bytes)
; ======================================================================


L_2661:
	ld a,(0c340h)		;2661
	ld hl,0266eh		;2664
	call 08062h		;2667   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;266a
	ret			;266d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x266e..0x2674  (6 bytes)
DATA_266E:
	defb 098h,090h,0a8h,090h,0b8h,090h	; 266e

; ======================================================================
; CODIGO 0x2674..0x26bb  (71 bytes)
; ======================================================================


L_2674:
	ld hl,0c780h		;2674
	ld (hl),0e0h		;2677
	ret			;2679
L_267A:
	ld a,(0c339h)		;267a
	add a,a			;267d
	add a,a			;267e
	add a,a			;267f
	add a,a			;2680
	add a,a			;2681
	or 03fh		;2682
	ld b,a			;2684
	ld a,(0c339h)		;2685
	and 001h		;2688
	ld l,000h		;268a
	jr z,L_2690		;268c
	ld l,0e0h		;268e
L_2690:
	ld h,000h		;2690
	di			;2692
	ld a,(0c02fh)		;2693
	ld c,a			;2696
	inc c			;2697
	ld a,b			;2698
	out (c),a		;2699
	ld a,082h		;269b
	out (c),a		;269d
	ld a,007h		;269f
	out (c),a		;26a1
	ld a,099h		;26a3
	out (c),a		;26a5
	out (c),l		;26a7
	ld a,09ah		;26a9
	out (c),a		;26ab
	nop			;26ad
	out (c),h		;26ae
	inc a			;26b0
	out (c),a		;26b1
	di			;26b3
	ret			;26b4
L_26B5:
	ld a,(0c301h)		;26b5
	call 08075h		;26b8   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x26bb..0x26c7  (12 bytes)
DATA_26BB:
	defb 0c7h,026h,0d2h,026h,0f8h,026h,0fbh,026h,046h,027h,053h,027h	; 26bb  .&.&.&.&F'S'

; ======================================================================
; CODIGO 0x26c7..0x273e  (119 bytes)
; ======================================================================


L_26C7:
	xor a			;26c7
	ld (0c310h),a		;26c8
	ld a,001h		;26cb
	call 09003h		;26cd   ; -> son2fm entrada_pide o son2 L_9003
	jr L_26F3		;26d0
L_26D2:
	call 08116h		;26d2   ; -> carg2 apaga_pantalla
	xor a			;26d5
	ld (0c340h),a		;26d6
	call L_2778		;26d9
	call L_0AB6		;26dc
	ld hl,0243eh		;26df
	call 0818dh		;26e2   ; -> carg2 paleta_lista
	ld a,(0c322h)		;26e5
	call L_272B		;26e8
	call 08109h		;26eb   ; -> carg2 enciende_pantalla
	ld a,004h		;26ee
	call 09003h		;26f0   ; -> son2fm entrada_pide o son2 L_9003
L_26F3:
	ld hl,0c301h		;26f3
	inc (hl)			;26f6
	ret			;26f7
L_26F8:
	jp L_26F3		;26f8
L_26FB:
	ld a,(0c007h)		;26fb
	and 030h		;26fe
	jr nz,L_2717		;2700
	ld a,(0c340h)		;2702
	call L_3E64		;2705
	ld hl,0c340h		;2708
	cp (hl)			;270b
	ret z			;270c
	ld (hl),a			;270d
	ld a,010h		;270e
	call 09003h		;2710   ; -> son2fm entrada_pide o son2 L_9003
	call L_2778		;2713
	ret			;2716
L_2717:
	ld a,(0c340h)		;2717
	cp 001h		;271a
	jr z,$+86		;271c
	ld a,012h		;271e
	call 09003h		;2720   ; -> son2fm entrada_pide o son2 L_9003
	ld hl,0c322h		;2723
	ld a,(hl)			;2726
	inc a			;2727
	and 003h		;2728
	ld (hl),a			;272a
L_272B:
	ld hl,0273eh		;272b
	call 08062h		;272e   ; -> carg2 palabra_tabla
	ld a,l			;2731
	ld (0c339h),a		;2732
	ld a,h			;2735
	ld (0c33ah),a		;2736
	ld a,l			;2739
	call L_2427		;273a
	ret			;273d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x273e..0x2746  (8 bytes)
DATA_273E:
	defb 000h,000h,002h,000h,002h,001h,003h,000h	; 273e  ........

; ======================================================================
; CODIGO 0x2746..0x2785  (63 bytes)
; ======================================================================


L_2746:
	ld a,011h		;2746
	call 09003h		;2748   ; -> son2fm entrada_pide o son2 L_9003
	ld a,03ch		;274b
	ld (0c308h),a		;274d
	jp L_26F3		;2750
L_2753:
	call L_2789		;2753
	ld a,(0c003h)		;2756
	bit 2,a		;2759
	call nz,L_2778		;275b
	ld hl,0c308h		;275e
	dec (hl)			;2761
	ret nz			;2762
	call L_2789		;2763
	ld a,(0c339h)		;2766
	ld (0c321h),a		;2769
	ld a,001h		;276c
	ld (0c310h),a		;276e
	ret			;2771
L_2772:
	ld a,004h		;2772
	ld (0c301h),a		;2774
	ret			;2777
L_2778:
	ld a,(0c340h)		;2778
	ld hl,02785h		;277b
	call 08062h		;277e   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;2781
	ret			;2784

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2785..0x2789  (4 bytes)
DATA_2785:
	defb 0a0h,090h,0b8h,090h	; 2785

; ======================================================================
; CODIGO 0x2789..0x2795  (12 bytes)
; ======================================================================


L_2789:
	ld hl,0c780h		;2789
	ld (hl),0e0h		;278c
	ret			;278e
L_278F:
	ld a,(0c301h)		;278f
	call 08075h		;2792   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2795..0x27a7  (18 bytes)
DATA_2795:
	defb 0a7h,027h,0ceh,027h,0f6h,027h,0feh,027h,043h,028h,054h,028h,062h,028h,06dh,028h	; 2795  .'.'.'.'C(T(b(m(
	defb 09ah,028h	; 27a5

; ======================================================================
; CODIGO 0x27a7..0x27ca  (35 bytes)
; ======================================================================


L_27A7:
	xor a			;27a7
	ld (0c310h),a		;27a8
	ld a,(0c339h)		;27ab
	ld hl,027cah		;27ae
	call 0806bh		;27b1   ; -> carg2 suma_hl
	ld a,(hl)			;27b4
	ld (0c351h),a		;27b5
	xor a			;27b8
	ld (0c33dh),a		;27b9
	ld (0c33eh),a		;27bc
	ld (0c31fh),a		;27bf
	ld a,001h		;27c2
	call 09003h		;27c4   ; -> son2fm entrada_pide o son2 L_9003
	jp L_27F1		;27c7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x27ca..0x27ce  (4 bytes)
DATA_27CA:
	defb 001h,000h,001h,000h	; 27ca

; ======================================================================
; CODIGO 0x27ce..0x2941  (371 bytes)
; ======================================================================


L_27CE:
	call 08116h		;27ce   ; -> carg2 apaga_pantalla
	call L_08EC		;27d1
	call L_16E4		;27d4
	call L_2951		;27d7
	call L_1DD8		;27da
	call L_29EB		;27dd
	call L_2A0C		;27e0
	call L_2B00		;27e3
	call L_29B3		;27e6
	call L_2AC8		;27e9
	ld a,004h		;27ec
	call 09003h		;27ee   ; -> son2fm entrada_pide o son2 L_9003
L_27F1:
	ld hl,0c301h		;27f1
	inc (hl)			;27f4
	ret			;27f5
L_27F6:
	call 08c74h		;27f6   ; -> carg2 modo_intro
	call 08109h		;27f9   ; -> carg2 enciende_pantalla
	jr L_27F1		;27fc
L_27FE:
	ld a,(0c007h)		;27fe
	and 030h		;2801
	jp nz,L_28B8		;2803
	ld a,(0c33dh)		;2806
	call L_3E12		;2809
L_280C:
	ld (0d000h),a		;280c
	and a			;280f
	jp p,L_2817		;2810
	ld a,006h		;2813
	jr L_281C		;2815
L_2817:
	cp 007h		;2817
	jr c,L_281C		;2819
	xor a			;281b
L_281C:
	ld hl,0c33dh		;281c
	cp (hl)			;281f
	ret z			;2820
	ld (hl),a			;2821
	call L_283C		;2822
	call L_28FE		;2825
	call L_29EB		;2828
	call L_2B04		;282b
	ld a,010h		;282e
	call 09003h		;2830   ; -> son2fm entrada_pide o son2 L_9003
	call L_2ABA		;2833
	ld a,004h		;2836
	ld (0c301h),a		;2838
	ret			;283b
L_283C:
	cp 006h		;283c
	ret z			;283e
	ld (0c33eh),a		;283f
	ret			;2842
L_2843:
	call L_2ACF		;2843
	ld a,(0c311h)		;2846
	and a			;2849
	ret z			;284a
	call L_2A0C		;284b
	ld a,003h		;284e
	ld (0c301h),a		;2850
	ret			;2853
L_2854:
	call L_2D65		;2854
	ld a,(0c311h)		;2857
	and a			;285a
	ret z			;285b
	ld a,006h		;285c
	ld (0c301h),a		;285e
	ret			;2861
L_2862:
	ld a,003h		;2862
	ld (0c301h),a		;2864
	ld a,(0c33dh)		;2867
	inc a			;286a
	jr L_280C		;286b
L_286D:
	ld hl,0c308h		;286d
	dec (hl)			;2870
	jr z,L_2892		;2871
	ld a,(0c311h)		;2873
	and a			;2876
	ret nz			;2877
	call L_2A06		;2878
	ld a,(0c003h)		;287b
	bit 2,a		;287e
	call nz,L_29EB		;2880
	call L_297B		;2883
	ld a,(0c311h)		;2886
	and a			;2889
	ret z			;288a
	call L_29EB		;288b
	call L_2A0C		;288e
	ret			;2891
L_2892:
	ld a,001h		;2892
	call 09003h		;2894   ; -> son2fm entrada_pide o son2 L_9003
	jp L_27F1		;2897
L_289A:
	call 08116h		;289a   ; -> carg2 apaga_pantalla
	call L_1735		;289d
	ld hl,000d4h		;28a0
	ld bc,0002ch		;28a3
	xor a			;28a6
	ld d,001h		;28a7
	call 08273h		;28a9   ; -> carg2 rellena
	call 08e58h		;28ac   ; -> carg2 fuente_15
	call L_2948		;28af
	ld a,001h		;28b2
	ld (0c310h),a		;28b4
	ret			;28b7
L_28B8:
	ld a,(0c33dh)		;28b8
	cp 006h		;28bb
	jr z,L_28E4		;28bd
	ld a,012h		;28bf
	call 09003h		;28c1   ; -> son2fm entrada_pide o son2 L_9003
	ld a,005h		;28c4
	ld (0c301h),a		;28c6
	xor a			;28c9
	ld (0c302h),a		;28ca
	ld a,(0c33dh)		;28cd
	ld b,a			;28d0
	ld hl,0c047h		;28d1
	or (hl)			;28d4
	jr nz,L_28DF		;28d5
	ld a,(0c039h)		;28d7
	and a			;28da
	jr z,L_28DF		;28db
	ld b,006h		;28dd
L_28DF:
	ld a,b			;28df
	ld (0c303h),a		;28e0
	ret			;28e3
L_28E4:
	ld a,011h		;28e4
	call 09003h		;28e6   ; -> son2fm entrada_pide o son2 L_9003
	call L_2ABA		;28e9
	call L_2961		;28ec
	ld a,007h		;28ef
	ld (0c301h),a		;28f1
	ld a,05ah		;28f4
	ld (0c308h),a		;28f6
	xor a			;28f9
	ld (0c311h),a		;28fa
	ret			;28fd
L_28FE:
	ld a,(0c31fh)		;28fe
	ld b,a			;2901
	ld a,(0c33dh)		;2902
	cp 006h		;2905
	jr z,L_2935		;2907
	ld (0c31fh),a		;2909
	sub b			;290c
	cp 001h		;290d
	jr z,L_2921		;290f
	cp 0fbh		;2911
	jr z,L_2921		;2913
	cp 0ffh		;2915
	jr z,L_291D		;2917
	cp 005h		;2919
	jr nz,L_293B		;291b
L_291D:
	ld c,002h		;291d
	jr L_2923		;291f
L_2921:
	ld c,0feh		;2921
L_2923:
	ld hl,02941h		;2923
	ld a,(0c33dh)		;2926
	call 0806bh		;2929   ; -> carg2 suma_hl
	ld a,(hl)			;292c
L_292D:
	ld (0c31dh),a		;292d
	ld a,c			;2930
	ld (0c31ch),a		;2931
	ret			;2934
L_2935:
	ld a,005h		;2935
	ld c,000h		;2937
	jr L_292D		;2939
L_293B:
	ld a,001h		;293b
	ld c,000h		;293d
	jr L_292D		;293f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2941..0x2948  (7 bytes)
DATA_2941:
	defb 000h,0d6h,0ach,080h,056h,02ch,000h	; 2941

; ======================================================================
; CODIGO 0x2948..0x2985  (61 bytes)
; ======================================================================


L_2948:
	ld hl,00000h		;2948
	ld (0c022h),hl		;294b
	jp 08643h		;294e   ; -> carg2 modo_normal
L_2951:
	ld a,(0c350h)		;2951
	ld hl,02985h		;2954
	call 08062h		;2957   ; -> carg2 palabra_tabla
	push hl			;295a
	pop ix		;295b
	call L_3DE7		;295d
	ret			;2960
L_2961:
	ld hl,02999h		;2961
	ld a,(0c33eh)		;2964
	and a			;2967
	jr z,L_296D		;2968
	ld hl,029a2h		;296a
L_296D:
	ld (0c330h),hl		;296d
	nop			;2970
	ld a,009h		;2971
	ld (0c333h),a		;2973
	xor a			;2976
	ld (0c332h),a		;2977
	ret			;297a
L_297B:
	call L_3CFD		;297b
	ld a,(0c312h)		;297e
	ld (0c311h),a		;2981
	ret			;2984

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2985..0x29b3  (46 bytes)
DATA_2985:
	defb 089h,029h,091h,029h,001h,0a0h,0a0h,00ch,008h,04ah,056h,002h,001h,000h,0a0h,00ch	; 2985  .).).....JV.....
	defb 008h,04ah,056h,003h,001h,060h,0a6h,04ah,04ah,001h,00ch,00eh,000h,002h,060h,0a6h	; 2995  .JV..`.JJ.....`.
	defb 04ah,04bh,001h,00ch,0b9h,001h,060h,0edh,04ah,003h,001h,00ch,000h,000h	; 29a5  JK....`.J.....

; ======================================================================
; CODIGO 0x29b3..0x29ba  (7 bytes)
; ======================================================================


L_29B3:
	ld hl,029bah		;29b3
	call 0818dh		;29b6   ; -> carg2 paleta_lista
	ret			;29b9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x29ba..0x29eb  (49 bytes)
DATA_29BA:
	defb 000h,000h,000h,001h,012h,001h,002h,023h,002h,003h,034h,003h,004h,045h,004h,005h	; 29ba  .......#..4..E..
	defb 056h,005h,006h,067h,006h,007h,067h,007h,008h,030h,000h,009h,040h,000h,00ah,070h	; 29ca  V..g..g..0..@..p
	defb 000h,00bh,074h,004h,00ch,077h,007h,00dh,002h,000h,00eh,004h,005h,00fh,013h,001h	; 29da  ..t..w..........
	defb 0ffh	; 29ea

; ======================================================================
; CODIGO 0x29eb..0x29f8  (13 bytes)
; ======================================================================


L_29EB:
	ld a,(0c33dh)		;29eb
	ld hl,029f8h		;29ee
	call 08062h		;29f1   ; -> carg2 palabra_tabla
	ld (0c788h),hl		;29f4
	ret			;29f7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x29f8..0x2a06  (14 bytes)
DATA_29F8:
	defb 078h,012h,080h,012h,088h,012h,090h,012h,098h,012h,0a0h,012h,0b0h,012h	; 29f8  x.............

; ======================================================================
; CODIGO 0x2a06..0x2a1e  (24 bytes)
; ======================================================================


L_2A06:
	ld hl,0c788h		;2a06
	ld (hl),0e0h		;2a09
	ret			;2a0b
L_2A0C:
	ld a,(0c33eh)		;2a0c
	ld hl,02a1eh		;2a0f
	call 08062h		;2a12   ; -> carg2 palabra_tabla
	ld de,0c794h		;2a15
	ld bc,00048h		;2a18
	ldir		;2a1b
	ret			;2a1d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2a1e..0x2aba  (156 bytes)
DATA_2A1E:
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


L_2ABA:
	ld hl,0c794h		;2aba
	ld b,048h		;2abd
L_2ABF:
	ld (hl),0e0h		;2abf
	inc hl			;2ac1
	inc hl			;2ac2
	inc hl			;2ac3
	inc hl			;2ac4
	djnz L_2ABF		;2ac5
	ret			;2ac7
L_2AC8:
	ld hl,00000h		;2ac8
	ld (0c022h),hl		;2acb
	ret			;2ace
L_2ACF:
	ld a,(0c31ch)		;2acf
	and a			;2ad2
	jr z,L_2ADC		;2ad3
	call L_2AED		;2ad5
	jr nz,L_2AE2		;2ad8
	jr L_2AE7		;2ada
L_2ADC:
	ld hl,0c31dh		;2adc
	dec (hl)			;2adf
	jr z,L_2AE7		;2ae0
L_2AE2:
	xor a			;2ae2
	ld (0c311h),a		;2ae3
	ret			;2ae6
L_2AE7:
	ld a,001h		;2ae7
	ld (0c311h),a		;2ae9
	ret			;2aec
L_2AED:
	xor a			;2aed
	ld (0c022h),a		;2aee
	ld a,(0c023h)		;2af1
	ld hl,0c31ch		;2af4
	add a,(hl)			;2af7
	ld (0c023h),a		;2af8
	ld hl,0c31dh		;2afb
	cp (hl)			;2afe
	ret			;2aff
L_2B00:
	call L_2B16		;2b00
	ret			;2b03
L_2B04:
	call L_2B0B		;2b04
	call L_2B16		;2b07
	ret			;2b0a
L_2B0B:
	ld a,(0c31eh)		;2b0b
	ld hl,02b40h		;2b0e
	call 08062h		;2b11   ; -> carg2 palabra_tabla
	jr L_2B30		;2b14
L_2B16:
	ld a,(0c33dh)		;2b16
	ld (0c31eh),a		;2b19
	ld hl,02b40h		;2b1c
	call 08062h		;2b1f   ; -> carg2 palabra_tabla
	ld b,(hl)			;2b22
	inc hl			;2b23
	ld a,b			;2b24
	and a			;2b25
	ret z			;2b26
L_2B27:
	call L_2CBD		;2b27
	call L_2CC4		;2b2a
	djnz L_2B27		;2b2d
	ret			;2b2f
L_2B30:
	ld b,(hl)			;2b30
	inc hl			;2b31
	ld a,b			;2b32
	and a			;2b33
	ret z			;2b34
L_2B35:
	call L_2CBD		;2b35
	add a,079h		;2b38
	call L_2CC4		;2b3a
	djnz L_2B35		;2b3d
	ret			;2b3f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2b40..0x2cbd  (381 bytes)
DATA_2B40:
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


L_2CBD:
	ld a,(hl)			;2cbd
	inc hl			;2cbe
	ld e,(hl)			;2cbf
	inc hl			;2cc0
	ld d,(hl)			;2cc1
	inc hl			;2cc2
	ret			;2cc3
L_2CC4:
	push bc			;2cc4
	push hl			;2cc5
	push de			;2cc6
	call L_2CE8		;2cc7
	ld bc,00808h		;2cca
	ld a,001h		;2ccd
	call 082afh		;2ccf   ; -> carg2 copia
	pop de			;2cd2
	pop hl			;2cd3
	pop bc			;2cd4
	ret			;2cd5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2cd6..0x2ce8  (18 bytes)
DATA_2CD6:
	defb 0c5h,0e5h,0d5h,0cdh,0e8h,02ch,001h,008h,008h,03eh,005h,0cdh,0afh,082h,0d1h,0e1h	; 2cd6  .....,...>......
	defb 0c1h,0c9h	; 2ce6

; ======================================================================
; CODIGO 0x2ce8..0x2d6b  (131 bytes)
; ======================================================================


L_2CE8:
	ld b,a			;2ce8
	and 01fh		;2ce9
	add a,a			;2ceb
	add a,a			;2cec
	add a,a			;2ced
	ld h,a			;2cee
	ld a,b			;2cef
	and 0e0h		;2cf0
	rrca			;2cf2
	rrca			;2cf3
	add a,0b0h		;2cf4
	ld l,a			;2cf6
	ret			;2cf7
L_2CF8:
	ld e,000h		;2cf8
	and 00fh		;2cfa
	ld d,a			;2cfc
	ld a,b			;2cfd
	rl b		;2cfe
	jr nc,L_2D06		;2d00
	set 4,d		;2d02
	neg		;2d04
L_2D06:
	ld b,a			;2d06
	ld a,c			;2d07
	rl c		;2d08
	jr nc,L_2D10		;2d0a
	set 5,d		;2d0c
	neg		;2d0e
L_2D10:
	ld c,a			;2d10
	ld a,b			;2d11
	cp c			;2d12
	jr z,L_2D1A		;2d13
	jr c,L_2D1A		;2d15
	ld a,d			;2d17
	jr L_2D20		;2d18
L_2D1A:
	ld a,c			;2d1a
	ld c,b			;2d1b
	ld b,a			;2d1c
	ld a,d			;2d1d
	or 080h		;2d1e
L_2D20:
	push af			;2d20
	push bc			;2d21
	push de			;2d22
	call 0819bh		;2d23   ; -> carg2 espera_vdp
	pop de			;2d26
	ld a,(0c02fh)		;2d27
	inc a			;2d2a
	ld c,a			;2d2b
	ld a,024h		;2d2c
	di			;2d2e
	out (c),a		;2d2f
	ld a,091h		;2d31
	out (c),a		;2d33
	inc c			;2d35
	inc c			;2d36
	out (c),h		;2d37
	xor a			;2d39
	out (c),a		;2d3a
	out (c),l		;2d3c
	out (c),e		;2d3e
	pop hl			;2d40
	out (c),h		;2d41
	xor a			;2d43
	out (c),a		;2d44
	out (c),l		;2d46
	xor a			;2d48
	out (c),a		;2d49
	pop af			;2d4b
	ld d,a			;2d4c
	and 00fh		;2d4d
	out (c),a		;2d4f
	ld a,d			;2d51
	and 0b0h		;2d52
	rra			;2d54
	rra			;2d55
	bit 5,a		;2d56
	jr z,L_2D5B		;2d58
	inc a			;2d5a
L_2D5B:
	and 00dh		;2d5b
	out (c),a		;2d5d
	ld a,070h		;2d5f
	out (c),a		;2d61
	ei			;2d63
	ret			;2d64
L_2D65:
	ld a,(0c303h)		;2d65
	call 08075h		;2d68   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2d6b..0x2d79  (14 bytes)
DATA_2D6B:
	defb 079h,02dh,0dfh,02dh,05fh,02eh,0c3h,02eh,01fh,02fh,08eh,02fh,0f3h,02fh	; 2d6b  y-.-_..../././

; ======================================================================
; CODIGO 0x2d79..0x2d7f  (6 bytes)
; ======================================================================


L_2D79:
	ld a,(0c302h)		;2d79
	call 08075h		;2d7c   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2d7f..0x2d87  (8 bytes)
DATA_2D7F:
	defb 087h,02dh,097h,02dh,0a4h,02dh,0cdh,02dh	; 2d7f  .-.-.-.-

; ======================================================================
; CODIGO 0x2d87..0x2de5  (94 bytes)
; ======================================================================


L_2D87:
	xor a			;2d87
	ld (0c311h),a		;2d88
	ld ix,03259h		;2d8b
	call L_3CEC		;2d8f
L_2D92:
	ld hl,0c302h		;2d92
	inc (hl)			;2d95
	ret			;2d96
L_2D97:
	call L_3CFD		;2d97
	ld a,(0c312h)		;2d9a
	and a			;2d9d
	ret z			;2d9e
	call L_3056		;2d9f
	jr L_2D92		;2da2
L_2DA4:
	ld a,(0c007h)		;2da4
	and 030h		;2da7
	jr nz,L_2DC3		;2da9
	ld a,(0c350h)		;2dab
	call L_3E64		;2dae
	ld hl,0c350h		;2db1
	cp (hl)			;2db4
	ret z			;2db5
	ld (hl),a			;2db6
	call L_2951		;2db7
	call L_3056		;2dba
	ld a,010h		;2dbd
	call 09003h		;2dbf   ; -> son2fm entrada_pide o son2 L_9003
	ret			;2dc2
L_2DC3:
	ld a,012h		;2dc3
	call 09003h		;2dc5   ; -> son2fm entrada_pide o son2 L_9003
	call L_3D1F		;2dc8
	jr L_2D92		;2dcb
L_2DCD:
	call L_3D30		;2dcd
	ld a,(0c312h)		;2dd0
	and a			;2dd3
	ret z			;2dd4
	ld hl,0c303h		;2dd5
	ld (hl),006h		;2dd8
	xor a			;2dda
	ld (0c302h),a		;2ddb
	ret			;2dde
L_2DDF:
	ld a,(0c302h)		;2ddf
	call 08075h		;2de2   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2de5..0x2ded  (8 bytes)
DATA_2DE5:
	defb 0edh,02dh,0fdh,02dh,00dh,02eh,051h,02eh	; 2de5  .-.-..Q.

; ======================================================================
; CODIGO 0x2ded..0x2e65  (120 bytes)
; ======================================================================


L_2DED:
	xor a			;2ded
	ld (0c311h),a		;2dee
	call L_1D23		;2df1
	ld ix,0326ah		;2df4
	call L_3CEC		;2df8
	jr $-105		;2dfb
L_2DFD:
	call L_3CFD		;2dfd
	ld a,(0c312h)		;2e00
	and a			;2e03
	ret z			;2e04
	call L_3078		;2e05
	call L_3067		;2e08
	jr $-121		;2e0b
L_2E0D:
	ld a,(0c007h)		;2e0d
	and 030h		;2e10
	jr nz,L_2E44		;2e12
	ld a,(0c352h)		;2e14
	call L_3E64		;2e17
	ld hl,0c352h		;2e1a
	cp (hl)			;2e1d
	jr z,L_2E2B		;2e1e
	ld (hl),a			;2e20
	ld a,010h		;2e21
	call 09003h		;2e23   ; -> son2fm entrada_pide o son2 L_9003
	ld a,004h		;2e26
	ld (0c353h),a		;2e28
L_2E2B:
	call L_3067		;2e2b
	ld a,(0c353h)		;2e2e
	call L_3ED2		;2e31
	ld hl,0c353h		;2e34
	cp (hl)			;2e37
	jr z,L_2E40		;2e38
	ld (hl),a			;2e3a
	ld a,010h		;2e3b
	call 09003h		;2e3d   ; -> son2fm entrada_pide o son2 L_9003
L_2E40:
	call L_3078		;2e40
	ret			;2e43
L_2E44:
	ld a,012h		;2e44
	call 09003h		;2e46   ; -> son2fm entrada_pide o son2 L_9003
	call L_3D1F		;2e49
	call L_30BF		;2e4c
	jr $+97		;2e4f
L_2E51:
	call L_3D30		;2e51
	ld a,(0c312h)		;2e54
	and a			;2e57
	ret z			;2e58
	ld a,001h		;2e59
	ld (0c311h),a		;2e5b
	ret			;2e5e
L_2E5F:
	ld a,(0c302h)		;2e5f
	call 08075h		;2e62   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2e65..0x2e6d  (8 bytes)
DATA_2E65:
	defb 06dh,02eh,07ah,02eh,088h,02eh,0b5h,02eh	; 2e65  m.z.....

; ======================================================================
; CODIGO 0x2e6d..0x2ec9  (92 bytes)
; ======================================================================


L_2E6D:
	xor a			;2e6d
	ld (0c311h),a		;2e6e
	ld ix,0327bh		;2e71
	call L_3CEC		;2e75
	jr L_2EB0		;2e78
L_2E7A:
	call L_3CFD		;2e7a
	ld a,(0c312h)		;2e7d
	and a			;2e80
	ret z			;2e81
	call L_30E0		;2e82
	jp L_2EB0		;2e85
L_2E88:
	ld a,(0c007h)		;2e88
	and 030h		;2e8b
	jr nz,L_2EA8		;2e8d
	ld a,(0c355h)		;2e8f
	call L_3E6A		;2e92
	ld hl,0c355h		;2e95
	cp (hl)			;2e98
	ret z			;2e99
	ld (hl),a			;2e9a
	push af			;2e9b
	ld a,010h		;2e9c
	call 09003h		;2e9e   ; -> son2fm entrada_pide o son2 L_9003
	pop af			;2ea1
	jp c,L_30F1		;2ea2
	jp L_310E		;2ea5
L_2EA8:
	ld a,012h		;2ea8
	call 09003h		;2eaa   ; -> son2fm entrada_pide o son2 L_9003
	call L_3D1F		;2ead
L_2EB0:
	ld hl,0c302h		;2eb0
	inc (hl)			;2eb3
	ret			;2eb4
L_2EB5:
	call L_3D30		;2eb5
	ld a,(0c312h)		;2eb8
	and a			;2ebb
	ret z			;2ebc
	ld a,001h		;2ebd
	ld (0c311h),a		;2ebf
	ret			;2ec2
L_2EC3:
	ld a,(0c302h)		;2ec3
	call 08075h		;2ec6   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2ec9..0x2ed1  (8 bytes)
DATA_2EC9:
	defb 0d1h,02eh,0deh,02eh,0ebh,02eh,011h,02fh	; 2ec9  ......./

; ======================================================================
; CODIGO 0x2ed1..0x2f25  (84 bytes)
; ======================================================================


L_2ED1:
	xor a			;2ed1
	ld (0c311h),a		;2ed2
	ld ix,03284h		;2ed5
	call L_3CEC		;2ed9
	jr $-44		;2edc
L_2EDE:
	call L_3CFD		;2ede
	ld a,(0c312h)		;2ee1
	and a			;2ee4
	ret z			;2ee5
	call L_30CD		;2ee6
	jr $-57		;2ee9
L_2EEB:
	ld a,(0c007h)		;2eeb
	and 030h		;2eee
	jr nz,L_2F07		;2ef0
	ld a,(0c356h)		;2ef2
	call L_3E8D		;2ef5
	ld hl,0c356h		;2ef8
	cp (hl)			;2efb
	ret z			;2efc
	ld (hl),a			;2efd
	call L_30CD		;2efe
	ld a,010h		;2f01
	call 09003h		;2f03   ; -> son2fm entrada_pide o son2 L_9003
	ret			;2f06
L_2F07:
	ld a,012h		;2f07
	call 09003h		;2f09   ; -> son2fm entrada_pide o son2 L_9003
	call L_3D1F		;2f0c
	jr $-95		;2f0f
L_2F11:
	call L_3D30		;2f11
	ld a,(0c312h)		;2f14
	and a			;2f17
	ret z			;2f18
	ld a,001h		;2f19
	ld (0c311h),a		;2f1b
	ret			;2f1e
L_2F1F:
	ld a,(0c302h)		;2f1f
	call 08075h		;2f22   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2f25..0x2f2d  (8 bytes)
DATA_2F25:
	defb 02dh,02fh,03ah,02fh,047h,02fh,080h,02fh	; 2f25  -/:/G/./

; ======================================================================
; CODIGO 0x2f2d..0x2f94  (103 bytes)
; ======================================================================


L_2F2D:
	xor a			;2f2d
	ld (0c311h),a		;2f2e
	ld ix,03295h		;2f31
	call L_3CEC		;2f35
	jr $+127		;2f38
L_2F3A:
	call L_3CFD		;2f3a
	ld a,(0c312h)		;2f3d
	and a			;2f40
	ret z			;2f41
	call L_314F		;2f42
	jr $+114		;2f45
L_2F47:
	ld a,(0c007h)		;2f47
	and 030h		;2f4a
	jr nz,L_2F76		;2f4c
	ld a,(0c35ah)		;2f4e
	call L_3E36		;2f51
	ld hl,0c35ah		;2f54
	cp (hl)			;2f57
	jr z,L_2F60		;2f58
	ld (hl),a			;2f5a
	ld a,010h		;2f5b
	call 09003h		;2f5d   ; -> son2fm entrada_pide o son2 L_9003
L_2F60:
	ld a,(0c358h)		;2f60
	call L_3E8D		;2f63
	ld hl,0c358h		;2f66
	cp (hl)			;2f69
	jr z,L_2F72		;2f6a
	ld (hl),a			;2f6c
	ld a,010h		;2f6d
	call 09003h		;2f6f   ; -> son2fm entrada_pide o son2 L_9003
L_2F72:
	call L_314F		;2f72
	ret			;2f75
L_2F76:
	ld a,012h		;2f76
	call 09003h		;2f78   ; -> son2fm entrada_pide o son2 L_9003
	call L_3D1F		;2f7b
	jr $+57		;2f7e
L_2F80:
	call L_3D30		;2f80
	ld a,(0c312h)		;2f83
	and a			;2f86
	ret z			;2f87
	ld a,001h		;2f88
	ld (0c311h),a		;2f8a
	ret			;2f8d
L_2F8E:
	ld a,(0c302h)		;2f8e
	call 08075h		;2f91   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2f94..0x2f9c  (8 bytes)
DATA_2F94:
	defb 09ch,02fh,0ach,02fh,0bch,02fh,0e5h,02fh	; 2f94  ././././

; ======================================================================
; CODIGO 0x2f9c..0x2ff9  (93 bytes)
; ======================================================================


L_2F9C:
	xor a			;2f9c
	ld (0c311h),a		;2f9d
	call L_1D5A		;2fa0
	ld ix,032a6h		;2fa3
	call L_3CEC		;2fa7
	jr L_2FB7		;2faa
L_2FAC:
	call L_3CFD		;2fac
	ld a,(0c312h)		;2faf
	and a			;2fb2
	ret z			;2fb3
	call L_3172		;2fb4
L_2FB7:
	ld hl,0c302h		;2fb7
	inc (hl)			;2fba
	ret			;2fbb
L_2FBC:
	ld a,(0c007h)		;2fbc
	and 030h		;2fbf
	jr nz,L_2FD8		;2fc1
	ld a,(0c357h)		;2fc3
	call L_3E6A		;2fc6
	ld hl,0c357h		;2fc9
	cp (hl)			;2fcc
	ret z			;2fcd
	ld (hl),a			;2fce
	call L_3172		;2fcf
	ld a,010h		;2fd2
	call 09003h		;2fd4   ; -> son2fm entrada_pide o son2 L_9003
	ret			;2fd7
L_2FD8:
	ld a,012h		;2fd8
	call 09003h		;2fda   ; -> son2fm entrada_pide o son2 L_9003
	call L_3D1F		;2fdd
	call L_3203		;2fe0
	jr L_2FB7		;2fe3
L_2FE5:
	call L_3D30		;2fe5
	ld a,(0c312h)		;2fe8
	and a			;2feb
	ret z			;2fec
	ld a,001h		;2fed
	ld (0c311h),a		;2fef
	ret			;2ff2
L_2FF3:
	ld a,(0c302h)		;2ff3
	call 08075h		;2ff6   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2ff9..0x3001  (8 bytes)
DATA_2FF9:
	defb 001h,030h,00eh,030h,01eh,030h,048h,030h	; 2ff9  .0.0.0H0

; ======================================================================
; CODIGO 0x3001..0x3063  (98 bytes)
; ======================================================================


L_3001:
	xor a			;3001
	ld (0c311h),a		;3002
	ld ix,032afh		;3005
	call L_3CEC		;3009
	jr $-85		;300c
L_300E:
	call L_3CFD		;300e
	ld a,(0c312h)		;3011
	and a			;3014
	ret z			;3015
	call L_3243		;3016
	call L_322E		;3019
	jr $-101		;301c
L_301E:
	ld a,(0c007h)		;301e
	and 030h		;3021
	jr nz,L_303D		;3023
	ld a,(0c359h)		;3025
	call L_3EB6		;3028
	ld hl,0c359h		;302b
	cp (hl)			;302e
	ret z			;302f
	ld (hl),a			;3030
	call L_3243		;3031
	call L_322E		;3034
	ld a,010h		;3037
	call 09003h		;3039   ; -> son2fm entrada_pide o son2 L_9003
	ret			;303c
L_303D:
	ld a,012h		;303d
	call 09003h		;303f   ; -> son2fm entrada_pide o son2 L_9003
	call L_3D1F		;3042
	jp L_2FB7		;3045
L_3048:
	call L_3D30		;3048
	ld a,(0c312h)		;304b
	and a			;304e
	ret z			;304f
	ld a,001h		;3050
	ld (0c311h),a		;3052
	ret			;3055
L_3056:
	ld a,(0c350h)		;3056
	ld hl,03063h		;3059
	call 08062h		;305c   ; -> carg2 palabra_tabla
	ld (0c78ch),hl		;305f
	ret			;3062

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3063..0x3067  (4 bytes)
DATA_3063:
	defb 01dh,070h,03dh,070h	; 3063

; ======================================================================
; CODIGO 0x3067..0x3074  (13 bytes)
; ======================================================================


L_3067:
	ld a,(0c352h)		;3067
	ld hl,03074h		;306a
	call 08062h		;306d   ; -> carg2 palabra_tabla
	ld (0c78ch),hl		;3070
	ret			;3073

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3074..0x3078  (4 bytes)
DATA_3074:
	defb 015h,070h,035h,070h	; 3074

; ======================================================================
; CODIGO 0x3078..0x30da  (98 bytes)
; ======================================================================


L_3078:
	ld a,(0c352h)		;3078
	and a			;307b
	ld a,020h		;307c
	jr z,L_3082		;307e
	ld a,040h		;3080
L_3082:
	ld hl,0c7dch		;3082
	ld b,005h		;3085
	call L_30B5		;3087
	ld hl,0c353h		;308a
	xor a			;308d
	ld b,(hl)			;308e
	srl b		;308f
	rl a		;3091
	add a,008h		;3093
	add a,a			;3095
	add a,a			;3096
	ld c,a			;3097
	ld a,004h		;3098
	sub b			;309a
	ld d,a			;309b
	ld hl,0c7deh		;309c
	ld a,b			;309f
	and a			;30a0
	jr z,L_30AA		;30a1
	ld a,024h		;30a3
	push de			;30a5
	call L_30B5		;30a6
	pop de			;30a9
L_30AA:
	ld (hl),c			;30aa
	inc hl			;30ab
	inc hl			;30ac
	inc hl			;30ad
	inc hl			;30ae
	ld b,d			;30af
	ld a,b			;30b0
	and a			;30b1
	ret z			;30b2
	ld a,0fch		;30b3
L_30B5:
	push bc			;30b5
L_30B6:
	ld (hl),a			;30b6
	inc hl			;30b7
	inc hl			;30b8
	inc hl			;30b9
	inc hl			;30ba
	djnz L_30B6		;30bb
	pop bc			;30bd
	ret			;30be
L_30BF:
	ld hl,0c7dch		;30bf
	ld b,005h		;30c2
L_30C4:
	ld (hl),0e0h		;30c4
	inc hl			;30c6
	inc hl			;30c7
	inc hl			;30c8
	inc hl			;30c9
	djnz L_30C4		;30ca
	ret			;30cc
L_30CD:
	ld a,(0c356h)		;30cd
	ld hl,030dah		;30d0
	call 08062h		;30d3   ; -> carg2 palabra_tabla
	ld (0c78ch),hl		;30d6
	ret			;30d9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x30da..0x30e0  (6 bytes)
DATA_30DA:
	defb 01dh,070h,02dh,070h,03dh,070h	; 30da

; ======================================================================
; CODIGO 0x30e0..0x312a  (74 bytes)
; ======================================================================


L_30E0:
	ld a,(0c355h)		;30e0
	ld b,a			;30e3
	inc b			;30e4
	xor a			;30e5
L_30E6:
	push bc			;30e6
	push af			;30e7
	call L_3111		;30e8
	pop af			;30eb
	pop bc			;30ec
	inc a			;30ed
	djnz L_30E6		;30ee
	ret			;30f0
L_30F1:
	ld a,(0c355h)		;30f1
	inc a			;30f4
	ld hl,0312ah		;30f5
	call L_3142		;30f8
	ex de,hl			;30fb
	and a			;30fc
	ld hl,0a850h		;30fd
	jr z,L_3105		;3100
	ld hl,0b850h		;3102
L_3105:
	ld bc,00815h		;3105
	ld a,007h		;3108
	call 082afh		;310a   ; -> carg2 copia
	ret			;310d
L_310E:
	ld a,(0c355h)		;310e
L_3111:
	ld hl,0312ah		;3111
	call L_3142		;3114
	ex de,hl			;3117
	and a			;3118
	ld hl,0a050h		;3119
	jr z,L_3121		;311c
	ld hl,0b050h		;311e
L_3121:
	ld bc,00815h		;3121
	ld a,007h		;3124
	call 082afh		;3126   ; -> carg2 copia
	ret			;3129

; ----------------------------------------------------------------------
; DATOS sin identificar  0x312a..0x3142  (24 bytes)
DATA_312A:
	defb 001h,033h,02dh,001h,033h,037h,001h,033h,041h,000h,033h,04dh,000h,033h,057h,000h	; 312a  .3-.37.3A.3M.3W.
	defb 033h,061h,000h,033h,06bh,000h,033h,074h	; 313a  3a.3k.3t

; ======================================================================
; CODIGO 0x3142..0x3168  (38 bytes)
; ======================================================================


L_3142:
	ld b,a			;3142
	add a,a			;3143
	add a,b			;3144
	call 0806bh		;3145   ; -> carg2 suma_hl
	ld a,(hl)			;3148
	inc hl			;3149
	ld e,(hl)			;314a
	inc hl			;314b
	ld d,(hl)			;314c
	ex de,hl			;314d
	ret			;314e
L_314F:
	ld a,(0c358h)		;314f
	ld hl,03168h		;3152
	call 08062h		;3155   ; -> carg2 palabra_tabla
	ld (0c790h),hl		;3158
	ld a,(0c35ah)		;315b
	ld hl,0316eh		;315e
	call 08062h		;3161   ; -> carg2 palabra_tabla
	ld (0c7fch),hl		;3164
	ret			;3167

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3168..0x3172  (10 bytes)
DATA_3168:
	defb 030h,072h,03ch,072h,048h,072h,018h,0cch,018h,084h	; 3168  0r<rHr....

; ======================================================================
; CODIGO 0x3172..0x3190  (30 bytes)
; ======================================================================


L_3172:
	call L_31A0		;3172
	call L_317C		;3175
	call L_31C7		;3178
	ret			;317b
L_317C:
	ld a,(0c357h)		;317c
	ld hl,03190h		;317f
	call 08062h		;3182   ; -> carg2 palabra_tabla
	ld de,0c7e6h		;3185
	ex de,hl			;3188
	ld (hl),e			;3189
	inc hl			;318a
	inc hl			;318b
	inc hl			;318c
	inc hl			;318d
	ld (hl),d			;318e
	ret			;318f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3190..0x31a0  (16 bytes)
DATA_3190:
	defb 028h,0ffh,02ch,0ffh,030h,0ffh,030h,034h,030h,038h,030h,03ch,030h,040h,030h,044h	; 3190  (.,.0.04080<0@0D

; ======================================================================
; CODIGO 0x31a0..0x31e3  (67 bytes)
; ======================================================================


L_31A0:
	ld hl,07570h		;31a0
	ld bc,00020h		;31a3
	ld a,040h		;31a6
	call 08d1bh		;31a8   ; -> carg2 rellena_vram
	ld a,(0c357h)		;31ab
	ld b,a			;31ae
	add a,a			;31af
	add a,b			;31b0
	add a,003h		;31b1
	ld c,a			;31b3
	ld b,000h		;31b4
	ld a,(0c357h)		;31b6
	cp 007h		;31b9
	jr nz,L_31BE		;31bb
	inc c			;31bd
L_31BE:
	ld hl,07570h		;31be
	ld a,04ah		;31c1
	call 08d1bh		;31c3   ; -> carg2 rellena_vram
	ret			;31c6
L_31C7:
	ld a,(0c357h)		;31c7
	add a,a			;31ca
	add a,a			;31cb
	ld hl,031e3h		;31cc
	call 0806bh		;31cf   ; -> carg2 suma_hl
	ld de,0c7eeh		;31d2
	ld b,004h		;31d5
L_31D7:
	ld a,(hl)			;31d7
	ex de,hl			;31d8
	ld (hl),a			;31d9
	ex de,hl			;31da
	inc hl			;31db
	inc de			;31dc
	inc de			;31dd
	inc de			;31de
	inc de			;31df
	djnz L_31D7		;31e0
	ret			;31e2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x31e3..0x3203  (32 bytes)
DATA_31E3:
	defb 048h,0ffh,0ffh,0ffh,04ch,0ffh,0ffh,0ffh,04ch,048h,0ffh,0ffh,04ch,04ch,0ffh,0ffh	; 31e3  H...L...LH..LL..
	defb 04ch,04ch,048h,0ffh,04ch,04ch,04ch,0ffh,04ch,04ch,04ch,048h,04ch,04ch,04ch,04ch	; 31f3  LLH.LLL.LLLHLLLL

; ======================================================================
; CODIGO 0x3203..0x323b  (56 bytes)
; ======================================================================


L_3203:
	ld hl,0c7dch		;3203
	ld b,008h		;3206
	jp L_30C4		;3208
L_320B:
	ld a,(0c351h)		;320b
	add a,a			;320e
	ld hl,0c350h		;320f
	add a,(hl)			;3212
	add a,a			;3213
	add a,a			;3214
	ld b,a			;3215
	ld a,(0c359h)		;3216
	add a,b			;3219
	ld l,000h		;321a
	srl a		;321c
	rr l		;321e
	ld h,a			;3220
	ld de,034ech		;3221
	add hl,de			;3224
	ld de,0c200h		;3225
	ld bc,00080h		;3228
	ldir		;322b
	ret			;322d
L_322E:
	ld a,(0c359h)		;322e
	ld hl,0323bh		;3231
	call 08062h		;3234   ; -> carg2 palabra_tabla
	ld (0c78ch),hl		;3237
	ret			;323a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x323b..0x3243  (8 bytes)
DATA_323B:
	defb 03ch,07bh,035h,07bh,02ch,07bh,025h,07bh	; 323b  <{5{,{%{

; ======================================================================
; CODIGO 0x3243..0x3259  (22 bytes)
; ======================================================================


L_3243:
	call L_324A		;3243
	call L_32B8		;3246
	ret			;3249
L_324A:
	ld hl,030b7h		;324a
	ld de,09020h		;324d
	ld bc,06130h		;3250
	ld a,003h		;3253
	call 082afh		;3255   ; -> carg2 copia
	ret			;3258

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3259..0x32b8  (95 bytes)
DATA_3259:
	defb 002h,000h,0a0h,050h,050h,002h,009h,060h,000h,050h,0a0h,050h,048h,002h,009h,0b0h	; 3259  ...PP..`.P.PH...
	defb 000h,002h,000h,000h,050h,04ch,002h,009h,0b4h,000h,000h,04ch,050h,04ch,002h,009h	; 3269  ....PL.....LPL..
	defb 000h,001h,001h,050h,000h,050h,098h,002h,009h,008h,001h,002h,0a0h,000h,050h,050h	; 3279  ...P.P........PP
	defb 002h,009h,060h,001h,0a0h,050h,050h,048h,002h,009h,0b0h,001h,002h,000h,000h,050h	; 3289  ..`..PPH.......P
	defb 04ch,003h,009h,0b4h,001h,000h,04ch,050h,04ch,003h,009h,000h,000h,001h,050h,000h	; 3299  L.....LPL.....P.
	defb 050h,098h,003h,009h,008h,000h,001h,0a0h,000h,050h,098h,003h,009h,060h,000h	; 32a9  P........P...`.

; ======================================================================
; CODIGO 0x32b8..0x32f2  (58 bytes)
; ======================================================================


L_32B8:
	ld a,(0c351h)		;32b8
	add a,a			;32bb
	ld hl,0c350h		;32bc
	add a,(hl)			;32bf
	add a,a			;32c0
	add a,a			;32c1
	ld b,a			;32c2
	ld a,(0c359h)		;32c3
	add a,b			;32c6
	ld hl,032f2h		;32c7
	call 08062h		;32ca   ; -> carg2 palabra_tabla
	ld e,(hl)			;32cd
	inc hl			;32ce
	ld d,(hl)			;32cf
	inc hl			;32d0
L_32D1:
	ld a,(hl)			;32d1
	ld c,a			;32d2
	inc a			;32d3
	ret z			;32d4
	inc hl			;32d5
	ld b,(hl)			;32d6
	inc hl			;32d7
	push hl			;32d8
	ex de,hl			;32d9
	ld d,b			;32da
	ld e,c			;32db
	push de			;32dc
	push hl			;32dd
	call L_32EB		;32de
	pop hl			;32e1
	ld a,00ah		;32e2
	call L_2CF8		;32e4
	pop de			;32e7
	pop hl			;32e8
	jr L_32D1		;32e9
L_32EB:
	ld a,d			;32eb
	sub h			;32ec
	ld b,a			;32ed
	ld a,e			;32ee
	sub l			;32ef
	ld c,a			;32f0
	ret			;32f1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x32f2..0x3cec  (2554 bytes)
DATA_32F2:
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
	defb 0deh,026h,0e1h,028h,0e4h,02bh,0e7h,033h,0eah,0ffh,07eh,07eh,080h,080h,082h,082h	; 34e2  .&.(.+.3..~~....
	defb 084h,084h,086h,086h,086h,086h,08ah,08ah,08ah,08eh,08eh,092h,096h,09ah,09eh,09eh	; 34f2  ................
	defb 09eh,09eh,0aeh,0aeh,0aeh,0ach,0aah,0a8h,0a6h,0a6h,0a6h,0aah,0aah,0aah,0aah,0aah	; 3502  ................
	defb 0aah,0aah,0ach,0ach,0ach,0ach,0aeh,0aeh,0aeh,0aeh,0aeh,0aeh,0b0h,0b0h,0b0h,0b2h	; 3512  ................
	defb 0b2h,0b2h,0b4h,0b4h,0b6h,0b6h,0bah,0bah,0bch,0bch,0c0h,0c0h,0c6h,0cch,0cch,0d0h	; 3522  ................
	defb 0d0h,0d0h,0cah,0c6h,0c2h,0c0h,0beh,0beh,0b6h,0aeh,0aah,0a6h,0a2h,09eh,09eh,09eh	; 3532  ................
	defb 09eh,09eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,096h,096h,096h,096h,092h,08eh	; 3542  ................
	defb 08eh,08eh,07eh,07eh,07eh,07eh,05eh,05eh,05eh,05eh,03eh,03eh,03eh,02eh,02eh,02eh	; 3552  ..~~~~^^^^>>>...
	defb 01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,076h,076h,076h,076h,076h,078h	; 3562  ..........vvvvvx
	defb 07ah,07eh,080h,080h,080h,080h,082h,082h,082h,082h,084h,084h,084h,084h,086h,086h	; 3572  z~..............
	defb 086h,086h,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,09eh,09eh,09eh,09eh,0a2h,0a6h	; 3582  ................
	defb 0a6h,0aah,0aah,0aeh,0aeh,0b2h,0b2h,0b6h,0bah,0bah,0bah,0bah,0bah,0bch,0beh,0c0h	; 3592  ................
	defb 0c2h,0c4h,0c6h,0c8h,0cah,0cch,0ceh,0d0h,0d2h,0d4h,0d6h,0d6h,0d6h,0d6h,0d8h,0d6h	; 35a2  ................
	defb 0d6h,0d6h,0d4h,0ceh,0c6h,0c2h,0beh,0b6h,0b2h,0aeh,0aeh,0aah,0c6h,0a6h,0a2h,0a0h	; 35b2  ................
	defb 09eh,096h,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,086h,086h,086h	; 35c2  ................
	defb 07eh,086h,086h,07eh,07eh,07eh,07eh,07eh,06eh,06eh,05eh,05eh,05eh,03eh,03eh,03eh	; 35d2  ~..~~~~~nn^^^>>>
	defb 02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,06eh,06eh,06eh,06eh,06eh,06eh	; 35e2  ..........nnnnnn
	defb 06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,070h,071h,072h,073h,074h,075h	; 35f2  nnnnnnnnnnpqrstu
	defb 076h,077h,078h,079h,079h,07bh,07ch,07dh,07eh,07eh,07fh,080h,081h,082h,083h,084h	; 3602  vwxyy{|}~~......
	defb 085h,086h,087h,088h,089h,08ah,08eh,092h,096h,09ah,09eh,0a2h,0a6h,0aah,0aeh,0b2h	; 3612  ................
	defb 0b6h,0bah,0beh,0c2h,0c6h,0c6h,0c6h,0cah,0ceh,0ceh,0deh,0deh,0deh,0deh,0deh,0deh	; 3622  ................
	defb 0deh,0deh,0dah,0d6h,0d2h,0ceh,0c6h,0c2h,0beh,0beh,0bah,0b6h,0b2h,0aeh,0aah,0a6h	; 3632  ................
	defb 0a2h,09eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,07eh,07eh,07eh,07eh,07eh,07eh	; 3642  ..........~~~~~~
	defb 07eh,07eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,05eh,05eh,05eh,03eh,03eh,03eh	; 3652  ~~nnnnnnnn^^^>>>
	defb 02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,066h,066h,066h,066h,066h,06ah	; 3662  ..........fffffj
	defb 06ah,06ch,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,070h,070h,070h,072h,072h,074h	; 3672  jlnnnnnnnnppprrt
	defb 074h,074h,076h,076h,076h,076h,078h,078h,07ah,07ah,07eh,07eh,080h,080h,080h,082h	; 3682  ttvvvvxxzz~~....
	defb 082h,082h,082h,082h,082h,086h,086h,086h,086h,08ah,08ah,08eh,092h,096h,09ah,09eh	; 3692  ................
	defb 0a6h,0aah,0b2h,0bah,0c2h,0c6h,0cah,0d2h,0d6h,0dah,0deh,0deh,0deh,0deh,0deh,0deh	; 36a2  ................
	defb 0deh,0deh,0deh,0deh,0deh,0c2h,0c2h,0c1h,0c0h,0bfh,0beh,0b6h,0b6h,0aeh,0aah,0a6h	; 36b2  ................
	defb 0a6h,09eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 36c2  ................
	defb 000h,08eh,08eh,08eh,08eh,08eh,07eh,07eh,06eh,06eh,05eh,05eh,05eh,03eh,03eh,03eh	; 36d2  ......~~nn^^^>>>
	defb 02eh,02eh,01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,06eh,06eh,06eh,06eh,06eh,06eh	; 36e2  ..........nnnnnn
	defb 06eh,06eh,072h,072h,072h,075h,07ah,07ah,07ah,07eh,07eh,080h,080h,082h,082h,086h	; 36f2  nnrrruzzz~~.....
	defb 086h,08ah,08eh,090h,092h,094h,096h,098h,09ah,09ch,09eh,0a0h,0a2h,0a4h,0a6h,0a8h	; 3702  ................
	defb 0aah,0ach,0aeh,0b0h,0b2h,0b4h,0b6h,0b8h,0bah,0bch,0beh,0bfh,0c0h,0c1h,0c2h,0c3h	; 3712  ................
	defb 0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h	; 3722  ................
	defb 0d4h,0d5h,0d6h,0d6h,0d6h,0d6h,0ceh,0c6h,0c6h,0beh,0beh,0beh,0bah,0b6h,0b2h,0aeh	; 3732  ................
	defb 0aeh,0aah,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,07eh,086h,086h	; 3742  .............~..
	defb 086h,07eh,07eh,07eh,07eh,07eh,05eh,05eh,05eh,05eh,03eh,03eh,03eh,02eh,02eh,02eh	; 3752  .~~~~~^^^^>>>...
	defb 01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,06ah,06ah,06ah,06ah,06ah,06ah	; 3762  ..........jjjjjj
	defb 06ah,06ah,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,070h,070h,072h,072h,072h,070h	; 3772  jjnnnnnnnnpprrrp
	defb 070h,076h,076h,076h,076h,076h,078h,078h,07ah,07ah,07eh,080h,082h,087h,086h,088h	; 3782  pvvvvvxxzz~.....
	defb 08ah,08ch,08eh,090h,092h,094h,096h,09ah,09ch,09eh,0a0h,0a2h,0a4h,0a6h,0a8h,0aah	; 3792  ................
	defb 0ach,0aeh,0b2h,0b6h,0bah,0beh,0c2h,0c6h,0cah,0ceh,0ceh,0d0h,0d2h,0d4h,0d6h,0d8h	; 37a2  ................
	defb 0dah,0dch,0deh,0deh,0deh,0deh,0d6h,0d6h,0ceh,0ceh,0cah,0c6h,0c2h,0beh,0b6h,0b2h	; 37b2  ................
	defb 0aeh,0aeh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,086h,086h	; 37c2  ................
	defb 086h,086h,086h,086h,086h,07eh,05eh,05eh,05eh,05eh,03eh,03eh,03eh,02eh,02eh,02eh	; 37d2  .....~^^^^>>>...
	defb 01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,066h,066h,066h,066h,066h,066h	; 37e2  ..........ffffff
	defb 066h,066h,068h,068h,068h,068h,068h,068h,068h,068h,06ah,06ah,072h,072h,072h,06ah	; 37f2  ffhhhhhhhhjjrrrj
	defb 06ah,076h,06ch,06ch,06ch,06ch,06eh,06eh,06eh,06eh,06eh,070h,072h,074h,076h,078h	; 3802  jvllllnnnnnprtvx
	defb 07ah,07ch,07eh,080h,082h,084h,086h,088h,08ah,0ach,08eh,090h,092h,094h,096h,098h	; 3812  z|~.............
	defb 09ah,09ch,09eh,0a2h,0a6h,0aah,0aeh,0b2h,0b6h,0bah,0beh,0c2h,0c6h,0cah,0ceh,0d2h	; 3822  ................
	defb 0d6h,0dah,0deh,0e2h,0e6h,0e6h,0e6h,0deh,0deh,0d6h,0ceh,0c6h,0beh,0b6h,0aeh,0a6h	; 3832  ................
	defb 09eh,096h,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 3842  ................
	defb 08eh,08eh,08eh,07eh,07eh,07eh,05eh,05eh,05eh,05eh,03eh,03eh,03eh,02eh,02eh,02eh	; 3852  ...~~~^^^^>>>...
	defb 01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,062h,062h,062h,062h,062h,062h	; 3862  ..........bbbbbb
	defb 062h,062h,066h,066h,066h,066h,066h,066h,066h,066h,068h,068h,068h,068h,068h,068h	; 3872  bbffffffffhhhhhh
	defb 068h,068h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ch,06ch,06ch,06ch,06ch,06ch	; 3882  hhjjjjjjjjllllll
	defb 06ch,06ch,06eh,070h,072h,074h,076h,078h,07ah,07ch,07eh,080h,082h,084h,086h,088h	; 3892  llnprtvxz|~.....
	defb 08ah,08ch,08eh,090h,092h,094h,096h,09eh,0a6h,0aeh,0b6h,0beh,0c6h,0ceh,0d6h,0deh	; 38a2  ................
	defb 0e2h,0e2h,0e2h,0e6h,0e6h,0e6h,0e6h,0deh,0deh,0d6h,0d2h,0ceh,0c6h,0c2h,0beh,0b6h	; 38b2  ................
	defb 0aeh,0aeh,0aah,0a6h,0a2h,0a0h,09eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; 38c2  ................
	defb 08eh,08eh,08eh,07eh,07eh,06eh,05eh,05eh,05eh,05eh,03eh,03eh,03eh,02eh,02eh,02eh	; 38d2  ...~~n^^^^>>>...
	defb 01eh,01eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,040h,040h,040h,040h,040h,040h	; 38e2  ..........@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,042h,042h,044h,044h	; 38f2  @@@@@@@@@@@@BBDD
	defb 046h,046h,048h,048h,04ah,04ah,04ch,04ch,04eh,04eh,050h,052h,054h,056h,058h,05ah	; 3902  FFHHJJLLNNPRTVXZ
	defb 05ch,05eh,060h,062h,064h,066h,068h,06ah,06ch,06eh,070h,072h,074h,076h,078h,07ah	; 3912  \^`bdfhjlnprtvxz
	defb 07ch,07eh,080h,082h,084h,08ch,090h,098h,0a0h,0a8h,0b0h,0b4h,0b8h,0bch,0c0h,0c4h	; 3922  |~..............
	defb 0c8h,0cch,0e0h,0e4h,0e8h,0ech,0f0h,0f0h,0f0h,0f0h,0e8h,0e8h,0e4h,0e0h,0b8h,0b0h	; 3932  ................
	defb 0a8h,0a0h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,088h,080h,080h	; 3942  ................
	defb 080h,080h,070h,070h,070h,070h,070h,070h,060h,060h,040h,040h,040h,030h,030h,030h	; 3952  ..pppppp``@@@000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,038h,038h,038h,038h,038h,038h	; 3962    ........888888
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,039h,03ah,03bh,03ch,03dh	; 3972  888888888889:.<=
	defb 03eh,03fh,040h,041h,043h,044h,045h,046h,047h,048h,048h,04ah,04ch,040h,042h,044h	; 3982  >?@ACDEFGHHJL@BD
	defb 048h,04eh,050h,052h,054h,056h,058h,05ah,05ch,05eh,060h,061h,062h,063h,064h,065h	; 3992  HNPRTVXZ\^`abcde
	defb 070h,074h,078h,07ch,080h,088h,090h,098h,0a0h,0a8h,0b0h,0b8h,0c0h,0c8h,0d0h,0d4h	; 39a2  ptx|............
	defb 0d8h,0dch,0e0h,0e8h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e8h,0e8h,0e4h,0e0h	; 39b2  ................
	defb 0d8h,0c0h,0b4h,0a0h,090h,090h,090h,090h,090h,090h,090h,08ch,088h,084h,080h,080h	; 39c2  ................
	defb 080h,078h,070h,070h,070h,070h,070h,070h,060h,060h,040h,040h,040h,030h,030h,030h	; 39d2  .xpppppp``@@@000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,038h,038h,038h,038h,038h,038h	; 39e2    ........888888
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 39f2  8888888888888888
	defb 038h,038h,040h,041h,042h,043h,044h,044h,046h,047h,048h,049h,04ah,04bh,04ch,04dh	; 3a02  88@ABCDDFGHIJKLM
	defb 04eh,04fh,050h,051h,052h,053h,054h,055h,055h,057h,058h,05ah,05ch,05eh,060h,062h	; 3a12  NOPQRSTUUWXZ\^`b
	defb 064h,066h,070h,074h,078h,07ch,080h,084h,088h,08ch,090h,094h,098h,09ch,0a0h,0a8h	; 3a22  dfptx|..........
	defb 0b0h,0b8h,0c0h,0c8h,0d0h,0e0h,0f0h,0f8h,0f8h,0ffh,0ffh,0ffh,0f8h,0f8h,0f0h,0e0h	; 3a32  ................
	defb 0d0h,0c0h,0b0h,0a0h,090h,090h,090h,090h,090h,090h,080h,080h,080h,080h,080h,080h	; 3a42  ................
	defb 080h,080h,070h,070h,070h,070h,070h,070h,060h,060h,040h,040h,040h,030h,030h,030h	; 3a52  ..pppppp``@@@000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,038h,038h,038h,038h,038h,038h	; 3a62    ........888888
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 3a72  8888888888888888
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,039h,03ah,03bh,03ch,03dh,03eh	; 3a82  88888888889:.<=>
	defb 03fh,040h,040h,041h,042h,043h,044h,045h,046h,047h,048h,04ah,04ch,04eh,050h,052h	; 3a92  ?@@ABCDEFGHJLNPR
	defb 054h,058h,060h,064h,06ah,070h,074h,078h,07ch,07eh,080h,084h,088h,090h,098h,0a0h	; 3aa2  TX`djptx|~......
	defb 0a8h,0b0h,0c0h,0c8h,0d8h,0d8h,0e0h,0e8h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; 3ab2  ................
	defb 0f0h,0d8h,0d0h,0c0h,0b0h,0a0h,0a0h,090h,088h,088h,080h,080h,080h,078h,070h,070h	; 3ac2  .............xpp
	defb 070h,070h,070h,070h,070h,070h,070h,070h,060h,060h,040h,040h,040h,030h,030h,030h	; 3ad2  pppppppp``@@@000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,040h,040h,040h,040h,040h,040h	; 3ae2    ........@@@@@@
	defb 040h,040h,042h,044h,044h,046h,04ch,04ch,04ch,04eh,050h,050h,052h,052h,054h,054h	; 3af2  @@BDDFLLLNPPRRTT
	defb 056h,056h,058h,058h,05ah,05ah,05ch,05ch,05eh,05eh,060h,060h,062h,062h,064h,064h	; 3b02  VVXXZZ\\^^``bbdd
	defb 066h,066h,068h,06ah,06ch,06eh,070h,072h,074h,076h,078h,07ch,080h,084h,086h,088h	; 3b12  ffhjlnprtvx|....
	defb 08ch,090h,098h,0a0h,0a2h,0a4h,0a6h,0a4h,0a8h,0ach,0b0h,0cch,0d0h,0d2h,0d4h,0d6h	; 3b22  ................
	defb 0d8h,0dah,0dch,0deh,0e0h,0e0h,0e0h,0e0h,0deh,0deh,0deh,0dch,0dch,0d8h,0d4h,0d0h	; 3b32  ................
	defb 0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,090h,090h,090h,090h,090h,090h,090h,090h	; 3b42  ................
	defb 090h,090h,090h,090h,080h,080h,060h,060h,060h,060h,040h,040h,040h,030h,030h,030h	; 3b52  ......````@@@000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,040h,040h,040h,040h,040h,040h	; 3b62    ........@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,042h,042h,044h,044h,048h,048h	; 3b72  @@@@@@@@@@BBDDHH
	defb 04ah,04ah,04ch,04ch,04eh,04eh,070h,070h,072h,072h,054h,054h,056h,056h,058h,058h	; 3b82  JJLLNNpprrTTVVXX
	defb 05ah,05ah,05ch,05ch,05eh,05eh,060h,060h,062h,062h,064h,068h,070h,078h,07ch,080h	; 3b92  ZZ\\^^``bbdhpx|.
	defb 082h,083h,084h,086h,088h,090h,098h,0a0h,0a0h,0a8h,0a8h,0a8h,0b0h,0c0h,0c8h,0e8h	; 3ba2  ................
	defb 0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e0h,0d8h,0d0h,0d0h,0d0h,0c8h,0c0h	; 3bb2  ................
	defb 0b8h,0b0h,0a8h,0a0h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h	; 3bc2  ................
	defb 088h,088h,080h,080h,080h,080h,060h,060h,060h,060h,040h,040h,040h,030h,030h,030h	; 3bd2  ......````@@@000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,040h,040h,040h,040h,040h,040h	; 3be2    ........@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 3bf2  @@@@@@@@@@@@@@@@
	defb 040h,040h,042h,043h,044h,045h,046h,047h,048h,049h,04ah,04bh,04ch,04dh,04eh,04fh	; 3c02  @@BCDEFGHIJKLMNO
	defb 050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah,05bh,05ch,05dh,05eh,05fh	; 3c12  PQRSTUVWXYZ[\]^_
	defb 060h,062h,070h,074h,07ch,080h,088h,090h,090h,0a0h,0a0h,0a0h,0a0h,0a0h,0a8h,0b0h	; 3c22  `bpt|...........
	defb 0c8h,0d0h,0e0h,0e8h,0e8h,0f0h,0f0h,0f0h,0f0h,0f0h,0e8h,0e8h,0e8h,0e8h,0e0h,0d8h	; 3c32  ................
	defb 0d0h,0c0h,0b0h,0a0h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h	; 3c42  ................
	defb 090h,090h,088h,088h,088h,080h,060h,060h,060h,060h,040h,040h,040h,030h,030h,030h	; 3c52  ......````@@@000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h,040h,040h,040h,040h,040h,040h	; 3c62    ........@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 3c72  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,042h,042h,044h,044h,046h,046h	; 3c82  @@@@@@@@@@BBDDFF
	defb 048h,048h,04ah,04ah,04ch,04ch,04eh,04eh,050h,050h,060h,060h,060h,060h,060h,060h	; 3c92  HHJJLLNNPP``````
	defb 068h,070h,080h,080h,088h,088h,090h,090h,0a0h,0a0h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h	; 3ca2  hp..............
	defb 0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0e8h,0e4h,0e0h	; 3cb2  ................
	defb 0d8h,0d0h,0b8h,0b0h,090h,090h,090h,090h,090h,090h,088h,088h,080h,080h,078h,078h	; 3cc2  ..............xx
	defb 070h,078h,078h,070h,070h,070h,060h,060h,060h,060h,040h,040h,040h,030h,030h,030h	; 3cd2  pxxppp````@@@000
	defb 020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 3ce2    ........

; ======================================================================
; CODIGO 0x3cec..0x3e3c  (336 bytes)
; ======================================================================


L_3CEC:
	ld (0c330h),ix		;3cec
	call L_3D3D		;3cf0
L_3CF3:
	ld a,00ah		;3cf3
	ld (0c333h),a		;3cf5
	xor a			;3cf8
	ld (0c332h),a		;3cf9
	ret			;3cfc
L_3CFD:
	ld ix,(0c330h)		;3cfd
	call L_3D74		;3d01
L_3D04:
	ld hl,(0c332h)		;3d04
	ld de,00008h		;3d07
	add hl,de			;3d0a
	ld (0c332h),hl		;3d0b
	ld hl,0c333h		;3d0e
	dec (hl)			;3d11
	jr nz,L_3D1A		;3d12
	ld a,001h		;3d14
	ld (0c312h),a		;3d16
	ret			;3d19
L_3D1A:
	xor a			;3d1a
	ld (0c312h),a		;3d1b
	ret			;3d1e
L_3D1F:
	call L_3D24		;3d1f
	jr L_3CF3		;3d22
L_3D24:
	ld a,0e0h		;3d24
	ld (0c78ch),a		;3d26
	ld (0c790h),a		;3d29
	ld (0c7fch),a		;3d2c
	ret			;3d2f
L_3D30:
	xor a			;3d30
	ld (0c334h),a		;3d31
	ld ix,(0c330h)		;3d34
	call L_3DAB		;3d38
	jr L_3D04		;3d3b
L_3D3D:
	xor a			;3d3d
	ld (0c334h),a		;3d3e
	ld b,(ix+000h)		;3d41
	inc ix		;3d44
L_3D46:
	push ix		;3d46
	push bc			;3d48
	ld l,(ix+005h)		;3d49
	ld h,(ix+006h)		;3d4c
	ld e,060h		;3d4f
	ld a,(0c334h)		;3d51
	add a,000h		;3d54
	ld d,a			;3d56
	ld c,(ix+002h)		;3d57
	ld b,(ix+003h)		;3d5a
	ld a,b			;3d5d
	ld (0c334h),a		;3d5e
	ld a,(ix+007h)		;3d61
	or 004h		;3d64
	call 082afh		;3d66   ; -> carg2 copia
	pop bc			;3d69
	pop ix		;3d6a
	ld de,00008h		;3d6c
	add ix,de		;3d6f
	djnz L_3D46		;3d71
	ret			;3d73
L_3D74:
	ld b,(ix+000h)		;3d74
	inc ix		;3d77
L_3D79:
	push ix		;3d79
	push bc			;3d7b
	ld a,(0c332h)		;3d7c
	add a,(ix+000h)		;3d7f
	ld l,a			;3d82
	ld h,(ix+001h)		;3d83
	ld a,(0c332h)		;3d86
	add a,(ix+005h)		;3d89
	ld e,a			;3d8c
	ld d,(ix+006h)		;3d8d
	ld c,008h		;3d90
	ld b,(ix+003h)		;3d92
	ld a,(ix+007h)		;3d95
	add a,a			;3d98
	add a,a			;3d99
	or (ix+004h)		;3d9a
	call 082afh		;3d9d   ; -> carg2 copia
	pop bc			;3da0
	pop ix		;3da1
	ld de,00008h		;3da3
	add ix,de		;3da6
	djnz L_3D79		;3da8
	ret			;3daa
L_3DAB:
	ld b,(ix+000h)		;3dab
	inc ix		;3dae
L_3DB0:
	push ix		;3db0
	push bc			;3db2
	ld a,(0c332h)		;3db3
	add a,060h		;3db6
	ld l,a			;3db8
	ld a,(0c334h)		;3db9
	add a,000h		;3dbc
	ld h,a			;3dbe
	ld a,(0c332h)		;3dbf
	add a,(ix+005h)		;3dc2
	ld e,a			;3dc5
	ld d,(ix+006h)		;3dc6
	ld c,008h		;3dc9
	ld b,(ix+003h)		;3dcb
	ld a,b			;3dce
	ld (0c334h),a		;3dcf
	ld a,(ix+007h)		;3dd2
	add a,a			;3dd5
	add a,a			;3dd6
	or 001h		;3dd7
	call 082afh		;3dd9   ; -> carg2 copia
	pop bc			;3ddc
	pop ix		;3ddd
	ld de,00008h		;3ddf
	add ix,de		;3de2
	djnz L_3DB0		;3de4
	ret			;3de6
L_3DE7:
	ld b,(ix+000h)		;3de7
	inc ix		;3dea
L_3DEC:
	push ix		;3dec
	push bc			;3dee
	ld l,(ix+000h)		;3def
	ld h,(ix+001h)		;3df2
	ld e,(ix+002h)		;3df5
	ld d,(ix+003h)		;3df8
	ld c,(ix+004h)		;3dfb
	ld b,(ix+005h)		;3dfe
	ld a,(ix+006h)		;3e01
	call 082afh		;3e04   ; -> carg2 copia
	pop bc			;3e07
	pop ix		;3e08
	ld de,00007h		;3e0a
	add ix,de		;3e0d
	djnz L_3DEC		;3e0f
	ret			;3e11
L_3E12:
	ld b,a			;3e12
	ld a,(0c304h)		;3e13
L_3E16:
	rra			;3e16
	jr nc,L_3E1A		;3e17
	dec b			;3e19
L_3E1A:
	rra			;3e1a
	jr nc,L_3E1E		;3e1b
	inc b			;3e1d
L_3E1E:
	ld a,b			;3e1e
	ret			;3e1f
L_3E20:
	ld b,a			;3e20
	ld a,(0c304h)		;3e21
	rra			;3e24
	jr nc,L_3E28		;3e25
	inc b			;3e27
L_3E28:
	rra			;3e28
	jr nc,L_3E2C		;3e29
	dec b			;3e2b
L_3E2C:
	ld a,b			;3e2c
	ret			;3e2d
L_3E2E:
	ld b,a			;3e2e
	ld a,(0c304h)		;3e2f
	rra			;3e32
	rra			;3e33
	jr L_3E16		;3e34
L_3E36:
	call L_3E2E		;3e36
	and 001h		;3e39
	ret			;3e3b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3e3c..0x3e64  (40 bytes)
DATA_3E3C:
	defb 047h,03ah,004h,0c3h,01fh,0dch,04ah,03eh,01fh,0dch,04dh,03eh,078h,0c9h,006h,001h	; 3e3c  G:....J>..M>x...
	defb 0c9h,006h,000h,0c9h,047h,03ah,004h,0c3h,01fh,0dch,05eh,03eh,01fh,0dch,061h,03eh	; 3e4c  ....G:....^>..a>
	defb 078h,0c9h,006h,000h,0c9h,006h,001h,0c9h	; 3e5c  x.......

; ======================================================================
; CODIGO 0x3e64..0x3e79  (21 bytes)
; ======================================================================


L_3E64:
	call L_3E12		;3e64
	and 001h		;3e67
	ret			;3e69
L_3E6A:
	call L_3E2E		;3e6a
	and a			;3e6d
	jp p,L_3E72		;3e6e
	xor a			;3e71
L_3E72:
	cp 007h		;3e72
	jr c,L_3E78		;3e74
	ld a,007h		;3e76
L_3E78:
	ret			;3e78

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3e79..0x3e8d  (20 bytes)
DATA_3E79:
	defb 0cdh,012h,03eh,018h,0efh,0cdh,012h,03eh,0a7h,0f2h,086h,03eh,0afh,0feh,002h,038h	; 3e79  ..>....>...>...8
	defb 002h,03eh,002h,0c9h	; 3e89

; ======================================================================
; CODIGO 0x3e8d..0x3e9c  (15 bytes)
; ======================================================================


L_3E8D:
	call L_3E12		;3e8d
	and a			;3e90
	jp p,L_3E96		;3e91
	ld a,002h		;3e94
L_3E96:
	cp 003h		;3e96
	jr c,L_3E9B		;3e98
	xor a			;3e9a
L_3E9B:
	ret			;3e9b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3e9c..0x3eab  (15 bytes)
DATA_3E9C:
	defb 0cdh,012h,03eh,0a7h,0f2h,0a4h,03eh,0afh,0feh,003h,038h,002h,03eh,003h,0c9h	; 3e9c  ..>...>...8.>..

; ======================================================================
; CODIGO 0x3eab..0x3eb1  (6 bytes)
; ======================================================================


L_3EAB:
	call L_3E12		;3eab
	and 003h		;3eae
	ret			;3eb0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3eb1..0x3eb6  (5 bytes)
DATA_3EB1:
	defb 0cdh,020h,03eh,018h,0e9h	; 3eb1

; ======================================================================
; CODIGO 0x3eb6..0x3ebc  (6 bytes)
; ======================================================================


L_3EB6:
	call L_3E20		;3eb6
	and 003h		;3eb9
	ret			;3ebb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3ebc..0x3ed2  (22 bytes)
DATA_3EBC:
	defb 047h,03ah,004h,0c3h,01fh,01fh,01fh,0dch,0cfh,03eh,01fh,0dch,0cch,03eh,078h,0c9h	; 3ebc  G:.......>...>x.
	defb 006h,000h,0c9h,006h,001h,0c9h	; 3ecc

; ======================================================================
; CODIGO 0x3ed2..0x3ee1  (15 bytes)
; ======================================================================


L_3ED2:
	call L_3E2E		;3ed2
	and a			;3ed5
	jp p,L_3EDA		;3ed6
	xor a			;3ed9
L_3EDA:
	cp 009h		;3eda
	jr c,L_3EE0		;3edc
	ld a,009h		;3ede
L_3EE0:
	ret			;3ee0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3ee1..0x4000  (287 bytes)
DATA_3EE1:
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
