; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - son2 (se ejecuta en 0x9000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9125  (293 bytes)
; ======================================================================


L_9000:
	jp L_9026		;9000
L_9003:
	jp L_9017		;9003
L_9006:
	call L_9057		;9006
L_9009:
	call L_900F		;9009
	jp L_9208		;900c
L_900F:
	ld hl,0c0a6h		;900f
	ld a,(hl)			;9012
	and a			;9013
	ret z			;9014
	dec (hl)			;9015
	ret			;9016
L_9017:
	cp 001h		;9017
	jp nz,L_903E		;9019
	ld a,002h		;901c
	ld (0c0a6h),a		;901e
	ld a,001h		;9021
	jp L_903E		;9023
L_9026:
	ld hl,0bd00h		;9026
	ld de,0bd01h		;9029
	ld bc,002ffh		;902c
	ld (hl),000h		;902f
	ldir		;9031
	ld a,0bfh		;9033
	ld (0be17h),a		;9035
	ld e,a			;9038
	ld a,007h		;9039
	jp 08028h		;903b   ; -> carg2 escribe_psg
L_903E:
	push hl			;903e
	push bc			;903f
	push af			;9040
	ld b,008h		;9041
	ld c,a			;9043
	ld hl,0c091h		;9044
L_9047:
	ld a,(hl)			;9047
	and a			;9048
	jr z,L_9052		;9049
	inc l			;904b
	djnz L_9047		;904c
	pop af			;904e
	pop bc			;904f
	pop hl			;9050
	ret			;9051
L_9052:
	ld (hl),c			;9052
	pop af			;9053
	pop bc			;9054
	pop hl			;9055
	ret			;9056
L_9057:
	ld b,008h		;9057
L_9059:
	ld hl,0c091h		;9059
L_905C:
	ld a,(hl)			;905c
	and a			;905d
	call nz,L_9065		;905e
	inc hl			;9061
	djnz L_905C		;9062
	ret			;9064
L_9065:
	ld (hl),000h		;9065
	push hl			;9067
	push bc			;9068
	call L_906F		;9069
	pop bc			;906c
	pop hl			;906d
	ret			;906e
L_906F:
	ld c,a			;906f
	cp 080h		;9070
	jp z,L_9155		;9072
	cp 081h		;9075
	jp z,L_9198		;9077
	ld hl,0be05h		;907a
	ld (hl),c			;907d
	ld hl,0a85dh		;907e
	ld a,c			;9081
	add a,c			;9082
	ld e,a			;9083
	ld d,000h		;9084
	add hl,de			;9086
	ld e,(hl)			;9087
	inc hl			;9088
	ld d,(hl)			;9089
	ex de,hl			;908a
	ld de,0be06h		;908b
	ld bc,0000ch		;908e
	ldir		;9091
	ld ix,0be08h		;9093
	ld hl,0be06h		;9097
	bit 7,(hl)		;909a
	jp z,L_90AB		;909c
	inc hl			;909f
	ld a,(hl)			;90a0
	ld hl,0bd01h		;90a1
	call L_9105		;90a4
	inc ix		;90a7
	inc ix		;90a9
L_90AB:
	ld hl,0be06h		;90ab
	bit 6,(hl)		;90ae
	jp z,L_90BF		;90b0
	inc hl			;90b3
	ld a,(hl)			;90b4
	ld hl,0bd35h		;90b5
	call L_9105		;90b8
	inc ix		;90bb
	inc ix		;90bd
L_90BF:
	ld hl,0be06h		;90bf
	bit 5,(hl)		;90c2
	jp z,L_90D3		;90c4
	inc hl			;90c7
	ld a,(hl)			;90c8
	ld hl,0bd69h		;90c9
	call L_9105		;90cc
	inc ix		;90cf
	inc ix		;90d1
L_90D3:
	ld hl,0be06h		;90d3
	bit 4,(hl)		;90d6
	jp z,L_90E7		;90d8
L_90DB:
	inc hl			;90db
	ld a,(hl)			;90dc
	ld hl,0bd9dh		;90dd
	call L_9105		;90e0
	inc ix		;90e3
	inc ix		;90e5
L_90E7:
	ld hl,0be06h		;90e7
	bit 3,(hl)		;90ea
	ret z			;90ec
	ld de,0bd9ch		;90ed
	ld a,(de)			;90f0
	ld b,a			;90f1
	or b			;90f2
	jp z,L_90FE		;90f3
	inc hl			;90f6
	ld a,(hl)			;90f7
	ld hl,0bdd1h		;90f8
	jp L_9105		;90fb
L_90FE:
	set 4,(hl)		;90fe
	res 3,(hl)		;9100
	jp L_90DB		;9102
L_9105:
	ld b,(hl)			;9105
	cp b			;9106
	ret c			;9107
	ex de,hl			;9108
	ld (de),a			;9109
	dec de			;910a
	ld hl,0be05h		;910b
	ld a,(hl)			;910e
	ld (de),a			;910f
	inc de			;9110
	inc de			;9111
	ld a,(ix+000h)		;9112
	ld (de),a			;9115
	inc de			;9116
	ld a,(ix+001h)		;9117
	ld (de),a			;911a
	inc de			;911b
	ld hl,09125h		;911c
	ld bc,00030h		;911f
	ldir		;9122
	ret			;9124

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9125..0x9155  (48 bytes)
DATA_9125:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9125  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9135  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9145  ................

; ======================================================================
; CODIGO 0x9155..0x91a0  (75 bytes)
; ======================================================================


L_9155:
	ld hl,0be04h		;9155
	bit 1,(hl)		;9158
	ld b,000h		;915a
	jr nz,L_9160		;915c
	ld b,001h		;915e
L_9160:
	res 1,(hl)		;9160
	res 4,(hl)		;9162
	ld a,(0be04h)		;9164
	set 3,a		;9167
	ld (0be04h),a		;9169
	ld a,(0bd0dh)		;916c
	ld e,a			;916f
	ld a,(0be20h)		;9170
	and 00fh		;9173
	or e			;9175
	ld (0bd0dh),a		;9176
	ld a,(0bd41h)		;9179
	ld e,a			;917c
	ld a,(0be20h)		;917d
	and 0f0h		;9180
	rrca			;9182
	rrca			;9183
	rrca			;9184
	rrca			;9185
	or e			;9186
	ld (0bd41h),a		;9187
	ld a,(0bd75h)		;918a
	ld e,a			;918d
	ld a,(0be20h)		;918e
	and 00fh		;9191
	or e			;9193
	ld (0bd75h),a		;9194
	ret			;9197
L_9198:
	ld hl,0be04h		;9198
	res 6,(hl)		;919b
	set 1,(hl)		;919d
	ret			;919f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x91a0..0x9208  (104 bytes)
DATA_91A0:
	defb 021h,004h,0beh,0cbh,04eh,006h,000h,020h,002h,006h,001h,0cbh,08eh,0cbh,05eh,028h	; 91a0  !...N.. ......^(
	defb 004h,0cbh,09eh,0cbh,0c6h,078h,0b7h,0c0h,021h,00dh,0bdh,07eh,00fh,00fh,00fh,00fh	; 91b0  .....x..!..~....
	defb 077h,021h,041h,0bdh,07eh,00fh,00fh,00fh,00fh,077h,021h,075h,0bdh,07eh,00fh,00fh	; 91c0  w!A.~....w!u.~..
	defb 00fh,00fh,077h,0c9h,021h,004h,0beh,0cbh,04eh,006h,000h,028h,002h,006h,001h,0cbh	; 91d0  ..w.!...N..(....
	defb 0ceh,0cbh,046h,028h,004h,0cbh,086h,0cbh,0deh,078h,0b7h,0c0h,021h,00dh,0bdh,07eh	; 91e0  ..F(.....x..!..~
	defb 007h,007h,007h,007h,077h,021h,041h,0bdh,07eh,007h,007h,007h,007h,077h,021h,075h	; 91f0  ....w!A.~....w!u
	defb 0bdh,07eh,007h,007h,007h,007h,077h,0c9h	; 9200  .~....w.

; ======================================================================
; CODIGO 0x9208..0x9295  (141 bytes)
; ======================================================================


L_9208:
	ld a,(0be17h)		;9208
	call L_9F3F		;920b
	ld a,(0be04h)		;920e
	bit 1,a		;9211
	jp nz,L_928D		;9213
	ld a,(0be04h)		;9216
	bit 0,a		;9219
	call nz,L_98B0		;921b
	ld a,(0be04h)		;921e
	bit 5,a		;9221
	call nz,L_9991		;9223
	ld a,(0be04h)		;9226
	bit 6,a		;9229
	ret nz			;922b
	call L_9E13		;922c
	call L_9F5C		;922f
	ld a,001h		;9232
	ld (0be18h),a		;9234
	ld ix,0bd00h		;9237
	call L_926F		;923b
	ld a,002h		;923e
	ld (0be18h),a		;9240
	ld ix,0bd34h		;9243
	call L_926F		;9247
	ld a,004h		;924a
	ld (0be18h),a		;924c
	ld ix,0bd68h		;924f
	call L_926F		;9253
	ld a,008h		;9256
	ld (0be18h),a		;9258
	ld ix,0bd9ch		;925b
	call L_926F		;925f
	ld a,010h		;9262
	ld (0be18h),a		;9264
	ld ix,0bdd0h		;9267
	call L_926F		;926b
	ret			;926e
L_926F:
	ld a,(ix+000h)		;926f
	or a			;9272
	jp nz,L_92CA		;9273
	ld a,(0be18h)		;9276
	cp 002h		;9279
	jp z,L_9287		;927b
	cp 004h		;927e
	jp z,L_928A		;9280
	ret nc			;9283
	jp L_A041		;9284
L_9287:
	jp L_A0B4		;9287
L_928A:
	jp L_A11F		;928a
L_928D:
	ld a,0bfh		;928d
	ld (0be17h),a		;928f
	jp L_92B2		;9292

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9295..0x92b2  (29 bytes)
DATA_9295:
	defb 0ddh,021h,000h,0bdh,0cdh,0bdh,092h,0ddh,021h,034h,0bdh,0cdh,0bdh,092h,0ddh,021h	; 9295  .!......!4.....!
	defb 068h,0bdh,0cdh,0bdh,092h,03ah,004h,0beh,0cbh,0e7h,032h,004h,0beh	; 92a5  h....:....2..

; ======================================================================
; CODIGO 0x92b2..0x92bd  (11 bytes)
; ======================================================================


L_92B2:
	ld de,0be1bh		;92b2
	ld a,(de)			;92b5
	and 01fh		;92b6
	ld (de),a			;92b8
	call L_9E13		;92b9
	ret			;92bc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x92bd..0x92ca  (13 bytes)
DATA_92BD:
	defb 0ddh,036h,00ch,000h,0ddh,07eh,00dh,0e6h,0f0h,0ddh,077h,00dh,0c9h	; 92bd  .6...~....w..

; ======================================================================
; CODIGO 0x92ca..0x936e  (164 bytes)
; ======================================================================


L_92CA:
	dec (ix+004h)		;92ca
	jp nz,L_953F		;92cd
	ld l,(ix+002h)		;92d0
	ld h,(ix+003h)		;92d3
L_92D6:
	ld a,(hl)			;92d6
	cp 0ffh		;92d7
	jp z,L_99A9		;92d9
	cp 0d0h		;92dc
	jp c,L_92E8		;92de
	call L_9A17		;92e1
	inc hl			;92e4
	jp L_92D6		;92e5
L_92E8:
	bit 0,(ix+009h)		;92e8
	jp nz,L_92FF		;92ec
	bit 1,(ix+009h)		;92ef
	jp nz,L_937A		;92f3
	ld a,(ix+009h)		;92f6
	and 01ch		;92f9
	jp nz,L_93F4		;92fb
	ret			;92fe
L_92FF:
	ld a,(hl)			;92ff
	and 00fh		;9300
	ld b,a			;9302
	ld a,(ix+014h)		;9303
	jp z,L_930D		;9306
	ld e,a			;9309
L_930A:
	add a,e			;930a
	djnz L_930A		;930b
L_930D:
	ld (ix+004h),a		;930d
	ld a,(hl)			;9310
	and 0f0h		;9311
	rrca			;9313
	rrca			;9314
	rrca			;9315
	rrca			;9316
	call L_98A8		;9317
	bit 7,(ix+009h)		;931a
	ret nz			;931e
	cp 00ch		;931f
	jp nc,L_9365		;9321
	ld hl,0936eh		;9324
	ld e,a			;9327
	ld d,000h		;9328
	add hl,de			;932a
	ld l,(hl)			;932b
	ld h,000h		;932c
	ld a,(ix+016h)		;932e
	or a			;9331
	jp z,L_9339		;9332
	ld b,a			;9335
L_9336:
	add hl,hl			;9336
	djnz L_9336		;9337
L_9339:
	ld (ix+010h),l		;9339
	ld (ix+011h),h		;933c
	ld e,(ix+015h)		;933f
	ld a,(0be04h)		;9342
	and 021h		;9345
	call nz,L_997C		;9347
	ld (ix+012h),e		;934a
	ld a,(ix+00dh)		;934d
	and 0f0h		;9350
	ld (ix+00dh),a		;9352
	ld a,(0be04h)		;9355
	and 042h		;9358
	jp nz,L_947C		;935a
	set 1,(ix+00dh)		;935d
	call L_947C		;9361
	ret			;9364
L_9365:
	ld a,(ix+00dh)		;9365
	and 0f0h		;9368
	ld (ix+00dh),a		;936a
	ret			;936d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x936e..0x937a  (12 bytes)
DATA_936E:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h	; 936e  jd^YTOJFB?.8

; ======================================================================
; CODIGO 0x937a..0x9a2c  (1714 bytes)
; ======================================================================


L_937A:
	ld a,(ix+00dh)		;937a
	and 003h		;937d
	jp z,L_93E5		;937f
	cp 001h		;9382
	jp z,L_93C2		;9384
	ld a,(hl)			;9387
	bit 6,(ix+00eh)		;9388
	jp nz,L_93AC		;938c
	bit 5,(ix+00eh)		;938f
	jp nz,L_93B2		;9393
	and 0f0h		;9396
	ld b,a			;9398
	xor (hl)			;9399
	ld d,a			;939a
	inc hl			;939b
	ld a,(hl)			;939c
	ld (ix+010h),a		;939d
	ld (ix+011h),d		;93a0
	ld a,b			;93a3
	rrca			;93a4
	rrca			;93a5
	rrca			;93a6
	rrca			;93a7
	ld b,a			;93a8
	jp L_93C6		;93a9
L_93AC:
	ld (ix+010h),a		;93ac
	jp L_93D4		;93af
L_93B2:
	and 0f0h		;93b2
	rrca			;93b4
	rrca			;93b5
	rrca			;93b6
	rrca			;93b7
	ld b,a			;93b8
	ld a,(hl)			;93b9
	and 00fh		;93ba
	ld (ix+011h),a		;93bc
	jp L_93C6		;93bf
L_93C2:
	ld a,(hl)			;93c2
	and 00fh		;93c3
	ld b,a			;93c5
L_93C6:
	bit 2,(ix+00dh)		;93c6
	jp z,L_93CF		;93ca
	ld b,010h		;93cd
L_93CF:
	inc b			;93cf
	inc b			;93d0
	ld (ix+012h),b		;93d1
L_93D4:
	ld e,(ix+012h)		;93d4
	ld a,(0be04h)		;93d7
	and 021h		;93da
	call nz,L_997C		;93dc
	ld (ix+012h),e		;93df
	call L_947C		;93e2
L_93E5:
	bit 7,(ix+009h)		;93e5
	ret nz			;93e9
	call L_98A8		;93ea
	ld a,(ix+013h)		;93ed
	ld (ix+004h),a		;93f0
	ret			;93f3
L_93F4:
	set 7,(ix+009h)		;93f4
	call L_92FF		;93f8
	ld b,a			;93fb
	call L_942B		;93fc
	ld a,b			;93ff
	add a,a			;9400
	ld e,a			;9401
	ld d,000h		;9402
	add hl,de			;9404
	ld e,(hl)			;9405
	inc hl			;9406
	ld d,(hl)			;9407
	ex de,hl			;9408
	ld a,(hl)			;9409
L_940A:
	set 1,(ix+009h)		;940a
	call L_92D6		;940e
	res 1,(ix+009h)		;9411
	res 7,(ix+009h)		;9415
	ld a,(ix+013h)		;9419
	ld (ix+019h),a		;941c
	inc hl			;941f
	ld (ix+017h),l		;9420
	ld (ix+018h),h		;9423
	set 0,(ix+00eh)		;9426
	ret			;942a
L_942B:
	bit 2,(ix+009h)		;942b
	jp nz,L_9440		;942f
	bit 3,(ix+009h)		;9432
	jp nz,L_9455		;9436
	bit 4,(ix+009h)		;9439
	jp nz,L_9468		;943d
L_9440:
	ld a,(ix+030h)		;9440
	cp 000h		;9443
	jp z,L_944D		;9445
	cp 001h		;9448
	jp z,L_9451		;944a
L_944D:
	ld hl,0a134h		;944d
	ret			;9450
L_9451:
	ld hl,0a134h		;9451
	ret			;9454
L_9455:
	ld a,(ix+030h)		;9455
	cp 000h		;9458
	jr z,L_9460		;945a
	cp 001h		;945c
	jr z,L_9464		;945e
L_9460:
	ld hl,0a134h		;9460
	ret			;9463
L_9464:
	ld hl,0a134h		;9464
	ret			;9467
L_9468:
	ld a,(ix+030h)		;9468
	cp 000h		;946b
	jr z,L_9474		;946d
	cp 001h		;946f
	jp z,L_9478		;9471
L_9474:
	ld hl,0a134h		;9474
	ret			;9477
L_9478:
	ld hl,0a134h		;9478
	ret			;947b
L_947C:
	call L_965D		;947c
	res 4,(ix+00eh)		;947f
	bit 4,(ix+00dh)		;9483
	jp z,L_948E		;9487
	set 6,(ix+00dh)		;948a
L_948E:
	ld a,(0be04h)		;948e
	bit 3,a		;9491
	jr z,L_94A8		;9493
	set 6,(ix+00fh)		;9495
	ld a,(0be18h)		;9499
	cp 004h		;949c
	jr nz,L_94A8		;949e
	ld a,(0be04h)		;94a0
	res 3,a		;94a3
	ld (0be04h),a		;94a5
L_94A8:
	res 5,(ix+00dh)		;94a8
	ld a,(ix+00fh)		;94ac
	and 0d7h		;94af
	ld (ix+00fh),a		;94b1
	xor a			;94b4
	ld (ix+01dh),a		;94b5
	ld (ix+01eh),a		;94b8
	res 5,(ix+02bh)		;94bb
	res 3,(ix+02bh)		;94bf
	ld (ix+01fh),a		;94c3
	ld (ix+020h),a		;94c6
	set 2,(ix+00fh)		;94c9
	ld a,(ix+012h)		;94cd
	bit 7,(ix+00eh)		;94d0
	jp z,L_94DE		;94d4
	ld e,(ix+015h)		;94d7
	sub e			;94da
	call m,L_953D		;94db
L_94DE:
	ld (ix+00ch),a		;94de
	set 1,(ix+02bh)		;94e1
	bit 2,(ix+00dh)		;94e5
	ret nz			;94e9
	bit 0,(ix+02bh)		;94ea
	jr z,L_94FD		;94ee
	res 2,(ix+02bh)		;94f0
	res 1,(ix+02bh)		;94f4
	res 2,(ix+00fh)		;94f8
	ret			;94fc
L_94FD:
	bit 6,(ix+00fh)		;94fd
	jr z,L_950D		;9501
	bit 7,(ix+00fh)		;9503
	jr nz,L_9526		;9507
	res 6,(ix+00fh)		;9509
L_950D:
	bit 1,(ix+00fh)		;950d
	ret z			;9511
	ld a,(0be04h)		;9512
	bit 0,a		;9515
	jr z,L_9532		;9517
	bit 2,a		;9519
	jr z,L_9521		;951b
	set 7,(ix+00fh)		;951d
L_9521:
	res 1,(ix+00fh)		;9521
	ret			;9525
L_9526:
	res 7,(ix+00fh)		;9526
	res 6,(ix+00fh)		;952a
	set 1,(ix+00fh)		;952e
L_9532:
	ld a,(ix+025h)		;9532
	ld (ix+00ch),a		;9535
	res 2,(ix+00fh)		;9538
	ret			;953c
L_953D:
	xor a			;953d
	ret			;953e
L_953F:
	bit 0,(ix+00eh)		;953f
	jp nz,L_9634		;9543
	bit 4,(ix+00dh)		;9546
	call nz,L_9587		;954a
	bit 2,(ix+00eh)		;954d
	call nz,L_967A		;9551
	bit 0,(ix+00fh)		;9554
	call nz,L_96CF		;9558
	bit 6,(ix+02bh)		;955b
	call nz,L_97A0		;955f
	ld a,(0be04h)		;9562
	bit 0,a		;9565
	ret z			;9567
	ld a,(ix+009h)		;9568
	bit 1,a		;956b
	ret nz			;956d
	inc (ix+02bh)		;956e
	ld a,00bh		;9571
	cp (ix+02bh)		;9573
	ret nz			;9576
	xor a			;9577
	ld (ix+02bh),a		;9578
	ld b,(ix+00ch)		;957b
	dec b			;957e
	ld (ix+00ch),a		;957f
	ret m			;9582
	ld (ix+00ch),b		;9583
	ret			;9586
L_9587:
	bit 6,(ix+00dh)		;9587
	ret z			;958b
	bit 7,(ix+00dh)		;958c
	jp nz,L_95DB		;9590
	bit 5,(ix+00dh)		;9593
	jp nz,L_95B3		;9597
	ld l,(ix+010h)		;959a
	ld h,(ix+011h)		;959d
	ld b,(ix+028h)		;95a0
L_95A3:
	ld d,000h		;95a3
	ld e,(ix+027h)		;95a5
	add hl,de			;95a8
	jp nc,L_95AE		;95a9
	sbc hl,de		;95ac
L_95AE:
	djnz L_95A3		;95ae
	jp L_95F8		;95b0
L_95B3:
	ld a,(ix+00ah)		;95b3
	ld d,(ix+00bh)		;95b6
	sbc a,(ix+027h)		;95b9
	ld e,a			;95bc
	jp nc,L_95CA		;95bd
	ld a,d			;95c0
	or a			;95c1
	jr nz,L_95C9		;95c2
	ld de,00001h		;95c4
	jr L_95CA		;95c7
L_95C9:
	dec d			;95c9
L_95CA:
	ld (ix+00ah),e		;95ca
	ld (ix+00bh),d		;95cd
	dec (ix+028h)		;95d0
	ld a,(ix+028h)		;95d3
	or a			;95d6
	ret nz			;95d7
	jp L_961D		;95d8
L_95DB:
	bit 5,(ix+00dh)		;95db
	jp nz,L_9603		;95df
	ld l,(ix+010h)		;95e2
	ld h,(ix+011h)		;95e5
	ld b,(ix+028h)		;95e8
L_95EB:
	ld d,000h		;95eb
	ld e,(ix+027h)		;95ed
	sbc hl,de		;95f0
	jp nc,L_95F6		;95f2
	add hl,de			;95f5
L_95F6:
	djnz L_95EB		;95f6
L_95F8:
	ld (ix+00ah),l		;95f8
	ld (ix+00bh),h		;95fb
	set 5,(ix+00dh)		;95fe
	ret			;9602
L_9603:
	ld l,(ix+00ah)		;9603
	ld h,(ix+00bh)		;9606
	ld d,000h		;9609
	ld e,(ix+027h)		;960b
	add hl,de			;960e
	ld (ix+00ah),l		;960f
	ld (ix+00bh),h		;9612
	dec (ix+028h)		;9615
	ld a,(ix+028h)		;9618
	or a			;961b
	ret nz			;961c
L_961D:
	res 6,(ix+00dh)		;961d
	ld e,(ix+010h)		;9621
	ld d,(ix+011h)		;9624
	ld (ix+00ah),e		;9627
	ld (ix+00bh),d		;962a
	ld a,(ix+029h)		;962d
	ld (ix+028h),a		;9630
	ret			;9633
L_9634:
	dec (ix+019h)		;9634
	ret nz			;9637
	ld l,(ix+017h)		;9638
	ld h,(ix+018h)		;963b
	ld a,(hl)			;963e
	cp 0ffh		;963f
	jp z,L_964C		;9641
	set 7,(ix+009h)		;9644
	call L_940A		;9648
	ret			;964b
L_964C:
	res 0,(ix+00eh)		;964c
	xor a			;9650
	ld (ix+00ch),a		;9651
	ld a,(ix+00dh)		;9654
	and 0f0h		;9657
	ld (ix+00dh),a		;9659
	ret			;965c
L_965D:
	ld e,(ix+010h)		;965d
	ld d,(ix+011h)		;9660
	bit 1,(ix+00eh)		;9663
	jp z,L_9673		;9667
	ld a,(ix+026h)		;966a
	add a,e			;966d
	ld e,a			;966e
	jp nc,L_9673		;966f
	inc d			;9672
L_9673:
	ld (ix+00ah),e		;9673
	ld (ix+00bh),d		;9676
	ret			;9679
L_967A:
	inc (ix+01eh)		;967a
	ld a,(ix+01eh)		;967d
	ld b,(ix+00eh)		;9680
	bit 4,b		;9683
	jp nz,L_969C		;9685
	bit 3,b		;9688
	jp z,L_969C		;968a
	cp (ix+01ah)		;968d
	ret nz			;9690
	ld (ix+01eh),000h		;9691
	set 4,(ix+00eh)		;9695
	jp L_96A0		;9699
L_969C:
	cp (ix+01bh)		;969c
	ret nz			;969f
L_96A0:
	ld e,(ix+00ah)		;96a0
	ld d,(ix+00bh)		;96a3
	ld b,(ix+01ch)		;96a6
	ld a,(ix+01dh)		;96a9
	cpl			;96ac
	ld (ix+01dh),a		;96ad
	and a			;96b0
	ld a,e			;96b1
	jp nz,L_96BE		;96b2
	add a,b			;96b5
	ld e,a			;96b6
	jp nc,L_96C4		;96b7
	inc d			;96ba
	jp L_96C4		;96bb
L_96BE:
	sub b			;96be
	ld e,a			;96bf
	jp nc,L_96C4		;96c0
	dec d			;96c3
L_96C4:
	ld (ix+00ah),e		;96c4
	ld (ix+00bh),d		;96c7
	ld (ix+01eh),000h		;96ca
	ret			;96ce
L_96CF:
	bit 2,(ix+00dh)		;96cf
	ret nz			;96d3
	call L_96DB		;96d4
	ld (ix+00ch),e		;96d7
	ret			;96da
L_96DB:
	ld e,(ix+00ch)		;96db
	inc (ix+01fh)		;96de
	ld b,(ix+01fh)		;96e1
	ld a,(ix+024h)		;96e4
	cp (ix+004h)		;96e7
	call nc,L_979B		;96ea
	bit 5,(ix+00fh)		;96ed
	jp nz,L_9781		;96f1
	bit 3,(ix+00fh)		;96f4
	jp nz,L_9735		;96f8
	bit 2,(ix+00fh)		;96fb
	jp nz,L_9715		;96ff
L_9702:
	ld a,e			;9702
	inc a			;9703
	ld e,a			;9704
	cp (ix+012h)		;9705
	ret c			;9708
	set 2,(ix+00fh)		;9709
	ld e,(ix+012h)		;970d
	ld (ix+01fh),000h		;9710
	ret			;9714
L_9715:
	ld a,e			;9715
	dec a			;9716
	jp m,L_9723		;9717
	cp (ix+02ah)		;971a
	jp c,L_9723		;971d
	ld e,a			;9720
	jr L_9727		;9721
L_9723:
	ld a,(ix+02ah)		;9723
	ld e,a			;9726
L_9727:
	ld a,b			;9727
	cp (ix+021h)		;9728
	ret c			;972b
	ld (ix+01fh),000h		;972c
	set 3,(ix+00fh)		;9730
	ret			;9734
L_9735:
	bit 4,(ix+00fh)		;9735
	jp nz,L_9764		;9739
	ld a,b			;973c
	cp (ix+022h)		;973d
	ret nz			;9740
	ld a,e			;9741
	dec a			;9742
	jp m,L_975F		;9743
	cp (ix+02ah)		;9746
	jr c,L_975F		;9749
	ld e,a			;974b
	inc (ix+020h)		;974c
	ld a,(ix+020h)		;974f
	cp (ix+023h)		;9752
	ld (ix+01fh),000h		;9755
	ret nz			;9759
	set 5,(ix+00fh)		;975a
	ret			;975e
L_975F:
	ld a,(ix+02ah)		;975f
	ld e,a			;9762
	ret			;9763
L_9764:
	ld a,(ix+022h)		;9764
	ld d,a			;9767
	ld a,e			;9768
	sub d			;9769
	jp c,L_9773		;976a
	cp (ix+02ah)		;976d
	jp nc,L_9776		;9770
L_9773:
	ld a,(ix+02ah)		;9773
L_9776:
	ld e,a			;9776
	ld a,b			;9777
	cp (ix+023h)		;9778
	ret nz			;977b
	set 5,(ix+00fh)		;977c
	ret			;9780
L_9781:
	ld a,(ix+024h)		;9781
	cp (ix+004h)		;9784
	jr nc,L_978A		;9787
	ret			;9789
L_978A:
	ld a,e			;978a
	dec a			;978b
	jp m,L_9796		;978c
	cp (ix+02ah)		;978f
	jr c,L_9796		;9792
	jr L_9799		;9794
L_9796:
	ld a,(ix+02ah)		;9796
L_9799:
	ld e,a			;9799
	ret			;979a
L_979B:
	set 5,(ix+00fh)		;979b
	ret			;979f
L_97A0:
	bit 2,(ix+00dh)		;97a0
	ret nz			;97a4
	call L_97AC		;97a5
	ld (ix+00ch),e		;97a8
	ret			;97ab
L_97AC:
	ld e,(ix+00ch)		;97ac
	inc (ix+01fh)		;97af
	ld b,(ix+01fh)		;97b2
	bit 3,(ix+00fh)		;97b5
	jr nz,L_97C5		;97b9
	bit 2,(ix+00fh)		;97bb
	jp nz,L_9715		;97bf
	jp L_9702		;97c2
L_97C5:
	bit 3,(ix+02bh)		;97c5
	ret nz			;97c9
	bit 5,(ix+00fh)		;97ca
	jp nz,L_9846		;97ce
	ld a,(ix+023h)		;97d1
	ld d,a			;97d4
	bit 5,(ix+02bh)		;97d5
	ld a,(ix+02eh)		;97d9
	jr nz,L_97F8		;97dc
	set 5,(ix+02bh)		;97de
	ld a,e			;97e2
	sub (ix+02fh)		;97e3
	jr c,L_97ED		;97e6
	cp (ix+02ah)		;97e8
	jr nc,L_97F0		;97eb
L_97ED:
	ld a,(ix+02ah)		;97ed
L_97F0:
	ld (ix+020h),a		;97f0
	ld a,e			;97f3
	rlca			;97f4
	rlca			;97f5
	rlca			;97f6
	rlca			;97f7
L_97F8:
	sub d			;97f8
	jp c,L_9836		;97f9
	ld (ix+02eh),a		;97fc
	rrca			;97ff
	rrca			;9800
	rrca			;9801
	rrca			;9802
	and 00fh		;9803
	cp (ix+02ah)		;9805
	jp c,L_9836		;9808
	ld a,(ix+02eh)		;980b
	bit 3,a		;980e
	jr z,L_9814		;9810
	add a,010h		;9812
L_9814:
	rrca			;9814
	rrca			;9815
	rrca			;9816
	rrca			;9817
	and 00fh		;9818
	ld e,a			;981a
	cp (ix+02ah)		;981b
	jr nz,L_9824		;981e
L_9820:
	set 4,(ix+02bh)		;9820
L_9824:
	ld a,b			;9824
	cp (ix+022h)		;9825
	ret nz			;9828
	set 5,(ix+00fh)		;9829
	res 5,(ix+02bh)		;982d
	ld (ix+01fh),000h		;9831
	ret			;9835
L_9836:
	ld a,(ix+02ah)		;9836
	rlca			;9839
	rlca			;983a
	rlca			;983b
	rlca			;983c
	ld (ix+02eh),a		;983d
	ld a,(ix+02ah)		;9840
	ld e,a			;9843
	jr L_9820		;9844
L_9846:
	ld a,(ix+024h)		;9846
	ld d,a			;9849
	bit 5,(ix+02bh)		;984a
	ld a,(ix+02eh)		;984e
	jr nz,L_9867		;9851
	set 5,(ix+02bh)		;9853
	ld a,e			;9857
	bit 4,(ix+02bh)		;9858
	jr z,L_9863		;985c
	cp (ix+020h)		;985e
	jr nc,L_98A2		;9861
L_9863:
	rlca			;9863
	rlca			;9864
	rlca			;9865
	rlca			;9866
L_9867:
	add a,d			;9867
	ld (ix+02eh),a		;9868
	jp c,L_989A		;986b
	bit 3,a		;986e
	jr z,L_9876		;9870
	add a,010h		;9872
	jr c,L_989A		;9874
L_9876:
	rrca			;9876
	rrca			;9877
	rrca			;9878
	rrca			;9879
	and 00fh		;987a
L_987C:
	ld e,a			;987c
	bit 4,(ix+02bh)		;987d
	jr z,L_9888		;9881
	cp (ix+020h)		;9883
	jr nc,L_988D		;9886
L_9888:
	ld a,b			;9888
	cp (ix+022h)		;9889
	ret nz			;988c
L_988D:
	res 5,(ix+00fh)		;988d
	res 5,(ix+02bh)		;9891
	ld (ix+01fh),000h		;9895
	ret			;9899
L_989A:
	ld (ix+02eh),0f0h		;989a
	ld a,00fh		;989e
	jr L_987C		;98a0
L_98A2:
	set 3,(ix+030h)		;98a2
	jr L_988D		;98a6
L_98A8:
	inc hl			;98a8
	ld (ix+002h),l		;98a9
	ld (ix+003h),h		;98ac
	ret			;98af
L_98B0:
	ld hl,0be14h		;98b0
	ld de,0be12h		;98b3
	ld a,(de)			;98b6
	ld b,a			;98b7
	inc de			;98b8
	ld a,(de)			;98b9
	ld c,a			;98ba
	inc (hl)			;98bb
	ld a,(hl)			;98bc
	cp b			;98bd
	ret nz			;98be
	ld (hl),000h		;98bf
	inc hl			;98c1
	inc (hl)			;98c2
	ld a,(hl)			;98c3
	cp c			;98c4
	ret nz			;98c5
	ld hl,0be04h		;98c6
	res 0,(hl)		;98c9
	xor a			;98cb
	ld hl,0be14h		;98cc
	ld (hl),a			;98cf
	inc hl			;98d0
	ld (hl),a			;98d1
	ld de,00034h		;98d2
	ld ix,0bd00h		;98d5
	ld hl,0be04h		;98d9
	bit 2,(hl)		;98dc
	jr nz,L_98F8		;98de
	call L_99A9		;98e0
	add ix,de		;98e3
	call L_99A9		;98e5
	add ix,de		;98e8
	call L_99A9		;98ea
	add ix,de		;98ed
	call L_99A9		;98ef
	add ix,de		;98f2
	call L_99A9		;98f4
	ret			;98f7
L_98F8:
	xor a			;98f8
	ld (0bd0ch),a		;98f9
	ld a,(0bd0dh)		;98fc
	ld d,a			;98ff
	and 00fh		;9900
	ld (0be20h),a		;9902
	ld a,d			;9905
	and 0f0h		;9906
	ld (0bd0dh),a		;9908
	xor a			;990b
	ld (0bd40h),a		;990c
	ld a,(0bd41h)		;990f
	ld d,a			;9912
	and 00fh		;9913
	rlca			;9915
	rlca			;9916
	rlca			;9917
	rlca			;9918
	ld e,a			;9919
	ld a,(0be20h)		;991a
	and e			;991d
	ld (0be20h),a		;991e
	ld a,d			;9921
	and 0f0h		;9922
	ld (0bd41h),a		;9924
	xor a			;9927
	ld (0bd74h),a		;9928
	ld a,(0bd75h)		;992b
	ld d,a			;992e
	and 00fh		;992f
	ld (0be21h),a		;9931
	ld a,d			;9934
	and 0f0h		;9935
	ld (0bd75h),a		;9937
	ld de,0009ch		;993a
	ld ix,0bd00h		;993d
	add ix,de		;9941
	call L_9956		;9943
	add ix,de		;9946
	call L_9956		;9948
	ld a,(0be04h)		;994b
	res 2,a		;994e
	set 6,a		;9950
	ld (0be04h),a		;9952
	ret			;9955
L_9956:
	xor a			;9956
	ld (ix+000h),a		;9957
	ld (ix+001h),a		;995a
	ld (ix+005h),a		;995d
	ld (ix+006h),a		;9960
	ld (ix+00ah),a		;9963
	ld (ix+00bh),a		;9966
	ld (ix+00ch),a		;9969
	ld (ix+00dh),a		;996c
	ld (ix+00eh),a		;996f
	ld (ix+00fh),a		;9972
	ld (ix+029h),a		;9975
	ld (ix+02bh),a		;9978
	ret			;997b
L_997C:
	bit 2,(ix+00dh)		;997c
	jp nz,L_998E		;9980
	ld a,(0be15h)		;9983
	ld b,a			;9986
	ld a,e			;9987
	sub b			;9988
	ld e,000h		;9989
	ret m			;998b
	ld e,a			;998c
	ret			;998d
L_998E:
	ld e,000h		;998e
	ret			;9990
L_9991:
	ld hl,0be14h		;9991
	inc (hl)			;9994
	ld a,(hl)			;9995
	cp 010h		;9996
	ret nz			;9998
	ld (hl),000h		;9999
	inc hl			;999b
	dec (hl)			;999c
	ret nz			;999d
	ld hl,0be04h		;999e
	res 5,(hl)		;99a1
	ld hl,0be14h		;99a3
	ld (hl),000h		;99a6
	ret			;99a8
L_99A9:
	xor a			;99a9
	ld (ix+000h),a		;99aa
	ld (ix+001h),a		;99ad
	ld (ix+005h),a		;99b0
	ld (ix+006h),a		;99b3
	ld (ix+00ah),a		;99b6
	ld (ix+00bh),a		;99b9
	ld (ix+00ch),a		;99bc
	ld (ix+00dh),a		;99bf
	ld (ix+00eh),a		;99c2
	ld (ix+00fh),a		;99c5
	ld (ix+029h),a		;99c8
	ld (ix+02bh),a		;99cb
	call L_99E9		;99ce
	ld hl,0be1bh		;99d1
	ld a,(0be18h)		;99d4
	cp 008h		;99d7
	jp nz,L_99E6		;99d9
	res 1,(hl)		;99dc
	bit 3,(hl)		;99de
	ret z			;99e0
	res 3,(hl)		;99e1
	set 2,(hl)		;99e3
	ret			;99e5
L_99E6:
	res 3,(hl)		;99e6
	ret			;99e8
L_99E9:
	ld hl,0be21h		;99e9
	ld a,(0be18h)		;99ec
	cp 010h		;99ef
	jp z,L_9A0F		;99f1
	cp 008h		;99f4
	jp z,L_9A07		;99f6
	cp 004h		;99f9
	jp z,L_9A04		;99fb
	cp 002h		;99fe
	ret nz			;9a00
	res 3,(hl)		;9a01
	ret			;9a03
L_9A04:
	res 1,(hl)		;9a04
	ret			;9a06
L_9A07:
	ld a,(0bd68h)		;9a07
	or a			;9a0a
	ret z			;9a0b
	set 1,(hl)		;9a0c
	ret			;9a0e
L_9A0F:
	ld a,(0bd34h)		;9a0f
	or a			;9a12
	ret z			;9a13
	set 3,(hl)		;9a14
	ret			;9a16
L_9A17:
	cp 0e0h		;9a17
	jp c,L_9C9F		;9a19
	and 01fh		;9a1c
	push hl			;9a1e
	ld hl,09a2ch		;9a1f
	add a,a			;9a22
	ld e,a			;9a23
	ld d,000h		;9a24
	add hl,de			;9a26
	ld e,(hl)			;9a27
	inc hl			;9a28
	ld d,(hl)			;9a29
	ex de,hl			;9a2a
	jp (hl)			;9a2b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a2c..0x9a6a  (62 bytes)
DATA_9A2C:
	defb 06ah,09ah,080h,09ah,06ah,09ah,080h,09ah,0a0h,09ah,0cbh,09ah,0dfh,09ah,0efh,09ah	; 9a2c  j...j...........
	defb 001h,09bh,012h,09bh,019h,09bh,038h,09bh,08bh,09bh,095h,09bh,0b8h,09bh,0c3h,09bh	; 9a3c  ......8.........
	defb 0c9h,09bh,0d3h,09bh,0eeh,09bh,0fdh,09bh,003h,09ch,009h,09ch,00fh,09ch,019h,09ch	; 9a4c  ................
	defb 019h,09ch,020h,09ch,02bh,09ch,033h,09ch,04eh,09ch,065h,09ch,069h,09ch	; 9a5c  .. .+.3.N.e.i.

; ======================================================================
; CODIGO 0x9a6a..0x9a80  (22 bytes)
; ======================================================================


L_9A6A:
	pop hl			;9a6a
L_9A6B:
	res 6,(ix+00eh)		;9a6b
	ld a,(hl)			;9a6f
	and 003h		;9a70
	ld (ix+00dh),a		;9a72
	ld b,a			;9a75
	inc hl			;9a76
	ld a,(hl)			;9a77
	ld (ix+013h),a		;9a78
	ld a,b			;9a7b
	or a			;9a7c
	ret nz			;9a7d
	dec hl			;9a7e
	ret			;9a7f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a80..0x9a81  (1 bytes)
DATA_9A80:
	defb 0e1h	; 9a80

; ======================================================================
; CODIGO 0x9a81..0x9aa0  (31 bytes)
; ======================================================================


L_9A81:
	ld a,(0be18h)		;9a81
	cp 008h		;9a84
	ld a,(0be1bh)		;9a86
	jp nz,L_9A96		;9a89
	set 0,a		;9a8c
	res 1,a		;9a8e
	ld (0be1bh),a		;9a90
	jp L_9A6B		;9a93
L_9A96:
	set 2,a		;9a96
	res 3,a		;9a98
	ld (0be1bh),a		;9a9a
	jp L_9A6B		;9a9d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9aa0..0x9aa1  (1 bytes)
DATA_9AA0:
	defb 0e1h	; 9aa0

; ======================================================================
; CODIGO 0x9aa1..0x9acb  (42 bytes)
; ======================================================================


L_9AA1:
	inc hl			;9aa1
	ld a,(hl)			;9aa2
	and 01fh		;9aa3
	ld b,a			;9aa5
	ld a,(0be18h)		;9aa6
	cp 008h		;9aa9
	ld a,b			;9aab
	jp nz,L_9ABD		;9aac
	ld (0be19h),a		;9aaf
	ld a,(0be1bh)		;9ab2
	set 0,a		;9ab5
	res 1,a		;9ab7
	ld (0be1bh),a		;9ab9
	ret			;9abc
L_9ABD:
	ld (0be1ah),a		;9abd
	ld a,(0be1bh)		;9ac0
	set 2,a		;9ac3
	res 3,a		;9ac5
	ld (0be1bh),a		;9ac7
	ret			;9aca

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9acb..0x9acc  (1 bytes)
DATA_9ACB:
	defb 0e1h	; 9acb

; ======================================================================
; CODIGO 0x9acc..0x9adf  (19 bytes)
; ======================================================================


L_9ACC:
	inc hl			;9acc
	res 3,(ix+00dh)		;9acd
	ld a,(hl)			;9ad1
	ld (0be1ch),a		;9ad2
	ld de,0be1bh		;9ad5
	ld a,(de)			;9ad8
	set 5,a		;9ad9
	ld (de),a			;9adb
	jp L_9AE0		;9adc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9adf..0x9ae0  (1 bytes)
DATA_9ADF:
	defb 0e1h	; 9adf

; ======================================================================
; CODIGO 0x9ae0..0x9aef  (15 bytes)
; ======================================================================


L_9AE0:
	inc hl			;9ae0
	ld a,(hl)			;9ae1
	ld (0be1eh),a		;9ae2
	ld de,0be1bh		;9ae5
	ld a,(de)			;9ae8
	set 6,a		;9ae9
	ld (de),a			;9aeb
	jp L_9AF0		;9aec

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9aef..0x9af0  (1 bytes)
DATA_9AEF:
	defb 0e1h	; 9aef

; ======================================================================
; CODIGO 0x9af0..0x9b01  (17 bytes)
; ======================================================================


L_9AF0:
	inc hl			;9af0
	ld a,(hl)			;9af1
	ld (0be1dh),a		;9af2
	ld de,0be1bh		;9af5
	ld a,(de)			;9af8
	set 7,a		;9af9
	ld (de),a			;9afb
	set 2,(ix+00dh)		;9afc
	ret			;9b00

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b01..0x9b02  (1 bytes)
DATA_9B01:
	defb 0e1h	; 9b01

; ======================================================================
; CODIGO 0x9b02..0x9b12  (16 bytes)
; ======================================================================


L_9B02:
	ld de,0be1bh		;9b02
	ld a,(de)			;9b05
	and 01fh		;9b06
	ld (de),a			;9b08
	ld a,(ix+00dh)		;9b09
	and 0f3h		;9b0c
	ld (ix+00dh),a		;9b0e
	ret			;9b11

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b12..0x9b13  (1 bytes)
DATA_9B12:
	defb 0e1h	; 9b12

; ======================================================================
; CODIGO 0x9b13..0x9b19  (6 bytes)
; ======================================================================


L_9B13:
	inc hl			;9b13
	ld a,(hl)			;9b14
	ld (ix+014h),a		;9b15
	ret			;9b18

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b19..0x9b1a  (1 bytes)
DATA_9B19:
	defb 0e1h	; 9b19

; ======================================================================
; CODIGO 0x9b1a..0x9b38  (30 bytes)
; ======================================================================


L_9B1A:
	inc hl			;9b1a
	ld a,(hl)			;9b1b
	and 0f0h		;9b1c
	jr z,L_9B2D		;9b1e
	rrca			;9b20
	rrca			;9b21
	rrca			;9b22
	rrca			;9b23
	ld (ix+02dh),a		;9b24
	set 0,(ix+02bh)		;9b27
	jr L_9B31		;9b2b
L_9B2D:
	res 0,(ix+02bh)		;9b2d
L_9B31:
	ld a,(hl)			;9b31
	and 00fh		;9b32
	ld (ix+015h),a		;9b34
	ret			;9b37

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b38..0x9b39  (1 bytes)
DATA_9B38:
	defb 0e1h	; 9b38

; ======================================================================
; CODIGO 0x9b39..0x9b8b  (82 bytes)
; ======================================================================


L_9B39:
	inc hl			;9b39
	ld a,(ix+00fh)		;9b3a
	and 080h		;9b3d
	ld (ix+00fh),a		;9b3f
	ld a,(hl)			;9b42
	and 0f0h		;9b43
	rrca			;9b45
	rrca			;9b46
	rrca			;9b47
	rrca			;9b48
	cp 008h		;9b49
	jp nc,L_9B52		;9b4b
	set 2,(ix+00fh)		;9b4e
L_9B52:
	res 3,a		;9b52
	inc a			;9b54
	bit 2,(ix+00fh)		;9b55
	jp nz,L_9B60		;9b59
	set 1,(ix+00fh)		;9b5c
L_9B60:
	ld (ix+021h),a		;9b60
	ld a,(hl)			;9b63
	and 00fh		;9b64
	cp 008h		;9b66
	jp c,L_9B6F		;9b68
	set 4,(ix+00fh)		;9b6b
L_9B6F:
	res 3,a		;9b6f
	inc a			;9b71
	ld (ix+022h),a		;9b72
	inc hl			;9b75
	ld a,(hl)			;9b76
	and 0f0h		;9b77
	rrca			;9b79
	rrca			;9b7a
	rrca			;9b7b
	rrca			;9b7c
	ld (ix+023h),a		;9b7d
	ld a,(hl)			;9b80
	and 00fh		;9b81
	ld (ix+024h),a		;9b83
	set 0,(ix+00fh)		;9b86
	ret			;9b8a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b8b..0x9b8c  (1 bytes)
DATA_9B8B:
	defb 0e1h	; 9b8b

; ======================================================================
; CODIGO 0x9b8c..0x9b95  (9 bytes)
; ======================================================================


L_9B8C:
	ld a,(ix+00fh)		;9b8c
	and 080h		;9b8f
	ld (ix+00fh),a		;9b91
	ret			;9b94

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b95..0x9bb8  (35 bytes)
DATA_9B95:
	defb 0e1h,023h,07eh,0e6h,0f0h,00fh,00fh,00fh,00fh,0cah,0afh,09bh,0ddh,077h,02ch,07eh	; 9b95  .#~..........w,~
	defb 0e6h,00fh,0ddh,077h,025h,0ddh,0cbh,02bh,0c6h,0c9h,0ddh,0cbh,02bh,086h,07eh,0ddh	; 9ba5  ...w%..+....+.~.
	defb 077h,025h,0c9h	; 9bb5

; ======================================================================
; CODIGO 0x9bb8..0x9bc3  (11 bytes)
; ======================================================================


L_9BB8:
	pop hl			;9bb8
	inc hl			;9bb9
	ld a,(hl)			;9bba
	ld (ix+026h),a		;9bbb
	set 1,(ix+00eh)		;9bbe
	ret			;9bc2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9bc3..0x9bc9  (6 bytes)
DATA_9BC3:
	defb 0e1h,0ddh,0cbh,00eh,08eh,0c9h	; 9bc3

; ======================================================================
; CODIGO 0x9bc9..0x9bd3  (10 bytes)
; ======================================================================


L_9BC9:
	pop hl			;9bc9
	ld a,(ix+00eh)		;9bca
	and 0e2h		;9bcd
	ld (ix+00eh),a		;9bcf
	ret			;9bd2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9bd3..0x9bd4  (1 bytes)
DATA_9BD3:
	defb 0e1h	; 9bd3

; ======================================================================
; CODIGO 0x9bd4..0x9bee  (26 bytes)
; ======================================================================


L_9BD4:
	inc hl			;9bd4
	ld a,(ix+00eh)		;9bd5
	or 014h		;9bd8
	ld (ix+00eh),a		;9bda
	ld a,(hl)			;9bdd
	and 00fh		;9bde
	ld (ix+01ch),a		;9be0
	ld a,(hl)			;9be3
	and 0f0h		;9be4
	rrca			;9be6
	rrca			;9be7
	rrca			;9be8
	rrca			;9be9
	ld (ix+01bh),a		;9bea
	ret			;9bed

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9bee..0x9bef  (1 bytes)
DATA_9BEE:
	defb 0e1h	; 9bee

; ======================================================================
; CODIGO 0x9bef..0x9bfd  (14 bytes)
; ======================================================================


L_9BEF:
	inc hl			;9bef
	ld a,(hl)			;9bf0
	ld (ix+01ah),a		;9bf1
	ld a,(ix+00eh)		;9bf4
	or 00ch		;9bf7
	ld (ix+00eh),a		;9bf9
	ret			;9bfc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9bfd..0x9bfe  (1 bytes)
DATA_9BFD:
	defb 0e1h	; 9bfd

; ======================================================================
; CODIGO 0x9bfe..0x9c03  (5 bytes)
; ======================================================================


L_9BFE:
	res 3,(ix+00eh)		;9bfe
	ret			;9c02

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c03..0x9c04  (1 bytes)
DATA_9C03:
	defb 0e1h	; 9c03

; ======================================================================
; CODIGO 0x9c04..0x9c09  (5 bytes)
; ======================================================================


L_9C04:
	set 6,(ix+00eh)		;9c04
	ret			;9c08

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c09..0x9c0f  (6 bytes)
DATA_9C09:
	defb 0e1h,0ddh,0cbh,00eh,0eeh,0c9h	; 9c09

; ======================================================================
; CODIGO 0x9c0f..0x9c19  (10 bytes)
; ======================================================================


L_9C0F:
	pop hl			;9c0f
	ld a,(ix+00eh)		;9c10
	and 09fh		;9c13
	ld (ix+00eh),a		;9c15
	ret			;9c18

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c19..0x9c20  (7 bytes)
DATA_9C19:
	defb 0e1h,023h,07eh,0ddh,077h,001h,0c9h	; 9c19

; ======================================================================
; CODIGO 0x9c20..0x9c2b  (11 bytes)
; ======================================================================


L_9C20:
	pop hl			;9c20
	call L_9C40		;9c21
	ld (ix+007h),e		;9c24
	ld (ix+008h),d		;9c27
	ret			;9c2a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c2b..0x9c2c  (1 bytes)
DATA_9C2B:
	defb 0e1h	; 9c2b

; ======================================================================
; CODIGO 0x9c2c..0x9c33  (7 bytes)
; ======================================================================


L_9C2C:
	ld l,(ix+007h)		;9c2c
	ld h,(ix+008h)		;9c2f
	ret			;9c32

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c33..0x9c34  (1 bytes)
DATA_9C33:
	defb 0e1h	; 9c33

; ======================================================================
; CODIGO 0x9c34..0x9c4e  (26 bytes)
; ======================================================================


L_9C34:
	inc hl			;9c34
	ld a,(ix+005h)		;9c35
	inc a			;9c38
	cp (hl)			;9c39
	jp z,L_9C47		;9c3a
	ld (ix+005h),a		;9c3d
L_9C40:
	inc hl			;9c40
	ld e,(hl)			;9c41
	inc hl			;9c42
	ld d,(hl)			;9c43
	ex de,hl			;9c44
	dec hl			;9c45
	ret			;9c46
L_9C47:
	inc hl			;9c47
L_9C48:
	inc hl			;9c48
	ld (ix+005h),000h		;9c49
	ret			;9c4d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c4e..0x9c65  (23 bytes)
DATA_9C4E:
	defb 0e1h,023h,0ddh,07eh,006h,03ch,0beh,0cah,05eh,09ch,0ddh,077h,006h,0c3h,040h,09ch	; 9c4e  .#.~.<..^..w..@.
	defb 023h,023h,0ddh,036h,006h,000h,0c9h	; 9c5e

; ======================================================================
; CODIGO 0x9c65..0x9c69  (4 bytes)
; ======================================================================


L_9C65:
	pop hl			;9c65
	jp L_9C40		;9c66

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c69..0x9c6a  (1 bytes)
DATA_9C69:
	defb 0e1h	; 9c69

; ======================================================================
; CODIGO 0x9c6a..0x9caf  (69 bytes)
; ======================================================================


L_9C6A:
	inc hl			;9c6a
	ld b,(ix+009h)		;9c6b
	ld a,(hl)			;9c6e
	ld (ix+009h),a		;9c6f
	cp 001h		;9c72
	ld a,b			;9c74
	jp z,L_9C8F		;9c75
	cp 001h		;9c78
	ret nz			;9c7a
	ld a,(ix+00eh)		;9c7b
	ld (ix+031h),a		;9c7e
	ld a,(ix+00fh)		;9c81
	ld (ix+032h),a		;9c84
	xor a			;9c87
	ld (ix+00eh),a		;9c88
	ld (ix+00fh),a		;9c8b
	ret			;9c8e
L_9C8F:
	cp 001h		;9c8f
	ret z			;9c91
	ld a,(ix+031h)		;9c92
	ld (ix+00eh),a		;9c95
	ld a,(ix+032h)		;9c98
	ld (ix+00fh),a		;9c9b
	ret			;9c9e
L_9C9F:
	and 00fh		;9c9f
	push hl			;9ca1
	ld hl,09cafh		;9ca2
	add a,a			;9ca5
	ld e,a			;9ca6
	ld d,000h		;9ca7
	add hl,de			;9ca9
	ld e,(hl)			;9caa
	inc hl			;9cab
	ld d,(hl)			;9cac
	ex de,hl			;9cad
	jp (hl)			;9cae

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9caf..0x9ccf  (32 bytes)
DATA_9CAF:
	defb 0cfh,09ch,0cfh,09ch,0cfh,09ch,0cfh,09ch,0cfh,09ch,0cfh,09ch,0dah,09ch,0f5h,09ch	; 9caf  ................
	defb 00ch,09dh,016h,09dh,016h,09dh,018h,09dh,01fh,09dh,025h,09dh,016h,09dh,008h,09eh	; 9cbf  ..........%.....

; ======================================================================
; CODIGO 0x9ccf..0x9cda  (11 bytes)
; ======================================================================


L_9CCF:
	pop hl			;9ccf
	ld a,(hl)			;9cd0
	and 00fh		;9cd1
	ld (ix+016h),a		;9cd3
	ld (ix+030h),a		;9cd6
	ret			;9cd9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9cda..0x9e13  (313 bytes)
DATA_9CDA:
	defb 0e1h,0ddh,07eh,00dh,0f6h,050h,0ddh,077h,00dh,0ddh,0cbh,00dh,0beh,023h,07eh,0ddh	; 9cda  ..~..P.w.....#~.
	defb 077h,027h,023h,07eh,0ddh,077h,028h,0ddh,077h,029h,0c9h,0e1h,0ddh,07eh,00dh,0f6h	; 9cea  w'#~.w(.w)...~..
	defb 0d0h,0ddh,077h,00dh,023h,07eh,0ddh,077h,027h,023h,07eh,0ddh,077h,028h,0ddh,077h	; 9cfa  ..w.#~.w'#~.w(.w
	defb 029h,0c9h,0e1h,0ddh,07eh,00dh,0e6h,00fh,0ddh,077h,00dh,0c9h,0e1h,0c9h,0e1h,023h	; 9d0a  )...~....w.....#
	defb 07eh,0ddh,077h,02ah,0c9h,0e1h,0afh,0ddh,077h,02ah,0c9h,0e1h,023h,0ddh,07eh,00fh	; 9d1a  ~.w*....w*..#.~.
	defb 0e6h,080h,0ddh,077h,00fh,07eh,0e6h,0f0h,00fh,00fh,00fh,00fh,0feh,008h,0d2h,03fh	; 9d2a  ...w.~.........?
	defb 09dh,0ddh,0cbh,00fh,0d6h,0cbh,09fh,03ch,0ddh,0cbh,00fh,056h,0c2h,04dh,09dh,0ddh	; 9d3a  .......<...V.M..
	defb 0cbh,00fh,0ceh,0ddh,077h,021h,07eh,0e6h,00fh,0ddh,077h,022h,023h,07eh,0e6h,0f0h	; 9d4a  ....w!~...w"#~..
	defb 00fh,00fh,00fh,00fh,0ddh,077h,023h,07eh,0e6h,00fh,0ddh,077h,024h,047h,0ddh,07eh	; 9d5a  .....w#~...w$G.~
	defb 023h,090h,0ddh,077h,02fh,01eh,000h,016h,000h,0ddh,046h,022h,0ddh,07eh,023h,090h	; 9d6a  #..w/.....F".~#.
	defb 038h,009h,014h,0ddh,077h,023h,0b7h,028h,01fh,018h,0f4h,078h,0ddh,046h,023h,090h	; 9d7a  8...w#.(...x.F#.
	defb 007h,007h,007h,007h,0e6h,0f0h,0ddh,077h,023h,0ddh,046h,022h,090h,038h,009h,01ch	; 9d8a  .......w#.F".8..
	defb 0ddh,077h,023h,0b7h,028h,002h,018h,0f4h,07bh,0b7h,028h,003h,02fh,0e6h,00fh,0ddh	; 9d9a  .w#.(...{.(./...
	defb 077h,023h,07ah,007h,007h,007h,007h,0e6h,0f0h,0ddh,0b6h,023h,0ddh,077h,023h,01eh	; 9daa  w#z........#.w#.
	defb 000h,016h,000h,0ddh,046h,022h,0ddh,07eh,024h,090h,038h,009h,014h,0ddh,077h,024h	; 9dba  ....F".~$.8...w$
	defb 0b7h,028h,01fh,018h,0f4h,078h,0ddh,046h,024h,090h,007h,007h,007h,007h,0e6h,0f0h	; 9dca  .(...x.F$.......
	defb 0ddh,077h,024h,0ddh,046h,022h,090h,038h,009h,01ch,0ddh,077h,024h,0b7h,028h,002h	; 9dda  .w$.F".8...w$.(.
	defb 018h,0f4h,07bh,0b7h,028h,003h,02fh,0e6h,00fh,0ddh,077h,024h,07ah,007h,007h,007h	; 9dea  ..{.(./...w$z...
	defb 007h,0e6h,0f0h,0ddh,0b6h,024h,0ddh,077h,024h,0ddh,0cbh,00fh,0f6h,0c9h,0e1h,0ddh	; 9dfa  .....$.w$.......
	defb 0cbh,00eh,0feh,0d6h,005h,0ddh,077h,015h,0c9h	; 9e0a  ......w..

; ======================================================================
; CODIGO 0x9e13..0x9f50  (317 bytes)
; ======================================================================


L_9E13:
	ld hl,0be21h		;9e13
	res 0,(hl)		;9e16
	ld a,(0bd69h)		;9e18
	ld b,a			;9e1b
	ld a,(0bd9dh)		;9e1c
	cp b			;9e1f
	jp c,L_9E25		;9e20
	set 0,(hl)		;9e23
L_9E25:
	res 2,(hl)		;9e25
	ld a,(0bd35h)		;9e27
	ld b,a			;9e2a
	ld a,(0bdd1h)		;9e2b
	cp b			;9e2e
	jp c,L_9E34		;9e2f
	set 2,(hl)		;9e32
L_9E34:
	call L_9E41		;9e34
	call L_9EAE		;9e37
	call L_9ED8		;9e3a
	call L_9F06		;9e3d
	ret			;9e40
L_9E41:
	ld b,000h		;9e41
	ld c,008h		;9e43
	ld hl,0bd0ah		;9e45
	call L_9E90		;9e48
	ld hl,0be21h		;9e4b
	bit 2,(hl)		;9e4e
	jp nz,L_9E68		;9e50
	bit 3,(hl)		;9e53
	jp z,L_9E5F		;9e55
	res 3,(hl)		;9e58
	ld a,008h		;9e5a
	ld (0bd40h),a		;9e5c
L_9E5F:
	ld hl,0bd3eh		;9e5f
	call L_9E90		;9e62
	jp L_9E6E		;9e65
L_9E68:
	ld hl,0bddah		;9e68
	call L_9E90		;9e6b
L_9E6E:
	ld hl,0be21h		;9e6e
	bit 0,(hl)		;9e71
	jp nz,L_9E89		;9e73
	bit 1,(hl)		;9e76
	jp z,L_9E82		;9e78
	res 1,(hl)		;9e7b
	ld a,006h		;9e7d
	ld (0bd74h),a		;9e7f
L_9E82:
	ld hl,0bd72h		;9e82
	call L_9E90		;9e85
	ret			;9e88
L_9E89:
	ld hl,0bda6h		;9e89
	call L_9E90		;9e8c
	ret			;9e8f
L_9E90:
	ld e,(hl)			;9e90
	ld a,b			;9e91
	call 08028h		;9e92   ; -> carg2 escribe_psg
	inc hl			;9e95
	inc b			;9e96
	ld e,(hl)			;9e97
	ld a,b			;9e98
	call 08028h		;9e99   ; -> carg2 escribe_psg
	inc hl			;9e9c
	ld e,(hl)			;9e9d
	ld a,c			;9e9e
	inc b			;9e9f
	inc c			;9ea0
	inc hl			;9ea1
	bit 3,(hl)		;9ea2
	ret nz			;9ea4
	call 08028h		;9ea5   ; -> carg2 escribe_psg
	bit 2,(hl)		;9ea8
	ret z			;9eaa
	set 3,(hl)		;9eab
	ret			;9ead
L_9EAE:
	ld hl,0be1bh		;9eae
	bit 0,(hl)		;9eb1
	jp z,L_9EC4		;9eb3
	res 0,(hl)		;9eb6
	set 1,(hl)		;9eb8
	ld a,(0be19h)		;9eba
	ld e,a			;9ebd
	ld a,006h		;9ebe
	call 08028h		;9ec0   ; -> carg2 escribe_psg
	ret			;9ec3
L_9EC4:
	bit 1,(hl)		;9ec4
	ret nz			;9ec6
	bit 2,(hl)		;9ec7
	ret z			;9ec9
	res 2,(hl)		;9eca
	set 3,(hl)		;9ecc
	ld a,(0be1ah)		;9ece
	ld e,a			;9ed1
	ld a,006h		;9ed2
	call 08028h		;9ed4   ; -> carg2 escribe_psg
	ret			;9ed7
L_9ED8:
	ld hl,0be1bh		;9ed8
	bit 7,(hl)		;9edb
	ret z			;9edd
	res 7,(hl)		;9ede
	ld a,(0be1dh)		;9ee0
	ld e,a			;9ee3
	ld a,00bh		;9ee4
	call 08028h		;9ee6   ; -> carg2 escribe_psg
	bit 6,(hl)		;9ee9
	ret z			;9eeb
	res 6,(hl)		;9eec
	ld a,(0be1eh)		;9eee
	ld e,a			;9ef1
	ld a,00ch		;9ef2
	call 08028h		;9ef4   ; -> carg2 escribe_psg
	bit 5,(hl)		;9ef7
	ret z			;9ef9
	res 5,(hl)		;9efa
	ld a,(0be1ch)		;9efc
	ld e,a			;9eff
	ld a,00dh		;9f00
	call 08028h		;9f02   ; -> carg2 escribe_psg
	ret			;9f05
L_9F06:
	ld hl,0bd0dh		;9f06
	ld a,(hl)			;9f09
	ld hl,09f50h		;9f0a
	call L_9F49		;9f0d
	ld b,(hl)			;9f10
	ld a,(0be21h)		;9f11
	bit 2,a		;9f14
	ld hl,0bd41h		;9f16
	jp z,L_9F1F		;9f19
	ld hl,0bdddh		;9f1c
L_9F1F:
	ld a,(hl)			;9f1f
	ld hl,09f54h		;9f20
	call L_9F49		;9f23
	ld c,(hl)			;9f26
	ld a,(0be21h)		;9f27
	bit 0,a		;9f2a
	ld hl,0bd75h		;9f2c
	jp z,L_9F35		;9f2f
	ld hl,0bda9h		;9f32
L_9F35:
	ld a,(hl)			;9f35
	ld hl,09f58h		;9f36
	call L_9F49		;9f39
	ld a,(hl)			;9f3c
	or b			;9f3d
	or c			;9f3e
L_9F3F:
	ld e,a			;9f3f
	ld (0be17h),a		;9f40
	ld a,007h		;9f43
	call 08028h		;9f45   ; -> carg2 escribe_psg
	ret			;9f48
L_9F49:
	and 003h		;9f49
	ld e,a			;9f4b
	ld d,000h		;9f4c
	add hl,de			;9f4e
	ret			;9f4f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9f50..0x9f5c  (12 bytes)
DATA_9F50:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 9f50  ............

; ======================================================================
; CODIGO 0x9f5c..0xa134  (472 bytes)
; ======================================================================


L_9F5C:
	ld hl,0be25h		;9f5c
	inc (hl)			;9f5f
	ld hl,(0c11ah)		;9f60
	ld a,h			;9f63
	cp 004h		;9f64
	jp nc,L_9F7C		;9f66
	cp 003h		;9f69
	jp c,L_9F74		;9f6b
	ld a,l			;9f6e
	cp 021h		;9f6f
	jp nc,L_9F7C		;9f71
L_9F74:
	ld hl,0be24h		;9f74
	inc (hl)			;9f77
	ld a,(hl)			;9f78
	and 001h		;9f79
	ret nz			;9f7b
L_9F7C:
	ld hl,0be23h		;9f7c
	ld a,(hl)			;9f7f
	and 001h		;9f80
	jp nz,L_9F8B		;9f82
	call L_9F90		;9f85
	call L_A020		;9f88
L_9F8B:
	ld hl,0be23h		;9f8b
	inc (hl)			;9f8e
	ret			;9f8f
L_9F90:
	xor a			;9f90
	ld (0be31h),a		;9f91
	ld hl,(0c031h)		;9f94
	call L_9FFB		;9f97
	ld de,003c0h		;9f9a
	ld a,e			;9f9d
	sub l			;9f9e
	ld l,a			;9f9f
	jp nc,L_9FA4		;9fa0
	dec d			;9fa3
L_9FA4:
	ld a,d			;9fa4
	sub h			;9fa5
	jp c,L_9FE9		;9fa6
	ld h,a			;9fa9
	ld (0be27h),hl		;9faa
	ld a,h			;9fad
	cp 002h		;9fae
	jp c,L_9FCD		;9fb0
	cp 003h		;9fb3
	ret c			;9fb5
	jp nz,L_9FBD		;9fb6
	ld a,l			;9fb9
	cp 08eh		;9fba
	ret c			;9fbc
L_9FBD:
	ld de,0038eh		;9fbd
	sbc hl,de		;9fc0
	ld de,(0be27h)		;9fc2
	add hl,de			;9fc6
	ld a,001h		;9fc7
	ld (0be31h),a		;9fc9
	ret			;9fcc
L_9FCD:
	or a			;9fcd
	jp z,L_9FD5		;9fce
	ld a,l			;9fd1
	cp 070h		;9fd2
	ret nc			;9fd4
L_9FD5:
	ld a,002h		;9fd5
	ld (0be31h),a		;9fd7
	ld de,00170h		;9fda
	call L_9FED		;9fdd
	ld a,h			;9fe0
	or a			;9fe1
	jp z,L_9FE9		;9fe2
	ld a,l			;9fe5
	cp 011h		;9fe6
	ret nc			;9fe8
L_9FE9:
	ld hl,00110h		;9fe9
	ret			;9fec
L_9FED:
	ex de,hl			;9fed
	sbc hl,de		;9fee
	srl l		;9ff0
	call L_A018		;9ff2
	ld de,(0be27h)		;9ff5
	add hl,de			;9ff9
	ret			;9ffa
L_9FFB:
	srl l		;9ffb
	srl l		;9ffd
	srl l		;9fff
	srl l		;a001
	srl h		;a003
	jp nc,L_A00A		;a005
	set 4,l		;a008
L_A00A:
	srl h		;a00a
	jp nc,L_A011		;a00c
	set 5,l		;a00f
L_A011:
	srl h		;a011
	jp nc,L_A018		;a013
	set 6,l		;a016
L_A018:
	srl h		;a018
	jp nc,L_A01F		;a01a
	set 7,l		;a01d
L_A01F:
	ret			;a01f
L_A020:
	ld (0be29h),hl		;a020
L_A023:
	call L_9FFB		;a023
	ld de,(0be29h)		;a026
	add hl,de			;a02a
	ld (0be2bh),hl		;a02b
	ld de,(0be29h)		;a02e
	ld l,e			;a032
	ld h,d			;a033
	add hl,de			;a034
	ld (0be2dh),hl		;a035
	ld de,(0be29h)		;a038
	add hl,de			;a03c
	ld (0be2fh),hl		;a03d
	ret			;a040
L_A041:
	ld a,(0c042h)		;a041
	or a			;a044
	jp z,L_A0A7		;a045
	call L_A051		;a048
	call L_A05E		;a04b
	jp L_A07F		;a04e
L_A051:
	xor a			;a051
	ld (0be1bh),a		;a052
	ld a,002h		;a055
	ld (0bd01h),a		;a057
	ld (0bd0dh),a		;a05a
	ret			;a05d
L_A05E:
	ld hl,0be23h		;a05e
	ld a,(hl)			;a061
	and 001h		;a062
	jp z,L_A073		;a064
	ld hl,(0be2dh)		;a067
	ld a,l			;a06a
	ld (0bd0ah),a		;a06b
	ld a,h			;a06e
	ld (0bd0bh),a		;a06f
	ret			;a072
L_A073:
	ld hl,(0be2fh)		;a073
	ld a,l			;a076
	ld (0bd0ah),a		;a077
	ld a,h			;a07a
	ld (0bd0bh),a		;a07b
	ret			;a07e
L_A07F:
	ld de,0be31h		;a07f
	ld a,(de)			;a082
	or a			;a083
	jp z,L_A09B		;a084
	cp 002h		;a087
	jp z,L_A0A1		;a089
	ld hl,0be23h		;a08c
	ld a,(hl)			;a08f
	and 001h		;a090
	jp nz,L_A09B		;a092
	ld a,00bh		;a095
	ld (0bd0ch),a		;a097
	ret			;a09a
L_A09B:
	ld a,00bh		;a09b
	ld (0bd0ch),a		;a09d
	ret			;a0a0
L_A0A1:
	ld a,00bh		;a0a1
	ld (0bd0ch),a		;a0a3
	ret			;a0a6
L_A0A7:
	ld ix,0bd00h		;a0a7
	ld (ix+001h),000h		;a0ab
	ld (ix+00dh),000h		;a0af
	ret			;a0b3
L_A0B4:
	ld a,(0c042h)		;a0b4
	or a			;a0b7
	jp z,L_A112		;a0b8
	ld a,002h		;a0bb
	ld (0bd35h),a		;a0bd
	ld (0bd41h),a		;a0c0
	call L_A0C9		;a0c3
	jp L_A0EA		;a0c6
L_A0C9:
	ld hl,0be23h		;a0c9
	ld a,(hl)			;a0cc
	and 001h		;a0cd
	jp z,L_A0DE		;a0cf
	ld hl,(0be29h)		;a0d2
	ld a,l			;a0d5
	ld (0bd3eh),a		;a0d6
	ld a,h			;a0d9
	ld (0bd3fh),a		;a0da
	ret			;a0dd
L_A0DE:
	ld hl,(0be2bh)		;a0de
	ld a,l			;a0e1
	ld (0bd3eh),a		;a0e2
	ld a,h			;a0e5
	ld (0bd3fh),a		;a0e6
	ret			;a0e9
L_A0EA:
	ld de,0be31h		;a0ea
	ld a,(de)			;a0ed
	or a			;a0ee
	jp z,L_A106		;a0ef
	cp 002h		;a0f2
	jp z,L_A10C		;a0f4
	ld hl,0be23h		;a0f7
	ld a,(hl)			;a0fa
	and 001h		;a0fb
	jp nz,L_A106		;a0fd
	ld a,009h		;a100
	ld (0bd40h),a		;a102
	ret			;a105
L_A106:
	ld a,00ah		;a106
	ld (0bd40h),a		;a108
	ret			;a10b
L_A10C:
	ld a,009h		;a10c
	ld (0bd40h),a		;a10e
	ret			;a111
L_A112:
	ld ix,0bd34h		;a112
	ld (ix+001h),000h		;a116
	ld (ix+00dh),000h		;a11a
	ret			;a11e
L_A11F:
	ld a,(0c042h)		;a11f
	or a			;a122
	jp z,L_A127		;a123
	ret			;a126
L_A127:
	ld ix,0bd68h		;a127
	ld (ix+001h),000h		;a12b
	ld (ix+00dh),000h		;a12f
	ret			;a133

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa134..0xaa00  (2252 bytes)
DATA_A134:
	defb 048h,0a1h,04fh,0a1h,05ch,0a1h,071h,0a1h,08ah,0a1h,0a2h,0a1h,0bbh,0a1h,0d4h,0a1h	; a134  H.O.\.q.........
	defb 0efh,0a1h,00ch,0a2h,0e1h,001h,0e4h,000h,007h,005h,0ffh,0e3h,001h,0e4h,000h,08ah	; a144  ................
	defb 000h,0e1h,004h,006h,005h,004h,003h,0ffh,0e1h,001h,0e4h,014h,007h,0e2h,001h,072h	; a154  ...............r
	defb 000h,0e1h,002h,0e4h,010h,003h,002h,0e1h,001h,0e4h,006h,002h,0ffh,0e2h,001h,0e5h	; a164  ................
	defb 00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h,006h,005h,004h,003h	; a174  ..B.............
	defb 002h,002h,001h,001h,000h,0ffh,0e2h,002h,0e5h,009h,000h,0d0h,0a2h,080h,0e1h,002h	; a184  ................
	defb 0e4h,007h,006h,0e1h,001h,0e4h,003h,005h,004h,003h,002h,001h,000h,0ffh,0e2h,001h	; a194  ................
	defb 0a1h,02ah,091h,04ah,081h,055h,071h,060h,061h,06ah,051h,075h,041h,080h,031h,08ah	; a1a4  .*.J.Uq`ajQuA.1.
	defb 021h,095h,011h,0a0h,001h,0b0h,0ffh,0e2h,001h,0b1h,05ah,091h,080h,081h,08ah,071h	; a1b4  !.........Z....q
	defb 095h,061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h,021h,0cah,011h,0d5h,001h,0e0h,0ffh	; a1c4  .a.Q.A.1.!......
	defb 0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h,061h,0eah,051h,0f5h	; a1d4  ..........q.a.Q.
	defb 042h,000h,032h,00ah,022h,015h,012h,020h,002h,030h,0ffh,0e2h,001h,0c1h,0e0h,0b2h	; a1e4  B.2.".. .0......
	defb 010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h,045h,052h,050h,042h,05ah,032h	; a1f4  ....%.0r:bERPBZ2
	defb 065h,022h,070h,012h,07ah,002h,085h,0ffh,0e2h,001h,0e5h,009h,001h,0a0h,094h,050h	; a204  e"p.z..........P
	defb 096h,000h,097h,000h,098h,000h,0ffh,0ffh,0feh,001h,0eah,00fh,0e9h,001h,0d1h,0ebh	; a214  ................
	defb 001h,088h,004h,074h,044h,074h,0ebh,001h,023h,0d0h,009h,0ffh,0ffh,0feh,002h,0eeh	; a224  ...tDt..#.......
	defb 001h,0e0h,002h,0e2h,001h,072h,010h,071h,07eh,071h,008h,070h,0c0h,060h,084h,060h	; a234  .....r.q~q.p.`.`
	defb 064h,060h,05eh,062h,010h,061h,07eh,061h,008h,060h,0c0h,050h,084h,050h,064h,050h	; a244  d`^b.a~a.`.P.PdP
	defb 05eh,010h,011h,032h,010h,031h,07eh,021h,008h,020h,0c0h,010h,084h,010h,064h,010h	; a254  ^..2.1~!. ....d.
	defb 05eh,0ffh,0feh,002h,0e2h,001h,092h,010h,0a1h,07eh,0b1h,008h,0a0h,0c0h,090h,084h	; a264  ^........~......
	defb 080h,064h,070h,05eh,091h,008h,0a0h,0bfh,0b0h,084h,090h,060h,070h,042h,060h,032h	; a274  .dp^.......`pB`2
	defb 050h,02fh,010h,011h,061h,008h,060h,0bfh,050h,084h,050h,060h,040h,042h,030h,032h	; a284  P/..a.`.P.P`@B02
	defb 020h,02fh,0ffh,0feh,002h,0f9h,0a3h,0a2h,0ffh,0feh,002h,0f9h,0c0h,0a2h,0ffh,0e0h	; a294   /..............
	defb 001h,0e2h,003h,080h,0beh,080h,061h,090h,020h,0f4h,010h,015h,013h,0f6h,050h,020h	; a2a4  ......a. .....P
	defb 0f4h,010h,015h,013h,0f6h,030h,020h,0f4h,010h,015h,013h,0fah,0e2h,003h,0c0h,0bah	; a2b4  .....0 .........
	defb 0c0h,05dh,050h,080h,050h,040h,090h,052h,090h,040h,020h,080h,0f4h,040h,052h,040h	; a2c4  .]P.P@.R.@ ..@R@
	defb 0f6h,000h,080h,0f4h,040h,052h,040h,0f6h,0e0h,001h,0fah,0feh,002h,0eeh,002h,0e2h	; a2d4  ....@R@.........
	defb 002h,072h,010h,071h,07eh,081h,008h,080h,0c0h,070h,084h,010h,011h,052h,010h,051h	; a2e4  .r.q~....p...R.Q
	defb 07eh,051h,008h,050h,0c0h,010h,011h,040h,084h,010h,011h,042h,010h,041h,07eh,041h	; a2f4  ~Q.P...@...B.A~A
	defb 008h,030h,0c0h,030h,084h,010h,011h,032h,010h,021h,07eh,021h,008h,010h,0c0h,010h	; a304  .0.0...2.!~!....
	defb 084h,0ffh,0feh,002h,0e0h,001h,0e2h,002h,0a1h,008h,0a0h,0bfh,0b0h,084h,0b0h,060h	; a314  ...............`
	defb 0a0h,042h,010h,011h,081h,008h,080h,0bfh,070h,084h,070h,060h,060h,042h,010h,011h	; a324  .B......p.p``B..
	defb 061h,008h,060h,0bfh,050h,084h,050h,060h,050h,042h,010h,011h,041h,008h,040h,0bfh	; a334  a.`.P.P`PB..A.@.
	defb 030h,084h,030h,060h,020h,042h,0ffh,0feh,002h,0e3h,001h,0e4h,010h,047h,080h,0e4h	; a344  0.0` B.......G..
	defb 00ah,096h,080h,0e4h,00eh,087h,000h,048h,000h,0ffh,0feh,002h,0e3h,001h,0e4h,01fh	; a354  .......H........
	defb 090h,02fh,0e4h,01eh,090h,032h,0e4h,01dh,090h,02eh,0e4h,01ch,090h,02fh,0e4h,01bh	; a364  ./...2......./..
	defb 090h,02eh,0feh,002h,0e3h,001h,0e4h,019h,070h,029h,0e4h,018h,0a0h,030h,0e4h,017h	; a374  ........p)...0..
	defb 090h,02dh,0e4h,018h,070h,02bh,0e4h,017h,080h,02dh,0e4h,016h,070h,029h,0e4h,015h	; a384  .-..p+...-..p)..
	defb 0a0h,030h,0e4h,014h,090h,02dh,0e4h,013h,070h,02bh,0e4h,012h,080h,02dh,0e4h,011h	; a394  .0...-..p+...-..
	defb 070h,029h,0e4h,010h,0a0h,030h,0e4h,00fh,090h,02dh,0e4h,00eh,070h,02bh,0e4h,00dh	; a3a4  p)...0...-..p+..
	defb 080h,02dh,0ffh,0feh,002h,0e2h,001h,083h,090h,090h,02fh,090h,031h,090h,02eh,090h	; a3b4  .-......../.1...
	defb 02fh,090h,02eh,090h,02fh,0feh,002h,0e2h,001h,080h,029h,080h,030h,080h,02dh,080h	; a3c4  /.../.....).0.-.
	defb 02bh,080h,02dh,080h,029h,080h,030h,080h,02dh,080h,02bh,080h,02dh,080h,029h,080h	; a3d4  +.-.).0.-.+.-.).
	defb 030h,080h,02dh,080h,02bh,0ffh,0ffh,0feh,002h,0e3h,001h,0e4h,000h,0a0h,096h,0e4h	; a3e4  0.-.+...........
	defb 011h,0a0h,0c9h,0a1h,030h,090h,089h,000h,000h,0e4h,000h,080h,03bh,0e4h,011h,080h	; a3f4  ....0...........
	defb 04eh,080h,062h,070h,027h,000h,000h,0e4h,000h,070h,03bh,0e4h,011h,070h,04eh,070h	; a404  N.bp'....p...pNp
	defb 062h,060h,027h,000h,000h,0e4h,000h,060h,03bh,0e4h,011h,060h,04eh,060h,062h,050h	; a414  b`'....`...`N`bP
	defb 027h,000h,000h,0e4h,000h,040h,03bh,0e4h,011h,040h,04eh,040h,062h,030h,027h,000h	; a424  '....@...@N@b0'.
	defb 000h,0e4h,000h,030h,03bh,0e4h,011h,030h,04eh,030h,062h,020h,027h,000h,000h,0e4h	; a434  ...0...0N0b '...
	defb 000h,020h,03bh,0e4h,011h,020h,04eh,020h,062h,000h,027h,000h,000h,0ffh,0feh,002h	; a444  . ... N b.'.....
	defb 0e2h,001h,0c2h,0f0h,0c3h,0f0h,0b5h,0f0h,0b2h,0b0h,0c3h,0b0h,0c4h,0b0h,000h,000h	; a454  ................
	defb 0c2h,000h,0b3h,000h,0b4h,000h,0b5h,000h,092h,008h,0a3h,008h,0a4h,008h,0a5h,008h	; a464  ................
	defb 082h,000h,092h,0a0h,093h,040h,093h,0e0h,094h,080h,095h,020h,072h,000h,083h,000h	; a474  .....@..... r...
	defb 084h,000h,085h,000h,072h,008h,073h,008h,074h,008h,075h,008h,063h,000h,064h,000h	; a484  ....r.s.t.u.c.d.
	defb 065h,000h,042h,008h,043h,008h,044h,008h,045h,008h,032h,000h,033h,000h,034h,000h	; a494  e.B.C.D.E.2.3.4.
	defb 035h,000h,0ffh,0feh,002h,0e2h,001h,080h,0b9h,090h,0b0h,090h,0a1h,080h,09ah,080h	; a4a4  5...............
	defb 098h,070h,090h,070h,08eh,000h,000h,0fbh,002h,0abh,0a4h,080h,0b9h,080h,0b0h,080h	; a4b4  .p.p............
	defb 0a1h,070h,09ah,070h,098h,070h,090h,060h,08eh,000h,000h,060h,0b9h,060h,0b0h,060h	; a4c4  .p.p.p.`...`.`.`
	defb 0a1h,050h,09ah,050h,098h,040h,090h,040h,08eh,000h,000h,040h,0b9h,040h,0b0h,040h	; a4d4  .P.P.@.@...@.@.@
	defb 0a1h,030h,09ah,030h,098h,030h,090h,030h,08eh,000h,000h,030h,0b9h,030h,0b0h,030h	; a4e4  .0.0.0.0...0.0.0
	defb 0a1h,020h,09ah,020h,098h,020h,090h,010h,08eh,000h,000h,0fbh,002h,0efh,0a4h,0ffh	; a4f4  . . . ..........
	defb 0feh,002h,0e2h,001h,093h,000h,095h,070h,0e1h,002h,0e4h,018h,009h,0e4h,009h,009h	; a504  .......p........
	defb 0e4h,007h,009h,0e2h,001h,096h,000h,093h,040h,095h,080h,0e1h,002h,0e4h,00eh,009h	; a514  ........@.......
	defb 0e3h,004h,0e4h,01fh,080h,026h,080h,025h,080h,024h,080h,023h,080h,022h,080h,021h	; a524  .....&.%.$.#.".!
	defb 080h,020h,080h,01fh,080h,01eh,0e3h,003h,030h,026h,030h,025h,030h,024h,030h,023h	; a534  . ......0&0%0$0#
	defb 030h,022h,030h,021h,030h,020h,030h,01fh,030h,01eh,0ffh,0feh,002h,0e3h,002h,0e4h	; a544  0"0!0 0.0.......
	defb 01dh,080h,01eh,080h,01fh,080h,020h,080h,021h,080h,022h,080h,023h,080h,024h,070h	; a554  ...... .!.".#.$p
	defb 025h,070h,026h,070h,027h,070h,028h,070h,029h,070h,02ah,070h,02bh,070h,02ch,070h	; a564  %p&p'p(p)p*p+p,p
	defb 02dh,070h,02eh,060h,02fh,060h,030h,060h,031h,060h,032h,060h,033h,050h,034h,050h	; a574  -p.`/`0`1`2`3P4P
	defb 035h,050h,036h,050h,037h,050h,038h,050h,039h,050h,03ah,050h,03bh,050h,03ch,040h	; a584  5P6P7P8P9P:P.P<@
	defb 03dh,040h,03eh,040h,03fh,0ffh,0ffh,0feh,002h,0e2h,001h,061h,03bh,071h,03ch,071h	; a594  =@>@?......a.q<q
	defb 03dh,081h,03eh,081h,03fh,0e2h,003h,091h,040h,091h,046h,0a1h,050h,0a1h,050h,0b1h	; a5a4  =.>.?...@.F.P.P.
	defb 060h,0a1h,080h,091h,081h,091h,080h,081h,081h,081h,080h,071h,081h,071h,080h,061h	; a5b4  `..........q.q.a
	defb 080h,061h,080h,051h,080h,0e2h,00ah,031h,080h,0ffh,0feh,002h,0eeh,004h,0e2h,001h	; a5c4  .a.Q...1........
	defb 000h,000h,051h,03bh,061h,03ch,071h,03dh,081h,03eh,091h,03fh,0e2h,003h,0a1h,040h	; a5d4  ..Q.a<q=.>.?...@
	defb 0a1h,046h,0a1h,050h,0b1h,060h,0b1h,070h,0b1h,080h,0a1h,081h,091h,080h,081h,081h	; a5e4  .F.P.`.p........
	defb 071h,080h,061h,081h,051h,080h,041h,080h,031h,080h,021h,080h,0e2h,00ah,021h,080h	; a5f4  q.a.Q.A.1.!...!.
	defb 0ffh,0feh,002h,0e3h,001h,0e4h,019h,090h,029h,0e4h,018h,080h,030h,0e4h,017h,090h	; a604  ........)...0...
	defb 02dh,0e4h,016h,0a0h,02bh,0e4h,015h,090h,02dh,0e4h,014h,090h,02ch,0e4h,013h,090h	; a614  -...+...-...,...
	defb 02fh,0e4h,012h,090h,028h,0fbh,003h,009h,0a6h,0e4h,011h,070h,029h,0e4h,010h,080h	; a624  /...(......p)...
	defb 030h,0e4h,00fh,080h,02dh,0e4h,00eh,070h,02bh,0e4h,00dh,070h,02dh,0e4h,00ch,070h	; a634  0...-..p+..p-..p
	defb 02ch,0e4h,00bh,070h,02fh,0e4h,00ah,060h,028h,0e4h,009h,060h,029h,0e4h,008h,060h	; a644  ,..p/..`(..`)..`
	defb 030h,0e4h,007h,060h,02dh,0e4h,006h,060h,02bh,0e4h,005h,060h,02dh,0e4h,004h,060h	; a654  0..`-..`+..`-..`
	defb 02ch,0e4h,003h,040h,02fh,0e4h,002h,040h,028h,0e4h,009h,040h,029h,0e4h,008h,040h	; a664  ,..@/..@(..@)..@
	defb 030h,0e4h,007h,040h,02dh,0e4h,006h,040h,02bh,0e4h,005h,040h,02dh,0e4h,004h,030h	; a674  0..@-..@+..@-..0
	defb 02ch,0e4h,003h,030h,02fh,0e4h,002h,030h,028h,0e4h,009h,030h,029h,0e4h,008h,030h	; a684  ,..0/..0(..0)..0
	defb 030h,0e4h,007h,030h,02dh,0e4h,006h,030h,02bh,0ffh,0feh,002h,0e2h,001h,084h,080h	; a694  0..0-..0+.......
	defb 0a0h,04eh,0a0h,058h,0a0h,054h,0a0h,052h,090h,057h,090h,05ah,090h,056h,090h,04eh	; a6a4  .N.X.T.R.W.Z.V.N
	defb 090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h,056h,0fbh,002h,0b2h,0a6h	; a6b4  .X.T.R.W.Z.V....
	defb 090h,04eh,090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h,056h,070h,04eh	; a6c4  .N.X.T.R.W.Z.VpN
	defb 070h,058h,070h,054h,060h,052h,060h,057h,060h,05ah,060h,056h,040h,04eh,040h,058h	; a6d4  pXpT`R`W`Z`V@N@X
	defb 040h,054h,040h,052h,040h,057h,040h,05ah,040h,056h,020h,04eh,020h,058h,020h,054h	; a6e4  @T@R@W@Z@V N X T
	defb 020h,052h,020h,057h,020h,05ah,020h,056h,0ffh,0feh,002h,0f9h,00dh,0a7h,0ffh,0feh	; a6f4   R W Z V........
	defb 002h,0eeh,003h,0e0h,001h,0f9h,00dh,0a7h,0ffh,0e2h,001h,0a1h,003h,0a1h,002h,0a1h	; a704  ................
	defb 002h,0a1h,003h,0a1h,002h,0a1h,001h,091h,001h,091h,001h,091h,001h,091h,000h,091h	; a714  ................
	defb 002h,091h,001h,081h,000h,081h,002h,081h,000h,081h,001h,081h,000h,081h,001h,071h	; a724  ...............q
	defb 001h,071h,001h,071h,000h,071h,001h,071h,001h,071h,000h,061h,000h,060h,0feh,061h	; a734  .q.q.q.q.q.a.`.a
	defb 001h,061h,000h,061h,002h,060h,0feh,051h,001h,051h,001h,051h,000h,050h,0feh,051h	; a744  .a.a.`.Q.Q.Q.P.Q
	defb 000h,051h,000h,0fah,0ffh,0feh,002h,0f9h,069h,0a7h,0ffh,0feh,002h,0eeh,002h,0e0h	; a754  .Q......i.......
	defb 001h,0f9h,069h,0a7h,0ffh,0e2h,002h,090h,081h,090h,081h,090h,080h,080h,081h,080h	; a764  ..i.............
	defb 080h,080h,081h,070h,080h,070h,081h,070h,080h,060h,081h,060h,080h,060h,080h,050h	; a774  ...p.p.p.`.`.`.P
	defb 080h,050h,080h,050h,080h,050h,07fh,050h,080h,050h,080h,050h,080h,040h,07fh,040h	; a784  .P.P.P.P.P.P.@.@
	defb 080h,040h,07fh,040h,080h,040h,07fh,040h,080h,040h,080h,0fah,0ffh,0feh,002h,0e2h	; a794  .@.@.@.@.@......
	defb 003h,071h,039h,081h,03ah,081h,03bh,081h,03ch,091h,03dh,091h,03eh,091h,03fh,0e2h	; a7a4  .q9.:...<.=.>.?.
	defb 003h,0a1h,040h,0a1h,046h,0b1h,050h,0b1h,050h,0c1h,060h,0b1h,080h,0a1h,081h,0a1h	; a7b4  ..@.F.P.P.`.....
	defb 080h,091h,081h,091h,080h,081h,081h,081h,080h,071h,080h,071h,080h,061h,080h,0e2h	; a7c4  .........q.q.a..
	defb 00ah,041h,080h,0ffh,0feh,002h,0eeh,004h,0e2h,003h,000h,000h,061h,039h,071h,03ah	; a7d4  .A..........a9q:
	defb 071h,03bh,071h,03ch,081h,03dh,081h,03eh,081h,03fh,0e2h,003h,091h,040h,0a1h,046h	; a7e4  q.q<.=.>.?...@.F
	defb 0b1h,050h,0c1h,060h,0c1h,070h,0c1h,080h,0b1h,081h,0a1h,080h,091h,081h,081h,080h	; a7f4  .P.`.p..........
	defb 071h,081h,061h,080h,051h,080h,041h,080h,031h,080h,0e2h,00ah,031h,080h,0ffh,0feh	; a804  q.a.Q.A.1...1...
	defb 002h,0e2h,001h,0a3h,000h,0a5h,070h,0e1h,002h,0e4h,018h,00ah,0e4h,009h,00ah,0e4h	; a814  ......p.........
	defb 007h,00ah,0e2h,001h,0a6h,000h,0a3h,040h,0a5h,080h,0e1h,002h,0e4h,00eh,00ah,0e3h	; a824  .......@........
	defb 004h,0e4h,01fh,090h,026h,090h,025h,090h,024h,090h,023h,090h,022h,090h,021h,090h	; a834  ....&.%.$.#.".!.
	defb 020h,090h,01fh,090h,01eh,0e3h,003h,040h,026h,040h,025h,040h,024h,040h,023h,040h	; a844   ......@&@%@$@#@
	defb 022h,040h,021h,040h,020h,040h,01fh,040h,01eh,0ffh,0ffh,09fh,0a8h,0adh,0a8h,0b9h	; a854  "@!@ @.@........
	defb 0a8h,0c1h,0a8h,0c9h,0a8h,0d1h,0a8h,0d9h,0a8h,04fh,0a9h,04fh,0a9h,04fh,0a9h,04fh	; a864  .........O.O.O.O
	defb 0a9h,0e1h,0a8h,0e9h,0a8h,0f1h,0a8h,04fh,0a9h,0f9h,0a8h,0fdh,0a8h,003h,0a9h,019h	; a874  .......O........
	defb 0a9h,01fh,0a9h,025h,0a9h,02bh,0a9h,02fh,0a9h,033h,0a9h,037h,0a9h,009h,0a9h,00dh	; a884  ...%.+./.3.7....
	defb 0a9h,011h,0a9h,03dh,0a9h,043h,0a9h,049h,0a9h,0abh,0a8h,0f8h,0feh,01bh,0a2h,01bh	; a894  ...=.C.I........
	defb 0a2h,01bh,0a2h,01bh,0a2h,01bh,0a2h,000h,001h,0f8h,0feh,01ch,0a2h,030h,0a2h,030h	; a8a4  .............0.0
	defb 0a2h,01bh,0a2h,01bh,0a2h,0e0h,016h,000h,0aah,00ch,0abh,021h,0ach,0e0h,016h,08fh	; a8b4  ...........!....
	defb 0adh,068h,0abh,000h,0aah,0e0h,016h,041h,0b1h,02fh,0b0h,06fh,0afh,0e0h,016h,0d3h	; a8c4  .h.....A./.o....
	defb 0adh,0d9h,0abh,000h,0aah,0e0h,050h,000h,0aah,0a0h,0abh,070h,0adh,0e0h,050h,0a3h	; a8d4  ......P....p..P.
	defb 0aeh,0a0h,0afh,0c6h,0b0h,0e0h,050h,000h,0aah,0d4h,0aah,087h,0ach,0e0h,050h,07ch	; a8e4  ......P.......P|
	defb 0adh,02ah,0aeh,0fah,0aeh,008h,020h,066h,0a2h,018h,020h,097h,0a2h,09dh,0a2h,018h	; a8f4  .*.... f.. .....
	defb 020h,0dfh,0a2h,016h,0a3h,010h,002h,04bh,0a3h,010h,002h,04bh,0a3h,0e0h,030h,0a1h	; a904   ......K...K..0.
	defb 0a7h,0d8h,0a7h,013h,0a8h,018h,010h,05eh,0a3h,0b7h,0a3h,0c0h,030h,0ebh,0a3h,052h	; a914  .......^....0..R
	defb 0a4h,0c0h,030h,0ebh,0a3h,052h,0a4h,010h,001h,0a7h,0a4h,010h,020h,004h,0a5h,010h	; a924  ..0..R...... ...
	defb 020h,04fh,0a5h,018h,008h,09bh,0a5h,0ceh,0a5h,018h,028h,005h,0a6h,09eh,0a6h,018h	; a934   O........(.....
	defb 030h,0fdh,0a6h,003h,0a7h,018h,030h,059h,0a7h,05fh,0a7h,010h,001h,05eh,0a8h,060h	; a944  0.....0Y._...^.`
	defb 034h,060h,035h,060h,036h,060h,037h,060h,038h,060h,039h,060h,03ah,060h,03bh,060h	; a954  4`5`6`7`8`9`:`.`
	defb 03ch,050h,03dh,050h,03eh,050h,03fh,0ffh,0feh,002h,0e2h,002h,092h,0a0h,092h,0b0h	; a964  <P=P>P?.........
	defb 092h,0d0h,092h,0f0h,093h,000h,093h,020h,093h,040h,093h,060h,093h,080h,093h,0a0h	; a974  ....... .@.`....
	defb 093h,0c0h,093h,0e0h,094h,060h,094h,0e0h,095h,060h,095h,0d0h,062h,0a0h,062h,0b0h	; a984  .....`...`..b.b.
	defb 062h,0d0h,062h,0f0h,063h,000h,063h,020h,063h,040h,063h,060h,063h,080h,063h,0a0h	; a994  b.b.c.c c@c`c.c.
	defb 063h,0c0h,063h,0e0h,064h,060h,064h,0e0h,065h,060h,065h,0d0h,0ffh,0feh,002h,0e2h	; a9a4  c.c.d`d.e`e.....
	defb 001h,061h,03bh,071h,03ch,071h,03dh,081h,03eh,081h,03fh,0e2h,003h,091h,040h,091h	; a9b4  .a.q<q=.>.?...@.
	defb 046h,0a1h,050h,0a1h,050h,0b1h,060h,0a1h,080h,091h,081h,091h,080h,081h,081h,081h	; a9c4  F.P.P.`.........
	defb 080h,071h,081h,071h,080h,061h,080h,061h,080h,051h,080h,0e2h,00ah,031h,080h,0ffh	; a9d4  .q.q.a.a.Q...1..
	defb 0feh,002h,0eeh,004h,0e2h,001h,000h,000h,051h,03bh,061h,03ch,071h,03dh,081h,03eh	; a9e4  ........Q.a<q=.>
	defb 091h,03fh,0e2h,003h,0a1h,040h,0a1h,046h,0a1h,050h,0b1h,060h	; a9f4  .?...@.F.P.`
