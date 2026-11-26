; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - carr3a (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ======================================================================
; CODIGO 0x0200..0x0206  (6 bytes)
; ======================================================================


L_0200:
	ld a,(0c00fh)		;0200
	call 08075h		;0203   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0206..0x0218  (18 bytes)
DATA_0206:
	defb 018h,002h,041h,002h,046h,002h,062h,002h,0aeh,002h,0b2h,002h,0d9h,002h,0fch,002h	; 0206  ..A.F.b.........
	defb 018h,003h	; 0216

; ======================================================================
; CODIGO 0x0218..0x034e  (310 bytes)
; ======================================================================


L_0218:
	call 04227h		;0218   ; -> carr3b L_4227
	ld a,(0c001h)		;021b
	and a			;021e
	ret z			;021f
	call L_2189		;0220
	call L_24A2		;0223
	call L_222A		;0226
	call 07fe0h		;0229   ; -> carr3b L_7FE0
	call L_05C7		;022c
	call L_0615		;022f
	call 07a37h		;0232   ; -> carr3b L_7A37
	call L_1ADB		;0235
	xor a			;0238
	ld (0c09ah),a		;0239
	ld (0c09bh),a		;023c
	jr L_025D		;023f
L_0241:
	call 0868dh		;0241   ; -> carg2 modo_carretera
	jr L_025D		;0244
L_0246:
	xor a			;0246
	ld (0c02bh),a		;0247
	ld (0c02ch),a		;024a
	ld (0c043h),a		;024d
	ld a,001h		;0250
	ld (0c042h),a		;0252
	ld a,(0c047h)		;0255
	cp 003h		;0258
	call z,04385h		;025a   ; -> carr3b L_4385
L_025D:
	ld hl,0c00fh		;025d
	inc (hl)			;0260
	ret			;0261
L_0262:
	call L_03D1		;0262
	call L_03DC		;0265
	call 04385h		;0268   ; -> carr3b L_4385
	call L_0418		;026b
	ret c			;026e
	call L_0403		;026f
	ld a,(0c420h)		;0272
	cp 002h		;0275
	jp z,L_0398		;0277
	ld a,(0c09ch)		;027a
	and a			;027d
	jp nz,L_03A1		;027e
	ld a,(0c020h)		;0281
	cp 002h		;0284
	jp z,L_0445		;0286
	call L_035D		;0289
	call 07fb1h		;028c   ; -> carr3b L_7FB1
	call L_273B		;028f
	call 05e8bh		;0292   ; -> carr3b L_5E8B
	call L_2767		;0295
	call 060f5h		;0298   ; -> carr3b L_60F5
	call L_1CFD		;029b
	call L_06BD		;029e
	call 060aeh		;02a1   ; -> carr3b L_60AE
	call 05f0bh		;02a4   ; -> carr3b L_5F0B
	call 07a3ch		;02a7   ; -> carr3b L_7A3C
	call 058b8h		;02aa   ; -> carr3b L_58B8
	ret			;02ad
L_02AE:
	call 06acfh		;02ae   ; -> carr3b L_6ACF
	ret			;02b1
L_02B2:
	call L_0800		;02b2
	ld a,(0c057h)		;02b5
	and a			;02b8
	ret nz			;02b9
	ld a,(0c058h)		;02ba
	and a			;02bd
	jr z,L_02C8		;02be
	xor a			;02c0
	ld (0c00fh),a		;02c1
	ld (0c018h),a		;02c4
	ret			;02c7
L_02C8:
	xor a			;02c8
	ld (0c010h),a		;02c9
	ld (0c00fh),a		;02cc
	ld (0c001h),a		;02cf
	ld (0c042h),a		;02d2
	ld (0c039h),a		;02d5
	ret			;02d8
L_02D9:
	xor a			;02d9
	ld (0c042h),a		;02da
	call L_24C7		;02dd
	call L_063A		;02e0
	call L_3F61		;02e3
	call L_1EED		;02e6
	call 08a81h		;02e9   ; -> carg2 lee_carrera
	ld a,(0c090h)		;02ec
	add a,005h		;02ef
	call 0897dh		;02f1   ; -> carg2 lee_extra
	ld a,002h		;02f4
	ld (0c09eh),a		;02f6
	jp L_025D		;02f9
L_02FC:
	call 0868dh		;02fc   ; -> carg2 modo_carretera
	ld a,003h		;02ff
	ld (0c00fh),a		;0301
	xor a			;0304
	ld (0c020h),a		;0305
	ld a,(0cb90h)		;0308
	and a			;030b
	jp nz,L_0398		;030c
	call L_0433		;030f
	ld a,001h		;0312
	ld (0c042h),a		;0314
	ret			;0317
L_0318:
	call L_03DC		;0318
	ld hl,0c00dh		;031b
	ld a,(hl)			;031e
	dec a			;031f
	jr z,L_0332		;0320
	dec a			;0322
	jr z,L_0339		;0323
	dec a			;0325
	jr z,L_0343		;0326
	inc (hl)			;0328
	xor a			;0329
	ld (0c042h),a		;032a
	inc a			;032d
	ld (0c00dh),a		;032e
	ret			;0331
L_0332:
	inc (hl)			;0332
	ld a,002h		;0333
	call 09003h		;0335   ; -> son2fm L_9003 o son2 L_9003
	ret			;0338
L_0339:
	ld a,(0c009h)		;0339
	rra			;033c
	ret nc			;033d
	inc (hl)			;033e
	call L_0433		;033f
	ret			;0342
L_0343:
	ld a,001h		;0343
	ld (0c042h),a		;0345
	ld a,003h		;0348
	ld (0c00fh),a		;034a
	ret			;034d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x034e..0x035d  (15 bytes)
DATA_034E:
	defb 03eh,0ffh,032h,082h,0c1h,032h,003h,0c1h,0afh,032h,061h,0c0h,0c3h,0a1h,003h	; 034e  >.2..2...2a....

; ======================================================================
; CODIGO 0x035d..0x0394  (55 bytes)
; ======================================================================


L_035D:
	ld hl,0c454h		;035d
	ld a,(hl)			;0360
	and a			;0361
	jr z,L_037D		;0362
	dec (hl)			;0364
	ret nz			;0365
	ld a,001h		;0366
	ld (0c09ch),a		;0368
	ld a,00eh		;036b
	ld (0c19ah),a		;036d
	ld a,0ffh		;0370
	ld (0c182h),a		;0372
	ld (0c103h),a		;0375
	xor a			;0378
	ld (0c061h),a		;0379
	ret			;037c
L_037D:
	ld a,(0c182h)		;037d
	cp 020h		;0380
	jr nc,L_038E		;0382
	ld a,(0c41bh)		;0384
	and a			;0387
	ret nz			;0388
	ld a,(0c115h)		;0389
	and a			;038c
	ret nz			;038d
L_038E:
	ld a,03ch		;038e
	ld (0c454h),a		;0390
	ret			;0393

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0394..0x0398  (4 bytes)
DATA_0394:
	defb 03eh,001h,018h,001h	; 0394

; ======================================================================
; CODIGO 0x0398..0x0519  (385 bytes)
; ======================================================================


L_0398:
	xor a			;0398
	ld (0c061h),a		;0399
	ld a,00fh		;039c
	ld (0c19ah),a		;039e
L_03A1:
	ld a,0e0h		;03a1
	ld (0c402h),a		;03a3
	ld a,(0c047h)		;03a6
	cp 003h		;03a9
	jr nz,L_03B1		;03ab
	call 05ec2h		;03ad   ; -> carr3b L_5EC2
	ret nc			;03b0
L_03B1:
	call 08116h		;03b1   ; -> carg2 apaga_pantalla
	ld a,001h		;03b4
	call 09003h		;03b6   ; -> son2fm L_9003 o son2 L_9003
	call 09000h		;03b9   ; -> son2fm L_9000 o son2 L_9000
	xor a			;03bc
	ld (0c056h),a		;03bd
	ld (0c042h),a		;03c0
	ld a,001h		;03c3
	ld (0c057h),a		;03c5
	call 08aa8h		;03c8   ; -> carg2 lee_resultados
	ld a,005h		;03cb
	ld (0c00fh),a		;03cd
	ret			;03d0
L_03D1:
	ld hl,0c09eh		;03d1
	ld a,(hl)			;03d4
	and a			;03d5
	ret z			;03d6
	dec (hl)			;03d7
	ret nz			;03d8
	jp 08109h		;03d9   ; -> carg2 enciende_pantalla
L_03DC:
	call L_1AF1		;03dc
	call L_356D		;03df
	call L_13D9		;03e2
	ld a,(0c00fh)		;03e5
	cp 008h		;03e8
	call nz,L_0457		;03ea
	call L_18EB		;03ed
	call L_19E0		;03f0
	call L_1B1D		;03f3
	call 07c42h		;03f6   ; -> carr3b L_7C42
	call L_3585		;03f9
	call L_1AB3		;03fc
	call L_1AC9		;03ff
	ret			;0402
L_0403:
	ld a,(0c009h)		;0403
	and 002h		;0406
	ret z			;0408
	ld hl,0c09ah		;0409
	inc (hl)			;040c
	ld a,(hl)			;040d
	and 001h		;040e
	jp z,L_0433		;0410
	ld a,020h		;0413
	jp 09003h		;0415   ; -> son2fm L_9003 o son2 L_9003
L_0418:
	ld a,(0c047h)		;0418
	cp 003h		;041b
	ret z			;041d
	ld a,(0c009h)		;041e
	rra			;0421
	ret nc			;0422
	ld a,001h		;0423
	call 09003h		;0425   ; -> son2fm L_9003 o son2 L_9003
	xor a			;0428
	ld (0c00dh),a		;0429
	ld a,008h		;042c
	ld (0c00fh),a		;042e
	scf			;0431
	ret			;0432
L_0433:
	ld a,(0c0a5h)		;0433
	and a			;0436
	ret z			;0437
	ld a,(0c09ah)		;0438
	rra			;043b
	ret c			;043c
	ld a,(0c090h)		;043d
	add a,008h		;0440
	jp 09003h		;0442   ; -> son2fm L_9003 o son2 L_9003
L_0445:
	ld a,001h		;0445
	call 09003h		;0447   ; -> son2fm L_9003 o son2 L_9003
	xor a			;044a
	ld (0c026h),a		;044b
	ld (0c042h),a		;044e
	ld (0c412h),a		;0451
	jp L_025D		;0454
L_0457:
	ld a,(0c043h)		;0457
	and a			;045a
	call z,L_368C		;045b
	ret			;045e
L_045F:
	ld hl,00100h		;045f
	ld de,00001h		;0462
	call 0892bh		;0465   ; -> carg2 lee_d000
	ret			;0468
L_0469:
	call L_0473		;0469
	call L_0494		;046c
	call 08a81h		;046f   ; -> carg2 lee_carrera
	ret			;0472
L_0473:
	ld a,(0c039h)		;0473
	ld de,002c0h		;0476
	and 001h		;0479
	jr z,L_0480		;047b
	ld de,002d0h		;047d
L_0480:
	ld hl,01000h		;0480
	call 0893dh		;0483   ; -> carg2 lee_4000
	call L_04D1		;0486
	ld de,002e0h		;0489
	ld hl,00400h		;048c
	call 0893dh		;048f   ; -> carg2 lee_4000
	jr L_050A		;0492
L_0494:
	ld hl,00519h		;0494
	ld a,(0c060h)		;0497
	call 08062h		;049a   ; -> carg2 palabra_tabla
	ex de,hl			;049d
	ld hl,00700h		;049e
	call 0893dh		;04a1   ; -> carg2 lee_4000
	jr L_04A6		;04a4
L_04A6:
	ld hl,04000h		;04a6
	ld de,00040h		;04a9
	ld bc,03030h		;04ac
	ld a,001h		;04af
	call 082f3h		;04b1   ; -> carg2 manda_bytes
	ld hl,04480h		;04b4
	ld de,03040h		;04b7
	ld bc,03030h		;04ba
	ld a,001h		;04bd
	call 082f3h		;04bf   ; -> carg2 manda_bytes
	ld hl,04900h		;04c2
	ld de,08040h		;04c5
	ld bc,03030h		;04c8
	ld a,001h		;04cb
	call 082f3h		;04cd   ; -> carg2 manda_bytes
	ret			;04d0
L_04D1:
	ld hl,04000h		;04d1
	ld de,00000h		;04d4
	ld bc,04040h		;04d7
	ld a,000h		;04da
	call 082f3h		;04dc   ; -> carg2 manda_bytes
	ld hl,04800h		;04df
	ld de,04000h		;04e2
	ld bc,04040h		;04e5
	ld a,000h		;04e8
	call 082f3h		;04ea   ; -> carg2 manda_bytes
	ld hl,05000h		;04ed
	ld de,08000h		;04f0
	ld bc,04040h		;04f3
	ld a,000h		;04f6
	call 082f3h		;04f8   ; -> carg2 manda_bytes
	ld hl,05800h		;04fb
	ld de,0c000h		;04fe
	ld bc,04040h		;0501
	ld a,000h		;0504
	call 082f3h		;0506   ; -> carg2 manda_bytes
	ret			;0509
L_050A:
	ld hl,04000h		;050a
	ld de,00040h		;050d
	ld bc,04040h		;0510
	ld a,000h		;0513
	call 082f3h		;0515   ; -> carg2 manda_bytes
	ret			;0518

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0519..0x0539  (32 bytes)
DATA_0519:
	defb 000h,004h,000h,004h,000h,004h,000h,004h,007h,004h,00eh,004h,015h,004h,01ch,004h	; 0519  ................
	defb 023h,004h,023h,004h,023h,004h,023h,004h,02ah,004h,031h,004h,038h,004h,03fh,004h	; 0529  #.#.#.#.*.1.8.?.

; ======================================================================
; CODIGO 0x0539..0x05d5  (156 bytes)
; ======================================================================


L_0539:
	ld hl,(0c039h)		;0539
	ld de,002e4h		;053c
	ld h,000h		;053f
	add hl,de			;0541
	ex de,hl			;0542
	ld hl,00100h		;0543
	call 0892bh		;0546   ; -> carg2 lee_d000
	ld hl,0d000h		;0549
	ld de,0c800h		;054c
	ld bc,00200h		;054f
	ldir		;0552
	ret			;0554
L_0555:
	ld hl,0c102h		;0555
	and a			;0558
	jr z,L_0580		;0559
	ld a,c			;055b
	and a			;055c
	jr z,L_056D		;055d
	ld a,(hl)			;055f
	and a			;0560
	ret nz			;0561
	inc hl			;0562
	ld a,c			;0563
	cp (hl)			;0564
	ret nc			;0565
	ld (hl),c			;0566
	call L_05B0		;0567
	jp L_1F6C		;056a
L_056D:
	ld a,(hl)			;056d
	and a			;056e
	jr nz,L_057E		;056f
	inc hl			;0571
	ld a,(hl)			;0572
	cp 006h		;0573
	ret c			;0575
	ld a,(hl)			;0576
	sub 001h		;0577
	daa			;0579
	ld (hl),a			;057a
	jp L_1F6C		;057b
L_057E:
	dec (hl)			;057e
	ret			;057f
L_0580:
	ld a,c			;0580
	and a			;0581
	jr z,L_058F		;0582
	inc hl			;0584
	ld a,c			;0585
	cp (hl)			;0586
	ret c			;0587
	inc (hl)			;0588
	call L_05A3		;0589
	jp L_1F6C		;058c
L_058F:
	inc hl			;058f
	ld a,(hl)			;0590
	cp 01eh		;0591
	jr nc,L_05A0		;0593
	ld a,(hl)			;0595
	cp 005h		;0596
	ret c			;0598
	add a,001h		;0599
	daa			;059b
	ld (hl),a			;059c
	jp L_1F6C		;059d
L_05A0:
	dec hl			;05a0
	inc (hl)			;05a1
	ret			;05a2
L_05A3:
	ld a,(ix+035h)		;05a3
	and a			;05a6
	ret z			;05a7
	call L_05BC		;05a8
	inc l			;05ab
	ld a,001h		;05ac
	ld (hl),a			;05ae
	ret			;05af
L_05B0:
	ld a,(ix+035h)		;05b0
	and a			;05b3
	ret z			;05b4
	call L_05BC		;05b5
	inc l			;05b8
	xor a			;05b9
	ld (hl),a			;05ba
	ret			;05bb
L_05BC:
	ld de,0c53dh		;05bc
	dec a			;05bf
	ld l,a			;05c0
	ld h,000h		;05c1
	add hl,hl			;05c3
	add hl,hl			;05c4
	add hl,de			;05c5
	ret			;05c6
L_05C7:
	ld a,r		;05c7
	and 01fh		;05c9
	ld hl,005d5h		;05cb
	call 08062h		;05ce   ; -> carg2 palabra_tabla
	ld (0c144h),hl		;05d1
	ret			;05d4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x05d5..0x0615  (64 bytes)
DATA_05D5:
	defb 005h,006h,005h,008h,006h,009h,007h,005h,005h,007h,006h,00ah,009h,005h,007h,006h	; 05d5  ................
	defb 005h,00eh,008h,007h,005h,00bh,00fh,009h,006h,008h,005h,006h,007h,005h,00dh,00ah	; 05e5  ................
	defb 005h,008h,009h,006h,005h,006h,006h,005h,007h,005h,00ah,005h,006h,007h,00fh,005h	; 05f5  ................
	defb 005h,006h,008h,005h,005h,00bh,007h,005h,00ch,006h,005h,008h,005h,007h,005h,006h	; 0605  ................

; ======================================================================
; CODIGO 0x0615..0x0aa0  (1163 bytes)
; ======================================================================


L_0615:
	xor a			;0615
	ld (0c514h),a		;0616
	ld (0c515h),a		;0619
	inc a			;061c
	ld (0c518h),a		;061d
	ld (0c51ah),a		;0620
	ld (0c084h),a		;0623
	call L_0654		;0626
	call L_06AB		;0629
	ld a,015h		;062c
	ld (0c103h),a		;062e
	call L_1F6C		;0631
	ld a,004h		;0634
	ld (0c52bh),a		;0636
	ret			;0639
L_063A:
	xor a			;063a
	ld (0c519h),a		;063b
	ld (0c512h),a		;063e
	ld (0c550h),a		;0641
	ld (0c590h),a		;0644
	ld (0c501h),a		;0647
	ld (0c527h),a		;064a
	ld (0c515h),a		;064d
	ld (0c514h),a		;0650
	ret			;0653
L_0654:
	ld hl,0c53dh		;0654
	ld a,r		;0657
	rrca			;0659
	rrca			;065a
	and 003h		;065b
	jr z,L_0682		;065d
	rrca			;065f
	and 001h		;0660
	ld bc,00102h		;0662
	jr z,L_066A		;0665
	ld bc,00201h		;0667
L_066A:
	call L_06A3		;066a
	ld c,b			;066d
	call L_06A3		;066e
	rrca			;0671
	and 001h		;0672
	ld bc,00304h		;0674
	jr z,L_067C		;0677
	ld bc,00403h		;0679
L_067C:
	call L_06A3		;067c
	ld c,b			;067f
	jr L_06A3		;0680
L_0682:
	rrca			;0682
	and 001h		;0683
	ld bc,00304h		;0685
	jr z,L_068D		;0688
	ld bc,00403h		;068a
L_068D:
	call L_06A3		;068d
	ld c,b			;0690
	call L_06A3		;0691
	rrca			;0694
	and 001h		;0695
	ld bc,00102h		;0697
	jr z,L_069F		;069a
	ld bc,00201h		;069c
L_069F:
	call L_06A3		;069f
	ld c,b			;06a2
L_06A3:
	ld (hl),c			;06a3
	inc hl			;06a4
	ld (hl),001h		;06a5
	inc hl			;06a7
	inc hl			;06a8
	inc hl			;06a9
	ret			;06aa
L_06AB:
	ld hl,0c53dh		;06ab
	ld de,0c140h		;06ae
	ld b,004h		;06b1
L_06B3:
	ld a,(hl)			;06b3
	ld (de),a			;06b4
	inc l			;06b5
	inc l			;06b6
	inc l			;06b7
	inc l			;06b8
	inc de			;06b9
	djnz L_06B3		;06ba
	ret			;06bc
L_06BD:
	ld a,(0c047h)		;06bd
	cp 002h		;06c0
	jr z,L_06CB		;06c2
	and a			;06c4
	ret nz			;06c5
	ld a,(0c04eh)		;06c6
	and a			;06c9
	ret z			;06ca
L_06CB:
	ld a,(0c02ch)		;06cb
	and a			;06ce
	ret z			;06cf
	ld a,(0c420h)		;06d0
	and a			;06d3
	jp nz,L_063A		;06d4
	ld a,(0c020h)		;06d7
	and a			;06da
	jp nz,L_063A		;06db
	call L_0DF6		;06de
	call L_06EB		;06e1
	call L_0AA4		;06e4
	call L_1757		;06e7
	ret			;06ea
L_06EB:
	call L_0A70		;06eb
	call L_06F6		;06ee
	ret c			;06f1
	call L_07CC		;06f2
	ret			;06f5
L_06F6:
	call L_0700		;06f6
	call L_071C		;06f9
	call L_075B		;06fc
	ret			;06ff
L_0700:
	ld hl,(0c039h)		;0700
	ld h,000h		;0703
	add hl,hl			;0705
	add hl,hl			;0706
	add hl,hl			;0707
	ld de,04521h		;0708
	add hl,de			;070b
	ld a,(0c101h)		;070c
	ld b,a			;070f
	ld a,(0ca28h)		;0710
	sub b			;0713
	call 0806bh		;0714   ; -> carg2 suma_hl
	ld a,(hl)			;0717
	ld (0c516h),a		;0718
	ret			;071b
L_071C:
	ld a,(0c003h)		;071c
	and 00fh		;071f
	ret nz			;0721
	ld hl,0c518h		;0722
	dec (hl)			;0725
	ret nz			;0726
	call L_0733		;0727
	ld hl,0c517h		;072a
	ld (hl),c			;072d
	inc l			;072e
	ld (hl),b			;072f
	inc l			;0730
	ld (hl),e			;0731
	ret			;0732
L_0733:
	ld hl,0450dh		;0733
	ld a,(0c516h)		;0736
	call 08062h		;0739   ; -> carg2 palabra_tabla
	ld de,0c515h		;073c
	ld a,(de)			;073f
	inc a			;0740
	ld (de),a			;0741
	dec a			;0742
	ld b,a			;0743
	add a,a			;0744
	add a,b			;0745
	call 0806bh		;0746   ; -> carg2 suma_hl
	ld c,(hl)			;0749
	inc hl			;074a
	ld b,(hl)			;074b
	inc hl			;074c
	ld e,(hl)			;074d
	inc hl			;074e
	ld a,(hl)			;074f
	cp 0ffh		;0750
	ret nz			;0752
	xor a			;0753
	ld (0c515h),a		;0754
	ld (0c514h),a		;0757
	ret			;075a
L_075B:
	ld hl,0c51ah		;075b
	dec (hl)			;075e
	jr nz,L_077A		;075f
	call L_077C		;0761
	ld hl,0c51ah		;0764
	ld (hl),c			;0767
	inc l			;0768
	ld (hl),b			;0769
	inc l			;076a
	ld (hl),e			;076b
	call L_07B0		;076c
	ld (0c511h),a		;076f
	ret c			;0772
	exx			;0773
	ld hl,0c512h		;0774
	inc (hl)			;0777
	exx			;0778
	ret			;0779
L_077A:
	scf			;077a
	ret			;077b
L_077C:
	ld a,(0c103h)		;077c
	cp 006h		;077f
	jr nc,L_0788		;0781
	ld hl,04716h		;0783
	jr L_0791		;0786
L_0788:
	ld a,(0c517h)		;0788
	ld hl,044fbh		;078b
	call 08062h		;078e   ; -> carg2 palabra_tabla
L_0791:
	ld de,0c514h		;0791
	ld a,(de)			;0794
	inc a			;0795
	ld (de),a			;0796
	dec a			;0797
	ld b,a			;0798
	add a,a			;0799
	add a,b			;079a
	call 0806bh		;079b   ; -> carg2 suma_hl
	ld c,(hl)			;079e
	inc hl			;079f
	ld b,(hl)			;07a0
	inc hl			;07a1
	ld e,(hl)			;07a2
	inc hl			;07a3
	ld a,(hl)			;07a4
	cp 0ffh		;07a5
	jr z,L_07AA		;07a7
	ret			;07a9
L_07AA:
	ld a,000h		;07aa
	ld (0c514h),a		;07ac
	ret			;07af
L_07B0:
	ld hl,0c519h		;07b0
	ld a,(0c512h)		;07b3
	cp (hl)			;07b6
	jr nc,L_07CA		;07b7
	ld hl,0c550h		;07b9
	ld a,(hl)			;07bc
	and a			;07bd
	ld a,000h		;07be
	ret z			;07c0
	ld a,040h		;07c1
	add a,l			;07c3
	ld l,a			;07c4
	ld a,(hl)			;07c5
	and a			;07c6
	ld a,001h		;07c7
	ret z			;07c9
L_07CA:
	ccf			;07ca
	ret			;07cb
L_07CC:
	call L_0927		;07cc
	call L_0946		;07cf
	ld a,(0c51ch)		;07d2
	and a			;07d5
	jr nz,L_07FD		;07d6
	ld a,(0c51bh)		;07d8
	cp 080h		;07db
	jr z,L_0826		;07dd
	jr L_07E1		;07df
L_07E1:
	call L_096D		;07e1
	call L_09AE		;07e4
	call L_09BF		;07e7
	call L_09FC		;07ea
	jp c,L_0864		;07ed
	call L_09D8		;07f0
	call L_0A21		;07f3
	jp c,L_0864		;07f6
	call L_0A5B		;07f9
	ret			;07fc
L_07FD:
	call L_090E		;07fd
L_0800:
	jr nz,L_0864		;0800
	call L_08BF		;0802
	jr nc,L_0864		;0805
	call L_09BF		;0807
	call L_09FC		;080a
	jr c,L_0864		;080d
	call L_09D8		;080f
	call L_0A21		;0812
	jr c,L_0864		;0815
	push hl			;0817
	call L_0A5B		;0818
	pop hl			;081b
	call L_0913		;081c
	call L_08FD		;081f
	call L_0908		;0822
	ret			;0825
L_0826:
	call L_090E		;0826
	jr nz,L_0864		;0829
	ld a,(0c103h)		;082b
	cp 001h		;082e
	jr z,L_0838		;0830
	cp 002h		;0832
	jr z,L_0844		;0834
	jr L_0854		;0836
L_0838:
	ld a,(0c52eh)		;0838
	and a			;083b
	jr nz,L_0864		;083c
	call L_088D		;083e
	ret nc			;0841
	jr L_0864		;0842
L_0844:
	ld a,(0c52bh)		;0844
	and a			;0847
	jr nz,L_084E		;0848
	call L_086B		;084a
	ret nc			;084d
L_084E:
	call L_088D		;084e
	ret nc			;0851
	jr L_0864		;0852
L_0854:
	call L_086B		;0854
	ret nc			;0857
	ld a,(0c103h)		;0858
	cp 005h		;085b
	jp z,L_0864		;085d
	call L_088D		;0860
	ret nc			;0863
L_0864:
	xor a			;0864
	ld (hl),a			;0865
	ld hl,0c512h		;0866
	dec (hl)			;0869
	ret			;086a
L_086B:
	call L_08B0		;086b
	ret c			;086e
	call L_09BF		;086f
	call L_09FC		;0872
	ret c			;0875
	call L_09D8		;0876
	call L_0A21		;0879
	ret c			;087c
	push hl			;087d
	call L_0A5B		;087e
	pop hl			;0881
	call L_0913		;0882
	call L_08F5		;0885
	call L_0908		;0888
	and a			;088b
	ret			;088c
L_088D:
	call L_08BF		;088d
	ccf			;0890
	ret c			;0891
	call L_09BF		;0892
	call L_09FC		;0895
	ret c			;0898
	call L_09D8		;0899
	call L_0A21		;089c
	ret c			;089f
	push hl			;08a0
	call L_0A5B		;08a1
	pop hl			;08a4
	call L_0913		;08a5
	call L_08FD		;08a8
	call L_0908		;08ab
	and a			;08ae
	ret			;08af
L_08B0:
	call L_08CE		;08b0
	ld a,(0c528h)		;08b3
	and a			;08b6
	jr z,L_0906		;08b7
	call L_096D		;08b9
	jp L_09AE		;08bc
L_08BF:
	call L_08D6		;08bf
	ld a,(0c528h)		;08c2
	and a			;08c5
	jr nz,L_0905		;08c6
	call L_096D		;08c8
	jp L_09AE		;08cb
L_08CE:
	ld a,(0c53bh)		;08ce
	dec a			;08d1
	and 003h		;08d2
	jr L_08DB		;08d4
L_08D6:
	ld a,(0c53bh)		;08d6
	and 003h		;08d9
L_08DB:
	exx			;08db
	ld (0c529h),a		;08dc
	ld hl,0c53dh		;08df
	add a,a			;08e2
	add a,a			;08e3
	ld e,a			;08e4
	ld d,000h		;08e5
	add hl,de			;08e7
	ld b,(hl)			;08e8
	inc hl			;08e9
	ld a,(hl)			;08ea
	ld (0c528h),a		;08eb
	ld a,b			;08ee
	exx			;08ef
	ld (hl),a			;08f0
	ld (0c51bh),a		;08f1
	ret			;08f4
L_08F5:
	ld a,(0c53bh)		;08f5
	dec a			;08f8
	ld (0c53bh),a		;08f9
	ret			;08fc
L_08FD:
	ld a,(0c53bh)		;08fd
	inc a			;0900
	ld (0c53bh),a		;0901
	ret			;0904
L_0905:
	scf			;0905
L_0906:
	ccf			;0906
	ret			;0907
L_0908:
	ld a,001h		;0908
	ld (0c527h),a		;090a
	ret			;090d
L_090E:
	ld a,(0c527h)		;090e
	and a			;0911
	ret			;0912
L_0913:
	ld de,00035h		;0913
	add hl,de			;0916
	ld a,(0c529h)		;0917
	inc a			;091a
	ld (hl),a			;091b
	inc l			;091c
	ld a,(0c528h)		;091d
	ld (hl),a			;0920
	inc l			;0921
	ld a,(0c523h)		;0922
	ld (hl),a			;0925
	ret			;0926
L_0927:
	push hl			;0927
	xor a			;0928
	ld (hl),a			;0929
	ld e,l			;092a
	ld d,h			;092b
	ld bc,0003fh		;092c
	inc e			;092f
	ldir		;0930
	pop hl			;0932
	ld a,(0c51bh)		;0933
	ld (hl),a			;0936
	push hl			;0937
	ld de,00023h		;0938
	add hl,de			;093b
	ld c,0ffh		;093c
	ld (hl),c			;093e
	ld de,0000ah		;093f
	add hl,de			;0942
	ld (hl),c			;0943
	pop hl			;0944
	ret			;0945
L_0946:
	ld de,00000h		;0946
	ld a,(0c51dh)		;0949
	and 01fh		;094c
	ld b,a			;094e
	ld a,(0c51eh)		;094f
	and 01fh		;0952
	ld c,a			;0954
	add a,b			;0955
	and a			;0956
	jr z,L_0962		;0957
	inc d			;0959
	inc d			;095a
	ld a,b			;095b
	ld e,b			;095c
	and a			;095d
	jr nz,L_0962		;095e
	ld e,c			;0960
	dec d			;0961
L_0962:
	ld a,d			;0962
	ld (0c521h),a		;0963
	ld e,000h		;0966
	ld a,e			;0968
	ld (0c520h),a		;0969
	ret			;096c
L_096D:
	push hl			;096d
	ld de,00013h		;096e
	add hl,de			;0971
	push hl			;0972
	call L_0996		;0973
	ld a,(0c521h)		;0976
	call 08062h		;0979   ; -> carg2 palabra_tabla
	ld a,(0c51bh)		;097c
	dec a			;097f
	call 08062h		;0980   ; -> carg2 palabra_tabla
	ld a,(0c520h)		;0983
	call 08062h		;0986   ; -> carg2 palabra_tabla
	and a			;0989
	ld de,00300h		;098a
	sbc hl,de		;098d
	ex de,hl			;098f
	pop hl			;0990
	ld (hl),e			;0991
	inc l			;0992
	ld (hl),d			;0993
	pop hl			;0994
	ret			;0995
L_0996:
	ld hl,(0c039h)		;0996
	ld h,000h		;0999
	ld de,04797h		;099b
	add hl,de			;099e
	ld a,(hl)			;099f
	ld hl,047a7h		;09a0
	and a			;09a3
	ret z			;09a4
	ld hl,047adh		;09a5
	dec a			;09a8
	ret z			;09a9
	ld hl,047b3h		;09aa
	ret			;09ad
L_09AE:
	push hl			;09ae
	ld hl,(0c114h)		;09af
	call L_17E3		;09b2
	ld a,000h		;09b5
	jr c,L_09BA		;09b7
	inc a			;09b9
L_09BA:
	ld (0c523h),a		;09ba
	pop hl			;09bd
	ret			;09be
L_09BF:
	push hl			;09bf
	ld de,00015h		;09c0
	add hl,de			;09c3
	ex de,hl			;09c4
	ld a,(0c523h)		;09c5
	and a			;09c8
	ld hl,0c535h		;09c9
	jr nz,L_09D1		;09cc
	ld hl,0c110h		;09ce
L_09D1:
	ld bc,00004h		;09d1
	ldir		;09d4
	pop hl			;09d6
	ret			;09d7
L_09D8:
	push hl			;09d8
	ld de,0001ah		;09d9
	add hl,de			;09dc
	ld a,(0c502h)		;09dd
	ld b,000h		;09e0
	ld de,00060h		;09e2
	and 0f0h		;09e5
	jr nz,L_09ED		;09e7
	inc b			;09e9
	ld de,0ffa0h		;09ea
L_09ED:
	ld (hl),e			;09ed
	inc l			;09ee
	ld (hl),d			;09ef
	inc l			;09f0
	ld a,(0c101h)		;09f1
	inc l			;09f4
	ld (hl),a			;09f5
	pop hl			;09f6
	ld a,b			;09f7
	ld (0c524h),a		;09f8
	ret			;09fb
L_09FC:
	ld a,(0c523h)		;09fc
	and a			;09ff
	ret nz			;0a00
	ld a,(0c115h)		;0a01
	cp 010h		;0a04
	ccf			;0a06
	ret nc			;0a07
	ld a,(0c51dh)		;0a08
	and 0dfh		;0a0b
	ret z			;0a0d
	rla			;0a0e
	jr c,L_0A19		;0a0f
	ld a,(0c502h)		;0a11
	and 003h		;0a14
	ret z			;0a16
	scf			;0a17
	ret			;0a18
L_0A19:
	ld a,(0c502h)		;0a19
	and 0c0h		;0a1c
	ret z			;0a1e
	scf			;0a1f
	ret			;0a20
L_0A21:
	ld a,(0c523h)		;0a21
	and a			;0a24
	ret nz			;0a25
	exx			;0a26
	ld b,000h		;0a27
	ld hl,0c550h		;0a29
	ld a,(0c511h)		;0a2c
	and a			;0a2f
	jr nz,L_0A35		;0a30
	ld hl,0c590h		;0a32
L_0A35:
	ld a,(hl)			;0a35
	and a			;0a36
	jr z,L_0A55		;0a37
	ld de,00023h		;0a39
	add hl,de			;0a3c
	ld a,(hl)			;0a3d
	cp 070h		;0a3e
	jr c,L_0A55		;0a40
	ld de,0ffe4h		;0a42
	add hl,de			;0a45
	ld c,(hl)			;0a46
	ld a,(0c524h)		;0a47
	and a			;0a4a
	ld a,00fh		;0a4b
	jr z,L_0A51		;0a4d
	ld a,0f0h		;0a4f
L_0A51:
	and c			;0a51
	jr c,L_0A55		;0a52
	inc b			;0a54
L_0A55:
	ld a,b			;0a55
	exx			;0a56
	sub 001h		;0a57
	ccf			;0a59
	ret			;0a5a
L_0A5B:
	ld a,(hl)			;0a5b
	dec a			;0a5c
	ld de,0000ah		;0a5d
	add hl,de			;0a60
	push hl			;0a61
	ld hl,04747h		;0a62
	call 08062h		;0a65   ; -> carg2 palabra_tabla
	pop de			;0a68
	ld bc,00008h		;0a69
	ldir		;0a6c
	ex de,hl			;0a6e
	ret			;0a6f
L_0A70:
	ld hl,(0c110h)		;0a70
	ld (0c535h),hl		;0a73
	ld hl,(0c112h)		;0a76
	ld (0c537h),hl		;0a79
	ld a,000h		;0a7c
	call L_0DA0		;0a7e
	ld (0c51dh),a		;0a81
	ld a,003h		;0a84
	call L_0DA0		;0a86
	ld (0c51eh),a		;0a89
	ld a,007h		;0a8c
	call 0806bh		;0a8e   ; -> carg2 suma_hl
	call L_0DE7		;0a91
	ld a,000h		;0a94
	jr c,L_0A99		;0a96
	inc a			;0a98
L_0A99:
	ld (0c533h),a		;0a99
	ld (0c537h),hl		;0a9c
	ret			;0a9f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0aa0..0x0aa4  (4 bytes)
DATA_0AA0:
	defb 0c9h,0edh,05fh,0c9h	; 0aa0

; ======================================================================
; CODIGO 0x0aa4..0x0bb8  (276 bytes)
; ======================================================================


L_0AA4:
	xor a			;0aa4
	ld (0c50ch),a		;0aa5
	ld ix,0c550h		;0aa8
	call L_0ABC		;0aac
	ld a,001h		;0aaf
	ld (0c50ch),a		;0ab1
	ld ix,0c590h		;0ab4
	call L_0ABC		;0ab8
	ret			;0abb
L_0ABC:
	inc (ix+028h)		;0abc
	ld a,(ix+000h)		;0abf
	and a			;0ac2
	ret z			;0ac3
	call L_11FD		;0ac4
	call L_0B1A		;0ac7
	call L_0B42		;0aca
	jr nz,L_0AD5		;0acd
	call L_0AEB		;0acf
	call L_0B09		;0ad2
L_0AD5:
	call L_0E8E		;0ad5
	call L_0E73		;0ad8
	call L_0F4A		;0adb
	call L_120A		;0ade
	call L_1367		;0ae1
	call L_15D6		;0ae4
	call L_171C		;0ae7
	ret			;0aea
L_0AEB:
	ld a,(ix+002h)		;0aeb
	cp 003h		;0aee
	ret z			;0af0
	call L_0B61		;0af1
	ret c			;0af4
	ld a,(ix+002h)		;0af5
	cp 001h		;0af8
	ret z			;0afa
	call L_0B4B		;0afb
	ret c			;0afe
	ld a,(ix+002h)		;0aff
	cp 002h		;0b02
	ret z			;0b04
	call L_0B56		;0b05
	ret			;0b08
L_0B09:
	ld a,(ix+002h)		;0b09
	and a			;0b0c
	ret z			;0b0d
	dec a			;0b0e
	jp z,L_0BB2		;0b0f
	dec a			;0b12
	jp z,L_0BBE		;0b13
	dec a			;0b16
	jp z,L_0BCA		;0b17
L_0B1A:
	ld a,006h		;0b1a
	call L_0D8E		;0b1c
	ld (ix+008h),a		;0b1f
	ld b,a			;0b22
	ld a,000h		;0b23
	call L_0D8E		;0b25
	ld (ix+02ch),a		;0b28
	ld (0c51eh),a		;0b2b
	ld a,b			;0b2e
	ld (0c51dh),a		;0b2f
	call L_0946		;0b32
	ld a,(0c521h)		;0b35
	ld (ix+030h),a		;0b38
	ld a,(0c520h)		;0b3b
	ld (ix+031h),a		;0b3e
	ret			;0b41
L_0B42:
	ld a,(ix+00dh)		;0b42
	dec a			;0b45
	ret z			;0b46
	ld (ix+00dh),a		;0b47
	ret			;0b4a
L_0B4B:
	ld a,(ix+008h)		;0b4b
	and 0c0h		;0b4e
	ret z			;0b50
	ld bc,00001h		;0b51
	jr L_0BA6		;0b54
L_0B56:
	ld a,(ix+008h)		;0b56
	and 020h		;0b59
	ret z			;0b5b
	ld bc,00002h		;0b5c
	jr L_0BA6		;0b5f
L_0B61:
	ld a,(0c50ch)		;0b61
	ld hl,0c550h		;0b64
	and a			;0b67
	jr nz,L_0B6D		;0b68
	ld hl,0c590h		;0b6a
L_0B6D:
	ld a,(hl)			;0b6d
	and a			;0b6e
	ret z			;0b6f
	ld de,00017h		;0b70
	add hl,de			;0b73
	ld e,(hl)			;0b74
	inc l			;0b75
	ld d,(hl)			;0b76
	ld l,(ix+017h)		;0b77
	ld h,(ix+018h)		;0b7a
	call L_17E3		;0b7d
	ret nc			;0b80
	ex de,hl			;0b81
	or a			;0b82
	sbc hl,de		;0b83
	ld a,l			;0b85
	cp 003h		;0b86
	ret nc			;0b88
	ld a,(0c50ch)		;0b89
	ld hl,0c557h		;0b8c
	and a			;0b8f
	jr nz,L_0B95		;0b90
	ld hl,0c597h		;0b92
L_0B95:
	ld a,(ix+007h)		;0b95
	and (hl)			;0b98
	ret z			;0b99
	ld bc,00103h		;0b9a
	ld a,(ix+023h)		;0b9d
	cp 060h		;0ba0
	jr c,L_0BA6		;0ba2
	ld b,002h		;0ba4
L_0BA6:
	ld (ix+00eh),b		;0ba6
	ld (ix+002h),c		;0ba9
	xor a			;0bac
	ld (ix+001h),a		;0bad
	ccf			;0bb0
	ret			;0bb1
L_0BB2:
	ld a,(ix+00ah)		;0bb2
	call 08075h		;0bb5   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0bb8..0x0bbe  (6 bytes)
DATA_0BB8:
	defb 0d7h,00bh,0ebh,00bh,0fbh,00bh	; 0bb8

; ======================================================================
; CODIGO 0x0bbe..0x0bc4  (6 bytes)
; ======================================================================


L_0BBE:
	ld a,(ix+00bh)		;0bbe
	call 08075h		;0bc1   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0bc4..0x0bca  (6 bytes)
DATA_0BC4:
	defb 007h,00ch,008h,00ch,018h,00ch	; 0bc4

; ======================================================================
; CODIGO 0x0bca..0x0bd1  (7 bytes)
; ======================================================================


L_0BCA:
	ld a,(ix+00eh)		;0bca
	dec a			;0bcd
	call 08075h		;0bce   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0bd1..0x0bd7  (6 bytes)
DATA_0BD1:
	defb 024h,00ch,02eh,00ch,036h,00ch	; 0bd1

; ======================================================================
; CODIGO 0x0bd7..0x0bdd  (6 bytes)
; ======================================================================


L_0BD7:
	ld a,(ix+001h)		;0bd7
	call 08075h		;0bda   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0bdd..0x0beb  (14 bytes)
DATA_0BDD:
	defb 040h,00ch,046h,00ch,04dh,00ch,05dh,00ch,063h,00ch,068h,00ch,075h,00ch	; 0bdd  @.F.M.].c.h.u.

; ======================================================================
; CODIGO 0x0beb..0x0bf1  (6 bytes)
; ======================================================================


L_0BEB:
	ld a,(ix+001h)		;0beb
	call 08075h		;0bee   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0bf1..0x0bfb  (10 bytes)
DATA_0BF1:
	defb 040h,00ch,046h,00ch,04dh,00ch,05dh,00ch,075h,00ch	; 0bf1  @.F.M.].u.

; ======================================================================
; CODIGO 0x0bfb..0x0c01  (6 bytes)
; ======================================================================


L_0BFB:
	ld a,(ix+001h)		;0bfb
	call 08075h		;0bfe   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c01..0x0c07  (6 bytes)
DATA_0C01:
	defb 040h,00ch,046h,00ch,075h,00ch	; 0c01

; ======================================================================
; CODIGO 0x0c07..0x0c12  (11 bytes)
; ======================================================================


L_0C07:
	ret			;0c07
L_0C08:
	call L_0D88		;0c08
	ret z			;0c0b
	ld a,(ix+001h)		;0c0c
	call 08075h		;0c0f   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c12..0x0c18  (6 bytes)
DATA_0C12:
	defb 082h,00ch,08dh,00ch,096h,00ch	; 0c12

; ======================================================================
; CODIGO 0x0c18..0x0c1e  (6 bytes)
; ======================================================================


L_0C18:
	ld a,(ix+001h)		;0c18
	call 08075h		;0c1b   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c1e..0x0c24  (6 bytes)
DATA_0C1E:
	defb 082h,00ch,09dh,00ch,0a6h,00ch	; 0c1e

; ======================================================================
; CODIGO 0x0c24..0x0c2a  (6 bytes)
; ======================================================================


L_0C24:
	ld a,(ix+001h)		;0c24
	call 08075h		;0c27   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c2a..0x0c2e  (4 bytes)
DATA_0C2A:
	defb 0adh,00ch,0b3h,00ch	; 0c2a

; ======================================================================
; CODIGO 0x0c2e..0x0c34  (6 bytes)
; ======================================================================


L_0C2E:
	ld a,(ix+001h)		;0c2e
	call 08075h		;0c31   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c34..0x0c36  (2 bytes)
DATA_0C34:
	defb 0bah,00ch	; 0c34

; ======================================================================
; CODIGO 0x0c36..0x0c3c  (6 bytes)
; ======================================================================


L_0C36:
	ld a,(ix+001h)		;0c36
	call 08075h		;0c39   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c3c..0x0c40  (4 bytes)
DATA_0C3C:
	defb 0c0h,00ch,0c3h,00ch	; 0c3c

; ======================================================================
; CODIGO 0x0c40..0x0dc5  (389 bytes)
; ======================================================================


L_0C40:
	call L_0CD8		;0c40
	jp L_0CD4		;0c43
L_0C46:
	call L_0D20		;0c46
	ret nc			;0c49
	jp L_0CD4		;0c4a
L_0C4D:
	call L_0D62		;0c4d
	ld a,003h		;0c50
	call L_0D8E		;0c52
	and 0c0h		;0c55
	ret nz			;0c57
	call L_0CFC		;0c58
	jr L_0CD4		;0c5b
L_0C5D:
	call L_0D20		;0c5d
	ret nc			;0c60
	jr L_0CD4		;0c61
L_0C63:
	call L_0CD8		;0c63
	jr L_0CD4		;0c66
L_0C68:
	call L_0D6C		;0c68
	ld a,002h		;0c6b
	call L_0D8E		;0c6d
	and 020h		;0c70
	ret nz			;0c72
	jr L_0CD4		;0c73
L_0C75:
	call L_0D62		;0c75
	ld a,000h		;0c78
	call L_0D8E		;0c7a
	and 020h		;0c7d
	ret z			;0c7f
	jr L_0CC6		;0c80
L_0C82:
	ld a,(ix+023h)		;0c82
	cp 058h		;0c85
	jp nc,L_0CC6		;0c87
	jp L_0CD4		;0c8a
L_0C8D:
	call L_0D76		;0c8d
	ld (ix+006h),a		;0c90
	jp L_0CD4		;0c93
L_0C96:
	call L_0D20		;0c96
	ret nc			;0c99
	jp L_0CC6		;0c9a
L_0C9D:
	ld a,(0c502h)		;0c9d
	ld (ix+006h),a		;0ca0
	jp L_0CD4		;0ca3
L_0CA6:
	call L_0D20		;0ca6
	ret nc			;0ca9
	jp L_0CC6		;0caa
L_0CAD:
	call L_0E43		;0cad
	jp L_0CD4		;0cb0
L_0CB3:
	call L_0D20		;0cb3
	ret nc			;0cb6
	jp L_0CC6		;0cb7
L_0CBA:
	call L_0E5C		;0cba
	jp L_0CC6		;0cbd
L_0CC0:
	jp L_0CD4		;0cc0
L_0CC3:
	jp L_0CC6		;0cc3
L_0CC6:
	xor a			;0cc6
	ld (ix+001h),a		;0cc7
	ld (ix+002h),a		;0cca
	ld (ix+006h),a		;0ccd
	ld (ix+00eh),a		;0cd0
	ret			;0cd3
L_0CD4:
	inc (ix+001h)		;0cd4
	ret			;0cd7
L_0CD8:
	ld bc,0030ch		;0cd8
	ld d,007h		;0cdb
	ld a,(ix+008h)		;0cdd
	rla			;0ce0
	jr c,L_0CE8		;0ce1
	ld bc,0c030h		;0ce3
	ld d,0e0h		;0ce6
L_0CE8:
	ld a,(ix+023h)		;0ce8
	cp 058h		;0ceb
	jr c,L_0CF7		;0ced
	ld a,(0c502h)		;0cef
	and d			;0cf2
	and a			;0cf3
	jr z,L_0CF7		;0cf4
	ld b,c			;0cf6
L_0CF7:
	ld a,b			;0cf7
	ld (ix+006h),a		;0cf8
	ret			;0cfb
L_0CFC:
	ld bc,0c030h		;0cfc
	ld d,0e0h		;0cff
	ld a,(ix+008h)		;0d01
	rla			;0d04
	jr c,L_0D0C		;0d05
	ld bc,0030ch		;0d07
	ld d,007h		;0d0a
L_0D0C:
	ld a,(ix+023h)		;0d0c
	cp 058h		;0d0f
	jr c,L_0D1B		;0d11
	ld a,(0c502h)		;0d13
	and d			;0d16
	and a			;0d17
	jr z,L_0D1B		;0d18
	ld b,c			;0d1a
L_0D1B:
	ld a,b			;0d1b
	ld (ix+006h),a		;0d1c
	ret			;0d1f
L_0D20:
	ld a,(ix+006h)		;0d20
	ld b,a			;0d23
	and (ix+007h)		;0d24
	jr nz,L_0D3C		;0d27
L_0D29:
	ld a,b			;0d29
	cp (ix+007h)		;0d2a
	ld a,(ix+00ch)		;0d2d
	jr c,L_0D34		;0d30
	neg		;0d32
L_0D34:
	add a,(ix+009h)		;0d34
	ld (ix+009h),a		;0d37
	or a			;0d3a
	ret			;0d3b
L_0D3C:
	ld a,(ix+009h)		;0d3c
	ld b,a			;0d3f
	and a			;0d40
	jr z,L_0D5C		;0d41
	ld c,000h		;0d43
	rl b		;0d45
	jr nc,L_0D4C		;0d47
	neg		;0d49
	inc c			;0d4b
L_0D4C:
	sub (ix+00ch)		;0d4c
	jr c,L_0D5C		;0d4f
	srl c		;0d51
	jr nc,L_0D57		;0d53
	neg		;0d55
L_0D57:
	ld (ix+009h),a		;0d57
	or a			;0d5a
	ret			;0d5b
L_0D5C:
	ld (ix+009h),000h		;0d5c
	scf			;0d60
	ret			;0d61
L_0D62:
	ld a,(ix+007h)		;0d62
	ld b,a			;0d65
	and (ix+006h)		;0d66
	ret nz			;0d69
	jr L_0D29		;0d6a
L_0D6C:
	call L_0D3C		;0d6c
	ld a,(ix+006h)		;0d6f
	call L_0D29		;0d72
	ret			;0d75
L_0D76:
	call L_0E40		;0d76
	and 007h		;0d79
	jr z,L_0D84		;0d7b
	ld b,a			;0d7d
	ld a,001h		;0d7e
L_0D80:
	rla			;0d80
	djnz L_0D80		;0d81
	ret			;0d83
L_0D84:
	ld a,(ix+007h)		;0d84
	ret			;0d87
L_0D88:
	call L_0E40		;0d88
	and 001h		;0d8b
	ret			;0d8d
L_0D8E:
	exx			;0d8e
	call L_0DAE		;0d8f
	ld l,(ix+029h)		;0d92
	ld h,(ix+02ah)		;0d95
	call L_0DDA		;0d98
	call L_0DB6		;0d9b
	exx			;0d9e
	ret			;0d9f
L_0DA0:
	push hl			;0da0
	ex de,hl			;0da1
	call L_0DAE		;0da2
	ex de,hl			;0da5
	call L_0DDA		;0da6
	call L_0DB6		;0da9
	pop hl			;0dac
	ret			;0dad
L_0DAE:
	ld hl,00dc5h		;0dae
	call 0806bh		;0db1   ; -> carg2 suma_hl
	ld a,(hl)			;0db4
	ret			;0db5
L_0DB6:
	and 03fh		;0db6
	ld c,a			;0db8
	call L_0DCC		;0db9
	cp c			;0dbc
	jr z,L_0DC1		;0dbd
	neg		;0dbf
L_0DC1:
	and 01fh		;0dc1
	or b			;0dc3
	ret			;0dc4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0dc5..0x0dcc  (7 bytes)
DATA_0DC5:
	defb 000h,003h,006h,008h,00ah,00ch,00eh	; 0dc5

; ======================================================================
; CODIGO 0x0dcc..0x1056  (650 bytes)
; ======================================================================


L_0DCC:
	ld b,020h		;0dcc
	and a			;0dce
	ret z			;0dcf
	sla b		;0dd0
	bit 5,a		;0dd2
	ret z			;0dd4
	or 0e0h		;0dd5
	sla b		;0dd7
	ret			;0dd9
L_0DDA:
	call 0806bh		;0dda   ; -> carg2 suma_hl
	call L_0DE7		;0ddd
	ex de,hl			;0de0
	ld hl,0cc02h		;0de1
	add hl,de			;0de4
	ld a,(hl)			;0de5
	ret			;0de6
L_0DE7:
	push de			;0de7
	ld de,(0cc00h)		;0de8
	call L_17E3		;0dec
	jr c,L_0DF4		;0def
	and a			;0df1
	sbc hl,de		;0df2
L_0DF4:
	pop de			;0df4
	ret			;0df5
L_0DF6:
	call L_0E34		;0df6
	call L_0E00		;0df9
	ld (0c502h),a		;0dfc
	ret			;0dff
L_0E00:
	ld c,000h		;0e00
	ld a,(0c404h)		;0e02
	sub 080h		;0e05
	ld d,a			;0e07
	rla			;0e08
	ld a,d			;0e09
	jr nc,L_0E0E		;0e0a
	neg		;0e0c
L_0E0E:
	cp 040h		;0e0e
	jr nc,L_0E29		;0e10
L_0E12:
	sub 010h		;0e12
	inc c			;0e14
	jr nc,L_0E12		;0e15
	ld b,c			;0e17
	ld a,d			;0e18
	and 080h		;0e19
	jr nz,L_0E23		;0e1b
	ld a,010h		;0e1d
L_0E1F:
	rra			;0e1f
	djnz L_0E1F		;0e20
	ret			;0e22
L_0E23:
	ld a,008h		;0e23
L_0E25:
	rlca			;0e25
	djnz L_0E25		;0e26
	ret			;0e28
L_0E29:
	ld c,080h		;0e29
	ld a,d			;0e2b
	and 080h		;0e2c
	jr nz,L_0E32		;0e2e
	ld c,001h		;0e30
L_0E32:
	ld a,c			;0e32
	ret			;0e33
L_0E34:
	ld a,000h		;0e34
	ld hl,(0c112h)		;0e36
	call L_0DA0		;0e39
	ld (0c507h),a		;0e3c
	ret			;0e3f
L_0E40:
	ld a,r		;0e40
	ret			;0e42
L_0E43:
	ld hl,0c557h		;0e43
	ld a,(0c50ch)		;0e46
	and a			;0e49
	jr z,L_0E4F		;0e4a
	ld hl,0c597h		;0e4c
L_0E4F:
	ld a,(hl)			;0e4f
	and 0f0h		;0e50
	ld a,001h		;0e52
	jr nz,L_0E58		;0e54
	ld a,080h		;0e56
L_0E58:
	ld (ix+006h),a		;0e58
	ret			;0e5b
L_0E5C:
	ld a,(ix+000h)		;0e5c
	ld b,00fh		;0e5f
	cp 005h		;0e61
	jr nc,L_0E6A		;0e63
	cp 002h		;0e65
	jr z,L_0E6A		;0e67
	inc b			;0e69
L_0E6A:
	ld (ix+033h),b		;0e6a
	ld a,008h		;0e6d
	ld (ix+034h),a		;0e6f
	ret			;0e72
L_0E73:
	ld a,(ix+009h)		;0e73
	ld b,a			;0e76
	and 080h		;0e77
	ld c,a			;0e79
	ld a,b			;0e7a
	jr z,L_0E7F		;0e7b
	neg		;0e7d
L_0E7F:
	ld b,010h		;0e7f
	cp b			;0e81
	ret c			;0e82
	ld a,c			;0e83
	and a			;0e84
	ld a,b			;0e85
	jr z,L_0E8A		;0e86
	neg		;0e88
L_0E8A:
	ld (ix+009h),a		;0e8a
	ret			;0e8d
L_0E8E:
	ld a,(ix+033h)		;0e8e
	cp 010h		;0e91
	jr z,L_0ED8		;0e93
	call L_0EBD		;0e95
	call L_0E9C		;0e98
	ret			;0e9b
L_0E9C:
	ld c,(ix+000h)		;0e9c
	dec c			;0e9f
	ld a,(ix+00fh)		;0ea0
	and a			;0ea3
	jr z,L_0EAF		;0ea4
	ld a,c			;0ea6
	ld hl,054c4h		;0ea7
	call 08062h		;0eaa   ; -> carg2 palabra_tabla
	jr L_0EB6		;0ead
L_0EAF:
	ld a,c			;0eaf
	ld hl,054d4h		;0eb0
	call 08062h		;0eb3   ; -> carg2 palabra_tabla
L_0EB6:
	ld (ix+010h),l		;0eb6
	ld (ix+011h),h		;0eb9
	ret			;0ebc
L_0EBD:
	call L_0F02		;0ebd
	ld e,(ix+013h)		;0ec0
	ld d,(ix+014h)		;0ec3
	ld l,(ix+02eh)		;0ec6
	ld h,(ix+02fh)		;0ec9
	call L_17E3		;0ecc
	ld a,000h		;0ecf
	jr c,L_0ED4		;0ed1
	inc a			;0ed3
L_0ED4:
	ld (ix+00fh),a		;0ed4
	ret			;0ed7
L_0ED8:
	ld hl,0c55fh		;0ed8
	ld a,(0c50ch)		;0edb
	and a			;0ede
	jr nz,L_0EE4		;0edf
	ld hl,0c59fh		;0ee1
L_0EE4:
	ld e,(hl)			;0ee4
	inc l			;0ee5
	ld d,(hl)			;0ee6
	inc l			;0ee7
	ld c,(hl)			;0ee8
	inc l			;0ee9
	ld b,(hl)			;0eea
	inc l			;0eeb
	ld a,(hl)			;0eec
	inc l			;0eed
	ld h,(hl)			;0eee
	ld (ix+00fh),e		;0eef
	ld (ix+010h),d		;0ef2
	ld (ix+011h),c		;0ef5
	ld (ix+012h),b		;0ef8
	ld (ix+013h),a		;0efb
	ld (ix+014h),h		;0efe
	ret			;0f01
L_0F02:
	call L_0996		;0f02
	ld c,(ix+000h)		;0f05
	ld a,(ix+030h)		;0f08
	call 08062h		;0f0b   ; -> carg2 palabra_tabla
	ld a,c			;0f0e
	dec a			;0f0f
	call 08062h		;0f10   ; -> carg2 palabra_tabla
	call L_0F28		;0f13
	add hl,de			;0f16
	ld e,(hl)			;0f17
	inc hl			;0f18
	ld d,(hl)			;0f19
	call L_0F2F		;0f1a
	add hl,de			;0f1d
	call L_0F3A		;0f1e
	ld (ix+02eh),l		;0f21
	ld (ix+02fh),h		;0f24
	ret			;0f27
L_0F28:
	ld a,(ix+031h)		;0f28
	ld d,a			;0f2b
	ld e,000h		;0f2c
	ret			;0f2e
L_0F2F:
	ld hl,00000h		;0f2f
	ld a,(ix+03ah)		;0f32
	rra			;0f35
	ret nc			;0f36
	ld h,0f0h		;0f37
	ret			;0f39
L_0F3A:
	ld a,(0c449h)		;0f3a
	cp 003h		;0f3d
	ret nz			;0f3f
	ex de,hl			;0f40
	ld a,h			;0f41
	ld h,000h		;0f42
	ld l,a			;0f44
	call L_1811		;0f45
	add hl,de			;0f48
	ret			;0f49
L_0F4A:
	call L_0F66		;0f4a
	call L_0F88		;0f4d
	call L_0F96		;0f50
	call L_0FE6		;0f53
	call L_1074		;0f56
	call L_10F1		;0f59
	call L_112F		;0f5c
	call L_1151		;0f5f
	call L_12CB		;0f62
	ret			;0f65
L_0F66:
	ld a,(ix+000h)		;0f66
	ld e,(ix+013h)		;0f69
	ld d,(ix+014h)		;0f6c
	ld l,(ix+010h)		;0f6f
	ld h,(ix+011h)		;0f72
	add hl,de			;0f75
	ld de,0f000h		;0f76
	call L_17E3		;0f79
	jr c,L_0F81		;0f7c
	ld hl,00000h		;0f7e
L_0F81:
	ld (ix+013h),l		;0f81
	ld (ix+014h),h		;0f84
	ret			;0f87
L_0F88:
	ld l,(ix+013h)		;0f88
	ld h,(ix+014h)		;0f8b
	add hl,hl			;0f8e
	ld (ix+026h),l		;0f8f
	ld (ix+027h),h		;0f92
	ret			;0f95
L_0F96:
	ld a,(ix+009h)		;0f96
	call L_185E		;0f99
	ld b,a			;0f9c
	ld a,05ah		;0f9d
	sub b			;0f9f
	call L_106C		;0fa0
	ld e,(ix+026h)		;0fa3
	ld d,(ix+027h)		;0fa6
	call L_17F9		;0fa9
	ld c,h			;0fac
	ld b,a			;0fad
	ld de,00000h		;0fae
	ld hl,0c5d0h		;0fb1
	call L_17E9		;0fb4
	inc hl			;0fb7
	ld c,(ix+015h)		;0fb8
	ld b,(ix+016h)		;0fbb
	ld e,(ix+017h)		;0fbe
	ld d,(ix+018h)		;0fc1
	call L_17E9		;0fc4
	call L_1819		;0fc7
	ld hl,0c5d0h		;0fca
	call L_17F1		;0fcd
	ex de,hl			;0fd0
	call L_0DE7		;0fd1
	jr c,L_0FD9		;0fd4
	dec (ix+01dh)		;0fd6
L_0FD9:
	ld (ix+015h),c		;0fd9
	ld (ix+016h),b		;0fdc
	ld (ix+017h),l		;0fdf
	ld (ix+018h),h		;0fe2
	ret			;0fe5
L_0FE6:
	ld a,(ix+009h)		;0fe6
	ld b,a			;0fe9
	ex af,af'			;0fea
	ld a,b			;0feb
	and 080h		;0fec
	ld a,b			;0fee
	jr z,L_0FF3		;0fef
	neg		;0ff1
L_0FF3:
	call L_106C		;0ff3
	ld e,(ix+026h)		;0ff6
	ld d,(ix+027h)		;0ff9
	call L_17F9		;0ffc
	ld l,h			;0fff
	ld h,a			;1000
	ex af,af'			;1001
	and 080h		;1002
	ld b,000h		;1004
	ex af,af'			;1006
	call L_1055		;1007
	ex af,af'			;100a
	jr z,L_1017		;100b
	ld a,l			;100d
	add a,h			;100e
	and a			;100f
	jr z,L_1017		;1010
	ld b,0ffh		;1012
	call L_1811		;1014
L_1017:
	ld e,(ix+019h)		;1017
	ld d,(ix+01ah)		;101a
	ld c,(ix+01bh)		;101d
	call L_1844		;1020
	ld (ix+019h),l		;1023
	ld (ix+01ah),h		;1026
	ld (ix+01bh),b		;1029
	call L_1030		;102c
	ret			;102f
L_1030:
	ld de,000a0h		;1030
	ld l,(ix+01ah)		;1033
	ld a,(ix+01bh)		;1036
	ld h,a			;1039
	and 080h		;103a
	jr z,L_1048		;103c
	ld de,0ff60h		;103e
	call L_17E3		;1041
	jr nc,L_104E		;1044
	jr L_104D		;1046
L_1048:
	call L_17E3		;1048
	jr c,L_104E		;104b
L_104D:
	ex de,hl			;104d
L_104E:
	ld (ix+01ah),l		;104e
	ld (ix+01bh),h		;1051
	ret			;1054
L_1055:
	ret			;1055

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1056..0x106c  (22 bytes)
DATA_1056:
	defb 0ddh,07eh,008h,079h,0a7h,0c8h,079h,0e6h,01fh,0cbh,011h,01eh,000h,030h,002h,0edh	; 1056  .~.y..y......0..
	defb 044h,00fh,00fh,057h,019h,0c9h	; 1066

; ======================================================================
; CODIGO 0x106c..0x11ef  (387 bytes)
; ======================================================================


L_106C:
	ld hl,05335h		;106c
	call 0806bh		;106f   ; -> carg2 suma_hl
	ld c,(hl)			;1072
	ret			;1073
L_1074:
	ld a,(0c047h)		;1074
	cp 003h		;1077
	jr nz,L_10BD		;1079
	ld a,(0c111h)		;107b
	ld c,a			;107e
	ld de,(0c112h)		;107f
	ld a,(ix+016h)		;1083
	ld l,(ix+017h)		;1086
	ld h,(ix+018h)		;1089
	sub c			;108c
	ld c,a			;108d
	sbc hl,de		;108e
	ld b,l			;1090
	ld a,h			;1091
	and a			;1092
	jr z,L_10A6		;1093
	jp p,L_10A4		;1095
	ld de,(0cc00h)		;1098
	add hl,de			;109c
	ld a,h			;109d
	and a			;109e
	jr nz,L_10A4		;109f
	ld b,l			;10a1
	jr L_10A6		;10a2
L_10A4:
	ld b,0ffh		;10a4
L_10A6:
	ld (ix+01fh),c		;10a6
	ld (ix+020h),b		;10a9
	ld a,b			;10ac
	cp 008h		;10ad
	ret c			;10af
	ld (ix+000h),000h		;10b0
	ld (ix+023h),0ffh		;10b4
	ld (ix+005h),0ffh		;10b8
	ret			;10bc
L_10BD:
	ld c,(ix+015h)		;10bd
	ld b,(ix+016h)		;10c0
	ld e,(ix+017h)		;10c3
	ld d,(ix+018h)		;10c6
	ld a,(0c101h)		;10c9
	cp (ix+01dh)		;10cc
	jr z,L_10D6		;10cf
	ld hl,(0cc00h)		;10d1
	add hl,de			;10d4
	ex de,hl			;10d5
L_10D6:
	ld hl,0c5d0h		;10d6
	call L_17E9		;10d9
	ld bc,(0c110h)		;10dc
	ld de,(0c112h)		;10e0
	ld hl,0c5d0h		;10e4
	call L_184E		;10e7
	ld (ix+01fh),b		;10ea
	ld (ix+020h),e		;10ed
	ret			;10f0
L_10F1:
	ld l,(ix+01ah)		;10f1
	ld h,(ix+01bh)		;10f4
	ld (ix+021h),l		;10f7
	ld (ix+022h),h		;10fa
	call L_1104		;10fd
	ld (ix+007h),c		;1100
	ret			;1103
L_1104:
	ld a,h			;1104
	rla			;1105
	ld a,l			;1106
	jr nc,L_110B		;1107
	neg		;1109
L_110B:
	ld e,000h		;110b
	ld b,003h		;110d
L_110F:
	sub 030h		;110f
	jr c,L_1116		;1111
	inc e			;1113
	djnz L_110F		;1114
L_1116:
	ld b,e			;1116
	ld a,h			;1117
	rla			;1118
	jr c,L_1125		;1119
	ld c,008h		;111b
	ld a,e			;111d
	and a			;111e
	ret z			;111f
L_1120:
	srl c		;1120
	djnz L_1120		;1122
	ret			;1124
L_1125:
	ld c,010h		;1125
	ld a,e			;1127
	and a			;1128
	ret z			;1129
L_112A:
	sla c		;112a
	djnz L_112A		;112c
	ret			;112e
L_112F:
	ld a,(ix+023h)		;112f
	ld (ix+02dh),a		;1132
	ld e,(ix+01fh)		;1135
	ld d,(ix+020h)		;1138
	ld hl,00113h		;113b
	add hl,de			;113e
	ld b,h			;113f
	ld c,l			;1140
	ld de,04e20h		;1141
	call L_182A		;1144
	ld a,e			;1147
	add a,038h		;1148
	exx			;114a
	ld d,a			;114b
	exx			;114c
	ld (ix+023h),a		;114d
	ret			;1150
L_1151:
	call L_11AB		;1151
	ld l,(ix+021h)		;1154
	ld h,(ix+022h)		;1157
	ld a,h			;115a
	and 080h		;115b
	push af			;115d
	call nz,L_1811		;115e
	ld c,e			;1161
	ex de,hl			;1162
	call L_17F9		;1163
	ld d,a			;1166
	ld e,h			;1167
	ld c,075h		;1168
	call L_17F9		;116a
	ld l,h			;116d
	ld h,000h		;116e
	pop af			;1170
	call nz,L_1811		;1171
	push hl			;1174
	ld hl,0d820h		;1175
	exx			;1178
	ld a,d			;1179
	exx			;117a
	sub 040h		;117b
	call 08062h		;117d   ; -> carg2 palabra_tabla
	ld a,h			;1180
	add hl,hl			;1181
	and 080h		;1182
	ld l,h			;1184
	ld h,000h		;1185
	jr z,L_118B		;1187
	ld h,0ffh		;1189
L_118B:
	pop de			;118b
	add hl,de			;118c
	ld de,00082h		;118d
	add hl,de			;1190
	ld (ix+024h),l		;1191
	ld (ix+025h),h		;1194
	ld a,l			;1197
	cp 010h		;1198
	jr c,L_11A5		;119a
	cp 0f0h		;119c
	jr nc,L_11A5		;119e
	xor a			;11a0
	ld (0c506h),a		;11a1
	ret			;11a4
L_11A5:
	ld a,001h		;11a5
	ld (ix+025h),a		;11a7
	ret			;11aa
L_11AB:
	exx			;11ab
	ld a,d			;11ac
	exx			;11ad
	sub 040h		;11ae
	ld b,a			;11b0
	ld a,(0c190h)		;11b1
	and a			;11b4
	jr z,L_11CF		;11b5
	cp 00fh		;11b7
	jr nc,L_11CF		;11b9
	ld d,a			;11bb
	dec a			;11bc
	ld hl,011efh		;11bd
	call 0806bh		;11c0   ; -> carg2 suma_hl
	ld c,(hl)			;11c3
	inc c			;11c4
	call L_11D8		;11c5
	ld a,b			;11c8
	cp c			;11c9
	jr nc,L_11CF		;11ca
	ld b,a			;11cc
	jr L_11D2		;11cd
L_11CF:
	ld hl,05390h		;11cf
L_11D2:
	ld a,b			;11d2
	call 0806bh		;11d3   ; -> carg2 suma_hl
	ld e,(hl)			;11d6
	ret			;11d7
L_11D8:
	ld a,d			;11d8
	ld hl,053d8h		;11d9
	cp 003h		;11dc
	ret c			;11de
	ld hl,053e4h		;11df
	cp 005h		;11e2
	ret c			;11e4
	ld hl,053f9h		;11e5
	cp 008h		;11e8
	ret c			;11ea
	ld hl,0541ch		;11eb
	ret			;11ee

; ----------------------------------------------------------------------
; DATOS sin identificar  0x11ef..0x11fd  (14 bytes)
DATA_11EF:
	defb 00bh,00bh,014h,014h,020h,020h,020h,024h,024h,024h,024h,024h,024h,024h	; 11ef  ....   $$$$$$$

; ======================================================================
; CODIGO 0x11fd..0x122c  (47 bytes)
; ======================================================================


L_11FD:
	ld l,(ix+017h)		;11fd
	ld h,(ix+018h)		;1200
	ld (ix+029h),l		;1203
	ld (ix+02ah),h		;1206
	ret			;1209
L_120A:
	ld a,(ix+033h)		;120a
	and a			;120d
	jr nz,L_1228		;120e
	ld a,(ix+032h)		;1210
	and a			;1213
	ret z			;1214
	ld (ix+033h),a		;1215
	ld a,008h		;1218
	ld (ix+034h),a		;121a
	xor a			;121d
	ld (ix+001h),a		;121e
	ld (ix+002h),a		;1221
	ld (ix+009h),a		;1224
	ret			;1227
L_1228:
	dec a			;1228
	call 08075h		;1229   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x122c..0x124c  (32 bytes)
DATA_122C:
	defb 05eh,012h,06bh,012h,073h,012h,059h,012h,059h,012h,073h,012h,05eh,012h,06bh,012h	; 122c  ^.k.s.Y.Y.s.^.k.
	defb 066h,012h,04ch,012h,051h,012h,073h,012h,073h,012h,078h,012h,080h,012h,080h,012h	; 123c  f.L.Q.s.s.x.....

; ======================================================================
; CODIGO 0x124c..0x1371  (293 bytes)
; ======================================================================


L_124C:
	call L_1291		;124c
	jr L_1282		;124f
L_1251:
	call L_1291		;1251
	call L_12A7		;1254
	jr L_1282		;1257
L_1259:
	call L_12A7		;1259
	jr L_1282		;125c
L_125E:
	call L_1296		;125e
	call L_12A7		;1261
	jr L_1282		;1264
L_1266:
	call L_1296		;1266
	jr L_1282		;1269
L_126B:
	call L_1296		;126b
	call L_12AE		;126e
	jr L_1282		;1271
L_1273:
	call L_12AE		;1273
	jr L_1282		;1276
L_1278:
	call L_1291		;1278
	call L_12AE		;127b
	jr L_1282		;127e
L_1280:
	jr L_1282		;1280
L_1282:
	dec (ix+034h)		;1282
	ld a,(ix+034h)		;1285
	and a			;1288
	ret nz			;1289
	ld (ix+032h),a		;128a
	ld (ix+033h),a		;128d
	ret			;1290
L_1291:
	ld de,00020h		;1291
	jr L_1299		;1294
L_1296:
	ld de,0ffd0h		;1296
L_1299:
	ld l,(ix+016h)		;1299
	ld h,(ix+017h)		;129c
	add hl,de			;129f
	ld (ix+016h),l		;12a0
	ld (ix+017h),h		;12a3
	ret			;12a6
L_12A7:
	ld de,00010h		;12a7
	ld c,020h		;12aa
	jr L_12B3		;12ac
L_12AE:
	ld c,040h		;12ae
	ld de,0fff0h		;12b0
L_12B3:
	ld l,(ix+01ah)		;12b3
	ld h,(ix+01bh)		;12b6
	add hl,de			;12b9
	ld (ix+01ah),l		;12ba
	ld (ix+01bh),h		;12bd
	ld a,(ix+004h)		;12c0
	or c			;12c3
	ld (ix+004h),a		;12c4
	call L_1030		;12c7
	ret			;12ca
L_12CB:
	call L_12DC		;12cb
	ld (ix+004h),b		;12ce
	call L_1313		;12d1
	ld a,(ix+004h)		;12d4
	add a,c			;12d7
	ld (ix+004h),a		;12d8
	ret			;12db
L_12DC:
	ld a,(0c190h)		;12dc
	cp 004h		;12df
	jr c,L_12E7		;12e1
	cp 00fh		;12e3
	jr c,L_1301		;12e5
L_12E7:
	ld a,(ix+023h)		;12e7
	ld b,000h		;12ea
	cp 070h		;12ec
	ret nc			;12ee
	ld b,001h		;12ef
	cp 060h		;12f1
	ret nc			;12f3
	ld b,002h		;12f4
	cp 054h		;12f6
	ret nc			;12f8
	ld b,003h		;12f9
	cp 048h		;12fb
	ret nc			;12fd
	ld b,004h		;12fe
	ret			;1300
L_1301:
	ld a,(ix+023h)		;1301
	ld b,000h		;1304
	cp 070h		;1306
	ret nc			;1308
	ld b,001h		;1309
	cp 060h		;130b
	ret nc			;130d
	ld b,002h		;130e
	cp 054h		;1310
	ret			;1312
L_1313:
	ld c,000h		;1313
	ld a,(ix+033h)		;1315
	and a			;1318
	jr z,L_131E		;1319
	cp 00fh		;131b
	ret c			;131d
L_131E:
	ld a,(ix+02ch)		;131e
	ld b,a			;1321
	and 0c0h		;1322
	jr nz,L_1357		;1324
	ld a,b			;1326
	and 01fh		;1327
	cp 004h		;1329
	jr c,L_1335		;132b
	ld a,(0c507h)		;132d
	ld b,a			;1330
	and 0c0h		;1331
	jr nz,L_1350		;1333
L_1335:
	ld a,(0c408h)		;1335
	ld d,(ix+024h)		;1338
	ld e,d			;133b
	cp d			;133c
	jr nc,L_1342		;133d
	ld b,a			;133f
	ld a,d			;1340
	ld d,b			;1341
L_1342:
	sub d			;1342
	cp 018h		;1343
	ret c			;1345
	ld a,e			;1346
	cp 080h		;1347
	set 4,c		;1349
	jr nc,L_134F		;134b
	sla c		;134d
L_134F:
	ret			;134f
L_1350:
	set 4,c		;1350
	rla			;1352
	ret c			;1353
	sla c		;1354
	ret			;1356
L_1357:
	call L_1350		;1357
	ld a,b			;135a
	and 01fh		;135b
	cp 007h		;135d
	ret c			;135f
	ld a,c			;1360
	add a,010h		;1361
	add a,010h		;1363
	ld c,a			;1365
	ret			;1366
L_1367:
	ld a,(ix+000h)		;1367
	cp 005h		;136a
	ret nc			;136c
	dec a			;136d
	call 08075h		;136e   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1371..0x1379  (8 bytes)
DATA_1371:
	defb 079h,013h,0b2h,013h,0d7h,013h,0d8h,013h	; 1371  y.......

; ======================================================================
; CODIGO 0x1379..0x143a  (193 bytes)
; ======================================================================


L_1379:
	ld a,(0c407h)		;1379
	sub (ix+023h)		;137c
	bit 7,a		;137f
	jr z,L_1385		;1381
	neg		;1383
L_1385:
	cp 020h		;1385
	jr c,L_139C		;1387
	ld a,(ix+038h)		;1389
	inc a			;138c
	cp 010h		;138d
	jr c,L_1398		;138f
	xor a			;1391
	ld (ix+039h),a		;1392
	ld (ix+03ah),a		;1395
L_1398:
	ld (ix+038h),a		;1398
	ret			;139b
L_139C:
	ld a,(ix+039h)		;139c
	inc a			;139f
	cp 030h		;13a0
	jr c,L_13AA		;13a2
	ld a,003h		;13a4
	ld (ix+03ah),a		;13a6
	xor a			;13a9
L_13AA:
	ld (ix+039h),a		;13aa
	xor a			;13ad
	ld (ix+038h),a		;13ae
	ret			;13b1
L_13B2:
	ld c,000h		;13b2
	ld a,(0c512h)		;13b4
	cp 001h		;13b7
	jr z,L_13D3		;13b9
	ld hl,0c590h		;13bb
	ld a,(0c550h)		;13be
	cp 002h		;13c1
	jr nz,L_13C8		;13c3
	ld hl,0c550h		;13c5
L_13C8:
	ld de,00023h		;13c8
	add hl,de			;13cb
	ld a,(hl)			;13cc
	cp (ix+023h)		;13cd
	jr nc,L_13D3		;13d0
	inc c			;13d2
L_13D3:
	ld (ix+03ah),c		;13d3
	ret			;13d6
L_13D7:
	ret			;13d7
L_13D8:
	ret			;13d8
L_13D9:
	ld a,(0c047h)		;13d9
	cp 003h		;13dc
	jr nz,$+108		;13de
	ld a,(0c1e0h)		;13e0
	sub 00fh		;13e3
	jr z,L_13EA		;13e5
	ld a,(0c09dh)		;13e7
L_13EA:
	ld (0c550h),a		;13ea
	ld a,(0c1e1h)		;13ed
	ld hl,(0c1e2h)		;13f0
	add a,040h		;13f3
	jr nc,L_13F8		;13f5
	inc hl			;13f7
L_13F8:
	ld (0c566h),a		;13f8
	ld (0c567h),hl		;13fb
	ld a,(0c1e4h)		;13fe
	sub 080h		;1401
	ld h,000h		;1403
	jr nc,L_1408		;1405
	dec h			;1407
L_1408:
	ld l,a			;1408
	ld e,l			;1409
	ld d,h			;140a
	add hl,hl			;140b
	add hl,de			;140c
	ld (0c571h),hl		;140d
	ld ix,0c550h		;1410
	call L_1074		;1414
	ld a,(ix+000h)		;1417
	and a			;141a
	ret z			;141b
	call L_112F		;141c
	call L_1151		;141f
	call L_12DC		;1422
	ld a,(0c1e5h)		;1425
	ld hl,0143ah		;1428
	call 0806bh		;142b   ; -> carg2 suma_hl
	ld a,(hl)			;142e
	or b			;142f
	ld (ix+004h),a		;1430
	call L_15D6		;1433
	call L_144A		;1436
	ret			;1439

; ----------------------------------------------------------------------
; DATOS sin identificar  0x143a..0x144a  (16 bytes)
DATA_143A:
	defb 000h,010h,020h,030h,040h,030h,040h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; 143a  .. 0@0@0........

; ======================================================================
; CODIGO 0x144a..0x1570  (294 bytes)
; ======================================================================


L_144A:
	ld ix,0c550h		;144a
	ld b,000h		;144e
	call L_1459		;1450
	ld ix,0c590h		;1453
	ld b,001h		;1457
L_1459:
	ld hl,0c505h		;1459
	ld (hl),b			;145c
	call L_1467		;145d
	call L_1484		;1460
	call L_14F6		;1463
	ret			;1466
L_1467:
	ld a,(ix+004h)		;1467
	ld b,a			;146a
	and 00fh		;146b
	ld c,a			;146d
	add a,a			;146e
	add a,a			;146f
	add a,c			;1470
	ld c,a			;1471
	ld a,b			;1472
	rra			;1473
	rra			;1474
	rra			;1475
	rra			;1476
	and 00fh		;1477
	add a,c			;1479
	ld c,(ix+02bh)		;147a
	ld (ix+005h),c		;147d
	ld (ix+02bh),a		;1480
	ret			;1483
L_1484:
	ld a,(ix+000h)		;1484
	and a			;1487
	ret z			;1488
	dec a			;1489
	ld c,a			;148a
	ld a,(ix+005h)		;148b
	cp (ix+02bh)		;148e
	ret z			;1491
	call L_14C6		;1492
	push hl			;1495
	ld a,c			;1496
	call L_14B0		;1497
	pop de			;149a
	call L_151D		;149b
	ld a,(ix+000h)		;149e
	dec a			;14a1
	ld c,a			;14a2
	call L_14CE		;14a3
	push hl			;14a6
	ld a,c			;14a7
	call L_14BB		;14a8
	pop de			;14ab
	call L_1578		;14ac
	ret			;14af
L_14B0:
	ld hl,048d5h		;14b0
	call L_14ED		;14b3
	ld a,(ix+02bh)		;14b6
	jr L_14ED		;14b9
L_14BB:
	ld hl,048e5h		;14bb
	call L_14ED		;14be
	ld a,(ix+02bh)		;14c1
	jr L_14ED		;14c4
L_14C6:
	ld a,(0c505h)		;14c6
	ld hl,048c9h		;14c9
	jr L_14ED		;14cc
L_14CE:
	ld a,(0c505h)		;14ce
	ld hl,048cdh		;14d1
	jr L_14ED		;14d4
L_14D6:
	ld a,(ix+000h)		;14d6
	dec a			;14d9
	ld hl,048f5h		;14da
	call L_14ED		;14dd
	ld a,(ix+02bh)		;14e0
	jr L_14ED		;14e3
L_14E5:
	ld a,(0c505h)		;14e5
	ld hl,048d1h		;14e8
	jr L_14ED		;14eb
L_14ED:
	add a,a			;14ed
	call 0806bh		;14ee   ; -> carg2 suma_hl
	ld e,(hl)			;14f1
	inc hl			;14f2
	ld d,(hl)			;14f3
	ex de,hl			;14f4
	ret			;14f5
L_14F6:
	ld a,(ix+000h)		;14f6
	and a			;14f9
	ret z			;14fa
	ld a,(ix+003h)		;14fb
	and a			;14fe
	ret z			;14ff
	call L_14D6		;1500
	ld b,(hl)			;1503
	inc hl			;1504
	push hl			;1505
	call L_14E5		;1506
	pop de			;1509
L_150A:
	ld a,(de)			;150a
	add a,(ix+023h)		;150b
	ld (hl),a			;150e
	inc hl			;150f
	inc de			;1510
	ld a,(de)			;1511
	add a,(ix+024h)		;1512
	ld (hl),a			;1515
	inc hl			;1516
	inc hl			;1517
	inc hl			;1518
	inc de			;1519
	djnz L_150A		;151a
	ret			;151c
L_151D:
	ld a,(hl)			;151d
	rrca			;151e
	rrca			;151f
	rrca			;1520
	rrca			;1521
	ld c,a			;1522
	and 003h		;1523
	or 004h		;1525
	ld (0c081h),a		;1527
	ld a,c			;152a
	rrca			;152b
	rrca			;152c
	and 003h		;152d
	exx			;152f
	ld hl,01570h		;1530
	call L_14ED		;1533
	ex de,hl			;1536
	exx			;1537
	ld a,(hl)			;1538
	and 00fh		;1539
	ld (0c503h),a		;153b
	ld b,a			;153e
L_153F:
	inc hl			;153f
	push bc			;1540
	push hl			;1541
	push de			;1542
	ld a,(hl)			;1543
	exx			;1544
	call L_1564		;1545
	add hl,de			;1548
	push hl			;1549
	exx			;154a
	ld a,(0c503h)		;154b
	sub b			;154e
	call L_1564		;154f
	add hl,de			;1552
	ex de,hl			;1553
	pop hl			;1554
	ld a,(0c081h)		;1555
	ld bc,04001h		;1558
	call 082afh		;155b   ; -> carg2 copia
	pop de			;155e
	pop hl			;155f
	pop bc			;1560
	djnz L_153F		;1561
	ret			;1563
L_1564:
	ld c,a			;1564
	rrca			;1565
	rrca			;1566
	and 0c0h		;1567
	ld h,a			;1569
	ld l,c			;156a
	srl l		;156b
	srl l		;156d
	ret			;156f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1570..0x1578  (8 bytes)
DATA_1570:
	defb 000h,000h,040h,000h,0c0h,000h,080h,000h	; 1570  ..@.....

; ======================================================================
; CODIGO 0x1578..0x15ce  (86 bytes)
; ======================================================================


L_1578:
	ld a,(hl)			;1578
	rrca			;1579
	rrca			;157a
	rrca			;157b
	rrca			;157c
	ld c,a			;157d
	and 003h		;157e
	or 004h		;1580
	ld (0c081h),a		;1582
	ld a,c			;1585
	rrca			;1586
	rrca			;1587
	and 003h		;1588
	exx			;158a
	ld hl,015ceh		;158b
	call L_14ED		;158e
	ex de,hl			;1591
	exx			;1592
	ld a,(hl)			;1593
	and 00fh		;1594
	ld (0c503h),a		;1596
	ld b,a			;1599
L_159A:
	inc hl			;159a
	push bc			;159b
	push hl			;159c
	push de			;159d
	ld a,(hl)			;159e
	exx			;159f
	call L_15BF		;15a0
	add hl,de			;15a3
	push hl			;15a4
	exx			;15a5
	ld a,(0c503h)		;15a6
	sub b			;15a9
	call L_15BF		;15aa
	add hl,de			;15ad
	ex de,hl			;15ae
	pop hl			;15af
	ld a,(0c081h)		;15b0
	ld bc,02001h		;15b3
	call 082afh		;15b6   ; -> carg2 copia
	pop de			;15b9
	pop hl			;15ba
	pop bc			;15bb
	djnz L_159A		;15bc
	ret			;15be
L_15BF:
	ld l,a			;15bf
	rrca			;15c0
	rrca			;15c1
	rrca			;15c2
	and 0e0h		;15c3
	ld h,a			;15c5
	ld a,l			;15c6
	rra			;15c7
	rra			;15c8
	rra			;15c9
	and 01fh		;15ca
	ld l,a			;15cc
	ret			;15cd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x15ce..0x15d6  (8 bytes)
DATA_15CE:
	defb 080h,000h,0a0h,000h,0e0h,000h,0a0h,000h	; 15ce  ........

; ======================================================================
; CODIGO 0x15d6..0x164b  (117 bytes)
; ======================================================================


L_15D6:
	ld a,(0c190h)		;15d6
	ld d,a			;15d9
	and a			;15da
	jp z,L_167A		;15db
	cp 01ch		;15de
	jp nc,L_167A		;15e0
	cp 00fh		;15e3
	jp z,L_167A		;15e5
	jr c,L_162B		;15e8
	cp 017h		;15ea
	jr c,L_15F0		;15ec
	jr L_1601		;15ee
L_15F0:
	call L_167A		;15f0
	ret nc			;15f3
	ld a,d			;15f4
	sub 010h		;15f5
	ld hl,01705h		;15f7
	call 0806bh		;15fa   ; -> carg2 suma_hl
	ld a,(hl)			;15fd
	jp L_1671		;15fe
L_1601:
	call L_167A		;1601
	ret nc			;1604
	ld a,d			;1605
	sub 017h		;1606
	ld hl,0170ch		;1608
	add a,a			;160b
	call 0806bh		;160c   ; -> carg2 suma_hl
	ld c,(hl)			;160f
	inc hl			;1610
	ld b,(hl)			;1611
	ld a,c			;1612
	cp 0ffh		;1613
	ret z			;1615
	call L_1671		;1616
	ret c			;1619
	ld a,b			;161a
	ld e,(ix+023h)		;161b
	cp e			;161e
	jr c,$+86		;161f
	ld a,c			;1621
	sub b			;1622
	add a,e			;1623
	ld (ix+023h),a		;1624
	ld a,001h		;1627
	jr $+77		;1629
L_162B:
	ld a,d			;162b
	add a,a			;162c
	ld hl,016e9h		;162d
	call 0806bh		;1630   ; -> carg2 suma_hl
	ld c,(hl)			;1633
	inc hl			;1634
	ld b,(hl)			;1635
	ld a,c			;1636
	call L_1671		;1637
	jr c,$+64		;163a
	ld a,001h		;163c
	ld (ix+003h),a		;163e
	ld a,(ix+023h)		;1641
	ld (0c525h),a		;1644
	ld e,a			;1647
	sub c			;1648
	jr $+49		;1649

; ----------------------------------------------------------------------
; DATOS sin identificar  0x164b..0x1671  (38 bytes)
DATA_164B:
	defb 0c9h,0ddh,07eh,014h,0d6h,002h,0ddh,077h,014h,0c9h,03ah,025h,0c5h,0cdh,064h,016h	; 164b  ..~....w..:%..d.
	defb 047h,03ah,026h,0c5h,0cdh,064h,016h,090h,0c9h,0d6h,040h,011h,020h,0d8h,06fh,026h	; 165b  G:&..d....@. .o&
	defb 000h,029h,019h,023h,07eh,0c9h	; 166b

; ======================================================================
; CODIGO 0x1671..0x16d1  (96 bytes)
; ======================================================================


L_1671:
	cp (ix+023h)		;1671
	ret c			;1674
L_1675:
	xor a			;1675
L_1676:
	ld (ix+003h),a		;1676
	ret			;1679
L_167A:
	ld c,001h		;167a
	ld a,(ix+025h)		;167c
	and a			;167f
	jr z,L_1683		;1680
	dec c			;1682
L_1683:
	ld a,(ix+023h)		;1683
	ld b,001h		;1686
	cp 042h		;1688
	jr c,L_1699		;168a
	cp 080h		;168c
	jr c,L_1697		;168e
	ld a,019h		;1690
	call 09003h		;1692   ; -> son2fm L_9003 o son2 L_9003
	jr L_169F		;1695
L_1697:
	jr L_16B9		;1697
L_1699:
	cp 041h		;1699
	ld b,000h		;169b
	jr nc,L_16B9		;169d
L_169F:
	ld d,000h		;169f
	jr c,L_16A4		;16a1
	inc d			;16a3
L_16A4:
	ld a,(ix+035h)		;16a4
	and a			;16a7
	jr z,L_16B1		;16a8
	xor a			;16aa
	ld (0c527h),a		;16ab
	call L_16C0		;16ae
L_16B1:
	xor a			;16b1
	ld (ix+000h),a		;16b2
	ld hl,0c512h		;16b5
	dec (hl)			;16b8
L_16B9:
	ld a,b			;16b9
	and c			;16ba
	ld (ix+003h),a		;16bb
	rra			;16be
	ret			;16bf
L_16C0:
	ld a,d			;16c0
	and a			;16c1
	jr nz,$+26		;16c2
	ld a,(ix+037h)		;16c4
	and a			;16c7
	ret z			;16c8
	ld a,(0c53bh)		;16c9
	inc a			;16cc
	ld (0c53bh),a		;16cd
	ret			;16d0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x16d1..0x16dc  (11 bytes)
DATA_16D1:
	defb 011h,03dh,0c5h,03dh,06fh,026h,000h,029h,029h,019h,0c9h	; 16d1  .=.=o&.))..

; ======================================================================
; CODIGO 0x16dc..0x16e9  (13 bytes)
; ======================================================================


L_16DC:
	ld a,(ix+037h)		;16dc
	and a			;16df
	ret nz			;16e0
	ld a,(0c53bh)		;16e1
	dec a			;16e4
	ld (0c53bh),a		;16e5
	ret			;16e8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x16e9..0x171c  (51 bytes)
DATA_16E9:
	defb 048h,002h,04bh,002h,050h,003h,054h,003h,058h,004h,05bh,004h,060h,005h,064h,005h	; 16e9  H.K.P.T.X.[.`.d.
	defb 064h,005h,064h,005h,064h,005h,064h,005h,064h,005h,064h,005h,044h,048h,049h,04fh	; 16f9  d.d.d.d.d.d.DHIO
	defb 052h,054h,058h,05bh,044h,05bh,047h,05bh,04bh,05bh,04fh,05ch,054h,05ch,054h,05ch	; 1709  RTX[D[G[K[O\T\T\
	defb 054h,05eh,05ah	; 1719

; ======================================================================
; CODIGO 0x171c..0x17d8  (188 bytes)
; ======================================================================


L_171C:
	call L_1741		;171c
	ret c			;171f
	ld a,(0c402h)		;1720
	ld d,a			;1723
	ld a,(0c407h)		;1724
	ld e,a			;1727
	ld a,(ix+023h)		;1728
	cp d			;172b
	jr c,L_1738		;172c
	ld a,(ix+02dh)		;172e
	cp e			;1731
	ret nc			;1732
	ld a,001h		;1733
	jp L_0555		;1735
L_1738:
	ld a,(ix+02dh)		;1738
	cp e			;173b
	ret c			;173c
	xor a			;173d
	jp L_0555		;173e
L_1741:
	ld a,(ix+02dh)		;1741
	add a,001h		;1744
	ret c			;1746
	ld c,000h		;1747
	ld a,(ix+000h)		;1749
	and a			;174c
	jr z,L_1755		;174d
	cp 005h		;174f
	ret nc			;1751
	ld c,(ix+035h)		;1752
L_1755:
	ccf			;1755
	ret			;1756
L_1757:
	ld hl,0c52ch		;1757
	ld a,(0c103h)		;175a
	ld b,(hl)			;175d
	cp b			;175e
	jr z,L_1792		;175f
	ld (hl),a			;1761
	ld hl,0c52ah		;1762
	ld (hl),000h		;1765
	cp 001h		;1767
	jr z,L_178D		;1769
	cp 002h		;176b
	jr z,L_1779		;176d
	cp 003h		;176f
	ret nz			;1771
	ld a,b			;1772
	cp 002h		;1773
	ret nz			;1775
	dec a			;1776
	ld (hl),a			;1777
	ret			;1778
L_1779:
	ld a,b			;1779
	cp 003h		;177a
	jr nz,L_1781		;177c
	dec a			;177e
	ld (hl),a			;177f
	ret			;1780
L_1781:
	cp 001h		;1781
	ret nz			;1783
	ld hl,0c52bh		;1784
	ld (hl),a			;1787
	xor a			;1788
	ld (0c52eh),a		;1789
	ret			;178c
L_178D:
	ld hl,0c52fh		;178d
	inc (hl)			;1790
	ret			;1791
L_1792:
	ld a,(0c003h)		;1792
	and 0ffh		;1795
	ret nz			;1797
	cp 001h		;1798
	jr z,L_17B5		;179a
	ld hl,0c52bh		;179c
	ld a,(0c52ah)		;179f
	and a			;17a2
	ret z			;17a3
	dec a			;17a4
	jr z,L_17AA		;17a5
	dec a			;17a7
	jr z,L_17AF		;17a8
L_17AA:
	ld a,(hl)			;17aa
	inc a			;17ab
	ret c			;17ac
	ld (hl),a			;17ad
	ret			;17ae
L_17AF:
	ld a,(hl)			;17af
	and a			;17b0
	ret z			;17b1
	dec a			;17b2
	ld (hl),a			;17b3
	ret			;17b4
L_17B5:
	ld hl,0c52dh		;17b5
	inc (hl)			;17b8
	ld a,(hl)			;17b9
	cp 002h		;17ba
	ret nz			;17bc
	xor a			;17bd
	ld (hl),a			;17be
	ld a,(0c52fh)		;17bf
	and a			;17c2
	jr nz,L_17CE		;17c3
	xor a			;17c5
	ld (0c52eh),a		;17c6
	inc a			;17c9
	ld (0c52fh),a		;17ca
	ret			;17cd
L_17CE:
	ld a,001h		;17ce
	ld (0c52eh),a		;17d0
	xor a			;17d3
	ld (0c52fh),a		;17d4
	ret			;17d7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x17d8..0x17e3  (11 bytes)
DATA_17D8:
	defb 03ah,003h,0c0h,0e6h,07fh,0c0h,021h,02dh,0c5h,034h,0c9h	; 17d8  :.....!-.4.

; ======================================================================
; CODIGO 0x17e3..0x1867  (132 bytes)
; ======================================================================


L_17E3:
	ld a,h			;17e3
	cp d			;17e4
	ret nz			;17e5
	ld a,l			;17e6
	cp e			;17e7
	ret			;17e8
L_17E9:
	ld (hl),c			;17e9
	inc hl			;17ea
	ld (hl),b			;17eb
	inc hl			;17ec
	ld (hl),e			;17ed
	inc hl			;17ee
	ld (hl),d			;17ef
	ret			;17f0
L_17F1:
	ld c,(hl)			;17f1
	inc hl			;17f2
	ld b,(hl)			;17f3
	inc hl			;17f4
	ld e,(hl)			;17f5
	inc hl			;17f6
	ld d,(hl)			;17f7
	ret			;17f8
L_17F9:
	ld hl,00000h		;17f9
	xor a			;17fc
	ld b,a			;17fd
L_17FE:
	inc c			;17fe
	dec c			;17ff
	jr z,L_1810		;1800
	srl c		;1802
	jr nc,L_1808		;1804
	add hl,de			;1806
	adc a,b			;1807
L_1808:
	sla e		;1808
	rl d		;180a
	rl b		;180c
	jr L_17FE		;180e
L_1810:
	ret			;1810
L_1811:
	ld a,l			;1811
	cpl			;1812
	ld l,a			;1813
	ld a,h			;1814
	cpl			;1815
	ld h,a			;1816
	inc hl			;1817
	ret			;1818
L_1819:
	ld hl,0c5d0h		;1819
	ld de,0c5d4h		;181c
	ld b,004h		;181f
	or a			;1821
L_1822:
	ld a,(de)			;1822
	inc de			;1823
	adc a,(hl)			;1824
	ld (hl),a			;1825
	inc hl			;1826
	djnz L_1822		;1827
	ret			;1829
L_182A:
	ld hl,00000h		;182a
	exx			;182d
	ld b,010h		;182e
L_1830:
	exx			;1830
	sla e		;1831
	rl d		;1833
	adc hl,hl		;1835
	sbc hl,bc		;1837
	jr c,L_183E		;1839
	inc e			;183b
	jr L_183F		;183c
L_183E:
	add hl,bc			;183e
L_183F:
	exx			;183f
	djnz L_1830		;1840
	exx			;1842
	ret			;1843
L_1844:
	ld a,l			;1844
	add a,e			;1845
	ld l,a			;1846
	ld a,h			;1847
	adc a,d			;1848
	ld h,a			;1849
	ld a,b			;184a
	adc a,c			;184b
	ld b,a			;184c
	ret			;184d
L_184E:
	ld a,(hl)			;184e
	sub c			;184f
	ld c,a			;1850
	inc hl			;1851
	ld a,(hl)			;1852
	sbc a,b			;1853
	ld b,a			;1854
	inc hl			;1855
	ld a,(hl)			;1856
	sbc a,e			;1857
	ld e,a			;1858
	inc hl			;1859
	ld a,(hl)			;185a
	sbc a,d			;185b
	ld d,a			;185c
	ret			;185d
L_185E:
	ld b,a			;185e
	rla			;185f
	ld a,b			;1860
	jr nc,L_1866		;1861
	scf			;1863
	neg		;1864
L_1866:
	ret			;1866

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1867..0x18dc  (117 bytes)
DATA_1867:
	defb 0cdh,0bah,018h,0e5h,03ah,080h,0c0h,067h,02eh,000h,0e5h,0cdh,03dh,089h,0e1h,029h	; 1867  ....:..g....=..)
	defb 04dh,044h,03ah,081h,0c0h,032h,0f6h,0fah,0d1h,021h,000h,040h,0cdh,008h,08dh,0c9h	; 1877  MD:..2...!.@....
	defb 0cdh,0bah,018h,0cdh,0a5h,018h,0c5h,0d5h,0e5h,03ah,081h,0c0h,001h,020h,040h,0cdh	; 1887  .........:... @.
	defb 0f3h,082h,0e1h,0cdh,0cdh,018h,0d1h,0cdh,0d2h,018h,0c1h,010h,0e9h,0c9h,0e5h,03ah	; 1897  ...............:
	defb 080h,0c0h,067h,02eh,000h,0cdh,03dh,089h,0d1h,03ah,080h,0c0h,0cbh,03fh,047h,021h	; 18a7  ..g...=..:...?G!
	defb 000h,040h,0c9h,05eh,023h,056h,023h,07eh,032h,080h,0c0h,023h,07eh,032h,081h,0c0h	; 18b7  .@.^#V#~2..#~2..
	defb 023h,07eh,023h,066h,06fh,0c9h,011h,000h,004h,019h,0c9h,07ah,0c6h,040h,057h,0d0h	; 18c7  #~#fo......z.@W.
	defb 07bh,0c6h,020h,05fh,0c9h	; 18d7

; ======================================================================
; CODIGO 0x18dc..0x1990  (180 bytes)
; ======================================================================


L_18DC:
	ld a,(0c039h)		;18dc
	add a,a			;18df
	ld hl,00300h		;18e0
	call 0806bh		;18e3   ; -> carg2 suma_hl
	ex de,hl			;18e6
	call 08acfh		;18e7   ; -> carg2 lee_cc00
	ret			;18ea
L_18EB:
	ld a,(0c405h)		;18eb
	cp 005h		;18ee
	jr c,L_18F8		;18f0
	cp 008h		;18f2
	ret c			;18f4
	cp 00bh		;18f5
	ret z			;18f7
L_18F8:
	call L_18FF		;18f8
	call L_1945		;18fb
	ret			;18fe
L_18FF:
	ld a,(0c115h)		;18ff
	cp 00ah		;1902
	ld a,(0c003h)		;1904
	ld b,000h		;1907
	ld c,001h		;1909
	jr nc,L_1912		;190b
	ld a,(0c111h)		;190d
	ld c,010h		;1910
L_1912:
	and c			;1912
	jr z,L_1916		;1913
	inc b			;1915
L_1916:
	ld a,(0c060h)		;1916
	rrca			;1919
	rrca			;191a
	and 00fh		;191b
	ld hl,057a0h		;191d
	call 08062h		;1920   ; -> carg2 palabra_tabla
	ld a,(0c405h)		;1923
	ld d,000h		;1926
	cp 005h		;1928
	jr c,L_1934		;192a
	ld d,003h		;192c
	cp 00bh		;192e
	jr c,L_1934		;1930
	ld d,004h		;1932
L_1934:
	sub d			;1934
	call 08062h		;1935   ; -> carg2 palabra_tabla
	ld a,b			;1938
	and a			;1939
	jr z,L_193F		;193a
	inc hl			;193c
	inc hl			;193d
	inc hl			;193e
L_193F:
	ld de,000e0h		;193f
	jp L_1578		;1942
L_1945:
	ld a,(0c405h)		;1945
	cp 00bh		;1948
	ret z			;194a
	cp 00ch		;194b
	jr nc,L_1957		;194d
	cp 005h		;194f
	ret nc			;1951
	ld hl,01990h		;1952
	jr L_196C		;1955
L_1957:
	ld a,(0c060h)		;1957
	rrca			;195a
	rrca			;195b
	and 00fh		;195c
	ld hl,01994h		;195e
	call 08062h		;1961   ; -> carg2 palabra_tabla
	ld a,(0c405h)		;1964
	sub 008h		;1967
	call 08062h		;1969   ; -> carg2 palabra_tabla
L_196C:
	ld a,(0c115h)		;196c
	cp 00ah		;196f
	ld a,(0c003h)		;1971
	ld c,001h		;1974
	jr nc,L_197D		;1976
	ld a,(0c111h)		;1978
	ld c,010h		;197b
L_197D:
	and c			;197d
	jr z,L_1982		;197e
	inc hl			;1980
	inc hl			;1981
L_1982:
	ld de,0c782h		;1982
	ex de,hl			;1985
	ld a,(de)			;1986
	ld (hl),a			;1987
	inc l			;1988
	inc l			;1989
	inc l			;198a
	inc l			;198b
	inc de			;198c
	ld a,(de)			;198d
	ld (hl),a			;198e
	ret			;198f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1990..0x19e0  (80 bytes)
DATA_1990:
	defb 000h,004h,01ch,020h,09ch,019h,0a8h,019h,0b4h,019h,0c0h,019h,0d4h,019h,0d4h,019h	; 1990  ... ............
	defb 0d0h,019h,0e0h,019h,0dch,019h,0d8h,019h,0d4h,019h,0d0h,019h,0d0h,019h,0e0h,019h	; 19a0  ................
	defb 0dch,019h,0dch,019h,0d4h,019h,0d0h,019h,0cch,019h,0e0h,019h,0dch,019h,0d8h,019h	; 19b0  ................
	defb 0d4h,019h,0d0h,019h,0d0h,019h,0e0h,019h,0dch,019h,0dch,019h,000h,004h,00ch,010h	; 19c0  ................
	defb 000h,004h,010h,014h,000h,004h,014h,018h,000h,004h,018h,01ch,000h,004h,01ch,020h	; 19d0  ...............

; ======================================================================
; CODIGO 0x19e0..0x1a97  (183 bytes)
; ======================================================================


L_19E0:
	ld a,(0c003h)		;19e0
	rrca			;19e3
	and 001h		;19e4
	ld (0c508h),a		;19e6
	ld b,000h		;19e9
	ld hl,0c550h		;19eb
	ld a,(hl)			;19ee
	and a			;19ef
	jr z,L_19FD		;19f0
	call L_1A10		;19f2
	jr c,L_19FD		;19f5
	call L_1A24		;19f7
	call L_1A52		;19fa
L_19FD:
	ld b,001h		;19fd
	ld hl,0c590h		;19ff
	ld a,(hl)			;1a02
	and a			;1a03
	ret z			;1a04
	call L_1A10		;1a05
	ret c			;1a08
	call L_1A24		;1a09
	call L_1A52		;1a0c
	ret			;1a0f
L_1A10:
	dec a			;1a10
	ld (0c50ah),a		;1a11
	ld a,b			;1a14
	ld (0c509h),a		;1a15
	ld de,0002bh		;1a18
	add hl,de			;1a1b
	ld a,(hl)			;1a1c
	ld (0c50bh),a		;1a1d
	cp 014h		;1a20
	ccf			;1a22
	ret			;1a23
L_1A24:
	ld a,(0c50ah)		;1a24
	ld hl,04905h		;1a27
	call 08062h		;1a2a   ; -> carg2 palabra_tabla
	ld a,(0c50bh)		;1a2d
	call 08062h		;1a30   ; -> carg2 palabra_tabla
	ld a,(0c508h)		;1a33
	and a			;1a36
	jr z,L_1A3E		;1a37
	ld a,003h		;1a39
	call 0806bh		;1a3b   ; -> carg2 suma_hl
L_1A3E:
	call L_1A45		;1a3e
	call L_1578		;1a41
	ret			;1a44
L_1A45:
	ld a,(0c509h)		;1a45
	ld de,000e1h		;1a48
	and a			;1a4b
	jr z,L_1A51		;1a4c
	ld de,000e2h		;1a4e
L_1A51:
	ret			;1a51
L_1A52:
	call L_1A7A		;1a52
	call L_1A6D		;1a55
	ex de,hl			;1a58
	ld a,(0c508h)		;1a59
	and a			;1a5c
	jr z,L_1A61		;1a5d
	inc de			;1a5f
	inc de			;1a60
L_1A61:
	ld a,(de)			;1a61
	add a,(hl)			;1a62
	ld (hl),a			;1a63
	inc l			;1a64
	inc l			;1a65
	inc l			;1a66
	inc l			;1a67
	inc de			;1a68
	ld a,(de)			;1a69
	add a,(hl)			;1a6a
	ld (hl),a			;1a6b
	ret			;1a6c
L_1A6D:
	ld a,(0c509h)		;1a6d
	ld de,0c7a2h		;1a70
	and a			;1a73
	jr z,L_1A79		;1a74
	ld de,0c7c2h		;1a76
L_1A79:
	ret			;1a79
L_1A7A:
	ld a,(0c50ah)		;1a7a
	ld hl,048d5h		;1a7d
	call 08062h		;1a80   ; -> carg2 palabra_tabla
	ld a,(0c50bh)		;1a83
	call 08062h		;1a86   ; -> carg2 palabra_tabla
	ld a,(hl)			;1a89
	and 00fh		;1a8a
	sub 004h		;1a8c
	add a,a			;1a8e
	add a,a			;1a8f
	ld hl,01a97h		;1a90
	call 0806bh		;1a93   ; -> carg2 suma_hl
	ret			;1a96

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1a97..0x1ab3  (28 bytes)
DATA_1A97:
	defb 000h,000h,008h,008h,000h,000h,00ch,00ch,000h,000h,010h,010h,000h,000h,014h,014h	; 1a97  ................
	defb 000h,000h,018h,018h,000h,000h,01ch,01ch,000h,000h,020h,020h	; 1aa7  ..........

; ======================================================================
; CODIGO 0x1ab3..0x1bbd  (266 bytes)
; ======================================================================


L_1AB3:
	xor a			;1ab3
	ld (0faf6h),a		;1ab4
	ld de,0f600h		;1ab7
	ld hl,0c780h		;1aba
	ld bc,00080h		;1abd
	call 08d08h		;1ac0   ; -> carg2 ldirvm
	ret			;1ac3
L_1AC4:
	ld bc,00080h		;1ac4
	jr L_1ACC		;1ac7
L_1AC9:
	ld bc,00010h		;1ac9
L_1ACC:
	ld a,003h		;1acc
	ld (0faf6h),a		;1ace
	ld de,0f600h		;1ad1
	ld hl,0c700h		;1ad4
	call 08d08h		;1ad7   ; -> carg2 ldirvm
	ret			;1ada
L_1ADB:
	ld a,001h		;1adb
	ld (0faf6h),a		;1add
	ld de,01bf1h		;1ae0
	call 08db4h		;1ae3   ; -> carg2 rle_dir
	ld a,00bh		;1ae6
	ld hl,0f5e0h		;1ae8
	ld bc,00020h		;1aeb
	jp 08d1bh		;1aee   ; -> carg2 rellena_vram
L_1AF1:
	ld c,000h		;1af1
	ld b,01eh		;1af3
	ld hl,0c780h		;1af5
L_1AF8:
	ld d,000h		;1af8
	ld a,0d5h		;1afa
	ld (hl),a			;1afc
	inc hl			;1afd
	inc hl			;1afe
	ld a,c			;1aff
	cp 020h		;1b00
	jr c,L_1B12		;1b02
	ld d,020h		;1b04
	cp 040h		;1b06
	jr c,L_1B12		;1b08
	ld d,040h		;1b0a
	cp 060h		;1b0c
	jr c,L_1B12		;1b0e
	ld d,060h		;1b10
L_1B12:
	add a,d			;1b12
	ld (hl),a			;1b13
	ld a,004h		;1b14
	add a,c			;1b16
	ld c,a			;1b17
	inc hl			;1b18
	inc hl			;1b19
	djnz L_1AF8		;1b1a
	ret			;1b1c
L_1B1D:
	ld a,(0c550h)		;1b1d
	and a			;1b20
	jr z,L_1B2A		;1b21
	ld a,(0c573h)		;1b23
	cp 058h		;1b26
	jr nc,L_1B3C		;1b28
L_1B2A:
	ld a,(0c590h)		;1b2a
	and a			;1b2d
	jr z,L_1B37		;1b2e
	ld a,(0c5b3h)		;1b30
	cp 058h		;1b33
	jr nc,L_1B3C		;1b35
L_1B37:
	ld a,000h		;1b37
	call L_1BAE		;1b39
L_1B3C:
	call L_1BA3		;1b3c
	ld hl,01bbdh		;1b3f
	and a			;1b42
	push af			;1b43
	jr z,L_1B4F		;1b44
	ld hl,01bc9h		;1b46
	dec a			;1b49
	jr z,L_1B4F		;1b4a
	ld hl,01bd5h		;1b4c
L_1B4F:
	exx			;1b4f
	ld b,003h		;1b50
L_1B52:
	exx			;1b52
	push hl			;1b53
	call L_1BB3		;1b54
	ld a,005h		;1b57
	call 08344h		;1b59   ; -> carg2 copia_lineas
	pop hl			;1b5c
	ld de,00004h		;1b5d
	add hl,de			;1b60
	exx			;1b61
	djnz L_1B52		;1b62
	exx			;1b64
	pop af			;1b65
	ret z			;1b66
	ld hl,01be1h		;1b67
	dec a			;1b6a
	jr z,L_1B70		;1b6b
	ld hl,01be9h		;1b6d
L_1B70:
	exx			;1b70
	ld b,004h		;1b71
L_1B73:
	exx			;1b73
	push hl			;1b74
	call L_1B85		;1b75
	ld bc,00020h		;1b78
	ldir		;1b7b
	pop hl			;1b7d
	inc hl			;1b7e
	inc hl			;1b7f
	exx			;1b80
	djnz L_1B73		;1b81
	exx			;1b83
	ret			;1b84
L_1B85:
	ld a,(hl)			;1b85
	call L_1B91		;1b86
	inc hl			;1b89
	ld a,(hl)			;1b8a
	push de			;1b8b
	call L_1B91		;1b8c
	pop hl			;1b8f
	ret			;1b90
L_1B91:
	push hl			;1b91
	ld hl,0c780h		;1b92
	ld de,00880h		;1b95
	inc a			;1b98
	jr z,L_1B9F		;1b99
	dec a			;1b9b
	ld e,a			;1b9c
	ld d,000h		;1b9d
L_1B9F:
	add hl,de			;1b9f
	ex de,hl			;1ba0
	pop hl			;1ba1
	ret			;1ba2
L_1BA3:
	ld hl,0ca0bh		;1ba3
	inc (hl)			;1ba6
	ld a,(hl)			;1ba7
	ld b,002h		;1ba8
	cp b			;1baa
	jr c,L_1BB2		;1bab
	sub b			;1bad
L_1BAE:
	ld hl,0ca0bh		;1bae
	ld (hl),a			;1bb1
L_1BB2:
	ret			;1bb2
L_1BB3:
	ld e,(hl)			;1bb3
	inc hl			;1bb4
	ld d,(hl)			;1bb5
	inc hl			;1bb6
	ld a,(hl)			;1bb7
	inc hl			;1bb8
	ld h,(hl)			;1bb9
	ld l,a			;1bba
	ex de,hl			;1bbb
	ret			;1bbc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1bbd..0x1c20  (99 bytes)
DATA_1BBD:
	defb 0e0h,000h,0e8h,001h,0e1h,000h,0e9h,001h,0e2h,000h,0eah,001h,0e0h,000h,0eah,001h	; 1bbd  ................
	defb 0e1h,000h,0e8h,001h,0e2h,000h,0e9h,001h,0e0h,000h,0e9h,001h,0e1h,000h,0eah,001h	; 1bcd  ................
	defb 0e2h,000h,0e8h,001h,000h,0ffh,020h,000h,040h,020h,0ffh,040h,000h,0ffh,040h,000h	; 1bdd  ...... .@ .@..@.
	defb 020h,040h,0ffh,020h,0c0h,0ffh,008h,000h,087h,008h,000h,012h,000h,085h,013h,005h	; 1bed   @. ............
	defb 009h,000h,087h,004h,000h,002h,088h,011h,0a4h,070h,007h,000h,089h,080h,010h,000h	; 1bfd  .........p......
	defb 022h,000h,004h,042h,00bh,006h,008h,000h,089h,001h,008h,021h,008h,000h,0a4h,048h	; 1c0d  "..B.......!...H
	defb 0d0h,000h,000h	; 1c1d

; ======================================================================
; CODIGO 0x1c20..0x1c9c  (124 bytes)
; ======================================================================


L_1C20:
	ld a,(0c039h)		;1c20
	add a,a			;1c23
	ld hl,00288h		;1c24
	call 0806bh		;1c27   ; -> carg2 suma_hl
	ex de,hl			;1c2a
	call 08a20h		;1c2b   ; -> carg2 lee_d000_2
	ld de,0d000h		;1c2e
	ld hl,00000h		;1c31
	ld a,040h		;1c34
	call 08e0bh		;1c36   ; -> carg2 rle_caja
	ld hl,00000h		;1c39
	ld de,00e88h		;1c3c
	ld bc,04830h		;1c3f
	ld a,000h		;1c42
	jp 082afh		;1c44   ; -> carg2 copia
L_1C47:
	ld hl,01cb2h		;1c47
	ld de,00258h		;1c4a
	ld b,006h		;1c4d
	call L_1C7F		;1c4f
	ld de,00268h		;1c52
	ld b,006h		;1c55
	call L_1C7F		;1c57
	ld hl,0c000h		;1c5a
	ld de,00278h		;1c5d
	ld b,004h		;1c60
L_1C62:
	push de			;1c62
	push bc			;1c63
	push hl			;1c64
	call 08a20h		;1c65   ; -> carg2 lee_d000_2
	pop hl			;1c68
	push hl			;1c69
	ex de,hl			;1c6a
	ld hl,0d000h		;1c6b
	ld b,020h		;1c6e
	call 08437h		;1c70   ; -> carg2 copia_bloques
	pop hl			;1c73
	ld a,h			;1c74
	add a,004h		;1c75
	ld h,a			;1c77
	pop bc			;1c78
	pop de			;1c79
	inc de			;1c7a
	inc de			;1c7b
	djnz L_1C62		;1c7c
	ret			;1c7e
L_1C7F:
	push de			;1c7f
	push bc			;1c80
	push hl			;1c81
	call 08a20h		;1c82   ; -> carg2 lee_d000_2
	pop hl			;1c85
	call L_1C95		;1c86
	push hl			;1c89
	call L_1CAB		;1c8a
	pop hl			;1c8d
	pop bc			;1c8e
	pop de			;1c8f
	inc de			;1c90
	inc de			;1c91
	djnz L_1C7F		;1c92
	ret			;1c94
L_1C95:
	call L_1CA4		;1c95
	ld b,080h		;1c98
	xor a			;1c9a
	ret			;1c9b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1c9c..0x1ca4  (8 bytes)
DATA_1C9C:
	defb 0cdh,0a4h,01ch,046h,023h,07eh,023h,0c9h	; 1c9c  ...F#~#.

; ======================================================================
; CODIGO 0x1ca4..0x1cb2  (14 bytes)
; ======================================================================


L_1CA4:
	ld e,(hl)			;1ca4
	inc hl			;1ca5
	ld d,(hl)			;1ca6
	inc hl			;1ca7
	ld c,(hl)			;1ca8
	inc hl			;1ca9
	ret			;1caa
L_1CAB:
	ld hl,0d000h		;1cab
	call 082f3h		;1cae   ; -> carg2 manda_bytes
	ret			;1cb1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1cb2..0x1cd6  (36 bytes)
DATA_1CB2:
	defb 080h,000h,010h,090h,000h,010h,0a0h,000h,010h,0b0h,000h,010h,0c0h,000h,010h,0d0h	; 1cb2  ................
	defb 000h,004h,080h,080h,010h,090h,080h,010h,0a0h,080h,010h,0b0h,080h,010h,0c0h,080h	; 1cc2  ................
	defb 010h,0d0h,080h,004h	; 1cd2

; ======================================================================
; CODIGO 0x1cd6..0x1f38  (610 bytes)
; ======================================================================


L_1CD6:
	xor a			;1cd6
	ld (0faf6h),a		;1cd7
	call L_1C47		;1cda
	call L_1C20		;1cdd
	call L_2682		;1ce0
	call L_1CE7		;1ce3
	ret			;1ce6
L_1CE7:
	call L_1D17		;1ce7
	call L_3F61		;1cea
	call L_1D48		;1ced
	call L_1D70		;1cf0
	call L_1E4E		;1cf3
	call L_1F16		;1cf6
	call L_1F83		;1cf9
	ret			;1cfc
L_1CFD:
	ld a,(0c003h)		;1cfd
	and 003h		;1d00
	cp 003h		;1d02
	jr z,L_1D17		;1d04
	cp 001h		;1d06
	jp z,L_1D7E		;1d08
	cp 002h		;1d0b
	jp z,L_3F85		;1d0d
	call L_1D50		;1d10
	call L_1E69		;1d13
	ret			;1d16
L_1D17:
	xor a			;1d17
	ld hl,(0c114h)		;1d18
	add hl,hl			;1d1b
	adc a,a			;1d1c
	add hl,hl			;1d1d
	adc a,a			;1d1e
	add hl,hl			;1d1f
	adc a,a			;1d20
	ld l,h			;1d21
	ld h,a			;1d22
	call L_1D37		;1d23
	ld (0d000h),de		;1d26
	ld hl,0d001h		;1d2a
	ld b,003h		;1d2d
	ld de,06d88h		;1d2f
	ld a,050h		;1d32
	jp L_1FC1		;1d34
L_1D37:
	ld b,010h		;1d37
	ld de,00000h		;1d39
L_1D3C:
	add hl,hl			;1d3c
	ld a,e			;1d3d
	adc a,a			;1d3e
	daa			;1d3f
	ld e,a			;1d40
	ld a,d			;1d41
	adc a,a			;1d42
	daa			;1d43
	ld d,a			;1d44
	djnz L_1D3C		;1d45
	ret			;1d47
L_1D48:
	ld a,(0c11eh)		;1d48
	ld (0c370h),a		;1d4b
	jr L_1D67		;1d4e
L_1D50:
	ld a,(0c11eh)		;1d50
	ld hl,0c370h		;1d53
	cp (hl)			;1d56
	ret z			;1d57
	ld b,a			;1d58
	ld a,(hl)			;1d59
	ld (hl),b			;1d5a
	ld hl,0207eh		;1d5b
	call L_203C		;1d5e
	call L_2027		;1d61
	ld a,(0c370h)		;1d64
L_1D67:
	ld hl,0208dh		;1d67
	call L_203C		;1d6a
	jp L_2027		;1d6d
L_1D70:
	ld hl,0c376h		;1d70
	ld de,0c377h		;1d73
	ld bc,00009h		;1d76
	xor a			;1d79
	ld (hl),a			;1d7a
	ldir		;1d7b
	ret			;1d7d
L_1D7E:
	call L_1DAA		;1d7e
	ld hl,0c139h		;1d81
	ld de,0c37dh		;1d84
	call L_1D9D		;1d87
	ld hl,0c13ch		;1d8a
	ld de,0c37eh		;1d8d
	ld c,016h		;1d90
	call L_1E1F		;1d92
	ld hl,0c13dh		;1d95
	ld de,0c37fh		;1d98
	ld c,017h		;1d9b
L_1D9D:
	ld a,(hl)			;1d9d
	and a			;1d9e
	ret z			;1d9f
	ex de,hl			;1da0
	ld a,(hl)			;1da1
	and a			;1da2
	ret nz			;1da3
	ld (hl),001h		;1da4
	ld a,c			;1da6
	jp L_1E07		;1da7
L_1DAA:
	ld ix,0c376h		;1daa
	ld hl,0c135h		;1dae
	ld de,0c13bh		;1db1
	ld c,000h		;1db4
	ld b,004h		;1db6
	call L_1DD4		;1db8
	ld a,(0c13eh)		;1dbb
	sub 005h		;1dbe
	ld de,0d000h		;1dc0
	ld (de),a			;1dc3
	ld hl,0c13ah		;1dc4
	ld b,001h		;1dc7
	call L_1DD4		;1dc9
	ld hl,0c137h		;1dcc
	ld de,0c139h		;1dcf
	ld b,002h		;1dd2
L_1DD4:
	push hl			;1dd4
	push de			;1dd5
	push bc			;1dd6
	ld b,c			;1dd7
	call L_1DE8		;1dd8
	pop bc			;1ddb
	pop de			;1ddc
	pop hl			;1ddd
	ld a,c			;1dde
	add a,003h		;1ddf
	ld c,a			;1de1
	inc ix		;1de2
	inc hl			;1de4
	djnz L_1DD4		;1de5
	ret			;1de7
L_1DE8:
	ld c,000h		;1de8
	ld a,(hl)			;1dea
	and a			;1deb
	jr z,L_1DEF		;1dec
	inc c			;1dee
L_1DEF:
	ex de,hl			;1def
	ld a,(hl)			;1df0
	and a			;1df1
	jr z,L_1DF6		;1df2
	set 1,c		;1df4
L_1DF6:
	ld a,c			;1df6
	and a			;1df7
	ret z			;1df8
	ld a,(ix+000h)		;1df9
	cp 003h		;1dfc
	ret z			;1dfe
	cp c			;1dff
	ret z			;1e00
	or c			;1e01
	ld (ix+000h),a		;1e02
	dec a			;1e05
	add a,b			;1e06
L_1E07:
	ld hl,0209ch		;1e07
	call L_2042		;1e0a
	ex de,hl			;1e0d
	ld b,(hl)			;1e0e
	ld a,b			;1e0f
	and a			;1e10
	ret z			;1e11
	inc hl			;1e12
L_1E13:
	ld a,(hl)			;1e13
	inc hl			;1e14
	ld e,(hl)			;1e15
	inc hl			;1e16
	ld d,(hl)			;1e17
	inc hl			;1e18
	call L_204A		;1e19
	djnz L_1E13		;1e1c
	ret			;1e1e
L_1E1F:
	ld a,(hl)			;1e1f
	and a			;1e20
	ret z			;1e21
	ex de,hl			;1e22
	ld a,(hl)			;1e23
	and a			;1e24
	ret nz			;1e25
	ld (hl),001h		;1e26
	ld a,c			;1e28
	ld hl,0209ch		;1e29
	call L_2042		;1e2c
	ex de,hl			;1e2f
	ld b,(hl)			;1e30
	inc hl			;1e31
L_1E32:
	ld a,(hl)			;1e32
	inc hl			;1e33
	ld e,(hl)			;1e34
	inc hl			;1e35
	ld d,(hl)			;1e36
	inc hl			;1e37
	call L_205C		;1e38
	djnz L_1E32		;1e3b
	ret			;1e3d
L_1E3E:
	call L_1E47		;1e3e
	call L_1D70		;1e41
	jp L_1D7E		;1e44
L_1E47:
	ld hl,0214ch		;1e47
	ld b,(hl)			;1e4a
	inc hl			;1e4b
	jr L_1E13		;1e4c
L_1E4E:
	ld hl,(0cc00h)		;1e4e
	ld de,0cc12h		;1e51
	add hl,de			;1e54
	ld a,(hl)			;1e55
	ld (0c374h),a		;1e56
	inc hl			;1e59
	ld (0c044h),hl		;1e5a
	call L_1EED		;1e5d
	ld hl,0ffffh		;1e60
	ld (0c371h),hl		;1e63
	ld (0c1a4h),hl		;1e66
L_1E69:
	ld a,(0c047h)		;1e69
	cp 003h		;1e6c
	call z,L_1E97		;1e6e
	call L_1E75		;1e71
	ret			;1e74
L_1E75:
	ld hl,0c111h		;1e75
	ld de,0d000h		;1e78
	ld bc,00003h		;1e7b
	ldir		;1e7e
	ld hl,(0c371h)		;1e80
	ld (0d003h),hl		;1e83
	call L_1EB9		;1e86
	ret z			;1e89
	ld hl,(0d003h)		;1e8a
	ld (0c371h),hl		;1e8d
	ld hl,(0d005h)		;1e90
	ld (0c708h),hl		;1e93
	ret			;1e96
L_1E97:
	ld hl,0c1e1h		;1e97
	ld de,0d000h		;1e9a
	ld bc,00003h		;1e9d
	ldir		;1ea0
	ld hl,(0c1a4h)		;1ea2
	ld (0d003h),hl		;1ea5
	call L_1EB9		;1ea8
	ret z			;1eab
	ld hl,(0d003h)		;1eac
	ld (0c1a4h),hl		;1eaf
	ld hl,(0d005h)		;1eb2
	ld (0c70ch),hl		;1eb5
	ret			;1eb8
L_1EB9:
	ld hl,(0d001h)		;1eb9
	ld a,(0c374h)		;1ebc
	and a			;1ebf
	jr z,L_1ECD		;1ec0
	ld a,(0d000h)		;1ec2
	ld b,a			;1ec5
	ld a,h			;1ec6
	ld h,l			;1ec7
	ld l,b			;1ec8
	add hl,hl			;1ec9
	adc a,a			;1eca
	ld l,h			;1ecb
	ld h,a			;1ecc
L_1ECD:
	ex de,hl			;1ecd
	ld hl,0d004h		;1ece
	ld a,d			;1ed1
	cp (hl)			;1ed2
	jr nz,L_1ED9		;1ed3
	ld a,e			;1ed5
	dec hl			;1ed6
	cp (hl)			;1ed7
	ret z			;1ed8
L_1ED9:
	ex de,hl			;1ed9
	ld (0d003h),hl		;1eda
	add hl,hl			;1edd
	ex de,hl			;1ede
	ld hl,(0c044h)		;1edf
	add hl,de			;1ee2
	ld e,(hl)			;1ee3
	inc hl			;1ee4
	ld d,(hl)			;1ee5
	ex de,hl			;1ee6
	ld (0d005h),hl		;1ee7
	or 001h		;1eea
	ret			;1eec
L_1EED:
	ld a,003h		;1eed
	ld (0faf6h),a		;1eef
	ld a,08ch		;1ef2
	ld (0c70ah),a		;1ef4
	ld (0c70eh),a		;1ef7
	ld hl,0f420h		;1efa
	ld bc,00010h		;1efd
	ld a,00bh		;1f00
	call 08d1bh		;1f02   ; -> carg2 rellena_vram
	ld hl,0f430h		;1f05
	ld bc,00010h		;1f08
	ld a,007h		;1f0b
	call 08d1bh		;1f0d   ; -> carg2 rellena_vram
	ld hl,0c70ch		;1f10
	ld (hl),0e0h		;1f13
	ret			;1f15
L_1F16:
	ld hl,01f38h		;1f16
	ld de,0c704h		;1f19
	ld bc,00004h		;1f1c
	ldir		;1f1f
	ld a,003h		;1f21
	ld (0faf6h),a		;1f23
	ld hl,0f410h		;1f26
	ld bc,00010h		;1f29
	ld a,007h		;1f2c
	call 08d1bh		;1f2e   ; -> carg2 rellena_vram
	ld a,007h		;1f31
	ld hl,0c373h		;1f33
	jr $+19		;1f36

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1f38..0x1f3c  (4 bytes)
DATA_1F38:
	defb 000h,000h,0f4h,000h	; 1f38

; ======================================================================
; CODIGO 0x1f3c..0x1f5c  (32 bytes)
; ======================================================================


L_1F3C:
	ld a,(0c41bh)		;1f3c
	rlca			;1f3f
	rlca			;1f40
	rlca			;1f41
	and 007h		;1f42
	ld hl,0c373h		;1f44
	cp (hl)			;1f47
	ret z			;1f48
L_1F49:
	ld (hl),a			;1f49
	ld hl,01f5ch		;1f4a
	call 08062h		;1f4d   ; -> carg2 palabra_tabla
	ld (0c704h),hl		;1f50
	ld a,(0c373h)		;1f53
	add a,a			;1f56
	add a,a			;1f57
	ld (0c706h),a		;1f58
	ret			;1f5b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1f5c..0x1f6c  (16 bytes)
DATA_1F5C:
	defb 08bh,0aah,08bh,0ach,08bh,0aeh,08bh,0b0h,08bh,0b3h,08bh,0b3h,08bh,0b3h,08bh,0b3h	; 1f5c  ................

; ======================================================================
; CODIGO 0x1f6c..0x1f91  (37 bytes)
; ======================================================================


L_1F6C:
	ld a,(0c047h)		;1f6c
	and a			;1f6f
	ret nz			;1f70
	ld a,(0c04eh)		;1f71
	and a			;1f74
	ret z			;1f75
	ld a,(0c103h)		;1f76
	ld hl,0d000h		;1f79
	ld (hl),a			;1f7c
	ld de,0d8c8h		;1f7d
	jp L_1FF4		;1f80
L_1F83:
	ld hl,0d000h		;1f83
	ld a,(0c101h)		;1f86
	inc a			;1f89
	ld (hl),a			;1f8a
	ld de,018c8h		;1f8b
	jp L_2009		;1f8e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1f91..0x1fa1  (16 bytes)
DATA_1F91:
	defb 021h,005h,0d0h,011h,0c8h,0a8h,0cdh,0f4h,01fh,023h,011h,0c8h,090h,0c3h,0f4h,01fh	; 1f91  !........#......

; ======================================================================
; CODIGO 0x1fa1..0x1fc6  (37 bytes)
; ======================================================================


L_1FA1:
	call 0403dh		;1fa1   ; -> carr3b L_403D
	ld a,(0c185h)		;1fa4
	cp 00ah		;1fa7
	ret nc			;1fa9
	ld hl,0c183h		;1faa
	ld de,068c8h		;1fad
	call L_1FF4		;1fb0
	inc hl			;1fb3
	ld de,050c8h		;1fb4
	call L_1FF4		;1fb7
	inc hl			;1fba
	ld de,038c8h		;1fbb
	jp L_2009		;1fbe
L_1FC1:
	ld c,000h		;1fc1
	jp L_1FD5		;1fc3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1fc6..0x1fc8  (2 bytes)
DATA_1FC6:
	defb 00eh,000h	; 1fc6

; ======================================================================
; CODIGO 0x1fc8..0x202e  (102 bytes)
; ======================================================================


L_1FC8:
	dec b			;1fc8
	jr nz,L_1FCD		;1fc9
	ld c,0ffh		;1fcb
L_1FCD:
	ld a,(hl)			;1fcd
	rra			;1fce
	rra			;1fcf
	rra			;1fd0
	rra			;1fd1
	call L_1FE3		;1fd2
L_1FD5:
	ld a,(hl)			;1fd5
	dec b			;1fd6
	jr nz,L_1FDB		;1fd7
	ld c,0ffh		;1fd9
L_1FDB:
	inc b			;1fdb
	call L_1FE3		;1fdc
	dec hl			;1fdf
	djnz L_1FC8		;1fe0
	ret			;1fe2
L_1FE3:
	and 00fh		;1fe3
	jr z,L_1FE9		;1fe5
	ld c,0ffh		;1fe7
L_1FE9:
	add a,050h		;1fe9
	and c			;1feb
	call L_204A		;1fec
	ld a,d			;1fef
	add a,008h		;1ff0
	ld d,a			;1ff2
	ret			;1ff3
L_1FF4:
	ld a,(hl)			;1ff4
	rra			;1ff5
	rra			;1ff6
	rra			;1ff7
	rra			;1ff8
	call L_1FFD		;1ff9
	ld a,(hl)			;1ffc
L_1FFD:
	and 00fh		;1ffd
	add a,040h		;1fff
	call L_204A		;2001
	ld a,d			;2004
	add a,008h		;2005
	ld d,a			;2007
	ret			;2008
L_2009:
	ld c,000h		;2009
	ld a,(hl)			;200b
	rra			;200c
	rra			;200d
	rra			;200e
	rra			;200f
	and 00fh		;2010
	jr z,L_2016		;2012
	ld c,0ffh		;2014
L_2016:
	call L_201C		;2016
	ld a,(hl)			;2019
	ld c,0ffh		;201a
L_201C:
	add a,040h		;201c
	and c			;201e
	call L_204A		;201f
	ld a,d			;2022
	add a,008h		;2023
	ld d,a			;2025
	ret			;2026
L_2027:
	call L_2035		;2027
	call L_204A		;202a
	ret			;202d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x202e..0x2035  (7 bytes)
DATA_202E:
	defb 0cdh,035h,020h,0cdh,05ch,020h,0c9h	; 202e

; ======================================================================
; CODIGO 0x2035..0x207e  (73 bytes)
; ======================================================================


L_2035:
	ld a,(hl)			;2035
	inc hl			;2036
	ld e,(hl)			;2037
	inc hl			;2038
	ld d,(hl)			;2039
	inc hl			;203a
	ret			;203b
L_203C:
	ld b,a			;203c
	add a,a			;203d
	add a,b			;203e
	jp 0806bh		;203f   ; -> carg2 suma_hl
L_2042:
	add a,a			;2042
	call 0806bh		;2043   ; -> carg2 suma_hl
	ld e,(hl)			;2046
	inc hl			;2047
	ld d,(hl)			;2048
	ret			;2049
L_204A:
	push bc			;204a
	push hl			;204b
	push de			;204c
	call L_206E		;204d
	ld bc,00808h		;2050
	ld a,001h		;2053
	call 082afh		;2055   ; -> carg2 copia
	pop de			;2058
	pop hl			;2059
	pop bc			;205a
	ret			;205b
L_205C:
	push bc			;205c
	push hl			;205d
	push de			;205e
	call L_206E		;205f
	ld bc,00606h		;2062
	ld a,001h		;2065
	call 082afh		;2067   ; -> carg2 copia
	pop de			;206a
	pop hl			;206b
	pop bc			;206c
	ret			;206d
L_206E:
	ld b,a			;206e
	and 01fh		;206f
	add a,a			;2071
	add a,a			;2072
	add a,a			;2073
	ld h,a			;2074
	ld a,b			;2075
	and 0e0h		;2076
	rrca			;2078
	rrca			;2079
	add a,080h		;207a
	ld l,a			;207c
	ret			;207d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x207e..0x2189  (267 bytes)
DATA_207E:
	defb 05ah,0a3h,0aah,05bh,0b3h,0aah,05ch,0a3h,0b4h,05dh,0b3h,0b4h,05eh,0a3h,0c0h,04ah	; 207e  Z..[..\..]..^..J
	defb 0a3h,0aah,04bh,0b3h,0aah,04ch,0a3h,0b4h,04dh,0b3h,0b4h,04eh,0a3h,0c0h,01ah,021h	; 208e  ..K..L..M..N...!
	defb 025h,021h,030h,021h,013h,021h,021h,021h,029h,021h,0efh,020h,0fbh,020h,003h,021h	; 209e  %!0!.!!!)!. . .!
	defb 0e7h,020h,0f7h,020h,0ffh,020h,03bh,021h,037h,021h,042h,021h,0f3h,020h,0cch,020h	; 20ae  . . . .!7!B!. .
	defb 00bh,021h,0ebh,020h,0cch,020h,007h,021h,0cdh,020h,0d4h,020h,00fh,021h,000h,002h	; 20be  .!. . .!. . .!..
	defb 001h,084h,0dfh,002h,084h,0eah,006h,00bh,08ch,0e0h,00ch,092h,0e0h,00dh,08ch,0eah	; 20ce  ................
	defb 00eh,092h,0eah,00fh,0adh,0e0h,010h,0adh,0eah,001h,004h,08dh,0d8h,001h,003h,085h	; 20de  ................
	defb 0d8h,001h,008h,08dh,0f0h,001h,007h,085h,0f0h,001h,005h,08dh,0d8h,001h,009h,08dh	; 20ee  ................
	defb 0f0h,001h,006h,08dh,0d8h,001h,00ah,08dh,0f0h,001h,034h,085h,0d8h,001h,035h,085h	; 20fe  ..........4...5.
	defb 0f0h,001h,019h,0a5h,0e4h,002h,011h,0a5h,0d8h,012h,0adh,0d8h,002h,015h,0a5h,0f0h	; 210e  ................
	defb 016h,0adh,0f0h,001h,013h,0adh,0d8h,001h,017h,0adh,0f0h,002h,011h,0a5h,0d8h,014h	; 211e  ................
	defb 0adh,0d8h,002h,015h,0a5h,0f0h,018h,0adh,0f0h,001h,01ah,0adh,0e4h,002h,01bh,0b3h	; 212e  ................
	defb 0e0h,01ch,0b3h,0e8h,003h,01ah,0adh,0e4h,01dh,0b3h,0e0h,01eh,0b3h,0e8h,014h,022h	; 213e  ..............."
	defb 085h,0d8h,023h,08dh,0d8h,024h,085h,0f0h,025h,08dh,0f0h,020h,084h,0dfh,021h,084h	; 214e  ..#..$..%.. ..!.
	defb 0eah,026h,08ch,0e0h,027h,094h,0e0h,028h,08ch,0e8h,029h,094h,0e8h,02ah,0adh,0e0h	; 215e  .&..'..(..)..*..
	defb 02bh,0adh,0eah,030h,0a5h,0e4h,02ch,0a5h,0d8h,02dh,0adh,0d8h,02eh,0a5h,0f0h,02fh	; 216e  +..0..,..-...../
	defb 0adh,0f0h,031h,0adh,0e4h,032h,0b3h,0e0h,033h,0b3h,0e8h	; 217e  ..1..2..3..

; ======================================================================
; CODIGO 0x2189..0x229f  (278 bytes)
; ======================================================================


L_2189:
	ld a,002h		;2189
	ld (0c09eh),a		;218b
	call L_23D4		;218e
	ld hl,0c100h		;2191
	ld de,0c101h		;2194
	ld bc,0003fh		;2197
	ld (hl),000h		;219a
	ldir		;219c
	ld hl,0c400h		;219e
	ld de,0c401h		;21a1
	ld bc,00bffh		;21a4
	ld (hl),000h		;21a7
	ldir		;21a9
	xor a			;21ab
	ld (0c190h),a		;21ac
	ld (0c029h),a		;21af
	ld (0c196h),a		;21b2
	ld (0c03ah),a		;21b5
	ld (0c432h),a		;21b8
	ld (0c192h),a		;21bb
	ld (0c190h),a		;21be
	ld (0c09ch),a		;21c1
	ld (0c0a5h),a		;21c4
	inc a			;21c7
	ld (0c433h),a		;21c8
	ld a,0ffh		;21cb
	ld (0c053h),a		;21cd
	ld hl,09999h		;21d0
	ld (0c43ch),hl		;21d3
	ld (0c43dh),hl		;21d6
	ld hl,(0c05dh)		;21d9
	ld a,l			;21dc
	call L_2266		;21dd
	ld (0c449h),a		;21e0
	ld a,h			;21e3
	call L_2266		;21e4
	ld (0c05eh),a		;21e7
	ld a,(0c05fh)		;21ea
	call L_2266		;21ed
	ld (0c05fh),a		;21f0
	ld de,00708h		;21f3
	ld a,r		;21f6
	ld l,a			;21f8
	ld h,000h		;21f9
	add hl,hl			;21fb
	add hl,hl			;21fc
	add hl,de			;21fd
	ld (0c44ah),hl		;21fe
	call L_2270		;2201
	call L_22D3		;2204
	call L_2324		;2207
	call L_2364		;220a
	call L_2475		;220d
	call L_237E		;2210
	ld a,(0c059h)		;2213
	and a			;2216
	jr z,L_221E		;2217
	ld a,002h		;2219
	ld (0c101h),a		;221b
L_221E:
	call L_24DC		;221e
	call L_1AC4		;2221
	ld a,001h		;2224
	ld (0c09bh),a		;2226
	ret			;2229
L_222A:
	ld a,(0c047h)		;222a
	cp 003h		;222d
	ret nz			;222f
	ld a,001h		;2230
	ld (0c550h),a		;2232
	ld (0c104h),a		;2235
	ld a,(0c049h)		;2238
	and a			;223b
	jr z,L_2244		;223c
	ld a,060h		;223e
	ld (0c404h),a		;2240
	ret			;2243
L_2244:
	ld a,0a0h		;2244
	ld (0c404h),a		;2246
	ld hl,(0c116h)		;2249
	dec hl			;224c
	ld (0c112h),hl		;224d
	ld a,080h		;2250
	ld (0c111h),a		;2252
	ld a,001h		;2255
	ld (0c432h),a		;2257
	ld hl,00140h		;225a
	ld (0c427h),hl		;225d
	ld a,010h		;2260
	ld (0c425h),a		;2262
	ret			;2265
L_2266:
	and a			;2266
	ret z			;2267
	cp 003h		;2268
	jr nz,L_226E		;226a
	ld a,001h		;226c
L_226E:
	inc a			;226e
	ret			;226f
L_2270:
	ld a,(0c353h)		;2270
	ld hl,0229fh		;2273
	call 08062h		;2276   ; -> carg2 palabra_tabla
	ex de,hl			;2279
	ld a,(0c355h)		;227a
	ld hl,022b3h		;227d
	call 08062h		;2280   ; -> carg2 palabra_tabla
	ex de,hl			;2283
	ld c,l			;2284
	ld b,e			;2285
	call 06a82h		;2286   ; -> carr3b L_6A82
	ld l,c			;2289
	ex de,hl			;228a
	ld a,(0c357h)		;228b
	ld hl,022c3h		;228e
	call 08062h		;2291   ; -> carg2 palabra_tabla
	ex de,hl			;2294
	ld c,l			;2295
	ld b,e			;2296
	call 06a82h		;2297   ; -> carr3b L_6A82
	ld l,c			;229a
	ld (0c11fh),hl		;229b
	ret			;229e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x229f..0x22d3  (52 bytes)
DATA_229F:
	defb 008h,0b0h,008h,0aah,008h,0a4h,008h,0a0h,008h,098h,008h,090h,008h,088h,008h,080h	; 229f  ................
	defb 007h,0f0h,007h,0e0h,005h,0d0h,005h,0e0h,005h,0f0h,006h,080h,006h,090h,006h,0a0h	; 22af  ................
	defb 006h,0b0h,006h,0c0h,006h,0f0h,007h,080h,007h,090h,007h,0a0h,007h,0a8h,007h,0b0h	; 22bf  ................
	defb 007h,0b8h,007h,0c0h	; 22cf

; ======================================================================
; CODIGO 0x22d3..0x22e0  (13 bytes)
; ======================================================================


L_22D3:
	ld a,(0c357h)		;22d3
	ld hl,022e0h		;22d6
	call 08062h		;22d9   ; -> carg2 palabra_tabla
	ld (0c36ch),hl		;22dc
	ret			;22df

; ----------------------------------------------------------------------
; DATOS sin identificar  0x22e0..0x22f0  (16 bytes)
DATA_22E0:
	defb 0ffh,0e0h,0ffh,0e8h,0ffh,0f0h,0ffh,0f8h,000h,080h,000h,088h,000h,090h,000h,098h	; 22e0  ................

; ======================================================================
; CODIGO 0x22f0..0x2346  (86 bytes)
; ======================================================================


L_22F0:
	call L_22D3		;22f0
	ld a,(0c357h)		;22f3
	ld hl,022c3h		;22f6
	call 08062h		;22f9   ; -> carg2 palabra_tabla
	ex de,hl			;22fc
	ld b,e			;22fd
	ld hl,(0c11fh)		;22fe
	ld c,l			;2301
	call 06a82h		;2302   ; -> carr3b L_6A82
	ld l,c			;2305
	ld (0c11fh),hl		;2306
	ret			;2309
L_230A:
	ld a,(0c355h)		;230a
	ld hl,022b3h		;230d
	call 08062h		;2310   ; -> carg2 palabra_tabla
	ex de,hl			;2313
	ld hl,(0c11fh)		;2314
	ld c,l			;2317
	ld b,e			;2318
	call 06a82h		;2319   ; -> carr3b L_6A82
	ld l,c			;231c
	ld (0c11fh),hl		;231d
	call L_2475		;2320
	ret			;2323
L_2324:
	ld a,(0c35ah)		;2324
	ld (0c100h),a		;2327
	ld a,005h		;232a
	ld (0c13eh),a		;232c
	ld a,(0c358h)		;232f
	ld c,a			;2332
	add a,a			;2333
	add a,a			;2334
	add a,c			;2335
	add a,a			;2336
	ld hl,02346h		;2337
	call 0806bh		;233a   ; -> carg2 suma_hl
	ld de,0c360h		;233d
	ld bc,0000ah		;2340
	ldir		;2343
	ret			;2345

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2346..0x2364  (30 bytes)
DATA_2346:
	defb 001h,0c8h,001h,080h,000h,0c0h,000h,090h,0ffh,0e0h,001h,0c8h,001h,090h,000h,0d0h	; 2346  ................
	defb 000h,0a0h,0ffh,0f0h,001h,0c8h,001h,0a0h,000h,0f0h,000h,0a0h,000h,098h	; 2356  ..............

; ======================================================================
; CODIGO 0x2364..0x23ea  (134 bytes)
; ======================================================================


L_2364:
	ld a,(0c351h)		;2364
	and a			;2367
	jr z,L_2378		;2368
	ld a,(0c350h)		;236a
	and a			;236d
	ld a,01ch		;236e
	jr nz,L_2374		;2370
	ld a,01eh		;2372
L_2374:
	ld (0c1a3h),a		;2374
	ret			;2377
L_2378:
	ld a,014h		;2378
	ld (0c1a3h),a		;237a
	ret			;237d
L_237E:
	call L_356C		;237e
	call L_23F4		;2381
	ret			;2384
L_2385:
	ld hl,(0c116h)		;2385
	ld de,0ffeeh		;2388
	add hl,de			;238b
	ld (0c121h),hl		;238c
	ld de,0000fh		;238f
	add hl,de			;2392
	ld (0c429h),hl		;2393
	call L_2C7E		;2396
	ld hl,001c0h		;2399
	ld (0c427h),hl		;239c
	ld a,001h		;239f
	ld (0c423h),a		;23a1
	ld a,038h		;23a4
	ld (0c425h),a		;23a6
	ld hl,00800h		;23a9
	ld (0c421h),hl		;23ac
	ld hl,00000h		;23af
	ld d,h			;23b2
	ld e,l			;23b3
	ld ix,0c4feh		;23b4
	ld bc,00008h		;23b8
	exx			;23bb
	ld b,050h		;23bc
L_23BE:
	exx			;23be
	ld a,c			;23bf
	add a,e			;23c0
	ld e,a			;23c1
	ld a,b			;23c2
	adc a,d			;23c3
	ld d,a			;23c4
	add hl,de			;23c5
	ld (ix+000h),l		;23c6
	ld (ix+001h),h		;23c9
	dec ix		;23cc
	dec ix		;23ce
	exx			;23d0
	djnz L_23BE		;23d1
	ret			;23d3
L_23D4:
	call 0819bh		;23d4   ; -> carg2 espera_vdp
	ld b,005h		;23d7
	ld hl,023eah		;23d9
L_23DC:
	push bc			;23dc
	ld c,(hl)			;23dd
	inc hl			;23de
	ld b,(hl)			;23df
	inc hl			;23e0
	push hl			;23e1
	call 08d95h		;23e2   ; -> carg2 escribe_reg
	pop hl			;23e5
	pop bc			;23e6
	djnz L_23DC		;23e7
	ret			;23e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x23ea..0x23f4  (10 bytes)
DATA_23EA:
	defb 001h,062h,005h,0efh,006h,01fh,00bh,001h,019h,003h	; 23ea  .b........

; ======================================================================
; CODIGO 0x23f4..0x2448  (84 bytes)
; ======================================================================


L_23F4:
	ld hl,02448h		;23f4
	ld de,0c400h		;23f7
	ld bc,00007h		;23fa
	ldir		;23fd
	ld a,008h		;23ff
	ld (0c40bh),a		;2401
	ld a,003h		;2404
	ld (0c40ch),a		;2406
	ld (0c411h),a		;2409
	ld hl,00000h		;240c
	ld (0c180h),hl		;240f
	ld (0c182h),hl		;2412
	ld (0c184h),hl		;2415
	ld de,02492h		;2418
	ld hl,(0c039h)		;241b
	ld h,000h		;241e
	add hl,de			;2420
	ld a,(hl)			;2421
	ld (0c101h),a		;2422
	ld (0ca28h),a		;2425
	call L_244F		;2428
	ld hl,00320h		;242b
	ld (0c11ah),hl		;242e
	ld a,0ffh		;2431
	ld (0c41bh),a		;2433
	ld hl,0f009h		;2436
	ld (0c36ah),hl		;2439
	ld a,(0c047h)		;243c
	cp 003h		;243f
	ret nz			;2441
	ld a,06ch		;2442
	ld (0c402h),a		;2444
	ret			;2447

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2448..0x244f  (7 bytes)
DATA_2448:
	defb 001h,000h,070h,000h,080h,000h,0ffh	; 2448

; ======================================================================
; CODIGO 0x244f..0x2465  (22 bytes)
; ======================================================================


L_244F:
	ld a,(0c353h)		;244f
	ld hl,02465h		;2452
	call 08062h		;2455   ; -> carg2 palabra_tabla
	ld (0c129h),hl		;2458
	ld (0c12bh),hl		;245b
	ld (0c12dh),hl		;245e
	ld (0c12fh),hl		;2461
	ret			;2464

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2465..0x2475  (16 bytes)
DATA_2465:
	defb 000h,088h,000h,080h,000h,078h,000h,068h,000h,058h,000h,048h,000h,038h,000h,020h	; 2465  .....x.h.X.H.8.

; ======================================================================
; CODIGO 0x2475..0x2482  (13 bytes)
; ======================================================================


L_2475:
	ld a,(0c355h)		;2475
	ld hl,02482h		;2478
	call 08062h		;247b   ; -> carg2 palabra_tabla
	ld (0c131h),hl		;247e
	ret			;2481

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2482..0x24a2  (32 bytes)
DATA_2482:
	defb 000h,000h,000h,010h,000h,030h,000h,040h,000h,060h,000h,080h,000h,090h,000h,0a0h	; 2482  .....0.@.`......
	defb 007h,006h,007h,007h,006h,007h,007h,006h,005h,007h,005h,006h,007h,007h,006h,007h	; 2492  ................

; ======================================================================
; CODIGO 0x24a2..0x2541  (159 bytes)
; ======================================================================


L_24A2:
	call L_26D2		;24a2
	call 08116h		;24a5   ; -> carg2 apaga_pantalla
	call L_252F		;24a8
	call L_1CD6		;24ab
	call L_2385		;24ae
	call L_2690		;24b1
	call L_3032		;24b4
	call L_2651		;24b7
	call L_24FF		;24ba
	call L_0539		;24bd
	call 08a81h		;24c0   ; -> carg2 lee_carrera
	call 07fe0h		;24c3   ; -> carr3b L_7FE0
	ret			;24c6
L_24C7:
	call L_252F		;24c7
	call L_2690		;24ca
	call L_24FF		;24cd
	call L_3032		;24d0
	call L_2C7E		;24d3
	call L_2651		;24d6
	jp 07fe0h		;24d9   ; -> carr3b L_7FE0
L_24DC:
	ld de,00450h		;24dc
	ld hl,00200h		;24df
	call 0892bh		;24e2   ; -> carg2 lee_d000
	ld a,003h		;24e5
	ld (0faf6h),a		;24e7
	ld hl,0f800h		;24ea
	ld de,0d000h		;24ed
	call 08de9h		;24f0   ; -> carg2 rle_vram0
	ld hl,0c700h		;24f3
	ld a,0e0h		;24f6
	ld b,080h		;24f8
L_24FA:
	ld (hl),a			;24fa
	inc hl			;24fb
	djnz L_24FA		;24fc
	ret			;24fe
L_24FF:
	ld de,00360h		;24ff
	ld hl,01000h		;2502
	call 0893dh		;2505   ; -> carg2 lee_4000
	xor a			;2508
	ld (0faf6h),a		;2509
	ld hl,04000h		;250c
	ld de,06800h		;250f
	ld b,0c0h		;2512
	call 08437h		;2514   ; -> carg2 copia_bloques
	ld hl,05800h		;2517
	ld de,00000h		;251a
	ld b,040h		;251d
	call 08437h		;251f   ; -> carg2 copia_bloques
	ld hl,000d0h		;2522
	ld bc,00004h		;2525
	xor a			;2528
	ld d,000h		;2529
	call 08273h		;252b   ; -> carg2 rellena
	ret			;252e
L_252F:
	ld hl,02541h		;252f
	call 0818dh		;2532   ; -> carg2 paleta_lista
	ld a,(0c039h)		;2535
	ld hl,0255dh		;2538
	call 08062h		;253b   ; -> carg2 palabra_tabla
	jp 0818dh		;253e   ; -> carg2 paleta_lista

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2541..0x2651  (272 bytes)
DATA_2541:
	defb 000h,000h,000h,003h,000h,004h,005h,007h,000h,007h,060h,000h,00ah,070h,003h,00bh	; 2541  ..........`..p..
	defb 077h,007h,00dh,070h,006h,00eh,025h,003h,00fh,000h,000h,0ffh,07dh,025h,08bh,025h	; 2551  w..p..%.....}%.%
	defb 098h,025h,0a5h,025h,0b2h,025h,0bfh,025h,0cch,025h,0d9h,025h,0e6h,025h,0f3h,025h	; 2561  .%.%.%.%.%.%.%.%
	defb 000h,026h,00dh,026h,01ah,026h,027h,026h,037h,026h,044h,026h,004h,007h,004h,006h	; 2571  .&.&.&'&7&D&....
	defb 056h,005h,008h,010h,003h,00ch,030h,002h,0ffh,0ffh,004h,007h,004h,006h,056h,005h	; 2581  V.....0.......V.
	defb 008h,000h,003h,00ch,000h,002h,0ffh,004h,007h,004h,006h,056h,005h,008h,062h,004h	; 2591  ...........V..b.
	defb 00ch,000h,003h,0ffh,004h,027h,005h,006h,045h,005h,008h,022h,004h,00ch,041h,003h	; 25a1  .....'..E.."..A.
	defb 0ffh,004h,007h,002h,006h,055h,005h,008h,020h,003h,00ch,022h,002h,0ffh,004h,007h	; 25b1  .....U.. .."....
	defb 003h,006h,045h,004h,008h,023h,002h,00ch,000h,003h,0ffh,004h,007h,004h,006h,045h	; 25c1  ..E..#.........E
	defb 004h,008h,030h,002h,00ch,010h,002h,0ffh,004h,007h,004h,006h,045h,004h,008h,000h	; 25d1  ..0.........E...
	defb 003h,00ch,000h,002h,0ffh,004h,007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h	; 25e1  .........V......
	defb 002h,0ffh,004h,007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h,002h,0ffh,004h	; 25f1  ......V.........
	defb 007h,004h,006h,045h,005h,008h,010h,003h,00ch,040h,003h,0ffh,004h,007h,004h,006h	; 2601  ...E.....@......
	defb 045h,005h,008h,001h,003h,00ch,050h,003h,0ffh,004h,007h,003h,006h,045h,005h,008h	; 2611  E.....P......E..
	defb 050h,003h,00ch,000h,003h,0ffh,004h,007h,003h,006h,045h,005h,008h,000h,003h,00ch	; 2621  P.........E.....
	defb 040h,002h,00eh,025h,003h,0ffh,004h,007h,001h,006h,045h,005h,008h,030h,002h,00ch	; 2631  @..%......E..0..
	defb 001h,003h,0ffh,004h,027h,005h,006h,046h,005h,008h,000h,003h,00ch,040h,002h,0ffh	; 2641  ....'..F.....@..

; ======================================================================
; CODIGO 0x2651..0x271b  (202 bytes)
; ======================================================================


L_2651:
	ld hl,0c19fh		;2651
	ld c,000h		;2654
	ld de,00010h		;2656
	call L_2665		;2659
	ld c,000h		;265c
	ld de,08010h		;265e
	call L_2665		;2661
	ret			;2664
L_2665:
	ld a,(hl)			;2665
	push hl			;2666
	ld h,000h		;2667
	bit 0,a		;2669
	jr z,L_266F		;266b
	ld h,080h		;266d
L_266F:
	and 006h		;266f
	add a,a			;2671
	add a,a			;2672
	add a,a			;2673
	add a,a			;2674
	ld l,a			;2675
	ld a,c			;2676
	or 003h		;2677
	ld bc,08020h		;2679
	call 082afh		;267c   ; -> carg2 copia
	pop hl			;267f
	inc hl			;2680
	ret			;2681
L_2682:
	call L_18DC		;2682
	ld hl,0cc00h		;2685
	ld c,(hl)			;2688
	inc hl			;2689
	ld b,(hl)			;268a
	ld (0c116h),bc		;268b
	ret			;268f
L_2690:
	ld hl,00000h		;2690
	ld bc,00030h		;2693
	ld a,044h		;2696
	ld d,000h		;2698
	call 08273h		;269a   ; -> carg2 rellena
	ld hl,000d4h		;269d
	ld bc,0002ch		;26a0
	ld a,044h		;26a3
	ld d,000h		;26a5
	call 08273h		;26a7   ; -> carg2 rellena
	ld hl,00030h		;26aa
	ld bc,00050h		;26ad
	ld a,088h		;26b0
	ld d,000h		;26b2
	call 08273h		;26b4   ; -> carg2 rellena
	ld hl,00000h		;26b7
	ld bc,00080h		;26ba
	ld a,088h		;26bd
	ld d,001h		;26bf
	call 08273h		;26c1   ; -> carg2 rellena
	ld hl,000a0h		;26c4
	ld bc,00040h		;26c7
	ld a,088h		;26ca
	ld d,001h		;26cc
	call 08273h		;26ce   ; -> carg2 rellena
	ret			;26d1
L_26D2:
	ld a,003h		;26d2
	ld (0faf6h),a		;26d4
	ld a,(0c039h)		;26d7
	ld hl,0271bh		;26da
	call 08062h		;26dd   ; -> carg2 palabra_tabla
	ex de,hl			;26e0
	call 08abch		;26e1   ; -> carg2 lee_32
	ld b,010h		;26e4
	ld hl,04000h		;26e6
L_26E9:
	ld a,010h		;26e9
	sub b			;26eb
	and 003h		;26ec
	rrca			;26ee
	rrca			;26ef
	rrca			;26f0
	ld e,a			;26f1
	ld a,010h		;26f2
	sub b			;26f4
	and 0fch		;26f5
	add a,a			;26f7
	add a,a			;26f8
	add a,080h		;26f9
	ld d,a			;26fb
	ld (0c452h),de		;26fc
	push bc			;2700
	call L_2708		;2701
	pop bc			;2704
	djnz L_26E9		;2705
	ret			;2707
L_2708:
	ld b,020h		;2708
L_270A:
	push bc			;270a
	ld bc,00020h		;270b
	call 08d08h		;270e   ; -> carg2 ldirvm
	ex de,hl			;2711
	ld bc,00080h		;2712
	add hl,bc			;2715
	ex de,hl			;2716
	pop bc			;2717
	djnz L_270A		;2718
	ret			;271a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x271b..0x273b  (32 bytes)
DATA_271B:
	defb 058h,000h,078h,000h,098h,000h,0b8h,000h,0d8h,000h,0f8h,000h,018h,001h,038h,001h	; 271b  X.x...........8.
	defb 058h,001h,078h,001h,098h,001h,0b8h,001h,0d8h,001h,0f8h,001h,018h,002h,038h,002h	; 272b  X.x...........8.

; ======================================================================
; CODIGO 0x273b..0x2808  (205 bytes)
; ======================================================================


L_273B:
	ld a,(0c02ch)		;273b
	and a			;273e
	ret z			;273f
	ld a,(0c420h)		;2740
	and a			;2743
	ret nz			;2744
	ld hl,0c180h		;2745
	call L_274E		;2748
	ld hl,0c183h		;274b
L_274E:
	ld a,006h		;274e
	add a,(hl)			;2750
	daa			;2751
	ld (hl),a			;2752
	ret nc			;2753
	inc l			;2754
	ld a,(hl)			;2755
	add a,001h		;2756
	daa			;2758
	ld (hl),a			;2759
	cp 060h		;275a
	ret c			;275c
	ld (hl),000h		;275d
	inc l			;275f
	ld a,(hl)			;2760
	add a,001h		;2761
	daa			;2763
	ret c			;2764
	ld (hl),a			;2765
	ret			;2766
L_2767:
	ld hl,(0c110h)		;2767
	push hl			;276a
	call L_2972		;276b
	pop hl			;276e
	ld de,(0c110h)		;276f
	and a			;2773
	sbc hl,de		;2774
	ld (0c440h),hl		;2776
	ld a,(0c420h)		;2779
	and a			;277c
	ret nz			;277d
	call L_278E		;277e
	call L_29FB		;2781
	call L_3200		;2784
	call L_27E3		;2787
	call L_2C09		;278a
	ret			;278d
L_278E:
	ld a,(0c047h)		;278e
	cp 003h		;2791
	ret z			;2793
	ld a,(0c020h)		;2794
	and a			;2797
	jr nz,L_27D4		;2798
	ld hl,(0c112h)		;279a
	ld de,(0c121h)		;279d
	and a			;27a1
	sbc hl,de		;27a2
	jr nz,L_27B3		;27a4
	ld hl,0c40fh		;27a6
	ld a,(hl)			;27a9
	and a			;27aa
	ret nz			;27ab
	ld (hl),001h		;27ac
	xor a			;27ae
	ld (0c123h),a		;27af
	ret			;27b2
L_27B3:
	ld a,(0c101h)		;27b3
	and a			;27b6
	ret z			;27b7
	ld a,(0c40fh)		;27b8
	and a			;27bb
	ret z			;27bc
	ld de,0000eh		;27bd
	sbc hl,de		;27c0
	ret nz			;27c2
	ld a,(0c404h)		;27c3
	cp 0a8h		;27c6
	ret c			;27c8
	ld a,001h		;27c9
	ld (0c020h),a		;27cb
	ld a,018h		;27ce
	ld (0c44eh),a		;27d0
	ret			;27d3
L_27D4:
	ld hl,0c44eh		;27d4
	dec (hl)			;27d7
	ret nz			;27d8
	ld a,002h		;27d9
	ld (0c020h),a		;27db
	xor a			;27de
	ld (0c40fh),a		;27df
	ret			;27e2
L_27E3:
	ld a,(0c039h)		;27e3
	ld hl,02808h		;27e6
	call 08062h		;27e9   ; -> carg2 palabra_tabla
	ld a,(0c111h)		;27ec
	and 07fh		;27ef
	ld de,00014h		;27f1
	cp 02ah		;27f4
	jp c,L_2804		;27f6
	ld de,0000ah		;27f9
	cp 054h		;27fc
	jp c,L_2804		;27fe
	ld de,00000h		;2801
L_2804:
	add hl,de			;2804
	jp 0818dh		;2805   ; -> carg2 paleta_lista

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2808..0x2972  (362 bytes)
DATA_2808:
	defb 028h,028h,046h,028h,064h,028h,018h,029h,028h,028h,082h,028h,0a0h,028h,0beh,028h	; 2808  ((F(d(.)((.(.(.(
	defb 0dch,028h,0fah,028h,018h,029h,028h,028h,054h,029h,036h,029h,028h,028h,028h,028h	; 2818  .(.(.)((T)6)((((
	defb 001h,070h,000h,002h,077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,070h,000h	; 2828  .p..w..w...w..p.
	defb 009h,077h,007h,0ffh,001h,077h,007h,002h,077h,007h,009h,070h,000h,0ffh,001h,070h	; 2838  .w...w..w..p...p
	defb 000h,002h,077h,007h,009h,000h,006h,0ffh,001h,000h,006h,002h,070h,000h,009h,077h	; 2848  ..w.........p..w
	defb 007h,0ffh,001h,077h,007h,002h,000h,006h,009h,070h,000h,0ffh,001h,007h,000h,002h	; 2858  ...w.....p......
	defb 077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,007h,000h,009h,077h,007h,0ffh	; 2868  w..w...w.....w..
	defb 001h,077h,007h,002h,077h,007h,009h,007h,000h,0ffh,001h,070h,000h,002h,070h,000h	; 2878  .w..w......p..p.
	defb 009h,077h,007h,0ffh,001h,077h,007h,002h,070h,000h,009h,070h,000h,0ffh,001h,070h	; 2888  .w...w..p..p...p
	defb 000h,002h,077h,007h,009h,070h,000h,0ffh,001h,070h,000h,002h,077h,007h,009h,017h	; 2898  ..w..p...p..w...
	defb 002h,0ffh,001h,017h,002h,002h,070h,000h,009h,077h,007h,0ffh,001h,077h,007h,002h	; 28a8  ......p..w...w..
	defb 017h,002h,009h,070h,000h,0ffh,001h,070h,003h,002h,077h,007h,009h,077h,007h,0ffh	; 28b8  ...p...p..w..w..
	defb 001h,077h,007h,002h,070h,003h,009h,077h,007h,0ffh,001h,077h,007h,002h,077h,007h	; 28c8  .w..p..w...w..w.
	defb 009h,070h,003h,0ffh,001h,077h,007h,002h,015h,001h,009h,040h,000h,0ffh,001h,040h	; 28d8  .p...w.....@...@
	defb 000h,002h,077h,007h,009h,015h,001h,0ffh,001h,015h,001h,002h,040h,000h,009h,077h	; 28e8  ..w.........@..w
	defb 007h,0ffh,001h,073h,007h,002h,027h,002h,009h,073h,007h,0ffh,001h,073h,007h,002h	; 28f8  ...s..'..s...s..
	defb 073h,007h,009h,027h,002h,0ffh,001h,027h,002h,002h,073h,007h,009h,073h,007h,0ffh	; 2908  s..'...'..s..s..
	defb 001h,060h,000h,002h,077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,060h,000h	; 2918  .`..w..w...w..`.
	defb 009h,077h,007h,0ffh,001h,077h,007h,002h,077h,007h,009h,060h,000h,0ffh,001h,005h	; 2928  .w...w..w..`....
	defb 001h,002h,077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,005h,001h,009h,077h	; 2938  ..w..w...w.....w
	defb 007h,0ffh,001h,077h,007h,002h,077h,007h,009h,005h,001h,0ffh,001h,000h,004h,002h	; 2948  ...w..w.........
	defb 077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,000h,004h,009h,077h,007h,0ffh	; 2958  w..w...w.....w..
	defb 001h,077h,007h,002h,077h,007h,009h,000h,004h,0ffh	; 2968  .w..w.....

; ======================================================================
; CODIGO 0x2972..0x2aec  (378 bytes)
; ======================================================================


L_2972:
	ld de,(0c110h)		;2972
	ld hl,(0c114h)		;2976
	add hl,hl			;2979
	add hl,de			;297a
	ld (0c110h),hl		;297b
	ret nc			;297e
	ld a,(0c020h)		;297f
	and a			;2982
	ret nz			;2983
	ld hl,(0c112h)		;2984
	inc hl			;2987
	ld (0c112h),hl		;2988
	ld de,(0c116h)		;298b
	call L_17E3		;298f
	ret c			;2992
	ld hl,0c432h		;2993
	ld a,(hl)			;2996
	and a			;2997
	jr z,L_29AB		;2998
	dec (hl)			;299a
	ld hl,00000h		;299b
	ld (0c112h),hl		;299e
	ld a,(0c101h)		;29a1
	ld (0ca33h),a		;29a4
	call 07a5ch		;29a7   ; -> carr3b L_7A5C
	ret			;29aa
L_29AB:
	ld hl,(0c184h)		;29ab
	ld de,(0c43dh)		;29ae
	ld a,(0c183h)		;29b2
	ld b,a			;29b5
	call L_17E3		;29b6
	jr c,L_29C5		;29b9
	jr nz,L_29CB		;29bb
	ld a,(0c43ch)		;29bd
	ld c,a			;29c0
	ld a,b			;29c1
	cp c			;29c2
	jr nc,L_29CB		;29c3
L_29C5:
	ld (0c43ch),a		;29c5
	ld (0c43dh),hl		;29c8
L_29CB:
	ld hl,00000h		;29cb
	ld (0c112h),hl		;29ce
	call L_1FA1		;29d1
	ld hl,00000h		;29d4
	ld (0c183h),hl		;29d7
	ld (0c184h),hl		;29da
	ld hl,0c101h		;29dd
	ld a,(hl)			;29e0
	sub 001h		;29e1
	daa			;29e3
	ld (hl),a			;29e4
	jp nc,L_1F83		;29e5
	xor a			;29e8
	ld (0c19ch),a		;29e9
	inc a			;29ec
	ld (0c420h),a		;29ed
	ld a,002h		;29f0
	ld (0c19ah),a		;29f2
	ld a,001h		;29f5
	call 09003h		;29f7   ; -> son2fm L_9003 o son2 L_9003
	ret			;29fa
L_29FB:
	ld a,(0c020h)		;29fb
	and a			;29fe
	jr z,L_2A0E		;29ff
	ld hl,0d000h		;2a01
	ld b,00fh		;2a04
	ld a,008h		;2a06
L_2A08:
	ld (hl),a			;2a08
	inc hl			;2a09
	djnz L_2A08		;2a0a
	jr L_2A24		;2a0c
L_2A0E:
	ld a,(0c40fh)		;2a0e
	and a			;2a11
	jp nz,L_2B54		;2a12
	ld hl,(0c112h)		;2a15
	ld de,0cc02h		;2a18
	add hl,de			;2a1b
	ld de,0d002h		;2a1c
	ld bc,0000fh		;2a1f
	ldir		;2a22
L_2A24:
	xor a			;2a24
	ld (0d040h),a		;2a25
	ld ix,0d002h		;2a28
	ld iy,0d89fh		;2a2c
	ld a,(0c111h)		;2a30
	rra			;2a33
	rra			;2a34
	rra			;2a35
	and 01fh		;2a36
	ld hl,02af4h		;2a38
	call 0806bh		;2a3b   ; -> carg2 suma_hl
	ld a,(hl)			;2a3e
	ld (ix-002h),a		;2a3f
	ld hl,00000h		;2a42
	ld e,l			;2a45
	ld d,l			;2a46
	ld c,l			;2a47
	ld b,l			;2a48
	ld a,(ix+000h)		;2a49
	and 03fh		;2a4c
	ld (ix-001h),a		;2a4e
	bit 5,a		;2a51
	jr z,L_2A58		;2a53
	or 0c0h		;2a55
	dec b			;2a57
L_2A58:
	ld c,a			;2a58
	exx			;2a59
	call L_2AD8		;2a5a
	exx			;2a5d
	ld a,04eh		;2a5e
L_2A60:
	ex af,af'			;2a60
	ld a,c			;2a61
	add a,e			;2a62
	ld e,a			;2a63
	ld a,b			;2a64
	adc a,d			;2a65
	ld d,a			;2a66
	add hl,de			;2a67
	exx			;2a68
	ld a,h			;2a69
	exx			;2a6a
	add a,l			;2a6b
	ld (iy-001h),a		;2a6c
	exx			;2a6f
	ld a,h			;2a70
	add hl,bc			;2a71
	exx			;2a72
	add a,h			;2a73
	ld (iy+000h),a		;2a74
	dec iy		;2a77
	dec iy		;2a79
	ex af,af'			;2a7b
	cp (ix-002h)		;2a7c
	jr nz,L_2AC8		;2a7f
	ex af,af'			;2a81
	push hl			;2a82
	push de			;2a83
	ld hl,0d040h		;2a84
	ld a,(hl)			;2a87
	cp 005h		;2a88
	jr c,L_2A99		;2a8a
	cp 00fh		;2a8c
	jr nc,L_2A96		;2a8e
	ex af,af'			;2a90
	ld e,a			;2a91
	ex af,af'			;2a92
	ld a,e			;2a93
	jr L_2AB5		;2a94
L_2A96:
	ex af,af'			;2a96
	jr L_2AC8		;2a97
L_2A99:
	inc (hl)			;2a99
	add a,a			;2a9a
	ld e,a			;2a9b
	ld d,000h		;2a9c
	ld hl,02aech		;2a9e
	add hl,de			;2aa1
	ld e,(hl)			;2aa2
	inc hl			;2aa3
	ld d,(hl)			;2aa4
	ld a,(0c111h)		;2aa5
	rra			;2aa8
	rra			;2aa9
	rra			;2aaa
	rra			;2aab
	and 00fh		;2aac
	add a,e			;2aae
	ld e,a			;2aaf
	jr nc,L_2AB3		;2ab0
	inc d			;2ab2
L_2AB3:
	ld a,(de)			;2ab3
	inc hl			;2ab4
L_2AB5:
	inc ix		;2ab5
	ld (ix-002h),a		;2ab7
	pop de			;2aba
	pop hl			;2abb
	ld a,(ix+000h)		;2abc
	and 03fh		;2abf
	cp (ix-001h)		;2ac1
	call nz,L_2ACD		;2ac4
	ex af,af'			;2ac7
L_2AC8:
	dec a			;2ac8
	jp nz,L_2A60		;2ac9
	ret			;2acc
L_2ACD:
	ld c,a			;2acd
	ld b,000h		;2ace
	bit 5,a		;2ad0
	ret z			;2ad2
	dec b			;2ad3
	or 0c0h		;2ad4
	ld c,a			;2ad6
	ret			;2ad7
L_2AD8:
	ld bc,(0c118h)		;2ad8
	ld h,b			;2adc
	ld l,c			;2add
	ld a,b			;2ade
	cpl			;2adf
	ld b,a			;2ae0
	ld a,c			;2ae1
	cpl			;2ae2
	ld c,a			;2ae3
	inc bc			;2ae4
	add hl,hl			;2ae5
	add hl,hl			;2ae6
	add hl,hl			;2ae7
	add hl,hl			;2ae8
	add hl,hl			;2ae9
	add hl,hl			;2aea
	ret			;2aeb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2aec..0x2b54  (104 bytes)
DATA_2AEC:
	defb 014h,02bh,024h,02bh,034h,02bh,044h,02bh,032h,032h,033h,033h,034h,034h,035h,035h	; 2aec  .+$+4+D+22334455
	defb 036h,036h,037h,037h,038h,039h,039h,039h,03ah,03ah,03bh,03bh,03ch,03dh,03eh,03fh	; 2afc  66778999::..<=>?
	defb 040h,041h,042h,043h,044h,045h,046h,047h,027h,027h,028h,028h,029h,029h,02ah,02ah	; 2b0c  @ABCDEFG''(())**
	defb 02bh,02bh,02ch,02dh,02eh,02fh,030h,031h,021h,021h,021h,022h,022h,022h,023h,023h	; 2b1c  ++,-./01!!!"""##
	defb 024h,024h,025h,025h,026h,026h,027h,027h,01dh,01dh,01dh,01dh,01dh,01dh,01eh,01eh	; 2b2c  $$%%&&''........
	defb 01eh,01eh,01eh,01fh,01fh,01fh,020h,020h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; 2b3c  ......  ........
	defb 01bh,01bh,01bh,01bh,01bh,01ch,01ch,01ch	; 2b4c  ........

; ======================================================================
; CODIGO 0x2b54..0x2bc9  (117 bytes)
; ======================================================================


L_2B54:
	call L_2AD8		;2b54
	ld de,0d89fh		;2b57
	ld a,04eh		;2b5a
L_2B5C:
	ex de,hl			;2b5c
	ld (hl),d			;2b5d
	dec l			;2b5e
	ld (hl),e			;2b5f
	dec l			;2b60
	ex de,hl			;2b61
	add hl,bc			;2b62
	dec a			;2b63
	jr nz,L_2B5C		;2b64
	ld a,(0c121h)		;2b66
	ld d,a			;2b69
	ld e,000h		;2b6a
	ld hl,(0c111h)		;2b6c
	and a			;2b6f
	sbc hl,de		;2b70
	add hl,hl			;2b72
	add hl,hl			;2b73
	add hl,hl			;2b74
	add hl,hl			;2b75
	ld c,h			;2b76
	ld hl,0c123h		;2b77
	ld a,(hl)			;2b7a
	ld de,02bc9h		;2b7b
	call 08070h		;2b7e   ; -> carg2 suma_de
L_2B81:
	ld a,(hl)			;2b81
	cp 050h		;2b82
	jr nc,L_2B8E		;2b84
	ld a,(de)			;2b86
	cp c			;2b87
	jr nc,L_2B93		;2b88
	inc (hl)			;2b8a
	inc de			;2b8b
	jr L_2B81		;2b8c
L_2B8E:
	xor a			;2b8e
	ld (0c40fh),a		;2b8f
	ret			;2b92
L_2B93:
	ld a,(hl)			;2b93
	ld hl,0d89fh		;2b94
	ld de,0c69fh		;2b97
	sub 050h		;2b9a
	jr z,L_2BA6		;2b9c
	neg		;2b9e
	add a,a			;2ba0
	ld c,a			;2ba1
	ld b,000h		;2ba2
	lddr		;2ba4
L_2BA6:
	ld a,(0c123h)		;2ba6
	and a			;2ba9
	ret z			;2baa
	ld bc,0c4feh		;2bab
	dec e			;2bae
	dec l			;2baf
	exx			;2bb0
	ld b,a			;2bb1
L_2BB2:
	exx			;2bb2
	ld a,(bc)			;2bb3
	add a,(hl)			;2bb4
	ld (de),a			;2bb5
	inc c			;2bb6
	inc l			;2bb7
	inc e			;2bb8
	ld a,(bc)			;2bb9
	adc a,(hl)			;2bba
	ld (de),a			;2bbb
	dec c			;2bbc
	dec c			;2bbd
	dec c			;2bbe
	dec l			;2bbf
	dec l			;2bc0
	dec l			;2bc1
	dec e			;2bc2
	dec e			;2bc3
	dec e			;2bc4
	exx			;2bc5
	djnz L_2BB2		;2bc6
	ret			;2bc8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2bc9..0x2c09  (64 bytes)
DATA_2BC9:
	defb 000h,010h,020h,030h,040h,050h,060h,068h,070h,078h,080h,088h,090h,096h,09ch,09eh	; 2bc9  .. 0@P`hpx......
	defb 0a0h,0a5h,0aah,0ach,0b0h,0b2h,0b4h,0b6h,0b8h,0bah,0bch,0beh,0c0h,0c2h,0c4h,0c6h	; 2bd9  ................
	defb 0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 2be9  ................
	defb 0d8h,0d8h,0d9h,0d9h,0dah,0dah,0dbh,0dbh,0dch,0dch,0deh,0deh,0dfh,0dfh,0dfh,0e0h	; 2bf9  ................

; ======================================================================
; CODIGO 0x2c09..0x2ed0  (711 bytes)
; ======================================================================


L_2C09:
	ld hl,(0c022h)		;2c09
	ld (0d001h),hl		;2c0c
	call L_2DCE		;2c0f
	ld hl,(0c022h)		;2c12
	ld de,(0d001h)		;2c15
	and a			;2c19
	sbc hl,de		;2c1a
	ld (0c436h),hl		;2c1c
	ld a,(0c023h)		;2c1f
	ld c,a			;2c22
	ld a,(0d002h)		;2c23
	xor c			;2c26
	jp m,L_2C46		;2c27
	call L_2CAC		;2c2a
	ld a,b			;2c2d
	dec a			;2c2e
	ret z			;2c2f
	call L_2CC0		;2c30
	call L_2CD5		;2c33
	call L_2CDE		;2c36
	call L_2CF9		;2c39
	ld e,010h		;2c3c
	ld c,020h		;2c3e
	ld a,003h		;2c40
	call 082afh		;2c42   ; -> carg2 copia
	ret			;2c45
L_2C46:
	call L_2D09		;2c46
	ld a,b			;2c49
	dec a			;2c4a
	jr z,L_2C62		;2c4b
	call L_2CC0		;2c4d
	call L_2CD5		;2c50
	call L_2D1E		;2c53
	call L_2D30		;2c56
	ld e,010h		;2c59
	ld c,020h		;2c5b
	ld a,003h		;2c5d
	call 082afh		;2c5f   ; -> carg2 copia
L_2C62:
	call L_2D3E		;2c62
	call L_2D99		;2c65
	call L_2CC0		;2c68
	call L_2CD5		;2c6b
	call L_2DAE		;2c6e
	call L_2DC0		;2c71
	ld e,010h		;2c74
	ld c,020h		;2c76
	ld a,003h		;2c78
	call 082afh		;2c7a   ; -> carg2 copia
	ret			;2c7d
L_2C7E:
	ld hl,00000h		;2c7e
	ld (0c022h),hl		;2c81
	ld a,002h		;2c84
	ld (0c19eh),a		;2c86
	xor a			;2c89
	ld (0c19dh),a		;2c8a
	ld a,(0c039h)		;2c8d
	ld hl,02ee0h		;2c90
	call 08062h		;2c93   ; -> carg2 palabra_tabla
	ld de,0c19fh		;2c96
	call L_2CA3		;2c99
	inc de			;2c9c
	ld a,(hl)			;2c9d
	and 00fh		;2c9e
	ld (de),a			;2ca0
	inc hl			;2ca1
	inc de			;2ca2
L_2CA3:
	ld a,(hl)			;2ca3
	rra			;2ca4
	rra			;2ca5
	rra			;2ca6
	rra			;2ca7
	and 00fh		;2ca8
	ld (de),a			;2caa
	ret			;2cab
L_2CAC:
	ld a,(0c023h)		;2cac
	ld hl,0d002h		;2caf
	sub (hl)			;2cb2
	jr nc,L_2CB7		;2cb3
	neg		;2cb5
L_2CB7:
	inc a			;2cb7
	ld b,a			;2cb8
	ld a,(0d000h)		;2cb9
	and a			;2cbc
	ret z			;2cbd
	inc b			;2cbe
	ret			;2cbf
L_2CC0:
	ld a,(0d000h)		;2cc0
	and a			;2cc3
	ld a,(0c19dh)		;2cc4
	jr nz,L_2CCB		;2cc7
	add a,002h		;2cc9
L_2CCB:
	and 003h		;2ccb
	ld hl,0c19fh		;2ccd
	call 0806bh		;2cd0   ; -> carg2 suma_hl
	ld c,(hl)			;2cd3
	ret			;2cd4
L_2CD5:
	ld a,c			;2cd5
	and 006h		;2cd6
	add a,a			;2cd8
	add a,a			;2cd9
	add a,a			;2cda
	add a,a			;2cdb
	ld l,a			;2cdc
	ret			;2cdd
L_2CDE:
	ld a,c			;2cde
	and 001h		;2cdf
	rrca			;2ce1
	ld e,a			;2ce2
	ld a,(0d000h)		;2ce3
	and a			;2ce6
	jr nz,L_2CF1		;2ce7
	ld a,(0d002h)		;2ce9
	and 07fh		;2cec
	add a,e			;2cee
	ld h,a			;2cef
	ret			;2cf0
L_2CF1:
	ld a,(0c023h)		;2cf1
	and 07fh		;2cf4
	add a,e			;2cf6
	ld h,a			;2cf7
	ret			;2cf8
L_2CF9:
	ld a,(0d000h)		;2cf9
	and a			;2cfc
	jr nz,L_2D04		;2cfd
	ld a,(0d002h)		;2cff
	ld d,a			;2d02
	ret			;2d03
L_2D04:
	ld a,(0c023h)		;2d04
	ld d,a			;2d07
	ret			;2d08
L_2D09:
	ld a,(0d002h)		;2d09
	and 07fh		;2d0c
	ld b,a			;2d0e
	ld a,(0d000h)		;2d0f
	and a			;2d12
	jr nz,L_2D1B		;2d13
	ld a,080h		;2d15
	sub b			;2d17
	inc a			;2d18
	ld b,a			;2d19
	ret			;2d1a
L_2D1B:
	inc b			;2d1b
	inc b			;2d1c
	ret			;2d1d
L_2D1E:
	ld a,c			;2d1e
	and 001h		;2d1f
	rrca			;2d21
	ld h,a			;2d22
	ld a,(0d000h)		;2d23
	and a			;2d26
	ret nz			;2d27
	ld a,(0d002h)		;2d28
	and 07fh		;2d2b
	add a,h			;2d2d
	ld h,a			;2d2e
	ret			;2d2f
L_2D30:
	ld a,(0d002h)		;2d30
	ld d,a			;2d33
	ld a,(0d000h)		;2d34
	and a			;2d37
	ret z			;2d38
	ld a,d			;2d39
	and 080h		;2d3a
	ld d,a			;2d3c
	ret			;2d3d
L_2D3E:
	ld a,(0d000h)		;2d3e
	ld c,001h		;2d41
	and a			;2d43
	jr z,L_2D48		;2d44
	ld c,0ffh		;2d46
L_2D48:
	ld hl,0c19dh		;2d48
	ld a,(hl)			;2d4b
	add a,c			;2d4c
	and 003h		;2d4d
	ld (hl),a			;2d4f
	ld c,a			;2d50
	ld hl,0c19eh		;2d51
	inc (hl)			;2d54
	ld e,(hl)			;2d55
	srl e		;2d56
	ld d,000h		;2d58
	ld hl,02ee0h		;2d5a
	ld a,(0c039h)		;2d5d
	push de			;2d60
	call 08062h		;2d61   ; -> carg2 palabra_tabla
	pop de			;2d64
	add hl,de			;2d65
	ld a,(0c19eh)		;2d66
	rra			;2d69
	ld a,(hl)			;2d6a
	jr c,L_2D71		;2d6b
	rra			;2d6d
	rra			;2d6e
	rra			;2d6f
	rra			;2d70
L_2D71:
	and 00fh		;2d71
	cp 00fh		;2d73
	jr nz,L_2D85		;2d75
	ld a,001h		;2d77
	ld (0c435h),a		;2d79
	ld (0c19eh),a		;2d7c
	and a			;2d7f
	sbc hl,de		;2d80
	ld a,(hl)			;2d82
	and 00fh		;2d83
L_2D85:
	ld b,a			;2d85
	ld a,(0d000h)		;2d86
	and a			;2d89
	ld a,c			;2d8a
	jr nz,L_2D8F		;2d8b
	add a,002h		;2d8d
L_2D8F:
	and 003h		;2d8f
	ld hl,0c19fh		;2d91
	call 0806bh		;2d94   ; -> carg2 suma_hl
	ld (hl),b			;2d97
	ret			;2d98
L_2D99:
	ld a,(0c023h)		;2d99
	and 07fh		;2d9c
	ld b,a			;2d9e
	ld a,(0d000h)		;2d9f
	and a			;2da2
	jr nz,L_2DA8		;2da3
	inc b			;2da5
	inc b			;2da6
	ret			;2da7
L_2DA8:
	ld a,080h		;2da8
	sub b			;2daa
	ld b,a			;2dab
	inc b			;2dac
	ret			;2dad
L_2DAE:
	ld a,c			;2dae
	and 001h		;2daf
	rrca			;2db1
	ld h,a			;2db2
	ld a,(0d000h)		;2db3
	and a			;2db6
	ret z			;2db7
	ld a,(0c023h)		;2db8
	and 07fh		;2dbb
	add a,h			;2dbd
	ld h,a			;2dbe
	ret			;2dbf
L_2DC0:
	ld a,(0c023h)		;2dc0
	ld d,a			;2dc3
	ld a,(0d000h)		;2dc4
	and a			;2dc7
	ret nz			;2dc8
	ld a,d			;2dc9
	and 080h		;2dca
	ld d,a			;2dcc
	ret			;2dcd
L_2DCE:
	ld hl,(0c112h)		;2dce
	ld de,0cc02h		;2dd1
	add hl,de			;2dd4
	ld a,(hl)			;2dd5
	and 03fh		;2dd6
	bit 5,a		;2dd8
	jr z,L_2DDE		;2dda
	or 0c0h		;2ddc
L_2DDE:
	ld c,a			;2dde
	ld hl,0c443h		;2ddf
	cp (hl)			;2de2
	jr z,L_2E05		;2de3
	ld a,c			;2de5
	and a			;2de6
	jr z,L_2E11		;2de7
	ld a,(hl)			;2de9
	and a			;2dea
	jr nz,L_2E21		;2deb
	ld hl,(0c111h)		;2ded
	ld l,000h		;2df0
	ld (0c447h),hl		;2df2
	ld hl,(0c022h)		;2df5
	ld (0c444h),hl		;2df8
	ld a,c			;2dfb
	ld (0c443h),a		;2dfc
	ld c,0ffh		;2dff
	call L_2E37		;2e01
	ret			;2e04
L_2E05:
	ld a,c			;2e05
	and a			;2e06
	jp z,L_2E83		;2e07
	ld a,c			;2e0a
	ld c,0ffh		;2e0b
	call L_2E37		;2e0d
	ret			;2e10
L_2E11:
	ld a,(hl)			;2e11
	ld c,000h		;2e12
	call L_2E37		;2e14
	ld hl,0c443h		;2e17
	ld a,(hl)			;2e1a
	ld (hl),000h		;2e1b
	ld (0c44ch),a		;2e1d
	ret			;2e20
L_2E21:
	ld a,(hl)			;2e21
	ld (hl),c			;2e22
	ld c,000h		;2e23
	call L_2E37		;2e25
	ld hl,(0c111h)		;2e28
	ld l,000h		;2e2b
	ld (0c447h),hl		;2e2d
	ld hl,(0c022h)		;2e30
	ld (0c444h),hl		;2e33
	ret			;2e36
L_2E37:
	ld b,a			;2e37
	ld hl,(0c111h)		;2e38
	ld a,l			;2e3b
	and c			;2e3c
	ld l,a			;2e3d
	ld de,(0c447h)		;2e3e
	sbc hl,de		;2e42
	ex de,hl			;2e44
	ld a,b			;2e45
	and a			;2e46
	jp p,L_2E69		;2e47
	neg		;2e4a
	dec a			;2e4c
	ld hl,02ed0h		;2e4d
	call 0806bh		;2e50   ; -> carg2 suma_hl
	ld c,(hl)			;2e53
	ld b,000h		;2e54
	call L_2EBC		;2e56
	ex de,hl			;2e59
	ld hl,(0c444h)		;2e5a
	and a			;2e5d
	sbc hl,de		;2e5e
	ld (0c022h),hl		;2e60
	ld a,001h		;2e63
	ld (0d000h),a		;2e65
	ret			;2e68
L_2E69:
	ld hl,02ed0h		;2e69
	dec a			;2e6c
	call 0806bh		;2e6d   ; -> carg2 suma_hl
	ld c,(hl)			;2e70
	ld b,000h		;2e71
	call L_2EBC		;2e73
	ex de,hl			;2e76
	ld hl,(0c444h)		;2e77
	add hl,de			;2e7a
	ld (0c022h),hl		;2e7b
	xor a			;2e7e
	ld (0d000h),a		;2e7f
	ret			;2e82
L_2E83:
	ld a,(0c435h)		;2e83
	and a			;2e86
	ret z			;2e87
	ld hl,(0c022h)		;2e88
	push hl			;2e8b
	ld a,(0c44ch)		;2e8c
	ld c,0ffh		;2e8f
	call L_2E37		;2e91
	pop de			;2e94
	ld a,(0c023h)		;2e95
	xor d			;2e98
	and 080h		;2e99
	ret z			;2e9b
	xor a			;2e9c
	ld (0c435h),a		;2e9d
	ld a,(0d000h)		;2ea0
	and a			;2ea3
	jr z,L_2EB2		;2ea4
	ld l,000h		;2ea6
	ld a,h			;2ea8
	xor 080h		;2ea9
	and 080h		;2eab
	ld h,a			;2ead
	ld (0c022h),hl		;2eae
	ret			;2eb1
L_2EB2:
	ld l,000h		;2eb2
	ld a,h			;2eb4
	and 080h		;2eb5
	ld h,a			;2eb7
	ld (0c022h),hl		;2eb8
	ret			;2ebb
L_2EBC:
	ld hl,00000h		;2ebc
	ld a,010h		;2ebf
L_2EC1:
	add hl,hl			;2ec1
	ex de,hl			;2ec2
	adc hl,hl		;2ec3
	ex de,hl			;2ec5
	jr nc,L_2ECC		;2ec6
	add hl,bc			;2ec8
	jr nc,L_2ECC		;2ec9
	inc de			;2ecb
L_2ECC:
	dec a			;2ecc
	jr nz,L_2EC1		;2ecd
	ret			;2ecf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2ed0..0x3032  (354 bytes)
DATA_2ED0:
	defb 010h,014h,018h,01ch,020h,024h,028h,02ch,030h,034h,038h,03ch,040h,044h,048h,04ch	; 2ed0  .... $(,048<@DHL
	defb 000h,02fh,016h,02fh,02ah,02fh,03dh,02fh,04ch,02fh,05fh,02fh,073h,02fh,084h,02fh	; 2ee0  ././*/=/L/_/s/./
	defb 091h,02fh,0a9h,02fh,0c0h,02fh,0dah,02fh,0e8h,02fh,0fch,02fh,00dh,030h,025h,030h	; 2ef0  ././././././.0%0
	defb 012h,016h,066h,064h,054h,053h,077h,006h,062h,011h,016h,054h,054h,066h,066h,054h	; 2f00  ..fdTSw.b..TTffT
	defb 037h,077h,061h,011h,011h,0ffh,002h,044h,044h,056h,017h,075h,033h,047h,046h,075h	; 2f10  7wa....DDV.u3GFu
	defb 034h,044h,043h,037h,056h,022h,022h,022h,022h,00fh,067h,060h,012h,022h,022h,022h	; 2f20  4DC7V"""".g`."""
	defb 066h,066h,022h,077h,001h,022h,025h,044h,044h,044h,044h,057h,06fh,010h,054h,047h	; 2f30  ff"w."%DDDDWo.TG
	defb 073h,023h,026h,066h,066h,022h,022h,022h,066h,066h,061h,0ffh,077h,045h,031h,031h	; 2f40  s#&ff"""ffa.wE11
	defb 031h,025h,016h,066h,055h,025h,056h,066h,077h,031h,031h,031h,031h,077h,07fh,044h	; 2f50  1%.fU%Vfw1111w.D
	defb 044h,022h,033h,067h,072h,057h,063h,027h,044h,044h,001h,051h,032h,044h,044h,044h	; 2f60  D"3grWc'DD.Q2DDD
	defb 044h,044h,0ffh,023h,045h,045h,066h,001h,067h,076h,076h,024h,022h,022h,022h,025h	; 2f70  DD.#EEf.gvv$"""%
	defb 054h,052h,022h,02fh,023h,044h,045h,055h,056h,077h,070h,012h,046h,074h,042h,022h	; 2f80  TR"/#DEUVwp.FtB"
	defb 02fh,001h,057h,045h,077h,055h,077h,057h,057h,057h,056h,077h,055h,057h,035h,057h	; 2f90  /.WEwUwWWWVwUW5W
	defb 057h,057h,055h,077h,022h,022h,027h,075h,00fh,043h,022h,044h,044h,044h,044h,044h	; 2fa0  WWUw""'u.C"DDDDD
	defb 046h,056h,050h,012h,012h,012h,007h,067h,001h,077h,067h,077h,020h,044h,044h,0ffh	; 2fb0  FVP....g.wgw DD.
	defb 044h,044h,030h,015h,014h,046h,060h,067h,067h,066h,067h,076h,052h,023h,034h,045h	; 2fc0  DD0..F`ggfgvR#4E
	defb 044h,055h,054h,032h,066h,076h,077h,044h,044h,0ffh,001h,044h,044h,042h,044h,043h	; 2fd0  DUT2fvwDD..DDBDC
	defb 044h,045h,044h,044h,063h,025h,001h,00fh,001h,067h,032h,063h,024h,074h,067h,033h	; 2fe0  DEDDc%...g2c$tg3
	defb 033h,045h,055h,063h,034h,067h,042h,067h,062h,024h,050h,0ffh,001h,000h,003h,023h	; 2ff0  3EUc4gBgb$P....#
	defb 035h,036h,045h,036h,076h,075h,033h,023h,000h,023h,056h,035h,00fh,001h,024h,055h	; 3000  56E6vu3#.#V5..$U
	defb 055h,057h,047h,047h,047h,047h,055h,055h,055h,046h,074h,077h,065h,055h,047h,043h	; 3010  UWGGGGUUUFtweUGC
	defb 024h,047h,055h,050h,0ffh,001h,021h,066h,031h,031h,051h,035h,045h,035h,043h,066h	; 3020  $GUP..!f11Q5E5Cf
	defb 077h,00fh	; 3030

; ======================================================================
; CODIGO 0x3032..0x304f  (29 bytes)
; ======================================================================


L_3032:
	ld hl,0d010h		;3032
	ld b,040h		;3035
L_3037:
	ld (hl),006h		;3037
	inc hl			;3039
	djnz L_3037		;303a
	ld b,010h		;303c
	ld hl,0304fh		;303e
L_3041:
	push bc			;3041
	push hl			;3042
	call L_311F		;3043
	pop hl			;3046
	ld de,0000dh		;3047
	add hl,de			;304a
	pop bc			;304b
	djnz L_3041		;304c
	ret			;304e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x304f..0x311f  (208 bytes)
DATA_304F:
	defb 000h,080h,020h,0feh,000h,001h,054h,000h,060h,031h,000h,040h,040h,000h,087h,06ch	; 304f  .. ...T.`1.@@..l
	defb 001h,000h,001h,054h,000h,060h,031h,000h,040h,040h,000h,081h,074h,0feh,000h,006h	; 305f  ...T.`1.@@..t...
	defb 0f4h,002h,010h,0d0h,000h,040h,040h,000h,082h,06ah,0ffh,000h,001h,01eh,000h,0a0h	; 306f  .....@@..j......
	defb 031h,000h,037h,00fh,000h,086h,05ah,000h,000h,001h,01eh,000h,0a0h,031h,000h,037h	; 307f  1.7...Z......1.7
	defb 00fh,000h,084h,088h,0ffh,000h,002h,0d2h,000h,010h,0d0h,000h,037h,00fh,000h,080h	; 308f  ............7...
	defb 020h,0feh,000h,001h,054h,000h,060h,031h,001h,000h,030h,000h,087h,06ch,001h,000h	; 309f   ...T.`1..0..l..
	defb 001h,054h,000h,060h,031h,001h,000h,030h,000h,081h,074h,0feh,000h,006h,0f4h,002h	; 30af  .T.`1..0..t.....
	defb 010h,0d0h,001h,000h,030h,000h,03fh,024h,0ffh,000h,001h,03ch,000h,0a0h,031h,001h	; 30bf  ....0.?$...<..1.
	defb 0a0h,040h,000h,048h,0a0h,000h,000h,001h,03ch,000h,0a0h,031h,001h,0a0h,040h,000h	; 30cf  .@.H....<..1..@.
	defb 040h,060h,0ffh,000h,008h,040h,001h,010h,0d0h,001h,0a0h,040h,000h,0f7h,060h,0fbh	; 30df  @`...@.....@..`.
	defb 000h,001h,0f6h,0ffh,0e0h,031h,001h,0a8h,018h,000h,0f8h,000h,0fch,000h,008h,000h	; 30ef  .....1..........
	defb 004h,010h,0d0h,001h,0a8h,018h,000h,088h,000h,004h,000h,001h,0a0h,000h,0e0h,031h	; 30ff  ...............1
	defb 001h,0c8h,018h,000h,080h,000h,000h,000h,008h,000h,004h,010h,0d0h,001h,0c8h,018h	; 310f  ................

; ======================================================================
; CODIGO 0x311f..0x3160  (65 bytes)
; ======================================================================


L_311F:
	ld de,0d000h		;311f
	ld bc,0000dh		;3122
	ldir		;3125
	ld de,(0d008h)		;3127
	ld bc,(0d00bh)		;312b
L_312F:
	push bc			;312f
	ld l,c			;3130
	ld a,(0d001h)		;3131
	ld h,a			;3134
	ld a,(0d005h)		;3135
	ld b,a			;3138
	ld a,(de)			;3139
	ld c,a			;313a
	push de			;313b
	ld a,(0d00ah)		;313c
	ld e,a			;313f
	call 081c7h		;3140   ; -> carg2 raya_h_pag
	ld hl,(0d000h)		;3143
	ld de,(0d002h)		;3146
	add hl,de			;314a
	ld (0d000h),hl		;314b
	ld hl,(0d004h)		;314e
	ld de,(0d006h)		;3151
	add hl,de			;3155
	ld (0d004h),hl		;3156
	pop de			;3159
	inc de			;315a
	pop bc			;315b
	inc c			;315c
	djnz L_312F		;315d
	ret			;315f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3160..0x3200  (160 bytes)
DATA_3160:
	defb 001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,009h,002h	; 3160  ................
	defb 002h,001h,001h,009h,009h,002h,002h,002h,001h,001h,009h,009h,009h,002h,002h,002h	; 3170  ................
	defb 001h,001h,001h,001h,009h,009h,009h,002h,002h,002h,002h,002h,001h,001h,001h,001h	; 3180  ................
	defb 001h,009h,009h,009h,009h,009h,009h,009h,002h,002h,002h,002h,002h,002h,002h,002h	; 3190  ................
	defb 001h,009h,002h,002h,001h,001h,009h,009h,002h,002h,001h,001h,001h,009h,009h,009h	; 31a0  ................
	defb 002h,002h,002h,001h,001h,001h,001h,001h,009h,009h,009h,009h,009h,009h,002h,002h	; 31b0  ................
	defb 002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,009h,009h,009h,009h	; 31c0  ................
	defb 009h,009h,009h,009h,009h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 31d0  ................
	defb 001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h	; 31e0  ................
	defb 009h,002h,001h,009h,002h,001h,001h,009h,009h,002h,002h,001h,001h,009h,009h,002h	; 31f0  ................

; ======================================================================
; CODIGO 0x3200..0x320d  (13 bytes)
; ======================================================================


L_3200:
	call L_3207		;3200
	call L_3385		;3203
	ret			;3206
L_3207:
	ld a,(0c196h)		;3207
	call 08075h		;320a   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x320d..0x321d  (16 bytes)
DATA_320D:
	defb 01dh,032h,03ah,032h,04bh,032h,054h,032h,068h,032h,080h,032h,08bh,032h,091h,032h	; 320d  .2:2K2T2h2.2.2.2

; ======================================================================
; CODIGO 0x321d..0x32c1  (164 bytes)
; ======================================================================


L_321D:
	xor a			;321d
	ld (0c190h),a		;321e
	call L_3329		;3221
	ret z			;3224
	ld hl,00000h		;3225
	ld (0c193h),hl		;3228
	ld (0c194h),hl		;322b
	and 040h		;322e
	ld a,001h		;3230
	jr nz,L_3236		;3232
	ld a,004h		;3234
L_3236:
	ld (0c196h),a		;3236
	ret			;3239
L_323A:
	call L_333D		;323a
	call L_32FE		;323d
	ld a,(0c190h)		;3240
	cp 009h		;3243
	ret c			;3245
L_3246:
	ld hl,0c196h		;3246
	inc (hl)			;3249
	ret			;324a
L_324B:
	call L_3304		;324b
	call L_3329		;324e
	ret nz			;3251
	jr L_3246		;3252
L_3254:
	call L_3304		;3254
	call L_333D		;3257
	call L_32A8		;325a
	ld a,(0c190h)		;325d
	cp 00fh		;3260
	ret c			;3262
	xor a			;3263
	ld (0c196h),a		;3264
	ret			;3267
L_3268:
	call L_3338		;3268
	ld a,(0c190h)		;326b
	cp 017h		;326e
	push af			;3270
	call c,L_32A8		;3271
	pop af			;3274
	call nc,L_329E		;3275
	ld a,(0c190h)		;3278
	cp 01dh		;327b
	ret c			;327d
	jr L_3246		;327e
L_3280:
	call L_32D1		;3280
	ld a,(0c029h)		;3283
	cp 00dh		;3286
	ret c			;3288
	jr L_3246		;3289
L_328B:
	call L_3329		;328b
	ret nz			;328e
	jr L_3246		;328f
L_3291:
	call L_32DE		;3291
	ld a,(0c029h)		;3294
	and a			;3297
	ret nz			;3298
	xor a			;3299
	ld (0c196h),a		;329a
	ret			;329d
L_329E:
	call L_32A8		;329e
	ret c			;32a1
	neg		;32a2
	ld (0c029h),a		;32a4
	ret			;32a7
L_32A8:
	ld a,(0c190h)		;32a8
	sub 010h		;32ab
	ret c			;32ad
	ld hl,032c1h		;32ae
	ld e,a			;32b1
	ld d,000h		;32b2
	add hl,de			;32b4
	ld a,(0c029h)		;32b5
	neg		;32b8
	cp (hl)			;32ba
	ret c			;32bb
	ld a,(hl)			;32bc
	ld (0c03ah),a		;32bd
	ret			;32c0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x32c1..0x32d1  (16 bytes)
DATA_32C1:
	defb 004h,008h,00ch,00fh,013h,017h,01ah,018h,014h,010h,00ch,008h,004h,000h,000h,000h	; 32c1  ................

; ======================================================================
; CODIGO 0x32d1..0x32ea  (25 bytes)
; ======================================================================


L_32D1:
	call L_3312		;32d1
	ret nc			;32d4
	ld hl,0c029h		;32d5
	ld a,(hl)			;32d8
	cp 00dh		;32d9
	ret nc			;32db
	inc (hl)			;32dc
	ret			;32dd
L_32DE:
	call L_3312		;32de
	ret nc			;32e1
	ld hl,0c029h		;32e2
	ld a,(hl)			;32e5
	and a			;32e6
	ret z			;32e7
	dec (hl)			;32e8
	ret			;32e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x32ea..0x32fe  (20 bytes)
DATA_32EA:
	defb 03ah,090h,0c1h,0feh,017h,0d8h,0cdh,012h,033h,0d0h,021h,029h,0c0h,07eh,03ch,077h	; 32ea  :.......3.!).~<w
	defb 03dh,0c0h,077h,0c9h	; 32fa

; ======================================================================
; CODIGO 0x32fe..0x335f  (97 bytes)
; ======================================================================


L_32FE:
	ld a,(0c003h)		;32fe
	and 003h		;3301
	ret nz			;3303
L_3304:
	call L_3312		;3304
	ret nc			;3307
	ld hl,0c029h		;3308
	ld a,(hl)			;330b
	dec a			;330c
	cp 0e8h		;330d
	ret c			;330f
	ld (hl),a			;3310
	ret			;3311
L_3312:
	ld hl,(0c114h)		;3312
	ld de,(0c197h)		;3315
	add hl,hl			;3319
	add hl,hl			;331a
	add hl,hl			;331b
	jr c,L_3323		;331c
	add hl,de			;331e
	ld (0c197h),hl		;331f
	ret			;3322
L_3323:
	add hl,de			;3323
	ld (0c197h),hl		;3324
	scf			;3327
	ret			;3328
L_3329:
	ld hl,(0c112h)		;3329
	ld de,0cc02h		;332c
	add hl,de			;332f
	ld de,00006h		;3330
	add hl,de			;3333
	ld a,(hl)			;3334
	and 0c0h		;3335
	ret			;3337
L_3338:
	ld bc,03372h		;3338
	jr L_3340		;333b
L_333D:
	ld bc,0335fh		;333d
L_3340:
	ld hl,(0c114h)		;3340
	ld de,(0c193h)		;3343
	add hl,de			;3347
	ld (0c193h),hl		;3348
	ld hl,0c195h		;334b
	ld a,(hl)			;334e
	adc a,000h		;334f
	ld (hl),a			;3351
	ld hl,(0c194h)		;3352
	add hl,hl			;3355
	ld l,h			;3356
	ld h,000h		;3357
	add hl,bc			;3359
	ld a,(hl)			;335a
	ld (0c190h),a		;335b
	ret			;335e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x335f..0x3385  (38 bytes)
DATA_335F:
	defb 001h,001h,002h,002h,003h,003h,004h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch	; 335f  ................
	defb 00dh,00eh,00fh,010h,010h,010h,011h,011h,012h,012h,013h,013h,014h,015h,016h,017h	; 336f  ................
	defb 018h,019h,01ah,01bh,01ch,01dh	; 337f

; ======================================================================
; CODIGO 0x3385..0x33bf  (58 bytes)
; ======================================================================


L_3385:
	ld hl,(0c190h)		;3385
	ld a,l			;3388
	and a			;3389
	ret z			;338a
	cp h			;338b
	ret z			;338c
	dec a			;338d
	ret m			;338e
	ld hl,033bfh		;338f
	call 08062h		;3392   ; -> carg2 palabra_tabla
	ld b,(hl)			;3395
	inc hl			;3396
	push hl			;3397
	pop ix		;3398
L_339A:
	push bc			;339a
	ld h,(ix+000h)		;339b
	ld l,(ix+001h)		;339e
	ld d,(ix+002h)		;33a1
	ld e,(ix+003h)		;33a4
	ld b,(ix+004h)		;33a7
	ld c,(ix+005h)		;33aa
	ld a,001h		;33ad
	push ix		;33af
	call 082afh		;33b1   ; -> carg2 copia
	pop ix		;33b4
	ld de,00006h		;33b6
	add ix,de		;33b9
	pop bc			;33bb
	djnz L_339A		;33bc
	ret			;33be

; ----------------------------------------------------------------------
; DATOS sin identificar  0x33bf..0x356c  (429 bytes)
DATA_33BF:
	defb 0f9h,033h,006h,034h,013h,034h,020h,034h,02dh,034h,03ah,034h,047h,034h,054h,034h	; 33bf  .3.4.4 4-4:4G4T4
	defb 061h,034h,06eh,034h,07bh,034h,088h,034h,095h,034h,0a2h,034h,0afh,034h,0bch,034h	; 33cf  a4n4{4.4.4.4.4.4
	defb 0c9h,034h,0dch,034h,0efh,034h,002h,035h,015h,035h,028h,035h,03bh,035h,042h,035h	; 33df  .4.4.4.5.5(5.5B5
	defb 049h,035h,050h,035h,057h,035h,05eh,035h,065h,035h,002h,038h,0a4h,072h,044h,010h	; 33ef  I5P5W5^5e5.8.rD.
	defb 004h,040h,0a4h,086h,044h,010h,004h,002h,031h,0a7h,06bh,044h,010h,007h,049h,0a7h	; 33ff  .@..D...1.kD..I.
	defb 08dh,044h,010h,007h,002h,02eh,0a7h,062h,044h,016h,00ch,046h,0a7h,08fh,044h,016h	; 340f  .D.....bD..F..D.
	defb 00ch,002h,026h,0ach,05bh,044h,01ch,010h,046h,0ach,091h,044h,01ch,010h,002h,024h	; 341f  ..&.[D..F..D...$
	defb 0ach,054h,044h,020h,014h,046h,0ach,094h,044h,020h,014h,002h,01dh,0b0h,04ch,044h	; 342f  .TD .F..D ....LD
	defb 020h,018h,04bh,0b0h,098h,044h,020h,018h,002h,016h,0b4h,045h,044h,024h,01ch,04eh	; 343f   .K..D ....ED$.N
	defb 0b4h,09dh,044h,024h,01ch,002h,013h,0b4h,03eh,044h,02ah,01fh,04bh,0b4h,09ah,044h	; 344f  ..D$....>D*.K..D
	defb 02ah,01fh,002h,05eh,00fh,056h,044h,018h,004h,092h,00fh,098h,044h,018h,004h,002h	; 345f  *..^.VD.....D...
	defb 05dh,00bh,052h,044h,024h,008h,08bh,00bh,093h,044h,024h,008h,002h,054h,00bh,04eh	; 346f  ].RD$....D$..T.N
	defb 044h,024h,00ch,090h,00bh,096h,044h,024h,00ch,002h,04ah,00dh,04bh,044h,02dh,010h	; 347f  D$....D$..J.KD-.
	defb 091h,00eh,090h,044h,02dh,010h,002h,045h,00ch,048h,044h,033h,014h,090h,00bh,08eh	; 348f  ...D-..E.HD3....
	defb 044h,033h,014h,002h,043h,009h,044h,044h,03ah,018h,08bh,009h,088h,044h,03ah,018h	; 349f  D3..C.DD:....D:.
	defb 002h,03eh,004h,03eh,044h,045h,01fh,081h,004h,081h,044h,045h,01fh,002h,0e4h,0a8h	; 34af  .>.>DE....DE....
	defb 072h,044h,014h,004h,08bh,0c8h,086h,044h,011h,004h,003h,0d2h,0ach,06ah,048h,015h	; 34bf  rD.....D.....jH.
	defb 004h,080h,0a0h,071h,044h,02fh,004h,095h,0cch,089h,048h,015h,004h,003h,0c9h,0aeh	; 34cf  ...qD/....H.....
	defb 063h,04ch,016h,004h,080h,0a0h,06ah,048h,03eh,004h,0a1h,0ceh,08fh,04ch,016h,004h	; 34df  cL....jH>....L..
	defb 003h,0c0h,0afh,05bh,04fh,013h,005h,080h,0a0h,061h,04bh,042h,006h,0adh,0cfh,098h	; 34ef  ...[O....aKB....
	defb 050h,013h,005h,003h,0b7h,0b1h,054h,053h,01dh,005h,080h,0a0h,063h,04dh,045h,006h	; 34ff  P.....TS....cME.
	defb 0ach,0d1h,097h,053h,01dh,005h,003h,0b2h,0b2h,04ch,057h,01eh,005h,080h,0a0h,054h	; 350f  ...S.....LW....T
	defb 052h,066h,005h,0b0h,0d2h,09eh,057h,01eh,005h,003h,0adh,0b4h,045h,05bh,020h,005h	; 351f  Rf....W.....E[ .
	defb 080h,0a0h,04bh,055h,070h,006h,0b3h,0d4h,0a0h,05bh,020h,005h,001h,07bh,000h,07bh	; 352f  ..KUp....[ ..{.{
	defb 058h,012h,003h,001h,073h,000h,073h,054h,022h,007h,001h,06ch,000h,06ch,050h,030h	; 353f  X...s.sT"..l.lP0
	defb 00bh,001h,063h,000h,063h,04ch,042h,00fh,001h,058h,000h,058h,048h,062h,014h,001h	; 354f  ..c.cLB..X.XHb..
	defb 050h,004h,050h,044h,072h,01ah,001h,042h,004h,042h,044h,082h,01ch	; 355f  P.PDr..B.BD..

; ======================================================================
; CODIGO 0x356c..0x35e1  (117 bytes)
; ======================================================================


L_356C:
	ret			;356c
L_356D:
	call L_3648		;356d
	call L_35FD		;3570
	call L_3585		;3573
	ret			;3576
L_3577:
	ld hl,0c405h		;3577
	ld a,(0c405h)		;357a
	inc l			;357d
	call L_364F		;357e
	call L_35FD		;3581
	ret			;3584
L_3585:
	ld a,(0c449h)		;3585
	cp 003h		;3588
	jr nz,L_35D8		;358a
	ld a,(0c115h)		;358c
	and a			;358f
	jr z,L_35D8		;3590
	ld a,(0c405h)		;3592
	cp 005h		;3595
	jr c,L_359F		;3597
	cp 00ch		;3599
	jr c,L_35D8		;359b
	sub 007h		;359d
L_359F:
	add a,a			;359f
	add a,a			;35a0
	ld hl,035e1h		;35a1
	call 0806bh		;35a4   ; -> carg2 suma_hl
	ld a,(0c115h)		;35a7
	cp 00ah		;35aa
	ld a,(0c003h)		;35ac
	ld c,002h		;35af
	jr nc,L_35B8		;35b1
	ld a,(0c111h)		;35b3
	ld c,020h		;35b6
L_35B8:
	and c			;35b8
	ld c,0f8h		;35b9
	jr z,L_35BF		;35bb
	ld c,0fch		;35bd
L_35BF:
	ld de,0c7f8h		;35bf
	call L_35C5		;35c2
L_35C5:
	ld a,(0c407h)		;35c5
	add a,(hl)			;35c8
	ld (de),a			;35c9
	inc e			;35ca
	inc hl			;35cb
	ld a,(0c408h)		;35cc
	add a,(hl)			;35cf
	ld (de),a			;35d0
	inc hl			;35d1
	inc e			;35d2
	ld a,c			;35d3
	ld (de),a			;35d4
	inc e			;35d5
	inc e			;35d6
	ret			;35d7
L_35D8:
	ld a,0e0h		;35d8
	ld (0c7f8h),a		;35da
	ld (0c7fch),a		;35dd
	ret			;35e0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x35e1..0x35fd  (28 bytes)
DATA_35E1:
	defb 0fbh,0e8h,0fbh,008h,0fbh,0e8h,0fbh,00ah,0fbh,0e4h,0fch,005h,0fbh,0eah,0fbh,00bh	; 35e1  ................
	defb 0fbh,0e3h,0fch,004h,0fch,0e6h,0fch,008h,0fah,0e6h,0fah,008h	; 35f1  ............

; ======================================================================
; CODIGO 0x35fd..0x3692  (149 bytes)
; ======================================================================


L_35FD:
	ld de,03f41h		;35fd
	ld hl,(0c060h)		;3600
	ld h,000h		;3603
	add hl,hl			;3605
	add hl,de			;3606
	ld e,(hl)			;3607
	inc hl			;3608
	ld d,(hl)			;3609
	ld a,(0c408h)		;360a
	ld b,a			;360d
	ld a,(0c407h)		;360e
	ld c,a			;3611
	ld hl,(0c405h)		;3612
	ld h,000h		;3615
	add hl,hl			;3617
	add hl,de			;3618
	ld e,(hl)			;3619
	inc hl			;361a
	ld d,(hl)			;361b
	ex de,hl			;361c
	ld a,(hl)			;361d
	push af			;361e
	inc hl			;361f
	ld de,0c780h		;3620
	exx			;3623
	ld b,a			;3624
L_3625:
	exx			;3625
	ld a,(hl)			;3626
	inc hl			;3627
	add a,c			;3628
	ld (de),a			;3629
	inc e			;362a
	ld a,(hl)			;362b
	inc hl			;362c
	add a,b			;362d
	ld (de),a			;362e
	inc e			;362f
	inc e			;3630
	inc e			;3631
	exx			;3632
	djnz L_3625		;3633
	exx			;3635
	pop af			;3636
	sub 008h		;3637
	neg		;3639
	and a			;363b
	ret z			;363c
	ld b,a			;363d
	ld a,0e0h		;363e
L_3640:
	ld (de),a			;3640
	inc e			;3641
	inc e			;3642
	inc e			;3643
	inc e			;3644
	djnz L_3640		;3645
	ret			;3647
L_3648:
	ld hl,0c405h		;3648
	ld a,(hl)			;364b
	inc l			;364c
	cp (hl)			;364d
	ret z			;364e
L_364F:
	ld (hl),a			;364f
	ld de,03f01h		;3650
	ld hl,(0c060h)		;3653
	ld h,000h		;3656
	add hl,hl			;3658
	add hl,de			;3659
	ld e,(hl)			;365a
	inc hl			;365b
	ld d,(hl)			;365c
	ld l,a			;365d
	ld h,000h		;365e
	add hl,hl			;3660
	add hl,de			;3661
	ld e,(hl)			;3662
	inc hl			;3663
	ld d,(hl)			;3664
	ex de,hl			;3665
	ld de,000f0h		;3666
	call L_151D		;3669
	ld hl,0c405h		;366c
	ld a,(hl)			;366f
	ld de,03f21h		;3670
	ld hl,(0c060h)		;3673
	ld h,000h		;3676
	add hl,hl			;3678
	add hl,de			;3679
	ld e,(hl)			;367a
	inc hl			;367b
	ld d,(hl)			;367c
	ld h,000h		;367d
	ld l,a			;367f
	add hl,hl			;3680
	add hl,de			;3681
	ld e,(hl)			;3682
	inc hl			;3683
	ld d,(hl)			;3684
	ex de,hl			;3685
	ld de,000e0h		;3686
	jp L_1578		;3689
L_368C:
	ld a,(0c02bh)		;368c
	call 08075h		;368f   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3692..0x369c  (10 bytes)
DATA_3692:
	defb 09ch,036h,0a7h,036h,0b9h,036h,0cbh,036h,0e5h,036h	; 3692  .6.6.6.6.6

; ======================================================================
; CODIGO 0x369c..0x37bd  (289 bytes)
; ======================================================================


L_369C:
	call L_3761		;369c
	call L_3710		;369f
L_36A2:
	ld hl,0c02bh		;36a2
	inc (hl)			;36a5
	ret			;36a6
L_36A7:
	call L_3755		;36a7
	ld hl,0c02dh		;36aa
	dec (hl)			;36ad
	ret nz			;36ae
	call L_372A		;36af
	ld a,01eh		;36b2
	call 09003h		;36b4   ; -> son2fm L_9003 o son2 L_9003
	jr L_36A2		;36b7
L_36B9:
	call L_3755		;36b9
	ld hl,0c02dh		;36bc
	dec (hl)			;36bf
	ret nz			;36c0
	call L_3731		;36c1
	ld a,01eh		;36c4
	call 09003h		;36c6   ; -> son2fm L_9003 o son2 L_9003
	jr L_36A2		;36c9
L_36CB:
	call L_3755		;36cb
	ld hl,0c02dh		;36ce
	dec (hl)			;36d1
	ret nz			;36d2
	call L_3738		;36d3
	ld a,01fh		;36d6
	call 09003h		;36d8   ; -> son2fm L_9003 o son2 L_9003
	ld a,001h		;36db
	ld (0c02ch),a		;36dd
	ld (0c19ah),a		;36e0
	jr L_36A2		;36e3
L_36E5:
	call L_3755		;36e5
	ld hl,0c02dh		;36e8
	dec (hl)			;36eb
	ret nz			;36ec
	ld a,(0c047h)		;36ed
	cp 003h		;36f0
	jr z,L_36FC		;36f2
	ld a,001h		;36f4
	ld (0c0a5h),a		;36f6
	call L_0433		;36f9
L_36FC:
	ld hl,0c7d8h		;36fc
	ld a,0e0h		;36ff
	ld b,006h		;3701
L_3703:
	ld (hl),a			;3703
	inc hl			;3704
	inc hl			;3705
	inc hl			;3706
	inc hl			;3707
	djnz L_3703		;3708
	ld a,001h		;370a
	ld (0c043h),a		;370c
	ret			;370f
L_3710:
	ld a,03ch		;3710
	ld (0c02dh),a		;3712
	xor a			;3715
	ld (0faf6h),a		;3716
	ld hl,0f160h		;3719
	ld bc,00020h		;371c
	ld a,00eh		;371f
	call 08d1bh		;3721   ; -> carg2 rellena_vram
	ld a,001h		;3724
	ld (0faf6h),a		;3726
	ret			;3729
L_372A:
	ld a,03ch		;372a
	ld hl,037d5h		;372c
	jr L_373D		;372f
L_3731:
	ld a,03ch		;3731
	ld hl,037edh		;3733
	jr L_373D		;3736
L_3738:
	ld a,01eh		;3738
	ld hl,03805h		;373a
L_373D:
	ld (0c02dh),a		;373d
	xor a			;3740
	ld (0faf6h),a		;3741
	push hl			;3744
	ld de,0f160h		;3745
	ld bc,00020h		;3748
	call 08d08h		;374b   ; -> carg2 ldirvm
	pop hl			;374e
	ld a,001h		;374f
	ld (0faf6h),a		;3751
	ret			;3754
L_3755:
	ld hl,037bdh		;3755
	ld de,0c7d8h		;3758
	ld bc,00018h		;375b
	ldir		;375e
	ret			;3760
L_3761:
	xor a			;3761
	ld (0faf6h),a		;3762
	ld de,0fe00h		;3765
	ld bc,000c0h		;3768
	ld hl,03845h		;376b
	call 08d08h		;376e   ; -> carg2 ldirvm
	ld a,00eh		;3771
	ld bc,00020h		;3773
	ld hl,0f160h		;3776
	call 08d1bh		;3779   ; -> carg2 rellena_vram
	ld a,00fh		;377c
	ld bc,00020h		;377e
	ld hl,0f580h		;3781
	call 08d1bh		;3784   ; -> carg2 rellena_vram
	ld a,006h		;3787
	ld bc,00020h		;3789
	ld hl,0f5a0h		;378c
	call 08d1bh		;378f   ; -> carg2 rellena_vram
	ld a,(0c047h)		;3792
	cp 003h		;3795
	jr nz,L_37AC		;3797
	ld a,(0c049h)		;3799
	and a			;379c
	jr nz,L_37AC		;379d
	ld b,006h		;379f
	ld de,00004h		;37a1
	ld hl,037beh		;37a4
L_37A7:
	ld (hl),0c0h		;37a7
	add hl,de			;37a9
	djnz L_37A7		;37aa
L_37AC:
	ld hl,037bdh		;37ac
	ld de,0c7d8h		;37af
	ld bc,00018h		;37b2
	ldir		;37b5
	ld a,001h		;37b7
	ld (0faf6h),a		;37b9
	ret			;37bc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x37bd..0x3f61  (1956 bytes)
DATA_37BD:
	defb 048h,040h,0c0h,000h,058h,040h,0c4h,000h,048h,040h,0c8h,000h,058h,040h,0cch,000h	; 37bd  H@..X@..H@..X@..
	defb 048h,040h,0d0h,000h,058h,040h,0d4h,000h,00eh,00eh,00eh,00eh,007h,007h,007h,007h	; 37cd  H@..X@..........
	defb 007h,007h,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 37dd  ................
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh	; 37ed  ................
	defb 00dh,00dh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 37fd  ................
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,005h,005h,005h,005h	; 380d  ................
	defb 005h,005h,00eh,00eh,00eh,00eh,00eh,00eh,000h,000h,000h,000h,003h,007h,007h,006h	; 381d  ................
	defb 007h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,060h,060h	; 382d  ..............``
	defb 0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,006h	; 383d  ................
	defb 007h,003h,000h,000h,003h,007h,007h,006h,000h,000h,000h,000h,0c0h,0e0h,060h,060h	; 384d  ..............``
	defb 0e0h,0c0h,000h,000h,0c0h,0e0h,060h,060h,007h,003h,000h,000h,003h,007h,007h,006h	; 385d  ......``........
	defb 007h,003h,000h,000h,000h,000h,000h,000h,0e0h,0c0h,000h,000h,0c0h,0e0h,060h,060h	; 386d  ..............``
	defb 0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,01ch,01bh,01fh,01fh,01fh	; 387d  ................
	defb 01fh,01fh,01fh,01ch,01bh,01fh,01fh,01fh,000h,000h,0f8h,038h,0d8h,0f8h,0f8h,0f8h	; 388d  ...........8....
	defb 0f8h,0f8h,0f8h,038h,0d8h,0f8h,0f8h,0f8h,01fh,01fh,01fh,01ch,01bh,01fh,01fh,01fh	; 389d  ...8............
	defb 01fh,01fh,01fh,01fh,000h,000h,000h,000h,0f8h,0f8h,0f8h,038h,0d8h,0f8h,0f8h,0f8h	; 38ad  ...........8....
	defb 0f8h,0f8h,0f8h,0f8h,000h,000h,000h,000h,03fh,03fh,03fh,03fh,03ch,038h,038h,039h	; 38bd  ........????<889
	defb 038h,03ch,03fh,03fh,03ch,038h,038h,039h,0fch,0fch,0fch,0fch,03ch,01ch,09ch,09ch	; 38cd  8<??<889....<...
	defb 01ch,03ch,0fch,0fch,03ch,01ch,09ch,09ch,038h,03ch,03fh,03fh,03ch,038h,038h,039h	; 38dd  .<..<...8<??<889
	defb 038h,03ch,03fh,03fh,03fh,000h,000h,000h,01ch,03ch,0fch,0fch,03ch,01ch,09ch,09ch	; 38ed  8<???....<..<...
	defb 01ch,03ch,0fch,0fch,0fch,000h,000h,000h,087h,039h,091h,039h,09bh,039h,0a5h,039h	; 38fd  .<.......9.9.9.9
	defb 0afh,039h,0b9h,039h,0c2h,039h,0cbh,039h,0d4h,039h,0dch,039h,0e4h,039h,0ebh,039h	; 390d  .9.9.9.9.9.9.9.9
	defb 0eeh,039h,0f8h,039h,001h,03ah,001h,03ah,001h,03ah,087h,039h,091h,039h,09bh,039h	; 391d  .9.9.:.:.:.9.9.9
	defb 0a5h,039h,0afh,039h,0b9h,039h,0c2h,039h,0cbh,039h,0d4h,039h,001h,03ah,008h,03ah	; 392d  .9.9.9.9.9.9.:.:
	defb 00fh,03ah,0eeh,039h,013h,03ah,01dh,03ah,01dh,03ah,087h,039h,091h,039h,09bh,039h	; 393d  .:.9.:.:.:.9.9.9
	defb 0a5h,039h,0afh,039h,0b9h,039h,0c2h,039h,0cbh,039h,01dh,03ah,024h,03ah,02bh,03ah	; 394d  .9.9.9.9.9.:$:+:
	defb 031h,03ah,035h,03ah,03fh,03ah,048h,03ah,048h,03ah,087h,039h,091h,039h,09bh,039h	; 395d  1:5:?:H:H:.9.9.9
	defb 0a5h,039h,0afh,039h,0b9h,039h,0c2h,039h,0cbh,039h,0d4h,039h,048h,03ah,04fh,03ah	; 396d  .9.9.9.9.9.9H:O:
	defb 056h,03ah,05ah,03ah,064h,03ah,06eh,03ah,06eh,03ah,0f9h,000h,002h,004h,005h,006h	; 397d  V:Z:d:n:n:......
	defb 007h,008h,001h,003h,0f9h,009h,00bh,00dh,00eh,00fh,010h,011h,00ah,00ch,0f9h,012h	; 398d  ................
	defb 014h,016h,017h,018h,019h,01ah,013h,015h,0f9h,01bh,01dh,01fh,020h,021h,022h,023h	; 399d  ............ !"#
	defb 01ch,01eh,0f9h,024h,026h,028h,029h,02ah,02bh,02ch,025h,027h,0f8h,02dh,02eh,02fh	; 39ad  ...$&()*+,%'.-./
	defb 030h,031h,032h,033h,034h,0f8h,035h,036h,037h,038h,039h,03ah,03bh,03ch,0f8h,03dh	; 39bd  01234.56789:.<.=
	defb 03eh,03fh,040h,041h,042h,043h,044h,0f7h,045h,047h,049h,04ah,04bh,046h,048h,0f7h	; 39cd  >?@ABCD.EGIJKFH.
	defb 04ch,04dh,04eh,04fh,050h,04ch,04dh,0f6h,051h,0ffh,052h,053h,051h,0ffh,0f2h,054h	; 39dd  LMNOPLM.Q.RSQ..T
	defb 055h,0f9h,056h,058h,05ah,05bh,05ch,05dh,05eh,057h,059h,0f8h,05fh,061h,063h,064h	; 39ed  U.VXZ[\]^WY._acd
	defb 065h,066h,060h,062h,0f6h,04ch,04dh,04eh,04fh,04ch,04dh,0f6h,050h,0ffh,051h,052h	; 39fd  ef`b.LMNOLM.P.QR
	defb 050h,0ffh,0f3h,053h,054h,055h,0f9h,05fh,061h,063h,064h,065h,066h,067h,060h,062h	; 3a0d  P..STU._acdefg`b
	defb 0f6h,045h,047h,049h,04ah,046h,048h,0f6h,04bh,04ch,04dh,04eh,04bh,04ch,0f5h,04fh	; 3a1d  .EGIJFH.KLMNKL.O
	defb 0ffh,050h,04fh,0ffh,0f3h,051h,052h,053h,0f9h,054h,056h,058h,059h,05ah,05bh,05ch	; 3a2d  .PO..QRS.TVXYZ[\
	defb 055h,057h,0f8h,05dh,05fh,061h,062h,063h,064h,05eh,060h,0f6h,04ch,04eh,050h,051h	; 3a3d  UW.]_abcd^`.LNPQ
	defb 04dh,04fh,0f6h,052h,0ffh,053h,054h,052h,0ffh,0f3h,055h,057h,056h,0f9h,058h,05ah	; 3a4d  MO.R.STR..UWV.XZ
	defb 05ch,05dh,05eh,05fh,060h,059h,05bh,0f9h,061h,063h,065h,066h,067h,068h,069h,062h	; 3a5d  \]^_`Y[.acefghib
	defb 064h,0deh,03ah,0e6h,03ah,0e6h,03ah,0eeh,03ah,0eeh,03ah,0f6h,03ah,0ffh,03ah,008h	; 3a6d  d.:.:.:.:.:.:.:.
	defb 03bh,011h,03bh,017h,03bh,01dh,03bh,022h,03bh,025h,03bh,02dh,03bh,0deh,03ah,0e6h	; 3a7d  .......".%.-..:.
	defb 03ah,0e6h,03ah,0eeh,03ah,0eeh,03ah,0f6h,03ah,0ffh,03ah,008h,03bh,011h,03bh,034h	; 3a8d  :.:.:.:.:.:....4
	defb 03bh,039h,03bh,03eh,03bh,042h,03bh,04ah,03bh,0deh,03ah,0e6h,03ah,0e6h,03ah,0eeh	; 3a9d  .9.>.B.J..:.:.:.
	defb 03ah,0eeh,03ah,0f6h,03ah,052h,03bh,008h,03bh,05bh,03bh,060h,03bh,065h,03bh,069h	; 3aad  :.:.:R...[.`.e.i
	defb 03bh,06dh,03bh,075h,03bh,0deh,03ah,0e6h,03ah,0e6h,03ah,0eeh,03ah,0eeh,03ah,0f6h	; 3abd  .m.u..:.:.:.:.:.
	defb 03ah,052h,03bh,008h,03bh,07ch,03bh,082h,03bh,087h,03bh,08ch,03bh,090h,03bh,098h	; 3acd  :R...|..........
	defb 03bh,0f7h,000h,002h,004h,005h,006h,007h,008h,0f7h,009h,00bh,00dh,00eh,00fh,010h	; 3add  ................
	defb 011h,0f7h,012h,014h,016h,017h,018h,019h,01ah,0f8h,01bh,01ch,01dh,01eh,01fh,020h	; 3aed  ...............
	defb 021h,022h,0f8h,023h,024h,025h,026h,026h,027h,028h,029h,0f8h,01bh,01ch,01dh,01eh	; 3afd  !".#$%&&'().....
	defb 01fh,020h,021h,022h,0f5h,02ah,02ch,02eh,02eh,02fh,0f5h,030h,032h,034h,034h,035h	; 3b0d  . !".*,../.02445
	defb 0f4h,036h,0ffh,038h,039h,0f2h,03ah,03bh,0f7h,03ch,03eh,040h,041h,042h,043h,044h	; 3b1d  .6.89.:..<>@ABCD
	defb 0f6h,045h,047h,049h,04ah,04bh,04ch,0f4h,030h,032h,034h,034h,0f4h,035h,0ffh,037h	; 3b2d  .EGIJKL.0244.5.7
	defb 038h,0f3h,039h,03ah,03bh,0f7h,03ch,03eh,040h,041h,042h,043h,044h,0f7h,045h,047h	; 3b3d  8.9:..<>@ABCD.EG
	defb 049h,04ah,04bh,04ch,044h,0f8h,023h,024h,025h,026h,027h,028h,027h,028h,0f4h,029h	; 3b4d  IJKLD.#$%&'('(.)
	defb 02bh,02dh,02eh,0f4h,02fh,031h,033h,033h,0f3h,034h,0ffh,036h,0f3h,037h,038h,039h	; 3b5d  +-../133.4.6.789
	defb 0f7h,03ah,03ch,03eh,03fh,040h,041h,042h,0f6h,043h,045h,047h,048h,049h,04ah,0f5h	; 3b6d  .:<>?@AB.CEGHIJ.
	defb 029h,02bh,02dh,02dh,02eh,0f4h,02fh,031h,033h,033h,0f4h,034h,0ffh,036h,037h,0f3h	; 3b7d  )+--../133.4.67.
	defb 038h,039h,03ah,0f7h,03bh,03dh,03fh,040h,041h,042h,043h,0f7h,044h,046h,048h,049h	; 3b8d  89:..=?@ABC.DFHI
	defb 04ah,04bh,04ch,0c0h,03bh,0cfh,03bh,0deh,03bh,0edh,03bh,0fch,03bh,00bh,03ch,01ch	; 3b9d  JKL...........<.
	defb 03ch,02dh,03ch,03eh,03ch,049h,03ch,054h,03ch,05dh,03ch,062h,03ch,071h,03ch,07eh	; 3bad  <-<><I<T<]<b<q<~
	defb 03ch,07eh,03ch,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f6h,0f8h,0efh,0f8h	; 3bbd  <~<.............
	defb 0ffh,0f8h,007h,0f7h,0edh,0f7h,006h,0f8h,0edh,0f8h,006h,0f6h,0fah,0f1h,0fah,001h	; 3bcd  ................
	defb 0fah,007h,0f7h,003h,0f7h,0eah,0f8h,003h,0f8h,0eah,0f6h,0f6h,0f1h,0f6h,001h,0f6h	; 3bdd  ................
	defb 007h,0f9h,0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f6h,0f8h,0f1h,0f8h,001h,0f8h,007h	; 3bed  ................
	defb 0f9h,007h,0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f6h,0f8h,0f1h,0f8h,001h,0f8h,008h,0fah	; 3bfd  ................
	defb 005h,0f2h,005h,0f8h,0e6h,0f7h,0e9h,0f9h,0f6h,0f8h,0f6h,0e9h,0f8h,0e9h,0feh,008h	; 3c0d  ................
	defb 0f9h,0ech,0eah,0f0h,0f9h,004h,0f9h,004h,0f9h,0ech,0eah,000h,0fah,0f8h,0f9h,0f8h	; 3c1d  ................
	defb 008h,0fah,0ebh,0f2h,0ebh,0f8h,00ah,0f7h,007h,0f9h,0fah,0f8h,0fah,0e9h,0f8h,0e9h	; 3c2d  ................
	defb 0f2h,005h,0f9h,0f0h,0f9h,000h,0f9h,0f0h,0f9h,000h,0f7h,0f8h,005h,0f8h,0f0h,0f8h	; 3c3d  ................
	defb 000h,0f8h,0f0h,0f8h,000h,0f8h,0f8h,004h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 3c4d  ................
	defb 002h,0f8h,0f8h,0f8h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h,004h,0f3h,0f8h	; 3c5d  ................
	defb 0f6h,0f8h,003h,0f8h,006h,0f6h,0ech,0f6h,004h,0f7h,0ech,0f7h,004h,0f4h,0f8h,0f6h	; 3c6d  ................
	defb 0f8h,09eh,03ch,0adh,03ch,0bch,03ch,0cbh,03ch,0dah,03ch,0e9h,03ch,0fah,03ch,00bh	; 3c7d  ..<.<.<.<.<.<.<.
	defb 03dh,01ch,03dh,027h,03dh,030h,03dh,039h,03dh,040h,03dh,04fh,03dh,05eh,03dh,05eh	; 3c8d  =.='=0=9=@=O=^=^
	defb 03dh,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f4h,0f8h,0f1h,0f8h,001h,0f8h	; 3c9d  =...............
	defb 007h,0f7h,0edh,0f7h,008h,0f8h,0edh,0f8h,008h,0f4h,0f8h,0efh,0f8h,0fch,0f8h,007h	; 3cad  ................
	defb 0f7h,003h,0f7h,0e8h,0f8h,003h,0f8h,0e8h,0f4h,0f8h,0efh,0f8h,0fch,0f8h,007h,0f9h	; 3cbd  ................
	defb 0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f4h,0f8h,0eeh,0f8h,0f9h,0f8h,007h,0f9h,007h	; 3ccd  ................
	defb 0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f4h,0f8h,0eeh,0f8h,0f9h,0f8h,008h,0fah,005h,0f2h	; 3cdd  ................
	defb 005h,0f8h,0e6h,0f7h,0e9h,0f3h,0f8h,0f2h,0f6h,0f8h,0f6h,001h,0f6h,008h,0f9h,0ech	; 3ced  ................
	defb 0eah,0f0h,0f9h,004h,0f9h,004h,0f9h,0ech,0eah,000h,0f7h,0f8h,0fah,0f8h,008h,0fah	; 3cfd  ................
	defb 0ebh,0f2h,0ebh,0f8h,00ah,0f7h,007h,0f3h,0f8h,0f2h,0fah,0f8h,0fah,001h,0fah,005h	; 3d0d  ................
	defb 0f8h,0f0h,0f8h,000h,0f8h,0f0h,0f8h,000h,0f7h,0f8h,004h,0f9h,0f0h,0f9h,000h,0f9h	; 3d1d  ................
	defb 0f0h,0f9h,000h,004h,0f9h,0f8h,0f8h,0f8h,0f9h,0f8h,0f9h,0f8h,003h,0f9h,0f8h,0f9h	; 3d2d  ................
	defb 0f8h,0f9h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h,004h,0f3h,0f8h,0f5h,0f8h	; 3d3d  ................
	defb 003h,0f8h,007h,0f6h,0ech,0f6h,004h,0f7h,0ech,0f7h,004h,0f1h,0f8h,0f4h,0f8h,001h	; 3d4d  ................
	defb 0f8h,07eh,03dh,08dh,03dh,09ch,03dh,0abh,03dh,0bah,03dh,0c9h,03dh,0dah,03dh,0ebh	; 3d5d  .~=.=.=.=.=.=.=.
	defb 03dh,0fch,03dh,005h,03eh,00eh,03eh,039h,03dh,015h,03eh,024h,03eh,031h,03eh,031h	; 3d6d  =.=.>.>9=.>$>1>1
	defb 03eh,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f5h,0f8h,0f1h,0f8h,001h,0f8h	; 3d7d  >...............
	defb 007h,0f7h,0edh,0f7h,008h,0f8h,0edh,0f8h,008h,0f4h,0fah,0f1h,0fah,001h,0fah,007h	; 3d8d  ................
	defb 0f7h,003h,0f7h,0e8h,0f8h,003h,0f8h,0e8h,0f4h,0f6h,0f1h,0f6h,001h,0f6h,007h,0f8h	; 3d9d  ................
	defb 0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f6h,0f8h,0e9h,0f8h,0f8h,0f8h,007h,0f8h,007h	; 3dad  ................
	defb 0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f6h,0f8h,0e9h,0f8h,0f8h,0f8h,008h,0f2h,005h,0fah	; 3dbd  ................
	defb 005h,0f8h,0e6h,0f9h,0e9h,0eah,0f5h,0eah,0f5h,0f9h,0f6h,0f9h,0f6h,008h,0f2h,0f8h	; 3dcd  ................
	defb 002h,0f8h,0f2h,0f8h,002h,0f8h,0f8h,0e8h,0f9h,0e8h,0f8h,008h,0f9h,008h,008h,0f2h	; 3ddd  ................
	defb 0ebh,0fah,0ebh,0f8h,00ah,0f9h,007h,0eah,0fbh,0eah,0fbh,0f9h,0fah,0f9h,0fah,004h	; 3ded  ................
	defb 0f7h,0f0h,0f7h,000h,0f8h,0f0h,0f8h,000h,004h,0f9h,0f0h,0f9h,000h,0f9h,0f0h,0f9h	; 3dfd  ................
	defb 000h,003h,0f9h,0f8h,000h,000h,0f9h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h	; 3e0d  ................
	defb 004h,0f3h,0f8h,0f6h,0f8h,003h,0f8h,006h,0f6h,0ech,0f6h,004h,0f9h,0ech,0f9h,004h	; 3e1d  ................
	defb 0f4h,0f8h,0f6h,0f8h,051h,03eh,060h,03eh,06fh,03eh,07eh,03eh,08dh,03eh,09ch,03eh	; 3e2d  ....Q>`>o>~>.>.>
	defb 0adh,03eh,0beh,03eh,0cfh,03eh,027h,03dh,0dah,03eh,039h,03dh,0e3h,03eh,0f2h,03eh	; 3e3d  .>.>.>'=.>9=.>.>
	defb 001h,03fh,001h,03fh,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f3h,0f8h,0f1h	; 3e4d  .?.?............
	defb 0f8h,001h,0f8h,007h,0f7h,0edh,0f9h,00ah,0f8h,0edh,0f9h,00ah,0f3h,0fbh,0f1h,0fbh	; 3e5d  ................
	defb 001h,0fbh,007h,0f7h,003h,0f9h,0e6h,0f8h,003h,0f9h,0e6h,0f3h,0f5h,0f1h,0f5h,001h	; 3e6d  ................
	defb 0f5h,007h,0f8h,0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f4h,0f8h,0f1h,0f8h,001h,0f8h	; 3e7d  ................
	defb 007h,0f8h,007h,0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f4h,0f8h,0f1h,0f8h,001h,0f8h,008h	; 3e8d  ................
	defb 0f1h,0f6h,001h,0f6h,0f7h,0e6h,0f8h,0e6h,0f2h,005h,0fah,005h,0f2h,0f6h,0f9h,0f6h	; 3e9d  ................
	defb 008h,0f1h,0f8h,001h,0f8h,0f1h,0f8h,001h,0f8h,0f8h,0ech,0f9h,0ech,0f8h,004h,0f9h	; 3ead  ................
	defb 004h,008h,0f1h,0fah,001h,0fah,0f7h,00ah,0f8h,00ah,0f2h,0ebh,0fah,0ebh,0f2h,0fah	; 3ebd  ................
	defb 0f9h,0fah,005h,0f8h,0f0h,0f8h,000h,0f8h,0f0h,0f8h,000h,0f7h,0f8h,004h,0f8h,0f8h	; 3ecd  ................
	defb 000h,000h,0f8h,0f8h,0f8h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h,004h,0f4h	; 3edd  ................
	defb 0f8h,0f1h,0f8h,001h,0f8h,007h,0f6h,0ech,0f6h,004h,0f9h,0ech,0f9h,004h,0f4h,0f8h	; 3eed  ................
	defb 0f1h,0f8h,001h,0f8h,005h,039h,005h,039h,005h,039h,005h,039h,027h,039h,027h,039h	; 3efd  .....9.9.9.9'9'9
	defb 027h,039h,027h,039h,047h,039h,047h,039h,047h,039h,047h,039h,067h,039h,067h,039h	; 3f0d  '9'9G9G9G9G9g9g9
	defb 067h,039h,067h,039h,06eh,03ah,06eh,03ah,06eh,03ah,06eh,03ah,08ah,03ah,08ah,03ah	; 3f1d  g9g9n:n:n:n:.:.:
	defb 08ah,03ah,08ah,03ah,0a6h,03ah,0a6h,03ah,0a6h,03ah,0a6h,03ah,0c2h,03ah,0c2h,03ah	; 3f2d  .:.:.:.:.:.:.:.:
	defb 0c2h,03ah,0c2h,03ah,0a0h,03bh,0a0h,03bh,0a0h,03bh,0a0h,03bh,07eh,03ch,07eh,03ch	; 3f3d  .:.:........~<~<
	defb 07eh,03ch,07eh,03ch,05eh,03dh,05eh,03dh,05eh,03dh,05eh,03dh,031h,03eh,031h,03eh	; 3f4d  ~<~<^=^=^=^=1>1>
	defb 031h,03eh,031h,03eh	; 3f5d

; ======================================================================
; CODIGO 0x3f61..0x3f81  (32 bytes)
; ======================================================================


L_3F61:
	ld hl,03f81h		;3f61
	ld de,0c700h		;3f64
	ld bc,00004h		;3f67
	ldir		;3f6a
	ld a,003h		;3f6c
	ld (0faf6h),a		;3f6e
	ld hl,0f400h		;3f71
	ld bc,00010h		;3f74
	ld a,007h		;3f77
	call 08d1bh		;3f79   ; -> carg2 rellena_vram
	xor a			;3f7c
	ld (0c375h),a		;3f7d
	ret			;3f80

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3f81..0x3f85  (4 bytes)
DATA_3F81:
	defb 0adh,068h,000h,000h	; 3f81

; ======================================================================
; CODIGO 0x3f85..0x3fac  (39 bytes)
; ======================================================================


L_3F85:
	ld a,(0c11bh)		;3f85
	ld hl,0c375h		;3f88
	cp (hl)			;3f8b
	ret z			;3f8c
	ld (hl),a			;3f8d
	call L_3F95		;3f8e
	call L_3FCF		;3f91
	ret			;3f94
L_3F95:
	ld a,(0c11bh)		;3f95
	rra			;3f98
	and 07fh		;3f99
	cp 022h		;3f9b
	jr c,L_3FA1		;3f9d
	ld a,022h		;3f9f
L_3FA1:
	ld hl,03fach		;3fa1
	call 0806bh		;3fa4   ; -> carg2 suma_hl
	ld a,(hl)			;3fa7
	ld (0d000h),a		;3fa8
	ret			;3fab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3fac..0x3fcf  (35 bytes)
DATA_3FAC:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 3fac  ................
	defb 010h,011h,012h,012h,013h,013h,014h,014h,015h,015h,016h,016h,017h,017h,018h,018h	; 3fbc  ................
	defb 019h,019h,01ah	; 3fcc

; ======================================================================
; CODIGO 0x3fcf..0x3fec  (29 bytes)
; ======================================================================


L_3FCF:
	ld a,(0d000h)		;3fcf
	ld b,a			;3fd2
	add a,a			;3fd3
	add a,b			;3fd4
	ld hl,03fech		;3fd5
	call 0806bh		;3fd8   ; -> carg2 suma_hl
	ld a,(hl)			;3fdb
	inc hl			;3fdc
	ld e,(hl)			;3fdd
	inc hl			;3fde
	ld d,(hl)			;3fdf
	ex de,hl			;3fe0
	ld (0c700h),hl		;3fe1
	add a,a			;3fe4
	add a,a			;3fe5
	add a,020h		;3fe6
	ld (0c702h),a		;3fe8
	ret			;3feb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3fec..0x4000  (20 bytes)
DATA_3FEC:
	defb 00dh,0adh,068h,000h,0adh,068h,00eh,0ach,068h,001h,0abh,06ah,00fh,0abh,06bh,002h	; 3fec  ..h..h..h..j..k.
	defb 0aah,06dh,010h,0a9h	; 3ffc
