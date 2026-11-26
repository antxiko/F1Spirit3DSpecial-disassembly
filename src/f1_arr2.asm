; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - arr2 (se ejecuta en 0xC000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS cabecera: la cabecera del sector 0, sin BPB de MSX-DOS: en 0xC00D la
;   etiqueta "NO.1", la misma que el Opening Disk
;   0xc000..0xc01e  (30 bytes)
DATA_cabecera:
	defb 0e9h,005h,000h,000h,001h,000h,001h,000h,000h,00bh,000h,001h,00eh,04eh,04fh,02eh	; c000  .............NO.
	defb 031h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c010  1.............

; ======================================================================
; CODIGO 0xc01e..0xc048  (42 bytes)
; ======================================================================


arranque:		; la BIOS del disco lee el sector 0 en 0xC000 y llama aqui
	nop			;c01e   ; tres bytes a 0 delante del ret nc
	nop			;c01f
	nop			;c020
	ret nc			;c021   ; con el acarreo a 0 vuelve sin hacer nada
	di			;c022   ; sin interrupciones mientras se cambia el slot y se lee
	call ram_en_pagina1		;c023   ; la RAM en la pagina 1
	call lee_cargador		;c026   ; los sectores 4 a 11 en 0x8000
	jp 08000h		;c029   ; -> carg2 inicio | al cargador
lee_cargador:		; lee los 8 sectores del cargador (4 a 11) en 0x8000 por la BDOS
	ld de,08000h		;c02c   ; donde dejara los sectores la BDOS
	ld c,01ah		;c02f   ; BDOS 0x1A: fija esa direccion
	call 0f37dh		;c031
	ld hl,00800h		;c034   ; H = 8 sectores, L = unidad 0 (la de arranque)
	ld de,00004h		;c037   ; desde el sector 4
	ld c,02fh		;c03a   ; BDOS 0x2F: leer sectores; vuelve a quien llamo
	jp 0f37dh		;c03c
ram_en_pagina1:		; pone en la pagina 1 (0x4000-0x7FFF) el slot de la RAM que apunto la BIOS en 0xF342
	ld a,(0f342h)		;c03f   ; slot de la RAM de la pagina 1
	ld h,040h		;c042   ; H = 0x40: pagina 1
	call 00024h		;c044   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;c047

; ----------------------------------------------------------------------
; DATOS relleno: nadie lo ejecuta ni lo lee: ceros hasta 0xC100 y detras bytes
;   sueltos, 180 de 255 iguales a los del Opening Disk (lo que habia en la
;   memoria al grabarlo)
;   0xc048..0xc200  (440 bytes)
DATA_relleno:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c048  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c058  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c068  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c078  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c088  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c098  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,000h,015h,001h,000h,000h,000h	; c0f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,016h,0fbh,04ch,000h,06eh,000h,00dh,001h	; c108  ..........L.n...
	defb 000h,0ffh,07eh,000h,006h,0dch,004h,009h,084h,0fbh,000h,000h,009h,084h,000h,000h	; c118  ..~.............
	defb 000h,057h,062h,0e2h,064h,052h,06ah,093h,06dh,0b8h,0ech,029h,000h,000h,000h,000h	; c128  .Wb.dRj.m..)....
	defb 000h,000h,000h,000h,000h,000h,005h,000h,001h,002h,004h,003h,007h,005h,000h,000h	; c138  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c148  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c158  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; c168  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,049h,003h,084h,018h,002h,000h,000h	; c178  .........I......
	defb 000h,000h,000h,000h,0eah,05fh,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h,09ch,09ch	; c188  ....._._._._+`..
	defb 092h,0f3h,014h,0fch,014h,003h,010h,040h,010h,040h,0a1h,080h,001h,000h,009h,054h	; c198  .......@.@.....T
	defb 010h,040h,0b9h,0f1h,0afh,0f1h,0c1h,079h,000h,0c0h,033h,075h,0c1h,079h,056h,075h	; c1a8  .@.....y..3u.yVu
	defb 000h,001h,00bh,054h,000h,0c0h,00fh,075h,015h,075h,0d4h,0ffh,0a1h,074h,000h,0c0h	; c1b8  ...T...u.u...t..
	defb 000h,000h,0f9h,001h,001h,000h,001h,000h,092h,0f3h,014h,0ffh,073h,0deh,0c8h,0fch	; c1c8  ............s...
	defb 0c0h,0ffh,008h,0f3h,080h,060h,000h,0c0h,014h,003h,085h,0f1h,069h,047h,0f9h,001h	; c1d8  .....`......iG..
	defb 000h,000h,000h,0c0h,000h,057h,092h,0f3h,014h,0ffh,073h,0deh,0c8h,0fch,0c0h,0ffh	; c1e8  .....W....s.....
	defb 000h,0f3h,035h,0f3h,013h,0c8h,03ah,05bh	; c1f8  ..5...:[
