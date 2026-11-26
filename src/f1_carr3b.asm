; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - carr3b (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_5930:	equ 0x05930

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4000..0x403d  (61 bytes)
DATA_4000:
	defb 06dh,003h,0a9h,06eh,011h,0a8h,070h,004h,0a8h,074h,012h,0a8h,076h,005h,0a7h,078h	; 4000  m..n..p..t..v..x
	defb 013h,0a7h,07bh,006h,0a7h,07dh,014h,0a7h,07dh,007h,0a7h,07eh,015h,0a8h,07fh,008h	; 4010  ..{..}..}..~....
	defb 0a8h,080h,016h,0a8h,081h,009h,0a9h,081h,017h,0a9h,082h,00ah,0a9h,081h,018h,0abh	; 4020  ................
	defb 082h,00bh,0abh,082h,019h,0ach,083h,00ch,0adh,083h,01ah,0adh,083h	; 4030  .............

; ======================================================================
; CODIGO 0x403d..0x415c  (287 bytes)
; ======================================================================


L_403D:
	call L_4058		;403d
	ret nc			;4040
	call L_404E		;4041
	call L_40CE		;4044
	call L_4065		;4047
	call L_413F		;404a
	ret			;404d
L_404E:
	ld a,(0c103h)		;404e
	call L_4215		;4051
	ld (0ca29h),a		;4054
	ret			;4057
L_4058:
	ld a,(0c047h)		;4058
	sub 001h		;405b
	ret nc			;405d
	ld a,(0c04eh)		;405e
	sub 001h		;4061
	ccf			;4063
	ret			;4064
L_4065:
	xor a			;4065
	ld hl,0ca23h		;4066
	ld (hl),a			;4069
	inc l			;406a
	ld (hl),a			;406b
	inc l			;406c
	ld (hl),a			;406d
	ld de,(0ca20h)		;406e
	ld a,e			;4072
	cp 03ch		;4073
	jr c,L_4088		;4075
	ld bc,0003ch		;4077
	call L_41FB		;407a
	push hl			;407d
	ld a,e			;407e
	ld d,00ah		;407f
	call L_40BC		;4081
	ld (0ca25h),a		;4084
	pop de			;4087
L_4088:
	ld a,e			;4088
	ld d,00ah		;4089
	call L_40BC		;408b
	ld (0ca24h),a		;408e
	xor a			;4091
	ld (0ca23h),a		;4092
	ld a,(0ca29h)		;4095
	dec a			;4098
	ret z			;4099
	ld a,r		;409a
	and 00fh		;409c
	cp 00ah		;409e
	jr c,L_40A4		;40a0
	sub 00ah		;40a2
L_40A4:
	ld b,a			;40a4
	ld a,r		;40a5
	rrca			;40a7
	rrca			;40a8
	rrca			;40a9
	rrca			;40aa
	and 00fh		;40ab
	cp 00ah		;40ad
	jr c,L_40B3		;40af
	sub 00ah		;40b1
L_40B3:
	rrca			;40b3
	rrca			;40b4
	rrca			;40b5
	rrca			;40b6
	or b			;40b7
	ld (0ca23h),a		;40b8
	ret			;40bb
L_40BC:
	ld c,000h		;40bc
L_40BE:
	ld e,a			;40be
	sub d			;40bf
	jr c,L_40C5		;40c0
	inc c			;40c2
	jr L_40BE		;40c3
L_40C5:
	ld a,c			;40c5
	rla			;40c6
	rla			;40c7
	rla			;40c8
	rla			;40c9
	and 0f0h		;40ca
	or e			;40cc
	ret			;40cd
L_40CE:
	ld hl,0415dh		;40ce
	ld a,(0c039h)		;40d1
	call 08062h		;40d4   ; -> carg2 palabra_tabla
	ld a,(0ca29h)		;40d7
	dec a			;40da
	jr z,L_4129		;40db
	dec a			;40dd
	jr z,L_411E		;40de
	cp 006h		;40e0
	jr nc,L_40FC		;40e2
	ld e,a			;40e4
	ld d,000h		;40e5
	add hl,de			;40e7
	ld a,(0c101h)		;40e8
	ld c,a			;40eb
	ld a,(0ca28h)		;40ec
	sub c			;40ef
	ld b,a			;40f0
	ld a,(hl)			;40f1
	call L_4131		;40f2
	ld hl,0ca20h		;40f5
	ld (hl),a			;40f8
	inc hl			;40f9
	ld (hl),d			;40fa
	ret			;40fb
L_40FC:
	ld de,00007h		;40fc
	add hl,de			;40ff
	ld a,(0c101h)		;4100
	ld c,a			;4103
	ld a,(0ca28h)		;4104
	sub c			;4107
	ld b,a			;4108
	ld a,(hl)			;4109
	call L_4131		;410a
	ld c,a			;410d
	ld a,(0ca29h)		;410e
	dec a			;4111
	ld b,a			;4112
	ld a,c			;4113
	call L_4131		;4114
	ld hl,0ca20h		;4117
	ld (hl),a			;411a
	inc hl			;411b
	ld (hl),d			;411c
	ret			;411d
L_411E:
	ld hl,0ca20h		;411e
	ld a,(0c52bh)		;4121
	ld (hl),a			;4124
	inc hl			;4125
	ld (hl),000h		;4126
	ret			;4128
L_4129:
	xor a			;4129
	ld hl,0ca20h		;412a
	ld (hl),a			;412d
	inc hl			;412e
	ld (hl),a			;412f
	ret			;4130
L_4131:
	ld d,000h		;4131
	ld c,a			;4133
	inc b			;4134
	dec b			;4135
	ret z			;4136
L_4137:
	add a,c			;4137
	jr nc,L_413B		;4138
	inc d			;413a
L_413B:
	dec b			;413b
	jr nz,L_4137		;413c
	ret			;413e
L_413F:
	ld a,(0ca25h)		;413f
	cp 00ah		;4142
	ret nc			;4144
	ld hl,0ca23h		;4145
	ld de,0b8c8h		;4148
	call 01ff4h		;414b   ; -> carr3a L_1FF4
	inc hl			;414e
	ld de,0a0c8h		;414f
	call 01ff4h		;4152   ; -> carr3a L_1FF4
	inc hl			;4155
	ld de,088c8h		;4156
	jp 02009h		;4159   ; -> carr3a L_2009

; ----------------------------------------------------------------------
; DATOS sin identificar  0x415c..0x41fb  (159 bytes)
DATA_415C:
	defb 0c9h,07bh,041h,083h,041h,08bh,041h,093h,041h,09bh,041h,0a3h,041h,0abh,041h,0b3h	; 415c  .{A.A.A.A.A.A.A.
	defb 041h,0bbh,041h,0c3h,041h,0d3h,041h,0dbh,041h,0e3h,041h,0ebh,041h,0f3h,041h,001h	; 416c  A.A.A.A.A.A.A.A.
	defb 001h,002h,003h,004h,005h,006h,002h,001h,001h,002h,003h,006h,007h,008h,001h,001h	; 417c  ................
	defb 001h,002h,003h,005h,008h,009h,001h,001h,001h,002h,004h,004h,007h,008h,001h,001h	; 418c  ................
	defb 001h,002h,003h,004h,005h,006h,001h,001h,001h,002h,004h,006h,007h,008h,001h,001h	; 419c  ................
	defb 001h,002h,003h,006h,006h,007h,001h,001h,001h,002h,004h,005h,006h,008h,001h,001h	; 41ac  ................
	defb 001h,002h,003h,004h,005h,006h,001h,001h,001h,002h,004h,005h,006h,007h,001h,001h	; 41bc  ................
	defb 001h,002h,003h,006h,007h,008h,001h,001h,001h,002h,004h,005h,006h,007h,001h,001h	; 41cc  ................
	defb 001h,002h,004h,006h,007h,008h,001h,001h,001h,002h,003h,004h,005h,006h,001h,001h	; 41dc  ................
	defb 001h,002h,004h,005h,006h,007h,002h,001h,001h,002h,003h,004h,005h,006h,001h	; 41ec  ...............

; ======================================================================
; CODIGO 0x41fb..0x4336  (315 bytes)
; ======================================================================


L_41FB:
	ld hl,00000h		;41fb
	exx			;41fe
	ld b,010h		;41ff
L_4201:
	exx			;4201
	sla e		;4202
	rl d		;4204
	adc hl,hl		;4206
	sbc hl,bc		;4208
	jr c,L_420F		;420a
	inc e			;420c
	jr L_4210		;420d
L_420F:
	add hl,bc			;420f
L_4210:
	exx			;4210
	djnz L_4201		;4211
	exx			;4213
	ret			;4214
L_4215:
	ld b,a			;4215
	and 00fh		;4216
	ld c,a			;4218
	ld a,b			;4219
	rrca			;421a
	rrca			;421b
	rrca			;421c
	rrca			;421d
	and 00fh		;421e
	add a,a			;4220
	ld b,a			;4221
	add a,a			;4222
	add a,a			;4223
	add a,b			;4224
	add a,c			;4225
	ret			;4226
L_4227:
	ld a,(0c047h)		;4227
	cp 003h		;422a
	ret nz			;422c
	ld hl,04352h		;422d
	call 0847ah		;4230   ; -> carg2 borra_texto
	ld hl,04336h		;4233
	call 08476h		;4236   ; -> carg2 escribe
	xor a			;4239
	ld (0c099h),a		;423a
	ld a,00fh		;423d
	ld e,0ffh		;423f
	call 08028h		;4241   ; -> carg2 escribe_psg
	call L_42D2		;4244
	and a			;4247
	jr z,L_4290		;4248
	ld (0c049h),a		;424a
L_424D:
	ld a,007h		;424d
	call 08039h		;424f   ; -> carg2 lee_teclado
	bit 4,a		;4252
	jp z,L_42F3		;4254
	di			;4257
	ld a,00eh		;4258
	out (0a0h),a		;425a
	in a,(0a2h)		;425c
	ei			;425e
	and 002h		;425f
	jr nz,L_424D		;4261
	ld a,00fh		;4263
	di			;4265
	out (0a0h),a		;4266
	ld a,0dfh		;4268
	out (0a1h),a		;426a
	ei			;426c
L_426D:
	ld a,00eh		;426d
	di			;426f
	out (0a0h),a		;4270
	in a,(0a2h)		;4272
	ei			;4274
	and 002h		;4275
	jr z,L_426D		;4277
	ld a,(0c039h)		;4279
	ld c,a			;427c
	call L_447A		;427d
	ld a,(0c0a3h)		;4280
	ld c,a			;4283
	call L_447A		;4284
	call L_44BD		;4287
	inc a			;428a
	ld (0c09dh),a		;428b
	jr L_42C6		;428e
L_4290:
	ld (0c049h),a		;4290
L_4293:
	ld a,007h		;4293
	call 08039h		;4295   ; -> carg2 lee_teclado
	bit 4,a		;4298
	jp z,L_42F3		;429a
	di			;429d
	ld a,00eh		;429e
	out (0a0h),a		;42a0
	in a,(0a2h)		;42a2
	ei			;42a4
	rra			;42a5
	jr nc,L_4293		;42a6
	ld a,00fh		;42a8
	di			;42aa
	out (0a0h),a		;42ab
	ld a,0ffh		;42ad
	out (0a1h),a		;42af
	ei			;42b1
	call L_44BD		;42b2
	ld (0c039h),a		;42b5
	call L_44BD		;42b8
	inc a			;42bb
	ld (0c09dh),a		;42bc
	ld a,(0c0a3h)		;42bf
	ld c,a			;42c2
	call L_447A		;42c3
L_42C6:
	ld a,(0f3e0h)		;42c6
	set 6,a		;42c9
	ld b,a			;42cb
	ld c,001h		;42cc
	call 08d95h		;42ce   ; -> carg2 escribe_reg
	ret			;42d1
L_42D2:
	ld a,00eh		;42d2
	di			;42d4
	call 08032h		;42d5   ; -> carg2 lee_psg
	ei			;42d8
	bit 0,a		;42d9
	jr nz,L_42E9		;42db
	ld a,00fh		;42dd
	di			;42df
	out (0a0h),a		;42e0
	ld a,0f7h		;42e2
	out (0a1h),a		;42e4
	ei			;42e6
	xor a			;42e7
	ret			;42e8
L_42E9:
	ld e,05bh		;42e9
	ld a,00fh		;42eb
	call 08028h		;42ed   ; -> carg2 escribe_psg
	ld a,001h		;42f0
	ret			;42f2
L_42F3:
	ld a,00fh		;42f3
	di			;42f5
	out (0a0h),a		;42f6
	ld a,0ffh		;42f8
	out (0a1h),a		;42fa
	ei			;42fc
	ld hl,04336h		;42fd
	call 0847ah		;4300   ; -> carg2 borra_texto
	ld hl,0435ch		;4303
	call 08476h		;4306   ; -> carg2 escribe
	ld a,031h		;4309
	ld (0c08fh),a		;430b
L_430E:
	ld a,008h		;430e
	call 08039h		;4310   ; -> carg2 lee_teclado
	rra			;4313
	jr c,L_430E		;4314
	call 08f8bh		;4316   ; -> carg2 que_disco
	ld a,(0c08eh)		;4319
	and a			;431c
	jr nz,L_430E		;431d
	ld hl,0435ch		;431f
	call 0847ah		;4322   ; -> carg2 borra_texto
	ld hl,04352h		;4325
	call 08476h		;4328   ; -> carg2 escribe
	call 08643h		;432b   ; -> carg2 modo_normal
	xor a			;432e
	ld (0c001h),a		;432f
	ld (0c00fh),a		;4332
	ret			;4335

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4336..0x4385  (79 bytes)
DATA_4336:
	defb 040h,050h,057h,041h,049h,054h,049h,04eh,047h,0feh,040h,060h,043h,041h,04eh,043h	; 4336  @PWAITING.@`CANC
	defb 045h,04ch,03eh,053h,054h,04fh,050h,000h,04bh,045h,059h,0ffh,064h,060h,04ch,04fh	; 4346  EL>STOP.KEY.d`LO
	defb 041h,044h,049h,04eh,047h,0ffh,020h,040h,050h,04ch,045h,041h,053h,045h,000h,053h	; 4356  ADING. @PLEASE.S
	defb 045h,054h,000h,044h,049h,053h,04bh,000h,041h,0feh,030h,050h,041h,04eh,044h,000h	; 4366  ET.DISK.A.0PAND.
	defb 050h,055h,053h,048h,000h,053h,050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 4376  PUSH.SPACE.KEY.

; ======================================================================
; CODIGO 0x4385..0x44fb  (374 bytes)
; ======================================================================


L_4385:
	ld a,(0c047h)		;4385
	cp 003h		;4388
	ret nz			;438a
	ld (0c09fh),sp		;438b
	xor a			;438f
	ld (0c0a1h),a		;4390
	inc a			;4393
	ld (0c0a2h),a		;4394
	ld hl,0c099h		;4397
	inc (hl)			;439a
	ld a,00fh		;439b
	ld e,0ffh		;439d
	call 08028h		;439f   ; -> carg2 escribe_psg
	ld a,(0c049h)		;43a2
	and a			;43a5
	jr z,L_43BC		;43a6
	ld hl,0c0a4h		;43a8
	ld a,(hl)			;43ab
	and a			;43ac
	jr z,L_43B1		;43ad
	dec (hl)			;43af
	ret			;43b0
L_43B1:
	call L_43C7		;43b1
	call L_43F3		;43b4
	xor a			;43b7
	ld (0c0a2h),a		;43b8
	ret			;43bb
L_43BC:
	call L_43F3		;43bc
	call L_43C7		;43bf
	xor a			;43c2
	ld (0c0a2h),a		;43c3
	ret			;43c6
L_43C7:
	ld a,(0c111h)		;43c7
	ld c,a			;43ca
	call L_447A		;43cb
	ld hl,(0c112h)		;43ce
	ld c,l			;43d1
	call L_447A		;43d2
	ld a,(0c19ah)		;43d5
	add a,a			;43d8
	add a,a			;43d9
	add a,a			;43da
	add a,a			;43db
	ld c,a			;43dc
	ld a,h			;43dd
	and 00fh		;43de
	or c			;43e0
	ld c,a			;43e1
	call L_447A		;43e2
	ld a,(0c404h)		;43e5
	ld c,a			;43e8
	call L_447A		;43e9
	ld a,(0c405h)		;43ec
	ld c,a			;43ef
	jp L_4475		;43f0
L_43F3:
	ld b,004h		;43f3
	ld hl,0c1e1h		;43f5
L_43F8:
	call L_44BD		;43f8
	ld (hl),a			;43fb
	inc hl			;43fc
	djnz L_43F8		;43fd
	call L_44B7		;43ff
	rrca			;4402
	rrca			;4403
	rrca			;4404
	rrca			;4405
	and 00fh		;4406
	cp 005h		;4408
	jr c,L_440D		;440a
	xor a			;440c
L_440D:
	ld (hl),a			;440d
	ld l,0e3h		;440e
	ld a,(hl)			;4410
	ld c,a			;4411
	and 00fh		;4412
	ld (hl),a			;4414
	ld l,0e0h		;4415
	ld a,c			;4417
	rrca			;4418
	rrca			;4419
	rrca			;441a
	rrca			;441b
	and 00fh		;441c
	ld (hl),a			;441e
	ret			;441f
L_4420:
	ld a,00fh		;4420
	ld e,0ffh		;4422
	call 08028h		;4424   ; -> carg2 escribe_psg
	ld a,(0c049h)		;4427
	and a			;442a
	jr z,L_4436		;442b
	call L_444A		;442d
	ld b,008h		;4430
	call L_443D		;4432
	ret			;4435
L_4436:
	call L_443D		;4436
	call L_444A		;4439
	ret			;443c
L_443D:
	ld b,006h		;443d
	ld hl,0c1e0h		;443f
L_4442:
	call L_44BD		;4442
	ld (hl),a			;4445
	inc hl			;4446
	djnz L_4442		;4447
	ret			;4449
L_444A:
	ld a,(0c43ch)		;444a
	ld c,a			;444d
	call L_447A		;444e
	ld a,(0c43dh)		;4451
	ld c,a			;4454
	call L_447A		;4455
	ld a,(0c43eh)		;4458
	ld c,a			;445b
	call L_447A		;445c
	ld a,(0c180h)		;445f
	ld c,a			;4462
	call L_447A		;4463
	ld a,(0c181h)		;4466
	ld c,a			;4469
	call L_447A		;446a
	ld a,(0c182h)		;446d
	ld c,a			;4470
	call L_447A		;4471
	ret			;4474
L_4475:
	push bc			;4475
	ld b,004h		;4476
	jr L_447D		;4478
L_447A:
	push bc			;447a
	ld b,008h		;447b
L_447D:
	ld a,c			;447d
	rrca			;447e
	rrca			;447f
	rrca			;4480
	and 020h		;4481
	or 0dbh		;4483
	ld e,a			;4485
	ld a,00fh		;4486
	di			;4488
	out (0a0h),a		;4489
	ld a,e			;448b
	out (0a1h),a		;448c
	ei			;448e
L_448F:
	ld a,00eh		;448f
	di			;4491
	out (0a0h),a		;4492
	in a,(0a2h)		;4494
	ei			;4496
	and 002h		;4497
	jr nz,L_448F		;4499
	ld a,00fh		;449b
	di			;449d
	out (0a0h),a		;449e
	ld a,0dfh		;44a0
	out (0a1h),a		;44a2
	ei			;44a4
L_44A5:
	ld a,00eh		;44a5
	di			;44a7
	out (0a0h),a		;44a8
	in a,(0a2h)		;44aa
	ei			;44ac
	and 002h		;44ad
	jr z,L_44A5		;44af
	rrc c		;44b1
	djnz L_447D		;44b3
	pop bc			;44b5
	ret			;44b6
L_44B7:
	push bc			;44b7
	ld bc,00400h		;44b8
	jr L_44C1		;44bb
L_44BD:
	push bc			;44bd
	ld bc,00800h		;44be
L_44C1:
	ld a,00eh		;44c1
	di			;44c3
	out (0a0h),a		;44c4
	in a,(0a2h)		;44c6
	ei			;44c8
	rra			;44c9
	jr c,L_44C1		;44ca
	ex af,af'			;44cc
	ld a,00fh		;44cd
	di			;44cf
	out (0a0h),a		;44d0
	ld a,0f7h		;44d2
	out (0a1h),a		;44d4
	ei			;44d6
	ex af,af'			;44d7
	rra			;44d8
	and 001h		;44d9
	or c			;44db
	rrca			;44dc
	ld c,a			;44dd
L_44DE:
	ld a,00eh		;44de
	di			;44e0
	out (0a0h),a		;44e1
	in a,(0a2h)		;44e3
	ei			;44e5
	and 007h		;44e6
	cp 003h		;44e8
	jr nz,L_44DE		;44ea
	ld a,00fh		;44ec
	di			;44ee
	out (0a0h),a		;44ef
	ld a,0ffh		;44f1
	out (0a1h),a		;44f3
	ei			;44f5
	djnz L_44C1		;44f6
	ld a,c			;44f8
	pop bc			;44f9
	ret			;44fa

; ----------------------------------------------------------------------
; DATOS sin identificar  0x44fb..0x58b8  (5053 bytes)
DATA_44FB:
	defb 050h,046h,066h,046h,07ch,046h,092h,046h,0a8h,046h,0beh,046h,0d4h,046h,0eah,046h	; 44fb  PFfF|F.F.F.F.F.F
	defb 000h,047h,0a1h,045h,0b4h,045h,0c7h,045h,0dah,045h,0edh,045h,000h,046h,013h,046h	; 450b  .G.E.E.E.E.E.F.F
	defb 026h,046h,039h,046h,04ch,046h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 451b  &F9FLF..........
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,002h	; 452b  ................
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 453b  ................
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 454b  ................
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 455b  ................
	defb 002h,005h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,007h	; 456b  ................
	defb 007h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 457b  ................
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 458b  ................
	defb 006h,006h,006h,005h,006h,007h,000h,00ah,002h,000h,005h,002h,000h,00ah,001h,000h	; 459b  ................
	defb 014h,002h,000h,00ah,001h,000h,00ah,002h,0ffh,001h,014h,000h,001h,005h,001h,001h	; 45ab  ................
	defb 00ah,002h,001h,014h,001h,001h,00ah,001h,001h,00ah,002h,0ffh,002h,014h,001h,002h	; 45bb  ................
	defb 005h,001h,002h,00ah,002h,002h,014h,001h,002h,00ah,001h,002h,00ah,002h,0ffh,003h	; 45cb  ................
	defb 014h,001h,003h,005h,001h,003h,00ah,002h,003h,014h,001h,003h,00ah,001h,003h,00ah	; 45db  ................
	defb 002h,0ffh,004h,014h,002h,004h,005h,002h,004h,00ah,002h,004h,014h,001h,004h,00ah	; 45eb  ................
	defb 001h,004h,00ah,002h,0ffh,005h,014h,001h,005h,005h,001h,005h,00ah,001h,005h,014h	; 45fb  ................
	defb 001h,005h,00ah,001h,005h,00ah,001h,0ffh,006h,014h,001h,006h,005h,001h,006h,00ah	; 460b  ................
	defb 001h,006h,014h,001h,006h,00ah,001h,006h,00ah,001h,0ffh,007h,014h,001h,007h,005h	; 461b  ................
	defb 001h,007h,00ah,002h,007h,014h,001h,007h,00ah,001h,007h,00ah,002h,0ffh,008h,014h	; 462b  ................
	defb 001h,008h,005h,001h,008h,00ah,002h,008h,014h,001h,008h,00ah,001h,008h,00ah,002h	; 463b  ................
	defb 0ffh,000h,000h,000h,0ffh,030h,008h,000h,044h,008h,000h,044h,007h,000h,024h,007h	; 464b  .....0..D..D..$.
	defb 000h,034h,008h,000h,042h,008h,000h,040h,007h,000h,0ffh,090h,008h,000h,084h,007h	; 465b  .4..B..@........
	defb 000h,084h,007h,000h,074h,008h,000h,094h,008h,000h,082h,007h,000h,080h,007h,000h	; 466b  ....t...........
	defb 0ffh,040h,007h,000h,054h,007h,000h,054h,007h,000h,034h,006h,000h,054h,007h,000h	; 467b  .@..T..T..4..T..
	defb 052h,006h,000h,040h,006h,000h,0ffh,080h,007h,000h,084h,006h,000h,084h,006h,000h	; 468b  R..@............
	defb 074h,006h,000h,054h,006h,000h,082h,007h,000h,080h,007h,000h,0ffh,050h,005h,000h	; 469b  t..T.........P..
	defb 064h,005h,000h,044h,007h,000h,044h,006h,000h,054h,006h,000h,032h,005h,000h,040h	; 46ab  d..D..D..T..2..@
	defb 005h,000h,0ffh,060h,005h,000h,084h,006h,000h,084h,006h,000h,064h,007h,000h,054h	; 46bb  ...`........d..T
	defb 005h,000h,082h,005h,000h,040h,006h,000h,0ffh,050h,006h,000h,064h,006h,000h,064h	; 46cb  .....@...P..d..d
	defb 005h,000h,064h,007h,000h,024h,007h,000h,062h,005h,000h,050h,006h,000h,0ffh,030h	; 46db  ..d..$..b..P...0
	defb 006h,000h,084h,007h,000h,054h,005h,000h,034h,007h,000h,054h,006h,000h,052h,008h	; 46eb  .....T..4..T..R.
	defb 000h,020h,005h,000h,0ffh,020h,005h,000h,034h,008h,000h,084h,005h,000h,034h,008h	; 46fb  . ... ..4.....4.
	defb 000h,054h,005h,000h,080h,008h,000h,020h,005h,000h,0ffh,050h,080h,000h,050h,080h	; 470b  .T..... ...P..P.
	defb 000h,050h,080h,000h,050h,006h,000h,050h,006h,000h,060h,007h,000h,084h,080h,000h	; 471b  .P..P..P..`.....
	defb 084h,005h,000h,034h,007h,000h,054h,007h,000h,084h,080h,000h,084h,080h,000h,020h	; 472b  ...4..T........
	defb 008h,000h,084h,006h,000h,054h,005h,000h,080h,005h,000h,0ffh,057h,047h,05fh,047h	; 473b  .....T......WG_G
	defb 067h,047h,06fh,047h,077h,047h,07fh,047h,087h,047h,08fh,047h,000h,002h,003h,010h	; 474b  gGoGwG.G.G.G....
	defb 000h,001h,000h,001h,000h,000h,001h,010h,000h,001h,000h,001h,000h,000h,004h,015h	; 475b  ................
	defb 000h,001h,000h,001h,000h,002h,003h,015h,000h,001h,000h,001h,001h,002h,001h,020h	; 476b  ...............
	defb 000h,001h,000h,001h,001h,001h,001h,020h,000h,001h,000h,001h,002h,000h,001h,020h	; 477b  ....... .......
	defb 000h,001h,000h,001h,002h,000h,001h,020h,000h,001h,000h,001h,002h,001h,002h,002h	; 478b  ....... ........
	defb 001h,002h,001h,001h,002h,002h,001h,000h,000h,001h,000h,000h,0b9h,047h,0c9h,047h	; 479b  .............G.G
	defb 0d9h,047h,0e9h,047h,0f9h,047h,009h,048h,019h,048h,029h,048h,039h,048h,05dh,048h	; 47ab  .G.G.G.H.H)H9H]H
	defb 061h,048h,067h,048h,063h,048h,063h,048h,067h,048h,06bh,048h,06bh,048h,05bh,048h	; 47bb  aHgHcHcHgHkHkH[H
	defb 059h,048h,05dh,048h,061h,048h,071h,048h,081h,048h,089h,048h,089h,048h,099h,048h	; 47cb  YH]HaHqH.H.H.H.H
	defb 09bh,048h,09bh,048h,0a3h,048h,099h,048h,0b1h,048h,0b1h,048h,0b1h,048h,05dh,048h	; 47db  .H.H.H.H.H.H.H]H
	defb 061h,048h,067h,048h,067h,048h,067h,048h,067h,048h,06bh,048h,06bh,048h,067h,048h	; 47eb  aHgHgHgHgHkHkHgH
	defb 065h,048h,069h,048h,06dh,048h,06dh,048h,089h,048h,091h,048h,091h,048h,099h,048h	; 47fb  eHiHmHmH.H.H.H.H
	defb 099h,048h,091h,048h,0a9h,048h,0b1h,048h,0b1h,048h,0b1h,048h,0b9h,048h,061h,048h	; 480b  .H.H.H.H.H.H.HaH
	defb 061h,048h,067h,048h,067h,048h,067h,048h,06dh,048h,071h,048h,071h,048h,06bh,048h	; 481b  aHgHgHgHmHqHqHkH
	defb 069h,048h,06dh,048h,071h,048h,071h,048h,089h,048h,091h,048h,091h,048h,0a1h,048h	; 482b  iHmHqHqH.H.H.H.H
	defb 0a1h,048h,099h,048h,0a1h,048h,0a1h,048h,0b1h,048h,0b1h,048h,0b9h,048h,000h,024h	; 483b  .H.H.H.H.H.H.H.$
	defb 000h,024h,000h,024h,000h,024h,000h,023h,000h,023h,000h,023h,000h,023h,000h,023h	; 484b  .$.$.$.#.#.#.#.#
	defb 000h,023h,000h,022h,000h,022h,000h,021h,000h,021h,000h,020h,000h,020h,000h,019h	; 485b  .#.".".!.!. . ..
	defb 000h,019h,000h,019h,000h,019h,000h,018h,000h,018h,000h,018h,000h,018h,000h,017h	; 486b  ................
	defb 000h,017h,000h,017h,000h,017h,000h,016h,000h,016h,000h,016h,000h,016h,000h,016h	; 487b  ................
	defb 000h,016h,000h,016h,000h,016h,000h,014h,000h,014h,000h,014h,000h,014h,000h,012h	; 488b  ................
	defb 000h,012h,000h,012h,000h,012h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h	; 489b  ................
	defb 000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h	; 48ab  ................
	defb 000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,0f4h,000h	; 48bb  ................
	defb 0f8h,000h,0e1h,000h,0e2h,000h,0a0h,0c7h,0c0h,0c7h,069h,04bh,09bh,04bh,09bh,04bh	; 48cb  ..........iK.K.K
	defb 0cdh,04bh,037h,04bh,037h,04bh,037h,04bh,037h,04bh,0e3h,04eh,015h,04fh,079h,04fh	; 48db  .K7K7K7K7K.N.OyO
	defb 047h,04fh,0efh,04ch,021h,04dh,053h,04dh,021h,04dh,09fh,052h,0d1h,052h,0d1h,052h	; 48eb  GO.L!MSM!M.R.R.R
	defb 003h,053h,06dh,052h,06dh,052h,06dh,052h,06dh,052h,05ch,055h,084h,055h,0d4h,055h	; 48fb  .SmRmRmRmR\U.U.U
	defb 0ach,055h,0e4h,054h,00ch,055h,034h,055h,00ch,055h,026h,000h,002h,004h,005h,001h	; 490b  .U.T.U4U.U&.....
	defb 003h,027h,006h,008h,00ah,00bh,00ch,007h,009h,027h,00dh,00fh,011h,012h,013h,00eh	; 491b  .'.......'......
	defb 010h,026h,014h,016h,018h,019h,015h,017h,027h,01ah,01ch,01eh,01fh,020h,01bh,01dh	; 492b  .&......'.... ..
	defb 027h,021h,023h,025h,026h,027h,022h,024h,026h,028h,029h,02ah,02bh,028h,029h,026h	; 493b  '!#%&'"$&()*+()&
	defb 02ch,02dh,02eh,02fh,02ch,02dh,026h,030h,031h,032h,033h,030h,031h,026h,034h,036h	; 494b  ,-./,-&012301&46
	defb 037h,038h,035h,036h,026h,039h,03bh,03ch,03dh,03ah,03bh,025h,03eh,0ffh,03fh,03eh	; 495b  7856&9.<=:.%>.?>
	defb 0ffh,026h,040h,041h,042h,043h,040h,041h,026h,044h,045h,046h,047h,044h,045h,026h	; 496b  .&@ABC@A&DEFGDE&
	defb 048h,049h,04ah,04bh,048h,049h,026h,04ch,04dh,04eh,04fh,04ch,04dh,022h,050h,051h	; 497b  HIJKHI&LMNOLM"PQ
	defb 022h,052h,053h,022h,054h,055h,022h,056h,057h,022h,058h,059h,029h,05ah,05ch,05eh	; 498b  "RS"TU"VW"XY)Z\^
	defb 05fh,060h,061h,062h,05bh,05dh,029h,063h,065h,067h,068h,069h,06ah,06bh,064h,066h	; 499b  _`ab[])ceghijkdf
	defb 029h,06ch,06eh,070h,071h,072h,073h,074h,06dh,06fh,027h,075h,077h,079h,07ah,07bh	; 49ab  )lnpqrstmo'uwyz{
	defb 076h,078h,028h,07ch,07eh,080h,081h,082h,083h,07dh,07fh,028h,084h,086h,088h,089h	; 49bb  vx(|~....}.(....
	defb 08ah,08bh,085h,087h,027h,08ch,08dh,08eh,08fh,090h,08ch,08dh,027h,091h,092h,093h	; 49cb  ....'.......'...
	defb 094h,095h,091h,092h,027h,096h,097h,098h,099h,09ah,096h,097h,027h,09bh,09dh,09eh	; 49db  ....'.......'...
	defb 09fh,0a0h,09ch,09dh,027h,0a1h,0a3h,0a4h,0a5h,0a6h,0a2h,0a3h,026h,0a7h,0ffh,0a8h	; 49eb  ....'.......&...
	defb 0a9h,0a7h,0ffh,027h,0aah,0abh,0ach,0adh,0aeh,0aah,0abh,027h,0afh,0b0h,0b1h,0b2h	; 49fb  ...'.......'....
	defb 0b3h,0afh,0b0h,027h,0b4h,0b5h,0b6h,0b7h,0b8h,0b4h,0b5h,027h,0b9h,0bah,0bbh,0bch	; 4a0b  ...'.......'....
	defb 0bdh,0b9h,0bah,024h,0beh,0bfh,0c0h,0c1h,024h,0c2h,0c3h,0c4h,0c5h,024h,0c6h,0c7h	; 4a1b  ...$....$....$..
	defb 0c8h,0c9h,024h,0cah,0cbh,0cch,0cdh,024h,0ceh,0cfh,0d0h,0d1h,029h,0d2h,0d4h,0d6h	; 4a2b  ..$....$....)...
	defb 0d7h,0d8h,0d9h,0dah,0d3h,0d5h,029h,0dbh,0ddh,0dfh,0e0h,0e1h,0e2h,0e3h,0dch,0deh	; 4a3b  ......).........
	defb 029h,0e4h,0e6h,0e8h,0e9h,0eah,0ebh,0ech,0e5h,0e7h,026h,0edh,0efh,0f1h,0f2h,0eeh	; 4a4b  ).........&.....
	defb 0f0h,028h,0f3h,0f5h,0f7h,0f8h,0f9h,0fah,0f4h,0f6h,068h,000h,002h,004h,005h,006h	; 4a5b  .(........h.....
	defb 007h,001h,003h,066h,008h,009h,00ah,00bh,008h,009h,066h,00ch,00dh,00eh,00fh,00ch	; 4a6b  ...f......f.....
	defb 00dh,066h,010h,011h,012h,013h,010h,011h,066h,014h,015h,016h,017h,014h,015h,066h	; 4a7b  .f......f......f
	defb 018h,019h,01ah,01bh,018h,019h,065h,01ch,0ffh,01dh,01ch,0ffh,066h,01eh,01fh,020h	; 4a8b  ......e.....f..
	defb 021h,01eh,01fh,066h,022h,023h,024h,025h,022h,023h,066h,026h,027h,028h,029h,026h	; 4a9b  !..f"#$%"#f&'()&
	defb 027h,066h,02ah,02bh,02ch,02dh,02ah,02bh,069h,02eh,030h,032h,033h,034h,035h,036h	; 4aab  'f*+,-*+i.023456
	defb 02fh,031h,069h,037h,039h,03bh,03ch,03dh,03eh,03fh,038h,03ah,069h,040h,042h,044h	; 4abb  /1i79.<=>?8:i@BD
	defb 045h,046h,047h,048h,041h,043h,067h,049h,04bh,04dh,04eh,04fh,04ah,04ch,068h,050h	; 4acb  EFGHACgIKMNOJLhP
	defb 052h,054h,055h,056h,057h,051h,053h,068h,058h,05ah,05ch,05dh,05eh,05fh,059h,05bh	; 4adb  RTUVWQShXZ\]^_Y[
	defb 066h,060h,062h,064h,065h,061h,063h,067h,066h,067h,069h,06ah,06bh,066h,068h,067h	; 4aeb  f`bdeacgfgijkfhg
	defb 06ch,06dh,06fh,070h,071h,06ch,06eh,067h,072h,073h,074h,075h,076h,072h,073h,067h	; 4afb  lmopqlngrstuvrsg
	defb 077h,078h,079h,07ah,07bh,077h,078h,066h,07ch,0ffh,07dh,07eh,07ch,0ffh,066h,07fh	; 4b0b  wxyz{wxf|.}~|.f.
	defb 081h,082h,083h,080h,081h,066h,084h,086h,087h,088h,085h,086h,067h,089h,08ah,08bh	; 4b1b  .....f......g...
	defb 08ch,08dh,089h,08ah,067h,08eh,08fh,090h,091h,092h,08eh,08fh,015h,049h,01ch,049h	; 4b2b  ....g........I.I
	defb 024h,049h,01ch,049h,024h,049h,02ch,049h,033h,049h,03bh,049h,033h,049h,03bh,049h	; 4b3b  $I.I$I,I3I.I3I.I
	defb 043h,049h,04ah,049h,051h,049h,058h,049h,05fh,049h,066h,049h,06ch,049h,073h,049h	; 4b4b  CIJIQIXI_IfIlIsI
	defb 07ah,049h,081h,049h,088h,049h,08bh,049h,08eh,049h,091h,049h,094h,049h,097h,049h	; 4b5b  zI.I.I.I.I.I.I.I
	defb 0a1h,049h,0abh,049h,0a1h,049h,0abh,049h,0b5h,049h,0bdh,049h,0c6h,049h,0bdh,049h	; 4b6b  .I.I.I.I.I.I.I.I
	defb 0c6h,049h,0cfh,049h,0d7h,049h,0dfh,049h,0e7h,049h,0efh,049h,0f7h,049h,0feh,049h	; 4b7b  .I.I.I.I.I.I.I.I
	defb 006h,04ah,00eh,04ah,016h,04ah,01eh,04ah,023h,04ah,028h,04ah,02dh,04ah,032h,04ah	; 4b8b  .J.J.J.J#J(J-J2J
	defb 037h,04ah,041h,04ah,04bh,04ah,041h,04ah,04bh,04ah,055h,04ah,05ch,04ah,065h,04ah	; 4b9b  7JAJKJAJKJUJ\JeJ
	defb 05ch,04ah,065h,04ah,06eh,04ah,075h,04ah,07ch,04ah,083h,04ah,08ah,04ah,091h,04ah	; 4bab  \JeJnJuJ|J.J.J.J
	defb 097h,04ah,09eh,04ah,0a5h,04ah,0ach,04ah,01eh,04ah,023h,04ah,028h,04ah,02dh,04ah	; 4bbb  .J.J.J.J.J#J(J-J
	defb 032h,04ah,0b3h,04ah,0bdh,04ah,0c7h,04ah,0bdh,04ah,0c7h,04ah,0d1h,04ah,0d9h,04ah	; 4bcb  2J.J.J.J.J.J.J.J
	defb 0e2h,04ah,0d9h,04ah,0e2h,04ah,0ebh,04ah,0f2h,04ah,0fah,04ah,002h,04bh,00ah,04bh	; 4bdb  .J.J.J.J.J.J.K.K
	defb 012h,04bh,019h,04bh,020h,04bh,027h,04bh,02fh,04bh,01eh,04ah,023h,04ah,028h,04ah	; 4beb  .K.K K'K/K.J#J(J
	defb 02dh,04ah,032h,04ah,024h,000h,001h,002h,003h,025h,000h,088h,004h,005h,006h,024h	; 4bfb  -J2J$....%.....$
	defb 007h,009h,00bh,00bh,025h,000h,001h,00ch,00dh,00eh,024h,00fh,011h,013h,013h,024h	; 4c0b  ....%.....$....$
	defb 014h,016h,018h,019h,024h,01ah,016h,01ch,01dh,023h,01eh,0ffh,020h,024h,021h,023h	; 4c1b  ....$....#.. $!#
	defb 025h,026h,024h,027h,023h,029h,02ah,022h,02bh,02ch,022h,02dh,02eh,022h,02fh,02eh	; 4c2b  %&$'#)*"+,"-."/.
	defb 024h,000h,001h,030h,031h,025h,000h,088h,032h,033h,034h,024h,035h,037h,039h,039h	; 4c3b  $..01%..234$5799
	defb 025h,000h,001h,03ah,03bh,03ch,024h,03dh,03fh,041h,041h,024h,042h,044h,046h,047h	; 4c4b  %..:.<$=?AA$BDFG
	defb 024h,048h,044h,04ah,04bh,023h,04ch,0ffh,04eh,024h,04fh,051h,053h,054h,024h,055h	; 4c5b  $HDJK#L.N$OQST$U
	defb 051h,057h,058h,022h,02bh,059h,022h,02dh,05ah,022h,02fh,05ah,024h,000h,001h,05bh	; 4c6b  QWX"+Y"-Z"/Z$..[
	defb 05ch,025h,000h,088h,05dh,05eh,05fh,024h,060h,062h,064h,064h,025h,000h,001h,065h	; 4c7b  \%..]^_$`bdd%..e
	defb 066h,067h,024h,068h,06ah,06ch,06ch,024h,06dh,06fh,071h,072h,024h,073h,06fh,075h	; 4c8b  fg$hjll$moqr$sou
	defb 076h,023h,077h,0ffh,079h,024h,07ah,07ch,07eh,07fh,024h,080h,07ch,082h,083h,022h	; 4c9b  v#w.y$z|~.$.|.."
	defb 084h,085h,022h,086h,087h,022h,086h,087h,024h,000h,000h,002h,003h,025h,000h,000h	; 4cab  ..".."..$....%..
	defb 004h,005h,006h,024h,007h,009h,00bh,00bh,025h,000h,001h,00ch,00dh,00eh,024h,00fh	; 4cbb  ...$....%.....$.
	defb 011h,013h,013h,024h,014h,016h,018h,019h,024h,01ah,016h,01ch,01dh,023h,01eh,0ffh	; 4ccb  ...$....$....#..
	defb 020h,024h,021h,023h,025h,026h,024h,027h,023h,029h,02ah,022h,02bh,0ffh,022h,02dh	; 4cdb   $!#%&$'#)*"+."-
	defb 0ffh,022h,02fh,0ffh,0ffh,04bh,004h,04ch,004h,04ch,004h,04ch,004h,04ch,00ah,04ch	; 4ceb  ."/..K.L.L.L.L.L
	defb 00fh,04ch,00fh,04ch,00fh,04ch,00fh,04ch,015h,04ch,01ah,04ch,01ah,04ch,01fh,04ch	; 4cfb  .L.L.L.L.L.L.L.L
	defb 01fh,04ch,024h,04ch,028h,04ch,028h,04ch,02dh,04ch,02dh,04ch,032h,04ch,035h,04ch	; 4d0b  .L$L(L(L-L-L2L5L
	defb 035h,04ch,038h,04ch,038h,04ch,03bh,04ch,040h,04ch,040h,04ch,040h,04ch,040h,04ch	; 4d1b  5L8L8L.L@L@L@L@L
	defb 046h,04ch,04bh,04ch,04bh,04ch,04bh,04ch,04bh,04ch,051h,04ch,056h,04ch,056h,04ch	; 4d2b  FLKLKLKLKLQLVLVL
	defb 05bh,04ch,05bh,04ch,060h,04ch,064h,04ch,064h,04ch,069h,04ch,069h,04ch,06eh,04ch	; 4d3b  [L[L`LdLdLiLiLnL
	defb 071h,04ch,071h,04ch,074h,04ch,074h,04ch,077h,04ch,07ch,04ch,07ch,04ch,07ch,04ch	; 4d4b  qLqLtLtLwL|L|L|L
	defb 07ch,04ch,082h,04ch,087h,04ch,087h,04ch,087h,04ch,087h,04ch,08dh,04ch,092h,04ch	; 4d5b  |L.L.L.L.L.L.L.L
	defb 092h,04ch,097h,04ch,097h,04ch,09ch,04ch,0a0h,04ch,0a0h,04ch,0a5h,04ch,0a5h,04ch	; 4d6b  .L.L.L.L.L.L.L.L
	defb 0aah,04ch,0adh,04ch,0adh,04ch,0b0h,04ch,0b0h,04ch,0b3h,04ch,0b8h,04ch,0b8h,04ch	; 4d7b  .L.L.L.L.L.L.L.L
	defb 0b8h,04ch,0b8h,04ch,0beh,04ch,0c3h,04ch,0c3h,04ch,0c3h,04ch,0c3h,04ch,0c9h,04ch	; 4d8b  .L.L.L.L.L.L.L.L
	defb 0ceh,04ch,0ceh,04ch,0d3h,04ch,0d3h,04ch,0d8h,04ch,0dch,04ch,0dch,04ch,0e1h,04ch	; 4d9b  .L.L.L.L.L.L.L.L
	defb 0e1h,04ch,0e6h,04ch,0e9h,04ch,0e9h,04ch,0ech,04ch,0ech,04ch,027h,089h,08bh,08dh	; 4dab  .L.L.L.L.L.L'...
	defb 08eh,08fh,090h,091h,027h,092h,094h,096h,097h,098h,099h,09ah,025h,09bh,09dh,09fh	; 4dbb  ....'.......%...
	defb 09fh,0a0h,026h,0a1h,0a3h,0a5h,0a6h,0a7h,0a8h,025h,0a9h,0abh,0adh,0adh,0aeh,025h	; 4dcb  ..&......%.....%
	defb 0afh,0b1h,0b3h,0b4h,0b5h,025h,0b6h,0b8h,0bah,0bbh,0bch,024h,0bdh,0ffh,0bfh,0c0h	; 4ddb  .....%.....$....
	defb 025h,0c1h,0c3h,0c5h,0c6h,0c7h,025h,0c8h,0c3h,0cah,0cah,0c7h,024h,0cbh,0cch,0cdh	; 4deb  %.....%.....$...
	defb 0ceh,024h,0cfh,0cch,0cdh,0d0h,024h,0d1h,0cch,0d2h,0d0h,027h,0d3h,0d5h,0d7h,0d8h	; 4dfb  .$....$....'....
	defb 0d9h,0dah,0dbh,027h,0dch,0deh,0e0h,0e1h,0e2h,0e3h,0e4h,024h,0e5h,0e7h,0e9h,0eah	; 4e0b  ...'.......$....
	defb 026h,0ebh,0edh,0efh,0f0h,0f1h,0f2h,024h,0f3h,0f5h,0f7h,0f7h,024h,0f8h,0fah,0fch	; 4e1b  &......$....$...
	defb 0fdh,064h,000h,002h,004h,005h,063h,006h,0ffh,008h,064h,009h,00bh,00dh,00eh,064h	; 4e2b  .d....c...d....d
	defb 00fh,00bh,011h,00eh,064h,012h,013h,014h,015h,064h,016h,013h,014h,017h,064h,018h	; 4e3b  ....d....d....d.
	defb 013h,019h,017h,067h,05bh,05dh,05fh,060h,061h,062h,063h,067h,064h,066h,068h,069h	; 4e4b  ...g[]_`abcgdfhi
	defb 06ah,06bh,06ch,065h,06dh,06fh,071h,071h,072h,066h,073h,075h,077h,078h,079h,07ah	; 4e5b  jklemoqqrfsuwxyz
	defb 064h,07bh,07dh,07fh,07fh,065h,080h,082h,084h,085h,086h,065h,087h,089h,08bh,08ch	; 4e6b  d{}..e.....e....
	defb 08dh,064h,08eh,0ffh,090h,091h,064h,092h,094h,096h,097h,065h,098h,09ah,09ch,09dh	; 4e7b  .d....d....e....
	defb 09eh,064h,012h,013h,09fh,0a0h,064h,016h,013h,09fh,0a1h,064h,018h,013h,0a2h,0a1h	; 4e8b  .d....d....d....
	defb 067h,01ah,01ch,01eh,01fh,020h,021h,022h,067h,023h,025h,027h,028h,029h,02ah,02bh	; 4e9b  g.... !"g#%'()*+
	defb 064h,02ch,02eh,030h,031h,066h,032h,034h,036h,037h,038h,039h,064h,03ah,03ch,03eh	; 4eab  d,.01f246789d:<>
	defb 03eh,064h,03fh,041h,043h,044h,064h,045h,047h,049h,04ah,063h,04bh,0ffh,04dh,064h	; 4ebb  >d?ACDdEGIJcK.Md
	defb 04eh,050h,052h,053h,064h,054h,050h,056h,053h,064h,012h,013h,057h,058h,064h,016h	; 4ecb  NPRSdTPVSd..WXd.
	defb 013h,057h,059h,064h,018h,013h,05ah,059h,0b7h,04dh,0bfh,04dh,0bfh,04dh,0bfh,04dh	; 4edb  .WYd..ZY.M.M.M.M
	defb 0bfh,04dh,0c7h,04dh,0cdh,04dh,0cdh,04dh,0cdh,04dh,0cdh,04dh,0d4h,04dh,0dah,04dh	; 4eeb  .M.M.M.M.M.M.M.M
	defb 0dah,04dh,0e0h,04dh,0e0h,04dh,0e6h,04dh,0ebh,04dh,0ebh,04dh,0f1h,04dh,0f1h,04dh	; 4efb  .M.M.M.M.M.M.M.M
	defb 0f7h,04dh,0fch,04dh,0fch,04dh,001h,04eh,001h,04eh,006h,04eh,00eh,04eh,00eh,04eh	; 4f0b  .M.M.M.N.N.N.N.N
	defb 00eh,04eh,00eh,04eh,016h,04eh,01bh,04eh,01bh,04eh,01bh,04eh,01bh,04eh,022h,04eh	; 4f1b  .N.N.N.N.N.N.N"N
	defb 027h,04eh,027h,04eh,02ch,04eh,02ch,04eh,031h,04eh,035h,04eh,035h,04eh,03ah,04eh	; 4f2b  'N'N,N,N1N5N5N:N
	defb 03ah,04eh,03fh,04eh,044h,04eh,044h,04eh,049h,04eh,049h,04eh,04eh,04eh,056h,04eh	; 4f3b  :N?NDNDNININNNVN
	defb 056h,04eh,056h,04eh,056h,04eh,05eh,04eh,064h,04eh,064h,04eh,064h,04eh,064h,04eh	; 4f4b  VNVNVN^NdNdNdNdN
	defb 06bh,04eh,070h,04eh,070h,04eh,076h,04eh,076h,04eh,07ch,04eh,081h,04eh,081h,04eh	; 4f5b  kNpNpNvNvN|N.N.N
	defb 086h,04eh,086h,04eh,08ch,04eh,091h,04eh,091h,04eh,096h,04eh,096h,04eh,09bh,04eh	; 4f6b  .N.N.N.N.N.N.N.N
	defb 0a3h,04eh,0a3h,04eh,0a3h,04eh,0a3h,04eh,0abh,04eh,0b0h,04eh,0b0h,04eh,0b0h,04eh	; 4f7b  .N.N.N.N.N.N.N.N
	defb 0b0h,04eh,0b7h,04eh,0bch,04eh,0bch,04eh,0c1h,04eh,0c1h,04eh,0c6h,04eh,0cah,04eh	; 4f8b  .N.N.N.N.N.N.N.N
	defb 0cah,04eh,0cfh,04eh,0cfh,04eh,0d4h,04eh,0d9h,04eh,0d9h,04eh,0deh,04eh,0deh,04eh	; 4f9b  .N.N.N.N.N.N.N.N
	defb 004h,0f0h,0ech,0f0h,004h,0efh,0f5h,0eeh,0fbh,005h,0f1h,0e9h,0f0h,008h,0eeh,0f1h	; 4fab  ................
	defb 0eeh,001h,0efh,0f8h,005h,0f1h,007h,0f0h,0e8h,0eeh,0ffh,0eeh,0efh,0efh,0f8h,004h	; 4fbb  ................
	defb 0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,000h,005h,0f1h,0edh,0f1h,005h,0f0h,0f0h,0f0h	; 4fcb  ................
	defb 000h,0f0h,0f8h,005h,0f1h,003h,0f1h,0ebh,0f0h,000h,0f0h,0f0h,0f0h,0f8h,004h,0f1h	; 4fdb  ................
	defb 0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h	; 4feb  ................
	defb 004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h	; 4ffb  ................
	defb 0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,003h,0f1h,0f8h,0f1h,0f8h	; 500b  ................
	defb 0f1h,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h	; 501b  ................
	defb 0f1h,000h,0f1h,0f0h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h	; 502b  ................
	defb 0f1h,0f0h,0f1h,000h,0f1h,0f0h,002h,0f1h,0f8h,0f1h,0f8h,007h,0efh,0ech,0efh,004h	; 503b  ................
	defb 0f0h,0ech,0f0h,004h,0eeh,0f8h,0e7h,0f8h,0f7h,0f8h,007h,0f1h,0e9h,0efh,008h,0f1h	; 504b  ................
	defb 0e9h,0f0h,008h,0eeh,0f8h,0e9h,0f8h,0f9h,0f8h,007h,0f1h,007h,0efh,0e8h,0f1h,007h	; 505b  ................
	defb 0f0h,0e8h,0eeh,0f8h,0e9h,0f8h,0f9h,0f8h,005h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h	; 506b  ................
	defb 000h,0efh,0f8h,006h,0f1h,0edh,0f1h,008h,0f1h,0edh,0f1h,008h,0eeh,0f8h,0efh,0f8h	; 507b  ................
	defb 006h,0f1h,003h,0f1h,0e8h,0f1h,003h,0f1h,0e8h,0eeh,0f8h,0efh,0f8h,005h,0f0h,0f0h	; 508b  ................
	defb 0f0h,000h,0f0h,0f0h,0f0h,000h,0f0h,0f8h,005h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h	; 509b  ................
	defb 000h,0f1h,0f9h,005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,0f7h,005h,0f1h	; 50ab  ................
	defb 0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0fah,005h,0f1h,000h,0f1h,0f0h,0f1h,000h	; 50bb  ................
	defb 0f1h,0f0h,0f1h,0f6h,004h,0f0h,0f8h,000h,000h,0f0h,0f8h,0f0h,0f8h,005h,0f1h,0f0h	; 50cb  ................
	defb 0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f8h,005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h	; 50db  ................
	defb 0f0h,0f1h,0f8h,005h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f8h,005h,0f1h	; 50eb  ................
	defb 000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,0f8h,004h,0f1h,0f8h,0f1h,0f8h,0f1h,0f8h	; 50fb  ................
	defb 0f1h,0f8h,007h,0efh,0ech,0efh,004h,0f0h,0ech,0f0h,004h,0edh,0f8h,0e9h,0f8h,0f9h	; 510b  ................
	defb 0f8h,007h,0f0h,0e9h,0efh,008h,0f1h,0e9h,0f0h,008h,0eeh,0f8h,0e1h,0f8h,0f0h,0f8h	; 511b  ................
	defb 007h,0f0h,007h,0efh,0e8h,0f1h,007h,0f0h,0e8h,0eeh,0f8h,0e1h,0f8h,0f0h,0f8h,004h	; 512b  ................
	defb 0efh,0f0h,0efh,000h,0f0h,0f0h,0f0h,000h,006h,0f1h,0edh,0f1h,008h,0f1h,0edh,0f1h	; 513b  ................
	defb 008h,0eeh,0f8h,0efh,0f8h,006h,0f1h,003h,0f1h,0e8h,0f1h,003h,0f1h,0e8h,0eeh,0f8h	; 514b  ................
	defb 0efh,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,0eeh,0f1h,0feh	; 515b  ................
	defb 0f1h,0eeh,0f1h,0feh,004h,0f1h,002h,0f1h,0f2h,0f1h,002h,0f1h,0f2h,004h,0f1h,0f0h	; 516b  ................
	defb 0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,003h	; 517b  ................
	defb 0f1h,0f8h,000h,000h,0f1h,0f8h,004h,0f1h,0efh,0f1h,0ffh,0f1h,0efh,0f1h,0ffh,004h	; 518b  ................
	defb 0f1h,001h,0f1h,0f1h,0f1h,001h,0f1h,0f1h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h	; 519b  ................
	defb 000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,007h,0efh,0ech,0efh,004h,0f0h	; 51ab  ................
	defb 0ech,0f0h,004h,0ebh,0f8h,0e9h,0f8h,0f9h,0f8h,007h,0f0h,0e9h,0efh,008h,0f1h,0e9h	; 51bb  ................
	defb 0f0h,008h,0ech,0f8h,0e9h,0f8h,0f9h,0f8h,007h,0f0h,007h,0efh,0e8h,0f1h,007h,0f0h	; 51cb  ................
	defb 0e8h,0ech,0f8h,0e9h,0f8h,0f9h,0f8h,005h,0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,000h	; 51db  ................
	defb 0efh,0f8h,006h,0f1h,0edh,0f1h,008h,0f1h,0edh,0f1h,008h,0eeh,0f8h,0efh,0f8h,006h	; 51eb  ................
	defb 0f1h,003h,0f1h,0e8h,0f1h,003h,0f1h,0e8h,0eeh,0f8h,0efh,0f8h,004h,0f1h,0f0h,0f1h	; 51fb  ................
	defb 000h,0f1h,0f0h,0f1h,000h,005h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f8h	; 520b  ................
	defb 005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,0f8h,005h,0f1h,0f0h,0f1h,000h	; 521b  ................
	defb 0f1h,0f0h,0f1h,000h,0f1h,0f7h,005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h	; 522b  ................
	defb 0f9h,004h,0f0h,0f8h,0f1h,0f0h,0f0h,0f8h,0f0h,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h	; 523b  ................
	defb 0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,005h,0f1h,0f0h,0f1h	; 524b  ................
	defb 000h,0f1h,0f0h,0f1h,000h,0f1h,0f8h,005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h	; 525b  ................
	defb 0f1h,0f8h,0abh,04fh,0b4h,04fh,0bfh,04fh,0b4h,04fh,0bfh,04fh,0cah,04fh,0d3h,04fh	; 526b  ...O.O.O.O.O.O.O
	defb 0deh,04fh,0d3h,04fh,0deh,04fh,0e9h,04fh,0f2h,04fh,0fbh,04fh,004h,050h,00dh,050h	; 527b  .O.O.O.O.O.O.P.P
	defb 016h,050h,01dh,050h,026h,050h,02fh,050h,038h,050h,041h,050h,041h,050h,041h,050h	; 528b  .P.P&P/P8PAPAPAP
	defb 041h,050h,041h,050h,046h,050h,055h,050h,064h,050h,055h,050h,064h,050h,073h,050h	; 529b  APAPFPUPdPUPdPsP
	defb 07eh,050h,08bh,050h,07eh,050h,08bh,050h,098h,050h,0a3h,050h,0aeh,050h,0b9h,050h	; 52ab  ~P.P~P.P.P.P.P.P
	defb 0c4h,050h,0cfh,050h,0d8h,050h,0e3h,050h,0eeh,050h,0f9h,050h,004h,051h,004h,051h	; 52bb  .P.P.P.P.P.P.Q.Q
	defb 004h,051h,004h,051h,004h,051h,00dh,051h,01ch,051h,02bh,051h,01ch,051h,02bh,051h	; 52cb  .Q.Q.Q.Q.Q+Q.Q+Q
	defb 03ah,051h,043h,051h,050h,051h,043h,051h,050h,051h,05dh,051h,066h,051h,06fh,051h	; 52db  :QCQPQCQPQ]QfQoQ
	defb 078h,051h,081h,051h,08ah,051h,091h,051h,09ah,051h,0a3h,051h,0ach,051h,004h,051h	; 52eb  xQ.Q.Q.Q.Q.Q.Q.Q
	defb 004h,051h,004h,051h,004h,051h,004h,051h,0b5h,051h,0c4h,051h,0d3h,051h,0c4h,051h	; 52fb  .Q.Q.Q.Q.Q.Q.Q.Q
	defb 0d3h,051h,0e2h,051h,0edh,051h,0fah,051h,0edh,051h,0fah,051h,007h,052h,010h,052h	; 530b  .Q.Q.Q.Q.Q.Q.R.R
	defb 01bh,052h,026h,052h,031h,052h,03ch,052h,045h,052h,04eh,052h,057h,052h,062h,052h	; 531b  .R&R1R<RERNRWRbR
	defb 004h,051h,004h,051h,004h,051h,004h,051h,004h,051h,000h,004h,008h,00dh,011h,016h	; 532b  .Q.Q.Q.Q.Q......
	defb 01ah,01fh,023h,028h,02ch,030h,035h,039h,03dh,042h,046h,04ah,04fh,053h,057h,05bh	; 533b  ..#(,059=BFJOSW[
	defb 05fh,064h,068h,06ch,070h,074h,078h,07ch,080h,083h,087h,08bh,08fh,092h,096h,09ah	; 534b  _dhlptx|........
	defb 09dh,0a1h,0a4h,0a7h,0abh,0aeh,0b1h,0b5h,0b8h,0bbh,0beh,0c1h,0c4h,0c6h,0c9h,0cch	; 535b  ................
	defb 0cfh,0d1h,0d4h,0d6h,0d9h,0dbh,0ddh,0dfh,0e2h,0e4h,0e6h,0e8h,0e9h,0ebh,0edh,0eeh	; 536b  ................
	defb 0f0h,0f2h,0f3h,0f4h,0f6h,0f7h,0f8h,0f9h,0fah,0fbh,0fch,0fch,0fdh,0feh,0feh,0ffh	; 537b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,002h,004h,006h,008h,00ah,00ch,00eh,010h,012h,014h,016h	; 538b  ................
	defb 018h,01ah,01ch,01eh,020h,024h,028h,03ch,040h,044h,048h,04ch,050h,054h,058h,05ch	; 539b  .... $(<@DHLPTX\
	defb 060h,064h,068h,06ch,070h,075h,07ah,07fh,084h,089h,08eh,093h,098h,09dh,0a2h,0a7h	; 53ab  `dhlpuz.........
	defb 0ach,0b0h,0b4h,0b8h,0bch,0c0h,0c4h,0c8h,0cch,0d0h,0d4h,0d8h,0dch,0e0h,0e4h,0e8h	; 53bb  ................
	defb 0ech,0f0h,0f4h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,014h,018h,01ch	; 53cb  ................
	defb 020h,020h,020h,024h,024h,024h,028h,02ch,02ch,028h,028h,02ch,02ch,030h,030h,034h	; 53db     $$$(,,((,,004
	defb 038h,038h,03ch,03ch,03ch,040h,044h,044h,048h,048h,04ch,04ch,050h,050h,030h,034h	; 53eb  88<<<@DDHHLLPP04
	defb 034h,038h,03ch,03ch,040h,044h,044h,048h,048h,04ch,050h,050h,054h,054h,054h,054h	; 53fb  48<<@DDHHLPPTTTT
	defb 058h,05ch,05ch,060h,064h,064h,068h,068h,06ch,070h,070h,074h,074h,078h,07ch,07ch	; 540b  X\\`ddhhlppttx||
	defb 080h,04ch,050h,050h,050h,054h,058h,058h,058h,05ch,05ch,060h,060h,064h,064h,064h	; 541b  .LPPPTXXX\\``ddd
	defb 068h,068h,06ch,070h,070h,074h,074h,078h,078h,078h,07ch,07ch,080h,080h,084h,084h	; 542b  hhlppttxxx||....
	defb 088h,088h,08ch,08ch,090h,090h,003h,005h,007h,009h,00bh,00dh,00fh,011h,013h,015h	; 543b  ................
	defb 017h,019h,01bh,01dh,01fh,021h,023h,025h,027h,029h,02bh,02dh,02fh,031h,033h,037h	; 544b  .....!#%')+-/137
	defb 039h,03bh,03dh,03fh,041h,043h,045h,047h,049h,04bh,04dh,04fh,051h,053h,055h,057h	; 545b  9.=?ACEGIKMOQSUW
	defb 059h,05bh,05dh,05fh,061h,063h,065h,067h,069h,06bh,06dh,06fh,071h,073h,075h,077h	; 546b  Y[]_acegikmoqsuw
	defb 079h,07bh,07dh,07fh,081h,083h,083h,083h,083h,000h,000h,001h,002h,002h,003h,004h	; 547b  y{}.............
	defb 004h,005h,005h,006h,007h,007h,008h,009h,009h,00ah,00ah,00bh,00ch,00dh,00dh,00dh	; 548b  ................
	defb 00eh,00fh,00fh,010h,010h,011h,012h,012h,013h,013h,014h,015h,015h,016h,017h,017h	; 549b  ................
	defb 018h,019h,019h,01ah,01bh,01ch,01dh,01dh,01dh,01fh,01fh,020h,020h,021h,022h,022h	; 54ab  ...........  !""
	defb 022h,023h,023h,024h,025h,025h,026h,027h,027h,000h,001h,0e0h,000h,0c0h,000h,070h	; 54bb  "##$%%&''......p
	defb 000h,080h,000h,080h,000h,080h,000h,060h,000h,080h,0ffh,080h,0ffh,080h,0ffh,080h	; 54cb  .......`........
	defb 0ffh,080h,0ffh,000h,0feh,000h,0feh,000h,0feh,0fch,055h,002h,056h,002h,056h,002h	; 54db  ..........U.V.V.
	defb 056h,002h,056h,008h,056h,00eh,056h,00eh,056h,00eh,056h,00eh,056h,014h,056h,01ah	; 54eb  V.V.V.V.V.V.V.V.
	defb 056h,01ah,056h,020h,056h,020h,056h,026h,056h,02ch,056h,02ch,056h,032h,056h,032h	; 54fb  V.V V V&V,V,V2V2
	defb 056h,038h,056h,03eh,056h,03eh,056h,03eh,056h,03eh,056h,044h,056h,04ah,056h,04ah	; 550b  V8V>V>V>V>VDVJVJ
	defb 056h,04ah,056h,04ah,056h,050h,056h,056h,056h,056h,056h,05ch,056h,05ch,056h,062h	; 551b  VJVJVPVVVVV\V\Vb
	defb 056h,068h,056h,068h,056h,06eh,056h,06eh,056h,074h,056h,07ah,056h,07ah,056h,07ah	; 552b  VhVhVnVnVtVzVzVz
	defb 056h,07ah,056h,080h,056h,086h,056h,086h,056h,086h,056h,086h,056h,08ch,056h,092h	; 553b  VzV.V.V.V.V.V.V.
	defb 056h,092h,056h,098h,056h,098h,056h,09eh,056h,0a4h,056h,0a4h,056h,0aah,056h,0aah	; 554b  V.V.V.V.V.V.V.V.
	defb 056h,0b0h,056h,0b6h,056h,0b6h,056h,0b6h,056h,0b6h,056h,0bch,056h,0c2h,056h,0c2h	; 555b  V.V.V.V.V.V.V.V.
	defb 056h,0c2h,056h,0c2h,056h,0c8h,056h,0ceh,056h,0ceh,056h,0d4h,056h,0d4h,056h,0dah	; 556b  V.V.V.V.V.V.V.V.
	defb 056h,0e0h,056h,0e0h,056h,0e6h,056h,0e6h,056h,0ech,056h,0f2h,056h,0f2h,056h,0f2h	; 557b  V.V.V.V.V.V.V.V.
	defb 056h,0f2h,056h,0f8h,056h,0feh,056h,0feh,056h,0feh,056h,0feh,056h,004h,057h,00ah	; 558b  V.V.V.V.V.V.V.W.
	defb 057h,00ah,057h,010h,057h,010h,057h,016h,057h,01ch,057h,01ch,057h,022h,057h,022h	; 559b  W.W.W.W.W.W.W"W"
	defb 057h,028h,057h,02eh,057h,02eh,057h,02eh,057h,02eh,057h,034h,057h,03ah,057h,03ah	; 55ab  W(W.W.W.W.W4W:W:
	defb 057h,03ah,057h,03ah,057h,040h,057h,046h,057h,046h,057h,04ch,057h,04ch,057h,052h	; 55bb  W:W:W@WFWFWLWLWR
	defb 057h,058h,057h,058h,057h,05eh,057h,05eh,057h,064h,057h,06ah,057h,06ah,057h,06ah	; 55cb  WXWXW^W^WdWjWjWj
	defb 057h,06ah,057h,070h,057h,076h,057h,076h,057h,076h,057h,076h,057h,07ch,057h,082h	; 55db  WjWpWvWvWvWvW|W.
	defb 057h,082h,057h,088h,057h,088h,057h,08eh,057h,094h,057h,094h,057h,09ah,057h,09ah	; 55eb  W.W.W.W.W.W.W.W.
	defb 057h,022h,000h,001h,022h,000h,001h,022h,000h,088h,022h,000h,088h,022h,007h,009h	; 55fb  W"..".."..".."..
	defb 022h,008h,00ah,022h,000h,001h,022h,000h,001h,022h,00fh,011h,022h,010h,012h,022h	; 560b  ".."..".."..".."
	defb 014h,016h,022h,015h,017h,022h,01ah,016h,022h,01bh,017h,022h,01eh,0ffh,022h,01fh	; 561b  ..".."..".."..".
	defb 0ffh,022h,021h,023h,022h,022h,024h,022h,027h,023h,022h,028h,024h,022h,000h,001h	; 562b  ."!#""$"'#"($"..
	defb 022h,000h,001h,022h,000h,088h,022h,000h,088h,022h,035h,037h,022h,036h,038h,022h	; 563b  ".."..".."57"68"
	defb 000h,001h,022h,000h,001h,022h,03dh,03fh,022h,03eh,040h,022h,042h,044h,022h,043h	; 564b  ..".."=?">@"BD"C
	defb 045h,022h,048h,044h,022h,049h,045h,022h,04ch,0ffh,022h,04dh,0ffh,022h,04fh,051h	; 565b  E"HD"IE"L."M."OQ
	defb 022h,050h,052h,022h,055h,051h,022h,056h,052h,022h,000h,001h,022h,000h,001h,022h	; 566b  "PR"UQ"VR"..".."
	defb 000h,088h,022h,000h,088h,022h,060h,062h,022h,061h,063h,022h,000h,001h,022h,000h	; 567b  ..".."`b"ac"..".
	defb 001h,022h,068h,06ah,022h,069h,06bh,022h,06dh,06fh,022h,06eh,070h,022h,073h,06fh	; 568b  ."hj"ik"mo"np"so
	defb 022h,074h,070h,022h,077h,0ffh,022h,078h,0ffh,022h,07ah,07ch,022h,07bh,07dh,022h	; 569b  "tp"w."x."z|"{}"
	defb 080h,07ch,022h,081h,07dh,022h,089h,08bh,022h,08ah,08ch,022h,092h,094h,022h,093h	; 56ab  .|".}"..".."..".
	defb 095h,022h,09bh,09dh,022h,09ch,09eh,022h,0a1h,0a3h,022h,0a2h,0a4h,022h,0a9h,0abh	; 56bb  ."..".."..".."..
	defb 022h,0aah,0ach,022h,0afh,0b1h,022h,0b0h,0b2h,022h,0b6h,0b8h,022h,0b7h,0b9h,022h	; 56cb  ".."..".."..".."
	defb 0bdh,0ffh,022h,0beh,0ffh,022h,0c1h,0c3h,022h,0c2h,0c4h,022h,0c8h,0c3h,022h,0c9h	; 56db  ..".."..".."..".
	defb 0c4h,022h,0d3h,0d5h,022h,0d4h,0d6h,022h,0dch,0deh,022h,0ddh,0dfh,022h,0e5h,0e7h	; 56eb  ."..".."..".."..
	defb 022h,0e6h,0e8h,022h,0ebh,0edh,022h,0ech,0eeh,022h,0f3h,0f5h,022h,0f4h,0f6h,022h	; 56fb  ".."..".."..".."
	defb 0f8h,0fah,022h,0f9h,0fbh,062h,000h,002h,062h,001h,003h,062h,006h,0ffh,062h,007h	; 570b  .."..b..b..b..b.
	defb 0ffh,062h,009h,00bh,062h,00ah,00ch,062h,00fh,00bh,062h,010h,00ch,062h,05bh,05dh	; 571b  .b..b..b..b..b[]
	defb 062h,05ch,05eh,062h,064h,066h,062h,065h,067h,062h,06dh,06fh,062h,06eh,070h,062h	; 572b  b\^bdfbegbmobnpb
	defb 073h,075h,062h,074h,076h,062h,07bh,07dh,062h,07ch,07eh,062h,080h,082h,062h,081h	; 573b  subtvb{}b|~b..b.
	defb 083h,062h,087h,089h,062h,088h,08ah,062h,08eh,0ffh,062h,08fh,0ffh,062h,092h,094h	; 574b  .b..b..b..b..b..
	defb 062h,093h,095h,062h,098h,09ah,062h,099h,09bh,062h,01ah,01ch,062h,01bh,01dh,062h	; 575b  b..b..b..b..b..b
	defb 023h,025h,062h,024h,026h,062h,02ch,02eh,062h,02dh,02fh,062h,032h,034h,062h,033h	; 576b  #%b$&b,.b-/b24b3
	defb 035h,062h,03ah,03ch,062h,03bh,03dh,062h,03fh,041h,062h,040h,042h,062h,045h,047h	; 577b  5b:<b.=b?Ab@BbEG
	defb 062h,046h,048h,062h,04bh,0ffh,062h,04ch,0ffh,062h,04eh,050h,062h,04fh,051h,062h	; 578b  bFHbK.bL.bNPbOQb
	defb 054h,050h,062h,055h,051h,0a8h,057h,0bch,057h,0d0h,057h,0e4h,057h,0f8h,057h,0feh	; 579b  TPbUQ.W.W.W.W.W.
	defb 057h,0feh,057h,004h,058h,004h,058h,00ah,058h,010h,058h,016h,058h,01ch,058h,022h	; 57ab  W.W.X.X.X.X.X.X"
	defb 058h,028h,058h,02eh,058h,02eh,058h,034h,058h,034h,058h,03ah,058h,040h,058h,046h	; 57bb  X(X.X.X4X4X:X@XF
	defb 058h,04ch,058h,052h,058h,058h,058h,05eh,058h,05eh,058h,064h,058h,064h,058h,06ah	; 57cb  XLXRXXX^X^XdXdXj
	defb 058h,070h,058h,076h,058h,07ch,058h,082h,058h,088h,058h,08eh,058h,08eh,058h,094h	; 57db  XpXvX|X.X.X.X.X.
	defb 058h,094h,058h,09ah,058h,0a0h,058h,0a6h,058h,0ach,058h,0b2h,058h,0f2h,000h,002h	; 57eb  X.X.X.X.X.X.X...
	defb 0f2h,001h,003h,0f2h,009h,00bh,0f2h,00ah,00ch,0f2h,012h,014h,0f2h,013h,015h,0f2h	; 57fb  ................
	defb 02ah,02ch,0f2h,02bh,02dh,0f2h,030h,032h,0f2h,031h,033h,0f2h,036h,0ffh,0f2h,037h	; 580b  *,.+-.02.13.6..7
	defb 0ffh,0f2h,03ch,03eh,0f2h,03dh,03fh,0f2h,045h,047h,0f2h,046h,048h,0f2h,000h,002h	; 581b  ..<>.=?.EG.FH...
	defb 0f2h,001h,003h,0f2h,009h,00bh,0f2h,00ah,00ch,0f2h,012h,014h,0f2h,013h,015h,0f2h	; 582b  ................
	defb 02ah,02ch,0f2h,02bh,02dh,0f2h,030h,032h,0f2h,031h,033h,0f2h,035h,0ffh,0f2h,036h	; 583b  *,.+-.02.13.5..6
	defb 0ffh,0f2h,03ch,03eh,0f2h,03dh,03fh,0f2h,045h,047h,0f2h,046h,048h,0f2h,000h,002h	; 584b  ..<>.=?.EG.FH...
	defb 0f2h,001h,003h,0f2h,009h,00bh,0f2h,00ah,00ch,0f2h,012h,014h,0f2h,013h,015h,0f2h	; 585b  ................
	defb 029h,02bh,0f2h,02ah,02ch,0f2h,02fh,031h,0f2h,030h,032h,0f2h,034h,0ffh,0f2h,035h	; 586b  )+.*,./1.02.4..5
	defb 0ffh,0f2h,03ah,03ch,0f2h,03bh,03dh,0f2h,043h,045h,0f2h,044h,046h,0f2h,000h,002h	; 587b  ..:<..=.CE.DF...
	defb 0f2h,001h,003h,0f2h,009h,00bh,0f2h,00ah,00ch,0f2h,012h,014h,0f2h,013h,015h,0f2h	; 588b  ................
	defb 029h,02bh,0f2h,02ah,02ch,0f2h,02fh,031h,0f2h,030h,032h,0f2h,034h,0ffh,0f2h,035h	; 589b  )+.*,./1.02.4..5
	defb 0ffh,0f2h,03bh,03dh,0f2h,03ch,03eh,0f2h,044h,046h,0f2h,045h,047h	; 58ab  ...=.<>.DF.EG

; ======================================================================
; CODIGO 0x58b8..0x594c  (148 bytes)
; ======================================================================


L_58B8:
	ld a,(0c420h)		;58b8
	and a			;58bb
	ret nz			;58bc
	ld a,(0c412h)		;58bd
	and a			;58c0
	ret nz			;58c1
	ld a,(0c19ah)		;58c2
	cp 00fh		;58c5
	ret nc			;58c7
	xor a			;58c8
	ld (0d000h),a		;58c9
	ld de,(0c407h)		;58cc
	ld a,(0c575h)		;58d0
	and a			;58d3
	jr nz,L_58E0		;58d4
	ld hl,(0c573h)		;58d6
	ld a,(0c550h)		;58d9
	and a			;58dc
	call nz,L_58F6		;58dd
L_58E0:
	ld a,(0c5b5h)		;58e0
	and a			;58e3
	ret nz			;58e4
	ld a,001h		;58e5
	ld (0d000h),a		;58e7
	ld de,(0c407h)		;58ea
	ld hl,(0c5b3h)		;58ee
	ld a,(0c590h)		;58f1
	and a			;58f4
	ret z			;58f5
L_58F6:
	ld a,h			;58f6
	sub d			;58f7
	ld h,a			;58f8
	ld a,l			;58f9
	sub 008h		;58fa
	sub e			;58fc
	ld l,a			;58fd
	add a,008h		;58fe
	cp 011h		;5900
	ret nc			;5902
	ld a,h			;5903
	add a,01ch		;5904
	cp 039h		;5906
	ret nc			;5908
	ld a,(0c115h)		;5909
	cp 012h		;590c
	ld a,014h		;590e
	jr c,L_5914		;5910
	ld a,015h		;5912
L_5914:
	call 09003h		;5914   ; -> son2fm L_9003 o son2 L_9003
	ld a,h			;5917
	add a,004h		;5918
	cp 009h		;591a
	jr c,$+122		;591c
	ld a,l			;591e
	and a			;591f
	jr z,$+112		;5920
	ld a,l			;5922
	add a,a			;5923
	add a,a			;5924
	jr nc,L_5929		;5925
	neg		;5927
L_5929:
	ld c,a			;5929
	ld a,h			;592a
	and a			;592b
	jp p,L_5930		;592c
	neg		;592f
	rra			;5931
	rra			;5932
	rra			;5933
	and 01fh		;5934
	add a,c			;5936
	ld de,0594ch		;5937
	call 08070h		;593a   ; -> carg2 suma_de
	ld a,h			;593d
	and 007h		;593e
	inc a			;5940
	ld b,a			;5941
	ld a,(de)			;5942
L_5943:
	rlca			;5943
	djnz L_5943		;5944
	and 001h		;5946
	jr z,$+40		;5948
	jr $+54		;594a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x594c..0x5970  (36 bytes)
DATA_594C:
	defb 0ffh,0feh,000h,000h,0ffh,0feh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 594c  ................
	defb 0ffh,0ffh,0c0h,000h,0ffh,0ffh,0fch,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0f0h	; 595c  ................
	defb 0ffh,0ffh,0ffh,0fch	; 596c

; ======================================================================
; CODIGO 0x5970..0x5a4a  (218 bytes)
; ======================================================================


L_5970:
	ld a,h			;5970
	add a,a			;5971
	jr nc,L_597A		;5972
	ld a,l			;5974
	add a,a			;5975
	jr nc,L_59A0		;5976
	jr L_59B0		;5978
L_597A:
	ld a,l			;597a
	add a,a			;597b
	jr nc,L_599C		;597c
	jr L_59AC		;597e
L_5980:
	ld a,l			;5980
	add a,a			;5981
	jr nc,L_598A		;5982
	ld a,h			;5984
	add a,a			;5985
	jr nc,L_59C4		;5986
	jr L_59C8		;5988
L_598A:
	ld a,h			;598a
	add a,a			;598b
	jr nc,L_59B4		;598c
	jr L_59B8		;598e
L_5990:
	ld a,h			;5990
	add a,a			;5991
	jr nc,L_59A8		;5992
	jr L_59A4		;5994
L_5996:
	ld a,l			;5996
	add a,a			;5997
	jr nc,L_59BC		;5998
	jr L_59C0		;599a
L_599C:
	ld c,000h		;599c
	jr L_59CA		;599e
L_59A0:
	ld c,001h		;59a0
	jr L_59CA		;59a2
L_59A4:
	ld c,002h		;59a4
	jr L_59CA		;59a6
L_59A8:
	ld c,003h		;59a8
	jr L_59CA		;59aa
L_59AC:
	ld c,004h		;59ac
	jr L_59CA		;59ae
L_59B0:
	ld c,005h		;59b0
	jr L_59CA		;59b2
L_59B4:
	ld c,006h		;59b4
	jr L_59CA		;59b6
L_59B8:
	ld c,007h		;59b8
	jr L_59CA		;59ba
L_59BC:
	ld c,008h		;59bc
	jr L_59CA		;59be
L_59C0:
	ld c,009h		;59c0
	jr L_59CA		;59c2
L_59C4:
	ld c,00ah		;59c4
	jr L_59CA		;59c6
L_59C8:
	ld c,00bh		;59c8
L_59CA:
	push bc			;59ca
	call L_59D2		;59cb
	pop bc			;59ce
	jp L_5ACD		;59cf
L_59D2:
	ld a,(0d000h)		;59d2
	and a			;59d5
	ld de,0c582h		;59d6
	jr z,L_59DE		;59d9
	ld de,0c5c2h		;59db
L_59DE:
	ld a,c			;59de
	inc a			;59df
	ld (de),a			;59e0
	ld b,h			;59e1
	ld a,c			;59e2
	cp 002h		;59e3
	jp z,L_5A56		;59e5
	cp 003h		;59e8
	jp z,L_5A56		;59ea
	cp 008h		;59ed
	jp z,L_5A75		;59ef
	cp 009h		;59f2
	jp z,L_5A94		;59f4
	cp 00ah		;59f7
	call nc,L_5A94		;59f9
	ld a,c			;59fc
	ld hl,05a4ah		;59fd
	call 0806bh		;5a00   ; -> carg2 suma_hl
	ld a,(hl)			;5a03
	ld (0c418h),a		;5a04
	call L_5A5B		;5a07
	ld a,(0c047h)		;5a0a
	cp 003h		;5a0d
	jr c,L_5A17		;5a0f
	ld a,002h		;5a11
	ld (0c412h),a		;5a13
	ret			;5a16
L_5A17:
	ld a,(0c115h)		;5a17
	cp 020h		;5a1a
	jr c,L_5A20		;5a1c
	ld a,01fh		;5a1e
L_5A20:
	sub 020h		;5a20
	neg		;5a22
	rra			;5a24
	rra			;5a25
	and 007h		;5a26
	add a,001h		;5a28
	ld (0c416h),a		;5a2a
	sra a		;5a2d
	inc a			;5a2f
	ld (0c43fh),a		;5a30
	ld a,001h		;5a33
	ld (0c415h),a		;5a35
	ld a,001h		;5a38
	ld (0c412h),a		;5a3a
	ld a,01dh		;5a3d
	jp 09003h		;5a3f   ; -> son2fm L_9003 o son2 L_9003
L_5A42:
	ld a,l			;5a42
	cpl			;5a43
	ld l,a			;5a44
	ld a,h			;5a45
	cpl			;5a46
	ld h,a			;5a47
	inc hl			;5a48
	ret			;5a49

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5a4a..0x5a56  (12 bytes)
DATA_5A4A:
	defb 000h,001h,000h,000h,001h,000h,001h,000h,000h,000h,000h,001h	; 5a4a  ............

; ======================================================================
; CODIGO 0x5a56..0x5ab4  (94 bytes)
; ======================================================================


L_5A56:
	ld a,002h		;5a56
	ld (0c412h),a		;5a58
L_5A5B:
	ld a,006h		;5a5b
	ld (0c434h),a		;5a5d
	ld a,(0c115h)		;5a60
	ld l,a			;5a63
	ld h,000h		;5a64
	add hl,hl			;5a66
	add hl,hl			;5a67
	add hl,hl			;5a68
	add hl,hl			;5a69
	add hl,hl			;5a6a
	add hl,hl			;5a6b
	bit 7,b		;5a6c
	call z,L_5A42		;5a6e
	ld (0c413h),hl		;5a71
	ret			;5a74
L_5A75:
	ld a,(0c115h)		;5a75
	ld a,005h		;5a78
	ld (0c115h),a		;5a7a
	ld h,a			;5a7d
	ld a,(0c047h)		;5a7e
	cp 003h		;5a81
	jp nz,L_6764		;5a83
	ld a,h			;5a86
	cp 00bh		;5a87
	jp nc,L_6764		;5a89
	ld a,00bh		;5a8c
	ld (0c115h),a		;5a8e
	jp L_6764		;5a91
L_5A94:
	ld hl,(0c114h)		;5a94
	srl h		;5a97
	rr l		;5a99
	ld (0c114h),hl		;5a9b
	ld a,(0c047h)		;5a9e
	cp 003h		;5aa1
	jp nz,L_6764		;5aa3
	ld a,h			;5aa6
	cp 008h		;5aa7
	jp c,L_6764		;5aa9
	ld a,008h		;5aac
	ld (0c115h),a		;5aae
	jp L_6764		;5ab1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5ab4..0x5acd  (25 bytes)
DATA_5AB4:
	defb 03ah,004h,0c4h,0feh,080h,030h,006h,03eh,001h,006h,000h,018h,003h,0afh,006h,0ffh	; 5ab4  :....0.>........
	defb 032h,018h,0c4h,0cdh,05bh,05ah,0c3h,00ah,05ah	; 5ac4  2...[Z..Z

; ======================================================================
; CODIGO 0x5acd..0x5bdf  (274 bytes)
; ======================================================================


L_5ACD:
	ld a,c			;5acd
	cp 009h		;5ace
	jr nc,L_5AFE		;5ad0
	ld a,(0c412h)		;5ad2
	dec a			;5ad5
	ret nz			;5ad6
	ld a,r		;5ad7
	and 00fh		;5ad9
	cp 004h		;5adb
	jr c,L_5AEC		;5add
	cp 007h		;5adf
	jr c,L_5B2B		;5ae1
	cp 008h		;5ae3
	jr c,L_5B39		;5ae5
	cp 009h		;5ae7
	jr c,L_5B3E		;5ae9
	ret			;5aeb
L_5AEC:
	ld hl,0c13ch		;5aec
	ld a,(hl)			;5aef
	and a			;5af0
	ret nz			;5af1
	inc (hl)			;5af2
	ld a,(0c355h)		;5af3
	ld hl,022b3h		;5af6
	call L_5B1A		;5af9
	jr L_5B34		;5afc
L_5AFE:
	ld a,r		;5afe
	rra			;5b00
	ret c			;5b01
	ld hl,0c139h		;5b02
	ld a,(hl)			;5b05
	and a			;5b06
	ret nz			;5b07
	inc (hl)			;5b08
	ld hl,0c000h		;5b09
	ld (0c36ch),hl		;5b0c
	ld a,(0c357h)		;5b0f
	ld hl,022c3h		;5b12
	call L_5B1A		;5b15
	jr L_5B34		;5b18
L_5B1A:
	call 08062h		;5b1a   ; -> carg2 palabra_tabla
	ex de,hl			;5b1d
	ld b,e			;5b1e
	ld hl,(0c11fh)		;5b1f
	ld c,l			;5b22
	call L_6A92		;5b23
	ld l,c			;5b26
	ld (0c11fh),hl		;5b27
	ret			;5b2a
L_5B2B:
	ld hl,0c13bh		;5b2b
L_5B2E:
	ld a,(hl)			;5b2e
	inc a			;5b2f
	cp 004h		;5b30
	ret nc			;5b32
	ld (hl),a			;5b33
L_5B34:
	ld a,016h		;5b34
	jp 09003h		;5b36   ; -> son2fm L_9003 o son2 L_9003
L_5B39:
	ld hl,0c13dh		;5b39
	jr L_5B2E		;5b3c
L_5B3E:
	ld hl,0c13eh		;5b3e
	ld a,(hl)			;5b41
	cp 003h		;5b42
	ret c			;5b44
	dec (hl)			;5b45
	jr L_5B34		;5b46
L_5B48:
	ld a,(0c412h)		;5b48
	dec a			;5b4b
	ret m			;5b4c
	jp nz,L_5C01		;5b4d
	ld hl,0c434h		;5b50
	ld a,(hl)			;5b53
	and a			;5b54
	jr z,L_5B5B		;5b55
	dec (hl)			;5b57
	jp L_5C01		;5b58
L_5B5B:
	ld de,00030h		;5b5b
	call L_5C38		;5b5e
	call L_5BEF		;5b61
	call L_5BA9		;5b64
	call L_5B90		;5b67
	call L_5B7F		;5b6a
	ld a,(0c115h)		;5b6d
	and a			;5b70
	ret nz			;5b71
	ld a,(0c405h)		;5b72
	cp 005h		;5b75
	ret nc			;5b77
	xor a			;5b78
	ld (0c412h),a		;5b79
	jp L_6764		;5b7c
L_5B7F:
	ld hl,0c43fh		;5b7f
	dec (hl)			;5b82
	ret nz			;5b83
	ld a,(0c416h)		;5b84
	srl a		;5b87
	inc a			;5b89
	ld (hl),a			;5b8a
	ld a,01dh		;5b8b
	jp 09003h		;5b8d   ; -> son2fm L_9003 o son2 L_9003
L_5B90:
	ld hl,0c129h		;5b90
	ld de,0c135h		;5b93
	ld b,004h		;5b96
L_5B98:
	ld a,010h		;5b98
	add a,(hl)			;5b9a
	ld (hl),a			;5b9b
	inc hl			;5b9c
	ld a,000h		;5b9d
	adc a,(hl)			;5b9f
	ld (hl),a			;5ba0
	call c,L_5DB7		;5ba1
	inc hl			;5ba4
	inc de			;5ba5
	djnz L_5B98		;5ba6
	ret			;5ba8
L_5BA9:
	ld hl,0c415h		;5ba9
	dec (hl)			;5bac
	ret nz			;5bad
	ld de,0c416h		;5bae
	ld a,(de)			;5bb1
	ld (hl),a			;5bb2
	ld hl,0c43ah		;5bb3
	inc (hl)			;5bb6
	ld a,(hl)			;5bb7
	and 007h		;5bb8
	jr nz,L_5BC4		;5bba
	ld a,(de)			;5bbc
	inc a			;5bbd
	cp 008h		;5bbe
	jr nc,L_5BC3		;5bc0
	inc a			;5bc2
L_5BC3:
	ld (de),a			;5bc3
L_5BC4:
	ld hl,05bdfh		;5bc4
	ld a,(0c418h)		;5bc7
	and a			;5bca
	jr nz,L_5BD0		;5bcb
	ld hl,05be7h		;5bcd
L_5BD0:
	ld de,0c405h		;5bd0
	ld a,(de)			;5bd3
	cp 00ch		;5bd4
	jr c,L_5BD9		;5bd6
	xor a			;5bd8
L_5BD9:
	call 0806bh		;5bd9   ; -> carg2 suma_hl
	ld a,(hl)			;5bdc
	ld (de),a			;5bdd
	ret			;5bde

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5bdf..0x5bef  (16 bytes)
DATA_5BDF:
	defb 003h,003h,000h,005h,000h,006h,007h,004h,004h,000h,004h,000h,007h,003h,005h,006h	; 5bdf  ................

; ======================================================================
; CODIGO 0x5bef..0x5d60  (369 bytes)
; ======================================================================


L_5BEF:
	ld hl,(0c114h)		;5bef
	ld de,00080h		;5bf2
	and a			;5bf5
	sbc hl,de		;5bf6
	jr nc,L_5BFD		;5bf8
	ld hl,00000h		;5bfa
L_5BFD:
	ld (0c114h),hl		;5bfd
	ret			;5c00
L_5C01:
	call L_5C12		;5c01
	jr c,L_5C0D		;5c04
	ld de,00080h		;5c06
	call L_5C38		;5c09
	ret nc			;5c0c
L_5C0D:
	xor a			;5c0d
	ld (0c412h),a		;5c0e
	ret			;5c11
L_5C12:
	ld a,(0c007h)		;5c12
	ld c,a			;5c15
	ld a,(0c414h)		;5c16
	add a,a			;5c19
	jp c,L_5C28		;5c1a
	ld a,c			;5c1d
	and 004h		;5c1e
	jr nz,L_5C33		;5c20
	ld a,c			;5c22
	and 008h		;5c23
	ret z			;5c25
	scf			;5c26
	ret			;5c27
L_5C28:
	ld a,c			;5c28
	and 008h		;5c29
	jr nz,L_5C33		;5c2b
	ld a,c			;5c2d
	and 004h		;5c2e
	ret z			;5c30
	scf			;5c31
	ret			;5c32
L_5C33:
	xor a			;5c33
	ld (0c434h),a		;5c34
	ret			;5c37
L_5C38:
	ld hl,(0c413h)		;5c38
	ld a,h			;5c3b
	or l			;5c3c
	scf			;5c3d
	ret z			;5c3e
	bit 7,h		;5c3f
	jr z,L_5C60		;5c41
	add hl,de			;5c43
	jr c,L_5C58		;5c44
	ld (0c413h),hl		;5c46
	ld de,(0c403h)		;5c49
	add hl,de			;5c4d
	jr c,L_5C53		;5c4e
	ld hl,00000h		;5c50
L_5C53:
	ld (0c403h),hl		;5c53
	and a			;5c56
	ret			;5c57
L_5C58:
	ld hl,00000h		;5c58
	ld (0c413h),hl		;5c5b
	scf			;5c5e
	ret			;5c5f
L_5C60:
	and a			;5c60
	sbc hl,de		;5c61
	jr c,L_5C58		;5c63
	ld (0c413h),hl		;5c65
	ld de,(0c403h)		;5c68
	add hl,de			;5c6c
	jr nc,L_5C72		;5c6d
	ld hl,0ff00h		;5c6f
L_5C72:
	ld (0c403h),hl		;5c72
	and a			;5c75
	ret			;5c76
L_5C77:
	ld hl,(0c11fh)		;5c77
	ld a,(0c417h)		;5c7a
	and a			;5c7d
	jr z,L_5C9B		;5c7e
	ld c,a			;5c80
	ld hl,0c138h		;5c81
	and a			;5c84
	ret z			;5c85
	jp p,L_5C8A		;5c86
	dec l			;5c89
L_5C8A:
	ld a,(hl)			;5c8a
	dec a			;5c8b
	ret m			;5c8c
	ld hl,08005h		;5c8d
	jr z,L_5C9B		;5c90
	ld hl,08004h		;5c92
	dec a			;5c95
	jr z,L_5C9B		;5c96
	ld hl,08003h		;5c98
L_5C9B:
	ld a,(0c449h)		;5c9b
	cp 003h		;5c9e
	jr z,L_5CAD		;5ca0
	ld a,(0c352h)		;5ca2
	and a			;5ca5
	jr z,L_5CBA		;5ca6
	ld a,l			;5ca8
	sub 002h		;5ca9
	jr L_5CBA		;5cab
L_5CAD:
	ld c,001h		;5cad
	ld a,(0c352h)		;5caf
	and a			;5cb2
	jr nz,L_5CB7		;5cb3
	ld c,002h		;5cb5
L_5CB7:
	ld a,l			;5cb7
	sub c			;5cb8
	ld l,a			;5cb9
L_5CBA:
	ld (0c124h),hl		;5cba
	ret			;5cbd
L_5CBE:
	ld a,(0c11bh)		;5cbe
	ld h,a			;5cc1
	ld c,000h		;5cc2
	cp 003h		;5cc4
	jr c,L_5CDC		;5cc6
	ld c,001h		;5cc8
	cp 004h		;5cca
	jr c,L_5CDC		;5ccc
	ld c,002h		;5cce
	cp 005h		;5cd0
	jr c,L_5CDC		;5cd2
	ld c,004h		;5cd4
	cp 006h		;5cd6
	jr c,L_5CDC		;5cd8
	ld c,006h		;5cda
L_5CDC:
	ld a,(0c1a3h)		;5cdc
	add a,c			;5cdf
	ld e,a			;5ce0
	call L_5E37		;5ce1
	ld de,(0c419h)		;5ce4
	add hl,de			;5ce8
	ld (0c419h),hl		;5ce9
	ret nc			;5cec
	ld hl,0c41bh		;5ced
	ld a,(hl)			;5cf0
	and a			;5cf1
	ret z			;5cf2
	dec (hl)			;5cf3
	jp 01f3ch		;5cf4   ; -> carr3a L_1F3C
L_5CF7:
	xor a			;5cf7
	ld (0c199h),a		;5cf8
	ld a,(0c115h)		;5cfb
	cp 00dh		;5cfe
	ret c			;5d00
	ld c,000h		;5d01
	ld a,(0c136h)		;5d03
	and a			;5d06
	jr z,L_5D0A		;5d07
	inc c			;5d09
L_5D0A:
	ld a,(0c135h)		;5d0a
	and a			;5d0d
	jr z,L_5D12		;5d0e
	set 1,c		;5d10
L_5D12:
	ld a,c			;5d12
	and a			;5d13
	ret z			;5d14
	dec a			;5d15
	jr z,L_5D31		;5d16
	dec a			;5d18
	jr z,L_5D40		;5d19
	ld a,(0c008h)		;5d1b
	and 010h		;5d1e
	jr z,L_5D25		;5d20
	ld (0c199h),a		;5d22
L_5D25:
	ld a,r		;5d25
	ld hl,0c003h		;5d27
	add a,(hl)			;5d2a
	and 004h		;5d2b
	jr z,L_5D31		;5d2d
	jr L_5D40		;5d2f
L_5D31:
	ld a,(0c136h)		;5d31
	dec a			;5d34
	ret m			;5d35
	call L_5D4E		;5d36
	sbc hl,de		;5d39
	ret c			;5d3b
	ld (0c403h),hl		;5d3c
	ret			;5d3f
L_5D40:
	ld a,(0c135h)		;5d40
	dec a			;5d43
	ret m			;5d44
	call L_5D4E		;5d45
	add hl,de			;5d48
	ret c			;5d49
	ld (0c403h),hl		;5d4a
	ret			;5d4d
L_5D4E:
	ld hl,05d60h		;5d4e
	call 08062h		;5d51   ; -> carg2 palabra_tabla
	ld a,r		;5d54
	and 03fh		;5d56
	call 0806bh		;5d58   ; -> carg2 suma_hl
	ex de,hl			;5d5b
	ld hl,(0c403h)		;5d5c
	ret			;5d5f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5d60..0x5d66  (6 bytes)
DATA_5D60:
	defb 080h,001h,080h,002h,000h,004h	; 5d60

; ======================================================================
; CODIGO 0x5d66..0x5e43  (221 bytes)
; ======================================================================


L_5D66:
	ld a,(0c449h)		;5d66
	cp 003h		;5d69
	jr nz,L_5D72		;5d6b
	ld a,(0c003h)		;5d6d
	rra			;5d70
	ret c			;5d71
L_5D72:
	call L_5D93		;5d72
	call L_5DDC		;5d75
	call L_5D7C		;5d78
	ret			;5d7b
L_5D7C:
	ld a,(0c114h)		;5d7c
	cp 012h		;5d7f
	ret c			;5d81
	ld a,(0c003h)		;5d82
	and 00fh		;5d85
	ret nz			;5d87
	ld bc,00401h		;5d88
	ld hl,0c129h		;5d8b
	ld de,0c135h		;5d8e
	jr L_5DA8		;5d91
L_5D93:
	ld a,(0c114h)		;5d93
	cp 00ah		;5d96
	ret c			;5d98
	ld a,(0c008h)		;5d99
	and 020h		;5d9c
	ret z			;5d9e
	ld bc,00202h		;5d9f
	ld hl,0c12dh		;5da2
	ld de,0c137h		;5da5
L_5DA8:
	ld a,(hl)			;5da8
	add a,c			;5da9
	ld (hl),a			;5daa
	inc l			;5dab
	ld a,000h		;5dac
	adc a,(hl)			;5dae
	call c,L_5DB7		;5daf
	inc l			;5db2
	inc e			;5db3
	djnz L_5DA8		;5db4
	ret			;5db6
L_5DB7:
	ld a,(de)			;5db7
	cp 003h		;5db8
	ret nc			;5dba
	inc a			;5dbb
	ld (de),a			;5dbc
L_5DBD:
	ex de,hl			;5dbd
	push hl			;5dbe
	ld hl,02465h		;5dbf
	ld a,(0c353h)		;5dc2
	call 08062h		;5dc5   ; -> carg2 palabra_tabla
	ld a,h			;5dc8
	ld (de),a			;5dc9
	dec e			;5dca
	ld a,l			;5dcb
	ld (de),a			;5dcc
	inc e			;5dcd
	pop hl			;5dce
	ex de,hl			;5dcf
	ret			;5dd0
L_5DD1:
	ld hl,0c129h		;5dd1
	ld b,004h		;5dd4
L_5DD6:
	call L_5DBD		;5dd6
	djnz L_5DD6		;5dd9
	ret			;5ddb
L_5DDC:
	ld a,(0c417h)		;5ddc
	and a			;5ddf
	ret z			;5de0
	jp p,L_5DE6		;5de1
	neg		;5de4
L_5DE6:
	ld hl,05e43h		;5de6
	call 0806bh		;5de9   ; -> carg2 suma_hl
	ld e,(hl)			;5dec
	ld c,000h		;5ded
	ld a,(0c352h)		;5def
	and a			;5df2
	jr z,L_5DF7		;5df3
	ld c,008h		;5df5
L_5DF7:
	ld a,(0c115h)		;5df7
	add a,c			;5dfa
	ld hl,05e53h		;5dfb
	call 0806bh		;5dfe   ; -> carg2 suma_hl
	ld h,(hl)			;5e01
	call L_5E37		;5e02
	ld b,h			;5e05
	srl h		;5e06
	ld c,h			;5e08
	ld a,(0c417h)		;5e09
	add a,a			;5e0c
	jr c,L_5E12		;5e0d
	ld a,c			;5e0f
	ld c,b			;5e10
	ld b,a			;5e11
L_5E12:
	ld hl,0c12dh		;5e12
	ld de,0c137h		;5e15
	call L_5E25		;5e18
	srl b		;5e1b
	srl c		;5e1d
	ld hl,0c129h		;5e1f
	ld de,0c135h		;5e22
L_5E25:
	ld a,b			;5e25
	call L_5E2A		;5e26
	ld a,c			;5e29
L_5E2A:
	add a,(hl)			;5e2a
	ld (hl),a			;5e2b
	inc l			;5e2c
	ld a,000h		;5e2d
	adc a,(hl)			;5e2f
	ld (hl),a			;5e30
	call c,L_5DB7		;5e31
	inc l			;5e34
	inc e			;5e35
	ret			;5e36
L_5E37:
	ld b,008h		;5e37
	ld d,000h		;5e39
	ld l,d			;5e3b
L_5E3C:
	add hl,hl			;5e3c
	jr nc,L_5E40		;5e3d
	add hl,de			;5e3f
L_5E40:
	djnz L_5E3C		;5e40
	ret			;5e42

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5e43..0x5e8b  (72 bytes)
DATA_5E43:
	defb 008h,00ch,010h,018h,020h,038h,030h,038h,040h,050h,060h,070h,080h,090h,0a0h,0b0h	; 5e43  .... 808@P`p....
	defb 000h,000h,000h,001h,001h,002h,003h,004h,005h,006h,007h,009h,00ah,00bh,00dh,010h	; 5e53  ................
	defb 012h,014h,016h,019h,01bh,01eh,021h,024h,027h,02ah,02dh,031h,034h,038h,03ch,040h	; 5e63  ......!$'*-148<@
	defb 044h,048h,04ch,051h,055h,059h,05eh,064h,068h,06dh,072h,079h,07ch,082h,088h,090h	; 5e73  DHLQUY^dhmry|...
	defb 096h,09ch,0a4h,0a9h,0b0h,0b8h,0c0h,0c4h	; 5e83  ........

; ======================================================================
; CODIGO 0x5e8b..0x5fb6  (299 bytes)
; ======================================================================


L_5E8B:
	ld a,(0c420h)		;5e8b
	and a			;5e8e
	ret z			;5e8f
	call L_5ED0		;5e90
	jr c,L_5EA5		;5e93
	ld hl,0c19ch		;5e95
	ld a,(hl)			;5e98
	inc (hl)			;5e99
	cp 03ch		;5e9a
	jr z,L_5EA5		;5e9c
	and a			;5e9e
	ret nz			;5e9f
	ld a,01ch		;5ea0
	jp 09003h		;5ea2   ; -> son2fm L_9003 o son2 L_9003
L_5EA5:
	ld a,0e0h		;5ea5
	ld (0c402h),a		;5ea7
	ld a,00fh		;5eaa
	ld (0c19ah),a		;5eac
	ld a,(0c1e0h)		;5eaf
	cp 00fh		;5eb2
	ld a,000h		;5eb4
	jr nz,L_5EB9		;5eb6
	inc a			;5eb8
L_5EB9:
	ld (0c446h),a		;5eb9
	ld a,002h		;5ebc
	ld (0c420h),a		;5ebe
	ret			;5ec1
L_5EC2:
	ld a,(0c1e0h)		;5ec2
	cp 00eh		;5ec5
	jr nc,L_5ECB		;5ec7
	and a			;5ec9
	ret			;5eca
L_5ECB:
	call L_4420		;5ecb
	scf			;5ece
	ret			;5ecf
L_5ED0:
	ld hl,(0c111h)		;5ed0
	add hl,hl			;5ed3
	add hl,hl			;5ed4
	ld a,038h		;5ed5
	sub h			;5ed7
	ret c			;5ed8
	add a,a			;5ed9
	ld de,05fb7h		;5eda
	call 08070h		;5edd   ; -> carg2 suma_de
	ld a,(de)			;5ee0
	add a,040h		;5ee1
	ld (0c402h),a		;5ee3
	call L_5EEB		;5ee6
	xor a			;5ee9
	ret			;5eea
L_5EEB:
	ld a,(0c402h)		;5eeb
	call L_5EF6		;5eee
	ld a,b			;5ef1
	ld (0c405h),a		;5ef2
	ret			;5ef5
L_5EF6:
	cp 070h		;5ef6
	ret nc			;5ef8
	ld b,008h		;5ef9
	cp 060h		;5efb
	ret nc			;5efd
	ld b,009h		;5efe
	cp 054h		;5f00
	ret nc			;5f02
	ld b,00ah		;5f03
	cp 048h		;5f05
	ret nc			;5f07
	ld b,00bh		;5f08
	ret			;5f0a
L_5F0B:
	call L_5F1F		;5f0b
	call L_5F6A		;5f0e
	ld a,(0c425h)		;5f11
	cp 03bh		;5f14
	ret c			;5f16
	xor a			;5f17
	ld (0c423h),a		;5f18
	ld (0c425h),a		;5f1b
	ret			;5f1e
L_5F1F:
	ld a,(0c423h)		;5f1f
	and a			;5f22
	jr z,L_5F49		;5f23
	ld hl,(0c114h)		;5f25
	ld de,(0c426h)		;5f28
	add hl,de			;5f2c
	ld (0c426h),hl		;5f2d
	ld hl,0c428h		;5f30
	jr nc,L_5F36		;5f33
	inc (hl)			;5f35
L_5F36:
	ld hl,(0c427h)		;5f36
	add hl,hl			;5f39
	add hl,hl			;5f3a
	add hl,hl			;5f3b
	add hl,hl			;5f3c
	add hl,hl			;5f3d
	ld a,h			;5f3e
	cp 03bh		;5f3f
	jr c,L_5F45		;5f41
	ld a,03bh		;5f43
L_5F45:
	ld (0c425h),a		;5f45
	ret			;5f48
L_5F49:
	ld hl,(0c429h)		;5f49
	ld de,(0c112h)		;5f4c
	and a			;5f50
	sbc hl,de		;5f51
	ret nz			;5f53
	ld a,001h		;5f54
	ld (0c423h),a		;5f56
	xor a			;5f59
	ld (0c426h),a		;5f5a
	ld hl,(0c111h)		;5f5d
	ld h,000h		;5f60
	ld de,00048h		;5f62
	add hl,de			;5f65
	ld (0c427h),hl		;5f66
	ret			;5f69
L_5F6A:
	ld a,(0c425h)		;5f6a
	and a			;5f6d
	ret z			;5f6e
	ld hl,0c424h		;5f6f
	cp (hl)			;5f72
	ret z			;5f73
	ld c,(hl)			;5f74
	ld (hl),a			;5f75
	call L_5F83		;5f76
	ld a,(0c425h)		;5f79
	cp 03bh		;5f7c
	ret nc			;5f7e
	ld c,00bh		;5f7f
	jr L_5F88		;5f81
L_5F83:
	ld a,c			;5f83
	and a			;5f84
	ret z			;5f85
	ld c,006h		;5f86
L_5F88:
	dec a			;5f88
	ld hl,05fb6h		;5f89
	call 08062h		;5f8c   ; -> carg2 palabra_tabla
	ld b,l			;5f8f
	ld e,h			;5f90
	ld h,000h		;5f91
	ld d,h			;5f93
	ld hl,0602eh		;5f94
	add hl,de			;5f97
	push hl			;5f98
	pop ix		;5f99
	ld a,e			;5f9b
	add a,040h		;5f9c
	ld l,a			;5f9e
L_5F9F:
	push bc			;5f9f
	push hl			;5fa0
	ld h,(ix+000h)		;5fa1
	ld b,(ix+040h)		;5fa4
	push ix		;5fa7
	call 081c5h		;5fa9   ; -> carg2 raya_h
	pop ix		;5fac
	inc ix		;5fae
	pop hl			;5fb0
	inc l			;5fb1
	pop bc			;5fb2
	djnz L_5F9F		;5fb3
	ret			;5fb5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5fb6..0x60ae  (248 bytes)
DATA_5FB6:
	defb 001h,005h,001h,005h,001h,005h,001h,005h,001h,006h,001h,006h,001h,006h,001h,006h	; 5fb6  ................
	defb 001h,007h,001h,007h,001h,007h,001h,007h,001h,008h,001h,008h,001h,009h,001h,009h	; 5fc6  ................
	defb 001h,00ah,001h,00ah,001h,00bh,001h,00bh,001h,00ch,001h,00ch,001h,00dh,001h,00dh	; 5fd6  ................
	defb 001h,00eh,001h,00eh,001h,00fh,001h,00fh,001h,010h,001h,010h,001h,011h,001h,011h	; 5fe6  ................
	defb 001h,012h,001h,012h,001h,013h,001h,013h,002h,014h,002h,015h,002h,016h,002h,017h	; 5ff6  ................
	defb 002h,018h,002h,019h,002h,01ah,001h,01bh,003h,01ch,003h,01dh,003h,01eh,003h,01fh	; 6006  ................
	defb 003h,020h,003h,022h,003h,024h,003h,026h,004h,028h,004h,02ah,004h,02ch,004h,02eh	; 6016  . .".$.&.(.*.,..
	defb 004h,030h,004h,035h,004h,03ch,040h,001h,081h,07fh,07dh,07ch,07ah,079h,077h,076h	; 6026  .0.5.<@...}|zywv
	defb 074h,073h,071h,06fh,06eh,06ch,06bh,069h,068h,066h,065h,063h,062h,060h,05eh,05dh	; 6036  tsqonlkihfecb`^]
	defb 05bh,05ah,058h,057h,055h,054h,052h,051h,04fh,04dh,04ch,04ah,049h,047h,046h,044h	; 6046  [ZXWUTRQOMLJIGFD
	defb 043h,041h,040h,03eh,03ch,03bh,039h,038h,036h,035h,033h,032h,030h,02fh,02dh,02bh	; 6056  CA@><.9865320/-+
	defb 02ah,028h,027h,025h,024h,022h,021h,01fh,006h,008h,00bh,00eh,011h,014h,017h,01ah	; 6066  *('%$"!.........
	defb 01dh,020h,023h,026h,029h,02ch,02fh,032h,035h,038h,03bh,03eh,041h,044h,046h,049h	; 6076  . #&),/258.>ADFI
	defb 04ch,04fh,052h,055h,058h,05bh,05eh,061h,064h,067h,06ah,06dh,070h,073h,076h,079h	; 6086  LORUX[^adgjmpsvy
	defb 07ch,07fh,082h,084h,087h,08ah,08dh,090h,093h,096h,099h,09ch,09fh,0a2h,0a5h,0a8h	; 6096  |...............
	defb 0abh,0aeh,0b1h,0b4h,0b7h,0bah,0bdh,0c0h	; 60a6  ........

; ======================================================================
; CODIGO 0x60ae..0x6244  (406 bytes)
; ======================================================================


L_60AE:
	ld a,(0c550h)		;60ae
	call L_60E5		;60b1
	ld (0c051h),a		;60b4
	ld a,(0c590h)		;60b7
	call L_60E5		;60ba
	ld (0c052h),a		;60bd
	ld hl,(0c051h)		;60c0
	ld a,l			;60c3
	and a			;60c4
	jp p,L_60CA		;60c5
	neg		;60c8
L_60CA:
	ld l,a			;60ca
	ld a,h			;60cb
	and a			;60cc
	jp p,L_60D2		;60cd
	neg		;60d0
L_60D2:
	ld h,a			;60d2
	cp l			;60d3
	ld a,(0c052h)		;60d4
	jr c,L_60DC		;60d7
	ld a,(0c051h)		;60d9
L_60DC:
	ld hl,0c053h		;60dc
	ld c,(hl)			;60df
	ld (hl),a			;60e0
	sub c			;60e1
	inc l			;60e2
	ld (hl),a			;60e3
	ret			;60e4
L_60E5:
	and a			;60e5
	jr z,L_60F2		;60e6
	ld hl,(0c56fh)		;60e8
	add hl,hl			;60eb
	add hl,hl			;60ec
	add hl,hl			;60ed
	ld a,h			;60ee
	sub 004h		;60ef
	ret			;60f1
L_60F2:
	ld a,080h		;60f2
	ret			;60f4
L_60F5:
	ld a,(0c420h)		;60f5
	and a			;60f8
	jp nz,L_66D9		;60f9
	ld a,(0c02ch)		;60fc
	and a			;60ff
	jr z,L_6142		;6100
	ld hl,(0c11ah)		;6102
	ld (0c037h),hl		;6105
	call L_6362		;6108
	call L_5C77		;610b
	call L_5CF7		;610e
	call L_5CBE		;6111
	call L_6719		;6114
	call L_5B48		;6117
	call L_6802		;611a
	call L_6483		;611d
	call L_6537		;6120
	call L_63A4		;6123
	call L_6278		;6126
	call L_66D9		;6129
	call L_61E5		;612c
	call L_6254		;612f
	call L_6923		;6132
	call L_6216		;6135
	call L_5D66		;6138
	call L_679D		;613b
	call L_6182		;613e
	ret			;6141
L_6142:
	call L_66D9		;6142
	call L_614B		;6145
	jp L_679D		;6148
L_614B:
	ld hl,(0c11ah)		;614b
	ld de,00190h		;614e
	ld a,(0c059h)		;6151
	and a			;6154
	jr z,L_6162		;6155
	ld a,(0c003h)		;6157
	and 01fh		;615a
	cp 014h		;615c
	jr c,L_6169		;615e
	jr L_6177		;6160
L_6162:
	ld a,(0c008h)		;6162
	and 010h		;6165
	jr z,L_6177		;6167
L_6169:
	add hl,de			;6169
	ld de,032c8h		;616a
	call 017e3h		;616d   ; -> carr3a L_17E3
	ret nc			;6170
L_6171:
	ld (0c11ah),hl		;6171
	jp L_64E4		;6174
L_6177:
	sbc hl,de		;6177
	ld de,00320h		;6179
	call 017e3h		;617c   ; -> carr3a L_17E3
	ret c			;617f
	jr L_6171		;6180
L_6182:
	call L_61B2		;6182
	ld a,(0c055h)		;6185
	and a			;6188
	ret z			;6189
	ld hl,(0c114h)		;618a
	add hl,hl			;618d
	add hl,hl			;618e
	add hl,hl			;618f
	jr nc,L_6195		;6190
	ld hl,0ffffh		;6192
L_6195:
	add hl,hl			;6195
	jr nc,L_619B		;6196
	ld hl,0ffffh		;6198
L_619B:
	ld de,(0c438h)		;619b
	add hl,de			;619f
	ld (0c438h),hl		;61a0
	ret nc			;61a3
	ld a,(0c055h)		;61a4
	cp 003h		;61a7
	ld a,01ah		;61a9
	jr c,L_61AF		;61ab
	ld a,01bh		;61ad
L_61AF:
	jp 09003h		;61af   ; -> son2fm L_9003 o son2 L_9003
L_61B2:
	ld a,(0c351h)		;61b2
	and a			;61b5
	ret z			;61b6
	ld hl,0c43bh		;61b7
	ld a,(hl)			;61ba
	and a			;61bb
	jr nz,L_61D2		;61bc
	ld hl,(0c11ah)		;61be
	ld de,01770h		;61c1
	call 017e3h		;61c4   ; -> carr3a L_17E3
	ret c			;61c7
	ld a,001h		;61c8
	ld (0c43bh),a		;61ca
	ld a,017h		;61cd
	jp 09003h		;61cf   ; -> son2fm L_9003 o son2 L_9003
L_61D2:
	ld hl,(0c11ah)		;61d2
	ld de,009c4h		;61d5
	call 017e3h		;61d8   ; -> carr3a L_17E3
	ret nc			;61db
	xor a			;61dc
	ld (0c43bh),a		;61dd
	ld a,018h		;61e0
	jp 09003h		;61e2   ; -> son2fm L_9003 o son2 L_9003
L_61E5:
	ld hl,(0c11ah)		;61e5
	ld de,036b0h		;61e8
	call 017e3h		;61eb   ; -> carr3a L_17E3
	ret c			;61ee
	ld de,04650h		;61ef
	call 017e3h		;61f2   ; -> carr3a L_17E3
	jr nc,L_620F		;61f5
	ld a,(0c003h)		;61f7
	and 003h		;61fa
	ret nz			;61fc
	ld hl,0c133h		;61fd
	inc (hl)			;6200
	ret nz			;6201
	xor a			;6202
	ld (0c133h),a		;6203
	ld hl,0c13dh		;6206
	ld a,(hl)			;6209
	cp 003h		;620a
	ret nc			;620c
	inc (hl)			;620d
	ret			;620e
L_620F:
	ld hl,04650h		;620f
	ld (0c11ah),hl		;6212
	ret			;6215
L_6216:
	ld a,(0c412h)		;6216
	dec a			;6219
	ret z			;621a
	ld a,(0c40bh)		;621b
	ld hl,06244h		;621e
	call 0806bh		;6221   ; -> carg2 suma_hl
	ld a,(hl)			;6224
	ld (0c405h),a		;6225
	and a			;6228
	ret nz			;6229
	ld a,(0c196h)		;622a
	sub 002h		;622d
	cp 002h		;622f
	jr c,L_623E		;6231
	sub 003h		;6233
	cp 003h		;6235
	ret nc			;6237
	ld a,00dh		;6238
	ld (0c405h),a		;623a
	ret			;623d
L_623E:
	ld a,00ch		;623e
	ld (0c405h),a		;6240
	ret			;6243

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6244..0x6254  (16 bytes)
DATA_6244:
	defb 003h,003h,003h,001h,001h,001h,000h,000h,000h,000h,002h,002h,002h,004h,004h,004h	; 6244  ................

; ======================================================================
; CODIGO 0x6254..0x6443  (495 bytes)
; ======================================================================


L_6254:
	ld hl,0c410h		;6254
	ld a,(hl)			;6257
	and a			;6258
	ret z			;6259
	ld a,(0c008h)		;625a
	and 010h		;625d
	jr z,L_6269		;625f
	inc l			;6261
	dec (hl)			;6262
	ret nz			;6263
	ld (hl),003h		;6264
	dec l			;6266
	dec (hl)			;6267
	ret			;6268
L_6269:
	ld hl,(0c11ah)		;6269
	ld de,00320h		;626c
	call 017e3h		;626f   ; -> carr3a L_17E3
	ret z			;6272
	ld (0c11ah),de		;6273
	ret			;6277
L_6278:
	ld a,(0c412h)		;6278
	dec a			;627b
	ret z			;627c
	call L_633E		;627d
	ld a,c			;6280
	inc a			;6281
	srl a		;6282
	ld (0c055h),a		;6284
	ret z			;6287
	ld a,(0c115h)		;6288
	cp 00ah		;628b
	ret c			;628d
	ld a,c			;628e
	cp 003h		;628f
	ret c			;6291
	cp 005h		;6292
	jr nc,L_62EA		;6294
	call L_62B8		;6296
	call L_62F8		;6299
	ld de,00030h		;629c
L_629F:
	push de			;629f
	ld hl,(0c114h)		;62a0
	ld de,00300h		;62a3
	call 017e3h		;62a6   ; -> carr3a L_17E3
	pop de			;62a9
	ret c			;62aa
	sbc hl,de		;62ab
	jr nc,L_62B2		;62ad
	ld hl,00000h		;62af
L_62B2:
	ld (0c114h),hl		;62b2
	jp L_6764		;62b5
L_62B8:
	ld a,(0c115h)		;62b8
	cp 00fh		;62bb
	ret c			;62bd
	ld a,(0c404h)		;62be
	cp 080h		;62c1
	ld hl,0c129h		;62c3
	ld de,0c135h		;62c6
	jr nc,L_62CE		;62c9
	inc e			;62cb
	inc l			;62cc
	inc l			;62cd
L_62CE:
	ld b,002h		;62ce
	ld a,(0c355h)		;62d0
	add a,a			;62d3
	add a,006h		;62d4
	ld c,a			;62d6
L_62D7:
	ld a,c			;62d7
	add a,(hl)			;62d8
	ld (hl),a			;62d9
	inc l			;62da
	ld a,000h		;62db
	adc a,(hl)			;62dd
	ld (hl),a			;62de
	call c,L_5DB7		;62df
	inc l			;62e2
	inc l			;62e3
	inc l			;62e4
	inc e			;62e5
	inc e			;62e6
	djnz L_62D7		;62e7
	ret			;62e9
L_62EA:
	call L_6319		;62ea
	call L_6303		;62ed
	ld de,00050h		;62f0
	ld a,(0c115h)		;62f3
	jr L_629F		;62f6
L_62F8:
	ld a,(0c115h)		;62f8
	ld l,a			;62fb
	ld h,000h		;62fc
	add hl,hl			;62fe
	add hl,hl			;62ff
	add hl,hl			;6300
	jr L_630D		;6301
L_6303:
	ld a,(0c115h)		;6303
	ld l,a			;6306
	ld h,000h		;6307
	add hl,hl			;6309
	add hl,hl			;630a
	add hl,hl			;630b
	add hl,hl			;630c
L_630D:
	ld de,(0c131h)		;630d
	add hl,de			;6311
	ld (0c131h),hl		;6312
	ret nc			;6315
	jp L_5AEC		;6316
L_6319:
	ld a,(0c115h)		;6319
	cp 00fh		;631c
	ret c			;631e
	ld hl,0c129h		;631f
	ld de,0c135h		;6322
	ld b,004h		;6325
	ld a,(0c355h)		;6327
	add a,a			;632a
	add a,006h		;632b
	ld c,a			;632d
L_632E:
	ld a,c			;632e
	add a,(hl)			;632f
	ld (hl),a			;6330
	inc l			;6331
	ld a,000h		;6332
	adc a,(hl)			;6334
	ld (hl),a			;6335
	call c,L_5DB7		;6336
	inc l			;6339
	inc e			;633a
	djnz L_632E		;633b
	ret			;633d
L_633E:
	ld c,006h		;633e
	ld a,(0c404h)		;6340
	cp 0d1h		;6343
	ret nc			;6345
	ld c,004h		;6346
	cp 0b6h		;6348
	ret nc			;634a
	ld c,002h		;634b
	cp 0a7h		;634d
	ret nc			;634f
	ld c,000h		;6350
	cp 058h		;6352
	ret nc			;6354
	ld c,001h		;6355
	cp 04dh		;6357
	ret nc			;6359
	ld c,003h		;635a
	cp 034h		;635c
	ret nc			;635e
	ld c,005h		;635f
	ret			;6361
L_6362:
	ld hl,(0c114h)		;6362
	call L_6A2D		;6365
	ld b,c			;6368
	ld d,h			;6369
	call L_6A3C		;636a
	ld l,c			;636d
	ld (0c450h),hl		;636e
	ld de,(0c112h)		;6371
	ld hl,0cc02h		;6375
	add hl,de			;6378
	ld a,(hl)			;6379
	ld (0c42bh),a		;637a
	and 03fh		;637d
	bit 5,a		;637f
	jr z,L_6385		;6381
	or 0c0h		;6383
L_6385:
	ld (0c417h),a		;6385
	dec de			;6388
	ld a,d			;6389
	add a,a			;638a
	ld a,000h		;638b
	jp c,L_639A		;638d
	dec hl			;6390
	ld a,(hl)			;6391
	and 03fh		;6392
	bit 5,a		;6394
	jr z,L_639A		;6396
	or 0c0h		;6398
L_639A:
	ld (0c41ch),a		;639a
	ld hl,(0c403h)		;639d
	ld (0c430h),hl		;63a0
	ret			;63a3
L_63A4:
	ld a,(08c3bh)		;63a4
	cp 0cdh		;63a7
	call nz,L_6437		;63a9
	call L_63CA		;63ac
	ld hl,(0c430h)		;63af
	ld de,(0c403h)		;63b2
	xor a			;63b6
	sbc hl,de		;63b7
	jr nc,L_63C3		;63b9
	ex de,hl			;63bb
	and a			;63bc
	ld hl,00000h		;63bd
	sbc hl,de		;63c0
	dec a			;63c2
L_63C3:
	ld (0c42eh),hl		;63c3
	ld (0c42dh),a		;63c6
	ret			;63c9
L_63CA:
	ld a,(0c41ch)		;63ca
	and a			;63cd
	ret z			;63ce
	jp p,L_63EE		;63cf
	neg		;63d2
	call L_63F7		;63d4
L_63D7:
	ld a,h			;63d7
	add hl,de			;63d8
L_63D9:
	sub h			;63d9
	jr nc,L_63DE		;63da
	neg		;63dc
L_63DE:
	cp 080h		;63de
	jr c,L_63EA		;63e0
	bit 7,h		;63e2
	ld hl,00000h		;63e4
	jr nz,L_63EA		;63e7
	dec h			;63e9
L_63EA:
	ld (0c403h),hl		;63ea
	ret			;63ed
L_63EE:
	call L_63F7		;63ee
L_63F1:
	and a			;63f1
	ld a,h			;63f2
	sbc hl,de		;63f3
	jr L_63D9		;63f5
L_63F7:
	dec a			;63f7
	ld hl,06443h		;63f8
	call 08062h		;63fb   ; -> carg2 palabra_tabla
	push hl			;63fe
	ld hl,(0c114h)		;63ff
	call L_6A2D		;6402
	pop de			;6405
	ld b,e			;6406
	call L_6A3C		;6407
	call L_6A04		;640a
	ld a,(0c41ch)		;640d
	ld c,a			;6410
	ld a,(0c42dh)		;6411
	xor c			;6414
	and 080h		;6415
	jr nz,L_6425		;6417
	call L_642A		;6419
	jr nz,L_6425		;641c
	ld de,(0c42eh)		;641e
	and a			;6422
	sbc hl,de		;6423
L_6425:
	ex de,hl			;6425
	ld hl,(0c403h)		;6426
	ret			;6429
L_642A:
	ld a,c			;642a
	add a,a			;642b
	ld c,008h		;642c
	jr nc,L_6432		;642e
	ld c,004h		;6430
L_6432:
	ld a,(0c008h)		;6432
	and c			;6435
	ret			;6436
L_6437:
	ld hl,06463h		;6437
	ld de,06443h		;643a
	ld bc,00040h		;643d
	ldir		;6440
	ret			;6442

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6443..0x6483  (64 bytes)
DATA_6443:
	defb 004h,0c0h,004h,0d0h,004h,0e0h,004h,0f0h,005h,080h,005h,090h,005h,0a0h,005h,0b0h	; 6443  ................
	defb 005h,0c0h,005h,0d0h,005h,0e0h,005h,0f0h,006h,080h,006h,090h,006h,0a0h,006h,0b0h	; 6453  ................
	defb 006h,0c0h,006h,0d0h,006h,0e0h,006h,0f0h,007h,080h,007h,090h,007h,0a0h,007h,0b0h	; 6463  ................
	defb 007h,0c0h,007h,0d0h,007h,0e0h,007h,0f0h,008h,080h,008h,090h,008h,0a0h,008h,0b0h	; 6473  ................

; ======================================================================
; CODIGO 0x6483..0x6517  (148 bytes)
; ======================================================================


L_6483:
	ld a,(0c412h)		;6483
	dec a			;6486
	ret z			;6487
	ld a,(0c008h)		;6488
	and 020h		;648b
	jr nz,L_6494		;648d
	xor a			;648f
	ld (0c42ch),a		;6490
	ret			;6493
L_6494:
	call L_651E		;6494
	ld hl,0c42ch		;6497
	ld a,(hl)			;649a
	cp 00fh		;649b
	jr nc,L_64A1		;649d
	inc a			;649f
	ld (hl),a			;64a0
L_64A1:
	rra			;64a1
	rra			;64a2
	rra			;64a3
	and 01fh		;64a4
	ld c,a			;64a6
	ld a,(0c356h)		;64a7
	add a,a			;64aa
	sub 004h		;64ab
	neg		;64ad
	add a,c			;64af
	cp 007h		;64b0
	jr c,L_64B6		;64b2
	ld a,007h		;64b4
L_64B6:
	ld hl,0c13bh		;64b6
	sub (hl)			;64b9
	jr nc,L_64BD		;64ba
	xor a			;64bc
L_64BD:
	ld hl,0652fh		;64bd
	call 0806bh		;64c0   ; -> carg2 suma_hl
	ld e,(hl)			;64c3
	ld d,000h		;64c4
	call L_64ED		;64c6
	ld hl,(0c114h)		;64c9
	and a			;64cc
	sbc hl,de		;64cd
	jr nc,L_64D4		;64cf
	ld hl,00000h		;64d1
L_64D4:
	ld (0c114h),hl		;64d4
	call L_6764		;64d7
	ld hl,(0c114h)		;64da
	ld de,00320h		;64dd
	call 017e3h		;64e0   ; -> carr3a L_17E3
	ret nc			;64e3
L_64E4:
	ld a,003h		;64e4
	ld (0c410h),a		;64e6
	ld (0c411h),a		;64e9
	ret			;64ec
L_64ED:
	ld c,000h		;64ed
	ld a,(0c137h)		;64ef
	and a			;64f2
	jr z,L_64F7		;64f3
	inc c			;64f5
	inc c			;64f6
L_64F7:
	ld a,(0c138h)		;64f7
	and a			;64fa
	jr z,L_64FF		;64fb
	inc c			;64fd
	inc c			;64fe
L_64FF:
	ld a,(0c135h)		;64ff
	and a			;6502
	jr z,L_6506		;6503
	inc c			;6505
L_6506:
	ld a,(0c135h)		;6506
	and a			;6509
	jr z,L_650D		;650a
	inc c			;650c
L_650D:
	ld b,000h		;650d
	ld hl,06517h		;650f
	add hl,bc			;6512
	ld a,e			;6513
	sub (hl)			;6514
	ld e,a			;6515
	ret			;6516

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6517..0x651e  (7 bytes)
DATA_6517:
	defb 000h,008h,010h,018h,01ch,020h,024h	; 6517

; ======================================================================
; CODIGO 0x651e..0x652f  (17 bytes)
; ======================================================================


L_651E:
	ld a,(0c115h)		;651e
	cp 002h		;6521
	ret c			;6523
	ld a,(0c003h)		;6524
	and 003h		;6527
	ret z			;6529
	ld a,013h		;652a
	jp 09003h		;652c   ; -> son2fm L_9003 o son2 L_9003

; ----------------------------------------------------------------------
; DATOS sin identificar  0x652f..0x6537  (8 bytes)
DATA_652F:
	defb 040h,050h,060h,070h,080h,088h,090h,0a0h	; 652f  @P`p....

; ======================================================================
; CODIGO 0x6537..0x6679  (322 bytes)
; ======================================================================


L_6537:
	ld a,(0c412h)		;6537
	and a			;653a
	ret nz			;653b
	ld a,(0c008h)		;653c
	and 00ch		;653f
	jr z,L_6571		;6541
	cp 00ch		;6543
	jr z,L_658E		;6545
	and 008h		;6547
	jr nz,L_655D		;6549
	ld hl,0c40bh		;654b
	ld a,(hl)			;654e
	cp 009h		;654f
	jr c,L_6557		;6551
	ld a,008h		;6553
	jr L_656E		;6555
L_6557:
	and a			;6557
	jr z,L_658E		;6558
	dec a			;655a
	jr L_656E		;655b
L_655D:
	ld hl,0c40bh		;655d
	ld a,(hl)			;6560
	cp 008h		;6561
	jr nc,L_6569		;6563
	ld a,008h		;6565
	jr L_656E		;6567
L_6569:
	cp 00fh		;6569
	jr nc,L_658E		;656b
	inc a			;656d
L_656E:
	ld (hl),a			;656e
	jr L_658E		;656f
L_6571:
	ld hl,0c40bh		;6571
	ld a,(hl)			;6574
	cp 008h		;6575
	ret z			;6577
	jr c,L_6584		;6578
	sub 002h		;657a
	cp 008h		;657c
	jr nc,L_656E		;657e
	ld a,008h		;6580
	jr L_656E		;6582
L_6584:
	add a,002h		;6584
	cp 008h		;6586
	jr c,L_656E		;6588
	ld a,008h		;658a
	jr L_656E		;658c
L_658E:
	ld a,(0c40bh)		;658e
	cp 008h		;6591
	ret z			;6593
	jr nc,L_65B3		;6594
	ld c,a			;6596
	cp 004h		;6597
	jr nc,L_65A7		;6599
	ld a,(0c08bh)		;659b
	and a			;659e
	jr z,L_65A7		;659f
	ld c,004h		;65a1
	ld a,c			;65a3
	ld (0c40bh),a		;65a4
L_65A7:
	ld a,c			;65a7
	sub 008h		;65a8
	neg		;65aa
	dec a			;65ac
	call L_65CE		;65ad
	jp L_63F1		;65b0
L_65B3:
	ld c,a			;65b3
	cp 00ch		;65b4
	jr c,L_65C4		;65b6
	ld a,(0c088h)		;65b8
	and a			;65bb
	jr z,L_65C4		;65bc
	ld c,00ch		;65be
	ld a,c			;65c0
	ld (0c40bh),a		;65c1
L_65C4:
	ld a,c			;65c4
	sub 008h		;65c5
	dec a			;65c7
	call L_65CE		;65c8
	jp L_63D7		;65cb
L_65CE:
	ld hl,06679h		;65ce
	call 08062h		;65d1   ; -> carg2 palabra_tabla
	call L_65FA		;65d4
	push hl			;65d7
	ld hl,(0c114h)		;65d8
	call L_6A2D		;65db
	pop de			;65de
	ld b,e			;65df
	call L_6A3C		;65e0
	ld l,c			;65e3
	push hl			;65e4
	call L_6639		;65e5
	pop hl			;65e8
	ld c,l			;65e9
	call L_6A92		;65ea
	jr nc,L_65F2		;65ed
	ld h,000h		;65ef
	ld c,h			;65f1
L_65F2:
	call L_6A04		;65f2
	ex de,hl			;65f5
	ld hl,(0c403h)		;65f6
	ret			;65f9
L_65FA:
	ld a,(0c41ch)		;65fa
	and a			;65fd
	ret z			;65fe
	jp p,L_6604		;65ff
	neg		;6602
L_6604:
	push hl			;6604
	ld hl,06687h		;6605
	call 08062h		;6608   ; -> carg2 palabra_tabla
	ld d,h			;660b
	ld b,l			;660c
	pop hl			;660d
	ld c,l			;660e
	call L_6A82		;660f
	ld l,c			;6612
	ld a,(0c41ch)		;6613
	add a,a			;6616
	ld a,(0c404h)		;6617
	jr c,L_6632		;661a
	sub 040h		;661c
L_661E:
	rra			;661e
	rra			;661f
	and 03fh		;6620
	push hl			;6622
	ld h,a			;6623
	ld l,000h		;6624
	call L_6A2D		;6626
	ld b,c			;6629
	ld d,h			;662a
	pop hl			;662b
	ld c,l			;662c
	call L_6A92		;662d
	ld l,c			;6630
	ret			;6631
L_6632:
	sub 0c0h		;6632
	ret nc			;6634
	neg		;6635
	jr L_661E		;6637
L_6639:
	ld hl,0c41ch		;6639
	ld a,(0c40bh)		;663c
	sub 008h		;663f
	xor (hl)			;6641
	and 080h		;6642
	jr nz,L_6674		;6644
	ld a,(hl)			;6646
	and a			;6647
	jr z,L_6674		;6648
	jp p,L_664F		;664a
	neg		;664d
L_664F:
	dec a			;664f
	ld hl,066b1h		;6650
	call 08062h		;6653   ; -> carg2 palabra_tabla
	ex de,hl			;6656
	ld b,e			;6657
	ld hl,(0c450h)		;6658
	ld c,l			;665b
	call L_6A50		;665c
	ld d,h			;665f
	ld b,c			;6660
	ld hl,(0c124h)		;6661
	ld c,l			;6664
	call L_6A92		;6665
	jr nc,L_6674		;6668
	ld d,0e0h		;666a
	ld b,001h		;666c
	call L_6A3C		;666e
	ld d,h			;6671
	ld b,c			;6672
	ret			;6673
L_6674:
	ld d,000h		;6674
	ld b,d			;6676
	ld e,d			;6677
	ret			;6678

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6679..0x66d9  (96 bytes)
DATA_6679:
	defb 004h,080h,004h,0a0h,004h,0c0h,004h,0e0h,005h,0c0h,006h,0c0h,006h,0e0h,007h,080h	; 6679  ................
	defb 004h,080h,005h,0a0h,005h,0c0h,005h,0e0h,005h,080h,005h,0a0h,005h,0b0h,005h,0c0h	; 6689  ................
	defb 005h,0d0h,005h,0e0h,005h,0f0h,006h,080h,006h,088h,006h,090h,006h,098h,006h,0a0h	; 6699  ................
	defb 006h,0a0h,006h,0a0h,006h,0a0h,006h,0a0h,0ffh,0c0h,0ffh,0b0h,0ffh,0a0h,0ffh,090h	; 66a9  ................
	defb 0ffh,0a0h,0feh,0f8h,0feh,0f0h,0feh,0e8h,0feh,0e0h,0feh,0d8h,0feh,0d0h,0feh,0c8h	; 66b9  ................
	defb 0feh,0c0h,0feh,0b8h,0feh,0b0h,0feh,0a8h,0feh,0a0h,0feh,098h,0feh,090h,0feh,088h	; 66c9  ................

; ======================================================================
; CODIGO 0x66d9..0x68a1  (456 bytes)
; ======================================================================


L_66D9:
	ld a,(0c402h)		;66d9
	ld (0c407h),a		;66dc
	ld a,(0c404h)		;66df
	ld c,a			;66e2
	cp 040h		;66e3
	jr c,L_6701		;66e5
	cp 0c0h		;66e7
	jr nc,L_670D		;66e9
	sub 080h		;66eb
	neg		;66ed
	ld l,a			;66ef
	ld h,000h		;66f0
	add a,a			;66f2
	jr nc,L_66F6		;66f3
	dec h			;66f5
L_66F6:
	add hl,hl			;66f6
	add hl,hl			;66f7
	ld (0c118h),hl		;66f8
	ld a,080h		;66fb
	ld (0c408h),a		;66fd
	ret			;6700
L_6701:
	add a,040h		;6701
	ld (0c408h),a		;6703
	ld hl,00100h		;6706
	ld (0c118h),hl		;6709
	ret			;670c
L_670D:
	sub 040h		;670d
	ld (0c408h),a		;670f
	ld hl,0ff00h		;6712
	ld (0c118h),hl		;6715
	ret			;6718
L_6719:
	ld a,(0c100h)		;6719
	and a			;671c
	jr z,L_6732		;671d
	ld hl,(0c11ah)		;671f
	ld de,02ee0h		;6722
	call 017e3h		;6725   ; -> carr3a L_17E3
	jr nc,L_6747		;6728
	ld de,01d4ch		;672a
	sbc hl,de		;672d
	ret nc			;672f
	jr L_673C		;6730
L_6732:
	ld a,(0c007h)		;6732
	and 003h		;6735
	ret pe			;6737
L_6738:
	and 001h		;6738
	jr nz,L_6747		;673a
L_673C:
	ld hl,0c11eh		;673c
	ld a,(hl)			;673f
	dec a			;6740
	ret m			;6741
	ld (hl),a			;6742
	ld a,002h		;6743
	jr L_6758		;6745
L_6747:
	ld hl,0c11eh		;6747
	ld a,(0c13eh)		;674a
	ld c,a			;674d
	ld a,(hl)			;674e
	inc a			;674f
	cp 005h		;6750
	ret nc			;6752
	cp c			;6753
	ret nc			;6754
	ld (hl),a			;6755
	ld a,001h		;6756
L_6758:
	ld (0c035h),a		;6758
	xor a			;675b
	ld (0c036h),a		;675c
	ld a,(0c412h)		;675f
	dec a			;6762
	ret z			;6763
L_6764:
	ld a,(0c410h)		;6764
	and a			;6767
	ret nz			;6768
	ld hl,0c13eh		;6769
	ld a,(0c11eh)		;676c
	cp (hl)			;676f
	ret nc			;6770
	call L_6792		;6771
	ld a,c			;6774
	add a,008h		;6775
	ld l,a			;6777
	push hl			;6778
	ld hl,(0c114h)		;6779
	call L_6A2D		;677c
	pop de			;677f
	ld b,e			;6780
	call L_6A3C		;6781
	ld d,0d3h		;6784
	ld b,0ffh		;6786
	call L_6A50		;6788
	call L_6A04		;678b
	ld (0c11ah),hl		;678e
	ret			;6791
L_6792:
	ld a,(0c11eh)		;6792
	ld hl,0c360h		;6795
	call 08062h		;6798   ; -> carg2 palabra_tabla
	ld c,l			;679b
	ret			;679c
L_679D:
	ld a,(0c035h)		;679d
	dec a			;67a0
	jr z,L_67B7		;67a1
	dec a			;67a3
	jr z,L_67F7		;67a4
L_67A6:
	ld hl,(0c11ah)		;67a6
	ld de,(0c037h)		;67a9
	ld (0c031h),hl		;67ad
	and a			;67b0
	sbc hl,de		;67b1
	ld (0c033h),hl		;67b3
	ret			;67b6
L_67B7:
	ld hl,0c036h		;67b7
	ld a,(hl)			;67ba
	inc (hl)			;67bb
	cp 002h		;67bc
	jr c,L_67E8		;67be
	cp 005h		;67c0
	jr nc,L_67E2		;67c2
L_67C4:
	ld hl,(0c11ah)		;67c4
	ld de,(0c031h)		;67c7
	and a			;67cb
	sbc hl,de		;67cc
	sra h		;67ce
	rr l		;67d0
	sra h		;67d2
	rr l		;67d4
	ld (0c033h),hl		;67d6
	ex de,hl			;67d9
	ld hl,(0c031h)		;67da
	add hl,de			;67dd
	ld (0c031h),hl		;67de
	ret			;67e1
L_67E2:
	xor a			;67e2
	ld (0c035h),a		;67e3
	jr L_67A6		;67e6
L_67E8:
	ld hl,(0c031h)		;67e8
	ld de,00064h		;67eb
	add hl,de			;67ee
	ld (0c031h),hl		;67ef
	ld (0c033h),de		;67f2
	ret			;67f6
L_67F7:
	ld hl,0c036h		;67f7
	ld a,(hl)			;67fa
	exx			;67fb
	cp 005h		;67fc
	jr nc,L_67E2		;67fe
	jr L_67C4		;6800
L_6802:
	ld a,(0c412h)		;6802
	and a			;6805
	jp nz,L_691E		;6806
	ld a,(0c41bh)		;6809
	and a			;680c
	jp z,L_68D2		;680d
	ld a,(0c008h)		;6810
	bit 5,a		;6813
	jp nz,L_68D2		;6815
	and 010h		;6818
	jp z,L_68D2		;681a
	ld hl,0c13eh		;681d
	ld a,(0c11eh)		;6820
	cp (hl)			;6823
	jp nc,L_68A9		;6824
	ld hl,(0c11ah)		;6827
	add hl,hl			;682a
	ld l,h			;682b
	ld h,000h		;682c
	ld de,0c200h		;682e
	add hl,de			;6831
	ld h,(hl)			;6832
	ld l,000h		;6833
	call L_6A2D		;6835
	push hl			;6838
	ld a,(0c13dh)		;6839
	ld hl,068a1h		;683c
	add a,a			;683f
	ld e,a			;6840
	ld d,000h		;6841
	add hl,de			;6843
	ld d,(hl)			;6844
	inc hl			;6845
	ld b,(hl)			;6846
	pop hl			;6847
	call L_6A3C		;6848
	ld l,c			;684b
	ld (0d000h),hl		;684c
	call L_6792		;684f
	ld de,(0d000h)		;6852
	ld b,e			;6856
	call L_6A3C		;6857
	ld l,c			;685a
	ld (0d002h),hl		;685b
	ld hl,(0d002h)		;685e
	ld c,l			;6861
	ld de,(0c36ah)		;6862
	ld b,e			;6866
	call L_6A50		;6867
	ld l,c			;686a
	ld (0c11ch),hl		;686b
	call L_69B4		;686e
	ld b,c			;6871
	ld d,h			;6872
	ld hl,(0c11ch)		;6873
	ld c,l			;6876
	call L_6A92		;6877
	push af			;687a
	call L_6A04		;687b
	ex de,hl			;687e
	ld hl,(0c11ah)		;687f
	pop af			;6882
	jr c,L_6895		;6883
	add hl,de			;6885
	ld de,03a98h		;6886
	call 017e3h		;6889   ; -> carr3a L_17E3
	jr c,L_6891		;688c
	ld hl,03a98h		;688e
L_6891:
	ld (0c11ah),hl		;6891
	ret			;6894
L_6895:
	and a			;6895
	sbc hl,de		;6896
	jr nc,L_689D		;6898
	ld hl,00000h		;689a
L_689D:
	ld (0c11ah),hl		;689d
	ret			;68a0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x68a1..0x68a9  (8 bytes)
DATA_68A1:
	defb 0a0h,009h,0c0h,008h,080h,008h,0c0h,007h	; 68a1  ........

; ======================================================================
; CODIGO 0x68a9..0x6ae4  (571 bytes)
; ======================================================================


L_68A9:
	ld hl,(0c11ah)		;68a9
	ld de,00020h		;68ac
	add hl,de			;68af
	ld de,032c8h		;68b0
	call 017e3h		;68b3   ; -> carr3a L_17E3
	jr c,L_68B9		;68b6
	ex de,hl			;68b8
L_68B9:
	ld (0c11ah),hl		;68b9
	ld hl,(0c114h)		;68bc
	ld a,l			;68bf
	ld d,h			;68c0
	sra d		;68c1
	rra			;68c3
	sra d		;68c4
	rra			;68c6
	sra d		;68c7
	rra			;68c9
	ld e,a			;68ca
	and a			;68cb
	sbc hl,de		;68cc
	ld (0c114h),hl		;68ce
	ret			;68d1
L_68D2:
	ld a,(0c41bh)		;68d2
	and a			;68d5
	jr z,L_68DD		;68d6
	ld a,(0c410h)		;68d8
	and a			;68db
	ret nz			;68dc
L_68DD:
	call L_69B4		;68dd
	ld l,c			;68e0
	ld (0d000h),hl		;68e1
	call L_6792		;68e4
	ld l,c			;68e7
	push hl			;68e8
	ld hl,(0c11ah)		;68e9
	call L_6A2D		;68ec
	pop de			;68ef
	ld b,e			;68f0
	call L_6A3C		;68f1
	ld d,080h		;68f4
	ld b,00bh		;68f6
	call L_6A3C		;68f8
	ld de,(0d000h)		;68fb
	ld b,e			;68ff
	call L_6A82		;6900
	ld de,(0c36ah)		;6903
	ld b,e			;6907
	call L_6A50		;6908
	call L_6A04		;690b
	ex de,hl			;690e
L_690F:
	ld hl,(0c11ah)		;690f
	and a			;6912
	sbc hl,de		;6913
	jr nc,L_691A		;6915
	ld hl,00000h		;6917
L_691A:
	ld (0c11ah),hl		;691a
	ret			;691d
L_691E:
	ld de,00100h		;691e
	jr L_690F		;6921
L_6923:
	ld a,(0c412h)		;6923
	dec a			;6926
	ret z			;6927
	ld hl,(0c11ah)		;6928
	call L_6A2D		;692b
	ld a,c			;692e
	add a,008h		;692f
	ld c,a			;6931
	ld d,0d3h		;6932
	ld b,0ffh		;6934
	ld l,c			;6936
	push hl			;6937
	call L_6957		;6938
	pop hl			;693b
	ld c,l			;693c
	call L_6A3C		;693d
	ld l,c			;6940
	push hl			;6941
	call L_6792		;6942
	ld b,c			;6945
	ld d,h			;6946
	pop hl			;6947
	ld c,l			;6948
	call L_6A50		;6949
	ld l,c			;694c
	ld (0c11ch),hl		;694d
	call L_6A04		;6950
	ld (0c114h),hl		;6953
	ret			;6956
L_6957:
	ld a,(0c433h)		;6957
	and a			;695a
	jr nz,L_6978		;695b
	ld a,(0c410h)		;695d
	and a			;6960
	jr nz,L_696D		;6961
	ld a,(0c199h)		;6963
	and a			;6966
	ret z			;6967
	ld a,d			;6968
	sub 003h		;6969
	ld d,a			;696b
	ret			;696c
L_696D:
	dec b			;696d
	dec a			;696e
	ret z			;696f
	dec b			;6970
	dec a			;6971
	ret z			;6972
	ld b,000h		;6973
	ld d,000h		;6975
	ret			;6977
L_6978:
	ld a,(0c02ch)		;6978
	dec a			;697b
	ret nz			;697c
	ld hl,0c433h		;697d
	ld a,(hl)			;6980
	and a			;6981
	ret z			;6982
	inc (hl)			;6983
	dec a			;6984
	jr z,L_6992		;6985
	srl a		;6987
	dec a			;6989
	jr z,L_69AA		;698a
	dec a			;698c
	jr z,L_69AD		;698d
	dec a			;698f
	jr z,L_69AF		;6990
L_6992:
	ld hl,(0c11ah)		;6992
	ld a,h			;6995
	cp 014h		;6996
	jr z,L_69AF		;6998
	srl h		;699a
	rr l		;699c
	ld (0c11ah),hl		;699e
	ld a,013h		;69a1
	call 09003h		;69a3   ; -> son2fm L_9003 o son2 L_9003
	dec b			;69a6
	dec b			;69a7
	dec b			;69a8
	ret			;69a9
L_69AA:
	dec b			;69aa
	dec b			;69ab
	ret			;69ac
L_69AD:
	dec b			;69ad
	ret			;69ae
L_69AF:
	xor a			;69af
	ld (0c433h),a		;69b0
	ret			;69b3
L_69B4:
	ld hl,(0c450h)		;69b4
	ld c,l			;69b7
	ld de,(0c36ch)		;69b8
	ld b,e			;69bc
	call L_6A3C		;69bd
	ld b,008h		;69c0
	ld d,080h		;69c2
	call L_6A82		;69c4
	ld a,(0c40bh)		;69c7
	cp 008h		;69ca
	jr z,L_69D5		;69cc
	ld b,008h		;69ce
	ld d,080h		;69d0
	call L_6A82		;69d2
L_69D5:
	ld b,00ah		;69d5
	ld d,080h		;69d7
	ld a,(0c196h)		;69d9
	sub 002h		;69dc
	cp 002h		;69de
	jr c,L_69ED		;69e0
	sub 003h		;69e2
	cp 003h		;69e4
	jr nc,L_69F0		;69e6
	call L_6A92		;69e8
	jr L_69F0		;69eb
L_69ED:
	call L_6A82		;69ed
L_69F0:
	ld l,c			;69f0
	push hl			;69f1
	call L_6792		;69f2
	ld d,h			;69f5
	ld b,c			;69f6
	pop hl			;69f7
	ld c,l			;69f8
	call L_6A50		;69f9
	ld d,0d0h		;69fc
	ld b,0fbh		;69fe
	call L_6A3C		;6a00
	ret			;6a03
L_6A04:
	ld l,h			;6a04
	ld h,000h		;6a05
	ld a,c			;6a07
	and a			;6a08
	jp m,L_6A29		;6a09
	sub 007h		;6a0c
	ret z			;6a0e
	jr c,L_6A1A		;6a0f
	cp 008h		;6a11
	jr nc,L_6A25		;6a13
	ld b,a			;6a15
L_6A16:
	add hl,hl			;6a16
	djnz L_6A16		;6a17
	ret			;6a19
L_6A1A:
	neg		;6a1a
	ld b,a			;6a1c
	ld a,l			;6a1d
L_6A1E:
	srl h		;6a1e
	rra			;6a20
	djnz L_6A1E		;6a21
	ld l,a			;6a23
	ret			;6a24
L_6A25:
	ld hl,0ffffh		;6a25
	ret			;6a28
L_6A29:
	ld hl,00000h		;6a29
	ret			;6a2c
L_6A2D:
	ld c,007h		;6a2d
L_6A2F:
	ld a,h			;6a2f
	or l			;6a30
	jr nz,L_6A35		;6a31
	ld c,a			;6a33
	ret			;6a34
L_6A35:
	bit 7,h		;6a35
	ret nz			;6a37
	add hl,hl			;6a38
	dec c			;6a39
	jr L_6A35		;6a3a
L_6A3C:
	ld a,c			;6a3c
	add a,b			;6a3d
	ld c,a			;6a3e
	ld b,008h		;6a3f
	ld e,d			;6a41
	ld l,000h		;6a42
	ld d,l			;6a44
L_6A45:
	add hl,hl			;6a45
	jr nc,L_6A49		;6a46
	add hl,de			;6a48
L_6A49:
	djnz L_6A45		;6a49
	inc c			;6a4b
	call L_6A2F		;6a4c
	ret			;6a4f
L_6A50:
	ld a,d			;6a50
	and a			;6a51
	jr z,L_6A7D		;6a52
	ld a,h			;6a54
	and a			;6a55
	jr nz,L_6A5A		;6a56
	ld c,a			;6a58
	ret			;6a59
L_6A5A:
	ld a,c			;6a5a
	sub b			;6a5b
	ld c,a			;6a5c
	ld b,000h		;6a5d
	ld a,h			;6a5f
	cp d			;6a60
	jr nc,L_6A64		;6a61
	dec b			;6a63
L_6A64:
	ld l,h			;6a64
	xor a			;6a65
	ld e,d			;6a66
	ld h,a			;6a67
	ld d,h			;6a68
L_6A69:
	and a			;6a69
	sbc hl,de		;6a6a
	jr c,L_6A7A		;6a6c
	inc a			;6a6e
L_6A6F:
	add a,a			;6a6f
	add hl,hl			;6a70
	and a			;6a71
	jp p,L_6A69		;6a72
	ld h,a			;6a75
	ld a,c			;6a76
	add a,b			;6a77
	ld c,a			;6a78
	ret			;6a79
L_6A7A:
	add hl,de			;6a7a
	jr L_6A6F		;6a7b
L_6A7D:
	ld h,0ffh		;6a7d
	ld c,07fh		;6a7f
	ret			;6a81
L_6A82:
	call L_6AAC		;6a82
	ld a,h			;6a85
	add a,d			;6a86
	jr nc,L_6A8B		;6a87
	rra			;6a89
	inc c			;6a8a
L_6A8B:
	ld h,a			;6a8b
	ld l,000h		;6a8c
	call L_6A2F		;6a8e
	ret			;6a91
L_6A92:
	call L_6AAC		;6a92
	ld b,000h		;6a95
	ld a,h			;6a97
	sub d			;6a98
	jr nc,L_6AA5		;6a99
	neg		;6a9b
	ld h,a			;6a9d
	ld l,000h		;6a9e
	call L_6A2F		;6aa0
	scf			;6aa3
	ret			;6aa4
L_6AA5:
	ld h,a			;6aa5
	ld l,000h		;6aa6
	call L_6A2F		;6aa8
	ret			;6aab
L_6AAC:
	ld a,c			;6aac
	sub b			;6aad
	ret z			;6aae
	jp p,L_6AC2		;6aaf
	ld c,b			;6ab2
	neg		;6ab3
	cp 008h		;6ab5
	jr c,L_6ABC		;6ab7
	ld h,000h		;6ab9
	ret			;6abb
L_6ABC:
	ld b,a			;6abc
L_6ABD:
	srl h		;6abd
	djnz L_6ABD		;6abf
	ret			;6ac1
L_6AC2:
	cp 008h		;6ac2
	jr c,L_6AC9		;6ac4
	ld d,000h		;6ac6
	ret			;6ac8
L_6AC9:
	ld b,a			;6ac9
L_6ACA:
	srl d		;6aca
	djnz L_6ACA		;6acc
	ret			;6ace
L_6ACF:
	call 01ab3h		;6acf   ; -> carr3a L_1AB3
	call 01ac9h		;6ad2   ; -> carr3a L_1AC9
	ld a,(0c026h)		;6ad5
	and a			;6ad8
	jr z,L_6ADE		;6ad9
	call 01cfdh		;6adb   ; -> carr3a L_1CFD
L_6ADE:
	ld a,(0c026h)		;6ade
	call 08075h		;6ae1   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6ae4..0x6af8  (20 bytes)
DATA_6AE4:
	defb 0f8h,06ah,02ah,06bh,03dh,06bh,04ch,06bh,057h,06bh,069h,06bh,071h,06bh,086h,06bh	; 6ae4  .j*k=kLkWkikqk.k
	defb 08ch,06bh,099h,06bh	; 6af4

; ======================================================================
; CODIGO 0x6af8..0x6bb1  (185 bytes)
; ======================================================================


L_6AF8:
	call 08116h		;6af8   ; -> carg2 apaga_pantalla
	call 08e83h		;6afb   ; -> carg2 modo_carrera
	call 00469h		;6afe   ; -> carr3a L_0469
	call L_6E44		;6b01
	call L_6DFD		;6b04
	call L_6E03		;6b07
	call L_74B6		;6b0a
	call L_6C16		;6b0d
	call L_721B		;6b10
	ld a,00ah		;6b13
	call 0897dh		;6b15   ; -> carg2 lee_extra
	call 08136h		;6b18   ; -> carg2 enciende_sprites
	call 08109h		;6b1b   ; -> carg2 enciende_pantalla
	ld a,005h		;6b1e
	call 09003h		;6b20   ; -> son2fm L_9003 o son2 L_9003
	ld a,001h		;6b23
	ld (0c042h),a		;6b25
	jr L_6BA0		;6b28
L_6B2A:
	call L_6E60		;6b2a
	ret nc			;6b2d
	xor a			;6b2e
	ld (0cb54h),a		;6b2f
	call L_6BAA		;6b32
	call L_6C51		;6b35
	call L_7270		;6b38
	jr L_6BA5		;6b3b
L_6B3D:
	call L_6BB6		;6b3d
	jr c,L_6BA5		;6b40
	call L_6BC5		;6b42
	ret nc			;6b45
	call L_6BAA		;6b46
	jp L_6BC3		;6b49
L_6B4C:
	call L_6E0E		;6b4c
	call L_6F48		;6b4f
	call L_6FA2		;6b52
	jr L_6BA0		;6b55
L_6B57:
	call L_6CFB		;6b57
	ret nc			;6b5a
	call L_6E25		;6b5b
	call L_6E19		;6b5e
	call L_6F56		;6b61
	call L_7075		;6b64
	jr L_6BA0		;6b67
L_6B69:
	call L_74E3		;6b69
	call 01e3eh		;6b6c   ; -> carr3a L_1E3E
	jr L_6BA0		;6b6f
L_6B71:
	call L_72AE		;6b71
	ret nc			;6b74
	call L_7098		;6b75
	call L_6CB0		;6b78
	call L_6C51		;6b7b
	call L_721B		;6b7e
	call L_6E38		;6b81
	jr L_6BA0		;6b84
L_6B86:
	call L_6EED		;6b86
	ret nc			;6b89
	jr L_6BA0		;6b8a
L_6B8C:
	call L_6CA0		;6b8c
	ld a,001h		;6b8f
	call 09003h		;6b91   ; -> son2fm L_9003 o son2 L_9003
	call 08116h		;6b94   ; -> carg2 apaga_pantalla
	jr L_6BA0		;6b97
L_6B99:
	ld a,006h		;6b99
	ld hl,0c00fh		;6b9b
	ld (hl),a			;6b9e
	ret			;6b9f
L_6BA0:
	ld hl,0cb59h		;6ba0
	xor a			;6ba3
	ld (hl),a			;6ba4
L_6BA5:
	ld hl,0c026h		;6ba5
	inc (hl)			;6ba8
	ret			;6ba9
L_6BAA:
	ld a,040h		;6baa
	ld hl,0cb59h		;6bac
	ld (hl),a			;6baf
	ret			;6bb0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6bb1..0x6bb6  (5 bytes)
DATA_6BB1:
	defb 021h,059h,0cbh,035h,0c9h	; 6bb1

; ======================================================================
; CODIGO 0x6bb6..0x6bcb  (21 bytes)
; ======================================================================


L_6BB6:
	ld a,(0c047h)		;6bb6
	sub 001h		;6bb9
	ret nc			;6bbb
	ld a,(0c04eh)		;6bbc
	sub 001h		;6bbf
	ccf			;6bc1
	ret			;6bc2
L_6BC3:
	jr $-35		;6bc3
L_6BC5:
	ld a,(0cb62h)		;6bc5
	call 08075h		;6bc8   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6bcb..0x6bd5  (10 bytes)
DATA_6BCB:
	defb 0d5h,06bh,0dah,06bh,0e7h,06bh,0f1h,06bh,0f9h,06bh	; 6bcb  .k.k.k.k.k

; ======================================================================
; CODIGO 0x6bd5..0x6ce3  (270 bytes)
; ======================================================================


L_6BD5:
	call L_7270		;6bd5
	jr L_6C01		;6bd8
L_6BDA:
	call L_6E1F		;6bda
	call L_6F4F		;6bdd
	ld a,00ah		;6be0
	ld (0cb57h),a		;6be2
	jr L_6C01		;6be5
L_6BE7:
	call L_6DC9		;6be7
	ret nc			;6bea
	xor a			;6beb
	ld (0cb57h),a		;6bec
	jr L_6C01		;6bef
L_6BF1:
	call L_6C51		;6bf1
	call L_6E3E		;6bf4
	jr L_6C01		;6bf7
L_6BF9:
	ld a,(0cb90h)		;6bf9
	and a			;6bfc
	jr z,L_6C06		;6bfd
	jr L_6C0C		;6bff
L_6C01:
	ld hl,0cb62h		;6c01
	inc (hl)			;6c04
	ret			;6c05
L_6C06:
	xor a			;6c06
	ld (0cb62h),a		;6c07
	scf			;6c0a
	ret			;6c0b
L_6C0C:
	xor a			;6c0c
	ld (0cb62h),a		;6c0d
	ld a,008h		;6c10
	ld (0c026h),a		;6c12
	ret			;6c15
L_6C16:
	call L_6C32		;6c16
	call L_6C51		;6c19
	call L_6C64		;6c1c
	call L_757D		;6c1f
	call L_6C6F		;6c22
	call L_6C90		;6c25
	call L_6CB0		;6c28
	ld a,(0c352h)		;6c2b
	ld (0cb7fh),a		;6c2e
	ret			;6c31
L_6C32:
	ld a,(0c060h)		;6c32
	ld hl,07643h		;6c35
	call 08062h		;6c38   ; -> carg2 palabra_tabla
	ld b,006h		;6c3b
L_6C3D:
	call L_6C4A		;6c3d
	push bc			;6c40
	push hl			;6c41
	call 08141h		;6c42   ; -> carg2 pon_color
	pop hl			;6c45
	pop bc			;6c46
	djnz L_6C3D		;6c47
	ret			;6c49
L_6C4A:
	ld a,(hl)			;6c4a
	inc hl			;6c4b
	ld e,(hl)			;6c4c
	inc hl			;6c4d
	ld d,(hl)			;6c4e
	inc hl			;6c4f
	ret			;6c50
L_6C51:
	ld hl,0c780h		;6c51
	ld a,0d5h		;6c54
	ld b,020h		;6c56
L_6C58:
	ld (hl),a			;6c58
	inc hl			;6c59
	inc hl			;6c5a
	inc hl			;6c5b
	inc hl			;6c5c
	djnz L_6C58		;6c5d
	xor a			;6c5f
	ld (0cb57h),a		;6c60
	ret			;6c63
L_6C64:
	ld hl,0cb70h		;6c64
	ld b,007h		;6c67
	xor a			;6c69
L_6C6A:
	ld (hl),a			;6c6a
	inc hl			;6c6b
	djnz L_6C6A		;6c6c
	ret			;6c6e
L_6C6F:
	xor a			;6c6f
	ld (0cb59h),a		;6c70
	ld (0cb54h),a		;6c73
	ld hl,00000h		;6c76
	ld (0c022h),hl		;6c79
	ld (0cb63h),hl		;6c7c
	call L_6C8F		;6c7f
	ld hl,00800h		;6c82
	ld (0cb55h),hl		;6c85
	ld hl,0a000h		;6c88
	ld (0cb67h),hl		;6c8b
	ret			;6c8e
L_6C8F:
	ret			;6c8f
L_6C90:
	xor a			;6c90
	ld (0cb69h),a		;6c91
	ld hl,0cb80h		;6c94
	ld (hl),a			;6c97
	inc l			;6c98
	ld (hl),a			;6c99
	inc l			;6c9a
	ld (hl),a			;6c9b
	inc l			;6c9c
	ld (hl),a			;6c9d
	inc l			;6c9e
	ret			;6c9f
L_6CA0:
	ld a,080h		;6ca0
	ld (0c404h),a		;6ca2
	xor a			;6ca5
	ld (0c410h),a		;6ca6
	ld (0ca0bh),a		;6ca9
	call 03577h		;6cac   ; -> carr3a L_3577
	ret			;6caf
L_6CB0:
	ld a,(0c103h)		;6cb0
	cp 005h		;6cb3
	jr nc,L_6CD0		;6cb5
	dec a			;6cb7
	ld b,a			;6cb8
	ld c,a			;6cb9
	sub 004h		;6cba
	ld (0c53bh),a		;6cbc
	ld hl,0c53eh		;6cbf
	ld a,001h		;6cc2
	call L_6CDB		;6cc4
	ld a,004h		;6cc7
	sub c			;6cc9
	ld b,a			;6cca
	xor a			;6ccb
	call L_6CDB		;6ccc
	ret			;6ccf
L_6CD0:
	xor a			;6cd0
	ld (0c53bh),a		;6cd1
	ld b,004h		;6cd4
	ld a,001h		;6cd6
	ld hl,0c53eh		;6cd8
L_6CDB:
	ld (hl),a			;6cdb
	inc l			;6cdc
	inc l			;6cdd
	inc l			;6cde
	inc l			;6cdf
	djnz L_6CDB		;6ce0
	ret			;6ce2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6ce3..0x6cfb  (24 bytes)
DATA_6CE3:
	defb 008h,0a0h,010h,0a0h,018h,0a0h,020h,0a0h,028h,0a0h,030h,0a0h,038h,0a0h,040h,0a0h	; 6ce3  ...... .(.0.8.@.
	defb 038h,0d0h,038h,0e8h,008h,0a0h,010h,0a0h	; 6cf3  8.8.....

; ======================================================================
; CODIGO 0x6cfb..0x6fbd  (706 bytes)
; ======================================================================


L_6CFB:
	call L_6D0E		;6cfb
	call L_6FA2		;6cfe
	call L_6D1B		;6d01
	ret z			;6d04
	call L_6D25		;6d05
	ex af,af'			;6d08
	call L_6D80		;6d09
	ex af,af'			;6d0c
	ret			;6d0d
L_6D0E:
	ld a,(0cb57h)		;6d0e
	ld hl,06ce3h		;6d11
	call 08062h		;6d14   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;6d17
	ret			;6d1a
L_6D1B:
	ld hl,0cb57h		;6d1b
	ld a,(0c007h)		;6d1e
	ld c,a			;6d21
	and 01fh		;6d22
	ret			;6d24
L_6D25:
	ld a,(0cb5ah)		;6d25
	and a			;6d28
	jr nz,L_6D92		;6d29
	ld a,c			;6d2b
	and 003h		;6d2c
	jr nz,L_6D4D		;6d2e
	ld a,c			;6d30
	and 030h		;6d31
	ret z			;6d33
	call L_6D6E		;6d34
	ret c			;6d37
	push af			;6d38
	ld a,012h		;6d39
	call 09003h		;6d3b   ; -> son2fm L_9003 o son2 L_9003
	pop af			;6d3e
	ld a,(hl)			;6d3f
	ld b,a			;6d40
	ld hl,0cb70h		;6d41
	call 0806bh		;6d44   ; -> carg2 suma_hl
	ld a,(hl)			;6d47
	xor 002h		;6d48
	ld (hl),a			;6d4a
	ld c,a			;6d4b
	ret			;6d4c
L_6D4D:
	push af			;6d4d
	ld a,010h		;6d4e
	call 09003h		;6d50   ; -> son2fm L_9003 o son2 L_9003
	pop af			;6d53
	ld b,(hl)			;6d54
	dec b			;6d55
	and 001h		;6d56
	jr nz,L_6D5C		;6d58
	inc b			;6d5a
	inc b			;6d5b
L_6D5C:
	call L_6D62		;6d5c
	ld (hl),a			;6d5f
	or a			;6d60
	ret			;6d61
L_6D62:
	ld a,b			;6d62
	ld b,008h		;6d63
	bit 7,a		;6d65
	jr z,L_6D6A		;6d67
	add a,b			;6d69
L_6D6A:
	cp b			;6d6a
	ret c			;6d6b
	sub b			;6d6c
	ret			;6d6d
L_6D6E:
	ld a,(hl)			;6d6e
	cp 007h		;6d6f
	jr nz,L_6D7E		;6d71
	push af			;6d73
	ld a,011h		;6d74
	call 09003h		;6d76   ; -> son2fm L_9003 o son2 L_9003
	pop af			;6d79
	xor a			;6d7a
	ld (0cb57h),a		;6d7b
L_6D7E:
	ccf			;6d7e
	ret			;6d7f
L_6D80:
	ld a,b			;6d80
	cp 006h		;6d81
	ret nz			;6d83
	ld a,c			;6d84
	bit 1,a		;6d85
	ret z			;6d87
	ld (0cb5ah),a		;6d88
	ld a,008h		;6d8b
	ld (0cb57h),a		;6d8d
	or a			;6d90
	ret			;6d91
L_6D92:
	ld a,c			;6d92
	and 00ch		;6d93
	jr nz,L_6DB8		;6d95
	ld a,c			;6d97
	and 030h		;6d98
	ret z			;6d9a
	push af			;6d9b
	ld a,012h		;6d9c
	call 09003h		;6d9e   ; -> son2fm L_9003 o son2 L_9003
	pop af			;6da1
	ld b,000h		;6da2
	ld a,(hl)			;6da4
	cp 008h		;6da5
	jr z,L_6DAA		;6da7
	inc b			;6da9
L_6DAA:
	ld a,b			;6daa
	ld (0cb7fh),a		;6dab
	ld a,006h		;6dae
	ld (0cb57h),a		;6db0
	xor a			;6db3
	ld (0cb5ah),a		;6db4
	ret			;6db7
L_6DB8:
	push af			;6db8
	ld a,010h		;6db9
	call 09003h		;6dbb   ; -> son2fm L_9003 o son2 L_9003
	pop af			;6dbe
	ld b,008h		;6dbf
	and 008h		;6dc1
	jr z,L_6DC7		;6dc3
	ld b,009h		;6dc5
L_6DC7:
	ld (hl),b			;6dc7
	ret			;6dc8
L_6DC9:
	call L_6D0E		;6dc9
	call L_7004		;6dcc
	ld hl,0cb57h		;6dcf
	ld a,(0c007h)		;6dd2
	ld c,a			;6dd5
	and 01fh		;6dd6
	jr z,L_6DFB		;6dd8
	ld a,c			;6dda
	and 003h		;6ddb
	jr nz,L_6DF2		;6ddd
	ld a,c			;6ddf
	and 030h		;6de0
	ret z			;6de2
	push af			;6de3
	ld a,011h		;6de4
	call 09003h		;6de6   ; -> son2fm L_9003 o son2 L_9003
	pop af			;6de9
	ld a,(hl)			;6dea
	and 001h		;6deb
	ld (0cb90h),a		;6ded
	scf			;6df0
	ret			;6df1
L_6DF2:
	ld a,010h		;6df2
	call 09003h		;6df4   ; -> son2fm L_9003 o son2 L_9003
	ld a,(hl)			;6df7
	xor 001h		;6df8
	ld (hl),a			;6dfa
L_6DFB:
	xor a			;6dfb
	ret			;6dfc
L_6DFD:
	ld a,000h		;6dfd
	call L_704D		;6dff
	ret			;6e02
L_6E03:
	ld a,001h		;6e03
	call L_704D		;6e05
	ld a,002h		;6e08
	call L_704D		;6e0a
	ret			;6e0d
L_6E0E:
	ld a,007h		;6e0e
	call L_704D		;6e10
	ld a,008h		;6e13
	call L_704D		;6e15
	ret			;6e18
L_6E19:
	ld a,00bh		;6e19
	call L_704D		;6e1b
	ret			;6e1e
L_6E1F:
	ld a,00dh		;6e1f
	call L_704D		;6e21
	ret			;6e24
L_6E25:
	call L_6C51		;6e25
	ld a,009h		;6e28
	call L_704D		;6e2a
	ld a,00ah		;6e2d
	call L_704D		;6e2f
	ld hl,0cb54h		;6e32
	xor a			;6e35
	ld (hl),a			;6e36
	ret			;6e37
L_6E38:
	ld a,00ch		;6e38
	call L_704D		;6e3a
	ret			;6e3d
L_6E3E:
	ld a,00eh		;6e3e
	call L_704D		;6e40
	ret			;6e43
L_6E44:
	ld b,003h		;6e44
	ld hl,04040h		;6e46
L_6E49:
	push bc			;6e49
	push hl			;6e4a
	ld de,00040h		;6e4b
	ex de,hl			;6e4e
	ld bc,04040h		;6e4f
	ld a,000h		;6e52
	call 082afh		;6e54   ; -> carg2 copia
	pop hl			;6e57
	pop bc			;6e58
	ld de,04000h		;6e59
	add hl,de			;6e5c
	djnz L_6E49		;6e5d
	ret			;6e5f
L_6E60:
	call L_722E		;6e60
	call L_6E75		;6e63
	ld a,(0cb54h)		;6e66
	ld b,a			;6e69
	cp 005h		;6e6a
	jr z,L_6EA8		;6e6c
	call L_6E86		;6e6e
	jr nz,L_6E9D		;6e71
	or a			;6e73
	ret			;6e74
L_6E75:
	ld de,00080h		;6e75
	ld hl,(0cb67h)		;6e78
	ld a,h			;6e7b
	and a			;6e7c
	ret z			;6e7d
	add hl,de			;6e7e
	ld (0cb67h),hl		;6e7f
	ld (0cb65h),hl		;6e82
	ret			;6e85
L_6E86:
	ld de,(0cb55h)		;6e86
	ld hl,(0cb63h)		;6e8a
	add hl,de			;6e8d
	ld (0cb63h),hl		;6e8e
	ld a,h			;6e91
	ld hl,0cb54h		;6e92
	jr c,L_6E9A		;6e95
	and a			;6e97
	jr nz,L_6E9B		;6e98
L_6E9A:
	inc (hl)			;6e9a
L_6E9B:
	ld b,(hl)			;6e9b
	ret			;6e9c
L_6E9D:
	ld hl,(0cb63h)		;6e9d
	ld a,h			;6ea0
	neg		;6ea1
	ld (0c023h),a		;6ea3
	or a			;6ea6
	ret			;6ea7
L_6EA8:
	call L_6ED4		;6ea8
	ld de,0fff0h		;6eab
	ld hl,(0cb55h)		;6eae
	add hl,de			;6eb1
	ld a,h			;6eb2
	and a			;6eb3
	jr nz,L_6EB9		;6eb4
	ld hl,00100h		;6eb6
L_6EB9:
	ld (0cb55h),hl		;6eb9
	ld de,(0cb63h)		;6ebc
	add hl,de			;6ec0
	ld (0cb63h),hl		;6ec1
	ld b,h			;6ec4
	call L_6E9D		;6ec5
	ld a,b			;6ec8
	and a			;6ec9
	ret nz			;6eca
	ld hl,0c11ah		;6ecb
	xor a			;6ece
	ld (hl),a			;6ecf
	inc hl			;6ed0
	ld (hl),a			;6ed1
	scf			;6ed2
	ret			;6ed3
L_6ED4:
	call L_6494		;6ed4
	ld hl,(0c11ah)		;6ed7
	ld de,01388h		;6eda
	call 017e3h		;6edd   ; -> carr3a L_17E3
	ret nc			;6ee0
	ld a,002h		;6ee1
	ld hl,0c11eh		;6ee3
	call L_6738		;6ee6
	call L_679D		;6ee9
	ret			;6eec
L_6EED:
	call L_722E		;6eed
	call L_6F00		;6ef0
	call L_6F2B		;6ef3
	call L_6E9D		;6ef6
	ld a,(0cb54h)		;6ef9
	cp 003h		;6efc
	ccf			;6efe
	ret			;6eff
L_6F00:
	call L_6F22		;6f00
	ld hl,(0c11ah)		;6f03
	ld (0c037h),hl		;6f06
	call L_6362		;6f09
	call L_6719		;6f0c
	call L_6802		;6f0f
	call L_6483		;6f12
	call L_61E5		;6f15
	call L_6254		;6f18
	call L_6923		;6f1b
	call L_679D		;6f1e
	ret			;6f21
L_6F22:
	ld hl,00898h		;6f22
L_6F25:
	dec hl			;6f25
	ld a,l			;6f26
	or h			;6f27
	jr nz,L_6F25		;6f28
	ret			;6f2a
L_6F2B:
	ld de,(0c114h)		;6f2b
	nop			;6f2f
	nop			;6f30
	nop			;6f31
	srl d		;6f32
	rr e		;6f34
	xor a			;6f36
	ld hl,(0cb63h)		;6f37
	add hl,de			;6f3a
	jr nc,L_6F44		;6f3b
	ld a,(0cb54h)		;6f3d
	inc a			;6f40
	ld (0cb54h),a		;6f41
L_6F44:
	ld (0cb63h),hl		;6f44
	ret			;6f47
L_6F48:
	ld bc,00a00h		;6f48
	call L_6F5D		;6f4b
	ret			;6f4e
L_6F4F:
	ld bc,00402h		;6f4f
	call L_6F5D		;6f52
	ret			;6f55
L_6F56:
	ld bc,00301h		;6f56
	call L_6F5D		;6f59
	ret			;6f5c
L_6F5D:
	xor a			;6f5d
	ld (0cb52h),a		;6f5e
L_6F61:
	push bc			;6f61
	call L_6F7C		;6f62
	push hl			;6f65
	call L_6F91		;6f66
	pop hl			;6f69
	ld c,000h		;6f6a
	ld a,002h		;6f6c
	ld (0ca10h),a		;6f6e
	call L_746A		;6f71
	ld hl,0cb52h		;6f74
	inc (hl)			;6f77
	pop bc			;6f78
	djnz L_6F61		;6f79
	ret			;6f7b
L_6F7C:
	ld a,c			;6f7c
	ld hl,07351h		;6f7d
	call 08062h		;6f80   ; -> carg2 palabra_tabla
	ld a,(0cb52h)		;6f83
	call 0806bh		;6f86   ; -> carg2 suma_hl
	ld a,(hl)			;6f89
	ld hl,07357h		;6f8a
	call 08062h		;6f8d   ; -> carg2 palabra_tabla
	ret			;6f90
L_6F91:
	ld a,c			;6f91
	ld hl,0734bh		;6f92
	call 08062h		;6f95   ; -> carg2 palabra_tabla
	ex de,hl			;6f98
	ld a,(0cb52h)		;6f99
	add a,a			;6f9c
	add a,a			;6f9d
	add a,a			;6f9e
	add a,e			;6f9f
	ld e,a			;6fa0
	ret			;6fa1
L_6FA2:
	call L_6FE7		;6fa2
	xor a			;6fa5
	ld (0cb53h),a		;6fa6
L_6FA9:
	call L_6FD0		;6fa9
	call L_6FFA		;6fac
	call L_7466		;6faf
	ld hl,0cb53h		;6fb2
	inc (hl)			;6fb5
	ld a,(hl)			;6fb6
	cp 00ah		;6fb7
	call nz,L_6FA9		;6fb9
	ret			;6fbc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6fbd..0x6fd0  (19 bytes)
DATA_6FBD:
	defb 03ah,078h,0cbh,021h,047h,074h,0cdh,066h,074h,03ah,079h,0cbh,021h,04bh,074h,0cdh	; 6fbd  :x.!Gt.ft:y.!Kt.
	defb 066h,074h,0c9h	; 6fcd

; ======================================================================
; CODIGO 0x6fd0..0x7033  (99 bytes)
; ======================================================================


L_6FD0:
	ld a,(0cb53h)		;6fd0
	ld hl,0cb70h		;6fd3
	call 0806bh		;6fd6   ; -> carg2 suma_hl
	ld a,(hl)			;6fd9
	ld c,080h		;6fda
	and a			;6fdc
	jr z,L_6FE6		;6fdd
	ld c,0a0h		;6fdf
	dec a			;6fe1
	jr z,L_6FE6		;6fe2
	ld c,0c0h		;6fe4
L_6FE6:
	ret			;6fe6
L_6FE7:
	ld a,(0cb7fh)		;6fe7
	ld bc,00002h		;6fea
	and a			;6fed
	jr nz,L_6FF3		;6fee
	ld bc,00200h		;6ff0
L_6FF3:
	ld hl,0cb78h		;6ff3
	ld (hl),b			;6ff6
	inc hl			;6ff7
	ld (hl),c			;6ff8
	ret			;6ff9
L_6FFA:
	ld hl,073e9h		;6ffa
L_6FFD:
	ld a,(0cb53h)		;6ffd
	call 08062h		;7000   ; -> carg2 palabra_tabla
	ret			;7003
L_7004:
	xor a			;7004
	ld (0cb53h),a		;7005
L_7008:
	ld c,080h		;7008
	ld hl,0744fh		;700a
	call L_6FFD		;700d
	call L_7466		;7010
	ld hl,0cb53h		;7013
	inc (hl)			;7016
	ld a,(hl)			;7017
	cp 002h		;7018
	call nz,L_7008		;701a
	ret			;701d
L_701E:
	sub 080h		;701e
	ld hl,07033h		;7020
	call 08062h		;7023   ; -> carg2 palabra_tabla
	call L_7032		;7026
	ld hl,0cb5ch		;7029
	ld a,(hl)			;702c
	inc (hl)			;702d
	ld b,a			;702e
	jp L_7119		;702f
L_7032:
	jp (hl)			;7032

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7033..0x704d  (26 bytes)
DATA_7033:
	defb 037h,070h,042h,070h,03eh,005h,0cdh,04dh,070h,03eh,006h,0cdh,04dh,070h,0c9h,03eh	; 7033  7pBp>..Mp>..Mp.>
	defb 003h,0cdh,04dh,070h,03eh,004h,0cdh,04dh,070h,0c9h	; 7043  ..Mp>..Mp.

; ======================================================================
; CODIGO 0x704d..0x729f  (594 bytes)
; ======================================================================


L_704D:
	call L_7057		;704d
	call L_7063		;7050
	call 082afh		;7053   ; -> carg2 copia
	ret			;7056
L_7057:
	ld l,a			;7057
	ld h,000h		;7058
	add hl,hl			;705a
	add hl,hl			;705b
	add hl,hl			;705c
	ex de,hl			;705d
	ld hl,075cbh		;705e
	add hl,de			;7061
	ret			;7062
L_7063:
	ld a,(hl)			;7063
	inc hl			;7064
	inc hl			;7065
	ld c,(hl)			;7066
	inc hl			;7067
	ld b,(hl)			;7068
	inc hl			;7069
	ld e,(hl)			;706a
	inc hl			;706b
	ld d,(hl)			;706c
	inc hl			;706d
	ex af,af'			;706e
	ld a,(hl)			;706f
	inc hl			;7070
	ld h,(hl)			;7071
	ld l,a			;7072
	ex af,af'			;7073
	ret			;7074
L_7075:
	ld hl,0cb85h		;7075
	ld de,01010h		;7078
	ld b,006h		;707b
L_707D:
	ld a,002h		;707d
	ld (0ca10h),a		;707f
	ld a,(hl)			;7082
	add a,040h		;7083
	call L_7482		;7085
	ld c,008h		;7088
	ld a,b			;708a
	bit 0,a		;708b
	jr z,L_7091		;708d
	ld c,010h		;708f
L_7091:
	ld a,d			;7091
	add a,c			;7092
	ld d,a			;7093
	dec hl			;7094
	djnz L_707D		;7095
	ret			;7097
L_7098:
	ld de,0cb82h		;7098
	ld a,(de)			;709b
	ld b,a			;709c
	inc de			;709d
	ld a,(de)			;709e
	call L_70C4		;709f
	ld b,a			;70a2
	ld hl,0c184h		;70a3
	ld a,(hl)			;70a6
	call L_70CE		;70a7
	add a,b			;70aa
	call L_70E2		;70ab
	ld (hl),a			;70ae
	inc de			;70af
	inc hl			;70b0
	ld a,(de)			;70b1
	ld b,a			;70b2
	inc de			;70b3
	ld a,(de)			;70b4
	call L_70C4		;70b5
	add a,c			;70b8
	ld b,a			;70b9
	ld a,(hl)			;70ba
	call L_70CE		;70bb
	add a,b			;70be
	call L_70E2		;70bf
	ld (hl),a			;70c2
	ret			;70c3
L_70C4:
	exx			;70c4
	add a,a			;70c5
	ld c,a			;70c6
	add a,a			;70c7
	add a,a			;70c8
	add a,c			;70c9
	exx			;70ca
	add a,b			;70cb
	inc de			;70cc
	ret			;70cd
L_70CE:
	exx			;70ce
	ld b,a			;70cf
	and 00fh		;70d0
	ld c,a			;70d2
	ld a,b			;70d3
	rrca			;70d4
	rrca			;70d5
	rrca			;70d6
	rrca			;70d7
	and 00fh		;70d8
	add a,a			;70da
	ld b,a			;70db
	add a,a			;70dc
	add a,a			;70dd
	add a,b			;70de
	add a,c			;70df
	exx			;70e0
	ret			;70e1
L_70E2:
	ld bc,00000h		;70e2
	cp 03ch		;70e5
	jr c,L_70EC		;70e7
	sub 03ch		;70e9
	inc c			;70eb
L_70EC:
	cp 00ah		;70ec
	jr c,L_70F5		;70ee
	sub 00ah		;70f0
	inc b			;70f2
	jr L_70EC		;70f3
L_70F5:
	sla b		;70f5
	sla b		;70f7
	sla b		;70f9
	sla b		;70fb
	add a,b			;70fd
	ret			;70fe
L_70FF:
	call L_710C		;70ff
	ret nz			;7102
	call L_716D		;7103
	call L_7113		;7106
	ret c			;7109
	jr L_7146		;710a
L_710C:
	ld hl,0cb5bh		;710c
	ld a,(hl)			;710f
	dec (hl)			;7110
	and a			;7111
	ret			;7112
L_7113:
	ld hl,0cb5ch		;7113
	ld a,(hl)			;7116
	ld b,a			;7117
	inc (hl)			;7118
L_7119:
	call L_713B		;7119
	ld a,b			;711c
	ld l,a			;711d
	ld h,000h		;711e
	add hl,hl			;7120
	add hl,de			;7121
	ld a,(hl)			;7122
	inc a			;7123
	jr z,L_7139		;7124
	dec a			;7126
	ld (0cb5bh),a		;7127
	inc hl			;712a
	ld a,(hl)			;712b
	cp 080h		;712c
	jp nc,L_701E		;712e
	ld hl,07838h		;7131
	call 08062h		;7134   ; -> carg2 palabra_tabla
	or a			;7137
	ret			;7138
L_7139:
	scf			;7139
	ret			;713a
L_713B:
	ld a,(0cb69h)		;713b
	ld hl,07783h		;713e
	call 08062h		;7141   ; -> carg2 palabra_tabla
	ex de,hl			;7144
	ret			;7145
L_7146:
	ld a,(hl)			;7146
	inc a			;7147
	jr z,L_715E		;7148
	dec a			;714a
	inc hl			;714b
	ld c,(hl)			;714c
	inc hl			;714d
	ld b,(hl)			;714e
	ld (0cb5dh),a		;714f
	ld (0cb5eh),bc		;7152
	inc hl			;7156
	push hl			;7157
	call L_7163		;7158
	pop hl			;715b
	jr L_7146		;715c
L_715E:
	xor a			;715e
	ld (0cb61h),a		;715f
	ret			;7162
L_7163:
	call L_7180		;7163
	call L_71C4		;7166
	call L_71EE		;7169
	ret			;716c
L_716D:
	ld hl,0c780h		;716d
	xor a			;7170
	ld b,020h		;7171
	ld c,0e0h		;7173
L_7175:
	ld (hl),c			;7175
	inc hl			;7176
	inc hl			;7177
	ld (hl),a			;7178
	inc hl			;7179
	inc hl			;717a
	add a,004h		;717b
	djnz L_7175		;717d
	ret			;717f
L_7180:
	call L_7187		;7180
	call L_71A7		;7183
	ret			;7186
L_7187:
	ld hl,078f2h		;7187
	ld a,(0cb5dh)		;718a
	call 08062h		;718d   ; -> carg2 palabra_tabla
	ld a,(hl)			;7190
	inc hl			;7191
	push hl			;7192
	ld hl,0cb60h		;7193
	ld (hl),a			;7196
	inc hl			;7197
	ld b,(hl)			;7198
	add a,b			;7199
	ld (hl),a			;719a
	ld a,b			;719b
	ld l,a			;719c
	ld h,000h		;719d
	add hl,hl			;719f
	add hl,hl			;71a0
	ld de,0c780h		;71a1
	add hl,de			;71a4
	pop de			;71a5
	ret			;71a6
L_71A7:
	ld a,(0cb60h)		;71a7
	ld b,a			;71aa
L_71AB:
	ld a,(de)			;71ab
	ld c,a			;71ac
	ld a,(0cb5eh)		;71ad
	add a,c			;71b0
	ld (hl),a			;71b1
	inc hl			;71b2
	inc de			;71b3
	ld a,(de)			;71b4
	ld c,a			;71b5
	ld a,(0cb5fh)		;71b6
	add a,c			;71b9
	ld (hl),a			;71ba
	inc hl			;71bb
	inc hl			;71bc
	ld a,(de)			;71bd
	ld (hl),a			;71be
	inc hl			;71bf
	inc de			;71c0
	djnz L_71AB		;71c1
	ret			;71c3
L_71C4:
	call L_71CB		;71c4
	call 0151dh		;71c7   ; -> carr3a L_151D
	ret			;71ca
L_71CB:
	ld hl,07912h		;71cb
	ld a,(0cb5dh)		;71ce
	call 08062h		;71d1   ; -> carg2 palabra_tabla
	push hl			;71d4
	ld hl,0cb61h		;71d5
	ld a,(hl)			;71d8
	dec hl			;71d9
	sub (hl)			;71da
	ld b,a			;71db
	rrca			;71dc
	rrca			;71dd
	and 0c0h		;71de
	ld h,a			;71e0
	ld a,b			;71e1
	rrca			;71e2
	rrca			;71e3
	and 003h		;71e4
	ld l,a			;71e6
	ld de,000f0h		;71e7
	add hl,de			;71ea
	ex de,hl			;71eb
	pop hl			;71ec
	ret			;71ed
L_71EE:
	call L_71F5		;71ee
	call 01578h		;71f1   ; -> carr3a L_1578
	ret			;71f4
L_71F5:
	ld hl,07932h		;71f5
	ld a,(0cb5dh)		;71f8
	nop			;71fb
	call 08062h		;71fc   ; -> carg2 palabra_tabla
	push hl			;71ff
	ld hl,0cb61h		;7200
	ld a,(hl)			;7203
	dec hl			;7204
	sub (hl)			;7205
	ld b,a			;7206
	rrca			;7207
	rrca			;7208
	rrca			;7209
	and 0e0h		;720a
	ld h,a			;720c
	ld a,b			;720d
	rrca			;720e
	rrca			;720f
	rrca			;7210
	and 007h		;7211
	ld l,a			;7213
	ld de,000e8h		;7214
	add hl,de			;7217
	ex de,hl			;7218
	pop hl			;7219
	ret			;721a
L_721B:
	ld hl,079e7h		;721b
	ld de,000f0h		;721e
	call 0151dh		;7221   ; -> carr3a L_151D
	ld hl,079eeh		;7224
	ld de,000e8h		;7227
	call 01578h		;722a   ; -> carr3a L_1578
	ret			;722d
L_722E:
	call 01af1h		;722e   ; -> carr3a L_1AF1
	ld a,(0c115h)		;7231
	cp 00ah		;7234
	ld a,(0c003h)		;7236
	ld c,001h		;7239
	jr nc,L_7242		;723b
	ld a,(0c023h)		;723d
	ld c,010h		;7240
L_7242:
	and c			;7242
	ret z			;7243
	ld hl,079f7h		;7244
	call L_726A		;7247
	jr c,L_724F		;724a
	ld hl,07a17h		;724c
L_724F:
	ld de,0c780h		;724f
	ld bc,00020h		;7252
	ldir		;7255
	ld a,(0cb68h)		;7257
	ld c,a			;725a
	ld b,008h		;725b
	ld hl,0c781h		;725d
L_7260:
	ld a,(hl)			;7260
	sub c			;7261
	ld (hl),a			;7262
	ld de,00004h		;7263
	add hl,de			;7266
	djnz L_7260		;7267
	ret			;7269
L_726A:
	ld a,(0c060h)		;726a
	cp 00ch		;726d
	ret			;726f
L_7270:
	call L_727A		;7270
	call L_7288		;7273
	call L_7293		;7276
	ret			;7279
L_727A:
	ld a,001h		;727a
	ld (0faf6h),a		;727c
	ld de,072a3h		;727f
	ld hl,0f800h		;7282
	jp 08de9h		;7285   ; -> carg2 rle_vram0
L_7288:
	ld a,00bh		;7288
	ld bc,00010h		;728a
	ld hl,0f400h		;728d
	jp 08d1bh		;7290   ; -> carg2 rellena_vram
L_7293:
	ld hl,0729fh		;7293
	ld de,0c780h		;7296
	ld bc,00004h		;7299
	ldir		;729c
	ret			;729e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x729f..0x72ae  (15 bytes)
DATA_729F:
	defb 0e0h,000h,000h,000h,087h,080h,0c0h,0e0h,0f0h,0e0h,0c0h,080h,019h,000h,000h	; 729f  ...............

; ======================================================================
; CODIGO 0x72ae..0x72d2  (36 bytes)
; ======================================================================


L_72AE:
	call L_731A		;72ae
	ld hl,0cb70h		;72b1
	ld a,(0cb69h)		;72b4
	cp 008h		;72b7
	jr nc,$+49		;72b9
	ld b,a			;72bb
	ld e,a			;72bc
	ld d,000h		;72bd
	add hl,de			;72bf
	ld a,(hl)			;72c0
	bit 1,a		;72c1
	jr z,$+29		;72c3
	call L_7075		;72c5
	call L_75A7		;72c8
	ld a,(0cb62h)		;72cb
	ld c,a			;72ce
	call 08075h		;72cf   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x72d2..0x72e0  (14 bytes)
DATA_72D2:
	defb 0ech,072h,0f1h,072h,0f3h,072h,0f9h,072h,0fbh,072h,0fdh,072h,0fdh,072h	; 72d2  .r.r.r.r.r.r.r

; ======================================================================
; CODIGO 0x72e0..0x734b  (107 bytes)
; ======================================================================


L_72E0:
	ld a,b			;72e0
	inc a			;72e1
	ld (0cb69h),a		;72e2
	xor a			;72e5
	ld (0cb62h),a		;72e6
	scf			;72e9
L_72EA:
	ccf			;72ea
	ret			;72eb
L_72EC:
	call L_730C		;72ec
	jr L_72FD		;72ef
L_72F1:
	jr L_72FD		;72f1
L_72F3:
	call L_70FF		;72f3
	ret nc			;72f6
	jr L_72FD		;72f7
L_72F9:
	jr L_72FD		;72f9
L_72FB:
	jr L_7303		;72fb
L_72FD:
	ld hl,0cb62h		;72fd
	inc (hl)			;7300
	or a			;7301
	ret			;7302
L_7303:
	ld hl,0cb69h		;7303
	inc (hl)			;7306
	xor a			;7307
	ld (0cb62h),a		;7308
	ret			;730b
L_730C:
	ld hl,0cb5bh		;730c
	ld de,0cb5ch		;730f
	ld bc,00006h		;7312
	xor a			;7315
	ld (hl),a			;7316
	ldir		;7317
	ret			;7319
L_731A:
	ld a,(0c003h)		;731a
	and 07fh		;731d
	ret nz			;731f
	ld a,r		;7320
	and 001h		;7322
	ret nz			;7324
	ld a,(0c103h)		;7325
	call L_7339		;7328
	cp 014h		;732b
	ret nc			;732d
	ld hl,0c103h		;732e
	ld a,(hl)			;7331
	add a,001h		;7332
	daa			;7334
	ld (hl),a			;7335
	jp 01f6ch		;7336   ; -> carr3a L_1F6C
L_7339:
	ld b,a			;7339
	and 00fh		;733a
	ld c,a			;733c
	ld a,b			;733d
	rrca			;733e
	rrca			;733f
	rrca			;7340
	rrca			;7341
	and 00fh		;7342
	add a,a			;7344
	ld b,a			;7345
	add a,a			;7346
	add a,a			;7347
	add a,b			;7348
	add a,c			;7349
	ret			;734a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x734b..0x7466  (283 bytes)
DATA_734B:
	defb 000h,098h,008h,008h,000h,098h,069h,073h,073h,073h,076h,073h,07ah,073h,088h,073h	; 734b  ......isssvszs.s
	defb 096h,073h,0a4h,073h,0afh,073h,0bah,073h,0c5h,073h,0d1h,073h,0ddh,073h,000h,001h	; 735b  .s.s.s.s.s.s.s..
	defb 001h,001h,001h,001h,001h,001h,001h,002h,003h,004h,005h,006h,007h,007h,008h,060h	; 736b  ...............`
	defb 064h,064h,064h,064h,064h,064h,064h,064h,064h,064h,064h,061h,0ffh,066h,068h,068h	; 737b  ddddddddddda.fhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,065h,0ffh,062h,067h,067h,067h,067h	; 738b  hhhhhhhhhe.bgggg
	defb 067h,067h,067h,067h,067h,067h,067h,063h,0ffh,060h,064h,064h,064h,064h,064h,064h	; 739b  gggggggc.`dddddd
	defb 064h,064h,061h,0ffh,066h,068h,068h,069h,068h,068h,069h,068h,068h,065h,0ffh,062h	; 73ab  dda.fhhihhihhe.b
	defb 067h,067h,067h,067h,067h,067h,067h,067h,063h,0ffh,060h,064h,064h,064h,064h,064h	; 73bb  ggggggggc.`ddddd
	defb 064h,064h,064h,064h,061h,0ffh,066h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 73cb  dddda.fhhhhhhhhh
	defb 065h,0ffh,062h,067h,067h,067h,067h,067h,067h,067h,067h,067h,063h,0ffh,0fdh,073h	; 73db  e.bgggggggggc..s
	defb 00ah,074h,016h,074h,01eh,074h,02bh,074h,034h,074h,03bh,074h,042h,074h,047h,074h	; 73eb  .t.t.t+t4t.tBtGt
	defb 04bh,074h,0a8h,008h,017h,009h,00eh,007h,01dh,006h,012h,00fh,00eh,014h,0ffh,0a8h	; 73fb  Kt..............
	defb 010h,017h,009h,00eh,007h,01dh,012h,005h,001h,012h,0ffh,0a8h,018h,002h,012h,005h	; 740b  ................
	defb 001h,00bh,0ffh,0a8h,020h,013h,015h,013h,010h,005h,00eh,014h,009h,00fh,00eh,0ffh	; 741b  .... ...........
	defb 0a8h,028h,005h,00eh,007h,009h,00eh,005h,0ffh,0a8h,030h,007h,005h,001h,012h,0ffh	; 742b  .(........0.....
	defb 0a8h,038h,014h,009h,012h,005h,0ffh,0a8h,040h,00fh,00bh,0ffh,0d8h,038h,013h,0ffh	; 743b  .8......@....8..
	defb 0f0h,038h,012h,0ffh,053h,074h,05ch,074h,0a8h,008h,012h,005h,010h,001h,009h,012h	; 744b  .8..St\t........
	defb 0ffh,0a8h,010h,005h,00eh,004h,0ffh,07eh,032h,010h,0cah	; 745b  .......~2..

; ======================================================================
; CODIGO 0x7466..0x7559  (243 bytes)
; ======================================================================


L_7466:
	ld d,(hl)			;7466
	inc hl			;7467
	ld e,(hl)			;7468
	inc hl			;7469
L_746A:
	ld a,(hl)			;746a
	inc hl			;746b
	ld b,a			;746c
	inc b			;746d
	jr z,L_747D		;746e
	inc b			;7470
	jr z,L_7466		;7471
	add a,c			;7473
	call L_7482		;7474
	ld a,d			;7477
	add a,008h		;7478
	ld d,a			;747a
	jr L_746A		;747b
L_747D:
	xor a			;747d
	ld (0ca10h),a		;747e
	ret			;7481
L_7482:
	push bc			;7482
	push hl			;7483
	push de			;7484
	call L_7494		;7485
	ld bc,00808h		;7488
	ld a,001h		;748b
	call 082afh		;748d   ; -> carg2 copia
	pop de			;7490
	pop hl			;7491
	pop bc			;7492
	ret			;7493
L_7494:
	ld b,a			;7494
	ld hl,00000h		;7495
	ld a,(0ca10h)		;7498
	and a			;749b
	jr z,L_74A8		;749c
	sub 001h		;749e
	ld hl,00040h		;74a0
	jr z,L_74A8		;74a3
	ld hl,00080h		;74a5
L_74A8:
	ld a,b			;74a8
	add a,a			;74a9
	add a,a			;74aa
	add a,a			;74ab
	add a,h			;74ac
	ld h,a			;74ad
	ld a,b			;74ae
	and 0e0h		;74af
	rrca			;74b1
	rrca			;74b2
	add a,l			;74b3
	ld l,a			;74b4
	ret			;74b5
L_74B6:
	call 0045fh		;74b6   ; -> carr3a L_045F
	ld a,001h		;74b9
	ld (0faf6h),a		;74bb
	ld c,003h		;74be
	ld de,00020h		;74c0
	call L_74DB		;74c3
	ld c,00ah		;74c6
	ld de,00028h		;74c8
	call L_74DB		;74cb
	ld c,00bh		;74ce
	ld de,00030h		;74d0
	call L_74DB		;74d3
	xor a			;74d6
	ld (0faf6h),a		;74d7
	ret			;74da
L_74DB:
	ld b,020h		;74db
	ld hl,0d080h		;74dd
	jp 083d2h		;74e0   ; -> carg2 pinta_letras
L_74E3:
	xor a			;74e3
	ld c,000h		;74e4
	ld (0cb58h),a		;74e6
	ld hl,0c139h		;74e9
	ld de,0cb70h		;74ec
L_74EF:
	ld a,(de)			;74ef
	bit 1,a		;74f0
	call nz,L_751F		;74f2
	inc de			;74f5
	inc hl			;74f6
	ld a,(0cb58h)		;74f7
	inc a			;74fa
	ld (0cb58h),a		;74fb
	cp 003h		;74fe
	jr nz,L_74EF		;7500
	ld a,(de)			;7502
	bit 1,a		;7503
	call nz,L_7533		;7505
	inc de			;7508
	inc hl			;7509
	ld a,(de)			;750a
	bit 1,a		;750b
	call nz,L_754C		;750d
	inc de			;7510
	inc hl			;7511
	ld a,(de)			;7512
	bit 1,a		;7513
	call nz,L_7556		;7515
	inc de			;7518
	ld a,(de)			;7519
	bit 1,a		;751a
	jr nz,$+62		;751c
	ret			;751e
L_751F:
	ld (hl),c			;751f
	ld a,(0cb58h)		;7520
	and a			;7523
	ret nz			;7524
	push de			;7525
	push hl			;7526
	push bc			;7527
	ld a,(0cb70h)		;7528
	and a			;752b
	call nz,022f0h		;752c   ; -> carr3a L_22F0
	pop bc			;752f
	pop hl			;7530
	pop de			;7531
	ret			;7532
L_7533:
	ld (hl),c			;7533
	exx			;7534
	ld hl,00000h		;7535
	ld (0c131h),hl		;7538
	exx			;753b
	push de			;753c
	push hl			;753d
	push bc			;753e
	ld a,(0cb73h)		;753f
	and a			;7542
	jr z,L_7548		;7543
	call 0230ah		;7545   ; -> carr3a L_230A
L_7548:
	pop bc			;7548
	pop hl			;7549
	pop de			;754a
	ret			;754b
L_754C:
	ld (hl),c			;754c
	exx			;754d
	ld hl,00000h		;754e
	ld (0c133h),hl		;7551
	exx			;7554
	ret			;7555
L_7556:
	ld (hl),005h		;7556
	ret			;7558

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7559..0x755a  (1 bytes)
DATA_7559:
	defb 0c9h	; 7559

; ======================================================================
; CODIGO 0x755a..0x75c6  (108 bytes)
; ======================================================================


L_755A:
	xor a			;755a
	ld hl,0c129h		;755b
	ld de,0c12ah		;755e
	ld bc,00007h		;7561
	ld (hl),a			;7564
	ldir		;7565
	ld hl,0c135h		;7567
	ld de,0c136h		;756a
	ld bc,00003h		;756d
	ld (hl),a			;7570
	ldir		;7571
	ld a,(0cb7fh)		;7573
	ld (0c352h),a		;7576
	call L_5DD1		;7579
	ret			;757c
L_757D:
	ld hl,0c135h		;757d
	ld a,(hl)			;7580
	inc hl			;7581
	or (hl)			;7582
	inc hl			;7583
	or (hl)			;7584
	inc hl			;7585
	or (hl)			;7586
	and a			;7587
	ld a,001h		;7588
	jr nz,L_758D		;758a
	xor a			;758c
L_758D:
	ld (0cb76h),a		;758d
	ld de,0c139h		;7590
	ld hl,0cb70h		;7593
	ld b,005h		;7596
L_7598:
	ld a,(de)			;7598
	and a			;7599
	jr z,L_759D		;759a
	inc (hl)			;759c
L_759D:
	inc hl			;759d
	inc de			;759e
	djnz L_7598		;759f
	ld a,(de)			;75a1
	cp 005h		;75a2
	ret nc			;75a4
	inc (hl)			;75a5
	ret			;75a6
L_75A7:
	ld de,0cb80h		;75a7
	ld hl,075c6h		;75aa
	ld b,006h		;75ad
L_75AF:
	ld a,(de)			;75af
	inc a			;75b0
	ld c,a			;75b1
	ld a,b			;75b2
	cp 006h		;75b3
	ld a,c			;75b5
	jr nz,L_75B9		;75b6
	add a,a			;75b8
L_75B9:
	ld c,(hl)			;75b9
	cp c			;75ba
	jr c,L_75BF		;75bb
	ld a,000h		;75bd
L_75BF:
	ld (de),a			;75bf
	ret c			;75c0
	inc hl			;75c1
	inc de			;75c2
	djnz L_75AF		;75c3
	ret			;75c5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x75c6..0x7a37  (1137 bytes)
DATA_75C6:
	defb 00ah,00ah,00ah,006h,00ah,001h,000h,030h,060h,048h,050h,040h,000h,005h,000h,030h	; 75c6  .......0`HP@...0
	defb 018h,040h,020h,040h,040h,005h,000h,030h,030h,040h,038h,040h,080h,001h,000h,030h	; 75d6  .@ @@..00@8@...0
	defb 018h,048h,058h,040h,008h,001h,000h,030h,018h,048h,090h,040h,020h,001h,000h,030h	; 75e6  .HX@...0.H.@ ..0
	defb 018h,048h,058h,040h,038h,001h,000h,030h,018h,048h,090h,040h,050h,004h,000h,040h	; 75f6  .HX@8..0.H.@P..@
	defb 068h,040h,098h,000h,098h,004h,000h,010h,068h,070h,000h,040h,098h,001h,000h,040h	; 7606  h@......hp.@...@
	defb 068h,000h,098h,040h,098h,001h,000h,010h,068h,040h,098h,070h,000h,004h,000h,018h	; 7616  h..@....h@.p....
	defb 050h,040h,098h,008h,008h,001h,000h,018h,050h,008h,008h,040h,098h,004h,000h,020h	; 7626  P@......P..@...
	defb 058h,040h,098h,000h,098h,001h,000h,020h,058h,000h,098h,040h,098h,063h,076h,075h	; 7636  X@..... X..@.cvu
	defb 076h,087h,076h,099h,076h,0abh,076h,0bdh,076h,0cfh,076h,0e1h,076h,0f3h,076h,005h	; 7646  v.v.v.v.v.v.v.v.
	defb 077h,017h,077h,029h,077h,03bh,077h,04dh,077h,05fh,077h,071h,077h,001h,002h,023h	; 7656  w.w)w.wMw_wqw..#
	defb 002h,004h,045h,004h,007h,077h,008h,003h,000h,009h,000h,070h,00ch,000h,040h,001h	; 7666  ..E..w.....p..@.
	defb 002h,023h,002h,004h,045h,004h,007h,077h,008h,003h,000h,009h,000h,007h,00ch,000h	; 7676  .#..E..w........
	defb 004h,001h,003h,040h,002h,005h,060h,004h,007h,070h,008h,003h,000h,009h,000h,070h	; 7686  ...@..`..p.....p
	defb 00ch,000h,040h,001h,000h,004h,002h,000h,007h,004h,003h,027h,008h,003h,000h,009h	; 7696  ..@........'....
	defb 002h,070h,00ch,001h,040h,001h,003h,034h,002h,005h,056h,004h,003h,050h,008h,003h	; 76a6  .p..@..4..V..P..
	defb 000h,009h,004h,060h,00ch,000h,003h,001h,000h,030h,002h,000h,040h,004h,000h,050h	; 76b6  ...`.....0..@..P
	defb 008h,003h,000h,009h,000h,070h,00ch,002h,072h,001h,000h,030h,002h,000h,050h,004h	; 76c6  .....p..r..0..P.
	defb 000h,004h,008h,003h,000h,009h,003h,017h,00ch,004h,044h,001h,003h,050h,002h,004h	; 76d6  ..........D..P..
	defb 060h,004h,004h,045h,008h,003h,000h,009h,006h,067h,00ch,002h,013h,001h,000h,030h	; 76e6  `..E.....g.....0
	defb 002h,000h,050h,004h,001h,071h,008h,003h,000h,009h,003h,033h,00ch,002h,022h,001h	; 76f6  ..P..q.....3..".
	defb 003h,050h,002h,005h,070h,004h,007h,071h,008h,003h,000h,009h,005h,070h,00ch,003h	; 7706  .P..p..q.....p..
	defb 050h,001h,003h,033h,002h,005h,055h,004h,007h,077h,008h,003h,000h,009h,005h,055h	; 7716  P..3..U..w.....U
	defb 00ch,003h,033h,001h,000h,014h,002h,000h,026h,004h,002h,027h,008h,003h,000h,009h	; 7726  ..3.....&..'....
	defb 005h,032h,00ch,003h,011h,001h,002h,000h,002h,004h,070h,004h,001h,004h,008h,003h	; 7736  .2........p.....
	defb 000h,009h,000h,030h,00ch,001h,003h,001h,000h,004h,002h,000h,005h,004h,002h,017h	; 7746  ...0............
	defb 008h,003h,000h,009h,003h,027h,00ch,000h,003h,001h,004h,045h,002h,002h,071h,004h	; 7756  .....'.....E..q.
	defb 005h,056h,008h,003h,000h,009h,000h,040h,00ch,000h,030h,001h,000h,004h,002h,004h	; 7766  .V.....@..0.....
	defb 070h,004h,005h,056h,008h,003h,000h,009h,003h,017h,00ch,003h,050h,091h,077h,0aah	; 7776  p..V........P.w.
	defb 077h,0c3h,077h,0dch,077h,0f5h,077h,00eh,078h,027h,078h,010h,010h,010h,011h,010h	; 7786  w.w.w.w.x'x.....
	defb 010h,010h,011h,010h,010h,010h,011h,010h,010h,010h,011h,010h,010h,010h,011h,010h	; 7796  ................
	defb 010h,010h,011h,0ffh,010h,00eh,010h,00fh,010h,00eh,010h,00fh,010h,00eh,010h,00fh	; 77a6  ................
	defb 010h,00eh,010h,00fh,010h,00eh,010h,00fh,010h,00eh,010h,00fh,0ffh,010h,00ch,010h	; 77b6  ................
	defb 00dh,010h,00ch,010h,00dh,010h,00ch,010h,00dh,010h,00ch,010h,00dh,010h,00ch,010h	; 77c6  ................
	defb 00dh,010h,00ch,010h,00dh,0ffh,010h,00ah,010h,00bh,010h,00ah,010h,00bh,010h,00ah	; 77d6  ................
	defb 010h,00bh,010h,00ah,010h,00bh,010h,00ah,010h,00bh,010h,00ah,010h,00bh,0ffh,010h	; 77e6  ................
	defb 006h,010h,007h,010h,006h,010h,007h,010h,006h,010h,007h,010h,006h,010h,007h,010h	; 77f6  ................
	defb 006h,010h,007h,010h,006h,010h,007h,0ffh,010h,008h,010h,009h,010h,008h,010h,009h	; 7806  ................
	defb 010h,008h,010h,009h,010h,008h,010h,009h,010h,008h,010h,009h,010h,008h,010h,009h	; 7816  ................
	defb 0ffh,030h,000h,001h,080h,030h,001h,030h,002h,030h,003h,001h,081h,030h,004h,060h	; 7826  .0...0.0.0...0.`
	defb 005h,0ffh,05ch,078h,069h,078h,076h,078h,083h,078h,090h,078h,09dh,078h,0aah,078h	; 7836  ..\xixvx.x.x.x.x
	defb 0b1h,078h,0b8h,078h,0bfh,078h,0c6h,078h,0cdh,078h,0d4h,078h,0dbh,078h,0e2h,078h	; 7846  .x.x.x.x.x.x.x.x
	defb 0e6h,078h,0eah,078h,0eeh,078h,000h,050h,068h,000h,050h,09ch,006h,080h,065h,006h	; 7856  .x.x.x.Ph.P...e.
	defb 080h,09dh,0ffh,001h,050h,068h,001h,050h,09ch,007h,080h,065h,007h,080h,09dh,0ffh	; 7866  ....Ph.P...e....
	defb 002h,050h,068h,002h,050h,09ch,008h,080h,065h,008h,080h,09dh,0ffh,003h,050h,068h	; 7876  .Ph.P...e.....Ph
	defb 003h,050h,09ch,009h,080h,065h,009h,080h,09dh,0ffh,004h,050h,068h,004h,050h,09ch	; 7886  .P...e.....Ph.P.
	defb 00ah,080h,065h,00ah,080h,09dh,0ffh,005h,050h,068h,005h,050h,09ch,00bh,088h,065h	; 7896  ..e.....Ph.P...e
	defb 00bh,088h,09dh,0ffh,00eh,07bh,094h,00eh,07ah,076h,0ffh,00fh,07bh,094h,00fh,07ah	; 78a6  .....{..zv..{..z
	defb 076h,0ffh,00eh,07bh,094h,00eh,07ah,076h,0ffh,00fh,07bh,094h,00fh,07ah,076h,0ffh	; 78b6  v..{..zv..{..zv.
	defb 00eh,07bh,094h,00ch,07dh,072h,0ffh,00fh,07bh,094h,00dh,07dh,072h,0ffh,00eh,07bh	; 78c6  .{..}r..{..}r..{
	defb 094h,00ch,07dh,072h,0ffh,00fh,07bh,094h,00dh,07dh,072h,0ffh,00ch,07ah,0b0h,0ffh	; 78d6  ..}r..{..}r..z..
	defb 00dh,07ah,0b0h,0ffh,00eh,07dh,052h,0ffh,00fh,07dh,052h,0ffh,0d9h,079h,0d9h,079h	; 78e6  .z...}R..}R..y.y
	defb 0d9h,079h,0d9h,079h,0d9h,079h,0d9h,079h,0e2h,079h,0e2h,079h,0e2h,079h,0e2h,079h	; 78f6  .y.y.y.y.y.y.y.y
	defb 0e2h,079h,0d9h,079h,0d9h,079h,0d9h,079h,0d9h,079h,0d9h,079h,052h,079h,057h,079h	; 7906  .y.y.y.y.y.yRyWy
	defb 05ch,079h,061h,079h,066h,079h,06bh,079h,070h,079h,073h,079h,076h,079h,079h,079h	; 7916  \yayfykypysyvyyy
	defb 07ch,079h,07fh,079h,084h,079h,089h,079h,08eh,079h,093h,079h,098h,079h,09dh,079h	; 7926  |y.y.y.y.y.y.y.y
	defb 0a2h,079h,0a7h,079h,098h,079h,0ach,079h,0b1h,079h,0b4h,079h,0b7h,079h,0bah,079h	; 7936  .y.y.y.y.y.y.y.y
	defb 0bdh,079h,0c0h,079h,0c5h,079h,0cah,079h,0cfh,079h,0d4h,079h,064h,099h,09ah,09bh	; 7946  .y.y.y.y.y.yd...
	defb 09ch,064h,09dh,09eh,09fh,0a0h,064h,0a1h,0a2h,0a3h,0a4h,064h,0a5h,0a6h,0a7h,0a8h	; 7956  .d....d....d....
	defb 064h,0a9h,0aah,0abh,0ach,064h,0adh,0aeh,0afh,0b0h,062h,0b1h,0b2h,062h,0b3h,0b4h	; 7966  d....d....b..b..
	defb 062h,0b5h,0b6h,062h,0b7h,0b8h,062h,0b9h,0bah,064h,0bbh,0bch,0bdh,0beh,064h,0bfh	; 7976  b..b..b..d....d.
	defb 0c0h,0c1h,0c2h,064h,0c3h,0c4h,0c1h,0c2h,064h,0c5h,0c6h,0c7h,0c8h,064h,0c9h,0cah	; 7986  ...d....d....d..
	defb 0c7h,0c8h,064h,0b2h,0b3h,0b4h,0b5h,064h,0b6h,0b7h,0b8h,0b9h,064h,0bah,0b3h,0bbh	; 7996  ..d....d....d...
	defb 0bch,064h,0b6h,0b7h,0bdh,0b9h,064h,0beh,0bfh,0c0h,0c1h,062h,0c2h,0c3h,062h,0c4h	; 79a6  .d....d....b..b.
	defb 0c5h,062h,0c6h,0c7h,062h,0c8h,0c9h,062h,0cah,0cbh,064h,0cch,0cdh,0ceh,0cfh,064h	; 79b6  .b..b..b..d....d
	defb 0d0h,0d1h,0d2h,0d3h,064h,0d4h,0d5h,0d2h,0d3h,064h,0d6h,0d7h,0d8h,0d9h,064h,0dah	; 79c6  ....d....d....d.
	defb 0dbh,0d8h,0d9h,004h,0e0h,0f8h,0e0h,0f8h,0f0h,0f8h,0f0h,0f8h,002h,0f0h,0f8h,0f0h	; 79d6  ................
	defb 0f8h,066h,093h,094h,095h,096h,097h,098h,068h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h	; 79e6  .f......h.......
	defb 0b1h,047h,060h,000h,000h,047h,060h,004h,000h,063h,05eh,000h,000h,063h,05eh,004h	; 79f6  .G`..G`..c^..c^.
	defb 000h,047h,090h,008h,000h,047h,090h,00ch,000h,05fh,090h,010h,000h,05fh,090h,014h	; 7a06  .G...G..._..._..
	defb 000h,047h,062h,000h,000h,047h,062h,004h,000h,063h,060h,000h,000h,063h,060h,004h	; 7a16  .Gb..Gb..c`..c`.
	defb 000h,047h,090h,008h,000h,047h,090h,00ch,000h,05fh,090h,010h,000h,05fh,090h,014h	; 7a26  .G...G..._..._..
	defb 000h	; 7a36

; ======================================================================
; CODIGO 0x7a37..0x7a38  (1 bytes)
; ======================================================================


L_7A37:
	ret			;7a37

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7a38..0x7a3c  (4 bytes)
DATA_7A38:
	defb 0cdh,069h,07dh,0c9h	; 7a38

; ======================================================================
; CODIGO 0x7a3c..0x7ba3  (359 bytes)
; ======================================================================


L_7A3C:
	ld a,(0c432h)		;7a3c
	and a			;7a3f
	ret nz			;7a40
	ld a,(0c420h)		;7a41
	and a			;7a44
	ret nz			;7a45
	call L_7A53		;7a46
	call L_7A6D		;7a49
	call L_7B05		;7a4c
	call L_7D28		;7a4f
	ret			;7a52
L_7A53:
	ld hl,0ca33h		;7a53
	ld a,(0c101h)		;7a56
	cp (hl)			;7a59
	ld (hl),a			;7a5a
	ret z			;7a5b
L_7A5C:
	xor a			;7a5c
	ld (0ca34h),a		;7a5d
	ld (0ca30h),a		;7a60
	ld (0ca50h),a		;7a63
	ld (0ca70h),a		;7a66
	ld (0ca90h),a		;7a69
	ret			;7a6c
L_7A6D:
	ld a,(0ca34h)		;7a6d
	and a			;7a70
	ret nz			;7a71
	ld de,0c800h		;7a72
	ld a,(0ca30h)		;7a75
	ld b,a			;7a78
	add a,a			;7a79
	add a,b			;7a7a
	ld l,a			;7a7b
	ld h,000h		;7a7c
	add hl,de			;7a7e
	ld a,(hl)			;7a7f
	ld b,a			;7a80
	and 00fh		;7a81
	ld c,a			;7a83
	call L_7ACB		;7a84
	call c,L_7AE7		;7a87
	ld a,b			;7a8a
	and 080h		;7a8b
	ld b,a			;7a8d
	inc hl			;7a8e
	ld e,(hl)			;7a8f
	inc hl			;7a90
	ld d,(hl)			;7a91
	call L_7AE3		;7a92
	ret c			;7a95
	ld hl,(0c112h)		;7a96
	call 017e3h		;7a99   ; -> carr3a L_17E3
	ret c			;7a9c
	ld a,(0ca31h)		;7a9d
	cp 003h		;7aa0
	jr nc,L_7AD7		;7aa2
	exx			;7aa4
	call L_7ADC		;7aa5
	exx			;7aa8
	ld de,00004h		;7aa9
	add hl,de			;7aac
	ex de,hl			;7aad
	call L_7AF5		;7aae
	ld (hl),c			;7ab1
	inc l			;7ab2
	inc l			;7ab3
	inc l			;7ab4
	ld (hl),e			;7ab5
	inc hl			;7ab6
	ld (hl),d			;7ab7
	inc hl			;7ab8
	ld a,b			;7ab9
	ld de,00001h		;7aba
	and a			;7abd
	jr z,L_7AC3		;7abe
	ld de,00000h		;7ac0
L_7AC3:
	ld (hl),e			;7ac3
	inc hl			;7ac4
	ld (hl),d			;7ac5
	ld hl,0ca46h		;7ac6
	inc (hl)			;7ac9
	ret			;7aca
L_7ACB:
	dec a			;7acb
	ret nz			;7acc
	ld a,(0c047h)		;7acd
	cp 003h		;7ad0
	jr z,L_7AD5		;7ad2
	scf			;7ad4
L_7AD5:
	ccf			;7ad5
	ret			;7ad6
L_7AD7:
	ld hl,0ca30h		;7ad7
	inc (hl)			;7ada
	ret			;7adb
L_7ADC:
	ld hl,0ca30h		;7adc
	inc (hl)			;7adf
	inc l			;7ae0
	inc (hl)			;7ae1
	ret			;7ae2
L_7AE3:
	inc hl			;7ae3
	ld a,(hl)			;7ae4
	inc a			;7ae5
	ret nz			;7ae6
L_7AE7:
	xor a			;7ae7
	ld hl,0ca30h		;7ae8
	ld (hl),a			;7aeb
	ld (0ca46h),a		;7aec
	inc a			;7aef
	ld (0ca34h),a		;7af0
	scf			;7af3
	ret			;7af4
L_7AF5:
	ld hl,0ca50h		;7af5
	ld a,(hl)			;7af8
	and a			;7af9
	ret z			;7afa
	ld hl,0ca70h		;7afb
	ld a,(hl)			;7afe
	and a			;7aff
	ret z			;7b00
	ld hl,0ca90h		;7b01
	ret			;7b04
L_7B05:
	ld ix,0cab0h		;7b05
	ld hl,0ca50h		;7b09
	ld a,(hl)			;7b0c
	and a			;7b0d
	jr z,L_7B1B		;7b0e
	push hl			;7b10
	call L_7B3F		;7b11
	call L_7B5C		;7b14
	pop hl			;7b17
	call L_7B73		;7b18
L_7B1B:
	ld hl,0ca70h		;7b1b
	ld a,(hl)			;7b1e
	and a			;7b1f
	jr z,L_7B2D		;7b20
	push hl			;7b22
	call L_7B3F		;7b23
	call L_7B5C		;7b26
	pop hl			;7b29
	call L_7B73		;7b2a
L_7B2D:
	ld hl,0ca90h		;7b2d
	ld a,(hl)			;7b30
	and a			;7b31
	ret z			;7b32
	push hl			;7b33
	call L_7B3F		;7b34
	call L_7B5C		;7b37
	pop hl			;7b3a
	call L_7B73		;7b3b
	ret			;7b3e
L_7B3F:
	ld a,(hl)			;7b3f
	ld (0cab0h),a		;7b40
	inc l			;7b43
	ld c,(hl)			;7b44
	inc l			;7b45
	ld b,(hl)			;7b46
	inc l			;7b47
	ld e,(hl)			;7b48
	inc l			;7b49
	ld d,(hl)			;7b4a
	ld (0cac5h),bc		;7b4b
	ld (0cac7h),de		;7b4f
	inc l			;7b53
	ld c,(hl)			;7b54
	inc l			;7b55
	ld b,(hl)			;7b56
	ld (0cad1h),bc		;7b57
	ret			;7b5b
L_7B5C:
	ld a,(0c101h)		;7b5c
	ld (0cacdh),a		;7b5f
	call 010bdh		;7b62   ; -> carr3a L_10BD
	call L_7D6E		;7b65
	call L_7BBB		;7b68
	call 012dch		;7b6b   ; -> carr3a L_12DC
	ld a,b			;7b6e
	ld (0cab4h),a		;7b6f
	ret			;7b72
L_7B73:
	ld de,00001h		;7b73
	add hl,de			;7b76
	ld bc,(0cac5h)		;7b77
	ld de,(0cac7h)		;7b7b
	ld (hl),c			;7b7f
	inc l			;7b80
	ld (hl),b			;7b81
	inc l			;7b82
	ld (hl),e			;7b83
	inc l			;7b84
	ld (hl),d			;7b85
	inc l			;7b86
	inc l			;7b87
	inc l			;7b88
	ld a,(0cad3h)		;7b89
	ld (hl),a			;7b8c
	inc l			;7b8d
	ld de,(0cad4h)		;7b8e
	ld (hl),e			;7b92
	inc l			;7b93
	ld (hl),d			;7b94
	inc l			;7b95
	ld a,(0cab4h)		;7b96
	ld (hl),a			;7b99
	inc l			;7b9a
	ld de,(0cacfh)		;7b9b
	ld (hl),e			;7b9f
	inc l			;7ba0
	ld (hl),d			;7ba1
	ret			;7ba2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7ba3..0x7bbb  (24 bytes)
DATA_7BA3:
	defb 0afh,077h,0c9h,0e5h,02ah,015h,0c1h,029h,029h,044h,0e1h,0e5h,02ch,02ch,02ch,07eh	; 7ba3  .w..*..))D..,,,~
	defb 090h,077h,02ch,030h,001h,035h,0e1h,0c9h	; 7bb3  .w,0.5..

; ======================================================================
; CODIGO 0x7bbb..0x7c26  (107 bytes)
; ======================================================================


L_7BBB:
	ld a,(0c190h)		;7bbb
	and a			;7bbe
	jr z,L_7BE6		;7bbf
	cp 00fh		;7bc1
	jr nc,L_7BE6		;7bc3
	dec a			;7bc5
	ld hl,07c26h		;7bc6
	add a,a			;7bc9
	call 0806bh		;7bca   ; -> carg2 suma_hl
	exx			;7bcd
	ld a,d			;7bce
	exx			;7bcf
	sub 03ah		;7bd0
	ld e,(hl)			;7bd2
	inc hl			;7bd3
	ld d,(hl)			;7bd4
	cp e			;7bd5
	jr nc,L_7BE6		;7bd6
	ld hl,05484h		;7bd8
	ld c,a			;7bdb
	ld a,e			;7bdc
	sub c			;7bdd
	call 0806bh		;7bde   ; -> carg2 suma_hl
	ld a,d			;7be1
	ld d,(hl)			;7be2
	sub d			;7be3
	jr L_7BF3		;7be4
L_7BE6:
	exx			;7be6
	ld a,d			;7be7
	exx			;7be8
	sub 03ah		;7be9
	ld b,a			;7beb
	ld hl,05443h		;7bec
	call 0806bh		;7bef   ; -> carg2 suma_hl
	ld a,(hl)			;7bf2
L_7BF3:
	ld l,a			;7bf3
	ld h,000h		;7bf4
	ld a,(ix+021h)		;7bf6
	and a			;7bf9
	jr z,L_7BFF		;7bfa
	call 01811h		;7bfc   ; -> carr3a L_1811
L_7BFF:
	ld de,0008ah		;7bff
	add hl,de			;7c02
	push hl			;7c03
	exx			;7c04
	ld a,d			;7c05
	exx			;7c06
	sub 03ah		;7c07
	ld hl,0d820h		;7c09
	call 08062h		;7c0c   ; -> carg2 palabra_tabla
	ld a,h			;7c0f
	add hl,hl			;7c10
	ld l,h			;7c11
	ld h,000h		;7c12
	and 080h		;7c14
	jr z,L_7C19		;7c16
	dec h			;7c18
L_7C19:
	pop de			;7c19
	add hl,de			;7c1a
	ld (ix+024h),l		;7c1b
	ld (ix+025h),h		;7c1e
	xor a			;7c21
	ld (0c506h),a		;7c22
	ret			;7c25

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7c26..0x7c42  (28 bytes)
DATA_7C26:
	defb 008h,012h,00bh,019h,010h,022h,014h,029h,018h,030h,01ch,038h,020h,03fh,023h,046h	; 7c26  .....".).0.8 ?#F
	defb 024h,045h,024h,045h,020h,045h,023h,045h,023h,045h,023h,045h	; 7c36  $E$E E#E#E#E

; ======================================================================
; CODIGO 0x7c42..0x7d90  (334 bytes)
; ======================================================================


L_7C42:
	ld a,(0ca57h)		;7c42
	cp 042h		;7c45
	jr c,L_7C53		;7c47
	ld b,000h		;7c49
	ld hl,0ca50h		;7c4b
	ld a,(hl)			;7c4e
	and a			;7c4f
	call nz,L_7C72		;7c50
L_7C53:
	ld a,(0ca77h)		;7c53
	cp 042h		;7c56
	jr c,L_7C64		;7c58
	ld b,001h		;7c5a
	ld hl,0ca70h		;7c5c
	ld a,(hl)			;7c5f
	and a			;7c60
	call nz,L_7C72		;7c61
L_7C64:
	ld a,(0ca97h)		;7c64
	cp 042h		;7c67
	ret c			;7c69
	ld b,002h		;7c6a
	ld hl,0ca90h		;7c6c
	ld a,(hl)			;7c6f
	and a			;7c70
	ret z			;7c71
L_7C72:
	call L_7CA3		;7c72
	ret c			;7c75
	call L_7CD3		;7c76
	call L_7CC2		;7c79
	ld b,002h		;7c7c
L_7C7E:
	ld a,(0ca38h)		;7c7e
	add a,(hl)			;7c81
	ld (de),a			;7c82
	inc hl			;7c83
	inc de			;7c84
	ld a,(0ca39h)		;7c85
	add a,(hl)			;7c88
	ld (de),a			;7c89
	inc hl			;7c8a
	inc e			;7c8b
	inc e			;7c8c
	inc e			;7c8d
	djnz L_7C7E		;7c8e
	call L_7CE4		;7c90
	call L_7CF5		;7c93
	call 0151dh		;7c96   ; -> carr3a L_151D
	call L_7D06		;7c99
	call L_7D17		;7c9c
	call 01578h		;7c9f   ; -> carr3a L_1578
	ret			;7ca2
L_7CA3:
	ld de,00007h		;7ca3
	add hl,de			;7ca6
	ld e,(hl)			;7ca7
	inc l			;7ca8
	ld d,(hl)			;7ca9
	inc l			;7caa
	inc l			;7cab
	ld c,(hl)			;7cac
	ld (0ca35h),a		;7cad
	ld (0ca36h),bc		;7cb0
	ld (0ca38h),de		;7cb4
	dec l			;7cb8
	ld a,(hl)			;7cb9
	and a			;7cba
	jr nz,L_7CC0		;7cbb
	ld a,009h		;7cbd
	cp d			;7cbf
L_7CC0:
	ccf			;7cc0
	ret			;7cc1
L_7CC2:
	ld a,(0ca37h)		;7cc2
	ld de,0c7e0h		;7cc5
	and a			;7cc8
	ret z			;7cc9
	ld de,0c7e8h		;7cca
	dec a			;7ccd
	ret z			;7cce
	ld de,0c7f0h		;7ccf
	ret			;7cd2
L_7CD3:
	ld a,(0ca35h)		;7cd3
	dec a			;7cd6
	ld hl,07d90h		;7cd7
	call 08062h		;7cda   ; -> carg2 palabra_tabla
	ld a,(0ca36h)		;7cdd
	call 08062h		;7ce0   ; -> carg2 palabra_tabla
	ret			;7ce3
L_7CE4:
	ld a,(0ca35h)		;7ce4
	dec a			;7ce7
	ld hl,07da6h		;7ce8
	call 08062h		;7ceb   ; -> carg2 palabra_tabla
	ld a,(0ca36h)		;7cee
	call 08062h		;7cf1   ; -> carg2 palabra_tabla
	ret			;7cf4
L_7CF5:
	ld a,(0ca37h)		;7cf5
	ld de,000fch		;7cf8
	and a			;7cfb
	ret z			;7cfc
	ld de,080fch		;7cfd
	dec a			;7d00
	ret z			;7d01
	ld de,000fdh		;7d02
	ret			;7d05
L_7D06:
	ld a,(0ca35h)		;7d06
	dec a			;7d09
	ld hl,07dbch		;7d0a
	call 08062h		;7d0d   ; -> carg2 palabra_tabla
	ld a,(0ca36h)		;7d10
	call 08062h		;7d13   ; -> carg2 palabra_tabla
	ret			;7d16
L_7D17:
	ld a,(0ca37h)		;7d17
	ld de,000ebh		;7d1a
	and a			;7d1d
	ret z			;7d1e
	ld de,040ebh		;7d1f
	dec a			;7d22
	ret z			;7d23
	ld de,080ebh		;7d24
	ret			;7d27
L_7D28:
	ld hl,0ca50h		;7d28
	ld a,(hl)			;7d2b
	and a			;7d2c
	jr z,L_7D3B		;7d2d
	ld a,(0ca57h)		;7d2f
	cp 079h		;7d32
	jr c,L_7D3B		;7d34
	ld (hl),000h		;7d36
	call L_7D69		;7d38
L_7D3B:
	ld hl,0ca70h		;7d3b
	ld a,(hl)			;7d3e
	and a			;7d3f
	jr z,L_7D4E		;7d40
	ld a,(0ca77h)		;7d42
	cp 079h		;7d45
	jr c,L_7D4E		;7d47
	ld (hl),000h		;7d49
	call L_7D69		;7d4b
L_7D4E:
	ld hl,0ca90h		;7d4e
	ld a,(hl)			;7d51
	and a			;7d52
	ret z			;7d53
	ld a,(0ca97h)		;7d54
	cp 079h		;7d57
	ret c			;7d59
	ld (hl),000h		;7d5a
	ld de,00007h		;7d5c
	add hl,de			;7d5f
	ld (hl),000h		;7d60
	inc l			;7d62
	ld (hl),000h		;7d63
	call L_7D69		;7d65
	ret			;7d68
L_7D69:
	ld hl,0ca31h		;7d69
	dec (hl)			;7d6c
	ret			;7d6d
L_7D6E:
	ld a,(ix+023h)		;7d6e
	ld (ix+02dh),a		;7d71
	ld e,(ix+01fh)		;7d74
	ld d,(ix+020h)		;7d77
	ld hl,001f4h		;7d7a
	add hl,de			;7d7d
	ld b,h			;7d7e
	ld c,l			;7d7f
	ld de,03000h		;7d80
	call 0182ah		;7d83   ; -> carr3a L_182A
	ld a,e			;7d86
	add a,038h		;7d87
	exx			;7d89
	ld d,a			;7d8a
	exx			;7d8b
	ld (ix+023h),a		;7d8c
	ret			;7d8f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7d90..0x7fb1  (545 bytes)
DATA_7D90:
	defb 0d2h,07dh,0d2h,07dh,0d2h,07dh,0d2h,07dh,0d2h,07dh,0dch,07dh,0dch,07dh,0dch,07dh	; 7d90  .}.}.}.}.}.}.}.}
	defb 0dch,07dh,0dch,07dh,0dch,07dh,0e6h,07dh,0f0h,07dh,0fah,07dh,004h,07eh,00eh,07eh	; 7da0  .}.}.}.}.}.}.~.~
	defb 018h,07eh,022h,07eh,02ch,07eh,036h,07eh,040h,07eh,04ah,07eh,054h,07eh,05eh,07eh	; 7db0  .~"~,~6~@~J~T~^~
	defb 05eh,07eh,05eh,07eh,05eh,07eh,068h,07eh,072h,07eh,07ch,07eh,086h,07eh,090h,07eh	; 7dc0  ^~^~^~h~r~|~.~.~
	defb 09ah,07eh,004h,07fh,004h,07fh,004h,07fh,004h,07fh,004h,07fh,008h,07fh,004h,07fh	; 7dd0  .~..............
	defb 004h,07fh,004h,07fh,004h,07fh,00ch,07fh,00fh,07fh,012h,07fh,015h,07fh,018h,07fh	; 7de0  ................
	defb 01bh,07fh,01eh,07fh,021h,07fh,024h,07fh,027h,07fh,02ah,07fh,02dh,07fh,030h,07fh	; 7df0  ....!.$.'.*.-.0.
	defb 033h,07fh,036h,07fh,039h,07fh,03ch,07fh,03fh,07fh,042h,07fh,045h,07fh,048h,07fh	; 7e00  3.6.9.<.?.B.E.H.
	defb 04bh,07fh,04eh,07fh,051h,07fh,054h,07fh,057h,07fh,05ah,07fh,05dh,07fh,060h,07fh	; 7e10  K.N.Q.T.W.Z.].`.
	defb 063h,07fh,066h,07fh,069h,07fh,06ch,07fh,06fh,07fh,072h,07fh,075h,07fh,078h,07fh	; 7e20  c.f.i.l.o.r.u.x.
	defb 07bh,07fh,07eh,07fh,081h,07fh,084h,07fh,087h,07fh,08ah,07fh,08dh,07fh,090h,07fh	; 7e30  {.~.............
	defb 093h,07fh,096h,07fh,099h,07fh,09ch,07fh,09fh,07fh,0a2h,07fh,0a5h,07fh,0a8h,07fh	; 7e40  ................
	defb 0abh,07fh,0aeh,07fh,0a4h,07eh,0a4h,07eh,0a4h,07eh,0a4h,07eh,0a4h,07eh,0a7h,07eh	; 7e50  .....~.~.~.~.~.~
	defb 0a7h,07eh,0a7h,07eh,0a7h,07eh,0a7h,07eh,0aah,07eh,0adh,07eh,0b0h,07eh,0b3h,07eh	; 7e60  .~.~.~.~.~.~.~.~
	defb 0b6h,07eh,0b9h,07eh,0bch,07eh,0bfh,07eh,0c2h,07eh,0c5h,07eh,0c8h,07eh,0cbh,07eh	; 7e70  .~.~.~.~.~.~.~.~
	defb 0ceh,07eh,0d1h,07eh,0d4h,07eh,0d7h,07eh,0dah,07eh,0ddh,07eh,0e0h,07eh,0e3h,07eh	; 7e80  .~.~.~.~.~.~.~.~
	defb 0e6h,07eh,0e9h,07eh,0ech,07eh,0efh,07eh,0f2h,07eh,0f5h,07eh,0f8h,07eh,0fbh,07eh	; 7e90  .~.~.~.~.~.~.~.~
	defb 0feh,07eh,001h,07fh,0a2h,000h,001h,0a2h,002h,003h,0a2h,004h,005h,0a2h,006h,007h	; 7ea0  .~..............
	defb 0a2h,008h,009h,0a2h,00ah,00bh,0a2h,00ch,00dh,0a2h,00eh,00fh,0a2h,010h,011h,0a2h	; 7eb0  ................
	defb 012h,013h,0a2h,014h,015h,0a2h,016h,017h,0a2h,018h,019h,0a2h,01ah,01bh,0a2h,01ch	; 7ec0  ................
	defb 01dh,0a2h,01eh,01fh,0a2h,020h,021h,0a2h,022h,023h,0a2h,024h,025h,0a2h,026h,027h	; 7ed0  ..... !."#.$%.&'
	defb 0a2h,028h,029h,0a2h,02ah,02bh,0a2h,02ch,02dh,0a2h,02eh,02fh,0a2h,030h,031h,0a2h	; 7ee0  .().*+.,-../.01.
	defb 032h,033h,0a2h,034h,035h,0a2h,036h,037h,0a2h,038h,039h,0a2h,03ah,03bh,0a2h,03ch	; 7ef0  23.45.67.89.:..<
	defb 03dh,0a2h,03eh,03fh,0f8h,0f0h,0f8h,0f0h,0f7h,0f0h,0f8h,0f0h,0a2h,000h,001h,0a2h	; 7f00  =.>?............
	defb 002h,003h,0a2h,004h,005h,0a2h,006h,007h,0a2h,008h,009h,0a2h,00ah,00bh,0a2h,00ch	; 7f10  ................
	defb 00dh,0a2h,00eh,00fh,0a2h,010h,011h,0a2h,012h,013h,0a2h,014h,015h,0a2h,016h,017h	; 7f20  ................
	defb 0a2h,018h,019h,0a2h,01ah,01bh,0a2h,01ch,01dh,0a2h,01eh,01fh,0a2h,020h,021h,0a2h	; 7f30  ............. !.
	defb 022h,023h,0a2h,024h,025h,0a2h,026h,027h,0a2h,028h,029h,0a2h,02ah,02bh,0a2h,02ch	; 7f40  "#.$%.&'.().*+.,
	defb 02dh,0a2h,02eh,02fh,0a2h,030h,031h,0a2h,032h,033h,0a2h,034h,035h,0a2h,036h,037h	; 7f50  -../.01.23.45.67
	defb 0a2h,038h,039h,0a2h,03ah,03bh,0a2h,03ch,03dh,0a2h,03eh,03fh,0a2h,040h,041h,0a2h	; 7f60  .89.:..<=.>?.@A.
	defb 042h,043h,0a2h,044h,045h,0a2h,046h,047h,0a2h,048h,049h,0a2h,04ah,04bh,0a2h,04ch	; 7f70  BC.DE.FG.HI.JK.L
	defb 04dh,0a2h,04eh,04fh,0a2h,050h,051h,0a2h,052h,053h,0a2h,054h,055h,0a2h,056h,057h	; 7f80  M.NO.PQ.RS.TU.VW
	defb 0a2h,058h,059h,0a2h,05ah,05bh,0a2h,05ch,05dh,0a2h,05eh,05fh,0a2h,060h,061h,0a2h	; 7f90  .XY.Z[.\].^_.`a.
	defb 062h,063h,0a2h,064h,065h,0a2h,066h,067h,0a2h,068h,069h,0a2h,06ah,06bh,0a2h,06ch	; 7fa0  bc.de.fg.hi.jk.l
	defb 06dh	; 7fb0

; ======================================================================
; CODIGO 0x7fb1..0x7ff5  (68 bytes)
; ======================================================================


L_7FB1:
	ld a,(0c047h)		;7fb1
	and a			;7fb4
	ret nz			;7fb5
	ld hl,(0c44ah)		;7fb6
	dec hl			;7fb9
	ld (0c44ah),hl		;7fba
	ld a,l			;7fbd
	or h			;7fbe
	ret nz			;7fbf
	ld hl,0041ah		;7fc0
	ld (0c44ah),hl		;7fc3
	call L_7FCE		;7fc6
	ret z			;7fc9
	call L_7FE0		;7fca
	ret			;7fcd
L_7FCE:
	ld a,(0c05eh)		;7fce
	ld hl,0c449h		;7fd1
	cp (hl)			;7fd4
	ret z			;7fd5
	jr c,L_7FDC		;7fd6
	inc (hl)			;7fd8
	or 0ffh		;7fd9
	ret			;7fdb
L_7FDC:
	dec (hl)			;7fdc
	or 0ffh		;7fdd
	ret			;7fdf
L_7FE0:
	ld a,(0c047h)		;7fe0
	and a			;7fe3
	ret nz			;7fe4
	ld a,(0c449h)		;7fe5
	ld hl,07ff5h		;7fe8
	call 08062h		;7feb   ; -> carg2 palabra_tabla
	ex de,hl			;7fee
	ld a,004h		;7fef
	call 08141h		;7ff1   ; -> carg2 pon_color
	ret			;7ff4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7ff5..0x8000  (11 bytes)
DATA_7FF5:
	defb 003h,007h,003h,016h,003h,034h,002h,032h,0ffh,0ffh,0ffh	; 7ff5  .....4.2...
