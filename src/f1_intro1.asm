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


L_0200:
	call L_1387		;0200
	call L_13D4		;0203
	ld a,(0c00fh)		;0206
	call 0807eh		;0209   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x020c..0x021c  (16 bytes)
DATA_020C:
	defb 0beh,002h,040h,003h,061h,003h,07ch,003h,016h,004h,016h,004h,049h,004h,069h,004h	; 020c  ..@.a.|.....I.i.

; ======================================================================
; CODIGO 0x021c..0x0240  (36 bytes)
; ======================================================================


L_021C:
	ld a,(0c059h)		;021c
	and a			;021f
	ret z			;0220
	ld hl,00000h		;0221
	ld (0c007h),hl		;0224
	ld a,(0c003h)		;0227
	and 01fh		;022a
	ret nz			;022c
	ld hl,0c05ah		;022d
	ld a,(hl)			;0230
	inc (hl)			;0231
	ld hl,00240h		;0232
	call 08074h		;0235   ; -> carg1 suma_hl
	ld a,(hl)			;0238
	ld (0c008h),a		;0239
	ld (0c007h),a		;023c
	ret			;023f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0240..0x02be  (126 bytes)
DATA_0240:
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


L_02BE:
	xor a			;02be
	ld (0c05ah),a		;02bf
	call L_02EF		;02c2
	call L_13F7		;02c5
	call L_02F9		;02c8
	call L_030C		;02cb
	call 080fch		;02ce   ; -> carg1 limpia_pantalla
	call 0811fh		;02d1   ; -> carg1 apaga_pantalla
	call L_05E5		;02d4
	call L_1394		;02d7
	call L_167F		;02da
	call L_12C4		;02dd
	call 08112h		;02e0   ; -> carg1 enciende_pantalla
L_02E3:
	ld hl,0c00fh		;02e3
	inc (hl)			;02e6
L_02E7:
	xor a			;02e7
	ld (0c300h),a		;02e8
	ld (0c301h),a		;02eb
	ret			;02ee
L_02EF:
	ld a,(0c059h)		;02ef
	and a			;02f2
	ret z			;02f3
	xor a			;02f4
	ld (0c058h),a		;02f5
	ret			;02f8
L_02F9:
	ld a,(0c058h)		;02f9
	and a			;02fc
	ret nz			;02fd
	ld hl,0c300h		;02fe
	ld de,0c301h		;0301
	ld bc,002ffh		;0304
	ld (hl),000h		;0307
	ldir		;0309
	ret			;030b
L_030C:
	ld hl,0c058h		;030c
	ld a,(hl)			;030f
	and a			;0310
	ld (hl),000h		;0311
	ld (0c320h),a		;0313
	ret nz			;0316
	xor a			;0317
	ld (0c350h),a		;0318
	ld (0c351h),a		;031b
	ld (0c352h),a		;031e
	ld (0c35ah),a		;0321
	ld (0c039h),a		;0324
	ld a,001h		;0327
	ld (0c356h),a		;0329
	ld (0c358h),a		;032c
	ld (0c359h),a		;032f
	ld a,003h		;0332
	ld (0c355h),a		;0334
	ld (0c357h),a		;0337
	ld a,004h		;033a
	ld (0c353h),a		;033c
	ret			;033f
L_0340:
	ld a,(0c320h)		;0340
	and a			;0343
	jr nz,L_0348		;0344
	jr L_02E3		;0346
L_0348:
	ld a,(0c047h)		;0348
	and a			;034b
	jr nz,L_02E3		;034c
	ld hl,0c039h		;034e
	inc (hl)			;0351
	ld a,003h		;0352
	ld (0c00fh),a		;0354
	ld a,002h		;0357
	ld (0c300h),a		;0359
	xor a			;035c
	ld (0c301h),a		;035d
	ret			;0360
L_0361:
	call L_021C		;0361
	call L_094E		;0364
	ld a,(0c310h)		;0367
	and a			;036a
	ret z			;036b
	ld a,001h		;036c
	ld (0c058h),a		;036e
	ld a,(0c047h)		;0371
	add a,003h		;0374
	ld (0c00fh),a		;0376
	jp L_02E7		;0379
L_037C:
	ld a,(0c300h)		;037c
	call 0807eh		;037f   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0382..0x0394  (18 bytes)
DATA_0382:
	defb 094h,003h,0cfh,003h,0d5h,003h,0dbh,003h,0e9h,003h,002h,004h,007h,004h,00ch,004h	; 0382  ................
	defb 0bdh,003h	; 0392

; ======================================================================
; CODIGO 0x0394..0x041f  (139 bytes)
; ======================================================================


L_0394:
	call L_04DB		;0394
	ld a,(0c310h)		;0397
	and a			;039a
	ret z			;039b
	ld a,(0c33ch)		;039c
	and a			;039f
	jr z,L_03AC		;03a0
	ld a,008h		;03a2
	ld (0c300h),a		;03a4
	xor a			;03a7
	ld (0c301h),a		;03a8
	ret			;03ab
L_03AC:
	xor a			;03ac
	ld (0c039h),a		;03ad
	jp L_042D		;03b0
L_03B3:
	ld hl,0c300h		;03b3
	inc (hl)			;03b6
	inc (hl)			;03b7
	xor a			;03b8
	ld (0c301h),a		;03b9
	ret			;03bc
L_03BD:
	call L_05B9		;03bd
	ld a,(0c310h)		;03c0
	and a			;03c3
	ret z			;03c4
	ld a,002h		;03c5
	ld (0c300h),a		;03c7
	xor a			;03ca
	ld (0c301h),a		;03cb
	ret			;03ce
L_03CF:
	call L_0A42		;03cf
	jp L_0428		;03d2
L_03D5:
	call L_0C0D		;03d5
	jp L_0428		;03d8
L_03DB:
	ld a,(0c039h)		;03db
	and a			;03de
	jr nz,$+78		;03df
	ld a,(0c007h)		;03e1
	and 030h		;03e4
	ret z			;03e6
	jr L_03B3		;03e7
L_03E9:
	call L_04BE		;03e9
	ld a,(0c310h)		;03ec
	and a			;03ef
	ret z			;03f0
	ld a,(0c33bh)		;03f1
	and a			;03f4
	jr z,L_03B3		;03f5
	ld hl,0c300h		;03f7
	inc (hl)			;03fa
	inc (hl)			;03fb
	inc (hl)			;03fc
	xor a			;03fd
	ld (0c301h),a		;03fe
	ret			;0401
L_0402:
	call L_1C0E		;0402
	jr $+35		;0405
L_0407:
	call L_1F61		;0407
	jr $+30		;040a
L_040C:
	call L_047B		;040c
	ld a,(0c310h)		;040f
	and a			;0412
	ret z			;0413
	jr $+47		;0414
L_0416:
	call L_021C		;0416
	ld a,(0c300h)		;0419
	call 0807eh		;041c   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x041f..0x0425  (6 bytes)
DATA_041F:
	defb 025h,004h,036h,004h,03bh,004h	; 041f

; ======================================================================
; CODIGO 0x0425..0x044f  (42 bytes)
; ======================================================================


L_0425:
	call L_0C42		;0425
L_0428:
	ld a,(0c310h)		;0428
	and a			;042b
	ret z			;042c
L_042D:
	ld hl,0c300h		;042d
	inc (hl)			;0430
	xor a			;0431
	ld (0c301h),a		;0432
	ret			;0435
L_0436:
	call L_1C0E		;0436
	jr L_0428		;0439
L_043B:
	call L_1F61		;043b
	ld a,(0c310h)		;043e
	and a			;0441
	ret z			;0442
L_0443:
	ld a,007h		;0443
	ld (0c00fh),a		;0445
	ret			;0448
L_0449:
	ld a,(0c300h)		;0449
	call 0807eh		;044c   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x044f..0x0457  (8 bytes)
DATA_044F:
	defb 057h,004h,05dh,004h,062h,004h,067h,004h	; 044f  W.].b.g.

; ======================================================================
; CODIGO 0x0457..0x0481  (42 bytes)
; ======================================================================


L_0457:
	call L_0C42		;0457
	jp L_0428		;045a
L_045D:
	call L_1C0E		;045d
	jr $-56		;0460
L_0462:
	call L_1F61		;0462
	jr $-61		;0465
L_0467:
	jr $-36		;0467
L_0469:
	ld a,001h		;0469
	call 09003h		;046b   ; -> son1 entrada_pide
	call 0811fh		;046e   ; -> carg1 apaga_pantalla
	ld a,001h		;0471
	ld (0c07eh),a		;0473
	xor a			;0476
	ld (0c018h),a		;0477
	ret			;047a
L_047B:
	ld a,(0c301h)		;047b
	call 0807eh		;047e   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0481..0x0489  (8 bytes)
DATA_0481:
	defb 089h,004h,094h,004h,00ah,005h,033h,005h	; 0481  ......3.

; ======================================================================
; CODIGO 0x0489..0x04c4  (59 bytes)
; ======================================================================


L_0489:
	ld a,085h		;0489
	call 09003h		;048b   ; -> son1 entrada_pide
	xor a			;048e
	ld (0c310h),a		;048f
	jr $+115		;0492
L_0494:
	ld a,(0c33bh)		;0494
	and a			;0497
	jr nz,L_04A9		;0498
	call 0811fh		;049a   ; -> carg1 apaga_pantalla
	call L_12FC		;049d
	call L_05E5		;04a0
	call L_12C4		;04a3
	call 08112h		;04a6   ; -> carg1 enciende_pantalla
L_04A9:
	ld a,086h		;04a9
	call 09003h		;04ab   ; -> son1 entrada_pide
	ld hl,00582h		;04ae
	ld (0c313h),hl		;04b1
	ld hl,0c04eh		;04b4
	ld (hl),000h		;04b7
	ld (0c315h),hl		;04b9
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


L_04CA:
	ld hl,00563h		;04ca
	ld (0c313h),hl		;04cd
	ld hl,0c33bh		;04d0
	ld (hl),000h		;04d3
	ld (0c315h),hl		;04d5
	jp L_04F5		;04d8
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


L_04E7:
	ld hl,00549h		;04e7
	ld (0c313h),hl		;04ea
	ld hl,0c33ch		;04ed
	ld (hl),000h		;04f0
	ld (0c315h),hl		;04f2
L_04F5:
	xor a			;04f5
	ld (0c310h),a		;04f6
	call L_12B3		;04f9
	ld hl,(0c313h)		;04fc
	call L_1332		;04ff
	call L_05A1		;0502
L_0505:
	ld hl,0c301h		;0505
	inc (hl)			;0508
	ret			;0509
L_050A:
	ld a,(0c007h)		;050a
	and 030h		;050d
	jr nz,L_0527		;050f
	ld hl,(0c315h)		;0511
	ld a,(hl)			;0514
	call L_362E		;0515
	ld hl,(0c315h)		;0518
	cp (hl)			;051b
	ret z			;051c
	ld (hl),a			;051d
	call L_05A1		;051e
	ld a,010h		;0521
	call 09003h		;0523   ; -> son1 entrada_pide
	ret			;0526
L_0527:
	ld a,011h		;0527
	call 09003h		;0529   ; -> son1 entrada_pide
	ld a,03ch		;052c
	ld (0c308h),a		;052e
	jr L_0505		;0531
L_0533:
	call L_05B3		;0533
	ld a,(0c003h)		;0536
	bit 2,a		;0539
	call nz,L_05A1		;053b
	ld hl,0c308h		;053e
	dec (hl)			;0541
	ret nz			;0542
	ld a,001h		;0543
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


L_05A1:
	ld hl,(0c315h)		;05a1
	ld a,(hl)			;05a4
	ld hl,005afh		;05a5
	call 0806bh		;05a8   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;05ab
	ret			;05ae

; ----------------------------------------------------------------------
; DATOS sin identificar  0x05af..0x05b3  (4 bytes)
DATA_05AF:
	defb 090h,050h,0a8h,050h	; 05af

; ======================================================================
; CODIGO 0x05b3..0x05bf  (12 bytes)
; ======================================================================


L_05B3:
	ld hl,0c780h		;05b3
	ld (hl),0e0h		;05b6
	ret			;05b8
L_05B9:
	ld a,(0c301h)		;05b9
	call 0807eh		;05bc   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x05bf..0x05c7  (8 bytes)
DATA_05BF:
	defb 0c7h,005h,0d1h,005h,0d4h,005h,0dah,005h	; 05bf  ........

; ======================================================================
; CODIGO 0x05c7..0x05f4  (45 bytes)
; ======================================================================


L_05C7:
	xor a			;05c7
	ld (0c310h),a		;05c8
	call L_12B3		;05cb
	jp L_0505		;05ce
L_05D1:
	jp L_0505		;05d1
L_05D4:
	ld a,001h		;05d4
	ld (0c310h),a		;05d6
	ret			;05d9
L_05DA:
	ld hl,0c306h		;05da
	dec (hl)			;05dd
	ret nz			;05de
	ld a,001h		;05df
	ld (0c310h),a		;05e1
	ret			;05e4
L_05E5:
	ld ix,005f4h		;05e5
	call L_0833		;05e9
	ld ix,005fah		;05ec
	call L_08C5		;05f0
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


L_0635:
	ld ix,00667h		;0635
	call L_08C5		;0639
	ld a,001h		;063c
	ld (0faf6h),a		;063e
	ld de,0d800h		;0641
	ld b,0f2h		;0644
	call 08456h		;0646   ; -> carg1 copia_bloques
	ld de,0a050h		;0649
	ld bc,02015h		;064c
	ld a,003h		;064f
	call 08312h		;0651   ; -> carg1 manda_bytes
	ret			;0654
L_0655:
	ld ix,0075bh		;0655
	ld a,(0c351h)		;0659
	and a			;065c
	jr nz,L_0663		;065d
	ld ix,00787h		;065f
L_0663:
	call L_08C5		;0663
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


L_07B3:
	ld ix,007c9h		;07b3
	call L_0833		;07b7
	ld ix,007e1h		;07ba
	call L_08C5		;07be
	ld ix,0081bh		;07c1
	call L_35D9		;07c5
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


L_0831:
	inc ix		;0831
L_0833:
	ld e,(ix+000h)		;0833
	ld d,(ix+001h)		;0836
	inc ix		;0839
	inc ix		;083b
	push ix		;083d
	ld hl,02000h		;083f
	call 089a9h		;0842   ; -> carg1 lee_4000_hl
	pop ix		;0845
	ld hl,04000h		;0847
L_084A:
	ld a,(ix+000h)		;084a
	inc a			;084d
	jr z,L_086A		;084e
	inc a			;0850
	jr z,L_0831		;0851
	ld a,(ix+000h)		;0853
	ld e,(ix+001h)		;0856
	ld d,(ix+002h)		;0859
	push ix		;085c
	call L_086B		;085e
	pop ix		;0861
	ld bc,00003h		;0863
	add ix,bc		;0866
	jr L_084A		;0868
L_086A:
	ret			;086a
L_086B:
	ld b,008h		;086b
L_086D:
	push bc			;086d
	push af			;086e
	push de			;086f
	ld bc,04040h		;0870
	call 08312h		;0873   ; -> carg1 manda_bytes
	pop de			;0876
	ld a,d			;0877
	add a,040h		;0878
	ld d,a			;087a
	jr nc,L_0881		;087b
	ld a,e			;087d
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


L_08C3:
	inc ix		;08c3
L_08C5:
	ld e,(ix+000h)		;08c5
	ld d,(ix+001h)		;08c8
	ld l,000h		;08cb
	ld h,(ix+002h)		;08cd
	inc ix		;08d0
	inc ix		;08d2
	inc ix		;08d4
	push ix		;08d6
	call 089a9h		;08d8   ; -> carg1 lee_4000_hl
	pop ix		;08db
	ld hl,04000h		;08dd
L_08E0:
	ld a,(ix+000h)		;08e0
	inc a			;08e3
	jr z,L_0906		;08e4
	inc a			;08e6
	jr z,L_08C3		;08e7
	ld a,(ix+000h)		;08e9
	ld e,(ix+001h)		;08ec
	ld d,(ix+002h)		;08ef
	ld c,(ix+003h)		;08f2
	ld b,(ix+004h)		;08f5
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


L_095A:
	xor a			;095a
	ld (0c310h),a		;095b
	call L_12B3		;095e
	ld hl,00a09h		;0961
	call L_1332		;0964
	ld a,001h		;0967
	ld (0c048h),a		;0969
	ld b,003h		;096c
	ld a,(0c048h)		;096e
	and a			;0971
	jr z,L_097E		;0972
	ld b,004h		;0974
	push bc			;0976
	ld hl,00a33h		;0977
	call L_1332		;097a
	pop bc			;097d
L_097E:
	ld a,b			;097e
	ld (0c338h),a		;097f
	call L_09EE		;0982
L_0985:
	ld hl,0c301h		;0985
	inc (hl)			;0988
	ret			;0989
L_098A:
	ld a,(0c007h)		;098a
	and 030h		;098d
	jr nz,L_09B5		;098f
	ld a,(0c337h)		;0991
	call L_3604		;0994
	ld hl,0c338h		;0997
	and a			;099a
	jp m,L_09A4		;099b
	cp (hl)			;099e
	jr c,L_09A6		;099f
	xor a			;09a1
	jr L_09A6		;09a2
L_09A4:
	ld a,(hl)			;09a4
	dec a			;09a5
L_09A6:
	ld hl,0c337h		;09a6
	cp (hl)			;09a9
	ret z			;09aa
	ld (hl),a			;09ab
	call L_09EE		;09ac
	ld a,010h		;09af
	call 09003h		;09b1   ; -> son1 entrada_pide
	ret			;09b4
L_09B5:
	ld a,011h		;09b5
	call 09003h		;09b7   ; -> son1 entrada_pide
	ld a,03ch		;09ba
	ld (0c308h),a		;09bc
	call L_09DA		;09bf
	jr L_0985		;09c2
L_09C4:
	call L_0A03		;09c4
	ld a,(0c003h)		;09c7
	bit 2,a		;09ca
	call nz,L_09EE		;09cc
	ld hl,0c308h		;09cf
	dec (hl)			;09d2
	ret nz			;09d3
	ld a,001h		;09d4
	ld (0c310h),a		;09d6
	ret			;09d9
L_09DA:
	ld a,(0c337h)		;09da
	and 003h		;09dd
	ld hl,009eah		;09df
	call 08074h		;09e2   ; -> carg1 suma_hl
	ld a,(hl)			;09e5
	ld (0c047h),a		;09e6
	ret			;09e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x09ea..0x09ee  (4 bytes)
DATA_09EA:
	defb 001h,002h,000h,003h	; 09ea

; ======================================================================
; CODIGO 0x09ee..0x09fb  (13 bytes)
; ======================================================================


L_09EE:
	ld a,(0c337h)		;09ee
	ld hl,009fbh		;09f1
	call 0806bh		;09f4   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;09f7
	ret			;09fa

; ----------------------------------------------------------------------
; DATOS sin identificar  0x09fb..0x0a03  (8 bytes)
DATA_09FB:
	defb 088h,050h,098h,050h,0a8h,050h,0b8h,050h	; 09fb  .P.P.P.P

; ======================================================================
; CODIGO 0x0a03..0x0a09  (6 bytes)
; ======================================================================


L_0A03:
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


L_0A50:
	xor a			;0a50
	ld (0c310h),a		;0a51
	call L_12B3		;0a54
	ld hl,00b6bh		;0a57
	call L_1332		;0a5a
	xor a			;0a5d
	ld (0c317h),a		;0a5e
	ld (0c318h),a		;0a61
	ld hl,0c16fh		;0a64
	ld (0c31ah),hl		;0a67
	call L_0ACB		;0a6a
L_0A6D:
	ld hl,0c301h		;0a6d
	inc (hl)			;0a70
	ret			;0a71
L_0A72:
	ld a,(0c007h)		;0a72
	bit 4,a		;0a75
	jr nz,L_0A93		;0a77
	bit 5,a		;0a79
	jp nz,L_0B39		;0a7b
	ld a,(0c317h)		;0a7e
	call L_0ADE		;0a81
	ld hl,0c317h		;0a84
	cp (hl)			;0a87
	ret z			;0a88
	ld (hl),a			;0a89
	call L_0ACB		;0a8a
	ld a,010h		;0a8d
	call 09003h		;0a8f   ; -> son1 entrada_pide
	ret			;0a92
L_0A93:
	ld a,(0c317h)		;0a93
	cp 01dh		;0a96
	jp z,L_0A6D		;0a98
	ld a,012h		;0a9b
	call 09003h		;0a9d   ; -> son1 entrada_pide
	jp L_0B05		;0aa0
L_0AA3:
	ld a,011h		;0aa3
	call 09003h		;0aa5   ; -> son1 entrada_pide
	ld a,03ch		;0aa8
	ld (0c308h),a		;0aaa
	ld hl,(0c31ah)		;0aad
	inc hl			;0ab0
	ld (hl),0ffh		;0ab1
	jr L_0A6D		;0ab3
L_0AB5:
	call L_0AD8		;0ab5
	ld a,(0c003h)		;0ab8
	bit 2,a		;0abb
	call nz,L_0ACB		;0abd
	ld hl,0c308h		;0ac0
	dec (hl)			;0ac3
	ret nz			;0ac4
	ld a,001h		;0ac5
	ld (0c310h),a		;0ac7
	ret			;0aca
L_0ACB:
	ld a,(0c317h)		;0acb
	ld hl,00bd1h		;0ace
	call 0806bh		;0ad1   ; -> carg1 palabra_tabla
	ld (0c784h),hl		;0ad4
	ret			;0ad7
L_0AD8:
	ld hl,0c784h		;0ad8
	ld (hl),0e0h		;0adb
	ret			;0add
L_0ADE:
	ld hl,0c304h		;0ade
	ld b,(hl)			;0ae1
	rr b		;0ae2
	jr nc,L_0AE8		;0ae4
	sub 00ah		;0ae6
L_0AE8:
	rr b		;0ae8
	jr nc,L_0AEE		;0aea
	add a,00ah		;0aec
L_0AEE:
	rr b		;0aee
	jr nc,L_0AF3		;0af0
	dec a			;0af2
L_0AF3:
	rr b		;0af3
	jr nc,L_0AF8		;0af5
	inc a			;0af7
L_0AF8:
	and a			;0af8
	jp m,L_0B02		;0af9
	cp 01eh		;0afc
	ret c			;0afe
	sub 01eh		;0aff
	ret			;0b01
L_0B02:
	add a,01eh		;0b02
	ret			;0b04
L_0B05:
	call L_0B23		;0b05
	ld a,(0c317h)		;0b08
	add a,041h		;0b0b
	ld hl,(0c31ah)		;0b0d
	ld (hl),a			;0b10
	sub 020h		;0b11
	push de			;0b13
	push af			;0b14
	ld a,03eh		;0b15
	ld b,000h		;0b17
	call L_1359		;0b19
	pop af			;0b1c
	pop de			;0b1d
	ld b,000h		;0b1e
	jp L_136F		;0b20
L_0B23:
	ld de,0a888h		;0b23
	ld a,(0c318h)		;0b26
	cp 040h		;0b29
	jr nc,L_0B36		;0b2b
	add a,008h		;0b2d
	ld (0c318h),a		;0b2f
	ld hl,0c31ah		;0b32
	inc (hl)			;0b35
L_0B36:
	add a,d			;0b36
	ld d,a			;0b37
	ret			;0b38
L_0B39:
	ld a,012h		;0b39
	call 09003h		;0b3b   ; -> son1 entrada_pide
	ld de,0a888h		;0b3e
	ld a,(0c318h)		;0b41
	and a			;0b44
	jr z,L_0B50		;0b45
	add a,d			;0b47
	ld d,a			;0b48
	ld a,03eh		;0b49
	ld b,000h		;0b4b
	call L_1359		;0b4d
L_0B50:
	ld hl,(0c31ah)		;0b50
	dec hl			;0b53
	ld (0c31ah),hl		;0b54
	ld a,(0c318h)		;0b57
	sub 008h		;0b5a
	ld (0c318h),a		;0b5c
	ret p			;0b5f
	xor a			;0b60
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


L_0C0D:
	ld a,(0c301h)		;0c0d
	and a			;0c10
	jr nz,L_0C1E		;0c11
	xor a			;0c13
	ld (0c310h),a		;0c14
	ld a,085h		;0c17
	call 09003h		;0c19   ; -> son1 entrada_pide
	jr $+95		;0c1c
L_0C1E:
	call 0811fh		;0c1e   ; -> carg1 apaga_pantalla
	call L_12FC		;0c21
	call L_0C35		;0c24
	call 08112h		;0c27   ; -> carg1 enciende_pantalla
	ld a,086h		;0c2a
	call 09003h		;0c2c   ; -> son1 entrada_pide
	ld a,001h		;0c2f
	ld (0c310h),a		;0c31
	ret			;0c34
L_0C35:
	call L_0DA4		;0c35
	call L_0DC0		;0c38
	call L_0E75		;0c3b
	call L_0E40		;0c3e
	ret			;0c41
L_0C42:
	ld a,(0c301h)		;0c42
	call 0807eh		;0c45   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c48..0x0c50  (8 bytes)
DATA_0C48:
	defb 050h,00ch,05bh,00ch,080h,00ch,0adh,00ch	; 0c48  P.[.....

; ======================================================================
; CODIGO 0x0c50..0x0cc3  (115 bytes)
; ======================================================================


L_0C50:
	xor a			;0c50
	ld (0c310h),a		;0c51
	ld a,085h		;0c54
	call 09003h		;0c56   ; -> son1 entrada_pide
	jr L_0C7B		;0c59
L_0C5B:
	call L_12B3		;0c5b
	call L_0D9E		;0c5e
	call L_1387		;0c61
	call L_1B1B		;0c64
	call L_0CE1		;0c67
	call L_0CEF		;0c6a
	ld hl,00f6ch		;0c6d
	call L_1332		;0c70
	call L_0D91		;0c73
	ld a,086h		;0c76
	call 09003h		;0c78   ; -> son1 entrada_pide
L_0C7B:
	ld hl,0c301h		;0c7b
	inc (hl)			;0c7e
	ret			;0c7f
L_0C80:
	ld a,(0c007h)		;0c80
	and 030h		;0c83
	jr nz,L_0CA1		;0c85
	ld a,(0c039h)		;0c87
	call L_3604		;0c8a
	and 00fh		;0c8d
	ld hl,0c039h		;0c8f
	cp (hl)			;0c92
	ret z			;0c93
	ld (hl),a			;0c94
	call L_0CEF		;0c95
	call L_0D91		;0c98
	ld a,010h		;0c9b
	call 09003h		;0c9d   ; -> son1 entrada_pide
	ret			;0ca0
L_0CA1:
	ld a,011h		;0ca1
	call 09003h		;0ca3   ; -> son1 entrada_pide
	ld a,03ch		;0ca6
	ld (0c308h),a		;0ca8
	jr L_0C7B		;0cab
L_0CAD:
	call L_0D9E		;0cad
	ld a,(0c003h)		;0cb0
	bit 2,a		;0cb3
	call nz,L_0D91		;0cb5
	ld hl,0c308h		;0cb8
	dec (hl)			;0cbb
	ret nz			;0cbc
	ld a,001h		;0cbd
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


L_0CE1:
	ld hl,00a02h		;0ce1
	ld bc,0747ch		;0ce4
	ld a,000h		;0ce7
	ld d,000h		;0ce9
	call 08292h		;0ceb   ; -> carg1 rellena
	ret			;0cee
L_0CEF:
	call L_0CF6		;0cef
	call L_0D29		;0cf2
	ret			;0cf5
L_0CF6:
	ld hl,00d6fh		;0cf6
	call 08495h		;0cf9   ; -> carg1 escribe
	ld hl,00d45h		;0cfc
	call L_1332		;0cff
	ld a,(0c039h)		;0d02
	ld hl,01021h		;0d05
	call 0806bh		;0d08   ; -> carg1 palabra_tabla
	ld de,01040h		;0d0b
	ld bc,000ffh		;0d0e
	call L_1341		;0d11
	inc hl			;0d14
	ld de,04850h		;0d15
	ld bc,000ffh		;0d18
	call L_1341		;0d1b
	inc hl			;0d1e
	ld de,03868h		;0d1f
	ld bc,000ffh		;0d22
	call L_1341		;0d25
	ret			;0d28
L_0D29:
	ld a,(0c039h)		;0d29
	ld b,a			;0d2c
	add a,a			;0d2d
	add a,b			;0d2e
	ld hl,01b58h		;0d2f
	call 08074h		;0d32   ; -> carg1 suma_hl
	ld e,(hl)			;0d35
	inc hl			;0d36
	ld d,(hl)			;0d37
	inc hl			;0d38
	ld a,(hl)			;0d39
	ex de,hl			;0d3a
	ld de,02008h		;0d3b
	ld bc,0472dh		;0d3e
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


L_0D91:
	ld a,(0c039h)		;0d91
	ld hl,00f4ch		;0d94
	call 0806bh		;0d97   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;0d9a
	ret			;0d9d
L_0D9E:
	ld hl,0c780h		;0d9e
	ld (hl),0e0h		;0da1
	ret			;0da3
L_0DA4:
	ld hl,00000h		;0da4
	ld bc,000d4h		;0da7
	ld a,006h		;0daa
	ld d,000h		;0dac
	call 08292h		;0dae   ; -> carg1 rellena
	ret			;0db1
L_0DB2:
	ld hl,01888h		;0db2
	ld bc,0d840h		;0db5
	ld a,001h		;0db8
	ld d,000h		;0dba
	call 08292h		;0dbc   ; -> carg1 rellena
	ret			;0dbf
L_0DC0:
	call L_0DF7		;0dc0
	call L_0DFE		;0dc3
	ld hl,02808h		;0dc6
	ld de,0d000h		;0dc9
	ld a,01ch		;0dcc
	call 08d09h		;0dce   ; -> carg1 rle_caja
	call L_0DF7		;0dd1
	inc a			;0dd4
	call L_0DFE		;0dd5
	ld hl,04830h		;0dd8
	ld de,0d000h		;0ddb
	ld a,020h		;0dde
	call 08d09h		;0de0   ; -> carg1 rle_caja
	call L_0DF7		;0de3
	add a,002h		;0de6
	call L_0DFE		;0de8
	ld hl,04858h		;0deb
	ld de,0d000h		;0dee
	ld a,020h		;0df1
	call 08d09h		;0df3   ; -> carg1 rle_caja
	ret			;0df6
L_0DF7:
	ld a,(0c039h)		;0df7
	ld b,a			;0dfa
	add a,a			;0dfb
	add a,b			;0dfc
	ret			;0dfd
L_0DFE:
	ld hl,00e10h		;0dfe
	call 08074h		;0e01   ; -> carg1 suma_hl
	ld a,(hl)			;0e04
	ld hl,00070h		;0e05
	call 08074h		;0e08   ; -> carg1 suma_hl
	ex de,hl			;0e0b
	call 08996h		;0e0c   ; -> carg1 lee_d000_2
	ret			;0e0f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0e10..0x0e40  (48 bytes)
DATA_0E10:
	defb 000h,001h,003h,005h,006h,007h,009h,00ah,00bh,00dh,00eh,010h,011h,012h,013h,014h	; 0e10  ................
	defb 015h,016h,017h,018h,019h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,024h,025h,026h	; 0e20  .......... !"$%&
	defb 027h,029h,02ah,02ch,02dh,02eh,02fh,030h,031h,033h,035h,036h,038h,039h,03ah,03bh	; 0e30  ')*,-./0135689:.

; ======================================================================
; CODIGO 0x0e40..0x0e47  (7 bytes)
; ======================================================================


L_0E40:
	ld hl,00e47h		;0e40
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


L_0E75:
	call L_0DB2		;0e75
	call L_0EF7		;0e78
	ld hl,00eb5h		;0e7b
	call L_1332		;0e7e
	ld a,(0c039h)		;0e81
	ld hl,01021h		;0e84
	call 0806bh		;0e87   ; -> carg1 palabra_tabla
	ld de,07018h		;0e8a
	ld bc,000ffh		;0e8d
	call L_1341		;0e90
	inc hl			;0e93
	ld de,03890h		;0e94
	ld bc,000ffh		;0e97
	call L_1341		;0e9a
	inc hl			;0e9d
	ld de,000d4h		;0e9e
	ld bc,00000h		;0ea1
	call L_1341		;0ea4
	inc hl			;0ea7
	ld de,090a0h		;0ea8
	ld bc,000ffh		;0eab
	call L_1341		;0eae
	call L_11B6		;0eb1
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


L_0EF7:
	ld ix,00f24h		;0ef7
	ld b,008h		;0efb
L_0EFD:
	push bc			;0efd
	push ix		;0efe
	ld l,(ix+000h)		;0f00
	ld h,(ix+001h)		;0f03
	ld b,(ix+002h)		;0f06
	ld c,(ix+003h)		;0f09
	ld a,(ix+004h)		;0f0c
	call L_0F1D		;0f0f
	pop ix		;0f12
	ld bc,00005h		;0f14
	add ix,bc		;0f17
	pop bc			;0f19
	djnz L_0EFD		;0f1a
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


L_11B6:
	call L_1203		;11b6
	ld a,(0d000h)		;11b9
	ld de,090ach		;11bc
	call L_11D5		;11bf
	ld a,(0d001h)		;11c2
	ld de,0b0ach		;11c5
	call L_11D5		;11c8
	ld a,(0d002h)		;11cb
	ld de,0d0ach		;11ce
	call L_11D5		;11d1
	ret			;11d4
L_11D5:
	add a,a			;11d5
	add a,a			;11d6
	add a,05fh		;11d7
	ld b,a			;11d9
	call L_11F7		;11da
	ld a,d			;11dd
	add a,008h		;11de
	ld d,a			;11e0
	call L_11F7		;11e1
	ld a,d			;11e4
	sub 008h		;11e5
	ld d,a			;11e7
	ld a,e			;11e8
	add a,008h		;11e9
	ld e,a			;11eb
	call L_11F7		;11ec
	ld d,a			;11ef
	add a,008h		;11f0
	ld d,a			;11f2
	call L_11F7		;11f3
	ret			;11f6
L_11F7:
	push bc			;11f7
	push de			;11f8
	ld a,b			;11f9
	ld b,000h		;11fa
	call L_1359		;11fc
	pop de			;11ff
	pop bc			;1200
	inc b			;1201
	ret			;1202
L_1203:
	ld a,(0c003h)		;1203
	and 01fh		;1206
	ld hl,01221h		;1208
	call 08074h		;120b   ; -> carg1 suma_hl
	ld a,(hl)			;120e
	ld b,a			;120f
	add a,a			;1210
	add a,b			;1211
	ld hl,01241h		;1212
	call 08074h		;1215   ; -> carg1 suma_hl
	ld de,0d000h		;1218
	ld bc,00003h		;121b
	ldir		;121e
	ret			;1220

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1221..0x1269  (72 bytes)
DATA_1221:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h	; 1221  ................
	defb 002h,002h,002h,002h,001h,001h,001h,001h,003h,003h,003h,004h,005h,005h,008h,008h	; 1231  ................
	defb 000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,000h,000h,000h,001h,002h,000h	; 1241  ................
	defb 003h,002h,001h,002h,002h,001h,002h,003h,003h,001h,002h,003h,002h,000h,016h,003h	; 1251  ................
	defb 0cdh,098h,012h,016h,002h,0cdh,098h,012h	; 1261  ........

; ======================================================================
; CODIGO 0x1269..0x1298  (47 bytes)
; ======================================================================


L_1269:
	ld d,001h		;1269
	call L_128C		;126b
	ld d,000h		;126e
	call L_128C		;1270
	call L_12A4		;1273
	call L_12C4		;1276
	xor a			;1279
	ld hl,0c022h		;127a
	ld (hl),a			;127d
	inc hl			;127e
	ld (hl),a			;127f
	ld b,000h		;1280
	ld c,017h		;1282
	call 08c6bh		;1284   ; -> carg1 escribe_reg
	xor a			;1287
	ld (0faf6h),a		;1288
	ret			;128b
L_128C:
	ld hl,00000h		;128c
	ld bc,000d4h		;128f
	ld a,000h		;1292
	call 08292h		;1294   ; -> carg1 rellena
	ret			;1297

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1298..0x12a4  (12 bytes)
DATA_1298:
	defb 021h,000h,000h,001h,000h,000h,03eh,000h,0cdh,092h,082h,0c9h	; 1298  !.....>.....

; ======================================================================
; CODIGO 0x12a4..0x12cb  (39 bytes)
; ======================================================================


L_12A4:
	ld hl,0c780h		;12a4
	ld b,020h		;12a7
	ld a,0e0h		;12a9
L_12AB:
	ld (hl),a			;12ab
	inc hl			;12ac
	inc hl			;12ad
	inc hl			;12ae
	inc hl			;12af
	djnz L_12AB		;12b0
	ret			;12b2
L_12B3:
	call L_12A4		;12b3
	ld hl,00c84h		;12b6
	ld bc,0f048h		;12b9
	ld a,022h		;12bc
	ld d,000h		;12be
	call 08292h		;12c0   ; -> carg1 rellena
	ret			;12c3
L_12C4:
	ld hl,012cbh		;12c4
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


L_12FC:
	ld hl,01303h		;12fc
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


L_1332:
	ld c,0ffh		;1332
	jr $+7		;1334

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1336..0x133a  (4 bytes)
DATA_1336:
	defb 00eh,000h,018h,001h	; 1336

; ======================================================================
; CODIGO 0x133a..0x13bc  (130 bytes)
; ======================================================================


L_133A:
	inc hl			;133a
L_133B:
	ld d,(hl)			;133b
	inc hl			;133c
	ld e,(hl)			;133d
	inc hl			;133e
	ld b,(hl)			;133f
	inc hl			;1340
L_1341:
	ld a,(hl)			;1341
	inc a			;1342
	ret z			;1343
	inc a			;1344
	jr z,L_133A		;1345
	ld a,(hl)			;1347
	inc hl			;1348
	cp 030h		;1349
	jr c,L_134F		;134b
	sub 020h		;134d
L_134F:
	and c			;134f
	call L_136F		;1350
	ld a,d			;1353
	add a,008h		;1354
	ld d,a			;1356
	jr L_1341		;1357
L_1359:
	push bc			;1359
	push hl			;135a
	push de			;135b
	push bc			;135c
	call 084ffh		;135d   ; -> carg1 en_fuente
	ld bc,00808h		;1360
	pop af			;1363
	add a,a			;1364
	add a,a			;1365
	or 001h		;1366
	call 082ceh		;1368   ; -> carg1 copia
	pop de			;136b
	pop hl			;136c
	pop bc			;136d
	ret			;136e
L_136F:
	push bc			;136f
	push hl			;1370
	push de			;1371
	push bc			;1372
	call 084ffh		;1373   ; -> carg1 en_fuente
	ld bc,00808h		;1376
	pop af			;1379
	rlca			;137a
	rlca			;137b
	rlca			;137c
	rlca			;137d
	or 048h		;137e
	call 083a5h		;1380   ; -> carg1 copia_logica
	pop de			;1383
	pop hl			;1384
	pop bc			;1385
	ret			;1386
L_1387:
	ld de,07600h		;1387
	ld hl,0c780h		;138a
	ld bc,00080h		;138d
	call 08bdeh		;1390   ; -> carg1 ldirvm
	ret			;1393
L_1394:
	call 08d56h		;1394   ; -> carg1 fuente_15
	ld a,001h		;1397
	ld (0faf6h),a		;1399
	ld hl,013bch		;139c
	ld de,0e0dch		;139f
	ld c,00fh		;13a2
	ld b,002h		;13a4
	call 083f1h		;13a6   ; -> carg1 pinta_letras
	ld c,002h		;13a9
	ld b,001h		;13ab
	call 083f1h		;13ad   ; -> carg1 pinta_letras
	ld hl,013ffh		;13b0
	ld de,0f200h		;13b3
	ld b,013h		;13b6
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


L_13D4:
	ld hl,0c305h		;13d4
	ld a,(0c007h)		;13d7
	ld (0c304h),a		;13da
	and 00fh		;13dd
	jr z,L_13E4		;13df
	xor a			;13e1
	ld (hl),a			;13e2
	ret			;13e3
L_13E4:
	inc (hl)			;13e4
	ld a,(hl)			;13e5
	and 00fh		;13e6
	ret nz			;13e8
	ld a,(0c304h)		;13e9
	ld b,a			;13ec
	ld a,(0c008h)		;13ed
	and 00fh		;13f0
	or b			;13f2
	ld (0c304h),a		;13f3
	ret			;13f6
L_13F7:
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


L_167F:
	xor a			;167f
	ld (0faf6h),a		;1680
	call L_1735		;1683
	call L_169C		;1686
	call L_16B6		;1689
	call L_16CD		;168c
	call L_16E4		;168f
	call L_16FB		;1692
	call L_16A9		;1695
	call L_1712		;1698
	ret			;169b
L_169C:
	ld hl,01adbh		;169c
	ld de,07800h		;169f
	ld bc,00020h		;16a2
	call 08bdeh		;16a5   ; -> carg1 ldirvm
	ret			;16a8
L_16A9:
	ld hl,01afbh		;16a9
	ld de,07f80h		;16ac
	ld bc,00020h		;16af
	call 08bdeh		;16b2   ; -> carg1 ldirvm
	ret			;16b5
L_16B6:
	ld hl,01729h		;16b6
	ld de,0c780h		;16b9
	ld bc,00004h		;16bc
	ldir		;16bf
	ld hl,07400h		;16c1
	ld bc,00010h		;16c4
	ld a,00fh		;16c7
	call 08bf1h		;16c9   ; -> carg1 rellena_vram
	ret			;16cc
L_16CD:
	ld hl,0172dh		;16cd
	ld de,0c788h		;16d0
	ld bc,00004h		;16d3
	ldir		;16d6
	ld hl,07420h		;16d8
	ld bc,00010h		;16db
	ld a,00ch		;16de
	call 08bf1h		;16e0   ; -> carg1 rellena_vram
	ret			;16e3
L_16E4:
	ld hl,0172dh		;16e4
	ld de,0c78ch		;16e7
	ld bc,00004h		;16ea
	ldir		;16ed
	ld hl,07430h		;16ef
	ld bc,00010h		;16f2
	ld a,00ch		;16f5
	call 08bf1h		;16f7   ; -> carg1 rellena_vram
	ret			;16fa
L_16FB:
	ld hl,0172dh		;16fb
	ld de,0c790h		;16fe
	ld bc,00004h		;1701
	ldir		;1704
	ld hl,07440h		;1706
	ld bc,00010h		;1709
	ld a,00ah		;170c
	call 08bf1h		;170e   ; -> carg1 rellena_vram
	ret			;1711
L_1712:
	ld hl,01731h		;1712
	ld de,0c7fch		;1715
	ld bc,00004h		;1718
	ldir		;171b
	ld hl,075f0h		;171d
	ld bc,00010h		;1720
	ld a,00ah		;1723
	call 08bf1h		;1725   ; -> carg1 rellena_vram
	ret			;1728

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1729..0x1735  (12 bytes)
DATA_1729:
	defb 0e0h,000h,000h,000h,0e0h,000h,000h,000h,0e0h,000h,0f0h,000h	; 1729  ............

; ======================================================================
; CODIGO 0x1735..0x1758  (35 bytes)
; ======================================================================


L_1735:
	ld hl,0175ch		;1735
	ld de,07820h		;1738
	ld bc,00020h		;173b
	call 08bdeh		;173e   ; -> carg1 ldirvm
	ld hl,07410h		;1741
	ld bc,00010h		;1744
	ld a,003h		;1747
	call 08bf1h		;1749   ; -> carg1 rellena_vram
	ld hl,01758h		;174c
	ld de,0c784h		;174f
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


L_177C:
	ld hl,0183bh		;177c
	ld de,07900h		;177f
	ld bc,00040h		;1782
	call 08bdeh		;1785   ; -> carg1 ldirvm
	ld hl,07570h		;1788
	ld bc,00050h		;178b
	ld a,04ah		;178e
	call 08bf1h		;1790   ; -> carg1 rellena_vram
	ld hl,0179fh		;1793
	ld de,0c7dch		;1796
	ld bc,00014h		;1799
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


L_17B3:
	ld hl,0195bh		;17b3
	ld de,07900h		;17b6
	ld bc,00180h		;17b9
	call 08bdeh		;17bc   ; -> carg1 ldirvm
	ld hl,07570h		;17bf
	ld bc,00020h		;17c2
	ld a,040h		;17c5
	call 08bf1h		;17c7   ; -> carg1 rellena_vram
	ld hl,07590h		;17ca
	ld bc,00060h		;17cd
	ld a,04ah		;17d0
	call 08bf1h		;17d2   ; -> carg1 rellena_vram
	ld hl,017e1h		;17d5
	ld de,0c7dch		;17d8
	ld bc,00020h		;17db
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


L_1801:
	ld hl,0187bh		;1801
	ld de,07840h		;1804
	ld bc,000c0h		;1807
	call 08bdeh		;180a   ; -> carg1 ldirvm
	ld hl,07450h		;180d
	ld bc,00120h		;1810
	ld a,00ah		;1813
	call 08bf1h		;1815   ; -> carg1 rellena_vram
	ld hl,0193bh		;1818
	ld de,07fc0h		;181b
	ld bc,00020h		;181e
	call 08bdeh		;1821   ; -> carg1 ldirvm
	ret			;1824
L_1825:
	ld hl,07fe0h		;1825
	ld bc,00020h		;1828
	ld a,000h		;182b
	call 08bf1h		;182d   ; -> carg1 rellena_vram
	ret			;1830
L_1831:
	call L_167F		;1831
	call L_1825		;1834
	call L_1801		;1837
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


L_1B1B:
	xor a			;1b1b
	ld b,010h		;1b1c
	ld hl,01b58h		;1b1e
L_1B21:
	push af			;1b21
	push bc			;1b22
	push hl			;1b23
	push hl			;1b24
	add a,a			;1b25
	ld hl,00450h		;1b26
	call 08074h		;1b29   ; -> carg1 suma_hl
	ex de,hl			;1b2c
	call 08996h		;1b2d   ; -> carg1 lee_d000_2
	ld hl,08000h		;1b30
	ld de,0d000h		;1b33
	ld a,040h		;1b36
	call L_1B8E		;1b38
	pop hl			;1b3b
	ld e,(hl)			;1b3c
	inc hl			;1b3d
	ld d,(hl)			;1b3e
	inc hl			;1b3f
	ld a,(hl)			;1b40
	add a,a			;1b41
	add a,a			;1b42
	or 001h		;1b43
	ld hl,00000h		;1b45
	ld bc,04830h		;1b48
	call 082ceh		;1b4b   ; -> carg1 copia
	pop hl			;1b4e
	pop bc			;1b4f
	pop af			;1b50
	inc hl			;1b51
	inc hl			;1b52
	inc hl			;1b53
	inc a			;1b54
	djnz L_1B21		;1b55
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


L_1B88:
	ex de,hl			;1b88
	ld e,(hl)			;1b89
	inc hl			;1b8a
	ld d,(hl)			;1b8b
	inc hl			;1b8c
	ex de,hl			;1b8d
L_1B8E:
	ex af,af'			;1b8e
	call 08c27h		;1b8f   ; -> carg1 dir_vram
	exx			;1b92
	ld a,(0c02fh)		;1b93
	ld c,a			;1b96
	exx			;1b97
	ex af,af'			;1b98
	ld c,a			;1b99
	ex af,af'			;1b9a
L_1B9B:
	ld a,(de)			;1b9b
	and a			;1b9c
	ret z			;1b9d
	inc de			;1b9e
	ld b,a			;1b9f
	and 07fh		;1ba0
	cp b			;1ba2
	jr z,L_1BBA		;1ba3
	and a			;1ba5
	jr z,L_1BCD		;1ba6
	ld b,a			;1ba8
L_1BA9:
	call L_1BD0		;1ba9
	exx			;1bac
	call L_1BE3		;1bad
	out (c),a		;1bb0
	exx			;1bb2
	call L_1BD3		;1bb3
	djnz L_1BA9		;1bb6
	jr L_1B9B		;1bb8
L_1BBA:
	call L_1BD0		;1bba
	exx			;1bbd
	call L_1BE3		;1bbe
	exx			;1bc1
L_1BC2:
	exx			;1bc2
	out (c),a		;1bc3
	exx			;1bc5
	call L_1BD3		;1bc6
	djnz L_1BC2		;1bc9
	jr L_1B9B		;1bcb
L_1BCD:
	ex af,af'			;1bcd
	jr L_1B88		;1bce
L_1BD0:
	ld a,(de)			;1bd0
	inc de			;1bd1
	ret			;1bd2
L_1BD3:
	dec c			;1bd3
	ret nz			;1bd4
	ld c,a			;1bd5
	ld a,080h		;1bd6
	call 08074h		;1bd8   ; -> carg1 suma_hl
	call 08c27h		;1bdb   ; -> carg1 dir_vram
	ld a,c			;1bde
	ex af,af'			;1bdf
	ld c,a			;1be0
	ex af,af'			;1be1
	ret			;1be2
L_1BE3:
	ld b,a			;1be3
	rra			;1be4
	rra			;1be5
	rra			;1be6
	rra			;1be7
	and 00fh		;1be8
	call L_1BFC		;1bea
	add a,a			;1bed
	add a,a			;1bee
	add a,a			;1bef
	add a,a			;1bf0
	push af			;1bf1
	ld a,b			;1bf2
	and 00fh		;1bf3
	call L_1BFC		;1bf5
	ld b,a			;1bf8
	pop af			;1bf9
	or b			;1bfa
	ret			;1bfb
L_1BFC:
	cp 007h		;1bfc
	jr nz,L_1C01		;1bfe
	inc a			;1c00
L_1C01:
	cp 00fh		;1c01
	jr nz,L_1C07		;1c03
	ld a,001h		;1c05
L_1C07:
	cp 00bh		;1c07
	jr nz,L_1C0D		;1c09
	ld a,00fh		;1c0b
L_1C0D:
	ret			;1c0d
L_1C0E:
	ld a,(0c301h)		;1c0e
	call 0807eh		;1c11   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1c14..0x1c20  (12 bytes)
DATA_1C14:
	defb 020h,01ch,02bh,01ch,061h,01ch,064h,01ch,0aah,01ch,0b7h,01ch	; 1c14   .+.a.d.....

; ======================================================================
; CODIGO 0x1c20..0x1c51  (49 bytes)
; ======================================================================


L_1C20:
	xor a			;1c20
	ld (0c310h),a		;1c21
	ld a,085h		;1c24
	call 09003h		;1c26   ; -> son1 entrada_pide
	jr L_1C4C		;1c29
L_1C2B:
	call 0811fh		;1c2b   ; -> carg1 apaga_pantalla
	xor a			;1c2e
	ld (0c340h),a		;1c2f
	call L_1F0D		;1c32
	call L_07B3		;1c35
	ld hl,01ceah		;1c38
	call 08198h		;1c3b   ; -> carg1 paleta_lista
	call L_1CD3		;1c3e
	call L_1CD6		;1c41
	call 08112h		;1c44   ; -> carg1 enciende_pantalla
	ld a,086h		;1c47
	call 09003h		;1c49   ; -> son1 entrada_pide
L_1C4C:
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


L_1C61:
	jp L_1C4C		;1c61
L_1C64:
	ld a,(0c007h)		;1c64
	and 030h		;1c67
	jr nz,L_1C80		;1c69
	ld a,(0c340h)		;1c6b
	call L_3656		;1c6e
	ld hl,0c340h		;1c71
	cp (hl)			;1c74
	ret z			;1c75
	ld (hl),a			;1c76
	ld a,010h		;1c77
	call 09003h		;1c79   ; -> son1 entrada_pide
	call L_1F0D		;1c7c
	ret			;1c7f
L_1C80:
	ld a,(0c340h)		;1c80
	cp 002h		;1c83
	jr z,L_1CCD		;1c85
	ld a,012h		;1c87
	call 09003h		;1c89   ; -> son1 entrada_pide
	ld a,(0c340h)		;1c8c
	and a			;1c8f
	jr z,L_1C9E		;1c90
	ld hl,0c339h		;1c92
	ld a,(hl)			;1c95
	inc a			;1c96
	and 003h		;1c97
	ld (hl),a			;1c99
	call L_1CD3		;1c9a
	ret			;1c9d
L_1C9E:
	ld hl,0c33ah		;1c9e
	ld a,(hl)			;1ca1
	inc a			;1ca2
	and 003h		;1ca3
	ld (hl),a			;1ca5
	call L_1CD6		;1ca6
	ret			;1ca9
L_1CAA:
	ld a,011h		;1caa
	call 09003h		;1cac   ; -> son1 entrada_pide
	ld a,03ch		;1caf
	ld (0c308h),a		;1cb1
	jp L_1C4C		;1cb4
L_1CB7:
	call L_1F20		;1cb7
	ld a,(0c003h)		;1cba
	bit 2,a		;1cbd
	call nz,L_1F0D		;1cbf
	ld hl,0c308h		;1cc2
	dec (hl)			;1cc5
	ret nz			;1cc6
	ld a,001h		;1cc7
	ld (0c310h),a		;1cc9
	ret			;1ccc
L_1CCD:
	ld a,004h		;1ccd
	ld (0c301h),a		;1ccf
	ret			;1cd2
L_1CD3:
	call L_1F26		;1cd3
L_1CD6:
	ld a,(0c33ah)		;1cd6
	ld b,a			;1cd9
	ld a,(0c339h)		;1cda
	add a,a			;1cdd
	add a,a			;1cde
	add a,b			;1cdf
	ld hl,01cfdh		;1ce0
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


L_1F0D:
	ld a,(0c340h)		;1f0d
	ld hl,01f1ah		;1f10
	call 0806bh		;1f13   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;1f16
	ret			;1f19

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1f1a..0x1f20  (6 bytes)
DATA_1F1A:
	defb 098h,090h,0a8h,090h,0b8h,090h	; 1f1a

; ======================================================================
; CODIGO 0x1f20..0x1f67  (71 bytes)
; ======================================================================


L_1F20:
	ld hl,0c780h		;1f20
	ld (hl),0e0h		;1f23
	ret			;1f25
L_1F26:
	ld a,(0c339h)		;1f26
	add a,a			;1f29
	add a,a			;1f2a
	add a,a			;1f2b
	add a,a			;1f2c
	add a,a			;1f2d
	or 03fh		;1f2e
	ld b,a			;1f30
	ld a,(0c339h)		;1f31
	and 001h		;1f34
	ld l,000h		;1f36
	jr z,L_1F3C		;1f38
	ld l,0e0h		;1f3a
L_1F3C:
	ld h,000h		;1f3c
	di			;1f3e
	ld a,(0c02fh)		;1f3f
	ld c,a			;1f42
	inc c			;1f43
	ld a,b			;1f44
	out (c),a		;1f45
	ld a,082h		;1f47
	out (c),a		;1f49
	ld a,007h		;1f4b
	out (c),a		;1f4d
	ld a,099h		;1f4f
	out (c),a		;1f51
	out (c),l		;1f53
	ld a,09ah		;1f55
	out (c),a		;1f57
	nop			;1f59
	out (c),h		;1f5a
	inc a			;1f5c
	out (c),a		;1f5d
	di			;1f5f
	ret			;1f60
L_1F61:
	ld a,(0c301h)		;1f61
	call 0807eh		;1f64   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1f67..0x1f79  (18 bytes)
DATA_1F67:
	defb 079h,01fh,0a4h,01fh,0b3h,01fh,0e1h,01fh,026h,020h,037h,020h,045h,020h,050h,020h	; 1f67  y.......& 7 E P
	defb 06eh,020h	; 1f77

; ======================================================================
; CODIGO 0x1f79..0x1fa0  (39 bytes)
; ======================================================================


L_1F79:
	xor a			;1f79
	ld (0c310h),a		;1f7a
	call 0811fh		;1f7d   ; -> carg1 apaga_pantalla
	call L_1269		;1f80
	call 08112h		;1f83   ; -> carg1 enciende_pantalla
	ld a,(0c339h)		;1f86
	ld hl,01fa0h		;1f89
	call 08074h		;1f8c   ; -> carg1 suma_hl
	ld a,(hl)			;1f8f
	ld (0c351h),a		;1f90
	xor a			;1f93
	ld (0c33dh),a		;1f94
	ld (0c33eh),a		;1f97
	ld (0c31fh),a		;1f9a
	jp L_1FDC		;1f9d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1fa0..0x1fa4  (4 bytes)
DATA_1FA0:
	defb 001h,000h,001h,000h	; 1fa0

; ======================================================================
; CODIGO 0x1fa4..0x2105  (353 bytes)
; ======================================================================


L_1FA4:
	call 08b4ah		;1fa4   ; -> carg1 modo_intro
	ld a,001h		;1fa7
	ld (0faf6h),a		;1fa9
	ld a,085h		;1fac
	call 09003h		;1fae   ; -> son1 entrada_pide
	jr L_1FDC		;1fb1
L_1FB3:
	call 0811fh		;1fb3   ; -> carg1 apaga_pantalla
	call L_12FC		;1fb6
	call L_0635		;1fb9
	call L_0655		;1fbc
	call L_2143		;1fbf
	call L_1831		;1fc2
	call L_21DD		;1fc5
	call L_21FE		;1fc8
	call L_22BA		;1fcb
	call L_22F2		;1fce
	call L_21A5		;1fd1
	call 08112h		;1fd4   ; -> carg1 enciende_pantalla
	ld a,086h		;1fd7
	call 09003h		;1fd9   ; -> son1 entrada_pide
L_1FDC:
	ld hl,0c301h		;1fdc
	inc (hl)			;1fdf
	ret			;1fe0
L_1FE1:
	ld a,(0c007h)		;1fe1
	and 030h		;1fe4
	jp nz,L_2085		;1fe6
	ld a,(0c33dh)		;1fe9
	call L_3604		;1fec
L_1FEF:
	ld (0d000h),a		;1fef
	and a			;1ff2
	jp p,L_1FFA		;1ff3
	ld a,006h		;1ff6
	jr L_1FFF		;1ff8
L_1FFA:
	cp 007h		;1ffa
	jr c,L_1FFF		;1ffc
	xor a			;1ffe
L_1FFF:
	ld hl,0c33dh		;1fff
	cp (hl)			;2002
	ret z			;2003
	ld (hl),a			;2004
	call L_201F		;2005
	call L_20C2		;2008
	call L_21DD		;200b
	call L_22F6		;200e
	ld a,010h		;2011
	call 09003h		;2013   ; -> son1 entrada_pide
	call L_22AC		;2016
	ld a,004h		;2019
	ld (0c301h),a		;201b
	ret			;201e
L_201F:
	cp 006h		;201f
	ret z			;2021
	ld (0c33eh),a		;2022
	ret			;2025
L_2026:
	call L_22C1		;2026
	ld a,(0c311h)		;2029
	and a			;202c
	ret z			;202d
	call L_21FE		;202e
	ld a,003h		;2031
	ld (0c301h),a		;2033
	ret			;2036
L_2037:
	call L_2557		;2037
	ld a,(0c311h)		;203a
	and a			;203d
	ret z			;203e
	ld a,006h		;203f
	ld (0c301h),a		;2041
	ret			;2044
L_2045:
	ld a,003h		;2045
	ld (0c301h),a		;2047
	ld a,(0c33dh)		;204a
	inc a			;204d
	jr L_1FEF		;204e
L_2050:
	call L_21F8		;2050
	ld a,(0c003h)		;2053
	bit 2,a		;2056
	call nz,L_21DD		;2058
	call L_216D		;205b
	ld a,(0c311h)		;205e
	and a			;2061
	ret z			;2062
	call L_21FE		;2063
	ld a,03ch		;2066
	ld (0c306h),a		;2068
	jp L_1FDC		;206b
L_206E:
	ld hl,0c306h		;206e
	dec (hl)			;2071
	ret nz			;2072
	call L_210C		;2073
	call L_29FD		;2076
	call 0811fh		;2079   ; -> carg1 apaga_pantalla
	call 08d56h		;207c   ; -> carg1 fuente_15
	ld a,001h		;207f
	ld (0c310h),a		;2081
	ret			;2084
L_2085:
	ld a,(0c33dh)		;2085
	cp 006h		;2088
	jr z,L_20B1		;208a
	ld a,012h		;208c
	call 09003h		;208e   ; -> son1 entrada_pide
	ld a,005h		;2091
	ld (0c301h),a		;2093
	xor a			;2096
	ld (0c302h),a		;2097
	ld a,(0c33dh)		;209a
	ld b,a			;209d
	ld hl,0c047h		;209e
	or (hl)			;20a1
	jr nz,L_20AC		;20a2
	ld a,(0c039h)		;20a4
	and a			;20a7
	jr z,L_20AC		;20a8
	ld b,006h		;20aa
L_20AC:
	ld a,b			;20ac
	ld (0c303h),a		;20ad
	ret			;20b0
L_20B1:
	ld a,011h		;20b1
	call 09003h		;20b3   ; -> son1 entrada_pide
	call L_22AC		;20b6
	call L_2153		;20b9
	ld a,007h		;20bc
	ld (0c301h),a		;20be
	ret			;20c1
L_20C2:
	ld a,(0c31fh)		;20c2
	ld b,a			;20c5
	ld a,(0c33dh)		;20c6
	cp 006h		;20c9
	jr z,L_20F9		;20cb
	ld (0c31fh),a		;20cd
	sub b			;20d0
	cp 001h		;20d1
	jr z,L_20E5		;20d3
	cp 0fbh		;20d5
	jr z,L_20E5		;20d7
	cp 0ffh		;20d9
	jr z,L_20E1		;20db
	cp 005h		;20dd
	jr nz,L_20FF		;20df
L_20E1:
	ld c,002h		;20e1
	jr L_20E7		;20e3
L_20E5:
	ld c,0feh		;20e5
L_20E7:
	ld hl,02105h		;20e7
	ld a,(0c33dh)		;20ea
	call 08074h		;20ed   ; -> carg1 suma_hl
	ld a,(hl)			;20f0
L_20F1:
	ld (0c31dh),a		;20f1
	ld a,c			;20f4
	ld (0c31ch),a		;20f5
	ret			;20f8
L_20F9:
	ld a,005h		;20f9
	ld c,000h		;20fb
	jr L_20F1		;20fd
L_20FF:
	ld a,001h		;20ff
	ld c,000h		;2101
	jr L_20F1		;2103

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2105..0x210c  (7 bytes)
DATA_2105:
	defb 000h,0d6h,0ach,080h,056h,02ch,000h	; 2105

; ======================================================================
; CODIGO 0x210c..0x2177  (107 bytes)
; ======================================================================


L_210C:
	ld de,(0c02eh)		;210c
	inc d			;2110
	inc e			;2111
	ld c,d			;2112
	di			;2113
	ld a,(0f3dfh)		;2114
	res 4,a		;2117
	out (c),a		;2119
	ld (0f3dfh),a		;211b
	ld a,080h		;211e
	out (c),a		;2120
	ld a,01fh		;2122
	out (c),a		;2124
	ld a,082h		;2126
	out (c),a		;2128
	ld a,002h		;212a
	out (c),a		;212c
	ld a,099h		;212e
	out (c),a		;2130
	call 0877eh		;2132   ; -> carg1 scroll_a_0
	ld hl,00000h		;2135
	ld (0c022h),hl		;2138
	ld hl,08673h		;213b
	ld (0c016h),hl		;213e
	ei			;2141
	ret			;2142
L_2143:
	ld a,(0c350h)		;2143
	ld hl,02177h		;2146
	call 0806bh		;2149   ; -> carg1 palabra_tabla
	push hl			;214c
	pop ix		;214d
	call L_35D9		;214f
	ret			;2152
L_2153:
	ld hl,0218bh		;2153
	ld a,(0c33eh)		;2156
	and a			;2159
	jr z,L_215F		;215a
	ld hl,02194h		;215c
L_215F:
	ld (0c330h),hl		;215f
	nop			;2162
	ld a,009h		;2163
	ld (0c333h),a		;2165
	xor a			;2168
	ld (0c332h),a		;2169
	ret			;216c
L_216D:
	call L_34EF		;216d
	ld a,(0c312h)		;2170
	ld (0c311h),a		;2173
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


L_21DD:
	ld a,(0c33dh)		;21dd
	ld hl,021eah		;21e0
	call 0806bh		;21e3   ; -> carg1 palabra_tabla
	ld (0c788h),hl		;21e6
	ret			;21e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21ea..0x21f8  (14 bytes)
DATA_21EA:
	defb 078h,012h,080h,012h,088h,012h,090h,012h,098h,012h,0a0h,012h,0b0h,012h	; 21ea  x.............

; ======================================================================
; CODIGO 0x21f8..0x2210  (24 bytes)
; ======================================================================


L_21F8:
	ld hl,0c788h		;21f8
	ld (hl),0e0h		;21fb
	ret			;21fd
L_21FE:
	ld a,(0c33eh)		;21fe
	ld hl,02210h		;2201
	call 0806bh		;2204   ; -> carg1 palabra_tabla
	ld de,0c794h		;2207
	ld bc,00048h		;220a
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


L_22AC:
	ld hl,0c794h		;22ac
	ld b,048h		;22af
L_22B1:
	ld (hl),0e0h		;22b1
	inc hl			;22b3
	inc hl			;22b4
	inc hl			;22b5
	inc hl			;22b6
	djnz L_22B1		;22b7
	ret			;22b9
L_22BA:
	ld hl,00000h		;22ba
	ld (0c022h),hl		;22bd
	ret			;22c0
L_22C1:
	ld a,(0c31ch)		;22c1
	and a			;22c4
	jr z,L_22CE		;22c5
	call L_22DF		;22c7
	jr nz,L_22D4		;22ca
	jr L_22D9		;22cc
L_22CE:
	ld hl,0c31dh		;22ce
	dec (hl)			;22d1
	jr z,L_22D9		;22d2
L_22D4:
	xor a			;22d4
	ld (0c311h),a		;22d5
	ret			;22d8
L_22D9:
	ld a,001h		;22d9
	ld (0c311h),a		;22db
	ret			;22de
L_22DF:
	xor a			;22df
	ld (0c022h),a		;22e0
	ld a,(0c023h)		;22e3
	ld hl,0c31ch		;22e6
	add a,(hl)			;22e9
	ld (0c023h),a		;22ea
	ld hl,0c31dh		;22ed
	cp (hl)			;22f0
	ret			;22f1
L_22F2:
	call L_2308		;22f2
	ret			;22f5
L_22F6:
	call L_22FD		;22f6
	call L_2308		;22f9
	ret			;22fc
L_22FD:
	ld a,(0c31eh)		;22fd
	ld hl,02332h		;2300
	call 0806bh		;2303   ; -> carg1 palabra_tabla
	jr L_2322		;2306
L_2308:
	ld a,(0c33dh)		;2308
	ld (0c31eh),a		;230b
	ld hl,02332h		;230e
	call 0806bh		;2311   ; -> carg1 palabra_tabla
	ld b,(hl)			;2314
	inc hl			;2315
	ld a,b			;2316
	and a			;2317
	ret z			;2318
L_2319:
	call L_24AF		;2319
	call L_24B6		;231c
	djnz L_2319		;231f
	ret			;2321
L_2322:
	ld b,(hl)			;2322
	inc hl			;2323
	ld a,b			;2324
	and a			;2325
	ret z			;2326
L_2327:
	call L_24AF		;2327
	add a,079h		;232a
	call L_24B6		;232c
	djnz L_2327		;232f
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


L_24AF:
	ld a,(hl)			;24af
	inc hl			;24b0
	ld e,(hl)			;24b1
	inc hl			;24b2
	ld d,(hl)			;24b3
	inc hl			;24b4
	ret			;24b5
L_24B6:
	push bc			;24b6
	push hl			;24b7
	push de			;24b8
	call L_24DA		;24b9
	ld bc,00808h		;24bc
	ld a,001h		;24bf
	call 082ceh		;24c1   ; -> carg1 copia
	pop de			;24c4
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


L_24DA:
	ld b,a			;24da
	and 01fh		;24db
	add a,a			;24dd
	add a,a			;24de
	add a,a			;24df
	ld h,a			;24e0
	ld a,b			;24e1
	and 0e0h		;24e2
	rrca			;24e4
	rrca			;24e5
	add a,0b0h		;24e6
	ld l,a			;24e8
	ret			;24e9
L_24EA:
	ld e,000h		;24ea
	and 00fh		;24ec
	ld d,a			;24ee
	ld a,b			;24ef
	rl b		;24f0
	jr nc,L_24F8		;24f2
	set 4,d		;24f4
	neg		;24f6
L_24F8:
	ld b,a			;24f8
	ld a,c			;24f9
	rl c		;24fa
	jr nc,L_2502		;24fc
	set 5,d		;24fe
	neg		;2500
L_2502:
	ld c,a			;2502
	ld a,b			;2503
	cp c			;2504
	jr z,L_250C		;2505
	jr c,L_250C		;2507
	ld a,d			;2509
	jr L_2512		;250a
L_250C:
	ld a,c			;250c
	ld c,b			;250d
	ld b,a			;250e
	ld a,d			;250f
	or 080h		;2510
L_2512:
	push af			;2512
	push bc			;2513
	push de			;2514
	call 081a6h		;2515   ; -> carg1 espera_vdp
	pop de			;2518
	ld a,(0c02fh)		;2519
	inc a			;251c
	ld c,a			;251d
	ld a,024h		;251e
	di			;2520
	out (c),a		;2521
	ld a,091h		;2523
	out (c),a		;2525
	inc c			;2527
	inc c			;2528
	out (c),h		;2529
	xor a			;252b
	out (c),a		;252c
	out (c),l		;252e
	out (c),e		;2530
	pop hl			;2532
	out (c),h		;2533
	xor a			;2535
	out (c),a		;2536
	out (c),l		;2538
	xor a			;253a
	out (c),a		;253b
	pop af			;253d
	ld d,a			;253e
	and 00fh		;253f
	out (c),a		;2541
	ld a,d			;2543
	and 0b0h		;2544
	rra			;2546
	rra			;2547
	bit 5,a		;2548
	jr z,L_254D		;254a
	inc a			;254c
L_254D:
	and 00dh		;254d
	out (c),a		;254f
	ld a,070h		;2551
	out (c),a		;2553
	ei			;2555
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


L_2579:
	xor a			;2579
	ld (0c311h),a		;257a
	ld ix,02a4bh		;257d
	call L_34DE		;2581
L_2584:
	ld hl,0c302h		;2584
	inc (hl)			;2587
	ret			;2588
L_2589:
	call L_34EF		;2589
	ld a,(0c312h)		;258c
	and a			;258f
	ret z			;2590
	call L_2848		;2591
	jr L_2584		;2594
L_2596:
	ld a,(0c007h)		;2596
	and 030h		;2599
	jr nz,L_25B5		;259b
	ld a,(0c350h)		;259d
	call L_362E		;25a0
	ld hl,0c350h		;25a3
	cp (hl)			;25a6
	ret z			;25a7
	ld (hl),a			;25a8
	call L_2143		;25a9
	call L_2848		;25ac
	ld a,010h		;25af
	call 09003h		;25b1   ; -> son1 entrada_pide
	ret			;25b4
L_25B5:
	ld a,012h		;25b5
	call 09003h		;25b7   ; -> son1 entrada_pide
	call L_3511		;25ba
	jr L_2584		;25bd
L_25BF:
	call L_3522		;25bf
	ld a,(0c312h)		;25c2
	and a			;25c5
	ret z			;25c6
	ld hl,0c303h		;25c7
	ld (hl),006h		;25ca
	xor a			;25cc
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


L_25DF:
	xor a			;25df
	ld (0c311h),a		;25e0
	call L_177C		;25e3
	ld ix,02a5ch		;25e6
	call L_34DE		;25ea
	jr $-105		;25ed
L_25EF:
	call L_34EF		;25ef
	ld a,(0c312h)		;25f2
	and a			;25f5
	ret z			;25f6
	call L_286A		;25f7
	call L_2859		;25fa
	jr $-121		;25fd
L_25FF:
	ld a,(0c007h)		;25ff
	and 030h		;2602
	jr nz,L_2636		;2604
	ld a,(0c381h)		;2606
	call L_362E		;2609
	ld hl,0c381h		;260c
	cp (hl)			;260f
	jr z,L_261D		;2610
	ld (hl),a			;2612
	ld a,010h		;2613
	call 09003h		;2615   ; -> son1 entrada_pide
	ld a,004h		;2618
	ld (0c353h),a		;261a
L_261D:
	call L_2859		;261d
	ld a,(0c353h)		;2620
	call L_368A		;2623
	ld hl,0c353h		;2626
	cp (hl)			;2629
	jr z,L_2632		;262a
	ld (hl),a			;262c
	ld a,010h		;262d
	call 09003h		;262f   ; -> son1 entrada_pide
L_2632:
	call L_286A		;2632
	ret			;2635
L_2636:
	ld a,012h		;2636
	call 09003h		;2638   ; -> son1 entrada_pide
	call L_3511		;263b
	call L_28B1		;263e
	jr $+97		;2641
L_2643:
	call L_3522		;2643
	ld a,(0c312h)		;2646
	and a			;2649
	ret z			;264a
	ld a,001h		;264b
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


L_265F:
	xor a			;265f
	ld (0c311h),a		;2660
	ld ix,02a6dh		;2663
	call L_34DE		;2667
	jr L_26A2		;266a
L_266C:
	call L_34EF		;266c
	ld a,(0c312h)		;266f
	and a			;2672
	ret z			;2673
	call L_28D2		;2674
	jp L_26A2		;2677
L_267A:
	ld a,(0c007h)		;267a
	and 030h		;267d
	jr nz,L_269A		;267f
	ld a,(0c355h)		;2681
	call L_3642		;2684
	ld hl,0c355h		;2687
	cp (hl)			;268a
	ret z			;268b
	ld (hl),a			;268c
	push af			;268d
	ld a,010h		;268e
	call 09003h		;2690   ; -> son1 entrada_pide
	pop af			;2693
	jp c,L_28E3		;2694
	jp L_2900		;2697
L_269A:
	ld a,012h		;269a
	call 09003h		;269c   ; -> son1 entrada_pide
	call L_3511		;269f
L_26A2:
	ld hl,0c302h		;26a2
	inc (hl)			;26a5
	ret			;26a6
L_26A7:
	call L_3522		;26a7
	ld a,(0c312h)		;26aa
	and a			;26ad
	ret z			;26ae
	ld a,001h		;26af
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


L_26C3:
	xor a			;26c3
	ld (0c311h),a		;26c4
	ld ix,02a76h		;26c7
	call L_34DE		;26cb
	jr $-44		;26ce
L_26D0:
	call L_34EF		;26d0
	ld a,(0c312h)		;26d3
	and a			;26d6
	ret z			;26d7
	call L_28BF		;26d8
	jr $-57		;26db
L_26DD:
	ld a,(0c007h)		;26dd
	and 030h		;26e0
	jr nz,L_26F9		;26e2
	ld a,(0c356h)		;26e4
	call L_3656		;26e7
	ld hl,0c356h		;26ea
	cp (hl)			;26ed
	ret z			;26ee
	ld (hl),a			;26ef
	call L_28BF		;26f0
	ld a,010h		;26f3
	call 09003h		;26f5   ; -> son1 entrada_pide
	ret			;26f8
L_26F9:
	ld a,012h		;26f9
	call 09003h		;26fb   ; -> son1 entrada_pide
	call L_3511		;26fe
	jr $-95		;2701
L_2703:
	call L_3522		;2703
	ld a,(0c312h)		;2706
	and a			;2709
	ret z			;270a
	ld a,001h		;270b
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


L_271F:
	xor a			;271f
	ld (0c311h),a		;2720
	ld ix,02a87h		;2723
	call L_34DE		;2727
	jr $+127		;272a
L_272C:
	call L_34EF		;272c
	ld a,(0c312h)		;272f
	and a			;2732
	ret z			;2733
	call L_2941		;2734
	jr $+114		;2737
L_2739:
	ld a,(0c007h)		;2739
	and 030h		;273c
	jr nz,L_2768		;273e
	ld a,(0c100h)		;2740
	call L_3674		;2743
	ld hl,0c100h		;2746
	cp (hl)			;2749
	jr z,L_2752		;274a
	ld (hl),a			;274c
	ld a,010h		;274d
	call 09003h		;274f   ; -> son1 entrada_pide
L_2752:
	ld a,(0c358h)		;2752
	call L_3656		;2755
	ld hl,0c358h		;2758
	cp (hl)			;275b
	jr z,L_2764		;275c
	ld (hl),a			;275e
	ld a,010h		;275f
	call 09003h		;2761   ; -> son1 entrada_pide
L_2764:
	call L_2941		;2764
	ret			;2767
L_2768:
	ld a,012h		;2768
	call 09003h		;276a   ; -> son1 entrada_pide
	call L_3511		;276d
	jr $+57		;2770
L_2772:
	call L_3522		;2772
	ld a,(0c312h)		;2775
	and a			;2778
	ret z			;2779
	ld a,001h		;277a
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


L_278E:
	xor a			;278e
	ld (0c311h),a		;278f
	call L_17B3		;2792
	ld ix,02a98h		;2795
	call L_34DE		;2799
	jr L_27A9		;279c
L_279E:
	call L_34EF		;279e
	ld a,(0c312h)		;27a1
	and a			;27a4
	ret z			;27a5
	call L_2964		;27a6
L_27A9:
	ld hl,0c302h		;27a9
	inc (hl)			;27ac
	ret			;27ad
L_27AE:
	ld a,(0c007h)		;27ae
	and 030h		;27b1
	jr nz,L_27CA		;27b3
	ld a,(0c357h)		;27b5
	call L_3642		;27b8
	ld hl,0c357h		;27bb
	cp (hl)			;27be
	ret z			;27bf
	ld (hl),a			;27c0
	call L_2964		;27c1
	ld a,010h		;27c4
	call 09003h		;27c6   ; -> son1 entrada_pide
	ret			;27c9
L_27CA:
	ld a,012h		;27ca
	call 09003h		;27cc   ; -> son1 entrada_pide
	call L_3511		;27cf
	call L_29F5		;27d2
	jr L_27A9		;27d5
L_27D7:
	call L_3522		;27d7
	ld a,(0c312h)		;27da
	and a			;27dd
	ret z			;27de
	ld a,001h		;27df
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


L_27F3:
	xor a			;27f3
	ld (0c311h),a		;27f4
	ld ix,02aa1h		;27f7
	call L_34DE		;27fb
	jr $-85		;27fe
L_2800:
	call L_34EF		;2800
	ld a,(0c312h)		;2803
	and a			;2806
	ret z			;2807
	call L_2A35		;2808
	call L_2A20		;280b
	jr $-101		;280e
L_2810:
	ld a,(0c007h)		;2810
	and 030h		;2813
	jr nz,L_282F		;2815
	ld a,(0c359h)		;2817
	call L_3665		;281a
	ld hl,0c359h		;281d
	cp (hl)			;2820
	ret z			;2821
	ld (hl),a			;2822
	call L_2A35		;2823
	call L_2A20		;2826
	ld a,010h		;2829
	call 09003h		;282b   ; -> son1 entrada_pide
	ret			;282e
L_282F:
	ld a,012h		;282f
	call 09003h		;2831   ; -> son1 entrada_pide
	call L_3511		;2834
	jp L_27A9		;2837
L_283A:
	call L_3522		;283a
	ld a,(0c312h)		;283d
	and a			;2840
	ret z			;2841
	ld a,001h		;2842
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


L_286A:
	ld a,(0c381h)		;286a
	and a			;286d
	ld a,020h		;286e
	jr z,L_2874		;2870
	ld a,040h		;2872
L_2874:
	ld hl,0c7dch		;2874
	ld b,005h		;2877
	call L_28A7		;2879
	ld hl,0c353h		;287c
	xor a			;287f
	ld b,(hl)			;2880
	srl b		;2881
	rl a		;2883
	add a,008h		;2885
	add a,a			;2887
	add a,a			;2888
	ld c,a			;2889
	ld a,004h		;288a
	sub b			;288c
	ld d,a			;288d
	ld hl,0c7deh		;288e
	ld a,b			;2891
	and a			;2892
	jr z,L_289C		;2893
	ld a,024h		;2895
	push de			;2897
	call L_28A7		;2898
	pop de			;289b
L_289C:
	ld (hl),c			;289c
	inc hl			;289d
	inc hl			;289e
	inc hl			;289f
	inc hl			;28a0
	ld b,d			;28a1
	ld a,b			;28a2
	and a			;28a3
	ret z			;28a4
	ld a,0fch		;28a5
L_28A7:
	push bc			;28a7
L_28A8:
	ld (hl),a			;28a8
	inc hl			;28a9
	inc hl			;28aa
	inc hl			;28ab
	inc hl			;28ac
	djnz L_28A8		;28ad
	pop bc			;28af
	ret			;28b0
L_28B1:
	ld hl,0c7dch		;28b1
	ld b,005h		;28b4
L_28B6:
	ld (hl),0e0h		;28b6
	inc hl			;28b8
	inc hl			;28b9
	inc hl			;28ba
	inc hl			;28bb
	djnz L_28B6		;28bc
	ret			;28be
L_28BF:
	ld a,(0c356h)		;28bf
	ld hl,028cch		;28c2
	call 0806bh		;28c5   ; -> carg1 palabra_tabla
	ld (0c78ch),hl		;28c8
	ret			;28cb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x28cc..0x28d2  (6 bytes)
DATA_28CC:
	defb 01dh,070h,02dh,070h,03dh,070h	; 28cc

; ======================================================================
; CODIGO 0x28d2..0x291c  (74 bytes)
; ======================================================================


L_28D2:
	ld a,(0c355h)		;28d2
	ld b,a			;28d5
	inc b			;28d6
	xor a			;28d7
L_28D8:
	push bc			;28d8
	push af			;28d9
	call L_2903		;28da
	pop af			;28dd
	pop bc			;28de
	inc a			;28df
	djnz L_28D8		;28e0
	ret			;28e2
L_28E3:
	ld a,(0c355h)		;28e3
	inc a			;28e6
	ld hl,0291ch		;28e7
	call L_2934		;28ea
	ex de,hl			;28ed
	and a			;28ee
	ld hl,0a850h		;28ef
	jr z,L_28F7		;28f2
	ld hl,0b850h		;28f4
L_28F7:
	ld bc,00815h		;28f7
	ld a,007h		;28fa
	call 082ceh		;28fc   ; -> carg1 copia
	ret			;28ff
L_2900:
	ld a,(0c355h)		;2900
L_2903:
	ld hl,0291ch		;2903
	call L_2934		;2906
	ex de,hl			;2909
	and a			;290a
	ld hl,0a050h		;290b
	jr z,L_2913		;290e
	ld hl,0b050h		;2910
L_2913:
	ld bc,00815h		;2913
	ld a,007h		;2916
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


L_2934:
	ld b,a			;2934
	add a,a			;2935
	add a,b			;2936
	call 08074h		;2937   ; -> carg1 suma_hl
	ld a,(hl)			;293a
	inc hl			;293b
	ld e,(hl)			;293c
	inc hl			;293d
	ld d,(hl)			;293e
	ex de,hl			;293f
	ret			;2940
L_2941:
	ld a,(0c358h)		;2941
	ld hl,0295ah		;2944
	call 0806bh		;2947   ; -> carg1 palabra_tabla
	ld (0c790h),hl		;294a
	ld a,(0c100h)		;294d
	ld hl,02960h		;2950
	call 0806bh		;2953   ; -> carg1 palabra_tabla
	ld (0c7fch),hl		;2956
	ret			;2959

; ----------------------------------------------------------------------
; DATOS sin identificar  0x295a..0x2964  (10 bytes)
DATA_295A:
	defb 030h,072h,03ch,072h,048h,072h,018h,0cch,018h,084h	; 295a  0r<rHr....

; ======================================================================
; CODIGO 0x2964..0x2982  (30 bytes)
; ======================================================================


L_2964:
	call L_2992		;2964
	call L_296E		;2967
	call L_29B9		;296a
	ret			;296d
L_296E:
	ld a,(0c357h)		;296e
	ld hl,02982h		;2971
	call 0806bh		;2974   ; -> carg1 palabra_tabla
	ld de,0c7e6h		;2977
	ex de,hl			;297a
	ld (hl),e			;297b
	inc hl			;297c
	inc hl			;297d
	inc hl			;297e
	inc hl			;297f
	ld (hl),d			;2980
	ret			;2981

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2982..0x2992  (16 bytes)
DATA_2982:
	defb 028h,0ffh,02ch,0ffh,030h,0ffh,030h,034h,030h,038h,030h,03ch,030h,040h,030h,044h	; 2982  (.,.0.04080<0@0D

; ======================================================================
; CODIGO 0x2992..0x29d5  (67 bytes)
; ======================================================================


L_2992:
	ld hl,07570h		;2992
	ld bc,00020h		;2995
	ld a,040h		;2998
	call 08bf1h		;299a   ; -> carg1 rellena_vram
	ld a,(0c357h)		;299d
	ld b,a			;29a0
	add a,a			;29a1
	add a,b			;29a2
	add a,003h		;29a3
	ld c,a			;29a5
	ld b,000h		;29a6
	ld a,(0c357h)		;29a8
	cp 007h		;29ab
	jr nz,L_29B0		;29ad
	inc c			;29af
L_29B0:
	ld hl,07570h		;29b0
	ld a,04ah		;29b3
	call 08bf1h		;29b5   ; -> carg1 rellena_vram
	ret			;29b8
L_29B9:
	ld a,(0c357h)		;29b9
	add a,a			;29bc
	add a,a			;29bd
	ld hl,029d5h		;29be
	call 08074h		;29c1   ; -> carg1 suma_hl
	ld de,0c7eeh		;29c4
	ld b,004h		;29c7
L_29C9:
	ld a,(hl)			;29c9
	ex de,hl			;29ca
	ld (hl),a			;29cb
	ex de,hl			;29cc
	inc hl			;29cd
	inc de			;29ce
	inc de			;29cf
	inc de			;29d0
	inc de			;29d1
	djnz L_29C9		;29d2
	ret			;29d4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x29d5..0x29f5  (32 bytes)
DATA_29D5:
	defb 048h,0ffh,0ffh,0ffh,04ch,0ffh,0ffh,0ffh,04ch,048h,0ffh,0ffh,04ch,04ch,0ffh,0ffh	; 29d5  H...L...LH..LL..
	defb 04ch,04ch,048h,0ffh,04ch,04ch,04ch,0ffh,04ch,04ch,04ch,048h,04ch,04ch,04ch,04ch	; 29e5  LLH.LLL.LLLHLLLL

; ======================================================================
; CODIGO 0x29f5..0x2a2d  (56 bytes)
; ======================================================================


L_29F5:
	ld hl,0c7dch		;29f5
	ld b,008h		;29f8
	jp L_28B6		;29fa
L_29FD:
	ld a,(0c351h)		;29fd
	add a,a			;2a00
	ld hl,0c350h		;2a01
	add a,(hl)			;2a04
	add a,a			;2a05
	add a,a			;2a06
	ld b,a			;2a07
	ld a,(0c359h)		;2a08
	add a,b			;2a0b
	ld l,000h		;2a0c
	srl a		;2a0e
	rr l		;2a10
	ld h,a			;2a12
	ld de,02cdeh		;2a13
	add hl,de			;2a16
	ld de,0c200h		;2a17
	ld bc,00080h		;2a1a
	ldir		;2a1d
	ret			;2a1f
L_2A20:
	ld a,(0c359h)		;2a20
	ld hl,02a2dh		;2a23
	call 0806bh		;2a26   ; -> carg1 palabra_tabla
	ld (0c78ch),hl		;2a29
	ret			;2a2c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2a2d..0x2a35  (8 bytes)
DATA_2A2D:
	defb 025h,07bh,02ch,07bh,035h,07bh,03ch,07bh	; 2a2d  %{,{5{<{

; ======================================================================
; CODIGO 0x2a35..0x2a4b  (22 bytes)
; ======================================================================


L_2A35:
	call L_2A3C		;2a35
	call L_2AAA		;2a38
	ret			;2a3b
L_2A3C:
	ld hl,030b7h		;2a3c
	ld de,09020h		;2a3f
	ld bc,06130h		;2a42
	ld a,003h		;2a45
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


L_2AAA:
	ld a,(0c351h)		;2aaa
	add a,a			;2aad
	ld hl,0c350h		;2aae
	add a,(hl)			;2ab1
	add a,a			;2ab2
	add a,a			;2ab3
	ld b,a			;2ab4
	ld a,(0c359h)		;2ab5
	add a,b			;2ab8
	ld hl,02ae4h		;2ab9
	call 0806bh		;2abc   ; -> carg1 palabra_tabla
	ld e,(hl)			;2abf
	inc hl			;2ac0
	ld d,(hl)			;2ac1
	inc hl			;2ac2
L_2AC3:
	ld a,(hl)			;2ac3
	ld c,a			;2ac4
	inc a			;2ac5
	ret z			;2ac6
	inc hl			;2ac7
	ld b,(hl)			;2ac8
	inc hl			;2ac9
	push hl			;2aca
	ex de,hl			;2acb
	ld d,b			;2acc
	ld e,c			;2acd
	push de			;2ace
	push hl			;2acf
	call L_2ADD		;2ad0
	pop hl			;2ad3
	ld a,002h		;2ad4
	call L_24EA		;2ad6
	pop de			;2ad9
	pop hl			;2ada
	jr L_2AC3		;2adb
L_2ADD:
	ld a,d			;2add
	sub h			;2ade
	ld b,a			;2adf
	ld a,e			;2ae0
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


L_34DE:
	ld (0c330h),ix		;34de
	call L_352F		;34e2
L_34E5:
	ld a,00ah		;34e5
	ld (0c333h),a		;34e7
	xor a			;34ea
	ld (0c332h),a		;34eb
	ret			;34ee
L_34EF:
	ld ix,(0c330h)		;34ef
	call L_3566		;34f3
L_34F6:
	ld hl,(0c332h)		;34f6
	ld de,00008h		;34f9
	add hl,de			;34fc
	ld (0c332h),hl		;34fd
	ld hl,0c333h		;3500
	dec (hl)			;3503
	jr nz,L_350C		;3504
	ld a,001h		;3506
	ld (0c312h),a		;3508
	ret			;350b
L_350C:
	xor a			;350c
	ld (0c312h),a		;350d
	ret			;3510
L_3511:
	call L_3516		;3511
	jr L_34E5		;3514
L_3516:
	ld a,0e0h		;3516
	ld (0c78ch),a		;3518
	ld (0c790h),a		;351b
	ld (0c7fch),a		;351e
	ret			;3521
L_3522:
	xor a			;3522
	ld (0c334h),a		;3523
	ld ix,(0c330h)		;3526
	call L_359D		;352a
	jr L_34F6		;352d
L_352F:
	xor a			;352f
	ld (0c334h),a		;3530
	ld b,(ix+000h)		;3533
	inc ix		;3536
L_3538:
	push ix		;3538
	push bc			;353a
	ld l,(ix+005h)		;353b
	ld h,(ix+006h)		;353e
	ld e,060h		;3541
	ld a,(0c334h)		;3543
	add a,000h		;3546
	ld d,a			;3548
	ld c,(ix+002h)		;3549
	ld b,(ix+003h)		;354c
	ld a,b			;354f
	ld (0c334h),a		;3550
	ld a,(ix+007h)		;3553
	or 004h		;3556
	call 082ceh		;3558   ; -> carg1 copia
	pop bc			;355b
	pop ix		;355c
	ld de,00008h		;355e
	add ix,de		;3561
	djnz L_3538		;3563
	ret			;3565
L_3566:
	ld b,(ix+000h)		;3566
	inc ix		;3569
L_356B:
	push ix		;356b
	push bc			;356d
	ld a,(0c332h)		;356e
	add a,(ix+000h)		;3571
	ld l,a			;3574
	ld h,(ix+001h)		;3575
	ld a,(0c332h)		;3578
	add a,(ix+005h)		;357b
	ld e,a			;357e
	ld d,(ix+006h)		;357f
	ld c,008h		;3582
	ld b,(ix+003h)		;3584
	ld a,(ix+007h)		;3587
	add a,a			;358a
	add a,a			;358b
	or (ix+004h)		;358c
	call 082ceh		;358f   ; -> carg1 copia
	pop bc			;3592
	pop ix		;3593
	ld de,00008h		;3595
	add ix,de		;3598
	djnz L_356B		;359a
	ret			;359c
L_359D:
	ld b,(ix+000h)		;359d
	inc ix		;35a0
L_35A2:
	push ix		;35a2
	push bc			;35a4
	ld a,(0c332h)		;35a5
	add a,060h		;35a8
	ld l,a			;35aa
	ld a,(0c334h)		;35ab
	add a,000h		;35ae
	ld h,a			;35b0
	ld a,(0c332h)		;35b1
	add a,(ix+005h)		;35b4
	ld e,a			;35b7
	ld d,(ix+006h)		;35b8
	ld c,008h		;35bb
	ld b,(ix+003h)		;35bd
	ld a,b			;35c0
	ld (0c334h),a		;35c1
	ld a,(ix+007h)		;35c4
	add a,a			;35c7
	add a,a			;35c8
	or 001h		;35c9
	call 082ceh		;35cb   ; -> carg1 copia
	pop bc			;35ce
	pop ix		;35cf
	ld de,00008h		;35d1
	add ix,de		;35d4
	djnz L_35A2		;35d6
	ret			;35d8
L_35D9:
	ld b,(ix+000h)		;35d9
	inc ix		;35dc
L_35DE:
	push ix		;35de
	push bc			;35e0
	ld l,(ix+000h)		;35e1
	ld h,(ix+001h)		;35e4
	ld e,(ix+002h)		;35e7
	ld d,(ix+003h)		;35ea
	ld c,(ix+004h)		;35ed
	ld b,(ix+005h)		;35f0
	ld a,(ix+006h)		;35f3
	call 082ceh		;35f6   ; -> carg1 copia
	pop bc			;35f9
	pop ix		;35fa
	ld de,00007h		;35fc
	add ix,de		;35ff
	djnz L_35DE		;3601
	ret			;3603
L_3604:
	ld b,a			;3604
	ld a,(0c304h)		;3605
L_3608:
	rra			;3608
	jr nc,L_360C		;3609
	dec b			;360b
L_360C:
	rra			;360c
	jr nc,L_3610		;360d
	inc b			;360f
L_3610:
	ld a,b			;3610
	ret			;3611
L_3612:
	ld b,a			;3612
	ld a,(0c304h)		;3613
	rra			;3616
	rra			;3617
	jr L_3608		;3618

; ----------------------------------------------------------------------
; DATOS sin identificar  0x361a..0x362e  (20 bytes)
DATA_361A:
	defb 047h,03ah,004h,0c3h,01fh,0dch,028h,036h,01fh,0dch,02bh,036h,078h,0c9h,006h,001h	; 361a  G:....(6..+6x...
	defb 0c9h,006h,000h,0c9h	; 362a

; ======================================================================
; CODIGO 0x362e..0x3651  (35 bytes)
; ======================================================================


L_362E:
	ld b,a			;362e
	ld a,(0c304h)		;362f
	rra			;3632
	call c,L_363C		;3633
	rra			;3636
	call c,L_363F		;3637
	ld a,b			;363a
	ret			;363b
L_363C:
	ld b,000h		;363c
	ret			;363e
L_363F:
	ld b,001h		;363f
	ret			;3641
L_3642:
	call L_3612		;3642
	and a			;3645
	jp p,L_364A		;3646
	xor a			;3649
L_364A:
	cp 007h		;364a
	jr c,L_3650		;364c
	ld a,007h		;364e
L_3650:
	ret			;3650

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3651..0x3656  (5 bytes)
DATA_3651:
	defb 0cdh,004h,036h,018h,0efh	; 3651

; ======================================================================
; CODIGO 0x3656..0x3699  (67 bytes)
; ======================================================================


L_3656:
	call L_3604		;3656
	and a			;3659
	jp p,L_365E		;365a
	xor a			;365d
L_365E:
	cp 002h		;365e
	jr c,L_3664		;3660
	ld a,002h		;3662
L_3664:
	ret			;3664
L_3665:
	call L_3604		;3665
	and a			;3668
	jp p,L_366D		;3669
	xor a			;366c
L_366D:
	cp 003h		;366d
	jr c,L_3673		;366f
	ld a,003h		;3671
L_3673:
	ret			;3673
L_3674:
	ld b,a			;3674
	ld a,(0c304h)		;3675
	rra			;3678
	rra			;3679
	rra			;367a
	call c,L_3687		;367b
	rra			;367e
	call c,L_3684		;367f
	ld a,b			;3682
	ret			;3683
L_3684:
	ld b,000h		;3684
	ret			;3686
L_3687:
	ld b,001h		;3687
	ret			;3689
L_368A:
	call L_3612		;368a
	and a			;368d
	jp p,L_3692		;368e
	xor a			;3691
L_3692:
	cp 009h		;3692
	jr c,L_3698		;3694
	ld a,009h		;3696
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
