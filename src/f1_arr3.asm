; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - arr3 (se ejecuta en 0xC000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS cabecera: la cabecera del sector 0, sin BPB de MSX-DOS: en 0xC00D la
;   etiqueta "NO.2"
;   0xc000..0xc01e  (30 bytes)
DATA_cabecera:
	defb 0ebh,005h,000h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,04eh,04fh,02eh	; c000  .............NO.
	defb 032h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c010  2.............

; ======================================================================
; CODIGO 0xc01e..0xc06d  (79 bytes)
; ======================================================================


arranque:		; el sector 0 del Game Disk B: pide el Game Disk A y arranca con el cargador de este
	nop			;c01e   ; tres bytes a 0 delante del ret nc
	nop			;c01f
	nop			;c020
	ret nc			;c021   ; con el acarreo a 0 vuelve sin hacer nada
	ld de,018c4h		;c022   ; en VRAM 0x18C4...
	ld hl,0c06dh		;c025   ; ..."PLEASE SET DISK A"...
	ld bc,00011h		;c028   ; ...17 letras
	ld ix,0005ch		;c02b   ; LDIRVM de la BIOS principal (0xFCC0 = su slot)
	ld iy,(0fcc0h)		;c02f
	call 0001ch		;c033   ; BIOS CALSLT - Executes inter-slot call
	ld de,01906h		;c036   ; en VRAM 0x1906, la linea de abajo...
	ld hl,0c07eh		;c039   ; ..."AND PUSH SPACE KEY"...
	ld bc,00012h		;c03c   ; ...18 letras
	ld ix,0005ch		;c03f
	ld iy,(0fcc0h)		;c043
	call 0001ch		;c047   ; BIOS CALSLT - Executes inter-slot call
espera_espacio:		; espera el espacio y comprueba que el disco puesto es el A; si no, vuelve a esperar
	ld a,008h		;c04a   ; fila 8 del teclado
	ld ix,00141h		;c04c   ; SNSMAT de la BIOS principal
	ld iy,(0fcc0h)		;c050
	call 0001ch		;c054   ; BIOS CALSLT - Executes inter-slot call
	rra			;c057   ; bit 0 de la fila 8 = el espacio (a 0 si esta pulsado)
	jr c,espera_espacio		;c058   ; sin pulsar, vuelta a mirar
	call que_disco		;c05a   ; lee el sector 0 del disco que haya puesto
	jr nz,espera_espacio		;c05d   ; si no es el disco 1 (el A), otra vez
	ld a,(0f342h)		;c05f   ; la RAM en la pagina 1
	ld h,040h		;c062
	call 00024h		;c064   ; BIOS ENASLT - Switches to specified slot and page definitively
	call lee_cargador		;c067   ; los sectores 4 a 11 DEL DISCO A en 0x8000: su cargador
	jp 08000h		;c06a   ; -> carg2 L_8000 | al cargador del disco A

; ----------------------------------------------------------------------
; DATOS textos: "PLEASE SET DISK A" (17) y "AND PUSH SPACE KEY" (18); al
;   pulsar el espacio, 0xC08C-0xC08E se reutilizan para el gestor de errores
;   0xc06d..0xc090  (35 bytes)
DATA_textos:
	defb 050h,04ch,045h,041h,053h,045h,020h,053h,045h,054h,020h,044h,049h,053h,04bh,020h	; c06d  PLEASE SET DISK
	defb 041h,041h,04eh,044h,020h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,020h	; c07d  AAND PUSH SPACE
	defb 04bh,045h,059h	; c08d

; ======================================================================
; CODIGO 0xc090..0xc0d0  (64 bytes)
; ======================================================================


lee_cargador:		; lee los 8 sectores del cargador (4 a 11) en 0x8000 por la BDOS
	ld de,08000h		;c090   ; donde dejara los sectores la BDOS
	ld c,01ah		;c093   ; BDOS 0x1A: fija esa direccion
	call 0f37dh		;c095
	ld hl,00800h		;c098   ; H = 8 sectores, L = unidad 0
	ld de,00004h		;c09b   ; desde el sector 4
	ld c,02fh		;c09e   ; BDOS 0x2F: leer sectores; vuelve a quien llamo
	jp 0f37dh		;c0a0
que_disco:		; lee el sector 0 del disco puesto en 0xD000; Z si su byte 0x10 es "1" (el disco A lleva "NO.1", este "NO.2")
	call sin_errores		;c0a3   ; antes, que un error de disco no pare la lectura
	ld de,0d000h		;c0a6   ; el sector en 0xD000...
	ld c,01ah		;c0a9   ; ...BDOS 0x1A
	call 0f37dh		;c0ab
	ld de,00000h		;c0ae   ; desde el sector 0...
	ld hl,00100h		;c0b1   ; ...H = 1 sector, unidad 0
	ld c,02fh		;c0b4   ; BDOS 0x2F: leer sectores
	call 0f37dh		;c0b6
	ld a,(0d010h)		;c0b9   ; la cifra de la etiqueta "NO.x" del sector 0
	cp 031h		;c0bc   ; Z si es el disco A
	ret			;c0be
sin_errores:		; pone su propio gestor de errores de disco: DISKVE (0xF323) apunta a una palabra con 0xC0D0, que responde C = 1
	ld hl,0c08ch		;c0bf   ; la palabra va en 0xC08C, encima de " KEY" del texto, que ya esta en pantalla
	ld (0f323h),hl		;c0c2   ; DISKVE: donde mira la BDOS al haber un error de disco
	ld hl,0c0d0h		;c0c5   ; el gestor: 0xC0D0 = ld c,1 / ret
	ld (0c08ch),hl		;c0c8
	xor a			;c0cb   ; y un 0 en el byte siguiente
	ld (0c08eh),a		;c0cc
	ret			;c0cf

; ----------------------------------------------------------------------
; DATOS gestor_errores: 0xC0D0: ld c,1 / ret, el gestor de errores de disco
;   que pone sin_errores; detras, ceros
;   0xc0d0..0xc200  (304 bytes)
DATA_gestor_errores:
	defb 00eh,001h,0c9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0f0  ................
	defb 000h,007h,000h,015h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; c100  ................
	defb 054h,068h,09ch,000h,000h,016h,0e9h,000h,010h,000h,0a8h,028h,00ch,0b0h,002h,008h	; c110  Th.........(....
	defb 0f0h,0d7h,000h,000h,008h,0f0h,000h,000h,000h,0cdh,060h,0edh,05fh,002h,066h,02dh	; c120  ..........`._.f-
	defb 064h,000h,065h,038h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,005h,000h	; c130  d.e8............
	defb 001h,002h,004h,003h,006h,009h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c140  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c150  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c160  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c170  ................
	defb 058h,008h,001h,058h,008h,001h,000h,000h,0eah,05fh,0eah,05fh,0eah,05fh,0eah,05fh	; c180  X..X....._._._._
	defb 0b6h,05fh,02bh,060h,0eah,05fh,0eah,05fh,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h	; c190  ._+`._._._._._+`
	defb 098h,08fh,010h,040h,010h,040h,010h,040h,010h,040h,0b9h,0f1h,0afh,0f1h,0c1h,079h	; c1a0  ...@.@.@.@.....y
	defb 000h,0c0h,033h,075h,0c1h,079h,056h,075h,000h,001h,00bh,054h,000h,0c0h,00fh,075h	; c1b0  ..3u.yVu...T...u
	defb 015h,075h,0d4h,0ffh,0a1h,074h,000h,0c0h,000h,000h,0f9h,001h,001h,000h,001h,000h	; c1c0  .u...t..........
	defb 092h,0f3h,014h,0ffh,073h,0deh,0c8h,0fch,0c0h,0ffh,008h,0f3h,080h,060h,000h,0c0h	; c1d0  ....s........`..
	defb 014h,003h,085h,0f1h,069h,047h,0f9h,001h,000h,000h,000h,0c0h,000h,057h,092h,0f3h	; c1e0  ....iG.......W..
	defb 014h,0ffh,073h,0deh,0c8h,0fch,0c0h,0ffh,000h,0f3h,035h,0f3h,013h,0c8h,03ah,05bh	; c1f0  ..s.......5...:[
