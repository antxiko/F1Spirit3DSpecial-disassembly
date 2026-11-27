; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - tit1 (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ======================================================================
; CODIGO 0x0200..0x0206  (6 bytes)
; ======================================================================


titulo:		; la pantalla de titulo del Opening Disk: el cargador la llama cada cuadro; cinco pasos (0xC00F) de la tabla 0x0206
	ld a,(0c00fh)		;0200   ; el paso
	call 0807eh		;0203   ; -> carg1 despacha | a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pasos: 0 = carga los dibujos, 1 = la musica, 2 = pantalla del
;   texto, 3 = espera y pasa al dibujo, 4 = espera y vuelve al texto
;   0x0206..0x0210  (10 bytes)
DATA_tabla_pasos:
	defb 010h,002h,033h,002h,03ah,002h,043h,002h,056h,002h	; 0206  ..3.:.C.V.

; ======================================================================
; CODIGO 0x0210..0x02b8  (168 bytes)
; ======================================================================


paso_carga:		; pantalla negra, borra la VRAM, carga el dibujo en SCREEN 12 y la pantalla del texto, y lee el bloque de musica 2
	call 0811fh		;0210   ; -> carg1 apaga_pantalla | pantalla negra
	call borra_vram		;0213   ; los 128 KB de VRAM a 0
	call carga_pantallas		;0216   ; los dibujos y el texto
carga_musica:		; el bloque 2 (sector 928) de lee_extra, 0xC3 en 0x9003 y la pantalla visible
	ld a,002h		;0219   ; bloque 2
	call 08940h		;021b   ; -> carg1 lee_extra
	ld a,0c3h		;021e   ; 0xC3 (jp) en 0x9003, una de las entradas de la musica
	ld (09003h),a		;0220
	ld a,(0f3e0h)		;0223   ; R#1 con la pantalla visible
	or 040h		;0226
	ld b,a			;0228
	ld c,001h		;0229   ; C = 1
	call 08c6bh		;022b   ; -> carg1 escribe_reg | escribe_reg
paso_sig:		; 0xC00F + 1
	ld hl,0c00fh		;022e
	inc (hl)			;0231
	ret			;0232
paso_musica:		; la cancion 3 y al paso siguiente
	ld a,003h		;0233   ; orden 3 a la musica
	call 09003h		;0235   ; -> son1 entrada_pide
	jr paso_sig		;0238
paso_texto:		; pasa a la pantalla del texto y pone la cuenta (0xC004 = 0: 256 x 2 cuadros)
	call pon_texto		;023a   ; la pantalla del texto
	xor a			;023d   ; la cuenta
	ld (0c004h),a		;023e
	jr paso_sig		;0241
paso_espera1:		; un cuadro si y otro no baja 0xC004; a 0 pasa a la pantalla del dibujo
	ld a,(0c003h)		;0243   ; el contador de cuadros...
	rra			;0246   ; ...par o impar
	ret nc			;0247   ; impar: nada
	ld hl,0c004h		;0248   ; la cuenta
	dec (hl)			;024b
	ret nz			;024c
	call pon_dibujo		;024d   ; a la pantalla del dibujo
	xor a			;0250   ; otra cuenta de 512 cuadros
	ld (0c004h),a		;0251
	jr paso_sig		;0254
paso_espera2:		; lo mismo, y a 0 vuelve al paso 2 (la pantalla del texto)
	ld a,(0c003h)		;0256   ; el contador de cuadros...
	rra			;0259   ; ...par o impar
	ret nc			;025a   ; impar: nada
	ld hl,0c004h		;025b   ; la cuenta
	dec (hl)			;025e
	ret nz			;025f
	ld a,002h		;0260   ; al paso 2
	ld (0c00fh),a		;0262
	ret			;0265
borra_vram:		; sin sprites, los 128 KB de VRAM a 0 y el borde a 0
	call 08134h		;0266   ; -> carg1 apaga_sprites | sin sprites
	ld a,002h		;0269   ; los 64 KB de arriba (bit 16 de la VRAM)...
	ld (0faf6h),a		;026b
	ld hl,00000h		;026e   ; ...desde 0...
	ld bc,00000h		;0271   ; ...65536 bytes...
	xor a			;0274   ; ...a 0
	call 08bf1h		;0275   ; -> carg1 rellena_vram
	ld hl,00000h		;0278   ; y los 64 KB de abajo
	ld bc,00000h		;027b
	xor a			;027e
	ld (0faf6h),a		;027f
	call 08bf1h		;0282   ; -> carg1 rellena_vram
	xor a			;0285   ; borde...
	ld (0f3ebh),a		;0286   ; ...color 0...
	call 08021h		;0289   ; -> carg1 chgclr | ...CHGCLR
	ret			;028c
pon_texto:		; la pantalla del texto: la paleta de 0x02B8, SCREEN 5 (R#0 con M3 y M4), R#25 = 2 y la pagina 3
	ld hl,002b8h		;028d   ; la paleta
	call 08198h		;0290   ; -> carg1 paleta_lista | paleta_lista
	ld a,(0f3dfh)		;0293   ; R#0: modo SCREEN 5...
	res 3,a		;0296
	or 006h		;0298   ; ...M3 y M4
	ld b,a			;029a
	ld c,000h		;029b   ; R#0
	call 08c6bh		;029d   ; -> carg1 escribe_reg
	ld a,(0f3e0h)		;02a0   ; R#1 sin M1 ni M2
	and 063h		;02a3
	ld b,a			;02a5
	ld c,001h		;02a6   ; R#1
	call 08c6bh		;02a8   ; -> carg1 escribe_reg
	ld bc,carga_musica		;02ab   ; R#25 = 2: sin YJK, los 8 puntos de la izquierda tapados
	call 08c6bh		;02ae   ; -> carg1 escribe_reg
	ld bc,07f02h		;02b1   ; R#2 = 0x7F: se ve la pagina 3
	call 08c6bh		;02b4   ; -> carg1 escribe_reg
	ret			;02b7

; ----------------------------------------------------------------------
; DATOS paleta_texto: los 16 colores de la pantalla del texto (color,
;   rojo-azul, verde) y 0xFF
;   0x02b8..0x02e9  (49 bytes)
DATA_paleta_texto:
	defb 000h,000h,000h,001h,063h,003h,002h,070h,000h,003h,040h,000h,004h,037h,004h,005h	; 02b8  ....c..p..@..7..
	defb 007h,000h,006h,003h,000h,007h,070h,007h,008h,050h,004h,009h,030h,002h,00ah,020h	; 02c8  ......p..P..0..
	defb 001h,00bh,077h,007h,00ch,056h,005h,00dh,034h,003h,00eh,023h,002h,00fh,000h,000h	; 02d8  ..w..V..4..#....
	defb 0ffh	; 02e8

; ======================================================================
; CODIGO 0x02e9..0x0321  (56 bytes)
; ======================================================================


pon_dibujo:		; la pantalla del dibujo: SCREEN 12 (R#0 con M3, M4 y M5; R#25 = 0x0A: YJK) en la pagina 0, sin sprites
	ld a,(0f3dfh)		;02e9   ; R#0: modo de 256 colores...
	and 07eh		;02ec
	or 00eh		;02ee   ; ...M3, M4 y M5
	ld b,a			;02f0
	ld c,000h		;02f1   ; R#0
	call 08c6bh		;02f3   ; -> carg1 escribe_reg
	ld a,(0f3e0h)		;02f6   ; R#1 sin M1 ni M2
	and 063h		;02f9
	ld b,a			;02fb
	ld c,001h		;02fc   ; R#1
	call 08c6bh		;02fe   ; -> carg1 escribe_reg
	ld bc,00a19h		;0301   ; R#25 = 0x0A: YJK (SCREEN 12 del MSX2+) y los 8 puntos de la izquierda tapados
	call 08c6bh		;0304   ; -> carg1 escribe_reg
	ld bc,01f02h		;0307   ; R#2 = 0x1F: la pagina 0
	call 08c6bh		;030a   ; -> carg1 escribe_reg
	call 08134h		;030d   ; -> carg1 apaga_sprites | sin sprites
	ret			;0310
carga_pantallas:		; carga el dibujo, prepara la pantalla del texto, la fuente en color 11 y escribe el texto
	call carga_dibujo		;0311   ; el dibujo en SCREEN 12
	call prepara_texto		;0314   ; la pantalla del texto
	call 08d78h		;0317   ; -> carg1 fuente_11 | la fuente en color 11
	ld hl,00321h		;031a   ; los textos de 0x0321...
	call escribe3		;031d   ; ...en la pantalla del texto
	ret			;0320

; ----------------------------------------------------------------------
; DATOS textos: (80, 96) ":1988" y "KONAMI" (los dos puntos son el caracter de
;   copyright de la fuente); (72, 160) "PUSH SPACE KEY"; 0xFF fin
;   0x0321..0x0341  (32 bytes)
DATA_textos:
	defb 050h,060h,03ah,031h,039h,038h,038h,000h,04bh,04fh,04eh,041h,04dh,049h,0feh,048h	; 0321  P`:1988.KONAMI.H
	defb 0a0h,050h,055h,053h,048h,000h,053h,050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 0331  .PUSH.SPACE.KEY.

; ======================================================================
; CODIGO 0x0341..0x03fa  (185 bytes)
; ======================================================================


carga_dibujo:		; pasa a SCREEN 12 y lee el dibujo de 256 x 212 (53 KB) en cuatro tandas: los sectores 784, 816, 848 (32 cada uno) y 880 (11) por 0x4000 a la VRAM 0x0000-0xD3FF
	xor a			;0341   ; bit 16 de la VRAM a 0
	ld (0faf6h),a		;0342
	ld a,(0f3dfh)		;0345   ; R#0: modo de 256 colores
	and 07eh		;0348
	or 00eh		;034a
	ld b,a			;034c
	ld c,000h		;034d   ; R#0
	call 08c6bh		;034f   ; -> carg1 escribe_reg
	ld a,(0f3e0h)		;0352   ; R#1 sin M1 ni M2
	and 063h		;0355
	ld b,a			;0357
	ld c,001h		;0358   ; R#1
	call 08c6bh		;035a   ; -> carg1 escribe_reg
	ld bc,00a19h		;035d   ; R#25 = 0x0A: YJK
	call 08c6bh		;0360   ; -> carg1 escribe_reg
	ld hl,02000h		;0363   ; 32 sectores...
	ld de,00310h		;0366   ; ...desde el 784...
	call 08913h		;0369   ; -> carg1 lee_4000 | ...en 0x4000
	ld hl,04000h		;036c   ; y a la VRAM 0x0000...
	ld de,00000h		;036f
	ld bc,04000h		;0372   ; ...16 KB
	call 08bdeh		;0375   ; -> carg1 ldirvm
	ld hl,02000h		;0378   ; 32 sectores...
	ld de,00330h		;037b   ; ...desde el 816
	call 08913h		;037e   ; -> carg1 lee_4000
	ld hl,04000h		;0381   ; a la VRAM 0x4000
	ld de,04000h		;0384
	ld bc,04000h		;0387
	call 08bdeh		;038a   ; -> carg1 ldirvm
	ld hl,02000h		;038d   ; 32 sectores...
	ld de,00350h		;0390   ; ...desde el 848
	call 08913h		;0393   ; -> carg1 lee_4000
	ld hl,04000h		;0396   ; a la VRAM 0x8000
	ld de,08000h		;0399
	ld bc,04000h		;039c
	call 08bdeh		;039f   ; -> carg1 ldirvm
	ld hl,00b00h		;03a2   ; 11 sectores...
	ld de,00370h		;03a5   ; ...desde el 880
	call 08913h		;03a8   ; -> carg1 lee_4000
	ld hl,04000h		;03ab   ; a la VRAM 0xC000...
	ld de,0c000h		;03ae
	ld bc,01400h		;03b1   ; ...5 KB: hasta la linea 212
	call 08bdeh		;03b4   ; -> carg1 ldirvm
	ret			;03b7
prepara_texto:		; SCREEN 5 en la pagina 2 y los 256 bloques de 8 x 8 del fondo del texto (sectores 1296-1311) en la VRAM 0x18800 (la pagina 3 desde la linea 16)
	ld bc,00219h		;03b8   ; R#25 = 2
	call 08c6bh		;03bb   ; -> carg1 escribe_reg
	ld a,(0f3dfh)		;03be   ; R#0: SCREEN 5
	res 3,a		;03c1
	or 006h		;03c3
	ld b,a			;03c5
	ld c,000h		;03c6
	call 08c6bh		;03c8   ; -> carg1 escribe_reg | R#0
	ld a,(0f3e0h)		;03cb   ; R#1 sin M1 ni M2
	and 063h		;03ce
	ld b,a			;03d0
	ld c,001h		;03d1
	call 08c6bh		;03d3   ; -> carg1 escribe_reg | R#1
	ld bc,05f02h		;03d6   ; R#2 = 0x5F: la pagina 2
	call 08c6bh		;03d9   ; -> carg1 escribe_reg
	ld hl,01000h		;03dc   ; 16 sectores...
	ld de,00510h		;03df   ; ...desde el 1296...
	call 08913h		;03e2   ; -> carg1 lee_4000 | ...en 0x4000
	ld a,003h		;03e5   ; bit 16 de la VRAM a 1 (0xFAF6 = 3)
	ld (0faf6h),a		;03e7
	ld hl,04000h		;03ea   ; desde 0x4000...
	ld de,08800h		;03ed   ; ...a la VRAM 0x18800...
	ld b,000h		;03f0   ; ...256 bloques
	call 08456h		;03f2   ; -> carg1 copia_bloques
	ret			;03f5
escribe3:		; escribe la lista de textos HL (x, y, letras..., 0xFE otra posicion, 0xFF fin) en la pagina 3
	ld c,0ffh		;03f6   ; C = 0xFF: las letras se pintan
	jr $+4		;03f8

; ----------------------------------------------------------------------
; DATOS resto_borra: ld c,0: la entrada que borraria; nadie salta aqui
;   0x03fa..0x03fc  (2 bytes)
DATA_resto_borra:
	defb 00eh,000h	; 03fa

; ======================================================================
; CODIGO 0x03fc..0x042a  (46 bytes)
; ======================================================================


escribe3_xy:		; D = x, E = y
	ld d,(hl)			;03fc
	inc hl			;03fd
	ld e,(hl)			;03fe
	inc hl			;03ff
escribe3_sig:		; una letra y la siguiente
	ld a,(hl)			;0400
	inc hl			;0401
	ld b,a			;0402
	inc b			;0403   ; 0xFF: fin
	ret z			;0404
	inc b			;0405   ; 0xFE: otra posicion
	jr z,escribe3_xy		;0406
	cp 030h		;0408   ; las letras desde el 0 (0x30) van 0x20 mas abajo
	jr c,L_040E		;040a
	sub 020h		;040c
L_040E:
	and c			;040e   ; en blanco si C = 0
	call letra_p3		;040f   ; a la pagina 3
	ld a,d			;0412   ; 8 puntos a la derecha
	add a,008h		;0413
	ld d,a			;0415
	jr escribe3_sig		;0416
letra_p3:		; pinta el caracter A de la fuente (pagina 1) en (D, E) de la pagina 3
	push bc			;0418
	push hl			;0419
	push de			;041a
	call 084ffh		;041b   ; -> carg1 en_fuente | donde esta en la fuente
	ld bc,00808h		;041e   ; 8 x 8
	ld a,00dh		;0421   ; de la pagina 1 a la 3
	call 082ceh		;0423   ; -> carg1 copia
	pop de			;0426
	pop hl			;0427
	pop bc			;0428
	ret			;0429

; ----------------------------------------------------------------------
; DATOS resto_intro: nadie lo lee: los mismos 982 bytes que la introduccion en
;   estas direcciones (lo que habia en la memoria al grabarlo)
;   0x042a..0x0800  (982 bytes)
DATA_resto_intro:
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
