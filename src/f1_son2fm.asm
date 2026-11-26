; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - son2fm (se ejecuta en 0x9000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x92ce  (718 bytes)
; ======================================================================


L_9000:
	jp L_9026		;9000
L_9003:
	jp L_9017		;9003
L_9006:
	call L_912C		;9006
	call L_900F		;9009
	jp L_934E		;900c
L_900F:
	ld hl,0c0a6h		;900f
	ld a,(hl)			;9012
	and a			;9013
	ret z			;9014
	dec (hl)			;9015
	ret			;9016
L_9017:
	cp 001h		;9017
	jp nz,L_9113		;9019
	ld a,002h		;901c
	ld (0c0a6h),a		;901e
	ld a,001h		;9021
	jp L_9113		;9023
L_9026:
	ld a,0bfh		;9026
	ld (0becbh),a		;9028
	ld e,a			;902b
	ld a,007h		;902c
	call 08028h		;902e   ; -> carg2 escribe_psg
	ld a,(0c062h)		;9031
	cp 001h		;9034
	jr z,L_905C		;9036
	cp 002h		;9038
	jr z,L_904F		;903a
	cp 003h		;903c
	jr nz,L_905C		;903e
	ld a,(0befah)		;9040
	ld h,040h		;9043
	call 00024h		;9045   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,010h		;9048
	ld (07ff6h),a		;904a
	jr L_905C		;904d
L_904F:
	ld a,(0befah)		;904f
	ld h,040h		;9052
	call 00024h		;9054   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,011h		;9057
	ld (07ff6h),a		;9059
L_905C:
	call L_9105		;905c
	call L_9071		;905f
	call L_907F		;9062
	call L_90CE		;9065
	ld a,(0f342h)		;9068
	ld h,040h		;906b
	call 00024h		;906d   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;9070
L_9071:
	ld a,00eh		;9071
	ld e,020h		;9073
	call L_90FA		;9075
	ld a,00fh		;9078
	ld e,000h		;907a
	jp L_90FA		;907c
L_907F:
	ld a,020h		;907f
	ld e,000h		;9081
	call L_90FA		;9083
	ld b,010h		;9086
L_9088:
	djnz L_9088		;9088
	ld a,021h		;908a
	call L_90FA		;908c
	ld b,010h		;908f
L_9091:
	djnz L_9091		;9091
	ld a,022h		;9093
	call L_90FA		;9095
	ld b,010h		;9098
L_909A:
	djnz L_909A		;909a
	ld a,023h		;909c
	call L_90FA		;909e
	ld b,010h		;90a1
L_90A3:
	djnz L_90A3		;90a3
	ld a,024h		;90a5
	call L_90FA		;90a7
	ld b,010h		;90aa
L_90AC:
	djnz L_90AC		;90ac
	ld a,025h		;90ae
	call L_90FA		;90b0
	ld b,010h		;90b3
L_90B5:
	djnz L_90B5		;90b5
	ld a,026h		;90b7
	call L_90FA		;90b9
	ld b,010h		;90bc
L_90BE:
	djnz L_90BE		;90be
	ld a,027h		;90c0
	call L_90FA		;90c2
	ld b,010h		;90c5
L_90C7:
	djnz L_90C7		;90c7
	ld a,028h		;90c9
	jp L_90FA		;90cb
L_90CE:
	ld a,030h		;90ce
	ld e,0bfh		;90d0
	call L_90FA		;90d2
	ld a,031h		;90d5
	call L_90FA		;90d7
	ld a,032h		;90da
	call L_90FA		;90dc
	ld a,033h		;90df
	call L_90FA		;90e1
	ld a,034h		;90e4
	call L_90FA		;90e6
	ld a,035h		;90e9
	call L_90FA		;90eb
	ld a,036h		;90ee
	call L_90FA		;90f0
	ld a,037h		;90f3
	call L_90FA		;90f5
	ld a,038h		;90f8
L_90FA:
	di			;90fa
	out (07ch),a		;90fb
	ld a,e			;90fd
	nop			;90fe
	nop			;90ff
	nop			;9100
	ei			;9101
	out (07dh),a		;9102
	ret			;9104
L_9105:
	ld hl,0bd00h		;9105
	ld de,0bd01h		;9108
	ld bc,002ffh		;910b
	ld (hl),000h		;910e
	ldir		;9110
	ret			;9112
L_9113:
	push hl			;9113
	push bc			;9114
	push af			;9115
	ld b,008h		;9116
	ld c,a			;9118
	ld hl,0c091h		;9119
L_911C:
	ld a,(hl)			;911c
	and a			;911d
	jr z,L_9127		;911e
	inc l			;9120
	djnz L_911C		;9121
	pop af			;9123
	pop bc			;9124
	pop hl			;9125
	ret			;9126
L_9127:
	ld (hl),c			;9127
	pop af			;9128
	pop bc			;9129
	pop hl			;912a
	ret			;912b
L_912C:
	ld b,008h		;912c
	ld hl,0c091h		;912e
L_9131:
	ld a,(hl)			;9131
	and a			;9132
	call nz,L_913A		;9133
	inc hl			;9136
	djnz L_9131		;9137
	ret			;9139
L_913A:
	ld (hl),000h		;913a
	push hl			;913c
	push bc			;913d
	ld (0bf00h),a		;913e
	call L_9147		;9141
	pop bc			;9144
	pop hl			;9145
	ret			;9146
L_9147:
	ld c,a			;9147
	cp 082h		;9148
	jp z,L_9308		;914a
	cp 083h		;914d
	jp z,L_930F		;914f
	cp 084h		;9152
	jp z,L_931A		;9154
	cp 080h		;9157
	jp z,L_9332		;9159
	cp 081h		;915c
	call z,L_9334		;915e
	ld hl,0beb9h		;9161
	ld (hl),c			;9164
	ld hl,0ac73h		;9165
	ld a,c			;9168
	add a,c			;9169
	ld e,a			;916a
	ld d,000h		;916b
	add hl,de			;916d
	ld e,(hl)			;916e
	inc hl			;916f
	ld d,(hl)			;9170
	ex de,hl			;9171
	ld de,0bebah		;9172
	ld bc,00017h		;9175
	ldir		;9178
	ld ix,0bebdh		;917a
	ld hl,0bebah		;917e
	bit 7,(hl)		;9181
	jr z,L_919D		;9183
	push ix		;9185
	ld ix,0bd00h		;9187
	call L_9335		;918b
	pop ix		;918e
	inc hl			;9190
	inc hl			;9191
	ld a,(hl)			;9192
	ld hl,0bd01h		;9193
	call L_92AE		;9196
	inc ix		;9199
	inc ix		;919b
L_919D:
	ld hl,0bebah		;919d
	bit 6,(hl)		;91a0
	jr z,L_91BC		;91a2
	push ix		;91a4
	ld ix,0bd2ch		;91a6
	call L_9335		;91aa
	pop ix		;91ad
	inc hl			;91af
	inc hl			;91b0
	ld a,(hl)			;91b1
	ld hl,0bd2dh		;91b2
	call L_92AE		;91b5
	inc ix		;91b8
	inc ix		;91ba
L_91BC:
	ld hl,0bebah		;91bc
	bit 5,(hl)		;91bf
	jr z,L_91DB		;91c1
	push ix		;91c3
	ld ix,0bd58h		;91c5
	call L_9335		;91c9
	pop ix		;91cc
	inc hl			;91ce
	inc hl			;91cf
	ld a,(hl)			;91d0
	ld hl,0bd59h		;91d1
	call L_92AE		;91d4
	inc ix		;91d7
	inc ix		;91d9
L_91DB:
	ld hl,0bebah		;91db
	bit 4,(hl)		;91de
	jr z,L_91FA		;91e0
	push ix		;91e2
	ld ix,0bd84h		;91e4
	call L_9335		;91e8
	pop ix		;91eb
	inc hl			;91ed
	inc hl			;91ee
	ld a,(hl)			;91ef
	ld hl,0bd85h		;91f0
	call L_92AE		;91f3
	inc ix		;91f6
	inc ix		;91f8
L_91FA:
	ld hl,0bebah		;91fa
	bit 3,(hl)		;91fd
	jr z,L_9219		;91ff
	push ix		;9201
	ld ix,0bdb0h		;9203
	call L_9335		;9207
	pop ix		;920a
	inc hl			;920c
	inc hl			;920d
	ld a,(hl)			;920e
	ld hl,0bdb1h		;920f
	call L_92AE		;9212
	inc ix		;9215
	inc ix		;9217
L_9219:
	ld hl,0bebah		;9219
	bit 2,(hl)		;921c
	jr z,L_9238		;921e
	push ix		;9220
	ld ix,0bddch		;9222
	call L_9335		;9226
	pop ix		;9229
	inc hl			;922b
	inc hl			;922c
	ld a,(hl)			;922d
	ld hl,0bdddh		;922e
	call L_92AE		;9231
	inc ix		;9234
	inc ix		;9236
L_9238:
	ld hl,0bebah		;9238
	bit 1,(hl)		;923b
	jr z,L_9257		;923d
	push ix		;923f
	ld ix,0be08h		;9241
	call L_9335		;9245
	pop ix		;9248
	inc hl			;924a
	inc hl			;924b
	ld a,(hl)			;924c
	ld hl,0be09h		;924d
	call L_92AE		;9250
	inc ix		;9253
	inc ix		;9255
L_9257:
	ld hl,0bebah		;9257
	bit 0,(hl)		;925a
	jr z,L_9276		;925c
	push ix		;925e
	ld ix,0be34h		;9260
	call L_9335		;9264
	pop ix		;9267
	inc hl			;9269
	inc hl			;926a
	ld a,(hl)			;926b
	ld hl,0be35h		;926c
	call L_92AE		;926f
	inc ix		;9272
	inc ix		;9274
L_9276:
	ld hl,0bebbh		;9276
	bit 7,(hl)		;9279
	jr z,L_9294		;927b
	push ix		;927d
	ld ix,0be60h		;927f
	call L_9335		;9283
	pop ix		;9286
	inc hl			;9288
	ld a,(hl)			;9289
	ld hl,0be61h		;928a
	call L_92AE		;928d
	inc ix		;9290
	inc ix		;9292
L_9294:
	ld hl,0bebbh		;9294
	bit 6,(hl)		;9297
	ret z			;9299
	push ix		;929a
	ld ix,0be8ch		;929c
	call L_9335		;92a0
	pop ix		;92a3
	inc hl			;92a5
	ld a,(hl)			;92a6
	ld hl,0be8dh		;92a7
	call L_92AE		;92aa
	ret			;92ad
L_92AE:
	ld b,(hl)			;92ae
	cp b			;92af
	ret c			;92b0
	ex de,hl			;92b1
	ld (de),a			;92b2
	dec de			;92b3
	ld hl,0beb9h		;92b4
	ld a,(hl)			;92b7
	ld (de),a			;92b8
	inc de			;92b9
	inc de			;92ba
	ld a,(ix+000h)		;92bb
	ld (de),a			;92be
	inc de			;92bf
	ld a,(ix+001h)		;92c0
	ld (de),a			;92c3
	inc de			;92c4
	ld hl,092ceh		;92c5
	ld bc,00028h		;92c8
	ldir		;92cb
	ret			;92cd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x92ce..0x9308  (58 bytes)
DATA_92CE:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,021h,0b8h,0beh,0cbh,0e6h,0cbh,086h	; 92ee  .........!......
	defb 021h,0c8h,0beh,036h,000h,023h,036h,009h,0fbh,0c9h	; 92fe  !..6.#6...

; ======================================================================
; CODIGO 0x9308..0x94d3  (459 bytes)
; ======================================================================


L_9308:
	ld hl,0beb8h		;9308
	res 0,(hl)		;930b
	jr L_9329		;930d
L_930F:
	ld hl,0bec6h		;930f
	ld (hl),025h		;9312
	inc hl			;9314
	ld (hl),00ah		;9315
	jp L_9322		;9317
L_931A:
	ld hl,0bec6h		;931a
	ld (hl),025h		;931d
	inc hl			;931f
	ld (hl),00ah		;9320
L_9322:
	ld hl,0beb8h		;9322
	set 0,(hl)		;9325
	res 4,(hl)		;9327
L_9329:
	ld hl,0bec8h		;9329
	xor a			;932c
	ld (hl),a			;932d
	inc hl			;932e
	ld (hl),a			;932f
	ei			;9330
	ret			;9331
L_9332:
	ei			;9332
	ret			;9333
L_9334:
	ret			;9334
L_9335:
	ld (ix+01ah),000h		;9335
	ld (ix+01bh),000h		;9339
	ld (ix+01ch),000h		;933d
	ld (ix+01dh),000h		;9341
	ld (ix+01eh),000h		;9345
	ld (ix+026h),000h		;9349
	ret			;934d
L_934E:
	ld a,(0becbh)		;934e
	call L_9D19		;9351
	ld a,(0beb8h)		;9354
	bit 0,a		;9357
	call nz,L_9817		;9359
	ld a,001h		;935c
	ld (0becch),a		;935e
	ld ix,0bd00h		;9361
	call L_93EE		;9365
	ld a,002h		;9368
	ld (0becch),a		;936a
	ld ix,0bd2ch		;936d
	call L_93EE		;9371
	ld a,003h		;9374
	ld (0becch),a		;9376
	ld ix,0bd58h		;9379
	call L_93EE		;937d
	ld a,004h		;9380
	ld (0becch),a		;9382
	ld ix,0bd84h		;9385
	ld a,(ix+000h)		;9389
	or a			;938c
	push af			;938d
	call nz,L_941A		;938e
	pop af			;9391
	call z,L_A26F		;9392
	call L_93F5		;9395
	ld a,005h		;9398
	ld (0becch),a		;939a
	ld ix,0bdb0h		;939d
	call L_93EE		;93a1
	ld a,006h		;93a4
	ld (0becch),a		;93a6
	ld ix,0bddch		;93a9
	call L_93EE		;93ad
	ld a,007h		;93b0
	ld (0becch),a		;93b2
	ld ix,0be08h		;93b5
	call L_93EE		;93b9
	ld a,008h		;93bc
	ld (0becch),a		;93be
	ld ix,0be34h		;93c1
	call L_93EE		;93c5
	ld a,009h		;93c8
	ld (0becch),a		;93ca
	ld ix,0be60h		;93cd
	call L_93EE		;93d1
	ld a,00ah		;93d4
	ld (0becch),a		;93d6
	ld ix,0be8ch		;93d9
	call L_93E4		;93dd
	call L_9C5C		;93e0
	ret			;93e3
L_93E4:
	ld a,(ix+000h)		;93e4
	or a			;93e7
	call nz,L_93FE		;93e8
	jp L_93F5		;93eb
L_93EE:
	ld a,(ix+000h)		;93ee
	or a			;93f1
	call nz,L_941A		;93f2
L_93F5:
	ld a,(0beb8h)		;93f5
	bit 0,a		;93f8
	call nz,L_9817		;93fa
	ret			;93fd
L_93FE:
	dec (ix+004h)		;93fe
	ret nz			;9401
	ld l,(ix+002h)		;9402
	ld h,(ix+003h)		;9405
L_9408:
	ld a,(hl)			;9408
	cp 0ffh		;9409
	jp z,L_989D		;940b
	cp 0d0h		;940e
	jp c,L_9623		;9410
	call L_98DD		;9413
	inc hl			;9416
	jp L_9408		;9417
L_941A:
	dec (ix+004h)		;941a
	jp nz,L_9757		;941d
	ld l,(ix+002h)		;9420
	ld h,(ix+003h)		;9423
	set 2,(ix+00fh)		;9426
L_942A:
	ld a,(hl)			;942a
	cp 0ffh		;942b
	jp z,L_989D		;942d
	cp 0d0h		;9430
	jr c,L_943B		;9432
	call L_98DD		;9434
	inc hl			;9437
	jp L_942A		;9438
L_943B:
	bit 0,(ix+01fh)		;943b
	call nz,L_9451		;943f
	bit 1,(ix+01fh)		;9442
	call nz,L_94F8		;9446
	bit 2,(ix+01fh)		;9449
	call nz,L_9598		;944d
	ret			;9450
L_9451:
	ld a,(hl)			;9451
	and 00fh		;9452
	ld b,a			;9454
	ld a,(ix+014h)		;9455
	jr z,L_945E		;9458
	ld e,a			;945a
L_945B:
	add a,e			;945b
	djnz L_945B		;945c
L_945E:
	ld (ix+004h),a		;945e
	ld a,(hl)			;9461
	and 0f0h		;9462
	rrca			;9464
	rrca			;9465
	rrca			;9466
	rrca			;9467
	call L_980F		;9468
	bit 7,(ix+01fh)		;946b
	ret nz			;946f
	cp 00ch		;9470
	jr nc,L_94CA		;9472
	ld c,a			;9474
	ld a,(0becch)		;9475
	cp 004h		;9478
	ld a,c			;947a
	ld hl,094ebh		;947b
	jr c,L_949E		;947e
	cp 007h		;9480
	ld a,(ix+009h)		;9482
	jr c,L_948B		;9485
	set 7,a		;9487
	jr L_948D		;9489
L_948B:
	res 7,a		;948b
L_948D:
	ld (ix+009h),a		;948d
	ld hl,094d3h		;9490
	ld a,c			;9493
	add a,a			;9494
	ld e,a			;9495
	ld d,000h		;9496
	add hl,de			;9498
	ld l,(hl)			;9499
	inc hl			;949a
	ld h,(hl)			;949b
	jr L_94AF		;949c
L_949E:
	ld e,a			;949e
	ld d,000h		;949f
	add hl,de			;94a1
	ld l,(hl)			;94a2
	ld h,000h		;94a3
	ld a,(ix+009h)		;94a5
	or a			;94a8
	jr z,L_94AF		;94a9
	ld b,a			;94ab
L_94AC:
	add hl,hl			;94ac
	djnz L_94AC		;94ad
L_94AF:
	ld (ix+010h),l		;94af
	ld (ix+011h),h		;94b2
	ld e,(ix+015h)		;94b5
	ld a,(0beb8h)		;94b8
	bit 0,a		;94bb
	call nz,L_9873		;94bd
	ld (ix+012h),e		;94c0
	ld (ix+00dh),002h		;94c3
	jp L_96EB		;94c7
L_94CA:
	ld (ix+00ch),00fh		;94ca
	ld (ix+00dh),000h		;94ce
	ret			;94d2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x94d3..0x94f8  (37 bytes)
DATA_94D3:
	defb 057h,001h,06bh,001h,081h,001h,098h,001h,0b0h,001h,0cah,001h,0e5h,001h,001h,001h	; 94d3  W.k.............
	defb 010h,001h,020h,001h,031h,001h,043h,001h,06ah,064h,05eh,059h,054h,04fh,04ah,046h	; 94e3  .. .1.C.jd^YTOJF
	defb 042h,03fh,03bh,038h,035h	; 94f3

; ======================================================================
; CODIGO 0x94f8..0x98f2  (1018 bytes)
; ======================================================================


L_94F8:
	ld a,(0becch)		;94f8
	cp 004h		;94fb
	jr nc,L_952D		;94fd
	ld a,(ix+00dh)		;94ff
	and 003h		;9502
	jp z,L_9589		;9504
	cp 001h		;9507
	jr z,L_9560		;9509
	ld a,(hl)			;950b
	bit 6,(ix+00eh)		;950c
	jr nz,L_954C		;9510
	bit 5,(ix+00eh)		;9512
	jr nz,L_9551		;9516
	and 0f0h		;9518
	ld b,a			;951a
	xor (hl)			;951b
	ld d,a			;951c
	inc hl			;951d
	ld a,(hl)			;951e
	ld (ix+010h),a		;951f
	ld (ix+011h),d		;9522
	ld a,b			;9525
	rrca			;9526
	rrca			;9527
	rrca			;9528
	rrca			;9529
	ld b,a			;952a
	jr L_9564		;952b
L_952D:
	ld a,(hl)			;952d
	and 0f0h		;952e
	ld b,a			;9530
	xor (hl)			;9531
	ld d,a			;9532
	inc hl			;9533
	ld a,(hl)			;9534
	ld (ix+010h),a		;9535
	ld a,d			;9538
	bit 0,a		;9539
	jr nz,L_953F		;953b
	set 0,a		;953d
L_953F:
	ld (ix+009h),a		;953f
	ld a,b			;9542
	cpl			;9543
	rrca			;9544
	rrca			;9545
	rrca			;9546
	rrca			;9547
	dec a			;9548
	ld b,a			;9549
	jr L_9564		;954a
L_954C:
	ld (ix+010h),a		;954c
	jr L_9578		;954f
L_9551:
	and 0f0h		;9551
	rrca			;9553
	rrca			;9554
	rrca			;9555
	rrca			;9556
	ld b,a			;9557
	ld a,(hl)			;9558
	and 00fh		;9559
	ld (ix+011h),a		;955b
	jr L_9564		;955e
L_9560:
	ld a,(hl)			;9560
	and 00fh		;9561
	ld b,a			;9563
L_9564:
	ld a,(0becch)		;9564
	cp 004h		;9567
	jr nc,L_9575		;9569
	bit 2,(ix+00dh)		;956b
	jr z,L_9573		;956f
	ld b,010h		;9571
L_9573:
	inc b			;9573
	inc b			;9574
L_9575:
	ld (ix+012h),b		;9575
L_9578:
	ld e,(ix+012h)		;9578
	ld a,(0beb8h)		;957b
	bit 0,a		;957e
	call nz,L_9873		;9580
	ld (ix+012h),e		;9583
	call L_96EB		;9586
L_9589:
	bit 7,(ix+01fh)		;9589
	ret nz			;958d
	call L_980F		;958e
	ld a,(ix+013h)		;9591
	ld (ix+004h),a		;9594
	ret			;9597
L_9598:
	set 7,(ix+01fh)		;9598
	call L_9451		;959c
	ld b,a			;959f
	call L_95CF		;95a0
	ld a,b			;95a3
	add a,a			;95a4
	ld e,a			;95a5
	ld d,000h		;95a6
	add hl,de			;95a8
	ld e,(hl)			;95a9
	inc hl			;95aa
	ld d,(hl)			;95ab
	ex de,hl			;95ac
	ld a,(hl)			;95ad
L_95AE:
	set 1,(ix+01fh)		;95ae
	call L_942A		;95b2
	res 1,(ix+01fh)		;95b5
	res 7,(ix+01fh)		;95b9
	ld a,(ix+013h)		;95bd
	ld (ix+019h),a		;95c0
	inc hl			;95c3
	ld (ix+017h),l		;95c4
	ld (ix+018h),h		;95c7
	set 0,(ix+00eh)		;95ca
	ret			;95ce
L_95CF:
	bit 2,(ix+01fh)		;95cf
	jp nz,L_95E4		;95d3
	bit 3,(ix+01fh)		;95d6
	jp nz,L_95F9		;95da
	bit 4,(ix+01fh)		;95dd
	jp nz,L_960E		;95e1
L_95E4:
	ld a,(ix+02ch)		;95e4
	cp 000h		;95e7
	jp z,L_95F1		;95e9
	cp 001h		;95ec
	jp z,L_95F5		;95ee
L_95F1:
	ld hl,0a446h		;95f1
	ret			;95f4
L_95F5:
	ld hl,0a446h		;95f5
	ret			;95f8
L_95F9:
	ld a,(ix+02ch)		;95f9
	cp 000h		;95fc
	jp z,L_9606		;95fe
	cp 001h		;9601
	jp z,L_960A		;9603
L_9606:
	ld hl,0a446h		;9606
	ret			;9609
L_960A:
	ld hl,0a446h		;960a
	ret			;960d
L_960E:
	ld a,(ix+02ch)		;960e
	cp 000h		;9611
	jp z,L_961B		;9613
	cp 001h		;9616
	jp z,L_961F		;9618
L_961B:
	ld hl,0a446h		;961b
	ret			;961e
L_961F:
	ld hl,0a446h		;961f
	ret			;9622
L_9623:
	push hl			;9623
	bit 6,(ix+00fh)		;9624
	jr z,L_9642		;9628
	ld l,(ix+022h)		;962a
	ld h,(ix+023h)		;962d
	ld e,016h		;9630
	ld b,003h		;9632
	call L_A257		;9634
	ld e,026h		;9637
	ld b,003h		;9639
	call L_A257		;963b
	res 6,(ix+00fh)		;963e
L_9642:
	bit 5,(ix+00fh)		;9642
	jr z,L_96A3		;9646
	ld a,(ix+015h)		;9648
	or a			;964b
	jr z,L_964F		;964c
	dec a			;964e
L_964F:
	ld (0befch),a		;964f
	ld hl,0befch		;9652
	ld e,036h		;9655
	call L_A246		;9657
	ld a,(ix+015h)		;965a
	or a			;965d
	jr z,L_9661		;965e
	dec a			;9660
L_9661:
	ld (0befdh),a		;9661
	inc a			;9664
	inc a			;9665
	inc a			;9666
	rlca			;9667
	rlca			;9668
	rlca			;9669
	rlca			;966a
	and 0f0h		;966b
	ld b,a			;966d
	ld a,(0befdh)		;966e
	or b			;9671
	ld (0befdh),a		;9672
	ld hl,0befdh		;9675
	ld e,037h		;9678
	call L_A246		;967a
	ld a,(ix+015h)		;967d
	rlca			;9680
	rlca			;9681
	rlca			;9682
	rlca			;9683
	and 0f0h		;9684
	ld (0befeh),a		;9686
	ld a,(ix+015h)		;9689
	inc a			;968c
	inc a			;968d
	inc a			;968e
	ld b,a			;968f
	ld a,(0befeh)		;9690
	or b			;9693
	ld (0befeh),a		;9694
	ld hl,0befeh		;9697
	ld e,038h		;969a
	call L_A246		;969c
	res 5,(ix+00fh)		;969f
L_96A3:
	pop hl			;96a3
	set 7,(ix+01fh)		;96a4
	call L_9451		;96a8
	cp 00ch		;96ab
	jr nc,L_96DF		;96ad
	ld (0bef6h),a		;96af
	ld a,(0bef8h)		;96b2
	or a			;96b5
	ld a,(0bef6h)		;96b6
	jr z,L_96C4		;96b9
	or 010h		;96bb
	ld (0bef6h),a		;96bd
	xor a			;96c0
	ld (0bef8h),a		;96c1
L_96C4:
	ld a,00eh		;96c4
	ld e,020h		;96c6
	call L_90FA		;96c8
	ld b,010h		;96cb
L_96CD:
	djnz L_96CD		;96cd
	ld a,(0bef6h)		;96cf
	or 020h		;96d2
	ld e,a			;96d4
	ld a,00eh		;96d5
	call L_90FA		;96d7
	res 7,(ix+01fh)		;96da
	ret			;96de
L_96DF:
	ld a,00eh		;96df
	ld e,000h		;96e1
	call L_90FA		;96e3
	res 7,(ix+01fh)		;96e6
	ret			;96ea
L_96EB:
	call L_9789		;96eb
	res 4,(ix+00eh)		;96ee
	xor a			;96f2
	ld (ix+01dh),a		;96f3
	ld (ix+01eh),a		;96f6
	ld a,(ix+012h)		;96f9
	bit 7,(ix+00eh)		;96fc
	jr z,L_9709		;9700
	ld e,(ix+015h)		;9702
	sub e			;9705
	call m,L_9723		;9706
L_9709:
	ld (ix+00ch),a		;9709
	xor a			;970c
	ld (ix+028h),a		;970d
	ld (ix+029h),a		;9710
	ld (ix+025h),a		;9713
	ld a,(0becch)		;9716
	cp 004h		;9719
	jp nc,L_9725		;971b
	bit 2,(ix+00dh)		;971e
	ret nz			;9722
L_9723:
	xor a			;9723
	ret			;9724
L_9725:
	ld a,(ix+024h)		;9725
	cp 000h		;9728
	jr z,L_9752		;972a
	ld b,a			;972c
	ld a,(ix+004h)		;972d
	ld e,a			;9730
L_9731:
	add a,e			;9731
	jr nc,L_9737		;9732
	inc (ix+029h)		;9734
L_9737:
	djnz L_9731		;9737
	ld (ix+028h),a		;9739
	cp 080h		;973c
	jr c,L_9743		;973e
	inc (ix+029h)		;9740
L_9743:
	ld a,(ix+029h)		;9743
	or a			;9746
	jr z,L_9752		;9747
	xor a			;9749
	ld (ix+025h),a		;974a
	set 3,(ix+00fh)		;974d
	ret			;9751
L_9752:
	res 3,(ix+00fh)		;9752
	ret			;9756
L_9757:
	bit 0,(ix+00eh)		;9757
	jp nz,L_976D		;975b
	bit 2,(ix+00eh)		;975e
	call nz,L_97A4		;9762
	bit 3,(ix+00fh)		;9765
	call nz,L_97F2		;9769
	ret			;976c
L_976D:
	dec (ix+019h)		;976d
	ret nz			;9770
	ld l,(ix+017h)		;9771
	ld h,(ix+018h)		;9774
	ld a,(hl)			;9777
	cp 0ffh		;9778
	jr z,L_9780		;977a
	call L_95AE		;977c
	ret			;977f
L_9780:
	res 0,(ix+00eh)		;9780
	ld (ix+00dh),000h		;9784
	ret			;9788
L_9789:
	ld e,(ix+010h)		;9789
	ld d,(ix+011h)		;978c
	bit 1,(ix+00eh)		;978f
	jr z,L_979D		;9793
	ld a,(ix+026h)		;9795
	add a,e			;9798
	ld e,a			;9799
	jr nc,L_979D		;979a
	inc d			;979c
L_979D:
	ld (ix+00ah),e		;979d
	ld (ix+00bh),d		;97a0
	ret			;97a3
L_97A4:
	inc (ix+01eh)		;97a4
	ld a,(ix+01eh)		;97a7
	ld b,(ix+00eh)		;97aa
	bit 4,b		;97ad
	jr nz,L_97C3		;97af
	bit 3,b		;97b1
	jr z,L_97C3		;97b3
	cp (ix+01ah)		;97b5
	ret nz			;97b8
	ld (ix+01eh),000h		;97b9
	set 4,(ix+00eh)		;97bd
	jr L_97C7		;97c1
L_97C3:
	cp (ix+01bh)		;97c3
	ret nz			;97c6
L_97C7:
	ld e,(ix+00ah)		;97c7
	ld d,(ix+00bh)		;97ca
	ld b,(ix+01ch)		;97cd
	ld a,(ix+01dh)		;97d0
	cpl			;97d3
	ld (ix+01dh),a		;97d4
	and a			;97d7
	ld a,e			;97d8
	jr nz,L_97E2		;97d9
	add a,b			;97db
	ld e,a			;97dc
	jr nc,L_97E7		;97dd
	inc d			;97df
	jr L_97E7		;97e0
L_97E2:
	sub b			;97e2
	ld e,a			;97e3
	jr nc,L_97E7		;97e4
	dec d			;97e6
L_97E7:
	ld (ix+00ah),e		;97e7
	ld (ix+00bh),d		;97ea
	ld (ix+01eh),000h		;97ed
	ret			;97f1
L_97F2:
	inc (ix+025h)		;97f2
	ld a,(ix+025h)		;97f5
	cp (ix+029h)		;97f8
	ret nz			;97fb
	set 1,(ix+00fh)		;97fc
	res 3,(ix+00fh)		;9800
	xor a			;9804
	ld (ix+025h),a		;9805
	ld (ix+028h),a		;9808
	ld (ix+029h),a		;980b
	ret			;980e
L_980F:
	inc hl			;980f
	ld (ix+002h),l		;9810
	ld (ix+003h),h		;9813
	ret			;9816
L_9817:
	ld hl,0becah		;9817
	inc (hl)			;981a
	ld a,(hl)			;981b
	cp 020h		;981c
	ret nz			;981e
	ld (hl),000h		;981f
	inc hl			;9821
	inc (hl)			;9822
	ld a,(hl)			;9823
	cp 009h		;9824
	ret nz			;9826
	ld hl,0beb8h		;9827
	res 0,(hl)		;982a
	xor a			;982c
	ld hl,0becah		;982d
	ld (hl),a			;9830
	inc hl			;9831
	ld (hl),a			;9832
	ld ix,0bd2ch		;9833
	call L_989D		;9837
	ld ix,0bd58h		;983a
	call L_989D		;983e
	ld ix,0bd84h		;9841
	call L_989D		;9845
	ld de,0002ch		;9848
	ld ix,0bd00h		;984b
	call L_989D		;984f
	ld ix,0bdb0h		;9852
	call L_989D		;9856
	add ix,de		;9859
	call L_989D		;985b
	add ix,de		;985e
	call L_989D		;9860
	add ix,de		;9863
	call L_989D		;9865
	add ix,de		;9868
	call L_989D		;986a
	add ix,de		;986d
	call L_989D		;986f
	ret			;9872
L_9873:
	ld a,(0bd00h)		;9873
	ld b,a			;9876
	ld a,(0bd2ch)		;9877
	cp b			;987a
	jr z,L_9889		;987b
	ld a,(0becch)		;987d
	cp 002h		;9880
	ret z			;9882
	cp 003h		;9883
	ret z			;9885
	cp 004h		;9886
	ret z			;9888
L_9889:
	bit 2,(ix+00dh)		;9889
	jr nz,L_989A		;988d
	ld a,(0bec9h)		;988f
	ld b,a			;9892
	ld a,e			;9893
	sub b			;9894
	ld e,000h		;9895
	ret m			;9897
	ld e,a			;9898
	ret			;9899
L_989A:
	ld e,000h		;989a
	ret			;989c
L_989D:
	xor a			;989d
	ld (ix+000h),a		;989e
	ld (ix+001h),a		;98a1
	ld (ix+005h),a		;98a4
	ld (ix+006h),a		;98a7
	ld (ix+009h),a		;98aa
	ld (ix+00ah),a		;98ad
	ld (ix+00bh),a		;98b0
	ld (ix+00ch),a		;98b3
	ld (ix+00dh),a		;98b6
	ld (ix+00eh),a		;98b9
	ld (ix+00fh),a		;98bc
	set 2,(ix+00fh)		;98bf
	ld a,(0becch)		;98c3
	cp 004h		;98c6
	ret nc			;98c8
	cp 003h		;98c9
	ld hl,0becfh		;98cb
	jr nz,L_98DA		;98ce
	res 1,(hl)		;98d0
	bit 3,(hl)		;98d2
	ret z			;98d4
	res 3,(hl)		;98d5
	set 2,(hl)		;98d7
	ret			;98d9
L_98DA:
	res 3,(hl)		;98da
	ret			;98dc
L_98DD:
	cp 0e0h		;98dd
	jp c,L_9B8D		;98df
	and 01fh		;98e2
	push hl			;98e4
	ld hl,098f2h		;98e5
	add a,a			;98e8
	ld e,a			;98e9
	ld d,000h		;98ea
	add hl,de			;98ec
	ld e,(hl)			;98ed
	inc hl			;98ee
	ld d,(hl)			;98ef
	ex de,hl			;98f0
	jp (hl)			;98f1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x98f2..0x9a89  (407 bytes)
DATA_98F2:
	defb 030h,099h,046h,099h,030h,099h,046h,099h,063h,099h,08dh,099h,0bbh,099h,0cah,099h	; 98f2  0.F.0.F.c.......
	defb 0e4h,099h,0ebh,099h,0f2h,099h,007h,09ah,00dh,09ah,013h,09ah,01ah,09ah,025h,09ah	; 9902  ..............%.
	defb 02bh,09ah,035h,09ah,050h,09ah,05fh,09ah,065h,09ah,06bh,09ah,071h,09ah,07bh,09ah	; 9912  +.5.P._.e.k.q.{.
	defb 07dh,09ah,0a0h,09ah,0abh,09ah,0b3h,09ah,0cdh,09ah,0e2h,09ah,0e5h,09ah,0e1h,0ddh	; 9922  }...............
	defb 0cbh,00eh,0beh,07eh,0e6h,003h,0ddh,077h,00dh,047h,023h,07eh,0ddh,077h,013h,078h	; 9932  ...~...w.G#~.w.x
	defb 0b7h,0c0h,02bh,0c9h,0e1h,03ah,0cch,0beh,0feh,004h,03ah,0cfh,0beh,020h,009h,0cbh	; 9942  ..+..:....:.. ..
	defb 0c7h,0cbh,08fh,032h,0cfh,0beh,018h,0d7h,0cbh,0d7h,0cbh,09fh,032h,0cfh,0beh,018h	; 9952  ...2........2...
	defb 0ceh,0e1h,023h,07eh,0e6h,01fh,047h,03ah,0cch,0beh,0feh,003h,078h,020h,00eh,032h	; 9962  ..#~..G:....x .2
	defb 0cdh,0beh,03ah,0cfh,0beh,0cbh,0c7h,0cbh,08fh,032h,0cfh,0beh,0c9h,032h,0ceh,0beh	; 9972  ..:......2...2..
	defb 03ah,0cfh,0beh,0cbh,0d7h,0cbh,09fh,032h,0cfh,0beh,0c9h,0e1h,023h,0ddh,0cbh,00dh	; 9982  :......2....#...
	defb 09eh,07eh,032h,0d0h,0beh,011h,0cfh,0beh,01ah,0cbh,0efh,012h,023h,07eh,032h,0d2h	; 9992  .~2.........#~2.
	defb 0beh,011h,0cfh,0beh,01ah,0cbh,0f7h,012h,023h,07eh,032h,0d1h,0beh,011h,0cfh,0beh	; 99a2  ........#~2.....
	defb 01ah,0cbh,0ffh,012h,0ddh,0cbh,00dh,0d6h,0c9h,0e1h,011h,0cfh,0beh,0afh,012h,0ddh	; 99b2  ................
	defb 07eh,00dh,0e6h,0f3h,0ddh,077h,00dh,0c9h,0e1h,023h,07eh,011h,0d2h,0a3h,087h,083h	; 99c2  ~....w...#~.....
	defb 05fh,030h,001h,014h,01ah,0ddh,077h,022h,013h,01ah,0ddh,077h,023h,0ddh,0cbh,00fh	; 99d2  _0....w"...w#...
	defb 0f6h,0c9h,0e1h,023h,07eh,0ddh,077h,024h,0c9h,0e1h,023h,07eh,0ddh,077h,014h,0c9h	; 99e2  ...#~.w$..#~.w..
	defb 0e1h,023h,03ah,0cch,0beh,0feh,004h,07eh,038h,003h,02fh,0e6h,00fh,0ddh,077h,015h	; 99f2  .#:....~8./...w.
	defb 0ddh,0cbh,00fh,0eeh,0c9h,0e1h,0ddh,0cbh,00fh,0c6h,0c9h,0e1h,0ddh,0cbh,00fh,086h	; 9a02  ................
	defb 0c9h,0e1h,03eh,001h,032h,0f8h,0beh,0c9h,0e1h,023h,07eh,0ddh,077h,026h,0ddh,0cbh	; 9a12  ..>.2....#~.w&..
	defb 00eh,0ceh,0c9h,0e1h,0ddh,0cbh,00eh,08eh,0c9h,0e1h,0ddh,07eh,00eh,0e6h,0e2h,0ddh	; 9a22  ...........~....
	defb 077h,00eh,0c9h,0e1h,023h,0ddh,07eh,00eh,0f6h,014h,0ddh,077h,00eh,07eh,0e6h,00fh	; 9a32  w...#.~....w.~..
	defb 0ddh,077h,01ch,07eh,0e6h,0f0h,00fh,00fh,00fh,00fh,0ddh,077h,01bh,0c9h,0e1h,023h	; 9a42  .w.~.......w...#
	defb 07eh,0ddh,077h,01ah,0ddh,07eh,00eh,0f6h,00ch,0ddh,077h,00eh,0c9h,0e1h,0ddh,0cbh	; 9a52  ~.w..~....w.....
	defb 00eh,09eh,0c9h,0e1h,0ddh,0cbh,00eh,0f6h,0c9h,0e1h,0ddh,0cbh,00eh,0eeh,0c9h,0e1h	; 9a62  ................
	defb 0ddh,07eh,00eh,0e6h,09fh,0ddh,077h,00eh,0c9h,0e1h,0c9h,0e1h,023h,07eh,0e6h,0f0h	; 9a72  .~....w.....#~..
	defb 0ddh,077h,027h,0b7h,020h,013h,07eh	; 9a82

; ======================================================================
; CODIGO 0x9a89..0x9aa0  (23 bytes)
; ======================================================================


L_9A89:
	ld de,0a382h		;9a89
	add a,a			;9a8c
	add a,e			;9a8d
	ld e,a			;9a8e
	jr nc,L_9A92		;9a8f
	inc d			;9a91
L_9A92:
	ld a,(de)			;9a92
	ld (ix+020h),a		;9a93
	inc de			;9a96
	ld a,(de)			;9a97
	ld (ix+021h),a		;9a98
	set 7,(ix+00fh)		;9a9b
	ret			;9a9f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9aa0..0x9b8d  (237 bytes)
DATA_9AA0:
	defb 0e1h,0cdh,0bfh,09ah,0ddh,073h,007h,0ddh,072h,008h,0c9h,0e1h,0ddh,06eh,007h,0ddh	; 9aa0  .....s..r....n..
	defb 066h,008h,0c9h,0e1h,023h,0ddh,07eh,005h,03ch,0beh,028h,00ah,0ddh,077h,005h,023h	; 9ab0  f...#.~.<.(..w.#
	defb 05eh,023h,056h,0ebh,02bh,0c9h,023h,023h,0ddh,036h,005h,000h,0c9h,0e1h,023h,0ddh	; 9ac0  ^#V.+.##.6....#.
	defb 07eh,006h,03ch,0beh,028h,005h,0ddh,077h,006h,018h,0e4h,023h,023h,0ddh,036h,006h	; 9ad0  ~.<.(..w...##.6.
	defb 000h,0c9h,0e1h,018h,0dah,0e1h,023h,0ddh,046h,01fh,07eh,0feh,040h,0cch,020h,09bh	; 9ae0  ......#.F.~.@. .
	defb 0ddh,077h,01fh,0feh,001h,078h,0cah,010h,09bh,0feh,001h,0c0h,0ddh,07eh,00eh,0ddh	; 9af0  .w...x.......~..
	defb 077h,02ah,0ddh,07eh,00fh,0ddh,077h,02bh,0afh,0ddh,077h,00eh,0ddh,077h,00fh,0c9h	; 9b00  w*.~..w+..w..w..
	defb 0feh,001h,0c0h,0ddh,07eh,02ah,0ddh,077h,00eh,0ddh,07eh,02bh,0ddh,077h,00fh,0c9h	; 9b10  ....~*.w..~+.w..
	defb 0d9h,03eh,00eh,01eh,020h,0cdh,0fah,090h,006h,010h,010h,0feh,03eh,016h,01eh,020h	; 9b20  .>.. .......>..
	defb 0cdh,0fah,090h,006h,010h,010h,0feh,03eh,017h,01eh,050h,0cdh,0fah,090h,006h,010h	; 9b30  .......>..P.....
	defb 010h,0feh,03eh,018h,01eh,0c0h,0cdh,0fah,090h,006h,010h,010h,0feh,03eh,026h,01eh	; 9b40  ..>..........>&.
	defb 005h,0cdh,0fah,090h,006h,010h,010h,0feh,03eh,027h,01eh,005h,0cdh,0fah,090h,006h	; 9b50  ........>'......
	defb 010h,010h,0feh,03eh,028h,01eh,001h,0cdh,0fah,090h,006h,010h,010h,0feh,03eh,036h	; 9b60  ...>(.........>6
	defb 01eh,000h,0cdh,0fah,090h,006h,010h,010h,0feh,03eh,037h,01eh,000h,0cdh,0fah,090h	; 9b70  .........>7.....
	defb 006h,010h,010h,0feh,03eh,038h,01eh,000h,0cdh,0fah,090h,0d9h,0c9h	; 9b80  ....>8.......

; ======================================================================
; CODIGO 0x9b8d..0x9b9d  (16 bytes)
; ======================================================================


L_9B8D:
	and 00fh		;9b8d
	push hl			;9b8f
	ld hl,09b9dh		;9b90
	add a,a			;9b93
	ld e,a			;9b94
	ld d,000h		;9b95
	add hl,de			;9b97
	ld e,(hl)			;9b98
	inc hl			;9b99
	ld d,(hl)			;9b9a
	ex de,hl			;9b9b
	jp (hl)			;9b9c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b9d..0x9c5c  (191 bytes)
DATA_9B9D:
	defb 0bdh,09bh,0c9h,09bh,0d5h,09bh,0e1h,09bh,0edh,09bh,0f9h,09bh,005h,09ch,011h,09ch	; 9b9d  ................
	defb 024h,09ch,02bh,09ch,032h,09ch,039h,09ch,040h,09ch,047h,09ch,04eh,09ch,055h,09ch	; 9bad  $.+.2.9.@.G.N.U.
	defb 0e1h,03ah,0cch,0beh,0feh,004h,038h,058h,03eh,00fh,018h,057h,0e1h,03ah,0cch,0beh	; 9bbd  .:....8X>..W.:..
	defb 0feh,004h,038h,04ch,03eh,00dh,018h,04bh,0e1h,03ah,0cch,0beh,0feh,004h,038h,040h	; 9bcd  ..8L>..K.:....8@
	defb 03eh,00bh,018h,03fh,0e1h,03ah,0cch,0beh,0feh,004h,038h,034h,03eh,009h,018h,033h	; 9bdd  >..?.:....84>..3
	defb 0e1h,03ah,0cch,0beh,0feh,004h,038h,028h,03eh,007h,018h,027h,0e1h,03ah,0cch,0beh	; 9bed  .:....8(>..'.:..
	defb 0feh,004h,038h,01ch,03eh,005h,018h,01bh,0e1h,03ah,0cch,0beh,0feh,004h,038h,010h	; 9bfd  ..8.>....:....8.
	defb 03eh,003h,018h,00fh,0e1h,03ah,0cch,0beh,0feh,004h,038h,004h,03eh,001h,018h,003h	; 9c0d  >....:....8.>...
	defb 07eh,0e6h,00fh,0ddh,077h,009h,0c9h,0e1h,023h,07eh,032h,0eeh,0beh,0c9h,0e1h,023h	; 9c1d  ~...w...#~2....#
	defb 07eh,032h,0efh,0beh,0c9h,0e1h,023h,07eh,032h,0f0h,0beh,0c9h,0e1h,023h,07eh,032h	; 9c2d  ~2....#~2....#~2
	defb 0f1h,0beh,0c9h,0e1h,023h,07eh,032h,0f2h,0beh,0c9h,0e1h,023h,07eh,032h,0f3h,0beh	; 9c3d  ....#~2....#~2..
	defb 0c9h,0e1h,023h,07eh,032h,0f4h,0beh,0c9h,0e1h,023h,07eh,032h,0f5h,0beh,0c9h	; 9c4d  ..#~2....#~2...

; ======================================================================
; CODIGO 0x9c5c..0x9d2a  (206 bytes)
; ======================================================================


L_9C5C:
	call L_9C62		;9c5c
	jp L_9D36		;9c5f
L_9C62:
	call L_9C6E		;9c62
	call L_9C9F		;9c65
	call L_9CC8		;9c68
	jp L_9CF6		;9c6b
L_9C6E:
	ld b,000h		;9c6e
	ld c,008h		;9c70
	ld hl,0bd0ah		;9c72
	call L_9C81		;9c75
	ld hl,0bd36h		;9c78
	call L_9C81		;9c7b
	ld hl,0bd62h		;9c7e
L_9C81:
	ld e,(hl)			;9c81
	ld a,b			;9c82
	call 08028h		;9c83   ; -> carg2 escribe_psg
	inc hl			;9c86
	inc b			;9c87
	ld e,(hl)			;9c88
	ld a,b			;9c89
	call 08028h		;9c8a   ; -> carg2 escribe_psg
	inc hl			;9c8d
	ld e,(hl)			;9c8e
	ld a,c			;9c8f
	inc b			;9c90
	inc c			;9c91
	inc hl			;9c92
	bit 3,(hl)		;9c93
	ret nz			;9c95
	call 08028h		;9c96   ; -> carg2 escribe_psg
	bit 2,(hl)		;9c99
	ret z			;9c9b
	set 3,(hl)		;9c9c
	ret			;9c9e
L_9C9F:
	ld hl,0becfh		;9c9f
	bit 0,(hl)		;9ca2
	jr z,L_9CB4		;9ca4
	res 0,(hl)		;9ca6
	set 1,(hl)		;9ca8
	ld a,(0becdh)		;9caa
	ld e,a			;9cad
	ld a,006h		;9cae
	call 08028h		;9cb0   ; -> carg2 escribe_psg
	ret			;9cb3
L_9CB4:
	bit 1,(hl)		;9cb4
	ret nz			;9cb6
	bit 2,(hl)		;9cb7
	ret z			;9cb9
	res 2,(hl)		;9cba
	set 3,(hl)		;9cbc
	ld a,(0beceh)		;9cbe
	ld e,a			;9cc1
	ld a,006h		;9cc2
	call 08028h		;9cc4   ; -> carg2 escribe_psg
	ret			;9cc7
L_9CC8:
	ld hl,0becfh		;9cc8
	bit 7,(hl)		;9ccb
	ret z			;9ccd
	res 7,(hl)		;9cce
	ld a,(0bed1h)		;9cd0
	ld e,a			;9cd3
	ld a,00bh		;9cd4
	call 08028h		;9cd6   ; -> carg2 escribe_psg
	bit 6,(hl)		;9cd9
	ret z			;9cdb
	res 6,(hl)		;9cdc
	ld a,(0bed2h)		;9cde
	ld e,a			;9ce1
	ld a,00ch		;9ce2
	call 08028h		;9ce4   ; -> carg2 escribe_psg
	bit 5,(hl)		;9ce7
	ret z			;9ce9
	res 5,(hl)		;9cea
	ld a,(0bed0h)		;9cec
	ld e,a			;9cef
	ld a,00dh		;9cf0
	call 08028h		;9cf2   ; -> carg2 escribe_psg
	ret			;9cf5
L_9CF6:
	ld hl,0bd0dh		;9cf6
	ld a,(hl)			;9cf9
	ld hl,09d2ah		;9cfa
	call L_9D23		;9cfd
	ld b,(hl)			;9d00
	ld hl,0bd39h		;9d01
	ld a,(hl)			;9d04
	ld hl,09d2eh		;9d05
	call L_9D23		;9d08
	ld c,(hl)			;9d0b
	ld hl,0bd65h		;9d0c
	ld a,(hl)			;9d0f
	ld hl,09d32h		;9d10
	call L_9D23		;9d13
	ld a,(hl)			;9d16
	or b			;9d17
	or c			;9d18
L_9D19:
	ld e,a			;9d19
	ld (0becbh),a		;9d1a
	ld a,007h		;9d1d
	call 08028h		;9d1f   ; -> carg2 escribe_psg
	ret			;9d22
L_9D23:
	and 003h		;9d23
	ld e,a			;9d25
	ld d,000h		;9d26
	add hl,de			;9d28
	ret			;9d29

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9d2a..0x9d36  (12 bytes)
DATA_9D2A:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 9d2a  ............

; ======================================================================
; CODIGO 0x9d36..0xa25f  (1321 bytes)
; ======================================================================


L_9D36:
	call L_9D3C		;9d36
	jp L_A003		;9d39
L_9D3C:
	ld ix,0bed3h		;9d3c
	ld bc,0bee8h		;9d40
	ld de,0bed6h		;9d43
	ld hl,0bd8eh		;9d46
	ld a,(de)			;9d49
	res 0,(ix+000h)		;9d4a
	cp (hl)			;9d4e
	jr z,L_9D57		;9d4f
	set 0,(ix+000h)		;9d51
	ld a,(hl)			;9d55
	ld (de),a			;9d56
L_9D57:
	ld hl,0bdbah		;9d57
	inc de			;9d5a
	ld a,(de)			;9d5b
	res 1,(ix+000h)		;9d5c
	cp (hl)			;9d60
	jr z,L_9D69		;9d61
	set 1,(ix+000h)		;9d63
	ld a,(hl)			;9d67
	ld (de),a			;9d68
L_9D69:
	ld hl,0bde6h		;9d69
	inc de			;9d6c
	ld a,(de)			;9d6d
	res 2,(ix+000h)		;9d6e
	cp (hl)			;9d72
	jr z,L_9D7B		;9d73
	set 2,(ix+000h)		;9d75
	ld a,(hl)			;9d79
	ld (de),a			;9d7a
L_9D7B:
	ld hl,0be12h		;9d7b
	inc de			;9d7e
	ld a,(de)			;9d7f
	res 3,(ix+000h)		;9d80
	cp (hl)			;9d84
	jr z,L_9D8D		;9d85
	set 3,(ix+000h)		;9d87
	ld a,(hl)			;9d8b
	ld (de),a			;9d8c
L_9D8D:
	ld hl,0be3eh		;9d8d
	inc de			;9d90
	ld a,(de)			;9d91
	res 4,(ix+000h)		;9d92
	cp (hl)			;9d96
	jr z,L_9D9F		;9d97
	set 4,(ix+000h)		;9d99
	ld a,(hl)			;9d9d
	ld (de),a			;9d9e
L_9D9F:
	ld hl,0be6ah		;9d9f
	inc de			;9da2
	ld a,(de)			;9da3
	res 5,(ix+000h)		;9da4
	cp (hl)			;9da8
	jr z,L_9DB1		;9da9
	set 5,(ix+000h)		;9dab
	ld a,(hl)			;9daf
	ld (de),a			;9db0
L_9DB1:
	ld hl,0bd8dh		;9db1
	inc de			;9db4
	ld a,(hl)			;9db5
	bit 7,a		;9db6
	jr z,L_9DC9		;9db8
	and 00fh		;9dba
	cp 00fh		;9dbc
	jr z,L_9DC9		;9dbe
	ld a,(de)			;9dc0
	and 0f0h		;9dc1
	or (hl)			;9dc3
	inc a			;9dc4
	inc a			;9dc5
	ld (bc),a			;9dc6
	jr L_9DCE		;9dc7
L_9DC9:
	ld a,(de)			;9dc9
	and 0f0h		;9dca
	or (hl)			;9dcc
	ld (bc),a			;9dcd
L_9DCE:
	ld hl,0bd93h		;9dce
	bit 0,(hl)		;9dd1
	jr z,L_9DD9		;9dd3
	ld a,(bc)			;9dd5
	set 5,a		;9dd6
	ld (bc),a			;9dd8
L_9DD9:
	ld a,(bc)			;9dd9
	ex de,hl			;9dda
	res 6,(ix+000h)		;9ddb
	cp (hl)			;9ddf
	jr z,L_9DE7		;9de0
	set 6,(ix+000h)		;9de2
	ld (hl),a			;9de6
L_9DE7:
	ex de,hl			;9de7
	ld hl,0bdb9h		;9de8
	inc de			;9deb
	ld a,(hl)			;9dec
	bit 7,a		;9ded
	jr z,L_9E00		;9def
	and 00fh		;9df1
	cp 00fh		;9df3
	jr z,L_9E00		;9df5
	ld a,(de)			;9df7
	and 0f0h		;9df8
	or (hl)			;9dfa
	inc a			;9dfb
	inc a			;9dfc
	ld (bc),a			;9dfd
	jr L_9E05		;9dfe
L_9E00:
	ld a,(de)			;9e00
	and 0f0h		;9e01
	or (hl)			;9e03
	ld (bc),a			;9e04
L_9E05:
	ld hl,0bdbfh		;9e05
	bit 0,(hl)		;9e08
	jr z,L_9E10		;9e0a
	ld a,(bc)			;9e0c
	set 5,a		;9e0d
	ld (bc),a			;9e0f
L_9E10:
	ld a,(bc)			;9e10
	ex de,hl			;9e11
	res 7,(ix+000h)		;9e12
	cp (hl)			;9e16
	jr z,L_9E1E		;9e17
	set 7,(ix+000h)		;9e19
	ld (hl),a			;9e1d
L_9E1E:
	ex de,hl			;9e1e
	ld hl,0bde5h		;9e1f
	inc de			;9e22
	ld a,(hl)			;9e23
	bit 7,a		;9e24
	jr z,L_9E37		;9e26
	and 00fh		;9e28
	cp 00fh		;9e2a
	jr z,L_9E37		;9e2c
	ld a,(de)			;9e2e
	and 0f0h		;9e2f
	or (hl)			;9e31
	inc a			;9e32
	inc a			;9e33
	ld (bc),a			;9e34
	jr L_9E3C		;9e35
L_9E37:
	ld a,(de)			;9e37
	and 0f0h		;9e38
	or (hl)			;9e3a
	ld (bc),a			;9e3b
L_9E3C:
	ld hl,0bdebh		;9e3c
	bit 0,(hl)		;9e3f
	jr z,L_9E47		;9e41
	ld a,(bc)			;9e43
	set 5,a		;9e44
	ld (bc),a			;9e46
L_9E47:
	ld a,(bc)			;9e47
	ex de,hl			;9e48
	res 0,(ix+001h)		;9e49
	cp (hl)			;9e4d
	jr z,L_9E55		;9e4e
	set 0,(ix+001h)		;9e50
	ld (hl),a			;9e54
L_9E55:
	ex de,hl			;9e55
	ld hl,0be11h		;9e56
	inc de			;9e59
	ld a,(hl)			;9e5a
	bit 7,a		;9e5b
	jr z,L_9E6E		;9e5d
	and 00fh		;9e5f
	cp 00fh		;9e61
	jr z,L_9E6E		;9e63
	ld a,(de)			;9e65
	and 0f0h		;9e66
	or (hl)			;9e68
	inc a			;9e69
	inc a			;9e6a
	ld (bc),a			;9e6b
	jr L_9E73		;9e6c
L_9E6E:
	ld a,(de)			;9e6e
	and 0f0h		;9e6f
	or (hl)			;9e71
	ld (bc),a			;9e72
L_9E73:
	ld hl,0be17h		;9e73
	bit 0,(hl)		;9e76
	jr z,L_9E7E		;9e78
	ld a,(bc)			;9e7a
	set 5,a		;9e7b
	ld (bc),a			;9e7d
L_9E7E:
	ld a,(bc)			;9e7e
	ex de,hl			;9e7f
	res 1,(ix+001h)		;9e80
	cp (hl)			;9e84
	jr z,L_9E8C		;9e85
	set 1,(ix+001h)		;9e87
	ld (hl),a			;9e8b
L_9E8C:
	ex de,hl			;9e8c
	ld hl,0be3dh		;9e8d
	inc de			;9e90
	ld a,(hl)			;9e91
	bit 7,a		;9e92
	jr z,L_9EA5		;9e94
	and 00fh		;9e96
	cp 00fh		;9e98
	jr z,L_9EA5		;9e9a
	ld a,(de)			;9e9c
	and 0f0h		;9e9d
	or (hl)			;9e9f
	inc a			;9ea0
	inc a			;9ea1
	ld (bc),a			;9ea2
	jr L_9EAA		;9ea3
L_9EA5:
	ld a,(de)			;9ea5
	and 0f0h		;9ea6
	or (hl)			;9ea8
	ld (bc),a			;9ea9
L_9EAA:
	ld hl,0be43h		;9eaa
	bit 0,(hl)		;9ead
	jr z,L_9EB5		;9eaf
	ld a,(bc)			;9eb1
	set 5,a		;9eb2
	ld (bc),a			;9eb4
L_9EB5:
	ld a,(bc)			;9eb5
	ex de,hl			;9eb6
	res 2,(ix+001h)		;9eb7
	cp (hl)			;9ebb
	jr z,L_9EC3		;9ebc
	set 2,(ix+001h)		;9ebe
	ld (hl),a			;9ec2
L_9EC3:
	ex de,hl			;9ec3
	ld hl,0be69h		;9ec4
	inc de			;9ec7
	ld a,(hl)			;9ec8
	bit 7,a		;9ec9
	jr z,L_9EDC		;9ecb
	and 00fh		;9ecd
	cp 00fh		;9ecf
	jr z,L_9EDC		;9ed1
	ld a,(de)			;9ed3
	and 0f0h		;9ed4
	or (hl)			;9ed6
	inc a			;9ed7
	inc a			;9ed8
	ld (bc),a			;9ed9
	jr L_9EE1		;9eda
L_9EDC:
	ld a,(de)			;9edc
	and 0f0h		;9edd
	or (hl)			;9edf
	ld (bc),a			;9ee0
L_9EE1:
	ld hl,0be6fh		;9ee1
	bit 0,(hl)		;9ee4
	jr z,L_9EEC		;9ee6
	ld a,(bc)			;9ee8
	set 5,a		;9ee9
	ld (bc),a			;9eeb
L_9EEC:
	ld a,(bc)			;9eec
	ex de,hl			;9eed
	res 3,(ix+001h)		;9eee
	cp (hl)			;9ef2
	jr z,L_9EFA		;9ef3
	set 3,(ix+001h)		;9ef5
	ld (hl),a			;9ef9
L_9EFA:
	ex de,hl			;9efa
	ld hl,0bd90h		;9efb
	inc de			;9efe
	ld a,(de)			;9eff
	and 00fh		;9f00
	res 4,(ix+001h)		;9f02
	cp (hl)			;9f06
	jr z,L_9F12		;9f07
	set 4,(ix+001h)		;9f09
	ld a,(de)			;9f0d
	and 0f0h		;9f0e
	or (hl)			;9f10
	ld (de),a			;9f11
L_9F12:
	ld hl,0bd93h		;9f12
	bit 7,(hl)		;9f15
	jr z,L_9F27		;9f17
	res 7,(hl)		;9f19
	set 4,(ix+001h)		;9f1b
	ld hl,0bdabh		;9f1f
	ld a,(de)			;9f22
	and 00fh		;9f23
	or (hl)			;9f25
	ld (de),a			;9f26
L_9F27:
	ld hl,0bdbch		;9f27
	inc de			;9f2a
	ld a,(de)			;9f2b
	and 00fh		;9f2c
	res 5,(ix+001h)		;9f2e
	cp (hl)			;9f32
	jr z,L_9F3E		;9f33
	set 5,(ix+001h)		;9f35
	ld a,(de)			;9f39
	and 0f0h		;9f3a
	or (hl)			;9f3c
	ld (de),a			;9f3d
L_9F3E:
	ld hl,0bdbfh		;9f3e
	bit 7,(hl)		;9f41
	jr z,L_9F53		;9f43
	res 7,(hl)		;9f45
	set 5,(ix+001h)		;9f47
	ld hl,0bdd7h		;9f4b
	ld a,(de)			;9f4e
	and 00fh		;9f4f
	or (hl)			;9f51
	ld (de),a			;9f52
L_9F53:
	ld hl,0bde8h		;9f53
	inc de			;9f56
	ld a,(de)			;9f57
	and 00fh		;9f58
	res 6,(ix+001h)		;9f5a
	cp (hl)			;9f5e
	jr z,L_9F6A		;9f5f
	set 6,(ix+001h)		;9f61
	ld a,(de)			;9f65
	and 0f0h		;9f66
	or (hl)			;9f68
	ld (de),a			;9f69
L_9F6A:
	ld hl,0bdebh		;9f6a
	bit 7,(hl)		;9f6d
	jr z,L_9F7F		;9f6f
	res 7,(hl)		;9f71
	set 6,(ix+001h)		;9f73
	ld hl,0be03h		;9f77
	ld a,(de)			;9f7a
	and 00fh		;9f7b
	or (hl)			;9f7d
	ld (de),a			;9f7e
L_9F7F:
	ld hl,0be14h		;9f7f
	inc de			;9f82
	ld a,(de)			;9f83
	and 00fh		;9f84
	res 7,(ix+001h)		;9f86
	cp (hl)			;9f8a
	jr z,L_9F96		;9f8b
	set 7,(ix+001h)		;9f8d
	ld a,(de)			;9f91
	and 0f0h		;9f92
	or (hl)			;9f94
	ld (de),a			;9f95
L_9F96:
	ld hl,0be17h		;9f96
	bit 7,(hl)		;9f99
	jr z,L_9FAB		;9f9b
	res 7,(hl)		;9f9d
	set 7,(ix+001h)		;9f9f
	ld hl,0be2fh		;9fa3
	ld a,(de)			;9fa6
	and 00fh		;9fa7
	or (hl)			;9fa9
	ld (de),a			;9faa
L_9FAB:
	ld hl,0be40h		;9fab
	inc de			;9fae
	ld a,(de)			;9faf
	and 00fh		;9fb0
	res 0,(ix+002h)		;9fb2
	cp (hl)			;9fb6
	jr z,L_9FC2		;9fb7
	set 0,(ix+002h)		;9fb9
	ld a,(de)			;9fbd
	and 0f0h		;9fbe
	or (hl)			;9fc0
	ld (de),a			;9fc1
L_9FC2:
	ld hl,0be43h		;9fc2
	bit 7,(hl)		;9fc5
	jr z,L_9FD7		;9fc7
	res 7,(hl)		;9fc9
	set 0,(ix+002h)		;9fcb
	ld hl,0be5bh		;9fcf
	ld a,(de)			;9fd2
	and 00fh		;9fd3
	or (hl)			;9fd5
	ld (de),a			;9fd6
L_9FD7:
	ld hl,0be6ch		;9fd7
	inc de			;9fda
	ld a,(de)			;9fdb
	and 00fh		;9fdc
	res 1,(ix+002h)		;9fde
	cp (hl)			;9fe2
	jr z,L_9FEE		;9fe3
	set 1,(ix+002h)		;9fe5
	ld a,(de)			;9fe9
	and 0f0h		;9fea
	or (hl)			;9fec
	ld (de),a			;9fed
L_9FEE:
	ld hl,0be6fh		;9fee
	bit 7,(hl)		;9ff1
	ret z			;9ff3
	res 7,(hl)		;9ff4
	set 1,(ix+002h)		;9ff6
	ld hl,0be87h		;9ffa
	ld a,(de)			;9ffd
	and 00fh		;9ffe
	or (hl)			;a000
	ld (de),a			;a001
	ret			;a002
L_A003:
	ld ix,0bed3h		;a003
	ld hl,0bed6h		;a007
	ld e,010h		;a00a
	bit 0,(ix+000h)		;a00c
	jr z,L_A015		;a010
	call L_A246		;a012
L_A015:
	inc hl			;a015
	inc e			;a016
	bit 1,(ix+000h)		;a017
	jr z,L_A020		;a01b
	call L_A246		;a01d
L_A020:
	inc hl			;a020
	inc e			;a021
	bit 2,(ix+000h)		;a022
	jr z,L_A02B		;a026
	call L_A246		;a028
L_A02B:
	inc hl			;a02b
	inc e			;a02c
	bit 3,(ix+000h)		;a02d
	jr z,L_A036		;a031
	call L_A246		;a033
L_A036:
	inc hl			;a036
	inc e			;a037
	bit 4,(ix+000h)		;a038
	jr z,L_A041		;a03c
	call L_A246		;a03e
L_A041:
	inc hl			;a041
	inc e			;a042
	bit 5,(ix+000h)		;a043
	jr z,L_A04C		;a047
	call L_A246		;a049
L_A04C:
	ld e,020h		;a04c
	ld hl,0bd93h		;a04e
	bit 2,(hl)		;a051
	jr z,L_A05F		;a053
	ld hl,0bedch		;a055
	ld a,(hl)			;a058
	and 00fh		;a059
	ld (hl),a			;a05b
	call L_A246		;a05c
L_A05F:
	inc e			;a05f
	ld hl,0bdbfh		;a060
	bit 2,(hl)		;a063
	jr z,L_A071		;a065
	ld hl,0beddh		;a067
	ld a,(hl)			;a06a
	and 00fh		;a06b
	ld (hl),a			;a06d
	call L_A246		;a06e
L_A071:
	inc e			;a071
	ld hl,0bdebh		;a072
	bit 2,(hl)		;a075
	jr z,L_A083		;a077
	ld hl,0bedeh		;a079
	ld a,(hl)			;a07c
	and 00fh		;a07d
	ld (hl),a			;a07f
	call L_A246		;a080
L_A083:
	inc e			;a083
	ld hl,0be17h		;a084
	bit 2,(hl)		;a087
	jr z,L_A095		;a089
	ld hl,0bedfh		;a08b
	ld a,(hl)			;a08e
	and 00fh		;a08f
	ld (hl),a			;a091
	call L_A246		;a092
L_A095:
	inc e			;a095
	ld hl,0be43h		;a096
	bit 2,(hl)		;a099
	jr z,L_A0A7		;a09b
	ld hl,0bee0h		;a09d
	ld a,(hl)			;a0a0
	and 0cfh		;a0a1
	ld (hl),a			;a0a3
	call L_A246		;a0a4
L_A0A7:
	inc e			;a0a7
	ld hl,0be6fh		;a0a8
	bit 2,(hl)		;a0ab
	jr z,L_A0B9		;a0ad
	ld hl,0bee1h		;a0af
	ld a,(hl)			;a0b2
	and 00fh		;a0b3
	ld (hl),a			;a0b5
	call L_A246		;a0b6
L_A0B9:
	ld hl,0bee2h		;a0b9
	ld e,030h		;a0bc
	bit 4,(ix+001h)		;a0be
	jr z,L_A0D7		;a0c2
	call L_A246		;a0c4
	ld a,(hl)			;a0c7
	and 0f0h		;a0c8
	or a			;a0ca
	jr nz,L_A0D7		;a0cb
	ld hl,0bda4h		;a0cd
	ld e,(hl)			;a0d0
	inc hl			;a0d1
	ld d,(hl)			;a0d2
	ex de,hl			;a0d3
	call L_A253		;a0d4
L_A0D7:
	ld hl,0bee3h		;a0d7
	ld e,031h		;a0da
	bit 5,(ix+001h)		;a0dc
	jr z,L_A0F5		;a0e0
	call L_A246		;a0e2
	ld a,(hl)			;a0e5
	and 0f0h		;a0e6
	or a			;a0e8
	jr nz,L_A0F5		;a0e9
	ld hl,0bdd0h		;a0eb
	ld e,(hl)			;a0ee
	inc hl			;a0ef
	ld d,(hl)			;a0f0
	ex de,hl			;a0f1
	call L_A253		;a0f2
L_A0F5:
	ld hl,0bee4h		;a0f5
	ld e,032h		;a0f8
	bit 6,(ix+001h)		;a0fa
	jr z,L_A113		;a0fe
	call L_A246		;a100
	ld a,(hl)			;a103
	and 0f0h		;a104
	or a			;a106
	jr nz,L_A113		;a107
	ld hl,0bdfch		;a109
	ld e,(hl)			;a10c
	inc hl			;a10d
	ld d,(hl)			;a10e
	ex de,hl			;a10f
	call L_A253		;a110
L_A113:
	ld hl,0bee5h		;a113
	ld e,033h		;a116
	bit 7,(ix+001h)		;a118
	jr z,L_A131		;a11c
	call L_A246		;a11e
	ld a,(hl)			;a121
	and 0f0h		;a122
	or a			;a124
	jr nz,L_A131		;a125
	ld hl,0be28h		;a127
	ld e,(hl)			;a12a
	inc hl			;a12b
	ld d,(hl)			;a12c
	ex de,hl			;a12d
	call L_A253		;a12e
L_A131:
	ld hl,0bee6h		;a131
	ld e,034h		;a134
	bit 0,(ix+002h)		;a136
	jr z,L_A14F		;a13a
	call L_A246		;a13c
	ld a,(hl)			;a13f
	and 0f0h		;a140
	or a			;a142
	jr nz,L_A14F		;a143
	ld hl,0be54h		;a145
	ld e,(hl)			;a148
	inc hl			;a149
	ld d,(hl)			;a14a
	ex de,hl			;a14b
	call L_A253		;a14c
L_A14F:
	ld hl,0bee7h		;a14f
	ld e,035h		;a152
	bit 1,(ix+002h)		;a154
	jr z,L_A16D		;a158
	call L_A246		;a15a
	ld a,(hl)			;a15d
	and 0f0h		;a15e
	or a			;a160
	jr nz,L_A16D		;a161
	ld hl,0be80h		;a163
	ld e,(hl)			;a166
	inc hl			;a167
	ld d,(hl)			;a168
	ex de,hl			;a169
	call L_A253		;a16a
L_A16D:
	ld a,(0c047h)		;a16d
	cp 003h		;a170
	jr z,L_A178		;a172
	ld b,010h		;a174
L_A176:
	djnz L_A176		;a176
L_A178:
	ld hl,0bd93h		;a178
	bit 2,(hl)		;a17b
	jr z,L_A189		;a17d
	res 2,(hl)		;a17f
	ld hl,0bedch		;a181
	ld a,(hl)			;a184
	or 010h		;a185
	jr L_A195		;a187
L_A189:
	bit 1,(hl)		;a189
	jr z,L_A19B		;a18b
	res 1,(hl)		;a18d
	ld hl,0bedch		;a18f
	ld a,(hl)			;a192
	and 00fh		;a193
L_A195:
	ld (hl),a			;a195
	ld e,020h		;a196
	call L_A246		;a198
L_A19B:
	ld hl,0bdbfh		;a19b
	bit 2,(hl)		;a19e
	jr z,L_A1AC		;a1a0
	res 2,(hl)		;a1a2
	ld hl,0beddh		;a1a4
	ld a,(hl)			;a1a7
	or 010h		;a1a8
	jr L_A1B8		;a1aa
L_A1AC:
	bit 1,(hl)		;a1ac
	jr z,L_A1BE		;a1ae
	res 1,(hl)		;a1b0
	ld hl,0beddh		;a1b2
	ld a,(hl)			;a1b5
	and 00fh		;a1b6
L_A1B8:
	ld (hl),a			;a1b8
	ld e,021h		;a1b9
	call L_A246		;a1bb
L_A1BE:
	ld hl,0bdebh		;a1be
	bit 2,(hl)		;a1c1
	jr z,L_A1CF		;a1c3
	res 2,(hl)		;a1c5
	ld hl,0bedeh		;a1c7
	ld a,(hl)			;a1ca
	or 010h		;a1cb
	jr L_A1DB		;a1cd
L_A1CF:
	bit 1,(hl)		;a1cf
	jr z,L_A1E1		;a1d1
	res 1,(hl)		;a1d3
	ld hl,0bedeh		;a1d5
	ld a,(hl)			;a1d8
	and 00fh		;a1d9
L_A1DB:
	ld (hl),a			;a1db
	ld e,022h		;a1dc
	call L_A246		;a1de
L_A1E1:
	ld hl,0be17h		;a1e1
	bit 2,(hl)		;a1e4
	jr z,L_A1F2		;a1e6
	res 2,(hl)		;a1e8
	ld hl,0bedfh		;a1ea
	ld a,(hl)			;a1ed
	or 010h		;a1ee
	jr L_A1FE		;a1f0
L_A1F2:
	bit 1,(hl)		;a1f2
	jr z,L_A204		;a1f4
	res 1,(hl)		;a1f6
	ld hl,0bedfh		;a1f8
	ld a,(hl)			;a1fb
	and 00fh		;a1fc
L_A1FE:
	ld (hl),a			;a1fe
	ld e,023h		;a1ff
	call L_A246		;a201
L_A204:
	ld hl,0be43h		;a204
	bit 2,(hl)		;a207
	jr z,L_A215		;a209
	res 2,(hl)		;a20b
	ld hl,0bee0h		;a20d
	ld a,(hl)			;a210
	or 010h		;a211
	jr L_A221		;a213
L_A215:
	bit 1,(hl)		;a215
	jr z,L_A227		;a217
	res 1,(hl)		;a219
	ld hl,0bee0h		;a21b
	ld a,(hl)			;a21e
	and 00fh		;a21f
L_A221:
	ld (hl),a			;a221
	ld e,024h		;a222
	call L_A246		;a224
L_A227:
	ld hl,0be6fh		;a227
	bit 2,(hl)		;a22a
	jr z,L_A238		;a22c
	res 2,(hl)		;a22e
	ld hl,0bee1h		;a230
	ld a,(hl)			;a233
	or 010h		;a234
	jr L_A243		;a236
L_A238:
	bit 1,(hl)		;a238
	ret z			;a23a
	res 1,(hl)		;a23b
	ld hl,0bee1h		;a23d
	ld a,(hl)			;a240
	and 00fh		;a241
L_A243:
	ld (hl),a			;a243
	ld e,025h		;a244
L_A246:
	di			;a246
	ld a,e			;a247
	out (07ch),a		;a248
	nop			;a24a
	nop			;a24b
	nop			;a24c
	nop			;a24d
	ld a,(hl)			;a24e
	out (07dh),a		;a24f
	ei			;a251
	ret			;a252
L_A253:
	ld e,000h		;a253
	ld b,008h		;a255
L_A257:
	call L_A246		;a257
	inc hl			;a25a
	inc e			;a25b
	djnz L_A257		;a25c
	ret			;a25e

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa25f..0xa264  (5 bytes)
DATA_A25F:
	defb 021h,001h,0bfh,036h,001h	; a25f

; ======================================================================
; CODIGO 0xa264..0xa382  (286 bytes)
; ======================================================================


L_A264:
	ld a,000h		;a264
	call L_9A89		;a266
	ld a,00fh		;a269
	ld (ix+00ch),a		;a26b
	ret			;a26e
L_A26F:
	ld a,(0c042h)		;a26f
	or a			;a272
	jp z,L_A264		;a273
	ld a,(0c11eh)		;a276
	ld hl,0bf07h		;a279
	cp (hl)			;a27c
	call nz,L_A2B3		;a27d
	ld hl,(0c11ah)		;a280
	ld a,h			;a283
	cp 004h		;a284
	jp nc,L_A29E		;a286
	ld hl,0bf06h		;a289
	inc (hl)			;a28c
	ld a,(hl)			;a28d
	and 002h		;a28e
	jp z,L_A297		;a290
	call L_A2D9		;a293
	ret			;a296
L_A297:
	call L_A35D		;a297
	call L_A366		;a29a
	ret			;a29d
L_A29E:
	ld hl,0bf06h		;a29e
	inc (hl)			;a2a1
	ld a,(hl)			;a2a2
	and 001h		;a2a3
	jp z,L_A2AC		;a2a5
	call L_A2D9		;a2a8
	ret			;a2ab
L_A2AC:
	call L_A35D		;a2ac
	call L_A366		;a2af
	ret			;a2b2
L_A2B3:
	ld a,(hl)			;a2b3
	cp 0ffh		;a2b4
	jp z,L_A2C7		;a2b6
	ld (hl),0ffh		;a2b9
	ld a,001h		;a2bb
	call L_9A89		;a2bd
	ld a,010h		;a2c0
	ld hl,0bf01h		;a2c2
	ld (hl),a			;a2c5
	ret			;a2c6
L_A2C7:
	ld hl,0bf01h		;a2c7
	dec (hl)			;a2ca
	ret nz			;a2cb
	ld a,000h		;a2cc
	call L_9A89		;a2ce
	ld a,(0c11eh)		;a2d1
	ld hl,0bf07h		;a2d4
	ld (hl),a			;a2d7
	ret			;a2d8
L_A2D9:
	ld hl,(0c031h)		;a2d9
	ld a,h			;a2dc
	cp 004h		;a2dd
	jp nc,L_A2FB		;a2df
	cp 003h		;a2e2
	jp c,L_A2ED		;a2e4
	ld a,l			;a2e7
	cp 021h		;a2e8
	jp nc,L_A2FB		;a2ea
L_A2ED:
	call L_A32F		;a2ed
	push hl			;a2f0
	pop de			;a2f1
	srl l		;a2f2
	call L_A355		;a2f4
	add hl,de			;a2f7
	jp L_A324		;a2f8
L_A2FB:
	ld a,h			;a2fb
	cp 032h		;a2fc
	jp nc,L_A30D		;a2fe
	ld a,l			;a301
	cp 0c8h		;a302
	jp nc,L_A30D		;a304
	call L_A32F		;a307
	jp L_A324		;a30a
L_A30D:
	call L_A32F		;a30d
	ld a,h			;a310
	cp 001h		;a311
	jp c,L_A324		;a313
	cp 002h		;a316
	jp nc,L_A321		;a318
	ld a,l			;a31b
	cp 0a0h		;a31c
	jp c,L_A324		;a31e
L_A321:
	ld hl,001a0h		;a321
L_A324:
	ld (0bf0ah),hl		;a324
	ld de,00190h		;a327
	add hl,de			;a32a
	ld (0bf0ch),hl		;a32b
	ret			;a32e
L_A32F:
	srl l		;a32f
	srl l		;a331
	srl l		;a333
	srl l		;a335
	srl l		;a337
	srl h		;a339
	jp nc,L_A340		;a33b
	set 3,l		;a33e
L_A340:
	srl h		;a340
	jp nc,L_A347		;a342
	set 4,l		;a345
L_A347:
	srl h		;a347
	jp nc,L_A34E		;a349
	set 5,l		;a34c
L_A34E:
	srl h		;a34e
	jp nc,L_A355		;a350
	set 6,l		;a353
L_A355:
	srl h		;a355
	jp nc,L_A35C		;a357
	set 7,l		;a35a
L_A35C:
	ret			;a35c
L_A35D:
	ld (0bf08h),hl		;a35d
	ld a,002h		;a360
	ld (0bf10h),a		;a362
	ret			;a365
L_A366:
	set 2,(ix+00fh)		;a366
	ld hl,(0bf0ch)		;a36a
	ld a,h			;a36d
	sla a		;a36e
	set 0,a		;a370
	and 00fh		;a372
	ld (ix+009h),a		;a374
	ld a,l			;a377
	ld (ix+00ah),a		;a378
	ld a,(0bf10h)		;a37b
	ld (ix+00ch),a		;a37e
	ret			;a381

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa382..0xb000  (3198 bytes)
DATA_A382:
	defb 0a2h,0a3h,0aah,0a3h,0b2h,0a3h,0bah,0a3h,0c2h,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h	; a382  ................
	defb 0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h	; a392  ................
	defb 011h,011h,011h,020h,0c0h,0b2h,001h,0f4h,011h,011h,011h,020h,0c0h,0b2h,001h,0f4h	; a3a2  ... ....... ....
	defb 088h,088h,088h,088h,088h,088h,088h,088h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; a3b2  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0d9h,062h,0e0h,062h,0edh,062h,062h,063h	; a3c2  .........b.b.bbc
	defb 0f2h,0a3h,0f8h,0a3h,0feh,0a3h,004h,0a4h,00ah,0a4h,010h,0a4h,016h,0a4h,01ch,0a4h	; a3d2  ................
	defb 022h,0a4h,028h,0a4h,02eh,0a4h,034h,0a4h,03ah,0a4h,040h,0a4h,046h,0a4h,046h,0a4h	; a3e2  ".(...4.:.@.F.F.
	defb 020h,050h,0c0h,005h,005h,001h,0e0h,004h,0beh,003h,005h,001h,000h,050h,0c0h,005h	; a3f2   P...........P..
	defb 005h,001h,020h,050h,020h,005h,005h,003h,020h,050h,0a0h,005h,005h,003h,020h,050h	; a402  .. P ... P.... P
	defb 020h,005h,005h,003h,020h,050h,0c0h,005h,005h,002h,020h,050h,080h,005h,005h,002h	; a412   ... P.... P....
	defb 020h,050h,040h,005h,005h,002h,020h,050h,000h,005h,005h,002h,020h,050h,0c0h,005h	; a422   P@... P.... P..
	defb 005h,001h,020h,050h,080h,005h,005h,001h,020h,050h,040h,005h,005h,001h,020h,050h	; a432  .. P.... P@... P
	defb 000h,005h,005h,001h,05ah,0a4h,061h,0a4h,06eh,0a4h,083h,0a4h,09ch,0a4h,0b4h,0a4h	; a442  ....Z.a.n.......
	defb 0cdh,0a4h,0e6h,0a4h,001h,0a5h,01eh,0a5h,0e1h,001h,0e4h,000h,007h,005h,0ffh,0e3h	; a452  ................
	defb 001h,0e4h,000h,08ah,000h,0e1h,004h,006h,005h,004h,003h,0ffh,0e1h,001h,0e4h,014h	; a462  ................
	defb 007h,0e2h,001h,072h,000h,0e1h,002h,0e4h,010h,003h,002h,0e1h,001h,0e4h,006h,002h	; a472  ...r............
	defb 0ffh,0e2h,001h,0e5h,00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h	; a482  ......B.........
	defb 006h,005h,004h,003h,002h,002h,001h,001h,000h,0ffh,0e2h,002h,0e5h,009h,000h,0d0h	; a492  ................
	defb 0a2h,080h,0e1h,002h,0e4h,007h,006h,0e1h,001h,0e4h,003h,005h,004h,003h,002h,001h	; a4a2  ................
	defb 000h,0ffh,0e2h,001h,0a1h,02ah,091h,04ah,081h,055h,071h,060h,061h,06ah,051h,075h	; a4b2  .....*.J.Uq`ajQu
	defb 041h,080h,031h,08ah,021h,095h,011h,0a0h,001h,0b0h,0ffh,0e2h,001h,0b1h,05ah,091h	; a4c2  A.1.!.........Z.
	defb 080h,081h,08ah,071h,095h,061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h,021h,0cah,011h	; a4d2  ...q.a.Q.A.1.!..
	defb 0d5h,001h,0e0h,0ffh,0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h	; a4e2  ..............q.
	defb 061h,0eah,051h,0f5h,042h,000h,032h,00ah,022h,015h,012h,020h,002h,030h,0ffh,0e2h	; a4f2  a.Q.B.2.".. .0..
	defb 001h,0c1h,0e0h,0b2h,010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h,045h,052h	; a502  ........%.0r:bER
	defb 050h,042h,05ah,032h,065h,022h,070h,012h,07ah,002h,085h,0ffh,0e2h,001h,0e5h,009h	; a512  PBZ2e"p.z.......
	defb 001h,0a0h,094h,050h,096h,000h,097h,000h,098h,000h,0ffh,0ffh,0feh,001h,0eah,00dh	; a522  ...P............
	defb 0e9h,001h,0d1h,004h,074h,044h,074h,0d0h,009h,0ffh,0ffh,0feh,002h,0eeh,001h,0e0h	; a532  ....tDt.........
	defb 002h,0e2h,001h,082h,010h,081h,07eh,081h,008h,080h,0c0h,070h,084h,070h,064h,070h	; a542  ......~....p.pdp
	defb 05eh,072h,010h,071h,07eh,071h,008h,070h,0c0h,060h,084h,060h,064h,060h,05eh,020h	; a552  ^r.q~q.p.`.`d`^
	defb 011h,042h,010h,041h,07eh,031h,008h,030h,0c0h,020h,084h,020h,064h,020h,05eh,0ffh	; a562  .B.A~1.0. . d ^.
	defb 0feh,002h,0e2h,001h,0a2h,010h,0b1h,07eh,0c1h,008h,0b0h,0c0h,0a0h,084h,090h,064h	; a572  .......~.......d
	defb 080h,05eh,0a1h,008h,0b0h,0bfh,0c0h,084h,0a0h,060h,080h,042h,070h,032h,060h,02fh	; a582  .^.......`.Bp2`/
	defb 020h,011h,071h,008h,070h,0bfh,060h,084h,060h,060h,050h,042h,040h,032h,030h,02fh	; a592   .q.p.`.``PB@20/
	defb 0ffh,0feh,002h,0f9h,0afh,0a5h,0ffh,0feh,002h,0f9h,0cch,0a5h,0ffh,0e0h,001h,0e2h	; a5a2  ................
	defb 003h,0a0h,0beh,0a0h,061h,0b0h,020h,0f4h,010h,015h,013h,0f6h,070h,020h,0f4h,010h	; a5b2  ....a. .....p ..
	defb 015h,013h,0f6h,050h,020h,0f4h,010h,015h,013h,0fah,0e2h,003h,0c0h,0bah,0c0h,05dh	; a5c2  ...P ..........]
	defb 070h,080h,070h,040h,0b0h,052h,0b0h,040h,040h,080h,0f4h,040h,052h,040h,0f6h,020h	; a5d2  p.p@.R.@@..@R@.
	defb 080h,0f4h,040h,052h,040h,0f6h,0e0h,001h,0fah,0feh,002h,0eeh,002h,0e2h,002h,082h	; a5e2  ..@R@...........
	defb 010h,081h,07eh,091h,008h,090h,0c0h,080h,084h,020h,011h,062h,010h,061h,07eh,061h	; a5f2  ..~...... .b.a~a
	defb 008h,060h,0c0h,020h,011h,050h,084h,020h,011h,052h,010h,051h,07eh,051h,008h,040h	; a602  .`. .P. .R.Q~Q.@
	defb 0c0h,040h,084h,020h,011h,042h,010h,031h,07eh,031h,008h,020h,0c0h,020h,084h,0ffh	; a612  .@. .B.1~1. . ..
	defb 0feh,002h,0e0h,001h,0e2h,002h,0b1h,008h,0b0h,0bfh,0c0h,084h,0c0h,060h,0b0h,042h	; a622  .............`.B
	defb 020h,011h,091h,008h,090h,0bfh,080h,084h,080h,060h,070h,042h,020h,011h,071h,008h	; a632   ........`pB .q.
	defb 070h,0bfh,060h,084h,060h,060h,060h,042h,020h,011h,051h,008h,050h,0bfh,040h,084h	; a642  p.`.```B .Q.P.@.
	defb 040h,060h,030h,042h,0ffh,0feh,002h,0e2h,001h,077h,080h,0c6h,080h,0b7h,000h,078h	; a652  @`0B.....w.....x
	defb 000h,0ffh,0feh,002h,0e1h,001h,0e4h,010h,008h,0e4h,00ah,009h,0e4h,00eh,008h,006h	; a662  ................
	defb 0ffh,0feh,002h,0e3h,001h,0e4h,01fh,090h,02fh,0e4h,01eh,090h,032h,0e4h,01dh,090h	; a672  ......../...2...
	defb 02eh,0e4h,01ch,090h,02fh,0e4h,01bh,090h,02eh,0feh,002h,0e3h,001h,0e4h,019h,070h	; a682  ..../..........p
	defb 029h,0e4h,018h,0a0h,030h,0e4h,017h,090h,02dh,0e4h,018h,070h,02bh,0e4h,017h,080h	; a692  )...0...-..p+...
	defb 02dh,0e4h,016h,070h,029h,0e4h,015h,0a0h,030h,0e4h,014h,090h,02dh,0e4h,013h,070h	; a6a2  -..p)...0...-..p
	defb 02bh,0e4h,012h,080h,02dh,0e4h,011h,070h,029h,0e4h,010h,0a0h,030h,0e4h,00fh,090h	; a6b2  +...-..p)...0...
	defb 02dh,0e4h,00eh,070h,02bh,0e4h,00dh,080h,02dh,0ffh,0feh,002h,0e2h,001h,093h,080h	; a6c2  -..p+...-.......
	defb 0a0h,02fh,090h,031h,090h,02eh,090h,02fh,090h,02eh,090h,02fh,0feh,002h,0e2h,001h	; a6d2  ./.1.../.../....
	defb 080h,029h,080h,030h,080h,02dh,080h,02bh,080h,02dh,080h,029h,080h,030h,080h,02dh	; a6e2  .).0.-.+.-.).0.-
	defb 080h,02bh,080h,02dh,080h,029h,080h,030h,080h,02dh,080h,02bh,0ffh,0feh,002h,0e3h	; a6f2  .+.-.).0.-.+....
	defb 001h,0e4h,000h,0b0h,096h,0e4h,011h,0b0h,0c9h,0b1h,030h,0a0h,089h,000h,000h,0e4h	; a702  ..........0.....
	defb 000h,090h,03bh,0e4h,011h,090h,04eh,090h,062h,080h,027h,000h,000h,0e4h,000h,080h	; a712  ......N.b.'.....
	defb 03bh,0e4h,011h,080h,04eh,080h,062h,070h,027h,000h,000h,0e4h,000h,070h,03bh,0e4h	; a722  ....N.bp'....p..
	defb 011h,070h,04eh,070h,062h,060h,027h,000h,000h,0e4h,000h,050h,03bh,0e4h,011h,050h	; a732  .pNpb`'....P...P
	defb 04eh,050h,062h,040h,027h,000h,000h,0e4h,000h,040h,03bh,0e4h,011h,040h,04eh,040h	; a742  NPb@'....@...@N@
	defb 062h,020h,037h,000h,000h,0e4h,000h,030h,03bh,0e4h,011h,020h,04eh,020h,062h,010h	; a752  b 7....0... N b.
	defb 027h,000h,000h,0ffh,0feh,002h,0e2h,001h,0c2h,0f0h,0c3h,0f0h,0c5h,0f0h,0c2h,0b0h	; a762  '...............
	defb 0c3h,0b0h,0c4h,0c0h,000h,000h,0c2h,000h,0c3h,000h,0c4h,000h,0c5h,000h,0a2h,008h	; a772  ................
	defb 0b3h,008h,0b4h,008h,0b5h,008h,092h,000h,0a2h,0a0h,0a3h,040h,0a3h,0e0h,0a4h,080h	; a782  ...........@....
	defb 0a5h,020h,082h,000h,093h,000h,094h,000h,095h,000h,082h,008h,083h,008h,084h,008h	; a792  . ..............
	defb 085h,008h,073h,000h,074h,000h,075h,000h,052h,008h,053h,008h,054h,008h,055h,008h	; a7a2  ..s.t.u.R.S.T.U.
	defb 042h,000h,043h,000h,044h,000h,045h,000h,0ffh,0feh,002h,0eeh,001h,0e2h,001h,091h	; a7b2  B.C.D.E.........
	defb 073h,091h,060h,091h,043h,091h,034h,091h,030h,091h,020h,091h,01ch,000h,000h,0fbh	; a7c2  s.`.C.4.0. .....
	defb 002h,0bfh,0a7h,081h,073h,081h,060h,081h,043h,081h,034h,081h,030h,081h,020h,081h	; a7d2  ....s.`.C.4.0. .
	defb 01ch,000h,000h,071h,073h,071h,060h,071h,043h,071h,034h,071h,030h,071h,020h,071h	; a7e2  ...qsq`qCq4q0q q
	defb 01ch,000h,000h,061h,073h,061h,060h,061h,023h,061h,034h,051h,030h,051h,020h,051h	; a7f2  ...asa`a#a4Q0Q Q
	defb 01ch,000h,000h,041h,073h,041h,060h,041h,023h,041h,034h,031h,030h,031h,020h,031h	; a802  ...AsA`A#A4101 1
	defb 01ch,000h,000h,0fbh,002h,005h,0a8h,0ffh,0feh,002h,0e2h,001h,0a0h,0b9h,0b0h,0b0h	; a812  ................
	defb 0b0h,0a1h,0a0h,09ah,0a0h,098h,090h,090h,090h,08eh,000h,000h,0fbh,002h,01eh,0a8h	; a822  ................
	defb 0a0h,0b9h,0a0h,0b0h,0a0h,0a1h,090h,09ah,090h,098h,090h,090h,080h,08eh,000h,000h	; a832  ................
	defb 080h,0b9h,080h,0b0h,080h,0a1h,070h,09ah,070h,098h,060h,090h,060h,08eh,000h,000h	; a842  ......p.p.`.`...
	defb 060h,0b9h,060h,0b0h,060h,0c1h,030h,0bah,030h,0b8h,030h,0b0h,030h,0aeh,000h,000h	; a852  `.`.`.0.0.0.0...
	defb 050h,0b9h,050h,0b0h,050h,0a1h,040h,09ah,040h,098h,040h,090h,030h,08eh,000h,000h	; a862  P.P.P.@.@.@.0...
	defb 0fbh,002h,062h,0a8h,0ffh,0feh,002h,0e2h,001h,0a3h,000h,0a5h,070h,0e1h,002h,0e4h	; a872  ..b.........p...
	defb 018h,00ah,0e4h,009h,00ah,0e4h,007h,00ah,0e2h,001h,0a6h,000h,0a3h,040h,0a5h,080h	; a882  .............@..
	defb 0e1h,002h,0e4h,00eh,00ah,0e3h,004h,0e4h,01fh,090h,026h,090h,025h,090h,024h,090h	; a892  ..........&.%.$.
	defb 023h,090h,022h,090h,021h,090h,020h,090h,01fh,090h,01eh,0e3h,003h,040h,026h,040h	; a8a2  #.".!. ......@&@
	defb 025h,040h,024h,040h,023h,040h,022h,040h,021h,040h,020h,040h,01fh,040h,01eh,0ffh	; a8b2  %@$@#@"@!@ @.@..
	defb 0feh,002h,0e2h,001h,090h,0b8h,091h,080h,091h,000h,092h,080h,092h,000h,093h,000h	; a8c2  ................
	defb 070h,0b8h,071h,080h,071h,000h,072h,080h,089h,000h,073h,000h,0e2h,002h,085h,0d0h	; a8d2  p.q.q.r...s.....
	defb 085h,060h,084h,0e0h,084h,060h,083h,0e0h,083h,0c0h,083h,0a0h,083h,080h,083h,060h	; a8e2  .`...`.........`
	defb 083h,040h,083h,020h,083h,000h,082h,0f0h,082h,0d0h,082h,0b0h,082h,0a0h,065h,0d0h	; a8f2  .@. ..........e.
	defb 065h,060h,064h,0e0h,064h,060h,063h,0e0h,063h,0c0h,063h,0a0h,063h,080h,063h,060h	; a902  e`d.d`c.c.c.c.c`
	defb 063h,040h,063h,020h,063h,000h,052h,0f0h,052h,0d0h,042h,0b0h,042h,0a0h,0ffh,0feh	; a912  c@c c.R.R.B.B...
	defb 002h,0e3h,002h,0e4h,01dh,090h,01eh,090h,01fh,090h,020h,090h,021h,090h,022h,090h	; a922  .......... .!.".
	defb 023h,090h,024h,080h,025h,080h,026h,080h,027h,080h,028h,080h,029h,080h,02ah,080h	; a932  #.$.%.&.'.(.).*.
	defb 02bh,080h,02ch,080h,02dh,080h,02eh,070h,02fh,070h,030h,070h,031h,070h,032h,070h	; a942  +.,.-..p/p0p1p2p
	defb 033h,060h,034h,060h,035h,060h,036h,060h,037h,060h,038h,060h,039h,060h,03ah,060h	; a952  3`4`5`6`7`8`9`:`
	defb 03bh,060h,03ch,050h,03dh,050h,03eh,050h,03fh,0ffh,0feh,002h,0e2h,002h,092h,0a0h	; a962  .`<P=P>P?.......
	defb 092h,0b0h,092h,0d0h,092h,0f0h,093h,000h,093h,020h,093h,040h,093h,060h,093h,080h	; a972  ......... .@.`..
	defb 093h,0a0h,093h,0c0h,093h,0e0h,094h,060h,094h,0e0h,095h,060h,095h,0d0h,062h,0a0h	; a982  .......`...`..b.
	defb 062h,0b0h,062h,0d0h,062h,0f0h,063h,000h,063h,020h,063h,040h,063h,060h,063h,080h	; a992  b.b.b.c.c c@c`c.
	defb 063h,0a0h,063h,0c0h,063h,0e0h,064h,060h,064h,0e0h,065h,060h,065h,0d0h,0ffh,0feh	; a9a2  c.c.c.d`d.e`e...
	defb 002h,0e2h,001h,061h,03bh,071h,03ch,071h,03dh,081h,03eh,081h,03fh,0e2h,003h,091h	; a9b2  ...a.q<q=.>.?...
	defb 040h,091h,046h,0a1h,050h,0a1h,050h,0b1h,060h,0a1h,080h,091h,081h,091h,080h,081h	; a9c2  @.F.P.P.`.......
	defb 081h,081h,080h,071h,081h,071h,080h,061h,080h,061h,080h,051h,080h,0e2h,00ah,031h	; a9d2  ...q.q.a.a.Q...1
	defb 080h,0ffh,0feh,002h,0eeh,004h,0e2h,001h,000h,000h,051h,03bh,061h,03ch,071h,03dh	; a9e2  ..........Q.a<q=
	defb 081h,03eh,091h,03fh,0e2h,003h,0a1h,040h,0a1h,046h,0a1h,050h,0b1h,060h,0b1h,070h	; a9f2  .>.?...@.F.P.`.p
	defb 0b1h,080h,0a1h,081h,091h,080h,081h,081h,071h,080h,061h,081h,051h,080h,041h,080h	; aa02  ........q.a.Q.A.
	defb 031h,080h,021h,080h,0e2h,00ah,021h,080h,0ffh,0feh,002h,0e3h,001h,0e4h,019h,090h	; aa12  1.!...!.........
	defb 029h,0e4h,018h,080h,030h,0e4h,017h,090h,02dh,0e4h,016h,0a0h,02bh,0e4h,015h,090h	; aa22  )...0...-...+...
	defb 02dh,0e4h,014h,090h,02ch,0e4h,013h,090h,02fh,0e4h,012h,090h,028h,0fbh,003h,01fh	; aa32  -...,.../...(...
	defb 0aah,0e4h,011h,070h,029h,0e4h,010h,080h,030h,0e4h,00fh,080h,02dh,0e4h,00eh,070h	; aa42  ...p)...0...-..p
	defb 02bh,0e4h,00dh,070h,02dh,0e4h,00ch,070h,02ch,0e4h,00bh,070h,02fh,0e4h,00ah,060h	; aa52  +..p-..p,..p/..`
	defb 028h,0e4h,009h,060h,029h,0e4h,008h,060h,030h,0e4h,007h,060h,02dh,0e4h,006h,060h	; aa62  (..`)..`0..`-..`
	defb 02bh,0e4h,005h,060h,02dh,0e4h,004h,060h,02ch,0e4h,003h,040h,02fh,0e4h,002h,040h	; aa72  +..`-..`,..@/..@
	defb 028h,0e4h,009h,040h,029h,0e4h,008h,040h,030h,0e4h,007h,040h,02dh,0e4h,006h,040h	; aa82  (..@)..@0..@-..@
	defb 02bh,0e4h,005h,040h,02dh,0e4h,004h,030h,02ch,0e4h,003h,030h,02fh,0e4h,002h,030h	; aa92  +..@-..0,..0/..0
	defb 028h,0e4h,009h,030h,029h,0e4h,008h,030h,030h,0e4h,007h,030h,02dh,0e4h,006h,030h	; aaa2  (..0)..00..0-..0
	defb 02bh,0ffh,0feh,002h,0e2h,001h,084h,080h,0a0h,04eh,0a0h,058h,0a0h,054h,0a0h,052h	; aab2  +........N.X.T.R
	defb 090h,057h,090h,05ah,090h,056h,090h,04eh,090h,058h,090h,054h,090h,052h,090h,057h	; aac2  .W.Z.V.N.X.T.R.W
	defb 090h,05ah,090h,056h,0fbh,002h,0c8h,0aah,090h,04eh,090h,058h,090h,054h,090h,052h	; aad2  .Z.V.....N.X.T.R
	defb 090h,057h,090h,05ah,090h,056h,070h,04eh,070h,058h,070h,054h,060h,052h,060h,057h	; aae2  .W.Z.VpNpXpT`R`W
	defb 060h,05ah,060h,056h,040h,04eh,040h,058h,040h,054h,040h,052h,040h,057h,040h,05ah	; aaf2  `Z`V@N@X@T@R@W@Z
	defb 040h,056h,020h,04eh,020h,058h,020h,054h,020h,052h,020h,057h,020h,05ah,020h,056h	; ab02  @V N X T R W Z V
	defb 0ffh,0feh,002h,0f9h,023h,0abh,0ffh,0feh,002h,0eeh,003h,0e0h,001h,0f9h,023h,0abh	; ab12  ....#.........#.
	defb 0ffh,0e2h,001h,0a1h,003h,0a1h,002h,0a1h,002h,0a1h,003h,0a1h,002h,0a1h,001h,091h	; ab22  ................
	defb 001h,091h,001h,091h,001h,091h,000h,091h,002h,091h,001h,081h,000h,081h,002h,081h	; ab32  ................
	defb 000h,081h,001h,081h,000h,081h,001h,071h,001h,071h,001h,071h,000h,071h,001h,071h	; ab42  .......q.q.q.q.q
	defb 001h,071h,000h,061h,000h,060h,0feh,061h,001h,061h,000h,061h,002h,060h,0feh,051h	; ab52  .q.a.`.a.a.a.`.Q
	defb 001h,051h,001h,051h,000h,050h,0feh,051h,000h,051h,000h,0fah,0ffh,0feh,002h,0f9h	; ab62  .Q.Q.P.Q.Q......
	defb 07fh,0abh,0ffh,0feh,002h,0eeh,002h,0e0h,001h,0f9h,07fh,0abh,0ffh,0e2h,002h,090h	; ab72  ................
	defb 081h,090h,081h,090h,080h,080h,081h,080h,080h,080h,081h,070h,080h,070h,081h,070h	; ab82  ...........p.p.p
	defb 080h,060h,081h,060h,080h,060h,080h,050h,080h,050h,080h,050h,080h,050h,07fh,050h	; ab92  .`.`.`.P.P.P.P.P
	defb 080h,050h,080h,050h,080h,040h,07fh,040h,080h,040h,07fh,040h,080h,040h,07fh,040h	; aba2  .P.P.@.@.@.@.@.@
	defb 080h,040h,080h,0fah,0ffh,0feh,002h,0e2h,003h,071h,039h,081h,03ah,081h,03bh,081h	; abb2  .@.......q9.:...
	defb 03ch,091h,03dh,091h,03eh,091h,03fh,0e2h,003h,0a1h,040h,0a1h,046h,0b1h,050h,0b1h	; abc2  <.=.>.?...@.F.P.
	defb 050h,0c1h,060h,0b1h,080h,0a1h,081h,0a1h,080h,091h,081h,091h,080h,081h,081h,081h	; abd2  P.`.............
	defb 080h,071h,080h,071h,080h,061h,080h,0e2h,00ah,041h,080h,0ffh,0feh,002h,0eeh,004h	; abe2  .q.q.a...A......
	defb 0e2h,003h,000h,000h,061h,039h,071h,03ah,071h,03bh,071h,03ch,081h,03dh,081h,03eh	; abf2  ....a9q:q.q<.=.>
	defb 081h,03fh,0e2h,003h,091h,040h,0a1h,046h,0b1h,050h,0c1h,060h,0c1h,070h,0c1h,080h	; ac02  .?...@.F.P.`.p..
	defb 0b1h,081h,0a1h,080h,091h,081h,081h,080h,071h,081h,061h,080h,051h,080h,041h,080h	; ac12  ........q.a.Q.A.
	defb 031h,080h,0e2h,00ah,031h,080h,0ffh,0feh,002h,0e2h,001h,0a3h,000h,0a5h,070h,0e1h	; ac22  1...1.........p.
	defb 002h,0e4h,018h,00ah,0e4h,009h,00ah,0e4h,007h,00ah,0e2h,001h,0a6h,000h,0a3h,040h	; ac32  ...............@
	defb 0a5h,080h,0e1h,002h,0e4h,00eh,00ah,0e3h,004h,0e4h,01fh,090h,026h,090h,025h,090h	; ac42  ............&.%.
	defb 024h,090h,023h,090h,022h,090h,021h,090h,020h,090h,01fh,090h,01eh,0e3h,003h,040h	; ac52  $.#.".!. ......@
	defb 026h,040h,025h,040h,024h,040h,023h,040h,022h,040h,021h,040h,020h,040h,01fh,040h	; ac62  &@%@$@#@"@!@ @.@
	defb 01eh,0ffh,0ffh,0b5h,0ach,0dbh,0ach,0e2h,0ach,0f9h,0ach,00ch,0adh,01dh,0adh,034h	; ac72  ...............4
	defb 0adh,04bh,0adh,05ch,0adh,06dh,0adh,07eh,0adh,08fh,0adh,0a6h,0adh,0bdh,0adh,046h	; ac82  .K.\.m.~.......F
	defb 0aeh,0d4h,0adh,0dbh,0adh,0e2h,0adh,000h,0aeh,007h,0aeh,00eh,0aeh,015h,0aeh,01ch	; ac92  ................
	defb 0aeh,023h,0aeh,02ah,0aeh,0e9h,0adh,0f0h,0adh,0f7h,0adh,031h,0aeh,038h,0aeh,03fh	; aca2  .#.*.......1.8.?
	defb 0aeh,0cch,0ach,0ffh,0c0h,0feh,02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h	; acb2  ......-.-.-.-.-.
	defb 02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,00fh,0c0h,0feh,02dh,0a5h,02dh	; acc2  -.-.-.-.-....-.-
	defb 0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,030h,000h,0feh,02eh,0a5h,03ch,0a5h	; acd2  .-.-.-.-.0....<.
	defb 0ffh,0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,013h,0b1h,0f5h,0b1h,003h	; ace2  ..@.............
	defb 0b3h,027h,0b4h,0f1h,0b4h,0d9h,0b5h,0cfh,0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h	; acf2  .'.......@......
	defb 07bh,0b0h,0e7h,0b0h,07bh,0b1h,0edh,0b1h,04bh,0b2h,08fh,0c0h,040h,000h,0b0h,001h	; ad02  {...{...K...@...
	defb 0b0h,0b4h,0b6h,053h,0b3h,0f1h,0b8h,088h,0b7h,06eh,0bah,0ffh,0c0h,040h,000h,0b0h	; ad12  ...S.....n...@..
	defb 001h,0b0h,002h,0b0h,003h,0b0h,005h,0b1h,008h,0b2h,019h,0b3h,001h,0b4h,06fh,0b4h	; ad22  ..............o.
	defb 091h,0b5h,0ffh,0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,0c1h,0b0h,080h	; ad32  ....@...........
	defb 0b1h,06dh,0b2h,0f6h,0b2h,089h,0b3h,033h,0b4h,08fh,0c0h,040h,000h,0b0h,001h,0b0h	; ad42  .m.....3...@....
	defb 07bh,0b1h,0f2h,0b2h,029h,0b4h,04dh,0b5h,062h,0b7h,08fh,0c0h,040h,000h,0b0h,001h	; ad52  {...).M.b...@...
	defb 0b0h,045h,0b2h,0b8h,0b4h,0c4h,0b6h,067h,0b8h,0c0h,0b9h,08fh,0c0h,040h,000h,0b0h	; ad62  .E.....g.....@..
	defb 001h,0b0h,0fah,0b0h,0ech,0b1h,002h,0b3h,03ch,0b4h,023h,0b5h,08fh,0c0h,040h,000h	; ad72  ........<.#...@.
	defb 0b0h,001h,0b0h,0b0h,0b0h,061h,0b1h,091h,0b2h,0bbh,0b3h,078h,0b6h,0ffh,0c0h,040h	; ad82  .....a.....x...@
	defb 06fh,0b5h,070h,0b5h,071h,0b5h,072h,0b5h,03bh,0b6h,005h,0b7h,0fdh,0b7h,091h,0b8h	; ad92  o.p.q.r.........
	defb 02fh,0b9h,0e4h,0b9h,0ffh,0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,09eh	; ada2  /.....@.........
	defb 0b0h,03ch,0b1h,05ch,0b3h,0f9h,0b4h,00ch,0b5h,0afh,0b6h,0ffh,0c0h,040h,070h,0b8h	; adb2  .<.\.........@p.
	defb 071h,0b8h,072h,0b8h,073h,0b8h,0c6h,0b8h,01ch,0b9h,0beh,0b9h,011h,0bah,0b7h,0bah	; adc2  q.r.s...........
	defb 074h,0bbh,060h,000h,010h,03dh,0a5h,072h,0a5h,060h,000h,010h,0a3h,0a5h,0a9h,0a5h	; add2  t.`..=.r.`......
	defb 060h,000h,010h,0ebh,0a5h,022h,0a6h,060h,000h,002h,057h,0a6h,064h,0a6h,060h,000h	; ade2  `....".`..W.d.`.
	defb 002h,057h,0a6h,064h,0a6h,0e0h,000h,030h,0b7h,0abh,0eeh,0abh,029h,0ach,060h,000h	; adf2  .W.d...0....).`.
	defb 010h,073h,0a6h,0cch,0a6h,060h,000h,030h,0ffh,0a6h,066h,0a7h,060h,000h,030h,0ffh	; ae02  .s...`.0..f.`.0.
	defb 0a6h,066h,0a7h,060h,000h,001h,0bbh,0a7h,01ah,0a8h,060h,000h,020h,077h,0a8h,0c2h	; ae12  .f.`......`. w..
	defb 0a8h,060h,000h,020h,021h,0a9h,06ch,0a9h,060h,000h,008h,0b1h,0a9h,0e4h,0a9h,060h	; ae22  .`. !.l.`......`
	defb 000h,028h,01bh,0aah,0b4h,0aah,060h,000h,030h,013h,0abh,019h,0abh,060h,000h,030h	; ae32  .(....`.0....`.0
	defb 06fh,0abh,075h,0abh,080h,000h,001h,074h,0ach,000h,000h,000h,000h,000h,000h,000h	; ae42  o.u....t........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aea2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aeb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aec2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aed2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aee2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aef2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afa2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afe2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aff2  ..............
