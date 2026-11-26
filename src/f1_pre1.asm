; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - pre1 (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l4040h:	equ 0x04040

; ======================================================================
; CODIGO 0x4000..0x4006  (6 bytes)
; ======================================================================


L_4000:
	ld a,(0c00fh)		;4000
	call 0807eh		;4003   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4006..0x400c  (6 bytes)
DATA_4006:
	defb 00ch,040h,014h,040h,022h,040h	; 4006

; ======================================================================
; CODIGO 0x400c..0x4098  (140 bytes)
; ======================================================================


L_400C:
	call L_402C		;400c
L_400F:
	ld hl,0c00fh		;400f
	inc (hl)			;4012
	ret			;4013
L_4014:
	call L_40A8		;4014
	ld a,(0cf02h)		;4017
	and a			;401a
	ret z			;401b
	xor a			;401c
	ld (0c004h),a		;401d
	jr L_400F		;4020
L_4022:
	ld hl,0c004h		;4022
	dec (hl)			;4025
	ret nz			;4026
	xor a			;4027
	ld (0c010h),a		;4028
	ret			;402b
L_402C:
	xor a			;402c
	ld (0cf02h),a		;402d
	call 0811fh		;4030   ; -> carg1 apaga_pantalla
	call 08164h		;4033   ; -> carg1 paleta_inicial
	ld hl,04098h		;4036
	call 08198h		;4039   ; -> carg1 paleta_lista
	ld b,00fh		;403c
	ld c,007h		;403e
L_4040:
	call 08c6bh		;4040   ; -> carg1 escribe_reg
	ld hl,00000h		;4043
	ld bc,00000h		;4046
	xor a			;4049
	ld (0faf6h),a		;404a
	call 08bf1h		;404d   ; -> carg1 rellena_vram
	ld hl,02840h		;4050
	ld bc,0a848h		;4053
	xor a			;4056
	ld d,001h		;4057
	call 08292h		;4059   ; -> carg1 rellena
	ld hl,0412ch		;405c
	ld de,008d4h		;405f
	ld bc,00d01h		;4062
	call 083f1h		;4065   ; -> carg1 pinta_letras
	ld hl,04194h		;4068
	ld de,070d4h		;406b
	ld bc,00d02h		;406e
	call 083f1h		;4071   ; -> carg1 pinta_letras
	ld hl,041fch		;4074
	ld de,0d8d4h		;4077
	ld bc,01a03h		;407a
	call 083f1h		;407d   ; -> carg1 pinta_letras
	ld de,l4040h		;4080
	ld hl,040ebh		;4083
	call L_40CB		;4086
	call 08112h		;4089   ; -> carg1 enciende_pantalla
	ld hl,0cf00h		;408c
	ld (hl),03ch		;408f
	inc hl			;4091
	ld (hl),031h		;4092
	inc hl			;4094
	ld (hl),000h		;4095
	ret			;4097

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4098..0x40a8  (16 bytes)
DATA_4098:
	defb 000h,000h,000h,001h,070h,003h,002h,060h,001h,003h,044h,004h,00fh,077h,007h,0ffh	; 4098  ....p..`..D..w..

; ======================================================================
; CODIGO 0x40a8..0x40eb  (67 bytes)
; ======================================================================


L_40A8:
	ld hl,0cf00h		;40a8
	dec (hl)			;40ab
	ld a,(hl)			;40ac
	and 001h		;40ad
	ret nz			;40af
	inc hl			;40b0
	dec (hl)			;40b1
	jr nz,L_40BA		;40b2
	ld a,001h		;40b4
	ld (0cf02h),a		;40b6
	ret			;40b9
L_40BA:
	ld a,031h		;40ba
	sub (hl)			;40bc
	ld c,a			;40bd
	ld b,0a8h		;40be
	ld hl,02840h		;40c0
	ld de,02840h		;40c3
	ld a,001h		;40c6
	jp 082ceh		;40c8   ; -> carg1 copia
L_40CB:
	push de			;40cb
L_40CC:
	ld a,(hl)			;40cc
	inc hl			;40cd
	ld c,a			;40ce
	inc a			;40cf
	jr z,L_40E9		;40d0
	inc a			;40d2
	jr nz,L_40E0		;40d3
	pop de			;40d5
	ld a,(hl)			;40d6
	inc hl			;40d7
	add a,d			;40d8
	ld d,a			;40d9
	ld a,008h		;40da
	add a,e			;40dc
	ld e,a			;40dd
	jr L_40CB		;40de
L_40E0:
	ld a,c			;40e0
	call 084edh		;40e1   ; -> carg1 pinta_caracter_p1
	call 0850fh		;40e4   ; -> carg1 avanza_letra
	jr L_40CC		;40e7
L_40E9:
	pop de			;40e9
	ret			;40ea

; ----------------------------------------------------------------------
; DATOS sin identificar  0x40eb..0x4400  (789 bytes)
DATA_40EB:
	defb 001h,002h,003h,0feh,0f8h,004h,005h,006h,007h,0feh,0f0h,008h,009h,00ah,00bh,00eh	; 40eb  ................
	defb 00fh,010h,011h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,0feh	; 40fb  ........ !"#$%&.
	defb 000h,00ch,002h,00dh,012h,013h,014h,015h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh	; 410b  ........'()*+,-.
	defb 02fh,030h,031h,032h,033h,034h,0feh,010h,016h,019h,017h,0feh,0f8h,018h,019h,01ah	; 411b  /01234..........
	defb 0ffh,007h,007h,00fh,00fh,00fh,01fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 412b  ........?.......
	defb 0ffh,0f8h,0f8h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,001h,003h,00fh	; 413b  ................
	defb 07fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h	; 414b  .?..............
	defb 0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh	; 415b  ................
	defb 00fh,00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f8h	; 416b  ..?.............
	defb 0f0h,0f8h,0c0h,000h,000h,000h,000h,000h,000h,01fh,01fh,01fh,03fh,03fh,03fh,07fh	; 417b  ............???.
	defb 07fh,0f0h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,001h,001h	; 418b  ................
	defb 003h,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh	; 419b  ................
	defb 0fch,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41ab  ................
	defb 007h,003h,007h,007h,00fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41bb  ......?.........
	defb 0f8h,0fch,0f8h,0f8h,0f0h,0e0h,0c0h,000h,000h,000h,003h,00fh,01fh,03fh,07fh,0ffh	; 41cb  .............?..
	defb 0ffh,0ffh,0fch,0f0h,0e0h,0c0h,080h,080h,000h,001h,001h,001h,003h,003h,003h,007h	; 41db  ................
	defb 007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0fch,0fch,0f8h	; 41eb  ................
	defb 0f8h,03ch,03ch,078h,078h,079h,0f3h,0f7h,0ffh,01fh,03eh,07ch,0f9h,0f3h,0e3h,0c3h	; 41fb  .<<xxy....>|....
	defb 087h,01fh,07fh,0f8h,0f0h,0e0h,0e0h,0c0h,0c0h,0c0h,0f0h,0f8h,078h,078h,079h,079h	; 420b  ............xxyy
	defb 079h,07fh,07fh,0ffh,0f7h,0f7h,0e7h,0e7h,0e7h,00fh,00fh,01eh,01eh,01eh,03ch,03ch	; 421b  y.............<<
	defb 03ch,003h,007h,00fh,00eh,01eh,03ch,038h,078h,0e0h,0e0h,0e0h,0e0h,0e0h,0e1h,0e1h	; 422b  <.....<8x.......
	defb 0e1h,07eh,07eh,0feh,0f6h,0f6h,0eeh,0eeh,0eeh,00fh,00fh,01fh,01dh,03dh,03bh,07bh	; 423b  .~~..........=.{
	defb 073h,0f1h,0f1h,0e3h,0e3h,0e3h,0c7h,0c7h,0c7h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h	; 424b  s...............
	defb 080h,001h,001h,001h,003h,003h,003h,007h,007h,0efh,0e7h,0e7h,0c7h,0c7h,0c3h,083h	; 425b  ................
	defb 083h,087h,087h,087h,0c7h,0c7h,0c7h,0e3h,0e0h,080h,080h,081h,081h,083h,0c7h,0ffh	; 426b  ................
	defb 0feh,0fbh,0f3h,0f3h,0f7h,0e7h,0c7h,08fh,00fh,0c7h,0c7h,0c7h,087h,087h,087h,007h	; 427b  ................
	defb 007h,078h,078h,079h,0f1h,0f3h,0f7h,0e7h,0efh,070h,0f0h,0ffh,0ffh,0ffh,080h,080h	; 428b  .xxy.....p......
	defb 000h,0e3h,0e3h,0e3h,0e7h,0e7h,0e7h,0efh,0efh,0ceh,0ceh,0cfh,08fh,08fh,08fh,00fh	; 429b  ................
	defb 00fh,0f7h,0e7h,0c7h,0cfh,08fh,08fh,01eh,01eh,08fh,08fh,08fh,01eh,01eh,01eh,03ch	; 42ab  ...............<
	defb 03ch,007h,008h,017h,014h,017h,014h,008h,007h,080h,040h,020h,0a0h,020h,0a0h,040h	; 42bb  <.........@ . .@
	defb 080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 42cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 42db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 42eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 430b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 431b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 432b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 433b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 434b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 435b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 436b  ................
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 437b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 438b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 439b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 43ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 43bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 43cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 43db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 43eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 43fb
