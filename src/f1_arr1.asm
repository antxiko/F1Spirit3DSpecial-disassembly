; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - arr1 (se ejecuta en 0xC000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS sin identificar  0xc000..0xc01e  (30 bytes)
DATA_C000:
	defb 0ebh,005h,000h,000h,001h,000h,001h,000h,000h,00bh,000h,001h,00eh,04eh,04fh,02eh	; c000  .............NO.
	defb 031h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c010  1.............

; ======================================================================
; CODIGO 0xc01e..0xc048  (42 bytes)
; ======================================================================


L_C01E:
	nop			;c01e
	nop			;c01f
	nop			;c020
	ret nc			;c021
	di			;c022
	call L_C03F		;c023
	call L_C02C		;c026
	jp 08000h		;c029   ; -> carg1 L_8000
L_C02C:
	ld de,08000h		;c02c
	ld c,01ah		;c02f
	call 0f37dh		;c031
	ld hl,00800h		;c034
	ld de,00004h		;c037
	ld c,02fh		;c03a
	jp 0f37dh		;c03c
L_C03F:
	ld a,(0f342h)		;c03f
	ld h,040h		;c042
	call 00024h		;c044   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;c047

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc048..0xc200  (440 bytes)
DATA_C048:
	defb 021h,000h,03fh,011h,09fh,0c0h,00eh,027h,0cdh,07dh,0f3h,0c3h,000h,001h,058h,0c0h	; c048  !.?....'.}....X.
	defb 0cdh,000h,000h,079h,0e6h,0feh,0feh,002h,0c2h,06ah,0c0h,03ah,0c4h,0c0h,0a7h,0cah	; c058  ...y.....j.:....
	defb 022h,040h,011h,079h,0c0h,00eh,009h,0cdh,07dh,0f3h,00eh,007h,0cdh,07dh,0f3h,018h	; c068  "@.y....}....}..
	defb 0b2h,042h,06fh,06fh,074h,020h,065h,072h,072h,06fh,072h,00dh,00ah,050h,072h,065h	; c078  .Boot error..Pre
	defb 073h,073h,020h,061h,06eh,079h,020h,06bh,065h,079h,020h,066h,06fh,072h,020h,072h	; c088  ss any key for r
	defb 065h,074h,072h,079h,00dh,00ah,024h,000h,04dh,053h,058h,044h,04fh,053h,020h,020h	; c098  etry..$.MSXDOS
	defb 053h,059h,053h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0a8  SYS.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c108  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c118  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c128  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c138  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c148  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c158  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c168  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c178  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,05fh,0eah,05fh,0b6h,05fh,0eah,05fh	; c188  ........._._._._
	defb 0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h,09ch,09fh,010h,040h,010h,040h,010h,040h	; c198  ._._._+`...@.@.@
	defb 010h,040h,0b9h,0f1h,0afh,0f1h,0c1h,079h,000h,0c0h,033h,075h,0c1h,079h,056h,075h	; c1a8  .@.....y..3u.yVu
	defb 000h,001h,00bh,054h,000h,0c0h,00fh,075h,015h,075h,0d4h,0ffh,0a1h,074h,000h,0c0h	; c1b8  ...T...u.u...t..
	defb 000h,000h,0f9h,001h,001h,000h,001h,000h,092h,0f3h,014h,0ffh,073h,0deh,0c8h,0fch	; c1c8  ............s...
	defb 0c0h,0ffh,008h,0f3h,080h,060h,000h,0c0h,014h,003h,085h,0f1h,069h,047h,0f9h,001h	; c1d8  .....`......iG..
	defb 000h,000h,000h,0c0h,000h,057h,092h,0f3h,014h,0ffh,073h,0deh,0c8h,0fch,0c0h,0ffh	; c1e8  .....W....s.....
	defb 000h,0f3h,035h,0f3h,013h,0c8h,03ah,05bh	; c1f8  ..5...:[
