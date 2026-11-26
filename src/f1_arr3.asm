; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - arr3 (se ejecuta en 0xC000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS sin identificar  0xc000..0xc01e  (30 bytes)
DATA_C000:
	defb 0ebh,005h,000h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,04eh,04fh,02eh	; c000  .............NO.
	defb 032h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c010  2.............

; ======================================================================
; CODIGO 0xc01e..0xc06d  (79 bytes)
; ======================================================================


L_C01E:
	nop			;c01e
	nop			;c01f
	nop			;c020
	ret nc			;c021
	ld de,018c4h		;c022
	ld hl,0c06dh		;c025
	ld bc,00011h		;c028
	ld ix,0005ch		;c02b
	ld iy,(0fcc0h)		;c02f
	call 0001ch		;c033   ; BIOS CALSLT - Executes inter-slot call
	ld de,01906h		;c036
	ld hl,0c07eh		;c039
	ld bc,00012h		;c03c
	ld ix,0005ch		;c03f
	ld iy,(0fcc0h)		;c043
	call 0001ch		;c047   ; BIOS CALSLT - Executes inter-slot call
L_C04A:
	ld a,008h		;c04a
	ld ix,00141h		;c04c
	ld iy,(0fcc0h)		;c050
	call 0001ch		;c054   ; BIOS CALSLT - Executes inter-slot call
	rra			;c057
	jr c,L_C04A		;c058
	call L_C0A3		;c05a
	jr nz,L_C04A		;c05d
	ld a,(0f342h)		;c05f
	ld h,040h		;c062
	call 00024h		;c064   ; BIOS ENASLT - Switches to specified slot and page definitively
	call L_C090		;c067
	jp 08000h		;c06a   ; -> carg2 L_8000

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc06d..0xc090  (35 bytes)
DATA_C06D:
	defb 050h,04ch,045h,041h,053h,045h,020h,053h,045h,054h,020h,044h,049h,053h,04bh,020h	; c06d  PLEASE SET DISK
	defb 041h,041h,04eh,044h,020h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,020h	; c07d  AAND PUSH SPACE
	defb 04bh,045h,059h	; c08d

; ======================================================================
; CODIGO 0xc090..0xc0d0  (64 bytes)
; ======================================================================


L_C090:
	ld de,08000h		;c090
	ld c,01ah		;c093
	call 0f37dh		;c095
	ld hl,00800h		;c098
	ld de,00004h		;c09b
	ld c,02fh		;c09e
	jp 0f37dh		;c0a0
L_C0A3:
	call L_C0BF		;c0a3
	ld de,0d000h		;c0a6
	ld c,01ah		;c0a9
	call 0f37dh		;c0ab
	ld de,00000h		;c0ae
	ld hl,00100h		;c0b1
	ld c,02fh		;c0b4
	call 0f37dh		;c0b6
	ld a,(0d010h)		;c0b9
	cp 031h		;c0bc
	ret			;c0be
L_C0BF:
	ld hl,0c08ch		;c0bf
	ld (0f323h),hl		;c0c2
	ld hl,0c0d0h		;c0c5
	ld (0c08ch),hl		;c0c8
	xor a			;c0cb
	ld (0c08eh),a		;c0cc
	ret			;c0cf

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc0d0..0xc200  (304 bytes)
DATA_C0D0:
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
