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


L_0200:
	ld hl,00220h		;0200
	ld a,(0c00fh)		;0203
	and a			;0206
	jr z,L_020A		;0207
	push hl			;0209
L_020A:
	ld a,(0c00fh)		;020a
	call 08075h		;020d   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0210..0x0220  (16 bytes)
DATA_0210:
	defb 059h,002h,077h,002h,07eh,002h,08dh,002h,0a0h,002h,0ach,002h,0b8h,002h,0cbh,002h	; 0210  Y.w.~...........

; ======================================================================
; CODIGO 0x0220..0x0334  (276 bytes)
; ======================================================================


L_0220:
	call 08b50h		;0220   ; -> carg2 lee_mando
	ld hl,0c00ch		;0223
	call 08afbh		;0226   ; -> carg2 flancos
	or a			;0229
	ret z			;022a
	ld hl,0c004h		;022b
	ld (hl),000h		;022e
	and 030h		;0230
	jr z,L_023B		;0232
	ld a,(0c00fh)		;0234
	cp 003h		;0237
	jr z,L_0247		;0239
L_023B:
	call 08116h		;023b   ; -> carg2 apaga_pantalla
	call L_0396		;023e
	ld a,002h		;0241
	ld (0c00fh),a		;0243
	ret			;0246
L_0247:
	call 08116h		;0247   ; -> carg2 apaga_pantalla
	call L_0396		;024a
	ld a,040h		;024d
	ld (0c002h),a		;024f
	ld hl,00003h		;0252
	ld (0c000h),hl		;0255
	ret			;0258
L_0259:
	call 08116h		;0259   ; -> carg2 apaga_pantalla
	call 08c3bh		;025c   ; -> carg2 mira_disco
	jp c,0f380h		;025f   ; BIOS RDPRIM - Routine that reads from a primary slot
	call L_02E2		;0262
	call L_03D4		;0265
	ld a,002h		;0268
	call 0897dh		;026a   ; -> carg2 lee_extra
	ld a,0c3h		;026d
	ld (09003h),a		;026f
L_0272:
	ld hl,0c00fh		;0272
	inc (hl)			;0275
	ret			;0276
L_0277:
	ld a,003h		;0277
	call 09003h		;0279   ; -> son2fm L_9003 o son2 L_9003
	jr L_0272		;027c
L_027E:
	call 08116h		;027e   ; -> carg2 apaga_pantalla
	call L_0309		;0281
	call 08109h		;0284   ; -> carg2 enciende_pantalla
	xor a			;0287
	ld (0c004h),a		;0288
	jr L_0272		;028b
L_028D:
	ld a,(0c003h)		;028d
	rra			;0290
	ret nc			;0291
	ld hl,0c004h		;0292
	dec (hl)			;0295
	ret nz			;0296
	call L_0365		;0297
	xor a			;029a
	ld (0c004h),a		;029b
	jr L_0272		;029e
L_02A0:
	ld a,(0c003h)		;02a0
	rra			;02a3
	ret nc			;02a4
	ld hl,0c004h		;02a5
	dec (hl)			;02a8
	ret nz			;02a9
	jr L_0272		;02aa
L_02AC:
	call L_0309		;02ac
	call 08109h		;02af   ; -> carg2 enciende_pantalla
	xor a			;02b2
	ld (0c004h),a		;02b3
	jr L_0272		;02b6
L_02B8:
	ld a,(0c003h)		;02b8
	rra			;02bb
	ret nc			;02bc
	ld hl,0c004h		;02bd
	dec (hl)			;02c0
	ret nz			;02c1
	call L_038D		;02c2
	xor a			;02c5
	ld (0c004h),a		;02c6
	jr L_0272		;02c9
L_02CB:
	call L_04F0		;02cb
	ld a,(0c003h)		;02ce
	rra			;02d1
	rra			;02d2
	ret nc			;02d3
	ld hl,0c004h		;02d4
	dec (hl)			;02d7
	ret nz			;02d8
	call L_0396		;02d9
	ld a,002h		;02dc
	ld (0c00fh),a		;02de
	ret			;02e1
L_02E2:
	call 0812bh		;02e2   ; -> carg2 apaga_sprites
	ld a,002h		;02e5
	ld (0faf6h),a		;02e7
	ld hl,00000h		;02ea
	ld bc,00000h		;02ed
	xor a			;02f0
	call 08d1bh		;02f1   ; -> carg2 rellena_vram
	ld hl,00000h		;02f4
	ld bc,00000h		;02f7
	xor a			;02fa
	ld (0faf6h),a		;02fb
	call 08d1bh		;02fe   ; -> carg2 rellena_vram
	xor a			;0301
	ld (0f3ebh),a		;0302
	call 08020h		;0305   ; -> carg2 chgclr
	ret			;0308
L_0309:
	ld hl,00334h		;0309
	call 0818dh		;030c   ; -> carg2 paleta_lista
	ld a,(0f3dfh)		;030f
	res 3,a		;0312
	or 006h		;0314
	ld b,a			;0316
	ld c,000h		;0317
	call 08d95h		;0319   ; -> carg2 escribe_reg
	ld a,(0f3e0h)		;031c
	and 023h		;031f
	ld b,a			;0321
	ld c,001h		;0322
	call 08d95h		;0324   ; -> carg2 escribe_reg
	ld bc,00219h		;0327
	call 08d95h		;032a   ; -> carg2 escribe_reg
	ld bc,07f02h		;032d
	call 08d95h		;0330   ; -> carg2 escribe_reg
	ret			;0333

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0334..0x0365  (49 bytes)
DATA_0334:
	defb 000h,000h,000h,001h,063h,003h,002h,070h,000h,003h,040h,000h,004h,037h,004h,005h	; 0334  ....c..p..@..7..
	defb 007h,000h,006h,003h,000h,007h,070h,007h,008h,050h,004h,009h,030h,002h,00ah,020h	; 0344  ......p..P..0..
	defb 001h,00bh,077h,007h,00ch,056h,005h,00dh,034h,003h,00eh,023h,002h,00fh,000h,000h	; 0354  ..w..V..4..#....
	defb 0ffh	; 0364

; ======================================================================
; CODIGO 0x0365..0x03a3  (62 bytes)
; ======================================================================


L_0365:
	ld a,(0f3dfh)		;0365
	and 07eh		;0368
	or 00eh		;036a
	ld b,a			;036c
	ld c,000h		;036d
	call 08d95h		;036f   ; -> carg2 escribe_reg
	ld a,(0f3e0h)		;0372
	and 063h		;0375
	ld b,a			;0377
	ld c,001h		;0378
	call 08d95h		;037a   ; -> carg2 escribe_reg
	ld bc,00a19h		;037d
	call 08d95h		;0380   ; -> carg2 escribe_reg
	ld bc,01f02h		;0383
	call 08d95h		;0386   ; -> carg2 escribe_reg
	call 0812bh		;0389   ; -> carg2 apaga_sprites
	ret			;038c
L_038D:
	ld hl,003a3h		;038d
	call 0818dh		;0390   ; -> carg2 paleta_lista
	jp L_069B		;0393
L_0396:
	ld hl,00000h		;0396
	ld (0c022h),hl		;0399
	call 087d2h		;039c   ; -> carg2 scroll_a_0
	call 08643h		;039f   ; -> carg2 modo_normal
	ret			;03a2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03a3..0x03d4  (49 bytes)
DATA_03A3:
	defb 000h,000h,000h,001h,063h,003h,002h,037h,004h,003h,074h,004h,004h,055h,005h,005h	; 03a3  ....c..7..t..U..
	defb 007h,000h,006h,023h,002h,007h,050h,000h,008h,030h,000h,009h,003h,000h,00ah,070h	; 03b3  ...#..P..0.....p
	defb 004h,00bh,077h,007h,00ch,041h,002h,00dh,070h,007h,00eh,033h,003h,00fh,000h,000h	; 03c3  ..w..A..p..3....
	defb 0ffh	; 03d3

; ======================================================================
; CODIGO 0x03d4..0x03e7  (19 bytes)
; ======================================================================


L_03D4:
	call L_0579		;03d4
	call L_0407		;03d7
	call L_047E		;03da
	call 08e7ah		;03dd   ; -> carg2 fuente_11
	ld hl,003e7h		;03e0
	call L_04BC		;03e3
	ret			;03e6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03e7..0x0407  (32 bytes)
DATA_03E7:
	defb 050h,060h,03ah,031h,039h,038h,038h,000h,04bh,04fh,04eh,041h,04dh,049h,0feh,048h	; 03e7  P`:1988.KONAMI.H
	defb 0a0h,050h,055h,053h,048h,000h,053h,050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 03f7  .PUSH.SPACE.KEY.

; ======================================================================
; CODIGO 0x0407..0x04c0  (185 bytes)
; ======================================================================


L_0407:
	xor a			;0407
	ld (0faf6h),a		;0408
	ld a,(0f3dfh)		;040b
	and 07eh		;040e
	or 00eh		;0410
	ld b,a			;0412
	ld c,000h		;0413
	call 08d95h		;0415   ; -> carg2 escribe_reg
	ld a,(0f3e0h)		;0418
	and 063h		;041b
	ld b,a			;041d
	ld c,001h		;041e
	call 08d95h		;0420   ; -> carg2 escribe_reg
	ld bc,00a19h		;0423
	call 08d95h		;0426   ; -> carg2 escribe_reg
	ld hl,02000h		;0429
	ld de,00383h		;042c
	call 0893dh		;042f   ; -> carg2 lee_4000
	ld hl,04000h		;0432
	ld de,00000h		;0435
	ld bc,04000h		;0438
	call 08d08h		;043b   ; -> carg2 ldirvm
	ld hl,02000h		;043e
	ld de,003a3h		;0441
	call 0893dh		;0444   ; -> carg2 lee_4000
	ld hl,04000h		;0447
	ld de,04000h		;044a
	ld bc,04000h		;044d
	call 08d08h		;0450   ; -> carg2 ldirvm
	ld hl,02000h		;0453
	ld de,003c3h		;0456
	call 0893dh		;0459   ; -> carg2 lee_4000
	ld hl,04000h		;045c
	ld de,08000h		;045f
	ld bc,04000h		;0462
	call 08d08h		;0465   ; -> carg2 ldirvm
	ld hl,00b00h		;0468
	ld de,003e3h		;046b
	call 0893dh		;046e   ; -> carg2 lee_4000
	ld hl,04000h		;0471
	ld de,0c000h		;0474
	ld bc,01400h		;0477
	call 08d08h		;047a   ; -> carg2 ldirvm
	ret			;047d
L_047E:
	ld bc,00219h		;047e
	call 08d95h		;0481   ; -> carg2 escribe_reg
	ld a,(0f3dfh)		;0484
	res 3,a		;0487
	or 006h		;0489
	ld b,a			;048b
	ld c,000h		;048c
	call 08d95h		;048e   ; -> carg2 escribe_reg
	ld a,(0f3e0h)		;0491
	and 063h		;0494
	ld b,a			;0496
	ld c,001h		;0497
	call 08d95h		;0499   ; -> carg2 escribe_reg
	ld bc,05f02h		;049c
	call 08d95h		;049f   ; -> carg2 escribe_reg
	ld hl,01000h		;04a2
	ld de,00403h		;04a5
	call 0893dh		;04a8   ; -> carg2 lee_4000
	ld a,003h		;04ab
	ld (0faf6h),a		;04ad
	ld hl,04000h		;04b0
	ld de,08800h		;04b3
	ld b,000h		;04b6
	call 08437h		;04b8   ; -> carg2 copia_bloques
	ret			;04bb
L_04BC:
	ld c,0ffh		;04bc
	jr $+4		;04be

; ----------------------------------------------------------------------
; DATOS sin identificar  0x04c0..0x04c2  (2 bytes)
DATA_04C0:
	defb 00eh,000h	; 04c0

; ======================================================================
; CODIGO 0x04c2..0x0519  (87 bytes)
; ======================================================================


L_04C2:
	ld d,(hl)			;04c2
	inc hl			;04c3
	ld e,(hl)			;04c4
	inc hl			;04c5
L_04C6:
	ld a,(hl)			;04c6
	inc hl			;04c7
	ld b,a			;04c8
	inc b			;04c9
	ret z			;04ca
	inc b			;04cb
	jr z,L_04C2		;04cc
	cp 030h		;04ce
	jr c,L_04D4		;04d0
	sub 020h		;04d2
L_04D4:
	and c			;04d4
	call L_04DE		;04d5
	ld a,d			;04d8
	add a,008h		;04d9
	ld d,a			;04db
	jr L_04C6		;04dc
L_04DE:
	push bc			;04de
	push hl			;04df
	push de			;04e0
	call 084e0h		;04e1   ; -> carg2 en_fuente
	ld bc,00808h		;04e4
	ld a,00dh		;04e7
	call 082afh		;04e9   ; -> carg2 copia
	pop de			;04ec
	pop hl			;04ed
	pop bc			;04ee
	ret			;04ef
L_04F0:
	call L_04F7		;04f0
	call L_0500		;04f3
	ret			;04f6
L_04F7:
	ld a,(0c023h)		;04f7
	add a,00ah		;04fa
	ld (0c023h),a		;04fc
	ret			;04ff
L_0500:
	ld a,(0c003h)		;0500
	ld b,a			;0503
	and 003h		;0504
	ret nz			;0506
	ld a,b			;0507
	rra			;0508
	rra			;0509
	and 003h		;050a
	ld hl,00519h		;050c
	call 08062h		;050f   ; -> carg2 palabra_tabla
	push hl			;0512
	pop ix		;0513
	call L_05FE		;0515
	ret			;0518

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0519..0x0579  (96 bytes)
DATA_0519:
	defb 021h,005h,037h,005h,04dh,005h,063h,005h,003h,0e0h,000h,08ch,06ch,018h,020h,007h	; 0519  !.7.M.c.....l. .
	defb 0e0h,080h,040h,040h,018h,020h,007h,0e0h,0c0h,040h,0b8h,018h,020h,007h,003h,0e0h	; 0529  ..@@. ...@.. ...
	defb 020h,08ch,06ch,018h,020h,007h,0e0h,0a0h,040h,040h,018h,020h,007h,0e0h,0e0h,040h	; 0539   .l. ...@@. ...@
	defb 0b8h,018h,020h,007h,003h,0e0h,040h,08ch,06ch,018h,020h,007h,0e0h,080h,040h,040h	; 0549  .. ...@.l. ...@@
	defb 018h,020h,007h,0e0h,0c0h,040h,0b8h,018h,020h,007h,003h,0e0h,060h,08ch,06ch,018h	; 0559  . ...@.. ...`.l.
	defb 020h,007h,0e0h,0a0h,040h,040h,018h,020h,007h,0e0h,0e0h,040h,0b8h,018h,020h,007h	; 0569   ...@@. ...@.. .

; ======================================================================
; CODIGO 0x0579..0x0629  (176 bytes)
; ======================================================================


L_0579:
	ld hl,01300h		;0579
	ld de,00413h		;057c
	call 0893dh		;057f   ; -> carg2 lee_4000
	ld hl,04000h		;0582
	ld de,03474h		;0585
	ld bc,04050h		;0588
	ld a,001h		;058b
	call 082f3h		;058d   ; -> carg2 manda_bytes
	ld hl,04a00h		;0590
	ld de,07474h		;0593
	ld bc,04050h		;0596
	ld a,001h		;0599
	call 082f3h		;059b   ; -> carg2 manda_bytes
	ld hl,05400h		;059e
	ld de,0b474h		;05a1
	ld bc,02050h		;05a4
	ld a,001h		;05a7
	call 082f3h		;05a9   ; -> carg2 manda_bytes
	ld a,003h		;05ac
	ld (0faf6h),a		;05ae
	ld hl,05900h		;05b1
	ld de,0f000h		;05b4
	ld b,060h		;05b7
	call 08437h		;05b9   ; -> carg2 copia_bloques
	ld hl,01500h		;05bc
	ld de,00425h		;05bf
	call 0893dh		;05c2   ; -> carg2 lee_4000
	ld hl,04100h		;05c5
	ld de,00010h		;05c8
	ld bc,04050h		;05cb
	ld a,001h		;05ce
	call 082f3h		;05d0   ; -> carg2 manda_bytes
	ld hl,04b00h		;05d3
	ld de,04010h		;05d6
	ld bc,04050h		;05d9
	ld a,001h		;05dc
	call 082f3h		;05de   ; -> carg2 manda_bytes
	ld hl,05500h		;05e1
	ld de,08010h		;05e4
	ld bc,04050h		;05e7
	ld a,001h		;05ea
	call 082f3h		;05ec   ; -> carg2 manda_bytes
	ld hl,05f00h		;05ef
	ld de,0c010h		;05f2
	ld bc,04050h		;05f5
	ld a,001h		;05f8
	call 082f3h		;05fa   ; -> carg2 manda_bytes
	ret			;05fd
L_05FE:
	ld b,(ix+000h)		;05fe
	inc ix		;0601
L_0603:
	push ix		;0603
	push bc			;0605
	ld l,(ix+000h)		;0606
	ld h,(ix+001h)		;0609
	ld e,(ix+002h)		;060c
	ld d,(ix+003h)		;060f
	ld c,(ix+004h)		;0612
	ld b,(ix+005h)		;0615
	ld a,(ix+006h)		;0618
	call 082afh		;061b   ; -> carg2 copia
	pop bc			;061e
	pop ix		;061f
	ld de,00007h		;0621
	add ix,de		;0624
	djnz L_0603		;0626
	ret			;0628

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0629..0x069b  (114 bytes)
DATA_0629:
	defb 0f3h,0cdh,007h,080h,0a7h,0f2h,04dh,006h,0edh,05bh,02eh,0c0h,014h,01ch,04ah,03eh	; 0629  ......M..[....J>
	defb 00ch,0edh,079h,03eh,093h,0edh,079h,0cdh,07dh,088h,0cdh,0d2h,087h,0afh,032h,025h	; 0639  ..y>..y.}.....2%
	defb 0c0h,0c3h,00dh,087h,0edh,05bh,02eh,0c0h,014h,01ch,03ah,025h,0c0h,0a7h,020h,019h	; 0649  .....[....:%.. .
	defb 0cdh,07dh,088h,0cdh,07dh,006h,04ah,03eh,02ch,0edh,079h,03eh,093h,0edh,079h,0cdh	; 0659  .}..}.J>,.y>..y.
	defb 094h,088h,0fbh,03eh,001h,032h,025h,0c0h,0c9h,0cdh,07dh,088h,0cdh,0d2h,087h,0cdh	; 0669  ...>.2%...}.....
	defb 094h,088h,0fbh,0c9h,04ah,02ah,022h,0c0h,07ch,01fh,01fh,01fh,0e6h,01fh,0edh,044h	; 0679  ....J*".|......D
	defb 06fh,07ch,0e6h,007h,067h,0edh,069h,03eh,09ah,0edh,079h,000h,0edh,061h,03ch,0edh	; 0689  o|..g.i>..y..a<.
	defb 079h,0c9h	; 0699

; ======================================================================
; CODIGO 0x069b..0x06d3  (56 bytes)
; ======================================================================


L_069B:
	di			;069b
	ld a,(0c02eh)		;069c
	ld c,a			;069f
	inc c			;06a0
	ld a,(0f3dfh)		;06a1
	set 4,a		;06a4
	out (c),a		;06a6
	ld (0f3dfh),a		;06a8
	ld a,080h		;06ab
	out (c),a		;06ad
	ld a,03fh		;06af
	out (c),a		;06b1
	ld a,082h		;06b3
	out (c),a		;06b5
	ld a,006h		;06b7
	out (c),a		;06b9
	ld a,099h		;06bb
	out (c),a		;06bd
	ld a,00ch		;06bf
	out (c),a		;06c1
	ld a,093h		;06c3
	out (c),a		;06c5
	ld hl,00629h		;06c7
	ld (0c016h),hl		;06ca
	ei			;06cd
	xor a			;06ce
	ld (0c025h),a		;06cf
	ret			;06d2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x06d3..0x0a00  (813 bytes)
DATA_06D3:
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
