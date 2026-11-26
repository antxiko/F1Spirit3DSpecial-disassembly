; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - son1 (se ejecuta en 0x9000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9161  (353 bytes)
; ======================================================================


L_9000:
	jp L_9009		;9000
L_9003:
	jp L_9169		;9003
L_9006:
	jp L_900C		;9006
L_9009:
	jp L_900F		;9009
L_900C:
	jp L_9397		;900c
L_900F:
	ld a,0bfh		;900f
	ld (0becbh),a		;9011
	ld e,a			;9014
	ld a,007h		;9015
	call 08029h		;9017   ; -> carg1 escribe_psg
	call L_90ED		;901a
	cp 001h		;901d
	jr z,L_9041		;901f
	cp 002h		;9021
	jr z,L_9036		;9023
	cp 003h		;9025
	jr nz,L_9041		;9027
	ld a,(0befah)		;9029
	call 00024h		;902c   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,010h		;902f
	ld (07ff6h),a		;9031
	jr L_9041		;9034
L_9036:
	ld a,(0befah)		;9036
	call 00024h		;9039   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,011h		;903c
	ld (07ff6h),a		;903e
L_9041:
	call L_90DF		;9041
	call L_9056		;9044
	call L_9064		;9047
	call L_90B3		;904a
	ld a,(0f342h)		;904d
	ld h,040h		;9050
	call 00024h		;9052   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;9055
L_9056:
	ld a,00eh		;9056
	ld e,020h		;9058
	call L_A278		;905a
	ld a,00fh		;905d
	ld e,000h		;905f
	jp L_A278		;9061
L_9064:
	ld a,020h		;9064
	ld e,000h		;9066
	call L_A278		;9068
	ld b,010h		;906b
L_906D:
	djnz L_906D		;906d
	ld a,021h		;906f
	call L_A278		;9071
	ld b,010h		;9074
L_9076:
	djnz L_9076		;9076
	ld a,022h		;9078
	call L_A278		;907a
	ld b,010h		;907d
L_907F:
	djnz L_907F		;907f
	ld a,023h		;9081
	call L_A278		;9083
	ld b,010h		;9086
L_9088:
	djnz L_9088		;9088
	ld a,024h		;908a
	call L_A278		;908c
	ld b,010h		;908f
L_9091:
	djnz L_9091		;9091
	ld a,025h		;9093
	call L_A278		;9095
	ld b,010h		;9098
L_909A:
	djnz L_909A		;909a
	ld a,026h		;909c
	call L_A278		;909e
	ld b,010h		;90a1
L_90A3:
	djnz L_90A3		;90a3
	ld a,027h		;90a5
	call L_A278		;90a7
	ld b,010h		;90aa
L_90AC:
	djnz L_90AC		;90ac
	ld a,028h		;90ae
	jp L_A278		;90b0
L_90B3:
	ld a,030h		;90b3
	ld e,0bfh		;90b5
	call L_A278		;90b7
	ld a,031h		;90ba
	call L_A278		;90bc
	ld a,032h		;90bf
	call L_A278		;90c1
	ld a,033h		;90c4
	call L_A278		;90c6
	ld a,034h		;90c9
	call L_A278		;90cb
	ld a,035h		;90ce
	call L_A278		;90d0
	ld a,036h		;90d3
	call L_A278		;90d5
	ld a,037h		;90d8
	call L_A278		;90da
	ld a,038h		;90dd
L_90DF:
	ld hl,0bd00h		;90df
	ld de,0bd01h		;90e2
	ld bc,002ffh		;90e5
	ld (hl),000h		;90e8
	ldir		;90ea
	ret			;90ec
L_90ED:
	xor a			;90ed
	ld (0d000h),a		;90ee
	ld bc,00400h		;90f1
	ld hl,0fcc1h		;90f4
L_90F7:
	push bc			;90f7
	push hl			;90f8
	ld a,(hl)			;90f9
	bit 7,a		;90fa
	jr nz,L_9114		;90fc
	ld a,c			;90fe
	call L_912A		;90ff
L_9102:
	pop hl			;9102
	pop bc			;9103
	inc hl			;9104
	inc c			;9105
	djnz L_90F7		;9106
	ld a,(0f342h)		;9108
	ld h,040h		;910b
	call 00024h		;910d   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0d000h)		;9110
	ret			;9113
L_9114:
	call L_9119		;9114
	jr L_9102		;9117
L_9119:
	and 080h		;9119
	or c			;911b
	ld b,004h		;911c
L_911E:
	push af			;911e
	push bc			;911f
	call L_912A		;9120
	pop bc			;9123
	pop af			;9124
	add a,004h		;9125
	djnz L_911E		;9127
	ret			;9129
L_912A:
	ld (0d001h),a		;912a
	ld h,040h		;912d
	call 00024h		;912f   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,0401ch		;9132
	ld de,09161h		;9135
	call L_9156		;9138
	ret nz			;913b
	ld hl,04018h		;913c
	ld de,09165h		;913f
	call L_9156		;9142
	ld hl,0d000h		;9145
	jr nz,L_914D		;9148
	set 0,(hl)		;914a
	ret			;914c
L_914D:
	set 1,(hl)		;914d
	ld a,(0d001h)		;914f
	ld (0befah),a		;9152
	ret			;9155
L_9156:
	ld b,004h		;9156
L_9158:
	ld a,(de)			;9158
	cp (hl)			;9159
	ret nz			;915a
	inc hl			;915b
	inc de			;915c
	djnz L_9158		;915d
	xor a			;915f
	ret			;9160

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9161..0x9169  (8 bytes)
DATA_9161:
	defb 04fh,050h,04ch,04ch,041h,050h,052h,04ch	; 9161  OPLLAPRL

; ======================================================================
; CODIGO 0x9169..0x9318  (431 bytes)
; ======================================================================


L_9169:
	push iy		;9169
	push ix		;916b
	push hl			;916d
	push de			;916e
	push bc			;916f
	push af			;9170
	push af			;9171
	ld (0bf00h),a		;9172
	ld a,001h		;9175
	ld (0beffh),a		;9177
	pop af			;917a
	call L_918B		;917b
	xor a			;917e
	ld (0beffh),a		;917f
	pop af			;9182
	pop bc			;9183
	pop de			;9184
	pop hl			;9185
	pop ix		;9186
	pop iy		;9188
	ret			;918a
L_918B:
	ld c,a			;918b
	cp 082h		;918c
	jp z,L_9351		;918e
	cp 083h		;9191
	jp z,L_9358		;9193
	cp 084h		;9196
	jp z,L_9363		;9198
	cp 080h		;919b
	jp z,L_937A		;919d
	cp 086h		;91a0
	jp z,L_9395		;91a2
	cp 085h		;91a5
	jp z,L_9396		;91a7
	cp 081h		;91aa
	call z,L_937B		;91ac
	ld hl,0beb9h		;91af
	ld (hl),c			;91b2
	ld hl,0ac2ch		;91b3
	ld a,c			;91b6
	add a,c			;91b7
	ld e,a			;91b8
	ld d,000h		;91b9
	add hl,de			;91bb
	ld e,(hl)			;91bc
	inc hl			;91bd
	ld d,(hl)			;91be
	ex de,hl			;91bf
	ld de,0bebah		;91c0
	ld bc,00017h		;91c3
	ldir		;91c6
	ld ix,0bebdh		;91c8
	ld hl,0bebah		;91cc
	bit 7,(hl)		;91cf
	jr z,L_91EB		;91d1
	push ix		;91d3
	ld ix,0bd00h		;91d5
	call L_937C		;91d9
	pop ix		;91dc
	inc hl			;91de
	inc hl			;91df
	ld a,(hl)			;91e0
	ld hl,0bd01h		;91e1
	call L_92F8		;91e4
	inc ix		;91e7
	inc ix		;91e9
L_91EB:
	ld hl,0bebah		;91eb
	bit 6,(hl)		;91ee
	jr z,L_920A		;91f0
	push ix		;91f2
	ld ix,0bd2ch		;91f4
	call L_937C		;91f8
	pop ix		;91fb
	inc hl			;91fd
	inc hl			;91fe
	ld a,(hl)			;91ff
	ld hl,0bd2dh		;9200
	call L_92F8		;9203
	inc ix		;9206
	inc ix		;9208
L_920A:
	ld hl,0bebah		;920a
	bit 5,(hl)		;920d
	jr z,L_9229		;920f
	push ix		;9211
	ld ix,0bd58h		;9213
	call L_937C		;9217
	pop ix		;921a
	inc hl			;921c
	inc hl			;921d
	ld a,(hl)			;921e
	ld hl,0bd59h		;921f
	call L_92F8		;9222
	inc ix		;9225
	inc ix		;9227
L_9229:
	ld hl,0bebah		;9229
	bit 4,(hl)		;922c
	jr z,L_9248		;922e
	push ix		;9230
	ld ix,0bd84h		;9232
	call L_937C		;9236
	pop ix		;9239
	inc hl			;923b
	inc hl			;923c
	ld a,(hl)			;923d
	ld hl,0bd85h		;923e
	call L_92F8		;9241
	inc ix		;9244
	inc ix		;9246
L_9248:
	ld hl,0bebah		;9248
	bit 3,(hl)		;924b
	jr z,L_9267		;924d
	push ix		;924f
	ld ix,0bdb0h		;9251
	call L_937C		;9255
	pop ix		;9258
	inc hl			;925a
	inc hl			;925b
	ld a,(hl)			;925c
	ld hl,0bdb1h		;925d
	call L_92F8		;9260
	inc ix		;9263
	inc ix		;9265
L_9267:
	ld hl,0bebah		;9267
	bit 2,(hl)		;926a
	jr z,L_9286		;926c
	push ix		;926e
	ld ix,0bddch		;9270
	call L_937C		;9274
	pop ix		;9277
	inc hl			;9279
	inc hl			;927a
	ld a,(hl)			;927b
	ld hl,0bdddh		;927c
	call L_92F8		;927f
	inc ix		;9282
	inc ix		;9284
L_9286:
	ld hl,0bebah		;9286
	bit 1,(hl)		;9289
	jr z,L_92A5		;928b
	push ix		;928d
	ld ix,0be08h		;928f
	call L_937C		;9293
	pop ix		;9296
	inc hl			;9298
	inc hl			;9299
	ld a,(hl)			;929a
	ld hl,0be09h		;929b
	call L_92F8		;929e
	inc ix		;92a1
	inc ix		;92a3
L_92A5:
	ld hl,0bebah		;92a5
	bit 0,(hl)		;92a8
	jr z,L_92C4		;92aa
	push ix		;92ac
	ld ix,0be34h		;92ae
	call L_937C		;92b2
	pop ix		;92b5
	inc hl			;92b7
	inc hl			;92b8
	ld a,(hl)			;92b9
	ld hl,0be35h		;92ba
	call L_92F8		;92bd
	inc ix		;92c0
	inc ix		;92c2
L_92C4:
	ld hl,0bebbh		;92c4
	bit 7,(hl)		;92c7
	jr z,L_92E2		;92c9
	push ix		;92cb
	ld ix,0be60h		;92cd
	call L_937C		;92d1
	pop ix		;92d4
	inc hl			;92d6
	ld a,(hl)			;92d7
	ld hl,0be61h		;92d8
	call L_92F8		;92db
	inc ix		;92de
	inc ix		;92e0
L_92E2:
	ld hl,0bebbh		;92e2
	bit 6,(hl)		;92e5
	ret z			;92e7
	push ix		;92e8
	ld ix,0be8ch		;92ea
	call L_937C		;92ee
	pop ix		;92f1
	inc hl			;92f3
	ld a,(hl)			;92f4
	ld hl,0be8dh		;92f5
L_92F8:
	ld b,(hl)			;92f8
	cp b			;92f9
	ret c			;92fa
	ex de,hl			;92fb
	ld (de),a			;92fc
	dec de			;92fd
	ld hl,0beb9h		;92fe
	ld a,(hl)			;9301
	ld (de),a			;9302
	inc de			;9303
	inc de			;9304
	ld a,(ix+000h)		;9305
	ld (de),a			;9308
	inc de			;9309
	ld a,(ix+001h)		;930a
	ld (de),a			;930d
	inc de			;930e
	ld hl,09318h		;930f
	ld bc,00028h		;9312
	ldir		;9315
	ret			;9317

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9318..0x9351  (57 bytes)
DATA_9318:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9318  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9328  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,021h,0b8h,0beh,0cbh,0e6h,0cbh,086h	; 9338  .........!......
	defb 021h,0c8h,0beh,036h,000h,023h,036h,009h,0c9h	; 9348  !..6.#6..

; ======================================================================
; CODIGO 0x9351..0x951c  (459 bytes)
; ======================================================================


L_9351:
	ld hl,0beb8h		;9351
	res 0,(hl)		;9354
	jr L_9372		;9356
L_9358:
	ld hl,0bec6h		;9358
	ld (hl),025h		;935b
	inc hl			;935d
	ld (hl),00ah		;935e
	jp L_936B		;9360
L_9363:
	ld hl,0bec6h		;9363
	ld (hl),025h		;9366
	inc hl			;9368
	ld (hl),00ah		;9369
L_936B:
	ld hl,0beb8h		;936b
	set 0,(hl)		;936e
	res 4,(hl)		;9370
L_9372:
	ld hl,0bec8h		;9372
	xor a			;9375
	ld (hl),a			;9376
	inc hl			;9377
	ld (hl),a			;9378
	ret			;9379
L_937A:
	ret			;937a
L_937B:
	ret			;937b
L_937C:
	ld (ix+01ah),000h		;937c
	ld (ix+01bh),000h		;9380
	ld (ix+01ch),000h		;9384
	ld (ix+01dh),000h		;9388
	ld (ix+01eh),000h		;938c
	ld (ix+026h),000h		;9390
	ret			;9394
L_9395:
	ret			;9395
L_9396:
	ret			;9396
L_9397:
	ld a,(0becbh)		;9397
L_939A:
	call L_9D48		;939a
	ld a,(0beb8h)		;939d
	bit 0,a		;93a0
	call nz,L_9839		;93a2
	ld a,001h		;93a5
	ld (0becch),a		;93a7
	ld ix,0bd00h		;93aa
	call L_9437		;93ae
	ld a,002h		;93b1
	ld (0becch),a		;93b3
	ld ix,0bd2ch		;93b6
	call L_9437		;93ba
	ld a,003h		;93bd
	ld (0becch),a		;93bf
	ld ix,0bd58h		;93c2
	call L_9437		;93c6
	ld a,004h		;93c9
	ld (0becch),a		;93cb
	ld ix,0bd84h		;93ce
	ld a,(ix+000h)		;93d2
	or a			;93d5
	push af			;93d6
	call nz,L_9463		;93d7
	pop af			;93da
	call z,L_A2DA		;93db
	call L_943E		;93de
	ld a,005h		;93e1
	ld (0becch),a		;93e3
	ld ix,0bdb0h		;93e6
	call L_9437		;93ea
	ld a,006h		;93ed
	ld (0becch),a		;93ef
	ld ix,0bddch		;93f2
	call L_9437		;93f6
	ld a,007h		;93f9
	ld (0becch),a		;93fb
	ld ix,0be08h		;93fe
	call L_9437		;9402
	ld a,008h		;9405
	ld (0becch),a		;9407
	ld ix,0be34h		;940a
	call L_9437		;940e
	ld a,009h		;9411
	ld (0becch),a		;9413
	ld ix,0be60h		;9416
	call L_9437		;941a
	ld a,00ah		;941d
	ld (0becch),a		;941f
	ld ix,0be8ch		;9422
	call L_942D		;9426
	call L_9C8E		;9429
	ret			;942c
L_942D:
	ld a,(ix+000h)		;942d
	or a			;9430
	call nz,L_9447		;9431
	jp L_943E		;9434
L_9437:
	ld a,(ix+000h)		;9437
	or a			;943a
	call nz,L_9463		;943b
L_943E:
	ld a,(0beb8h)		;943e
	bit 0,a		;9441
	call nz,L_9839		;9443
	ret			;9446
L_9447:
	dec (ix+004h)		;9447
	ret nz			;944a
	ld l,(ix+002h)		;944b
	ld h,(ix+003h)		;944e
L_9451:
	ld a,(hl)			;9451
	cp 0ffh		;9452
	jp z,L_98CE		;9454
	cp 0d0h		;9457
	jp c,L_966C		;9459
	call L_990E		;945c
	inc hl			;945f
	jp L_9451		;9460
L_9463:
	dec (ix+004h)		;9463
	jp nz,L_9779		;9466
	ld l,(ix+002h)		;9469
	ld h,(ix+003h)		;946c
	set 2,(ix+00fh)		;946f
L_9473:
	ld a,(hl)			;9473
	cp 0ffh		;9474
	jp z,L_98CE		;9476
	cp 0d0h		;9479
	jr c,L_9484		;947b
	call L_990E		;947d
	inc hl			;9480
	jp L_9473		;9481
L_9484:
	bit 0,(ix+01fh)		;9484
	call nz,L_949A		;9488
	bit 1,(ix+01fh)		;948b
	call nz,L_9541		;948f
	bit 2,(ix+01fh)		;9492
	call nz,L_95E1		;9496
	ret			;9499
L_949A:
	ld a,(hl)			;949a
	and 00fh		;949b
	ld b,a			;949d
	ld a,(ix+014h)		;949e
	jr z,L_94A7		;94a1
	ld e,a			;94a3
L_94A4:
	add a,e			;94a4
	djnz L_94A4		;94a5
L_94A7:
	ld (ix+004h),a		;94a7
	ld a,(hl)			;94aa
	and 0f0h		;94ab
	rrca			;94ad
	rrca			;94ae
	rrca			;94af
	rrca			;94b0
	call L_9831		;94b1
	bit 7,(ix+01fh)		;94b4
	ret nz			;94b8
	cp 00ch		;94b9
	jr nc,L_9513		;94bb
	ld c,a			;94bd
	ld a,(0becch)		;94be
	cp 004h		;94c1
	ld a,c			;94c3
	ld hl,09534h		;94c4
	jr c,L_94E7		;94c7
	cp 007h		;94c9
	ld a,(ix+009h)		;94cb
	jr c,L_94D4		;94ce
	set 7,a		;94d0
	jr L_94D6		;94d2
L_94D4:
	res 7,a		;94d4
L_94D6:
	ld (ix+009h),a		;94d6
	ld hl,0951ch		;94d9
	ld a,c			;94dc
	add a,a			;94dd
	ld e,a			;94de
	ld d,000h		;94df
	add hl,de			;94e1
	ld l,(hl)			;94e2
	inc hl			;94e3
	ld h,(hl)			;94e4
	jr L_94F8		;94e5
L_94E7:
	ld e,a			;94e7
	ld d,000h		;94e8
	add hl,de			;94ea
	ld l,(hl)			;94eb
	ld h,000h		;94ec
	ld a,(ix+009h)		;94ee
	or a			;94f1
	jr z,L_94F8		;94f2
	ld b,a			;94f4
L_94F5:
	add hl,hl			;94f5
	djnz L_94F5		;94f6
L_94F8:
	ld (ix+010h),l		;94f8
	ld (ix+011h),h		;94fb
	ld e,(ix+015h)		;94fe
	ld a,(0beb8h)		;9501
	bit 0,a		;9504
	call nz,L_989A		;9506
	ld (ix+012h),e		;9509
	ld (ix+00dh),002h		;950c
	jp L_971D		;9510
L_9513:
	ld (ix+00ch),00fh		;9513
	ld (ix+00dh),000h		;9517
	ret			;951b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x951c..0x9541  (37 bytes)
DATA_951C:
	defb 05ch,001h,071h,001h,088h,001h,09eh,001h,0b7h,001h,0d3h,001h,0f2h,001h,007h,001h	; 951c  \.q.............
	defb 017h,001h,025h,001h,038h,001h,049h,001h,06ah,064h,05eh,059h,054h,04fh,04ah,046h	; 952c  ..%.8.I.jd^YTOJF
	defb 042h,03fh,03bh,038h,035h	; 953c

; ======================================================================
; CODIGO 0x9541..0x98c4  (899 bytes)
; ======================================================================


L_9541:
	ld a,(0becch)		;9541
	cp 004h		;9544
	jr nc,L_9576		;9546
	ld a,(ix+00dh)		;9548
	and 003h		;954b
	jp z,L_95D2		;954d
	cp 001h		;9550
	jr z,L_95A9		;9552
	ld a,(hl)			;9554
	bit 6,(ix+00eh)		;9555
	jr nz,L_9595		;9559
	bit 5,(ix+00eh)		;955b
	jr nz,L_959A		;955f
	and 0f0h		;9561
	ld b,a			;9563
	xor (hl)			;9564
	ld d,a			;9565
	inc hl			;9566
	ld a,(hl)			;9567
	ld (ix+010h),a		;9568
	ld (ix+011h),d		;956b
	ld a,b			;956e
	rrca			;956f
	rrca			;9570
	rrca			;9571
	rrca			;9572
	ld b,a			;9573
	jr L_95AD		;9574
L_9576:
	ld a,(hl)			;9576
	and 0f0h		;9577
	ld b,a			;9579
	xor (hl)			;957a
	ld d,a			;957b
	inc hl			;957c
	ld a,(hl)			;957d
	ld (ix+010h),a		;957e
	ld a,d			;9581
	bit 0,a		;9582
	jr nz,L_9588		;9584
	set 0,a		;9586
L_9588:
	ld (ix+009h),a		;9588
	ld a,b			;958b
	cpl			;958c
	rrca			;958d
	rrca			;958e
	rrca			;958f
	rrca			;9590
	dec a			;9591
	ld b,a			;9592
	jr L_95AD		;9593
L_9595:
	ld (ix+010h),a		;9595
	jr L_95C1		;9598
L_959A:
	and 0f0h		;959a
	rrca			;959c
	rrca			;959d
	rrca			;959e
	rrca			;959f
	ld b,a			;95a0
	ld a,(hl)			;95a1
	and 00fh		;95a2
	ld (ix+011h),a		;95a4
	jr L_95AD		;95a7
L_95A9:
	ld a,(hl)			;95a9
	and 00fh		;95aa
	ld b,a			;95ac
L_95AD:
	ld a,(0becch)		;95ad
	cp 004h		;95b0
	jr nc,L_95BE		;95b2
	bit 2,(ix+00dh)		;95b4
	jr z,L_95BC		;95b8
	ld b,010h		;95ba
L_95BC:
	inc b			;95bc
	inc b			;95bd
L_95BE:
	ld (ix+012h),b		;95be
L_95C1:
	ld e,(ix+012h)		;95c1
	ld a,(0beb8h)		;95c4
	bit 0,a		;95c7
	call nz,L_989A		;95c9
	ld (ix+012h),e		;95cc
	call L_971D		;95cf
L_95D2:
	bit 7,(ix+01fh)		;95d2
	ret nz			;95d6
	call L_9831		;95d7
	ld a,(ix+013h)		;95da
	ld (ix+004h),a		;95dd
	ret			;95e0
L_95E1:
	set 7,(ix+01fh)		;95e1
	call L_949A		;95e5
	ld b,a			;95e8
	call L_9618		;95e9
	ld a,b			;95ec
	add a,a			;95ed
	ld e,a			;95ee
	ld d,000h		;95ef
	add hl,de			;95f1
	ld e,(hl)			;95f2
	inc hl			;95f3
	ld d,(hl)			;95f4
	ex de,hl			;95f5
	ld a,(hl)			;95f6
L_95F7:
	set 1,(ix+01fh)		;95f7
	call L_9473		;95fb
	res 1,(ix+01fh)		;95fe
	res 7,(ix+01fh)		;9602
	ld a,(ix+013h)		;9606
	ld (ix+019h),a		;9609
	inc hl			;960c
	ld (ix+017h),l		;960d
	ld (ix+018h),h		;9610
	set 0,(ix+00eh)		;9613
	ret			;9617
L_9618:
	bit 2,(ix+01fh)		;9618
	jp nz,L_962D		;961c
	bit 3,(ix+01fh)		;961f
	jp nz,L_9642		;9623
	bit 4,(ix+01fh)		;9626
	jp nz,L_9657		;962a
L_962D:
	ld a,(ix+02ch)		;962d
	cp 000h		;9630
	jp z,L_963A		;9632
	cp 001h		;9635
	jp z,L_963E		;9637
L_963A:
	ld hl,0a4b1h		;963a
	ret			;963d
L_963E:
	ld hl,0a4b1h		;963e
	ret			;9641
L_9642:
	ld a,(ix+02ch)		;9642
	cp 000h		;9645
	jp z,L_964F		;9647
	cp 001h		;964a
	jp z,L_9653		;964c
L_964F:
	ld hl,0a4b1h		;964f
	ret			;9652
L_9653:
	ld hl,0a4b1h		;9653
	ret			;9656
L_9657:
	ld a,(ix+02ch)		;9657
	cp 000h		;965a
	jp z,L_9664		;965c
	cp 001h		;965f
	jp z,L_9668		;9661
L_9664:
	ld hl,0a4b1h		;9664
	ret			;9667
L_9668:
	ld hl,0a4b1h		;9668
	ret			;966b
L_966C:
	bit 6,(ix+00fh)		;966c
	jr z,L_968C		;9670
	push hl			;9672
	ld l,(ix+022h)		;9673
	ld h,(ix+023h)		;9676
	ld e,016h		;9679
	ld b,003h		;967b
	call L_A28C		;967d
	ld e,026h		;9680
	ld b,003h		;9682
	call L_A2AB		;9684
	res 6,(ix+00fh)		;9687
	pop hl			;968b
L_968C:
	bit 5,(ix+00fh)		;968c
	jr z,L_96E6		;9690
	ld a,(ix+015h)		;9692
	or a			;9695
	jr z,L_9699		;9696
	dec a			;9698
L_9699:
	ld (0befch),a		;9699
	ld e,a			;969c
	ld a,036h		;969d
	call L_A278		;969f
	ld a,(ix+015h)		;96a2
	or a			;96a5
	jr z,L_96A9		;96a6
	dec a			;96a8
L_96A9:
	ld (0befdh),a		;96a9
	inc a			;96ac
	inc a			;96ad
	rlca			;96ae
	rlca			;96af
	rlca			;96b0
	rlca			;96b1
	and 0f0h		;96b2
	ld b,a			;96b4
	ld a,(0befdh)		;96b5
	or b			;96b8
	ld (0befdh),a		;96b9
	ld e,a			;96bc
	ld a,037h		;96bd
	call L_A278		;96bf
	ld a,(ix+015h)		;96c2
	rlca			;96c5
	rlca			;96c6
	rlca			;96c7
	rlca			;96c8
	and 0f0h		;96c9
	ld (0befeh),a		;96cb
	ld a,(ix+015h)		;96ce
	inc a			;96d1
	inc a			;96d2
	inc a			;96d3
	ld b,a			;96d4
	ld a,(0befeh)		;96d5
	or b			;96d8
	ld (0befeh),a		;96d9
	ld e,a			;96dc
	ld a,038h		;96dd
	call L_A278		;96df
	res 5,(ix+00fh)		;96e2
L_96E6:
	set 7,(ix+01fh)		;96e6
	call L_949A		;96ea
	ld (0bef6h),a		;96ed
	ld a,(0bef8h)		;96f0
	or a			;96f3
	ld a,(0bef6h)		;96f4
	jr z,L_9702		;96f7
	or 010h		;96f9
	ld (0bef6h),a		;96fb
	xor a			;96fe
	ld (0bef8h),a		;96ff
L_9702:
	ld a,00eh		;9702
	ld e,020h		;9704
	call L_A278		;9706
	ld b,010h		;9709
L_970B:
	djnz L_970B		;970b
	ld a,(0bef6h)		;970d
	or 020h		;9710
	ld e,a			;9712
	ld a,00eh		;9713
	call L_A278		;9715
	res 7,(ix+01fh)		;9718
	ret			;971c
L_971D:
	call L_97AB		;971d
	res 4,(ix+00eh)		;9720
	xor a			;9724
	ld (ix+01dh),a		;9725
	ld (ix+01eh),a		;9728
	ld a,(ix+012h)		;972b
	bit 7,(ix+00eh)		;972e
	jr z,L_973B		;9732
	ld e,(ix+015h)		;9734
	sub e			;9737
	call m,L_974B		;9738
L_973B:
	ld (ix+00ch),a		;973b
	ld a,(0becch)		;973e
	cp 004h		;9741
	jp nc,L_974D		;9743
	bit 2,(ix+00dh)		;9746
	ret nz			;974a
L_974B:
	xor a			;974b
	ret			;974c
L_974D:
	ld a,(ix+024h)		;974d
	cp 000h		;9750
	jr z,L_9774		;9752
	ld b,a			;9754
	ld a,(ix+004h)		;9755
	ld e,a			;9758
L_9759:
	add a,e			;9759
	jr nc,L_975F		;975a
	inc (ix+029h)		;975c
L_975F:
	djnz L_9759		;975f
	ld (ix+028h),a		;9761
	cp 080h		;9764
	jr c,L_976B		;9766
	inc (ix+029h)		;9768
L_976B:
	xor a			;976b
	ld (ix+025h),a		;976c
	set 3,(ix+00fh)		;976f
	ret			;9773
L_9774:
	res 3,(ix+00fh)		;9774
	ret			;9778
L_9779:
	bit 0,(ix+00eh)		;9779
	call nz,L_978F		;977d
	bit 2,(ix+00eh)		;9780
	call nz,L_97C6		;9784
	bit 3,(ix+00fh)		;9787
	call nz,L_9814		;978b
	ret			;978e
L_978F:
	dec (ix+019h)		;978f
	ret nz			;9792
	ld l,(ix+017h)		;9793
	ld h,(ix+018h)		;9796
	ld a,(hl)			;9799
	cp 0ffh		;979a
	jr z,L_97A2		;979c
	call L_95F7		;979e
	ret			;97a1
L_97A2:
	res 0,(ix+00eh)		;97a2
	ld (ix+00dh),000h		;97a6
	ret			;97aa
L_97AB:
	ld e,(ix+010h)		;97ab
	ld d,(ix+011h)		;97ae
	bit 1,(ix+00eh)		;97b1
	jr z,L_97BF		;97b5
	ld a,(ix+026h)		;97b7
	add a,e			;97ba
	ld e,a			;97bb
	jr nc,L_97BF		;97bc
	inc d			;97be
L_97BF:
	ld (ix+00ah),e		;97bf
	ld (ix+00bh),d		;97c2
	ret			;97c5
L_97C6:
	inc (ix+01eh)		;97c6
	ld a,(ix+01eh)		;97c9
	ld b,(ix+00eh)		;97cc
	bit 4,b		;97cf
	jr nz,L_97E5		;97d1
	bit 3,b		;97d3
	jr z,L_97E5		;97d5
	cp (ix+01ah)		;97d7
	ret nz			;97da
	ld (ix+01eh),000h		;97db
	set 4,(ix+00eh)		;97df
	jr L_97E9		;97e3
L_97E5:
	cp (ix+01bh)		;97e5
	ret nz			;97e8
L_97E9:
	ld e,(ix+00ah)		;97e9
	ld d,(ix+00bh)		;97ec
	ld b,(ix+01ch)		;97ef
	ld a,(ix+01dh)		;97f2
	cpl			;97f5
	ld (ix+01dh),a		;97f6
	and a			;97f9
	ld a,e			;97fa
	jr nz,L_9804		;97fb
	add a,b			;97fd
	ld e,a			;97fe
	jr nc,L_9809		;97ff
	inc d			;9801
	jr L_9809		;9802
L_9804:
	sub b			;9804
	ld e,a			;9805
	jr nc,L_9809		;9806
	dec d			;9808
L_9809:
	ld (ix+00ah),e		;9809
	ld (ix+00bh),d		;980c
	ld (ix+01eh),000h		;980f
	ret			;9813
L_9814:
	inc (ix+025h)		;9814
	ld a,(ix+025h)		;9817
	cp (ix+029h)		;981a
	ret nz			;981d
	set 1,(ix+00fh)		;981e
	res 3,(ix+00fh)		;9822
	xor a			;9826
	ld (ix+025h),a		;9827
	ld (ix+028h),a		;982a
	ld (ix+029h),a		;982d
	ret			;9830
L_9831:
	inc hl			;9831
	ld (ix+002h),l		;9832
	ld (ix+003h),h		;9835
	ret			;9838
L_9839:
	ld hl,0becah		;9839
	inc (hl)			;983c
	ld a,(hl)			;983d
	cp 020h		;983e
	ret nz			;9840
	ld (hl),000h		;9841
	inc hl			;9843
	inc (hl)			;9844
	ld a,(hl)			;9845
	cp 009h		;9846
	ret nz			;9848
	ld hl,0beb8h		;9849
	res 0,(hl)		;984c
	xor a			;984e
	ld hl,0becah		;984f
	ld (hl),a			;9852
	inc hl			;9853
	ld (hl),a			;9854
	ld a,(0bd00h)		;9855
	ld e,a			;9858
	ld a,(0bd2ch)		;9859
	cp e			;985c
	jr nz,L_9874		;985d
	ld ix,0bd2ch		;985f
	call L_98CE		;9863
	ld ix,0bd58h		;9866
	call L_98CE		;986a
	ld ix,0bd84h		;986d
	call L_98CE		;9871
L_9874:
	ld de,0002ch		;9874
	ld ix,0bd00h		;9877
	call L_98CE		;987b
	ld ix,0bdb0h		;987e
	call L_98CE		;9882
	add ix,de		;9885
	call L_98CE		;9887
	add ix,de		;988a
	call L_98CE		;988c
	add ix,de		;988f
	call L_98CE		;9891
	add ix,de		;9894
	call L_98CE		;9896
	ret			;9899
L_989A:
	ld a,(0bd00h)		;989a
	ld b,a			;989d
	ld a,(0bd2ch)		;989e
	cp b			;98a1
	jr z,L_98B0		;98a2
	ld a,(0becch)		;98a4
	cp 002h		;98a7
	ret z			;98a9
	cp 003h		;98aa
	ret z			;98ac
	cp 004h		;98ad
	ret z			;98af
L_98B0:
	bit 2,(ix+00dh)		;98b0
	jr nz,L_98C1		;98b4
	ld a,(0bec9h)		;98b6
	ld b,a			;98b9
	ld a,e			;98ba
	sub b			;98bb
	ld e,000h		;98bc
	ret m			;98be
	ld e,a			;98bf
	ret			;98c0
L_98C1:
	ld e,000h		;98c1
	ret			;98c3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x98c4..0x98ce  (10 bytes)
DATA_98C4:
	defb 0afh,032h,0ffh,0beh,03ah,000h,0bfh,0c3h,08bh,091h	; 98c4  .2..:.....

; ======================================================================
; CODIGO 0x98ce..0x9923  (85 bytes)
; ======================================================================


L_98CE:
	xor a			;98ce
	ld (ix+000h),a		;98cf
	ld (ix+001h),a		;98d2
	ld (ix+005h),a		;98d5
	ld (ix+006h),a		;98d8
	ld (ix+009h),a		;98db
	ld (ix+00ah),a		;98de
	ld (ix+00bh),a		;98e1
	ld (ix+00ch),a		;98e4
	ld (ix+00dh),a		;98e7
	ld (ix+00eh),a		;98ea
	ld (ix+00fh),a		;98ed
	set 2,(ix+00fh)		;98f0
	ld a,(0becch)		;98f4
	cp 004h		;98f7
	ret nc			;98f9
	cp 003h		;98fa
	ld hl,0becfh		;98fc
	jr nz,L_990B		;98ff
	res 1,(hl)		;9901
	bit 3,(hl)		;9903
	ret z			;9905
	res 3,(hl)		;9906
	set 2,(hl)		;9908
	ret			;990a
L_990B:
	res 3,(hl)		;990b
	ret			;990d
L_990E:
	cp 0e0h		;990e
	jp c,L_9BBF		;9910
	and 01fh		;9913
	push hl			;9915
	ld hl,09923h		;9916
	add a,a			;9919
	ld e,a			;991a
	ld d,000h		;991b
	add hl,de			;991d
	ld e,(hl)			;991e
	inc hl			;991f
	ld d,(hl)			;9920
	ex de,hl			;9921
	jp (hl)			;9922

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9923..0x9961  (62 bytes)
DATA_9923:
	defb 061h,099h,077h,099h,061h,099h,077h,099h,094h,099h,0beh,099h,0ech,099h,0fbh,099h	; 9923  a.w.a.w.........
	defb 015h,09ah,01ch,09ah,023h,09ah,038h,09ah,03eh,09ah,044h,09ah,04bh,09ah,056h,09ah	; 9933  ....#.8.>.D.K.V.
	defb 05ch,09ah,066h,09ah,081h,09ah,090h,09ah,096h,09ah,09ch,09ah,0a2h,09ah,0ach,09ah	; 9943  \.f.............
	defb 0aeh,09ah,0d1h,09ah,0dch,09ah,0e4h,09ah,0feh,09ah,013h,09bh,016h,09bh	; 9953  ..............

; ======================================================================
; CODIGO 0x9961..0x9977  (22 bytes)
; ======================================================================


L_9961:
	pop hl			;9961
L_9962:
	res 7,(ix+00eh)		;9962
	ld a,(hl)			;9966
	and 003h		;9967
	ld (ix+00dh),a		;9969
	ld b,a			;996c
	inc hl			;996d
	ld a,(hl)			;996e
	ld (ix+013h),a		;996f
	ld a,b			;9972
	or a			;9973
	ret nz			;9974
	dec hl			;9975
	ret			;9976

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9977..0x9978  (1 bytes)
DATA_9977:
	defb 0e1h	; 9977

; ======================================================================
; CODIGO 0x9978..0x9994  (28 bytes)
; ======================================================================


L_9978:
	ld a,(0becch)		;9978
	cp 004h		;997b
	ld a,(0becfh)		;997d
	jr nz,L_998B		;9980
	set 0,a		;9982
	res 1,a		;9984
	ld (0becfh),a		;9986
	jr $-39		;9989
L_998B:
	set 2,a		;998b
	res 3,a		;998d
	ld (0becfh),a		;998f
	jr $-48		;9992

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9994..0x9995  (1 bytes)
DATA_9994:
	defb 0e1h	; 9994

; ======================================================================
; CODIGO 0x9995..0x99be  (41 bytes)
; ======================================================================


L_9995:
	inc hl			;9995
	ld a,(hl)			;9996
	and 01fh		;9997
	ld b,a			;9999
	ld a,(0becch)		;999a
	cp 003h		;999d
	ld a,b			;999f
	jr nz,L_99B0		;99a0
	ld (0becdh),a		;99a2
	ld a,(0becfh)		;99a5
	set 0,a		;99a8
	res 1,a		;99aa
	ld (0becfh),a		;99ac
	ret			;99af
L_99B0:
	ld (0beceh),a		;99b0
	ld a,(0becfh)		;99b3
	set 2,a		;99b6
	res 3,a		;99b8
	ld (0becfh),a		;99ba
	ret			;99bd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x99be..0x99fb  (61 bytes)
DATA_99BE:
	defb 0e1h,023h,0ddh,0cbh,00dh,09eh,07eh,032h,0d0h,0beh,011h,0cfh,0beh,01ah,0cbh,0efh	; 99be  .#....~2........
	defb 012h,023h,07eh,032h,0d2h,0beh,011h,0cfh,0beh,01ah,0cbh,0f7h,012h,023h,07eh,032h	; 99ce  .#~2.........#~2
	defb 0d1h,0beh,011h,0cfh,0beh,01ah,0cbh,0ffh,012h,0ddh,0cbh,00dh,0d6h,0c9h,0e1h,011h	; 99de  ................
	defb 0cfh,0beh,0afh,012h,0ddh,07eh,00dh,0e6h,0f3h,0ddh,077h,00dh,0c9h	; 99ee  .....~....w..

; ======================================================================
; CODIGO 0x99fb..0x9a15  (26 bytes)
; ======================================================================


L_99FB:
	pop hl			;99fb
	inc hl			;99fc
	ld a,(hl)			;99fd
	ld de,0a43dh		;99fe
	add a,a			;9a01
	add a,e			;9a02
	ld e,a			;9a03
	jr nc,L_9A07		;9a04
	inc d			;9a06
L_9A07:
	ld a,(de)			;9a07
	ld (ix+022h),a		;9a08
	inc de			;9a0b
	ld a,(de)			;9a0c
	ld (ix+023h),a		;9a0d
	set 6,(ix+00fh)		;9a10
	ret			;9a14

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a15..0x9a16  (1 bytes)
DATA_9A15:
	defb 0e1h	; 9a15

; ======================================================================
; CODIGO 0x9a16..0x9a1c  (6 bytes)
; ======================================================================


L_9A16:
	inc hl			;9a16
	ld a,(hl)			;9a17
	ld (ix+024h),a		;9a18
	ret			;9a1b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a1c..0x9a1d  (1 bytes)
DATA_9A1C:
	defb 0e1h	; 9a1c

; ======================================================================
; CODIGO 0x9a1d..0x9a23  (6 bytes)
; ======================================================================


L_9A1D:
	inc hl			;9a1d
	ld a,(hl)			;9a1e
	ld (ix+014h),a		;9a1f
	ret			;9a22

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a23..0x9a24  (1 bytes)
DATA_9A23:
	defb 0e1h	; 9a23

; ======================================================================
; CODIGO 0x9a24..0x9a38  (20 bytes)
; ======================================================================


L_9A24:
	inc hl			;9a24
	ld a,(0becch)		;9a25
	cp 004h		;9a28
	ld a,(hl)			;9a2a
	jr c,L_9A30		;9a2b
	cpl			;9a2d
	and 00fh		;9a2e
L_9A30:
	ld (ix+015h),a		;9a30
	set 5,(ix+00fh)		;9a33
	ret			;9a37

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a38..0x9a44  (12 bytes)
DATA_9A38:
	defb 0e1h,0ddh,0cbh,00fh,0c6h,0c9h,0e1h,0ddh,0cbh,00fh,086h,0c9h	; 9a38  ............

; ======================================================================
; CODIGO 0x9a44..0x9a4b  (7 bytes)
; ======================================================================


L_9A44:
	pop hl			;9a44
	ld a,001h		;9a45
	ld (0bef8h),a		;9a47
	ret			;9a4a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a4b..0x9a4c  (1 bytes)
DATA_9A4B:
	defb 0e1h	; 9a4b

; ======================================================================
; CODIGO 0x9a4c..0x9a56  (10 bytes)
; ======================================================================


L_9A4C:
	inc hl			;9a4c
	ld a,(hl)			;9a4d
	ld (ix+026h),a		;9a4e
	set 1,(ix+00eh)		;9a51
	ret			;9a55

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a56..0x9a96  (64 bytes)
DATA_9A56:
	defb 0e1h,0ddh,0cbh,00eh,08eh,0c9h,0e1h,0ddh,07eh,00eh,0e6h,0e2h,0ddh,077h,00eh,0c9h	; 9a56  ........~....w..
	defb 0e1h,023h,0ddh,07eh,00eh,0f6h,014h,0ddh,077h,00eh,07eh,0e6h,00fh,0ddh,077h,01ch	; 9a66  .#.~....w.~...w.
	defb 07eh,0e6h,0f0h,00fh,00fh,00fh,00fh,0ddh,077h,01bh,0c9h,0e1h,023h,07eh,0ddh,077h	; 9a76  ~.......w...#~.w
	defb 01ah,0ddh,07eh,00eh,0f6h,00ch,0ddh,077h,00eh,0c9h,0e1h,0ddh,0cbh,00eh,09eh,0c9h	; 9a86  ..~....w........

; ======================================================================
; CODIGO 0x9a96..0x9a9c  (6 bytes)
; ======================================================================


L_9A96:
	pop hl			;9a96
	set 6,(ix+00eh)		;9a97
	ret			;9a9b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a9c..0x9aa2  (6 bytes)
DATA_9A9C:
	defb 0e1h,0ddh,0cbh,00eh,0eeh,0c9h	; 9a9c

; ======================================================================
; CODIGO 0x9aa2..0x9aac  (10 bytes)
; ======================================================================


L_9AA2:
	pop hl			;9aa2
	ld a,(ix+00eh)		;9aa3
	and 09fh		;9aa6
	ld (ix+00eh),a		;9aa8
	ret			;9aab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9aac..0x9aae  (2 bytes)
DATA_9AAC:
	defb 0e1h,0c9h	; 9aac

; ======================================================================
; CODIGO 0x9aae..0x9ad1  (35 bytes)
; ======================================================================


L_9AAE:
	pop hl			;9aae
	inc hl			;9aaf
	ld a,(hl)			;9ab0
	and 0f0h		;9ab1
	ld (ix+027h),a		;9ab3
	or a			;9ab6
	jr nz,L_9ACC		;9ab7
	ld a,(hl)			;9ab9
L_9ABA:
	ld de,0a3edh		;9aba
	add a,a			;9abd
	add a,e			;9abe
	ld e,a			;9abf
	jr nc,L_9AC3		;9ac0
	inc d			;9ac2
L_9AC3:
	ld a,(de)			;9ac3
	ld (ix+020h),a		;9ac4
	inc de			;9ac7
	ld a,(de)			;9ac8
	ld (ix+021h),a		;9ac9
L_9ACC:
	set 7,(ix+00fh)		;9acc
	ret			;9ad0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9ad1..0x9ad2  (1 bytes)
DATA_9AD1:
	defb 0e1h	; 9ad1

; ======================================================================
; CODIGO 0x9ad2..0x9adc  (10 bytes)
; ======================================================================


L_9AD2:
	call L_9AF0		;9ad2
	ld (ix+007h),e		;9ad5
	ld (ix+008h),d		;9ad8
	ret			;9adb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9adc..0x9add  (1 bytes)
DATA_9ADC:
	defb 0e1h	; 9adc

; ======================================================================
; CODIGO 0x9add..0x9ae4  (7 bytes)
; ======================================================================


L_9ADD:
	ld l,(ix+007h)		;9add
	ld h,(ix+008h)		;9ae0
	ret			;9ae3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9ae4..0x9ae5  (1 bytes)
DATA_9AE4:
	defb 0e1h	; 9ae4

; ======================================================================
; CODIGO 0x9ae5..0x9afe  (25 bytes)
; ======================================================================


L_9AE5:
	inc hl			;9ae5
	ld a,(ix+005h)		;9ae6
	inc a			;9ae9
	cp (hl)			;9aea
	jr z,L_9AF7		;9aeb
	ld (ix+005h),a		;9aed
L_9AF0:
	inc hl			;9af0
	ld e,(hl)			;9af1
	inc hl			;9af2
	ld d,(hl)			;9af3
	ex de,hl			;9af4
	dec hl			;9af5
	ret			;9af6
L_9AF7:
	inc hl			;9af7
L_9AF8:
	inc hl			;9af8
	ld (ix+005h),000h		;9af9
	ret			;9afd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9afe..0x9b13  (21 bytes)
DATA_9AFE:
	defb 0e1h,023h,0ddh,07eh,006h,03ch,0beh,028h,005h,0ddh,077h,006h,018h,0e4h,023h,023h	; 9afe  .#.~.<.(..w...##
	defb 0ddh,036h,006h,000h,0c9h	; 9b0e

; ======================================================================
; CODIGO 0x9b13..0x9b16  (3 bytes)
; ======================================================================


L_9B13:
	pop hl			;9b13
	jr $-36		;9b14

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b16..0x9b17  (1 bytes)
DATA_9B16:
	defb 0e1h	; 9b16

; ======================================================================
; CODIGO 0x9b17..0x9bcf  (184 bytes)
; ======================================================================


L_9B17:
	inc hl			;9b17
	ld b,(ix+01fh)		;9b18
	ld a,(hl)			;9b1b
	cp 040h		;9b1c
	call z,L_9B51		;9b1e
	ld (ix+01fh),a		;9b21
	cp 001h		;9b24
	ld a,b			;9b26
	jp z,L_9B41		;9b27
	cp 001h		;9b2a
	ret nz			;9b2c
	ld a,(ix+00eh)		;9b2d
	ld (ix+02ah),a		;9b30
	ld a,(ix+00fh)		;9b33
	ld (ix+02bh),a		;9b36
	xor a			;9b39
	ld (ix+00eh),a		;9b3a
	ld (ix+00fh),a		;9b3d
	ret			;9b40
L_9B41:
	cp 001h		;9b41
	ret nz			;9b43
	ld a,(ix+02ah)		;9b44
	ld (ix+00eh),a		;9b47
	ld a,(ix+02bh)		;9b4a
	ld (ix+00fh),a		;9b4d
	ret			;9b50
L_9B51:
	ld a,00eh		;9b51
	ld e,020h		;9b53
	call L_A278		;9b55
	ld b,010h		;9b58
L_9B5A:
	djnz L_9B5A		;9b5a
	ld a,016h		;9b5c
	ld e,020h		;9b5e
	call L_A278		;9b60
	ld b,010h		;9b63
L_9B65:
	djnz L_9B65		;9b65
	ld a,017h		;9b67
	ld e,050h		;9b69
	call L_A278		;9b6b
	ld b,010h		;9b6e
L_9B70:
	djnz L_9B70		;9b70
	ld a,018h		;9b72
	ld e,0c0h		;9b74
	call L_A278		;9b76
	ld b,010h		;9b79
L_9B7B:
	djnz L_9B7B		;9b7b
	ld a,026h		;9b7d
	ld e,005h		;9b7f
	call L_A278		;9b81
	ld b,010h		;9b84
L_9B86:
	djnz L_9B86		;9b86
	ld a,027h		;9b88
	ld e,005h		;9b8a
	call L_A278		;9b8c
	ld b,010h		;9b8f
L_9B91:
	djnz L_9B91		;9b91
	ld a,028h		;9b93
	ld e,001h		;9b95
	call L_A278		;9b97
	ld b,010h		;9b9a
L_9B9C:
	djnz L_9B9C		;9b9c
	ld a,036h		;9b9e
	ld e,000h		;9ba0
	call L_A278		;9ba2
	ld b,010h		;9ba5
L_9BA7:
	djnz L_9BA7		;9ba7
	ld a,037h		;9ba9
	ld e,000h		;9bab
	call L_A278		;9bad
	ld b,010h		;9bb0
L_9BB2:
	djnz L_9BB2		;9bb2
	ld a,038h		;9bb4
	ld e,000h		;9bb6
	call L_A278		;9bb8
	ld b,010h		;9bbb
L_9BBD:
	djnz L_9BBD		;9bbd
L_9BBF:
	and 00fh		;9bbf
	push hl			;9bc1
	ld hl,09bcfh		;9bc2
	add a,a			;9bc5
	ld e,a			;9bc6
	ld d,000h		;9bc7
	add hl,de			;9bc9
	ld e,(hl)			;9bca
	inc hl			;9bcb
	ld d,(hl)			;9bcc
	ex de,hl			;9bcd
	jp (hl)			;9bce

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9bcf..0x9bef  (32 bytes)
DATA_9BCF:
	defb 0efh,09bh,0fbh,09bh,007h,09ch,013h,09ch,01fh,09ch,02bh,09ch,037h,09ch,043h,09ch	; 9bcf  ..........+.7.C.
	defb 056h,09ch,05dh,09ch,064h,09ch,06bh,09ch,072h,09ch,079h,09ch,080h,09ch,087h,09ch	; 9bdf  V.].d.k.r.y.....

; ======================================================================
; CODIGO 0x9bef..0x9bfb  (12 bytes)
; ======================================================================


L_9BEF:
	pop hl			;9bef
	ld a,(0becch)		;9bf0
	cp 004h		;9bf3
	jr c,$+90		;9bf5
	ld a,00fh		;9bf7
	jr $+89		;9bf9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9bfb..0x9c07  (12 bytes)
DATA_9BFB:
	defb 0e1h,03ah,0cch,0beh,0feh,004h,038h,04ch,03eh,00dh,018h,04bh	; 9bfb  .:....8L>..K

; ======================================================================
; CODIGO 0x9c07..0x9c13  (12 bytes)
; ======================================================================


L_9C07:
	pop hl			;9c07
	ld a,(0becch)		;9c08
	cp 004h		;9c0b
	jr c,$+66		;9c0d
	ld a,00bh		;9c0f
	jr $+65		;9c11

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c13..0x9c14  (1 bytes)
DATA_9C13:
	defb 0e1h	; 9c13

; ======================================================================
; CODIGO 0x9c14..0x9c1f  (11 bytes)
; ======================================================================


L_9C14:
	ld a,(0becch)		;9c14
	cp 004h		;9c17
	jr c,$+54		;9c19
	ld a,009h		;9c1b
	jr $+53		;9c1d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c1f..0x9c20  (1 bytes)
DATA_9C1F:
	defb 0e1h	; 9c1f

; ======================================================================
; CODIGO 0x9c20..0x9c2b  (11 bytes)
; ======================================================================


L_9C20:
	ld a,(0becch)		;9c20
	cp 004h		;9c23
	jr c,$+42		;9c25
	ld a,007h		;9c27
	jr $+41		;9c29

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c2b..0x9c2c  (1 bytes)
DATA_9C2B:
	defb 0e1h	; 9c2b

; ======================================================================
; CODIGO 0x9c2c..0x9c37  (11 bytes)
; ======================================================================


L_9C2C:
	ld a,(0becch)		;9c2c
	cp 004h		;9c2f
	jr c,$+30		;9c31
	ld a,005h		;9c33
	jr $+29		;9c35

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c37..0x9c38  (1 bytes)
DATA_9C37:
	defb 0e1h	; 9c37

; ======================================================================
; CODIGO 0x9c38..0x9c43  (11 bytes)
; ======================================================================


L_9C38:
	ld a,(0becch)		;9c38
	cp 004h		;9c3b
	jr c,$+18		;9c3d
	ld a,003h		;9c3f
	jr $+17		;9c41

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c43..0x9c4f  (12 bytes)
DATA_9C43:
	defb 0e1h,03ah,0cch,0beh,0feh,004h,038h,004h,03eh,001h,018h,003h	; 9c43  .:....8.>...

; ======================================================================
; CODIGO 0x9c4f..0x9c56  (7 bytes)
; ======================================================================


L_9C4F:
	ld a,(hl)			;9c4f
	and 00fh		;9c50
L_9C52:
	ld (ix+009h),a		;9c52
	ret			;9c55

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c56..0x9c8e  (56 bytes)
DATA_9C56:
	defb 0e1h,023h,07eh,032h,0eeh,0beh,0c9h,0e1h,023h,07eh,032h,0efh,0beh,0c9h,0e1h,023h	; 9c56  .#~2....#~2....#
	defb 07eh,032h,0f0h,0beh,0c9h,0e1h,023h,07eh,032h,0f1h,0beh,0c9h,0e1h,023h,07eh,032h	; 9c66  ~2....#~2....#~2
	defb 0f2h,0beh,0c9h,0e1h,023h,07eh,032h,0f3h,0beh,0c9h,0e1h,023h,07eh,032h,0f4h,0beh	; 9c76  ....#~2....#~2..
	defb 0c9h,0e1h,023h,07eh,032h,0f5h,0beh,0c9h	; 9c86  ..#~2...

; ======================================================================
; CODIGO 0x9c8e..0x9d58  (202 bytes)
; ======================================================================


L_9C8E:
	call L_9C94		;9c8e
	jp L_9D64		;9c91
L_9C94:
	call L_9CA0		;9c94
	call L_9CD1		;9c97
	call L_9CF8		;9c9a
	jp L_9D25		;9c9d
L_9CA0:
	ld b,000h		;9ca0
	ld c,008h		;9ca2
	ld hl,0bd0ah		;9ca4
	call L_9CB3		;9ca7
	ld hl,0bd36h		;9caa
	call L_9CB3		;9cad
	ld hl,0bd62h		;9cb0
L_9CB3:
	ld e,(hl)			;9cb3
	ld a,b			;9cb4
	call 08029h		;9cb5   ; -> carg1 escribe_psg
	inc hl			;9cb8
	inc b			;9cb9
	ld e,(hl)			;9cba
	ld a,b			;9cbb
	call 08029h		;9cbc   ; -> carg1 escribe_psg
	inc hl			;9cbf
	ld e,(hl)			;9cc0
	ld a,c			;9cc1
	inc b			;9cc2
	inc c			;9cc3
	inc hl			;9cc4
	bit 3,(hl)		;9cc5
	ret nz			;9cc7
	call 08029h		;9cc8   ; -> carg1 escribe_psg
	bit 2,(hl)		;9ccb
	ret z			;9ccd
	set 3,(hl)		;9cce
	ret			;9cd0
L_9CD1:
	ld hl,0becfh		;9cd1
	bit 0,(hl)		;9cd4
	jr z,L_9CE5		;9cd6
	res 0,(hl)		;9cd8
	set 1,(hl)		;9cda
	ld a,(0becdh)		;9cdc
	ld e,a			;9cdf
	ld a,006h		;9ce0
	jp 08029h		;9ce2   ; -> carg1 escribe_psg
L_9CE5:
	bit 1,(hl)		;9ce5
	ret nz			;9ce7
	bit 2,(hl)		;9ce8
	ret z			;9cea
	res 2,(hl)		;9ceb
	set 3,(hl)		;9ced
	ld a,(0beceh)		;9cef
	ld e,a			;9cf2
	ld a,006h		;9cf3
	jp 08029h		;9cf5   ; -> carg1 escribe_psg
L_9CF8:
	ld hl,0becfh		;9cf8
	bit 7,(hl)		;9cfb
	ret z			;9cfd
	res 7,(hl)		;9cfe
	ld a,(0bed1h)		;9d00
	ld e,a			;9d03
	ld a,00bh		;9d04
	call 08029h		;9d06   ; -> carg1 escribe_psg
	bit 6,(hl)		;9d09
	ret z			;9d0b
	res 6,(hl)		;9d0c
	ld a,(0bed2h)		;9d0e
	ld e,a			;9d11
	ld a,00ch		;9d12
	call 08029h		;9d14   ; -> carg1 escribe_psg
	bit 5,(hl)		;9d17
	ret z			;9d19
	res 5,(hl)		;9d1a
	ld a,(0bed0h)		;9d1c
	ld e,a			;9d1f
	ld a,00dh		;9d20
	jp 08029h		;9d22   ; -> carg1 escribe_psg
L_9D25:
	ld hl,0bd0dh		;9d25
	ld a,(hl)			;9d28
	ld hl,09d58h		;9d29
	call L_9D51		;9d2c
	ld b,(hl)			;9d2f
	ld hl,0bd39h		;9d30
	ld a,(hl)			;9d33
	ld hl,09d5ch		;9d34
	call L_9D51		;9d37
	ld c,(hl)			;9d3a
	ld hl,0bd65h		;9d3b
	ld a,(hl)			;9d3e
	ld hl,09d60h		;9d3f
	call L_9D51		;9d42
	ld a,(hl)			;9d45
	or b			;9d46
	or c			;9d47
L_9D48:
	ld e,a			;9d48
	ld (0becbh),a		;9d49
	ld a,007h		;9d4c
	jp 08029h		;9d4e   ; -> carg1 escribe_psg
L_9D51:
	and 003h		;9d51
	ld e,a			;9d53
	ld d,000h		;9d54
	add hl,de			;9d56
	ret			;9d57

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9d58..0x9d64  (12 bytes)
DATA_9D58:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 9d58  ............

; ======================================================================
; CODIGO 0x9d64..0xa2ca  (1382 bytes)
; ======================================================================


L_9D64:
	call L_9D6A		;9d64
	jp L_A031		;9d67
L_9D6A:
	ld ix,0bed3h		;9d6a
	ld bc,0bee8h		;9d6e
	ld de,0bed6h		;9d71
	ld hl,0bd8eh		;9d74
	ld a,(de)			;9d77
	res 0,(ix+000h)		;9d78
	cp (hl)			;9d7c
	jr z,L_9D85		;9d7d
	set 0,(ix+000h)		;9d7f
	ld a,(hl)			;9d83
	ld (de),a			;9d84
L_9D85:
	ld hl,0bdbah		;9d85
	inc de			;9d88
	ld a,(de)			;9d89
	res 1,(ix+000h)		;9d8a
	cp (hl)			;9d8e
	jr z,L_9D97		;9d8f
	set 1,(ix+000h)		;9d91
	ld a,(hl)			;9d95
	ld (de),a			;9d96
L_9D97:
	ld hl,0bde6h		;9d97
	inc de			;9d9a
	ld a,(de)			;9d9b
	res 2,(ix+000h)		;9d9c
	cp (hl)			;9da0
	jr z,L_9DA9		;9da1
	set 2,(ix+000h)		;9da3
	ld a,(hl)			;9da7
	ld (de),a			;9da8
L_9DA9:
	ld hl,0be12h		;9da9
	inc de			;9dac
	ld a,(de)			;9dad
	res 3,(ix+000h)		;9dae
	cp (hl)			;9db2
	jr z,L_9DBB		;9db3
	set 3,(ix+000h)		;9db5
	ld a,(hl)			;9db9
	ld (de),a			;9dba
L_9DBB:
	ld hl,0be3eh		;9dbb
	inc de			;9dbe
	ld a,(de)			;9dbf
	res 4,(ix+000h)		;9dc0
	cp (hl)			;9dc4
	jr z,L_9DCD		;9dc5
	set 4,(ix+000h)		;9dc7
	ld a,(hl)			;9dcb
	ld (de),a			;9dcc
L_9DCD:
	ld hl,0be6ah		;9dcd
	inc de			;9dd0
	ld a,(de)			;9dd1
	res 5,(ix+000h)		;9dd2
	cp (hl)			;9dd6
	jr z,L_9DDF		;9dd7
	set 5,(ix+000h)		;9dd9
	ld a,(hl)			;9ddd
	ld (de),a			;9dde
L_9DDF:
	ld hl,0bd8dh		;9ddf
	inc de			;9de2
	ld a,(hl)			;9de3
	bit 7,a		;9de4
	jr z,L_9DF7		;9de6
	and 00fh		;9de8
	cp 00fh		;9dea
	jr z,L_9DF7		;9dec
	ld a,(de)			;9dee
	and 0f0h		;9def
	or (hl)			;9df1
	inc a			;9df2
	inc a			;9df3
	ld (bc),a			;9df4
	jr L_9DFC		;9df5
L_9DF7:
	ld a,(de)			;9df7
	and 0f0h		;9df8
	or (hl)			;9dfa
	ld (bc),a			;9dfb
L_9DFC:
	ld hl,0bd93h		;9dfc
	bit 0,(hl)		;9dff
	jr z,L_9E07		;9e01
	ld a,(bc)			;9e03
	set 5,a		;9e04
	ld (bc),a			;9e06
L_9E07:
	ld a,(bc)			;9e07
	ex de,hl			;9e08
	res 6,(ix+000h)		;9e09
	cp (hl)			;9e0d
	jr z,L_9E15		;9e0e
	set 6,(ix+000h)		;9e10
	ld (hl),a			;9e14
L_9E15:
	ex de,hl			;9e15
	ld hl,0bdb9h		;9e16
	inc de			;9e19
	ld a,(hl)			;9e1a
	bit 7,a		;9e1b
	jr z,L_9E2E		;9e1d
	and 00fh		;9e1f
	cp 00fh		;9e21
	jr z,L_9E2E		;9e23
	ld a,(de)			;9e25
	and 0f0h		;9e26
	or (hl)			;9e28
	inc a			;9e29
	inc a			;9e2a
	ld (bc),a			;9e2b
	jr L_9E33		;9e2c
L_9E2E:
	ld a,(de)			;9e2e
	and 0f0h		;9e2f
	or (hl)			;9e31
	ld (bc),a			;9e32
L_9E33:
	ld hl,0bdbfh		;9e33
	bit 0,(hl)		;9e36
	jr z,L_9E3E		;9e38
	ld a,(bc)			;9e3a
	set 5,a		;9e3b
	ld (bc),a			;9e3d
L_9E3E:
	ld a,(bc)			;9e3e
	ex de,hl			;9e3f
	res 7,(ix+000h)		;9e40
	cp (hl)			;9e44
	jr z,L_9E4C		;9e45
	set 7,(ix+000h)		;9e47
	ld (hl),a			;9e4b
L_9E4C:
	ex de,hl			;9e4c
	ld hl,0bde5h		;9e4d
	inc de			;9e50
	ld a,(hl)			;9e51
	bit 7,a		;9e52
	jr z,L_9E65		;9e54
	and 00fh		;9e56
	cp 00fh		;9e58
	jr z,L_9E65		;9e5a
	ld a,(de)			;9e5c
	and 0f0h		;9e5d
	or (hl)			;9e5f
	inc a			;9e60
	inc a			;9e61
	ld (bc),a			;9e62
	jr L_9E6A		;9e63
L_9E65:
	ld a,(de)			;9e65
	and 0f0h		;9e66
	or (hl)			;9e68
	ld (bc),a			;9e69
L_9E6A:
	ld hl,0bdebh		;9e6a
	bit 0,(hl)		;9e6d
	jr z,L_9E75		;9e6f
	ld a,(bc)			;9e71
	set 5,a		;9e72
	ld (bc),a			;9e74
L_9E75:
	ld a,(bc)			;9e75
	ex de,hl			;9e76
	res 0,(ix+001h)		;9e77
	cp (hl)			;9e7b
	jr z,L_9E83		;9e7c
	set 0,(ix+001h)		;9e7e
	ld (hl),a			;9e82
L_9E83:
	ex de,hl			;9e83
	ld hl,0be11h		;9e84
	inc de			;9e87
	ld a,(hl)			;9e88
	bit 7,a		;9e89
	jr z,L_9E9C		;9e8b
	and 00fh		;9e8d
	cp 00fh		;9e8f
	jr z,L_9E9C		;9e91
	ld a,(de)			;9e93
	and 0f0h		;9e94
	or (hl)			;9e96
	inc a			;9e97
	inc a			;9e98
	ld (bc),a			;9e99
	jr L_9EA1		;9e9a
L_9E9C:
	ld a,(de)			;9e9c
	and 0f0h		;9e9d
	or (hl)			;9e9f
	ld (bc),a			;9ea0
L_9EA1:
	ld hl,0be17h		;9ea1
	bit 0,(hl)		;9ea4
	jr z,L_9EAC		;9ea6
	ld a,(bc)			;9ea8
	set 5,a		;9ea9
	ld (bc),a			;9eab
L_9EAC:
	ld a,(bc)			;9eac
	ex de,hl			;9ead
	res 1,(ix+001h)		;9eae
	cp (hl)			;9eb2
	jr z,L_9EBA		;9eb3
	set 1,(ix+001h)		;9eb5
	ld (hl),a			;9eb9
L_9EBA:
	ex de,hl			;9eba
	ld hl,0be3dh		;9ebb
	inc de			;9ebe
	ld a,(hl)			;9ebf
	bit 7,a		;9ec0
	jr z,L_9ED3		;9ec2
	and 00fh		;9ec4
	cp 00fh		;9ec6
	jr z,L_9ED3		;9ec8
	ld a,(de)			;9eca
	and 0f0h		;9ecb
	or (hl)			;9ecd
	inc a			;9ece
	inc a			;9ecf
	ld (bc),a			;9ed0
	jr L_9ED8		;9ed1
L_9ED3:
	ld a,(de)			;9ed3
	and 0f0h		;9ed4
	or (hl)			;9ed6
	ld (bc),a			;9ed7
L_9ED8:
	ld hl,0be43h		;9ed8
	bit 0,(hl)		;9edb
	jr z,L_9EE3		;9edd
	ld a,(bc)			;9edf
	set 5,a		;9ee0
	ld (bc),a			;9ee2
L_9EE3:
	ld a,(bc)			;9ee3
	ex de,hl			;9ee4
	res 2,(ix+001h)		;9ee5
	cp (hl)			;9ee9
	jr z,L_9EF1		;9eea
	set 2,(ix+001h)		;9eec
	ld (hl),a			;9ef0
L_9EF1:
	ex de,hl			;9ef1
	ld hl,0be69h		;9ef2
	inc de			;9ef5
	ld a,(hl)			;9ef6
	bit 7,a		;9ef7
	jr z,L_9F0A		;9ef9
	and 00fh		;9efb
	cp 00fh		;9efd
	jr z,L_9F0A		;9eff
	ld a,(de)			;9f01
	and 0f0h		;9f02
	or (hl)			;9f04
	inc a			;9f05
	inc a			;9f06
	ld (bc),a			;9f07
	jr L_9F0F		;9f08
L_9F0A:
	ld a,(de)			;9f0a
	and 0f0h		;9f0b
	or (hl)			;9f0d
	ld (bc),a			;9f0e
L_9F0F:
	ld hl,0be6fh		;9f0f
	bit 0,(hl)		;9f12
	jr z,L_9F1A		;9f14
	ld a,(bc)			;9f16
	set 5,a		;9f17
	ld (bc),a			;9f19
L_9F1A:
	ld a,(bc)			;9f1a
	ex de,hl			;9f1b
	res 3,(ix+001h)		;9f1c
	cp (hl)			;9f20
	jr z,L_9F28		;9f21
	set 3,(ix+001h)		;9f23
	ld (hl),a			;9f27
L_9F28:
	ex de,hl			;9f28
	ld hl,0bd90h		;9f29
	inc de			;9f2c
	ld a,(de)			;9f2d
	and 00fh		;9f2e
	res 4,(ix+001h)		;9f30
	cp (hl)			;9f34
	jr z,L_9F40		;9f35
	set 4,(ix+001h)		;9f37
	ld a,(de)			;9f3b
	and 0f0h		;9f3c
	or (hl)			;9f3e
	ld (de),a			;9f3f
L_9F40:
	ld hl,0bd93h		;9f40
	bit 7,(hl)		;9f43
	jr z,L_9F55		;9f45
	res 7,(hl)		;9f47
	set 4,(ix+001h)		;9f49
	ld hl,0bdabh		;9f4d
	ld a,(de)			;9f50
	and 00fh		;9f51
	or (hl)			;9f53
	ld (de),a			;9f54
L_9F55:
	ld hl,0bdbch		;9f55
	inc de			;9f58
	ld a,(de)			;9f59
	and 00fh		;9f5a
	res 5,(ix+001h)		;9f5c
	cp (hl)			;9f60
	jr z,L_9F6C		;9f61
	set 5,(ix+001h)		;9f63
	ld a,(de)			;9f67
	and 0f0h		;9f68
	or (hl)			;9f6a
	ld (de),a			;9f6b
L_9F6C:
	ld hl,0bdbfh		;9f6c
	bit 7,(hl)		;9f6f
	jr z,L_9F81		;9f71
	res 7,(hl)		;9f73
	set 5,(ix+001h)		;9f75
	ld hl,0bdd7h		;9f79
	ld a,(de)			;9f7c
	and 00fh		;9f7d
	or (hl)			;9f7f
	ld (de),a			;9f80
L_9F81:
	ld hl,0bde8h		;9f81
	inc de			;9f84
	ld a,(de)			;9f85
	and 00fh		;9f86
	res 6,(ix+001h)		;9f88
	cp (hl)			;9f8c
	jr z,L_9F98		;9f8d
	set 6,(ix+001h)		;9f8f
	ld a,(de)			;9f93
	and 0f0h		;9f94
	or (hl)			;9f96
	ld (de),a			;9f97
L_9F98:
	ld hl,0bdebh		;9f98
	bit 7,(hl)		;9f9b
	jr z,L_9FAD		;9f9d
	res 7,(hl)		;9f9f
	set 6,(ix+001h)		;9fa1
	ld hl,0be03h		;9fa5
	ld a,(de)			;9fa8
	and 00fh		;9fa9
	or (hl)			;9fab
	ld (de),a			;9fac
L_9FAD:
	ld hl,0be14h		;9fad
	inc de			;9fb0
	ld a,(de)			;9fb1
	and 00fh		;9fb2
	res 7,(ix+001h)		;9fb4
	cp (hl)			;9fb8
	jr z,L_9FC4		;9fb9
	set 7,(ix+001h)		;9fbb
	ld a,(de)			;9fbf
	and 0f0h		;9fc0
	or (hl)			;9fc2
	ld (de),a			;9fc3
L_9FC4:
	ld hl,0be17h		;9fc4
	bit 7,(hl)		;9fc7
	jr z,L_9FD9		;9fc9
	res 7,(hl)		;9fcb
	set 7,(ix+001h)		;9fcd
	ld hl,0be2fh		;9fd1
	ld a,(de)			;9fd4
	and 00fh		;9fd5
	or (hl)			;9fd7
	ld (de),a			;9fd8
L_9FD9:
	ld hl,0be40h		;9fd9
	inc de			;9fdc
	ld a,(de)			;9fdd
	and 00fh		;9fde
	res 0,(ix+002h)		;9fe0
	cp (hl)			;9fe4
	jr z,L_9FF0		;9fe5
	set 0,(ix+002h)		;9fe7
	ld a,(de)			;9feb
	and 0f0h		;9fec
	or (hl)			;9fee
	ld (de),a			;9fef
L_9FF0:
	ld hl,0be43h		;9ff0
	bit 7,(hl)		;9ff3
	jr z,L_A005		;9ff5
	res 7,(hl)		;9ff7
	set 0,(ix+002h)		;9ff9
	ld hl,0be5bh		;9ffd
	ld a,(de)			;a000
	and 00fh		;a001
	or (hl)			;a003
	ld (de),a			;a004
L_A005:
	ld hl,0be6ch		;a005
	inc de			;a008
	ld a,(de)			;a009
	and 00fh		;a00a
	res 1,(ix+002h)		;a00c
	cp (hl)			;a010
	jr z,L_A01C		;a011
	set 1,(ix+002h)		;a013
	ld a,(de)			;a017
	and 0f0h		;a018
	or (hl)			;a01a
	ld (de),a			;a01b
L_A01C:
	ld hl,0be6fh		;a01c
	bit 7,(hl)		;a01f
	ret z			;a021
	res 7,(hl)		;a022
	set 1,(ix+002h)		;a024
	ld hl,0be87h		;a028
	ld a,(de)			;a02b
	and 00fh		;a02c
	or (hl)			;a02e
	ld (de),a			;a02f
	ret			;a030
L_A031:
	ld ix,0bed3h		;a031
L_A035:
	ld hl,0bed6h		;a035
	ld e,010h		;a038
	bit 0,(ix+000h)		;a03a
	jr z,L_A043		;a03e
	call L_A254		;a040
L_A043:
	inc hl			;a043
	inc e			;a044
	bit 1,(ix+000h)		;a045
	jr z,L_A04E		;a049
	call L_A254		;a04b
L_A04E:
	inc hl			;a04e
	inc e			;a04f
	bit 2,(ix+000h)		;a050
	jr z,L_A059		;a054
	call L_A254		;a056
L_A059:
	inc hl			;a059
	inc e			;a05a
	bit 3,(ix+000h)		;a05b
	jr z,L_A064		;a05f
	call L_A254		;a061
L_A064:
	inc hl			;a064
	inc e			;a065
	bit 4,(ix+000h)		;a066
	jr z,L_A06F		;a06a
	call L_A254		;a06c
L_A06F:
	inc hl			;a06f
	inc e			;a070
	bit 5,(ix+000h)		;a071
	jr z,L_A07A		;a075
	call L_A254		;a077
L_A07A:
	ld e,020h		;a07a
	ld hl,0bd93h		;a07c
	bit 2,(hl)		;a07f
	jr z,L_A089		;a081
	ld hl,0bedch		;a083
	call L_A265		;a086
L_A089:
	inc e			;a089
	ld hl,0bdbfh		;a08a
	bit 2,(hl)		;a08d
	jr z,L_A097		;a08f
	ld hl,0beddh		;a091
	call L_A265		;a094
L_A097:
	inc e			;a097
	ld hl,0bdebh		;a098
	bit 2,(hl)		;a09b
	jr z,L_A0A5		;a09d
	ld hl,0bedeh		;a09f
	call L_A265		;a0a2
L_A0A5:
	inc e			;a0a5
	ld hl,0be17h		;a0a6
	bit 2,(hl)		;a0a9
	jr z,L_A0B3		;a0ab
	ld hl,0bedfh		;a0ad
	call L_A265		;a0b0
L_A0B3:
	inc e			;a0b3
	ld hl,0be43h		;a0b4
	bit 2,(hl)		;a0b7
	jr z,L_A0C1		;a0b9
	ld hl,0bee0h		;a0bb
	call L_A265		;a0be
L_A0C1:
	inc e			;a0c1
	ld hl,0be6fh		;a0c2
	bit 2,(hl)		;a0c5
	jr z,L_A0CF		;a0c7
	ld hl,0bee1h		;a0c9
	call L_A265		;a0cc
L_A0CF:
	ld hl,0bee2h		;a0cf
	ld e,030h		;a0d2
	bit 4,(ix+001h)		;a0d4
	jr z,L_A0ED		;a0d8
	call L_A254		;a0da
	ld a,(hl)			;a0dd
	and 0f0h		;a0de
	or a			;a0e0
	jr nz,L_A0ED		;a0e1
	ld hl,0bda4h		;a0e3
	ld e,(hl)			;a0e6
	inc hl			;a0e7
	ld d,(hl)			;a0e8
	ex de,hl			;a0e9
	call L_A288		;a0ea
L_A0ED:
	ld hl,0bee3h		;a0ed
	ld e,031h		;a0f0
	bit 5,(ix+001h)		;a0f2
	jr z,L_A10B		;a0f6
	call L_A254		;a0f8
	ld a,(hl)			;a0fb
	and 0f0h		;a0fc
	or a			;a0fe
	jr nz,L_A10B		;a0ff
	ld hl,0bdd0h		;a101
	ld e,(hl)			;a104
	inc hl			;a105
	ld d,(hl)			;a106
	ex de,hl			;a107
	call L_A288		;a108
L_A10B:
	ld hl,0bee4h		;a10b
	ld e,032h		;a10e
	bit 6,(ix+001h)		;a110
	jr z,L_A129		;a114
	call L_A254		;a116
	ld a,(hl)			;a119
	and 0f0h		;a11a
	or a			;a11c
	jr nz,L_A129		;a11d
	ld hl,0bdfch		;a11f
	ld e,(hl)			;a122
	inc hl			;a123
	ld d,(hl)			;a124
	ex de,hl			;a125
	call L_A288		;a126
L_A129:
	ld hl,0bee5h		;a129
	ld e,033h		;a12c
	bit 7,(ix+001h)		;a12e
	jr z,L_A147		;a132
	call L_A254		;a134
	ld a,(hl)			;a137
	and 0f0h		;a138
	or a			;a13a
	jr nz,L_A147		;a13b
	ld hl,0be28h		;a13d
	ld e,(hl)			;a140
	inc hl			;a141
	ld d,(hl)			;a142
	ex de,hl			;a143
	call L_A288		;a144
L_A147:
	ld hl,0bee6h		;a147
	ld e,034h		;a14a
	bit 0,(ix+002h)		;a14c
	jr z,L_A165		;a150
	call L_A254		;a152
	ld a,(hl)			;a155
	and 0f0h		;a156
	or a			;a158
	jr nz,L_A165		;a159
	ld hl,0be54h		;a15b
	ld e,(hl)			;a15e
	inc hl			;a15f
	ld d,(hl)			;a160
	ex de,hl			;a161
	call L_A288		;a162
L_A165:
	ld hl,0bee7h		;a165
	ld e,035h		;a168
	bit 1,(ix+002h)		;a16a
	jr z,L_A183		;a16e
	call L_A254		;a170
	ld a,(hl)			;a173
	and 0f0h		;a174
	or a			;a176
	jr nz,L_A183		;a177
	ld hl,0be80h		;a179
	ld e,(hl)			;a17c
	inc hl			;a17d
	ld d,(hl)			;a17e
	ex de,hl			;a17f
	call L_A288		;a180
L_A183:
	ld hl,0bd93h		;a183
	bit 2,(hl)		;a186
	jr z,L_A194		;a188
	res 2,(hl)		;a18a
	ld hl,0bedch		;a18c
	ld a,(hl)			;a18f
	or 010h		;a190
	jr L_A1A0		;a192
L_A194:
	bit 1,(hl)		;a194
	jr z,L_A1A6		;a196
	res 1,(hl)		;a198
	ld hl,0bedch		;a19a
	ld a,(hl)			;a19d
	and 0efh		;a19e
L_A1A0:
	ld e,a			;a1a0
	ld a,020h		;a1a1
	call L_A278		;a1a3
L_A1A6:
	ld hl,0bdbfh		;a1a6
	bit 2,(hl)		;a1a9
	jr z,L_A1B7		;a1ab
	res 2,(hl)		;a1ad
	ld hl,0beddh		;a1af
	ld a,(hl)			;a1b2
	or 010h		;a1b3
	jr L_A1C3		;a1b5
L_A1B7:
	bit 1,(hl)		;a1b7
	jr z,L_A1C9		;a1b9
	res 1,(hl)		;a1bb
	ld hl,0beddh		;a1bd
	ld a,(hl)			;a1c0
	and 0efh		;a1c1
L_A1C3:
	ld e,a			;a1c3
	ld a,021h		;a1c4
	call L_A278		;a1c6
L_A1C9:
	ld hl,0bdebh		;a1c9
	bit 2,(hl)		;a1cc
	jr z,L_A1DA		;a1ce
	res 2,(hl)		;a1d0
	ld hl,0bedeh		;a1d2
	ld a,(hl)			;a1d5
	or 010h		;a1d6
	jr L_A1E6		;a1d8
L_A1DA:
	bit 1,(hl)		;a1da
	jr z,L_A1EC		;a1dc
	res 1,(hl)		;a1de
	ld hl,0bedeh		;a1e0
	ld a,(hl)			;a1e3
	and 0efh		;a1e4
L_A1E6:
	ld e,a			;a1e6
	ld a,022h		;a1e7
	call L_A278		;a1e9
L_A1EC:
	ld hl,0be17h		;a1ec
	bit 2,(hl)		;a1ef
	jr z,L_A1FD		;a1f1
	res 2,(hl)		;a1f3
	ld hl,0bedfh		;a1f5
	ld a,(hl)			;a1f8
	or 010h		;a1f9
	jr L_A209		;a1fb
L_A1FD:
	bit 1,(hl)		;a1fd
	jr z,L_A20F		;a1ff
	res 1,(hl)		;a201
	ld hl,0bedfh		;a203
	ld a,(hl)			;a206
	and 0efh		;a207
L_A209:
	ld e,a			;a209
	ld a,023h		;a20a
	call L_A278		;a20c
L_A20F:
	ld hl,0be43h		;a20f
	bit 2,(hl)		;a212
	jr z,L_A220		;a214
	res 2,(hl)		;a216
	ld hl,0bee0h		;a218
	ld a,(hl)			;a21b
	or 010h		;a21c
	jr L_A22C		;a21e
L_A220:
	bit 1,(hl)		;a220
	jr z,L_A232		;a222
	res 1,(hl)		;a224
	ld hl,0bee0h		;a226
	ld a,(hl)			;a229
	and 0efh		;a22a
L_A22C:
	ld e,a			;a22c
	ld a,024h		;a22d
	call L_A278		;a22f
L_A232:
	ld hl,0be6fh		;a232
	bit 2,(hl)		;a235
	jr z,L_A243		;a237
	res 2,(hl)		;a239
	ld hl,0bee1h		;a23b
	ld a,(hl)			;a23e
	or 010h		;a23f
	jr L_A24E		;a241
L_A243:
	bit 1,(hl)		;a243
	ret z			;a245
	res 1,(hl)		;a246
	ld hl,0bee1h		;a248
	ld a,(hl)			;a24b
	and 0efh		;a24c
L_A24E:
	ld e,a			;a24e
	ld a,025h		;a24f
	jp L_A278		;a251
L_A254:
	ld a,e			;a254
	out (07ch),a		;a255
	nop			;a257
	nop			;a258
	nop			;a259
	nop			;a25a
	nop			;a25b
	nop			;a25c
	nop			;a25d
	nop			;a25e
	nop			;a25f
	nop			;a260
	ld a,(hl)			;a261
	out (07dh),a		;a262
	ret			;a264
L_A265:
	ld a,e			;a265
L_A266:
	out (07ch),a		;a266
	nop			;a268
	nop			;a269
	nop			;a26a
	nop			;a26b
	nop			;a26c
	nop			;a26d
	nop			;a26e
	nop			;a26f
	nop			;a270
	nop			;a271
	ld a,(hl)			;a272
	and 0efh		;a273
	out (07dh),a		;a275
	ret			;a277
L_A278:
	out (07ch),a		;a278
	nop			;a27a
	nop			;a27b
	nop			;a27c
	nop			;a27d
	nop			;a27e
	nop			;a27f
	nop			;a280
	nop			;a281
	nop			;a282
	nop			;a283
	ld a,e			;a284
	out (07dh),a		;a285
	ret			;a287
L_A288:
	ld e,000h		;a288
	ld b,008h		;a28a
L_A28C:
	ld a,e			;a28c
	out (07ch),a		;a28d
	nop			;a28f
	nop			;a290
	nop			;a291
	nop			;a292
	nop			;a293
	nop			;a294
	nop			;a295
	nop			;a296
	nop			;a297
	nop			;a298
	ld a,(hl)			;a299
	out (07dh),a		;a29a
	nop			;a29c
	nop			;a29d
	nop			;a29e
	nop			;a29f
	nop			;a2a0
	nop			;a2a1
	nop			;a2a2
	nop			;a2a3
	nop			;a2a4
	nop			;a2a5
	inc hl			;a2a6
	inc e			;a2a7
	djnz L_A28C		;a2a8
	ret			;a2aa
L_A2AB:
	ld a,e			;a2ab
L_A2AC:
	out (07ch),a		;a2ac
	nop			;a2ae
	nop			;a2af
	nop			;a2b0
	nop			;a2b1
	nop			;a2b2
	nop			;a2b3
	nop			;a2b4
	nop			;a2b5
	nop			;a2b6
	nop			;a2b7
	ld a,(hl)			;a2b8
	out (07dh),a		;a2b9
	nop			;a2bb
	nop			;a2bc
	nop			;a2bd
	nop			;a2be
	nop			;a2bf
	nop			;a2c0
	nop			;a2c1
	nop			;a2c2
	nop			;a2c3
	nop			;a2c4
	inc hl			;a2c5
	inc e			;a2c6
	djnz L_A2AB		;a2c7
	ret			;a2c9

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa2ca..0xa2cf  (5 bytes)
DATA_A2CA:
	defb 021h,001h,0bfh,036h,001h	; a2ca

; ======================================================================
; CODIGO 0xa2cf..0xa3ed  (286 bytes)
; ======================================================================


L_A2CF:
	ld a,000h		;a2cf
	call L_9ABA		;a2d1
	ld a,00fh		;a2d4
	ld (ix+00ch),a		;a2d6
	ret			;a2d9
L_A2DA:
	ld a,(0c042h)		;a2da
	or a			;a2dd
	jp z,L_A2CF		;a2de
	ld a,(0c11eh)		;a2e1
	ld hl,0bf07h		;a2e4
	cp (hl)			;a2e7
	call nz,L_A31E		;a2e8
	ld hl,(0c11ah)		;a2eb
	ld a,h			;a2ee
	cp 004h		;a2ef
	jp nc,L_A309		;a2f1
	ld hl,0bf06h		;a2f4
	inc (hl)			;a2f7
	ld a,(hl)			;a2f8
	and 002h		;a2f9
	jp z,L_A302		;a2fb
	call L_A344		;a2fe
	ret			;a301
L_A302:
	call L_A3C8		;a302
	call L_A3D1		;a305
	ret			;a308
L_A309:
	ld hl,0bf06h		;a309
	inc (hl)			;a30c
	ld a,(hl)			;a30d
	and 001h		;a30e
	jp z,L_A317		;a310
	call L_A344		;a313
	ret			;a316
L_A317:
	call L_A3C8		;a317
	call L_A3D1		;a31a
	ret			;a31d
L_A31E:
	ld a,(hl)			;a31e
	cp 0ffh		;a31f
	jp z,L_A332		;a321
	ld (hl),0ffh		;a324
	ld a,001h		;a326
	call L_9ABA		;a328
	ld a,010h		;a32b
	ld hl,0bf01h		;a32d
	ld (hl),a			;a330
	ret			;a331
L_A332:
	ld hl,0bf01h		;a332
	dec (hl)			;a335
	ret nz			;a336
	ld a,000h		;a337
	call L_9ABA		;a339
	ld a,(0c11eh)		;a33c
	ld hl,0bf07h		;a33f
	ld (hl),a			;a342
	ret			;a343
L_A344:
	ld hl,(0c031h)		;a344
	ld a,h			;a347
	cp 004h		;a348
	jp nc,L_A366		;a34a
	cp 003h		;a34d
	jp c,L_A358		;a34f
	ld a,l			;a352
	cp 021h		;a353
	jp nc,L_A366		;a355
L_A358:
	call L_A39A		;a358
	push hl			;a35b
	pop de			;a35c
	srl l		;a35d
	call L_A3C0		;a35f
	add hl,de			;a362
	jp L_A38F		;a363
L_A366:
	ld a,h			;a366
	cp 032h		;a367
	jp nc,L_A378		;a369
	ld a,l			;a36c
	cp 0c8h		;a36d
	jp nc,L_A378		;a36f
	call L_A39A		;a372
	jp L_A38F		;a375
L_A378:
	call L_A39A		;a378
	ld a,h			;a37b
	cp 001h		;a37c
	jp c,L_A38F		;a37e
	cp 002h		;a381
	jp nc,L_A38C		;a383
	ld a,l			;a386
	cp 0a0h		;a387
	jp c,L_A38F		;a389
L_A38C:
	ld hl,001a0h		;a38c
L_A38F:
	ld (0bf0ah),hl		;a38f
	ld de,00190h		;a392
	add hl,de			;a395
	ld (0bf0ch),hl		;a396
	ret			;a399
L_A39A:
	srl l		;a39a
	srl l		;a39c
	srl l		;a39e
	srl l		;a3a0
	srl l		;a3a2
	srl h		;a3a4
	jp nc,L_A3AB		;a3a6
	set 3,l		;a3a9
L_A3AB:
	srl h		;a3ab
	jp nc,L_A3B2		;a3ad
	set 4,l		;a3b0
L_A3B2:
	srl h		;a3b2
	jp nc,L_A3B9		;a3b4
	set 5,l		;a3b7
L_A3B9:
	srl h		;a3b9
	jp nc,L_A3C0		;a3bb
	set 6,l		;a3be
L_A3C0:
	srl h		;a3c0
	jp nc,L_A3C7		;a3c2
	set 7,l		;a3c5
L_A3C7:
	ret			;a3c7
L_A3C8:
	ld (0bf08h),hl		;a3c8
	ld a,002h		;a3cb
	ld (0bf10h),a		;a3cd
	ret			;a3d0
L_A3D1:
	set 2,(ix+00fh)		;a3d1
	ld hl,(0bf0ch)		;a3d5
	ld a,h			;a3d8
	sla a		;a3d9
	set 0,a		;a3db
	and 00fh		;a3dd
	ld (ix+009h),a		;a3df
	ld a,l			;a3e2
	ld (ix+00ah),a		;a3e3
	ld a,(0bf10h)		;a3e6
	ld (ix+00ch),a		;a3e9
	ret			;a3ec

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa3ed..0xb000  (3091 bytes)
DATA_A3ED:
	defb 00dh,0a4h,015h,0a4h,01dh,0a4h,025h,0a4h,02dh,0a4h,035h,0a4h,035h,0a4h,035h,0a4h	; a3ed  ......%.-.5.5.5.
	defb 035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h	; a3fd  5.5.5.5.5.5.5.5.
	defb 011h,011h,011h,020h,0c0h,0b2h,001h,0f4h,011h,011h,011h,020h,0c0h,0b2h,001h,0f4h	; a40d  ... ....... ....
	defb 088h,088h,088h,088h,088h,088h,088h,088h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; a41d  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0d9h,062h,0e0h,062h,0edh,062h,062h,063h	; a42d  .........b.b.bbc
	defb 05dh,0a4h,063h,0a4h,069h,0a4h,06fh,0a4h,075h,0a4h,07bh,0a4h,081h,0a4h,087h,0a4h	; a43d  ].c.i.o.u.{.....
	defb 08dh,0a4h,093h,0a4h,099h,0a4h,09fh,0a4h,0a5h,0a4h,0abh,0a4h,0b1h,0a4h,0b1h,0a4h	; a44d  ................
	defb 020h,050h,0c0h,005h,005h,001h,0e0h,004h,0beh,003h,005h,001h,000h,050h,0c0h,005h	; a45d   P...........P..
	defb 005h,001h,020h,050h,020h,005h,005h,003h,020h,050h,0a0h,005h,005h,003h,020h,050h	; a46d  .. P ... P.... P
	defb 020h,005h,005h,003h,020h,050h,0c0h,005h,005h,002h,020h,050h,080h,005h,005h,002h	; a47d   ... P.... P....
	defb 020h,050h,040h,005h,005h,002h,020h,050h,000h,005h,005h,002h,020h,050h,0c0h,005h	; a48d   P@... P.... P..
	defb 005h,001h,020h,050h,080h,005h,005h,001h,020h,050h,040h,005h,005h,001h,020h,050h	; a49d  .. P.... P@... P
	defb 000h,005h,005h,001h,0c5h,0a4h,0cch,0a4h,0d9h,0a4h,0eeh,0a4h,007h,0a5h,01fh,0a5h	; a4ad  ................
	defb 038h,0a5h,051h,0a5h,06ch,0a5h,089h,0a5h,0e1h,001h,0e4h,000h,007h,005h,0ffh,0e3h	; a4bd  8.Q.l...........
	defb 001h,0e4h,000h,08ah,000h,0e1h,004h,006h,005h,004h,003h,0ffh,0e1h,001h,0e4h,014h	; a4cd  ................
	defb 007h,0e2h,001h,072h,000h,0e1h,002h,0e4h,010h,003h,002h,0e1h,001h,0e4h,006h,002h	; a4dd  ...r............
	defb 0ffh,0e2h,001h,0e5h,00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h	; a4ed  ......B.........
	defb 006h,005h,004h,003h,002h,002h,001h,001h,000h,0ffh,0e2h,002h,0e5h,009h,000h,0d0h	; a4fd  ................
	defb 0a2h,080h,0e1h,002h,0e4h,007h,006h,0e1h,001h,0e4h,003h,005h,004h,003h,002h,001h	; a50d  ................
	defb 000h,0ffh,0e2h,001h,0a1h,02ah,091h,04ah,081h,055h,071h,060h,061h,06ah,051h,075h	; a51d  .....*.J.Uq`ajQu
	defb 041h,080h,031h,08ah,021h,095h,011h,0a0h,001h,0b0h,0ffh,0e2h,001h,0b1h,05ah,091h	; a52d  A.1.!.........Z.
	defb 080h,081h,08ah,071h,095h,061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h,021h,0cah,011h	; a53d  ...q.a.Q.A.1.!..
	defb 0d5h,001h,0e0h,0ffh,0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h	; a54d  ..............q.
	defb 061h,0eah,051h,0f5h,042h,000h,032h,00ah,022h,015h,012h,020h,002h,030h,0ffh,0e2h	; a55d  a.Q.B.2.".. .0..
	defb 001h,0c1h,0e0h,0b2h,010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h,045h,052h	; a56d  ........%.0r:bER
	defb 050h,042h,05ah,032h,065h,022h,070h,012h,07ah,002h,085h,0ffh,0e2h,001h,0e5h,009h	; a57d  PBZ2e"p.z.......
	defb 001h,0a0h,094h,050h,096h,000h,097h,000h,098h,000h,0ffh,0ffh,0feh,001h,0eah,00dh	; a58d  ...P............
	defb 0e9h,001h,0d1h,004h,074h,044h,074h,0d0h,009h,0ffh,0ffh,0feh,002h,0eeh,001h,0e0h	; a59d  ....tDt.........
	defb 002h,0e2h,001h,082h,010h,081h,07eh,081h,008h,080h,0c0h,070h,084h,070h,064h,070h	; a5ad  ......~....p.pdp
	defb 05eh,072h,010h,071h,07eh,071h,008h,070h,0c0h,060h,084h,060h,064h,060h,05eh,020h	; a5bd  ^r.q~q.p.`.`d`^
	defb 011h,042h,010h,041h,07eh,031h,008h,030h,0c0h,020h,084h,020h,064h,020h,05eh,0ffh	; a5cd  .B.A~1.0. . d ^.
	defb 0feh,002h,0e2h,001h,0a2h,010h,0b1h,07eh,0c1h,008h,0b0h,0c0h,0a0h,084h,090h,064h	; a5dd  .......~.......d
	defb 080h,05eh,0a1h,008h,0b0h,0bfh,0c0h,084h,0a0h,060h,080h,042h,070h,032h,060h,02fh	; a5ed  .^.......`.Bp2`/
	defb 020h,011h,071h,008h,070h,0bfh,060h,084h,060h,060h,050h,042h,040h,032h,030h,02fh	; a5fd   .q.p.`.``PB@20/
	defb 0ffh,0feh,002h,0f9h,01ah,0a6h,0ffh,0feh,002h,0f9h,037h,0a6h,0ffh,0e0h,001h,0e2h	; a60d  ..........7.....
	defb 003h,0a0h,0beh,0a0h,061h,0b0h,020h,0f4h,010h,015h,013h,0f6h,070h,020h,0f4h,010h	; a61d  ....a. .....p ..
	defb 015h,013h,0f6h,050h,020h,0f4h,010h,015h,013h,0fah,0e2h,003h,0c0h,0bah,0c0h,05dh	; a62d  ...P ..........]
	defb 070h,080h,070h,040h,0b0h,052h,0b0h,040h,040h,080h,0f4h,040h,052h,040h,0f6h,020h	; a63d  p.p@.R.@@..@R@.
	defb 080h,0f4h,040h,052h,040h,0f6h,0e0h,001h,0fah,0feh,002h,0eeh,002h,0e2h,002h,082h	; a64d  ..@R@...........
	defb 010h,081h,07eh,091h,008h,090h,0c0h,080h,084h,020h,011h,062h,010h,061h,07eh,061h	; a65d  ..~...... .b.a~a
	defb 008h,060h,0c0h,020h,011h,050h,084h,020h,011h,052h,010h,051h,07eh,051h,008h,040h	; a66d  .`. .P. .R.Q~Q.@
	defb 0c0h,040h,084h,020h,011h,042h,010h,031h,07eh,031h,008h,020h,0c0h,020h,084h,0ffh	; a67d  .@. .B.1~1. . ..
	defb 0feh,002h,0e0h,001h,0e2h,002h,0b1h,008h,0b0h,0bfh,0c0h,084h,0c0h,060h,0b0h,042h	; a68d  .............`.B
	defb 020h,011h,091h,008h,090h,0bfh,080h,084h,080h,060h,070h,042h,020h,011h,071h,008h	; a69d   ........`pB .q.
	defb 070h,0bfh,060h,084h,060h,060h,060h,042h,020h,011h,051h,008h,050h,0bfh,040h,084h	; a6ad  p.`.```B .Q.P.@.
	defb 040h,060h,030h,042h,0ffh,0feh,002h,0e2h,001h,077h,080h,0c6h,080h,0b7h,000h,078h	; a6bd  @`0B.....w.....x
	defb 000h,0ffh,0feh,002h,0e1h,001h,0e4h,010h,008h,0e4h,00ah,009h,0e4h,00eh,008h,006h	; a6cd  ................
	defb 0ffh,0feh,002h,0e3h,001h,0e4h,01fh,090h,02fh,0e4h,01eh,090h,032h,0e4h,01dh,090h	; a6dd  ......../...2...
	defb 02eh,0e4h,01ch,090h,02fh,0e4h,01bh,090h,02eh,0feh,002h,0e3h,001h,0e4h,019h,070h	; a6ed  ..../..........p
	defb 029h,0e4h,018h,0a0h,030h,0e4h,017h,090h,02dh,0e4h,018h,070h,02bh,0e4h,017h,080h	; a6fd  )...0...-..p+...
	defb 02dh,0e4h,016h,070h,029h,0e4h,015h,0a0h,030h,0e4h,014h,090h,02dh,0e4h,013h,070h	; a70d  -..p)...0...-..p
	defb 02bh,0e4h,012h,080h,02dh,0e4h,011h,070h,029h,0e4h,010h,0a0h,030h,0e4h,00fh,090h	; a71d  +...-..p)...0...
	defb 02dh,0e4h,00eh,070h,02bh,0e4h,00dh,080h,02dh,0ffh,0feh,002h,0e2h,001h,093h,080h	; a72d  -..p+...-.......
	defb 0a0h,02fh,090h,031h,090h,02eh,090h,02fh,090h,02eh,090h,02fh,0feh,002h,0e2h,001h	; a73d  ./.1.../.../....
	defb 080h,029h,080h,030h,080h,02dh,080h,02bh,080h,02dh,080h,029h,080h,030h,080h,02dh	; a74d  .).0.-.+.-.).0.-
	defb 080h,02bh,080h,02dh,080h,029h,080h,030h,080h,02dh,080h,02bh,0ffh,0ffh,0ffh,0feh	; a75d  .+.-.).0.-.+....
	defb 002h,0e3h,001h,0e4h,000h,0b0h,096h,0e4h,011h,0b0h,0c9h,0b1h,030h,0a0h,089h,000h	; a76d  ............0...
	defb 000h,0e4h,000h,090h,03bh,0e4h,011h,090h,04eh,090h,062h,080h,027h,000h,000h,0e4h	; a77d  ........N.b.'...
	defb 000h,080h,03bh,0e4h,011h,080h,04eh,080h,062h,070h,027h,000h,000h,0e4h,000h,070h	; a78d  ......N.bp'....p
	defb 03bh,0e4h,011h,070h,04eh,070h,062h,060h,027h,000h,000h,0e4h,000h,050h,03bh,0e4h	; a79d  ...pNpb`'....P..
	defb 011h,050h,04eh,050h,062h,040h,027h,000h,000h,0e4h,000h,040h,03bh,0e4h,011h,040h	; a7ad  .PNPb@'....@...@
	defb 04eh,040h,062h,020h,037h,000h,000h,0e4h,000h,030h,03bh,0e4h,011h,020h,04eh,020h	; a7bd  N@b 7....0... N
	defb 062h,010h,027h,000h,000h,0ffh,0feh,002h,0e2h,001h,0c2h,0f0h,0c3h,0f0h,0c5h,0f0h	; a7cd  b.'.............
	defb 0c2h,0b0h,0c3h,0b0h,0c4h,0c0h,000h,000h,0c2h,000h,0c3h,000h,0c4h,000h,0c5h,000h	; a7dd  ................
	defb 0a2h,008h,0b3h,008h,0b4h,008h,0b5h,008h,092h,000h,0a2h,0a0h,0a3h,040h,0a3h,0e0h	; a7ed  .............@..
	defb 0a4h,080h,0a5h,020h,082h,000h,093h,000h,094h,000h,095h,000h,082h,008h,083h,008h	; a7fd  ... ............
	defb 084h,008h,085h,008h,073h,000h,074h,000h,075h,000h,052h,008h,053h,008h,054h,008h	; a80d  ....s.t.u.R.S.T.
	defb 055h,008h,042h,000h,043h,000h,044h,000h,045h,000h,0ffh,0feh,002h,0eeh,001h,0e2h	; a81d  U.B.C.D.E.......
	defb 001h,091h,073h,091h,060h,091h,043h,091h,034h,091h,030h,091h,020h,091h,01ch,000h	; a82d  ..s.`.C.4.0. ...
	defb 000h,0fbh,002h,02ch,0a8h,081h,073h,081h,060h,081h,043h,081h,034h,081h,030h,081h	; a83d  ...,..s.`.C.4.0.
	defb 020h,081h,01ch,000h,000h,071h,073h,071h,060h,071h,043h,071h,034h,071h,030h,071h	; a84d   ....qsq`qCq4q0q
	defb 020h,071h,01ch,000h,000h,061h,073h,061h,060h,061h,023h,061h,034h,051h,030h,051h	; a85d   q...asa`a#a4Q0Q
	defb 020h,051h,01ch,000h,000h,041h,073h,041h,060h,041h,023h,041h,034h,031h,030h,031h	; a86d   Q...AsA`A#A4101
	defb 020h,031h,01ch,000h,000h,0fbh,002h,072h,0a8h,0ffh,0feh,002h,0e2h,001h,0a0h,0b9h	; a87d   1.....r........
	defb 0b0h,0b0h,0b0h,0a1h,0a0h,09ah,0a0h,098h,090h,090h,090h,08eh,000h,000h,0fbh,002h	; a88d  ................
	defb 08bh,0a8h,0a0h,0b9h,0a0h,0b0h,0a0h,0a1h,090h,09ah,090h,098h,090h,090h,080h,08eh	; a89d  ................
	defb 000h,000h,080h,0b9h,080h,0b0h,080h,0a1h,070h,09ah,070h,098h,060h,090h,060h,08eh	; a8ad  ........p.p.`.`.
	defb 000h,000h,060h,0b9h,060h,0b0h,060h,0c1h,030h,0bah,030h,0b8h,030h,0b0h,030h,0aeh	; a8bd  ..`.`.`.0.0.0.0.
	defb 000h,000h,050h,0b9h,050h,0b0h,050h,0a1h,040h,09ah,040h,098h,040h,090h,030h,08eh	; a8cd  ..P.P.P.@.@.@.0.
	defb 000h,000h,0fbh,002h,0cfh,0a8h,0ffh,0feh,002h,0e2h,001h,0a3h,000h,0a5h,070h,0e1h	; a8dd  ..............p.
	defb 002h,0e4h,018h,00ah,0e4h,009h,00ah,0e4h,007h,00ah,0e2h,001h,0a6h,000h,0a3h,040h	; a8ed  ...............@
	defb 0a5h,080h,0e1h,002h,0e4h,00eh,00ah,0e3h,004h,0e4h,01fh,090h,026h,090h,025h,090h	; a8fd  ............&.%.
	defb 024h,090h,023h,090h,022h,090h,021h,090h,020h,090h,01fh,090h,01eh,0e3h,003h,040h	; a90d  $.#.".!. ......@
	defb 026h,040h,025h,040h,024h,040h,023h,040h,022h,040h,021h,040h,020h,040h,01fh,040h	; a91d  &@%@$@#@"@!@ @.@
	defb 01eh,0ffh,0feh,002h,0e2h,001h,090h,0b8h,091h,080h,091h,000h,092h,080h,092h,000h	; a92d  ................
	defb 093h,000h,070h,0b8h,071h,080h,071h,000h,072h,080h,089h,000h,073h,000h,0e2h,002h	; a93d  ..p.q.q.r...s...
	defb 085h,0d0h,085h,060h,084h,0e0h,084h,060h,083h,0e0h,083h,0c0h,083h,0a0h,083h,080h	; a94d  ...`...`........
	defb 083h,060h,083h,040h,083h,020h,083h,000h,082h,0f0h,082h,0d0h,082h,0b0h,082h,0a0h	; a95d  .`.@. ..........
	defb 065h,0d0h,065h,060h,064h,0e0h,064h,060h,063h,0e0h,063h,0c0h,063h,0a0h,063h,080h	; a96d  e.e`d.d`c.c.c.c.
	defb 063h,060h,063h,040h,063h,020h,063h,000h,052h,0f0h,052h,0d0h,042h,0b0h,042h,0a0h	; a97d  c`c@c c.R.R.B.B.
	defb 0ffh,0feh,002h,0e3h,002h,0e4h,01dh,090h,01eh,090h,01fh,090h,020h,090h,021h,090h	; a98d  ............ .!.
	defb 022h,090h,023h,090h,024h,080h,025h,080h,026h,080h,027h,080h,028h,080h,029h,080h	; a99d  ".#.$.%.&.'.(.).
	defb 02ah,080h,02bh,080h,02ch,080h,02dh,080h,02eh,070h,02fh,070h,030h,070h,031h,070h	; a9ad  *.+.,.-..p/p0p1p
	defb 032h,070h,033h,060h,034h,060h,035h,060h,036h,060h,037h,060h,038h,060h,039h,060h	; a9bd  2p3`4`5`6`7`8`9`
	defb 03ah,060h,03bh,060h,03ch,050h,03dh,050h,03eh,050h,03fh,0ffh,0feh,002h,0e2h,002h	; a9cd  :`.`<P=P>P?.....
	defb 092h,0a0h,092h,0b0h,092h,0d0h,092h,0f0h,093h,000h,093h,020h,093h,040h,093h,060h	; a9dd  ........... .@.`
	defb 093h,080h,093h,0a0h,093h,0c0h,093h,0e0h,094h,060h,094h,0e0h,095h,060h,095h,0d0h	; a9ed  .........`...`..
	defb 062h,0a0h,062h,0b0h,062h,0d0h,062h,0f0h,063h,000h,063h,020h,063h,040h,063h,060h	; a9fd  b.b.b.b.c.c c@c`
	defb 063h,080h,063h,0a0h,063h,0c0h,063h,0e0h,064h,060h,064h,0e0h,065h,060h,065h,0d0h	; aa0d  c.c.c.c.d`d.e`e.
	defb 0ffh,0ffh,0feh,002h,0e2h,002h,041h,039h,051h,03ah,061h,03bh,071h,03ch,071h,03dh	; aa1d  ......A9Q:a.q<q=
	defb 081h,03eh,081h,03fh,0e2h,003h,091h,040h,091h,046h,0a1h,050h,0a1h,050h,0b1h,060h	; aa2d  .>.?...@.F.P.P.`
	defb 0a1h,080h,091h,081h,091h,080h,081h,081h,081h,080h,071h,081h,071h,080h,061h,080h	; aa3d  ..........q.q.a.
	defb 061h,080h,051h,080h,0e2h,00ah,031h,080h,0ffh,0feh,002h,0eeh,004h,0e2h,002h,000h	; aa4d  a.Q...1.........
	defb 000h,021h,039h,021h,03ah,031h,03bh,041h,03ch,051h,03dh,061h,03eh,071h,03fh,0e2h	; aa5d  .!9!:1.A<Q=a>q?.
	defb 003h,081h,040h,091h,046h,0a1h,050h,0b1h,060h,0b1h,070h,0b1h,080h,0a1h,081h,091h	; aa6d  ..@.F.P.`.p.....
	defb 080h,081h,081h,071h,080h,061h,081h,051h,080h,041h,080h,031h,080h,021h,080h,0e2h	; aa7d  ...q.a.Q.A.1.!..
	defb 00ah,021h,080h,0ffh,0feh,002h,0e3h,001h,0e4h,019h,090h,029h,0e4h,018h,080h,030h	; aa8d  .!.........)...0
	defb 0e4h,017h,090h,02dh,0e4h,016h,0a0h,02bh,0e4h,015h,090h,02dh,0e4h,014h,090h,02ch	; aa9d  ...-...+...-...,
	defb 0e4h,013h,090h,02fh,0e4h,012h,090h,028h,0fbh,003h,095h,0aah,0e4h,011h,070h,029h	; aaad  .../...(......p)
	defb 0e4h,010h,080h,030h,0e4h,00fh,080h,02dh,0e4h,00eh,070h,02bh,0e4h,00dh,070h,02dh	; aabd  ...0...-..p+..p-
	defb 0e4h,00ch,070h,02ch,0e4h,00bh,070h,02fh,0e4h,00ah,060h,028h,0e4h,009h,060h,029h	; aacd  ..p,..p/..`(..`)
	defb 0e4h,008h,060h,030h,0e4h,007h,060h,02dh,0e4h,006h,060h,02bh,0e4h,005h,060h,02dh	; aadd  ..`0..`-..`+..`-
	defb 0e4h,004h,060h,02ch,0e4h,003h,040h,02fh,0e4h,002h,040h,028h,0e4h,009h,040h,029h	; aaed  ..`,..@/..@(..@)
	defb 0e4h,008h,040h,030h,0e4h,007h,040h,02dh,0e4h,006h,040h,02bh,0e4h,005h,040h,02dh	; aafd  ..@0..@-..@+..@-
	defb 0e4h,004h,030h,02ch,0e4h,003h,030h,02fh,0e4h,002h,030h,028h,0e4h,009h,030h,029h	; ab0d  ..0,..0/..0(..0)
	defb 0e4h,008h,030h,030h,0e4h,007h,030h,02dh,0e4h,006h,030h,02bh,0ffh,0feh,002h,0e2h	; ab1d  ..00..0-..0+....
	defb 001h,084h,080h,0a0h,04eh,0a0h,058h,0a0h,054h,0a0h,052h,090h,057h,090h,05ah,090h	; ab2d  ....N.X.T.R.W.Z.
	defb 056h,090h,04eh,090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h,056h,0fbh	; ab3d  V.N.X.T.R.W.Z.V.
	defb 002h,03eh,0abh,090h,04eh,090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h	; ab4d  .>..N.X.T.R.W.Z.
	defb 056h,070h,04eh,070h,058h,070h,054h,060h,052h,060h,057h,060h,05ah,060h,056h,040h	; ab5d  VpNpXpT`R`W`Z`V@
	defb 04eh,040h,058h,040h,054h,040h,052h,040h,057h,040h,05ah,040h,056h,020h,04eh,020h	; ab6d  N@X@T@R@W@Z@V N
	defb 058h,020h,054h,020h,052h,020h,057h,020h,05ah,020h,056h,0ffh,0feh,002h,0f9h,099h	; ab7d  X T R W Z V.....
	defb 0abh,0ffh,0feh,002h,0eeh,003h,0e0h,001h,0f9h,099h,0abh,0ffh,0e2h,001h,0a1h,003h	; ab8d  ................
	defb 0a1h,002h,0a1h,002h,0a1h,003h,0a1h,002h,0a1h,001h,091h,001h,091h,001h,091h,001h	; ab9d  ................
	defb 091h,000h,091h,002h,091h,001h,081h,000h,081h,002h,081h,000h,081h,001h,081h,000h	; abad  ................
	defb 081h,001h,071h,001h,071h,001h,071h,000h,071h,001h,071h,001h,071h,000h,061h,000h	; abbd  ..q.q.q.q.q.q.a.
	defb 060h,0feh,061h,001h,061h,000h,061h,002h,060h,0feh,051h,001h,051h,001h,051h,000h	; abcd  `.a.a.a.`.Q.Q.Q.
	defb 050h,0feh,051h,000h,051h,000h,0fah,0ffh,0feh,002h,0f9h,0f5h,0abh,0ffh,0feh,002h	; abdd  P.Q.Q...........
	defb 0eeh,002h,0e0h,001h,0f9h,0f5h,0abh,0ffh,0e2h,002h,090h,081h,090h,081h,090h,080h	; abed  ................
	defb 080h,081h,080h,080h,080h,081h,070h,080h,070h,081h,070h,080h,060h,081h,060h,080h	; abfd  ......p.p.p.`.`.
	defb 060h,080h,050h,080h,050h,080h,050h,080h,050h,07fh,050h,080h,050h,080h,050h,080h	; ac0d  `.P.P.P.P.P.P.P.
	defb 040h,07fh,040h,080h,040h,07fh,040h,080h,040h,07fh,040h,080h,040h,080h,0fah,0ffh	; ac1d  @.@.@.@.@.@.@...
	defb 0ffh,082h,0ach,099h,0ach,0a0h,0ach,0b7h,0ach,0cah,0ach,0dbh,0ach,0f2h,0ach,005h	; ac2d  ................
	defb 0adh,016h,0adh,027h,0adh,038h,0adh,005h,0adh,016h,0adh,027h,0adh,038h,0adh,049h	; ac3d  ...'.8.....'.8.I
	defb 0adh,050h,0adh,057h,0adh,06ch,0adh,07ah,0adh,081h,0adh,088h,0adh,08fh,0adh,096h	; ac4d  .P.W.l.z........
	defb 0adh,09dh,0adh,05eh,0adh,065h,0adh,073h,0adh,0a4h,0adh,0abh,0adh,0b2h,0adh,0b9h	; ac5d  ...^.e.s........
	defb 0adh,0c0h,0adh,0c7h,0adh,0ceh,0adh,0d5h,0adh,0dch,0adh,0e3h,0adh,0eah,0adh,0f1h	; ac6d  ................
	defb 0adh,0f8h,0adh,0ffh,0adh,0ffh,0c0h,0feh,098h,0a5h,098h,0a5h,098h,0a5h,098h,0a5h	; ac7d  ................
	defb 098h,0a5h,098h,0a5h,098h,0a5h,098h,0a5h,098h,0a5h,098h,0a5h,030h,000h,0feh,099h	; ac8d  ............0...
	defb 0a5h,0a7h,0a5h,0ffh,0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,00fh,0b1h	; ac9d  .....@..........
	defb 0dbh,0b1h,0e5h,0b2h,005h,0b4h,0cbh,0b4h,09ch,0b5h,0cfh,0c0h,040h,000h,0b0h,001h	; acad  ............@...
	defb 0b0h,002h,0b0h,09ah,0b0h,005h,0b1h,0bah,0b1h,04dh,0b2h,0cdh,0b2h,08fh,0c0h,040h	; acbd  .........M.....@
	defb 000h,0b0h,001h,0b0h,0b4h,0b6h,053h,0b3h,0f1h,0b8h,088h,0b7h,06eh,0bah,0ffh,0c0h	; accd  ......S.....n...
	defb 040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,005h,0b1h,008h,0b2h,019h,0b3h,001h	; acdd  @...............
	defb 0b4h,06fh,0b4h,091h,0b5h,0ffh,000h,040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h	; aced  .o.....@........
	defb 046h,0b1h,08ch,0b2h,0cfh,0b2h,005h,0b3h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,07bh	; acfd  F.........@....{
	defb 0b1h,0f2h,0b2h,029h,0b4h,04dh,0b5h,062h,0b7h,08fh,0c0h,040h,000h,0b0h,001h,0b0h	; ad0d  ...).M.b...@....
	defb 045h,0b2h,0b8h,0b4h,0c4h,0b6h,067h,0b8h,0c0h,0b9h,08fh,0c0h,040h,000h,0b0h,001h	; ad1d  E.....g.....@...
	defb 0b0h,0fah,0b0h,0ech,0b1h,002h,0b3h,03ch,0b4h,023h,0b5h,08fh,0c0h,040h,000h,0b0h	; ad2d  .......<.#...@..
	defb 001h,0b0h,0aeh,0b0h,05eh,0b1h,08eh,0b2h,0b8h,0b3h,075h,0b6h,060h,000h,010h,0a8h	; ad3d  ....^.....u.`...
	defb 0a5h,0ddh,0a5h,060h,000h,010h,00eh,0a6h,014h,0a6h,060h,000h,010h,056h,0a6h,08dh	; ad4d  ...`......`..V..
	defb 0a6h,060h,000h,002h,0c2h,0a6h,0cfh,0a6h,060h,000h,002h,0c2h,0a6h,0cfh,0a6h,060h	; ad5d  .`......`......`
	defb 000h,010h,0deh,0a6h,037h,0a7h,0c0h,000h,001h,06ah,0a7h,06bh,0a7h,060h,000h,030h	; ad6d  ....7....j.k.`.0
	defb 06ch,0a7h,0d3h,0a7h,060h,000h,030h,06ch,0a7h,0d3h,0a7h,060h,000h,001h,028h,0a8h	; ad7d  l...`.0l...`..(.
	defb 087h,0a8h,060h,000h,020h,0e4h,0a8h,02fh,0a9h,060h,000h,020h,08eh,0a9h,0d9h,0a9h	; ad8d  ..`. ../.`. ....
	defb 060h,000h,008h,01fh,0aah,056h,0aah,060h,000h,028h,091h,0aah,02ah,0abh,060h,000h	; ad9d  `....V.`.(..*.`.
	defb 030h,089h,0abh,08fh,0abh,060h,000h,030h,0e5h,0abh,0ebh,0abh,030h,000h,001h,02dh	; adad  0....`.0....0..-
	defb 0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh	; adbd  .-.0..-.-.0..-.-
	defb 0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h	; adcd  .0..-.-.0..-.-.0
	defb 000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h	; addd  ..-.-.0..-.-.0..
	defb 02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach	; aded  -.-.0..-.-.0..-.
	defb 02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,034h,0ach,034h,0ach	; adfd  -.0..-.-.0..4.4.
	defb 0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0f7h,07fh,0f7h,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0f7h	; ae0d  ................
	defb 0ffh,07dh,0ffh,0ffh,0ffh,0afh,0bfh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0fdh,0ffh,07fh	; ae1d  .}..............
	defb 0ffh,0fdh,07fh,07fh,0ffh,0fbh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0bfh,0feh	; ae2d  ................
	defb 0bfh,0bfh,0ffh,0ffh,0ffh,0d9h,0ffh,0fdh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0bfh,0efh	; ae3d  ................
	defb 0efh,0efh,03fh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0ffh,07dh,0ffh,0ffh,0f7h,0ffh,0bfh	; ae4d  ..?.......}.....
	defb 0fdh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh	; ae5d  ................
	defb 0ffh,0fdh,07fh,0ffh,0ffh,0ffh,0ffh,0cfh,0efh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae6d  ................
	defb 0ffh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0dfh,0feh	; ae7d  ................
	defb 0ddh,0ffh,07eh,0ffh,0ffh,0efh,05fh,0ffh,0f7h,0dfh,07fh,0ffh,0ffh,0feh,0ffh,0f7h	; ae8d  ..~..._.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dbh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh	; ae9d  ................
	defb 0efh,0dfh,03fh,0ffh,0ffh,0f7h,0f7h,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0f9h,0beh,0feh	; aead  ..?.............
	defb 0dfh,0fdh,0ffh,0ffh,0ffh,0feh,0fdh,0ffh,0deh,0fbh,0ffh,0ffh,0ffh,0fbh,0fbh,07fh	; aebd  ................
	defb 0f7h,0fdh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,07bh,07fh,0feh,0ffh,0ffh,0f7h,0ffh,0ffh	; aecd  ........{.......
	defb 07fh,0efh,0ffh,0ffh,0ffh,0feh,0efh,0feh,0ffh,0ffh,0fdh,0ffh,0ffh,06fh,0f3h,0ffh	; aedd  .............o..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,05fh,0fdh,0ffh,0ffh,0ffh,0ffh,0bbh,0feh,0dfh	; aeed  ......._........
	defb 0ffh,0efh,0ffh,036h,0efh,080h,062h,000h,030h,028h,062h,0ffh,0fdh,002h,0c0h,002h	; aefd  ...6..b.0(b.....
	defb 005h,092h,002h,0ffh,0dfh,024h,000h,014h,080h,020h,024h,0ffh,03fh,055h,009h,050h	; af0d  .....$... $.?U.P
	defb 002h,04ah,008h,0ffh,07fh,040h,081h,010h,000h,086h,028h,0bdh,0fdh,000h,010h,034h	; af1d  .J...@....(....4
	defb 080h,010h,008h,0ffh,0ffh,040h,006h,071h,000h,019h,014h,0ffh,07fh,042h,000h,020h	; af2d  .....@.q.....B.
	defb 000h,000h,012h,0fdh,0bbh,082h,008h,001h,010h,008h,009h,0ffh,0f7h,020h,089h,000h	; af3d  ............. ..
	defb 002h,088h,02ah,0ffh,0fbh,040h,002h,001h,005h,040h,032h,07fh,0ffh,000h,000h,000h	; af4d  ..*..@...@2.....
	defb 010h,046h,000h,0ffh,0ffh,008h,000h,0beh,015h,01ch,021h,0f7h,07eh,000h,008h,006h	; af5d  .F........!.~...
	defb 010h,000h,00ch,0bfh,07fh,002h,000h,08ah,048h,002h,014h,09fh,0efh,046h,090h,020h	; af6d  ........H....F.
	defb 000h,000h,040h,0bfh,0b6h,000h,081h,024h,004h,008h,002h,07fh,0bdh,008h,00ch,011h	; af7d  ..@....$........
	defb 00ch,042h,006h,0bfh,0ffh,018h,008h,0a0h,014h,00dh,000h,0ffh,0ffh,000h,008h,042h	; af8d  .B.............B
	defb 020h,022h,060h,0feh,07fh,008h,044h,004h,020h,05dh,021h,0fdh,0bfh,010h,000h,002h	; af9d   "`...D. ]!.....
	defb 000h,048h,031h,0ffh,0b7h,000h,001h,000h,084h,03eh,024h,0ffh,0dfh,000h,002h,040h	; afad  .H1......>$....@
	defb 080h,024h,000h,0ffh,03fh,000h,040h,0d8h,08ah,000h,003h,0bfh,07ah,000h,004h,000h	; afbd  .$..?.@.....z...
	defb 000h,080h,042h,0ffh,0ffh,001h,002h,020h,079h,030h,002h,0ffh,07fh,000h,001h,040h	; afcd  ..B.... y0.....@
	defb 040h,0a4h,000h,0ffh,0ffh,090h,00ch,008h,0a0h,050h,030h,03fh,0bfh,001h,084h,020h	; afdd  @........P0?...
	defb 006h,000h,020h,0dfh,0f7h,023h,041h,005h,092h,089h,050h,0ffh,07fh,002h,000h,050h	; afed  .. ..#A...P....P
	defb 001h,021h,004h	; affd
