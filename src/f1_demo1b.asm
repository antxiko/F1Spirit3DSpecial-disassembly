; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - demo1b (se ejecuta en 0x4000)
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
L_43C2:	equ 0x043c2
L_71C1:	equ 0x071c1

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l56e9h:	equ 0x056e9
l71beh:	equ 0x071be

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4000..0x4355  (853 bytes)
DATA_4000:
	defb 004h,0efh,0f5h,0eeh,0fbh,005h,0f1h,0e9h,0f0h,008h,0eeh,0f1h,0eeh,001h,0efh,0f8h	; 4000  ................
	defb 005h,0f1h,007h,0f0h,0e8h,0eeh,0ffh,0eeh,0efh,0efh,0f8h,004h,0f0h,0f0h,0f0h,000h	; 4010  ................
	defb 0f0h,0f0h,0f0h,000h,005h,0f1h,0edh,0f1h,005h,0f0h,0f0h,0f0h,000h,0f0h,0f8h,005h	; 4020  ................
	defb 0f1h,003h,0f1h,0ebh,0f0h,000h,0f0h,0f0h,0f0h,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h	; 4030  ................
	defb 0f0h,0f1h,000h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h	; 4040  ................
	defb 0f0h,0f1h,000h,0f1h,0f0h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h	; 4050  ................
	defb 000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,08bh,03eh,094h,03eh,09fh,03eh,094h,03eh,09fh	; 4060  ........>.>.>.>.
	defb 03eh,0aah,03eh,0b3h,03eh,0beh,03eh,0b3h,03eh,0beh,03eh,0c9h,03eh,0d2h,03eh,0dbh	; 4070  >.>.>.>.>.>.>.>.
	defb 03eh,0e4h,03eh,0edh,03eh,0f6h,03eh,0fdh,03eh,006h,03fh,00fh,03fh,018h,03fh,021h	; 4080  >.>.>.>.>.?.?.?!
	defb 03fh,021h,03fh,021h,03fh,021h,03fh,021h,03fh,026h,03fh,02fh,03fh,03ah,03fh,02fh	; 4090  ?!?!?!?!?&?/?:?/
	defb 03fh,03ah,03fh,045h,03fh,04eh,03fh,059h,03fh,04eh,03fh,059h,03fh,064h,03fh,06dh	; 40a0  ?:?E?N?Y?N?Y?d?m
	defb 03fh,076h,03fh,07fh,03fh,088h,03fh,0f6h,03eh,0fdh,03eh,006h,03fh,00fh,03fh,018h	; 40b0  ?v?.?.?.>.>.?.?.
	defb 03fh,021h,03fh,021h,03fh,021h,03fh,021h,03fh,021h,03fh,091h,03fh,09ah,03fh,0a5h	; 40c0  ?!?!?!?!?!?.?.?.
	defb 03fh,09ah,03fh,0a5h,03fh,0b0h,03fh,0b9h,03fh,0c4h,03fh,0b9h,03fh,0c4h,03fh,0cfh	; 40d0  ?.?.?.?.?.?.?.?.
	defb 03fh,0d8h,03fh,0e1h,03fh,0eah,03fh,0f3h,03fh,0f6h,03eh,0fdh,03eh,006h,03fh,00fh	; 40e0  ?.?.?.?.?.>.>.?.
	defb 03fh,018h,03fh,021h,03fh,021h,03fh,021h,03fh,021h,03fh,021h,03fh,0fch,03fh,005h	; 40f0  ?.?!?!?!?!?!?.?.
	defb 040h,010h,040h,005h,040h,010h,040h,01bh,040h,024h,040h,02fh,040h,024h,040h,02fh	; 4100  @.@.@.@.@$@/@$@/
	defb 040h,03ah,040h,043h,040h,04ch,040h,055h,040h,05eh,040h,0f6h,03eh,0fdh,03eh,006h	; 4110  @:@C@L@U@^@.>.>.
	defb 03fh,00fh,03fh,018h,03fh,021h,03fh,021h,03fh,021h,03fh,021h,03fh,021h,03fh,000h	; 4120  ?.?.?!?!?!?!?!?.
	defb 004h,008h,00dh,011h,016h,01ah,01fh,023h,028h,02ch,030h,035h,039h,03dh,042h,046h	; 4130  .......#(,059=BF
	defb 04ah,04fh,053h,057h,05bh,05fh,064h,068h,06ch,070h,074h,078h,07ch,080h,083h,087h	; 4140  JOSW[_dhlptx|...
	defb 08bh,08fh,092h,096h,09ah,09dh,0a1h,0a4h,0a7h,0abh,0aeh,0b1h,0b5h,0b8h,0bbh,0beh	; 4150  ................
	defb 0c1h,0c4h,0c6h,0c9h,0cch,0cfh,0d1h,0d4h,0d6h,0d9h,0dbh,0ddh,0dfh,0e2h,0e4h,0e6h	; 4160  ................
	defb 0e8h,0e9h,0ebh,0edh,0eeh,0f0h,0f2h,0f3h,0f4h,0f6h,0f7h,0f8h,0f9h,0fah,0fbh,0fch	; 4170  ................
	defb 0fch,0fdh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,010h,014h,018h,01ch,020h,024h	; 4180  .............. $
	defb 028h,02ch,030h,034h,038h,03ch,040h,044h,048h,04ch,050h,054h,058h,05ch,060h,064h	; 4190  (,048<@DHLPTX\`d
	defb 068h,06ch,070h,074h,078h,07ch,080h,084h,088h,08ch,090h,094h,098h,09ch,0a0h,0a4h	; 41a0  hlptx|..........
	defb 0a8h,0ach,0b0h,0b4h,0b8h,0bch,0c0h,0c4h,0c8h,0cch,0d0h,0d4h,0d8h,0dch,0e0h,0e4h	; 41b0  ................
	defb 0e8h,0efh,0f0h,0f4h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,014h,018h,01ch,020h,020h,020h,024h,024h,024h,028h	; 41e0  .........   $$$(
	defb 02ch,02ch,028h,028h,02ch,02ch,030h,030h,034h,038h,038h,03ch,03ch,03ch,040h,044h	; 41f0  ,,((,,00488<<<@D
	defb 044h,048h,048h,04ch,04ch,050h,050h,030h,034h,034h,038h,03ch,03ch,040h,044h,044h	; 4200  DHHLLPP0448<<@DD
	defb 048h,048h,04ch,050h,050h,054h,054h,054h,054h,058h,05ch,05ch,060h,064h,064h,068h	; 4210  HHLPPTTTTX\\`ddh
	defb 068h,06ch,070h,070h,074h,074h,078h,07ch,07ch,080h,04ch,050h,050h,050h,054h,058h	; 4220  hlppttx||.LPPPTX
	defb 058h,058h,05ch,05ch,060h,060h,064h,064h,064h,068h,068h,06ch,070h,070h,074h,074h	; 4230  XX\\``dddhhlpptt
	defb 078h,078h,078h,07ch,07ch,080h,080h,084h,084h,088h,088h,08ch,08ch,090h,090h,000h	; 4240  xxx||...........
	defb 002h,004h,006h,008h,00ah,00ch,00eh,010h,012h,014h,016h,018h,01ah,01ch,01eh,022h	; 4250  ..............."
	defb 022h,024h,026h,028h,02ah,02ch,02eh,033h,032h,034h,036h,038h,03ah,03ch,03eh,044h	; 4260  "$&(*,.32468:<>D
	defb 042h,044h,046h,048h,04ah,04ch,04eh,055h,052h,054h,056h,058h,05ah,05ch,05eh,066h	; 4270  BDFHJLNURTVXZ\^f
	defb 062h,064h,066h,068h,06ah,06ch,06eh,077h,072h,074h,076h,078h,07ah,07ch,07eh,000h	; 4280  bdfhjlnwrtvxz|~.
	defb 001h,0e0h,000h,0c0h,000h,070h,000h,080h,000h,080h,000h,080h,000h,060h,000h,000h	; 4290  .....p.......`..
	defb 0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,0bfh	; 42a0  ................
	defb 042h,0bfh,042h,0bfh,042h,0bfh,042h,0bfh,042h,0bfh,042h,0bfh,042h,0bfh,042h,022h	; 42b0  B.B.B.B.B.B.B.B"
	defb 000h,001h,022h,000h,001h,022h,000h,001h,022h,000h,001h,022h,000h,001h,022h,000h	; 42c0  ..".."..".."..".
	defb 001h,022h,000h,001h,022h,000h,001h,022h,000h,001h,022h,000h,001h,022h,007h,009h	; 42d0  ."..".."..".."..
	defb 022h,008h,00ah,022h,000h,001h,022h,000h,001h,022h,000h,001h,022h,000h,001h,022h	; 42e0  ".."..".."..".."
	defb 000h,001h,022h,000h,001h,022h,000h,001h,022h,000h,001h,022h,00fh,011h,022h,010h	; 42f0  ..".."..".."..".
	defb 012h,022h,014h,016h,022h,015h,017h,022h,014h,016h,022h,015h,017h,022h,01ah,016h	; 4300  ."..".."..".."..
	defb 022h,01bh,017h,022h,01ah,016h,022h,01bh,017h,022h,01eh,0ffh,022h,01fh,0ffh,022h	; 4310  ".."..".."..".."
	defb 021h,023h,022h,022h,024h,022h,021h,023h,022h,022h,024h,022h,027h,023h,022h,028h	; 4320  !#""$"!#""$"'#"(
	defb 024h,022h,027h,023h,022h,028h,024h,022h,02bh,0ffh,022h,02ch,0ffh,022h,02dh,0ffh	; 4330  $"'#"($"+.",."-.
	defb 022h,02eh,0ffh,022h,02dh,0ffh,022h,02eh,0ffh,022h,02fh,0ffh,022h,02eh,0ffh,022h	; 4340  ".."-.".."/.".."
	defb 02fh,0ffh,022h,02eh,0ffh	; 4350

; ======================================================================
; CODIGO 0x4355..0x43de  (137 bytes)
; ======================================================================


L_4355:
	ld a,(0c412h)		;4355
	and a			;4358
	ret nz			;4359
	xor a			;435a
	ld (0d000h),a		;435b
	ld de,(0c407h)		;435e
	ld a,(0c575h)		;4362
	and a			;4365
	jr nz,choque_2		;4366
	ld hl,(0c573h)		;4368
	ld a,(0c550h)		;436b
	and a			;436e
	call nz,L_4388		;436f
choque_2:		; el segundo
	ld a,(0c5b5h)		;4372   ; ya empujado?
	and a			;4375   ; sin el: nada
	ret nz			;4376
	ld a,001h		;4377   ; 0xD000 = 1
	ld (0d000h),a		;4379   ; 0xD000 = 1
	ld de,(0c407h)		;437c   ; el jugador
	ld hl,(0c5b3h)		;4380   ; la linea y la x del segundo
	ld a,(0c590h)		;4383   ; activo?
	and a			;4386
	ret z			;4387
L_4388:
	ld a,h			;4388   ; dx
	sub d			;4389
	ld h,a			;438a
	ld a,l			;438b   ; dy - 8
	sub 008h		;438c
	sub e			;438e
	ld l,a			;438f
	add a,008h		;4390   ; a menos de 8?
	cp 011h		;4392
	ret nc			;4394
	ld a,h			;4395   ; a menos de 28?
	add a,01ch		;4396
	cp 039h		;4398
	ret nc			;439a
	ld a,(0c115h)		;439b   ; la velocidad
	cp 012h		;439e
	ld a,014h		;43a0   ; 0x14...
	jr c,L_43A6		;43a2
	ld a,015h		;43a4   ; ...o 0x15 a 18 o mas
L_43A6:
	call 09003h		;43a6   ; -> son1 entrada_pide | el golpe
	ld a,h			;43a9   ; de frente (dx entre -4 y 4)?
	add a,004h		;43aa
	cp 009h		;43ac
	jr c,$+122		;43ae
	ld a,l			;43b0   ; dy = 0?
	and a			;43b1
	jr z,$+112		;43b2
	ld a,l			;43b4   ; |dy| x 4
	add a,a			;43b5
	add a,a			;43b6
	jr nc,L_43BB		;43b7
	neg		;43b9
L_43BB:
	ld c,a			;43bb   ; |dy| x 4
	ld a,h			;43bc   ; |dx| / 8
	and a			;43bd
	jp p,L_43C2		;43be
	neg		;43c1
	rra			;43c3   ; / 8
	rra			;43c4
	rra			;43c5
	and 01fh		;43c6
	add a,c			;43c8   ; +
	ld de,043deh		;43c9   ; la tabla de contacto
	call 08079h		;43cc   ; -> carg1 suma_de
	ld a,h			;43cf   ; el bit de dx and 7
	and 007h		;43d0
	inc a			;43d2
	ld b,a			;43d3
	ld a,(de)			;43d4   ; el byte
contacto_bit:		; rota hasta el bit
	rlca			;43d5   ; rota
	djnz contacto_bit		;43d6
	and 001h		;43d8   ; el bit
	jr z,$+40		;43da   ; sin contacto
	jr $+54		;43dc   ; con contacto

; ----------------------------------------------------------------------
; DATOS sin identificar  0x43de..0x4402  (36 bytes)
DATA_43DE:
	defb 0ffh,0feh,000h,000h,0ffh,0feh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 43de  ................
	defb 0ffh,0ffh,0c0h,000h,0ffh,0ffh,0fch,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0f0h	; 43ee  ................
	defb 0ffh,0ffh,0ffh,0fch	; 43fe

; ======================================================================
; CODIGO 0x4402..0x44c6  (196 bytes)
; ======================================================================


caso_a:		; los casos 0, 1, 4 y 5 segun los signos de dx y dy
	ld a,h			;4402   ; dx negativo?
	add a,a			;4403
	jr nc,L_440C		;4404
	ld a,l			;4406   ; dy negativo?
	add a,a			;4407
	jr nc,L_4432		;4408
	jr L_4442		;440a
L_440C:
	ld a,l			;440c
	add a,a			;440d
	jr nc,L_442E		;440e
	jr L_443E		;4410
caso_b:		; los casos 8 a 11
	ld a,l			;4412   ; dy negativo?
	add a,a			;4413
	jr nc,L_441C		;4414
	ld a,h			;4416   ; dx negativo?
	add a,a			;4417
	jr nc,L_4456		;4418
	jr L_445A		;441a
L_441C:
	ld a,h			;441c
	add a,a			;441d
	jr nc,L_4446		;441e
	jr L_444A		;4420
L_4422:
	ld a,h			;4422
	add a,a			;4423
	jr nc,L_443A		;4424
	jr L_4436		;4426
L_4428:
	ld a,l			;4428
	add a,a			;4429
	jr nc,L_444E		;442a
	jr L_4452		;442c
L_442E:
	ld c,000h		;442e
	jr caso_haz		;4430
L_4432:
	ld c,001h		;4432
	jr caso_haz		;4434
L_4436:
	ld c,002h		;4436
	jr caso_haz		;4438
L_443A:
	ld c,003h		;443a
	jr caso_haz		;443c
L_443E:
	ld c,004h		;443e
	jr caso_haz		;4440
L_4442:
	ld c,005h		;4442
	jr caso_haz		;4444
L_4446:
	ld c,006h		;4446
	jr caso_haz		;4448
L_444A:
	ld c,007h		;444a
	jr caso_haz		;444c
L_444E:
	ld c,008h		;444e
	jr caso_haz		;4450
L_4452:
	ld c,009h		;4452
	jr caso_haz		;4454
L_4456:
	ld c,00ah		;4456
	jr caso_haz		;4458
L_445A:
	ld c,00bh		;445a
caso_haz:		; el empujon del rival y las averias
	push bc			;445c
	call L_4464		;445d   ; el empujon y el jugador
	pop bc			;4460
	jp averias		;4461   ; las averias
L_4464:
	ld a,(0d000h)		;4464
	and a			;4467
	ld de,0c582h		;4468
	jr z,L_4470		;446b
	ld de,0c5c2h		;446d
L_4470:
	ld a,c			;4470
	inc a			;4471
	ld (de),a			;4472
	ld b,h			;4473
	ld a,c			;4474
	cp 002h		;4475
	jr z,$+91		;4477
	cp 003h		;4479
	jr z,$+87		;447b
	cp 008h		;447d
	jr z,$+114		;447f
	cp 009h		;4481
	jp z,L_44FE		;4483
	cp 00ah		;4486
	call nc,L_44FE		;4488
	ld a,c			;448b
	ld hl,044c6h		;448c
	call 08074h		;448f   ; -> carg1 suma_hl
	ld a,(hl)			;4492
	ld (0c418h),a		;4493
	call empuje_lado		;4496
	ld a,(0c115h)		;4499   ; la velocidad
	cp 020h		;449c
	jr c,L_44A2		;449e
	ld a,01fh		;44a0   ; 31 como mucho
L_44A2:
	sub 020h		;44a2   ; 32 - ...
	neg		;44a4
	rra			;44a6   ; ... / 4
	rra			;44a7
	and 007h		;44a8
	add a,001h		;44aa   ; + 1
	ld (0c416h),a		;44ac   ; 0xC416
	ld a,001h		;44af
	ld (0c415h),a		;44b1   ; 0xC415 = 1
	ld a,001h		;44b4
	ld (0c412h),a		;44b6   ; 0xC412 = 1: trompo
	ld a,01dh		;44b9   ; el chirrido
	jp 09003h		;44bb   ; -> son1 entrada_pide
negativo2:		; HL = -HL
	ld a,l			;44be   ; complemento a 1...
	cpl			;44bf   ; complemento...
	ld l,a			;44c0
	ld a,h			;44c1
	cpl			;44c2
	ld h,a			;44c3
	inc hl			;44c4   ; ...+ 1
	ret			;44c5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x44c6..0x44d2  (12 bytes)
DATA_44C6:
	defb 000h,001h,000h,000h,001h,000h,001h,000h,000h,000h,000h,001h	; 44c6  ............

; ======================================================================
; CODIGO 0x44d2..0x450b  (57 bytes)
; ======================================================================


L_44D2:
	ld a,002h		;44d2
	ld (0c412h),a		;44d4
empuje_lado:		; 0xC434 = 6 y 0xC413 = velocidad x 64 hacia el lado de dx
	ld a,006h		;44d7   ; 6 cuadros
	ld (0c434h),a		;44d9
susp16:		; 0xC131 += velocidad x 16
	ld a,(0c115h)		;44dc   ; la velocidad
	ld l,a			;44df
	ld h,000h		;44e0
	add hl,hl			;44e2   ; x 16
	add hl,hl			;44e3
	add hl,hl			;44e4
	add hl,hl			;44e5
	add hl,hl			;44e6
	add hl,hl			;44e7
	bit 7,b		;44e8   ; dx positivo: en negativo
	call z,negativo2		;44ea
	ld (0c413h),hl		;44ed   ; 0xC413
	ret			;44f0
L_44F1:
	ld hl,(0c114h)		;44f1
	ld de,00005h		;44f4
	add hl,de			;44f7
	ld (0c114h),hl		;44f8
	jp revoluciones		;44fb
L_44FE:
	ld hl,(0c114h)		;44fe
	srl h		;4501
	rr l		;4503
	ld (0c114h),hl		;4505
	jp revoluciones		;4508

; ----------------------------------------------------------------------
; DATOS sin identificar  0x450b..0x4524  (25 bytes)
DATA_450B:
	defb 03ah,004h,0c4h,0feh,080h,030h,006h,03eh,001h,006h,000h,018h,003h,0afh,006h,0ffh	; 450b  :....0.>........
	defb 032h,018h,0c4h,0cdh,0d7h,044h,0c3h,099h,044h	; 451b  2....D..D

; ======================================================================
; CODIGO 0x4524..0x4602  (222 bytes)
; ======================================================================


averias:		; con el trompo (casos 0-8), al azar (R): de 0 a 3 la suspension (0xC13C, una vez), de 4 a 6 el 0xC13B, la 7 el 0xC13D, la 8 el 0xC13E; casos 9-11, la mitad de las veces el aleron (0xC139, una vez)
	ld a,c			;4524   ; 9 o mas?
	cp 009h		;4525
	jr nc,L_4567		;4527
	ld a,(0c412h)		;4529   ; trompo?
	dec a			;452c
	ret nz			;452d
	ld a,r		;452e   ; R
	and 00fh		;4530
	cp 004h		;4532   ; 0-3
	jr c,L_4543		;4534
	cp 007h		;4536   ; 4-6
	jr c,L_454A		;4538
	cp 008h		;453a   ; 7
	jr c,L_4558		;453c
	cp 009h		;453e   ; 8
	jr c,averia_c13e		;4540
	ret			;4542
L_4543:
	ld a,001h		;4543
	ld (0c13ch),a		;4545
	jr L_4553		;4548
L_454A:
	ld hl,0c13bh		;454a
averia_sube:		; + 1 hasta 3
	ld a,(hl)			;454d   ; la averia
	inc a			;454e
	cp 004h		;454f   ; 4?
	ret nc			;4551
	ld (hl),a			;4552   ; + 1
L_4553:
	ld a,016h		;4553
	jp 09003h		;4555   ; -> son1 entrada_pide
L_4558:
	ld hl,0c13dh		;4558
	jr averia_sube		;455b
averia_c13e:		; 0xC13E - 1 sin bajar de 3
	ld hl,0c13eh		;455d   ; las marchas que funcionan
	ld a,(hl)			;4560
	cp 003h		;4561   ; 3: no baja mas
	ret c			;4563
	dec (hl)			;4564   ; una menos
	jr L_4553		;4565
L_4567:
	ld a,001h		;4567
	ld (0c139h),a		;4569
	jr L_4553		;456c
trompo_cuadro:		; el trompo de cada cuadro (0xC412 = 1): tras 0xC434 cuadros, empuje de lado, frena, gira la postura, gasta neumaticos y chirria; parado y de frente, se acaba. El rebote (2): el empuje de lado hasta que el jugador gira
	ld a,(0c412h)		;456e   ; 0xC412
	dec a			;4571
	ret m			;4572
	jp nz,rebote_cuadro		;4573   ; el rebote
	ld hl,0c434h		;4576   ; la espera
	ld a,(hl)			;4579
	and a			;457a
	jr z,L_4581		;457b
	dec (hl)			;457d
	jp rebote_cuadro		;457e
L_4581:
	ld de,00030h		;4581   ; de 0x30 en 0x30
	call empuja		;4584   ; el empuje de lado
	call frena		;4587   ; frena
	call gira		;458a   ; gira
	call L_45A2		;458d   ; gasta neumaticos
	ld a,(0c115h)		;4590   ; parado?
	and a			;4593
	ret nz			;4594
	ld a,(0c405h)		;4595   ; de frente?
	cp 005h		;4598
	ret nc			;459a
	xor a			;459b   ; se acabo
	ld (0c412h),a		;459c
	jp revoluciones		;459f
L_45A2:
	ld hl,0c129h		;45a2
	ld de,0c135h		;45a5
	ld b,004h		;45a8   ; 4
L_45AA:
	call L_45BE		;45aa
	and 007h		;45ad
	add a,(hl)			;45af
	ld (hl),a			;45b0
	inc hl			;45b1
	ld a,000h		;45b2
	adc a,(hl)			;45b4
	ld (hl),a			;45b5
	call c,desgaste_mas		;45b6
	inc hl			;45b9
	inc de			;45ba
	djnz L_45AA		;45bb
	ret			;45bd
L_45BE:
	push hl			;45be
	ld a,(0c003h)		;45bf
	ld l,a			;45c2
	ld a,r		;45c3
	add a,l			;45c5
	ld l,a			;45c6
	ld h,040h		;45c7
	ld a,(hl)			;45c9
	pop hl			;45ca
	ret			;45cb
gira:		; cada 0xC415 cuadros, la postura siguiente de la tabla de un sentido u otro (0xC418); cada 8 giros, mas lento
	ld hl,0c415h		;45cc   ; la cuenta
	dec (hl)			;45cf
	ret nz			;45d0
	ld de,0c416h		;45d1   ; la fuerza
	ld a,(de)			;45d4
	ld (hl),a			;45d5   ; la cuenta otra vez
	ld hl,0c43ah		;45d6   ; 0xC43A
	inc (hl)			;45d9
	ld a,(hl)			;45da
	and 007h		;45db   ; cada 8
	jr nz,gira_tabla		;45dd
	ld a,(de)			;45df   ; mas lento
	inc a			;45e0   ; + 1...
	cp 008h		;45e1
	jr nc,L_45E6		;45e3
	inc a			;45e5   ; ...+ 2
L_45E6:
	ld (de),a			;45e6
gira_tabla:		; la postura siguiente
	ld hl,04602h		;45e7   ; un sentido
	ld a,(0c418h)		;45ea
	and a			;45ed
	jr nz,gira_postura		;45ee
	ld hl,0460ah		;45f0   ; el otro
gira_postura:		; la postura
	ld de,0c405h		;45f3   ; la postura
	ld a,(de)			;45f6
	cp 00ch		;45f7   ; 12 o mas?
	jr c,L_45FC		;45f9
	xor a			;45fb   ; 0
L_45FC:
	call 08074h		;45fc   ; -> carg1 suma_hl
	ld a,(hl)			;45ff
	ld (de),a			;4600
	ret			;4601

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4602..0x4612  (16 bytes)
DATA_4602:
	defb 003h,003h,000h,005h,000h,006h,007h,004h,004h,000h,004h,000h,007h,003h,005h,006h	; 4602  ................

; ======================================================================
; CODIGO 0x4612..0x474f  (317 bytes)
; ======================================================================


frena:		; la velocidad (0xC114) - 0x80, sin bajar de 0
	ld hl,(0c114h)		;4612   ; la velocidad
	ld de,00080h		;4615
	and a			;4618
	sbc hl,de		;4619   ; - 0x80
	jr nc,L_4620		;461b
	ld hl,00000h		;461d   ; a 0
L_4620:
	ld (0c114h),hl		;4620
	ret			;4623
rebote_cuadro:		; el empuje de lado hasta que se gira hacia el o se acaba
	call gira_contra		;4624   ; gira contra?
	jr c,L_4630		;4627   ; se acaba
	ld de,00080h		;4629   ; de 0x80 en 0x80
	call empuja		;462c   ; empuja
	ret nc			;462f
L_4630:
	xor a			;4630
	ld (0c412h),a		;4631
	ret			;4634
gira_contra:		; acarreo si el jugador gira contra el empuje (bit 2 o 3 recien pulsado, segun el signo de 0xC414)
	ld a,(0c007h)		;4635   ; lo recien pulsado
	ld c,a			;4638
	ld a,(0c414h)		;4639   ; el sentido del empuje
	add a,a			;463c
	jp c,gira_contra2		;463d
	ld a,c			;4640   ; la izquierda...
	and 004h		;4641
	jr nz,L_4656		;4643
	ld a,c			;4645   ; la derecha: acarreo
	and 008h		;4646
	ret z			;4648
	scf			;4649
	ret			;464a
gira_contra2:		; al reves
	ld a,c			;464b   ; lo recien pulsado: derecha?
	and 008h		;464c
	jr nz,L_4656		;464e
	ld a,c			;4650   ; izquierda?
	and 004h		;4651
	ret z			;4653
	scf			;4654   ; acarreo
	ret			;4655
L_4656:
	xor a			;4656
	ld (0c434h),a		;4657
	ret			;465a
empuja:		; el empuje de lado (0xC413) se gasta en DE y se suma al lado del jugador (0xC403/0xC404), entre 0 y 0xFF00; acarreo cuando se acaba
	ld hl,(0c413h)		;465b   ; el empuje
	ld a,h			;465e
	or l			;465f
	scf			;4660
	ret z			;4661   ; 0: acarreo
	bit 7,h		;4662   ; negativo?
	jr z,empuja_pos		;4664
	add hl,de			;4666   ; + DE
	jr c,empuje_fin		;4667
	ld (0c413h),hl		;4669
	ld de,(0c403h)		;466c   ; el lado
	add hl,de			;4670
	jr c,L_4676		;4671   ; por debajo de 0: 0
	ld hl,00000h		;4673
L_4676:
	ld (0c403h),hl		;4676
	and a			;4679
	ret			;467a
empuje_fin:		; 0 y acarreo
	ld hl,00000h		;467b
	ld (0c413h),hl		;467e
	scf			;4681
	ret			;4682
empuja_pos:		; positivo: - DE
	and a			;4683   ; positivo
	sbc hl,de		;4684   ; - DE
	jr c,empuje_fin		;4686   ; se acabo
	ld (0c413h),hl		;4688   ; lo que queda
	ld de,(0c403h)		;468b   ; el lado
	add hl,de			;468f   ; +
	jr nc,L_4695		;4690   ; por encima: 0xFF00
	ld hl,0ff00h		;4692   ; 0xFF00
L_4695:
	ld (0c403h),hl		;4695
	and a			;4698
	ret			;4699
L_469A:
	ld hl,00000h		;469a
	ld (0d000h),hl		;469d
	call L_4755		;46a0
	call L_4779		;46a3
	call L_478E		;46a6
	ld de,(0d000h)		;46a9
	ld b,e			;46ad
	ld hl,(0c11fh)		;46ae
	ld c,l			;46b1
	call resta_f		;46b2
	ld l,c			;46b5
	ld a,(0c008h)		;46b6
	and 020h		;46b9
	jr z,L_46BE		;46bb
	dec l			;46bd
L_46BE:
	ld (0c124h),hl		;46be
	ret			;46c1
L_46C2:
	ld a,(0c11bh)		;46c2
	ld e,a			;46c5
	ld d,000h		;46c6
	ld hl,0c11ah		;46c8
	add hl,de			;46cb
	ld a,(hl)			;46cc
	neg		;46cd
	ld e,a			;46cf
	ld d,002h		;46d0
	ld hl,(0c419h)		;46d2
	and a			;46d5
	sbc hl,de		;46d6
	ld (0c419h),hl		;46d8
	ret nc			;46db
	ld hl,0c41bh		;46dc
	ld a,(hl)			;46df
	and a			;46e0
	ret z			;46e1
	dec (hl)			;46e2
	jp 01a5bh		;46e3   ; -> demo1a L_1A5B
tira:		; con los neumaticos de un lado gastados (0xC135, 0xC136) y a 13 o mas, el coche tira hacia ese lado (al azar); con los dos, 0xC199 = el disparo 1
	xor a			;46e6   ; 0xC199 = 0
	ld (0c199h),a		;46e7
	ld a,(0c115h)		;46ea   ; la velocidad
	cp 00dh		;46ed
	ret c			;46ef
	ld c,000h		;46f0
	ld a,(0c136h)		;46f2   ; un lado
	and a			;46f5
	jr z,L_46F9		;46f6
	inc c			;46f8
L_46F9:
	ld a,(0c135h)		;46f9   ; el otro
	and a			;46fc
	jr z,tira_cual		;46fd
	set 1,c		;46ff
tira_cual:		; 0: nada, 1: hacia un lado, 2: al otro, 3: los dos
	ld a,c			;4701   ; nada
	and a			;4702
	ret z			;4703
	dec a			;4704   ; 1
	jr z,tira_izq		;4705
	dec a			;4707   ; 2
	jr z,tira_dch		;4708
	ld a,(0c008h)		;470a   ; los dos: el disparo 1...
	and 010h		;470d
	jr z,L_4714		;470f
	ld (0c199h),a		;4711   ; 0xC199
L_4714:
	ld a,r		;4714   ; ...y un lado al azar
	ld hl,0c003h		;4716
	add a,(hl)			;4719
	and 004h		;471a
	jr z,tira_izq		;471c
	jr tira_dch		;471e
tira_izq:		; hacia un lado
	ld a,(0c136h)		;4720   ; el desgaste de ese lado
	dec a			;4723
	ret m			;4724   ; 0: nada
	call L_473D		;4725   ; cuanto
	sbc hl,de		;4728   ; -
	ret c			;472a
	ld (0c403h),hl		;472b   ; el lado
	ret			;472e
tira_dch:		; hacia el otro
	ld a,(0c135h)		;472f   ; el del otro lado
	dec a			;4732
	ret m			;4733
	call L_473D		;4734   ; cuanto
	add hl,de			;4737   ; +
	ret c			;4738
	ld (0c403h),hl		;4739   ; el lado
	ret			;473c
L_473D:
	ld hl,0474fh		;473d
	call 0806bh		;4740   ; -> carg1 palabra_tabla
	ld a,r		;4743
	and 03fh		;4745
	call 08074h		;4747   ; -> carg1 suma_hl
	ex de,hl			;474a
	ld hl,(0c403h)		;474b
	ret			;474e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x474f..0x4755  (6 bytes)
DATA_474F:
	defb 080h,001h,080h,002h,000h,004h	; 474f

; ======================================================================
; CODIGO 0x4755..0x4773  (30 bytes)
; ======================================================================


L_4755:
	ld hl,(0c112h)		;4755
	ld bc,0cc02h		;4758
	add hl,bc			;475b
	ld a,(hl)			;475c
	ld hl,0c138h		;475d
	and a			;4760
	ret z			;4761
	jp p,L_4766		;4762
	dec l			;4765
L_4766:
	ld a,(hl)			;4766
	dec a			;4767
	ret m			;4768
	ld hl,04773h		;4769
	call 0806bh		;476c   ; -> carg1 palabra_tabla
	ld (0d000h),hl		;476f
	ret			;4772

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4773..0x4779  (6 bytes)
DATA_4773:
	defb 008h,080h,009h,080h,00ah,080h	; 4773

; ======================================================================
; CODIGO 0x4779..0x48d3  (346 bytes)
; ======================================================================


L_4779:
	ld a,(0c139h)		;4779
	and a			;477c
	ret z			;477d
	ld d,080h		;477e
	ld b,007h		;4780
L_4782:
	ld hl,(0d000h)		;4782
	ld c,l			;4785
	call suma_f		;4786
	ld l,c			;4789
	ld (0d000h),hl		;478a
	ret			;478d
L_478E:
	ld a,(0c13ch)		;478e
	and a			;4791
	ret z			;4792
	ld d,080h		;4793
	ld b,008h		;4795
	jr L_4782		;4797
L_4799:
	call L_47B4		;4799
	call L_47EC		;479c
	call L_47A3		;479f
	ret			;47a2
L_47A3:
	ld a,(0c114h)		;47a3
	cp 012h		;47a6
	ret c			;47a8
	ld a,(0c003h)		;47a9
	and 001h		;47ac
	ret nz			;47ae
	ld bc,00401h		;47af
	jr L_47BD		;47b2
L_47B4:
	ld a,(0c008h)		;47b4
	and 020h		;47b7
	ret z			;47b9
	ld bc,00204h		;47ba
L_47BD:
	ld hl,0c12dh		;47bd
	ld de,0c137h		;47c0
desgaste_suma:		; + C a cada uno; al pasar, su desgaste
	ld a,(hl)			;47c3   ; + C
	add a,c			;47c4
	ld (hl),a			;47c5
	inc l			;47c6
	ld a,000h		;47c7   ; con acarreo
	adc a,(hl)			;47c9
	call c,desgaste_mas		;47ca   ; desgaste
	inc l			;47cd
	inc e			;47ce
	djnz desgaste_suma		;47cf   ; los B
	ret			;47d1
desgaste_mas:		; su desgaste + 1 (hasta 3) y el neumatico vuelve a la cuenta de su dureza
	ld a,(de)			;47d2   ; el desgaste
	cp 003h		;47d3   ; 3?
	ret nc			;47d5
	inc a			;47d6   ; + 1
	ld (de),a			;47d7
	ex de,hl			;47d8   ; HL = el neumatico
	push hl			;47d9
	ld hl,01ec4h		;47da
	ld a,(0c36fh)		;47dd
	call 0806bh		;47e0   ; -> carg1 palabra_tabla
	ld a,h			;47e3   ; la parte alta
	ld (de),a			;47e4   ; la parte alta
	dec e			;47e5
	ld a,l			;47e6   ; la baja
	ld (de),a			;47e7   ; la baja
	inc e			;47e8
	pop hl			;47e9
	ex de,hl			;47ea
	ret			;47eb
L_47EC:
	ld a,(0c417h)		;47ec
	and a			;47ef
	ret z			;47f0
	ld c,000h		;47f1
	ld a,(0c199h)		;47f3
	and a			;47f6
	jr z,L_47FB		;47f7
	ld c,002h		;47f9
L_47FB:
	ld a,(0c114h)		;47fb
	srl a		;47fe
	srl a		;4800
	srl a		;4802
	add a,c			;4804
	ld b,a			;4805
	srl a		;4806
	ld c,a			;4808
	ld a,(0c417h)		;4809
	add a,a			;480c
	jr c,L_4812		;480d
	ld a,c			;480f
	ld c,b			;4810
	ld b,a			;4811
L_4812:
	ld hl,0c129h		;4812
	ld de,0c135h		;4815
	call L_481B		;4818
L_481B:
	ld a,b			;481b
	call desgaste_uno		;481c
	ld a,c			;481f
desgaste_uno:		; + A; al pasar, su desgaste
	add a,(hl)			;4820   ; + A
	ld (hl),a			;4821
	inc l			;4822
	ld a,000h		;4823   ; con el acarreo
	adc a,(hl)			;4825
	ld (hl),a			;4826
	call c,desgaste_mas		;4827   ; desgaste + 1
	inc l			;482a
	inc e			;482b
	ret			;482c
L_482D:
	ld hl,0c102h		;482d   ; 0xC102: espera; 0xC103: el puesto
	and a			;4830   ; A = 0: hacia arriba
	jr z,L_4858		;4831
	ld a,c			;4833   ; C = 0: un paso
	and a			;4834
	jr z,L_4845		;4835
	ld a,(hl)			;4837   ; esperando: nada
	and a			;4838
	ret nz			;4839
	inc hl			;483a
	ld a,c			;483b   ; ya por delante de C?
	cp (hl)			;483c
	ret nc			;483d
	ld (hl),c			;483e   ; el puesto = C
	call marca_0		;483f   ; la marca de 0xC53D a 0
	jp 01a9ah		;4842   ; -> demo1a L_1A9A
L_4845:
	ld a,(hl)			;4845   ; espera?
	and a			;4846
	jr nz,L_4856		;4847
	inc hl			;4849
	ld a,(hl)			;484a   ; puesto < 6: nada
	cp 006h		;484b
	ret c			;484d
	ld a,(hl)			;484e   ; puesto - 1 en BCD
	sub 001h		;484f
	daa			;4851
	ld (hl),a			;4852
	jp 01a9ah		;4853   ; -> demo1a L_1A9A
L_4856:
	dec (hl)			;4856
	ret			;4857
L_4858:
	ld a,c			;4858   ; C = 0: un paso
	and a			;4859
	jr z,L_4867		;485a
	inc hl			;485c
	ld a,c			;485d   ; ya por detras de C?
	cp (hl)			;485e
	ret c			;485f
	inc (hl)			;4860   ; puesto + 1
	call marca_1		;4861   ; la marca de 0xC53D a 1
	jp 01a9ah		;4864   ; -> demo1a L_1A9A
L_4867:
	inc hl			;4867
	ld a,(hl)			;4868   ; 30 o mas...
	cp 01eh		;4869
	jr nc,L_4878		;486b
	ld a,(hl)			;486d   ; menos de 5: nada
	cp 005h		;486e
	ret c			;4870
	add a,001h		;4871   ; puesto + 1 en BCD
	daa			;4873
	ld (hl),a			;4874
	jp 01a9ah		;4875   ; -> demo1a L_1A9A
L_4878:
	dec hl			;4878
	inc (hl)			;4879
	ret			;487a
marca_1:		; si (IX+0x35) no es 0, pone a 1 el segundo byte de su entrada de 0xC53D
	ld a,(ix+035h)		;487b   ; la entrada (desde 1)
	and a			;487e
	ret z			;487f
	call entrada_c53d		;4880   ; su entrada
	inc l			;4883   ; la marca
	ld a,001h		;4884   ; a 1
	ld (hl),a			;4886
	ret			;4887
marca_0:		; si (IX+0x35) no es 0, pone a 0 el segundo byte de su entrada de 0xC53D
	ld a,(ix+035h)		;4888   ; la entrada (desde 1)
	and a			;488b
	ret z			;488c
	call entrada_c53d		;488d   ; su entrada
	inc l			;4890   ; la marca
	xor a			;4891   ; a 0
	ld (hl),a			;4892
	ret			;4893
entrada_c53d:		; HL = 0xC53D + (A - 1) x 4
	ld de,0c53dh		;4894   ; la tabla de 4 bytes por entrada
	dec a			;4897   ; desde 0
	ld l,a			;4898
	ld h,000h		;4899
	add hl,hl			;489b   ; x 4
	add hl,hl			;489c
	add hl,de			;489d
	ret			;489e
L_489F:
	ld hl,0c140h		;489f
	xor a			;48a2
	ld b,010h		;48a3
L_48A5:
	ld (hl),a			;48a5
	inc hl			;48a6
	djnz L_48A5		;48a7
	ld c,001h		;48a9
L_48AB:
	ld a,r		;48ab
	ld hl,0c003h		;48ad
	xor (hl)			;48b0
	and 01fh		;48b1
	ld hl,048d3h		;48b3
	call 08074h		;48b6   ; -> carg1 suma_hl
	ld e,(hl)			;48b9
L_48BA:
	ld d,000h		;48ba
	ld hl,0c140h		;48bc
	add hl,de			;48bf
	ld a,(hl)			;48c0
	and a			;48c1
	jr z,L_48CB		;48c2
	inc e			;48c4
	ld a,e			;48c5
	and 00fh		;48c6
	ld e,a			;48c8
	jr L_48BA		;48c9
L_48CB:
	ld (hl),c			;48cb
	inc c			;48cc
	ld a,c			;48cd
	cp 010h		;48ce
	jr c,L_48AB		;48d0
	ret			;48d2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x48d3..0x48f3  (32 bytes)
DATA_48D3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,003h	; 48d3  ................
	defb 003h,003h,003h,004h,005h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 48e3  ................

; ======================================================================
; CODIGO 0x48f3..0x48f9  (6 bytes)
; ======================================================================


L_48F3:
	ld a,(0c027h)		;48f3
	call 0807eh		;48f6   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x48f9..0x4903  (10 bytes)
DATA_48F9:
	defb 003h,049h,06fh,049h,086h,049h,08eh,049h,0b6h,049h	; 48f9  .IoI.I.I.I

; ======================================================================
; CODIGO 0x4903..0x4aa3  (416 bytes)
; ======================================================================


L_4903:
	call 080f9h		;4903   ; -> carg1 limpia_todo
	ld de,(0c02eh)		;4906
	inc d			;490a
	inc e			;490b
	ld c,d			;490c
	di			;490d
	ld a,(0f3dfh)		;490e
	res 4,a		;4911
	out (c),a		;4913
	ld (0f3dfh),a		;4915
	ld a,080h		;4918
	out (c),a		;491a
	ld a,01fh		;491c
	out (c),a		;491e
	ld a,082h		;4920
	out (c),a		;4922
	ld a,002h		;4924
	out (c),a		;4926
	ld a,099h		;4928
	out (c),a		;492a
	call 0877eh		;492c   ; -> carg1 scroll_a_0
	ld hl,00000h		;492f
	ld (0c023h),hl		;4932
	ld hl,08673h		;4935
	ld (0c016h),hl		;4938
	ei			;493b
	ld hl,000c0h		;493c
	ld bc,00040h		;493f
	xor a			;4942
	ld d,001h		;4943
	call 08292h		;4945   ; -> carg1 rellena
	call L_4B83		;4948
	call L_4BB5		;494b
	call L_4BED		;494e
	call 08d56h		;4951   ; -> carg1 fuente_15
	xor a			;4954
	ld (0faf6h),a		;4955
	call L_4AA9		;4958
	ld a,0ffh		;495b
	ld (0c17bh),a		;495d
	ld a,009h		;4960
	call 08940h		;4962   ; -> carg1 lee_extra
	ld a,006h		;4965
	call 09003h		;4967   ; -> son1 entrada_pide
L_496A:
	ld hl,0c027h		;496a
	inc (hl)			;496d
	ret			;496e
L_496F:
	call L_4AEB		;496f
	ld hl,04b20h		;4972
	call 08495h		;4975   ; -> carg1 escribe
	ld hl,04b41h		;4978
	call 08495h		;497b   ; -> carg1 escribe
	call L_4AC0		;497e
	call L_49C8		;4981
	jr L_496A		;4984
L_4986:
	ld a,(0c007h)		;4986
	and 030h		;4989
	ret z			;498b
	jr L_496A		;498c
L_498E:
	ld hl,04b29h		;498e
	call 08495h		;4991   ; -> carg1 escribe
	ld hl,04b6bh		;4994
	call 08499h		;4997   ; -> carg1 borra_texto
	ld hl,02040h		;499a
	ld bc,08860h		;499d
	xor a			;49a0
	ld d,a			;49a1
	call 08292h		;49a2   ; -> carg1 rellena
	call L_4A82		;49a5
	call L_4A41		;49a8
	call L_4AC0		;49ab
	call L_4A29		;49ae
	call L_49E3		;49b1
	jr L_496A		;49b4
L_49B6:
	ld a,(0c007h)		;49b6
	and 030h		;49b9
	jr nz,L_49BE		;49bb
	ret			;49bd
L_49BE:
	ld a,001h		;49be
	call 09003h		;49c0   ; -> son1 entrada_pide
	xor a			;49c3
	ld (0c028h),a		;49c4
	ret			;49c7
L_49C8:
	ld hl,0c103h		;49c8
	ld a,(hl)			;49cb
	cp 007h		;49cc
	ret c			;49ce
	ld b,001h		;49cf
	ld de,018b0h		;49d1
	call 080d0h		;49d4   ; -> carg1 pinta_bcd
L_49D7:
	ld hl,0c170h		;49d7
	ld de,030b0h		;49da
	ld c,0ffh		;49dd
	call 0849fh		;49df   ; -> carg1 bucle_texto
	ret			;49e2
L_49E3:
	ld hl,018b0h		;49e3
	ld bc,09008h		;49e6
	xor a			;49e9
	ld d,a			;49ea
	call 08292h		;49eb   ; -> carg1 rellena
	call L_4A16		;49ee
	ld a,c			;49f1
	cp 007h		;49f2
	ret c			;49f4
	push bc			;49f5
	call L_49D7		;49f6
	ld hl,0c150h		;49f9
	ld de,080b0h		;49fc
	ld b,001h		;49ff
	call 080d0h		;4a01   ; -> carg1 pinta_bcd
	pop bc			;4a04
	ld a,(0c150h)		;4a05
	and a			;4a08
	ret z			;4a09
	ld hl,0d040h		;4a0a
	ld (hl),c			;4a0d
	ld de,018b0h		;4a0e
	ld b,001h		;4a11
	jp 080d0h		;4a13   ; -> carg1 pinta_bcd
L_4A16:
	ld hl,0c140h		;4a16
	ld b,010h		;4a19
	ld c,001h		;4a1b
L_4A1D:
	ld a,(hl)			;4a1d
	and a			;4a1e
	ret z			;4a1f
	inc hl			;4a20
	ld a,c			;4a21
	add a,001h		;4a22
	daa			;4a24
	ld c,a			;4a25
	djnz L_4A1D		;4a26
	ret			;4a28
L_4A29:
	ld hl,0d00bh		;4a29
	ld de,08098h		;4a2c
	ld b,006h		;4a2f
L_4A31:
	push bc			;4a31
	push de			;4a32
	ld b,002h		;4a33
	call 080d0h		;4a35   ; -> carg1 pinta_bcd
	pop de			;4a38
	ld a,e			;4a39
	sub 010h		;4a3a
	ld e,a			;4a3c
	pop bc			;4a3d
	djnz L_4A31		;4a3e
	ret			;4a40
L_4A41:
	ld c,000h		;4a41
	ld de,00144h		;4a43
L_4A46:
	ld hl,0c150h		;4a46
	ld b,010h		;4a49
L_4A4B:
	ld a,(hl)			;4a4b
	inc hl			;4a4c
	cp e			;4a4d
	jr nz,L_4A5B		;4a4e
	ld a,(hl)			;4a50
	cp d			;4a51
	jr nz,L_4A5B		;4a52
	call L_4A68		;4a54
	ld a,c			;4a57
	cp 010h		;4a58
	ret nc			;4a5a
L_4A5B:
	inc hl			;4a5b
	djnz L_4A4B		;4a5c
	ld a,e			;4a5e
	sub 001h		;4a5f
	daa			;4a61
	ld e,a			;4a62
	jr nc,L_4A46		;4a63
	dec d			;4a65
	jr L_4A46		;4a66
L_4A68:
	push hl			;4a68
	ld a,c			;4a69
	ld hl,0c140h		;4a6a
	call 08074h		;4a6d   ; -> carg1 suma_hl
	ld a,010h		;4a70
	sub b			;4a72
	ld (hl),a			;4a73
	ld hl,0d000h		;4a74
	ld a,c			;4a77
	add a,a			;4a78
	call 08074h		;4a79   ; -> carg1 suma_hl
	ld (hl),e			;4a7c
	inc hl			;4a7d
	ld (hl),d			;4a7e
	pop hl			;4a7f
	inc c			;4a80
	ret			;4a81
L_4A82:
	ld b,006h		;4a82
	ld de,0c140h		;4a84
	exx			;4a87
	ld hl,04aa3h		;4a88
	exx			;4a8b
L_4A8C:
	ld hl,0c150h		;4a8c
	ld a,(de)			;4a8f
	add a,a			;4a90
	call 08074h		;4a91   ; -> carg1 suma_hl
	exx			;4a94
	ld a,(hl)			;4a95
	inc hl			;4a96
	exx			;4a97
	add a,(hl)			;4a98
	daa			;4a99
	ld (hl),a			;4a9a
	jr nc,L_4A9F		;4a9b
	inc hl			;4a9d
	inc (hl)			;4a9e
L_4A9F:
	inc de			;4a9f
	djnz L_4A8C		;4aa0
	ret			;4aa2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4aa3..0x4aa9  (6 bytes)
DATA_4AA3:
	defb 009h,006h,004h,003h,002h,001h	; 4aa3

; ======================================================================
; CODIGO 0x4aa9..0x4b06  (93 bytes)
; ======================================================================


L_4AA9:
	ld a,(0c103h)		;4aa9
	sub 007h		;4aac
	ret nc			;4aae
	neg		;4aaf
	ld c,a			;4ab1
	ld b,000h		;4ab2
	ld hl,0c145h		;4ab4
	ld de,0c146h		;4ab7
	lddr		;4aba
	inc hl			;4abc
	ld (hl),000h		;4abd
	ret			;4abf
L_4AC0:
	ld bc,00600h		;4ac0
	ld hl,0c140h		;4ac3
L_4AC6:
	push bc			;4ac6
	push hl			;4ac7
	ld a,(hl)			;4ac8
	ld hl,04cb8h		;4ac9
	call 0806bh		;4acc   ; -> carg1 palabra_tabla
	call L_4AD9		;4acf
	pop hl			;4ad2
	pop bc			;4ad3
	inc hl			;4ad4
	inc c			;4ad5
	djnz L_4AC6		;4ad6
	ret			;4ad8
L_4AD9:
	push hl			;4ad9
	ld a,c			;4ada
	add a,a			;4adb
	add a,a			;4adc
	add a,a			;4add
	add a,a			;4ade
	add a,048h		;4adf
	ld e,a			;4ae1
	ld d,030h		;4ae2
	ld c,0ffh		;4ae4
	call 0849fh		;4ae6   ; -> carg1 bucle_texto
	pop hl			;4ae9
	ret			;4aea
L_4AEB:
	ld hl,04b06h		;4aeb
L_4AEE:
	ld a,(hl)			;4aee
	cp 0ffh		;4aef
	ret z			;4af1
	ld d,(hl)			;4af2
	inc hl			;4af3
	ld e,(hl)			;4af4
	inc hl			;4af5
	ld b,(hl)			;4af6
	inc hl			;4af7
	ld c,(hl)			;4af8
	inc hl			;4af9
	ld a,(hl)			;4afa
	inc hl			;4afb
	push hl			;4afc
	ex de,hl			;4afd
	ld d,000h		;4afe
	call 08292h		;4b00   ; -> carg1 rellena
	pop hl			;4b03
	jr L_4AEE		;4b04

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4b06..0x4b83  (125 bytes)
DATA_4B06:
	defb 010h,018h,0a8h,002h,0ffh,010h,018h,002h,0a8h,0ffh,0b6h,018h,002h,0a8h,0ffh,010h	; 4b06  ................
	defb 0beh,0a8h,002h,0ffh,018h,0a9h,098h,001h,0ffh,0ffh,050h,020h,052h,045h,053h,055h	; 4b16  ..........P RESU
	defb 04ch,054h,0ffh,050h,020h,057h,04fh,052h,04ch,044h,000h,0feh,038h,028h,043h,048h	; 4b26  LT.P WORLD..8(CH
	defb 041h,04dh,050h,049h,04fh,04eh,053h,048h,049h,050h,0ffh,028h,038h,052h,041h,04eh	; 4b36  AMPIONSHIP.(8RAN
	defb 04bh,049h,04eh,047h,0feh,080h,038h,050h,04fh,049h,04eh,054h,0feh,018h,048h,031h	; 4b46  KING..8POINT..H1
	defb 0feh,018h,058h,032h,0feh,018h,068h,033h,0feh,018h,078h,034h,0feh,018h,088h,035h	; 4b56  ..X2..h3..x4...5
	defb 0feh,018h,098h,036h,0feh,098h,048h,039h,0feh,098h,058h,036h,0feh,098h,068h,034h	; 4b66  ...6..H9..X6..h4
	defb 0feh,098h,078h,033h,0feh,098h,088h,032h,0feh,098h,098h,031h,0ffh	; 4b76  ..x3...2...1.

; ======================================================================
; CODIGO 0x4b83..0x4bbc  (57 bytes)
; ======================================================================


L_4B83:
	ld a,001h		;4b83
	ld (0faf6h),a		;4b85
	ld de,00590h		;4b88
	ld hl,00400h		;4b8b
	call 08913h		;4b8e   ; -> carg1 lee_4000
	ld hl,04000h		;4b91
	ld de,0ea04h		;4b94
	ld b,031h		;4b97
	call 08456h		;4b99   ; -> carg1 copia_bloques
	ld de,00594h		;4b9c
	ld hl,00300h		;4b9f
	call 08913h		;4ba2   ; -> carg1 lee_4000
	ld hl,04000h		;4ba5
	ld de,0ee48h		;4ba8
	ld b,031h		;4bab
	call 08456h		;4bad   ; -> carg1 copia_bloques
	xor a			;4bb0
	ld (0faf6h),a		;4bb1
	ret			;4bb4
L_4BB5:
	ld hl,04bbch		;4bb5
	call 08198h		;4bb8   ; -> carg1 paleta_lista
	ret			;4bbb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4bbc..0x4bed  (49 bytes)
DATA_4BBC:
	defb 000h,007h,000h,001h,000h,000h,002h,064h,004h,003h,064h,005h,004h,075h,005h,005h	; 4bbc  .......d..d..u..
	defb 075h,006h,006h,076h,006h,007h,070h,000h,008h,056h,005h,009h,005h,000h,00ah,007h	; 4bcc  u..v..p..V......
	defb 002h,00bh,006h,000h,00ch,040h,000h,00dh,074h,007h,00eh,065h,003h,00fh,077h,007h	; 4bdc  .....@..t..e..w.
	defb 0ffh	; 4bec

; ======================================================================
; CODIGO 0x4bed..0x4c0d  (32 bytes)
; ======================================================================


L_4BED:
	ld c,013h		;4bed
	ld de,0b820h		;4bef
	ld hl,04c0dh		;4bf2
L_4BF5:
	ld b,009h		;4bf5
	push de			;4bf7
L_4BF8:
	ld a,(hl)			;4bf8
	and a			;4bf9
	call nz,084c9h		;4bfa   ; -> carg1 pinta_caracter2
	inc hl			;4bfd
	ld a,d			;4bfe
	add a,008h		;4bff
	ld d,a			;4c01
	djnz L_4BF8		;4c02
	pop de			;4c04
	ld a,e			;4c05
	add a,008h		;4c06
	ld e,a			;4c08
	dec c			;4c09
	jr nz,L_4BF5		;4c0a
	ret			;4c0c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4c0d..0x4d71  (356 bytes)
DATA_4C0D:
	defb 000h,000h,000h,04bh,04ch,04dh,000h,000h,000h,000h,000h,000h,04eh,04fh,050h,000h	; 4c0d  ...KLM......NOP.
	defb 000h,000h,000h,000h,000h,051h,052h,053h,054h,000h,000h,000h,000h,000h,032h,033h	; 4c1d  .....QRST.....23
	defb 034h,058h,001h,000h,000h,000h,000h,035h,036h,037h,002h,003h,004h,000h,000h,000h	; 4c2d  4X.....567......
	defb 038h,039h,03ah,03bh,005h,006h,000h,000h,007h,03ch,03dh,03eh,03fh,008h,000h,000h	; 4c3d  89:......<=>?...
	defb 000h,009h,040h,041h,042h,00ah,000h,000h,000h,000h,00bh,043h,044h,00ch,000h,000h	; 4c4d  ..@AB......CD...
	defb 000h,000h,000h,00dh,00eh,00fh,010h,000h,000h,000h,000h,011h,012h,013h,014h,015h	; 4c5d  ................
	defb 000h,000h,000h,016h,017h,018h,019h,01ah,01bh,000h,000h,000h,01ch,01dh,01eh,01fh	; 4c6d  ................
	defb 020h,021h,000h,000h,000h,022h,023h,024h,025h,026h,027h,000h,000h,000h,028h,029h	; 4c7d   !..."#$%&'...()
	defb 02ah,02bh,02ch,000h,000h,000h,000h,02dh,02eh,000h,000h,02fh,000h,000h,000h,000h	; 4c8d  *+,....-.../....
	defb 030h,000h,000h,031h,045h,000h,000h,000h,000h,000h,000h,000h,046h,047h,048h,000h	; 4c9d  0..1E.......FGH.
	defb 000h,000h,000h,000h,000h,000h,049h,04ah,000h,000h,000h,070h,0c1h,0dah,04ch,0e3h	; 4cad  ......IJ...p..L.
	defb 04ch,0ech,04ch,0f5h,04ch,0feh,04ch,007h,04dh,010h,04dh,019h,04dh,022h,04dh,02bh	; 4cbd  L.L.L.L.M.M.M"M+
	defb 04dh,035h,04dh,03fh,04dh,049h,04dh,053h,04dh,05dh,04dh,067h,04dh,044h,052h,049h	; 4ccd  M5M?MIMSM]MgMDRI
	defb 056h,045h,052h,000h,031h,0ffh,044h,052h,049h,056h,045h,052h,000h,032h,0ffh,044h	; 4cdd  VER.1.DRIVER.2.D
	defb 052h,049h,056h,045h,052h,000h,033h,0ffh,044h,052h,049h,056h,045h,052h,000h,034h	; 4ced  RIVER.3.DRIVER.4
	defb 0ffh,044h,052h,049h,056h,045h,052h,000h,035h,0ffh,044h,052h,049h,056h,045h,052h	; 4cfd  .DRIVER.5.DRIVER
	defb 000h,036h,0ffh,044h,052h,049h,056h,045h,052h,000h,037h,0ffh,044h,052h,049h,056h	; 4d0d  .6.DRIVER.7.DRIV
	defb 045h,052h,000h,038h,0ffh,044h,052h,049h,056h,045h,052h,000h,039h,0ffh,044h,052h	; 4d1d  ER.8.DRIVER.9.DR
	defb 049h,056h,045h,052h,000h,031h,030h,0ffh,044h,052h,049h,056h,045h,052h,000h,031h	; 4d2d  IVER.10.DRIVER.1
	defb 031h,0ffh,044h,052h,049h,056h,045h,052h,000h,031h,032h,0ffh,044h,052h,049h,056h	; 4d3d  1.DRIVER.12.DRIV
	defb 045h,052h,000h,031h,033h,0ffh,044h,052h,049h,056h,045h,052h,000h,031h,034h,0ffh	; 4d4d  ER.13.DRIVER.14.
	defb 044h,052h,049h,056h,045h,052h,000h,031h,035h,0ffh,044h,052h,049h,056h,045h,052h	; 4d5d  DRIVER.15.DRIVER
	defb 000h,031h,036h,0ffh	; 4d6d

; ======================================================================
; CODIGO 0x4d71..0x4e7b  (266 bytes)
; ======================================================================


L_4D71:
	ld a,(0c420h)		;4d71
	and a			;4d74
	ret z			;4d75
	call L_4D95		;4d76
	jr c,L_4D80		;4d79
	ld hl,0c19ch		;4d7b
	dec (hl)			;4d7e
	ret nz			;4d7f
L_4D80:
	ld a,(0c047h)		;4d80
	cp 003h		;4d83
	jr z,L_4D8D		;4d85
L_4D87:
	ld a,002h		;4d87
	ld (0c420h),a		;4d89
	ret			;4d8c
L_4D8D:
	ld a,(0c1e0h)		;4d8d
	cp 002h		;4d90
	ret nz			;4d92
	jr L_4D87		;4d93
L_4D95:
	ld hl,(0c111h)		;4d95   ; la posicion...
	add hl,hl			;4d98   ; ...x 4
	add hl,hl			;4d99
	ld a,038h		;4d9a   ; lo que queda
	sub h			;4d9c
	ret c			;4d9d   ; pasada
	add a,a			;4d9e
	ld de,04e7ch		;4d9f   ; la tabla
	call 08079h		;4da2   ; -> carg1 suma_de
	ld a,(de)			;4da5
	add a,040h		;4da6   ; + 0x40
	ld (0c402h),a		;4da8   ; la linea
	call tamano_coche		;4dab   ; el tamano
	xor a			;4dae
	ret			;4daf
tamano_coche:		; la postura (0xC405) = 8-11 segun la linea (0xC402): mas pequeno mas arriba
	ld a,(0c402h)		;4db0   ; la linea
	call tamano_linea		;4db3   ; el tamano
	ld a,b			;4db6
	ld (0c405h),a		;4db7   ; la postura
	ret			;4dba
tamano_linea:		; B = nada (>= 0x70), 8 (>= 0x60), 9 (>= 0x54), 10 (>= 0x48) u 11
	cp 070h		;4dbb   ; muy abajo: nada
	ret nc			;4dbd
	ld b,008h		;4dbe   ; 8
	cp 060h		;4dc0
	ret nc			;4dc2
	ld b,009h		;4dc3   ; 9
	cp 054h		;4dc5
	ret nc			;4dc7
	ld b,00ah		;4dc8   ; 10
	cp 048h		;4dca
	ret nc			;4dcc
	ld b,00bh		;4dcd   ; 11
	ret			;4dcf
linea_salida:		; la raya de salida: se acerca y se pinta; al llegar a 59, se acaba
	call salida_acerca		;4dd0   ; se acerca
	call salida_pinta		;4dd3   ; se pinta
	ld a,(0c425h)		;4dd6   ; 59?
	cp 03bh		;4dd9
	ret c			;4ddb
	xor a			;4ddc   ; se acabo
	ld (0c423h),a		;4ddd
	ld (0c425h),a		;4de0
	ret			;4de3
salida_acerca:		; con la raya en marcha (0xC423): 0xC426-0xC428 += velocidad; 0xC425 = (0xC427 x 32) / 256, hasta 59. Si no, empieza al llegar al tramo 0xC429
	ld a,(0c423h)		;4de4   ; en marcha?
	and a			;4de7
	jr z,salida_empieza		;4de8
	ld hl,(0c114h)		;4dea   ; la velocidad
	ld de,(0c426h)		;4ded   ; + lo recorrido
	add hl,de			;4df1
	ld (0c426h),hl		;4df2
	ld hl,0c428h		;4df5
	jr nc,L_4DFB		;4df8
	inc (hl)			;4dfa
L_4DFB:
	ld hl,(0c427h)		;4dfb   ; lo recorrido...
	add hl,hl			;4dfe   ; ...x 32
	add hl,hl			;4dff
	add hl,hl			;4e00
	add hl,hl			;4e01
	add hl,hl			;4e02
	ld a,h			;4e03
	cp 03bh		;4e04   ; 59 como mucho
	jr c,L_4E0A		;4e06
	ld a,03bh		;4e08
L_4E0A:
	ld (0c425h),a		;4e0a
	ret			;4e0d
salida_empieza:		; en el tramo 0xC429: en marcha, desde 0x48 + 0xC111
	ld hl,(0c429h)		;4e0e   ; el tramo de la raya
	ld de,(0c112h)		;4e11   ; el del jugador
	and a			;4e15
	sbc hl,de		;4e16
	ret nz			;4e18
	ld a,001h		;4e19   ; en marcha
	ld (0c423h),a		;4e1b
	xor a			;4e1e
	ld (0c426h),a		;4e1f
	ld hl,(0c111h)		;4e22   ; el punto del tramo
	ld h,000h		;4e25
	ld de,00048h		;4e27   ; + 0x48
	add hl,de			;4e2a
	ld (0c427h),hl		;4e2b
	ret			;4e2e
salida_pinta:		; si 0xC425 ha cambiado: borra la de antes (color 6) y pinta la nueva (color 11) con rayas de la tabla 0x4E7B
	ld a,(0c425h)		;4e2f   ; el paso
	and a			;4e32
	ret z			;4e33
	ld hl,0c424h		;4e34   ; el de antes
	cp (hl)			;4e37
	ret z			;4e38
	ld c,(hl)			;4e39
	ld (hl),a			;4e3a   ; se guarda
	call salida_borra		;4e3b   ; borra la de antes
	ld a,(0c425h)		;4e3e
	cp 03bh		;4e41   ; 59: no se pinta
	ret nc			;4e43
	ld c,00bh		;4e44   ; color 11
	jr L_4E4D		;4e46
salida_borra:		; color 6 (si habia una)
	ld a,c			;4e48
	and a			;4e49
	ret z			;4e4a
	ld c,006h		;4e4b
L_4E4D:
	dec a			;4e4d   ; n - 1
	ld hl,04e7bh		;4e4e   ; la tabla
	call 0806bh		;4e51   ; -> carg1 palabra_tabla
	ld b,l			;4e54   ; B = cuantas, E = desde
	ld e,h			;4e55   ; E = desde
	ld h,000h		;4e56
	ld d,h			;4e58
	ld hl,04ef3h		;4e59   ; las x
	add hl,de			;4e5c   ; + desde
	push hl			;4e5d
	pop ix		;4e5e   ; en IX
	ld a,e			;4e60   ; la linea...
	add a,040h		;4e61   ; la linea
	ld l,a			;4e63   ; ...+ 0x40
L_4E64:
	push bc			;4e64
	push hl			;4e65
	ld h,(ix+000h)		;4e66   ; la x
	ld b,(ix+040h)		;4e69   ; el largo
	push ix		;4e6c
	call 081d0h		;4e6e   ; -> carg1 raya_h
	pop ix		;4e71
	inc ix		;4e73
	pop hl			;4e75
	inc l			;4e76   ; la linea siguiente
	pop bc			;4e77
	djnz L_4E64		;4e78
	ret			;4e7a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4e7b..0x4f73  (248 bytes)
DATA_4E7B:
	defb 001h,005h,001h,005h,001h,005h,001h,005h,001h,006h,001h,006h,001h,006h,001h,006h	; 4e7b  ................
	defb 001h,007h,001h,007h,001h,007h,001h,007h,001h,008h,001h,008h,001h,009h,001h,009h	; 4e8b  ................
	defb 001h,00ah,001h,00ah,001h,00bh,001h,00bh,001h,00ch,001h,00ch,001h,00dh,001h,00dh	; 4e9b  ................
	defb 001h,00eh,001h,00eh,001h,00fh,001h,00fh,001h,010h,001h,010h,001h,011h,001h,011h	; 4eab  ................
	defb 001h,012h,001h,012h,001h,013h,001h,013h,002h,014h,002h,015h,002h,016h,002h,017h	; 4ebb  ................
	defb 002h,018h,002h,019h,002h,01ah,001h,01bh,003h,01ch,003h,01dh,003h,01eh,003h,01fh	; 4ecb  ................
	defb 003h,020h,003h,022h,003h,024h,003h,026h,004h,028h,004h,02ah,004h,02ch,004h,02eh	; 4edb  . .".$.&.(.*.,..
	defb 004h,030h,004h,035h,004h,03ch,040h,001h,081h,07fh,07dh,07ch,07ah,079h,077h,076h	; 4eeb  .0.5.<@...}|zywv
	defb 074h,073h,071h,06fh,06eh,06ch,06bh,069h,068h,066h,065h,063h,062h,060h,05eh,05dh	; 4efb  tsqonlkihfecb`^]
	defb 05bh,05ah,058h,057h,055h,054h,052h,051h,04fh,04dh,04ch,04ah,049h,047h,046h,044h	; 4f0b  [ZXWUTRQOMLJIGFD
	defb 043h,041h,040h,03eh,03ch,03bh,039h,038h,036h,035h,033h,032h,030h,02fh,02dh,02bh	; 4f1b  CA@><.9865320/-+
	defb 02ah,028h,027h,025h,024h,022h,021h,01fh,006h,008h,00bh,00eh,011h,014h,017h,01ah	; 4f2b  *('%$"!.........
	defb 01dh,020h,023h,026h,029h,02ch,02fh,032h,035h,038h,03bh,03eh,041h,044h,046h,049h	; 4f3b  . #&),/258.>ADFI
	defb 04ch,04fh,052h,055h,058h,05bh,05eh,061h,064h,067h,06ah,06dh,070h,073h,076h,079h	; 4f4b  LORUX[^adgjmpsvy
	defb 07ch,07fh,082h,084h,087h,08ah,08dh,090h,093h,096h,099h,09ch,09fh,0a2h,0a5h,0a8h	; 4f5b  |...............
	defb 0abh,0aeh,0b1h,0b4h,0b7h,0bah,0bdh,0c0h	; 4f6b  ........

; ======================================================================
; CODIGO 0x4f73..0x5103  (400 bytes)
; ======================================================================


rival_cerca:		; 0xC051/0xC052 = lo que los rivales estan de lado respecto al jugador (0x80 sin rival); 0xC053 = el del mas cercano y 0xC054 = lo que ha cambiado
	ld a,(0c550h)		;4f73   ; el primero
	call rival_lado		;4f76
	ld (0c051h),a		;4f79
	ld a,(0c590h)		;4f7c   ; el segundo
	call rival_lado		;4f7f
	ld (0c052h),a		;4f82
	ld hl,(0c051h)		;4f85   ; los dos
	ld a,l			;4f88   ; |el primero|
	and a			;4f89
	jp p,L_4F8F		;4f8a
	neg		;4f8d
L_4F8F:
	ld l,a			;4f8f
	ld a,h			;4f90   ; |el segundo|
	and a			;4f91
	jp p,L_4F97		;4f92
	neg		;4f95
L_4F97:
	ld h,a			;4f97
	cp l			;4f98   ; cual es menor
	ld a,(0c052h)		;4f99
	jr c,pon_cerca		;4f9c
	ld a,(0c051h)		;4f9e   ; el primero
pon_cerca:		; 0xC053 = A y 0xC054 = A - el de antes
	ld hl,0c053h		;4fa1   ; el de antes
	ld c,(hl)			;4fa4
	ld (hl),a			;4fa5   ; el nuevo
	sub c			;4fa6   ; la diferencia
	inc l			;4fa7
	ld (hl),a			;4fa8
	ret			;4fa9
rival_lado:		; con el rival, (su +0x1F x 8) / 256 - 4; sin el, 0x80
	and a			;4faa
	jr z,L_4FB7		;4fab
	ld hl,(0c56fh)		;4fad   ; +0x1F
	add hl,hl			;4fb0   ; x 8
	add hl,hl			;4fb1
	add hl,hl			;4fb2
	ld a,h			;4fb3
	sub 004h		;4fb4   ; - 4
	ret			;4fb6
L_4FB7:
	ld a,080h		;4fb7
	ret			;4fb9
L_4FBA:
	ld a,(0c420h)		;4fba   ; acabada?
	and a			;4fbd
	jp nz,camara		;4fbe
	ld a,(0c02ch)		;4fc1   ; en marcha?
	and a			;4fc4
	jr z,L_500A		;4fc5
	ld hl,(0c11ah)		;4fc7   ; las revoluciones de antes (0xC11A a 0xC037)
	ld (0c037h),hl		;4fca
	call curva_tramo		;4fcd   ; la curva del tramo
	call L_556D		;4fd0   ; el agarre
	call L_469A		;4fd3   ; el desgaste que tira de lado
	call tira		;4fd6   ; la gasolina
	call L_46C2		;4fd9
	call L_56FE		;4fdc   ; el trompo
	call trompo_cuadro		;4fdf
	call L_57F7		;4fe2   ; el freno
	call freno		;4fe5
	call volante		;4fe8   ; la curva empuja hacia fuera
	call L_5224		;4feb   ; fuera de la pista
rival_mueve:		; velocidad, avance, lado, distancia al jugador, franja, linea de pantalla, x de pantalla y lo demas
	call L_5137		;4fee   ; velocidad += aceleracion
	call camara		;4ff1   ; x 2 en +0x26
	call L_50A3		;4ff4   ; avance por la pista
	call L_5113		;4ff7   ; movimiento de lado
	call velocidad_j		;4ffa   ; distancia al jugador
	call L_50D5		;4ffd   ; la franja
	call L_4799		;5000   ; la linea de pantalla
	call aguja_suave		;5003   ; la x de pantalla
	call ruido_pista		;5006   ; adelanta o le adelantan
	ret			;5009
L_500A:
	call camara		;500a
	call vacio		;500d
	jp aguja_suave		;5010
vacio:		; con el disparo 1 (o sin mando, de 32 en 32 cuadros) las revoluciones (0xC11A) suben 0x190 hasta 0x32C8; si no, bajan hasta 0x320
	ld hl,(0c11ah)		;5013   ; las revoluciones
	ld de,00190h		;5016   ; el paso
	ld a,(0c059h)		;5019   ; sin mando (la demostracion)?
	and a			;501c
	jr z,L_502A		;501d
	ld a,(0c003h)		;501f   ; 20 de cada 32 cuadros acelera
	and 01fh		;5022
	cp 014h		;5024
	jr c,L_5031		;5026
	jr L_503F		;5028
L_502A:
	ld a,(0c008h)		;502a   ; 0xC008
	and 010h		;502d
	jr z,L_503F		;502f
L_5031:
	add hl,de			;5031
	ld de,032c8h		;5032   ; el tope
	call 01373h		;5035   ; -> demo1a compara
	ret nc			;5038
L_5039:
	ld (0c11ah),hl		;5039
	jp c410_3		;503c
L_503F:
	sbc hl,de		;503f   ; - 0x190
	ld de,00320h		;5041   ; 0x320
	call 01373h		;5044   ; -> demo1a compara
	ret c			;5047   ; por encima: ya
	jr L_5039		;5048
ruido_pista:		; el turbo y, fuera de la pista (0xC055), el ruido 0x1A o 0x1B cada tanto camino recorrido
	call L_507A		;504a   ; el turbo
	ld a,(0c055h)		;504d   ; fuera de la pista?
	and a			;5050
	ret z			;5051
	ld hl,(0c114h)		;5052   ; la velocidad x 16 (sin pasar de 0xFFFF)
	add hl,hl			;5055
	add hl,hl			;5056
	add hl,hl			;5057
	jr nc,L_505D		;5058
	ld hl,0ffffh		;505a
L_505D:
	add hl,hl			;505d
	jr nc,L_5063		;505e
	ld hl,0ffffh		;5060
L_5063:
	ld de,(0c438h)		;5063   ; lo acumulado
	add hl,de			;5067
	ld (0c438h),hl		;5068
	ret nc			;506b
	ld a,(0c055h)		;506c   ; cuanto fuera
	cp 003h		;506f
	ld a,01ah		;5071   ; 0x1A...
	jr c,L_5077		;5073
	ld a,01bh		;5075   ; ...o 0x1B
L_5077:
	jp 09003h		;5077   ; -> son1 entrada_pide
L_507A:
	ld a,(0c351h)		;507a
	and a			;507d
	ret z			;507e
	ld hl,(0c11ah)		;507f
	ld de,01770h		;5082
	call 01373h		;5085   ; -> demo1a compara
	jr c,L_5096		;5088
	ld hl,0c439h		;508a
	ld a,(hl)			;508d
	and a			;508e
	ret nz			;508f
	inc (hl)			;5090
	ld a,017h		;5091
	jp 09003h		;5093   ; -> son1 entrada_pide
L_5096:
	ld hl,0c439h		;5096
	ld a,(hl)			;5099
	and a			;509a
	ret z			;509b
	ld (hl),000h		;509c
	ld a,018h		;509e
	jp 09003h		;50a0   ; -> son1 entrada_pide
L_50A3:
	ld hl,(0c11ah)		;50a3   ; las revoluciones
	ld de,036b0h		;50a6
	call 01373h		;50a9   ; -> demo1a compara
	ret c			;50ac
	ld de,04650h		;50ad
	call 01373h		;50b0   ; -> demo1a compara
	jr nc,L_50CB		;50b3   ; pasado del tope
	ld a,(0c003h)		;50b5   ; cada 4 cuadros
	and 003h		;50b8
	ret nz			;50ba
	ld hl,0c133h		;50bb   ; la cuenta
	inc (hl)			;50be
	ret nz			;50bf   ; aun no da la vuelta
L_50C0:
	ld (hl),000h		;50c0
	ld hl,0c13dh		;50c2   ; la averia del motor
	ld a,(hl)			;50c5
	cp 003h		;50c6
	ret nc			;50c8   ; 3: ya
	inc (hl)			;50c9   ; + 1
	ret			;50ca
L_50CB:
	call L_50C0		;50cb
	ld hl,04650h		;50ce
	ld (0c11ah),hl		;50d1
	ret			;50d4
L_50D5:
	ld a,(0c412h)		;50d5   ; en trompo, nada
	dec a			;50d8
	ret z			;50d9
	ld a,(0c40bh)		;50da   ; el volante
	ld hl,05103h		;50dd   ; la tabla
	call 08074h		;50e0   ; -> carg1 suma_hl
	ld a,(hl)			;50e3   ; la postura
	ld (0c405h),a		;50e4
	and a			;50e7   ; recto?
	ret nz			;50e8
	ld a,(0c196h)		;50e9   ; el evento
	sub 002h		;50ec   ; 2-3?
	cp 002h		;50ee
	jr c,L_50FD		;50f0
	sub 003h		;50f2   ; 5-7?
	cp 003h		;50f4
	ret nc			;50f6
	ld a,00dh		;50f7   ; 0x0D
	ld (0c405h),a		;50f9
	ret			;50fc
L_50FD:
	ld a,00ch		;50fd
	ld (0c405h),a		;50ff
	ret			;5102

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5103..0x5113  (16 bytes)
DATA_5103:
	defb 003h,003h,003h,001h,001h,001h,000h,000h,000h,000h,002h,002h,002h,004h,004h,004h	; 5103  ................

; ======================================================================
; CODIGO 0x5113..0x529d  (394 bytes)
; ======================================================================


L_5113:
	ld hl,0c410h		;5113   ; 0xC410
	ld a,(hl)			;5116
	and a			;5117
	ret z			;5118   ; 0: nada
	ld a,(0c008h)		;5119   ; el disparo 1
	and 010h		;511c
	jr z,L_5128		;511e
	inc l			;5120   ; 0xC411 - 1
	dec (hl)			;5121
	ret nz			;5122
	ld (hl),003h		;5123   ; otra vez 3...
	dec l			;5125
	dec (hl)			;5126   ; ...y 0xC410 - 1
	ret			;5127
L_5128:
	ld hl,(0c11ah)		;5128   ; las revoluciones
	ld de,00320h		;512b
	call 01373h		;512e   ; -> demo1a compara
	ret z			;5131
	ld (0c11ah),de		;5132
	ret			;5136
L_5137:
	ld a,(0c412h)		;5137   ; en trompo, nada
	dec a			;513a
	ret z			;513b
	call cuanto_fuera		;513c   ; cuanto fuera
	ld a,c			;513f   ; / 2
	inc a			;5140
	srl a		;5141
	ld (0c055h),a		;5143   ; 0xC055
	ret z			;5146
	ld a,(0c115h)		;5147   ; la velocidad
	cp 00ah		;514a
	ret c			;514c
	ld a,c			;514d   ; fuera de verdad?
	cp 003h		;514e
	ret c			;5150
	cp 005h		;5151   ; mucho?
	jr nc,L_519A		;5153
	call L_5174		;5155   ; neumaticos de ese lado
	ld de,00030h		;5158   ; frena 0x30
L_515B:
	push de			;515b   ; DE
	ld hl,(0c114h)		;515c   ; la velocidad
	ld de,00300h		;515f   ; 0x300
	call 01373h		;5162   ; -> demo1a compara
	pop de			;5165
	ret c			;5166   ; ya por debajo: nada
	sbc hl,de		;5167   ; - DE
	jr nc,L_516E		;5169
	ld hl,00000h		;516b   ; a 0
L_516E:
	ld (0c114h),hl		;516e
	jp revoluciones		;5171
L_5174:
	ld a,(0c404h)		;5174
	cp 080h		;5177
	ld hl,0c129h		;5179
	ld de,0c135h		;517c
	jr nc,L_5184		;517f
	inc e			;5181
	inc l			;5182
	inc l			;5183
L_5184:
	ld b,002h		;5184
L_5186:
	ld a,004h		;5186
	add a,(hl)			;5188
	ld (hl),a			;5189
	inc l			;518a
	ld a,000h		;518b
	adc a,(hl)			;518d
	ld (hl),a			;518e
	call c,desgaste_mas		;518f
	inc l			;5192
	inc l			;5193
	inc l			;5194
	inc e			;5195
	inc e			;5196
	djnz L_5186		;5197
	ret			;5199
L_519A:
	call L_51A5		;519a   ; todos
	ld de,00050h		;519d   ; frena 0x50
	ld a,(0c115h)		;51a0
	jr L_515B		;51a3
L_51A5:
	ld hl,0c129h		;51a5
	ld de,0c135h		;51a8
	ld b,004h		;51ab
L_51AD:
	ld a,004h		;51ad
	add a,(hl)			;51af
	ld (hl),a			;51b0
	inc l			;51b1
	ld a,000h		;51b2
	adc a,(hl)			;51b4
	ld (hl),a			;51b5
	call c,desgaste_mas		;51b6
	inc l			;51b9
	inc e			;51ba
	djnz L_51AD		;51bb
	ret			;51bd
cuanto_fuera:		; C = 0 en el centro (0x58-0xA6), 1-6 hacia los bordes (0x4D, 0x34 por un lado; 0xA7, 0xB6, 0xD1 por el otro)
	ld c,006h		;51be   ; 6: muy fuera por la derecha
	ld a,(0c404h)		;51c0   ; el lado
	cp 0d1h		;51c3   ; 0xD1 o mas
	ret nc			;51c5
	ld c,004h		;51c6   ; 4
	cp 0b6h		;51c8
	ret nc			;51ca
	ld c,002h		;51cb   ; 2
	cp 0a7h		;51cd
	ret nc			;51cf
	ld c,000h		;51d0   ; 0: en la pista
	cp 058h		;51d2
	ret nc			;51d4
	ld c,001h		;51d5   ; 1
	cp 04dh		;51d7
	ret nc			;51d9
	ld c,003h		;51da   ; 3
	cp 034h		;51dc
	ret nc			;51de
	ld c,005h		;51df   ; 5: muy fuera por la izquierda
	ret			;51e1
curva_tramo:		; 0xC450 de la velocidad; la curva del tramo (0xC417, con signo) y su byte (0xC42B); la del tramo de antes (0xC41C); el lado de antes (0xC430)
	ld hl,(0c114h)		;51e2   ; la velocidad
	call L_5A18		;51e5   ; a coma flotante
	ld b,c			;51e8
	ld d,h			;51e9
	call multiplica_f		;51ea   ; al cuadrado
	ld l,c			;51ed
	ld (0c450h),hl		;51ee   ; 0xC450
	ld de,(0c112h)		;51f1   ; el tramo
	ld hl,0cc02h		;51f5
	add hl,de			;51f8   ; su byte
	ld a,(hl)			;51f9
	ld (0c42bh),a		;51fa   ; 0xC42B
	and 03fh		;51fd   ; la curva
	bit 5,a		;51ff
	jr z,pon_curva		;5201
	or 0c0h		;5203   ; con signo
pon_curva:		; 0xC417 y la del tramo de antes
	ld (0c417h),a		;5205   ; la curva
	dec de			;5208   ; el de antes
	ld a,d			;5209   ; tramo -1?
	add a,a			;520a
	ld a,000h		;520b
	jp c,pon_curva_antes		;520d
	dec hl			;5210   ; el byte de antes
	ld a,(hl)			;5211
	and 03fh		;5212   ; 6 bits
	bit 5,a		;5214
	jr z,pon_curva_antes		;5216
	or 0c0h		;5218   ; con signo
pon_curva_antes:		; 0xC41C y el lado a 0xC430
	ld (0c41ch),a		;521a
	ld hl,(0c403h)		;521d
	ld (0c430h),hl		;5220
	ret			;5223
L_5224:
	call empuje		;5224
	ld hl,(0c430h)		;5227
	ld de,(0c403h)		;522a
	xor a			;522e
	sbc hl,de		;522f
	jr nc,L_523B		;5231
	ex de,hl			;5233
	and a			;5234
	ld hl,00000h		;5235
	sbc hl,de		;5238
	dec a			;523a
L_523B:
	ld (0c42eh),hl		;523b
	ld (0c42dh),a		;523e
	ret			;5241
empuje:		; segun la curva de antes (0xC41C), el lado (0xC403) se mueve la cantidad de la tabla (0x529D) x la velocidad, sin pasarse del borde
	ld a,(0c41ch)		;5242   ; la curva
	and a			;5245
	ret z			;5246
	jp p,L_5266		;5247   ; hacia un lado
	neg		;524a   ; sin signo
	call L_526F		;524c
L_524F:
	ld a,h			;524f
	add hl,de			;5250
L_5251:
	sub h			;5251
	jr nc,pon_borde		;5252
	neg		;5254
pon_borde:		; 0 o 0xFF00 en el borde
	cp 080h		;5256   ; da la vuelta?
	jr c,L_5262		;5258
	bit 7,h		;525a   ; hacia donde
	ld hl,00000h		;525c
	jr nz,L_5262		;525f
	dec h			;5261   ; 0xFF00
L_5262:
	ld (0c403h),hl		;5262
	ret			;5265
L_5266:
	call L_526F		;5266
empuje_resta:		; - la cantidad
	and a			;5269
	ld a,h			;526a
	sbc hl,de		;526b
	jr L_5251		;526d
L_526F:
	dec a			;526f
	ld hl,0529dh		;5270   ; la tabla
	call 0806bh		;5273   ; -> carg1 palabra_tabla
	push hl			;5276
	ld hl,(0c114h)		;5277   ; la velocidad
	call L_5A18		;527a
	pop de			;527d   ; la tabla
	ld b,e			;527e
	call multiplica_f		;527f   ; x la velocidad
	call a_entero		;5282   ; a entero
	ld a,(0c41ch)		;5285   ; la curva
	ld c,a			;5288
	ld a,(0c42dh)		;5289   ; hacia donde se movio
	xor c			;528c   ; lados distintos?
	and 080h		;528d
	jr nz,L_5298		;528f
	ld de,(0c42eh)		;5291   ; menos lo movido
	and a			;5295
	sbc hl,de		;5296
L_5298:
	ex de,hl			;5298
	ld hl,(0c403h)		;5299
	ret			;529c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x529d..0x52dd  (64 bytes)
DATA_529D:
	defb 004h,0c0h,004h,0d0h,004h,0e0h,004h,0f0h,005h,080h,005h,090h,005h,0a0h,005h,0b0h	; 529d  ................
	defb 005h,0c0h,005h,0d0h,005h,0e0h,005h,0f0h,006h,080h,006h,090h,006h,0a0h,006h,0b0h	; 52ad  ................
	defb 006h,0c0h,006h,0d0h,006h,0e0h,006h,0f0h,007h,080h,007h,090h,007h,0a0h,007h,0b0h	; 52bd  ................
	defb 007h,0c0h,007h,0d0h,007h,0e0h,007h,0f0h,008h,080h,008h,090h,008h,0a0h,008h,0b0h	; 52cd  ................

; ======================================================================
; CODIGO 0x52dd..0x536b  (142 bytes)
; ======================================================================


freno:		; el freno (disparo 2): 0xC42C sube hasta 15; la frenada = tabla 0x5383[0xC42C / 8 + 4 - frenos x 2 - averia 0xC13B] menos el desgaste de los neumaticos; la velocidad baja eso
	ld a,(0c412h)		;52dd   ; en trompo, nada
	dec a			;52e0
	ret z			;52e1
	ld a,(0c008h)		;52e2   ; el disparo 2
	and 020h		;52e5
	jr nz,frena_ya		;52e7
	xor a			;52e9   ; sin freno: 0xC42C = 0
	ld (0c42ch),a		;52ea
	ret			;52ed
frena_ya:		; el chirrido y la frenada
	call chirrido_freno		;52ee   ; el chirrido
	ld hl,0c42ch		;52f1   ; cuanto tiempo frenando
	ld a,(hl)			;52f4
	cp 00fh		;52f5   ; 15 como mucho
	jr nc,L_52FB		;52f7
	inc a			;52f9
	ld (hl),a			;52fa
L_52FB:
	srl a		;52fb
	ld c,a			;52fd
	ld a,(0c36eh)		;52fe
	add a,c			;5301
	cp 007h		;5302
	jr c,L_5308		;5304
	ld a,007h		;5306
L_5308:
	ld hl,0c13bh		;5308
	sub (hl)			;530b
	jr nc,L_530F		;530c
	xor a			;530e
L_530F:
	ld hl,05383h		;530f
	call 08074h		;5312   ; -> carg1 suma_hl
	ld e,(hl)			;5315
	ld d,000h		;5316
	call menos_desgaste		;5318   ; el desgaste
	ld hl,(0c114h)		;531b   ; la velocidad
	and a			;531e
	sbc hl,de		;531f   ; - la frenada
	jr nc,L_5326		;5321
	ld hl,00000h		;5323
L_5326:
	ld (0c114h),hl		;5326
	call revoluciones		;5329
	ld hl,(0c114h)		;532c
	ld de,00320h		;532f
	call 01373h		;5332   ; -> demo1a compara
	ret nc			;5335
	ld (0c114h),hl		;5336
c410_3:		; 0xC410 = 0xC411 = 3
	ld a,003h		;5339
	ld (0c410h),a		;533b
	ld (0c411h),a		;533e
	ret			;5341
menos_desgaste:		; E = E - tabla 0x536B[desgaste]: 0xC137 y 0xC138 cuentan 2 cada uno y el 0xC135 se mira dos veces (el 0xC136 no cuenta)
	ld c,000h		;5342
	ld a,(0c137h)		;5344   ; trasero
	and a			;5347
	jr z,L_534B		;5348
	inc c			;534a
L_534B:
	inc c			;534b
	ld a,(0c138h)		;534c   ; el otro trasero
	and a			;534f
	jr z,L_5353		;5350
	inc c			;5352
L_5353:
	inc c			;5353
	ld a,(0c135h)		;5354   ; delantero
	and a			;5357
	jr z,L_535B		;5358
	inc c			;535a
L_535B:
	ld a,(0c135h)		;535b   ; el mismo otra vez
	and a			;535e
	jr z,L_5362		;535f
	inc c			;5361
L_5362:
	ld b,000h		;5362
	ld hl,0536bh		;5364
	add hl,bc			;5367
	ld e,a			;5368
	sub (hl)			;5369
	ret			;536a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x536b..0x5372  (7 bytes)
DATA_536B:
	defb 000h,004h,008h,00ch,010h,014h,018h	; 536b

; ======================================================================
; CODIGO 0x5372..0x5383  (17 bytes)
; ======================================================================


chirrido_freno:		; a 2 o mas de velocidad, 3 de cada 4 cuadros el efecto 0x13
	ld a,(0c115h)		;5372   ; la velocidad
	cp 002h		;5375   ; menos de 2: nada
	ret c			;5377
	ld a,(0c003h)		;5378   ; el contador de cuadros
	and 003h		;537b
	ret z			;537d   ; uno de cada 4 no
	ld a,013h		;537e   ; el efecto 0x13
	jp 09003h		;5380   ; -> son1 entrada_pide

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5383..0x538b  (8 bytes)
DATA_5383:
	defb 050h,058h,060h,068h,070h,078h,080h,088h	; 5383  PX`hpx..

; ======================================================================
; CODIGO 0x538b..0x54a5  (282 bytes)
; ======================================================================


volante:		; el volante (0xC40B, 8 = recto, 0-7 izquierda, 9-15 derecha): con izquierda o derecha se mueve un paso hacia ese lado (al cambiar de lado, va directo al 8); suelto, vuelve al 8 de dos en dos; y el coche se mueve de lado (0x53E2)
	ld a,(0c412h)		;538b   ; en trompo, nada
	and a			;538e
	ret nz			;538f
	ld a,(0c008h)		;5390   ; izquierda y derecha (0xC008)
	and 00ch		;5393
	jr z,vol_suelto		;5395   ; ninguna: vuelve
	cp 00ch		;5397   ; las dos: nada nuevo
	jr z,L_53E2		;5399
	and 008h		;539b   ; derecha?
	jr nz,vol_dch		;539d
	ld hl,0c40bh		;539f   ; izquierda: el volante
	ld a,(hl)			;53a2
	cp 009h		;53a3   ; a la derecha?
	jr c,vol_izq		;53a5
	ld a,008h		;53a7   ; directo al 8
	jr L_53C2		;53a9
vol_izq:		; un paso a la izquierda (sin bajar de 0)
	and a			;53ab
	jr z,L_53E2		;53ac
	dec a			;53ae
	jr L_53C2		;53af
vol_dch:		; derecha
	ld hl,0c40bh		;53b1
	ld a,(hl)			;53b4
	cp 008h		;53b5   ; a la izquierda?
	jr nc,L_53BD		;53b7
	ld a,008h		;53b9
	jr L_53C2		;53bb
L_53BD:
	cp 00fh		;53bd
	jr nc,L_53E2		;53bf
	inc a			;53c1
L_53C2:
	ld (hl),a			;53c2
	jr L_53E2		;53c3
vol_suelto:		; suelto: hacia el 8 de dos en dos
	ld hl,0c40bh		;53c5
	ld a,(hl)			;53c8
	cp 008h		;53c9   ; ya recto
	ret z			;53cb
	jr c,vol_suelto2		;53cc   ; izquierda?
	sub 002h		;53ce   ; - 2
	cp 008h		;53d0
	jr nc,L_53C2		;53d2
	ld a,008h		;53d4   ; directo al 8
	jr L_53C2		;53d6
vol_suelto2:		; desde la izquierda
	add a,002h		;53d8   ; + 2
	cp 008h		;53da   ; 8?
	jr c,L_53C2		;53dc
	ld a,008h		;53de   ; directo al 8
	jr L_53C2		;53e0
L_53E2:
	ld a,(0c40bh)		;53e2
	sub 008h		;53e5
	ret z			;53e7
	jr nc,L_53F3		;53e8
	neg		;53ea
	dec a			;53ec
	call L_53FA		;53ed
	jp empuje_resta		;53f0
L_53F3:
	dec a			;53f3
	call L_53FA		;53f4
	jp L_524F		;53f7
L_53FA:
	ld hl,054a5h		;53fa   ; la tabla del volante
	call 0806bh		;53fd   ; -> carg1 palabra_tabla
	call L_5426		;5400   ; con la curva
	push hl			;5403
	ld hl,(0c114h)		;5404   ; la velocidad...
	call L_5A18		;5407   ; ...en coma flotante
	pop de			;540a
	ld b,e			;540b
	call multiplica_f		;540c   ; x
	ld l,c			;540f
	push hl			;5410
	call L_5465		;5411   ; lo de la curva
	pop hl			;5414
	ld c,l			;5415
	call resta_f		;5416   ; restado
	jr nc,cuanto_entero		;5419   ; negativo: 0
	ld h,000h		;541b
	ld c,h			;541d
cuanto_entero:		; a entero
	call a_entero		;541e
	ex de,hl			;5421
	ld hl,(0c403h)		;5422
	ret			;5425
L_5426:
	ld a,(0c41ch)		;5426   ; la curva
	and a			;5429
	ret z			;542a
	jp p,L_5430		;542b
	neg		;542e   ; sin signo
L_5430:
	push hl			;5430
	ld hl,054b3h		;5431   ; la tabla de la curva
	call 0806bh		;5434   ; -> carg1 palabra_tabla
	ld d,h			;5437
	ld b,l			;5438
	pop hl			;5439
	ld c,l			;543a
	call suma_f		;543b   ; +
	ld l,c			;543e
	ld a,(0c41ch)		;543f   ; de que lado
	add a,a			;5442
	ld a,(0c404h)		;5443   ; el lado del coche
	jr c,curva_lado3		;5446
	sub 040h		;5448   ; a cuanto del borde
curva_lado2:		; (distancia / 4) en coma flotante restado
	rra			;544a   ; / 4
	rra			;544b   ; / 4
	and 03fh		;544c   ; 6 bits
	push hl			;544e
	ld h,a			;544f   ; en H
	ld l,000h		;5450   ; L = 0
	call L_5A18		;5452   ; a coma flotante
	ld b,c			;5455   ; el exponente
	ld d,h			;5456
	pop hl			;5457
	ld c,l			;5458   ; el exponente
	call resta_f		;5459   ; restado
	ld l,c			;545c   ; el resultado
	ret			;545d
curva_lado3:		; desde el otro borde
	sub 0c0h		;545e
	ret nc			;5460
	neg		;5461
	jr curva_lado2		;5463
L_5465:
	ld hl,0c41ch		;5465   ; la curva
	ld a,(0c40bh)		;5468   ; el volante...
	sub 008h		;546b   ; ...hacia el mismo lado?
	xor (hl)			;546d
	and 080h		;546e
	jr nz,cero_f		;5470
	ld a,(hl)			;5472   ; sin curva
	and a			;5473
	jr z,cero_f		;5474
	jp p,L_547B		;5476
	neg		;5479   ; sin signo
L_547B:
	dec a			;547b   ; curva - 1
	ld hl,054e5h		;547c   ; la tabla
	call 0806bh		;547f   ; -> carg1 palabra_tabla
	ex de,hl			;5482   ; la palabra
	ld b,e			;5483
	ld hl,(0c450h)		;5484   ; 0xC450
	ld c,l			;5487   ; la mantisa
	call divide_f		;5488   ; x
	ld d,h			;548b   ; el resultado
	ld b,c			;548c
	ld hl,(0c124h)		;548d   ; el agarre
	ld c,l			;5490   ; el agarre
	call resta_f		;5491   ; comparado
	jr nc,cero_f		;5494   ; por debajo: 0
	ld d,080h		;5496
	ld b,002h		;5498
	call multiplica_f		;549a
	ld d,h			;549d   ; el resultado
	ld b,c			;549e
	ret			;549f
cero_f:		; DE = B = 0
	ld d,000h		;54a0
	ld b,d			;54a2
	ld e,d			;54a3
	ret			;54a4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x54a5..0x552d  (136 bytes)
DATA_54A5:
	defb 005h,0a0h,005h,0c0h,005h,0e0h,006h,080h,006h,0a0h,006h,0c0h,006h,0e0h,007h,080h	; 54a5  ................
	defb 004h,080h,005h,0a0h,005h,0c0h,005h,0e0h,005h,080h,005h,0a0h,005h,0c0h,005h,0e0h	; 54b5  ................
	defb 006h,080h,006h,090h,006h,0a0h,006h,0b0h,006h,0c0h,006h,0d0h,006h,0e0h,006h,0f0h	; 54c5  ................
	defb 007h,080h,007h,090h,007h,0a0h,007h,0b0h,007h,0c0h,007h,0d0h,007h,0e0h,007h,0f0h	; 54d5  ................
	defb 0ffh,0c0h,0ffh,0b0h,0ffh,0a0h,0ffh,090h,0ffh,0a0h,0ffh,090h,0ffh,080h,0feh,0f0h	; 54e5  ................
	defb 0feh,0c0h,0feh,0b0h,0feh,0a0h,0feh,090h,0feh,080h,0fdh,0f0h,0fdh,0e0h,0fdh,0d0h	; 54f5  ................
	defb 0fdh,0c0h,0fdh,0b0h,0fdh,0a0h,0fdh,090h,0fdh,080h,0fch,0f0h,0fch,0e0h,0fch,0d0h	; 5505  ................
	defb 0fch,0c0h,0fdh,0b0h,0fdh,0a0h,0fdh,090h,0fch,080h,0fch,080h,0fch,080h,0fch,080h	; 5515  ................
	defb 0fch,080h,0fch,080h,0fch,080h,0fch,080h	; 5525  ........

; ======================================================================
; CODIGO 0x552d..0x56ea  (445 bytes)
; ======================================================================


camara:		; la linea del coche (0xC407 = 0xC402) y su x en pantalla (0xC408): en el centro de la pista (0xC404 de 0x40 a 0xBF) el coche se queda en el centro (0x80) y se mueve la carretera (0xC118 = (0x80 - lado) x 4); en los bordes la carretera se queda (0xC118 = 0x100 o -0x100) y se mueve el coche
	ld a,(0c402h)		;552d   ; la linea
	ld (0c407h),a		;5530
	ld a,(0c404h)		;5533   ; el lado
	ld c,a			;5536
	cp 040h		;5537   ; borde izquierdo?
	jr c,camara_izq		;5539
	cp 0c0h		;553b   ; borde derecho?
	jr nc,camara_dch		;553d
	sub 080h		;553f   ; 0x80 - lado...
	neg		;5541
	ld l,a			;5543
	ld h,000h		;5544
	add a,a			;5546
	jr nc,L_554A		;5547
	dec h			;5549
L_554A:
	add hl,hl			;554a   ; ...x 4
	add hl,hl			;554b
	ld (0c118h),hl		;554c   ; la carretera se mueve
	ld a,080h		;554f   ; el coche en el centro
	ld (0c408h),a		;5551
	ret			;5554
camara_izq:		; el coche en lado + 0x40
	add a,040h		;5555   ; + 0x40
	ld (0c408h),a		;5557   ; la x del coche
	ld hl,00100h		;555a   ; 0x100
	ld (0c118h),hl		;555d
	ret			;5560
camara_dch:		; el coche en lado - 0x40
	sub 040h		;5561   ; - 0x40
	ld (0c408h),a		;5563   ; la x del coche
	ld hl,0ff00h		;5566   ; -0x100
	ld (0c118h),hl		;5569
	ret			;556c
L_556D:
	ld a,(0c059h)		;556d
	and a			;5570
	ret z			;5571
	ld a,006h		;5572
	ld (0c36eh),a		;5574
	xor a			;5577
	ld (0c008h),a		;5578
	call L_559F		;557b
	call L_55EB		;557e
	call L_5631		;5581
	call L_5588		;5584
	ret			;5587
L_5588:
	ld hl,0c008h		;5588
	ld a,(0c404h)		;558b
	cp 060h		;558e
	jr c,L_559A		;5590
	cp 0a0h		;5592
	ret c			;5594
	res 3,(hl)		;5595
	set 2,(hl)		;5597
	ret			;5599
L_559A:
	res 2,(hl)		;559a
	set 3,(hl)		;559c
	ret			;559e
L_559F:
	call L_567F		;559f
	and a			;55a2
	jr z,L_55BC		;55a3
	dec a			;55a5
	jr nz,L_55C0		;55a6
	ld a,c			;55a8
	bit 5,a		;55a9
	jp z,L_55B0		;55ab
	neg		;55ae
L_55B0:
	call L_55DA		;55b0
	ret			;55b3
L_55B4:
	ld a,020h		;55b4
L_55B6:
	ld hl,0c008h		;55b6
	or (hl)			;55b9
	ld (hl),a			;55ba
	ret			;55bb
L_55BC:
	ld a,010h		;55bc
	jr L_55B6		;55be
L_55C0:
	ld a,(0c417h)		;55c0
	call L_55DA		;55c3
	ld hl,(0c112h)		;55c6
	ld de,0cc02h		;55c9
	add hl,de			;55cc
	inc hl			;55cd
	ld a,(hl)			;55ce
	and 03fh		;55cf
	ret nz			;55d1
	ld hl,0c008h		;55d2
	res 5,(hl)		;55d5
	set 4,(hl)		;55d7
	ret			;55d9
L_55DA:
	ld hl,l56e9h		;55da
	call 08074h		;55dd   ; -> carg1 suma_hl
	ld a,(0c115h)		;55e0
	sub (hl)			;55e3
	jr nc,L_55B4		;55e4
	add a,002h		;55e6
	jr nc,L_55BC		;55e8
	ret			;55ea
L_55EB:
	call L_567F		;55eb
	and a			;55ee
	jr nz,L_5603		;55ef
	ld a,(0c404h)		;55f1
	cp 040h		;55f4
	jr c,L_55FF		;55f6
	cp 0a0h		;55f8
	ret c			;55fa
	ld a,004h		;55fb
	jr L_55B6		;55fd
L_55FF:
	ld a,008h		;55ff
	jr L_55B6		;5601
L_5603:
	dec a			;5603
	jr z,L_561B		;5604
	ld a,(0c404h)		;5606
	bit 5,c		;5609
	jr z,L_5614		;560b
	cp 060h		;560d
	ret c			;560f
	ld a,004h		;5610
	jr L_55B6		;5612
L_5614:
	cp 0a0h		;5614
	ret nc			;5616
	ld a,008h		;5617
	jr L_55B6		;5619
L_561B:
	ld a,(0c404h)		;561b
	bit 5,c		;561e
	jr nz,L_5629		;5620
	cp 078h		;5622
	ret c			;5624
	ld a,004h		;5625
	jr L_55B6		;5627
L_5629:
	cp 088h		;5629
	ret nc			;562b
	ld a,008h		;562c
	jp L_55B6		;562e
L_5631:
	call L_56C3		;5631
	and a			;5634
	ret z			;5635
	push de			;5636
	call L_567F		;5637
	pop de			;563a
	cp 002h		;563b
	jr c,L_564E		;563d
	ld a,e			;563f
	cp 060h		;5640
	ret c			;5642
	cp 068h		;5643
	ret nc			;5645
	ld hl,0c008h		;5646
	res 4,(hl)		;5649
	set 5,(hl)		;564b
	ret			;564d
L_564E:
	ld a,e			;564e
	cp 058h		;564f
	ret c			;5651
	cp 068h		;5652
	jr c,L_5665		;5654
	ld hl,0c008h		;5656
	ld a,(0c404h)		;5659
	cp d			;565c
	jr c,L_5662		;565d
	res 2,(hl)		;565f
	ret			;5661
L_5662:
	res 3,(hl)		;5662
	ret			;5664
L_5665:
	ld a,d			;5665
	cp 080h		;5666
	ld a,(0c404h)		;5668
	jr c,L_5672		;566b
	cp 080h		;566d
	ret c			;566f
	jr L_567A		;5670
L_5672:
	cp 080h		;5672
	ret nc			;5674
	res 2,(hl)		;5675
	set 3,(hl)		;5677
	ret			;5679
L_567A:
	res 3,(hl)		;567a
	set 2,(hl)		;567c
	ret			;567e
L_567F:
	ld hl,(0c112h)		;567f
	ld de,0cc02h		;5682
	add hl,de			;5685
	ld a,(hl)			;5686
	and 03fh		;5687
	jr z,L_5695		;5689
	bit 5,a		;568b
	jr z,L_5691		;568d
	or 0c0h		;568f
L_5691:
	ld c,a			;5691
	ld a,002h		;5692
	ret			;5694
L_5695:
	ld a,(0c115h)		;5695
	ld b,006h		;5698
	cp 012h		;569a
	jr c,L_56AF		;569c
	inc b			;569e
	inc b			;569f
	cp 016h		;56a0
	jr c,L_56AF		;56a2
	inc b			;56a4
	cp 019h		;56a5
	jr c,L_56AF		;56a7
	inc b			;56a9
	cp 01eh		;56aa
	jr c,L_56AF		;56ac
	inc b			;56ae
L_56AF:
	ld a,(hl)			;56af
	inc hl			;56b0
	and 03fh		;56b1
	jr nz,L_56B9		;56b3
	djnz L_56AF		;56b5
	xor a			;56b7
	ret			;56b8
L_56B9:
	bit 5,a		;56b9
	jr z,L_56BF		;56bb
	or 0c0h		;56bd
L_56BF:
	ld c,a			;56bf
	ld a,001h		;56c0
	ret			;56c2
L_56C3:
	ld hl,00000h		;56c3
	ld a,(0c550h)		;56c6
	and a			;56c9
	jr z,L_56CF		;56ca
	ld hl,(0c573h)		;56cc
L_56CF:
	ld de,00000h		;56cf
	ld a,(0c590h)		;56d2
	and a			;56d5
	jr z,L_56DC		;56d6
	ld de,(0c5b3h)		;56d8
L_56DC:
	ld a,l			;56dc
	or e			;56dd
	ret z			;56de
	ld a,l			;56df
	cp e			;56e0
	jr nc,L_56E6		;56e1
	ld a,001h		;56e3
	ret			;56e5
L_56E6:
	ex de,hl			;56e6
	ld a,001h		;56e7
L_56E9:
	ret			;56e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x56ea..0x56fe  (20 bytes)
DATA_56EA:
	defb 01fh,01eh,01ch,01bh,01ah,019h,017h,016h,015h,014h,012h,011h,010h,00fh,00dh,00ch	; 56ea  ................
	defb 00ch,00ch,00bh,00ah	; 56fa

; ======================================================================
; CODIGO 0x56fe..0x5896  (408 bytes)
; ======================================================================


L_56FE:
	ld hl,0c11eh		;56fe
	ld a,(0c059h)		;5701
	and a			;5704
	jr nz,L_570D		;5705
	ld a,(0c100h)		;5707
	and a			;570a
	jr z,L_572D		;570b
L_570D:
	ld a,(0c115h)		;570d
	ld c,000h		;5710
	cp 007h		;5712
	jr c,L_5726		;5714
	inc c			;5716
	cp 010h		;5717
	jr c,L_5726		;5719
	inc c			;571b
	cp 019h		;571c
	jr c,L_5726		;571e
	inc c			;5720
	cp 01fh		;5721
	jr c,L_5726		;5723
	inc c			;5725
L_5726:
	ld a,(hl)			;5726
	cp c			;5727
	ret z			;5728
	jr c,L_573F		;5729
	jr L_5737		;572b
L_572D:
	ld a,(0c007h)		;572d
	and 003h		;5730   ; bits 0 y 1
	ret pe			;5732   ; las dos o ninguna: nada
L_5733:
	and 001h		;5733
	jr nz,L_573F		;5735
L_5737:
	ld a,(hl)			;5737
	dec a			;5738
	ret m			;5739
	ld (hl),a			;573a
	ld a,002h		;573b
	jr marcha_cambia		;573d
L_573F:
	ld a,(0c13eh)		;573f
	ld c,a			;5742
	ld a,(hl)			;5743
	inc a			;5744
	cp 005h		;5745
	ret nc			;5747
	cp c			;5748
	ret nc			;5749
	ld (hl),a			;574a
	ld a,001h		;574b
marcha_cambia:		; 0xC035 = A (1 subir, 2 bajar), 0xC036 = 0 y, sin trompo, las revoluciones
	ld (0c035h),a		;574d   ; 1 o 2
	xor a			;5750   ; la cuenta a 0
	ld (0c036h),a		;5751
	ld a,(0c412h)		;5754   ; en trompo, nada mas
	dec a			;5757
	ret z			;5758
revoluciones:		; si 0xC410 es 0 y la marcha funciona: revoluciones (0xC11A) = velocidad x (relacion de la marcha + 8) x una constante
	ld a,(0c410h)		;5759   ; 0xC410
	and a			;575c
	ret nz			;575d
	ld hl,0c13eh		;575e   ; las que funcionan
	ld a,(0c11eh)		;5761
	cp (hl)			;5764
	ret nc			;5765
	call L_5787		;5766   ; la relacion
	ld a,c			;5769   ; + 8
	add a,008h		;576a
	ld l,a			;576c
	push hl			;576d
	ld hl,(0c114h)		;576e   ; la velocidad...
	call L_5A18		;5771   ; ...en coma flotante
	pop de			;5774
	ld b,e			;5775
	call multiplica_f		;5776   ; x la relacion
	ld d,0d3h		;5779   ; x la constante
	ld b,0ffh		;577b
	call divide_f		;577d
	call a_entero		;5780   ; a entero
	ld (0c11ah),hl		;5783   ; las revoluciones
	ret			;5786
L_5787:
	ld a,(0c11eh)		;5787   ; la marcha
	ld hl,0c360h		;578a   ; la tabla del cambio
	call 0806bh		;578d   ; -> carg1 palabra_tabla
	ld c,l			;5790   ; C = su relacion
	ret			;5791
aguja_suave:		; despues de un cambio (0xC035), la aguja (0xC031) va a las revoluciones poco a poco (0xC033 = el paso)
	ld a,(0c035h)		;5792   ; 1: subida
	dec a			;5795
	jr z,aguja_sube		;5796
	dec a			;5798   ; 2: bajada
	jr z,aguja_baja		;5799
aguja_igual:		; 0xC031 = las revoluciones y 0xC033 = lo que han cambiado
	ld hl,(0c11ah)		;579b   ; las revoluciones
	ld de,(0c037h)		;579e
	ld (0c031h),hl		;57a2   ; la aguja
	and a			;57a5
	sbc hl,de		;57a6   ; lo cambiado
	ld (0c033h),hl		;57a8
	ret			;57ab
aguja_sube:		; subida: 2 cuadros + 100, luego de un cuarto en un cuarto hasta el 5
	ld hl,0c036h		;57ac   ; la cuenta
	ld a,(hl)			;57af
	inc (hl)			;57b0
	cp 002h		;57b1
	jr c,aguja_100		;57b3
	cp 005h		;57b5
	jr nc,L_57D7		;57b7
aguja_cuarto:		; un cuarto de lo que falta
	ld hl,(0c11ah)		;57b9   ; las revoluciones
	ld de,(0c031h)		;57bc   ; menos la aguja
	and a			;57c0
	sbc hl,de		;57c1
	sra h		;57c3   ; / 4
	rr l		;57c5
	sra h		;57c7
	rr l		;57c9
	ld (0c033h),hl		;57cb   ; el paso
	ex de,hl			;57ce
	ld hl,(0c031h)		;57cf   ; la aguja + el paso
	add hl,de			;57d2
	ld (0c031h),hl		;57d3
	ret			;57d6
L_57D7:
	xor a			;57d7
	ld (0c035h),a		;57d8
	jr aguja_igual		;57db
aguja_100:		; + 100
	ld hl,(0c031h)		;57dd   ; la aguja
	ld de,00064h		;57e0   ; + 100
	add hl,de			;57e3
	ld (0c031h),hl		;57e4
	ld (0c033h),de		;57e7   ; el paso
	ret			;57eb
aguja_baja:		; bajada: de un cuarto en un cuarto hasta el 5
	ld hl,0c036h		;57ec   ; la cuenta
	ld a,(hl)			;57ef
	exx			;57f0
	cp 005h		;57f1   ; 5?
	jr nc,L_57D7		;57f3
	jr aguja_cuarto		;57f5
L_57F7:
	ld a,(0c412h)		;57f7   ; en trompo
	and a			;57fa   ; en trompo?
	jp nz,L_590D		;57fb
	ld a,(0c41bh)		;57fe   ; sin gasolina
	and a			;5801   ; 0: sin gasolina
	jp z,L_58C7		;5802
	ld a,(0c008h)		;5805   ; frenando?
	bit 5,a		;5808   ; bit 5: freno
	jp nz,L_58C7		;580a
	and 010h		;580d   ; el disparo 1?
	jp z,L_58C7		;580f   ; sin acelerar
	ld hl,0c13eh		;5812   ; las que funcionan
	ld a,(0c11eh)		;5815   ; la marcha
	cp (hl)			;5818   ; rota?
	jp nc,L_589E		;5819
	ld hl,(0c11ah)		;581c   ; las revoluciones...
	add hl,hl			;581f   ; .../ 128...
	ld l,h			;5820   ; .../ 128
	ld h,000h		;5821
	ld de,0c200h		;5823   ; ...en la curva de par
	add hl,de			;5826
	ld h,(hl)			;5827   ; el par
	ld l,000h		;5828
	call L_5A18		;582a   ; en coma flotante
	push hl			;582d   ; se guarda
	ld a,(0c13dh)		;582e   ; la averia del motor
	ld hl,05896h		;5831   ; su factor
	add a,a			;5834   ; x 2
	ld e,a			;5835
	ld d,000h		;5836
	add hl,de			;5838
	ld d,(hl)			;5839   ; la mantisa
	inc hl			;583a
	ld b,(hl)			;583b   ; el exponente
	pop hl			;583c
	call multiplica_f		;583d   ; x
	ld l,c			;5840   ; el exponente en L
	ld (0d000h),hl		;5841   ; en 0xD000
	call L_5787		;5844   ; la relacion
	ld de,(0d000h)		;5847   ; el par
	ld b,e			;584b
	call multiplica_f		;584c   ; x
	ld l,c			;584f   ; el exponente en L
	ld (0d002h),hl		;5850   ; en 0xD002
	ld hl,(0d002h)		;5853   ; el resultado
	ld c,l			;5856
	ld de,(0c36ah)		;5857   ; 0xC36A (el aleron)
	ld b,e			;585b   ; B
	call divide_f		;585c   ; /
	ld l,c			;585f   ; el exponente en L
	ld (0c11ch),hl		;5860   ; 0xC11C
	call resistencia		;5863   ; la resistencia
	ld b,c			;5866   ; la resistencia
	ld d,h			;5867
	ld hl,(0c11ch)		;5868   ; 0xC11C
	ld c,l			;586b
	call resta_f		;586c   ; comparado
	push af			;586f
	call a_entero		;5870   ; a entero
	ex de,hl			;5873   ; DE = la diferencia
	ld hl,(0c11ah)		;5874   ; las revoluciones
	pop af			;5877
	jr c,L_588A		;5878   ; la resistencia gana
	add hl,de			;587a   ; suben
	ld de,03a98h		;587b   ; hasta 0x3A98
	call 01373h		;587e   ; -> demo1a compara
	jr c,L_5886		;5881   ; por debajo
	ld hl,03a98h		;5883   ; el tope
L_5886:
	ld (0c11ah),hl		;5886
	ret			;5889
L_588A:
	and a			;588a
	sbc hl,de		;588b
	jr nc,L_5892		;588d
	ld hl,00000h		;588f
L_5892:
	ld (0c11ah),hl		;5892
	ret			;5895

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5896..0x589e  (8 bytes)
DATA_5896:
	defb 0a0h,009h,0c0h,008h,080h,008h,0c0h,007h	; 5896  ........

; ======================================================================
; CODIGO 0x589e..0x5ac6  (552 bytes)
; ======================================================================


L_589E:
	ld hl,(0c11ah)		;589e
	ld de,00020h		;58a1
	add hl,de			;58a4   ; + 0x20
	ld de,032c8h		;58a5
	call 01373h		;58a8   ; -> demo1a compara
	jr c,L_58AE		;58ab
	ex de,hl			;58ad
L_58AE:
	ld (0c11ah),hl		;58ae   ; las revoluciones
	ld hl,(0c114h)		;58b1   ; la velocidad...
	ld a,l			;58b4
	ld d,h			;58b5
	sra d		;58b6   ; .../ 8
	rra			;58b8
	sra d		;58b9
	rra			;58bb
	sra d		;58bc
	rra			;58be
	ld e,a			;58bf
	and a			;58c0
	sbc hl,de		;58c1   ; menos eso
	ld (0c114h),hl		;58c3
	ret			;58c6   ; vuelve
L_58C7:
	ld a,(0c410h)		;58c7
	and a			;58ca
	ret nz			;58cb
	call resistencia		;58cc   ; la resistencia
	ld l,c			;58cf
	ld (0d000h),hl		;58d0
	call L_5787		;58d3   ; la relacion
	ld l,c			;58d6
	push hl			;58d7
	ld hl,(0c11ah)		;58d8   ; las revoluciones
	call L_5A18		;58db
	pop de			;58de
	ld b,e			;58df
	call multiplica_f		;58e0   ; x la relacion
	ld d,0c0h		;58e3
	ld b,00ah		;58e5
	call multiplica_f		;58e7
	ld de,(0d000h)		;58ea
	ld b,e			;58ee
	call suma_f		;58ef   ; + la resistencia
	ld de,(0c36ah)		;58f2
	ld b,e			;58f6
	call divide_f		;58f7   ; / 0xC36A
	call a_entero		;58fa   ; a entero
	ex de,hl			;58fd
rev_resta:		; las revoluciones - DE, sin bajar de 0
	ld hl,(0c11ah)		;58fe   ; las revoluciones
	and a			;5901
	sbc hl,de		;5902   ; - DE
	jr nc,L_5909		;5904
	ld hl,00000h		;5906   ; a 0
L_5909:
	ld (0c11ah),hl		;5909
	ret			;590c
L_590D:
	ld de,00100h		;590d
	jr rev_resta		;5910
velocidad_j:		; la velocidad (0xC114) = revoluciones x 0x80 (exp 0xFFD3) / la relacion, con el retoque de la salida (0x5946)
	ld a,(0c412h)		;5912   ; en trompo, nada
	dec a			;5915
	ret z			;5916
	ld hl,(0c11ah)		;5917   ; las revoluciones
	call L_5A18		;591a
	ld a,c			;591d   ; + 8 al exponente
	add a,008h		;591e
	ld c,a			;5920
	ld d,0d3h		;5921   ; 0xD3 / 0xFF
	ld b,0ffh		;5923
	ld l,c			;5925
	push hl			;5926
	call retoque		;5927   ; el retoque
	pop hl			;592a
	ld c,l			;592b
	call multiplica_f		;592c   ; x
	ld l,c			;592f
	push hl			;5930
	call L_5787		;5931   ; la relacion
	ld b,c			;5934
	ld d,h			;5935
	pop hl			;5936
	ld c,l			;5937
	call divide_f		;5938   ; /
	ld l,c			;593b
	ld (0c11ch),hl		;593c   ; 0xC11C
	call a_entero		;593f   ; a entero
	ld (0c114h),hl		;5942   ; la velocidad
	ret			;5945
retoque:		; en la salida (0xC433), 0x5967; si no, con 0xC410 el exponente baja 1 o 2; con 0xC199 (los dos neumaticos de un lado), la mantisa - 3
	ld a,(0c433h)		;5946   ; en la salida?
	and a			;5949
	jr nz,salida_retoque		;594a
	ld a,(0c410h)		;594c   ; 0xC410
	and a			;594f
	jr nz,retoque_410		;5950
	ld a,(0c199h)		;5952   ; 0xC199
	and a			;5955
	ret z			;5956
	ld a,d			;5957   ; - 3
	sub 003h		;5958
	ld d,a			;595a
	ret			;595b
retoque_410:		; segun 0xC410: el exponente - 1 o - 2 (con 3, a 0)
	dec b			;595c   ; exponente - 1
	dec a			;595d   ; 1: ya
	ret z			;595e
	dec b			;595f   ; - 2
	dec a			;5960
	ret z			;5961
	ld b,000h		;5962   ; 3: a 0
	ld d,000h		;5964
	ret			;5966
salida_retoque:		; en marcha y con 0xC433 (que cuenta): de 0x1400 revoluciones arriba, se dividen entre 2 con el efecto 0x13 (patina) y el exponente - 3; luego - 2, - 1 y se acaba
	ld a,(0c02ch)		;5967   ; en marcha?
	dec a			;596a   ; en marcha?
	ret nz			;596b
	ld hl,0c433h		;596c   ; la cuenta
	ld a,(hl)			;596f   ; la cuenta
	and a			;5970
	ret z			;5971   ; 0: nada
	inc (hl)			;5972   ; + 1
	dec a			;5973   ; 1: patina
	jr z,patina		;5974
	srl a		;5976   ; / 2
	dec a			;5978   ; 2-3
	jr z,L_5999		;5979
	dec a			;597b   ; 4-5
	jr z,L_599C		;597c
	dec a			;597e   ; 6-7
	jr z,L_599E		;597f   ; 4: se acaba
patina:		; las revoluciones a la mitad, el chirrido y el exponente - 3
	ld hl,(0c11ah)		;5981   ; las revoluciones
	ld a,h			;5984
	cp 014h		;5985   ; 0x14xx: ya
	jr z,L_599E		;5987
	srl h		;5989   ; / 2
	rr l		;598b
	ld (0c11ah),hl		;598d
	ld a,013h		;5990   ; el chirrido
	call 09003h		;5992   ; -> son1 entrada_pide
	dec b			;5995
	dec b			;5996
	dec b			;5997
	ret			;5998
L_5999:
	dec b			;5999
	dec b			;599a
	ret			;599b
L_599C:
	dec b			;599c
	ret			;599d
L_599E:
	xor a			;599e
	ld (0c433h),a		;599f
	ret			;59a2
resistencia:		; la resistencia: 0xC450 x el aleron (0xC36C), + 0x80 (exp 8) y otro tanto girando, + o - 0x80 (exp 0x0A) en los eventos de la pista (cuesta), x la relacion, x 0xD0 (exp 0xFB)
	ld hl,(0c450h)		;59a3   ; 0xC450
	ld c,l			;59a6
	ld de,(0c36ch)		;59a7   ; el aleron
	ld b,e			;59ab
	call multiplica_f		;59ac   ; x
	ld b,008h		;59af   ; + 0x80 (exp 8)
	ld d,080h		;59b1
	call suma_f		;59b3
	ld a,(0c40bh)		;59b6   ; girando?
	cp 008h		;59b9
	jr z,L_59C4		;59bb
	ld b,008h		;59bd   ; + otro
	ld d,080h		;59bf
	call suma_f		;59c1
L_59C4:
	ld a,(0c42bh)		;59c4
	and 0c0h		;59c7
	jr z,resistencia3		;59c9
	ld b,00ah		;59cb
	ld d,080h		;59cd
	and 080h		;59cf
	jr nz,L_59D8		;59d1
	call suma_f		;59d3
	jr resistencia3		;59d6
L_59D8:
	call resta_f		;59d8
resistencia3:		; x la relacion y x 0xD0 (exp 0xFB)
	ld l,c			;59db   ; el exponente en L
	push hl			;59dc
	call L_5787		;59dd   ; la relacion
	ld d,h			;59e0   ; la relacion
	ld b,c			;59e1
	pop hl			;59e2
	ld c,l			;59e3
	call divide_f		;59e4   ; x
	ld d,0d0h		;59e7   ; 0xD0...
	ld b,0fbh		;59e9   ; ...exp 0xFB
	call multiplica_f		;59eb   ; x
	ret			;59ee   ; vuelve
a_entero:		; el numero en coma flotante (H mantisa, C exponente) a entero en HL: H x 2^(C - 7); con C de 15 o mas, 0xFFFF; negativo, 0
	ld l,h			;59ef   ; la mantisa
	ld h,000h		;59f0
	ld a,c			;59f2   ; el exponente
	and a			;59f3
	jp m,L_5A14		;59f4   ; negativo: 0
	sub 007h		;59f7   ; - 7
	ret z			;59f9   ; 7: tal cual
	jr c,L_5A05		;59fa   ; menos de 7: hacia la derecha
	cp 008h		;59fc   ; 15 o mas: 0xFFFF
	jr nc,L_5A10		;59fe
	ld b,a			;5a00
L_5A01:
	add hl,hl			;5a01
	djnz L_5A01		;5a02
	ret			;5a04
L_5A05:
	neg		;5a05
	ld b,a			;5a07
	ld a,l			;5a08
a_ent_der1:		; uno
	srl h		;5a09   ; / 2
	rra			;5a0b
	djnz a_ent_der1		;5a0c
	ld l,a			;5a0e   ; L
	ret			;5a0f
L_5A10:
	ld hl,0ffffh		;5a10
	ret			;5a13
L_5A14:
	ld hl,00000h		;5a14
	ret			;5a17
L_5A18:
	ld c,007h		;5a18   ; exponente 7
normaliza:		; hasta el bit 15
	ld a,h			;5a1a   ; 0?
	or l			;5a1b
	jr nz,normaliza1		;5a1c
	ld c,a			;5a1e   ; C = 0
	ret			;5a1f
normaliza1:		; uno
	bit 7,h		;5a20   ; bit 15?
	ret nz			;5a22
	add hl,hl			;5a23   ; x 2...
	dec c			;5a24   ; ...y el exponente - 1
	jr normaliza1		;5a25
multiplica_f:		; (H, C) x (D, B): exponentes sumados y mantisas multiplicadas (8 x 8)
	ld a,c			;5a27   ; los exponentes
	add a,b			;5a28
	ld c,a			;5a29
	ld b,008h		;5a2a   ; 8 bits
	ld e,d			;5a2c
	ld l,000h		;5a2d
	ld d,l			;5a2f
L_5A30:
	add hl,hl			;5a30
	jr nc,multf_sig		;5a31
	add hl,de			;5a33
multf_sig:		; sigue
	djnz L_5A30		;5a34
	inc c			;5a36   ; + 1 al exponente
	call normaliza		;5a37   ; normaliza
	ret			;5a3a
divide_f:		; (H, C) / (D, B); entre 0, lo mas grande (H = 0xFF, C = 0x7F); 0 entre algo, 0
	ld a,d			;5a3b   ; entre 0?
	and a			;5a3c
	jr z,L_5A68		;5a3d
	ld a,h			;5a3f   ; 0?
	and a			;5a40
	jr nz,divf		;5a41
	ld c,a			;5a43
	ret			;5a44
divf:		; los exponentes restados y las mantisas divididas
	ld a,c			;5a45   ; los exponentes
	sub b			;5a46
	ld c,a			;5a47
	ld b,000h		;5a48
	ld a,h			;5a4a   ; H < D?
	cp d			;5a4b
	jr nc,divf_prep		;5a4c
	dec b			;5a4e   ; uno menos
divf_prep:		; la division
	ld l,h			;5a4f   ; L = H
	xor a			;5a50
	ld e,d			;5a51   ; E = D
	ld h,a			;5a52
	ld d,h			;5a53
divf_bit:		; cabe?
	and a			;5a54
	sbc hl,de		;5a55
	jr c,L_5A65		;5a57
	inc a			;5a59   ; 1
divf_sig:		; el siguiente
	add a,a			;5a5a
	add hl,hl			;5a5b
	and a			;5a5c
	jp p,divf_bit		;5a5d   ; hasta llenar la mantisa
	ld h,a			;5a60   ; la mantisa
	ld a,c			;5a61   ; el exponente
	add a,b			;5a62
	ld c,a			;5a63
	ret			;5a64
L_5A65:
	add hl,de			;5a65
	jr divf_sig		;5a66
L_5A68:
	ld h,0ffh		;5a68
	ld c,07fh		;5a6a
	ret			;5a6c
suma_f:		; (H, C) + (D, B): igualados los exponentes, las mantisas sumadas
	call iguala		;5a6d   ; iguala
	ld a,h			;5a70   ; suma
	add a,d			;5a71
	jr nc,L_5A76		;5a72   ; sin pasarse
	rra			;5a74   ; se corre y el exponente + 1
	inc c			;5a75
L_5A76:
	ld h,a			;5a76
	ld l,000h		;5a77
	call normaliza		;5a79
	ret			;5a7c
resta_f:		; (H, C) - (D, B); acarreo si da negativo (y se da su valor absoluto)
	call iguala		;5a7d   ; iguala
	ld b,000h		;5a80
	ld a,h			;5a82   ; resta
	sub d			;5a83
	jr nc,L_5A90		;5a84   ; positiva
	neg		;5a86   ; negativa: su valor
	ld h,a			;5a88
	ld l,000h		;5a89
	call normaliza		;5a8b
	scf			;5a8e
	ret			;5a8f
L_5A90:
	ld h,a			;5a90
	ld l,000h		;5a91
	call normaliza		;5a93
	ret			;5a96
iguala:		; corre a la derecha la mantisa del menor exponente; C = el mayor
	ld a,c			;5a97   ; la diferencia
	sub b			;5a98
	ret z			;5a99   ; iguales
	jp p,iguala_d		;5a9a   ; el de C es mayor
	ld c,b			;5a9d   ; C = B
	neg		;5a9e
	cp 008h		;5aa0   ; 8 o mas: H = 0
	jr c,L_5AA7		;5aa2
	ld h,000h		;5aa4
	ret			;5aa6
L_5AA7:
	ld b,a			;5aa7
L_5AA8:
	srl h		;5aa8
	djnz L_5AA8		;5aaa
	ret			;5aac
iguala_d:		; D corrido (8 o mas: 0)
	cp 008h		;5aad
	jr c,L_5AB4		;5aaf
	ld d,000h		;5ab1
	ret			;5ab3
L_5AB4:
	ld b,a			;5ab4
L_5AB5:
	srl d		;5ab5
	djnz L_5AB5		;5ab7
	ret			;5ab9
L_5ABA:
	call 0144ch		;5aba   ; -> demo1a L_144C
	call 01864h		;5abd   ; -> demo1a marcadores
	ld a,(0c026h)		;5ac0
	call 0807eh		;5ac3   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5ac6..0x5ada  (20 bytes)
DATA_5AC6:
	defb 0dah,05ah,0f9h,05ah,008h,05bh,012h,05bh,01eh,05bh,02dh,05bh,032h,05bh,044h,05bh	; 5ac6  .Z.Z.[.[.[-[2[D[
	defb 04ah,05bh,052h,05bh	; 5ad6

; ======================================================================
; CODIGO 0x5ada..0x5b6f  (149 bytes)
; ======================================================================


L_5ADA:
	call 0036ah		;5ada   ; -> demo1a L_036A
	call L_5D74		;5add
	call L_5D2D		;5ae0
	call dibujos_1_2		;5ae3
	call L_633B		;5ae6
	call L_5BBB		;5ae9
	call 08d81h		;5aec   ; -> carg1 modo_carrera
	call dibujos_7_8		;5aef
	ld a,001h		;5af2
	ld (0c042h),a		;5af4
	jr L_5B59		;5af7
L_5AF9:
	call entra_boxes		;5af9   ; entra
	ret nc			;5afc
	call espera_40		;5afd
	call L_5BF0		;5b00   ; sprites limpios
	call L_612D		;5b03   ; los dibujos de los mecanicos
	jr L_5B5E		;5b06
L_5B08:
	call L_5B77		;5b08
	ret nc			;5b0b
	call espera_40		;5b0c
	jp L_5B75		;5b0f
L_5B12:
	call L_5B6A		;5b12
	ret nz			;5b15
	call L_5E68		;5b16
	call L_5EC2		;5b19
	jr L_5B59		;5b1c
L_5B1E:
	call boxes_menu_cuadro		;5b1e   ; el menu
	ret nc			;5b21
	call dibujos_9_10		;5b22   ; los dibujos
	call L_5D49		;5b25
	call L_5E76		;5b28   ; los textos
	jr L_5B59		;5b2b
L_5B2D:
	call testigos_apaga		;5b2d
	jr L_5B59		;5b30
L_5B32:
	call 019a5h		;5b32   ; -> demo1a L_19A5
	call L_6167		;5b35
	ret nc			;5b38
	call L_5BF0		;5b39
	call L_60D3		;5b3c
	call L_5D68		;5b3f
	jr L_5B59		;5b42
L_5B44:
	call L_5E16		;5b44
	ret nc			;5b47
	jr L_5B59		;5b48
L_5B4A:
	call L_5C34		;5b4a
	call 0811fh		;5b4d   ; -> carg1 apaga_pantalla
	jr L_5B59		;5b50
boxes_fin:		; la carrera al paso 6 (se vuelve a leer)
	ld a,006h		;5b52
	ld hl,0c00fh		;5b54
	ld (hl),a			;5b57
	ret			;5b58
L_5B59:
	ld hl,0cb59h		;5b59
	xor a			;5b5c
	ld (hl),a			;5b5d
L_5B5E:
	ld hl,0c026h		;5b5e
	inc (hl)			;5b61
	ret			;5b62
espera_40:		; 0xCB59 = 0x40
	ld a,040h		;5b63
	ld hl,0cb59h		;5b65
	ld (hl),a			;5b68
	ret			;5b69
L_5B6A:
	ld hl,0cb59h		;5b6a
	dec (hl)			;5b6d
	ret			;5b6e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5b6f..0x5b75  (6 bytes)
DATA_5B6F:
	defb 03ah,047h,0c0h,0a7h,0c8h,0c9h	; 5b6f

; ======================================================================
; CODIGO 0x5b75..0x5b7d  (8 bytes)
; ======================================================================


L_5B75:
	jr $-28		;5b75
L_5B77:
	ld a,(0cb62h)		;5b77
	call 0807eh		;5b7a   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5b7d..0x5b87  (10 bytes)
DATA_5B7D:
	defb 087h,05bh,08dh,05bh,09ah,05bh,0a0h,05bh,0a5h,05bh	; 5b7d  .[.[.[.[.[

; ======================================================================
; CODIGO 0x5b87..0x5bab  (36 bytes)
; ======================================================================


L_5B87:
	call L_5B6A		;5b87
	ret nz			;5b8a
	jr $+36		;5b8b
L_5B8D:
	call L_5D4F		;5b8d   ; el dibujo 13
	call L_5E6F		;5b90   ; los textos
	ld a,00ah		;5b93   ; cursor 10
	ld (0cb57h),a		;5b95
	jr $+23		;5b98
L_5B9A:
	call L_5D08		;5b9a
	ret nc			;5b9d
	jr $+17		;5b9e
L_5BA0:
	call L_5D6E		;5ba0
	jr $+12		;5ba3
L_5BA5:
	ld a,(0cb85h)		;5ba5
	dec a			;5ba8
	jr $+11		;5ba9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5bab..0x5baf  (4 bytes)
DATA_5BAB:
	defb 028h,007h,018h,00bh	; 5bab

; ======================================================================
; CODIGO 0x5baf..0x5bba  (11 bytes)
; ======================================================================


L_5BAF:
	ld hl,0cb62h		;5baf
	inc (hl)			;5bb2
	ret			;5bb3
gp_fin:		; 0xCB62 = 0 y acarreo
	xor a			;5bb4
	ld (0cb62h),a		;5bb5
	scf			;5bb8
	ret			;5bb9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5bba..0x5bbb  (1 bytes)
DATA_5BBA:
	defb 0c9h	; 5bba

; ======================================================================
; CODIGO 0x5bbb..0x5c4c  (145 bytes)
; ======================================================================


L_5BBB:
	call L_5BD1		;5bbb   ; la velocidad
	call L_5BF0		;5bbe   ; sprites limpios
	call L_5BFF		;5bc1   ; la marcha
	call opciones_iniciales		;5bc4   ; los testigos a 0
	call L_5C0A		;5bc7   ; el punto en el plano
	call cuenta_a_0		;5bca   ; el indicador de 0xC41B
	call L_60D3		;5bcd   ; la vuelta
	ret			;5bd0
L_5BD1:
	ld a,(0c40ah)		;5bd1
	ld hl,0659bh		;5bd4
	call 0806bh		;5bd7   ; -> carg1 palabra_tabla
	ld b,006h		;5bda
L_5BDC:
	call lee_color		;5bdc   ; un color
	push bc			;5bdf
	push hl			;5be0
	call 0814ah		;5be1   ; -> carg1 pon_color
	pop hl			;5be4
	pop bc			;5be5
	djnz L_5BDC		;5be6   ; los 6
	ret			;5be8
lee_color:		; A, E, D de la lista
	ld a,(hl)			;5be9   ; el color
	inc hl			;5bea
	ld e,(hl)			;5beb   ; rojo-azul
	inc hl			;5bec
	ld d,(hl)			;5bed   ; verde
	inc hl			;5bee
	ret			;5bef
L_5BF0:
	ld hl,0c780h		;5bf0
	ld a,0e0h		;5bf3
	ld b,020h		;5bf5
L_5BF7:
	ld (hl),a			;5bf7   ; Y
	inc hl			;5bf8
	inc hl			;5bf9   ; 4 bytes
	inc hl			;5bfa
	inc hl			;5bfb
	djnz L_5BF7		;5bfc
	ret			;5bfe
L_5BFF:
	ld hl,0cb70h		;5bff
	ld b,007h		;5c02
	xor a			;5c04
opcion0:		; una
	ld (hl),a			;5c05
	inc hl			;5c06
	djnz opcion0		;5c07
	ret			;5c09
L_5C0A:
	ld hl,00000h		;5c0a
	ld (0c022h),hl		;5c0d
	ld (0cb63h),hl		;5c10
	call L_5C23		;5c13
	ld hl,00800h		;5c16
	ld (0cb55h),hl		;5c19
	ld hl,0a000h		;5c1c
	ld (0cb67h),hl		;5c1f
	ret			;5c22
L_5C23:
	ret			;5c23
cuenta_a_0:		; 0xCB69 y 0xCB80-0xCB83 a 0
	xor a			;5c24   ; 0
	ld (0cb69h),a		;5c25   ; la opcion 0
	ld hl,0cb80h		;5c28   ; el reloj a 0
	ld (hl),a			;5c2b   ; b0
	inc l			;5c2c
	ld (hl),a			;5c2d   ; b1
	inc l			;5c2e
	ld (hl),a			;5c2f   ; b2
	inc l			;5c30
	ld (hl),a			;5c31   ; b3
	inc l			;5c32
	ret			;5c33
L_5C34:
	ld a,080h		;5c34   ; el coche al centro
	ld (0c404h),a		;5c36
	ld hl,00fa0h		;5c39
	ld (0c11ah),hl		;5c3c
	ld a,004h		;5c3f
	ld (0c11eh),a		;5c41
	xor a			;5c44   ; 0xC410 = 0
	ld (0c410h),a		;5c45
	ld (0ca0bh),a		;5c48   ; 0xCA0B = 0
	ret			;5c4b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5c4c..0x5c64  (24 bytes)
DATA_5C4C:
	defb 008h,0a0h,010h,0a0h,018h,0a0h,020h,0a0h,028h,0a0h,030h,0a0h,038h,0a0h,040h,0a0h	; 5c4c  ...... .(.0.8.@.
	defb 038h,0d0h,038h,0e8h,008h,0a0h,010h,0a0h	; 5c5c  8.8.....

; ======================================================================
; CODIGO 0x5c64..0x5edd  (633 bytes)
; ======================================================================


boxes_menu_cuadro:		; el cursor, sus dibujos y la tecla pulsada; Z si nada
	call L_5C77		;5c64   ; el cursor
	call L_5EC2		;5c67   ; las opciones
	call tecla		;5c6a   ; la tecla
	ret z			;5c6d   ; nada
	call L_5C8E		;5c6e   ; la accion
	ex af,af'			;5c71
	call menu_neum		;5c72   ; el submenu
	ex af,af'			;5c75
	ret			;5c76
L_5C77:
	ld a,(0cb57h)		;5c77   ; la opcion
	ld hl,05c4ch		;5c7a   ; la tabla de posiciones
	call 0806bh		;5c7d   ; -> carg1 palabra_tabla
	ld (0c780h),hl		;5c80   ; Y y X del cursor
	ret			;5c83
tecla:		; HL = 0xCB57, C = lo recien pulsado (0xC007), Z si nada
	ld hl,0cb57h		;5c84   ; el cursor
	ld a,(0c007h)		;5c87   ; lo recien pulsado
	ld c,a			;5c8a
	and 01fh		;5c8b   ; Z si nada
	ret			;5c8d
L_5C8E:
	ld a,(0cb5ah)		;5c8e
	and a			;5c91
	jr nz,L_5CE3		;5c92
	ld a,c			;5c94
	and 003h		;5c95
	jr nz,L_5CAC		;5c97
	ld a,c			;5c99
	call L_5CC6		;5c9a
	ret c			;5c9d
	ld a,(hl)			;5c9e
	ld b,a			;5c9f
	ld hl,0cb70h		;5ca0
	call 08074h		;5ca3   ; -> carg1 suma_hl
	ld a,(hl)			;5ca6
	xor 002h		;5ca7
	ld (hl),a			;5ca9
	ld c,a			;5caa
	ret			;5cab
L_5CAC:
	ld b,(hl)			;5cac
	dec b			;5cad
	and 001h		;5cae
	jr nz,menu_pon		;5cb0
	inc b			;5cb2
	inc b			;5cb3
menu_pon:		; 0xCB57
	call vuelta8		;5cb4
	ld (hl),a			;5cb7
	or a			;5cb8
	ret			;5cb9
vuelta8:		; A entre 0 y 7
	ld a,b			;5cba
	ld b,008h		;5cbb   ; 8 opciones
	bit 7,a		;5cbd   ; negativo?
	jr z,L_5CC2		;5cbf
	add a,b			;5cc1   ; + 8
L_5CC2:
	cp b			;5cc2
	ret c			;5cc3
	sub b			;5cc4
	ret			;5cc5
L_5CC6:
	ld a,(hl)			;5cc6
	cp 007h		;5cc7
	jr nz,L_5CCF		;5cc9
	xor a			;5ccb
	ld (0cb57h),a		;5ccc
L_5CCF:
	ccf			;5ccf
	ret			;5cd0
menu_neum:		; en la opcion 6 marcada, el submenu del neumatico (0xCB5A, cursor 8)
	ld a,b			;5cd1   ; la opcion 6?
	cp 006h		;5cd2
	ret nz			;5cd4
	ld a,c			;5cd5   ; marcada?
	bit 1,a		;5cd6
	ret z			;5cd8
	ld (0cb5ah),a		;5cd9   ; al submenu
	ld a,008h		;5cdc   ; cursor 8
	ld (0cb57h),a		;5cde
	or a			;5ce1
	ret			;5ce2
L_5CE3:
	ld a,c			;5ce3
	and 00ch		;5ce4
	jr nz,L_5CFE		;5ce6
	ld b,000h		;5ce8
	ld a,(hl)			;5cea
	cp 008h		;5ceb
	jr z,neum_elige		;5ced
	inc b			;5cef
neum_elige:		; 0xCB7F = B
	ld a,b			;5cf0
	ld (0cb7fh),a		;5cf1   ; 0xCB7F
	ld a,006h		;5cf4
	ld (0cb57h),a		;5cf6
	xor a			;5cf9
	ld (0cb5ah),a		;5cfa
	ret			;5cfd
L_5CFE:
	ld b,008h		;5cfe
	and 008h		;5d00
	jr z,L_5D06		;5d02
	ld b,009h		;5d04
L_5D06:
	ld (hl),b			;5d06
	ret			;5d07
L_5D08:
	call L_5C77		;5d08
	call L_5F24		;5d0b
	ld hl,0cb57h		;5d0e
	ld a,(0c007h)		;5d11
	ld c,a			;5d14
	and 01fh		;5d15
	jr z,L_5D2B		;5d17
	ld a,c			;5d19
	and 003h		;5d1a
	jr nz,L_5D27		;5d1c
	ld a,(hl)			;5d1e
	and 003h		;5d1f
	inc a			;5d21
	ld (0cb85h),a		;5d22
	scf			;5d25
	ret			;5d26
L_5D27:
	ld a,(hl)			;5d27
	xor 001h		;5d28
	ld (hl),a			;5d2a
L_5D2B:
	xor a			;5d2b
	ret			;5d2c
L_5D2D:
	ld a,000h		;5d2d
	call L_5F6D		;5d2f
	ret			;5d32
dibujos_1_2:		; los 1 y 2
	ld a,001h		;5d33   ; el 1
	call L_5F6D		;5d35
	ld a,002h		;5d38   ; el 2
	call L_5F6D		;5d3a
	ret			;5d3d
dibujos_7_8:		; los 7 y 8
	ld a,007h		;5d3e   ; el 7
	call L_5F6D		;5d40
	ld a,008h		;5d43   ; el 8
	call L_5F6D		;5d45
	ret			;5d48
L_5D49:
	ld a,00bh		;5d49
	call L_5F6D		;5d4b
	ret			;5d4e
L_5D4F:
	ld a,00dh		;5d4f
	call L_5F6D		;5d51
	ret			;5d54
dibujos_9_10:		; sprites limpios, los 9 y 10 y 0xCB54 = 0
	call L_5BF0		;5d55
	ld a,009h		;5d58   ; el 9
	call L_5F6D		;5d5a
	ld a,00ah		;5d5d   ; el 10
	call L_5F6D		;5d5f
	ld hl,0cb54h		;5d62   ; paso 0
	xor a			;5d65
	ld (hl),a			;5d66
	ret			;5d67
L_5D68:
	ld a,00ch		;5d68
	call L_5F6D		;5d6a
	ret			;5d6d
L_5D6E:
	ld a,00eh		;5d6e
	call L_5F6D		;5d70
	ret			;5d73
L_5D74:
	ld b,003h		;5d74   ; 3
	ld hl,04040h		;5d76
L_5D79:
	push bc			;5d79
	push hl			;5d7a
	ld de,00040h		;5d7b   ; a 64 de alto...
	ex de,hl			;5d7e   ; ...origen y destino
	ld bc,04040h		;5d7f   ; 64 x 64
	ld a,000h		;5d82   ; pagina 0
	call 082ceh		;5d84   ; -> carg1 copia
	pop hl			;5d87   ; la siguiente
	pop bc			;5d88
	ld de,04000h		;5d89   ; 64 a la derecha
	add hl,de			;5d8c
	djnz L_5D79		;5d8d   ; las 3
	ret			;5d8f
entra_boxes:		; el coche entra en boxes: el fondo se desplaza (0xCB63) y frena al llegar (paso 5 de 0xCB54); acarreo al pararse
	call L_60E6		;5d90   ; los sprites
	call cb67		;5d93   ; 0xCB67
	ld a,(0cb54h)		;5d96   ; el paso
	ld b,a			;5d99
	cp 005h		;5d9a   ; 5: frenando
	jr z,frena_boxes		;5d9c
	call avanza_boxes		;5d9e   ; avanza
	jr nz,desplaza_boxes		;5da1
	or a			;5da3
	ret			;5da4
cb67:		; 0xCB67 (si no es 0) + 0x80 y a 0xCB65
	ld de,00080h		;5da5
	ld hl,(0cb67h)		;5da8   ; 0xCB67
	ld a,h			;5dab
	and a			;5dac
	ret z			;5dad   ; 0: nada
	add hl,de			;5dae   ; + 0x80
	ld (0cb67h),hl		;5daf
	ld (0cb65h),hl		;5db2
	ret			;5db5
avanza_boxes:		; 0xCB63 += 0xCB55; al pasar de 256, el paso (0xCB54) + 1; B = el paso
	ld de,(0cb55h)		;5db6   ; el paso
	ld hl,(0cb63h)		;5dba   ; + lo avanzado
	add hl,de			;5dbd
	ld (0cb63h),hl		;5dbe
	ld a,h			;5dc1   ; la parte alta
	ld hl,0cb54h		;5dc2
	jr c,L_5DCA		;5dc5
	and a			;5dc7
	jr nz,L_5DCB		;5dc8
L_5DCA:
	inc (hl)			;5dca
L_5DCB:
	ld b,(hl)			;5dcb
	ret			;5dcc
desplaza_boxes:		; el desplazamiento horizontal de arriba (0xC023) = - 0xCB63 / 256
	ld hl,(0cb63h)		;5dcd   ; lo avanzado
	ld a,h			;5dd0
	neg		;5dd1   ; en negativo
	ld (0c023h),a		;5dd3   ; el desplazamiento de arriba
	or a			;5dd6
	ret			;5dd7
frena_boxes:		; frena (las revoluciones bajan de marcha), el paso 0xCB55 baja 16 hasta 0x100; al pararse, revoluciones 0 y acarreo
	call L_5DFD		;5dd8   ; freno
	ld de,0fff0h		;5ddb   ; - 16
	ld hl,(0cb55h)		;5dde
	add hl,de			;5de1
	ld a,h			;5de2
	and a			;5de3
	jr nz,L_5DE9		;5de4
	ld hl,00100h		;5de6   ; 0x100 como poco
L_5DE9:
	ld (0cb55h),hl		;5de9
	ld de,(0cb63h)		;5dec
	add hl,de			;5df0
	ld (0cb63h),hl		;5df1
	ld b,h			;5df4
	call desplaza_boxes		;5df5
	ld a,b			;5df8
	and a			;5df9
	ret nz			;5dfa
	scf			;5dfb
	ret			;5dfc
L_5DFD:
	call frena_ya		;5dfd   ; el freno
	ld hl,(0c11ah)		;5e00
	ld de,01388h		;5e03   ; 0x1388
	call 01373h		;5e06   ; -> demo1a compara
	ret nc			;5e09
	ld a,002h		;5e0a   ; baja una marcha
	ld hl,0c11eh		;5e0c
	call L_5733		;5e0f
	call aguja_suave		;5e12
	ret			;5e15
L_5E16:
	call L_60E6		;5e16
	call L_5E2E		;5e19
	call desplaza_boxes		;5e1c
	ld a,(0c003h)		;5e1f
	and 0ffh		;5e22
	ret nz			;5e24
	ld hl,0cb59h		;5e25
	inc (hl)			;5e28
	ld a,(hl)			;5e29
	cp 002h		;5e2a
	ccf			;5e2c
	ret			;5e2d
L_5E2E:
	ld hl,(0c11ah)		;5e2e
	ld (0c037h),hl		;5e31
	call curva_tramo		;5e34
	call L_56FE		;5e37
	call L_57F7		;5e3a
	call freno		;5e3d
	call L_50A3		;5e40
	call L_5113		;5e43
	call velocidad_j		;5e46
	call aguja_suave		;5e49
	ld de,00010h		;5e4c
	ld hl,(0cb55h)		;5e4f
	add hl,de			;5e52
	ld de,00801h		;5e53
	call 01373h		;5e56   ; -> demo1a compara
	jr c,L_5E5C		;5e59
	ex de,hl			;5e5b
L_5E5C:
	ld (0cb55h),hl		;5e5c
	ld de,(0cb63h)		;5e5f
	add hl,de			;5e63
	ld (0cb63h),hl		;5e64
	ret			;5e67
L_5E68:
	ld bc,00a00h		;5e68
	call L_5E7D		;5e6b
	ret			;5e6e
L_5E6F:
	ld bc,00402h		;5e6f
	call L_5E7D		;5e72
	ret			;5e75
L_5E76:
	ld bc,00301h		;5e76
	call L_5E7D		;5e79
	ret			;5e7c
L_5E7D:
	xor a			;5e7d
	ld (0cb52h),a		;5e7e
texto_sig:		; uno: en blanco y con 0xCA10 = 2
	push bc			;5e81   ; la cuenta
	call L_5E9C		;5e82   ; el texto
	push hl			;5e85
	call L_5EB1		;5e86   ; su posicion
	pop hl			;5e89
	ld c,000h		;5e8a   ; sin sumar nada
	ld a,002h		;5e8c   ; fuente 2
	ld (0ca10h),a		;5e8e
	call texto_b		;5e91   ; se escribe
	ld hl,0cb52h		;5e94   ; el siguiente
	inc (hl)			;5e97
	pop bc			;5e98
	djnz texto_sig		;5e99
	ret			;5e9b
L_5E9C:
	ld a,c			;5e9c
	ld hl,061d6h		;5e9d
	call 0806bh		;5ea0   ; -> carg1 palabra_tabla
	ld a,(0cb52h)		;5ea3
	call 08074h		;5ea6   ; -> carg1 suma_hl
	ld a,(hl)			;5ea9
	ld hl,061dch		;5eaa
	call 0806bh		;5ead   ; -> carg1 palabra_tabla
	ret			;5eb0
L_5EB1:
	ld a,c			;5eb1
	ld hl,061d0h		;5eb2   ; la tabla de posiciones
	call 0806bh		;5eb5   ; -> carg1 palabra_tabla
	ex de,hl			;5eb8
	ld a,(0cb52h)		;5eb9   ; el texto n...
	add a,a			;5ebc   ; ...x 8 lineas
	add a,a			;5ebd
	add a,a			;5ebe
	add a,e			;5ebf
	ld e,a			;5ec0
	ret			;5ec1
L_5EC2:
	call neum_tipo		;5ec2
	xor a			;5ec5
	ld (0cb53h),a		;5ec6
menu_opcion:		; una
	call L_5EF0		;5ec9   ; su color
	call L_5F1A		;5ecc   ; su texto
	call L_62EB		;5ecf   ; se escribe
	ld hl,0cb53h		;5ed2   ; la siguiente
	inc (hl)			;5ed5
	ld a,(hl)			;5ed6
	cp 00ah		;5ed7   ; las 10
	call nz,menu_opcion		;5ed9
	ret			;5edc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5edd..0x5ef0  (19 bytes)
DATA_5EDD:
	defb 03ah,078h,0cbh,021h,0cch,062h,0cdh,0ebh,062h,03ah,079h,0cbh,021h,0d0h,062h,0cdh	; 5edd  :x.!.b..b:y.!.b.
	defb 0ebh,062h,0c9h	; 5eed

; ======================================================================
; CODIGO 0x5ef0..0x5f53  (99 bytes)
; ======================================================================


L_5EF0:
	ld a,(0cb53h)		;5ef0
	ld hl,0cb70h		;5ef3   ; su estado
	call 08074h		;5ef6   ; -> carg1 suma_hl
	ld a,(hl)			;5ef9
	ld c,080h		;5efa   ; 0: 0x80
	and a			;5efc
	jr z,L_5F06		;5efd
	ld c,0a0h		;5eff   ; 1: 0xA0
	dec a			;5f01
	jr z,L_5F06		;5f02
	ld c,0c0h		;5f04   ; 2: 0xC0
L_5F06:
	ret			;5f06
neum_tipo:		; 0xCB78/0xCB79 = (0, 2) o (2, 0) segun el neumatico elegido (0xCB7F)
	ld a,(0cb7fh)		;5f07
	ld bc,00002h		;5f0a
	and a			;5f0d
	jr nz,L_5F13		;5f0e
	ld bc,00200h		;5f10
L_5F13:
	ld hl,0cb78h		;5f13
	ld (hl),b			;5f16
	inc hl			;5f17
	ld (hl),c			;5f18
	ret			;5f19
L_5F1A:
	ld hl,0626eh		;5f1a
L_5F1D:
	ld a,(0cb53h)		;5f1d
	call 0806bh		;5f20   ; -> carg1 palabra_tabla
	ret			;5f23
L_5F24:
	xor a			;5f24
	ld (0cb53h),a		;5f25
texto_dos:		; uno
	ld c,080h		;5f28   ; color 0x80
	ld hl,062d4h		;5f2a   ; los dos textos
	call L_5F1D		;5f2d
	call L_62EB		;5f30   ; se escribe
	ld hl,0cb53h		;5f33
	inc (hl)			;5f36
	ld a,(hl)			;5f37
	cp 002h		;5f38   ; los 2
	call nz,texto_dos		;5f3a
	ret			;5f3d
L_5F3E:
	sub 080h		;5f3e   ; el codigo - 0x80
	ld hl,05f53h		;5f40   ; la tabla de rutinas
	call 0806bh		;5f43   ; -> carg1 palabra_tabla
	call L_5F52		;5f46   ; a su rutina
	ld hl,0cb5ch		;5f49   ; el paso siguiente del guion
	ld a,(hl)			;5f4c
	inc (hl)			;5f4d
	ld b,a			;5f4e
	jp L_5FD2		;5f4f
L_5F52:
	jp (hl)			;5f52

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5f53..0x5f6d  (26 bytes)
DATA_5F53:
	defb 057h,05fh,062h,05fh,03eh,005h,0cdh,06dh,05fh,03eh,006h,0cdh,06dh,05fh,0c9h,03eh	; 5f53  W_b_>..m_>..m_.>
	defb 003h,0cdh,06dh,05fh,03eh,004h,0cdh,06dh,05fh,0c9h	; 5f63  ..m_>..m_.

; ======================================================================
; CODIGO 0x5f6d..0x610d  (416 bytes)
; ======================================================================


L_5F6D:
	call dibujo_entrada		;5f6d
	call dibujo_lee		;5f70
	call 082ceh		;5f73   ; -> carg1 copia
	ret			;5f76
dibujo_entrada:		; HL = 0x6523 + n x 8
	ld l,a			;5f77
	ld h,000h		;5f78
	add hl,hl			;5f7a   ; x 8
	add hl,hl			;5f7b
	add hl,hl			;5f7c
	ex de,hl			;5f7d
	ld hl,06523h		;5f7e   ; + la tabla
	add hl,de			;5f81
	ret			;5f82
dibujo_lee:		; A = paginas, C, B, E, D, H, L de la entrada
	ld a,(hl)			;5f83   ; A = paginas
	inc hl			;5f84
	inc hl			;5f85
	ld c,(hl)			;5f86   ; C, B: alto y ancho
	inc hl			;5f87
	ld b,(hl)			;5f88   ; B = ancho
	inc hl			;5f89
	ld e,(hl)			;5f8a   ; E, D: destino
	inc hl			;5f8b
	ld d,(hl)			;5f8c   ; D
	inc hl			;5f8d
	ex af,af'			;5f8e
	ld a,(hl)			;5f8f   ; L, H: origen
	inc hl			;5f90
	ld h,(hl)			;5f91   ; H
	ld l,a			;5f92   ; L
	ex af,af'			;5f93
	ret			;5f94
L_5F95:
	ld hl,0cb85h		;5f95
	ld de,01010h		;5f98
	ld b,006h		;5f9b
tiempo_cifra:		; una
	ld a,002h		;5f9d   ; fuente 2
	ld (0ca10h),a		;5f9f
	ld a,(hl)			;5fa2   ; la cifra
	add a,040h		;5fa3   ; + 0x40
	call L_6307		;5fa5
	ld c,008h		;5fa8   ; 8 a la derecha...
	ld a,b			;5faa
	bit 0,a		;5fab
	jr z,tiempo_sig		;5fad
	ld c,010h		;5faf   ; ...o 16
tiempo_sig:		; la siguiente posicion
	ld a,d			;5fb1
	add a,c			;5fb2
	ld d,a			;5fb3
	dec hl			;5fb4   ; la anterior
	djnz tiempo_cifra		;5fb5
	ret			;5fb7
anima_mecanicos:		; la animacion de los mecanicos: cuando se acaba la espera (0xCB5B), los sprites a 0 y el paso siguiente del guion; al final del guion, acarreo
	call espera_cb5b		;5fb8   ; la espera
	ret nz			;5fbb
	call sprites_cero		;5fbc   ; los sprites
	call guion_sig		;5fbf   ; el paso siguiente
	ret c			;5fc2
	jr lista_dibujos		;5fc3
espera_cb5b:		; 0xCB5B - 1; NZ si aun no habia llegado a 0
	ld hl,0cb5bh		;5fc5
	ld a,(hl)			;5fc8
	dec (hl)			;5fc9
	and a			;5fca
	ret			;5fcb
guion_sig:		; el paso 0xCB5C (+ 1) del guion 0x65B9[0xCB69]: su espera y su lista de dibujos (0x666C[n]); 0xFF fin (acarreo); 0x80 o mas, un codigo
	ld hl,0cb5ch		;5fcc   ; el paso
	ld a,(hl)			;5fcf
	ld b,a			;5fd0
	inc (hl)			;5fd1
L_5FD2:
	call L_5FF4		;5fd2   ; el guion
	ld a,b			;5fd5   ; 2 bytes por paso
	ld l,a			;5fd6
	ld h,000h		;5fd7
	add hl,hl			;5fd9
	add hl,de			;5fda
	ld a,(hl)			;5fdb
	inc a			;5fdc   ; 0xFF: fin
	jr z,L_5FF2		;5fdd
	dec a			;5fdf
	ld (0cb5bh),a		;5fe0   ; la espera
	inc hl			;5fe3
	ld a,(hl)			;5fe4   ; el dibujo
	cp 080h		;5fe5   ; un codigo?
	jp nc,L_5F3E		;5fe7
	ld hl,0666ch		;5fea   ; la lista del dibujo
	call 0806bh		;5fed   ; -> carg1 palabra_tabla
	or a			;5ff0
	ret			;5ff1
L_5FF2:
	scf			;5ff2
	ret			;5ff3
L_5FF4:
	ld a,(0cb69h)		;5ff4
	ld hl,065b9h		;5ff7
	call 0806bh		;5ffa   ; -> carg1 palabra_tabla
	ex de,hl			;5ffd
	ret			;5ffe
lista_dibujos:		; la lista: (figura, x, y)... hasta 0xFF: cada figura en su sitio
	ld a,(hl)			;5fff   ; 0xFF: fin
	inc a			;6000
	jr z,L_6017		;6001
	dec a			;6003
	inc hl			;6004
	ld c,(hl)			;6005   ; x
	inc hl			;6006
	ld b,(hl)			;6007   ; y
	ld (0cb5dh),a		;6008   ; la figura
	ld (0cb5eh),bc		;600b   ; la posicion
	inc hl			;600f
	push hl			;6010
	call L_601C		;6011   ; la figura
	pop hl			;6014
	jr lista_dibujos		;6015
L_6017:
	xor a			;6017
	ld (0cb61h),a		;6018
	ret			;601b
L_601C:
	call L_6039		;601c   ; la paleta
	call L_607D		;601f   ; los rellenos
	call L_60A7		;6022   ; los dibujos de 864
	ret			;6025
sprites_cero:		; los 32 sprites con Y = 0xE0 y el patron n x 4
	ld hl,0c780h		;6026   ; la tabla
	xor a			;6029
	ld b,020h		;602a   ; 32
	ld c,0e0h		;602c   ; Y = 0xE0
sprite_cero:		; uno
	ld (hl),c			;602e   ; Y
	inc hl			;602f
	inc hl			;6030
	ld (hl),a			;6031   ; el patron
	inc hl			;6032
	inc hl			;6033
	add a,004h		;6034   ; el siguiente
	djnz sprite_cero		;6036
	ret			;6038
L_6039:
	call L_6040		;6039
	call L_6060		;603c
	ret			;603f
L_6040:
	ld hl,0671ah		;6040   ; la tabla
	ld a,(0cb5dh)		;6043   ; la figura
	call 0806bh		;6046   ; -> carg1 palabra_tabla
	ld a,(hl)			;6049   ; cuantos sprites
	inc hl			;604a
	push hl			;604b
	ld hl,0cb60h		;604c   ; 0xCB60
	ld (hl),a			;604f
	inc hl			;6050
	ld b,(hl)			;6051   ; los usados
	add a,b			;6052
	ld (hl),a			;6053   ; + estos
	ld a,b			;6054
	ld l,a			;6055
	ld h,000h		;6056
	add hl,hl			;6058   ; x 4 bytes
	add hl,hl			;6059
	ld de,0c780h		;605a   ; + la tabla
	add hl,de			;605d
	pop de			;605e
	ret			;605f
L_6060:
	ld a,(0cb60h)		;6060
	ld b,a			;6063
figura_sprite:		; uno
	ld a,(de)			;6064   ; dy
	ld c,a			;6065
	ld a,(0cb5eh)		;6066   ; + y
	add a,c			;6069
	ld (hl),a			;606a   ; Y
	inc hl			;606b
	inc de			;606c
	ld a,(de)			;606d   ; dx
	ld c,a			;606e
	ld a,(0cb5fh)		;606f   ; + x
	add a,c			;6072
	ld (hl),a			;6073   ; X
	inc hl			;6074
	inc hl			;6075
	ld a,(de)			;6076   ; el patron
	ld (hl),a			;6077   ; en su sitio
	inc hl			;6078
	inc de			;6079
	djnz figura_sprite		;607a   ; los n
	ret			;607c
L_607D:
	call L_6084		;607d
	call 01133h		;6080   ; -> demo1a L_1133
	ret			;6083
L_6084:
	ld hl,0673ah		;6084   ; la tabla
	ld a,(0cb5dh)		;6087   ; la figura
	call 0806bh		;608a   ; -> carg1 palabra_tabla
	push hl			;608d
	ld hl,0cb61h		;608e   ; las filas usadas...
	ld a,(hl)			;6091
	dec hl			;6092
	sub (hl)			;6093   ; ...menos
	ld b,a			;6094
	rrca			;6095   ; x 64
	rrca			;6096
	and 0c0h		;6097
	ld h,a			;6099
	ld a,b			;609a
	rrca			;609b   ; / 4
	rrca			;609c
	and 003h		;609d
	ld l,a			;609f
	ld de,000f0h		;60a0   ; + 0xF0
	add hl,de			;60a3   ; DE = la fila
	ex de,hl			;60a4
	pop hl			;60a5
	ret			;60a6
L_60A7:
	call L_60AE		;60a7
	call 0118eh		;60aa   ; -> demo1a L_118E
	ret			;60ad
L_60AE:
	ld hl,0675ah		;60ae   ; la tabla
	ld a,(0cb5dh)		;60b1   ; la figura
	call 0806bh		;60b4   ; -> carg1 palabra_tabla
	push hl			;60b7
	ld hl,0cb61h		;60b8   ; las filas usadas...
	ld a,(hl)			;60bb
	dec hl			;60bc
	sub (hl)			;60bd   ; ...menos las de la figura
	ld b,a			;60be
	rrca			;60bf   ; x 32: la parte alta
	rrca			;60c0
	rrca			;60c1
	and 0e0h		;60c2
	ld h,a			;60c4
	ld a,b			;60c5
	rrca			;60c6   ; / 8: la baja
	rrca			;60c7
	rrca			;60c8
	and 007h		;60c9
	ld l,a			;60cb
	ld de,000e8h		;60cc   ; + 0xE8
	add hl,de			;60cf   ; DE = la fila
	ex de,hl			;60d0
	pop hl			;60d1
	ret			;60d2
L_60D3:
	ld hl,067fah		;60d3
	ld de,000f0h		;60d6
	call 01133h		;60d9   ; -> demo1a L_1133
	ld hl,06801h		;60dc
	ld de,000e8h		;60df
	call 0118eh		;60e2   ; -> demo1a L_118E
	ret			;60e5
L_60E6:
	call 0145dh		;60e6   ; -> demo1a L_145D
	ld a,(0c023h)		;60e9
	bit 2,a		;60ec
	ret z			;60ee
	ld hl,0610dh		;60ef
coche_boxes3:		; los 8 sprites
	ld de,0c780h		;60f2
	ld bc,00020h		;60f5
	ldir		;60f8
	ld a,(0cb68h)		;60fa   ; 0xCB68
	ld c,a			;60fd
	ld b,008h		;60fe   ; 8
	ld hl,0c781h		;6100
coche_boxes_y:		; Y - 0xCB68
	ld a,(hl)			;6103   ; Y
	sub c			;6104   ; - 0xCB68
	ld (hl),a			;6105
	ld de,00004h		;6106   ; 4 bytes por sprite
	add hl,de			;6109
	djnz coche_boxes_y		;610a
	ret			;610c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x610d..0x612d  (32 bytes)
DATA_610D:
	defb 048h,060h,000h,000h,048h,060h,004h,000h,056h,065h,000h,000h,056h,065h,004h,000h	; 610d  H`..H`..Ve..Ve..
	defb 048h,090h,008h,000h,048h,090h,00ch,000h,060h,090h,010h,000h,060h,090h,014h,000h	; 611d  H...H...`...`...

; ======================================================================
; CODIGO 0x612d..0x6157  (42 bytes)
; ======================================================================


L_612D:
	call L_6137		;612d
	call L_6140		;6130   ; el paisaje
	call boxes_sprite0		;6133
	ret			;6136
L_6137:
	ld de,0615bh		;6137
	ld hl,0f800h		;613a
	jp 08cbfh		;613d   ; -> carg1 rle_vram0
L_6140:
	ld a,004h		;6140
	ld bc,00010h		;6142
	ld hl,0f400h		;6145
	jp 08bf1h		;6148   ; -> carg1 rellena_vram
boxes_sprite0:		; 4 bytes de 0x6157 a 0xC780
	ld hl,06157h		;614b
	ld de,0c780h		;614e
	ld bc,00004h		;6151
	ldir		;6154
	ret			;6156

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6157..0x6167  (16 bytes)
DATA_6157:
	defb 0e0h,000h,000h,000h,088h,0c0h,0f0h,0fch,0feh,0feh,0fch,0f0h,0c0h,018h,000h,000h	; 6157  ................

; ======================================================================
; CODIGO 0x6167..0x6188  (33 bytes)
; ======================================================================


L_6167:
	ld hl,0cb70h		;6167
	ld a,(0cb69h)		;616a
	cp 008h		;616d
	jr nc,$+49		;616f
	ld b,a			;6171
	ld e,a			;6172
	ld d,000h		;6173
	add hl,de			;6175
	ld a,(hl)			;6176
	bit 1,a		;6177
	jr z,$+29		;6179
	call L_5F95		;617b
	call L_64FF		;617e
	ld a,(0cb62h)		;6181
	ld c,a			;6184
	call 0807eh		;6185   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6188..0x6196  (14 bytes)
DATA_6188:
	defb 0a2h,061h,0a7h,061h,0a9h,061h,0afh,061h,0b1h,061h,0b3h,061h,0b3h,061h	; 6188  .a.a.a.a.a.a.a

; ======================================================================
; CODIGO 0x6196..0x61d0  (58 bytes)
; ======================================================================


arreglo_fin:		; la siguiente opcion y acarreo
	ld a,b			;6196   ; la siguiente
	inc a			;6197
	ld (0cb69h),a		;6198
	xor a			;619b
	ld (0cb62h),a		;619c   ; paso 0
	scf			;619f   ; acarreo
L_61A0:
	ccf			;61a0
	ret			;61a1
L_61A2:
	call guion_borra		;61a2
	jr arr_sig		;61a5
L_61A7:
	jr arr_sig		;61a7
L_61A9:
	call anima_mecanicos		;61a9
	ret nc			;61ac
	jr arr_sig		;61ad
L_61AF:
	jr arr_sig		;61af
L_61B1:
	jr arr_opcion		;61b1
arr_sig:		; 0xCB62 + 1
	ld hl,0cb62h		;61b3
	inc (hl)			;61b6
	or a			;61b7
	ret			;61b8
arr_opcion:		; 0xCB69 + 1 y paso 0
	ld hl,0cb69h		;61b9
	inc (hl)			;61bc
	xor a			;61bd
	ld (0cb62h),a		;61be
	ret			;61c1
guion_borra:		; 0xCB5B-0xCB61 a 0
	ld hl,0cb5bh		;61c2   ; desde 0xCB5B
	ld de,0cb5ch		;61c5
	ld bc,00006h		;61c8   ; 7 bytes
	xor a			;61cb
	ld (hl),a			;61cc
	ldir		;61cd
	ret			;61cf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x61d0..0x62eb  (283 bytes)
DATA_61D0:
	defb 000h,098h,008h,008h,000h,098h,0eeh,061h,0f8h,061h,0fbh,061h,0ffh,061h,00dh,062h	; 61d0  .......a.a.a.a.b
	defb 01bh,062h,029h,062h,034h,062h,03fh,062h,04ah,062h,056h,062h,062h,062h,000h,001h	; 61e0  .b)b4b?bJbVbbb..
	defb 001h,001h,001h,001h,001h,001h,001h,002h,003h,004h,005h,006h,007h,007h,008h,060h	; 61f0  ...............`
	defb 064h,064h,064h,064h,064h,064h,064h,064h,064h,064h,064h,061h,0ffh,066h,068h,068h	; 6200  ddddddddddda.fhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,065h,0ffh,062h,067h,067h,067h,067h	; 6210  hhhhhhhhhe.bgggg
	defb 067h,067h,067h,067h,067h,067h,067h,063h,0ffh,060h,064h,064h,064h,064h,064h,064h	; 6220  gggggggc.`dddddd
	defb 064h,064h,061h,0ffh,066h,068h,068h,069h,068h,068h,069h,068h,068h,065h,0ffh,062h	; 6230  dda.fhhihhihhe.b
	defb 067h,067h,067h,067h,067h,067h,067h,067h,063h,0ffh,060h,064h,064h,064h,064h,064h	; 6240  ggggggggc.`ddddd
	defb 064h,064h,064h,064h,061h,0ffh,066h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 6250  dddda.fhhhhhhhhh
	defb 065h,0ffh,062h,067h,067h,067h,067h,067h,067h,067h,067h,067h,063h,0ffh,082h,062h	; 6260  e.bgggggggggc..b
	defb 08fh,062h,09bh,062h,0a3h,062h,0b0h,062h,0b9h,062h,0c0h,062h,0c7h,062h,0cch,062h	; 6270  .b.b.b.b.b.b.b.b
	defb 0d0h,062h,0a8h,008h,017h,009h,00eh,007h,01bh,006h,012h,00fh,00eh,014h,0ffh,0a8h	; 6280  .b..............
	defb 010h,017h,009h,00eh,007h,01bh,012h,005h,001h,012h,0ffh,0a8h,018h,002h,012h,005h	; 6290  ................
	defb 001h,00bh,0ffh,0a8h,020h,013h,015h,013h,010h,005h,00eh,014h,009h,00fh,00eh,0ffh	; 62a0  .... ...........
	defb 0a8h,028h,005h,00eh,007h,009h,00eh,005h,0ffh,0a8h,030h,007h,005h,001h,012h,0ffh	; 62b0  .(........0.....
	defb 0a8h,038h,014h,019h,012h,005h,0ffh,0a8h,040h,00fh,00bh,0ffh,0d8h,038h,013h,0ffh	; 62c0  .8......@....8..
	defb 0f0h,038h,012h,0ffh,0d8h,062h,0e1h,062h,0a8h,008h,012h,005h,010h,001h,012h,005h	; 62d0  .8...b.b........
	defb 0ffh,0a8h,010h,005h,00eh,004h,0ffh,07eh,032h,010h,0cah	; 62e0  .......~2..

; ======================================================================
; CODIGO 0x62eb..0x6365  (122 bytes)
; ======================================================================


L_62EB:
	ld d,(hl)			;62eb
	inc hl			;62ec
	ld e,(hl)			;62ed
	inc hl			;62ee
texto_b:		; escribe la lista HL (x, y, letras..., 0xFE otra posicion, 0xFF fin) con los caracteres + C, de la fuente que diga 0xCA10
	ld a,(hl)			;62ef   ; la letra
	inc hl			;62f0
	ld b,a			;62f1
	inc b			;62f2   ; 0xFF: fin
	jr z,L_6302		;62f3
	inc b			;62f5   ; 0xFE: otra posicion
	jr z,L_62EB		;62f6
	add a,c			;62f8   ; + C
	call L_6307		;62f9   ; la pinta
	ld a,d			;62fc   ; 8 a la derecha
	add a,008h		;62fd
	ld d,a			;62ff
	jr texto_b		;6300
L_6302:
	xor a			;6302
	ld (0ca10h),a		;6303
	ret			;6306
L_6307:
	push bc			;6307
	push hl			;6308
	push de			;6309
	call en_fuente_b		;630a   ; donde esta
	ld bc,00808h		;630d   ; 8 x 8
	ld a,001h		;6310   ; de la pagina 1 a la 0
	call 082ceh		;6312   ; -> carg1 copia
	pop de			;6315
	pop hl			;6316
	pop bc			;6317
	ret			;6318
en_fuente_b:		; H, L del caracter A: la fuente 0 (y desde 0), 1 (desde 0x40) o 2 (desde 0x80) segun 0xCA10
	ld b,a			;6319
	ld hl,00000h		;631a
	ld a,(0ca10h)		;631d   ; cual
	and a			;6320
	jr z,fuente_pos		;6321
	sub 001h		;6323
	ld hl,00040h		;6325   ; la 1
	jr z,fuente_pos		;6328
	ld hl,00080h		;632a   ; la 2
fuente_pos:		; x = (A mod 32) x 8, y = base + (A / 32) x 8
	ld a,b			;632d   ; la columna...
	add a,a			;632e   ; ...x 8...
	add a,a			;632f
	add a,a			;6330
	add a,h			;6331   ; ...+ la base
	ld h,a			;6332
	ld a,b			;6333   ; la fila...
	and 0e0h		;6334
	rrca			;6336   ; ...x 8
	rrca			;6337
	add a,l			;6338   ; + la base
	ld l,a			;6339
	ret			;633a
L_633B:
	ld a,001h		;633b
	ld (0faf6h),a		;633d
	ld c,00bh		;6340
	ld de,00020h		;6342
	call L_635D		;6345
	ld c,007h		;6348
	ld de,00028h		;634a
	call L_635D		;634d
	ld c,00eh		;6350
	ld de,00030h		;6352
	call L_635D		;6355
	xor a			;6358
	ld (0faf6h),a		;6359
	ret			;635c
L_635D:
	ld b,020h		;635d
	ld hl,06365h		;635f
	jp 083f1h		;6362   ; -> carg1 pinta_letras

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6365..0x6465  (256 bytes)
DATA_6365:
	defb 000h,000h,000h,000h,07eh,000h,000h,000h,000h,01ch,036h,063h,063h,07fh,063h,063h	; 6365  ....~.....6cc.cc
	defb 000h,07eh,063h,063h,07eh,063h,063h,07eh,000h,03eh,063h,060h,060h,060h,063h,03eh	; 6375  .~cc~cc~.>c```c>
	defb 000h,07ch,066h,063h,063h,063h,066h,07ch,000h,07fh,060h,060h,07eh,060h,060h,07fh	; 6385  .|fcccf|..``~``.
	defb 000h,07fh,060h,060h,07eh,060h,060h,060h,000h,03eh,063h,060h,067h,063h,063h,03fh	; 6395  ..``~```.>c`gcc?
	defb 000h,063h,063h,063h,07fh,063h,063h,063h,000h,03ch,018h,018h,018h,018h,018h,03ch	; 63a5  .ccc.ccc.<.....<
	defb 000h,01fh,006h,006h,006h,006h,066h,03ch,000h,063h,066h,06ch,078h,07ch,06eh,067h	; 63b5  ......f<.cflx|ng
	defb 000h,060h,060h,060h,060h,060h,060h,07fh,000h,063h,077h,07fh,07fh,06bh,063h,063h	; 63c5  .``````..cw..kcc
	defb 000h,063h,073h,07bh,07fh,06fh,067h,063h,000h,03eh,063h,063h,063h,063h,063h,03eh	; 63d5  .cs{.ogc.>ccccc>
	defb 000h,07eh,063h,063h,063h,07eh,060h,060h,000h,03eh,063h,063h,063h,06fh,066h,03dh	; 63e5  .~ccc~``.>cccof=
	defb 000h,07eh,063h,063h,062h,07ch,066h,063h,000h,03eh,063h,060h,03eh,003h,063h,03eh	; 63f5  .~ccb|fc.>c`>.c>
	defb 000h,07eh,018h,018h,018h,018h,018h,018h,000h,063h,063h,063h,063h,063h,063h,03eh	; 6405  .~.......cccccc>
	defb 000h,063h,063h,063h,063h,036h,01ch,008h,000h,063h,063h,06bh,06bh,07fh,077h,022h	; 6415  .cccc6...cckk.w"
	defb 000h,063h,076h,03ch,01ch,01eh,037h,063h,000h,066h,066h,07eh,03ch,018h,018h,018h	; 6425  .cv<..7c.ff~<...
	defb 000h,07fh,007h,00eh,01ch,038h,070h,07fh,000h,000h,000h,000h,000h,000h,000h,000h	; 6435  .....8p.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,018h,018h,000h	; 6445  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6455  ................

; ======================================================================
; CODIGO 0x6465..0x64ba  (85 bytes)
; ======================================================================


testigos_apaga:		; las opciones arregladas apagan sus testigos: las 3 primeras ponen a 0 0xC139-0xC13B (la del aleron lo recalcula), la 4 la suspension, la 5 el motor y la 6 las marchas (5); la 7, los neumaticos
	xor a			;6465   ; opcion 0
	ld c,000h		;6466
	ld (0cb58h),a		;6468
	ld hl,0c139h		;646b   ; los testigos
	ld de,0cb70h		;646e   ; las opciones
L_6471:
	ld a,(de)			;6471   ; su estado
	bit 1,a		;6472   ; marcada?
	call nz,L_64A1		;6474
	inc de			;6477   ; la siguiente
	inc hl			;6478   ; el testigo siguiente
	ld a,(0cb58h)		;6479   ; 0xCB58 + 1
	inc a			;647c
	ld (0cb58h),a		;647d
	cp 003h		;6480   ; las 3?
	jr nz,L_6471		;6482
	ld a,(de)			;6484   ; la 4
	bit 1,a		;6485   ; la 4
	call nz,L_64A3		;6487
	inc de			;648a
	inc hl			;648b   ; el testigo
	ld a,(de)			;648c   ; la 5
	bit 1,a		;648d   ; la 5
	call nz,arregla_motor		;648f
	inc de			;6492
	inc hl			;6493   ; el testigo
	ld a,(de)			;6494   ; la 6
	bit 1,a		;6495   ; la 6
	call nz,L_64B7		;6497   ; la 6: las marchas
	inc de			;649a
	ld a,(de)			;649b   ; la 7
	bit 1,a		;649c   ; la 7
	jr nz,$+29		;649e
	ret			;64a0
L_64A1:
	ld (hl),c			;64a1
	ret			;64a2
L_64A3:
	ld (hl),c			;64a3
	exx			;64a4
	ld hl,00000h		;64a5
	ld (0c131h),hl		;64a8
	exx			;64ab
	ret			;64ac
arregla_motor:		; 0xC13D = 0 y 0xC133 = 0
	ld (hl),c			;64ad
	exx			;64ae   ; en los de reserva
	ld hl,00000h		;64af
	ld (0c133h),hl		;64b2   ; 0xC133 = 0
	exx			;64b5
	ret			;64b6
L_64B7:
	ld (hl),005h		;64b7
	ret			;64b9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x64ba..0x64bb  (1 bytes)
DATA_64BA:
	defb 0c9h	; 64ba

; ======================================================================
; CODIGO 0x64bb..0x651e  (99 bytes)
; ======================================================================


L_64BB:
	xor a			;64bb   ; a 0
	ld hl,0c129h		;64bc   ; los neumaticos...
	ld de,0c12ah		;64bf
	ld bc,00007h		;64c2   ; ...8 bytes a 0
	ld (hl),a			;64c5
	ldir		;64c6
	ld hl,0c135h		;64c8   ; el desgaste a 0
	ld de,0c136h		;64cb   ; el desgaste...
	ld bc,00003h		;64ce   ; ...4 bytes a 0
	ld (hl),a			;64d1
	ldir		;64d2
	ret			;64d4
opciones_iniciales:		; el estado inicial de las opciones: la 6 (neumaticos) a 1 si alguno esta gastado; las 5 primeras + 1 si su testigo esta encendido (0xC139-0xC13D); la de las marchas + 1 si faltan
	ld hl,0c135h		;64d5   ; el desgaste de los cuatro
	ld a,(hl)			;64d8   ; el primero...
	inc hl			;64d9
	or (hl)			;64da
	inc hl			;64db
	or (hl)			;64dc
	inc hl			;64dd
	or (hl)			;64de   ; ...los cuatro
	and a			;64df
	ld a,001h		;64e0   ; 1 si hay
	jr nz,L_64E5		;64e2
	xor a			;64e4   ; 0 si no
L_64E5:
	ld (0cb76h),a		;64e5   ; 0xCB76
	ld de,0c139h		;64e8   ; los testigos
	ld hl,0cb70h		;64eb
	ld b,005h		;64ee   ; 5
opcion_ini:		; una
	ld a,(de)			;64f0
	and a			;64f1
	jr z,opcion_ini2		;64f2
	inc (hl)			;64f4
opcion_ini2:		; la siguiente
	inc hl			;64f5
	inc de			;64f6
	djnz opcion_ini		;64f7
	ld a,(de)			;64f9   ; las marchas (0xC13E)
	cp 005h		;64fa   ; menos de 5?
	ret nc			;64fc
	inc (hl)			;64fd
	ret			;64fe
L_64FF:
	ld de,0cb80h		;64ff   ; el reloj
	ld hl,0651eh		;6502   ; los topes
	ld b,006h		;6505   ; 6 cifras
tiempo_cifra2:		; una cifra + 1
	ld a,(de)			;6507
	inc a			;6508
	ld c,a			;6509
	ld a,b			;650a   ; la primera...
	cp 006h		;650b
	ld a,c			;650d
	jr nz,tope_cifra		;650e
	add a,a			;6510   ; ...cuenta doble
tope_cifra:		; si llega al tope, 0 y la siguiente
	ld c,(hl)			;6511
	cp c			;6512
	jr c,pon_cifra2		;6513   ; por debajo: ya
	ld a,000h		;6515   ; a 0
pon_cifra2:		; la cifra y, si no llego al tope, se acaba
	ld (de),a			;6517   ; la cifra
	ret c			;6518   ; sin tope: ya
	inc hl			;6519   ; la siguiente
	inc de			;651a
	djnz tiempo_cifra2		;651b
	ret			;651d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x651e..0x6808  (746 bytes)
DATA_651E:
	defb 00ah,00ah,00ah,006h,00ah,001h,000h,030h,060h,048h,050h,040h,000h,005h,000h,030h	; 651e  .......0`HP@...0
	defb 018h,040h,020h,040h,040h,005h,000h,030h,030h,040h,038h,040h,080h,001h,000h,030h	; 652e  .@ @@..00@8@...0
	defb 018h,048h,058h,040h,008h,001h,000h,030h,018h,048h,090h,040h,020h,001h,000h,030h	; 653e  .HX@...0.H.@ ..0
	defb 018h,048h,058h,040h,038h,001h,000h,030h,018h,048h,090h,040h,050h,004h,000h,040h	; 654e  .HX@8..0.H.@P..@
	defb 068h,040h,098h,000h,098h,004h,000h,010h,068h,070h,000h,040h,098h,001h,000h,040h	; 655e  h@......hp.@...@
	defb 068h,000h,098h,040h,098h,001h,000h,010h,068h,040h,098h,070h,000h,004h,000h,018h	; 656e  h..@....h@.p....
	defb 050h,040h,098h,008h,008h,001h,000h,018h,050h,008h,008h,040h,098h,004h,000h,018h	; 657e  P@......P..@....
	defb 058h,040h,098h,000h,098h,001h,000h,018h,058h,000h,098h,040h,098h,0a7h,065h,0a7h	; 658e  X@......X..@..e.
	defb 065h,0a7h,065h,0a7h,065h,0a7h,065h,0a7h,065h,001h,002h,023h,002h,004h,045h,004h	; 659e  e.e.e.e.e..#..E.
	defb 007h,077h,008h,005h,042h,009h,000h,070h,00ch,000h,040h,0c7h,065h,0e0h,065h,0f9h	; 65ae  .w..B..p..@.e.e.
	defb 065h,012h,066h,02bh,066h,044h,066h,05dh,066h,010h,006h,010h,007h,010h,006h,010h	; 65be  e.f+fDf]f.......
	defb 007h,010h,006h,010h,007h,010h,006h,010h,007h,010h,006h,010h,007h,010h,006h,010h	; 65ce  ................
	defb 007h,0ffh,010h,008h,010h,009h,010h,008h,010h,009h,010h,008h,010h,009h,010h,008h	; 65de  ................
	defb 010h,009h,010h,008h,010h,009h,010h,008h,010h,009h,0ffh,010h,00ah,010h,00bh,010h	; 65ee  ................
	defb 00ah,010h,00bh,010h,00ah,010h,00bh,010h,00ah,010h,00bh,010h,00ah,010h,00bh,010h	; 65fe  ................
	defb 00ah,010h,00bh,0ffh,010h,00ch,010h,00dh,010h,00ch,010h,00dh,010h,00ch,010h,00dh	; 660e  ................
	defb 010h,00ch,010h,00dh,010h,00ch,010h,00dh,010h,00ch,010h,00dh,0ffh,010h,00eh,010h	; 661e  ................
	defb 00fh,010h,00eh,010h,00fh,010h,00eh,010h,00fh,010h,00eh,010h,00fh,010h,00eh,010h	; 662e  ................
	defb 00fh,010h,00eh,010h,00fh,0ffh,010h,010h,010h,011h,010h,010h,010h,011h,010h,010h	; 663e  ................
	defb 010h,011h,010h,010h,010h,011h,010h,010h,010h,011h,010h,010h,010h,011h,0ffh,001h	; 664e  ................
	defb 080h,030h,001h,030h,002h,030h,003h,001h,081h,030h,004h,060h,005h,0ffh,090h,066h	; 665e  .0.0.0...0.`...f
	defb 09dh,066h,0aah,066h,0b7h,066h,0c4h,066h,0d1h,066h,0deh,066h,0e2h,066h,0e6h,066h	; 666e  .f.f.f.f.f.f.f.f
	defb 0eah,066h,0eeh,066h,0f5h,066h,0fch,066h,003h,067h,00ah,067h,00eh,067h,012h,067h	; 667e  .f.f.f.f.g.g.g.g
	defb 016h,067h,000h,050h,068h,000h,050h,09ch,006h,080h,065h,006h,080h,09dh,0ffh,001h	; 668e  .g.Ph.P...e.....
	defb 050h,068h,001h,050h,09ch,007h,080h,065h,007h,080h,09dh,0ffh,002h,050h,068h,002h	; 669e  Ph.P...e.....Ph.
	defb 050h,09ch,008h,080h,065h,008h,080h,09dh,0ffh,003h,050h,068h,003h,050h,09ch,009h	; 66ae  P...e.....Ph.P..
	defb 080h,065h,009h,080h,09dh,0ffh,004h,050h,068h,004h,050h,09ch,00ah,080h,065h,00ah	; 66be  .e.....Ph.P...e.
	defb 080h,09dh,0ffh,005h,050h,070h,005h,050h,09eh,00bh,080h,065h,00bh,080h,09dh,0ffh	; 66ce  ....Pp.P...e....
	defb 00eh,080h,084h,0ffh,00fh,080h,084h,0ffh,00eh,080h,084h,0ffh,00fh,080h,084h,0ffh	; 66de  ................
	defb 00eh,080h,098h,00eh,080h,070h,0ffh,00fh,080h,098h,00fh,080h,070h,0ffh,00eh,080h	; 66ee  .....p......p...
	defb 098h,00eh,080h,070h,0ffh,00fh,080h,098h,00fh,080h,070h,0ffh,00eh,080h,0a0h,0ffh	; 66fe  ...p......p.....
	defb 00fh,080h,0a0h,0ffh,00ch,080h,060h,0ffh,00dh,080h,060h,0ffh,0ech,067h,0ech,067h	; 670e  ......`...`..g.g
	defb 0ech,067h,0ech,067h,0ech,067h,0ech,067h,0f5h,067h,0f5h,067h,0f5h,067h,0f5h,067h	; 671e  .g.g.g.g.g.g.g.g
	defb 0f5h,067h,0ech,067h,0ech,067h,0ech,067h,0ech,067h,0ech,067h,07ah,067h,07fh,067h	; 672e  .g.g.g.g.g.gzg.g
	defb 084h,067h,089h,067h,08eh,067h,093h,067h,098h,067h,09bh,067h,09eh,067h,0a1h,067h	; 673e  .g.g.g.g.g.g.g.g
	defb 0a4h,067h,0a7h,067h,0ach,067h,0b1h,067h,0b6h,067h,0bbh,067h,0c0h,067h,0c5h,067h	; 674e  .g.g.g.g.g.g.g.g
	defb 0cah,067h,0cfh,067h,0c0h,067h,0d4h,067h,0d9h,067h,0dch,067h,0dfh,067h,0dch,067h	; 675e  .g.g.g.g.g.g.g.g
	defb 0d9h,067h,0e2h,067h,0e7h,067h,0e7h,067h,0e7h,067h,0e7h,067h,064h,006h,007h,008h	; 676e  .g.g.g.g.g.gd...
	defb 009h,064h,00ah,00bh,00ch,00dh,064h,00eh,00fh,010h,011h,064h,012h,013h,014h,015h	; 677e  .d....d....d....
	defb 064h,016h,017h,018h,019h,064h,01ah,01bh,01ch,01dh,062h,01eh,01fh,062h,020h,021h	; 678e  d....d....b..b !
	defb 062h,022h,023h,062h,024h,025h,062h,026h,027h,064h,028h,029h,02ah,02bh,064h,033h	; 679e  b"#b$%b&'d()*+d3
	defb 032h,035h,034h,064h,037h,036h,035h,034h,064h,02ch,02dh,02eh,02fh,064h,030h,031h	; 67ae  254d7654d,-./d01
	defb 02eh,02fh,064h,002h,003h,004h,005h,064h,006h,007h,008h,009h,064h,00ah,00bh,00ch	; 67be  ./d....d....d...
	defb 00dh,064h,006h,007h,00eh,009h,064h,00fh,010h,011h,012h,062h,013h,014h,062h,015h	; 67ce  .d....d....b..b.
	defb 016h,062h,017h,018h,064h,019h,01ah,01bh,01ch,064h,01dh,01eh,01fh,020h,004h,0dfh	; 67de  .b..d....d... ..
	defb 0f9h,0dfh,0f9h,0efh,0f9h,0efh,0f9h,002h,0efh,0f9h,0efh,0f9h,066h,000h,001h,002h	; 67ee  ............f...
	defb 003h,004h,005h,064h,000h,001h,002h,003h,004h,005h	; 67fe  ...d......

; ======================================================================
; CODIGO 0x6808..0x6809  (1 bytes)
; ======================================================================


L_6808:
	ret			;6808

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6809..0x680d  (4 bytes)
DATA_6809:
	defb 0cdh,098h,06ah,0c9h	; 6809

; ======================================================================
; CODIGO 0x680d..0x693e  (305 bytes)
; ======================================================================


L_680D:
	ld a,(0c420h)		;680d
	and a			;6810
	ret nz			;6811
	call L_681F		;6812
	call L_6836		;6815
	call L_68B2		;6818
	call quita_o2		;681b
	ret			;681e
L_681F:
	ld hl,0ca53h		;681f
	ld a,(0c101h)		;6822
	cp (hl)			;6825
	ld (hl),a			;6826
	ret z			;6827
	xor a			;6828   ; todo a 0
	ld (0ca54h),a		;6829
	ld (0ca50h),a		;682c
	ld (0ca70h),a		;682f
	ld (0ca90h),a		;6832
	ret			;6835
L_6836:
	ld a,(0ca54h)		;6836
	and a			;6839
	ret nz			;683a
	ld hl,0ca51h		;683b
	ld a,(hl)			;683e
	cp 002h		;683f
	ret nc			;6841
	ld hl,(0c039h)		;6842
	ld h,000h		;6845
	add hl,hl			;6847
	ld de,06b44h		;6848
	add hl,de			;684b
	ld e,(hl)			;684c
	inc hl			;684d
	ld d,(hl)			;684e
	ld hl,(0ca50h)		;684f
	ld h,000h		;6852
	add hl,hl			;6854
	add hl,hl			;6855
	add hl,de			;6856
	ld c,(hl)			;6857
	inc hl			;6858
	ld b,(hl)			;6859
	inc hl			;685a
	ld e,(hl)			;685b
	inc hl			;685c
	ld d,(hl)			;685d
	call fin_lista		;685e
	ret c			;6861
	ld hl,(0c112h)		;6862
	call 01373h		;6865   ; -> demo1a compara
	ret c			;6868
	exx			;6869
	call L_6890		;686a
	exx			;686d
	ld de,0000dh		;686e
	add hl,de			;6871
	ex de,hl			;6872
	call L_68A8		;6873
	ld (hl),c			;6876
	inc l			;6877
	inc l			;6878
	inc l			;6879
	ld (hl),e			;687a
	inc hl			;687b
	ld (hl),d			;687c
	inc hl			;687d
	ld a,b			;687e
	ld de,0ff80h		;687f
	and a			;6882
	jr z,L_6888		;6883
	ld de,00080h		;6885
L_6888:
	ld (hl),e			;6888
	inc hl			;6889
	ld (hl),d			;688a
	ld hl,0ca66h		;688b
	inc (hl)			;688e
	ret			;688f
L_6890:
	ld hl,0ca50h		;6890
	inc (hl)			;6893
	inc l			;6894
	inc (hl)			;6895
	ret			;6896
fin_lista:		; 0xFF: fin
	inc hl			;6897
	ld a,(hl)			;6898
	inc a			;6899
	ret nz			;689a
	xor a			;689b
	ld hl,0ca50h		;689c
	ld (hl),a			;689f
	ld (0ca66h),a		;68a0
	inc a			;68a3
	ld (0ca54h),a		;68a4
	ret			;68a7
L_68A8:
	ld hl,0ca70h		;68a8
	ld a,(hl)			;68ab
	and a			;68ac
	ret z			;68ad
	ld hl,0ca90h		;68ae
	ret			;68b1
L_68B2:
	ld ix,0cab0h		;68b2
mueve_o2:		; el segundo
	ld hl,0ca70h		;68b6   ; el segundo
	ld a,(hl)			;68b9   ; con objeto?
	and a			;68ba
	jr z,mueve_o3		;68bb
	push hl			;68bd
	call objeto_lee		;68be   ; a IX
	call L_68F7		;68c1   ; los calculos
	pop hl			;68c4
	call objeto_guarda		;68c5   ; de vuelta
mueve_o3:		; el tercero
	ld hl,0ca90h		;68c8   ; el tercero
	ld a,(hl)			;68cb   ; con objeto?
	and a			;68cc
	ret z			;68cd
	push hl			;68ce
	call objeto_lee		;68cf   ; a IX
	call L_68F7		;68d2   ; los calculos
	pop hl			;68d5
	call objeto_guarda		;68d6   ; de vuelta
	ret			;68d9
objeto_lee:		; el objeto (HL) a IX: tipo, posicion y lado
	ld a,(hl)			;68da   ; el tipo
	ld (0cab0h),a		;68db   ; 0xCAB0
	inc l			;68de
	ld c,(hl)			;68df   ; la posicion
	inc l			;68e0
	ld b,(hl)			;68e1   ; b1
	inc l			;68e2
	ld e,(hl)			;68e3
	inc l			;68e4
	ld d,(hl)			;68e5   ; b3
	ld (0cac5h),bc		;68e6   ; en 0xCAC5-0xCAC8
	ld (0cac7h),de		;68ea   ; b2-b3
	inc l			;68ee
	ld c,(hl)			;68ef   ; el lado
	inc l			;68f0
	ld b,(hl)			;68f1   ; b1
	ld (0cad1h),bc		;68f2   ; en 0xCAD1
	ret			;68f6
L_68F7:
	ld a,(0c101h)		;68f7
	ld (0cacdh),a		;68fa
	call 00cdfh		;68fd   ; -> demo1a distancia
	call L_6A9D		;6900
	call L_6956		;6903
	call 00f17h		;6906   ; -> demo1a tamano
	ld a,b			;6909
	ld (0cab4h),a		;690a
	ret			;690d
objeto_guarda:		; de IX al hueco
	ld de,00001h		;690e   ; desde el byte 1
	add hl,de			;6911
	ld bc,(0cac5h)		;6912   ; la posicion...
	ld de,(0cac7h)		;6916
	ld (hl),c			;691a   ; ...4 bytes
	inc l			;691b   ; b1
	ld (hl),b			;691c
	inc l			;691d
	ld (hl),e			;691e   ; b2
	inc l			;691f
	ld (hl),d			;6920   ; b3
	inc l			;6921
	inc l			;6922
	inc l			;6923
	ld a,(0cad3h)		;6924   ; 0xCAD3
	ld (hl),a			;6927   ; a su sitio
	inc l			;6928
	ld de,(0cad4h)		;6929   ; 0xCAD4
	ld (hl),e			;692d   ; 2 bytes
	inc l			;692e
	ld (hl),d			;692f
	inc l			;6930
	ld a,(0cab4h)		;6931   ; el tamano
	ld (hl),a			;6934   ; a su sitio
	inc l			;6935
	ld de,(0cacfh)		;6936   ; 0xCACF
	ld (hl),e			;693a   ; 2 bytes
	inc l			;693b
	ld (hl),d			;693c
	ret			;693d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x693e..0x6956  (24 bytes)
DATA_693E:
	defb 0afh,077h,0c9h,0e5h,02ah,015h,0c1h,029h,029h,044h,0e1h,0e5h,02ch,02ch,02ch,07eh	; 693e  .w..*..))D..,,,~
	defb 090h,077h,02ch,030h,001h,035h,0e1h,0c9h	; 694e  .w,0.5..

; ======================================================================
; CODIGO 0x6956..0x6abf  (361 bytes)
; ======================================================================


L_6956:
	call 00df7h		;6956   ; -> demo1a L_0DF7
	ld l,(ix+021h)		;6959
	ld h,(ix+022h)		;695c
	ld a,h			;695f
	and 080h		;6960
	push af			;6962
	call nz,013a1h		;6963   ; -> demo1a negativo
	ld c,e			;6966
	ex de,hl			;6967
	call 01389h		;6968   ; -> demo1a L_1389
	ld l,h			;696b
	ld a,h			;696c
	add a,008h		;696d
	ld l,a			;696f
	ld h,000h		;6970
	pop af			;6972
	call nz,013a1h		;6973   ; -> demo1a negativo
	push hl			;6976
	ld hl,0d828h		;6977
	exx			;697a
	ld a,d			;697b
	exx			;697c
	sub 040h		;697d
	call 0806bh		;697f   ; -> carg1 palabra_tabla
	ld a,h			;6982
	add hl,hl			;6983
	and 080h		;6984
	ld a,004h		;6986
	ld l,h			;6988
	ld h,000h		;6989
	jr z,L_6991		;698b
	ld h,0ffh		;698d
	ld a,000h		;698f
L_6991:
	add a,l			;6991
	ld l,a			;6992
	pop de			;6993
	add hl,de			;6994
	ld de,00084h		;6995
	add hl,de			;6998
	ld (ix+024h),l		;6999
	ld (ix+025h),h		;699c
	xor a			;699f
	ld (0c506h),a		;69a0
	ret			;69a3
L_69A4:
	ld a,(0ca77h)		;69a4
	cp 042h		;69a7
	jr c,L_69B5		;69a9
	ld b,000h		;69ab
	ld hl,0ca70h		;69ad
	ld a,(hl)			;69b0
	and a			;69b1
	call nz,dibuja_objeto		;69b2
L_69B5:
	ld a,(0ca97h)		;69b5   ; la del tercero
	cp 042h		;69b8
	ret c			;69ba
	ld b,001h		;69bb
	ld hl,0ca90h		;69bd
	ld a,(hl)			;69c0
	and a			;69c1
	ret z			;69c2
dibuja_objeto:		; el objeto B (HL)
	call L_69F4		;69c3   ; se ve?
	ret c			;69c6
	call L_6A1F		;69c7   ; su lista de sprites
	call L_6A13		;69ca   ; sus sprites
	ld b,002h		;69cd
L_69CF:
	ld a,(0ca58h)		;69cf
	add a,(hl)			;69d2
	ld (de),a			;69d3
	inc hl			;69d4
	inc de			;69d5
	ld a,(0ca59h)		;69d6
	add a,(hl)			;69d9
	ld (de),a			;69da
	inc hl			;69db
	inc e			;69dc
	inc e			;69dd
	inc e			;69de
	djnz L_69CF		;69df
	call L_6A30		;69e1
	call L_6A41		;69e4
	call 01133h		;69e7   ; -> demo1a L_1133
	call L_6A4D		;69ea
	call L_6A5E		;69ed
	call 0118eh		;69f0   ; -> demo1a L_118E
	ret			;69f3
L_69F4:
	ld de,00007h		;69f4   ; +7: linea y x
	add hl,de			;69f7
	ld e,(hl)			;69f8
	inc l			;69f9
	ld d,(hl)			;69fa
	inc l			;69fb
	inc l			;69fc
	ld c,(hl)			;69fd   ; el tamano
	ld (0ca55h),a		;69fe
	ld (0ca56h),bc		;6a01
	ld (0ca58h),de		;6a05
	dec l			;6a09
	ld a,(hl)			;6a0a   ; +9
	and a			;6a0b
	jr nz,L_6A11		;6a0c
	ld a,009h		;6a0e   ; si es 0, linea >= 9?
	cp d			;6a10
L_6A11:
	ccf			;6a11
	ret			;6a12
L_6A13:
	ld a,(0ca57h)		;6a13
	ld de,0c7e0h		;6a16
	and a			;6a19
	ret z			;6a1a
	ld de,0c7e8h		;6a1b
	ret			;6a1e
L_6A1F:
	ld a,(0ca55h)		;6a1f
	dec a			;6a22
	ld hl,06abfh		;6a23
	call 0806bh		;6a26   ; -> carg1 palabra_tabla
	ld a,(0ca56h)		;6a29
	call 0806bh		;6a2c   ; -> carg1 palabra_tabla
	ret			;6a2f
L_6A30:
	ld a,(0ca55h)		;6a30
	dec a			;6a33
	ld hl,06ac5h		;6a34
	call 0806bh		;6a37   ; -> carg1 palabra_tabla
	ld a,(0ca56h)		;6a3a
	call 0806bh		;6a3d   ; -> carg1 palabra_tabla
	ret			;6a40
L_6A41:
	ld a,(0ca57h)		;6a41
	ld de,000fch		;6a44
	and a			;6a47
	ret z			;6a48
	ld de,080fch		;6a49
	ret			;6a4c
L_6A4D:
	ld a,(0ca55h)		;6a4d
	dec a			;6a50
	ld hl,06acbh		;6a51
	call 0806bh		;6a54   ; -> carg1 palabra_tabla
	ld a,(0ca56h)		;6a57
	call 0806bh		;6a5a   ; -> carg1 palabra_tabla
	ret			;6a5d
L_6A5E:
	ld a,(0ca57h)		;6a5e
	ld de,000ebh		;6a61
	and a			;6a64
	ret z			;6a65
	ld de,040ebh		;6a66
	ret			;6a69
quita_o2:		; el segundo
	ld hl,0ca70h		;6a6a   ; el segundo
	ld a,(hl)			;6a6d
	and a			;6a6e
	jr z,quita_o3		;6a6f
	ld a,(0ca77h)		;6a71   ; su linea
	cp 079h		;6a74
	jr c,quita_o3		;6a76
	ld (hl),000h		;6a78   ; fuera
	call L_6A98		;6a7a
quita_o3:		; el tercero
	ld hl,0ca90h		;6a7d   ; el tercero
	ld a,(hl)			;6a80
	and a			;6a81
	ret z			;6a82
	ld a,(0ca97h)		;6a83   ; su linea
	cp 079h		;6a86   ; por debajo de 0x79?
	ret c			;6a88
	ld (hl),000h		;6a89   ; fuera
	ld de,00007h		;6a8b   ; su +7 y +8 a 0
	add hl,de			;6a8e
	ld (hl),000h		;6a8f
	inc l			;6a91
	ld (hl),000h		;6a92
	call L_6A98		;6a94
	ret			;6a97
L_6A98:
	ld hl,0ca51h		;6a98
	dec (hl)			;6a9b
	ret			;6a9c
L_6A9D:
	ld a,(ix+023h)		;6a9d
	ld (ix+02dh),a		;6aa0   ; la de antes
	ld e,(ix+01fh)		;6aa3   ; la distancia
	ld d,(ix+020h)		;6aa6
	ld hl,001f4h		;6aa9   ; + 0x1F4
	add hl,de			;6aac
	ld b,h			;6aad   ; BC
	ld c,l			;6aae
	ld de,03000h		;6aaf   ; 0x3000 / eso
	call 013bah		;6ab2   ; -> demo1a L_13BA
	ld a,e			;6ab5
	add a,038h		;6ab6   ; + 0x38
	exx			;6ab8
	ld d,a			;6ab9
	exx			;6aba
	ld (ix+023h),a		;6abb   ; la linea
	ret			;6abe

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6abf..0x7108  (1609 bytes)
DATA_6ABF:
	defb 0d1h,06ah,0d1h,06ah,0d1h,06ah,0dbh,06ah,0e5h,06ah,0efh,06ah,0f9h,06ah,003h,06bh	; 6abf  .j.j.j.j.j.j.j.k
	defb 003h,06bh,00dh,06bh,00dh,06bh,00dh,06bh,00dh,06bh,00dh,06bh,011h,06bh,014h,06bh	; 6acf  .k.k.k.k.k.k.k.k
	defb 017h,06bh,01ah,06bh,01dh,06bh,020h,06bh,023h,06bh,026h,06bh,029h,06bh,02ch,06bh	; 6adf  .k.k.k k#k&k)k,k
	defb 02fh,06bh,032h,06bh,035h,06bh,038h,06bh,03bh,06bh,03eh,06bh,03eh,06bh,03eh,06bh	; 6aef  /k2k5k8k.k>k>k>k
	defb 03eh,06bh,03eh,06bh,041h,06bh,041h,06bh,041h,06bh,041h,06bh,041h,06bh,0f8h,0f1h	; 6aff  >k>kAkAkAkAkAk..
	defb 0f8h,0f1h,062h,038h,039h,062h,03ah,03bh,062h,03ch,03dh,062h,03eh,03fh,062h,040h	; 6b0f  ..b89b:.b<=b>?b@
	defb 041h,062h,042h,043h,062h,044h,045h,062h,046h,047h,062h,048h,049h,062h,04ah,04bh	; 6b1f  AbBCbDEbFGbHIbJK
	defb 062h,04ch,04dh,062h,04eh,04fh,062h,050h,051h,062h,052h,053h,062h,054h,055h,062h	; 6b2f  bLMbNObPQbRSbTUb
	defb 021h,022h,062h,023h,024h,064h,06bh,064h,06bh,064h,06bh,064h,06bh,064h,06bh,093h	; 6b3f  !"b#$dkdkdkdkdk.
	defb 06bh,0c2h,06bh,029h,06ch,064h,06bh,064h,06bh,064h,06bh,064h,06bh,064h,06bh,064h	; 6b4f  k.k)ldkdkdkdkdkd
	defb 06bh,064h,06bh,064h,06bh,002h,080h,00ch,000h,003h,000h,022h,000h,003h,000h,034h	; 6b5f  kdkdk......"...4
	defb 000h,002h,080h,041h,000h,003h,000h,04dh,000h,003h,000h,087h,000h,002h,080h,09eh	; 6b6f  ...A...M........
	defb 000h,003h,000h,0adh,000h,003h,000h,0bah,000h,002h,080h,0c5h,000h,001h,080h,0d6h	; 6b7f  ................
	defb 000h,0ffh,0ffh,000h,003h,000h,009h,000h,003h,000h,012h,000h,003h,000h,023h,000h	; 6b8f  ..............#.
	defb 003h,000h,02ch,000h,002h,080h,045h,000h,002h,080h,053h,000h,003h,000h,080h,000h	; 6b9f  ..,...E...S.....
	defb 003h,000h,088h,000h,001h,080h,0cdh,000h,001h,080h,0d0h,000h,001h,080h,0d7h,000h	; 6baf  ................
	defb 0ffh,0ffh,000h,002h,000h,004h,000h,002h,000h,008h,000h,002h,000h,00ch,000h,003h	; 6bbf  ................
	defb 080h,012h,000h,002h,000h,016h,000h,002h,000h,018h,000h,002h,000h,02eh,000h,002h	; 6bcf  ................
	defb 000h,032h,000h,002h,000h,034h,000h,002h,000h,036h,000h,002h,000h,040h,000h,002h	; 6bdf  .2...4...6...@..
	defb 000h,044h,000h,002h,000h,046h,000h,002h,000h,04ch,000h,002h,000h,050h,000h,002h	; 6bef  .D...F...L...P..
	defb 000h,054h,000h,002h,000h,056h,000h,003h,080h,070h,000h,003h,080h,072h,000h,003h	; 6bff  .T...V...p...r..
	defb 080h,082h,000h,003h,080h,08fh,000h,002h,000h,098h,000h,001h,000h,0a3h,000h,001h	; 6c0f  ................
	defb 000h,0a7h,000h,001h,000h,0afh,000h,0ffh,0ffh,080h,002h,000h,005h,000h,002h,000h	; 6c1f  ................
	defb 007h,000h,003h,080h,011h,000h,003h,080h,013h,000h,003h,080h,017h,000h,003h,080h	; 6c2f  ................
	defb 01eh,000h,002h,000h,025h,000h,002h,000h,029h,000h,002h,000h,02ch,000h,002h,000h	; 6c3f  ....%...)...,...
	defb 02fh,000h,002h,000h,033h,000h,002h,000h,036h,000h,003h,080h,03ah,000h,003h,080h	; 6c4f  /...3...6...:...
	defb 03dh,000h,003h,080h,040h,000h,003h,080h,044h,000h,002h,000h,050h,000h,002h,000h	; 6c5f  =...@...D...P...
	defb 054h,000h,002h,000h,058h,000h,002h,000h,060h,000h,003h,080h,070h,000h,003h,080h	; 6c6f  T...X...`...p...
	defb 078h,000h,003h,080h,080h,000h,002h,000h,08ch,000h,002h,000h,090h,000h,002h,000h	; 6c7f  x...............
	defb 094h,000h,002h,000h,0bch,000h,002h,000h,0bfh,000h,001h,000h,0c2h,000h,001h,000h	; 6c8f  ................
	defb 0c5h,000h,001h,000h,0c8h,000h,0ffh,0ffh,080h,000h,000h,000h,000h,0c0h,060h,030h	; 6c9f  ..............`0
	defb 018h,018h,00ch,006h,006h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6caf  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,000h,000h,0c0h,0c0h,060h,060h,030h	; 6cbf  .............``0
	defb 030h,018h,018h,00ch,00ch,006h,006h,003h,003h,000h,000h,000h,000h,000h,000h,000h	; 6ccf  0...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,0c0h,0c0h,0c0h,060h,060h,060h	; 6cdf  .............```
	defb 030h,030h,018h,018h,018h,00ch,00ch,00ch,006h,000h,000h,000h,000h,000h,000h,000h	; 6cef  00..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,060h,060h,060h,060h,060h	; 6cff  ...........`````
	defb 060h,030h,030h,030h,030h,030h,030h,018h,018h,000h,000h,000h,000h,000h,000h,000h	; 6d0f  `000000.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 6d1f  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 6d2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,030h,030h,030h,030h,030h	; 6d3f  ...........00000
	defb 030h,060h,060h,060h,060h,060h,060h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 6d4f  0``````.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,006h,006h,00ch,00ch,00ch	; 6d5f  ................
	defb 018h,018h,030h,030h,030h,060h,060h,060h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 6d6f  ..000```........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,006h	; 6d7f  ................
	defb 006h,00ch,00ch,018h,018h,030h,030h,060h,0e0h,000h,000h,080h,080h,000h,000h,000h	; 6d8f  .....00`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d9f  ................
	defb 000h,000h,000h,000h,000h,0f0h,0ffh,00fh,000h,000h,000h,000h,000h,000h,000h,000h	; 6daf  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0fch,07fh,000h,000h,000h,000h,000h,000h,000h	; 6dbf  ................
	defb 000h,000h,0c0h,0f0h,03ch,00fh,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dcf  ....<...........
	defb 000h,000h,000h,000h,000h,000h,0e0h,0f8h,01eh,000h,000h,000h,000h,000h,080h,0c0h	; 6ddf  ................
	defb 060h,030h,01ch,00eh,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6def  `0..............
	defb 000h,000h,000h,000h,000h,080h,0c0h,060h,030h,000h,000h,000h,0c0h,060h,030h,030h	; 6dff  .......`0....`00
	defb 018h,00ch,006h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e0f  ................
	defb 000h,000h,000h,000h,080h,080h,0c0h,060h,030h,000h,000h,0c0h,0c0h,060h,060h,030h	; 6e1f  .......`0....``0
	defb 030h,018h,018h,018h,00ch,00ch,006h,006h,006h,000h,000h,000h,000h,000h,000h,000h	; 6e2f  0...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,060h,060h,060h	; 6e3f  .............```
	defb 060h,060h,030h,030h,030h,030h,030h,030h,018h,000h,000h,000h,000h,000h,000h,000h	; 6e4f  ``000000........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 6e5f  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 6e6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,018h,030h,030h,030h	; 6e7f  .............000
	defb 030h,030h,060h,060h,060h,060h,060h,060h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 6e8f  00``````........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,006h,00ch,00ch,018h	; 6e9f  ................
	defb 018h,030h,030h,030h,060h,060h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 6eaf  .000``..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h	; 6ebf  ................
	defb 003h,006h,00ch,00ch,018h,030h,060h,060h,0c0h,000h,000h,000h,040h,0c0h,080h,000h	; 6ecf  .....0``....@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6edf  ................
	defb 000h,001h,003h,006h,00ch,018h,030h,060h,0c0h,000h,000h,000h,000h,000h,010h,030h	; 6eef  ......0`.......0
	defb 060h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6eff  `...............
	defb 000h,000h,000h,000h,000h,003h,00fh,03ch,0f0h,000h,000h,000h,000h,000h,000h,000h	; 6f0f  .......<........
	defb 000h,003h,00fh,03ch,0f0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f1f  ...<............
	defb 000h,000h,000h,000h,000h,000h,007h,07fh,0f8h,000h,000h,000h,000h,000h,000h,000h	; 6f2f  ................
	defb 000h,000h,000h,000h,003h,03fh,0fch,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f3f  .....?..........
	defb 000h,000h,000h,000h,000h,000h,0f8h,0ffh,007h,000h,000h,000h,000h,000h,000h,000h	; 6f4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; 6f5f  ................
	defb 000h,000h,0c0h,0f0h,03eh,00fh,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f6f  ....>...........
	defb 000h,000h,000h,000h,000h,0c0h,0f0h,03eh,00fh,000h,000h,000h,000h,000h,000h,080h	; 6f7f  .......>........
	defb 0c0h,070h,038h,00eh,007h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f8f  .p8.............
	defb 000h,000h,000h,000h,000h,0c0h,0f0h,038h,00ch,000h,000h,000h,000h,0c0h,060h,030h	; 6f9f  .......8......`0
	defb 018h,00ch,006h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6faf  ................
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,060h,030h,000h,000h,0c0h,060h,020h,030h,018h	; 6fbf  .......`0...` 0.
	defb 008h,00ch,004h,006h,003h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fcf  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,0c0h,0c0h,0c0h,060h,060h,060h,030h	; 6fdf  ............```0
	defb 030h,030h,030h,018h,018h,018h,00ch,00ch,00ch,000h,000h,000h,000h,000h,000h,000h	; 6fef  000.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 6fff  ................
	defb 0c0h,0c0h,0c0h,0c0h,060h,060h,060h,060h,060h,000h,000h,000h,000h,000h,000h,000h	; 700f  ....`````.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,060h,060h,060h,060h,060h,060h	; 701f  .........```````
	defb 060h,060h,060h,060h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 702f  ````............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,00ch,00ch,018h,018h,018h,030h	; 703f  ...............0
	defb 030h,030h,030h,060h,060h,060h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 704f  000```..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,006h	; 705f  ................
	defb 006h,00ch,00ch,018h,030h,030h,060h,0c0h,0c0h,000h,000h,0c0h,080h,080h,000h,000h	; 706f  ....00`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 707f  ................
	defb 001h,003h,006h,00ch,018h,030h,030h,060h,0c0h,000h,000h,000h,000h,030h,060h,0c0h	; 708f  .....00`.....0`.
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 709f  ................
	defb 000h,000h,000h,001h,003h,00eh,03ch,070h,0c0h,000h,000h,000h,000h,000h,000h,006h	; 70af  ......<p........
	defb 00ch,038h,070h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70bf  .8p.............
	defb 000h,000h,000h,000h,000h,003h,00fh,07ch,0f0h,000h,000h,000h,000h,000h,000h,000h	; 70cf  .......|........
	defb 000h,000h,003h,00fh,07ch,0f0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70df  ....|...........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; 70ef  ................
	defb 000h,000h,000h,000h,000h,000h,01fh,0ffh,0e0h	; 70ff  .........

; ======================================================================
; CODIGO 0x7108..0x7186  (126 bytes)
; ======================================================================


L_7108:
	ld a,(0c047h)		;7108
	cp 003h		;710b
	ret nz			;710d
	call 0811fh		;710e   ; -> carg1 apaga_pantalla
	ld a,(0f3e0h)		;7111
	res 6,a		;7114
	ld b,a			;7116
	ld c,001h		;7117
	call 08c6bh		;7119   ; -> carg1 escribe_reg
	ld a,(0fcc1h)		;711c
	ld h,000h		;711f
	call 00024h		;7121   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,001h		;7124
	ld (0c050h),a		;7126
	ei			;7129
	call L_7140		;712a
	call L_71AE		;712d
	xor a			;7130
	ld (0c050h),a		;7131
	ld a,(0f3e0h)		;7134
	set 6,a		;7137
	ld b,a			;7139
	ld c,001h		;713a
	call 08c6bh		;713c   ; -> carg1 escribe_reg
	ret			;713f
L_7140:
	ld a,(0c047h)		;7140
	cp 003h		;7143
	ret nz			;7145
	ld a,(0fcc1h)		;7146
	ld h,000h		;7149
	call 00024h		;714b   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,001h		;714e
	ld (0c050h),a		;7150
	ei			;7153
	ld a,00fh		;7154
	ld e,07fh		;7156
	call 00093h		;7158   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0c049h)		;715b
	and a			;715e
	jr z,L_7178		;715f
L_7161:
	ld a,00eh		;7161
	call 00096h		;7163   ; BIOS RDPSG - Reads value from PSG-register
	and 002h		;7166
	jr z,L_7161		;7168
	call L_7188		;716a
	call L_71C1		;716d
	call L_71AE		;7170
	xor a			;7173
	ld (0c050h),a		;7174
	ret			;7177
L_7178:
	call L_71C1		;7178
	call L_7188		;717b
	call L_71AE		;717e
	xor a			;7181
	ld (0c050h),a		;7182
	ret			;7185

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7186..0x7188  (2 bytes)
DATA_7186:
	defb 018h,026h	; 7186

; ======================================================================
; CODIGO 0x7188..0x723f  (183 bytes)
; ======================================================================


L_7188:
	ld a,(0c19ah)		;7188
	ld c,a			;718b
	call L_71CE		;718c
	ld a,(0c111h)		;718f
	ld c,a			;7192
	call L_71CE		;7193
	ld hl,(0c112h)		;7196
	ld c,l			;7199
	call L_71CE		;719a
	ld c,h			;719d
	call L_71CE		;719e
	ld a,(0c404h)		;71a1
	ld c,a			;71a4
	call L_71CE		;71a5
	ld a,(0c405h)		;71a8
	ld c,a			;71ab
	jr L_71CE		;71ac
L_71AE:
	ld hl,00000h		;71ae
	add hl,sp			;71b1
	ld (0c03bh),hl		;71b2
	push af			;71b5
	ld a,(0f341h)		;71b6
	ld (l71beh),a		;71b9
	pop af			;71bc
	rst 30h			;71bd
L_71BE:
	nop			;71be
	nop			;71bf
	ld bc,0e021h		;71c0
	pop bc			;71c3
	ld b,006h		;71c4
L_71C6:
	call L_7202		;71c6
	ld (hl),a			;71c9
	inc l			;71ca
	djnz L_71C6		;71cb
	ret			;71cd
L_71CE:
	push bc			;71ce
	ld b,008h		;71cf
L_71D1:
	ld a,c			;71d1
	rrca			;71d2
	rrca			;71d3
	rrca			;71d4
	and 020h		;71d5
	or 05bh		;71d7
	ld e,a			;71d9
	ld a,00fh		;71da
	call 00093h		;71dc   ; BIOS WRTPSG - Writes data to PSG-register
L_71DF:
	ld a,00eh		;71df
	di			;71e1
	call 00096h		;71e2   ; BIOS RDPSG - Reads value from PSG-register
	ei			;71e5
	and 002h		;71e6
	jr nz,L_71DF		;71e8
	ld e,05fh		;71ea
	ld a,00fh		;71ec
	call 00093h		;71ee   ; BIOS WRTPSG - Writes data to PSG-register
L_71F1:
	ld a,00eh		;71f1
	di			;71f3
	call 00096h		;71f4   ; BIOS RDPSG - Reads value from PSG-register
	ei			;71f7
	and 002h		;71f8
	jr z,L_71F1		;71fa
	rrc c		;71fc
	djnz L_71D1		;71fe
	pop bc			;7200
	ret			;7201
L_7202:
	push bc			;7202
	ld bc,00800h		;7203
L_7206:
	ld a,00eh		;7206
	di			;7208
	call 00096h		;7209   ; BIOS RDPSG - Reads value from PSG-register
	ei			;720c
	bit 0,a		;720d
	jr nz,L_7206		;720f
	rra			;7211
	rra			;7212
	and 001h		;7213
	or c			;7215
	ld c,a			;7216
	rrc c		;7217
	ld e,044h		;7219
	ld a,00fh		;721b
	call 00093h		;721d   ; BIOS WRTPSG - Writes data to PSG-register
L_7220:
	ld a,00eh		;7220
	di			;7222
	call 00096h		;7223   ; BIOS RDPSG - Reads value from PSG-register
	ei			;7226
	rra			;7227
	jr nc,L_7220		;7228
	ld e,05fh		;722a
	ld a,00fh		;722c
	call 00093h		;722e   ; BIOS WRTPSG - Writes data to PSG-register
	djnz L_7206		;7231
	ld a,c			;7233
	pop bc			;7234
	ret			;7235
L_7236:
	call 0144ch		;7236   ; -> demo1a L_144C
	ld a,(0c056h)		;7239
	call 0807eh		;723c   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x723f..0x724f  (16 bytes)
DATA_723F:
	defb 04fh,072h,066h,072h,072h,072h,07eh,072h,098h,072h,0a2h,072h,0bbh,072h,0e3h,072h	; 723f  Orfrrr~r.r.r.r.r

; ======================================================================
; CODIGO 0x724f..0x73a9  (346 bytes)
; ======================================================================


L_724F:
	call L_7258		;724f
	call L_7BF2		;7252
	jp L_72D7		;7255
L_7258:
	ld hl,0ca00h		;7258
	ld de,0ca01h		;725b
	ld bc,001ffh		;725e
	xor a			;7261
	ld (hl),a			;7262
	ldir		;7263
	ret			;7265
L_7266:
	ld a,(0c103h)		;7266
	cp 003h		;7269
	jr c,L_72D7		;726b
	call L_76BF		;726d
	jr L_72D2		;7270
L_7272:
	ld a,(0c103h)		;7272
	cp 002h		;7275
	jr nz,L_72D7		;7277
	call L_7739		;7279
	jr L_72D2		;727c
L_727E:
	ld a,(0c103h)		;727e
	cp 003h		;7281
	jr nz,L_728D		;7283
	call L_777D		;7285
	ld a,(0ca00h)		;7288
	and a			;728b
	ret z			;728c
L_728D:
	xor a			;728d
	ld (0c027h),a		;728e
	ld a,001h		;7291
	ld (0c028h),a		;7293
	jr L_72D7		;7296
L_7298:
	call L_48F3		;7298
	ld a,(0c028h)		;729b
	and a			;729e
	ret nz			;729f
	jr L_72D7		;72a0
L_72A2:
	ld a,(0c047h)		;72a2
	and a			;72a5
	jr nz,L_72D7		;72a6
	ld a,(0c039h)		;72a8
	cp 00fh		;72ab
	jr nz,L_72D7		;72ad
	ld a,(0ca05h)		;72af
	cp 001h		;72b2
	jr nz,L_72D7		;72b4
	call L_7496		;72b6
	jr L_72D2		;72b9
L_72BB:
	ld a,(0c047h)		;72bb
	and a			;72be
	jr nz,L_72D7		;72bf
	ld a,(0c039h)		;72c1
	cp 00fh		;72c4
	jr nz,L_72D7		;72c6
	ld a,(0ca05h)		;72c8
	cp 001h		;72cb
	jr z,L_72D7		;72cd
	call L_79C8		;72cf
L_72D2:
	ld a,(0ca00h)		;72d2
	and a			;72d5
	ret z			;72d6
L_72D7:
	xor a			;72d7
	ld (0ca01h),a		;72d8
	ld (0ca00h),a		;72db
	ld hl,0c056h		;72de
	inc (hl)			;72e1
	ret			;72e2
L_72E3:
	call L_7300		;72e3
	call 0811fh		;72e6   ; -> carg1 apaga_pantalla
	ld a,001h		;72e9
	call 09003h		;72eb   ; -> son1 entrada_pide
	ld a,(0c047h)		;72ee
	and a			;72f1
	jr nz,L_72FB		;72f2
	ld a,(0c039h)		;72f4
	cp 00fh		;72f7
	jr z,L_72FB		;72f9
L_72FB:
	xor a			;72fb
	ld (0c057h),a		;72fc
	ret			;72ff
L_7300:
	ld de,(0c02eh)		;7300
	inc d			;7304
	inc e			;7305
	ld c,d			;7306
	di			;7307
	ld a,(0f3dfh)		;7308
	res 4,a		;730b
	out (c),a		;730d
	ld (0f3dfh),a		;730f
	ld a,080h		;7312
	out (c),a		;7314
	ld a,01fh		;7316
	out (c),a		;7318
	ld a,082h		;731a
	out (c),a		;731c
	ld a,002h		;731e
	out (c),a		;7320
	ld a,099h		;7322
	out (c),a		;7324
	call 0877eh		;7326   ; -> carg1 scroll_a_0
	ld hl,00000h		;7329
	ld (0c023h),hl		;732c
	ld hl,08673h		;732f
	ld (0c016h),hl		;7332
	ei			;7335
	ret			;7336
L_7337:
	di			;7337
	ld a,(0c02eh)		;7338
	ld c,a			;733b
	inc c			;733c
	ld a,(0f3dfh)		;733d
	set 4,a		;7340
	out (c),a		;7342
	ld (0f3dfh),a		;7344
	ld a,080h		;7347
	out (c),a		;7349
	ld a,03fh		;734b
	out (c),a		;734d
	ld a,082h		;734f
	out (c),a		;7351
	ld a,007h		;7353
	out (c),a		;7355
	ld a,099h		;7357
	out (c),a		;7359
	ld a,(0ca28h)		;735b
	out (c),a		;735e
	ld a,093h		;7360
	out (c),a		;7362
	ld hl,07443h		;7364
	ld (0c016h),hl		;7367
	ei			;736a
	xor a			;736b
	ld (0ca20h),a		;736c
	ret			;736f
L_7370:
	di			;7370
	ld a,(0c02eh)		;7371
	ld c,a			;7374
	inc c			;7375
	ld a,(0f3dfh)		;7376
	set 4,a		;7379
	out (c),a		;737b
	ld (0f3dfh),a		;737d
	ld a,080h		;7380
	out (c),a		;7382
	ld a,07fh		;7384
	out (c),a		;7386
	ld a,082h		;7388
	out (c),a		;738a
	ld a,007h		;738c
	out (c),a		;738e
	ld a,099h		;7390
	out (c),a		;7392
	ld a,(0ca28h)		;7394
	out (c),a		;7397
	ld a,093h		;7399
	out (c),a		;739b
	ld hl,073a9h		;739d
	ld (0c016h),hl		;73a0
	ei			;73a3
	xor a			;73a4
	ld (0ca20h),a		;73a5
	ret			;73a8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x73a9..0x7496  (237 bytes)
DATA_73A9:
	defb 0f3h,0cdh,007h,080h,0a7h,0f2h,00dh,074h,03ah,02fh,0c0h,04fh,00ch,0cdh,0e1h,073h	; 73a9  .......t:/.O...s
	defb 03ah,027h,0cah,0edh,079h,03eh,097h,0edh,079h,03ah,028h,0cah,0edh,079h,03eh,093h	; 73b9  :'..y>..y:(..y>.
	defb 0edh,079h,0afh,032h,020h,0cah,021h,006h,0c0h,07eh,0a7h,036h,001h,0fbh,0cch,006h	; 73c9  .y.2 .!..~.6....
	defb 090h,0afh,032h,006h,0c0h,0c3h,056h,087h,02ah,025h,0cah,018h,00dh,02ah,023h,0cah	; 73d9  ..2...V.*%...*#.
	defb 018h,008h,02ah,02ah,0cah,018h,003h,02ah,021h,0cah,07ch,01fh,01fh,0e6h,03fh,0edh	; 73e9  ..**...*!.|...?.
	defb 044h,029h,06fh,07ch,0e6h,007h,067h,0edh,069h,03eh,09ah,0edh,079h,000h,0edh,061h	; 73f9  D)o|..g.i>..y..a
	defb 03ch,0edh,079h,0c9h,0edh,05bh,02eh,0c0h,014h,01ch,03ah,020h,0cah,0a7h,020h,01ch	; 7409  <.y..[....: .. .
	defb 0cdh,01dh,088h,0cdh,02ah,088h,0cdh,0e6h,073h,03ah,029h,0cah,0edh,079h,03eh,093h	; 7419  ....*...s:)..y>.
	defb 0edh,079h,0cdh,034h,088h,0fbh,03eh,001h,032h,020h,0cah,0c9h,0cdh,01dh,088h,0cdh	; 7429  .y.4..>.2 ......
	defb 02ah,088h,0cdh,0f0h,073h,0cdh,034h,088h,0fbh,0c9h,0f3h,0cdh,007h,080h,0a7h,0f2h	; 7439  *...s.4.........
	defb 04eh,074h,0c3h,0b1h,073h,0edh,05bh,02eh,0c0h,014h,01ch,03ah,020h,0cah,0a7h,020h	; 7449  Nt..s.[....: ..
	defb 01ch,0cdh,01dh,088h,0cdh,02ah,088h,0cdh,0e6h,073h,03ah,029h,0cah,0edh,079h,03eh	; 7459  .....*...s:)..y>
	defb 093h,0edh,079h,0cdh,034h,088h,0fbh,03eh,001h,032h,020h,0cah,0c9h,0cdh,01dh,088h	; 7469  ..y.4..>.2 .....
	defb 0cdh,02ah,088h,0cdh,0ebh,073h,04bh,0cdh,08bh,074h,0cdh,0f0h,073h,0cdh,034h,088h	; 7479  .*...sK..t..s.4.
	defb 0fbh,0c9h,006h,004h,0edh,078h,0e6h,020h,028h,0fah,010h,0f8h,0c9h	; 7489  .....x. (....

; ======================================================================
; CODIGO 0x7496..0x749c  (6 bytes)
; ======================================================================


L_7496:
	ld a,(0ca01h)		;7496
	call 0807eh		;7499   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x749c..0x74bc  (32 bytes)
DATA_749C:
	defb 0bch,074h,0e3h,074h,0e9h,074h,0fch,074h,00fh,075h,01fh,075h,035h,075h,046h,075h	; 749c  .t.t.t.t.u.u5uFu
	defb 05ch,075h,06fh,075h,087h,075h,0b5h,075h,0c9h,075h,0e1h,075h,0f5h,075h,005h,076h	; 74ac  \uou.u.u.u.u.u.v

; ======================================================================
; CODIGO 0x74bc..0x753d  (129 bytes)
; ======================================================================


L_74BC:
	call 0811fh		;74bc   ; -> carg1 apaga_pantalla
	call L_7BD9		;74bf
	call 003b7h		;74c2   ; -> demo1a L_03B7
	ld a,00ch		;74c5
	ld (0ca28h),a		;74c7
	ld a,02ch		;74ca
	ld (0ca29h),a		;74cc
	ld hl,08000h		;74cf
	ld (0ca25h),hl		;74d2
	ld (0ca23h),hl		;74d5
	ld (0ca21h),hl		;74d8
	ld a,064h		;74db
	ld (0ca27h),a		;74dd
	jp L_75B0		;74e0
L_74E3:
	call L_7370		;74e3
	jp L_75B0		;74e6
L_74E9:
	call L_762C		;74e9
	call L_7C32		;74ec
	call 08112h		;74ef   ; -> carg1 enciende_pantalla
	call L_764F		;74f2
	xor a			;74f5
	ld (0ca18h),a		;74f6
	jp L_75B0		;74f9
L_74FC:
	call L_766F		;74fc
	call L_7CB6		;74ff
	ld a,(0ca18h)		;7502
	and a			;7505
	ret z			;7506
	ld hl,0ca02h		;7507
	ld (hl),078h		;750a
	jp L_75B0		;750c
L_750F:
	call L_7CB6		;750f
	ld hl,0ca02h		;7512
	dec (hl)			;7515
	ret nz			;7516
	ld hl,0ca02h		;7517
	ld (hl),019h		;751a
	jp L_75B0		;751c
L_751F:
	call L_76B6		;751f
	call L_7CB6		;7522
	ld hl,0ca02h		;7525
	dec (hl)			;7528
	ret nz			;7529
	call L_7633		;752a
	ld hl,0ca02h		;752d
	ld (hl),0f0h		;7530
	jp L_75B0		;7532
L_7535:
	call L_7CB6		;7535
	ld hl,0ca02h		;7538
	dec (hl)			;753b
	ret			;753c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x753d..0x7546  (9 bytes)
DATA_753D:
	defb 0cdh,02ah,076h,0afh,032h,018h,0cah,018h,06ah	; 753d  .*v.2...j

; ======================================================================
; CODIGO 0x7546..0x759b  (85 bytes)
; ======================================================================


L_7546:
	call L_7693		;7546
	call L_762A		;7549
	call L_7613		;754c
	ld a,(0ca18h)		;754f
	and a			;7552
	ret z			;7553
	ld hl,0ca02h		;7554
	ld (hl),03ch		;7557
	jp L_75B0		;7559
L_755C:
	call L_76AD		;755c
	call L_7613		;755f
	ld hl,0ca02h		;7562
	dec (hl)			;7565
	ret nz			;7566
	ld hl,0ca02h		;7567
	ld (hl),03ch		;756a
	jp L_75B0		;756c
L_756F:
	call L_76B6		;756f
	call L_76AD		;7572
	call L_7613		;7575
	ld hl,0ca02h		;7578
	dec (hl)			;757b
	ret nz			;757c
	call L_763A		;757d
	xor a			;7580
	ld (0ca18h),a		;7581
	jp L_75B0		;7584
L_7587:
	call L_76A4		;7587
	call L_76AD		;758a
	call L_7613		;758d
	ld a,(0ca18h)		;7590
	and a			;7593
	ret z			;7594
	call L_765F		;7595
	jp L_75B0		;7598

; ----------------------------------------------------------------------
; DATOS sin identificar  0x759b..0x75b0  (21 bytes)
DATA_759B:
	defb 0cdh,0adh,076h,0cdh,013h,076h,0cdh,0a0h,07ch,03ah,010h,0cah,0a7h,0c8h,0cdh,041h	; 759b  ..v..v..|:.....A
	defb 076h,0afh,032h,018h,0cah	; 75ab

; ======================================================================
; CODIGO 0x75b0..0x7641  (145 bytes)
; ======================================================================


L_75B0:
	ld hl,0ca01h		;75b0
	inc (hl)			;75b3
	ret			;75b4
L_75B5:
	call L_76A4		;75b5
	call L_76AD		;75b8
	call L_7613		;75bb
	ld a,(0ca18h)		;75be
	and a			;75c1
	ret z			;75c2
	call L_7657		;75c3
	jp L_75B0		;75c6
L_75C9:
	call L_76AD		;75c9
	call L_7613		;75cc
	call L_7CA0		;75cf
	ld a,(0ca10h)		;75d2
	and a			;75d5
	ret z			;75d6
	call L_7648		;75d7
	xor a			;75da
	ld (0ca18h),a		;75db
	jp L_75B0		;75de
L_75E1:
	call L_766F		;75e1
	call L_76AD		;75e4
	call L_762B		;75e7
	ld a,(0ca18h)		;75ea
	and a			;75ed
	ret z			;75ee
	call L_7667		;75ef
	jp L_75B0		;75f2
L_75F5:
	call L_7CA0		;75f5
	ld a,(0ca10h)		;75f8
	and a			;75fb
	ret z			;75fc
	ld hl,0ca02h		;75fd
	ld (hl),03ch		;7600
	jp L_75B0		;7602
L_7605:
	ld hl,0ca02h		;7605
	dec (hl)			;7608
	ret nz			;7609
	call 0811fh		;760a   ; -> carg1 apaga_pantalla
	ld a,001h		;760d
	ld (0ca00h),a		;760f
	ret			;7612
L_7613:
	ld a,(0c003h)		;7613
	ld b,a			;7616
	and 003h		;7617
	ret nz			;7619
	bit 2,b		;761a
	ld ix,07af9h		;761c
	jr z,L_7626		;7620
	ld ix,07b08h		;7622
L_7626:
	call L_7C6A		;7626
	ret			;7629
L_762A:
	ret			;762a
L_762B:
	ret			;762b
L_762C:
	ld ix,07ac5h		;762c
	jp L_7C6A		;7630
L_7633:
	ld ix,07acdh		;7633
	jp L_7C6A		;7637
L_763A:
	ld ix,07ad5h		;763a
	jp L_7C6A		;763e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7641..0x7648  (7 bytes)
DATA_7641:
	defb 0ddh,021h,0d5h,07ah,0c3h,06ah,07ch	; 7641

; ======================================================================
; CODIGO 0x7648..0x76c5  (125 bytes)
; ======================================================================


L_7648:
	ld ix,07ad5h		;7648
	jp L_7C6A		;764c
L_764F:
	ld hl,07ad5h		;764f
	ld a,01eh		;7652
	jp L_7C95		;7654
L_7657:
	ld hl,07af9h		;7657
	ld a,01eh		;765a
	jp L_7C95		;765c
L_765F:
	ld hl,07af9h		;765f
	ld a,01eh		;7662
	jp L_7C95		;7664
L_7667:
	ld hl,07af9h		;7667
	ld a,028h		;766a
	jp L_7C95		;766c
L_766F:
	ld a,(0ca26h)		;766f
	add a,0f5h		;7672
	ld (0ca26h),a		;7674
	ld a,(0ca24h)		;7677
	add a,0f5h		;767a
	ld (0ca24h),a		;767c
	ld a,(0ca22h)		;767f
	add a,0f5h		;7682
	ld (0ca22h),a		;7684
	ld a,(0ca26h)		;7687
	and 07fh		;768a
	ret nz			;768c
	ld a,001h		;768d
	ld (0ca18h),a		;768f
	ret			;7692
L_7693:
	ld a,(0ca24h)		;7693
	add a,0f5h		;7696
	ld (0ca24h),a		;7698
	and 07fh		;769b
	ret nz			;769d
	ld a,001h		;769e
	ld (0ca18h),a		;76a0
	ret			;76a3
L_76A4:
	ld a,(0ca26h)		;76a4
	add a,0f5h		;76a7
	ld (0ca26h),a		;76a9
	ret			;76ac
L_76AD:
	ld a,(0ca26h)		;76ad
	add a,0fch		;76b0
	ld (0ca26h),a		;76b2
	ret			;76b5
L_76B6:
	ld a,(0ca27h)		;76b6
	add a,0fch		;76b9
	ld (0ca27h),a		;76bb
	ret			;76be
L_76BF:
	ld a,(0ca01h)		;76bf
	call 0807eh		;76c2   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x76c5..0x76d1  (12 bytes)
DATA_76C5:
	defb 0d1h,076h,0d8h,076h,0f9h,076h,002h,077h,00fh,077h,02ch,077h	; 76c5  .v.v.v.w.w,w

; ======================================================================
; CODIGO 0x76d1..0x773f  (110 bytes)
; ======================================================================


L_76D1:
	ld a,085h		;76d1
	call 09003h		;76d3   ; -> son1 entrada_pide
	jr L_7727		;76d6
L_76D8:
	call 0811fh		;76d8   ; -> carg1 apaga_pantalla
	call L_7BED		;76db
	call L_77C5		;76de
	call 08112h		;76e1   ; -> carg1 enciende_pantalla
	ld a,086h		;76e4
	call 09003h		;76e6   ; -> son1 entrada_pide
	ld a,07ch		;76e9
	ld (0ca28h),a		;76eb
	ld a,0a4h		;76ee
	ld (0ca29h),a		;76f0
	xor a			;76f3
	ld (0ca27h),a		;76f4
	jr L_7727		;76f7
L_76F9:
	call L_7337		;76f9
	xor a			;76fc
	ld (0ca18h),a		;76fd
	jr L_7727		;7700
L_7702:
	call L_782A		;7702
	call L_79B6		;7705
	ld a,(0ca18h)		;7708
	and a			;770b
	ret z			;770c
	jr L_7727		;770d
L_770F:
	call L_7CB6		;770f
	call L_7819		;7712
	call L_7875		;7715
	call L_7962		;7718
	jr L_771D		;771b
L_771D:
	ld hl,(0ca04h)		;771d
	dec hl			;7720
	ld (0ca04h),hl		;7721
	ld a,h			;7724
	or l			;7725
	ret nz			;7726
L_7727:
	ld hl,0ca01h		;7727
	inc (hl)			;772a
	ret			;772b
L_772C:
	call 0811fh		;772c   ; -> carg1 apaga_pantalla
	call L_7D06		;772f
	ld a,001h		;7732
	ld (0ca00h),a		;7734
	jr L_7727		;7737
L_7739:
	ld a,(0ca01h)		;7739
	call 0807eh		;773c   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x773f..0x774b  (12 bytes)
DATA_773F:
	defb 04bh,077h,052h,077h,065h,077h,06eh,077h,078h,077h,02ch,077h	; 773f  KwRwewnwxw,w

; ======================================================================
; CODIGO 0x774b..0x7783  (56 bytes)
; ======================================================================


L_774B:
	ld a,085h		;774b
	call 09003h		;774d   ; -> son1 entrada_pide
	jr $-41		;7750
L_7752:
	call 0811fh		;7752   ; -> carg1 apaga_pantalla
	call L_7BED		;7755
	call L_77E7		;7758
	call 08112h		;775b   ; -> carg1 enciende_pantalla
	ld a,086h		;775e
	call 09003h		;7760   ; -> son1 entrada_pide
	jr $-60		;7763
L_7765:
	call L_7337		;7765
	xor a			;7768
	ld (0ca18h),a		;7769
	jr $-69		;776c
L_776E:
	call L_782A		;776e
	ld a,(0ca18h)		;7771
	and a			;7774
	ret z			;7775
	jr $-79		;7776
L_7778:
	call L_7CB6		;7778
	jr $-94		;777b
L_777D:
	ld a,(0ca01h)		;777d
	call 0807eh		;7780   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7783..0x778f  (12 bytes)
DATA_7783:
	defb 08fh,077h,096h,077h,0aah,077h,0b4h,077h,0bfh,077h,02ch,077h	; 7783  .w.w.w.w.w,w

; ======================================================================
; CODIGO 0x778f..0x7866  (215 bytes)
; ======================================================================


L_778F:
	ld a,085h		;778f
	call 09003h		;7791   ; -> son1 entrada_pide
	jr $-109		;7794
L_7796:
	call 0811fh		;7796   ; -> carg1 apaga_pantalla
	call L_7BED		;7799
	call L_7800		;779c
	call 08112h		;779f   ; -> carg1 enciende_pantalla
	ld a,086h		;77a2
	call 09003h		;77a4   ; -> son1 entrada_pide
	jp L_7727		;77a7
L_77AA:
	call L_7337		;77aa
	xor a			;77ad
	ld (0ca18h),a		;77ae
	jp L_7727		;77b1
L_77B4:
	call L_782A		;77b4
	ld a,(0ca18h)		;77b7
	and a			;77ba
	ret z			;77bb
	jp L_7727		;77bc
L_77BF:
	call L_7CB6		;77bf
	jp L_771D		;77c2
L_77C5:
	call 003dbh		;77c5   ; -> demo1a L_03DB
	call L_797E		;77c8
	ld ix,07b17h		;77cb
	call L_7C6A		;77cf
	call L_78AB		;77d2
	call L_784F		;77d5
	ld hl,07b59h		;77d8
	ld a,03ch		;77db
	call L_7C95		;77dd
	ld hl,00708h		;77e0
	ld (0ca04h),hl		;77e3
	ret			;77e6
L_77E7:
	call 003f4h		;77e7   ; -> demo1a L_03F4
	ld ix,07b2dh		;77ea
	call L_7C6A		;77ee
	ld hl,07b7dh		;77f1
	ld a,03ch		;77f4
	call L_7C95		;77f6
	ld hl,00258h		;77f9
	ld (0ca04h),hl		;77fc
	ret			;77ff
L_7800:
	call 0040ah		;7800   ; -> demo1a L_040A
	ld ix,07b43h		;7803
	call L_7C6A		;7807
	ld hl,07ba1h		;780a
	ld a,03ch		;780d
	call L_7C95		;780f
	ld hl,00258h		;7812
	ld (0ca04h),hl		;7815
	ret			;7818
L_7819:
	ld a,(0ca24h)		;7819
	add a,0feh		;781c
	ld (0ca24h),a		;781e
	ld a,(0ca2bh)		;7821
	add a,0ffh		;7824
	ld (0ca2bh),a		;7826
	ret			;7829
L_782A:
	ld a,(0ca26h)		;782a
	add a,004h		;782d
	ld (0ca26h),a		;782f
	ld a,(0ca2bh)		;7832
	add a,004h		;7835
	ld (0ca2bh),a		;7837
	ld a,(0ca22h)		;783a
	add a,004h		;783d
	ld (0ca22h),a		;783f
	ld hl,0ca26h		;7842
	ld a,(hl)			;7845
	cp 080h		;7846
	ret nz			;7848
	ld a,001h		;7849
	ld (0ca18h),a		;784b
	ret			;784e
L_784F:
	ld ix,07866h		;784f
	call L_7C6A		;7853
	call L_798C		;7856
	ld hl,00003h		;7859
	ld (0ca1bh),hl		;785c
	ld hl,00020h		;785f
	ld (0ca1dh),hl		;7862
	ret			;7865

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7866..0x7875  (15 bytes)
DATA_7866:
	defb 002h,000h,000h,080h,000h,020h,080h,007h,000h,080h,080h,080h,020h,080h,007h	; 7866  ..... ...... ..

; ======================================================================
; CODIGO 0x7875..0x78da  (101 bytes)
; ======================================================================


L_7875:
	ld hl,(0ca1bh)		;7875
	ex de,hl			;7878
	ld hl,(0ca1dh)		;7879
	ld a,e			;787c
	ld e,080h		;787d
	ld bc,00420h		;787f
	or 003h		;7882
	call 082ceh		;7884   ; -> carg1 copia
	ld hl,(0ca1bh)		;7887
	ex de,hl			;788a
	ld hl,(0ca1dh)		;788b
	ld a,h			;788e
	add a,004h		;788f
	ld h,a			;7891
	jr nc,L_78A1		;7892
	ld a,l			;7894
	add a,020h		;7895
	cp 080h		;7897
	jr c,L_789C		;7899
	xor a			;789b
L_789C:
	ld l,a			;789c
	ld a,e			;789d
	xor 004h		;789e
	ld e,a			;78a0
L_78A1:
	ld d,h			;78a1
	ex de,hl			;78a2
	ld (0ca1bh),hl		;78a3
	ex de,hl			;78a6
	ld (0ca1dh),hl		;78a7
	ret			;78aa
L_78AB:
	xor a			;78ab
	ld (0faf6h),a		;78ac
	call L_78B6		;78af
	call L_78C3		;78b2
	ret			;78b5
L_78B6:
	ld hl,078e2h		;78b6
	ld de,0f800h		;78b9
	ld bc,00080h		;78bc
	call 08bdeh		;78bf   ; -> carg1 ldirvm
	ret			;78c2
L_78C3:
	ld hl,078dah		;78c3
	ld de,0c780h		;78c6
	ld bc,00004h		;78c9
	ldir		;78cc
	ld hl,0f400h		;78ce
	ld bc,00020h		;78d1
	ld a,00bh		;78d4
	call 08bf1h		;78d6   ; -> carg1 rellena_vram
	ret			;78d9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x78da..0x7962  (136 bytes)
DATA_78DA:
	defb 0b5h,064h,000h,000h,0b5h,092h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78da  .d..............
	defb 030h,030h,030h,030h,030h,030h,000h,000h,000h,000h,030h,030h,030h,030h,000h,000h	; 78ea  000000....0000..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78fa  ................
	defb 000h,000h,0ffh,00fh,00fh,0f0h,0f0h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h	; 790a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,030h,030h,030h,030h,030h,000h	; 791a  .........000000.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 792a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 793a  ................
	defb 000h,000h,040h,040h,040h,040h,040h,000h,000h,000h,0f0h,0ffh,0ffh,0ffh,0ffh,000h	; 794a  ..@@@@@.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 795a  ........

; ======================================================================
; CODIGO 0x7962..0x79ce  (108 bytes)
; ======================================================================


L_7962:
	ld a,(0c003h)		;7962
	ld b,a			;7965
	and 003h		;7966
	ret nz			;7968
	bit 2,b		;7969
	jr z,L_7972		;796b
	ld bc,00008h		;796d
	jr L_7975		;7970
L_7972:
	ld bc,0040ch		;7972
L_7975:
	ld a,b			;7975
	ld (0c782h),a		;7976
	ld a,c			;7979
	ld (0c786h),a		;797a
	ret			;797d
L_797E:
	ld hl,000ach		;797e
	ld bc,00020h		;7981
	ld a,00bh		;7984
	ld d,001h		;7986
	call 08292h		;7988   ; -> carg1 rellena
	ret			;798b
L_798C:
	ld hl,000a0h		;798c
	ld bc,00008h		;798f
	ld a,004h		;7992
	ld d,001h		;7994
	call 08292h		;7996   ; -> carg1 rellena
	xor a			;7999
	ld (0faf6h),a		;799a
	ld de,0d400h		;799d
	ld b,010h		;79a0
L_79A2:
	push bc			;79a2
	push de			;79a3
	ld hl,L_79C8		;79a4
	ld b,002h		;79a7
	call 08456h		;79a9   ; -> carg1 copia_bloques
	pop de			;79ac
	ld hl,00004h		;79ad
	add hl,de			;79b0
	ex de,hl			;79b1
	pop bc			;79b2
	djnz L_79A2		;79b3
	ret			;79b5
L_79B6:
	ld a,(0ca23h)		;79b6
	add a,a			;79b9
	ld h,a			;79ba
	ld l,0a0h		;79bb
	ld d,h			;79bd
	ld e,l			;79be
	ld bc,0042ch		;79bf
	ld a,001h		;79c2
	call 082ceh		;79c4   ; -> carg1 copia
	ret			;79c7
L_79C8:
	ld a,(0ca01h)		;79c8
	call 0807eh		;79cb   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x79ce..0x79d4  (6 bytes)
DATA_79CE:
	defb 0d4h,079h,0eeh,079h,0fdh,079h	; 79ce

; ======================================================================
; CODIGO 0x79d4..0x7a95  (193 bytes)
; ======================================================================


L_79D4:
	call 0811fh		;79d4   ; -> carg1 apaga_pantalla
	call 003c9h		;79d7   ; -> demo1a L_03C9
	call L_7A03		;79da
	call L_7A0F		;79dd
	call 08112h		;79e0   ; -> carg1 enciende_pantalla
	ld hl,00384h		;79e3
	ld (0ca02h),hl		;79e6
L_79E9:
	ld hl,0ca01h		;79e9
	inc (hl)			;79ec
	ret			;79ed
L_79EE:
	call L_7A2B		;79ee
	ld hl,(0ca02h)		;79f1
	dec hl			;79f4
	ld (0ca02h),hl		;79f5
	ld a,l			;79f8
	or h			;79f9
	ret nz			;79fa
	jr L_79E9		;79fb
L_79FD:
	ld a,001h		;79fd
	ld (0ca00h),a		;79ff
	ret			;7a02
L_7A03:
	ld hl,07a95h		;7a03
	ld de,0cb00h		;7a06
	ld bc,00030h		;7a09
	ldir		;7a0c
	ret			;7a0e
L_7A0F:
	xor a			;7a0f
	ld hl,0cb00h		;7a10
	ld b,010h		;7a13
L_7A15:
	push bc			;7a15
	push af			;7a16
	push hl			;7a17
	ld (0d000h),a		;7a18
	ld (0d001h),hl		;7a1b
	call L_7A74		;7a1e
	pop hl			;7a21
	inc hl			;7a22
	inc hl			;7a23
	inc hl			;7a24
	pop af			;7a25
	inc a			;7a26
	pop bc			;7a27
	djnz L_7A15		;7a28
	ret			;7a2a
L_7A2B:
	ld a,(0ca02h)		;7a2b
	rra			;7a2e
	ret c			;7a2f
	and 00fh		;7a30
	ret z			;7a32
	call L_7A3A		;7a33
	call L_7A74		;7a36
	ret			;7a39
L_7A3A:
	ld (0d000h),a		;7a3a
	ld b,a			;7a3d
	add a,a			;7a3e
	add a,b			;7a3f
	ld hl,07a95h		;7a40
	call 08074h		;7a43   ; -> carg1 suma_hl
	push hl			;7a46
	ld a,(0d000h)		;7a47
	ld b,a			;7a4a
	add a,a			;7a4b
	add a,b			;7a4c
	ld hl,0cb00h		;7a4d
	call 08074h		;7a50   ; -> carg1 suma_hl
	ld (0d001h),hl		;7a53
	pop de			;7a56
	ld b,003h		;7a57
L_7A59:
	push bc			;7a59
	ld a,(de)			;7a5a
	rra			;7a5b
	rra			;7a5c
	rra			;7a5d
	rra			;7a5e
	and 00fh		;7a5f
	ld c,a			;7a61
	ld a,(hl)			;7a62
	ld b,a			;7a63
	and 0f0h		;7a64
	jr z,L_7A6E		;7a66
	ld a,b			;7a68
	sub c			;7a69
	jr nc,L_7A6D		;7a6a
	xor a			;7a6c
L_7A6D:
	ld (hl),a			;7a6d
L_7A6E:
	inc hl			;7a6e
	inc de			;7a6f
	pop bc			;7a70
	djnz L_7A59		;7a71
	ret			;7a73
L_7A74:
	ld hl,(0d001h)		;7a74
	ld a,(hl)			;7a77
	and 0f0h		;7a78
	ld b,a			;7a7a
	inc hl			;7a7b
	ld a,(hl)			;7a7c   ; el byte
	rra			;7a7d   ; los 4 bits altos
	rra			;7a7e
	rra			;7a7f
	rra			;7a80
	and 00fh		;7a81
	or b			;7a83
	ld d,a			;7a84
	inc hl			;7a85
	ld a,(hl)			;7a86
	rra			;7a87
	rra			;7a88
	rra			;7a89
	rra			;7a8a
	and 00fh		;7a8b
	ld e,a			;7a8d
	ld a,(0d000h)		;7a8e
	call 0814ah		;7a91   ; -> carg1 pon_color
	ret			;7a94

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7a95..0x7bc5  (304 bytes)
DATA_7A95:
	defb 020h,040h,060h,030h,050h,000h,040h,050h,000h,050h,040h,000h,060h,030h,040h,070h	; 7a95   @`0P.@P.P@.`0@p
	defb 020h,040h,060h,000h,040h,030h,000h,040h,020h,000h,040h,020h,060h,000h,000h,070h	; 7aa5   @`.@0.@ .@ `..p
	defb 040h,000h,030h,040h,000h,020h,040h,010h,000h,040h,010h,000h,040h,000h,020h,040h	; 7ab5  @.0@. @..@..@. @
	defb 001h,000h,000h,074h,034h,050h,0a0h,008h,001h,090h,000h,030h,000h,030h,000h,008h	; 7ac5  ...t4P.....0.0..
	defb 004h,000h,0a0h,084h,06ch,018h,020h,008h,004h,000h,0c0h,084h,06ch,018h,020h,008h	; 7ad5  ....l. .....l. .
	defb 004h,000h,0e0h,084h,06ch,018h,020h,008h,004h,018h,0a0h,084h,06ch,018h,020h,008h	; 7ae5  ....l. .....l. .
	defb 000h,0d5h,07ah,004h,002h,018h,0c0h,040h,040h,018h,020h,008h,030h,0a0h,040h,0b8h	; 7af5  ..z....@@. .0.@.
	defb 018h,020h,008h,002h,018h,0e0h,040h,040h,018h,020h,008h,030h,0c0h,040h,0b8h,018h	; 7b05  . ....@@. .0.@..
	defb 020h,008h,003h,000h,000h,008h,068h,070h,070h,006h,030h,0a0h,018h,018h,048h,048h	; 7b15   .....hpp.0...HH
	defb 006h,080h,000h,0b0h,05ch,018h,050h,006h,003h,000h,000h,008h,04ch,070h,070h,006h	; 7b25  ....\.P.....Lpp.
	defb 060h,0a8h,090h,030h,010h,058h,006h,070h,0a8h,090h,088h,010h,050h,006h,003h,000h	; 7b35  `..0.X.p....P...
	defb 000h,008h,04ch,070h,070h,006h,060h,0a8h,090h,034h,010h,058h,006h,070h,0a8h,090h	; 7b45  ..Lpp.`..4.X.p..
	defb 08ch,010h,048h,006h,03ch,000h,080h,008h,088h,030h,038h,006h,028h,000h,0b8h,008h	; 7b55  ..H.<....08.(...
	defb 088h,030h,048h,006h,028h,030h,080h,008h,080h,028h,020h,006h,028h,058h,080h,008h	; 7b65  .0H.(0...( .(X..
	defb 080h,028h,020h,006h,000h,069h,07bh,028h,03ch,000h,080h,008h,05ch,040h,040h,006h	; 7b75  .( ..i{(<...\@@.
	defb 028h,000h,0c0h,008h,05ch,030h,040h,006h,028h,040h,080h,008h,084h,028h,028h,006h	; 7b85  (...\0@.(@...((.
	defb 028h,030h,0c0h,008h,084h,028h,028h,006h,000h,08dh,07bh,028h,03ch,000h,080h,008h	; 7b95  (0...((...{(<...
	defb 05ch,040h,040h,006h,028h,000h,0c0h,008h,05ch,030h,040h,006h,028h,040h,080h,008h	; 7ba5  \@@.(...\0@.(@..
	defb 084h,028h,028h,006h,028h,030h,0c0h,008h,084h,028h,028h,006h,000h,0b1h,07bh,028h	; 7bb5  .((.(0...((...{(

; ======================================================================
; CODIGO 0x7bc5..0x7c07  (66 bytes)
; ======================================================================


L_7BC5:
	ld d,a			;7bc5
	ld hl,00000h		;7bc6
	ld bc,00000h		;7bc9
	ld a,000h		;7bcc
	call 08292h		;7bce   ; -> carg1 rellena
	ld b,000h		;7bd1
	ld c,017h		;7bd3
	call 08c6bh		;7bd5   ; -> carg1 escribe_reg
	ret			;7bd8
L_7BD9:
	call L_7C23		;7bd9
	ld a,002h		;7bdc
	call L_7BC5		;7bde
	ld a,003h		;7be1
	call L_7BC5		;7be3
	ret			;7be6
L_7BE7:
	call L_7C23		;7be7
	xor a			;7bea
	jr L_7BC5		;7beb
L_7BED:
	call L_7BE7		;7bed
	jr L_7BF2		;7bf0
L_7BF2:
	ld hl,00000h		;7bf2
	ld bc,000d4h		;7bf5
	ld a,000h		;7bf8
	ld d,001h		;7bfa
	call 08292h		;7bfc   ; -> carg1 rellena
	ld b,000h		;7bff
	ld c,017h		;7c01
	call 08c6bh		;7c03   ; -> carg1 escribe_reg
	ret			;7c06

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7c07..0x7c23  (28 bytes)
DATA_7C07:
	defb 0cdh,023h,07ch,03eh,003h,0cdh,0c5h,07bh,03eh,002h,0cdh,0c5h,07bh,0cdh,0f2h,07bh	; 7c07  .#|>...{>...{..{
	defb 0afh,018h,0abh,0cdh,023h,07ch,0cdh,0f2h,07bh,0afh,018h,0a2h	; 7c17  ....#|..{...

; ======================================================================
; CODIGO 0x7c23..0x7c39  (22 bytes)
; ======================================================================


L_7C23:
	ld hl,0c780h		;7c23
	ld a,0e0h		;7c26
	ld b,020h		;7c28
L_7C2A:
	ld (hl),a			;7c2a
	inc hl			;7c2b
	inc hl			;7c2c
	inc hl			;7c2d
	inc hl			;7c2e
	djnz L_7C2A		;7c2f
	ret			;7c31
L_7C32:
	ld hl,07c39h		;7c32
	call 08198h		;7c35   ; -> carg1 paleta_lista
	ret			;7c38

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7c39..0x7c6a  (49 bytes)
DATA_7C39:
	defb 000h,000h,000h,001h,063h,003h,002h,037h,004h,003h,074h,004h,004h,055h,005h,005h	; 7c39  ....c..7..t..U..
	defb 007h,000h,006h,023h,002h,007h,050h,000h,008h,030h,000h,009h,003h,000h,00ah,070h	; 7c49  ...#..P..0.....p
	defb 004h,00bh,077h,007h,00ch,041h,002h,00dh,070h,007h,00eh,033h,003h,00fh,000h,000h	; 7c59  ..w..A..p..3....
	defb 0ffh	; 7c69

; ======================================================================
; CODIGO 0x7c6a..0x7ced  (131 bytes)
; ======================================================================


L_7C6A:
	ld b,(ix+000h)		;7c6a
	inc ix		;7c6d
L_7C6F:
	push ix		;7c6f
	push bc			;7c71
	ld l,(ix+000h)		;7c72
	ld h,(ix+001h)		;7c75
	ld e,(ix+002h)		;7c78
	ld d,(ix+003h)		;7c7b
	ld c,(ix+004h)		;7c7e
	ld b,(ix+005h)		;7c81
	ld a,(ix+006h)		;7c84
	call 082ceh		;7c87   ; -> carg1 copia
	pop bc			;7c8a
	pop ix		;7c8b
	ld de,00007h		;7c8d
	add ix,de		;7c90
	djnz L_7C6F		;7c92
	ret			;7c94
L_7C95:
	ld (0ca11h),a		;7c95
	xor a			;7c98
	ld (0ca10h),a		;7c99
	ld (0ca12h),hl		;7c9c
	ret			;7c9f
L_7CA0:
	xor a			;7ca0
	ld (0ca14h),a		;7ca1
	ld hl,0ca11h		;7ca4
	dec (hl)			;7ca7
	ret nz			;7ca8
	ld a,001h		;7ca9
	ld (0ca14h),a		;7cab
	call L_7CD3		;7cae
	ret z			;7cb1
	ld (0ca10h),a		;7cb2
	ret			;7cb5
L_7CB6:
	xor a			;7cb6
	ld (0ca14h),a		;7cb7
	ld hl,0ca11h		;7cba
	dec (hl)			;7cbd
	ret nz			;7cbe
	ld a,001h		;7cbf
	ld (0ca14h),a		;7cc1
	call L_7CD3		;7cc4
	ret z			;7cc7
	ld l,(ix+001h)		;7cc8
	ld h,(ix+002h)		;7ccb
	ld a,(ix+003h)		;7cce
	jr L_7C95		;7cd1
L_7CD3:
	ld ix,(0ca12h)		;7cd3
	ld a,(ix+000h)		;7cd7
	and a			;7cda
	jr z,$+41		;7cdb
	ld (0ca11h),a		;7cdd
	inc ix		;7ce0
	ld b,001h		;7ce2
	call L_7C6F		;7ce4
	ld (0ca12h),ix		;7ce7
	xor a			;7ceb
	ret			;7cec

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7ced..0x7d04  (23 bytes)
DATA_7CED:
	defb 0ddh,02ah,012h,0cah,0ddh,07eh,000h,0a7h,028h,00dh,032h,011h,0cah,0ddh,023h,0cdh	; 7ced  .*...~..(.2...#.
	defb 06ah,07ch,0ddh,022h,012h,0cah,0c9h	; 7cfd

; ======================================================================
; CODIGO 0x7d04..0x7d26  (34 bytes)
; ======================================================================


L_7D04:
	inc a			;7d04
	ret			;7d05
L_7D06:
	ld hl,00000h		;7d06
	ld (0ca25h),hl		;7d09
	ld (0ca23h),hl		;7d0c
	ld (0ca21h),hl		;7d0f
	ld a,(0c02fh)		;7d12
	inc a			;7d15
	ld c,a			;7d16
	xor a			;7d17
	out (c),a		;7d18
	ld a,09ah		;7d1a
	out (c),a		;7d1c
	xor a			;7d1e
	out (c),a		;7d1f
	ld a,09bh		;7d21
	out (c),a		;7d23
	ret			;7d25

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7d26..0x8000  (730 bytes)
DATA_7D26:
	defb 047h,03ah,007h,0c0h,01fh,030h,001h,005h,01fh,030h,001h,004h,078h,0c9h,047h,03ah	; 7d26  G:...0...0..x.G:
	defb 007h,0c0h,01fh,0dch,042h,07dh,01fh,0dch,045h,07dh,078h,0c9h,006h,001h,0c9h,006h	; 7d36  ....B}..E}x.....
	defb 000h,0c9h,047h,03ah,007h,0c0h,01fh,01fh,018h,0dah,03ah,047h,0c0h,0a7h,0c0h,03ah	; 7d46  ..G:......:G...:
	defb 039h,0c0h,0feh,00fh,0c8h,0cdh,0bbh,07dh,021h,06dh,07dh,0cdh,095h,084h,03eh,001h	; 7d56  9......}!m}...>.
	defb 032h,058h,0c0h,0cdh,0aah,07dh,0c9h,080h,090h,043h,04fh,04eh,054h,049h,04eh,055h	; 7d66  2X...}...CONTINU
	defb 045h,0feh,080h,098h,045h,04eh,044h,0ffh,03ah,047h,0c0h,0a7h,0c0h,03ah,039h,0c0h	; 7d76  E...END.:G...:9.
	defb 0feh,00fh,0c8h,03ah,058h,0c0h,0cdh,096h,07dh,032h,058h,0c0h,0cdh,0aah,07dh,0c9h	; 7d86  ...:X...}2X...}.
	defb 047h,03ah,007h,0c0h,01fh,0dch,0a4h,07dh,01fh,0dch,0a7h,07dh,078h,0c9h,006h,001h	; 7d96  G:.....}...}x...
	defb 0c9h,006h,000h,0c9h,03ah,058h,0c0h,021h,0b7h,07dh,0cdh,06bh,080h,022h,080h,0c7h	; 7da6  ....:X.!.}.k."..
	defb 0c9h,098h,080h,090h,080h,0afh,032h,0f6h,0fah,021h,0e6h,07dh,011h,000h,0f8h,001h	; 7db6  ......2..!.}....
	defb 020h,000h,0cdh,0deh,08bh,021h,0e2h,07dh,011h,080h,0c7h,001h,004h,000h,0edh,0b0h	; 7dc6   ....!.}........
	defb 021h,000h,0f4h,001h,010h,000h,03eh,00fh,0cdh,0f1h,08bh,0c9h,0e0h,000h,000h,000h	; 7dd6  !.....>.........
	defb 080h,0c0h,0e0h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7de6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7df6  ................
	defb 011h,011h,011h,021h,011h,011h,011h,021h,010h,000h,000h,000h,000h,0aah,0aah,0aah	; 7e06  ...!...!........
	defb 0aah,0abh,0bbh,0bbh,0bbh,0bbh,0bch,000h,000h,000h,012h,021h,011h,022h,022h,021h	; 7e16  ...........!.""!
	defb 011h,021h,011h,023h,011h,011h,011h,012h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e26  .!.#............
	defb 000h,00ah,0aah,0aah,0aah,0aah,0a0h,000h,000h,000h,032h,022h,012h,023h,011h,032h	; 7e36  ..........2".#.2
	defb 021h,022h,012h,012h,011h,011h,011h,012h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e46  !"..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,033h,022h,022h,031h,011h,013h	; 7e56  ..........3""1..
	defb 022h,022h,012h,012h,011h,011h,011h,012h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e66  ""..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,033h,033h,022h,033h,033h,033h	; 7e76  ..........33"333
	defb 032h,022h,032h,012h,011h,011h,011h,012h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e86  2"2.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,033h,033h,033h,043h,033h,033h	; 7e96  ..........333C33
	defb 034h,033h,032h,021h,011h,011h,011h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ea6  432!............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,022h,033h,033h,044h,04fh,0ffh	; 7eb6  .........."33DO.
	defb 044h,033h,032h,011h,011h,011h,011h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ec6  D32.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,022h,023h,044h,04fh,0ffh	; 7ed6  ..........."#DO.
	defb 044h,022h,021h,011h,011h,011h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ee6  D"!.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,012h,033h,033h,033h	; 7ef6  .............333
	defb 033h,011h,011h,011h,011h,011h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f06  3...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h,011h	; 7f16  ................
	defb 011h,011h,011h,011h,011h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h,011h	; 7f36  ................
	defb 011h,011h,011h,011h,011h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h	; 7f56  ................
	defb 011h,011h,011h,011h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h	; 7f76  ................
	defb 011h,011h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fa6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fc6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fe6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ff6  ..........
