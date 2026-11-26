; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - res3 (se ejecuta en 0x0800)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00800


; ======================================================================
; CODIGO 0x0800..0x0806  (6 bytes)
; ======================================================================


L_0800:
	ld a,(0c056h)		;0800
	call 08075h		;0803   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0806..0x081a  (20 bytes)
DATA_0806:
	defb 01ah,008h,075h,008h,089h,008h,09ch,008h,0bch,008h,0dbh,008h,003h,009h,02ah,009h	; 0806  ..u...........*.
	defb 035h,009h,082h,009h	; 0816

; ======================================================================
; CODIGO 0x081a..0x09dd  (451 bytes)
; ======================================================================


L_081A:
	call 08643h		;081a   ; -> carg2 modo_normal
	ld a,00bh		;081d
	call 0897dh		;081f   ; -> carg2 lee_extra
	call L_172E		;0822
	call L_0867		;0825
	call L_154D		;0828
	call L_174C		;082b
	ld a,(0c061h)		;082e
	and a			;0831
	jr z,L_083E		;0832
	ld a,(0c008h)		;0834
	and 030h		;0837
	jp z,L_091E		;0839
	jr L_085F		;083c
L_083E:
	ld a,(0c047h)		;083e
	and a			;0841
	jp z,L_0855		;0842
	cp 001h		;0845
	jr z,L_085F		;0847
	cp 002h		;0849
	jr z,L_085F		;084b
	ld a,003h		;084d
	ld (0c056h),a		;084f
	jp L_08B1		;0852
L_0855:
	ld a,(0c04eh)		;0855
	and a			;0858
	jp z,L_085F		;0859
	jp L_091E		;085c
L_085F:
	ld a,007h		;085f
	ld (0c056h),a		;0861
	jp L_0922		;0864
L_0867:
	ld hl,0ca00h		;0867
	ld de,0ca01h		;086a
	ld bc,001ffh		;086d
	xor a			;0870
	ld (hl),a			;0871
	ldir		;0872
	ret			;0874
L_0875:
	ld a,(0c061h)		;0875
	and a			;0878
	jr nz,L_0883		;0879
	ld a,(0c103h)		;087b
	cp 001h		;087e
	jp nz,L_091E		;0880
L_0883:
	call L_0CF7		;0883
	jp L_0919		;0886
L_0889:
	ld a,(0c061h)		;0889
	and a			;088c
	jr nz,L_0897		;088d
	ld a,(0c103h)		;088f
	cp 002h		;0892
	jp nz,L_091E		;0894
L_0897:
	call L_0D79		;0897
	jr L_0919		;089a
L_089C:
	ld a,(0c061h)		;089c
	and a			;089f
	jr nz,L_08A9		;08a0
	ld a,(0c103h)		;08a2
	cp 003h		;08a5
	jr nz,L_08B1		;08a7
L_08A9:
	call L_0DC6		;08a9
	ld a,(0ca00h)		;08ac
	and a			;08af
	ret z			;08b0
L_08B1:
	xor a			;08b1
	ld (0c027h),a		;08b2
	ld a,001h		;08b5
	ld (0c028h),a		;08b7
	jr L_091E		;08ba
L_08BC:
	call L_174C		;08bc
	call L_1ED2		;08bf
	ld a,(0c028h)		;08c2
	and a			;08c5
	ret nz			;08c6
	ld a,004h		;08c7
	call 0897dh		;08c9   ; -> carg2 lee_extra
	ld a,(0c061h)		;08cc
	and a			;08cf
	jr nz,L_091E		;08d0
	ld a,(0c047h)		;08d2
	and a			;08d5
	jr z,L_091E		;08d6
	jp L_097D		;08d8
L_08DB:
	ld a,(0c061h)		;08db
	and a			;08de
	jr nz,L_08F3		;08df
	ld a,(0c039h)		;08e1
	cp 00fh		;08e4
	jr nz,L_091E		;08e6
	ld a,(0c140h)		;08e8
	and a			;08eb
	jr nz,L_091E		;08ec
	call L_0F09		;08ee
	jr L_0919		;08f1
L_08F3:
	call L_0F09		;08f3
	ld a,(0ca00h)		;08f6
	and a			;08f9
	ret z			;08fa
	call 08e58h		;08fb   ; -> carg2 fuente_15
	call L_0997		;08fe
	jr L_091E		;0901
L_0903:
	ld a,(0c061h)		;0903
	and a			;0906
	jr nz,L_0916		;0907
	ld a,(0c039h)		;0909
	cp 00fh		;090c
	jr nz,L_091E		;090e
	ld a,(0c140h)		;0910
	and a			;0913
	jr z,L_091E		;0914
L_0916:
	call L_133E		;0916
L_0919:
	ld a,(0ca00h)		;0919
	and a			;091c
	ret z			;091d
L_091E:
	ld hl,0c056h		;091e
	inc (hl)			;0921
L_0922:
	xor a			;0922
	ld (0ca01h),a		;0923
	ld (0ca00h),a		;0926
	ret			;0929
L_092A:
	call L_174C		;092a
	call L_0997		;092d
	call L_0A1A		;0930
	jr L_091E		;0933
L_0935:
	call L_174C		;0935
	ld a,(0c007h)		;0938
	and 030h		;093b
	ret z			;093d
	call 08116h		;093e   ; -> carg2 apaga_pantalla
	ld a,031h		;0941
	ld (0c08fh),a		;0943
	call 08f8bh		;0946   ; -> carg2 que_disco
	ld a,(0c08eh)		;0949
	and a			;094c
	jr z,L_0958		;094d
	call L_1501		;094f
	ld hl,00a44h		;0952
	jp 08476h		;0955   ; -> carg2 escribe
L_0958:
	ld a,001h		;0958
	call 09003h		;095a   ; -> son2fm entrada_pide o son2 L_9003
	ld a,(0c047h)		;095d
	and a			;0960
	jr nz,L_097D		;0961
	ld a,(0c04eh)		;0963
	and a			;0966
	jr z,L_097D		;0967
	ld a,(0c039h)		;0969
	cp 00fh		;096c
	jr z,L_0976		;096e
	ld hl,0c039h		;0970
	inc (hl)			;0973
	jr L_091E		;0974
L_0976:
	xor a			;0976
	ld (0c058h),a		;0977
	call L_1E9C		;097a
L_097D:
	xor a			;097d
	ld (0c057h),a		;097e
	ret			;0981
L_0982:
	call L_174C		;0982
	call L_1B4E		;0985
	ld a,(0ca00h)		;0988
	and a			;098b
	ret z			;098c
	ld a,(0c08eh)		;098d
	cp 002h		;0990
	jp z,L_09CE		;0992
	jr L_097D		;0995
L_0997:
	ld de,(0c02eh)		;0997
	inc d			;099b
	inc e			;099c
	ld c,d			;099d
	di			;099e
	ld a,(0f3dfh)		;099f
	res 4,a		;09a2
	out (c),a		;09a4
	ld (0f3dfh),a		;09a6
	ld a,080h		;09a9
	out (c),a		;09ab
	ld a,01fh		;09ad
	out (c),a		;09af
	ld a,082h		;09b1
	out (c),a		;09b3
	ld a,002h		;09b5
	out (c),a		;09b7
	ld a,099h		;09b9
	out (c),a		;09bb
	call 087d2h		;09bd   ; -> carg2 scroll_a_0
	ld hl,00000h		;09c0
	ld (0c022h),hl		;09c3
	ld hl,0867bh		;09c6
	ld (0c016h),hl		;09c9
	ei			;09cc
	ret			;09cd
L_09CE:
	call L_1501		;09ce
	ld hl,009ddh		;09d1
	call 08476h		;09d4   ; -> carg2 escribe
	ld hl,0c056h		;09d7
	ld (hl),008h		;09da
	ret			;09dc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x09dd..0x0a1a  (61 bytes)
DATA_09DD:
	defb 020h,040h,057h,052h,049h,054h,045h,000h,050h,052h,04fh,054h,045h,043h,054h,045h	; 09dd   @WRITE.PROTECTE
	defb 044h,0feh,020h,050h,050h,04ch,045h,041h,053h,045h,000h,043h,04fh,052h,052h,045h	; 09ed  D. PPLEASE.CORRE
	defb 043h,054h,000h,044h,049h,053h,04bh,0feh,030h,060h,041h,04eh,044h,000h,050h,055h	; 09fd  CT.DISK.0`AND.PU
	defb 053h,048h,000h,053h,050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 0a0d  SH.SPACE.KEY.

; ======================================================================
; CODIGO 0x0a1a..0x0a44  (42 bytes)
; ======================================================================


L_0A1A:
	ld hl,000d4h		;0a1a
	ld bc,0002ch		;0a1d
	xor a			;0a20
	ld d,001h		;0a21
	call 08273h		;0a23   ; -> carg2 rellena
	call 08e58h		;0a26   ; -> carg2 fuente_15
	call L_0A6D		;0a29
	call L_0A7B		;0a2c
	ld hl,00000h		;0a2f
	ld (0c022h),hl		;0a32
	ld a,001h		;0a35
	call 09003h		;0a37   ; -> son2fm entrada_pide o son2 L_9003
	call L_1501		;0a3a
	ld hl,00a44h		;0a3d
	call 08476h		;0a40   ; -> carg2 escribe
	ret			;0a43

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0a44..0x0a6d  (41 bytes)
DATA_0A44:
	defb 020h,040h,050h,04ch,045h,041h,053h,045h,000h,053h,045h,054h,000h,044h,049h,053h	; 0a44   @PLEASE.SET.DIS
	defb 04bh,000h,041h,0feh,030h,050h,041h,04eh,044h,000h,050h,055h,053h,048h,000h,053h	; 0a54  K.A.0PAND.PUSH.S
	defb 050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 0a64  PACE.KEY.

; ======================================================================
; CODIGO 0x0a6d..0x0a74  (7 bytes)
; ======================================================================


L_0A6D:
	ld hl,00a74h		;0a6d
	call 0818dh		;0a70   ; -> carg2 paleta_lista
	ret			;0a73

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0a74..0x0a7b  (7 bytes)
DATA_0A74:
	defb 000h,003h,001h,00fh,077h,007h,0ffh	; 0a74

; ======================================================================
; CODIGO 0x0a7b..0x0aa0  (37 bytes)
; ======================================================================


L_0A7B:
	ld hl,0c780h		;0a7b
	ld b,020h		;0a7e
L_0A80:
	ld (hl),0e0h		;0a80
	inc hl			;0a82
	inc hl			;0a83
	inc hl			;0a84
	inc hl			;0a85
	djnz L_0A80		;0a86
	ret			;0a88
L_0A89:
	call L_16EA		;0a89
	call 08109h		;0a8c   ; -> carg2 enciende_pantalla
	call 0812bh		;0a8f   ; -> carg2 apaga_sprites
	ld hl,00aa0h		;0a92
	call L_0B64		;0a95
	call 08116h		;0a98   ; -> carg2 apaga_pantalla
	ld a,003h		;0a9b
	jp L_1520		;0a9d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0aa0..0x0ab8  (24 bytes)
DATA_0AA0:
	defb 000h,005h,000h,000h,000h,0feh,020h,005h,080h,000h,000h,0feh,040h,005h,000h,000h	; 0aa0  ...... .....@...
	defb 001h,0feh,060h,005h,080h,000h,001h,0ffh	; 0ab0  ..`.....

; ======================================================================
; CODIGO 0x0ab8..0x0acd  (21 bytes)
; ======================================================================


L_0AB8:
	ld a,003h		;0ab8
	call L_1520		;0aba
	call L_16EA		;0abd
	ld hl,00acdh		;0ac0
	call L_0B64		;0ac3
	call 08116h		;0ac6   ; -> carg2 apaga_pantalla
	xor a			;0ac9
	jp L_140D		;0aca

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0acd..0x0ad9  (12 bytes)
DATA_0ACD:
	defb 080h,005h,000h,000h,001h,0feh,030h,003h,000h,000h,002h,0ffh	; 0acd  ......0.....

; ======================================================================
; CODIGO 0x0ad9..0x0ae6  (13 bytes)
; ======================================================================


L_0AD9:
	ld hl,00ae6h		;0ad9
	call L_0B1C		;0adc
	ld hl,00aebh		;0adf
	call L_0B1C		;0ae2
	ret			;0ae5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0ae6..0x0af0  (10 bytes)
DATA_0AE6:
	defb 0a0h,004h,000h,000h,002h,0b0h,004h,000h,080h,002h	; 0ae6  ..........

; ======================================================================
; CODIGO 0x0af0..0x0afc  (12 bytes)
; ======================================================================


L_0AF0:
	ld hl,00afch		;0af0
	call L_0B1C		;0af3
	ld hl,00b01h		;0af6
	jp L_0B1C		;0af9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0afc..0x0b06  (10 bytes)
DATA_0AFC:
	defb 0c0h,004h,000h,000h,002h,0d0h,004h,000h,080h,002h	; 0afc  ..........

; ======================================================================
; CODIGO 0x0b06..0x0b12  (12 bytes)
; ======================================================================


L_0B06:
	ld hl,00b12h		;0b06
	call L_0B1C		;0b09
	ld hl,00b17h		;0b0c
	jp L_0B1C		;0b0f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0b12..0x0b1c  (10 bytes)
DATA_0B12:
	defb 0e0h,004h,000h,000h,002h,0f0h,004h,000h,080h,002h	; 0b12  ..........

; ======================================================================
; CODIGO 0x0b1c..0x0c19  (253 bytes)
; ======================================================================


L_0B1C:
	ld e,(hl)			;0b1c
	inc hl			;0b1d
	ld d,(hl)			;0b1e
	inc hl			;0b1f
	push hl			;0b20
	ld hl,01000h		;0b21
	call 0893dh		;0b24   ; -> carg2 lee_4000
	pop hl			;0b27
	call L_0B2C		;0b28
	ret			;0b2b
L_0B2C:
	ld e,(hl)			;0b2c
	inc hl			;0b2d
	ld d,(hl)			;0b2e
	inc hl			;0b2f
	ld a,(hl)			;0b30
	ld b,a			;0b31
	ld hl,04000h		;0b32
	call L_0B52		;0b35
	ld a,d			;0b38
	add a,040h		;0b39
	ld d,a			;0b3b
	call L_0B52		;0b3c
	ld a,d			;0b3f
	sub 040h		;0b40
	ld d,a			;0b42
	ld a,e			;0b43
	add a,040h		;0b44
	ld e,a			;0b46
	call L_0B52		;0b47
	ld a,d			;0b4a
	add a,040h		;0b4b
	ld d,a			;0b4d
	call L_0B52		;0b4e
	ret			;0b51
L_0B52:
	push bc			;0b52
	push de			;0b53
	push hl			;0b54
	ld a,b			;0b55
	ld bc,04040h		;0b56
	call 082f3h		;0b59   ; -> carg2 manda_bytes
	pop hl			;0b5c
	ld a,h			;0b5d
	add a,008h		;0b5e
	ld h,a			;0b60
	pop de			;0b61
	pop bc			;0b62
	ret			;0b63
L_0B64:
	ld e,(hl)			;0b64
	inc hl			;0b65
	ld d,(hl)			;0b66
	inc hl			;0b67
	push hl			;0b68
	ld hl,02000h		;0b69
	call 0893dh		;0b6c   ; -> carg2 lee_4000
	pop hl			;0b6f
	push hl			;0b70
	call L_0B7E		;0b71
	pop hl			;0b74
	inc hl			;0b75
	inc hl			;0b76
	inc hl			;0b77
	ld a,(hl)			;0b78
	inc hl			;0b79
	inc a			;0b7a
	jr nz,L_0B64		;0b7b
	ret			;0b7d
L_0B7E:
	ld e,(hl)			;0b7e
	inc hl			;0b7f
	ld d,(hl)			;0b80
	inc hl			;0b81
	ld a,(hl)			;0b82
	ld hl,04000h		;0b83
	ld b,008h		;0b86
L_0B88:
	push bc			;0b88
	push af			;0b89
	push hl			;0b8a
	push de			;0b8b
	ld bc,04040h		;0b8c
	call 082f3h		;0b8f   ; -> carg2 manda_bytes
	pop de			;0b92
	ld a,d			;0b93
	add a,040h		;0b94
	ld d,a			;0b96
	jr nc,L_0B9D		;0b97
	ld a,e			;0b99
	add a,040h		;0b9a
	ld e,a			;0b9c
L_0B9D:
	pop hl			;0b9d
	ld a,h			;0b9e
	add a,008h		;0b9f
	ld h,a			;0ba1
	pop af			;0ba2
	pop bc			;0ba3
	djnz L_0B88		;0ba4
	ret			;0ba6
L_0BA7:
	di			;0ba7
	ld a,(0c02eh)		;0ba8
	ld c,a			;0bab
	inc c			;0bac
	ld a,(0f3dfh)		;0bad
	set 4,a		;0bb0
	out (c),a		;0bb2
	ld (0f3dfh),a		;0bb4
	ld a,080h		;0bb7
	out (c),a		;0bb9
	ld a,03fh		;0bbb
	out (c),a		;0bbd
	ld a,082h		;0bbf
	out (c),a		;0bc1
	ld a,007h		;0bc3
	out (c),a		;0bc5
	ld a,099h		;0bc7
	out (c),a		;0bc9
	ld a,(0ca28h)		;0bcb
	out (c),a		;0bce
	ld a,093h		;0bd0
	out (c),a		;0bd2
	ld hl,00ca4h		;0bd4
	ld (0c016h),hl		;0bd7
	ei			;0bda
	xor a			;0bdb
	ld (0ca20h),a		;0bdc
	ret			;0bdf
L_0BE0:
	di			;0be0
	ld a,(0c02eh)		;0be1
	ld c,a			;0be4
	inc c			;0be5
	ld a,(0f3dfh)		;0be6
	set 4,a		;0be9
	out (c),a		;0beb
	ld (0f3dfh),a		;0bed
	ld a,080h		;0bf0
	out (c),a		;0bf2
	ld a,07fh		;0bf4
	out (c),a		;0bf6
	ld a,082h		;0bf8
	out (c),a		;0bfa
	ld a,007h		;0bfc
	out (c),a		;0bfe
	ld a,099h		;0c00
	out (c),a		;0c02
	ld a,(0ca28h)		;0c04
	out (c),a		;0c07
	ld a,093h		;0c09
	out (c),a		;0c0b
	ld hl,00c19h		;0c0d
	ld (0c016h),hl		;0c10
	ei			;0c13
	xor a			;0c14
	ld (0ca20h),a		;0c15
	ret			;0c18

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c19..0x0cf7  (222 bytes)
DATA_0C19:
	defb 0f3h,0cdh,007h,080h,0a7h,0f2h,06eh,00ch,03ah,02fh,0c0h,04fh,00ch,0cdh,042h,00ch	; 0c19  ......n.:/.O..B.
	defb 03ah,027h,0cah,0edh,079h,03eh,097h,0edh,079h,03ah,028h,0cah,0edh,079h,03eh,093h	; 0c29  :'..y>..y:(..y>.
	defb 0edh,079h,0afh,032h,020h,0cah,0c3h,00dh,087h,02ah,025h,0cah,018h,00dh,02ah,023h	; 0c39  .y.2 ....*%...*#
	defb 0cah,018h,008h,02ah,02ah,0cah,018h,003h,02ah,021h,0cah,07ch,01fh,01fh,0e6h,03fh	; 0c49  ...**...*!.|...?
	defb 0edh,044h,029h,06fh,07ch,0e6h,007h,067h,0edh,069h,03eh,09ah,0edh,079h,000h,0edh	; 0c59  .D)o|..g.i>..y..
	defb 061h,03ch,0edh,079h,0c9h,0edh,05bh,02eh,0c0h,014h,01ch,03ah,020h,0cah,0a7h,020h	; 0c69  a<.y..[....: ..
	defb 01ch,0cdh,07dh,088h,0cdh,08ah,088h,0cdh,047h,00ch,03ah,029h,0cah,0edh,079h,03eh	; 0c79  ..}.....G.:)..y>
	defb 093h,0edh,079h,0cdh,094h,088h,0fbh,03eh,001h,032h,020h,0cah,0c9h,0cdh,07dh,088h	; 0c89  ..y....>.2 ...}.
	defb 0cdh,08ah,088h,0cdh,051h,00ch,0cdh,094h,088h,0fbh,0c9h,0f3h,0cdh,007h,080h,0a7h	; 0c99  ....Q...........
	defb 0f2h,0afh,00ch,0c3h,021h,00ch,0edh,05bh,02eh,0c0h,014h,01ch,03ah,020h,0cah,0a7h	; 0ca9  ....!..[....: ..
	defb 020h,01ch,0cdh,07dh,088h,0cdh,08ah,088h,0cdh,047h,00ch,03ah,029h,0cah,0edh,079h	; 0cb9   ..}.....G.:)..y
	defb 03eh,093h,0edh,079h,0cdh,094h,088h,0fbh,03eh,001h,032h,020h,0cah,0c9h,0cdh,07dh	; 0cc9  >..y....>.2 ...}
	defb 088h,0cdh,08ah,088h,0cdh,04ch,00ch,04bh,0cdh,0ech,00ch,0cdh,051h,00ch,0cdh,094h	; 0cd9  .....L.K....Q...
	defb 088h,0fbh,0c9h,006h,006h,0edh,078h,0e6h,020h,028h,0fah,010h,0f8h,0c9h	; 0ce9  ......x. (....

; ======================================================================
; CODIGO 0x0cf7..0x0cfd  (6 bytes)
; ======================================================================


L_0CF7:
	ld a,(0ca01h)		;0cf7
	call 08075h		;0cfa   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0cfd..0x0d0b  (14 bytes)
DATA_0CFD:
	defb 00bh,00dh,019h,00dh,01eh,00dh,025h,00dh,03eh,00dh,04ch,00dh,067h,00dh	; 0cfd  ......%.>.L.g.

; ======================================================================
; CODIGO 0x0d0b..0x0d7f  (116 bytes)
; ======================================================================


L_0D0B:
	call 08116h		;0d0b   ; -> carg2 apaga_pantalla
	call L_1548		;0d0e
	call L_0E27		;0d11
	call L_0E18		;0d14
	jr L_0D62		;0d17
L_0D19:
	call L_0BA7		;0d19
	jr L_0D62		;0d1c
L_0D1E:
	ld a,00dh		;0d1e
	call 09003h		;0d20   ; -> son2fm entrada_pide o son2 L_9003
	jr L_0D62		;0d23
L_0D25:
	ld hl,(0ca04h)		;0d25
	dec hl			;0d28
	ld (0ca04h),hl		;0d29
	ld a,h			;0d2c
	or l			;0d2d
	ret nz			;0d2e
	call 08109h		;0d2f   ; -> carg2 enciende_pantalla
	xor a			;0d32
	ld (0ca18h),a		;0d33
	ld hl,00618h		;0d36
	ld (0ca04h),hl		;0d39
	jr L_0D62		;0d3c
L_0D3E:
	call L_0E95		;0d3e
	ld a,(0ca18h)		;0d41
	and a			;0d44
	ret z			;0d45
	xor a			;0d46
	ld (0ca18h),a		;0d47
	jr L_0D62		;0d4a
L_0D4C:
	ld a,(0ca18h)		;0d4c
	and a			;0d4f
	call z,L_0ECA		;0d50
	call L_167A		;0d53
	jr L_0D58		;0d56
L_0D58:
	ld hl,(0ca04h)		;0d58
	dec hl			;0d5b
	ld (0ca04h),hl		;0d5c
	ld a,h			;0d5f
	or l			;0d60
	ret nz			;0d61
L_0D62:
	ld hl,0ca01h		;0d62
	inc (hl)			;0d65
	ret			;0d66
L_0D67:
	ld a,001h		;0d67
	call 09003h		;0d69   ; -> son2fm entrada_pide o son2 L_9003
	call 08116h		;0d6c   ; -> carg2 apaga_pantalla
	call L_16CA		;0d6f
	ld a,001h		;0d72
	ld (0ca00h),a		;0d74
	jr L_0D62		;0d77
L_0D79:
	ld a,(0ca01h)		;0d79
	call 08075h		;0d7c   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0d7f..0x0d8b  (12 bytes)
DATA_0D7F:
	defb 08bh,00dh,099h,00dh,09eh,00dh,0ach,00dh,0bah,00dh,067h,00dh	; 0d7f  ..........g.

; ======================================================================
; CODIGO 0x0d8b..0x0dcc  (65 bytes)
; ======================================================================


L_0D8B:
	call 08116h		;0d8b   ; -> carg2 apaga_pantalla
	call L_1548		;0d8e
	call L_0E46		;0d91
	call L_0E18		;0d94
	jr $-53		;0d97
L_0D99:
	call L_0BA7		;0d99
	jr $-58		;0d9c
L_0D9E:
	xor a			;0d9e
	ld (0ca18h),a		;0d9f
	call 08109h		;0da2   ; -> carg2 enciende_pantalla
	ld a,00eh		;0da5
	call 09003h		;0da7   ; -> son2fm entrada_pide o son2 L_9003
	jr $-72		;0daa
L_0DAC:
	call L_0E95		;0dac
	ld a,(0ca18h)		;0daf
	and a			;0db2
	ret z			;0db3
	xor a			;0db4
	ld (0ca18h),a		;0db5
	jr $-86		;0db8
L_0DBA:
	ld a,(0ca18h)		;0dba
	and a			;0dbd
	call z,L_0ECA		;0dbe
	call L_167A		;0dc1
	jr $-108		;0dc4
L_0DC6:
	ld a,(0ca01h)		;0dc6
	call 08075h		;0dc9   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0dcc..0x0dd8  (12 bytes)
DATA_0DCC:
	defb 0d8h,00dh,0e7h,00dh,0edh,00dh,0fch,00dh,00bh,00eh,067h,00dh	; 0dcc  ..........g.

; ======================================================================
; CODIGO 0x0dd8..0x0e84  (172 bytes)
; ======================================================================


L_0DD8:
	call 08116h		;0dd8   ; -> carg2 apaga_pantalla
	call L_1548		;0ddb
	call L_0E65		;0dde
	call L_0E18		;0de1
	jp L_0D62		;0de4
L_0DE7:
	call L_0BA7		;0de7
	jp L_0D62		;0dea
L_0DED:
	call 08109h		;0ded   ; -> carg2 enciende_pantalla
	ld a,00eh		;0df0
	call 09003h		;0df2   ; -> son2fm entrada_pide o son2 L_9003
	xor a			;0df5
	ld (0ca18h),a		;0df6
	jp L_0D62		;0df9
L_0DFC:
	call L_0E95		;0dfc
	ld a,(0ca18h)		;0dff
	and a			;0e02
	ret z			;0e03
	xor a			;0e04
	ld (0ca18h),a		;0e05
	jp L_0D62		;0e08
L_0E0B:
	ld a,(0ca18h)		;0e0b
	and a			;0e0e
	call z,L_0ECA		;0e0f
	call L_167A		;0e12
	jp L_0D58		;0e15
L_0E18:
	ld a,08bh		;0e18
	ld (0ca28h),a		;0e1a
	ld a,09eh		;0e1d
	ld (0ca29h),a		;0e1f
	xor a			;0e22
	ld (0ca27h),a		;0e23
	ret			;0e26
L_0E27:
	call L_0AD9		;0e27
	ld ix,01a5eh		;0e2a
	call L_15C5		;0e2e
	ld hl,00edbh		;0e31
	call 0818dh		;0e34   ; -> carg2 paleta_lista
	ld hl,01aa7h		;0e37
	ld a,03ch		;0e3a
	call L_1643		;0e3c
	ld hl,0012ch		;0e3f
	ld (0ca04h),hl		;0e42
	ret			;0e45
L_0E46:
	call L_0AF0		;0e46
	ld ix,01a7bh		;0e49
	call L_15C5		;0e4d
	ld hl,00edbh		;0e50
	call 0818dh		;0e53   ; -> carg2 paleta_lista
	ld hl,01acbh		;0e56
	ld a,03ch		;0e59
	call L_1643		;0e5b
	ld hl,00294h		;0e5e
	ld (0ca04h),hl		;0e61
	ret			;0e64
L_0E65:
	call L_0B06		;0e65
	ld ix,01a91h		;0e68
	call L_15C5		;0e6c
	ld hl,00edbh		;0e6f
	call 0818dh		;0e72   ; -> carg2 paleta_lista
	ld hl,01aefh		;0e75
	ld a,03ch		;0e78
	call L_1643		;0e7a
	ld hl,00294h		;0e7d
	ld (0ca04h),hl		;0e80
	ret			;0e83

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0e84..0x0e95  (17 bytes)
DATA_0E84:
	defb 03ah,024h,0cah,0c6h,0ffh,032h,024h,0cah,03ah,02bh,0cah,0c6h,0feh,032h,02bh,0cah	; 0e84  :$...2$.:+...2+.
	defb 0c9h	; 0e94

; ======================================================================
; CODIGO 0x0e95..0x0edb  (70 bytes)
; ======================================================================


L_0E95:
	call L_0E9C		;0e95
	call L_0EBD		;0e98
	ret			;0e9b
L_0E9C:
	ld a,(0ca26h)		;0e9c
	add a,004h		;0e9f
	ld (0ca26h),a		;0ea1
	ld a,(0ca24h)		;0ea4
	add a,004h		;0ea7
	ld (0ca24h),a		;0ea9
	ld a,(0ca2bh)		;0eac
	add a,004h		;0eaf
	ld (0ca2bh),a		;0eb1
	ld a,(0ca22h)		;0eb4
	add a,004h		;0eb7
	ld (0ca22h),a		;0eb9
	ret			;0ebc
L_0EBD:
	ld hl,0ca26h		;0ebd
	ld a,(hl)			;0ec0
	cp 080h		;0ec1
	ret nz			;0ec3
	ld a,001h		;0ec4
	ld (0ca18h),a		;0ec6
	ret			;0ec9
L_0ECA:
	ld a,(0ca24h)		;0eca
	add a,004h		;0ecd
	ld (0ca24h),a		;0ecf
	cp 080h		;0ed2
	ret nz			;0ed4
	ld a,001h		;0ed5
	ld (0ca18h),a		;0ed7
	ret			;0eda

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0edb..0x0f09  (46 bytes)
DATA_0EDB:
	defb 001h,074h,006h,002h,062h,004h,003h,030h,002h,004h,007h,004h,005h,004h,000h,006h	; 0edb  .t..b..0........
	defb 056h,005h,007h,060h,000h,008h,000h,003h,009h,040h,000h,00ah,070h,003h,00bh,077h	; 0eeb  V..`.....@..p..w
	defb 007h,00ch,000h,002h,00dh,070h,006h,00eh,025h,003h,00fh,000h,000h,0ffh	; 0efb  .....p..%.....

; ======================================================================
; CODIGO 0x0f09..0x0f0f  (6 bytes)
; ======================================================================


L_0F09:
	ld a,(0ca01h)		;0f09
	call 08075h		;0f0c   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0f0f..0x0f3d  (46 bytes)
DATA_0F0F:
	defb 03dh,00fh,069h,00fh,06fh,00fh,085h,00fh,099h,00fh,0aeh,00fh,0cch,00fh,0e1h,00fh	; 0f0f  =.i.o...........
	defb 000h,010h,021h,010h,03ch,010h,059h,010h,078h,010h,08fh,010h,0aeh,010h,0c3h,010h	; 0f1f  ..!.<.Y.x.......
	defb 0e8h,010h,0f6h,010h,004h,011h,014h,011h,02bh,011h,03ch,011h,051h,011h	; 0f2f  ........+.<.Q.

; ======================================================================
; CODIGO 0x0f3d..0x1304  (967 bytes)
; ======================================================================


L_0F3D:
	call 08116h		;0f3d   ; -> carg2 apaga_pantalla
	call L_1534		;0f40
	call L_0A89		;0f43
	ld a,007h		;0f46
	call 09003h		;0f48   ; -> son2fm entrada_pide o son2 L_9003
	ld a,00bh		;0f4b
	ld (0ca28h),a		;0f4d
	ld a,05ch		;0f50
	ld (0ca29h),a		;0f52
	ld hl,08000h		;0f55
	ld (0ca25h),hl		;0f58
	ld (0ca23h),hl		;0f5b
	ld (0ca21h),hl		;0f5e
	ld a,064h		;0f61
	ld (0ca27h),a		;0f63
	jp L_1073		;0f66
L_0F69:
	call L_0BE0		;0f69
	jp L_1073		;0f6c
L_0F6F:
	call L_117E		;0f6f
	call L_158D		;0f72
	call 08109h		;0f75   ; -> carg2 enciende_pantalla
	call 0812bh		;0f78   ; -> carg2 apaga_sprites
	call L_11BC		;0f7b
	xor a			;0f7e
	ld (0ca18h),a		;0f7f
	jp L_1073		;0f82
L_0F85:
	call L_11E2		;0f85
	call L_167A		;0f88
	ld a,(0ca18h)		;0f8b
	and a			;0f8e
	ret z			;0f8f
	ld hl,001e0h		;0f90
	ld (0ca02h),hl		;0f93
	jp L_1073		;0f96
L_0F99:
	call L_167A		;0f99
	ld hl,(0ca02h)		;0f9c
	dec hl			;0f9f
	ld (0ca02h),hl		;0fa0
	ld a,h			;0fa3
	or l			;0fa4
	ret nz			;0fa5
	ld hl,0ca02h		;0fa6
	ld (hl),032h		;0fa9
	jp L_1073		;0fab
L_0FAE:
	call L_1228		;0fae
	call L_167A		;0fb1
	ld hl,0ca02h		;0fb4
	dec (hl)			;0fb7
	ret nz			;0fb8
	ld hl,08000h		;0fb9
	ld (0ca23h),hl		;0fbc
	ld hl,00258h		;0fbf
	ld (0ca02h),hl		;0fc2
	xor a			;0fc5
	ld (0ca1dh),a		;0fc6
	jp L_1073		;0fc9
L_0FCC:
	call L_167A		;0fcc
	call L_1185		;0fcf
	ld hl,0ca02h		;0fd2
	dec (hl)			;0fd5
	ret nz			;0fd6
	xor a			;0fd7
	ld (0ca18h),a		;0fd8
	ld (0ca1dh),a		;0fdb
	jp L_1073		;0fde
L_0FE1:
	call L_1203		;0fe1
	call L_167A		;0fe4
	call L_116E		;0fe7
	call L_1157		;0fea
	ld a,(0ca18h)		;0fed
	and a			;0ff0
	ret z			;0ff1
	ld hl,002eeh		;0ff2
	ld (0ca02h),hl		;0ff5
	ld a,02ch		;0ff8
	ld (0ca29h),a		;0ffa
	jp L_1073		;0ffd
L_1000:
	call L_121F		;1000
	call L_167A		;1003
	call L_1157		;1006
	ld hl,(0ca02h)		;1009
	dec hl			;100c
	ld (0ca02h),hl		;100d
	ld a,l			;1010
	or h			;1011
	ret nz			;1012
	ld hl,0ca02h		;1013
	ld (hl),030h		;1016
	ld hl,00000h		;1018
	ld (0ca25h),hl		;101b
	jp L_1073		;101e
L_1021:
	call L_1228		;1021
	call L_121F		;1024
	call L_1157		;1027
	call L_1261		;102a
	ld hl,0ca02h		;102d
	dec (hl)			;1030
	ret nz			;1031
	xor a			;1032
	ld (0ca1dh),a		;1033
	ld (0ca18h),a		;1036
	jp L_1073		;1039
L_103C:
	call L_1214		;103c
	call L_121F		;103f
	call L_1157		;1042
	call L_1195		;1045
	ld a,(0ca18h)		;1048
	and a			;104b
	ret z			;104c
	call L_11CC		;104d
	ld hl,001c2h		;1050
	ld (0ca02h),hl		;1053
	jp L_1073		;1056
L_1059:
	call L_121F		;1059
	call L_1157		;105c
	call L_167A		;105f
	ld hl,(0ca02h)		;1062
	dec hl			;1065
	ld (0ca02h),hl		;1066
	ld a,h			;1069
	or l			;106a
	ret nz			;106b
	xor a			;106c
	ld (0ca18h),a		;106d
	ld (0ca1dh),a		;1070
L_1073:
	ld hl,0ca01h		;1073
	inc (hl)			;1076
	ret			;1077
L_1078:
	call L_1214		;1078
	call L_121F		;107b
	call L_1157		;107e
	call L_11A5		;1081
	ld a,(0ca18h)		;1084
	and a			;1087
	ret z			;1088
	call L_11C4		;1089
	jp L_1073		;108c
L_108F:
	call L_121F		;108f
	call L_1157		;1092
	ld a,(0ca10h)		;1095
	and a			;1098
	call z,L_164E		;1099
	ld a,(0ca10h)		;109c
	and a			;109f
	ret z			;10a0
	ld a,(0ca24h)		;10a1
	cp 080h		;10a4
	ret nz			;10a6
	xor a			;10a7
	ld (0ca18h),a		;10a8
	jp L_1073		;10ab
L_10AE:
	call L_121F		;10ae
	call L_1157		;10b1
	call L_1231		;10b4
	ld a,(0ca24h)		;10b7
	and a			;10ba
	ret nz			;10bb
	xor a			;10bc
	ld (0ca18h),a		;10bd
	jp L_1073		;10c0
L_10C3:
	call L_11D4		;10c3
	call L_1247		;10c6
	ld a,(0ca18h)		;10c9
	and a			;10cc
	ret z			;10cd
	ld hl,08000h		;10ce
	ld (0ca25h),hl		;10d1
	ld (0ca23h),hl		;10d4
	ld (0ca21h),hl		;10d7
	xor a			;10da
	ld (0ca27h),a		;10db
	call L_11B5		;10de
	xor a			;10e1
	ld (0ca18h),a		;10e2
	jp L_1073		;10e5
L_10E8:
	call L_11E2		;10e8
	ld a,(0ca18h)		;10eb
	and a			;10ee
	ret z			;10ef
	call L_1274		;10f0
	jp L_1073		;10f3
L_10F6:
	call L_127D		;10f6
	ld a,(0ca10h)		;10f9
	and a			;10fc
	ret z			;10fd
	call L_1281		;10fe
	jp L_1073		;1101
L_1104:
	call L_1290		;1104
	ld a,(0ca18h)		;1107
	and a			;110a
	ret z			;110b
	ld hl,0ca02h		;110c
	ld (hl),0b4h		;110f
	jp L_1073		;1111
L_1114:
	ld hl,0ca02h		;1114
	dec (hl)			;1117
	ret nz			;1118
	call L_12EE		;1119
	ld hl,08000h		;111c
	ld (0ca25h),hl		;111f
	ld (0ca23h),hl		;1122
	ld (0ca21h),hl		;1125
	jp L_1073		;1128
L_112B:
	call L_130B		;112b
	ld a,(0ca18h)		;112e
	and a			;1131
	ret z			;1132
	ld hl,002d0h		;1133
	ld (0ca02h),hl		;1136
	jp L_1073		;1139
L_113C:
	ld hl,(0ca02h)		;113c
	dec hl			;113f
	ld (0ca02h),hl		;1140
	ld a,h			;1143
	or l			;1144
	ret nz			;1145
	ld a,001h		;1146
	call 09003h		;1148   ; -> son2fm entrada_pide o son2 L_9003
	call 08116h		;114b   ; -> carg2 apaga_pantalla
	jp L_1073		;114e
L_1151:
	ld a,001h		;1151
	ld (0ca00h),a		;1153
	ret			;1156
L_1157:
	ld a,(0c003h)		;1157
	ld b,a			;115a
	and 003h		;115b
	ret nz			;115d
	bit 2,b		;115e
	ld ix,01a0fh		;1160
	jr z,L_116A		;1164
	ld ix,01a1eh		;1166
L_116A:
	call L_15C5		;116a
	ret			;116d
L_116E:
	ld a,(0ca1dh)		;116e
	ld ix,018e3h		;1171
	ld b,0f8h		;1175
	call L_161A		;1177
	ld (0ca1dh),a		;117a
	ret			;117d
L_117E:
	ld ix,018d3h		;117e
	jp L_15C5		;1182
L_1185:
	ld a,(0ca1dh)		;1185
	ld ix,018dbh		;1188
	ld b,008h		;118c
	call L_161A		;118e
	ld (0ca1dh),a		;1191
	ret			;1194
L_1195:
	ld a,(0ca1dh)		;1195
	ld ix,018ebh		;1198
	ld b,010h		;119c
	call L_161A		;119e
	ld (0ca1dh),a		;11a1
	ret			;11a4
L_11A5:
	ld a,(0ca1dh)		;11a5
	ld ix,018f3h		;11a8
	ld b,010h		;11ac
	call L_161A		;11ae
	ld (0ca1dh),a		;11b1
	ret			;11b4
L_11B5:
	ld ix,018fbh		;11b5
	jp L_15C5		;11b9
L_11BC:
	ld hl,01911h		;11bc
	ld a,01eh		;11bf
	jp L_1643		;11c1
L_11C4:
	ld hl,01959h		;11c4
	ld a,096h		;11c7
	jp L_1643		;11c9
L_11CC:
	ld hl,01935h		;11cc
	ld a,05ah		;11cf
	jp L_1643		;11d1
L_11D4:
	call L_11EA		;11d4
	ld a,(0ca26h)		;11d7
	and a			;11da
	ret nz			;11db
	ld a,001h		;11dc
	ld (0ca18h),a		;11de
	ret			;11e1
L_11E2:
	call L_11EA		;11e2
	ld a,(0ca26h)		;11e5
	jr L_120B		;11e8
L_11EA:
	ld a,(0ca26h)		;11ea
	add a,0f8h		;11ed
	ld (0ca26h),a		;11ef
	ld a,(0ca24h)		;11f2
	add a,0f8h		;11f5
	ld (0ca24h),a		;11f7
	ld a,(0ca22h)		;11fa
	add a,0f8h		;11fd
	ld (0ca22h),a		;11ff
	ret			;1202
L_1203:
	ld a,(0ca24h)		;1203
	add a,0f8h		;1206
	ld (0ca24h),a		;1208
L_120B:
	and 07fh		;120b
	ret nz			;120d
	ld a,001h		;120e
	ld (0ca18h),a		;1210
	ret			;1213
L_1214:
	ld a,(0ca26h)		;1214
	add a,0fch		;1217
	ld (0ca26h),a		;1219
	jp L_120B		;121c
L_121F:
	ld a,(0ca24h)		;121f
	add a,004h		;1222
	ld (0ca24h),a		;1224
	ret			;1227
L_1228:
	ld a,(0ca27h)		;1228
	add a,0feh		;122b
	ld (0ca27h),a		;122d
	ret			;1230
L_1231:
	ld a,(0ca24h)		;1231
	neg		;1234
	add a,a			;1236
	sub 008h		;1237
	ld h,a			;1239
	ld l,010h		;123a
	ld bc,00820h		;123c
	ld d,003h		;123f
	ld a,000h		;1241
	call 08273h		;1243   ; -> carg2 rellena
	ret			;1246
L_1247:
	ld d,000h		;1247
	ld a,(0ca26h)		;1249
	neg		;124c
	add a,a			;124e
	rl d		;124f
	ld h,a			;1251
	ld l,000h		;1252
	ld bc,L_1000		;1254
	ld a,003h		;1257
	sub d			;1259
	ld d,a			;125a
	ld a,000h		;125b
	call 08273h		;125d   ; -> carg2 rellena
	ret			;1260
L_1261:
	ld a,(0ca27h)		;1261
	add a,0d4h		;1264
	ld l,a			;1266
	ld h,000h		;1267
	ld bc,00002h		;1269
	ld a,000h		;126c
	ld d,002h		;126e
	call 08273h		;1270   ; -> carg2 rellena
	ret			;1273
L_1274:
	ld hl,01962h		;1274
	ld a,0b4h		;1277
	call L_1643		;1279
	ret			;127c
L_127D:
	call L_1664		;127d
	ret			;1280
L_1281:
	xor a			;1281
	ld (0ca18h),a		;1282
	ld a,010h		;1285
	ld (0ca40h),a		;1287
	ld a,006h		;128a
	ld (0ca04h),a		;128c
	ret			;128f
L_1290:
	ld hl,0ca04h		;1290
	dec (hl)			;1293
	ret nz			;1294
	ld (hl),006h		;1295
	ld hl,0ca40h		;1297
	dec (hl)			;129a
	jr z,L_12A2		;129b
	ld a,(hl)			;129d
	call L_12A8		;129e
	ret			;12a1
L_12A2:
	ld a,001h		;12a2
	ld (0ca18h),a		;12a4
	ret			;12a7
L_12A8:
	ld c,a			;12a8
	ld hl,01594h		;12a9
L_12AC:
	ld a,(hl)			;12ac
	ld b,a			;12ad
	inc b			;12ae
	ret z			;12af
	inc hl			;12b0
	push af			;12b1
	ld a,(hl)			;12b2
	rra			;12b3
	rra			;12b4
	rra			;12b5
	rra			;12b6
	and 00fh		;12b7
	call L_12D6		;12b9
	add a,a			;12bc
	add a,a			;12bd
	add a,a			;12be
	add a,a			;12bf
	ld d,a			;12c0
	ld a,(hl)			;12c1
	and 00fh		;12c2
	call L_12D6		;12c4
	or d			;12c7
	ld d,a			;12c8
	inc hl			;12c9
	ld a,(hl)			;12ca
	call L_12D6		;12cb
	ld e,a			;12ce
	inc hl			;12cf
	pop af			;12d0
	call 08141h		;12d1   ; -> carg2 pon_color
	jr L_12AC		;12d4
L_12D6:
	push hl			;12d6
	push bc			;12d7
	push de			;12d8
	ld b,c			;12d9
	ld c,a			;12da
	ld a,b			;12db
	and a			;12dc
	ld a,000h		;12dd
	jr z,L_12EA		;12df
L_12E1:
	add a,c			;12e1
	djnz L_12E1		;12e2
	rra			;12e4
	rra			;12e5
	rra			;12e6
	rra			;12e7
	and 00fh		;12e8
L_12EA:
	pop de			;12ea
	pop bc			;12eb
	pop hl			;12ec
	ret			;12ed
L_12EE:
	xor a			;12ee
	ld (0ca40h),a		;12ef
	ld (0ca18h),a		;12f2
	ld a,01eh		;12f5
	ld (0ca04h),a		;12f7
	ld hl,01304h		;12fa
	call 0818dh		;12fd   ; -> carg2 paleta_lista
	call L_1B13		;1300
	ret			;1303

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1304..0x130b  (7 bytes)
DATA_1304:
	defb 000h,000h,000h,00fh,000h,000h,0ffh	; 1304

; ======================================================================
; CODIGO 0x130b..0x132e  (35 bytes)
; ======================================================================


L_130B:
	ld hl,0ca04h		;130b
	dec (hl)			;130e
	ret nz			;130f
	ld (hl),01eh		;1310
	ld hl,0ca40h		;1312
	inc (hl)			;1315
	ld a,(hl)			;1316
	cp 008h		;1317
	jr nc,L_1328		;1319
	ld hl,0132eh		;131b
	call 08062h		;131e   ; -> carg2 palabra_tabla
	ld a,00fh		;1321
	ex de,hl			;1323
	call 08141h		;1324   ; -> carg2 pon_color
	ret			;1327
L_1328:
	ld a,001h		;1328
	ld (0ca18h),a		;132a
	ret			;132d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x132e..0x133e  (16 bytes)
DATA_132E:
	defb 000h,000h,000h,010h,000h,020h,000h,030h,001h,040h,002h,050h,003h,060h,004h,070h	; 132e  ..... .0.@.P.`.p

; ======================================================================
; CODIGO 0x133e..0x1344  (6 bytes)
; ======================================================================


L_133E:
	ld a,(0ca01h)		;133e
	call 08075h		;1341   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1344..0x1352  (14 bytes)
DATA_1344:
	defb 052h,013h,082h,013h,097h,013h,0a9h,013h,0c2h,013h,0e0h,013h,0f1h,013h	; 1344  R.............

; ======================================================================
; CODIGO 0x1352..0x14cf  (381 bytes)
; ======================================================================


L_1352:
	call L_1501		;1352
	call L_0AB8		;1355
	ld a,003h		;1358
	call L_1520		;135a
	ld ix,01a2dh		;135d
	call L_15C5		;1361
	ld hl,01a35h		;1364
	ld a,0fah		;1367
	call L_1643		;1369
	call 08109h		;136c   ; -> carg2 enciende_pantalla
	ld a,00ch		;136f
	call 09003h		;1371   ; -> son2fm entrada_pide o son2 L_9003
	call L_1420		;1374
	ld hl,000f0h		;1377
	ld (0ca02h),hl		;137a
L_137D:
	ld hl,0ca01h		;137d
	inc (hl)			;1380
	ret			;1381
L_1382:
	ld hl,(0ca02h)		;1382
	dec hl			;1385
	ld (0ca02h),hl		;1386
	ld a,h			;1389
	or l			;138a
	ret nz			;138b
	call L_142D		;138c
	ld hl,0003ch		;138f
	ld (0ca02h),hl		;1392
	jr L_137D		;1395
L_1397:
	ld hl,(0ca02h)		;1397
	dec hl			;139a
	ld (0ca02h),hl		;139b
	ld a,h			;139e
	or l			;139f
	ret nz			;13a0
	ld hl,001e0h		;13a1
	ld (0ca02h),hl		;13a4
	jr L_137D		;13a7
L_13A9:
	ld a,(0ca10h)		;13a9
	and a			;13ac
	call z,L_164E		;13ad
	ld hl,(0ca02h)		;13b0
	dec hl			;13b3
	ld (0ca02h),hl		;13b4
	ld a,l			;13b7
	or h			;13b8
	ret nz			;13b9
	ld hl,003c0h		;13ba
	ld (0ca02h),hl		;13bd
	jr L_137D		;13c0
L_13C2:
	ld a,(0ca10h)		;13c2
	and a			;13c5
	call z,L_164E		;13c6
	call L_145C		;13c9
	ld hl,(0ca02h)		;13cc
	dec hl			;13cf
	ld (0ca02h),hl		;13d0
	ld a,l			;13d3
	or h			;13d4
	ret nz			;13d5
	call L_12EE		;13d6
	ld a,003h		;13d9
	call L_140D		;13db
	jr L_137D		;13de
L_13E0:
	call L_130B		;13e0
	ld a,(0ca18h)		;13e3
	and a			;13e6
	ret z			;13e7
	ld hl,001c2h		;13e8
	ld (0ca02h),hl		;13eb
	jp L_137D		;13ee
L_13F1:
	ld hl,(0ca02h)		;13f1
	dec hl			;13f4
	ld (0ca02h),hl		;13f5
	ld a,h			;13f8
	or l			;13f9
	ret nz			;13fa
	ld a,001h		;13fb
	call 09003h		;13fd   ; -> son2fm entrada_pide o son2 L_9003
	call 08116h		;1400   ; -> carg2 apaga_pantalla
	xor a			;1403
	call L_140D		;1404
	ld a,001h		;1407
	ld (0ca00h),a		;1409
	ret			;140c
L_140D:
	add a,a			;140d
	add a,a			;140e
	add a,a			;140f
	add a,a			;1410
	add a,a			;1411
	ld h,a			;1412
	ld a,(0f3e1h)		;1413
	and 01fh		;1416
	or h			;1418
	ld b,a			;1419
	ld c,002h		;141a
	call 08d95h		;141c   ; -> carg2 escribe_reg
	ret			;141f
L_1420:
	ld b,010h		;1420
L_1422:
	ld a,b			;1422
	dec a			;1423
	ld de,00000h		;1424
	call 08141h		;1427   ; -> carg2 pon_color
	djnz L_1422		;142a
	ret			;142c
L_142D:
	ld hl,014cfh		;142d
	ld de,0cb00h		;1430
	ld bc,00027h		;1433
	ldir		;1436
	ld a,001h		;1438
	ld (0ca04h),a		;143a
	ld a,0ffh		;143d
	ld (0d000h),a		;143f
	ld b,00dh		;1442
	ld hl,0cb00h		;1444
L_1447:
	push bc			;1447
	push hl			;1448
	ld (0d001h),hl		;1449
	ld hl,0d000h		;144c
	inc (hl)			;144f
	xor a			;1450
	call L_14B0		;1451
	pop hl			;1454
	inc hl			;1455
	inc hl			;1456
	inc hl			;1457
	pop bc			;1458
	djnz L_1447		;1459
	ret			;145b
L_145C:
	ld a,(0ca02h)		;145c
	and 007h		;145f
	ret nz			;1461
	xor a			;1462
	ld (0ca40h),a		;1463
	call L_146D		;1466
	call L_14B0		;1469
	ret			;146c
L_146D:
	ld hl,0ca40h		;146d
	inc (hl)			;1470
	ld a,(hl)			;1471
	cp 00dh		;1472
	jr nc,L_14AD		;1474
	ld hl,0ca04h		;1476
	ld a,(hl)			;1479
	inc a			;147a
	cp 00ch		;147b
	jr c,L_1481		;147d
	ld a,001h		;147f
L_1481:
	ld (hl),a			;1481
	dec a			;1482
	ld hl,014f6h		;1483
	call 0806bh		;1486   ; -> carg2 suma_hl
	ld a,(hl)			;1489
	ld (0d000h),a		;148a
	ld b,a			;148d
	add a,a			;148e
	add a,b			;148f
	ld hl,0cb00h		;1490
	call 0806bh		;1493   ; -> carg2 suma_hl
	ld (0d001h),hl		;1496
	inc hl			;1499
	ld a,(hl)			;149a
	and a			;149b
	jr nz,L_14A9		;149c
	inc hl			;149e
	ld a,(hl)			;149f
	and a			;14a0
	jr nz,L_14A9		;14a1
	dec hl			;14a3
	dec hl			;14a4
	ld a,(hl)			;14a5
	and a			;14a6
	jr z,L_146D		;14a7
L_14A9:
	dec a			;14a9
	ld (hl),a			;14aa
	xor a			;14ab
	ret			;14ac
L_14AD:
	ld a,001h		;14ad
	ret			;14af
L_14B0:
	and a			;14b0
	ret nz			;14b1
	ld hl,(0d001h)		;14b2
	ld a,(hl)			;14b5
	add a,a			;14b6
	add a,a			;14b7
	add a,a			;14b8
	add a,a			;14b9
	and 0f0h		;14ba
	ld b,a			;14bc
	inc hl			;14bd
	ld a,(hl)			;14be
	and 00fh		;14bf
	or b			;14c1
	ld d,a			;14c2
	inc hl			;14c3
	ld a,(hl)			;14c4
	and 00fh		;14c5
	ld e,a			;14c7
	ld a,(0d000h)		;14c8
	call 08141h		;14cb   ; -> carg2 pon_color
	ret			;14ce

; ----------------------------------------------------------------------
; DATOS sin identificar  0x14cf..0x1501  (50 bytes)
DATA_14CF:
	defb 000h,000h,000h,007h,007h,007h,007h,004h,007h,007h,000h,007h,007h,000h,005h,007h	; 14cf  ................
	defb 000h,003h,007h,000h,002h,007h,000h,000h,005h,000h,000h,004h,000h,000h,003h,000h	; 14df  ................
	defb 000h,002h,000h,000h,000h,000h,000h,001h,00bh,003h,009h,005h,007h,004h,008h,002h	; 14ef  ................
	defb 00ah,006h	; 14ff

; ======================================================================
; CODIGO 0x1501..0x1562  (97 bytes)
; ======================================================================


L_1501:
	call 08123h		;1501   ; -> carg2 esconde_sprites
	call 08116h		;1504   ; -> carg2 apaga_pantalla
	ld hl,00000h		;1507
	ld bc,00000h		;150a
	xor a			;150d
	ld d,000h		;150e
	call 08273h		;1510   ; -> carg2 rellena
	call 0819bh		;1513   ; -> carg2 espera_vdp
	ld b,000h		;1516
	ld c,017h		;1518
	call 08d95h		;151a   ; -> carg2 escribe_reg
	jp 08109h		;151d   ; -> carg2 enciende_pantalla
L_1520:
	ld d,a			;1520
	ld hl,00000h		;1521
	ld bc,00000h		;1524
	ld a,000h		;1527
	call 08273h		;1529   ; -> carg2 rellena
	ld b,000h		;152c
	ld c,017h		;152e
	call 08d95h		;1530   ; -> carg2 escribe_reg
	ret			;1533
L_1534:
	call L_157E		;1534
	ld a,002h		;1537
	call L_1520		;1539
	ld a,003h		;153c
	call L_1520		;153e
	ret			;1541
L_1542:
	call L_157E		;1542
	xor a			;1545
	jr L_1520		;1546
L_1548:
	call L_1542		;1548
	jr L_154D		;154b
L_154D:
	ld hl,00000h		;154d
	ld bc,000d4h		;1550
	ld a,000h		;1553
	ld d,001h		;1555
	call 08273h		;1557   ; -> carg2 rellena
	ld b,000h		;155a
	ld c,017h		;155c
	call 08d95h		;155e   ; -> carg2 escribe_reg
	ret			;1561

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1562..0x157e  (28 bytes)
DATA_1562:
	defb 0cdh,07eh,015h,03eh,003h,0cdh,020h,015h,03eh,002h,0cdh,020h,015h,0cdh,04dh,015h	; 1562  .~.>.. .>.. ..M.
	defb 0afh,018h,0abh,0cdh,07eh,015h,0cdh,04dh,015h,0afh,018h,0a2h	; 1572  ....~..M....

; ======================================================================
; CODIGO 0x157e..0x1594  (22 bytes)
; ======================================================================


L_157E:
	ld hl,0c780h		;157e
	ld a,0e0h		;1581
	ld b,020h		;1583
L_1585:
	ld (hl),a			;1585
	inc hl			;1586
	inc hl			;1587
	inc hl			;1588
	inc hl			;1589
	djnz L_1585		;158a
	ret			;158c
L_158D:
	ld hl,01594h		;158d
	call 0818dh		;1590   ; -> carg2 paleta_lista
	ret			;1593

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1594..0x15c5  (49 bytes)
DATA_1594:
	defb 000h,000h,000h,001h,063h,003h,002h,037h,004h,003h,074h,004h,004h,055h,005h,005h	; 1594  ....c..7..t..U..
	defb 007h,000h,006h,023h,002h,007h,050h,000h,008h,030h,000h,009h,003h,000h,00ah,070h	; 15a4  ...#..P..0.....p
	defb 004h,00bh,077h,007h,00ch,041h,002h,00dh,070h,007h,00eh,033h,003h,00fh,000h,000h	; 15b4  ..w..A..p..3....
	defb 0ffh	; 15c4

; ======================================================================
; CODIGO 0x15c5..0x15f0  (43 bytes)
; ======================================================================


L_15C5:
	ld b,(ix+000h)		;15c5
	inc ix		;15c8
L_15CA:
	push ix		;15ca
	push bc			;15cc
	ld l,(ix+000h)		;15cd
	ld h,(ix+001h)		;15d0
	ld e,(ix+002h)		;15d3
	ld d,(ix+003h)		;15d6
	ld c,(ix+004h)		;15d9
	ld b,(ix+005h)		;15dc
	ld a,(ix+006h)		;15df
	call 082afh		;15e2   ; -> carg2 copia
	pop bc			;15e5
	pop ix		;15e6
	ld de,00007h		;15e8
	add ix,de		;15eb
	djnz L_15CA		;15ed
	ret			;15ef

; ----------------------------------------------------------------------
; DATOS sin identificar  0x15f0..0x161a  (42 bytes)
DATA_15F0:
	defb 0ddh,023h,0ddh,06eh,000h,0ddh,066h,001h,0ddh,05eh,002h,0ddh,056h,003h,0ddh,04eh	; 15f0  .#.n..f..^..V..N
	defb 004h,0b9h,030h,015h,0f5h,0f5h,083h,05fh,0f1h,085h,06fh,00eh,008h,0ddh,046h,005h	; 1600  ..0...._..o...F.
	defb 0ddh,07eh,006h,0cdh,0afh,082h,0f1h,0c6h,008h,0c9h	; 1610  .~........

; ======================================================================
; CODIGO 0x161a..0x16f9  (223 bytes)
; ======================================================================


L_161A:
	inc ix		;161a
	ld l,(ix+000h)		;161c
	ld h,(ix+001h)		;161f
	ld e,(ix+002h)		;1622
	ld d,(ix+003h)		;1625
	ld c,(ix+005h)		;1628
	cp c			;162b
	jr nc,L_1642		;162c
	push bc			;162e
	push af			;162f
	push af			;1630
	add a,d			;1631
	ld d,a			;1632
	pop af			;1633
	add a,h			;1634
	ld h,a			;1635
	ld c,(ix+004h)		;1636
	ld a,(ix+006h)		;1639
	call 082afh		;163c   ; -> carg2 copia
	pop af			;163f
	pop bc			;1640
	add a,b			;1641
L_1642:
	ret			;1642
L_1643:
	ld (0ca11h),a		;1643
	xor a			;1646
	ld (0ca10h),a		;1647
	ld (0ca12h),hl		;164a
	ret			;164d
L_164E:
	xor a			;164e
	ld (0ca14h),a		;164f
	ld hl,0ca11h		;1652
	dec (hl)			;1655
	ret nz			;1656
	ld a,001h		;1657
	ld (0ca14h),a		;1659
	call L_1697		;165c
	ret z			;165f
	ld (0ca10h),a		;1660
	ret			;1663
L_1664:
	xor a			;1664
	ld (0ca14h),a		;1665
	ld hl,0ca11h		;1668
	dec (hl)			;166b
	ret nz			;166c
	ld a,001h		;166d
	ld (0ca14h),a		;166f
	call L_16B1		;1672
	ret z			;1675
	ld (0ca10h),a		;1676
	ret			;1679
L_167A:
	xor a			;167a
	ld (0ca14h),a		;167b
	ld hl,0ca11h		;167e
	dec (hl)			;1681
	ret nz			;1682
	ld a,001h		;1683
	ld (0ca14h),a		;1685
	call L_1697		;1688
	ret z			;168b
	ld l,(ix+001h)		;168c
	ld h,(ix+002h)		;168f
	ld a,(ix+003h)		;1692
	jr L_1643		;1695
L_1697:
	ld ix,(0ca12h)		;1697
	ld a,(ix+000h)		;169b
	and a			;169e
	jr z,L_16C8		;169f
	ld (0ca11h),a		;16a1
	inc ix		;16a4
	ld b,001h		;16a6
	call L_15CA		;16a8
	ld (0ca12h),ix		;16ab
	xor a			;16af
	ret			;16b0
L_16B1:
	ld ix,(0ca12h)		;16b1
	ld a,(ix+000h)		;16b5
	and a			;16b8
	jr z,L_16C8		;16b9
	ld (0ca11h),a		;16bb
	inc ix		;16be
	call L_15C5		;16c0
	ld (0ca12h),ix		;16c3
	ret			;16c7
L_16C8:
	inc a			;16c8
	ret			;16c9
L_16CA:
	ld hl,00000h		;16ca
	ld (0ca25h),hl		;16cd
	ld (0ca23h),hl		;16d0
	ld (0ca21h),hl		;16d3
	ld a,(0c02fh)		;16d6
	inc a			;16d9
	ld c,a			;16da
	xor a			;16db
	out (c),a		;16dc
	ld a,09ah		;16de
	out (c),a		;16e0
	xor a			;16e2
	out (c),a		;16e3
	ld a,09bh		;16e5
	out (c),a		;16e7
	ret			;16e9
L_16EA:
	call L_17AD		;16ea
	ld hl,016f9h		;16ed
	call L_187E		;16f0
	ld a,003h		;16f3
	call L_140D		;16f5
	ret			;16f8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x16f9..0x172e  (53 bytes)
DATA_16F9:
	defb 064h,060h,003h,04ch,04fh,041h,044h,049h,04eh,047h,0ffh,047h,03ah,007h,0c0h,01fh	; 16f9  d`.LOADING.G:...
	defb 030h,001h,005h,01fh,030h,001h,004h,078h,0c9h,047h,03ah,007h,0c0h,01fh,0dch,020h	; 1709  0...0..x.G:....
	defb 017h,01fh,0dch,023h,017h,078h,0c9h,006h,001h,0c9h,006h,000h,0c9h,047h,03ah,007h	; 1719  ...#.x.......G:.
	defb 0c0h,01fh,01fh,018h,0dah	; 1729

; ======================================================================
; CODIGO 0x172e..0x1746  (24 bytes)
; ======================================================================


L_172E:
	call 0819bh		;172e   ; -> carg2 espera_vdp
	ld b,003h		;1731
	ld hl,01746h		;1733
L_1736:
	push bc			;1736
	ld c,(hl)			;1737
	inc hl			;1738
	ld b,(hl)			;1739
	inc hl			;173a
	push hl			;173b
	call 08d95h		;173c   ; -> carg2 escribe_reg
	pop hl			;173f
	pop bc			;1740
	djnz L_1736		;1741
	jp 0812bh		;1743   ; -> carg2 apaga_sprites

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1746..0x174c  (6 bytes)
DATA_1746:
	defb 005h,0efh,006h,00fh,00bh,000h	; 1746

; ======================================================================
; CODIGO 0x174c..0x176c  (32 bytes)
; ======================================================================


L_174C:
	xor a			;174c
	ld (0faf6h),a		;174d
	ld de,07600h		;1750
	ld hl,0c780h		;1753
	ld bc,00080h		;1756
	call 08d08h		;1759   ; -> carg2 ldirvm
	ret			;175c
L_175D:
	ld ix,0176ch		;175d
	call L_17E7		;1761
	ld ix,01772h		;1764
	call L_183C		;1768
	ret			;176b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x176c..0x17ad  (65 bytes)
DATA_176C:
	defb 030h,000h,000h,000h,000h,0ffh,050h,000h,020h,000h,080h,000h,040h,040h,000h,080h	; 176c  0.....P. ...@@..
	defb 040h,040h,040h,000h,080h,080h,040h,040h,000h,080h,0c0h,040h,040h,000h,0c0h,000h	; 177c  @@@...@@...@@...
	defb 014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,040h,014h,040h,002h,000h,000h,02ch	; 178c  .@...,@..@.@...,
	defb 040h,000h,0c0h,080h,014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,0c0h,014h,040h	; 179c  @....@...,@....@
	defb 0ffh	; 17ac

; ======================================================================
; CODIGO 0x17ad..0x17b4  (7 bytes)
; ======================================================================


L_17AD:
	ld hl,017b4h		;17ad
	call 0818dh		;17b0   ; -> carg2 paleta_lista
	ret			;17b3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x17b4..0x17e5  (49 bytes)
DATA_17B4:
	defb 000h,003h,001h,001h,000h,000h,002h,023h,002h,003h,045h,004h,004h,056h,005h,005h	; 17b4  .......#..E..V..
	defb 067h,006h,006h,030h,000h,007h,050h,000h,008h,070h,000h,009h,074h,004h,00ah,060h	; 17c4  g..0..P..p..t..`
	defb 003h,00bh,070h,004h,00ch,074h,006h,00dh,004h,003h,00eh,007h,006h,00fh,077h,007h	; 17d4  ..p..t........w.
	defb 0ffh	; 17e4

; ======================================================================
; CODIGO 0x17e5..0x1882  (157 bytes)
; ======================================================================


L_17E5:
	inc ix		;17e5
L_17E7:
	ld e,(ix+000h)		;17e7
	ld d,(ix+001h)		;17ea
	inc ix		;17ed
	inc ix		;17ef
	push ix		;17f1
	ld hl,02000h		;17f3
	call 08a33h		;17f6   ; -> carg2 lee_4000_hl
	pop ix		;17f9
	ld hl,04000h		;17fb
L_17FE:
	ld a,(ix+000h)		;17fe
	inc a			;1801
	jr z,L_181E		;1802
	inc a			;1804
	jr z,L_17E5		;1805
	ld a,(ix+000h)		;1807
	ld e,(ix+001h)		;180a
	ld d,(ix+002h)		;180d
	push ix		;1810
	call L_181F		;1812
	pop ix		;1815
	ld bc,00003h		;1817
	add ix,bc		;181a
	jr L_17FE		;181c
L_181E:
	ret			;181e
L_181F:
	ld b,008h		;181f
L_1821:
	push bc			;1821
	push af			;1822
	push de			;1823
	ld bc,04040h		;1824
	call 082f3h		;1827   ; -> carg2 manda_bytes
	pop de			;182a
	ld a,d			;182b
	add a,040h		;182c
	ld d,a			;182e
	jr nc,L_1835		;182f
	ld a,e			;1831
	add a,040h		;1832
	ld e,a			;1834
L_1835:
	pop af			;1835
	pop bc			;1836
	djnz L_1821		;1837
	ret			;1839
L_183A:
	inc ix		;183a
L_183C:
	ld e,(ix+000h)		;183c
	ld d,(ix+001h)		;183f
	ld l,000h		;1842
	ld h,(ix+002h)		;1844
	inc ix		;1847
	inc ix		;1849
	inc ix		;184b
	push ix		;184d
	call 08a33h		;184f   ; -> carg2 lee_4000_hl
	pop ix		;1852
	ld hl,04000h		;1854
L_1857:
	ld a,(ix+000h)		;1857
	inc a			;185a
	jr z,L_187D		;185b
	inc a			;185d
	jr z,L_183A		;185e
	ld a,(ix+000h)		;1860
	ld e,(ix+001h)		;1863
	ld d,(ix+002h)		;1866
	ld c,(ix+003h)		;1869
	ld b,(ix+004h)		;186c
	push ix		;186f
	call 082f3h		;1871   ; -> carg2 manda_bytes
	pop ix		;1874
	ld bc,00005h		;1876
	add ix,bc		;1879
	jr L_1857		;187b
L_187D:
	ret			;187d
L_187E:
	ld c,0ffh		;187e
	jr $+7		;1880

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1882..0x1886  (4 bytes)
DATA_1882:
	defb 00eh,000h,018h,001h	; 1882

; ======================================================================
; CODIGO 0x1886..0x18a5  (31 bytes)
; ======================================================================


L_1886:
	inc hl			;1886
L_1887:
	ld d,(hl)			;1887
	inc hl			;1888
	ld e,(hl)			;1889
	inc hl			;188a
	ld b,(hl)			;188b
	inc hl			;188c
L_188D:
	ld a,(hl)			;188d
	inc a			;188e
	ret z			;188f
	inc a			;1890
	jr z,L_1886		;1891
	ld a,(hl)			;1893
	inc hl			;1894
	cp 030h		;1895
	jr c,L_189B		;1897
	sub 020h		;1899
L_189B:
	and c			;189b
	call L_18BB		;189c
	ld a,d			;189f
	add a,008h		;18a0
	ld d,a			;18a2
	jr L_188D		;18a3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x18a5..0x18bb  (22 bytes)
DATA_18A5:
	defb 0c5h,0e5h,0d5h,0c5h,0cdh,0e0h,084h,001h,008h,008h,0f1h,087h,087h,0f6h,001h,0cdh	; 18a5  ................
	defb 0afh,082h,0d1h,0e1h,0c1h,0c9h	; 18b5

; ======================================================================
; CODIGO 0x18bb..0x18d3  (24 bytes)
; ======================================================================


L_18BB:
	push bc			;18bb
	push hl			;18bc
	push de			;18bd
	push bc			;18be
	call 084e0h		;18bf   ; -> carg2 en_fuente
	ld bc,00808h		;18c2
	pop af			;18c5
	rlca			;18c6
	rlca			;18c7
	rlca			;18c8
	rlca			;18c9
	or 048h		;18ca
	call 08386h		;18cc   ; -> carg2 copia_logica
	pop de			;18cf
	pop hl			;18d0
	pop bc			;18d1
	ret			;18d2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x18d3..0x1b13  (576 bytes)
DATA_18D3:
	defb 001h,000h,000h,074h,034h,050h,0a0h,008h,001h,070h,000h,010h,000h,050h,0ffh,008h	; 18d3  ...t4P...p...P..
	defb 001h,050h,000h,010h,000h,020h,0ffh,00ch,001h,000h,000h,0b0h,044h,050h,080h,00dh	; 18e3  .P... ......DP..
	defb 001h,000h,080h,0b0h,044h,050h,080h,009h,003h,078h,000h,020h,030h,058h,0a8h,009h	; 18f3  ....DP...x. 0X..
	defb 0a0h,0a8h,078h,030h,018h,050h,009h,0b8h,0a8h,078h,080h,018h,058h,009h,003h,000h	; 1903  ..x0.P...x..X...
	defb 0a0h,08ch,06ch,018h,020h,008h,003h,000h,0c0h,08ch,06ch,018h,020h,008h,003h,000h	; 1913  ..l. .....l. ...
	defb 0e0h,08ch,06ch,018h,020h,008h,003h,018h,0a0h,08ch,06ch,018h,020h,008h,000h,011h	; 1923  ..l. .....l. ...
	defb 019h,003h,006h,050h,000h,0d0h,09ch,018h,018h,00dh,002h,050h,018h,0c0h,09ch,028h	; 1933  ...P.......P...(
	defb 028h,00dh,002h,050h,040h,0c0h,09ch,028h,028h,00dh,002h,050h,068h,0c0h,09ch,028h	; 1943  (..P@..((..Ph..(
	defb 028h,00dh,000h,03dh,019h,002h,078h,050h,0a8h,0b0h,04ch,050h,058h,009h,000h,003h	; 1953  (..=..xP..LPX...
	defb 001h,0c0h,048h,070h,058h,020h,058h,008h,003h,004h,0c8h,028h,070h,058h,008h,058h	; 1963  ..HpX X....(pX.X
	defb 009h,0a0h,0d0h,078h,058h,018h,028h,009h,0b8h,0a8h,078h,080h,018h,030h,009h,0c0h	; 1973  ...xX.(...x..0..
	defb 000h,060h,060h,030h,048h,008h,003h,004h,0b8h,030h,060h,060h,018h,048h,009h,0a0h	; 1983  .``0H....0``.H..
	defb 0d8h,078h,060h,018h,020h,009h,0b8h,0a8h,078h,080h,018h,028h,009h,0e0h,048h,060h	; 1993  .x`. ...x..(..H`
	defb 068h,020h,038h,008h,003h,004h,0b8h,038h,060h,068h,018h,038h,009h,0a0h,0e0h,078h	; 19a3  h 8....8`h.8...x
	defb 068h,018h,018h,009h,0b8h,0a8h,078h,080h,018h,020h,009h,0c0h,0a0h,058h,070h,020h	; 19b3  h.....x.. ...Xp
	defb 030h,008h,003h,002h,0b0h,040h,058h,070h,020h,030h,009h,0e0h,080h,058h,070h,018h	; 19c3  0....@Xp 0...Xp.
	defb 028h,008h,003h,002h,0b0h,040h,058h,070h,018h,028h,009h,0f0h,000h,058h,078h,010h	; 19d3  (....@Xp.(...Xx.
	defb 020h,008h,003h,002h,0b0h,048h,058h,078h,010h,020h,009h,0e0h,0a8h,050h,078h,018h	; 19e3   ....HXx. ...Px.
	defb 018h,008h,003h,002h,0a8h,048h,050h,078h,018h,018h,009h,0f0h,020h,050h,078h,010h	; 19f3  .....HPx.... Px.
	defb 018h,008h,01eh,001h,0a8h,048h,050h,078h,010h,018h,009h,000h,002h,018h,0c0h,040h	; 1a03  .....HPx.......@
	defb 040h,018h,020h,008h,030h,0a0h,040h,0b8h,018h,020h,008h,002h,018h,0e0h,040h,040h	; 1a13  @. .0.@.. ....@@
	defb 018h,020h,008h,030h,0c0h,040h,0b8h,018h,020h,008h,001h,000h,008h,020h,00ch,080h	; 1a23  . .0.@.. .... ..
	defb 0f0h,001h,064h,000h,000h,030h,034h,030h,038h,002h,03ch,000h,038h,030h,034h,030h	; 1a33  ..d..0408.<.8040
	defb 038h,002h,03ch,000h,070h,030h,034h,030h,038h,002h,03ch,000h,0a8h,030h,034h,030h	; 1a43  8.<.p0408.<..040
	defb 038h,002h,03ch,040h,000h,030h,034h,030h,038h,002h,000h,004h,000h,000h,008h,04ch	; 1a53  8.<@.0408......L
	defb 070h,070h,006h,030h,0a0h,090h,02ch,010h,040h,006h,048h,0a0h,090h,06ch,010h,048h	; 1a63  pp.0..,.@.H..l.H
	defb 006h,060h,0a0h,090h,0b4h,010h,028h,006h,003h,000h,000h,008h,04ch,070h,070h,006h	; 1a73  .`....(.....Lpp.
	defb 060h,0a8h,090h,030h,010h,058h,006h,070h,0a8h,090h,088h,010h,050h,006h,003h,000h	; 1a83  `..0.X.p....P...
	defb 000h,008h,04ch,070h,070h,006h,060h,0a8h,090h,034h,010h,058h,006h,070h,0a8h,090h	; 1a93  ..Lpp.`..4.X.p..
	defb 08ch,010h,048h,006h,03ch,000h,080h,008h,06ch,030h,038h,006h,028h,000h,0b8h,008h	; 1aa3  ..H.<...l08.(...
	defb 06ch,030h,048h,006h,024h,030h,080h,008h,064h,028h,020h,006h,028h,058h,080h,008h	; 1ab3  l0H.$0..d( .(X..
	defb 064h,028h,020h,006h,000h,0b7h,01ah,024h,03ch,000h,080h,008h,05ch,040h,040h,006h	; 1ac3  d( ....$<...\@@.
	defb 028h,000h,0c0h,008h,05ch,030h,040h,006h,028h,040h,080h,008h,084h,028h,028h,006h	; 1ad3  (...\0@.(@...((.
	defb 028h,030h,0c0h,008h,084h,028h,028h,006h,000h,0dbh,01ah,028h,03ch,000h,080h,008h	; 1ae3  (0...((....(<...
	defb 05ch,040h,040h,006h,028h,000h,0c0h,008h,05ch,030h,040h,006h,028h,040h,080h,008h	; 1af3  \@@.(...\0@.(@..
	defb 084h,028h,028h,006h,028h,030h,0c0h,008h,084h,028h,028h,006h,000h,0ffh,01ah,028h	; 1b03  .((.(0...((....(

; ======================================================================
; CODIGO 0x1b13..0x1b37  (36 bytes)
; ======================================================================


L_1B13:
	ld a,003h		;1b13
	ld (0faf6h),a		;1b15
	ld hl,0297ch		;1b18
	ld ix,01b37h		;1b1b
	ld b,006h		;1b1f
L_1B21:
	push bc			;1b21
	ld e,(ix+000h)		;1b22
	ld d,(ix+001h)		;1b25
	ld b,(ix+002h)		;1b28
	call L_1B49		;1b2b
	ld de,00003h		;1b2e
	add ix,de		;1b31
	pop bc			;1b33
	djnz L_1B21		;1b34
	ret			;1b36

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1b37..0x1b49  (18 bytes)
DATA_1B37:
	defb 050h,060h,005h,058h,060h,002h,058h,078h,002h,060h,060h,008h,068h,060h,009h,070h	; 1b37  P`.X`.Xx.``.h`.p
	defb 060h,009h	; 1b47

; ======================================================================
; CODIGO 0x1b49..0x1b54  (11 bytes)
; ======================================================================


L_1B49:
	ld c,00fh		;1b49
	jp 083d2h		;1b4b   ; -> carg2 pinta_letras
L_1B4E:
	ld a,(0ca01h)		;1b4e
	call 08075h		;1b51   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1b54..0x1b5a  (6 bytes)
DATA_1B54:
	defb 05ah,01bh,028h,01ch,052h,01ch	; 1b54

; ======================================================================
; CODIGO 0x1b5a..0x1d0b  (433 bytes)
; ======================================================================


L_1B5A:
	call L_1C75		;1b5a
	ld a,(0c05ch)		;1b5d
	dec a			;1b60
	cp 0ffh		;1b61
	jr nz,L_1B77		;1b63
	ld hl,0d200h		;1b65
	ld a,(hl)			;1b68
	cp 004h		;1b69
	jp z,L_1BF3		;1b6b
	call nc,L_1BE2		;1b6e
	inc (hl)			;1b71
	inc a			;1b72
	ld (0c05ch),a		;1b73
	dec a			;1b76
L_1B77:
	call L_1C8A		;1b77
	push hl			;1b7a
	ex de,hl			;1b7b
	ld a,(0c039h)		;1b7c
	ld (de),a			;1b7f
	inc de			;1b80
	ld a,(0c339h)		;1b81
	ld (de),a			;1b84
	inc de			;1b85
	ld a,(0c33ah)		;1b86
	ld (de),a			;1b89
	inc de			;1b8a
	ld hl,(0c150h)		;1b8b
	ex de,hl			;1b8e
	ld (hl),e			;1b8f
	inc hl			;1b90
	ld (hl),d			;1b91
	ex de,hl			;1b92
	inc de			;1b93
	ld hl,0c350h		;1b94
	ld bc,0000bh		;1b97
	ldir		;1b9a
	ld hl,0c170h		;1b9c
	ld bc,0000ch		;1b9f
	ldir		;1ba2
	pop hl			;1ba4
	ld de,00020h		;1ba5
	add hl,de			;1ba8
	ex de,hl			;1ba9
	ld hl,0c140h		;1baa
	ld bc,00010h		;1bad
	ldir		;1bb0
	ld hl,0c150h		;1bb2
	ld bc,00020h		;1bb5
	ldir		;1bb8
L_1BBA:
	ld hl,0d200h		;1bba
	ld de,0d000h		;1bbd
	ld bc,00200h		;1bc0
	ldir		;1bc3
	ld hl,00100h		;1bc5
	ld de,00440h		;1bc8
	push de			;1bcb
	push hl			;1bcc
	ld de,0d000h		;1bcd
	ld c,01ah		;1bd0
	call 0890bh		;1bd2   ; -> carg2 bdos
	pop hl			;1bd5
	pop de			;1bd6
	ld c,030h		;1bd7
	call 0890bh		;1bd9   ; -> carg2 bdos
L_1BDC:
	ld a,001h		;1bdc
	ld (0ca00h),a		;1bde
	ret			;1be1
L_1BE2:
	push hl			;1be2
	ld hl,0d200h		;1be3
	ld de,0d201h		;1be6
	ld bc,001ffh		;1be9
	ld (hl),000h		;1bec
	ldir		;1bee
	xor a			;1bf0
	pop hl			;1bf1
	ret			;1bf2
L_1BF3:
	call L_1501		;1bf3
	call 08116h		;1bf6   ; -> carg2 apaga_pantalla
	call L_175D		;1bf9
	call L_17AD		;1bfc
	ld hl,01d1bh		;1bff
	call L_187E		;1c02
	ld hl,01df8h		;1c05
	ld de,030c0h		;1c08
	ld bc,01008h		;1c0b
	xor a			;1c0e
	call 082f3h		;1c0f   ; -> carg2 manda_bytes
	call L_1C97		;1c12
	call L_1DAD		;1c15
	ld a,001h		;1c18
	ld (0c05ch),a		;1c1a
	call L_1CFD		;1c1d
	call 08109h		;1c20   ; -> carg2 enciende_pantalla
L_1C23:
	ld hl,0ca01h		;1c23
	inc (hl)			;1c26
	ret			;1c27
L_1C28:
	ld a,(0c007h)		;1c28
	and 030h		;1c2b
	jr nz,L_1C46		;1c2d
	ld a,(0c05ch)		;1c2f
	dec a			;1c32
	call L_1D94		;1c33
	inc a			;1c36
	ld hl,0c05ch		;1c37
	cp (hl)			;1c3a
	ret z			;1c3b
	ld (hl),a			;1c3c
	call L_1CFD		;1c3d
	ld a,010h		;1c40
	call 09003h		;1c42   ; -> son2fm entrada_pide o son2 L_9003
	ret			;1c45
L_1C46:
	ld a,011h		;1c46
	call 09003h		;1c48   ; -> son2fm entrada_pide o son2 L_9003
	ld a,03ch		;1c4b
	ld (0ca02h),a		;1c4d
	jr L_1C23		;1c50
L_1C52:
	call L_1D15		;1c52
	ld a,(0c003h)		;1c55
	bit 2,a		;1c58
	call nz,L_1CFD		;1c5a
	ld hl,0ca02h		;1c5d
	dec (hl)			;1c60
	ret nz			;1c61
	call L_1CFD		;1c62
	ld a,(0c05ch)		;1c65
	dec a			;1c68
	cp 004h		;1c69
	jp c,L_1B77		;1c6b
	xor a			;1c6e
	ld (0c05ch),a		;1c6f
	jp L_1BDC		;1c72
L_1C75:
	ld hl,00100h		;1c75
	ld de,00440h		;1c78
	call 0892bh		;1c7b   ; -> carg2 lee_d000
	ld hl,0d1ffh		;1c7e
	ld de,0d3ffh		;1c81
	ld bc,00200h		;1c84
	lddr		;1c87
	ret			;1c89
L_1C8A:
	and 003h		;1c8a
	rrca			;1c8c
	rrca			;1c8d
	ld h,000h		;1c8e
	ld l,a			;1c90
	add hl,hl			;1c91
	ld de,0d201h		;1c92
	add hl,de			;1c95
	ret			;1c96
L_1C97:
	ld b,004h		;1c97
	ld hl,0d201h		;1c99
	ld e,0a0h		;1c9c
L_1C9E:
	push bc			;1c9e
	ld (0d010h),hl		;1c9f
	ld a,e			;1ca2
	ld (0d012h),a		;1ca3
	ld d,0a0h		;1ca6
	call L_1E72		;1ca8
	ld hl,(0d010h)		;1cab
	ld bc,00003h		;1cae
	add hl,bc			;1cb1
	ld d,0d8h		;1cb2
	ld a,(0d012h)		;1cb4
	ld e,a			;1cb7
	call L_1E38		;1cb8
	ld hl,(0d010h)		;1cbb
	ld bc,00010h		;1cbe
	add hl,bc			;1cc1
	ld d,040h		;1cc2
	ld a,(0d012h)		;1cc4
	ld e,a			;1cc7
	ld bc,000ffh		;1cc8
	call L_188D		;1ccb
	ld a,(0d012h)		;1cce
	add a,008h		;1cd1
	ld e,a			;1cd3
	ld hl,(0d010h)		;1cd4
	ld bc,00080h		;1cd7
	add hl,bc			;1cda
	pop bc			;1cdb
	djnz L_1C9E		;1cdc
	ld hl,0c039h		;1cde
	ld de,0a0c0h		;1ce1
	call L_1E72		;1ce4
	ld hl,0c150h		;1ce7
	ld de,0d8c0h		;1cea
	call L_1E38		;1ced
	ld hl,0c170h		;1cf0
	ld de,048c0h		;1cf3
	ld bc,000ffh		;1cf6
	call L_188D		;1cf9
	ret			;1cfc
L_1CFD:
	ld a,(0c05ch)		;1cfd
	dec a			;1d00
	ld hl,01d0bh		;1d01
	call 08062h		;1d04   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;1d07
	ret			;1d0a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1d0b..0x1d15  (10 bytes)
DATA_1D0B:
	defb 0a0h,028h,0a8h,028h,0b0h,028h,0b8h,028h,0c0h,028h	; 1d0b  .(.(.(.(.(

; ======================================================================
; CODIGO 0x1d15..0x1d1b  (6 bytes)
; ======================================================================


L_1D15:
	ld hl,0c780h		;1d15
	ld (hl),0e0h		;1d18
	ret			;1d1a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1d1b..0x1d94  (121 bytes)
DATA_1D1B:
	defb 030h,088h,000h,046h,055h,04ch,04ch,000h,045h,04eh,054h,052h,059h,0feh,040h,090h	; 1d1b  0..FULL.ENTRY.@.
	defb 000h,044h,045h,04ch,045h,054h,045h,000h,041h,04eh,059h,000h,045h,04eh,054h,052h	; 1d2b  .DELETE.ANY.ENTR
	defb 059h,000h,04eh,055h,04dh,042h,045h,052h,0feh,030h,0a0h,000h,031h,0feh,090h,0a0h	; 1d3b  Y.NUMBER.0..1...
	defb 000h,052h,05bh,0feh,0c8h,0a0h,000h,050h,05bh,0feh,030h,0a8h,000h,032h,0feh,090h	; 1d4b  .R[....P[.0..2..
	defb 0a8h,000h,052h,05bh,0feh,0c8h,0a8h,000h,050h,05bh,0feh,030h,0b0h,000h,033h,0feh	; 1d5b  ..R[....P[.0..3.
	defb 090h,0b0h,000h,052h,05bh,0feh,0c8h,0b0h,000h,050h,05bh,0feh,030h,0b8h,000h,034h	; 1d6b  ...R[....P[.0..4
	defb 0feh,090h,0b8h,000h,052h,05bh,0feh,0c8h,0b8h,000h,050h,05bh,0feh,090h,0c0h,000h	; 1d7b  ....R[....P[....
	defb 052h,05bh,0feh,0c8h,0c0h,000h,050h,05bh,0ffh	; 1d8b  R[....P[.

; ======================================================================
; CODIGO 0x1d94..0x1dd4  (64 bytes)
; ======================================================================


L_1D94:
	ld b,a			;1d94
	ld a,(0c007h)		;1d95
	rra			;1d98
	jr nc,L_1D9C		;1d99
	dec b			;1d9b
L_1D9C:
	rra			;1d9c
	jr nc,L_1DA0		;1d9d
	inc b			;1d9f
L_1DA0:
	ld a,b			;1da0
	and a			;1da1
	jp p,L_1DA7		;1da2
	ld a,004h		;1da5
L_1DA7:
	cp 005h		;1da7
	jr c,L_1DAC		;1da9
	xor a			;1dab
L_1DAC:
	ret			;1dac
L_1DAD:
	xor a			;1dad
	ld (0faf6h),a		;1dae
	ld hl,01dd8h		;1db1
	ld de,07800h		;1db4
	ld bc,00020h		;1db7
	call 08d08h		;1dba   ; -> carg2 ldirvm
	ld hl,01dd4h		;1dbd
	ld de,0c780h		;1dc0
	ld bc,00004h		;1dc3
	ldir		;1dc6
	ld hl,07400h		;1dc8
	ld bc,00010h		;1dcb
	ld a,00fh		;1dce
	call 08d1bh		;1dd0   ; -> carg2 rellena_vram
	ret			;1dd3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1dd4..0x1e38  (100 bytes)
DATA_1DD4:
	defb 0e0h,000h,000h,000h,080h,0c0h,0e0h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h	; 1dd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1de4  ................
	defb 000h,000h,000h,000h,022h,022h,022h,022h,022h,022h,022h,022h,0f2h,0ffh,022h,0ffh	; 1df4  ....""""""""..".
	defb 022h,0f2h,0f2h,0f2h,0ffh,02fh,02fh,022h,0f2h,0f2h,0f2h,0f2h,0f2h,02fh,02fh,0ffh	; 1e04  "....//".....//.
	defb 0f2h,0f2h,0f2h,0f2h,0f2h,02fh,02fh,022h,022h,0f2h,0f2h,0f2h,0f2h,02fh,02fh,022h	; 1e14  .....//""....//"
	defb 0f2h,02fh,0ffh,022h,0f2h,02fh,022h,0ffh,022h,02fh,0ffh,022h,022h,022h,022h,022h	; 1e24  ./."./"."/."""""
	defb 022h,022h,022h,022h	; 1e34

; ======================================================================
; CODIGO 0x1e38..0x1e40  (8 bytes)
; ======================================================================


L_1E38:
	inc hl			;1e38
	ld b,003h		;1e39
	ld c,000h		;1e3b
	jp L_1E4F		;1e3d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1e40..0x1e42  (2 bytes)
DATA_1E40:
	defb 00eh,000h	; 1e40

; ======================================================================
; CODIGO 0x1e42..0x1ed8  (150 bytes)
; ======================================================================


L_1E42:
	dec b			;1e42
	jr nz,L_1E47		;1e43
	ld c,0ffh		;1e45
L_1E47:
	ld a,(hl)			;1e47
	rra			;1e48
	rra			;1e49
	rra			;1e4a
	rra			;1e4b
	call L_1E5D		;1e4c
L_1E4F:
	ld a,(hl)			;1e4f
	dec b			;1e50
	jr nz,L_1E55		;1e51
	ld c,0ffh		;1e53
L_1E55:
	inc b			;1e55
	call L_1E5D		;1e56
	dec hl			;1e59
	djnz L_1E42		;1e5a
	ret			;1e5c
L_1E5D:
	and 00fh		;1e5d
	jr z,L_1E63		;1e5f
	ld c,0ffh		;1e61
L_1E63:
	add a,010h		;1e63
	and c			;1e65
	push bc			;1e66
	ld b,000h		;1e67
	call L_18BB		;1e69
	pop bc			;1e6c
	ld a,d			;1e6d
	add a,008h		;1e6e
	ld d,a			;1e70
	ret			;1e71
L_1E72:
	ld a,(hl)			;1e72
	add a,000h		;1e73
	daa			;1e75
	ld hl,0d000h		;1e76
	ld (hl),a			;1e79
	ld c,000h		;1e7a
	ld a,(hl)			;1e7c
	rra			;1e7d
	rra			;1e7e
	rra			;1e7f
	rra			;1e80
	and 00fh		;1e81
	jr z,L_1E87		;1e83
	ld c,0ffh		;1e85
L_1E87:
	call L_1E8F		;1e87
	ld a,(hl)			;1e8a
	and 00fh		;1e8b
	ld c,0ffh		;1e8d
L_1E8F:
	add a,010h		;1e8f
	and c			;1e91
	ld b,000h		;1e92
	call L_18BB		;1e94
	ld a,d			;1e97
	add a,008h		;1e98
	ld d,a			;1e9a
	ret			;1e9b
L_1E9C:
	ld a,(0c05ch)		;1e9c
	and a			;1e9f
	ret z			;1ea0
	call L_1C75		;1ea1
	ld a,(0d200h)		;1ea4
	ld hl,0c05ch		;1ea7
	cp (hl)			;1eaa
	ret c			;1eab
	ld a,(0c05ch)		;1eac
	dec a			;1eaf
	call L_1C8A		;1eb0
	push hl			;1eb3
	pop ix		;1eb4
	xor a			;1eb6
	ld (ix+000h),a		;1eb7
	ld (ix+003h),a		;1eba
	ld (ix+004h),a		;1ebd
	ld de,00020h		;1ec0
	add hl,de			;1ec3
	ld e,l			;1ec4
	ld d,h			;1ec5
	inc de			;1ec6
	ld bc,0002fh		;1ec7
	ld (hl),000h		;1eca
	ldir		;1ecc
	call L_1BBA		;1ece
	ret			;1ed1
L_1ED2:
	ld a,(0c027h)		;1ed2
	call 08075h		;1ed5   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ed8..0x1eea  (18 bytes)
DATA_1ED8:
	defb 0eah,01eh,055h,01fh,05ah,020h,068h,020h,0c3h,020h,0c9h,020h,0f3h,020h,0e1h,020h	; 1ed8  ..U.Z h . . . .
	defb 0eeh,020h	; 1ee8

; ======================================================================
; CODIGO 0x1eea..0x1fac  (194 bytes)
; ======================================================================


L_1EEA:
	call L_1501		;1eea
	ld de,(0c02eh)		;1eed
	inc d			;1ef1
	inc e			;1ef2
	ld c,d			;1ef3
	di			;1ef4
	ld a,(0f3dfh)		;1ef5
	res 4,a		;1ef8
	out (c),a		;1efa
	ld (0f3dfh),a		;1efc
	ld a,080h		;1eff
	out (c),a		;1f01
	ld a,01fh		;1f03
	out (c),a		;1f05
	ld a,082h		;1f07
	out (c),a		;1f09
	ld a,002h		;1f0b
	out (c),a		;1f0d
	ld a,099h		;1f0f
	out (c),a		;1f11
	call 087d2h		;1f13   ; -> carg2 scroll_a_0
	ld hl,00000h		;1f16
	ld (0c022h),hl		;1f19
	ld hl,0867bh		;1f1c
	ld (0c016h),hl		;1f1f
	ei			;1f22
	ld hl,000c0h		;1f23
	ld bc,00040h		;1f26
	xor a			;1f29
	ld d,001h		;1f2a
	call 08273h		;1f2c   ; -> carg2 rellena
	call L_2452		;1f2f
	call L_24AB		;1f32
	call L_24B7		;1f35
	call 08e58h		;1f38   ; -> carg2 fuente_15
	xor a			;1f3b
	ld (0faf6h),a		;1f3c
	call L_232D		;1f3f
	ld a,0ffh		;1f42
	ld (0c17bh),a		;1f44
	ld a,009h		;1f47
	call 0897dh		;1f49   ; -> carg2 lee_extra
	xor a			;1f4c
	ld (0c0a7h),a		;1f4d
L_1F50:
	ld hl,0c027h		;1f50
	inc (hl)			;1f53
	ret			;1f54
L_1F55:
	ld hl,0c0a7h		;1f55
	ld a,(hl)			;1f58
	and a			;1f59
	jr nz,L_1F63		;1f5a
	inc (hl)			;1f5c
	ld a,006h		;1f5d
	call 09003h		;1f5f   ; -> son2fm entrada_pide o son2 L_9003
	ret			;1f62
L_1F63:
	call L_2370		;1f63
	ld a,(0c047h)		;1f66
	cp 003h		;1f69
	jr z,L_1F84		;1f6b
	ld hl,023a5h		;1f6d
	call 08476h		;1f70   ; -> carg2 escribe
	ld hl,02410h		;1f73
	call 08476h		;1f76   ; -> carg2 escribe
	call L_2346		;1f79
	call L_2246		;1f7c
	call L_214C		;1f7f
	jr L_1F50		;1f82
L_1F84:
	ld a,(0c446h)		;1f84
	and a			;1f87
	ld hl,01fach		;1f88
	jr z,L_1F90		;1f8b
	ld hl,01fc1h		;1f8d
L_1F90:
	ld a,(0c19ah)		;1f90
	cp 00eh		;1f93
	jr nz,L_1F9A		;1f95
	ld hl,021a8h		;1f97
L_1F9A:
	call 08476h		;1f9a   ; -> carg2 escribe
	ld hl,01fd4h		;1f9d
	call 08476h		;1fa0   ; -> carg2 escribe
	call L_21B1		;1fa3
	ld a,006h		;1fa6
	ld (0c027h),a		;1fa8
	ret			;1fab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1fac..0x205a  (174 bytes)
DATA_1FAC:
	defb 018h,020h,059h,04fh,055h,000h,057h,04fh,04eh,000h,054h,048h,045h,000h,042h,041h	; 1fac  . YOU.WON.THE.BA
	defb 054h,054h,04ch,045h,0ffh,018h,020h,059h,04fh,055h,000h,041h,052h,045h,000h,044h	; 1fbc  TTLE.. YOU.ARE.D
	defb 045h,046h,045h,041h,054h,045h,044h,0ffh,018h,030h,059h,04fh,055h,052h,000h,052h	; 1fcc  EFEATED..0YOUR.R
	defb 045h,053h,055h,04ch,054h,0feh,020h,038h,054h,049h,04dh,045h,000h,000h,000h,000h	; 1fdc  ESULT. 8TIME....
	defb 000h,000h,000h,03eh,000h,000h,03eh,0feh,020h,040h,042h,045h,053h,054h,000h,04ch	; 1fec  ...>..>. @BEST.L
	defb 041h,050h,000h,000h,000h,03eh,000h,000h,03eh,0feh,018h,050h,04fh,050h,050h,04fh	; 1ffc  AP...>..>..POPPO
	defb 04eh,045h,04eh,054h,0feh,020h,058h,054h,049h,04dh,045h,000h,000h,000h,000h,000h	; 200c  NENT. XTIME.....
	defb 000h,000h,03eh,000h,000h,03eh,0feh,020h,060h,042h,045h,053h,054h,000h,04ch,041h	; 201c  ..>..>. `BEST.LA
	defb 050h,000h,000h,000h,03eh,000h,000h,03eh,0feh,020h,088h,050h,04ch,045h,041h,053h	; 202c  P...>..>. .PLEAS
	defb 045h,000h,053h,045h,054h,000h,044h,049h,053h,04bh,000h,041h,0feh,028h,098h,041h	; 203c  E.SET.DISK.A.(.A
	defb 04eh,044h,000h,050h,055h,053h,048h,000h,053h,050h,041h,043h,045h,0ffh	; 204c  ND.PUSH.SPACE.

; ======================================================================
; CODIGO 0x205a..0x213c  (226 bytes)
; ======================================================================


L_205A:
	ld a,(0c007h)		;205a
	and 030h		;205d
	ret z			;205f
	ld a,011h		;2060
	call 09003h		;2062   ; -> son2fm entrada_pide o son2 L_9003
	jp L_1F50		;2065
L_2068:
	ld hl,01820h		;2068
	ld bc,09050h		;206b
	xor a			;206e
	ld d,a			;206f
	call 08273h		;2070   ; -> carg2 rellena
	ld hl,01878h		;2073
	ld bc,09040h		;2076
	xor a			;2079
	ld d,a			;207a
	call 08273h		;207b   ; -> carg2 rellena
	ld hl,023ech		;207e
	ld a,(0c039h)		;2081
	cp 00fh		;2084
	jr nz,L_208B		;2086
	ld hl,02403h		;2088
L_208B:
	call 08476h		;208b   ; -> carg2 escribe
	ld hl,023d4h		;208e
	call 08476h		;2091   ; -> carg2 escribe
	ld hl,02410h		;2094
	call 08476h		;2097   ; -> carg2 escribe
	ld hl,0243ah		;209a
	call 0847ah		;209d   ; -> carg2 borra_texto
	call L_2306		;20a0
	call L_22C5		;20a3
	call L_2346		;20a6
	call L_22AD		;20a9
	call L_2267		;20ac
	ld a,(0c058h)		;20af
	call L_212E		;20b2
	ld a,(0c039h)		;20b5
	cp 00fh		;20b8
	jp nz,L_1F50		;20ba
	ld a,005h		;20bd
	ld (0c027h),a		;20bf
	ret			;20c2
L_20C3:
	call L_2112		;20c3
	ret nc			;20c6
	jr L_20D1		;20c7
L_20C9:
	ld a,(0c007h)		;20c9
	and 030h		;20cc
	jr nz,L_20D1		;20ce
	ret			;20d0
L_20D1:
	ld a,011h		;20d1
	call 09003h		;20d3   ; -> son2fm entrada_pide o son2 L_9003
	ld hl,0c004h		;20d6
	ld (hl),03ch		;20d9
	ld hl,0c027h		;20db
	ld (hl),007h		;20de
	ret			;20e0
L_20E1:
	ld hl,0c004h		;20e1
	dec (hl)			;20e4
	ret nz			;20e5
L_20E6:
	ld a,001h		;20e6
	call 09003h		;20e8   ; -> son2fm entrada_pide o son2 L_9003
	jp L_1F50		;20eb
L_20EE:
	xor a			;20ee
	ld (0c028h),a		;20ef
	ret			;20f2
L_20F3:
	ld a,(0c007h)		;20f3
	and 030h		;20f6
	ret z			;20f8
	ld a,001h		;20f9
	call 09003h		;20fb   ; -> son2fm entrada_pide o son2 L_9003
	call 08116h		;20fe   ; -> carg2 apaga_pantalla
	ld a,031h		;2101
	ld (0c08fh),a		;2103
	call 08f8bh		;2106   ; -> carg2 que_disco
	ld a,(0c08eh)		;2109
	and a			;210c
	jr z,L_20E6		;210d
	jp 08109h		;210f   ; -> carg2 enciende_pantalla
L_2112:
	ld a,(0c007h)		;2112
	and 03fh		;2115
	ret z			;2117
	ld c,a			;2118
	and 030h		;2119
	jr nz,L_213A		;211b
	ld a,c			;211d
	and 003h		;211e
	ret pe			;2120
	ld a,010h		;2121
	call 09003h		;2123   ; -> son2fm entrada_pide o son2 L_9003
	ld hl,0c058h		;2126
	ld a,(hl)			;2129
	inc a			;212a
	and 001h		;212b
	ld (hl),a			;212d
L_212E:
	ld hl,02144h		;212e
	and a			;2131
	jr z,L_2137		;2132
	ld hl,0213ch		;2134
L_2137:
	jp 08476h		;2137   ; -> carg2 escribe
L_213A:
	scf			;213a
	ret			;213b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x213c..0x214c  (16 bytes)
DATA_213C:
	defb 034h,098h,03fh,0feh,034h,0a8h,000h,0ffh,034h,098h,000h,0feh,034h,0a8h,03fh,0ffh	; 213c  4.?.4...4...4.?.

; ======================================================================
; CODIGO 0x214c..0x21a1  (85 bytes)
; ======================================================================


L_214C:
	ld de,04090h		;214c
	ld hl,0c43eh		;214f
	ld a,(hl)			;2152
	cp 099h		;2153
	jr z,L_216F		;2155
	ld bc,001ffh		;2157
	call 080c9h		;215a   ; -> carg2 bcd_par
	ld de,05890h		;215d
	ld b,001h		;2160
	call 080c9h		;2162   ; -> carg2 bcd_par
	ld de,07090h		;2165
	ld b,001h		;2168
	call 080c9h		;216a   ; -> carg2 bcd_par
	jr L_2177		;216d
L_216F:
	ld hl,021a1h		;216f
	ld c,0ffh		;2172
	call 08480h		;2174   ; -> carg2 bucle_texto
L_2177:
	ld hl,0c182h		;2177
	ld a,(hl)			;217a
	inc a			;217b
	jr z,L_2196		;217c
	ld de,040a8h		;217e
	ld b,001h		;2181
	call 080c9h		;2183   ; -> carg2 bcd_par
	ld de,058a8h		;2186
	ld b,001h		;2189
	call 080c9h		;218b   ; -> carg2 bcd_par
	ld de,070a8h		;218e
	ld b,001h		;2191
	jp 080c9h		;2193   ; -> carg2 bcd_par
L_2196:
	ld de,040a8h		;2196
	ld hl,021aah		;2199
	ld c,0ffh		;219c
	jp 08480h		;219e   ; -> carg2 bucle_texto

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21a1..0x21b1  (16 bytes)
DATA_21A1:
	defb 000h,000h,000h,000h,000h,000h,0ffh,018h,020h,052h,045h,054h,049h,052h,045h,0ffh	; 21a1  ........ RETIRE.

; ======================================================================
; CODIGO 0x21b1..0x2327  (374 bytes)
; ======================================================================


L_21B1:
	call L_21B8		;21b1
	call L_21FF		;21b4
	ret			;21b7
L_21B8:
	ld hl,0c43eh		;21b8
	ld de,06840h		;21bb
	ld bc,001ffh		;21be
	call 080c9h		;21c1   ; -> carg2 bcd_par
	ld de,08040h		;21c4
	ld b,001h		;21c7
	call 080c9h		;21c9   ; -> carg2 bcd_par
	ld de,09840h		;21cc
	ld b,001h		;21cf
	call 080c9h		;21d1   ; -> carg2 bcd_par
	ld hl,0c182h		;21d4
	ld a,(hl)			;21d7
	inc a			;21d8
	jr z,L_21F4		;21d9
	ld de,06838h		;21db
	ld b,001h		;21de
	call 080c9h		;21e0   ; -> carg2 bcd_par
	ld de,08038h		;21e3
	ld b,001h		;21e6
	call 080c9h		;21e8   ; -> carg2 bcd_par
	ld de,09838h		;21eb
	ld b,001h		;21ee
	call 080c9h		;21f0   ; -> carg2 bcd_par
	ret			;21f3
L_21F4:
	ld de,06838h		;21f4
	ld hl,021aah		;21f7
	ld c,0ffh		;21fa
	jp 08480h		;21fc   ; -> carg2 bucle_texto
L_21FF:
	ld hl,0c1e2h		;21ff
	ld de,06860h		;2202
	ld bc,001ffh		;2205
	call 080c9h		;2208   ; -> carg2 bcd_par
	ld de,08060h		;220b
	ld b,001h		;220e
	call 080c9h		;2210   ; -> carg2 bcd_par
	ld de,09860h		;2213
	ld b,001h		;2216
	call 080c9h		;2218   ; -> carg2 bcd_par
	ld hl,0c1e5h		;221b
	ld a,(hl)			;221e
	inc a			;221f
	jr z,L_223B		;2220
	ld de,06858h		;2222
	ld b,001h		;2225
	call 080c9h		;2227   ; -> carg2 bcd_par
	ld de,08058h		;222a
	ld b,001h		;222d
	call 080c9h		;222f   ; -> carg2 bcd_par
	ld de,09858h		;2232
	ld b,001h		;2235
	call 080c9h		;2237   ; -> carg2 bcd_par
	ret			;223a
L_223B:
	ld de,06858h		;223b
	ld hl,021aah		;223e
	ld c,0ffh		;2241
	jp 08480h		;2243   ; -> carg2 bucle_texto
L_2246:
	ld a,(0c103h)		;2246
	inc a			;2249
	jr z,L_225B		;224a
	ld hl,0c103h		;224c
	ld a,(hl)			;224f
	cp 007h		;2250
	ret c			;2252
	ld b,001h		;2253
	ld de,01878h		;2255
	call 080c7h		;2258   ; -> carg2 pinta_bcd
L_225B:
	ld hl,0c170h		;225b
	ld de,03078h		;225e
	ld c,0ffh		;2261
	call 08480h		;2263   ; -> carg2 bucle_texto
	ret			;2266
L_2267:
	ld hl,01878h		;2267
	ld bc,09008h		;226a
	xor a			;226d
	ld d,a			;226e
	call 08273h		;226f   ; -> carg2 rellena
	call L_229A		;2272
	ld a,c			;2275
	cp 007h		;2276
	ret c			;2278
	push bc			;2279
	call L_225B		;227a
	ld hl,0c150h		;227d
	ld de,09078h		;2280
	ld b,001h		;2283
	call 080c7h		;2285   ; -> carg2 pinta_bcd
	pop bc			;2288
	ld a,(0c150h)		;2289
	and a			;228c
	ret z			;228d
	ld hl,0d040h		;228e
	ld (hl),c			;2291
	ld de,01878h		;2292
	ld b,001h		;2295
	jp 080c7h		;2297   ; -> carg2 pinta_bcd
L_229A:
	ld hl,0c140h		;229a
	ld b,010h		;229d
	ld c,001h		;229f
L_22A1:
	ld a,(hl)			;22a1
	and a			;22a2
	ret z			;22a3
	inc hl			;22a4
	ld a,c			;22a5
	add a,001h		;22a6
	daa			;22a8
	ld c,a			;22a9
	djnz L_22A1		;22aa
	ret			;22ac
L_22AD:
	ld hl,0d00bh		;22ad
	ld de,08068h		;22b0
	ld b,006h		;22b3
L_22B5:
	push bc			;22b5
	push de			;22b6
	ld b,002h		;22b7
	call 080c7h		;22b9   ; -> carg2 pinta_bcd
	pop de			;22bc
	ld a,e			;22bd
	sub 008h		;22be
	ld e,a			;22c0
	pop bc			;22c1
	djnz L_22B5		;22c2
	ret			;22c4
L_22C5:
	ld c,000h		;22c5
	ld de,00144h		;22c7
L_22CA:
	ld hl,0c150h		;22ca
	ld b,010h		;22cd
L_22CF:
	ld a,(hl)			;22cf
	inc hl			;22d0
	cp e			;22d1
	jr nz,L_22DF		;22d2
	ld a,(hl)			;22d4
	cp d			;22d5
	jr nz,L_22DF		;22d6
	call L_22EC		;22d8
	ld a,c			;22db
	cp 010h		;22dc
	ret nc			;22de
L_22DF:
	inc hl			;22df
	djnz L_22CF		;22e0
	ld a,e			;22e2
	sub 001h		;22e3
	daa			;22e5
	ld e,a			;22e6
	jr nc,L_22CA		;22e7
	dec d			;22e9
	jr L_22CA		;22ea
L_22EC:
	push hl			;22ec
	ld a,c			;22ed
	ld hl,0c140h		;22ee
	call 0806bh		;22f1   ; -> carg2 suma_hl
	ld a,010h		;22f4
	sub b			;22f6
	ld (hl),a			;22f7
	ld hl,0d000h		;22f8
	ld a,c			;22fb
	add a,a			;22fc
	call 0806bh		;22fd   ; -> carg2 suma_hl
	ld (hl),e			;2300
	inc hl			;2301
	ld (hl),d			;2302
	pop hl			;2303
	inc c			;2304
	ret			;2305
L_2306:
	ld b,006h		;2306
	ld de,0c140h		;2308
	exx			;230b
	ld hl,02327h		;230c
	exx			;230f
L_2310:
	ld hl,0c150h		;2310
	ld a,(de)			;2313
	add a,a			;2314
	call 0806bh		;2315   ; -> carg2 suma_hl
	exx			;2318
	ld a,(hl)			;2319
	inc hl			;231a
	exx			;231b
	add a,(hl)			;231c
	daa			;231d
	ld (hl),a			;231e
	jr nc,L_2323		;231f
	inc hl			;2321
	inc (hl)			;2322
L_2323:
	inc de			;2323
	djnz L_2310		;2324
	ret			;2326

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2327..0x232d  (6 bytes)
DATA_2327:
	defb 009h,006h,004h,003h,002h,001h	; 2327

; ======================================================================
; CODIGO 0x232d..0x238b  (94 bytes)
; ======================================================================


L_232D:
	ld a,(0c103h)		;232d
	and a			;2330
	ret z			;2331
	sub 007h		;2332
	ret nc			;2334
	neg		;2335
	ld c,a			;2337
	ld b,000h		;2338
	ld hl,0c145h		;233a
	ld de,0c146h		;233d
	lddr		;2340
	inc hl			;2342
	ld (hl),000h		;2343
	ret			;2345
L_2346:
	ld bc,00600h		;2346
	ld hl,0c140h		;2349
L_234C:
	push bc			;234c
	push hl			;234d
	ld a,(hl)			;234e
	ld hl,025a4h		;234f
	call 08062h		;2352   ; -> carg2 palabra_tabla
	call L_235F		;2355
	pop hl			;2358
	pop bc			;2359
	inc hl			;235a
	inc c			;235b
	djnz L_234C		;235c
	ret			;235e
L_235F:
	push hl			;235f
	ld a,c			;2360
	add a,a			;2361
	add a,a			;2362
	add a,a			;2363
	add a,040h		;2364
	ld e,a			;2366
	ld d,030h		;2367
	ld c,0ffh		;2369
	call 08480h		;236b   ; -> carg2 bucle_texto
	pop hl			;236e
	ret			;236f
L_2370:
	ld hl,0238bh		;2370
L_2373:
	ld a,(hl)			;2373
	cp 0ffh		;2374
	ret z			;2376
	ld d,(hl)			;2377
	inc hl			;2378
	ld e,(hl)			;2379
	inc hl			;237a
	ld b,(hl)			;237b
	inc hl			;237c
	ld c,(hl)			;237d
	inc hl			;237e
	ld a,(hl)			;237f
	inc hl			;2380
	push hl			;2381
	ex de,hl			;2382
	ld d,000h		;2383
	call 08273h		;2385   ; -> carg2 rellena
	pop hl			;2388
	jr L_2373		;2389

; ----------------------------------------------------------------------
; DATOS sin identificar  0x238b..0x2452  (199 bytes)
DATA_238B:
	defb 010h,018h,0a8h,002h,0ffh,010h,018h,002h,0a8h,0ffh,0b6h,018h,002h,0a8h,0ffh,010h	; 238b  ................
	defb 0beh,0a8h,002h,0ffh,018h,074h,098h,001h,0ffh,0ffh,048h,020h,052h,045h,053h,055h	; 239b  .....t....H RESU
	defb 04ch,054h,0feh,020h,088h,042h,045h,053h,054h,000h,04ch,041h,050h,0feh,050h,090h	; 23ab  LT. .BEST.LAP.P.
	defb 03eh,000h,000h,03eh,0feh,020h,0a0h,054h,04fh,054h,041h,04ch,000h,054h,049h,04dh	; 23bb  >..>. .TOTAL.TIM
	defb 045h,0feh,050h,0a8h,03eh,000h,000h,03eh,0ffh,048h,020h,057h,04fh,052h,04ch,044h	; 23cb  E.P.>..>.H WORLD
	defb 000h,0feh,030h,028h,043h,048h,041h,04dh,050h,049h,04fh,04eh,053h,048h,049h,050h	; 23db  ..0(CHAMPIONSHIP
	defb 0ffh,040h,098h,04eh,045h,058h,054h,000h,052h,041h,043h,045h,0feh,040h,0a8h,047h	; 23eb  .@.NEXT.RACE.@.G
	defb 041h,04dh,045h,000h,045h,04eh,044h,0ffh,040h,098h,050h,055h,053h,048h,000h,053h	; 23fb  AME.END.@.PUSH.S
	defb 050h,041h,043h,045h,0ffh,028h,030h,052h,041h,04eh,04bh,049h,04eh,047h,0feh,070h	; 240b  PACE.(0RANKING.p
	defb 030h,050h,04fh,049h,04eh,054h,0feh,020h,040h,031h,0feh,020h,048h,032h,0feh,020h	; 241b  0POINT. @1. H2.
	defb 050h,033h,0feh,020h,058h,034h,0feh,020h,060h,035h,0feh,020h,068h,036h,0feh,098h	; 242b  P3. X4. `5. h6..
	defb 040h,039h,0feh,098h,048h,036h,0feh,098h,050h,034h,0feh,098h,058h,033h,0feh,098h	; 243b  @9..H6..P4..X3..
	defb 060h,032h,0feh,098h,068h,031h,0ffh	; 244b

; ======================================================================
; CODIGO 0x2452..0x248b  (57 bytes)
; ======================================================================


L_2452:
	ld a,001h		;2452
	ld (0faf6h),a		;2454
	ld de,00002h		;2457
	ld hl,00400h		;245a
	call 0893dh		;245d   ; -> carg2 lee_4000
	ld hl,04000h		;2460
	ld de,0ea04h		;2463
	ld b,031h		;2466
	call 08437h		;2468   ; -> carg2 copia_bloques
	ld a,(0c039h)		;246b
	ld hl,0248bh		;246e
	call 08062h		;2471   ; -> carg2 palabra_tabla
	ex de,hl			;2474
	ld hl,00300h		;2475
	call 0893dh		;2478   ; -> carg2 lee_4000
	ld hl,04000h		;247b
	ld de,0ee48h		;247e
	ld b,031h		;2481
	call 08437h		;2483   ; -> carg2 copia_bloques
	xor a			;2486
	ld (0faf6h),a		;2487
	ret			;248a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x248b..0x24ab  (32 bytes)
DATA_248B:
	defb 006h,000h,009h,000h,00ch,000h,00fh,000h,012h,000h,015h,000h,050h,003h,053h,003h	; 248b  ............P.S.
	defb 056h,003h,059h,003h,05ch,003h,0b0h,003h,0b3h,003h,0b6h,003h,0b9h,003h,0bch,003h	; 249b  V.Y.\...........

; ======================================================================
; CODIGO 0x24ab..0x24e9  (62 bytes)
; ======================================================================


L_24AB:
	ld a,(0c039h)		;24ab
	ld hl,0264ch		;24ae
	call 08062h		;24b1   ; -> carg2 palabra_tabla
	jp 0818dh		;24b4   ; -> carg2 paleta_lista
L_24B7:
	ld c,013h		;24b7
	ld de,0b820h		;24b9
	ld hl,024f9h		;24bc
L_24BF:
	ld b,009h		;24bf
	push de			;24c1
L_24C2:
	ld a,(hl)			;24c2
	cp 054h		;24c3
	call z,L_24DC		;24c5
	and a			;24c8
	call nz,084aah		;24c9   ; -> carg2 pinta_caracter2
	inc hl			;24cc
	ld a,d			;24cd
	add a,008h		;24ce
	ld d,a			;24d0
	djnz L_24C2		;24d1
	pop de			;24d3
	ld a,e			;24d4
	add a,008h		;24d5
	ld e,a			;24d7
	dec c			;24d8
	jr nz,L_24BF		;24d9
	ret			;24db
L_24DC:
	exx			;24dc
	ld a,(0c039h)		;24dd
	ld hl,024e9h		;24e0
	call 0806bh		;24e3   ; -> carg2 suma_hl
	ld a,(hl)			;24e6
	exx			;24e7
	ret			;24e8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x24e9..0x2e00  (2327 bytes)
DATA_24E9:
	defb 054h,000h,000h,000h,000h,000h,000h,054h,000h,000h,000h,000h,000h,000h,000h,054h	; 24e9  T......T.......T
	defb 000h,000h,000h,04bh,04ch,04dh,000h,000h,000h,000h,000h,000h,04eh,04fh,050h,000h	; 24f9  ...KLM......NOP.
	defb 000h,000h,000h,000h,000h,051h,052h,053h,054h,000h,000h,000h,000h,000h,032h,033h	; 2509  .....QRST.....23
	defb 034h,058h,001h,000h,000h,000h,000h,035h,036h,037h,002h,003h,004h,000h,000h,000h	; 2519  4X.....567......
	defb 038h,039h,03ah,03bh,005h,006h,000h,000h,007h,03ch,03dh,03eh,03fh,008h,000h,000h	; 2529  89:......<=>?...
	defb 000h,009h,040h,041h,042h,00ah,000h,000h,000h,000h,00bh,043h,044h,00ch,000h,000h	; 2539  ..@AB......CD...
	defb 000h,000h,000h,00dh,00eh,00fh,010h,000h,000h,000h,000h,011h,012h,013h,014h,015h	; 2549  ................
	defb 000h,000h,000h,016h,017h,018h,019h,01ah,01bh,000h,000h,000h,01ch,01dh,01eh,01fh	; 2559  ................
	defb 020h,021h,000h,000h,000h,022h,023h,024h,025h,026h,027h,000h,000h,000h,028h,029h	; 2569   !..."#$%&'...()
	defb 02ah,02bh,02ch,000h,000h,000h,000h,02dh,02eh,000h,000h,02fh,000h,000h,000h,000h	; 2579  *+,....-.../....
	defb 030h,000h,000h,031h,045h,000h,000h,000h,000h,000h,000h,000h,046h,047h,048h,000h	; 2589  0..1E.......FGH.
	defb 000h,000h,000h,000h,000h,000h,049h,04ah,000h,000h,000h,070h,0c1h,0c6h,025h,0cfh	; 2599  ......IJ...p..%.
	defb 025h,0d7h,025h,0deh,025h,0e7h,025h,0f0h,025h,0f9h,025h,000h,026h,009h,026h,012h	; 25a9  %.%.%.%.%.%.&.&.
	defb 026h,01bh,026h,024h,026h,02dh,026h,034h,026h,03ch,026h,043h,026h,053h,05bh,053h	; 25b9  &.&$&-&4&<&C&S[S
	defb 049h,04ch,056h,045h,052h,0ffh,050h,05bh,046h,052h,04fh,053h,054h,0ffh,044h,05bh	; 25c9  ILVER.P[FROST.D[
	defb 050h,049h,04bh,045h,0ffh,04dh,05bh,04eh,041h,04eh,049h,04eh,041h,0ffh,047h,05bh	; 25d9  PIKE.M[NANINA.G[
	defb 042h,045h,04ch,047h,041h,052h,0ffh,054h,05bh,042h,04fh,055h,054h,045h,04eh,0ffh	; 25e9  BELGAR.T[BOUTEN.
	defb 04bh,05bh,041h,04fh,042h,041h,0ffh,049h,05bh,04bh,041h,050h,045h,04ch,049h,0ffh	; 25f9  K[AOBA.I[KAPELI.
	defb 04eh,05bh,04eh,04fh,04eh,053h,045h,04ch,0ffh,04dh,05bh,041h,04ch,042h,052h,045h	; 2609  N[NONSEL.M[ALBRE
	defb 054h,0ffh,045h,05bh,043h,045h,045h,042h,041h,052h,0ffh,04ah,05bh,050h,041h,052h	; 2619  T.E[CEEBAR.J[PAR
	defb 04dh,041h,052h,0ffh,04ch,05bh,053h,04fh,04ch,04fh,0ffh,052h,05bh,041h,04ch,04eh	; 2629  MAR.L[SOLO.R[ALN
	defb 04fh,055h,0ffh,043h,05bh,046h,04fh,053h,053h,0ffh,053h,05bh,04eh,041h,04bh,041h	; 2639  OU.C[FOSS.S[NAKA
	defb 059h,041h,0ffh,06ch,026h,09dh,026h,0ceh,026h,0ffh,026h,030h,027h,061h,027h,092h	; 2649  YA.l&.&.&.&0'a'.
	defb 027h,0c3h,027h,0f4h,027h,025h,028h,056h,028h,087h,028h,0b8h,028h,0e9h,028h,01ah	; 2659  '.'.'%(V(.(.(.(.
	defb 029h,04bh,029h,000h,007h,000h,001h,000h,000h,002h,030h,001h,003h,040h,002h,004h	; 2669  )K).......0..@..
	defb 051h,003h,005h,062h,004h,006h,073h,005h,007h,074h,003h,008h,056h,005h,009h,000h	; 2679  Q..b..s..t..V...
	defb 006h,00ah,003h,005h,00bh,070h,007h,00ch,070h,006h,00dh,007h,006h,00eh,003h,004h	; 2689  .....p..p.......
	defb 00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,052h,003h,003h,063h,004h	; 2699  .w.........R..c.
	defb 004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,075h,003h,008h,056h,005h,009h	; 26a9  .t..u..v..u..V..
	defb 047h,007h,00ah,003h,005h,00bh,072h,007h,00ch,073h,005h,00dh,007h,006h,00eh,016h	; 26b9  G.....r..s......
	defb 002h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,052h,003h,003h,063h	; 26c9  ..w.........R..c
	defb 004h,004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,071h,001h,008h,056h,005h	; 26d9  ..t..u..v..q..V.
	defb 009h,026h,001h,00ah,067h,006h,00bh,050h,000h,00ch,040h,000h,00dh,070h,007h,00eh	; 26e9  .&..g..P..@..p..
	defb 060h,005h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,062h,003h,003h	; 26f9  `..w.........b..
	defb 073h,004h,004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,070h,000h,008h,046h	; 2709  s..t..u..v..p..F
	defb 005h,009h,072h,007h,00ah,003h,005h,00bh,005h,006h,00ch,026h,002h,00dh,050h,000h	; 2719  ..r........&..P.
	defb 00eh,047h,007h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,062h,003h	; 2729  .G..w.........b.
	defb 003h,073h,004h,004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,070h,000h,008h	; 2739  .s..t..u..v..p..
	defb 046h,005h,009h,074h,007h,00ah,062h,005h,00bh,040h,000h,00ch,050h,000h,00dh,007h	; 2749  F..t..b..@..P...
	defb 002h,00eh,057h,006h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,052h	; 2759  ..W..w.........R
	defb 003h,003h,063h,004h,004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,070h,000h	; 2769  ..c..t..u..v..p.
	defb 008h,056h,005h,009h,007h,003h,00ah,006h,001h,00bh,074h,003h,00ch,040h,000h,00dh	; 2779  .V........t..@..
	defb 074h,007h,00eh,071h,006h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h	; 2789  t..q..w.........
	defb 052h,003h,003h,063h,004h,004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,072h	; 2799  R..c..t..u..v..r
	defb 002h,008h,046h,005h,009h,007h,004h,00ah,007h,002h,00bh,006h,000h,00ch,050h,000h	; 27a9  ..F...........P.
	defb 00dh,060h,003h,00eh,057h,006h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h	; 27b9  .`..W..w........
	defb 002h,053h,003h,003h,064h,004h,004h,074h,005h,005h,075h,005h,006h,075h,006h,007h	; 27c9  .S..d..t..u..u..
	defb 070h,000h,008h,056h,005h,009h,005h,000h,00ah,017h,002h,00bh,006h,001h,00ch,050h	; 27d9  p..V...........P
	defb 000h,00dh,040h,000h,00eh,037h,005h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h	; 27e9  ..@..7..w.......
	defb 000h,002h,042h,003h,003h,053h,004h,004h,064h,005h,005h,075h,006h,006h,076h,007h	; 27f9  ..B..S..d..u..v.
	defb 007h,070h,000h,008h,067h,006h,009h,022h,002h,00ah,033h,003h,00bh,057h,006h,00ch	; 2809  .p..g.."..3..W..
	defb 040h,000h,00dh,030h,000h,00eh,074h,007h,00fh,077h,007h,0ffh,000h,007h,000h,001h	; 2819  @..0..t..w......
	defb 000h,000h,002h,042h,003h,003h,053h,004h,004h,064h,005h,005h,075h,006h,006h,076h	; 2829  ...B..S..d..u..v
	defb 007h,007h,070h,000h,008h,037h,006h,009h,000h,004h,00ah,003h,005h,00bh,004h,006h	; 2839  ..p..7..........
	defb 00ch,050h,000h,00dh,040h,000h,00eh,067h,006h,00fh,077h,007h,0ffh,000h,007h,000h	; 2849  .P..@..g..w.....
	defb 001h,000h,000h,002h,042h,003h,003h,053h,004h,004h,064h,005h,005h,075h,006h,006h	; 2859  ....B..S..d..u..
	defb 076h,007h,007h,070h,000h,008h,056h,005h,009h,022h,002h,00ah,070h,007h,00bh,070h	; 2869  v..p..V.."..p..p
	defb 005h,00ch,050h,000h,00dh,030h,000h,00eh,074h,002h,00fh,077h,007h,0ffh,000h,007h	; 2879  ..P..0..t..w....
	defb 000h,001h,000h,000h,002h,042h,003h,003h,053h,004h,004h,064h,005h,005h,074h,006h	; 2889  .....B..S..d..t.
	defb 006h,075h,006h,007h,070h,000h,008h,037h,005h,009h,000h,003h,00ah,003h,004h,00bh	; 2899  .u..p..7........
	defb 004h,005h,00ch,050h,000h,00dh,040h,000h,00eh,047h,007h,00fh,077h,007h,0ffh,000h	; 28a9  ...P..@..G..w...
	defb 007h,000h,001h,000h,000h,002h,042h,003h,003h,053h,004h,004h,064h,005h,005h,075h	; 28b9  ......B..S..d..u
	defb 006h,006h,076h,007h,007h,070h,000h,008h,056h,005h,009h,000h,003h,00ah,000h,004h	; 28c9  ..v..p..V.......
	defb 00bh,002h,005h,00ch,050h,000h,00dh,040h,000h,00eh,057h,006h,00fh,077h,007h,0ffh	; 28d9  ....P..@..W..w..
	defb 000h,007h,000h,001h,000h,000h,002h,040h,004h,003h,051h,004h,004h,062h,005h,005h	; 28e9  .......@..Q..b..
	defb 073h,006h,006h,074h,007h,007h,070h,000h,008h,057h,006h,009h,070h,007h,00ah,060h	; 28f9  s..t..p..W..p..`
	defb 005h,00bh,050h,004h,00ch,050h,000h,00dh,040h,000h,00eh,043h,003h,00fh,077h,007h	; 2909  ..P..P..@..C..w.
	defb 0ffh,000h,007h,000h,001h,000h,000h,002h,040h,003h,003h,051h,004h,004h,062h,005h	; 2919  ........@..Q..b.
	defb 005h,073h,006h,006h,074h,007h,007h,074h,002h,008h,056h,006h,009h,050h,001h,00ah	; 2929  .s..t..t..V..P..
	defb 070h,003h,00bh,060h,002h,00ch,050h,000h,00dh,040h,000h,00eh,046h,005h,00fh,077h	; 2939  p..`..P..@..F..w
	defb 007h,0ffh,000h,007h,000h,001h,000h,000h,002h,053h,003h,003h,064h,004h,004h,075h	; 2949  .........S..d..u
	defb 005h,005h,076h,006h,006h,076h,007h,007h,070h,000h,008h,056h,005h,009h,005h,000h	; 2959  ..v..v..p..V....
	defb 00ah,007h,002h,00bh,006h,000h,00ch,040h,000h,00dh,074h,007h,00eh,063h,005h,00fh	; 2969  .......@..t..c..
	defb 077h,007h,0ffh,000h,000h,000h,000h,001h,003h,006h,00ch,000h,000h,000h,07fh,0c1h	; 2979  w...............
	defb 000h,000h,040h,000h,000h,000h,0f8h,0ffh,03fh,007h,000h,000h,000h,000h,000h,080h	; 2989  ..@.....?.......
	defb 0ffh,0ffh,0ffh,000h,000h,001h,003h,00eh,0feh,0fch,0f0h,008h,018h,010h,010h,010h	; 2999  ................
	defb 010h,010h,018h,020h,030h,030h,030h,030h,070h,070h,0e0h,01fh,000h,008h,010h,030h	; 29a9  ... 0000pp.....0
	defb 060h,060h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,00fh,007h,000h,000h,000h	; 29b9  ``..............
	defb 000h,000h,000h,0e0h,080h,000h,000h,000h,000h,000h,001h,000h,001h,001h,003h,003h	; 29c9  ................
	defb 007h,07fh,087h,0c2h,0c2h,0c6h,086h,08eh,0feh,08eh,08eh,000h,000h,000h,000h,000h	; 29d9  ................
	defb 000h,000h,003h,0e0h,0e0h,0e0h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h	; 29e9  ................
	defb 000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,087h,000h,000h,000h,000h,038h	; 29f9  ...............8
	defb 07ch,07ch,07ch,002h,004h,000h,000h,000h,000h,000h,000h,00fh,00fh,01fh,01eh,03eh	; 2a09  |||............>
	defb 03ch,07ch,078h,00ch,008h,000h,000h,000h,000h,000h,000h,003h,007h,007h,00fh,00fh	; 2a19  <|x.............
	defb 01eh,01eh,03eh,080h,080h,000h,000h,000h,000h,001h,001h,007h,009h,011h,023h,043h	; 2a29  ..>...........#C
	defb 083h,007h,007h,0cbh,0d3h,0e3h,0c3h,087h,087h,007h,00eh,080h,080h,080h,080h,000h	; 2a39  ................
	defb 000h,000h,000h,078h,060h,030h,018h,00eh,003h,000h,000h,000h,001h,003h,007h,01eh	; 2a49  ...x`0..........
	defb 0f8h,000h,000h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,001h,003h	; 2a59  ................
	defb 00eh,000h,000h,03ch,06ch,0cch,08ch,006h,003h,000h,000h,002h,004h,008h,010h,020h	; 2a69  ...<l..........
	defb 0c0h,000h,000h,007h,00eh,00eh,00eh,01ch,01ch,000h,000h,00eh,00eh,00eh,006h,007h	; 2a79  ................
	defb 003h,000h,000h,000h,004h,008h,010h,020h,0c0h,000h,000h,018h,01fh,008h,018h,02fh	; 2a89  ....... ......./
	defb 034h,087h,05fh,016h,000h,021h,0ech,02ah,019h,05eh,023h,056h,03ah,011h,0c1h,01fh	; 2a99  4._..!.*.^#V:...
	defb 01fh,01fh,01fh,0e6h,00fh,083h,05fh,030h,001h,014h,01ah,023h,0ddh,023h,0ddh,077h	; 2aa9  ......_0...#.#.w
	defb 0feh,0d1h,0e1h,0ddh,07eh,000h,0e6h,03fh,0ddh,0beh,0ffh,0c4h,0cdh,02ah,008h,03dh	; 2ab9  ....~..?.....*.=
	defb 0c2h,060h,02ah,0c9h,04fh,006h,000h,0cbh,06fh,0c8h,005h,0f6h,0c0h,04fh,0c9h,0edh	; 2ac9  .`*.O...o....O..
	defb 04bh,018h,0c1h,060h,069h,078h,02fh,047h,079h,02fh,04fh,003h,029h,029h,029h,029h	; 2ad9  K..`ix/Gy/O.))))
	defb 029h,029h,0c9h,014h,02bh,024h,02bh,034h,02bh,044h,02bh,032h,032h,033h,033h,034h	; 2ae9  ))..+$+4+D+22334
	defb 034h,035h,035h,036h,036h,037h,037h,038h,039h,039h,039h,03ah,03ah,03bh,03bh,03ch	; 2af9  45566778999::..<
	defb 03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,047h,027h,027h,028h,028h,029h	; 2b09  =>?@ABCDEFG''(()
	defb 029h,02ah,02ah,02bh,02bh,02ch,02dh,02eh,02fh,030h,031h,021h,021h,021h,022h,022h	; 2b19  )**++,-./01!!!""
	defb 022h,023h,023h,024h,024h,025h,025h,026h,026h,027h,027h,01dh,01dh,01dh,01dh,01dh	; 2b29  "##$$%%&&''.....
	defb 01dh,01eh,01eh,01eh,01eh,01eh,01fh,01fh,01fh,020h,020h,01ah,01ah,01ah,01ah,01ah	; 2b39  .........  .....
	defb 01ah,01ah,01ah,01bh,01bh,01bh,01bh,01bh,01ch,01ch,01ch,0cdh,0d8h,02ah,011h,09fh	; 2b49  .............*..
	defb 0d8h,03eh,04eh,0ebh,072h,02dh,073h,02dh,0ebh,009h,03dh,020h,0f6h,03ah,021h,0c1h	; 2b59  .>N.r-s-..= .:!.
	defb 057h,01eh,000h,02ah,011h,0c1h,0a7h,0edh,052h,029h,029h,029h,029h,04ch,021h,023h	; 2b69  W..*....R))))L!#
	defb 0c1h,07eh,011h,0c9h,02bh,0cdh,070h,080h,07eh,0feh,050h,030h,008h,01ah,0b9h,030h	; 2b79  .~..+.p.~.P0...0
	defb 009h,034h,013h,018h,0f3h,0afh,032h,00fh,0c4h,0c9h,07eh,021h,09fh,0d8h,011h,09fh	; 2b89  .4....2...~!....
	defb 0c6h,0d6h,050h,028h,008h,0edh,044h,087h,04fh,006h,000h,0edh,0b8h,03ah,023h,0c1h	; 2b99  ..P(..D.O....:#.
	defb 0a7h,0c8h,001h,0feh,0c4h,01dh,02dh,0d9h,047h,0d9h,00ah,086h,012h,00ch,02ch,01ch	; 2ba9  ......-.G.....,.
	defb 00ah,08eh,012h,00dh,00dh,00dh,02dh,02dh,02dh,01dh,01dh,01dh,0d9h,010h,0eah,0c9h	; 2bb9  ......---.......
	defb 000h,010h,020h,030h,040h,050h,060h,068h,070h,078h,080h,088h,090h,096h,09ch,09eh	; 2bc9  .. 0@P`hpx......
	defb 0a0h,0a5h,0aah,0ach,0b0h,0b2h,0b4h,0b6h,0b8h,0bah,0bch,0beh,0c0h,0c2h,0c4h,0c6h	; 2bd9  ................
	defb 0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 2be9  ................
	defb 0d8h,0d8h,0d9h,0d9h,0dah,0dah,0dbh,0dbh,0dch,0dch,0deh,0deh,0dfh,0dfh,0dfh,0e0h	; 2bf9  ................
	defb 02ah,022h,0c0h,022h,001h,0d0h,0cdh,0ceh,02dh,02ah,022h,0c0h,0edh,05bh,001h,0d0h	; 2c09  *"."....-*"..[..
	defb 0a7h,0edh,052h,022h,036h,0c4h,03ah,023h,0c0h,04fh,03ah,002h,0d0h,0a9h,0fah,046h	; 2c19  ..R"6.:#.O:....F
	defb 02ch,0cdh,0ach,02ch,078h,03dh,0c8h,0cdh,0c0h,02ch,0cdh,0d5h,02ch,0cdh,0deh,02ch	; 2c29  ,..,x=...,..,..,
	defb 0cdh,0f9h,02ch,01eh,010h,00eh,020h,03eh,003h,0cdh,0afh,082h,0c9h,0cdh,009h,02dh	; 2c39  ..,... >.......-
	defb 078h,03dh,028h,015h,0cdh,0c0h,02ch,0cdh,0d5h,02ch,0cdh,01eh,02dh,0cdh,030h,02dh	; 2c49  x=(...,..,..-.0-
	defb 01eh,010h,00eh,020h,03eh,003h,0cdh,0afh,082h,0cdh,03eh,02dh,0cdh,099h,02dh,0cdh	; 2c59  ... >.....>-..-.
	defb 0c0h,02ch,0cdh,0d5h,02ch,0cdh,0aeh,02dh,0cdh,0c0h,02dh,01eh,010h,00eh,020h,03eh	; 2c69  .,..,..-..-... >
	defb 003h,0cdh,0afh,082h,0c9h,021h,000h,000h,022h,022h,0c0h,03eh,002h,032h,09eh,0c1h	; 2c79  .....!.."".>.2..
	defb 0afh,032h,09dh,0c1h,03ah,039h,0c0h,021h,0e0h,02eh,0cdh,062h,080h,011h,09fh,0c1h	; 2c89  .2..:9.!...b....
	defb 0cdh,0a3h,02ch,013h,07eh,0e6h,00fh,012h,023h,013h,07eh,01fh,01fh,01fh,01fh,0e6h	; 2c99  ..,.~...#.~.....
	defb 00fh,012h,0c9h,03ah,023h,0c0h,021h,002h,0d0h,096h,030h,002h,0edh,044h,03ch,047h	; 2ca9  ...:#.!...0..D<G
	defb 03ah,000h,0d0h,0a7h,0c8h,004h,0c9h,03ah,000h,0d0h,0a7h,03ah,09dh,0c1h,020h,002h	; 2cb9  :......:...:.. .
	defb 0c6h,002h,0e6h,003h,021h,09fh,0c1h,0cdh,06bh,080h,04eh,0c9h,079h,0e6h,006h,087h	; 2cc9  ....!...k.N.y...
	defb 087h,087h,087h,06fh,0c9h,079h,0e6h,001h,00fh,05fh,03ah,000h,0d0h,0a7h,020h,008h	; 2cd9  ...o.y..._:... .
	defb 03ah,002h,0d0h,0e6h,07fh,083h,067h,0c9h,03ah,023h,0c0h,0e6h,07fh,083h,067h,0c9h	; 2ce9  :.....g.:#....g.
	defb 03ah,000h,0d0h,0a7h,020h,005h,03ah,002h,0d0h,057h,0c9h,03ah,023h,0c0h,057h,0c9h	; 2cf9  :... .:..W.:#.W.
	defb 03ah,002h,0d0h,0e6h,07fh,047h,03ah,000h,0d0h,0a7h,020h,006h,03eh,080h,090h,03ch	; 2d09  :....G:... .>..<
	defb 047h,0c9h,004h,004h,0c9h,079h,0e6h,001h,00fh,067h,03ah,000h,0d0h,0a7h,0c0h,03ah	; 2d19  G....y...g:....:
	defb 002h,0d0h,0e6h,07fh,084h,067h,0c9h,03ah,002h,0d0h,057h,03ah,000h,0d0h,0a7h,0c8h	; 2d29  .....g.:..W:....
	defb 07ah,0e6h,080h,057h,0c9h,03ah,000h,0d0h,00eh,001h,0a7h,028h,002h,00eh,0ffh,021h	; 2d39  z..W.:.....(...!
	defb 09dh,0c1h,07eh,081h,0e6h,003h,077h,04fh,021h,09eh,0c1h,034h,05eh,0cbh,03bh,016h	; 2d49  ..~...wO!..4^...
	defb 000h,021h,0e0h,02eh,03ah,039h,0c0h,0d5h,0cdh,062h,080h,0d1h,019h,03ah,09eh,0c1h	; 2d59  .!..:9...b...:..
	defb 01fh,07eh,038h,004h,01fh,01fh,01fh,01fh,0e6h,00fh,0feh,00fh,020h,00eh,03eh,001h	; 2d69  .~8......... .>.
	defb 032h,035h,0c4h,032h,09eh,0c1h,0a7h,0edh,052h,07eh,0e6h,00fh,047h,03ah,000h,0d0h	; 2d79  25.2....R~..G:..
	defb 0a7h,079h,020h,002h,0c6h,002h,0e6h,003h,021h,09fh,0c1h,0cdh,06bh,080h,070h,0c9h	; 2d89  .y .....!...k.p.
	defb 03ah,023h,0c0h,0e6h,07fh,047h,03ah,000h,0d0h,0a7h,020h,003h,004h,004h,0c9h,03eh	; 2d99  :#...G:... ....>
	defb 080h,090h,047h,004h,0c9h,079h,0e6h,001h,00fh,067h,03ah,000h,0d0h,0a7h,0c8h,03ah	; 2da9  ..G..y...g:....:
	defb 023h,0c0h,0e6h,07fh,084h,067h,0c9h,03ah,023h,0c0h,057h,03ah,000h,0d0h,0a7h,0c0h	; 2db9  #....g.:#.W:....
	defb 07ah,0e6h,080h,057h,0c9h,02ah,012h,0c1h,011h,002h,0cch,019h,07eh,0e6h,03fh,0cbh	; 2dc9  z..W.*......~.?.
	defb 06fh,028h,002h,0f6h,0c0h,04fh,021h,043h,0c4h,0beh,028h,020h,079h,0a7h,028h,028h	; 2dd9  o(...O!C..( y.((
	defb 07eh,0a7h,020h,034h,02ah,011h,0c1h,02eh,000h,022h,047h,0c4h,02ah,022h,0c0h,022h	; 2de9  ~. 4*...."G.*"."
	defb 044h,0c4h,079h,032h,043h,0c4h,00eh	; 2df9
