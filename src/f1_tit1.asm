; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - tit1 (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l0219h:	equ 0x00219

; ======================================================================
; CODIGO 0x0200..0x0206  (6 bytes)
; ======================================================================


L_0200:
	ld a,(0c00fh)		;0200
	call 0807eh		;0203   ; -> carg1 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0206..0x0210  (10 bytes)
DATA_0206:
	defb 010h,002h,033h,002h,03ah,002h,043h,002h,056h,002h	; 0206  ..3.:.C.V.

; ======================================================================
; CODIGO 0x0210..0x02b8  (168 bytes)
; ======================================================================


L_0210:
	call 0811fh		;0210   ; -> carg1 apaga_pantalla
	call L_0266		;0213
	call L_0311		;0216
L_0219:
	ld a,002h		;0219
	call 08940h		;021b   ; -> carg1 lee_extra
	ld a,0c3h		;021e
	ld (09003h),a		;0220
	ld a,(0f3e0h)		;0223
	or 040h		;0226
	ld b,a			;0228
	ld c,001h		;0229
	call 08c6bh		;022b   ; -> carg1 escribe_reg
L_022E:
	ld hl,0c00fh		;022e
	inc (hl)			;0231
	ret			;0232
L_0233:
	ld a,003h		;0233
	call 09003h		;0235   ; -> son1 L_9003
	jr L_022E		;0238
L_023A:
	call L_028D		;023a
	xor a			;023d
	ld (0c004h),a		;023e
	jr L_022E		;0241
L_0243:
	ld a,(0c003h)		;0243
	rra			;0246
	ret nc			;0247
	ld hl,0c004h		;0248
	dec (hl)			;024b
	ret nz			;024c
	call L_02E9		;024d
	xor a			;0250
	ld (0c004h),a		;0251
	jr L_022E		;0254
L_0256:
	ld a,(0c003h)		;0256
	rra			;0259
	ret nc			;025a
	ld hl,0c004h		;025b
	dec (hl)			;025e
	ret nz			;025f
	ld a,002h		;0260
	ld (0c00fh),a		;0262
	ret			;0265
L_0266:
	call 08134h		;0266   ; -> carg1 apaga_sprites
	ld a,002h		;0269
	ld (0faf6h),a		;026b
	ld hl,00000h		;026e
	ld bc,00000h		;0271
	xor a			;0274
	call 08bf1h		;0275   ; -> carg1 rellena_vram
	ld hl,00000h		;0278
	ld bc,00000h		;027b
	xor a			;027e
	ld (0faf6h),a		;027f
	call 08bf1h		;0282   ; -> carg1 rellena_vram
	xor a			;0285
	ld (0f3ebh),a		;0286
	call 08021h		;0289   ; -> carg1 chgclr
	ret			;028c
L_028D:
	ld hl,002b8h		;028d
	call 08198h		;0290   ; -> carg1 paleta_lista
	ld a,(0f3dfh)		;0293
	res 3,a		;0296
	or 006h		;0298
	ld b,a			;029a
	ld c,000h		;029b
	call 08c6bh		;029d   ; -> carg1 escribe_reg
	ld a,(0f3e0h)		;02a0
	and 063h		;02a3
	ld b,a			;02a5
	ld c,001h		;02a6
	call 08c6bh		;02a8   ; -> carg1 escribe_reg
	ld bc,l0219h		;02ab
	call 08c6bh		;02ae   ; -> carg1 escribe_reg
	ld bc,07f02h		;02b1
	call 08c6bh		;02b4   ; -> carg1 escribe_reg
	ret			;02b7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02b8..0x02e9  (49 bytes)
DATA_02B8:
	defb 000h,000h,000h,001h,063h,003h,002h,070h,000h,003h,040h,000h,004h,037h,004h,005h	; 02b8  ....c..p..@..7..
	defb 007h,000h,006h,003h,000h,007h,070h,007h,008h,050h,004h,009h,030h,002h,00ah,020h	; 02c8  ......p..P..0..
	defb 001h,00bh,077h,007h,00ch,056h,005h,00dh,034h,003h,00eh,023h,002h,00fh,000h,000h	; 02d8  ..w..V..4..#....
	defb 0ffh	; 02e8

; ======================================================================
; CODIGO 0x02e9..0x0321  (56 bytes)
; ======================================================================


L_02E9:
	ld a,(0f3dfh)		;02e9
	and 07eh		;02ec
	or 00eh		;02ee
	ld b,a			;02f0
	ld c,000h		;02f1
	call 08c6bh		;02f3   ; -> carg1 escribe_reg
	ld a,(0f3e0h)		;02f6
	and 063h		;02f9
	ld b,a			;02fb
	ld c,001h		;02fc
	call 08c6bh		;02fe   ; -> carg1 escribe_reg
	ld bc,00a19h		;0301
	call 08c6bh		;0304   ; -> carg1 escribe_reg
	ld bc,01f02h		;0307
	call 08c6bh		;030a   ; -> carg1 escribe_reg
	call 08134h		;030d   ; -> carg1 apaga_sprites
	ret			;0310
L_0311:
	call L_0341		;0311
	call L_03B8		;0314
	call 08d78h		;0317   ; -> carg1 fuente_11
	ld hl,00321h		;031a
	call L_03F6		;031d
	ret			;0320

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0321..0x0341  (32 bytes)
DATA_0321:
	defb 050h,060h,03ah,031h,039h,038h,038h,000h,04bh,04fh,04eh,041h,04dh,049h,0feh,048h	; 0321  P`:1988.KONAMI.H
	defb 0a0h,050h,055h,053h,048h,000h,053h,050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 0331  .PUSH.SPACE.KEY.

; ======================================================================
; CODIGO 0x0341..0x03fa  (185 bytes)
; ======================================================================


L_0341:
	xor a			;0341
	ld (0faf6h),a		;0342
	ld a,(0f3dfh)		;0345
	and 07eh		;0348
	or 00eh		;034a
	ld b,a			;034c
	ld c,000h		;034d
	call 08c6bh		;034f   ; -> carg1 escribe_reg
	ld a,(0f3e0h)		;0352
	and 063h		;0355
	ld b,a			;0357
	ld c,001h		;0358
	call 08c6bh		;035a   ; -> carg1 escribe_reg
	ld bc,00a19h		;035d
	call 08c6bh		;0360   ; -> carg1 escribe_reg
	ld hl,02000h		;0363
	ld de,00310h		;0366
	call 08913h		;0369   ; -> carg1 lee_4000
	ld hl,04000h		;036c
	ld de,00000h		;036f
	ld bc,04000h		;0372
	call 08bdeh		;0375   ; -> carg1 ldirvm
	ld hl,02000h		;0378
	ld de,00330h		;037b
	call 08913h		;037e   ; -> carg1 lee_4000
	ld hl,04000h		;0381
	ld de,04000h		;0384
	ld bc,04000h		;0387
	call 08bdeh		;038a   ; -> carg1 ldirvm
	ld hl,02000h		;038d
	ld de,00350h		;0390
	call 08913h		;0393   ; -> carg1 lee_4000
	ld hl,04000h		;0396
	ld de,08000h		;0399
	ld bc,04000h		;039c
	call 08bdeh		;039f   ; -> carg1 ldirvm
	ld hl,00b00h		;03a2
	ld de,00370h		;03a5
	call 08913h		;03a8   ; -> carg1 lee_4000
	ld hl,04000h		;03ab
	ld de,0c000h		;03ae
	ld bc,01400h		;03b1
	call 08bdeh		;03b4   ; -> carg1 ldirvm
	ret			;03b7
L_03B8:
	ld bc,00219h		;03b8
	call 08c6bh		;03bb   ; -> carg1 escribe_reg
	ld a,(0f3dfh)		;03be
	res 3,a		;03c1
	or 006h		;03c3
	ld b,a			;03c5
	ld c,000h		;03c6
	call 08c6bh		;03c8   ; -> carg1 escribe_reg
	ld a,(0f3e0h)		;03cb
	and 063h		;03ce
	ld b,a			;03d0
	ld c,001h		;03d1
	call 08c6bh		;03d3   ; -> carg1 escribe_reg
	ld bc,05f02h		;03d6
	call 08c6bh		;03d9   ; -> carg1 escribe_reg
	ld hl,01000h		;03dc
	ld de,00510h		;03df
	call 08913h		;03e2   ; -> carg1 lee_4000
	ld a,003h		;03e5
	ld (0faf6h),a		;03e7
	ld hl,04000h		;03ea
	ld de,08800h		;03ed
	ld b,000h		;03f0
	call 08456h		;03f2   ; -> carg1 copia_bloques
	ret			;03f5
L_03F6:
	ld c,0ffh		;03f6
	jr $+4		;03f8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03fa..0x03fc  (2 bytes)
DATA_03FA:
	defb 00eh,000h	; 03fa

; ======================================================================
; CODIGO 0x03fc..0x042a  (46 bytes)
; ======================================================================


L_03FC:
	ld d,(hl)			;03fc
	inc hl			;03fd
	ld e,(hl)			;03fe
	inc hl			;03ff
L_0400:
	ld a,(hl)			;0400
	inc hl			;0401
	ld b,a			;0402
	inc b			;0403
	ret z			;0404
	inc b			;0405
	jr z,L_03FC		;0406
	cp 030h		;0408
	jr c,L_040E		;040a
	sub 020h		;040c
L_040E:
	and c			;040e
	call L_0418		;040f
	ld a,d			;0412
	add a,008h		;0413
	ld d,a			;0415
	jr L_0400		;0416
L_0418:
	push bc			;0418
	push hl			;0419
	push de			;041a
	call 084ffh		;041b   ; -> carg1 en_fuente
	ld bc,00808h		;041e
	ld a,00dh		;0421
	call 082ceh		;0423   ; -> carg1 copia
	pop de			;0426
	pop hl			;0427
	pop bc			;0428
	ret			;0429

; ----------------------------------------------------------------------
; DATOS sin identificar  0x042a..0x0800  (982 bytes)
DATA_042A:
	defb 0c3h,0a7h,0c8h,021h,000h,0c3h,034h,0afh,032h,001h,0c3h,0c9h,0cdh,00eh,01ch,018h	; 042a  ...!..4.2.......
	defb 0edh,0cdh,061h,01fh,03ah,010h,0c3h,0a7h,0c8h,03eh,007h,032h,00fh,0c0h,0c9h,03ah	; 043a  ..a.:....>.2...:
	defb 000h,0c3h,0cdh,07eh,080h,057h,004h,05dh,004h,062h,004h,067h,004h,0cdh,042h,00ch	; 044a  ...~.W.].b.g..B.
	defb 0c3h,028h,004h,0cdh,00eh,01ch,018h,0c6h,0cdh,061h,01fh,018h,0c1h,018h,0dah,03eh	; 045a  .(.......a.....>
	defb 001h,0cdh,003h,090h,0cdh,01fh,081h,03eh,001h,032h,07eh,0c0h,0afh,032h,018h,0c0h	; 046a  .......>.2~..2..
	defb 0c9h,03ah,001h,0c3h,0cdh,07eh,080h,089h,004h,094h,004h,00ah,005h,033h,005h,03eh	; 047a  .:...~.......3.>
	defb 085h,0cdh,003h,090h,0afh,032h,010h,0c3h,018h,071h,03ah,03bh,0c3h,0a7h,020h,00fh	; 048a  .....2...q:... .
	defb 0cdh,01fh,081h,0cdh,0fch,012h,0cdh,0e5h,005h,0cdh,0c4h,012h,0cdh,012h,081h,03eh	; 049a  ...............>
	defb 086h,0cdh,003h,090h,021h,082h,005h,022h,013h,0c3h,021h,04eh,0c0h,036h,000h,022h	; 04aa  ....!.."..!N.6."
	defb 015h,0c3h,018h,037h,03ah,001h,0c3h,0cdh,07eh,080h,0cah,004h,00ah,005h,033h,005h	; 04ba  ...7:...~.....3.
	defb 021h,063h,005h,022h,013h,0c3h,021h,03bh,0c3h,036h,000h,022h,015h,0c3h,0c3h,0f5h	; 04ca  !c."..!..6."....
	defb 004h,03ah,001h,0c3h,0cdh,07eh,080h,0e7h,004h,00ah,005h,033h,005h,021h,049h,005h	; 04da  .:...~.....3.!I.
	defb 022h,013h,0c3h,021h,03ch,0c3h,036h,000h,022h,015h,0c3h,0afh,032h,010h,0c3h,0cdh	; 04ea  "..!<.6."...2...
	defb 0b3h,012h,02ah,013h,0c3h,0cdh,032h,013h,0cdh,0a1h,005h,021h,001h,0c3h,034h,0c9h	; 04fa  ..*...2....!..4.
	defb 03ah,007h,0c0h,0e6h,030h,020h,016h,02ah,015h,0c3h,07eh,0cdh,02eh,036h,02ah,015h	; 050a  :...0 .*..~..6*.
	defb 0c3h,0beh,0c8h,077h,0cdh,0a1h,005h,03eh,010h,0cdh,003h,090h,0c9h,03eh,011h,0cdh	; 051a  ...w...>.....>..
	defb 003h,090h,03eh,03ch,032h,008h,0c3h,018h,0d2h,0cdh,0b3h,005h,03ah,003h,0c0h,0cbh	; 052a  ..><2.......:...
	defb 057h,0c4h,0a1h,005h,021h,008h,0c3h,035h,0c0h,03eh,001h,032h,010h,0c3h,0c9h,058h	; 053a  W...!..5.>.2...X
	defb 090h,000h,04eh,045h,057h,000h,053h,045h,041h,053h,04fh,04eh,0feh,058h,0a8h,000h	; 054a  ..NEW.SEASON.X..
	defb 043h,04fh,04eh,054h,049h,04eh,055h,045h,0ffh,058h,090h,000h,043h,048h,041h,04eh	; 055a  CONTINUE.X..CHAN
	defb 047h,045h,000h,053h,045h,054h,054h,049h,04eh,047h,0feh,058h,0a8h,000h,04eh,04fh	; 056a  GE.SETTING.X..NO
	defb 000h,043h,048h,041h,04eh,047h,045h,0ffh,058h,090h,000h,050h,052h,041h,043h,054h	; 057a  .CHANGE.X..PRACT
	defb 049h,043h,045h,0feh,058h,0a8h,000h,052h,041h,043h,045h,0ffh,030h,060h,059h,045h	; 058a  ICE.X..RACE.0`YE
	defb 053h,0feh,030h,070h,04eh,04fh,0ffh,02ah,015h,0c3h,07eh,021h,0afh,005h,0cdh,06bh	; 059a  S.0pNO.*..~!...k
	defb 080h,022h,080h,0c7h,0c9h,090h,050h,0a8h,050h,021h,080h,0c7h,036h,0e0h,0c9h,03ah	; 05aa  ."....P.P!..6..:
	defb 001h,0c3h,0cdh,07eh,080h,0c7h,005h,0d1h,005h,0d4h,005h,0dah,005h,0afh,032h,010h	; 05ba  ...~..........2.
	defb 0c3h,0cdh,0b3h,012h,0c3h,005h,005h,0c3h,005h,005h,03eh,001h,032h,010h,0c3h,0c9h	; 05ca  ..........>.2...
	defb 021h,006h,0c3h,035h,0c0h,03eh,001h,032h,010h,0c3h,0c9h,0ddh,021h,0f4h,005h,0cdh	; 05da  !..5.>.2....!...
	defb 033h,008h,0ddh,021h,0fah,005h,0cdh,0c5h,008h,0c9h,030h,000h,000h,000h,000h,0ffh	; 05ea  3..!......0.....
	defb 050h,000h,020h,000h,080h,000h,040h,040h,000h,080h,040h,040h,040h,000h,080h,080h	; 05fa  P. ...@@..@@@...
	defb 040h,040h,000h,080h,0c0h,040h,040h,000h,0c0h,000h,014h,040h,002h,000h,000h,02ch	; 060a  @@...@@....@...,
	defb 040h,000h,0c0h,040h,014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,080h,014h,040h	; 061a  @..@.@...,@....@
	defb 002h,000h,000h,02ch,040h,000h,0c0h,0c0h,014h,040h,0ffh,0ddh,021h,067h,006h,0cdh	; 062a  ...,@....@..!g..
	defb 0c5h,008h,03eh,001h,032h,0f6h,0fah,011h,000h,0d8h,006h,0f2h,0cdh,056h,084h,011h	; 063a  ..>.2........V..
	defb 050h,0a0h,001h,015h,020h,03eh,003h,0cdh,012h,083h,0c9h,0ddh,021h,05bh,007h,03ah	; 064a  P... >......![.:
	defb 051h,0c3h,0a7h,020h,004h,0ddh,021h,087h,007h,0cdh,0c5h,008h,0c9h,0f0h,001h,020h	; 065a  Q.. ..!........
	defb 000h,000h,000h,040h,040h,000h,000h,040h,040h,040h,000h,000h,080h,040h,040h,000h	; 066a  ...@@..@@@...@@.
	defb 000h,0c0h,040h,040h,000h,040h,000h,040h,040h,000h,040h,040h,040h,040h,000h,040h	; 067a  ..@@.@.@@.@@@@.@
	defb 080h,040h,040h,000h,040h,0c0h,040h,040h,0feh,010h,002h,020h,000h,080h,000h,040h	; 068a  .@@.@.@@... ...@
	defb 040h,000h,080h,040h,040h,040h,000h,080h,080h,040h,040h,000h,080h,0c0h,040h,040h	; 069a  @..@@@...@@...@@
	defb 001h,000h,000h,040h,040h,001h,000h,040h,040h,040h,001h,000h,080h,040h,040h,001h	; 06aa  ...@@..@@@...@@.
	defb 000h,0c0h,040h,040h,0feh,030h,002h,019h,003h,0a0h,000h,050h,030h,003h,0a0h,030h	; 06ba  ..@@.0.....P0..0
	defb 050h,030h,003h,0a0h,060h,050h,040h,002h,000h,000h,050h,030h,002h,000h,030h,050h	; 06ca  P0..`P@...P0..0P
	defb 030h,002h,000h,060h,050h,040h,0feh,050h,002h,01dh,003h,000h,000h,050h,030h,003h	; 06da  0..`P@.P.....P0.
	defb 000h,030h,050h,030h,003h,000h,060h,050h,040h,002h,050h,000h,050h,030h,002h,050h	; 06ea  .0P0..`P@.P.P0.P
	defb 030h,050h,030h,002h,050h,060h,050h,040h,001h,060h,0a0h,050h,030h,0feh,070h,002h	; 06fa  0P0.P`P@.`.P0.p.
	defb 01dh,002h,0a0h,000h,050h,030h,002h,0a0h,030h,050h,030h,002h,0a0h,060h,050h,040h	; 070a  ....P0..0P0..`P@
	defb 003h,050h,000h,050h,030h,003h,050h,030h,050h,030h,003h,050h,060h,050h,040h,001h	; 071a  .P.P0.P0P0.P`P@.
	defb 060h,0d0h,050h,030h,0feh,0d0h,002h,01dh,000h,0c0h,000h,014h,040h,000h,0c0h,040h	; 072a  `.P0........@..@
	defb 014h,040h,000h,0c0h,080h,014h,040h,000h,0c0h,0c0h,014h,040h,001h,040h,000h,020h	; 073a  .@....@....@.@.
	defb 040h,001h,040h,040h,020h,040h,001h,040h,080h,020h,040h,001h,040h,0c0h,020h,040h	; 074a  @.@@ @.@. @.@. @
	defb 0ffh,0b0h,002h,01ch,003h,000h,0a0h,050h,030h,003h,000h,0d0h,050h,030h,002h,0a0h	; 075a  .......P0...P0..
	defb 0a0h,050h,030h,002h,0a0h,0d0h,050h,030h,002h,000h,0a0h,050h,028h,002h,000h,0c8h	; 076a  .P0...P0...P(...
	defb 050h,028h,002h,050h,0a0h,050h,028h,002h,050h,0c8h,050h,028h,0ffh,090h,002h,01ch	; 077a  P(.P.P(.P.P(....
	defb 002h,0a0h,0a0h,050h,030h,002h,0a0h,0d0h,050h,030h,003h,000h,0a0h,050h,030h,003h	; 078a  ...P0...P0...P0.
	defb 000h,0d0h,050h,030h,002h,000h,0a0h,050h,028h,002h,000h,0c8h,050h,028h,002h,050h	; 079a  ..P0...P(...P(.P
	defb 0a0h,050h,028h,002h,050h,0c8h,050h,028h,0ffh,0ddh,021h,0c9h,007h,0cdh,033h,008h	; 07aa  .P(.P.P(..!...3.
	defb 0ddh,021h,0e1h,007h,0cdh,0c5h,008h,0ddh,021h,01bh,008h,0cdh,0d9h,035h,0c9h,030h	; 07ba  .!......!....5.0
	defb 001h,000h,000h,000h,0feh,050h,001h,001h,000h,000h,0feh,070h,001h,002h,000h,000h	; 07ca  .....P.....p....
	defb 0feh,090h,001h,003h,000h,000h,0ffh,0b0h,001h,01fh,000h,080h,008h,054h,040h,000h	; 07da  .............T@.
	defb 080h,048h,054h,040h,001h,080h,008h,054h,040h,001h,080h,048h,054h,040h,000h,080h	; 07ea  .HT@...T@..HT@..
	defb 088h,054h,040h,000h,080h,0c8h	; 07fa
