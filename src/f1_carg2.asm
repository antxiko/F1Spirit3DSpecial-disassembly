; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - carg2 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x80bd  (189 bytes)
; ======================================================================


L_8000:
	di			;8000
	ld sp,0d800h		;8001
	jp L_84FA		;8004
L_8007:
	ld hl,(0c02eh)		;8007
	inc l			;800a
	inc h			;800b
	ld c,h			;800c
	xor a			;800d
	out (c),a		;800e
	ld a,08fh		;8010
	out (c),a		;8012
	ld c,l			;8014
	in a,(c)		;8015
	ret			;8017
L_8018:
	push ix		;8018
	ld ix,0005fh		;801a
	jr L_8046		;801e
L_8020:
	push ix		;8020
	ld ix,00062h		;8022
	jr L_8046		;8026
L_8028:
	di			;8028
	out (0a0h),a		;8029
	push af			;802b
	ld a,e			;802c
	out (0a1h),a		;802d
	ei			;802f
	pop af			;8030
	ret			;8031
L_8032:
	di			;8032
	out (0a0h),a		;8033
	in a,(0a2h)		;8035
	ei			;8037
	ret			;8038
L_8039:
	ld c,a			;8039
	di			;803a
	in a,(0aah)		;803b
	and 0f0h		;803d
	add a,c			;803f
	out (0aah),a		;8040
	in a,(0a9h)		;8042
	ei			;8044
	ret			;8045
L_8046:
	push iy		;8046
	ld iy,(0fcc0h)		;8048
	push af			;804c
	ld a,001h		;804d
	ld (0c050h),a		;804f
	pop af			;8052
	call 0001ch		;8053   ; BIOS CALSLT - Executes inter-slot call
	push af			;8056
	xor a			;8057
	ld (0c050h),a		;8058
	pop af			;805b
	pop iy		;805c
	pop ix		;805e
	ei			;8060
	ret			;8061
L_8062:
	add a,a			;8062
	call L_806B		;8063
	ld a,(hl)			;8066
	inc hl			;8067
	ld h,(hl)			;8068
	ld l,a			;8069
	ret			;806a
L_806B:
	add a,l			;806b
	ld l,a			;806c
	ret nc			;806d
	inc h			;806e
	ret			;806f
L_8070:
	add a,e			;8070
	ld e,a			;8071
	ret nc			;8072
	inc d			;8073
	ret			;8074
L_8075:
	pop hl			;8075
	add a,a			;8076
	call L_806B		;8077
	ld a,(hl)			;807a
	inc hl			;807b
	ld h,(hl)			;807c
	ld l,a			;807d
	jp (hl)			;807e
L_807F:
	call 09000h		;807f   ; -> son2fm L_9000 o son2 L_9000
	ld a,00fh		;8082
	ld (0f3ebh),a		;8084
	call L_8020		;8087
L_808A:
	ld a,005h		;808a
	call L_8018		;808c
	xor a			;808f
	ld h,a			;8090
	ld l,a			;8091
	ld b,a			;8092
	ld c,a			;8093
	ld d,a			;8094
	call L_8273		;8095
	xor a			;8098
	ld h,a			;8099
	ld l,a			;809a
	ld b,a			;809b
	ld c,a			;809c
	ld d,001h		;809d
	call L_8273		;809f
	call L_819B		;80a2
	ld b,005h		;80a5
	ld hl,080bdh		;80a7
L_80AA:
	push bc			;80aa
	ld c,(hl)			;80ab
	inc hl			;80ac
	ld b,(hl)			;80ad
	inc hl			;80ae
	push hl			;80af
	call L_8D95		;80b0
	pop hl			;80b3
	pop bc			;80b4
	djnz L_80AA		;80b5
	call L_8159		;80b7
	jp L_812B		;80ba

; ----------------------------------------------------------------------
; DATOS sin identificar  0x80bd..0x80c7  (10 bytes)
DATA_80BD:
	defb 001h,062h,005h,0efh,006h,00fh,00bh,000h,019h,003h	; 80bd  .b........

; ======================================================================
; CODIGO 0x80c7..0x80f0  (41 bytes)
; ======================================================================


L_80C7:
	ld c,000h		;80c7
L_80C9:
	ld a,(hl)			;80c9
	rra			;80ca
	rra			;80cb
	rra			;80cc
	rra			;80cd
	call L_80DF		;80ce
	dec b			;80d1
	jr nz,L_80D6		;80d2
	ld c,0ffh		;80d4
L_80D6:
	inc b			;80d6
	ld a,(hl)			;80d7
	call L_80DF		;80d8
	dec hl			;80db
	djnz L_80C9		;80dc
	ret			;80de
L_80DF:
	and 00fh		;80df
	jr z,L_80E5		;80e1
	ld c,0ffh		;80e3
L_80E5:
	add a,010h		;80e5
	and c			;80e7
	call L_8498		;80e8
	ld a,d			;80eb
	add a,008h		;80ec
	ld d,a			;80ee
	ret			;80ef

; ----------------------------------------------------------------------
; DATOS sin identificar  0x80f0..0x8109  (25 bytes)
DATA_80F0:
	defb 0cdh,023h,081h,0cdh,016h,081h,021h,000h,000h,001h,000h,000h,0afh,016h,000h,0cdh	; 80f0  .#....!.........
	defb 073h,082h,006h,000h,00eh,017h,0cdh,095h,08dh	; 8100  s........

; ======================================================================
; CODIGO 0x8109..0x816d  (100 bytes)
; ======================================================================


L_8109:
	ld a,(0f3e0h)		;8109
	or 040h		;810c
	ld b,a			;810e
	ld c,001h		;810f
	call L_8D95		;8111
	jr L_8136		;8114
L_8116:
	ld a,(0f3e0h)		;8116
	and 0bfh		;8119
	ld b,a			;811b
	ld c,001h		;811c
	call L_8D95		;811e
	jr L_812B		;8121
L_8123:
	ld hl,07600h		;8123
	ld a,0d8h		;8126
	jp L_8D40		;8128
L_812B:
	ld a,(0ffe7h)		;812b
	or 002h		;812e
	ld b,a			;8130
	ld c,008h		;8131
	jp L_8D95		;8133
L_8136:
	ld a,(0ffe7h)		;8136
	and 0fdh		;8139
	ld b,a			;813b
	ld c,008h		;813c
	jp L_8D95		;813e
L_8141:
	push bc			;8141
	push hl			;8142
	ld b,a			;8143
	ld a,(0c02fh)		;8144
	inc a			;8147
	ld c,a			;8148
	di			;8149
	out (c),b		;814a
	ld a,090h		;814c
	out (c),a		;814e
	inc c			;8150
	out (c),d		;8151
	out (c),e		;8153
	ei			;8155
	pop hl			;8156
	pop bc			;8157
	ret			;8158
L_8159:
	ld hl,0816dh		;8159
	ld b,010h		;815c
	ld a,000h		;815e
L_8160:
	ld d,(hl)			;8160
	inc hl			;8161
	ld e,(hl)			;8162
	inc hl			;8163
	push af			;8164
	call L_8141		;8165
	pop af			;8168
	inc a			;8169
	djnz L_8160		;816a
	ret			;816c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x816d..0x818d  (32 bytes)
DATA_816D:
	defb 000h,000h,000h,000h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,027h,006h	; 816d  ......3...'.Q.'.
	defb 071h,001h,073h,003h,061h,006h,077h,007h,011h,004h,065h,002h,055h,005h,077h,007h	; 817d  q.s.a.w...e.U.w.

; ======================================================================
; CODIGO 0x818d..0x823a  (173 bytes)
; ======================================================================


L_818D:
	ld a,(hl)			;818d
	inc hl			;818e
	inc a			;818f
	ret z			;8190
	dec a			;8191
	ld d,(hl)			;8192
	inc hl			;8193
	ld e,(hl)			;8194
	inc hl			;8195
	call L_8141		;8196
	jr L_818D		;8199
L_819B:
	ld a,002h		;819b
	call L_81A5		;819d
	rra			;81a0
	jp c,L_819B		;81a1
	ret			;81a4
L_81A5:
	push bc			;81a5
	push hl			;81a6
	ld hl,(0c02eh)		;81a7
	inc h			;81aa
	inc l			;81ab
	ld c,h			;81ac
	di			;81ad
	out (c),a		;81ae
	ld a,08fh		;81b0
	out (c),a		;81b2
	ld c,l			;81b4
	in a,(c)		;81b5
	push af			;81b7
	xor a			;81b8
	ld c,h			;81b9
	out (c),a		;81ba
	ld a,08fh		;81bc
	out (c),a		;81be
	ei			;81c0
	pop af			;81c1
	pop hl			;81c2
	pop bc			;81c3
	ret			;81c4
L_81C5:
	ld e,000h		;81c5
L_81C7:
	push de			;81c7
	call L_819B		;81c8
	pop de			;81cb
	push bc			;81cc
	ld a,(0c02fh)		;81cd
	inc a			;81d0
	ld c,a			;81d1
	ld a,024h		;81d2
	di			;81d4
	out (c),a		;81d5
	ld a,091h		;81d7
	out (c),a		;81d9
	inc c			;81db
	inc c			;81dc
	out (c),h		;81dd
	xor a			;81df
	out (c),a		;81e0
	out (c),l		;81e2
	out (c),e		;81e4
	pop hl			;81e6
	out (c),h		;81e7
	xor a			;81e9
	cp h			;81ea
	jr nz,L_81EE		;81eb
	inc a			;81ed
L_81EE:
	out (c),a		;81ee
	xor a			;81f0
	out (c),a		;81f1
	out (c),a		;81f3
	out (c),l		;81f5
	out (c),a		;81f7
	ld a,070h		;81f9
	out (c),a		;81fb
	ei			;81fd
	ret			;81fe
L_81FF:
	ld e,000h		;81ff
	push de			;8201
	call L_819B		;8202
	pop de			;8205
	push bc			;8206
	ld a,(0c02fh)		;8207
	inc a			;820a
	ld c,a			;820b
	ld a,024h		;820c
	di			;820e
	out (c),a		;820f
	ld a,091h		;8211
	out (c),a		;8213
	inc c			;8215
	inc c			;8216
	out (c),h		;8217
	xor a			;8219
	out (c),a		;821a
	out (c),l		;821c
	out (c),e		;821e
	pop hl			;8220
	out (c),h		;8221
	xor a			;8223
	cp h			;8224
	jr nz,L_8228		;8225
	inc a			;8227
L_8228:
	out (c),a		;8228
	xor a			;822a
	out (c),a		;822b
	out (c),a		;822d
	out (c),l		;822f
	inc a			;8231
	out (c),a		;8232
	ld a,070h		;8234
	out (c),a		;8236
	ei			;8238
	ret			;8239

; ----------------------------------------------------------------------
; DATOS sin identificar  0x823a..0x8273  (57 bytes)
DATA_823A:
	defb 0afh,043h,0cdh,059h,082h,042h,0cdh,066h,082h,0e5h,008h,07dh,03dh,083h,06fh,042h	; 823a  .C.Y.B.f...}=.oB
	defb 008h,0cdh,066h,082h,0e1h,008h,07ch,03dh,082h,067h,043h,008h,0c3h,059h,082h,0e5h	; 824a  ..f...|=.gC..Y..
	defb 0d5h,0c5h,0f5h,05fh,0cdh,001h,082h,0f1h,0c1h,0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0f5h	; 825a  ..._............
	defb 05fh,0cdh,0c7h,081h,0f1h,0c1h,0d1h,0e1h,0c9h	; 826a  _........

; ======================================================================
; CODIGO 0x8273..0x844c  (473 bytes)
; ======================================================================


L_8273:
	ex af,af'			;8273
	call L_819B		;8274
	push bc			;8277
	ld a,(0c02fh)		;8278
	inc a			;827b
	ld c,a			;827c
	ld a,024h		;827d
	di			;827f
	out (c),a		;8280
	ld a,091h		;8282
	out (c),a		;8284
	inc c			;8286
	inc c			;8287
	out (c),h		;8288
	xor a			;828a
	out (c),a		;828b
	out (c),l		;828d
	out (c),d		;828f
	pop hl			;8291
	out (c),h		;8292
	cp h			;8294
	jr nz,L_8298		;8295
	inc a			;8297
L_8298:
	out (c),a		;8298
	xor a			;829a
	out (c),l		;829b
	cp l			;829d
	jr nz,L_82A1		;829e
	inc a			;82a0
L_82A1:
	out (c),a		;82a1
	ex af,af'			;82a3
	out (c),a		;82a4
	xor a			;82a6
	out (c),a		;82a7
	ld a,0c0h		;82a9
	out (c),a		;82ab
	ei			;82ad
	ret			;82ae
L_82AF:
	ex af,af'			;82af
	call L_819B		;82b0
	push bc			;82b3
	ld a,(0c02fh)		;82b4
	inc a			;82b7
	ld c,a			;82b8
	ld a,020h		;82b9
	di			;82bb
	out (c),a		;82bc
	ld a,091h		;82be
	out (c),a		;82c0
	inc c			;82c2
	inc c			;82c3
	out (c),h		;82c4
	xor a			;82c6
	out (c),a		;82c7
	out (c),l		;82c9
	ex af,af'			;82cb
	ld l,a			;82cc
	and 003h		;82cd
	out (c),a		;82cf
	out (c),d		;82d1
	xor a			;82d3
	out (c),a		;82d4
	out (c),e		;82d6
	ld a,l			;82d8
	rra			;82d9
	rra			;82da
	and 003h		;82db
	out (c),a		;82dd
	pop hl			;82df
	out (c),h		;82e0
	xor a			;82e2
	out (c),a		;82e3
	out (c),l		;82e5
	out (c),a		;82e7
	out (c),a		;82e9
	out (c),a		;82eb
	ld a,0d0h		;82ed
	out (c),a		;82ef
	ei			;82f1
	ret			;82f2
L_82F3:
	ex af,af'			;82f3
	call L_819B		;82f4
	push bc			;82f7
	ld a,(0c02fh)		;82f8
	inc a			;82fb
	ld c,a			;82fc
	ld a,024h		;82fd
	di			;82ff
	out (c),a		;8300
	ld a,091h		;8302
	out (c),a		;8304
	inc c			;8306
	inc c			;8307
	out (c),d		;8308
	xor a			;830a
	out (c),a		;830b
	out (c),e		;830d
	ex af,af'			;830f
	out (c),a		;8310
	pop de			;8312
	out (c),d		;8313
	xor a			;8315
	out (c),a		;8316
	out (c),e		;8318
	out (c),a		;831a
	ld a,(hl)			;831c
	inc hl			;831d
	out (c),a		;831e
	xor a			;8320
	out (c),a		;8321
	ld a,0f0h		;8323
	out (c),a		;8325
	dec c			;8327
	dec c			;8328
	ld a,0ach		;8329
	out (c),a		;832b
	ld a,091h		;832d
	out (c),a		;832f
	inc c			;8331
	inc c			;8332
L_8333:
	ld a,002h		;8333
	call L_81A5		;8335
	rra			;8338
	ret nc			;8339
	add a,a			;833a
	add a,a			;833b
	jr nc,L_8333		;833c
	ld a,(hl)			;833e
	inc hl			;833f
	out (c),a		;8340
	jr L_8333		;8342
L_8344:
	ex af,af'			;8344
	call L_819B		;8345
	ld a,(0c02fh)		;8348
	inc a			;834b
	ld c,a			;834c
	ld a,022h		;834d
	di			;834f
	out (c),a		;8350
	ld a,091h		;8352
	out (c),a		;8354
	inc c			;8356
	inc c			;8357
	out (c),l		;8358
	ex af,af'			;835a
	ld l,a			;835b
	and 003h		;835c
	out (c),a		;835e
	out (c),h		;8360
	xor a			;8362
	out (c),a		;8363
	out (c),e		;8365
	ld a,l			;8367
	rra			;8368
	rra			;8369
	and 003h		;836a
	out (c),a		;836c
	xor a			;836e
	out (c),a		;836f
	out (c),a		;8371
	out (c),d		;8373
	cp d			;8375
	jr nz,L_8379		;8376
	inc a			;8378
L_8379:
	out (c),a		;8379
	xor a			;837b
	out (c),a		;837c
	out (c),a		;837e
	ld a,0e0h		;8380
	out (c),a		;8382
	ei			;8384
	ret			;8385
L_8386:
	ex af,af'			;8386
	call L_819B		;8387
	push bc			;838a
	ld a,(0c02fh)		;838b
	inc a			;838e
	ld c,a			;838f
	ld a,020h		;8390
	di			;8392
	out (c),a		;8393
	ld a,091h		;8395
	out (c),a		;8397
	inc c			;8399
	inc c			;839a
	out (c),h		;839b
	xor a			;839d
	out (c),a		;839e
	out (c),l		;83a0
	ex af,af'			;83a2
	rlca			;83a3
	rlca			;83a4
	ld l,a			;83a5
	and 003h		;83a6
	out (c),a		;83a8
	out (c),d		;83aa
	xor a			;83ac
	out (c),a		;83ad
	out (c),e		;83af
	ld a,l			;83b1
	ld e,a			;83b2
	rlca			;83b3
	rlca			;83b4
	and 003h		;83b5
	out (c),a		;83b7
	pop hl			;83b9
	out (c),h		;83ba
	xor a			;83bc
	out (c),a		;83bd
	out (c),l		;83bf
	out (c),a		;83c1
	out (c),a		;83c3
	out (c),a		;83c5
	ld a,e			;83c7
	rra			;83c8
	rra			;83c9
	and 00fh		;83ca
	or 090h		;83cc
	out (c),a		;83ce
	ei			;83d0
	ret			;83d1
L_83D2:
	call L_8401		;83d2
	call L_84F0		;83d5
	djnz L_83D2		;83d8
	ret			;83da
L_83DB:
	ld b,008h		;83db
	ld de,0d5c0h		;83dd
L_83E0:
	push bc			;83e0
	push hl			;83e1
	ex de,hl			;83e2
	ld a,(de)			;83e3
	ld d,a			;83e4
	ld b,004h		;83e5
L_83E7:
	ld a,c			;83e7
	rl d		;83e8
	jr c,L_83ED		;83ea
	xor a			;83ec
L_83ED:
	rld		;83ed
	ld a,c			;83ef
	rl d		;83f0
	jr c,L_83F5		;83f2
	xor a			;83f4
L_83F5:
	rld		;83f5
	inc hl			;83f7
	djnz L_83E7		;83f8
	ex de,hl			;83fa
	pop hl			;83fb
	inc hl			;83fc
	pop bc			;83fd
	djnz L_83E0		;83fe
	ret			;8400
L_8401:
	push bc			;8401
	push de			;8402
	push hl			;8403
	push de			;8404
	call L_83DB		;8405
	pop de			;8408
	ld b,d			;8409
	ld d,e			;840a
	ld e,b			;840b
	srl d		;840c
	rr e		;840e
	ld a,d			;8410
	add a,080h		;8411
	ld d,a			;8413
	ld hl,0d5c0h		;8414
	call L_8422		;8417
	pop hl			;841a
	ld bc,00008h		;841b
	add hl,bc			;841e
	pop de			;841f
	pop bc			;8420
	ret			;8421
L_8422:
	push de			;8422
	ld b,008h		;8423
L_8425:
	push bc			;8425
	ld bc,00004h		;8426
	call L_8D08		;8429
	ex de,hl			;842c
	ld bc,00080h		;842d
	add hl,bc			;8430
	ex de,hl			;8431
	pop bc			;8432
	djnz L_8425		;8433
	pop de			;8435
	ret			;8436
L_8437:
	push bc			;8437
	call L_8422		;8438
	ld a,004h		;843b
	add a,e			;843d
	cp 080h		;843e
	jr nz,L_8447		;8440
	ld a,004h		;8442
	add a,d			;8444
	ld d,a			;8445
	xor a			;8446
L_8447:
	ld e,a			;8447
	pop bc			;8448
	djnz L_8437		;8449
	ret			;844b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x844c..0x8476  (42 bytes)
DATA_844C:
	defb 0d5h,006h,010h,0c5h,001h,008h,000h,0cdh,008h,08dh,0ebh,001h,080h,000h,009h,0ebh	; 844c  ................
	defb 0c1h,010h,0f0h,0d1h,0c9h,0c5h,0cdh,04ch,084h,03eh,008h,083h,0feh,080h,020h,005h	; 845c  .......L.>.... .
	defb 03eh,008h,082h,057h,0afh,05fh,0c1h,010h,0ech,0c9h	; 846c  >..W._....

; ======================================================================
; CODIGO 0x8476..0x84bc  (70 bytes)
; ======================================================================


L_8476:
	ld c,0ffh		;8476
	jr L_847C		;8478
L_847A:
	ld c,000h		;847a
L_847C:
	ld d,(hl)			;847c
	inc hl			;847d
	ld e,(hl)			;847e
	inc hl			;847f
L_8480:
	ld a,(hl)			;8480
	inc hl			;8481
	ld b,a			;8482
	inc b			;8483
	ret z			;8484
	inc b			;8485
	jr z,L_847C		;8486
	cp 030h		;8488
	jr c,L_848E		;848a
	sub 020h		;848c
L_848E:
	and c			;848e
	call L_8498		;848f
	ld a,d			;8492
	add a,008h		;8493
	ld d,a			;8495
	jr L_8480		;8496
L_8498:
	push bc			;8498
	push hl			;8499
	push de			;849a
	call L_84E0		;849b
	ld bc,00808h		;849e
	ld a,001h		;84a1
	call L_82AF		;84a3
	pop de			;84a6
	pop hl			;84a7
	pop bc			;84a8
	ret			;84a9
L_84AA:
	push bc			;84aa
	push hl			;84ab
	push de			;84ac
	call L_84E0		;84ad
	ld bc,00808h		;84b0
	ld a,001h		;84b3
	call L_82AF		;84b5
	pop de			;84b8
	pop hl			;84b9
	pop bc			;84ba
	ret			;84bb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x84bc..0x84ce  (18 bytes)
DATA_84BC:
	defb 0c5h,0e5h,0d5h,0cdh,0e0h,084h,001h,008h,008h,03eh,048h,0cdh,086h,083h,0d1h,0e1h	; 84bc  .........>H.....
	defb 0c1h,0c9h	; 84cc

; ======================================================================
; CODIGO 0x84ce..0x85fa  (300 bytes)
; ======================================================================


L_84CE:
	push bc			;84ce
	push hl			;84cf
	push de			;84d0
	call L_84E0		;84d1
	ld bc,00808h		;84d4
	ld a,005h		;84d7
	call L_82AF		;84d9
	pop de			;84dc
	pop hl			;84dd
	pop bc			;84de
	ret			;84df
L_84E0:
	ld b,a			;84e0
	and 01fh		;84e1
	add a,a			;84e3
	add a,a			;84e4
	add a,a			;84e5
	ld h,a			;84e6
	ld a,b			;84e7
	and 0e0h		;84e8
	rrca			;84ea
	rrca			;84eb
	add a,0d4h		;84ec
	ld l,a			;84ee
	ret			;84ef
L_84F0:
	ld a,d			;84f0
	add a,008h		;84f1
	ld d,a			;84f3
	ret nz			;84f4
	ld a,e			;84f5
	add a,008h		;84f6
	ld e,a			;84f8
	ret			;84f9
L_84FA:
	di			;84fa
	ld a,(0c015h)		;84fb
	exx			;84fe
	ld hl,0c000h		;84ff
	ld de,0c001h		;8502
	ld bc,017ffh		;8505
	ld (hl),000h		;8508
	ldir		;850a
	exx			;850c
	ld (0c015h),a		;850d
	call L_8FB8		;8510
	ld hl,0fd9fh		;8513
	ld de,0c03dh		;8516
	ld bc,00005h		;8519
	ldir		;851c
	ld a,(0fcc1h)		;851e
	ld hl,00006h		;8521
	call 0000ch		;8524   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0c02eh),a		;8527
	ld a,(0fcc1h)		;852a
	ld hl,00007h		;852d
	call 0000ch		;8530   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0c02fh),a		;8533
	di			;8536
	call L_857C		;8537
	ld (0c062h),a		;853a
	call L_894F		;853d
	ld hl,0867bh		;8540
	ld (0c016h),hl		;8543
	ld a,0c3h		;8546
	ld (00038h),a		;8548
	ld hl,08602h		;854b
	ld (00039h),hl		;854e
	ld (0fd9ah),a		;8551
	ld hl,08602h		;8554
	ld (0fd9bh),hl		;8557
	ld a,0c9h		;855a
	ld (0fd9fh),a		;855c
	ld a,001h		;855f
	ld (0c005h),a		;8561
	ld (0c006h),a		;8564
	call L_807F		;8567
	xor a			;856a
	ld (0f3dbh),a		;856b
	xor a			;856e
	ld (0c005h),a		;856f
	ld (0c006h),a		;8572
	xor a			;8575
	ld (0c059h),a		;8576
	ei			;8579
L_857A:
	jr L_857A		;857a
L_857C:
	xor a			;857c
	ld (0d000h),a		;857d
	ld bc,00400h		;8580
	ld hl,0fcc1h		;8583
L_8586:
	push bc			;8586
	push hl			;8587
	ld a,(hl)			;8588
	bit 7,a		;8589
	jr nz,L_85A3		;858b
	ld a,c			;858d
	call L_85B9		;858e
L_8591:
	pop hl			;8591
	pop bc			;8592
	inc hl			;8593
	inc c			;8594
	djnz L_8586		;8595
	ld a,(0f342h)		;8597
	ld h,040h		;859a
	call 00024h		;859c   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0d000h)		;859f
	ret			;85a2
L_85A3:
	call L_85A8		;85a3
	jr L_8591		;85a6
L_85A8:
	and 080h		;85a8
	or c			;85aa
	ld b,004h		;85ab
L_85AD:
	push af			;85ad
	push bc			;85ae
	call L_85B9		;85af
	pop bc			;85b2
	pop af			;85b3
	add a,004h		;85b4
	djnz L_85AD		;85b6
	ret			;85b8
L_85B9:
	ld (0d001h),a		;85b9
	ld h,040h		;85bc
	call 00024h		;85be   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,0401ch		;85c1
	ld de,085fah		;85c4
	call L_85EF		;85c7
	ret nz			;85ca
	ld hl,04018h		;85cb
	ld de,085feh		;85ce
	call L_85EF		;85d1
	ld hl,0d000h		;85d4
	jr nz,L_85E1		;85d7
	set 0,(hl)		;85d9
	ld a,001h		;85db
	ld (0c05bh),a		;85dd
	ret			;85e0
L_85E1:
	set 1,(hl)		;85e1
	ld a,(0d001h)		;85e3
	ld (0befah),a		;85e6
	ld a,001h		;85e9
	ld (0c05bh),a		;85eb
	ret			;85ee
L_85EF:
	ld b,004h		;85ef
L_85F1:
	ld a,(de)			;85f1
	cp (hl)			;85f2
	ret nz			;85f3
	inc hl			;85f4
	inc de			;85f5
	djnz L_85F1		;85f6
	xor a			;85f8
	ret			;85f9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x85fa..0x8602  (8 bytes)
DATA_85FA:
	defb 04fh,050h,04ch,04ch,041h,050h,052h,04ch	; 85fa  OPLLAPRL

; ======================================================================
; CODIGO 0x8602..0x867b  (121 bytes)
; ======================================================================


L_8602:
	push af			;8602
	push bc			;8603
	push de			;8604
	push hl			;8605
	push ix		;8606
	push iy		;8608
	ex af,af'			;860a
	push af			;860b
	exx			;860c
	push bc			;860d
	push de			;860e
	push hl			;860f
	call L_8623		;8610
	pop hl			;8613
	pop de			;8614
	pop bc			;8615
	exx			;8616
	pop af			;8617
	ex af,af'			;8618
	pop iy		;8619
	pop ix		;861b
	pop hl			;861d
	pop de			;861e
	pop bc			;861f
	pop af			;8620
	ei			;8621
	ret			;8622
L_8623:
	ld a,(0c01fh)		;8623
	and a			;8626
	jr nz,L_862D		;8627
	ld hl,(0c016h)		;8629
	jp (hl)			;862c
L_862D:
	di			;862d
	call L_8007		;862e
	ld de,(0c02eh)		;8631
	inc d			;8635
	inc e			;8636
	di			;8637
	call L_887D		;8638
	call L_8894		;863b
	ei			;863e
	call 0c03dh		;863f
	ret			;8642
L_8643:
	di			;8643
	ld a,(0c02fh)		;8644
	ld c,a			;8647
	inc c			;8648
	ld a,(0f3dfh)		;8649
	res 4,a		;864c
	out (c),a		;864e
	ld (0f3dfh),a		;8650
	ld a,080h		;8653
	out (c),a		;8655
	ld a,01fh		;8657
	out (c),a		;8659
	ld a,082h		;865b
	out (c),a		;865d
	xor a			;865f
	ld b,a			;8660
	out (c),a		;8661
	ld a,097h		;8663
	out (c),a		;8665
	out (c),b		;8667
	ld a,09ah		;8669
	out (c),a		;866b
	out (c),b		;866d
	ld a,09bh		;866f
	out (c),a		;8671
	ld hl,0867bh		;8673
	ld (0c016h),hl		;8676
	ei			;8679
	ret			;867a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x867b..0x867e  (3 bytes)
DATA_867B:
	defb 0cdh,007h,080h	; 867b

; ======================================================================
; CODIGO 0x867e..0x86b9  (59 bytes)
; ======================================================================


L_867E:
	ld de,(0c02eh)		;867e
	inc d			;8682
	inc e			;8683
	call L_887D		;8684
	call L_8894		;8687
	jp L_870D		;868a
L_868D:
	di			;868d
	ld a,(0c02fh)		;868e
	ld c,a			;8691
	inc c			;8692
	ld a,(0f3dfh)		;8693
	set 4,a		;8696
	out (c),a		;8698
	ld (0f3dfh),a		;869a
	ld a,080h		;869d
	out (c),a		;869f
	ld a,03fh		;86a1
	out (c),a		;86a3
	ld a,082h		;86a5
	out (c),a		;86a7
	ld a,007h		;86a9
	out (c),a		;86ab
	ld a,099h		;86ad
	out (c),a		;86af
	ld hl,086b9h		;86b1
	ld (0c016h),hl		;86b4
	ei			;86b7
	ret			;86b8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x86b9..0x86bc  (3 bytes)
DATA_86B9:
	defb 0cdh,007h,080h	; 86b9

; ======================================================================
; CODIGO 0x86bc..0x888a  (462 bytes)
; ======================================================================


L_86BC:
	and a			;86bc
	jp m,L_8731		;86bd
	di			;86c0
	ld de,(0c02eh)		;86c1
	inc d			;86c5
	inc e			;86c6
	ld c,d			;86c7
	ld a,(0ffe7h)		;86c8
	and 0fdh		;86cb
	out (c),a		;86cd
	ld (0ffe7h),a		;86cf
	ld a,088h		;86d2
	out (c),a		;86d4
	ld a,002h		;86d6
	out (c),a		;86d8
	ld a,08fh		;86da
	out (c),a		;86dc
	ld c,e			;86de
L_86DF:
	in a,(c)		;86df
	and 020h		;86e1
	jr z,L_86DF		;86e3
	call L_87E2		;86e5
	ld a,001h		;86e8
	di			;86ea
	out (c),a		;86eb
	ld a,08fh		;86ed
	out (c),a		;86ef
	ld c,e			;86f1
	in a,(c)		;86f2
	ld c,d			;86f4
	xor a			;86f5
	di			;86f6
	out (c),a		;86f7
	ld a,08fh		;86f9
	out (c),a		;86fb
	ld a,003h		;86fd
	out (c),a		;86ff
	ld a,08bh		;8701
	out (c),a		;8703
	ld a,03fh		;8705
	out (c),a		;8707
	ld a,086h		;8709
	out (c),a		;870b
L_870D:
	ei			;870d
	ld hl,0c006h		;870e
	ld a,(hl)			;8711
	and a			;8712
	ret nz			;8713
	ld (hl),001h		;8714
	call 09006h		;8716   ; -> son2fm L_9006 o son2 L_9006
	xor a			;8719
	ld (0c006h),a		;871a
	ld hl,0c005h		;871d
	ld a,(hl)			;8720
	and a			;8721
	jr nz,L_8730		;8722
	inc (hl)			;8724
	ei			;8725
	call L_8AE2		;8726
	call L_889C		;8729
	xor a			;872c
	ld (0c005h),a		;872d
L_8730:
	ret			;8730
L_8731:
	ld de,(0c02eh)		;8731
	inc d			;8735
	inc e			;8736
	ld c,d			;8737
	ld a,001h		;8738
	out (c),a		;873a
	ld a,08fh		;873c
	out (c),a		;873e
	ld c,e			;8740
	in a,(c)		;8741
	ld a,(0c023h)		;8743
	ld l,a			;8746
	neg		;8747
	and 007h		;8749
	ld b,a			;874b
	ld a,l			;874c
	rra			;874d
	rra			;874e
	rra			;874f
	ld h,a			;8750
	ld a,b			;8751
	and a			;8752
	jr z,L_8756		;8753
	inc h			;8755
L_8756:
	ld a,h			;8756
	and 01fh		;8757
	out (c),a		;8759
	ld a,09ah		;875b
	out (c),a		;875d
	out (c),b		;875f
	inc a			;8761
	out (c),a		;8762
	ld a,(0c029h)		;8764
	sub 00dh		;8767
	out (c),a		;8769
	ld a,097h		;876b
	out (c),a		;876d
	ld a,(0c029h)		;876f
	and a			;8772
	jp m,L_8777		;8773
	xor a			;8776
L_8777:
	add a,030h		;8777
	ld b,a			;8779
	ld a,(0c03ah)		;877a
	add a,b			;877d
	out (c),a		;877e
	ld a,093h		;8780
	out (c),a		;8782
	ld a,01fh		;8784
	out (c),a		;8786
	ld a,082h		;8788
	out (c),a		;878a
	ld a,(0ffe7h)		;878c
	or 002h		;878f
	out (c),a		;8791
	ld (0ffe7h),a		;8793
	ld a,088h		;8796
	out (c),a		;8798
	ld a,(0c09bh)		;879a
	and a			;879d
	ret nz			;879e
	ld a,001h		;879f
	out (c),a		;87a1
	ld a,08bh		;87a3
	out (c),a		;87a5
	ld a,01fh		;87a7
	out (c),a		;87a9
	ld a,086h		;87ab
	out (c),a		;87ad
	ld a,(0c047h)		;87af
	cp 003h		;87b2
	ret nz			;87b4
	ld a,(0c0a2h)		;87b5
	and a			;87b8
	ret z			;87b9
	ld hl,0c0a1h		;87ba
	inc (hl)			;87bd
	ld a,(hl)			;87be
	cp 018h		;87bf
	ret c			;87c1
	xor a			;87c2
	ld (hl),a			;87c3
	ld (0c0a2h),a		;87c4
	ld a,004h		;87c7
	ld (0c0a4h),a		;87c9
	ld sp,(0c09fh)		;87cc
	ei			;87d0
	ret			;87d1
L_87D2:
	ld c,d			;87d2
	xor a			;87d3
	out (c),a		;87d4
	ld a,09ah		;87d6
	out (c),a		;87d8
	xor a			;87da
	out (c),a		;87db
	ld a,09bh		;87dd
	out (c),a		;87df
	ret			;87e1
L_87E2:
	ld (0c01dh),sp		;87e2
L_87E6:
	ld sp,0d820h		;87e6
	ld a,(0c020h)		;87e9
	dec a			;87ec
	jr z,L_8806		;87ed
	ld a,(0c40fh)		;87ef
	and a			;87f2
	jr z,L_8806		;87f3
	ld a,(0c123h)		;87f5
	and a			;87f8
	jr z,L_8806		;87f9
	ld hl,0c021h		;87fb
	inc (hl)			;87fe
	bit 0,(hl)		;87ff
	jr z,L_8806		;8801
	ld sp,0c620h		;8803
L_8806:
	ld a,(0c03ah)		;8806
	ld l,a			;8809
	ld a,03dh		;880a
	sub l			;880c
	sla l		;880d
	ld b,a			;880f
	ld h,000h		;8810
	ld a,(0c029h)		;8812
	dec a			;8815
	cp 00fh		;8816
	jr nc,L_8826		;8818
	inc a			;881a
	ld c,a			;881b
	add a,b			;881c
	ld b,a			;881d
	ld a,l			;881e
	sla c		;881f
	sub c			;8821
	ld l,a			;8822
	jr nc,L_8826		;8823
	dec h			;8825
L_8826:
	add hl,sp			;8826
	ld sp,hl			;8827
	ld c,d			;8828
	ld a,03fh		;8829
	out (c),a		;882b
	ld a,082h		;882d
	out (c),a		;882f
	pop hl			;8831
	ld a,h			;8832
	rra			;8833
	rra			;8834
	neg		;8835
	and 03fh		;8837
	add hl,hl			;8839
	ld l,a			;883a
	ld a,h			;883b
	and 007h		;883c
	ld h,a			;883e
	xor a			;883f
	out (c),a		;8840
	ld a,097h		;8842
	out (c),a		;8844
	jr L_885D		;8846
L_8848:
	pop hl			;8848
	ld a,h			;8849
	rra			;884a
	rra			;884b
	neg		;884c
	and 03fh		;884e
	add hl,hl			;8850
	ld l,a			;8851
	ld a,h			;8852
	and 007h		;8853
	ld h,a			;8855
	ld c,e			;8856
L_8857:
	in a,(c)		;8857
	and 020h		;8859
	jr z,L_8857		;885b
L_885D:
	ld c,d			;885d
	out (c),l		;885e
	ld a,09ah		;8860
	out (c),a		;8862
	out (c),h		;8864
	inc a			;8866
	out (c),a		;8867
	djnz L_8848		;8869
	ld b,000h		;886b
	out (c),b		;886d
	ld a,09ah		;886f
	out (c),a		;8871
	out (c),b		;8873
	inc a			;8875
	out (c),a		;8876
	ld sp,(0c01dh)		;8878
	ret			;887c
L_887D:
	ld c,d			;887d
	ld a,001h		;887e
	out (c),a		;8880
	ld a,08fh		;8882
	out (c),a		;8884
	ld c,e			;8886
	in a,(c)		;8887
	ret			;8889

; ----------------------------------------------------------------------
; DATOS sin identificar  0x888a..0x8894  (10 bytes)
DATA_888A:
	defb 04ah,03eh,002h,0edh,079h,03eh,08fh,0edh,079h,0c9h	; 888a  J>..y>..y.

; ======================================================================
; CODIGO 0x8894..0x88a6  (18 bytes)
; ======================================================================


L_8894:
	xor a			;8894
	out (c),a		;8895
	ld a,08fh		;8897
	out (c),a		;8899
	ret			;889b
L_889C:
	ld hl,0c003h		;889c
L_889F:
	inc (hl)			;889f
	ld a,(0c000h)		;88a0
	call L_8075		;88a3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x88a6..0x88b0  (10 bytes)
DATA_88A6:
	defb 0b0h,088h,0c4h,088h,0e0h,088h,0e2h,088h,0ech,088h	; 88a6  ..........

; ======================================================================
; CODIGO 0x88b0..0x89f8  (328 bytes)
; ======================================================================


L_88B0:
	call L_8C21		;88b0
	ld a,(0c010h)		;88b3
	and a			;88b6
	ret nz			;88b7
	ld a,001h		;88b8
	ld (0c010h),a		;88ba
	ld a,090h		;88bd
	ld (0c05ah),a		;88bf
	jr L_88FC		;88c2
L_88C4:
	call L_8F75		;88c4
	ld a,(0c059h)		;88c7
	and a			;88ca
	ret z			;88cb
	ld a,(0c003h)		;88cc
	and 00fh		;88cf
	ret nz			;88d1
	ld hl,0c05ah		;88d2
	dec (hl)			;88d5
	ret nz			;88d6
	call L_8643		;88d7
	ld a,003h		;88da
	ld (0c000h),a		;88dc
	ret			;88df
L_88E0:
	jr L_88F4		;88e0
L_88E2:
	ld a,001h		;88e2
	call 09003h		;88e4   ; -> son2fm L_9003 o son2 L_9003
	call L_808A		;88e7
	jr L_88FC		;88ea
L_88EC:
	call L_8BA6		;88ec
	ld a,(0c010h)		;88ef
	and a			;88f2
	ret nz			;88f3
L_88F4:
	xor a			;88f4
	ld (0c000h),a		;88f5
	ld (0c001h),a		;88f8
	ret			;88fb
L_88FC:
	ld hl,0c000h		;88fc
	inc (hl)			;88ff
	xor a			;8900
	ld (0c001h),a		;8901
	ld (0c00fh),a		;8904
	ret			;8907
L_8908:
	push af			;8908
	jr L_8911		;8909
L_890B:
	push af			;890b
	ld a,001h		;890c
	call 09003h		;890e   ; -> son2fm L_9003 o son2 L_9003
L_8911:
	ei			;8911
	ld a,(0c0a6h)		;8912
	and a			;8915
	jr nz,L_8911		;8916
	xor a			;8918
	ld (0c08eh),a		;8919
	inc a			;891c
	ld (0c01fh),a		;891d
	pop af			;8920
	call 0f37dh		;8921
	push af			;8924
	xor a			;8925
	ld (0c01fh),a		;8926
	pop af			;8929
	ret			;892a
L_892B:
	push de			;892b
	push hl			;892c
	ld de,0d000h		;892d
	ld c,01ah		;8930
	call L_890B		;8932
	pop hl			;8935
	pop de			;8936
	ld c,02fh		;8937
	call L_890B		;8939
	ret			;893c
L_893D:
	push de			;893d
	push hl			;893e
	ld de,04000h		;893f
	ld c,01ah		;8942
	call L_890B		;8944
	pop hl			;8947
	pop de			;8948
	ld c,02fh		;8949
	call L_890B		;894b
	ret			;894e
L_894F:
	ld a,(0c05bh)		;894f
	and a			;8952
	jr z,L_8969		;8953
	ld de,09000h		;8955
	ld c,01ah		;8958
	call L_8908		;895a
	ld hl,01000h		;895d
	ld de,00300h		;8960
	ld c,02fh		;8963
	call L_8908		;8965
	ret			;8968
L_8969:
	ld de,09000h		;8969
	ld c,01ah		;896c
	call L_8908		;896e
	ld hl,00d00h		;8971
	ld de,00320h		;8974
	ld c,02fh		;8977
	call L_8908		;8979
	ret			;897c
L_897D:
	ex af,af'			;897d
	ld a,(0c05bh)		;897e
	and a			;8981
	jr z,L_89C3		;8982
	ex af,af'			;8984
	ld hl,089f6h		;8985
	call L_8062		;8988
	ld a,l			;898b
	or h			;898c
	ret z			;898d
	push hl			;898e
	ld de,0b000h		;898f
	ld c,01ah		;8992
	call L_890B		;8994
	pop de			;8997
	push de			;8998
	ld hl,00600h		;8999
	ld c,02fh		;899c
	call L_890B		;899e
	ld de,0d000h		;89a1
	ld c,01ah		;89a4
	call L_890B		;89a6
	ld hl,00100h		;89a9
	ld c,02fh		;89ac
	pop de			;89ae
	ld a,006h		;89af
	call L_8070		;89b1
	call L_890B		;89b4
	ld hl,0d000h		;89b7
	ld de,0bc00h		;89ba
	ld bc,00100h		;89bd
	ldir		;89c0
	ret			;89c2
L_89C3:
	ex af,af'			;89c3
	dec a			;89c4
	cp 004h		;89c5
	jr c,L_89D5		;89c7
	cp 008h		;89c9
	ld c,005h		;89cb
	jr z,L_89D4		;89cd
	cp 00ah		;89cf
	ret nz			;89d1
	ld c,004h		;89d2
L_89D4:
	ld a,c			;89d4
L_89D5:
	ld c,a			;89d5
	add a,a			;89d6
	add a,c			;89d7
	ld hl,08a0eh		;89d8
	call L_806B		;89db
	ld e,(hl)			;89de
	inc hl			;89df
	ld d,(hl)			;89e0
	inc hl			;89e1
	ld c,(hl)			;89e2
	push de			;89e3
	push bc			;89e4
	ld de,0aa00h		;89e5
	ld c,01ah		;89e8
	call L_890B		;89ea
	pop bc			;89ed
	pop de			;89ee
	ld l,000h		;89ef
	ld h,c			;89f1
	ld c,02fh		;89f2
	call L_890B		;89f4
	ret			;89f7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x89f8..0x8a20  (40 bytes)
DATA_89F8:
	defb 000h,000h,010h,003h,017h,003h,093h,003h,070h,003h,077h,003h,07eh,003h,085h,003h	; 89f8  ........p.w.~...
	defb 08ch,003h,09ah,003h,0a6h,003h,000h,000h,001h,02dh,003h,004h,031h,003h,009h,0a1h	; 8a08  .........-..1...
	defb 003h,005h,090h,004h,006h,095h,004h,004h	; 8a18  ........

; ======================================================================
; CODIGO 0x8a20..0x8bac  (396 bytes)
; ======================================================================


L_8A20:
	push de			;8a20
	ld de,0d000h		;8a21
	ld c,01ah		;8a24
	call L_890B		;8a26
	pop de			;8a29
	ld hl,00200h		;8a2a
	ld c,02fh		;8a2d
	call L_890B		;8a2f
	ret			;8a32
L_8A33:
	push de			;8a33
	push hl			;8a34
	ld de,04000h		;8a35
	ld c,01ah		;8a38
	call L_890B		;8a3a
	pop hl			;8a3d
	pop de			;8a3e
	ld c,02fh		;8a3f
	call L_890B		;8a41
	ret			;8a44
L_8A45:
	ld de,04000h		;8a45
L_8A48:
	ld c,01ah		;8a48
	call L_890B		;8a4a
	ld hl,00200h		;8a4d
	ld c,02fh		;8a50
	ld de,00002h		;8a52
	call L_890B		;8a55
	ret			;8a58
L_8A59:
	ld de,00200h		;8a59
	ld c,01ah		;8a5c
	call L_890B		;8a5e
	ld hl,00400h		;8a61
	ld c,02fh		;8a64
	ld de,00370h		;8a66
	call L_890B		;8a69
	ret			;8a6c
L_8A6D:
	ld de,00200h		;8a6d
	ld c,01ah		;8a70
	call L_890B		;8a72
	ld hl,01f00h		;8a75
	ld de,00010h		;8a78
	ld c,02fh		;8a7b
	call L_890B		;8a7d
	ret			;8a80
L_8A81:
	ld de,00200h		;8a81
	ld c,01ah		;8a84
	call L_890B		;8a86
	ld hl,01f00h		;8a89
	ld de,00018h		;8a8c
	ld c,02fh		;8a8f
	call L_890B		;8a91
	ld de,04000h		;8a94
	ld c,01ah		;8a97
	call L_890B		;8a99
	ld hl,02000h		;8a9c
	ld de,00037h		;8a9f
	ld c,02fh		;8aa2
	call L_890B		;8aa4
	ret			;8aa7
L_8AA8:
	ld de,00800h		;8aa8
	ld c,01ah		;8aab
	call L_890B		;8aad
	ld hl,01300h		;8ab0
	ld de,003c0h		;8ab3
	ld c,02fh		;8ab6
	call L_890B		;8ab8
	ret			;8abb
L_8ABC:
	push de			;8abc
	ld de,04000h		;8abd
	ld c,01ah		;8ac0
	call L_890B		;8ac2
	pop de			;8ac5
	ld hl,02000h		;8ac6
	ld c,02fh		;8ac9
	call L_890B		;8acb
	ret			;8ace
L_8ACF:
	push de			;8acf
	ld de,0cc00h		;8ad0
	ld c,01ah		;8ad3
	call L_890B		;8ad5
	pop de			;8ad8
	ld hl,00200h		;8ad9
	ld c,02fh		;8adc
	call L_890B		;8ade
	ret			;8ae1
L_8AE2:
	ld a,(0c059h)		;8ae2
L_8AE5:
	and a			;8ae5
	ret nz			;8ae6
	call L_8B54		;8ae7
	call L_8AF8		;8aea
	call L_8B02		;8aed
	call L_8B8E		;8af0
	ld hl,0c00ah		;8af3
	jr L_8AFB		;8af6
L_8AF8:
	ld hl,0c008h		;8af8
L_8AFB:
	ld c,(hl)			;8afb
	ld (hl),a			;8afc
	xor c			;8afd
	and (hl)			;8afe
	dec hl			;8aff
	ld (hl),a			;8b00
	ret			;8b01
L_8B02:
	ld hl,0c086h		;8b02
L_8B05:
	ld de,0c087h		;8b05
	ld bc,0c088h		;8b08
	ld a,008h		;8b0b
	call L_8B30		;8b0d
	ld a,(bc)			;8b10
	and a			;8b11
	jr z,L_8B19		;8b12
	ld hl,0c008h		;8b14
	set 3,(hl)		;8b17
L_8B19:
	ld hl,0c089h		;8b19
	ld de,0c08ah		;8b1c
	ld bc,0c08bh		;8b1f
	ld a,004h		;8b22
	call L_8B30		;8b24
	ld a,(bc)			;8b27
	and a			;8b28
	ret z			;8b29
	ld hl,0c008h		;8b2a
	set 2,(hl)		;8b2d
	ret			;8b2f
L_8B30:
	exx			;8b30
	ld hl,0c008h		;8b31
	and (hl)			;8b34
	exx			;8b35
	jr nz,L_8B39		;8b36
	ex de,hl			;8b38
L_8B39:
	inc (hl)			;8b39
	jr nz,L_8B3D		;8b3a
	dec (hl)			;8b3c
L_8B3D:
	ld a,(hl)			;8b3d
	cp 005h		;8b3e
	jr nc,L_8B4C		;8b40
	ld a,(de)			;8b42
	cp 005h		;8b43
	jr nc,L_8B4C		;8b45
	xor a			;8b47
	ld (de),a			;8b48
	inc a			;8b49
	ld (bc),a			;8b4a
	ret			;8b4b
L_8B4C:
	xor a			;8b4c
	ld (de),a			;8b4d
	ld (bc),a			;8b4e
	ret			;8b4f
L_8B50:
	call L_8B54		;8b50
	ret			;8b53
L_8B54:
	ld e,08fh		;8b54
	ld a,00fh		;8b56
	call L_8028		;8b58
	ld a,00eh		;8b5b
	call L_8032		;8b5d
	cpl			;8b60
	and 03fh		;8b61
	push af			;8b63
	ld a,004h		;8b64
	call L_8039		;8b66
	cpl			;8b69
	and 00ch		;8b6a
	jr z,L_8B70		;8b6c
	ld a,020h		;8b6e
L_8B70:
	ld e,a			;8b70
	ld a,008h		;8b71
	call L_8039		;8b73
	cpl			;8b76
	rrca			;8b77
	rrca			;8b78
	ld b,a			;8b79
	and 004h		;8b7a
	or e			;8b7c
	ld c,a			;8b7d
	ld a,b			;8b7e
	rrca			;8b7f
	rrca			;8b80
	ld b,a			;8b81
	and 018h		;8b82
	or c			;8b84
	ld c,a			;8b85
	ld a,b			;8b86
	rrca			;8b87
	and 003h		;8b88
	or c			;8b8a
	pop bc			;8b8b
	or b			;8b8c
	ret			;8b8d
L_8B8E:
	ld a,006h		;8b8e
L_8B90:
	call L_8039		;8b90
	cpl			;8b93
	and 0e0h		;8b94
	ld e,a			;8b96
	ld a,007h		;8b97
	call L_8039		;8b99
	cpl			;8b9c
	and 003h		;8b9d
	or e			;8b9f
	rlca			;8ba0
	rlca			;8ba1
	rlca			;8ba2
	and 01fh		;8ba3
	ret			;8ba5
L_8BA6:
	ld a,(0c001h)		;8ba6
	call L_8075		;8ba9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8bac..0x8bb6  (10 bytes)
DATA_8BAC:
	defb 0b6h,08bh,0d9h,08bh,0edh,08bh,007h,08ch,01ch,08ch	; 8bac  ..........

; ======================================================================
; CODIGO 0x8bb6..0x8bce  (24 bytes)
; ======================================================================


L_8BB6:
	call L_8A6D		;8bb6
	ld a,003h		;8bb9
	call L_897D		;8bbb
	xor a			;8bbe
	ld (0c00fh),a		;8bbf
	inc a			;8bc2
	ld (0c010h),a		;8bc3
	ld (0c018h),a		;8bc6
L_8BC9:
	ld hl,0c001h		;8bc9
	inc (hl)			;8bcc
	ret			;8bcd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8bce..0x8bd9  (11 bytes)
DATA_8BCE:
	defb 03eh,001h,032h,010h,0c0h,03eh,002h,032h,001h,0c0h,0c9h	; 8bce  >.2..>.2...

; ======================================================================
; CODIGO 0x8bd9..0x8be3  (10 bytes)
; ======================================================================


L_8BD9:
	call 00200h		;8bd9   ; -> juego2 L_0200
	ld a,(0c018h)		;8bdc
	and a			;8bdf
	ret nz			;8be0
	jr $-24		;8be1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8be3..0x8bed  (10 bytes)
DATA_8BE3:
	defb 03eh,007h,0cdh,039h,080h,0e6h,004h,0c0h,037h,0c9h	; 8be3  >..9....7.

; ======================================================================
; CODIGO 0x8bed..0x8c27  (58 bytes)
; ======================================================================


L_8BED:
	ld a,001h		;8bed
	call 09003h		;8bef   ; -> son2fm L_9003 o son2 L_9003
	call L_8A81		;8bf2
	ld a,(0c090h)		;8bf5
	add a,005h		;8bf8
	call L_897D		;8bfa
	xor a			;8bfd
	ld (0c00fh),a		;8bfe
	inc a			;8c01
	ld (0c018h),a		;8c02
	jr $-60		;8c05
L_8C07:
	call 00200h		;8c07   ; -> carr3a L_0200
	ld a,(0c018h)		;8c0a
	and a			;8c0d
	ret nz			;8c0e
	ld hl,0c090h		;8c0f
	ld a,(hl)			;8c12
	inc a			;8c13
	and 003h		;8c14
	ld (hl),a			;8c16
	xor a			;8c17
	ld (0c001h),a		;8c18
	ret			;8c1b
L_8C1C:
	xor a			;8c1c
	ld (0c001h),a		;8c1d
	ret			;8c20
L_8C21:
	ld a,(0c001h)		;8c21
	call L_8075		;8c24

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8c27..0x8c2b  (4 bytes)
DATA_8C27:
	defb 02bh,08ch,038h,08ch	; 8c27

; ======================================================================
; CODIGO 0x8c2b..0x8c49  (30 bytes)
; ======================================================================


L_8C2B:
	call L_8A45		;8c2b
	ld a,001h		;8c2e
	ld (0c010h),a		;8c30
	ld hl,0c001h		;8c33
	inc (hl)			;8c36
	ret			;8c37
L_8C38:
	jp 04000h		;8c38   ; -> pre2 L_4000
L_8C3B:
	call L_8C46		;8c3b
	cp 004h		;8c3e
	jr z,L_8C44		;8c40
	scf			;8c42
	ret			;8c43
L_8C44:
	or a			;8c44
	ret			;8c45
L_8C46:
	ld a,004h		;8c46
	ret			;8c48

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8c49..0x8c74  (43 bytes)
DATA_8C49:
	defb 0c5h,0d5h,0e5h,0ddh,0e5h,0fdh,0e5h,03ah,0c1h,0fch,032h,065h,08ch,03eh,000h,006h	; 8c49  .......:..2e.>..
	defb 001h,00eh,0f9h,01eh,00eh,016h,000h,021h,000h,0d0h,0b7h,0f7h,000h,044h,001h,0fdh	; 8c59  .......!.....D..
	defb 0e1h,0ddh,0e1h,0e1h,0d1h,0c1h,0c9h,0cdh,08ah,080h,0c9h	; 8c69  ...........

; ======================================================================
; CODIGO 0x8c74..0x8ca8  (52 bytes)
; ======================================================================


L_8C74:
	di			;8c74
	ld a,(0c02fh)		;8c75
	ld c,a			;8c78
	inc c			;8c79
	ld a,(0f3dfh)		;8c7a
	set 4,a		;8c7d
	out (c),a		;8c7f
	ld (0f3dfh),a		;8c81
	ld a,080h		;8c84
	out (c),a		;8c86
	ld a,03fh		;8c88
	out (c),a		;8c8a
	ld a,082h		;8c8c
	out (c),a		;8c8e
	ld a,007h		;8c90
	out (c),a		;8c92
	ld a,099h		;8c94
	out (c),a		;8c96
	ld a,056h		;8c98
	out (c),a		;8c9a
	ld a,093h		;8c9c
	out (c),a		;8c9e
	ld hl,08ca8h		;8ca0
	ld (0c016h),hl		;8ca3
	ei			;8ca6
	ret			;8ca7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ca8..0x8cab  (3 bytes)
DATA_8CA8:
	defb 0cdh,007h,080h	; 8ca8

; ======================================================================
; CODIGO 0x8cab..0x8ced  (66 bytes)
; ======================================================================


L_8CAB:
	and a			;8cab
	jp p,L_8CDD		;8cac
	ld a,(0c02fh)		;8caf
	ld c,a			;8cb2
	inc c			;8cb3
	ld hl,(0c022h)		;8cb4
	ld a,h			;8cb7
	rra			;8cb8
	rra			;8cb9
	and 03fh		;8cba
	neg		;8cbc
	add hl,hl			;8cbe
	ld l,a			;8cbf
	ld a,h			;8cc0
	and 007h		;8cc1
	ld h,a			;8cc3
	out (c),l		;8cc4
	ld a,09ah		;8cc6
	out (c),a		;8cc8
	nop			;8cca
	out (c),h		;8ccb
	inc a			;8ccd
	out (c),a		;8cce
	ld de,(0c02eh)		;8cd0
	inc d			;8cd4
	inc e			;8cd5
	call L_887D		;8cd6
	ei			;8cd9
	jp L_870D		;8cda
L_8CDD:
	ld de,(0c02eh)		;8cdd
	inc d			;8ce1
	inc e			;8ce2
	call L_887D		;8ce3
	call L_87D2		;8ce6
	call L_8894		;8ce9
	ret			;8cec

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ced..0x8d00  (19 bytes)
DATA_8CED:
	defb 0cdh,078h,08dh,0cdh,000h,08dh,008h,03ah,02eh,0c0h,04fh,008h,0edh,0b2h,03dh,020h	; 8ced  .x.....:..O...=
	defb 0fbh,0ebh,0c9h	; 8cfd

; ======================================================================
; CODIGO 0x8d00..0x8d34  (52 bytes)
; ======================================================================


L_8D00:
	ex de,hl			;8d00
	ld a,c			;8d01
	or a			;8d02
	ld a,b			;8d03
	ld b,c			;8d04
	ret z			;8d05
	inc a			;8d06
	ret			;8d07
L_8D08:
	ex de,hl			;8d08
	call L_8D51		;8d09
	call L_8D00		;8d0c
	ex af,af'			;8d0f
	ld a,(0c02fh)		;8d10
	ld c,a			;8d13
	ex af,af'			;8d14
L_8D15:
	otir		;8d15
	dec a			;8d17
	jr nz,L_8D15		;8d18
	ret			;8d1a
L_8D1B:
	push de			;8d1b
	push af			;8d1c
	call L_8D51		;8d1d
	ld d,c			;8d20
	ld a,c			;8d21
	or a			;8d22
	jr z,L_8D26		;8d23
	inc b			;8d25
L_8D26:
	ld a,(0c02fh)		;8d26
	ld c,a			;8d29
	pop af			;8d2a
L_8D2B:
	out (c),a		;8d2b
	dec d			;8d2d
	jr nz,L_8D2B		;8d2e
	djnz L_8D2B		;8d30
	pop de			;8d32
	ret			;8d33

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8d34..0x8d40  (12 bytes)
DATA_8D34:
	defb 0c5h,0cdh,078h,08dh,03ah,02eh,0c0h,04fh,0edh,078h,0c1h,0c9h	; 8d34  ..x.:..O.x..

; ======================================================================
; CODIGO 0x8d40..0x8d4e  (14 bytes)
; ======================================================================


L_8D40:
	push bc			;8d40
	push af			;8d41
	call L_8D51		;8d42
	ld a,(0c02fh)		;8d45
	ld c,a			;8d48
	pop af			;8d49
	out (c),a		;8d4a
	pop bc			;8d4c
	ret			;8d4d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8d4e..0x8d51  (3 bytes)
DATA_8D4E:
	defb 032h,0f6h,0fah	; 8d4e

; ======================================================================
; CODIGO 0x8d51..0x8d78  (39 bytes)
; ======================================================================


L_8D51:
	push bc			;8d51
	ld a,(0c02fh)		;8d52
	inc a			;8d55
	ld c,a			;8d56
	ld a,h			;8d57
	rlca			;8d58
	rlca			;8d59
	and 003h		;8d5a
	ld b,a			;8d5c
	ld a,(0faf6h)		;8d5d
	add a,a			;8d60
	and 004h		;8d61
	or b			;8d63
	di			;8d64
	out (c),a		;8d65
	ld a,08eh		;8d67
	out (c),a		;8d69
	ld a,l			;8d6b
	out (c),a		;8d6c
	ld a,h			;8d6e
	and 03fh		;8d6f
	or 040h		;8d71
	out (c),a		;8d73
	ei			;8d75
	pop bc			;8d76
	ret			;8d77

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8d78..0x8d95  (29 bytes)
DATA_8D78:
	defb 0c5h,03ah,02fh,0c0h,03ch,04fh,07ch,007h,007h,0e6h,003h,0f3h,0edh,079h,03eh,08eh	; 8d78  .:/.<O|......y>.
	defb 0edh,079h,07dh,0edh,079h,07ch,0e6h,03fh,0edh,079h,0fbh,0c1h,0c9h	; 8d88  .y}.y|.?.y...

; ======================================================================
; CODIGO 0x8d95..0x8ded  (88 bytes)
; ======================================================================


L_8D95:
	ld a,c			;8d95
	ex af,af'			;8d96
	ld a,(0c02fh)		;8d97
	inc a			;8d9a
	ld c,a			;8d9b
	ld a,b			;8d9c
	di			;8d9d
	out (c),a		;8d9e
	ex af,af'			;8da0
	or 080h		;8da1
	out (c),a		;8da3
	ei			;8da5
	and 07fh		;8da6
	cp 008h		;8da8
	ret nc			;8daa
	push hl			;8dab
	ld hl,0f3dfh		;8dac
	add a,l			;8daf
	ld l,a			;8db0
	ld (hl),b			;8db1
	pop hl			;8db2
	ret			;8db3
L_8DB4:
	ld c,000h		;8db4
	ex de,hl			;8db6
	ld e,(hl)			;8db7
	inc hl			;8db8
	ld d,(hl)			;8db9
	inc hl			;8dba
	ex de,hl			;8dbb
L_8DBC:
	call L_8D51		;8dbc
	exx			;8dbf
	ld a,(0c02fh)		;8dc0
	ld c,a			;8dc3
	exx			;8dc4
L_8DC5:
	ld a,(de)			;8dc5
	and a			;8dc6
	ret z			;8dc7
	inc de			;8dc8
	ld b,a			;8dc9
	and 07fh		;8dca
	cp b			;8dcc
	jr z,L_8DDE		;8dcd
	and a			;8dcf
	jr z,L_8DB4		;8dd0
	ld b,a			;8dd2
L_8DD3:
	call L_8DF5		;8dd3
	exx			;8dd6
	out (c),a		;8dd7
	exx			;8dd9
	djnz L_8DD3		;8dda
	jr L_8DC5		;8ddc
L_8DDE:
	call L_8DF5		;8dde
L_8DE1:
	exx			;8de1
	out (c),a		;8de2
	exx			;8de4
	djnz L_8DE1		;8de5
	jr L_8DC5		;8de7
L_8DE9:
	ld c,000h		;8de9
	jr L_8DBC		;8deb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ded..0x8df5  (8 bytes)
DATA_8DED:
	defb 00eh,001h,018h,0c5h,00eh,001h,018h,0c7h	; 8ded  ........

; ======================================================================
; CODIGO 0x8df5..0x8ec2  (205 bytes)
; ======================================================================


L_8DF5:
	ld a,(de)			;8df5
	inc de			;8df6
	bit 0,c		;8df7
	ret z			;8df9
	push bc			;8dfa
	ld c,a			;8dfb
	ld b,008h		;8dfc
L_8DFE:
	rr c		;8dfe
	rla			;8e00
	djnz L_8DFE		;8e01
	pop bc			;8e03
	ret			;8e04
L_8E05:
	ex de,hl			;8e05
	ld e,(hl)			;8e06
	inc hl			;8e07
	ld d,(hl)			;8e08
	inc hl			;8e09
	ex de,hl			;8e0a
L_8E0B:
	ex af,af'			;8e0b
	call L_8D51		;8e0c
	exx			;8e0f
	ld a,(0c02fh)		;8e10
	ld c,a			;8e13
	exx			;8e14
	ex af,af'			;8e15
	ld c,a			;8e16
	ex af,af'			;8e17
L_8E18:
	ld a,(de)			;8e18
	and a			;8e19
	ret z			;8e1a
	inc de			;8e1b
	ld b,a			;8e1c
	and 07fh		;8e1d
	cp b			;8e1f
	jr z,L_8E34		;8e20
	and a			;8e22
	jr z,L_8E42		;8e23
	ld b,a			;8e25
L_8E26:
	call L_8E45		;8e26
	exx			;8e29
	out (c),a		;8e2a
	exx			;8e2c
	call L_8E48		;8e2d
	djnz L_8E26		;8e30
	jr L_8E18		;8e32
L_8E34:
	call L_8E45		;8e34
L_8E37:
	exx			;8e37
	out (c),a		;8e38
	exx			;8e3a
	call L_8E48		;8e3b
	djnz L_8E37		;8e3e
	jr L_8E18		;8e40
L_8E42:
	ex af,af'			;8e42
	jr L_8E05		;8e43
L_8E45:
	ld a,(de)			;8e45
	inc de			;8e46
	ret			;8e47
L_8E48:
	dec c			;8e48
	ret nz			;8e49
	ld c,a			;8e4a
	ld a,080h		;8e4b
	call L_806B		;8e4d
	call L_8D51		;8e50
	ld a,c			;8e53
	ex af,af'			;8e54
	ld c,a			;8e55
	ex af,af'			;8e56
	ret			;8e57
L_8E58:
	ld a,001h		;8e58
	ld (0faf6h),a		;8e5a
	ld c,00fh		;8e5d
L_8E5F:
	push bc			;8e5f
	ld hl,00100h		;8e60
	ld de,00001h		;8e63
	call L_892B		;8e66
	pop bc			;8e69
	ld b,02eh		;8e6a
	ld de,080d4h		;8e6c
	ld hl,0d000h		;8e6f
	call L_83D2		;8e72
	xor a			;8e75
	ld (0faf6h),a		;8e76
	ret			;8e79
L_8E7A:
	ld a,001h		;8e7a
	ld (0faf6h),a		;8e7c
	ld c,00bh		;8e7f
	jr L_8E5F		;8e81
L_8E83:
	di			;8e83
	ld a,(0c02fh)		;8e84
	ld c,a			;8e87
	inc c			;8e88
	ld a,(0f3dfh)		;8e89
	set 4,a		;8e8c
	out (c),a		;8e8e
	ld (0f3dfh),a		;8e90
	ld a,080h		;8e93
	out (c),a		;8e95
	ld a,01fh		;8e97
	out (c),a		;8e99
	ld a,082h		;8e9b
	out (c),a		;8e9d
	ld a,002h		;8e9f
	out (c),a		;8ea1
	ld a,099h		;8ea3
	out (c),a		;8ea5
	ld a,047h		;8ea7
	out (c),a		;8ea9
	ld a,093h		;8eab
	out (c),a		;8ead
	xor a			;8eaf
	out (c),a		;8eb0
	ld a,097h		;8eb2
	out (c),a		;8eb4
	ld hl,08ec2h		;8eb6
	ld (0c016h),hl		;8eb9
	ei			;8ebc
	xor a			;8ebd
	ld (0c082h),a		;8ebe
	ret			;8ec1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ec2..0x8f75  (179 bytes)
DATA_8EC2:
	defb 0cdh,007h,080h,0a7h,0f2h,01eh,08fh,03ah,02fh,0c0h,04fh,00ch,02ah,023h,0c0h,0cdh	; 8ec2  .......:/.O.*#..
	defb 0fdh,08eh,03eh,047h,0edh,079h,03eh,093h,0edh,079h,0edh,05bh,02eh,0c0h,014h,01ch	; 8ed2  ..>G.y>..y.[....
	defb 0cdh,07dh,088h,0afh,032h,02ah,0c0h,03eh,001h,0edh,079h,03eh,08bh,0edh,079h,03eh	; 8ee2  .}..2*.>..y>..y>
	defb 01fh,0edh,079h,03eh,086h,0edh,079h,0fbh,0c3h,00dh,087h,07dh,0edh,044h,0e6h,007h	; 8ef2  ..y>..y....}.D..
	defb 047h,07dh,0cbh,01ch,01fh,01fh,01fh,067h,078h,0a7h,028h,001h,024h,07ch,0e6h,03fh	; 8f02  G}.....gx.(.$|.?
	defb 0edh,079h,03eh,09ah,0edh,079h,0edh,041h,03ch,0edh,079h,0c9h,0edh,05bh,02eh,0c0h	; 8f12  .y>..y.A<.y..[..
	defb 014h,01ch,0cdh,07dh,088h,021h,02ah,0c0h,07eh,0a7h,020h,012h,034h,04ah,02ah,066h	; 8f22  ...}.!*.~. .4J*f
	defb 0cbh,0cdh,0fdh,08eh,03eh,074h,0edh,079h,03eh,093h,0edh,079h,0fbh,0c9h,02ah,023h	; 8f32  ....>t.y>..y..*#
	defb 0c0h,0cdh,0fdh,08eh,006h,003h,0cdh,068h,08fh,04ah,0cdh,094h,088h,0cdh,0d2h,087h	; 8f42  .......h.J......
	defb 006h,000h,010h,0feh,03eh,003h,0edh,079h,03eh,08bh,0edh,079h,03eh,03fh,0edh,079h	; 8f52  ....>..y>..y>?.y
	defb 03eh,086h,0edh,079h,0fbh,0c9h,0cdh,08ah,088h,04bh,0edh,078h,0e6h,020h,028h,0fah	; 8f62  >..y.....K.x. (.
	defb 010h,0f8h,0c9h	; 8f72

; ======================================================================
; CODIGO 0x8f75..0x8f7b  (6 bytes)
; ======================================================================


L_8F75:
	ld a,(0c001h)		;8f75
	call L_8075		;8f78

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8f7b..0x8f7f  (4 bytes)
DATA_8F7B:
	defb 07fh,08fh,087h,08fh	; 8f7b

; ======================================================================
; CODIGO 0x8f7f..0x8fb5  (54 bytes)
; ======================================================================


L_8F7F:
	call L_8A59		;8f7f
	ld hl,0c001h		;8f82
	inc (hl)			;8f85
	ret			;8f86
L_8F87:
	call 00200h		;8f87   ; -> tit2 L_0200
	ret			;8f8a
L_8F8B:
	call L_8FC5		;8f8b
	ld de,00000h		;8f8e
	ld hl,00100h		;8f91
	call L_892B		;8f94
	call L_8FB8		;8f97
	ld hl,0d00dh		;8f9a
	ld de,08fb5h		;8f9d
	ld b,003h		;8fa0
L_8FA2:
	ld a,(de)			;8fa2
	cp (hl)			;8fa3
	jr nz,L_8FAF		;8fa4
	inc hl			;8fa6
	inc de			;8fa7
	djnz L_8FA2		;8fa8
	ld a,(0c08fh)		;8faa
	cp (hl)			;8fad
	ret z			;8fae
L_8FAF:
	ld a,001h		;8faf
	ld (0c08eh),a		;8fb1
	ret			;8fb4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8fb5..0x8fb8  (3 bytes)
DATA_8FB5:
	defb 04eh,04fh,02eh	; 8fb5

; ======================================================================
; CODIGO 0x8fb8..0x8fd6  (30 bytes)
; ======================================================================


L_8FB8:
	ld hl,0c08ch		;8fb8
	ld (0f323h),hl		;8fbb
	ld hl,08fd6h		;8fbe
	ld (0c08ch),hl		;8fc1
	ret			;8fc4
L_8FC5:
	ld hl,0c08ch		;8fc5
	ld (0f323h),hl		;8fc8
	ld hl,08fe4h		;8fcb
	ld (0c08ch),hl		;8fce
	xor a			;8fd1
	ld (0c08eh),a		;8fd2
	ret			;8fd5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8fd6..0x9000  (42 bytes)
DATA_8FD6:
	defb 079h,0e6h,0feh,00eh,001h,0c0h,00eh,000h,03eh,002h,032h,08eh,0c0h,0c9h,03eh,001h	; 8fd6  y.......>.2...>.
	defb 032h,08eh,0c0h,00eh,000h,0c9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fe6  2...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ff6  ..........
