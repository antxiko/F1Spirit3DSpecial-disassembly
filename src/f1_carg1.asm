; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - carg1 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l8980h:	equ 0x08980

; ======================================================================
; CODIGO 0x8000..0x803a  (58 bytes)
; ======================================================================


L_8000:
	di			;8000
	ld sp,0d800h		;8001
	jp L_8519		;8004
L_8007:
	di			;8007
	ld hl,(0c02eh)		;8008
	inc l			;800b
	inc h			;800c
	ld c,h			;800d
	xor a			;800e
	out (c),a		;800f
	ld a,08fh		;8011
	out (c),a		;8013
	ld c,l			;8015
	in a,(c)		;8016
	ret			;8018
L_8019:
	push ix		;8019
	ld ix,0005fh		;801b
	jr $+48		;801f
L_8021:
	push ix		;8021
	ld ix,00062h		;8023
	jr $+40		;8027
L_8029:
	di			;8029
	out (0a0h),a		;802a
	push af			;802c
	ld a,e			;802d
	ei			;802e
	out (0a1h),a		;802f
	pop af			;8031
	ret			;8032
L_8033:
	di			;8033
	out (0a0h),a		;8034
	in a,(0a2h)		;8036
	ei			;8038
	ret			;8039

; ----------------------------------------------------------------------
; DATOS sin identificar  0x803a..0x8042  (8 bytes)
DATA_803A:
	defb 0ddh,0e5h,0ddh,021h,096h,000h,018h,00dh	; 803a  ...!....

; ======================================================================
; CODIGO 0x8042..0x80c6  (132 bytes)
; ======================================================================


L_8042:
	ld c,a			;8042
	di			;8043
	in a,(0aah)		;8044
	and 0f0h		;8046
	add a,c			;8048
	out (0aah),a		;8049
	ei			;804b
	in a,(0a9h)		;804c
	ret			;804e
L_804F:
	push iy		;804f
	ld iy,(0fcc0h)		;8051
	push af			;8055
	ld a,001h		;8056
	ld (0c050h),a		;8058
	pop af			;805b
	call 0001ch		;805c   ; BIOS CALSLT - Executes inter-slot call
	push af			;805f
	xor a			;8060
	ld (0c050h),a		;8061
	pop af			;8064
	pop iy		;8065
	pop ix		;8067
	ei			;8069
	ret			;806a
L_806B:
	add a,a			;806b
	call L_8074		;806c
	ld a,(hl)			;806f
	inc hl			;8070
	ld h,(hl)			;8071
	ld l,a			;8072
	ret			;8073
L_8074:
	add a,l			;8074
	ld l,a			;8075
	ret nc			;8076
	inc h			;8077
	ret			;8078
L_8079:
	add a,e			;8079
	ld e,a			;807a
	ret nc			;807b
	inc d			;807c
	ret			;807d
L_807E:
	pop hl			;807e
	add a,a			;807f
	call L_8074		;8080
	ld a,(hl)			;8083
	inc hl			;8084
	ld h,(hl)			;8085
	ld l,a			;8086
	jp (hl)			;8087
L_8088:
	call 09000h		;8088   ; -> son1 L_9000
	ld a,00fh		;808b
	ld (0f3ebh),a		;808d
	call L_8021		;8090
L_8093:
	ld a,005h		;8093
	call L_8019		;8095
	xor a			;8098
	ld h,a			;8099
	ld l,a			;809a
	ld b,a			;809b
	ld c,a			;809c
	ld d,a			;809d
	call L_8292		;809e
	xor a			;80a1
	ld h,a			;80a2
	ld l,a			;80a3
	ld b,a			;80a4
	ld c,a			;80a5
	ld d,001h		;80a6
	call L_8292		;80a8
	call L_81A6		;80ab
	ld b,005h		;80ae
	ld hl,080c6h		;80b0
L_80B3:
	push bc			;80b3
	ld c,(hl)			;80b4
	inc hl			;80b5
	ld b,(hl)			;80b6
	inc hl			;80b7
	push hl			;80b8
	call L_8C6B		;80b9
	pop hl			;80bc
	pop bc			;80bd
	djnz L_80B3		;80be
	call L_8164		;80c0
	jp L_8134		;80c3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x80c6..0x80d0  (10 bytes)
DATA_80C6:
	defb 001h,062h,005h,0efh,006h,00fh,00bh,000h,019h,003h	; 80c6  .b........

; ======================================================================
; CODIGO 0x80d0..0x8178  (168 bytes)
; ======================================================================


L_80D0:
	ld c,000h		;80d0
L_80D2:
	ld a,(hl)			;80d2
	rra			;80d3
	rra			;80d4
	rra			;80d5
	rra			;80d6
	call L_80E8		;80d7
	dec b			;80da
	jr nz,L_80DF		;80db
	ld c,0ffh		;80dd
L_80DF:
	inc b			;80df
	ld a,(hl)			;80e0
	call L_80E8		;80e1
	dec hl			;80e4
	djnz L_80D2		;80e5
	ret			;80e7
L_80E8:
	and 00fh		;80e8
	jr z,L_80EE		;80ea
	ld c,0ffh		;80ec
L_80EE:
	add a,010h		;80ee
	and c			;80f0
	call L_84B7		;80f1
	ld a,d			;80f4
	add a,008h		;80f5
	ld d,a			;80f7
	ret			;80f8
L_80F9:
	call L_812C		;80f9
L_80FC:
	call L_811F		;80fc
	ld hl,00000h		;80ff
	ld bc,00000h		;8102
	xor a			;8105
	ld d,000h		;8106
	call L_8292		;8108
	ld b,000h		;810b
	ld c,017h		;810d
	call L_8C6B		;810f
L_8112:
	ld a,(0f3e0h)		;8112
	or 040h		;8115
	ld b,a			;8117
	ld c,001h		;8118
	call L_8C6B		;811a
	jr L_813F		;811d
L_811F:
	ld a,(0f3e0h)		;811f
	and 0bfh		;8122
	ld b,a			;8124
	ld c,001h		;8125
	call L_8C6B		;8127
	jr L_8134		;812a
L_812C:
	ld hl,07600h		;812c
	ld a,0d8h		;812f
	jp L_8C16		;8131
L_8134:
	ld a,(0ffe7h)		;8134
	or 002h		;8137
	ld b,a			;8139
	ld c,008h		;813a
	jp L_8C6B		;813c
L_813F:
	ld a,(0ffe7h)		;813f
	and 0fdh		;8142
	ld b,a			;8144
	ld c,008h		;8145
	jp L_8C6B		;8147
L_814A:
	push bc			;814a
	push hl			;814b
	ld b,a			;814c
	ld a,(0c02fh)		;814d
	inc a			;8150
	ld c,a			;8151
	di			;8152
	out (c),b		;8153
	ld a,090h		;8155
	out (c),a		;8157
	inc c			;8159
	out (c),d		;815a
	push af			;815c
	pop af			;815d
	out (c),e		;815e
	pop hl			;8160
	pop bc			;8161
	ei			;8162
	ret			;8163
L_8164:
	ld hl,08178h		;8164
	ld b,010h		;8167
	ld a,000h		;8169
L_816B:
	ld d,(hl)			;816b
	inc hl			;816c
	ld e,(hl)			;816d
	inc hl			;816e
	push af			;816f
	call L_814A		;8170
	pop af			;8173
	inc a			;8174
	djnz L_816B		;8175
	ret			;8177

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8178..0x8198  (32 bytes)
DATA_8178:
	defb 000h,000h,000h,000h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,027h,006h	; 8178  ......3...'.Q.'.
	defb 071h,001h,073h,003h,061h,006h,077h,007h,011h,004h,065h,002h,055h,005h,077h,007h	; 8188  q.s.a.w...e.U.w.

; ======================================================================
; CODIGO 0x8198..0x8245  (173 bytes)
; ======================================================================


L_8198:
	ld a,(hl)			;8198
	inc hl			;8199
	inc a			;819a
	ret z			;819b
	dec a			;819c
	ld d,(hl)			;819d
	inc hl			;819e
	ld e,(hl)			;819f
	inc hl			;81a0
	call L_814A		;81a1
	jr L_8198		;81a4
L_81A6:
	ld a,002h		;81a6
	call L_81B0		;81a8
	rra			;81ab
	jp c,L_81A6		;81ac
	ret			;81af
L_81B0:
	push bc			;81b0
	push hl			;81b1
	ld hl,(0c02eh)		;81b2
	inc h			;81b5
	inc l			;81b6
	ld c,h			;81b7
	di			;81b8
	out (c),a		;81b9
	ld a,08fh		;81bb
	out (c),a		;81bd
	ld c,l			;81bf
	in a,(c)		;81c0
	push af			;81c2
	xor a			;81c3
	ld c,h			;81c4
	out (c),a		;81c5
	ld a,08fh		;81c7
	out (c),a		;81c9
	pop af			;81cb
	pop hl			;81cc
	pop bc			;81cd
	ei			;81ce
	ret			;81cf
L_81D0:
	ld e,000h		;81d0
L_81D2:
	push de			;81d2
	call L_81A6		;81d3
	pop de			;81d6
	push bc			;81d7
	ld a,(0c02fh)		;81d8
	inc a			;81db
	ld c,a			;81dc
	ld a,024h		;81dd
	di			;81df
	out (c),a		;81e0
	ld a,091h		;81e2
	out (c),a		;81e4
	inc c			;81e6
	inc c			;81e7
	out (c),h		;81e8
	xor a			;81ea
	out (c),a		;81eb
	out (c),l		;81ed
	out (c),e		;81ef
	pop hl			;81f1
	out (c),h		;81f2
	xor a			;81f4
	cp h			;81f5
	jr nz,L_81F9		;81f6
	inc a			;81f8
L_81F9:
	out (c),a		;81f9
	xor a			;81fb
	out (c),a		;81fc
	out (c),a		;81fe
	out (c),l		;8200
	out (c),a		;8202
	ld a,070h		;8204
	out (c),a		;8206
	ei			;8208
	ret			;8209
L_820A:
	ld e,000h		;820a
	push de			;820c
	call L_81A6		;820d
	pop de			;8210
	push bc			;8211
	ld a,(0c02fh)		;8212
	inc a			;8215
	ld c,a			;8216
	ld a,024h		;8217
	di			;8219
	out (c),a		;821a
	ld a,091h		;821c
	out (c),a		;821e
	inc c			;8220
	inc c			;8221
	out (c),h		;8222
	xor a			;8224
	out (c),a		;8225
	out (c),l		;8227
	out (c),e		;8229
	pop hl			;822b
	out (c),h		;822c
	xor a			;822e
	cp h			;822f
	jr nz,L_8233		;8230
	inc a			;8232
L_8233:
	out (c),a		;8233
	xor a			;8235
	out (c),a		;8236
	out (c),a		;8238
	out (c),l		;823a
	inc a			;823c
	out (c),a		;823d
	ld a,070h		;823f
	out (c),a		;8241
	ei			;8243
	ret			;8244

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8245..0x8292  (77 bytes)
DATA_8245:
	defb 0afh,043h,0cdh,064h,082h,042h,0cdh,071h,082h,0e5h,008h,07dh,03dh,083h,06fh,042h	; 8245  .C.d.B.q...}=.oB
	defb 008h,0cdh,071h,082h,0e1h,008h,07ch,03dh,082h,067h,043h,008h,0c3h,064h,082h,0e5h	; 8255  ..q...|=.gC..d..
	defb 0d5h,0c5h,0f5h,05fh,0cdh,00ch,082h,0f1h,0c1h,0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0f5h	; 8265  ..._............
	defb 05fh,0cdh,0d2h,081h,0f1h,0c1h,0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0cdh,00ah,082h,0c1h	; 8275  _...............
	defb 0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0cdh,0d0h,081h,0c1h,0d1h,0e1h,0c9h	; 8285  .............

; ======================================================================
; CODIGO 0x8292..0x846b  (473 bytes)
; ======================================================================


L_8292:
	ex af,af'			;8292
	call L_81A6		;8293
	push bc			;8296
	ld a,(0c02fh)		;8297
	inc a			;829a
	ld c,a			;829b
	ld a,024h		;829c
	di			;829e
	out (c),a		;829f
	ld a,091h		;82a1
	out (c),a		;82a3
	inc c			;82a5
	inc c			;82a6
	out (c),h		;82a7
	xor a			;82a9
	out (c),a		;82aa
	out (c),l		;82ac
	out (c),d		;82ae
	pop hl			;82b0
	out (c),h		;82b1
	cp h			;82b3
	jr nz,L_82B7		;82b4
	inc a			;82b6
L_82B7:
	out (c),a		;82b7
	xor a			;82b9
	out (c),l		;82ba
	cp l			;82bc
	jr nz,L_82C0		;82bd
	inc a			;82bf
L_82C0:
	out (c),a		;82c0
	ex af,af'			;82c2
	out (c),a		;82c3
	xor a			;82c5
	out (c),a		;82c6
	ld a,0c0h		;82c8
	out (c),a		;82ca
	ei			;82cc
	ret			;82cd
L_82CE:
	ex af,af'			;82ce
	call L_81A6		;82cf
	push bc			;82d2
	ld a,(0c02fh)		;82d3
	inc a			;82d6
	ld c,a			;82d7
	ld a,020h		;82d8
	di			;82da
	out (c),a		;82db
	ld a,091h		;82dd
	out (c),a		;82df
	inc c			;82e1
	inc c			;82e2
	out (c),h		;82e3
	xor a			;82e5
	out (c),a		;82e6
	out (c),l		;82e8
	ex af,af'			;82ea
	ld l,a			;82eb
	and 003h		;82ec
	out (c),a		;82ee
	out (c),d		;82f0
	xor a			;82f2
	out (c),a		;82f3
	out (c),e		;82f5
	ld a,l			;82f7
	rra			;82f8
	rra			;82f9
	and 003h		;82fa
	out (c),a		;82fc
	pop hl			;82fe
	out (c),h		;82ff
	xor a			;8301
	out (c),a		;8302
	out (c),l		;8304
	out (c),a		;8306
	out (c),a		;8308
	out (c),a		;830a
	ld a,0d0h		;830c
	out (c),a		;830e
	ei			;8310
	ret			;8311
L_8312:
	ex af,af'			;8312
	call L_81A6		;8313
	push bc			;8316
	ld a,(0c02fh)		;8317
	inc a			;831a
	ld c,a			;831b
	ld a,024h		;831c
	di			;831e
	out (c),a		;831f
	ld a,091h		;8321
	out (c),a		;8323
	inc c			;8325
	inc c			;8326
	out (c),d		;8327
	xor a			;8329
	out (c),a		;832a
	out (c),e		;832c
	ex af,af'			;832e
	out (c),a		;832f
	pop de			;8331
	out (c),d		;8332
	xor a			;8334
	out (c),a		;8335
	out (c),e		;8337
	out (c),a		;8339
	ld a,(hl)			;833b
	inc hl			;833c
	out (c),a		;833d
	xor a			;833f
	out (c),a		;8340
	ld a,0f0h		;8342
	out (c),a		;8344
	dec c			;8346
	dec c			;8347
	ld a,0ach		;8348
	out (c),a		;834a
	ld a,091h		;834c
	out (c),a		;834e
	inc c			;8350
	inc c			;8351
L_8352:
	ld a,002h		;8352
	call L_81B0		;8354
	rra			;8357
	ret nc			;8358
	add a,a			;8359
	add a,a			;835a
	jr nc,L_8352		;835b
	ld a,(hl)			;835d
	inc hl			;835e
	out (c),a		;835f
	jr L_8352		;8361
L_8363:
	ex af,af'			;8363
	call L_81A6		;8364
	ld a,(0c02fh)		;8367
	inc a			;836a
	ld c,a			;836b
	ld a,022h		;836c
	di			;836e
	out (c),a		;836f
	ld a,091h		;8371
	out (c),a		;8373
	inc c			;8375
	inc c			;8376
	out (c),l		;8377
	ex af,af'			;8379
	ld l,a			;837a
	and 003h		;837b
	out (c),a		;837d
	out (c),h		;837f
	xor a			;8381
	out (c),a		;8382
	out (c),e		;8384
	ld a,l			;8386
	rra			;8387
	rra			;8388
	and 003h		;8389
	out (c),a		;838b
	xor a			;838d
	out (c),a		;838e
	out (c),a		;8390
	out (c),d		;8392
	cp d			;8394
	jr nz,L_8398		;8395
	inc a			;8397
L_8398:
	out (c),a		;8398
	xor a			;839a
	out (c),a		;839b
	out (c),a		;839d
	ld a,0e0h		;839f
	out (c),a		;83a1
	ei			;83a3
	ret			;83a4
L_83A5:
	ex af,af'			;83a5
	call L_81A6		;83a6
	push bc			;83a9
	ld a,(0c02fh)		;83aa
	inc a			;83ad
	ld c,a			;83ae
	ld a,020h		;83af
	di			;83b1
	out (c),a		;83b2
	ld a,091h		;83b4
	out (c),a		;83b6
	inc c			;83b8
	inc c			;83b9
	out (c),h		;83ba
	xor a			;83bc
	out (c),a		;83bd
	out (c),l		;83bf
	ex af,af'			;83c1
	rlca			;83c2
	rlca			;83c3
	ld l,a			;83c4
	and 003h		;83c5
	out (c),a		;83c7
	out (c),d		;83c9
	xor a			;83cb
	out (c),a		;83cc
	out (c),e		;83ce
	ld a,l			;83d0
	ld e,a			;83d1
	rlca			;83d2
	rlca			;83d3
	and 003h		;83d4
	out (c),a		;83d6
	pop hl			;83d8
	out (c),h		;83d9
	xor a			;83db
	out (c),a		;83dc
	out (c),l		;83de
	out (c),a		;83e0
	out (c),a		;83e2
	out (c),a		;83e4
	ld a,e			;83e6
	rra			;83e7
	rra			;83e8
	and 00fh		;83e9
	or 090h		;83eb
	out (c),a		;83ed
	ei			;83ef
	ret			;83f0
L_83F1:
	call L_8420		;83f1
	call L_850F		;83f4
	djnz L_83F1		;83f7
	ret			;83f9
L_83FA:
	ld b,008h		;83fa
	ld de,0d5c0h		;83fc
L_83FF:
	push bc			;83ff
	push hl			;8400
	ex de,hl			;8401
	ld a,(de)			;8402
	ld d,a			;8403
	ld b,004h		;8404
L_8406:
	ld a,c			;8406
	rl d		;8407
	jr c,L_840C		;8409
	xor a			;840b
L_840C:
	rld		;840c
	ld a,c			;840e
	rl d		;840f
	jr c,L_8414		;8411
	xor a			;8413
L_8414:
	rld		;8414
	inc hl			;8416
	djnz L_8406		;8417
	ex de,hl			;8419
	pop hl			;841a
	inc hl			;841b
	pop bc			;841c
	djnz L_83FF		;841d
	ret			;841f
L_8420:
	push bc			;8420
	push de			;8421
	push hl			;8422
	push de			;8423
	call L_83FA		;8424
	pop de			;8427
	ld b,d			;8428
	ld d,e			;8429
	ld e,b			;842a
	srl d		;842b
	rr e		;842d
	ld a,d			;842f
	add a,080h		;8430
	ld d,a			;8432
	ld hl,0d5c0h		;8433
	call L_8441		;8436
	pop hl			;8439
	ld bc,00008h		;843a
	add hl,bc			;843d
	pop de			;843e
	pop bc			;843f
	ret			;8440
L_8441:
	push de			;8441
	ld b,008h		;8442
L_8444:
	push bc			;8444
	ld bc,00004h		;8445
	call L_8BDE		;8448
	ex de,hl			;844b
	ld bc,00080h		;844c
	add hl,bc			;844f
	ex de,hl			;8450
	pop bc			;8451
	djnz L_8444		;8452
	pop de			;8454
	ret			;8455
L_8456:
	push bc			;8456
	call L_8441		;8457
	ld a,004h		;845a
	add a,e			;845c
	cp 080h		;845d
	jr nz,L_8466		;845f
	ld a,004h		;8461
	add a,d			;8463
	ld d,a			;8464
	xor a			;8465
L_8466:
	ld e,a			;8466
	pop bc			;8467
	djnz L_8456		;8468
	ret			;846a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x846b..0x8495  (42 bytes)
DATA_846B:
	defb 0d5h,006h,010h,0c5h,001h,008h,000h,0cdh,0deh,08bh,0ebh,001h,080h,000h,009h,0ebh	; 846b  ................
	defb 0c1h,010h,0f0h,0d1h,0c9h,0c5h,0cdh,06bh,084h,03eh,008h,083h,0feh,080h,020h,005h	; 847b  .......k.>.... .
	defb 03eh,008h,082h,057h,0afh,05fh,0c1h,010h,0ech,0c9h	; 848b  >..W._....

; ======================================================================
; CODIGO 0x8495..0x84db  (70 bytes)
; ======================================================================


L_8495:
	ld c,0ffh		;8495
	jr L_849B		;8497
L_8499:
	ld c,000h		;8499
L_849B:
	ld d,(hl)			;849b
	inc hl			;849c
	ld e,(hl)			;849d
	inc hl			;849e
L_849F:
	ld a,(hl)			;849f
	inc hl			;84a0
	ld b,a			;84a1
	inc b			;84a2
	ret z			;84a3
	inc b			;84a4
	jr z,L_849B		;84a5
	cp 030h		;84a7
	jr c,L_84AD		;84a9
	sub 020h		;84ab
L_84AD:
	and c			;84ad
	call L_84B7		;84ae
	ld a,d			;84b1
	add a,008h		;84b2
	ld d,a			;84b4
	jr L_849F		;84b5
L_84B7:
	push bc			;84b7
	push hl			;84b8
	push de			;84b9
	call L_84FF		;84ba
	ld bc,00808h		;84bd
	ld a,001h		;84c0
	call L_82CE		;84c2
	pop de			;84c5
	pop hl			;84c6
	pop bc			;84c7
	ret			;84c8
L_84C9:
	push bc			;84c9
	push hl			;84ca
	push de			;84cb
	call L_84FF		;84cc
	ld bc,00808h		;84cf
	ld a,001h		;84d2
	call L_82CE		;84d4
	pop de			;84d7
	pop hl			;84d8
	pop bc			;84d9
	ret			;84da

; ----------------------------------------------------------------------
; DATOS sin identificar  0x84db..0x84ed  (18 bytes)
DATA_84DB:
	defb 0c5h,0e5h,0d5h,0cdh,0ffh,084h,001h,008h,008h,03eh,048h,0cdh,0a5h,083h,0d1h,0e1h	; 84db  .........>H.....
	defb 0c1h,0c9h	; 84eb

; ======================================================================
; CODIGO 0x84ed..0x85af  (194 bytes)
; ======================================================================


L_84ED:
	push bc			;84ed
	push hl			;84ee
	push de			;84ef
	call L_84FF		;84f0
	ld bc,00808h		;84f3
	ld a,005h		;84f6
	call L_82CE		;84f8
	pop de			;84fb
	pop hl			;84fc
	pop bc			;84fd
	ret			;84fe
L_84FF:
	ld b,a			;84ff
	and 01fh		;8500
	add a,a			;8502
	add a,a			;8503
	add a,a			;8504
	ld h,a			;8505
	ld a,b			;8506
	and 0e0h		;8507
	rrca			;8509
	rrca			;850a
	add a,0d4h		;850b
	ld l,a			;850d
	ret			;850e
L_850F:
	ld a,d			;850f
	add a,008h		;8510
	ld d,a			;8512
	ret nz			;8513
	ld a,e			;8514
	add a,008h		;8515
	ld e,a			;8517
	ret			;8518
L_8519:
	nop			;8519
	nop			;851a
	nop			;851b
	nop			;851c
	di			;851d
	ld a,(0c015h)		;851e
	exx			;8521
	ld hl,0c000h		;8522
	ld de,0c001h		;8525
	ld bc,017ffh		;8528
	ld (hl),000h		;852b
	ldir		;852d
	exx			;852f
	ld (0c015h),a		;8530
	ld hl,0fd9fh		;8533
	ld de,0c03dh		;8536
	ld bc,00005h		;8539
	ldir		;853c
	ld hl,00024h		;853e
	ld de,0c04ah		;8541
	ld bc,00004h		;8544
	ldir		;8547
	ld a,(0fcc1h)		;8549
	ld hl,00006h		;854c
	call 0000ch		;854f   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0c02eh),a		;8552
	ld a,(0fcc1h)		;8555
	ld hl,00007h		;8558
	call 0000ch		;855b   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0c02fh),a		;855e
	di			;8561
	ld a,001h		;8562
	ld (0c005h),a		;8564
	ld (0c006h),a		;8567
	ld hl,085afh		;856a
	ld de,00100h		;856d
	ld bc,0000fh		;8570
	ldir		;8573
	call L_85BE		;8575
	call L_8925		;8578
	call L_8088		;857b
	ld hl,08673h		;857e
	ld (0c016h),hl		;8581
	ld a,0c3h		;8584
	ld (00038h),a		;8586
	ld hl,085fbh		;8589
	ld (00039h),hl		;858c
	ld (0fd9ah),a		;858f
	ld hl,085fbh		;8592
	ld (0fd9bh),hl		;8595
	ld a,0c9h		;8598
	ld (0fd9fh),a		;859a
	xor a			;859d
	ld (0f3dbh),a		;859e
	xor a			;85a1
	ld (0c005h),a		;85a2
	ld (0c006h),a		;85a5
	inc a			;85a8
	ld (0c059h),a		;85a9
	ei			;85ac
L_85AD:
	jr L_85AD		;85ad

; ----------------------------------------------------------------------
; DATOS sin identificar  0x85af..0x85be  (15 bytes)
DATA_85AF:
	defb 02ah,03bh,0c0h,0f9h,0fbh,0c9h,000h,046h,031h,053h,050h,049h,052h,049h,054h	; 85af  *......F1SPIRIT

; ======================================================================
; CODIGO 0x85be..0x85c9  (11 bytes)
; ======================================================================


L_85BE:
	ld a,007h		;85be
	call L_8042		;85c0
	and 004h		;85c3
	ld (0c05bh),a		;85c5
	ret			;85c8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x85c9..0x85fb  (50 bytes)
DATA_85C9:
	defb 0cdh,0d4h,085h,0feh,004h,028h,002h,037h,0c9h,0b7h,0c9h,0c5h,0d5h,0e5h,0ddh,0e5h	; 85c9  .....(.7........
	defb 0fdh,0e5h,03ah,0c1h,0fch,032h,0f0h,085h,03eh,000h,006h,001h,00eh,0f9h,01eh,00eh	; 85d9  ..:..2..>.......
	defb 016h,000h,021h,000h,0d0h,0b7h,0f7h,000h,044h,001h,0fdh,0e1h,0ddh,0e1h,0e1h,0d1h	; 85e9  ..!.....D.......
	defb 0c1h,0c9h	; 85f9

; ======================================================================
; CODIGO 0x85fb..0x8673  (120 bytes)
; ======================================================================


L_85FB:
	push af			;85fb
	push bc			;85fc
	push de			;85fd
	push hl			;85fe
	push ix		;85ff
	push iy		;8601
	ex af,af'			;8603
	push af			;8604
	exx			;8605
	push bc			;8606
	push de			;8607
	push hl			;8608
	call L_861F		;8609
	call L_8007		;860c
	pop hl			;860f
	pop de			;8610
	pop bc			;8611
	exx			;8612
	pop af			;8613
	ex af,af'			;8614
	pop iy		;8615
	pop ix		;8617
	pop hl			;8619
	pop de			;861a
	pop bc			;861b
	pop af			;861c
	ei			;861d
	ret			;861e
L_861F:
	ld a,(0c01fh)		;861f
	and a			;8622
	jr nz,L_8629		;8623
	ld hl,(0c016h)		;8625
	jp (hl)			;8628
L_8629:
	call 0c03dh		;8629
	call L_8007		;862c
	ld de,(0c02eh)		;862f
	inc d			;8633
	inc e			;8634
	call L_881D		;8635
	jp L_8834		;8638
L_863B:
	di			;863b
	ld a,(0c02fh)		;863c
	ld c,a			;863f
	inc c			;8640
	ld a,(0f3dfh)		;8641
	res 4,a		;8644
	out (c),a		;8646
	ld (0f3dfh),a		;8648
	ld a,080h		;864b
	out (c),a		;864d
	ld a,01fh		;864f
	out (c),a		;8651
	ld a,082h		;8653
	out (c),a		;8655
	xor a			;8657
	ld b,a			;8658
	out (c),a		;8659
	ld a,097h		;865b
	out (c),a		;865d
	out (c),b		;865f
	ld a,09ah		;8661
	out (c),a		;8663
	out (c),b		;8665
	ld a,09bh		;8667
	out (c),a		;8669
	ld hl,08673h		;866b
	ld (0c016h),hl		;866e
	ei			;8671
	ret			;8672

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8673..0x8676  (3 bytes)
DATA_8673:
	defb 0cdh,007h,080h	; 8673

; ======================================================================
; CODIGO 0x8676..0x86b1  (59 bytes)
; ======================================================================


L_8676:
	ld de,(0c02eh)		;8676
	inc d			;867a
	inc e			;867b
	call L_881D		;867c
	call L_8834		;867f
	jp L_8756		;8682
L_8685:
	di			;8685
	ld a,(0c02fh)		;8686
	ld c,a			;8689
	inc c			;868a
	ld a,(0f3dfh)		;868b
	set 4,a		;868e
	out (c),a		;8690
	ld (0f3dfh),a		;8692
	ld a,080h		;8695
	out (c),a		;8697
	ld a,03fh		;8699
	out (c),a		;869b
	ld a,082h		;869d
	out (c),a		;869f
	ld a,007h		;86a1
	out (c),a		;86a3
	ld a,099h		;86a5
	out (c),a		;86a7
	ld hl,086b1h		;86a9
	ld (0c016h),hl		;86ac
	ei			;86af
	ret			;86b0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x86b1..0x86b4  (3 bytes)
DATA_86B1:
	defb 0cdh,007h,080h	; 86b1

; ======================================================================
; CODIGO 0x86b4..0x882a  (374 bytes)
; ======================================================================


L_86B4:
	and a			;86b4
	jp m,L_86F5		;86b5
	di			;86b8
	ld de,(0c02eh)		;86b9
	inc d			;86bd
	inc e			;86be
	ld c,d			;86bf
	ld a,(0ffe7h)		;86c0
	and 0fdh		;86c3
	out (c),a		;86c5
	ld (0ffe7h),a		;86c7
	ld a,088h		;86ca
	out (c),a		;86cc
	ld a,002h		;86ce
	out (c),a		;86d0
	ld a,08fh		;86d2
	out (c),a		;86d4
	ld c,e			;86d6
L_86D7:
	in a,(c)		;86d7
	and 020h		;86d9
	jr z,L_86D7		;86db
	call L_878E		;86dd
	ld a,001h		;86e0
	out (c),a		;86e2
	ld a,08fh		;86e4
	out (c),a		;86e6
	ld c,e			;86e8
	in a,(c)		;86e9
	ld c,d			;86eb
	xor a			;86ec
	out (c),a		;86ed
	ld a,08fh		;86ef
	out (c),a		;86f1
	ei			;86f3
	ret			;86f4
L_86F5:
	ld de,(0c02eh)		;86f5
	inc d			;86f9
	inc e			;86fa
	call L_881D		;86fb
	ld c,d			;86fe
	ld a,(0c023h)		;86ff
	ld l,a			;8702
	neg		;8703
	and 007h		;8705
	ld b,a			;8707
	ld a,l			;8708
	rra			;8709
	rra			;870a
	rra			;870b
	ld h,a			;870c
	ld a,b			;870d
	and a			;870e
	jr z,L_8712		;870f
	inc h			;8711
L_8712:
	ld a,h			;8712
	and 01fh		;8713
	out (c),a		;8715
	ld a,09ah		;8717
	out (c),a		;8719
	out (c),b		;871b
	inc a			;871d
	out (c),a		;871e
	ld a,(0c029h)		;8720
	sub 00dh		;8723
	out (c),a		;8725
	ld a,097h		;8727
	out (c),a		;8729
	ld a,(0c029h)		;872b
	and a			;872e
	jp m,L_8733		;872f
	xor a			;8732
L_8733:
	add a,030h		;8733
	ld b,a			;8735
	ld a,(0c03ah)		;8736
	add a,b			;8739
	out (c),a		;873a
	ld a,093h		;873c
	out (c),a		;873e
	ld a,01fh		;8740
	out (c),a		;8742
	ld a,082h		;8744
	out (c),a		;8746
	ld a,(0ffe7h)		;8748
	or 002h		;874b
	out (c),a		;874d
	ld (0ffe7h),a		;874f
	ld a,088h		;8752
	out (c),a		;8754
L_8756:
	ei			;8756
	ld hl,0c006h		;8757
	ld a,(hl)			;875a
	and a			;875b
	ret nz			;875c
	ld (hl),001h		;875d
	call 09006h		;875f   ; -> son1 L_9006
	xor a			;8762
	ld (0c006h),a		;8763
	ld hl,0c005h		;8766
	ld a,(hl)			;8769
	and a			;876a
	jr nz,L_8779		;876b
	inc (hl)			;876d
	ei			;876e
	call L_8A44		;876f
	call L_883C		;8772
	xor a			;8775
	ld (0c005h),a		;8776
L_8779:
	call L_8007		;8779
	ei			;877c
	ret			;877d
L_877E:
	ld c,d			;877e
	xor a			;877f
	out (c),a		;8780
	ld a,09ah		;8782
	out (c),a		;8784
	xor a			;8786
	out (c),a		;8787
	ld a,09bh		;8789
	out (c),a		;878b
	ret			;878d
L_878E:
	ld (0c01dh),sp		;878e
L_8792:
	ld sp,0d820h		;8792
	ld a,(0c40fh)		;8795
	and a			;8798
	jr z,L_87A6		;8799
	ld hl,0c021h		;879b
	inc (hl)			;879e
	bit 0,(hl)		;879f
	jr z,L_87A6		;87a1
	ld sp,0c620h		;87a3
L_87A6:
	ld a,(0c03ah)		;87a6
	ld l,a			;87a9
	ld a,03dh		;87aa
	sub l			;87ac
	sla l		;87ad
	ld b,a			;87af
	ld h,000h		;87b0
	ld a,(0c029h)		;87b2
	dec a			;87b5
	cp 00fh		;87b6
	jr nc,L_87C6		;87b8
	inc a			;87ba
	ld c,a			;87bb
	add a,b			;87bc
	ld b,a			;87bd
	ld a,l			;87be
	sla c		;87bf
	sub c			;87c1
	ld l,a			;87c2
	jr nc,L_87C6		;87c3
	dec h			;87c5
L_87C6:
	add hl,sp			;87c6
	ld sp,hl			;87c7
	ld c,d			;87c8
	ld a,03fh		;87c9
	out (c),a		;87cb
	ld a,082h		;87cd
	out (c),a		;87cf
	pop hl			;87d1
	ld a,h			;87d2
	rra			;87d3
	rra			;87d4
	neg		;87d5
	and 03fh		;87d7
	add hl,hl			;87d9
	ld l,a			;87da
	ld a,h			;87db
	and 007h		;87dc
	ld h,a			;87de
	xor a			;87df
	out (c),a		;87e0
	ld a,097h		;87e2
	out (c),a		;87e4
	jr L_87FD		;87e6
L_87E8:
	pop hl			;87e8
	ld a,h			;87e9
	rra			;87ea
	rra			;87eb
	neg		;87ec
	and 03fh		;87ee
	add hl,hl			;87f0
	ld l,a			;87f1
	ld a,h			;87f2
	and 007h		;87f3
	ld h,a			;87f5
	ld c,e			;87f6
L_87F7:
	in a,(c)		;87f7
	and 020h		;87f9
	jr z,L_87F7		;87fb
L_87FD:
	ld c,d			;87fd
	out (c),l		;87fe
	ld a,09ah		;8800
	out (c),a		;8802
	out (c),h		;8804
	inc a			;8806
	out (c),a		;8807
	djnz L_87E8		;8809
	ld b,000h		;880b
	out (c),b		;880d
	ld a,09ah		;880f
	out (c),a		;8811
	out (c),b		;8813
	inc a			;8815
	out (c),a		;8816
	ld sp,(0c01dh)		;8818
	ret			;881c
L_881D:
	ld c,d			;881d
	ld a,001h		;881e
	out (c),a		;8820
	ld a,08fh		;8822
	out (c),a		;8824
	ld c,e			;8826
	in a,(c)		;8827
	ret			;8829

; ----------------------------------------------------------------------
; DATOS sin identificar  0x882a..0x8834  (10 bytes)
DATA_882A:
	defb 04ah,03eh,002h,0edh,079h,03eh,08fh,0edh,079h,0c9h	; 882a  J>..y>..y.

; ======================================================================
; CODIGO 0x8834..0x884e  (26 bytes)
; ======================================================================


L_8834:
	xor a			;8834
	out (c),a		;8835
	ld a,08fh		;8837
	out (c),a		;8839
	ret			;883b
L_883C:
	ld hl,0c003h		;883c
L_883F:
	inc (hl)			;883f
	ld a,(0c000h)		;8840
	cp 003h		;8843
	jr nc,L_884B		;8845
	ld hl,088adh		;8847
	push hl			;884a
L_884B:
	call L_807E		;884b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x884e..0x8858  (10 bytes)
DATA_884E:
	defb 058h,088h,06ch,088h,085h,088h,087h,088h,091h,088h	; 884e  X.l.......

; ======================================================================
; CODIGO 0x8858..0x88ad  (85 bytes)
; ======================================================================


L_8858:
	call L_8B2C		;8858
	ld a,(0c010h)		;885b
	and a			;885e
	ret nz			;885f
	ld a,001h		;8860
	ld (0c010h),a		;8862
	ld a,090h		;8865
	ld (0c05ah),a		;8867
	jr L_88A1		;886a
L_886C:
	call L_8E4E		;886c
	ld a,(0c059h)		;886f
	and a			;8872
	ret z			;8873
	ld a,(0c003h)		;8874
	and 00fh		;8877
	ret nz			;8879
	ld hl,0c05ah		;887a
	dec (hl)			;887d
	ret nz			;887e
	ld a,003h		;887f
	ld (0c000h),a		;8881
	ret			;8884
L_8885:
	jr L_8899		;8885
L_8887:
	ld a,001h		;8887
	call 09003h		;8889   ; -> son1 L_9003
	call L_8B46		;888c
	jr L_88A1		;888f
L_8891:
	call L_8ABA		;8891
	ld a,(0c010h)		;8894
	and a			;8897
	ret nz			;8898
L_8899:
	xor a			;8899
	ld (0c000h),a		;889a
	ld (0c001h),a		;889d
	ret			;88a0
L_88A1:
	ld hl,0c000h		;88a1
	inc (hl)			;88a4
	xor a			;88a5
	ld (0c001h),a		;88a6
	ld (0c00fh),a		;88a9
	ret			;88ac

; ----------------------------------------------------------------------
; DATOS sin identificar  0x88ad..0x88b0  (3 bytes)
DATA_88AD:
	defb 03ah,059h,0c0h	; 88ad

; ======================================================================
; CODIGO 0x88b0..0x8982  (210 bytes)
; ======================================================================


L_88B0:
	and a			;88b0
	ret nz			;88b1
	call L_8A62		;88b2
	ld hl,0c00ch		;88b5
	call L_8A5B		;88b8
	or a			;88bb
	ret z			;88bc
	ld hl,0c004h		;88bd
	ld (hl),000h		;88c0
	ld hl,0c000h		;88c2
	ld b,(hl)			;88c5
	djnz L_88E3		;88c6
	and 030h		;88c8
	jr z,L_88D3		;88ca
	ld a,(0c00fh)		;88cc
	cp 002h		;88cf
	jr z,L_88D9		;88d1
L_88D3:
	ld a,001h		;88d3
	ld (0c00fh),a		;88d5
	ret			;88d8
L_88D9:
	ld a,040h		;88d9
	ld (0c002h),a		;88db
	ld (hl),003h		;88de
	inc hl			;88e0
	ld (hl),b			;88e1
	ret			;88e2
L_88E3:
	ld a,001h		;88e3
	ld (0c000h),a		;88e5
	xor a			;88e8
	ld (0c001h),a		;88e9
	ld (0c00fh),a		;88ec
	ret			;88ef
L_88F0:
	push af			;88f0
	ld a,001h		;88f1
	ld (0c01fh),a		;88f3
	pop af			;88f6
	call 0f37dh		;88f7
	push af			;88fa
	xor a			;88fb
	ld (0c01fh),a		;88fc
	pop af			;88ff
	ret			;8900
L_8901:
	push de			;8901
	push hl			;8902
	ld de,0d000h		;8903
	ld c,01ah		;8906
	call L_88F0		;8908
	pop hl			;890b
	pop de			;890c
	ld c,02fh		;890d
	call L_88F0		;890f
	ret			;8912
L_8913:
	push de			;8913
	push hl			;8914
	ld de,04000h		;8915
	ld c,01ah		;8918
	call L_88F0		;891a
	pop hl			;891d
	pop de			;891e
	ld c,02fh		;891f
	call L_88F0		;8921
	ret			;8924
L_8925:
	ld a,(0c05bh)		;8925
	and a			;8928
	jr z,L_893F		;8929
	ld de,09000h		;892b
	ld c,01ah		;892e
	call L_88F0		;8930
	ld hl,01000h		;8933
	ld de,00390h		;8936
	ld c,02fh		;8939
	call L_88F0		;893b
	ret			;893e
L_893F:
	ret			;893f
L_8940:
	ex af,af'			;8940
	ld a,(0c05bh)		;8941
	and a			;8944
	jr z,L_8981		;8945
	ex af,af'			;8947
	ld hl,l8980h		;8948
	call L_806B		;894b
	ld a,l			;894e
	or h			;894f
	ret z			;8950
	push hl			;8951
	ld de,0b000h		;8952
	ld c,01ah		;8955
	call L_88F0		;8957
	pop de			;895a
	push de			;895b
	ld hl,00600h		;895c
	ld c,02fh		;895f
	call L_88F0		;8961
	ld de,0d000h		;8964
	ld c,01ah		;8967
	call L_88F0		;8969
	ld hl,00100h		;896c
	ld c,02fh		;896f
	pop de			;8971
	call L_88F0		;8972
	ld hl,0d000h		;8975
	ld de,0bc00h		;8978
	ld bc,00100h		;897b
	ldir		;897e
L_8980:
	ret			;8980
L_8981:
	ret			;8981

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8982..0x8996  (20 bytes)
DATA_8982:
	defb 000h,000h,0a0h,003h,0a7h,003h,000h,000h,0aeh,003h,000h,000h,000h,000h,000h,000h	; 8982  ................
	defb 000h,000h,000h,000h	; 8992

; ======================================================================
; CODIGO 0x8996..0x8ac0  (298 bytes)
; ======================================================================


L_8996:
	push de			;8996
	ld de,0d000h		;8997
	ld c,01ah		;899a
	call L_88F0		;899c
	pop de			;899f
	ld hl,00200h		;89a0
	ld c,02fh		;89a3
	call L_88F0		;89a5
	ret			;89a8
L_89A9:
	push de			;89a9
	push hl			;89aa
	ld de,04000h		;89ab
	ld c,01ah		;89ae
	call L_88F0		;89b0
	pop hl			;89b3
	pop de			;89b4
	ld c,02fh		;89b5
	call L_88F0		;89b7
	ret			;89ba
L_89BB:
	ld de,04000h		;89bb
L_89BE:
	ld c,01ah		;89be
	call L_88F0		;89c0
	ld hl,00200h		;89c3
	ld c,02fh		;89c6
	ld de,00002h		;89c8
	call L_88F0		;89cb
	ret			;89ce
L_89CF:
	ld de,00200h		;89cf
	ld c,01ah		;89d2
	call L_88F0		;89d4
	ld hl,00300h		;89d7
	ld c,02fh		;89da
	ld de,00590h		;89dc
	call 0f37dh		;89df
	ret			;89e2
L_89E3:
	ld de,00200h		;89e3
	ld c,01ah		;89e6
	call L_88F0		;89e8
	ld hl,02000h		;89eb
	ld de,00010h		;89ee
	ld c,02fh		;89f1
	call L_88F0		;89f3
	ret			;89f6
L_89F7:
	ld de,00200h		;89f7
	ld c,01ah		;89fa
	call L_88F0		;89fc
	ld hl,01f00h		;89ff
	ld de,00410h		;8a02
	ld c,02fh		;8a05
	call L_88F0		;8a07
	ld de,04000h		;8a0a
	ld c,01ah		;8a0d
	call L_88F0		;8a0f
	ld hl,02000h		;8a12
	ld de,0042fh		;8a15
	ld c,02fh		;8a18
	call L_88F0		;8a1a
	ret			;8a1d
L_8A1E:
	push de			;8a1e
	ld de,04000h		;8a1f
	ld c,01ah		;8a22
	call L_88F0		;8a24
	pop de			;8a27
	ld hl,02000h		;8a28
	ld c,02fh		;8a2b
	call L_88F0		;8a2d
	ret			;8a30
L_8A31:
	push de			;8a31
	ld de,0cc00h		;8a32
	ld c,01ah		;8a35
	call L_88F0		;8a37
	pop de			;8a3a
	ld hl,00200h		;8a3b
	ld c,02fh		;8a3e
	call L_88F0		;8a40
	ret			;8a43
L_8A44:
	ld a,(0c059h)		;8a44
L_8A47:
	ret nz			;8a47
	nop			;8a48
	ld b,0cdh		;8a49
	ld h,(hl)			;8a4b
	adc a,d			;8a4c
	call L_8A58		;8a4d
	call L_8AA2		;8a50
	ld hl,0c00ah		;8a53
	jr L_8A5B		;8a56
L_8A58:
	ld hl,0c008h		;8a58
L_8A5B:
	ld c,(hl)			;8a5b
	ld (hl),a			;8a5c
	xor c			;8a5d
	and (hl)			;8a5e
	dec hl			;8a5f
	ld (hl),a			;8a60
	ret			;8a61
L_8A62:
	call L_8A66		;8a62
	ret			;8a65
L_8A66:
	ld e,08fh		;8a66
	ld a,00fh		;8a68
	call L_8029		;8a6a
	ld a,00eh		;8a6d
	di			;8a6f
	call L_8033		;8a70
	ei			;8a73
	cpl			;8a74
	and 03fh		;8a75
	push af			;8a77
	ld a,004h		;8a78
	call L_8042		;8a7a
	cpl			;8a7d
	and 00ch		;8a7e
	jr z,L_8A84		;8a80
	ld a,020h		;8a82
L_8A84:
	ld e,a			;8a84
	ld a,008h		;8a85
	call L_8042		;8a87
	cpl			;8a8a
	rrca			;8a8b
	rrca			;8a8c
	ld b,a			;8a8d
	and 004h		;8a8e
	or e			;8a90
	ld c,a			;8a91
	ld a,b			;8a92
	rrca			;8a93
	rrca			;8a94
	ld b,a			;8a95
	and 018h		;8a96
	or c			;8a98
	ld c,a			;8a99
	ld a,b			;8a9a
	rrca			;8a9b
	and 003h		;8a9c
	or c			;8a9e
	pop bc			;8a9f
	or b			;8aa0
	ret			;8aa1
L_8AA2:
	ld a,006h		;8aa2
	call L_8042		;8aa4
	cpl			;8aa7
	and 0e0h		;8aa8
	ld e,a			;8aaa
	ld a,007h		;8aab
	call L_8042		;8aad
	cpl			;8ab0
	and 003h		;8ab1
	or e			;8ab3
	rlca			;8ab4
	rlca			;8ab5
	rlca			;8ab6
	and 01fh		;8ab7
	ret			;8ab9
L_8ABA:
	ld a,(0c001h)		;8aba
	call L_807E		;8abd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ac0..0x8aca  (10 bytes)
DATA_8AC0:
	defb 0cah,08ah,0edh,08ah,001h,08bh,018h,08bh,027h,08bh	; 8ac0  ........'.

; ======================================================================
; CODIGO 0x8aca..0x8af7  (45 bytes)
; ======================================================================


L_8ACA:
	call L_89E3		;8aca
	ld a,003h		;8acd
	call L_8940		;8acf
	xor a			;8ad2
	ld (0c00fh),a		;8ad3
	inc a			;8ad6
	ld (0c010h),a		;8ad7
	ld (0c018h),a		;8ada
L_8ADD:
	ld hl,0c001h		;8add
	inc (hl)			;8ae0
	ret			;8ae1
L_8AE2:
	ld a,001h		;8ae2
	ld (0c010h),a		;8ae4
	ld a,002h		;8ae7
	ld (0c001h),a		;8ae9
	ret			;8aec
L_8AED:
	call 00200h		;8aed   ; -> intro1 L_0200
	ld a,(0c018h)		;8af0
	and a			;8af3
	ret nz			;8af4
	jr L_8ADD		;8af5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8af7..0x8b01  (10 bytes)
DATA_8AF7:
	defb 03eh,007h,0cdh,042h,080h,0e6h,004h,0c0h,037h,0c9h	; 8af7  >..B....7.

; ======================================================================
; CODIGO 0x8b01..0x8b22  (33 bytes)
; ======================================================================


L_8B01:
	ld a,001h		;8b01
	call 09003h		;8b03   ; -> son1 L_9003
	call L_89F7		;8b06
	ld a,005h		;8b09
	call L_8940		;8b0b
	xor a			;8b0e
	ld (0c00fh),a		;8b0f
	inc a			;8b12
	ld (0c018h),a		;8b13
	jr $-57		;8b16
L_8B18:
	call 00200h		;8b18   ; -> demo1a L_0200
	ld a,(0c018h)		;8b1b
	and a			;8b1e
	ret nz			;8b1f
	jr $-62		;8b20

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8b22..0x8b27  (5 bytes)
DATA_8B22:
	defb 0afh,032h,001h,0c0h,0c9h	; 8b22

; ======================================================================
; CODIGO 0x8b27..0x8b32  (11 bytes)
; ======================================================================


L_8B27:
	xor a			;8b27
	ld (0c001h),a		;8b28
	ret			;8b2b
L_8B2C:
	ld a,(0c001h)		;8b2c
	call L_807E		;8b2f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8b32..0x8b36  (4 bytes)
DATA_8B32:
	defb 036h,08bh,043h,08bh	; 8b32

; ======================================================================
; CODIGO 0x8b36..0x8b7e  (72 bytes)
; ======================================================================


L_8B36:
	call L_89BB		;8b36
	ld a,001h		;8b39
	ld (0c010h),a		;8b3b
	ld hl,0c001h		;8b3e
	inc (hl)			;8b41
	ret			;8b42
L_8B43:
	jp 04000h		;8b43
L_8B46:
	call L_8093		;8b46
	ret			;8b49
L_8B4A:
	di			;8b4a
	ld a,(0c02fh)		;8b4b
	ld c,a			;8b4e
	inc c			;8b4f
	ld a,(0f3dfh)		;8b50
	set 4,a		;8b53
	out (c),a		;8b55
	ld (0f3dfh),a		;8b57
	ld a,080h		;8b5a
	out (c),a		;8b5c
	ld a,03fh		;8b5e
	out (c),a		;8b60
	ld a,082h		;8b62
	out (c),a		;8b64
	ld a,007h		;8b66
	out (c),a		;8b68
	ld a,099h		;8b6a
	out (c),a		;8b6c
	ld a,056h		;8b6e
	out (c),a		;8b70
	ld a,093h		;8b72
	out (c),a		;8b74
	ld hl,08b7eh		;8b76
	ld (0c016h),hl		;8b79
	ei			;8b7c
	ret			;8b7d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8b7e..0x8b81  (3 bytes)
DATA_8B7E:
	defb 0cdh,007h,080h	; 8b7e

; ======================================================================
; CODIGO 0x8b81..0x8bc3  (66 bytes)
; ======================================================================


L_8B81:
	and a			;8b81
	jp p,L_8BB3		;8b82
	ld a,(0c02fh)		;8b85
	ld c,a			;8b88
	inc c			;8b89
	ld hl,(0c022h)		;8b8a
	ld a,h			;8b8d
	rra			;8b8e
	rra			;8b8f
	and 03fh		;8b90
	neg		;8b92
	add hl,hl			;8b94
	ld l,a			;8b95
	ld a,h			;8b96
	and 007h		;8b97
	ld h,a			;8b99
	out (c),l		;8b9a
	ld a,09ah		;8b9c
	out (c),a		;8b9e
	nop			;8ba0
	out (c),h		;8ba1
	inc a			;8ba3
	out (c),a		;8ba4
	ld de,(0c02eh)		;8ba6
	inc d			;8baa
	inc e			;8bab
	call L_881D		;8bac
	ei			;8baf
	jp L_8756		;8bb0
L_8BB3:
	ld de,(0c02eh)		;8bb3
	inc d			;8bb7
	inc e			;8bb8
	call L_881D		;8bb9
	call L_877E		;8bbc
	call L_8834		;8bbf
	ret			;8bc2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8bc3..0x8bd6  (19 bytes)
DATA_8BC3:
	defb 0cdh,04eh,08ch,0cdh,0d6h,08bh,008h,03ah,02eh,0c0h,04fh,008h,0edh,0b2h,03dh,020h	; 8bc3  .N.....:..O...=
	defb 0fbh,0ebh,0c9h	; 8bd3

; ======================================================================
; CODIGO 0x8bd6..0x8c0a  (52 bytes)
; ======================================================================


L_8BD6:
	ex de,hl			;8bd6
	ld a,c			;8bd7
	or a			;8bd8
	ld a,b			;8bd9
	ld b,c			;8bda
	ret z			;8bdb
	inc a			;8bdc
	ret			;8bdd
L_8BDE:
	ex de,hl			;8bde
	call L_8C27		;8bdf
	call L_8BD6		;8be2
	ex af,af'			;8be5
	ld a,(0c02fh)		;8be6
	ld c,a			;8be9
	ex af,af'			;8bea
L_8BEB:
	otir		;8beb
	dec a			;8bed
	jr nz,L_8BEB		;8bee
	ret			;8bf0
L_8BF1:
	push de			;8bf1
	push af			;8bf2
	call L_8C27		;8bf3
	ld d,c			;8bf6
	ld a,c			;8bf7
	or a			;8bf8
	jr z,L_8BFC		;8bf9
	inc b			;8bfb
L_8BFC:
	ld a,(0c02fh)		;8bfc
	ld c,a			;8bff
	pop af			;8c00
L_8C01:
	out (c),a		;8c01
	dec d			;8c03
	jr nz,L_8C01		;8c04
	djnz L_8C01		;8c06
	pop de			;8c08
	ret			;8c09

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8c0a..0x8c16  (12 bytes)
DATA_8C0A:
	defb 0c5h,0cdh,04eh,08ch,03ah,02eh,0c0h,04fh,0edh,078h,0c1h,0c9h	; 8c0a  ..N.:..O.x..

; ======================================================================
; CODIGO 0x8c16..0x8c24  (14 bytes)
; ======================================================================


L_8C16:
	push bc			;8c16
	push af			;8c17
	call L_8C27		;8c18
	ld a,(0c02fh)		;8c1b
	ld c,a			;8c1e
	pop af			;8c1f
	out (c),a		;8c20
	pop bc			;8c22
	ret			;8c23

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8c24..0x8c27  (3 bytes)
DATA_8C24:
	defb 032h,0f6h,0fah	; 8c24

; ======================================================================
; CODIGO 0x8c27..0x8c4e  (39 bytes)
; ======================================================================


L_8C27:
	push bc			;8c27
	ld a,(0c02fh)		;8c28
	inc a			;8c2b
	ld c,a			;8c2c
	ld a,h			;8c2d
	rlca			;8c2e
	rlca			;8c2f
	and 003h		;8c30
	ld b,a			;8c32
	ld a,(0faf6h)		;8c33
	add a,a			;8c36
	and 004h		;8c37
	or b			;8c39
	di			;8c3a
	out (c),a		;8c3b
	ld a,08eh		;8c3d
	out (c),a		;8c3f
	ld a,l			;8c41
	out (c),a		;8c42
	ld a,h			;8c44
	and 03fh		;8c45
	or 040h		;8c47
	out (c),a		;8c49
	pop bc			;8c4b
	ei			;8c4c
	ret			;8c4d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8c4e..0x8c6b  (29 bytes)
DATA_8C4E:
	defb 0c5h,03ah,02fh,0c0h,03ch,04fh,07ch,007h,007h,0e6h,003h,0f3h,0edh,079h,03eh,08eh	; 8c4e  .:/.<O|......y>.
	defb 0edh,079h,07dh,0edh,079h,07ch,0e6h,03fh,0edh,079h,0c1h,0fbh,0c9h	; 8c5e  .y}.y|.?.y...

; ======================================================================
; CODIGO 0x8c6b..0x8cc3  (88 bytes)
; ======================================================================


L_8C6B:
	ld a,c			;8c6b
	ex af,af'			;8c6c
	ld a,(0c02fh)		;8c6d
	inc a			;8c70
	ld c,a			;8c71
	ld a,b			;8c72
	di			;8c73
	out (c),a		;8c74
	ex af,af'			;8c76
	or 080h		;8c77
	out (c),a		;8c79
	ei			;8c7b
	and 07fh		;8c7c
	cp 008h		;8c7e
	ret nc			;8c80
	push hl			;8c81
	ld hl,0f3dfh		;8c82
	add a,l			;8c85
	ld l,a			;8c86
	ld (hl),b			;8c87
	pop hl			;8c88
	ret			;8c89
L_8C8A:
	ld c,000h		;8c8a
	ex de,hl			;8c8c
	ld e,(hl)			;8c8d
	inc hl			;8c8e
	ld d,(hl)			;8c8f
	inc hl			;8c90
	ex de,hl			;8c91
L_8C92:
	call L_8C27		;8c92
	exx			;8c95
	ld a,(0c02fh)		;8c96
	ld c,a			;8c99
	exx			;8c9a
L_8C9B:
	ld a,(de)			;8c9b
	and a			;8c9c
	ret z			;8c9d
	inc de			;8c9e
	ld b,a			;8c9f
	and 07fh		;8ca0
	cp b			;8ca2
	jr z,L_8CB4		;8ca3
	and a			;8ca5
	jr z,L_8C8A		;8ca6
	ld b,a			;8ca8
L_8CA9:
	call L_8CF3		;8ca9
	exx			;8cac
	out (c),a		;8cad
	exx			;8caf
	djnz L_8CA9		;8cb0
	jr L_8C9B		;8cb2
L_8CB4:
	call L_8CF3		;8cb4
L_8CB7:
	exx			;8cb7
	out (c),a		;8cb8
	exx			;8cba
	djnz L_8CB7		;8cbb
	jr L_8C9B		;8cbd
L_8CBF:
	ld c,000h		;8cbf
	jr L_8C92		;8cc1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8cc3..0x8cf3  (48 bytes)
DATA_8CC3:
	defb 00eh,001h,018h,0c5h,00eh,001h,018h,0c7h,0cdh,0d7h,08ch,03eh,020h,0cdh,079h,080h	; 8cc3  ...........> .y.
	defb 00dh,020h,0f5h,0c9h,0d5h,006h,010h,0cdh,00ah,08ch,0cdh,0f8h,08ch,0ebh,0cdh,016h	; 8cd3  . ..............
	defb 08ch,0ebh,01ch,023h,010h,0f1h,07bh,0d6h,020h,05fh,0cbh,063h,028h,0e7h,0d1h,0c9h	; 8ce3  ...#..{. _.c(...

; ======================================================================
; CODIGO 0x8cf3..0x8dc0  (205 bytes)
; ======================================================================


L_8CF3:
	ld a,(de)			;8cf3
	inc de			;8cf4
	bit 0,c		;8cf5
	ret z			;8cf7
	push bc			;8cf8
	ld c,a			;8cf9
	ld b,008h		;8cfa
L_8CFC:
	rr c		;8cfc
	rla			;8cfe
	djnz L_8CFC		;8cff
	pop bc			;8d01
	ret			;8d02
L_8D03:
	ex de,hl			;8d03
	ld e,(hl)			;8d04
	inc hl			;8d05
	ld d,(hl)			;8d06
	inc hl			;8d07
	ex de,hl			;8d08
L_8D09:
	ex af,af'			;8d09
	call L_8C27		;8d0a
	exx			;8d0d
	ld a,(0c02fh)		;8d0e
	ld c,a			;8d11
	exx			;8d12
	ex af,af'			;8d13
	ld c,a			;8d14
	ex af,af'			;8d15
L_8D16:
	ld a,(de)			;8d16
	and a			;8d17
	ret z			;8d18
	inc de			;8d19
	ld b,a			;8d1a
	and 07fh		;8d1b
	cp b			;8d1d
	jr z,L_8D32		;8d1e
	and a			;8d20
	jr z,L_8D40		;8d21
	ld b,a			;8d23
L_8D24:
	call L_8D43		;8d24
	exx			;8d27
	out (c),a		;8d28
	exx			;8d2a
	call L_8D46		;8d2b
	djnz L_8D24		;8d2e
	jr L_8D16		;8d30
L_8D32:
	call L_8D43		;8d32
L_8D35:
	exx			;8d35
	out (c),a		;8d36
	exx			;8d38
	call L_8D46		;8d39
	djnz L_8D35		;8d3c
	jr L_8D16		;8d3e
L_8D40:
	ex af,af'			;8d40
	jr L_8D03		;8d41
L_8D43:
	ld a,(de)			;8d43
	inc de			;8d44
	ret			;8d45
L_8D46:
	dec c			;8d46
	ret nz			;8d47
	ld c,a			;8d48
	ld a,080h		;8d49
	call L_8074		;8d4b
	call L_8C27		;8d4e
	ld a,c			;8d51
	ex af,af'			;8d52
	ld c,a			;8d53
	ex af,af'			;8d54
	ret			;8d55
L_8D56:
	ld a,001h		;8d56
	ld (0faf6h),a		;8d58
	ld c,00fh		;8d5b
L_8D5D:
	push bc			;8d5d
	ld hl,00100h		;8d5e
	ld de,00001h		;8d61
	call L_8901		;8d64
	pop bc			;8d67
	ld b,02bh		;8d68
	ld de,080d4h		;8d6a
	ld hl,0d000h		;8d6d
	call L_83F1		;8d70
	xor a			;8d73
	ld (0faf6h),a		;8d74
	ret			;8d77
L_8D78:
	ld a,001h		;8d78
	ld (0faf6h),a		;8d7a
	ld c,00bh		;8d7d
	jr L_8D5D		;8d7f
L_8D81:
	di			;8d81
	ld a,(0c02fh)		;8d82
	ld c,a			;8d85
	inc c			;8d86
	ld a,(0f3dfh)		;8d87
	set 4,a		;8d8a
	out (c),a		;8d8c
	ld (0f3dfh),a		;8d8e
	ld a,080h		;8d91
	out (c),a		;8d93
	ld a,01fh		;8d95
	out (c),a		;8d97
	ld a,082h		;8d99
	out (c),a		;8d9b
	ld a,002h		;8d9d
	out (c),a		;8d9f
	ld a,099h		;8da1
	out (c),a		;8da3
	ld a,047h		;8da5
	out (c),a		;8da7
	ld a,093h		;8da9
	out (c),a		;8dab
	xor a			;8dad
	out (c),a		;8dae
	ld a,097h		;8db0
	out (c),a		;8db2
	ld hl,08dc0h		;8db4
	ld (0c016h),hl		;8db7
	ei			;8dba
	xor a			;8dbb
	ld (0c082h),a		;8dbc
	ret			;8dbf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8dc0..0x8e4e  (142 bytes)
DATA_8DC0:
	defb 0cdh,007h,080h,0a7h,0f2h,00ch,08eh,03ah,02fh,0c0h,04fh,00ch,02ah,023h,0c0h,0cdh	; 8dc0  .......:/.O.*#..
	defb 0ebh,08dh,03eh,047h,0edh,079h,03eh,093h,0edh,079h,0edh,05bh,02eh,0c0h,014h,01ch	; 8dd0  ..>G.y>..y.[....
	defb 0cdh,01dh,088h,0afh,032h,02ah,0c0h,0fbh,0c3h,056h,087h,07dh,0edh,044h,0e6h,007h	; 8de0  ....2*...V.}.D..
	defb 047h,07dh,0cbh,01ch,01fh,01fh,01fh,067h,078h,0a7h,028h,001h,024h,07ch,0e6h,03fh	; 8df0  G}.....gx.(.$|.?
	defb 0edh,079h,03eh,09ah,0edh,079h,0edh,041h,03ch,0edh,079h,0c9h,0edh,05bh,02eh,0c0h	; 8e00  .y>..y.A<.y..[..
	defb 014h,01ch,0cdh,01dh,088h,021h,02ah,0c0h,07eh,0a7h,020h,012h,034h,04ah,02ah,066h	; 8e10  .....!*.~. .4J*f
	defb 0cbh,0cdh,0ebh,08dh,03eh,074h,0edh,079h,03eh,093h,0edh,079h,0fbh,0c9h,02ah,023h	; 8e20  ....>t.y>..y..*#
	defb 0c0h,0cdh,0ebh,08dh,006h,003h,0cdh,041h,08eh,04ah,0cdh,034h,088h,0cdh,07eh,087h	; 8e30  .......A.J.4..~.
	defb 0fbh,0cdh,02ah,088h,04bh,0edh,078h,0e6h,020h,028h,0fah,010h,0f8h,0c9h	; 8e40  ..*.K.x. (....

; ======================================================================
; CODIGO 0x8e4e..0x8e54  (6 bytes)
; ======================================================================


L_8E4E:
	ld a,(0c001h)		;8e4e
	call L_807E		;8e51

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8e54..0x8e58  (4 bytes)
DATA_8E54:
	defb 058h,08eh,060h,08eh	; 8e54

; ======================================================================
; CODIGO 0x8e58..0x8e64  (12 bytes)
; ======================================================================


L_8E58:
	call L_89CF		;8e58
	ld hl,0c001h		;8e5b
	inc (hl)			;8e5e
	ret			;8e5f
L_8E60:
	call 00200h		;8e60   ; -> tit1 L_0200
	ret			;8e63

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8e64..0x9000  (412 bytes)
DATA_8E64:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ea4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8eb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ec4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ed4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ee4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ef4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fe4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ff4  ............
