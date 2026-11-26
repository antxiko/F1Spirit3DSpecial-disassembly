; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - pre2 (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x4006  (6 bytes)
; ======================================================================


pre:		; la primera pantalla del Game Disk A, el logotipo de Konami (el mismo codigo que en el Opening Disk): el cargador la llama cada cuadro; tres pasos (0xC00F) de la tabla 0x4006
	ld a,(0c00fh)		;4000   ; el paso
	call 08075h		;4003   ; -> carg2 despacha | a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pasos: 0 = prepara, 1 = descubre el logotipo, 2 = espera y acaba
;   0x4006..0x400c  (6 bytes)
DATA_tabla_pasos:
	defb 00ch,040h,014h,040h,022h,040h	; 4006

; ======================================================================
; CODIGO 0x400c..0x4098  (140 bytes)
; ======================================================================


paso_prepara:		; dibuja el logotipo en la pagina 1 y pasa al paso 1
	call prepara		;400c
paso_sig:		; 0xC00F + 1
	ld hl,0c00fh		;400f
	inc (hl)			;4012
	ret			;4013
paso_descubre:		; descubre el logotipo linea a linea; al acabar, 0xC004 = 0 y al paso 2
	call descubre		;4014   ; una linea mas
	ld a,(0cf02h)		;4017   ; acabado?
	and a			;401a
	ret z			;401b
	xor a			;401c   ; la espera: 0xC004 = 0
	ld (0c004h),a		;401d
	jr paso_sig		;4020
paso_espera:		; 256 cuadros (0xC004 baja desde 0) y 0xC010 = 0: el cargador pasa al titulo
	ld hl,0c004h		;4022   ; 0xC004 - 1
	dec (hl)			;4025
	ret nz			;4026
	xor a			;4027   ; 0xC010 = 0: se acabo
	ld (0c010h),a		;4028
	ret			;402b
prepara:		; pantalla negra, paleta, las dos paginas a 0, dibuja las letras del logotipo en la fuente de la pagina 1, las coloca en (64, 64) de la pagina 1 y enciende la pantalla
	xor a			;402c   ; 0xCF02 = 0: no acabado
	ld (0cf02h),a		;402d
	call 08116h		;4030   ; -> carg2 apaga_pantalla | pantalla negra
	call 08159h		;4033   ; -> carg2 paleta_inicial | la paleta de siempre
	ld hl,04098h		;4036   ; y los colores 0, 1, 2, 3 y 15 de 0x4098
	call 0818dh		;4039   ; -> carg2 paleta_lista
	ld b,00fh		;403c   ; R#7 = 15: el color del borde
	ld c,007h		;403e
borra_vram:		; los 64 KB de las paginas 0 y 1 a 0
	call 08d95h		;4040   ; -> carg2 escribe_reg
	ld hl,00000h		;4043   ; desde 0...
	ld bc,00000h		;4046   ; ...65536 bytes (BC = 0)
	xor a			;4049
	ld (0faf6h),a		;404a   ; bit 16 de la VRAM a 0
	call 08d1bh		;404d   ; -> carg2 rellena_vram | rellena_vram
	ld hl,02840h		;4050   ; desde (40, 64)...
	ld bc,0a848h		;4053   ; ...168 x 72...
	xor a			;4056   ; ...color 0...
	ld d,001h		;4057   ; ...en la pagina 1
	call 08273h		;4059   ; -> carg2 rellena
	ld hl,0412ch		;405c   ; 13 caracteres de 1 bit por punto (0x412C)...
	ld de,008d4h		;405f   ; ...desde (8, 212)...
	ld bc,00d01h		;4062   ; ...en color 1
	call 083d2h		;4065   ; -> carg2 pinta_letras
	ld hl,04194h		;4068   ; 13 mas (0x4194)...
	ld de,070d4h		;406b   ; ...desde (112, 212)...
	ld bc,00d02h		;406e   ; ...en color 2
	call 083d2h		;4071   ; -> carg2 pinta_letras
	ld hl,041fch		;4074   ; 26 mas (0x41FC)...
	ld de,0d8d4h		;4077   ; ...desde (216, 212)...
	ld bc,01a03h		;407a   ; ...en color 3
	call 083d2h		;407d   ; -> carg2 pinta_letras
	ld de,borra_vram		;4080   ; el logotipo en (64, 64)...
	ld hl,040ebh		;4083   ; ...segun la lista de 0x40EB
	call coloca		;4086
	call 08109h		;4089   ; -> carg2 enciende_pantalla | y se ve
	ld hl,0cf00h		;408c   ; 0xCF00 = 60: la cuenta de cuadros
	ld (hl),03ch		;408f   ; 0xCF01 = 49: las lineas por descubrir + 1
	inc hl			;4091
	ld (hl),031h		;4092
	inc hl			;4094
	ld (hl),000h		;4095   ; 0xCF02 = 0
	ret			;4097

; ----------------------------------------------------------------------
; DATOS colores: para paleta_lista: el 0 negro, el 1, 2 y 3 los del logotipo y
;   el 15 blanco; 0xFF fin
;   0x4098..0x40a8  (16 bytes)
DATA_colores:
	defb 000h,000h,000h,001h,070h,003h,002h,060h,001h,003h,044h,004h,00fh,077h,007h,0ffh	; 4098  ....p..`..D..w..

; ======================================================================
; CODIGO 0x40a8..0x40eb  (67 bytes)
; ======================================================================


descubre:		; un cuadro si y otro no copia una linea mas del logotipo de la pagina 1 a la 0 (de arriba abajo); al llegar a 48, 0xCF02 = 1
	ld hl,0cf00h		;40a8   ; la cuenta de cuadros
	dec (hl)			;40ab
	ld a,(hl)			;40ac
	and 001h		;40ad   ; solo en los cuadros pares
	ret nz			;40af
	inc hl			;40b0   ; una linea menos por descubrir
	dec (hl)			;40b1
	jr nz,copia_lineas		;40b2
	ld a,001h		;40b4   ; ya: 0xCF02 = 1
	ld (0cf02h),a		;40b6
	ret			;40b9
copia_lineas:		; copia (49 - 0xCF01) lineas de (40, 64) de la pagina 1 a la 0, 168 de ancho
	ld a,031h		;40ba   ; lineas ya descubiertas
	sub (hl)			;40bc
	ld c,a			;40bd   ; C = alto
	ld b,0a8h		;40be   ; B = 168 de ancho
	ld hl,02840h		;40c0   ; desde (40, 64)...
	ld de,02840h		;40c3   ; ...a (40, 64)...
	ld a,001h		;40c6   ; ...de la pagina 1 a la 0
	jp 082afh		;40c8   ; -> carg2 copia | copia
coloca:		; pinta en la pagina 1, desde (D, E), los caracteres de la lista HL; 0xFE n = fila siguiente (8 abajo) desde la x de antes + n; 0xFF = fin
	push de			;40cb   ; la x de la fila
coloca_sig:		; el siguiente
	ld a,(hl)			;40cc
	inc hl			;40cd
	ld c,a			;40ce
	inc a			;40cf   ; 0xFF: fin
	jr z,coloca_fin		;40d0
	inc a			;40d2   ; 0xFE: fila nueva
	jr nz,coloca_uno		;40d3
	pop de			;40d5   ; la x de la fila...
	ld a,(hl)			;40d6   ; ...+ n
	inc hl			;40d7
	add a,d			;40d8
	ld d,a			;40d9
	ld a,008h		;40da   ; y 8 abajo
	add a,e			;40dc
	ld e,a			;40dd
	jr coloca		;40de
coloca_uno:		; un caracter de la fuente de la pagina 1 y 8 a la derecha
	ld a,c			;40e0
	call 084ceh		;40e1   ; -> carg2 pinta_caracter_p1 | pinta_caracter_p1
	call 084f0h		;40e4   ; -> carg2 avanza_letra | avanza_letra
	jr coloca_sig		;40e7
coloca_fin:		; se acabo
	pop de			;40e9
	ret			;40ea

; ----------------------------------------------------------------------
; DATOS lista_logo: la lista de coloca: los caracteres del logotipo fila a
;   fila
;   0x40eb..0x412c  (65 bytes)
DATA_lista_logo:
	defb 001h,002h,003h,0feh,0f8h,004h,005h,006h,007h,0feh,0f0h,008h,009h,00ah,00bh,00eh	; 40eb  ................
	defb 00fh,010h,011h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,0feh	; 40fb  ........ !"#$%&.
	defb 000h,00ch,002h,00dh,012h,013h,014h,015h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh	; 410b  ........'()*+,-.
	defb 02fh,030h,031h,032h,033h,034h,0feh,010h,016h,019h,017h,0feh,0f8h,018h,019h,01ah	; 411b  /01234..........
	defb 0ffh	; 412b

; ----------------------------------------------------------------------
; DATOS letras_logo: 13 + 13 + 26 caracteres de 8 x 8 a 1 bit por punto, en
;   tres colores: las piezas del logotipo
;   0x412c..0x42cc  (416 bytes)
DATA_letras_logo:
	defb 007h,007h,00fh,00fh,00fh,01fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 412c  .......?........
	defb 0f8h,0f8h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,001h,003h,00fh,07fh	; 413c  ................
	defb 03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0c0h	; 414c  ?...............
	defb 0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,00fh	; 415c  ................
	defb 00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f8h,0f0h	; 416c  .?..............
	defb 0f8h,0c0h,000h,000h,000h,000h,000h,000h,01fh,01fh,01fh,03fh,03fh,03fh,07fh,07fh	; 417c  ...........???..
	defb 0f0h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,001h,001h,003h	; 418c  ................
	defb 07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch	; 419c  ................
	defb 080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; 41ac  ................
	defb 003h,007h,007h,00fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h	; 41bc  .....?..........
	defb 0fch,0f8h,0f8h,0f0h,0e0h,0c0h,000h,000h,000h,003h,00fh,01fh,03fh,07fh,0ffh,0ffh	; 41cc  ............?...
	defb 0ffh,0fch,0f0h,0e0h,0c0h,080h,080h,000h,001h,001h,001h,003h,003h,003h,007h,007h	; 41dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0fch,0fch,0f8h,0f8h	; 41ec  ................
	defb 03ch,03ch,078h,078h,079h,0f3h,0f7h,0ffh,01fh,03eh,07ch,0f9h,0f3h,0e3h,0c3h,087h	; 41fc  <<xxy....>|.....
	defb 01fh,07fh,0f8h,0f0h,0e0h,0e0h,0c0h,0c0h,0c0h,0f0h,0f8h,078h,078h,079h,079h,079h	; 420c  ...........xxyyy
	defb 07fh,07fh,0ffh,0f7h,0f7h,0e7h,0e7h,0e7h,00fh,00fh,01eh,01eh,01eh,03ch,03ch,03ch	; 421c  .............<<<
	defb 003h,007h,00fh,00eh,01eh,03ch,038h,078h,0e0h,0e0h,0e0h,0e0h,0e0h,0e1h,0e1h,0e1h	; 422c  .....<8x........
	defb 07eh,07eh,0feh,0f6h,0f6h,0eeh,0eeh,0eeh,00fh,00fh,01fh,01dh,03dh,03bh,07bh,073h	; 423c  ~~..........=.{s
	defb 0f1h,0f1h,0e3h,0e3h,0e3h,0c7h,0c7h,0c7h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h,080h	; 424c  ................
	defb 001h,001h,001h,003h,003h,003h,007h,007h,0efh,0e7h,0e7h,0c7h,0c7h,0c3h,083h,083h	; 425c  ................
	defb 087h,087h,087h,0c7h,0c7h,0c7h,0e3h,0e0h,080h,080h,081h,081h,083h,0c7h,0ffh,0feh	; 426c  ................
	defb 0fbh,0f3h,0f3h,0f7h,0e7h,0c7h,08fh,00fh,0c7h,0c7h,0c7h,087h,087h,087h,007h,007h	; 427c  ................
	defb 078h,078h,079h,0f1h,0f3h,0f7h,0e7h,0efh,070h,0f0h,0ffh,0ffh,0ffh,080h,080h,000h	; 428c  xxy.....p.......
	defb 0e3h,0e3h,0e3h,0e7h,0e7h,0e7h,0efh,0efh,0ceh,0ceh,0cfh,08fh,08fh,08fh,00fh,00fh	; 429c  ................
	defb 0f7h,0e7h,0c7h,0cfh,08fh,08fh,01eh,01eh,08fh,08fh,08fh,01eh,01eh,01eh,03ch,03ch	; 42ac  ..............<<
	defb 007h,008h,017h,014h,017h,014h,008h,007h,080h,040h,020h,0a0h,020h,0a0h,040h,080h	; 42bc  .........@ . .@.

; ----------------------------------------------------------------------
; DATOS ceros: nadie lo lee: a 0 hasta el final
;   0x42cc..0x4400  (308 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 430c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 431c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 432c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 433c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 434c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 435c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 436c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 437c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 438c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 439c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43ec  ................
	defb 000h,000h,000h,000h	; 43fc
