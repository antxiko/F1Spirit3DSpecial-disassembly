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


resultados:		; lo que va tras una carrera, por el paso 0xC056 (tabla 0x0806): las escenas del podio, la tabla de resultados, la del campeonato, el disco A y la grabacion de la temporada
	ld a,(0c056h)		;0800   ; el paso
	call 08075h		;0803   ; -> carg2 despacha | a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pasos: 0 = empieza, 1 = el primero, 2 = el segundo, 3 = el
;   tercero, 4 = las tablas, 5 = campeon, 6 = fin sin ser campeon, 7 = pide el
;   disco A, 8 = espera el disco, 9 = graba
;   0x0806..0x081a  (20 bytes)
DATA_tabla_pasos:
	defb 01ah,008h,075h,008h,089h,008h,09ch,008h,0bch,008h,0dbh,008h,003h,009h,02ah,009h	; 0806  ..u...........*.
	defb 035h,009h,082h,009h	; 0816

; ======================================================================
; CODIGO 0x081a..0x09dd  (451 bytes)
; ======================================================================


rs_empieza:		; paso 0: la pantalla normal, la musica 11, los registros del VDP, la memoria de las escenas a 0; segun el modo: GRAND PRIX con RACE a las escenas (paso 1), con PRACTICE o en FREE RUN al disco A (paso 7), BATTLE a las tablas (paso 4)
	call 08643h		;081a   ; -> carg2 modo_normal | la pantalla normal
	ld a,00bh		;081d   ; lee_extra 11
	call 0897dh		;081f   ; -> carg2 lee_extra
	call regs_sprites		;0822   ; R#5 = 0xEF, R#6 = 0x0F, R#11 = 0
	call borra_ca00		;0825   ; 0xCA00-0xCBFF a 0
	call borra_1		;0828   ; la pagina 1 a 0
	call sprites_vram		;082b   ; los sprites a la VRAM
	ld a,(0c061h)		;082e   ; 0xC061? (ningun listado lo pone a otra cosa que 0)
	and a			;0831
	jr z,L_083E		;0832
	ld a,(0c008h)		;0834   ; un disparo mantenido...
	and 030h		;0837
	jp z,rs_sig		;0839   ; ...no: las escenas
	jr a_disco_a		;083c   ; ...si: al disco A
L_083E:
	ld a,(0c047h)		;083e   ; el modo
	and a			;0841
	jp z,rs_gp		;0842   ; GRAND PRIX
	cp 001h		;0845   ; FREE RUN A...
	jr z,a_disco_a		;0847
	cp 002h		;0849   ; ...o B: al disco A
	jr z,a_disco_a		;084b
	ld a,003h		;084d   ; BATTLE: las tablas...
	ld (0c056h),a		;084f
	jp a_tablas		;0852   ; ...sin las escenas
rs_gp:		; en el GRAND PRIX, con RACE a las escenas; con PRACTICE al disco A
	ld a,(0c04eh)		;0855   ; RACE?
	and a			;0858
	jp z,a_disco_a		;0859   ; no: al disco A
	jp rs_sig		;085c   ; si: al paso 1
a_disco_a:		; al paso 7 (pide el disco A)
	ld a,007h		;085f   ; el paso 7
	ld (0c056h),a		;0861
	jp rs_cero		;0864
borra_ca00:		; 0xCA00-0xCBFF a 0
	ld hl,0ca00h		;0867   ; desde 0xCA00...
	ld de,0ca01h		;086a
	ld bc,001ffh		;086d   ; ...512 bytes...
	xor a			;0870   ; ...a 0
	ld (hl),a			;0871
	ldir		;0872
	ret			;0874
rs_primero:		; paso 1: con el puesto 1 (0xC103) la escena del ganador; si no, al paso siguiente
	ld a,(0c061h)		;0875   ; 0xC061?
	and a			;0878
	jr nz,L_0883		;0879
	ld a,(0c103h)		;087b   ; el puesto...
	cp 001h		;087e   ; ...el 1?
	jp nz,rs_sig		;0880   ; no: al siguiente
L_0883:
	call escena_1		;0883   ; la escena
	jp si_acabo		;0886   ; acabada?
rs_segundo:		; paso 2: con el puesto 2 su escena
	ld a,(0c061h)		;0889   ; 0xC061?
	and a			;088c
	jr nz,L_0897		;088d
	ld a,(0c103h)		;088f   ; el puesto...
	cp 002h		;0892   ; ...el 2?
	jp nz,rs_sig		;0894   ; no: al siguiente
L_0897:
	call escena_2		;0897   ; la escena
	jr si_acabo		;089a
rs_tercero:		; paso 3: con el puesto 3 su escena; luego a las tablas
	ld a,(0c061h)		;089c   ; 0xC061?
	and a			;089f
	jr nz,L_08A9		;08a0
	ld a,(0c103h)		;08a2   ; el puesto...
	cp 003h		;08a5   ; ...el 3?
	jr nz,a_tablas		;08a7   ; no: a las tablas
L_08A9:
	call escena_3		;08a9   ; la escena
	ld a,(0ca00h)		;08ac   ; acabada?
	and a			;08af
	ret z			;08b0
a_tablas:		; las tablas desde su paso 0 (0xC027) y en marcha (0xC028 = 1)
	xor a			;08b1
	ld (0c027h),a		;08b2   ; su paso 0
	ld a,001h		;08b5
	ld (0c028h),a		;08b7   ; en marcha
	jr rs_sig		;08ba
rs_tablas:		; paso 4: la tabla de resultados (y en el GRAND PRIX la del campeonato) hasta que acabe (0xC028 = 0); luego la musica 4 y, en el GRAND PRIX, al paso 5; en BATTLE acaba
	call sprites_vram		;08bc   ; los sprites a la VRAM
	call tablas		;08bf   ; las tablas
	ld a,(0c028h)		;08c2   ; acabaron?
	and a			;08c5
	ret nz			;08c6
	ld a,004h		;08c7   ; lee_extra 4
	call 0897dh		;08c9   ; -> carg2 lee_extra
	ld a,(0c061h)		;08cc   ; 0xC061?
	and a			;08cf
	jr nz,rs_sig		;08d0
	ld a,(0c047h)		;08d2   ; el modo
	and a			;08d5
	jr z,rs_sig		;08d6   ; GRAND PRIX: al paso 5
	jp rs_acaba		;08d8   ; BATTLE: acaba
rs_campeon:		; paso 5: acabada la temporada (circuito 15) con el jugador primero de la clasificacion (0xC140 = 0), la escena del campeon
	ld a,(0c061h)		;08db   ; 0xC061?
	and a			;08de
	jr nz,rc_todo		;08df
	ld a,(0c039h)		;08e1   ; la ultima carrera?
	cp 00fh		;08e4
	jr nz,rs_sig		;08e6   ; no: al siguiente
	ld a,(0c140h)		;08e8   ; el primero de la clasificacion...
	and a			;08eb   ; ...no es el jugador?
	jr nz,rs_sig		;08ec
	call escena_campeon		;08ee   ; la escena
	jr si_acabo		;08f1
rc_todo:		; con 0xC061: la escena del campeon, la fuente y la pantalla normal
	call escena_campeon		;08f3   ; la escena
	ld a,(0ca00h)		;08f6   ; acabada?
	and a			;08f9
	ret z			;08fa
	call 08e58h		;08fb   ; -> carg2 fuente_15 | la fuente
	call pantalla_normal		;08fe   ; la pantalla normal
	jr rs_sig		;0901
rs_fin:		; paso 6: acabada la temporada sin ser el primero, la otra escena
	ld a,(0c061h)		;0903   ; 0xC061?
	and a			;0906
	jr nz,L_0916		;0907
	ld a,(0c039h)		;0909   ; la ultima carrera?
	cp 00fh		;090c
	jr nz,rs_sig		;090e
	ld a,(0c140h)		;0910   ; el primero de la clasificacion...
	and a			;0913   ; ...es el jugador?
	jr z,rs_sig		;0914
L_0916:
	call escena_fin		;0916   ; la escena
si_acabo:		; si la escena acabo (0xCA00), al paso siguiente
	ld a,(0ca00h)		;0919   ; acabo?
	and a			;091c
	ret z			;091d
rs_sig:		; 0xC056 + 1
	ld hl,0c056h		;091e   ; el paso...
	inc (hl)			;0921   ; ...siguiente
rs_cero:		; 0xCA00 = 0xCA01 = 0: la escena desde el principio
	xor a			;0922
	ld (0ca01h),a		;0923   ; su paso...
	ld (0ca00h),a		;0926   ; ...y sin acabar
	ret			;0929
rs_pide:		; paso 7: la pantalla normal, la fuente y PLEASE SET DISK A
	call sprites_vram		;092a   ; los sprites a la VRAM
	call pantalla_normal		;092d   ; la pantalla normal
	call pide_disco_a		;0930   ; la fuente y el texto
	jr rs_sig		;0933
rs_espera_disco:		; paso 8: con un disparo mira que este el disco A (0xC08F = '1'); si no, el texto otra vez; si esta: en el GRAND PRIX con RACE la carrera siguiente y a grabar, o tras la ultima, el fin de la temporada
	call sprites_vram		;0935   ; los sprites a la VRAM
	ld a,(0c007h)		;0938   ; un disparo?
	and 030h		;093b
	ret z			;093d
	call 08116h		;093e   ; -> carg2 apaga_pantalla | pantalla negra
	ld a,031h		;0941   ; el disco 1...
	ld (0c08fh),a		;0943
	call 08f8bh		;0946   ; -> carg2 que_disco | ...es el puesto?
	ld a,(0c08eh)		;0949   ; no?
	and a			;094c
	jr z,rs_disco_a		;094d
	call limpia		;094f   ; no: pantalla limpia...
	ld hl,00a44h		;0952   ; ...y el texto otra vez
	jp 08476h		;0955   ; -> carg2 escribe
rs_disco_a:		; la musica 1; en el GRAND PRIX con RACE, el circuito siguiente y al paso 9 (graba); tras el 15, sin partida y la temporada borrada
	ld a,001h		;0958   ; la musica 1
	call 09003h		;095a   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,(0c047h)		;095d   ; el modo
	and a			;0960
	jr nz,rs_acaba		;0961   ; no es el GRAND PRIX: acaba
	ld a,(0c04eh)		;0963   ; RACE?
	and a			;0966
	jr z,rs_acaba		;0967   ; no: acaba
	ld a,(0c039h)		;0969   ; la ultima?
	cp 00fh		;096c
	jr z,fin_temporada		;096e
	ld hl,0c039h		;0970   ; el circuito...
	inc (hl)			;0973   ; ...siguiente, y a grabar
	jr rs_sig		;0974
fin_temporada:		; sin partida (0xC058 = 0) y la partida grabada borrada
	xor a			;0976
	ld (0c058h),a		;0977   ; sin partida
	call borra_temporada		;097a   ; la borra del disco
rs_acaba:		; 0xC057 = 0: los resultados acabaron
	xor a			;097d
	ld (0c057h),a		;097e   ; acabaron
	ret			;0981
rs_graba:		; paso 9: graba la temporada en el sector 1088; con el disco protegido (0xC08E = 2) WRITE PROTECTED y otra vez al paso 8
	call sprites_vram		;0982   ; los sprites a la VRAM
	call graba		;0985   ; graba
	ld a,(0ca00h)		;0988   ; acabo?
	and a			;098b
	ret z			;098c
	ld a,(0c08eh)		;098d   ; el disco...
	cp 002h		;0990   ; ...protegido?
	jp z,protegido		;0992
	jr rs_acaba		;0995   ; no: acaba
pantalla_normal:		; sin la interrupcion de linea (R#0 sin el bit 4), R#2 = 0x1F, R#25 = 2, sin desplazamiento y el gestor cuadro_normal (0xC016)
	ld de,(0c02eh)		;0997   ; los puertos del VDP...
	inc d			;099b   ; ...+ 1
	inc e			;099c
	ld c,d			;099d
	di			;099e   ; sin interrupciones
	ld a,(0f3dfh)		;099f   ; R#0...
	res 4,a		;09a2   ; ...sin la interrupcion de linea
	out (c),a		;09a4
	ld (0f3dfh),a		;09a6   ; tambien en la copia
	ld a,080h		;09a9
	out (c),a		;09ab
	ld a,01fh		;09ad   ; R#2 = 0x1F
	out (c),a		;09af
	ld a,082h		;09b1
	out (c),a		;09b3
	ld a,002h		;09b5   ; R#25 = 2
	out (c),a		;09b7
	ld a,099h		;09b9
	out (c),a		;09bb
	call 087d2h		;09bd   ; -> carg2 scroll_a_0 | R#26 = R#27 = 0
	ld hl,00000h		;09c0   ; sin desplazamiento
	ld (0c022h),hl		;09c3
	ld hl,0867bh		;09c6   ; el gestor de cada cuadro
	ld (0c016h),hl		;09c9
	ei			;09cc   ; con interrupciones
	ret			;09cd
protegido:		; WRITE PROTECTED, PLEASE CORRECT DISK y al paso 8
	call limpia		;09ce   ; pantalla limpia
	ld hl,009ddh		;09d1   ; el texto
	call 08476h		;09d4   ; -> carg2 escribe
	ld hl,0c056h		;09d7   ; al paso 8
	ld (hl),008h		;09da
	ret			;09dc

; ----------------------------------------------------------------------
; DATOS texto_protegido: (32, 64) "WRITE PROTECTED", (32, 80) "PLEASE CORRECT
;   DISK", (48, 96) "AND PUSH SPACE KEY"
;   0x09dd..0x0a1a  (61 bytes)
DATA_texto_protegido:
	defb 020h,040h,057h,052h,049h,054h,045h,000h,050h,052h,04fh,054h,045h,043h,054h,045h	; 09dd   @WRITE.PROTECTE
	defb 044h,0feh,020h,050h,050h,04ch,045h,041h,053h,045h,000h,043h,04fh,052h,052h,045h	; 09ed  D. PPLEASE.CORRE
	defb 043h,054h,000h,044h,049h,053h,04bh,0feh,030h,060h,041h,04eh,044h,000h,050h,055h	; 09fd  CT.DISK.0`AND.PU
	defb 053h,048h,000h,053h,050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 0a0d  SH.SPACE.KEY.

; ======================================================================
; CODIGO 0x0a1a..0x0a44  (42 bytes)
; ======================================================================


pide_disco_a:		; la fuente otra vez, la paleta, los sprites fuera, sin desplazamiento, la musica 1 y "PLEASE SET DISK A AND PUSH SPACE KEY"
	ld hl,000d4h		;0a1a   ; desde (0, 0xD4)...
	ld bc,0002ch		;0a1d   ; ...256 x 0x2C...
	xor a			;0a20   ; ...a 0...
	ld d,001h		;0a21   ; ...en la pagina 1
	call 08273h		;0a23   ; -> carg2 rellena
	call 08e58h		;0a26   ; -> carg2 fuente_15 | la fuente
	call paleta_texto		;0a29   ; la paleta
	call sprites_fuera		;0a2c   ; los sprites fuera
	ld hl,00000h		;0a2f   ; sin desplazamiento
	ld (0c022h),hl		;0a32
	ld a,001h		;0a35   ; la musica 1
	call 09003h		;0a37   ; -> son2fm entrada_pide o son2 entrada_pide
	call limpia		;0a3a   ; pantalla limpia
	ld hl,00a44h		;0a3d   ; el texto
	call 08476h		;0a40   ; -> carg2 escribe
	ret			;0a43

; ----------------------------------------------------------------------
; DATOS texto_disco_a: (32, 64) "PLEASE SET DISK A" y (48, 80) "AND PUSH SPACE
;   KEY"
;   0x0a44..0x0a6d  (41 bytes)
DATA_texto_disco_a:
	defb 020h,040h,050h,04ch,045h,041h,053h,045h,000h,053h,045h,054h,000h,044h,049h,053h	; 0a44   @PLEASE.SET.DIS
	defb 04bh,000h,041h,0feh,030h,050h,041h,04eh,044h,000h,050h,055h,053h,048h,000h,053h	; 0a54  K.A.0PAND.PUSH.S
	defb 050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 0a64  PACE.KEY.

; ======================================================================
; CODIGO 0x0a6d..0x0a74  (7 bytes)
; ======================================================================


paleta_texto:		; los colores del texto (0x0A74)
	ld hl,00a74h		;0a6d   ; la lista
	call 0818dh		;0a70   ; -> carg2 paleta_lista
	ret			;0a73

; ----------------------------------------------------------------------
; DATOS colores_texto: dos colores (color, rojo-azul, verde) y 0xFF
;   0x0a74..0x0a7b  (7 bytes)
DATA_colores_texto:
	defb 000h,003h,001h,00fh,077h,007h,0ffh	; 0a74

; ======================================================================
; CODIGO 0x0a7b..0x0aa0  (37 bytes)
; ======================================================================


sprites_fuera:		; los 32 sprites de la copia fuera de la vista
	ld hl,0c780h		;0a7b   ; la copia
	ld b,020h		;0a7e   ; 32
sprites_fuera_b:		; B sprites desde HL fuera de la vista
	ld (hl),0e0h		;0a80   ; y 0xE0
	inc hl			;0a82   ; cuatro bytes...
	inc hl			;0a83
	inc hl			;0a84
	inc hl			;0a85
	djnz sprites_fuera_b		;0a86   ; ...cada uno
	ret			;0a88
dibujos_campeon:		; los dibujos de la escena del campeon: LOADING en la pagina 3 a la vista, los cuatro de 256 x 128 de 0x0AA0 y la pagina 3 a 0
	call loading3		;0a89   ; LOADING en la pagina 3, a la vista
	call 08109h		;0a8c   ; -> carg2 enciende_pantalla | pantalla
	call 0812bh		;0a8f   ; -> carg2 apaga_sprites | sin sprites
	ld hl,00aa0h		;0a92   ; los dibujos
	call grandes		;0a95
	call 08116h		;0a98   ; -> carg2 apaga_pantalla | pantalla negra
	ld a,003h		;0a9b   ; la pagina 3...
	jp borra_pagina		;0a9d   ; ...a 0

; ----------------------------------------------------------------------
; DATOS lista_campeon: cuatro dibujos de 256 x 128 (sector, y, x, pagina; 0xFE
;   otro, 0xFF fin): sectores 1280 y 1312 en la pagina 0, 1344 y 1376 en la 1
;   0x0aa0..0x0ab8  (24 bytes)
DATA_lista_campeon:
	defb 000h,005h,000h,000h,000h,0feh,020h,005h,080h,000h,000h,0feh,040h,005h,000h,000h	; 0aa0  ...... .....@...
	defb 001h,0feh,060h,005h,080h,000h,001h,0ffh	; 0ab0  ..`.....

; ======================================================================
; CODIGO 0x0ab8..0x0acd  (21 bytes)
; ======================================================================


dibujos_fin:		; los de la otra escena del fin: la pagina 3 a 0, LOADING en ella a la vista, los dos de 0x0ACD y la pagina 0 a la vista
	ld a,003h		;0ab8   ; la pagina 3...
	call borra_pagina		;0aba   ; ...a 0
	call loading3		;0abd   ; LOADING en la pagina 3, a la vista
	ld hl,00acdh		;0ac0   ; los dibujos
	call grandes		;0ac3
	call 08116h		;0ac6   ; -> carg2 apaga_pantalla | pantalla negra
	xor a			;0ac9   ; la pagina 0...
	jp pagina_vista		;0aca   ; ...a la vista

; ----------------------------------------------------------------------
; DATOS lista_fin: dos dibujos de 256 x 128 (sector, y, x, pagina): el sector
;   1408 en la pagina 1 y el 816 en la 2
;   0x0acd..0x0ad9  (12 bytes)
DATA_lista_fin:
	defb 080h,005h,000h,000h,001h,0feh,030h,003h,000h,000h,002h,0ffh	; 0acd  ......0.....

; ======================================================================
; CODIGO 0x0ad9..0x0ae6  (13 bytes)
; ======================================================================


dibujos_1:		; los dos cuadros de la escena del primero (0x0AE6 y 0x0AEB)
	ld hl,00ae6h		;0ad9   ; el primero
	call cuadro		;0adc
	ld hl,00aebh		;0adf   ; el segundo
	call cuadro		;0ae2
	ret			;0ae5

; ----------------------------------------------------------------------
; DATOS cuadros_1: dos cuadros de 128 x 128 (sector, y, x, pagina): sectores
;   1184 y 1200, lado a lado en la pagina 2
;   0x0ae6..0x0af0  (10 bytes)
DATA_cuadros_1:
	defb 0a0h,004h,000h,000h,002h,0b0h,004h,000h,080h,002h	; 0ae6  ..........

; ======================================================================
; CODIGO 0x0af0..0x0afc  (12 bytes)
; ======================================================================


dibujos_2:		; los dos cuadros de la escena del segundo (0x0AFC y 0x0B01)
	ld hl,00afch		;0af0   ; el primero
	call cuadro		;0af3
	ld hl,00b01h		;0af6   ; el segundo
	jp cuadro		;0af9

; ----------------------------------------------------------------------
; DATOS cuadros_2: dos cuadros de 128 x 128: sectores 1216 y 1232 en la pagina
;   2
;   0x0afc..0x0b06  (10 bytes)
DATA_cuadros_2:
	defb 0c0h,004h,000h,000h,002h,0d0h,004h,000h,080h,002h	; 0afc  ..........

; ======================================================================
; CODIGO 0x0b06..0x0b12  (12 bytes)
; ======================================================================


dibujos_3:		; los dos cuadros de la escena del tercero (0x0B12 y 0x0B17)
	ld hl,00b12h		;0b06   ; el primero
	call cuadro		;0b09
	ld hl,00b17h		;0b0c   ; el segundo
	jp cuadro		;0b0f

; ----------------------------------------------------------------------
; DATOS cuadros_3: dos cuadros de 128 x 128: sectores 1248 y 1264 en la pagina
;   2
;   0x0b12..0x0b1c  (10 bytes)
DATA_cuadros_3:
	defb 0e0h,004h,000h,000h,002h,0f0h,004h,000h,080h,002h	; 0b12  ..........

; ======================================================================
; CODIGO 0x0b1c..0x0cfd  (481 bytes)
; ======================================================================


cuadro:		; lee 16 sectores desde el de HL a 0x4000 y manda un cuadro de 128 x 128
	ld e,(hl)			;0b1c   ; el sector
	inc hl			;0b1d
	ld d,(hl)			;0b1e
	inc hl			;0b1f
	push hl			;0b20   ; la entrada
	ld hl,01000h		;0b21   ; 16 sectores...
	call 0893dh		;0b24   ; -> carg2 lee_4000 | ...a 0x4000
	pop hl			;0b27
	call cuadro_128		;0b28   ; el cuadro
	ret			;0b2b
cuadro_128:		; cuatro trozos de 64 x 64 en (D, E) de la pagina de la entrada: dos arriba y dos abajo
	ld e,(hl)			;0b2c   ; y
	inc hl			;0b2d
	ld d,(hl)			;0b2e   ; x
	inc hl			;0b2f
	ld a,(hl)			;0b30   ; la pagina
	ld b,a			;0b31
	ld hl,04000h		;0b32   ; desde 0x4000
	call trozo_64		;0b35   ; arriba a la izquierda
	ld a,d			;0b38   ; x + 64
	add a,040h		;0b39
	ld d,a			;0b3b
	call trozo_64		;0b3c   ; arriba a la derecha
	ld a,d			;0b3f   ; x - 64...
	sub 040h		;0b40
	ld d,a			;0b42
	ld a,e			;0b43   ; ...y + 64
	add a,040h		;0b44
	ld e,a			;0b46
	call trozo_64		;0b47   ; abajo a la izquierda
	ld a,d			;0b4a   ; x + 64
	add a,040h		;0b4b
	ld d,a			;0b4d
	call trozo_64		;0b4e   ; abajo a la derecha
	ret			;0b51
trozo_64:		; un trozo de 64 x 64 desde HL; HL + 2 KB
	push bc			;0b52
	push de			;0b53
	push hl			;0b54
	ld a,b			;0b55   ; la pagina
	ld bc,04040h		;0b56   ; 64 x 64
	call 082f3h		;0b59   ; -> carg2 manda_bytes | lo manda
	pop hl			;0b5c
	ld a,h			;0b5d   ; HL...
	add a,008h		;0b5e   ; ...+ 2 KB
	ld h,a			;0b60
	pop de			;0b61
	pop bc			;0b62
	ret			;0b63
grandes:		; dibujos de 256 x 128 de la lista HL: cada uno, 32 sectores desde el suyo a 0x4000 y sus 8 trozos; hasta un 0xFF
	ld e,(hl)			;0b64   ; el sector
	inc hl			;0b65
	ld d,(hl)			;0b66
	inc hl			;0b67
	push hl			;0b68
	ld hl,02000h		;0b69   ; 32 sectores...
	call 0893dh		;0b6c   ; -> carg2 lee_4000 | ...a 0x4000
	pop hl			;0b6f
	push hl			;0b70
	call grande		;0b71   ; el dibujo
	pop hl			;0b74
	inc hl			;0b75   ; la entrada siguiente
	inc hl			;0b76
	inc hl			;0b77
	ld a,(hl)			;0b78   ; 0xFF?
	inc hl			;0b79
	inc a			;0b7a
	jr nz,grandes		;0b7b
	ret			;0b7d
grande:		; 8 trozos de 64 x 64 en (D, E) de la pagina de la entrada: cuatro a lo ancho y otra fila debajo
	ld e,(hl)			;0b7e   ; y
	inc hl			;0b7f
	ld d,(hl)			;0b80   ; x
	inc hl			;0b81
	ld a,(hl)			;0b82   ; la pagina
	ld hl,04000h		;0b83   ; desde 0x4000
	ld b,008h		;0b86   ; 8 trozos
L_0B88:
	push bc			;0b88
	push af			;0b89
	push hl			;0b8a
	push de			;0b8b
	ld bc,04040h		;0b8c   ; de 64 x 64
	call 082f3h		;0b8f   ; -> carg2 manda_bytes | lo manda
	pop de			;0b92
	ld a,d			;0b93   ; x + 64...
	add a,040h		;0b94
	ld d,a			;0b96
	jr nc,L_0B9D		;0b97   ; ...si da la vuelta...
	ld a,e			;0b99   ; ...y + 64
	add a,040h		;0b9a
	ld e,a			;0b9c
L_0B9D:
	pop hl			;0b9d
	ld a,h			;0b9e   ; HL...
	add a,008h		;0b9f   ; ...+ 2 KB
	ld h,a			;0ba1
	pop af			;0ba2
	pop bc			;0ba3
	djnz L_0B88		;0ba4
	ret			;0ba6
gestor_bandas:		; la interrupcion de linea (R#0 con el bit 4) en la linea 0xCA28 (R#19), R#2 = 0x3F, R#25 = 7 y el gestor 0x0CA4
	di			;0ba7   ; sin interrupciones
	ld a,(0c02eh)		;0ba8   ; el puerto del VDP...
	ld c,a			;0bab
	inc c			;0bac   ; ...+ 1
	ld a,(0f3dfh)		;0bad   ; R#0...
	set 4,a		;0bb0   ; ...con la interrupcion de linea
	out (c),a		;0bb2
	ld (0f3dfh),a		;0bb4   ; tambien en la copia
	ld a,080h		;0bb7
	out (c),a		;0bb9
	ld a,03fh		;0bbb   ; R#2 = 0x3F
	out (c),a		;0bbd
	ld a,082h		;0bbf
	out (c),a		;0bc1
	ld a,007h		;0bc3   ; R#25 = 7
	out (c),a		;0bc5
	ld a,099h		;0bc7
	out (c),a		;0bc9
	ld a,(0ca28h)		;0bcb   ; R#19...
	out (c),a		;0bce   ; ...= 0xCA28
	ld a,093h		;0bd0
	out (c),a		;0bd2
	ld hl,cuadro_bandas		;0bd4   ; el gestor...
	ld (0c016h),hl		;0bd7   ; ...de cada cuadro
	ei			;0bda   ; con interrupciones
	xor a			;0bdb   ; la primera banda
	ld (0ca20h),a		;0bdc
	ret			;0bdf
gestor_bandas2:		; lo mismo con R#2 = 0x7F (la pagina 3) y el gestor 0x0C19
	di			;0be0   ; sin interrupciones
	ld a,(0c02eh)		;0be1   ; el puerto del VDP...
	ld c,a			;0be4
	inc c			;0be5   ; ...+ 1
	ld a,(0f3dfh)		;0be6   ; R#0...
	set 4,a		;0be9   ; ...con la interrupcion de linea
	out (c),a		;0beb
	ld (0f3dfh),a		;0bed   ; tambien en la copia
	ld a,080h		;0bf0
	out (c),a		;0bf2
	ld a,07fh		;0bf4   ; R#2 = 0x7F
	out (c),a		;0bf6
	ld a,082h		;0bf8
	out (c),a		;0bfa
	ld a,007h		;0bfc   ; R#25 = 7
	out (c),a		;0bfe
	ld a,099h		;0c00
	out (c),a		;0c02
	ld a,(0ca28h)		;0c04   ; R#19...
	out (c),a		;0c07   ; ...= 0xCA28
	ld a,093h		;0c09
	out (c),a		;0c0b
	ld hl,cuadro_bandas2		;0c0d   ; el gestor...
	ld (0c016h),hl		;0c10   ; ...de cada cuadro
	ei			;0c13   ; con interrupciones
	xor a			;0c14   ; la primera banda
	ld (0ca20h),a		;0c15
	ret			;0c18
cuadro_bandas2:		; el gestor de 0x0BE0: en la interrupcion de cuadro, la banda de arriba (0xCA25), el desplazamiento vertical (0xCA27) y la linea siguiente (0xCA28), y lo de cada cuadro; en las de linea, las bandas de abajo
	di			;0c19   ; sin interrupciones
	call 08007h		;0c1a   ; -> carg2 lee_s0 | el estado 0 del VDP
	and a			;0c1d   ; de cuadro?
	jp p,cb_linea		;0c1e   ; no: de linea
cb_cuadro:		; la interrupcion de cuadro: la banda de arriba, R#23 = 0xCA27, R#19 = 0xCA28, la primera banda otra vez y lo de cada cuadro
	ld a,(0c02fh)		;0c21   ; el puerto del VDP...
	ld c,a			;0c24
	inc c			;0c25   ; ...+ 1
	call banda_25		;0c26   ; la banda de arriba
	ld a,(0ca27h)		;0c29   ; R#23...
	out (c),a		;0c2c   ; ...= 0xCA27
	ld a,097h		;0c2e
	out (c),a		;0c30
	ld a,(0ca28h)		;0c32   ; R#19...
	out (c),a		;0c35   ; ...= 0xCA28
	ld a,093h		;0c37
	out (c),a		;0c39
	xor a			;0c3b   ; la primera banda
	ld (0ca20h),a		;0c3c
	jp 0870dh		;0c3f   ; -> carg2 cada_cuadro | lo de cada cuadro
banda_25:		; el desplazamiento horizontal de 0xCA25
	ld hl,(0ca25h)		;0c42   ; 0xCA25
	jr pon_banda		;0c45
banda_23:		; el de 0xCA23
	ld hl,(0ca23h)		;0c47   ; 0xCA23
	jr pon_banda		;0c4a
banda_2A:		; el de 0xCA2A
	ld hl,(0ca2ah)		;0c4c   ; 0xCA2A
	jr pon_banda		;0c4f
banda_21:		; el de 0xCA21
	ld hl,(0ca21h)		;0c51   ; 0xCA21
pon_banda:		; R#26 y R#27 (el desplazamiento horizontal del V9958) a partir de la palabra HL
	ld a,h			;0c54   ; la alta...
	rra			;0c55   ; ...entre 4...
	rra			;0c56
	and 03fh		;0c57   ; ...de 0 a 63...
	neg		;0c59   ; ...en negativo
	add hl,hl			;0c5b   ; x 2
	ld l,a			;0c5c   ; R#26...
	ld a,h			;0c5d   ; ...y R#27...
	and 007h		;0c5e   ; ...de 0 a 7
	ld h,a			;0c60
	out (c),l		;0c61   ; R#26
	ld a,09ah		;0c63
	out (c),a		;0c65
	nop			;0c67
	out (c),h		;0c68   ; R#27
	inc a			;0c6a
	out (c),a		;0c6b
	ret			;0c6d
cb_linea:		; una interrupcion de linea: la primera vez, la banda de 0xCA23 y R#19 = 0xCA29 (la siguiente); la segunda, la banda de 0xCA21
	ld de,(0c02eh)		;0c6e   ; los puertos del VDP...
	inc d			;0c72   ; ...+ 1
	inc e			;0c73
	ld a,(0ca20h)		;0c74   ; ya hubo una?
	and a			;0c77
	jr nz,cb_linea2		;0c78
	call 0887dh		;0c7a   ; -> carg2 lee_s1 | lee S#1
	call 0888ah		;0c7d   ; -> carg2 r15_2 | R#15 = 2
	call banda_23		;0c80   ; la banda del medio
	ld a,(0ca29h)		;0c83   ; R#19...
	out (c),a		;0c86   ; ...= 0xCA29
	ld a,093h		;0c88
	out (c),a		;0c8a
	call 08894h		;0c8c   ; -> carg2 r15_0 | R#15 = 0
	ei			;0c8f   ; con interrupciones
	ld a,001h		;0c90   ; la segunda
	ld (0ca20h),a		;0c92
	ret			;0c95
cb_linea2:		; la segunda: la banda de 0xCA21
	call 0887dh		;0c96   ; -> carg2 lee_s1 | lee S#1
	call 0888ah		;0c99   ; -> carg2 r15_2 | R#15 = 2
	call banda_21		;0c9c   ; la banda de abajo
	call 08894h		;0c9f   ; -> carg2 r15_0 | R#15 = 0
	ei			;0ca2   ; con interrupciones
	ret			;0ca3
cuadro_bandas:		; el gestor de 0x0BA7: como cuadro_bandas2, pero en la segunda de linea pone la banda de 0xCA2A, espera 6 lineas y pone la de 0xCA21
	di			;0ca4   ; sin interrupciones
	call 08007h		;0ca5   ; -> carg2 lee_s0 | el estado 0 del VDP
	and a			;0ca8   ; de cuadro?
	jp p,cbl_linea		;0ca9
	jp cb_cuadro		;0cac   ; si: como el otro
cbl_linea:		; una interrupcion de linea
	ld de,(0c02eh)		;0caf   ; los puertos del VDP...
	inc d			;0cb3   ; ...+ 1
	inc e			;0cb4
	ld a,(0ca20h)		;0cb5   ; ya hubo una?
	and a			;0cb8
	jr nz,cbl_linea2		;0cb9
	call 0887dh		;0cbb   ; -> carg2 lee_s1 | lee S#1
	call 0888ah		;0cbe   ; -> carg2 r15_2 | R#15 = 2
	call banda_23		;0cc1   ; la banda del medio
	ld a,(0ca29h)		;0cc4   ; R#19...
	out (c),a		;0cc7   ; ...= 0xCA29
	ld a,093h		;0cc9
	out (c),a		;0ccb
	call 08894h		;0ccd   ; -> carg2 r15_0 | R#15 = 0
	ei			;0cd0   ; con interrupciones
	ld a,001h		;0cd1   ; la segunda
	ld (0ca20h),a		;0cd3
	ret			;0cd6
cbl_linea2:		; la segunda: la banda de 0xCA2A, 6 lineas y la de 0xCA21
	call 0887dh		;0cd7   ; -> carg2 lee_s1 | lee S#1
	call 0888ah		;0cda   ; -> carg2 r15_2 | R#15 = 2
	call banda_2A		;0cdd   ; la banda de 0xCA2A
	ld c,e			;0ce0   ; el puerto de estado
	call espera_lineas		;0ce1   ; 6 lineas
	call banda_21		;0ce4   ; la banda de 0xCA21
	call 08894h		;0ce7   ; -> carg2 r15_0 | R#15 = 0
	ei			;0cea   ; con interrupciones
	ret			;0ceb
espera_lineas:		; 6 lineas: el bit HR de S#2 (0x20) seis veces
	ld b,006h		;0cec   ; 6
L_0CEE:
	in a,(c)		;0cee   ; S#2
	and 020h		;0cf0   ; HR?
	jr z,L_0CEE		;0cf2
	djnz L_0CEE		;0cf4   ; otra
	ret			;0cf6
escena_1:		; la escena del ganador por su paso (0xCA01, tabla 0x0CFD)
	ld a,(0ca01h)		;0cf7   ; el paso
	call 08075h		;0cfa   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_esc1: 0 = pinta, 1 = interrupcion, 2 = la musica 13, 3 = espera,
;   4 = entra, 5 = anima, 6 = acaba
;   0x0cfd..0x0d0b  (14 bytes)
DATA_tabla_esc1:
	defb 00bh,00dh,019h,00dh,01eh,00dh,025h,00dh,03eh,00dh,04ch,00dh,067h,00dh	; 0cfd  ......%.>.L.g.

; ======================================================================
; CODIGO 0x0d0b..0x0d7f  (116 bytes)
; ======================================================================


e1_pinta:		; pantalla negra, todo limpio, los dibujos y las bandas en su sitio
	call 08116h		;0d0b   ; -> carg2 apaga_pantalla | pantalla negra
	call todo_limpio		;0d0e   ; todo limpio
	call pinta_1		;0d11   ; los dibujos
	call bandas_sitio		;0d14   ; las bandas
	jr esc_sig		;0d17
e1_interrupcion:		; la interrupcion de linea con las bandas
	call gestor_bandas		;0d19   ; en marcha
	jr esc_sig		;0d1c
e1_musica:		; la musica 13
	ld a,00dh		;0d1e   ; la musica 13
	call 09003h		;0d20   ; -> son2fm entrada_pide o son2 entrada_pide
	jr esc_sig		;0d23
e1_espera:		; la cuenta 0xCA04; al acabar, pantalla y otros 1560 cuadros de cuenta
	ld hl,(0ca04h)		;0d25   ; la cuenta...
	dec hl			;0d28   ; ...menos 1
	ld (0ca04h),hl		;0d29
	ld a,h			;0d2c
	or l			;0d2d
	ret nz			;0d2e
	call 08109h		;0d2f   ; -> carg2 enciende_pantalla | pantalla
	xor a			;0d32   ; sin llegar
	ld (0ca18h),a		;0d33
	ld hl,00618h		;0d36   ; 1560 cuadros
	ld (0ca04h),hl		;0d39
	jr esc_sig		;0d3c
e1_entra:		; las bandas se mueven (4 puntos por cuadro) hasta que la de 0xCA26 llegue a 0x80
	call bandas_entran		;0d3e   ; se mueven
	ld a,(0ca18h)		;0d41   ; llego?
	and a			;0d44
	ret z			;0d45
	xor a			;0d46   ; a 0
	ld (0ca18h),a		;0d47
	jr esc_sig		;0d4a
e1_anima:		; la banda de 0xCA24 hasta 0x80, la animacion y la cuenta
	ld a,(0ca18h)		;0d4c   ; llego ya?
	and a			;0d4f
	call z,banda24		;0d50   ; no: se mueve
	call anima_vuelta		;0d53   ; la animacion
	jr cuenta_ca04		;0d56
cuenta_ca04:		; la cuenta 0xCA04; a 0, al paso siguiente
	ld hl,(0ca04h)		;0d58   ; la cuenta...
	dec hl			;0d5b   ; ...menos 1
	ld (0ca04h),hl		;0d5c
	ld a,h			;0d5f
	or l			;0d60
	ret nz			;0d61
esc_sig:		; 0xCA01 + 1
	ld hl,0ca01h		;0d62   ; el paso...
	inc (hl)			;0d65   ; ...siguiente
	ret			;0d66
esc_acaba:		; la musica 1, pantalla negra, las bandas a 0 y la escena acabo (0xCA00 = 1)
	ld a,001h		;0d67   ; la musica 1
	call 09003h		;0d69   ; -> son2fm entrada_pide o son2 entrada_pide
	call 08116h		;0d6c   ; -> carg2 apaga_pantalla | pantalla negra
	call bandas_cero		;0d6f   ; las bandas a 0
	ld a,001h		;0d72   ; acabo
	ld (0ca00h),a		;0d74
	jr esc_sig		;0d77
escena_2:		; la escena del segundo por su paso (0xCA01, tabla 0x0D7F)
	ld a,(0ca01h)		;0d79   ; el paso
	call 08075h		;0d7c   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_esc2: 0 = pinta, 1 = interrupcion, 2 = pantalla y musica, 3 =
;   entra, 4 = anima, 5 = acaba
;   0x0d7f..0x0d8b  (12 bytes)
DATA_tabla_esc2:
	defb 08bh,00dh,099h,00dh,09eh,00dh,0ach,00dh,0bah,00dh,067h,00dh	; 0d7f  ..........g.

; ======================================================================
; CODIGO 0x0d8b..0x0dcc  (65 bytes)
; ======================================================================


e2_pinta:		; pantalla negra, todo limpio, los dibujos y las bandas
	call 08116h		;0d8b   ; -> carg2 apaga_pantalla | pantalla negra
	call todo_limpio		;0d8e   ; todo limpio
	call pinta_2		;0d91   ; los dibujos
	call bandas_sitio		;0d94   ; las bandas
	jr $-53		;0d97
e2_interrupcion:		; la interrupcion de linea
	call gestor_bandas		;0d99   ; en marcha
	jr $-58		;0d9c
e2_musica:		; pantalla y la musica 14
	xor a			;0d9e
	ld (0ca18h),a		;0d9f   ; sin llegar
	call 08109h		;0da2   ; -> carg2 enciende_pantalla | pantalla
	ld a,00eh		;0da5   ; la musica 14
	call 09003h		;0da7   ; -> son2fm entrada_pide o son2 entrada_pide
	jr $-72		;0daa
e2_entra:		; las bandas hasta 0x80
	call bandas_entran		;0dac   ; se mueven
	ld a,(0ca18h)		;0daf   ; llego?
	and a			;0db2
	ret z			;0db3
	xor a			;0db4
	ld (0ca18h),a		;0db5
	jr $-86		;0db8
e2_anima:		; la banda de 0xCA24, la animacion y la cuenta
	ld a,(0ca18h)		;0dba   ; llego ya?
	and a			;0dbd
	call z,banda24		;0dbe   ; no: se mueve
	call anima_vuelta		;0dc1   ; la animacion
	jr $-108		;0dc4
escena_3:		; la escena del tercero por su paso (0xCA01, tabla 0x0DCC)
	ld a,(0ca01h)		;0dc6   ; el paso
	call 08075h		;0dc9   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_esc3: 0 = pinta, 1 = interrupcion, 2 = pantalla y musica, 3 =
;   entra, 4 = anima, 5 = acaba
;   0x0dcc..0x0dd8  (12 bytes)
DATA_tabla_esc3:
	defb 0d8h,00dh,0e7h,00dh,0edh,00dh,0fch,00dh,00bh,00eh,067h,00dh	; 0dcc  ..........g.

; ======================================================================
; CODIGO 0x0dd8..0x0e84  (172 bytes)
; ======================================================================


e3_pinta:		; pantalla negra, todo limpio, los dibujos y las bandas
	call 08116h		;0dd8   ; -> carg2 apaga_pantalla | pantalla negra
	call todo_limpio		;0ddb   ; todo limpio
	call pinta_3		;0dde   ; los dibujos
	call bandas_sitio		;0de1   ; las bandas
	jp esc_sig		;0de4
e3_interrupcion:		; la interrupcion de linea
	call gestor_bandas		;0de7   ; en marcha
	jp esc_sig		;0dea
e3_musica:		; pantalla y la musica 14
	call 08109h		;0ded   ; -> carg2 enciende_pantalla | pantalla
	ld a,00eh		;0df0   ; la musica 14
	call 09003h		;0df2   ; -> son2fm entrada_pide o son2 entrada_pide
	xor a			;0df5   ; sin llegar
	ld (0ca18h),a		;0df6
	jp esc_sig		;0df9
e3_entra:		; las bandas hasta 0x80
	call bandas_entran		;0dfc   ; se mueven
	ld a,(0ca18h)		;0dff   ; llego?
	and a			;0e02
	ret z			;0e03
	xor a			;0e04
	ld (0ca18h),a		;0e05
	jp esc_sig		;0e08
e3_anima:		; la banda de 0xCA24, la animacion y la cuenta
	ld a,(0ca18h)		;0e0b   ; llego ya?
	and a			;0e0e
	call z,banda24		;0e0f   ; no: se mueve
	call anima_vuelta		;0e12   ; la animacion
	jp cuenta_ca04		;0e15
bandas_sitio:		; la interrupcion en la linea 0x8B, la siguiente en la 0x9E y sin desplazamiento vertical
	ld a,08bh		;0e18   ; la linea...
	ld (0ca28h),a		;0e1a   ; ...0x8B
	ld a,09eh		;0e1d   ; la siguiente...
	ld (0ca29h),a		;0e1f   ; ...0x9E
	xor a			;0e22   ; R#23 = 0
	ld (0ca27h),a		;0e23
	ret			;0e26
pinta_1:		; los cuadros del primero, sus copias (0x1A5E), la paleta, su animacion (0x1AA7, 60 cuadros por paso) y 300 cuadros de cuenta
	call dibujos_1		;0e27   ; los cuadros
	ld ix,01a5eh		;0e2a   ; las copias
	call copias		;0e2e
	ld hl,00edbh		;0e31   ; la paleta
	call 0818dh		;0e34   ; -> carg2 paleta_lista
	ld hl,01aa7h		;0e37   ; la animacion...
	ld a,03ch		;0e3a   ; ...60 cuadros
	call anima_pon		;0e3c
	ld hl,0012ch		;0e3f   ; 300 cuadros
	ld (0ca04h),hl		;0e42
	ret			;0e45
pinta_2:		; los cuadros del segundo, sus copias (0x1A7B), la paleta, su animacion (0x1ACB) y 660 cuadros
	call dibujos_2		;0e46   ; los cuadros
	ld ix,01a7bh		;0e49   ; las copias
	call copias		;0e4d
	ld hl,00edbh		;0e50   ; la paleta
	call 0818dh		;0e53   ; -> carg2 paleta_lista
	ld hl,01acbh		;0e56   ; la animacion...
	ld a,03ch		;0e59   ; ...60 cuadros
	call anima_pon		;0e5b
	ld hl,00294h		;0e5e   ; 660 cuadros
	ld (0ca04h),hl		;0e61
	ret			;0e64
pinta_3:		; los cuadros del tercero, sus copias (0x1A91), la paleta, su animacion (0x1AEF) y 660 cuadros
	call dibujos_3		;0e65   ; los cuadros
	ld ix,01a91h		;0e68   ; las copias
	call copias		;0e6c
	ld hl,00edbh		;0e6f   ; la paleta
	call 0818dh		;0e72   ; -> carg2 paleta_lista
	ld hl,01aefh		;0e75   ; la animacion...
	ld a,03ch		;0e78   ; ...60 cuadros
	call anima_pon		;0e7a
	ld hl,00294h		;0e7d   ; 660 cuadros
	ld (0ca04h),hl		;0e80
	ret			;0e83

; ----------------------------------------------------------------------
; DATOS resto_e84: 17 bytes de codigo al que no salta nada del trazado: 0xCA24
;   - 1 y 0xCA2B - 2
;   0x0e84..0x0e95  (17 bytes)
DATA_resto_e84:
	defb 03ah,024h,0cah,0c6h,0ffh,032h,024h,0cah,03ah,02bh,0cah,0c6h,0feh,032h,02bh,0cah	; 0e84  :$...2$.:+...2+.
	defb 0c9h	; 0e94

; ======================================================================
; CODIGO 0x0e95..0x0edb  (70 bytes)
; ======================================================================


bandas_entran:		; las cuatro bandas + 4 y si la de 0xCA26 llego a 0x80
	call bandas_mas4		;0e95   ; se mueven
	call banda_llego		;0e98   ; llego?
	ret			;0e9b
bandas_mas4:		; 0xCA26, 0xCA24, 0xCA2B y 0xCA22 + 4
	ld a,(0ca26h)		;0e9c   ; la de 0xCA26...
	add a,004h		;0e9f   ; ...+ 4
	ld (0ca26h),a		;0ea1
	ld a,(0ca24h)		;0ea4   ; la de 0xCA24...
	add a,004h		;0ea7   ; ...+ 4
	ld (0ca24h),a		;0ea9
	ld a,(0ca2bh)		;0eac   ; la de 0xCA2B...
	add a,004h		;0eaf   ; ...+ 4
	ld (0ca2bh),a		;0eb1
	ld a,(0ca22h)		;0eb4   ; la de 0xCA22...
	add a,004h		;0eb7   ; ...+ 4
	ld (0ca22h),a		;0eb9
	ret			;0ebc
banda_llego:		; 0xCA18 = 1 si 0xCA26 = 0x80
	ld hl,0ca26h		;0ebd   ; la de 0xCA26
	ld a,(hl)			;0ec0
	cp 080h		;0ec1   ; 0x80?
	ret nz			;0ec3
	ld a,001h		;0ec4   ; llego
	ld (0ca18h),a		;0ec6
	ret			;0ec9
banda24:		; la de 0xCA24 + 4; 0xCA18 = 1 al llegar a 0x80
	ld a,(0ca24h)		;0eca   ; la de 0xCA24...
	add a,004h		;0ecd   ; ...+ 4
	ld (0ca24h),a		;0ecf
	cp 080h		;0ed2   ; 0x80?
	ret nz			;0ed4
	ld a,001h		;0ed5   ; llego
	ld (0ca18h),a		;0ed7
	ret			;0eda

; ----------------------------------------------------------------------
; DATOS colores_escena: los 16 colores de las escenas del podio (color,
;   rojo-azul, verde) y 0xFF
;   0x0edb..0x0f09  (46 bytes)
DATA_colores_escena:
	defb 001h,074h,006h,002h,062h,004h,003h,030h,002h,004h,007h,004h,005h,004h,000h,006h	; 0edb  .t..b..0........
	defb 056h,005h,007h,060h,000h,008h,000h,003h,009h,040h,000h,00ah,070h,003h,00bh,077h	; 0eeb  V..`.....@..p..w
	defb 007h,00ch,000h,002h,00dh,070h,006h,00eh,025h,003h,00fh,000h,000h,0ffh	; 0efb  .....p..%.....

; ======================================================================
; CODIGO 0x0f09..0x0f0f  (6 bytes)
; ======================================================================


escena_campeon:		; la escena del campeon por su paso (0xCA01, tabla 0x0F0F): 23 pasos con el titulo, bandas que entran y salen, una animacion y colores que se encienden
	ld a,(0ca01h)		;0f09   ; el paso
	call 08075h		;0f0c   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_campeon: 23 pasos (0x0F3D ... 0x1151)
;   0x0f0f..0x0f3d  (46 bytes)
DATA_tabla_campeon:
	defb 03dh,00fh,069h,00fh,06fh,00fh,085h,00fh,099h,00fh,0aeh,00fh,0cch,00fh,0e1h,00fh	; 0f0f  =.i.o...........
	defb 000h,010h,021h,010h,03ch,010h,059h,010h,078h,010h,08fh,010h,0aeh,010h,0c3h,010h	; 0f1f  ..!.<.Y.x.......
	defb 0e8h,010h,0f6h,010h,004h,011h,014h,011h,02bh,011h,03ch,011h,051h,011h	; 0f2f  ........+.<.Q.

; ======================================================================
; CODIGO 0x0f3d..0x1304  (967 bytes)
; ======================================================================


ec_pinta:		; pantalla negra, las paginas 2 y 3 a 0, los dibujos, la musica 7, las lineas 0x0B y 0x5C, las tres bandas a 0x8000 y R#23 = 100
	call 08116h		;0f3d   ; -> carg2 apaga_pantalla | pantalla negra
	call borra_23		;0f40   ; las paginas 2 y 3 a 0
	call dibujos_campeon		;0f43   ; los dibujos
	ld a,007h		;0f46   ; la musica 7
	call 09003h		;0f48   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,00bh		;0f4b   ; la linea...
	ld (0ca28h),a		;0f4d   ; ...0x0B
	ld a,05ch		;0f50   ; la siguiente...
	ld (0ca29h),a		;0f52   ; ...0x5C
	ld hl,08000h		;0f55   ; las tres bandas...
	ld (0ca25h),hl		;0f58
	ld (0ca23h),hl		;0f5b
	ld (0ca21h),hl		;0f5e   ; ...a 0x8000
	ld a,064h		;0f61   ; R#23...
	ld (0ca27h),a		;0f63   ; ...= 100
	jp ec_sig		;0f66
ec_interrupcion:		; la interrupcion con R#2 = 0x7F
	call gestor_bandas2		;0f69   ; en marcha
	jp ec_sig		;0f6c
ec_titulo:		; las copias 0x18D3, la paleta 0x1594, pantalla y la animacion 0x1911
	call copias_titulo		;0f6f   ; las copias
	call paleta_campeon		;0f72   ; la paleta
	call 08109h		;0f75   ; -> carg2 enciende_pantalla | pantalla
	call 0812bh		;0f78   ; -> carg2 apaga_sprites | sin sprites
	call anima_1		;0f7b   ; la animacion
	xor a			;0f7e   ; sin llegar
	ld (0ca18h),a		;0f7f
	jp ec_sig		;0f82
ec_sale:		; las bandas - 8 y la animacion; al llegar, 480 cuadros
	call bandas_a_80		;0f85   ; las bandas - 8
	call anima_vuelta		;0f88   ; la animacion
	ld a,(0ca18h)		;0f8b   ; llego?
	and a			;0f8e
	ret z			;0f8f
	ld hl,001e0h		;0f90   ; 480 cuadros
	ld (0ca02h),hl		;0f93
	jp ec_sig		;0f96
ec_espera:		; la animacion y la cuenta; a 0, 50 cuadros
	call anima_vuelta		;0f99   ; la animacion
	ld hl,(0ca02h)		;0f9c   ; la cuenta...
	dec hl			;0f9f   ; ...menos 1
	ld (0ca02h),hl		;0fa0
	ld a,h			;0fa3
	or l			;0fa4
	ret nz			;0fa5
	ld hl,0ca02h		;0fa6   ; 50...
	ld (hl),032h		;0fa9   ; ...cuadros
	jp ec_sig		;0fab
ec_sube:		; R#23 - 2 cada cuadro y la animacion; a los 50 cuadros, la banda 0xCA23 a 0x8000 y 600 de cuenta
	call sube2		;0fae   ; R#23 - 2
	call anima_vuelta		;0fb1   ; la animacion
	ld hl,0ca02h		;0fb4   ; la cuenta
	dec (hl)			;0fb7
	ret nz			;0fb8
	ld hl,08000h		;0fb9   ; la banda...
	ld (0ca23h),hl		;0fbc   ; ...a 0x8000
	ld hl,00258h		;0fbf   ; 0x258, pero se cuenta con dec (hl): solo el byte bajo, 88 cuadros
	ld (0ca02h),hl		;0fc2
	xor a			;0fc5   ; 0xCA1D = 0
	ld (0ca1dh),a		;0fc6
	jp ec_sig		;0fc9
ec_crece:		; la animacion y la tira que crece (0x1185) durante 88 cuadros (el byte bajo de 0xCA02)
	call anima_vuelta		;0fcc   ; la animacion
	call tira_crece		;0fcf   ; la tira
	ld hl,0ca02h		;0fd2   ; la cuenta
	dec (hl)			;0fd5
	ret nz			;0fd6
	xor a			;0fd7   ; a 0
	ld (0ca18h),a		;0fd8
	ld (0ca1dh),a		;0fdb
	jp ec_sig		;0fde
ec_baja:		; la banda 0xCA24 - 8, la animacion, otra tira (0x116E) y el parpadeo; al llegar, 750 cuadros y la linea 0x2C
	call banda24_menos8		;0fe1   ; la banda - 8
	call anima_vuelta		;0fe4   ; la animacion
	call tira_baja		;0fe7   ; la tira
	call parpadeo		;0fea   ; el parpadeo
	ld a,(0ca18h)		;0fed   ; llego?
	and a			;0ff0
	ret z			;0ff1
	ld hl,002eeh		;0ff2   ; 750 cuadros
	ld (0ca02h),hl		;0ff5
	ld a,02ch		;0ff8   ; la linea...
	ld (0ca29h),a		;0ffa   ; ...0x2C
	jp ec_sig		;0ffd
ec_mueve:		; la banda + 4, el parpadeo, la animacion y la cuenta; a 0, 48 y la banda 0xCA25 a 0
	call banda24_mas4		;1000   ; la banda + 4
	call anima_vuelta		;1003   ; la animacion
	call parpadeo		;1006   ; el parpadeo
	ld hl,(0ca02h)		;1009   ; la cuenta...
	dec hl			;100c   ; ...menos 1
	ld (0ca02h),hl		;100d
	ld a,l			;1010
	or h			;1011
	ret nz			;1012
	ld hl,0ca02h		;1013   ; 48...
	ld (hl),030h		;1016   ; ...cuadros
	ld hl,00000h		;1018   ; la banda 0xCA25...
	ld (0ca25h),hl		;101b   ; ...a 0
	jp ec_sig		;101e
ec_tira:		; R#23 - 2, la banda + 4, el parpadeo y una raya de la pagina 2; 48 cuadros
	call sube2		;1021   ; R#23 - 2
	call banda24_mas4		;1024   ; la banda + 4
	call parpadeo		;1027   ; el parpadeo
	call raya_tira		;102a   ; la raya
	ld hl,0ca02h		;102d   ; la cuenta
	dec (hl)			;1030
	ret nz			;1031
	xor a			;1032   ; a 0
	ld (0ca1dh),a		;1033
	ld (0ca18h),a		;1036
	jp ec_sig		;1039
ec_otra:		; la banda 0xCA26 - 4, la banda + 4, el parpadeo y otra tira (0x1195); al llegar, la animacion 0x1935 y 450 cuadros
	call banda26_menos4		;103c   ; la banda - 4
	call banda24_mas4		;103f   ; la banda + 4
	call parpadeo		;1042   ; el parpadeo
	call tira_3		;1045   ; la tira
	ld a,(0ca18h)		;1048   ; llego?
	and a			;104b
	ret z			;104c
	call anima_3		;104d   ; la animacion
	ld hl,001c2h		;1050   ; 450 cuadros
	ld (0ca02h),hl		;1053
	jp ec_sig		;1056
ec_cuenta:		; la banda + 4, el parpadeo, la animacion y la cuenta
	call banda24_mas4		;1059   ; la banda + 4
	call parpadeo		;105c   ; el parpadeo
	call anima_vuelta		;105f   ; la animacion
	ld hl,(0ca02h)		;1062   ; la cuenta...
	dec hl			;1065   ; ...menos 1
	ld (0ca02h),hl		;1066
	ld a,h			;1069
	or l			;106a
	ret nz			;106b
	xor a			;106c   ; a 0
	ld (0ca18h),a		;106d
	ld (0ca1dh),a		;1070
ec_sig:		; 0xCA01 + 1
	ld hl,0ca01h		;1073   ; el paso...
	inc (hl)			;1076   ; ...siguiente
	ret			;1077
ec_otra2:		; la banda 0xCA26 - 4, la banda + 4, el parpadeo y otra tira (0x11A5); al llegar, la animacion 0x1959
	call banda26_menos4		;1078   ; la banda - 4
	call banda24_mas4		;107b   ; la banda + 4
	call parpadeo		;107e   ; el parpadeo
	call tira_4		;1081   ; la tira
	ld a,(0ca18h)		;1084   ; llego?
	and a			;1087
	ret z			;1088
	call anima_2		;1089   ; la animacion
	jp ec_sig		;108c
ec_hasta:		; la banda + 4, el parpadeo y la animacion hasta acabarla y la banda 0xCA24 en 0x80
	call banda24_mas4		;108f   ; la banda + 4
	call parpadeo		;1092   ; el parpadeo
	ld a,(0ca10h)		;1095   ; acabo la animacion?
	and a			;1098
	call z,anima_paso		;1099   ; no: un paso
	ld a,(0ca10h)		;109c
	and a			;109f
	ret z			;10a0
	ld a,(0ca24h)		;10a1   ; la banda...
	cp 080h		;10a4   ; ...en 0x80?
	ret nz			;10a6
	xor a			;10a7
	ld (0ca18h),a		;10a8
	jp ec_sig		;10ab
ec_borra:		; la banda + 4, el parpadeo y borra lo que va dejando en la pagina 3, hasta la banda en 0
	call banda24_mas4		;10ae   ; la banda + 4
	call parpadeo		;10b1   ; el parpadeo
	call borra_tras		;10b4   ; borra
	ld a,(0ca24h)		;10b7   ; la banda...
	and a			;10ba   ; ...en 0?
	ret nz			;10bb
	xor a			;10bc
	ld (0ca18h),a		;10bd
	jp ec_sig		;10c0
ec_sale2:		; las bandas - 8 y borra la pagina por detras; al llegar, las tres bandas a 0x8000, R#23 = 0 y las copias 0x18FB
	call bandas_a_0		;10c3   ; las bandas - 8
	call borra_tras2		;10c6   ; borra
	ld a,(0ca18h)		;10c9   ; llego?
	and a			;10cc
	ret z			;10cd
	ld hl,08000h		;10ce   ; las tres bandas...
	ld (0ca25h),hl		;10d1
	ld (0ca23h),hl		;10d4
	ld (0ca21h),hl		;10d7   ; ...a 0x8000
	xor a			;10da   ; R#23 = 0
	ld (0ca27h),a		;10db
	call copias_fin		;10de   ; las copias
	xor a			;10e1
	ld (0ca18h),a		;10e2
	jp ec_sig		;10e5
ec_sale3:		; las bandas - 8; al llegar, la animacion 0x1962
	call bandas_a_80		;10e8   ; las bandas - 8
	ld a,(0ca18h)		;10eb   ; llego?
	and a			;10ee
	ret z			;10ef
	call anima_4		;10f0   ; la animacion
	jp ec_sig		;10f3
ec_anima_todo:		; la animacion entera de una vez por paso; al acabar, los colores a 16 pasos de 6 cuadros
	call anima_todo		;10f6   ; la animacion
	ld a,(0ca10h)		;10f9   ; acabo?
	and a			;10fc
	ret z			;10fd
	call colores_bajan		;10fe   ; los colores
	jp ec_sig		;1101
ec_colores:		; los colores que bajan; al acabar, 180 cuadros
	call cb_paso		;1104   ; un paso
	ld a,(0ca18h)		;1107   ; acabo?
	and a			;110a
	ret z			;110b
	ld hl,0ca02h		;110c   ; 180...
	ld (hl),0b4h		;110f   ; ...cuadros
	jp ec_sig		;1111
ec_espera2:		; 180 cuadros; luego los colores al empezar y las tres bandas a 0x8000
	ld hl,0ca02h		;1114   ; la cuenta
	dec (hl)			;1117
	ret nz			;1118
	call colores_negro		;1119   ; los colores
	ld hl,08000h		;111c   ; las tres bandas...
	ld (0ca25h),hl		;111f
	ld (0ca23h),hl		;1122
	ld (0ca21h),hl		;1125   ; ...a 0x8000
	jp ec_sig		;1128
ec_enciende:		; un color mas cada 30 cuadros; al acabar, 720 cuadros
	call enciende		;112b   ; un paso
	ld a,(0ca18h)		;112e   ; acabo?
	and a			;1131
	ret z			;1132
	ld hl,002d0h		;1133   ; 720 cuadros
	ld (0ca02h),hl		;1136
	jp ec_sig		;1139
ec_fin:		; la cuenta; a 0, la musica 1 y pantalla negra
	ld hl,(0ca02h)		;113c   ; la cuenta...
	dec hl			;113f   ; ...menos 1
	ld (0ca02h),hl		;1140
	ld a,h			;1143
	or l			;1144
	ret nz			;1145
	ld a,001h		;1146   ; la musica 1
	call 09003h		;1148   ; -> son2fm entrada_pide o son2 entrada_pide
	call 08116h		;114b   ; -> carg2 apaga_pantalla | pantalla negra
	jp ec_sig		;114e
ec_acabo:		; 0xCA00 = 1: la escena acabo
	ld a,001h		;1151   ; acabo
	ld (0ca00h),a		;1153
	ret			;1156
parpadeo:		; cada 4 cuadros las copias 0x1A0F o 0x1A1E (segun el bit 2 del contador)
	ld a,(0c003h)		;1157   ; el contador de cuadros
	ld b,a			;115a
	and 003h		;115b   ; cada 4
	ret nz			;115d
	bit 2,b		;115e   ; el bit 2?
	ld ix,01a0fh		;1160   ; unas
	jr z,L_116A		;1164
	ld ix,01a1eh		;1166   ; o las otras
L_116A:
	call copias		;116a   ; copiadas
	ret			;116d
tira_baja:		; la tira de 0x18E3 un paso mas (de -8 en -8: 0xCA1D)
	ld a,(0ca1dh)		;116e   ; por donde va
	ld ix,018e3h		;1171   ; la tira
	ld b,0f8h		;1175   ; -8
	call tira		;1177   ; un paso
	ld (0ca1dh),a		;117a   ; guardado
	ret			;117d
copias_titulo:		; las copias de 0x18D3
	ld ix,018d3h		;117e   ; la lista
	jp copias		;1182
tira_crece:		; la tira de 0x18DB un paso mas (de 8 en 8)
	ld a,(0ca1dh)		;1185   ; por donde va
	ld ix,018dbh		;1188   ; la tira
	ld b,008h		;118c   ; +8
	call tira		;118e   ; un paso
	ld (0ca1dh),a		;1191   ; guardado
	ret			;1194
tira_3:		; la tira de 0x18EB un paso mas (de 16 en 16)
	ld a,(0ca1dh)		;1195   ; por donde va
	ld ix,018ebh		;1198   ; la tira
	ld b,010h		;119c   ; +16
	call tira		;119e   ; un paso
	ld (0ca1dh),a		;11a1   ; guardado
	ret			;11a4
tira_4:		; la tira de 0x18F3 un paso mas (de 16 en 16)
	ld a,(0ca1dh)		;11a5   ; por donde va
	ld ix,018f3h		;11a8   ; la tira
	ld b,010h		;11ac   ; +16
	call tira		;11ae   ; un paso
	ld (0ca1dh),a		;11b1   ; guardado
	ret			;11b4
copias_fin:		; las copias de 0x18FB
	ld ix,018fbh		;11b5   ; la lista
	jp copias		;11b9
anima_1:		; la animacion 0x1911, 30 cuadros por paso
	ld hl,01911h		;11bc   ; la lista
	ld a,01eh		;11bf   ; 30 cuadros
	jp anima_pon		;11c1
anima_2:		; la animacion 0x1959, 150 cuadros por paso
	ld hl,01959h		;11c4   ; la lista
	ld a,096h		;11c7   ; 150 cuadros
	jp anima_pon		;11c9
anima_3:		; la animacion 0x1935, 90 cuadros por paso
	ld hl,01935h		;11cc   ; la lista
	ld a,05ah		;11cf   ; 90 cuadros
	jp anima_pon		;11d1
bandas_a_0:		; las bandas - 8; 0xCA18 = 1 cuando la de 0xCA26 llega a 0
	call bandas_menos8		;11d4   ; - 8
	ld a,(0ca26h)		;11d7   ; la de 0xCA26...
	and a			;11da   ; ...en 0?
	ret nz			;11db
	ld a,001h		;11dc   ; llego
	ld (0ca18h),a		;11de
	ret			;11e1
bandas_a_80:		; las bandas - 8; 0xCA18 = 1 cuando la de 0xCA26 pasa por 0x80 o 0
	call bandas_menos8		;11e2   ; - 8
	ld a,(0ca26h)		;11e5   ; la de 0xCA26
	jr llego_7f		;11e8
bandas_menos8:		; 0xCA26, 0xCA24 y 0xCA22 - 8
	ld a,(0ca26h)		;11ea   ; la de 0xCA26...
	add a,0f8h		;11ed   ; ...- 8
	ld (0ca26h),a		;11ef
	ld a,(0ca24h)		;11f2   ; la de 0xCA24...
	add a,0f8h		;11f5   ; ...- 8
	ld (0ca24h),a		;11f7
	ld a,(0ca22h)		;11fa   ; la de 0xCA22...
	add a,0f8h		;11fd   ; ...- 8
	ld (0ca22h),a		;11ff
	ret			;1202
banda24_menos8:		; la de 0xCA24 - 8 y si llego
	ld a,(0ca24h)		;1203   ; la de 0xCA24...
	add a,0f8h		;1206   ; ...- 8
	ld (0ca24h),a		;1208
llego_7f:		; 0xCA18 = 1 si A & 0x7F = 0 (en 0 o en 0x80)
	and 07fh		;120b   ; 0 o 0x80?
	ret nz			;120d
	ld a,001h		;120e   ; llego
	ld (0ca18h),a		;1210
	ret			;1213
banda26_menos4:		; la de 0xCA26 - 4 y si llego
	ld a,(0ca26h)		;1214   ; la de 0xCA26...
	add a,0fch		;1217   ; ...- 4
	ld (0ca26h),a		;1219
	jp llego_7f		;121c
banda24_mas4:		; la de 0xCA24 + 4
	ld a,(0ca24h)		;121f   ; la de 0xCA24...
	add a,004h		;1222   ; ...+ 4
	ld (0ca24h),a		;1224
	ret			;1227
sube2:		; el desplazamiento vertical (0xCA27) - 2
	ld a,(0ca27h)		;1228   ; R#23...
	add a,0feh		;122b   ; ...- 2
	ld (0ca27h),a		;122d
	ret			;1230
borra_tras:		; borra 8 x 0x20 en la pagina 3 detras de la banda de 0xCA24: x = -banda x 2 - 8, y 0x10
	ld a,(0ca24h)		;1231   ; la banda...
	neg		;1234   ; ...en negativo...
	add a,a			;1236   ; ...x 2...
	sub 008h		;1237   ; ...- 8
	ld h,a			;1239   ; es la x
	ld l,010h		;123a   ; y 0x10
	ld bc,00820h		;123c   ; 8 x 0x20
	ld d,003h		;123f   ; la pagina 3
	ld a,000h		;1241   ; a 0
	call 08273h		;1243   ; -> carg2 rellena
	ret			;1246
borra_tras2:		; borra una columna de 16 x 256 en la x de la banda de 0xCA26, en la pagina 3 o en la 2 si da la vuelta
	ld d,000h		;1247   ; la pagina 3...
	ld a,(0ca26h)		;1249   ; la banda...
	neg		;124c   ; ...en negativo...
	add a,a			;124e   ; ...x 2 (el acarreo, otra pagina)
	rl d		;124f
	ld h,a			;1251   ; es la x
	ld l,000h		;1252   ; y 0
	ld bc,ec_mueve		;1254   ; 16 x 256
	ld a,003h		;1257   ; 3...
	sub d			;1259   ; ...menos el acarreo
	ld d,a			;125a
	ld a,000h		;125b   ; a 0
	call 08273h		;125d   ; -> carg2 rellena
	ret			;1260
raya_tira:		; borra dos lineas en la pagina 2 en y = 0xCA27 + 0xD4
	ld a,(0ca27h)		;1261   ; R#23...
	add a,0d4h		;1264   ; ...+ 0xD4...
	ld l,a			;1266   ; ...es la y
	ld h,000h		;1267
	ld bc,00002h		;1269   ; 256 x 2
	ld a,000h		;126c   ; a 0
	ld d,002h		;126e   ; en la pagina 2
	call 08273h		;1270   ; -> carg2 rellena
	ret			;1273
anima_4:		; la animacion 0x1962, 180 cuadros por paso
	ld hl,01962h		;1274   ; la lista
	ld a,0b4h		;1277   ; 180 cuadros
	call anima_pon		;1279
	ret			;127c
anima_todo:		; un paso de la animacion con todas sus copias
	call anima_paso_todo		;127d   ; el paso
	ret			;1280
colores_bajan:		; 16 pasos de 6 cuadros para los colores
	xor a			;1281
	ld (0ca18h),a		;1282   ; sin llegar
	ld a,010h		;1285   ; 16 pasos
	ld (0ca40h),a		;1287
	ld a,006h		;128a   ; de 6 cuadros
	ld (0ca04h),a		;128c
	ret			;128f
cb_paso:		; cada 6 cuadros, los colores de 0x1594 por el paso (de 15 a 1); al llegar a 0, acabo
	ld hl,0ca04h		;1290   ; la cuenta
	dec (hl)			;1293
	ret nz			;1294
	ld (hl),006h		;1295   ; 6 otra vez
	ld hl,0ca40h		;1297   ; el paso...
	dec (hl)			;129a   ; ...menos 1
	jr z,cb_acabo		;129b
	ld a,(hl)			;129d   ; los colores...
	call colores_por		;129e   ; ...por el paso
	ret			;12a1
cb_acabo:		; 0xCA18 = 1
	ld a,001h		;12a2   ; acabo
	ld (0ca18h),a		;12a4
	ret			;12a7
colores_por:		; la lista de colores 0x1594 (color, rojo-azul, verde) con cada componente x C / 16: el fundido
	ld c,a			;12a8   ; el paso
	ld hl,01594h		;12a9   ; la lista
cp_uno:		; uno, hasta un 0xFF
	ld a,(hl)			;12ac   ; el color
	ld b,a			;12ad
	inc b			;12ae   ; 0xFF: fin
	ret z			;12af
	inc hl			;12b0
	push af			;12b1
	ld a,(hl)			;12b2   ; el rojo...
	rra			;12b3
	rra			;12b4
	rra			;12b5
	rra			;12b6
	and 00fh		;12b7
	call por_paso		;12b9   ; ...por el paso
	add a,a			;12bc   ; a su sitio
	add a,a			;12bd
	add a,a			;12be
	add a,a			;12bf
	ld d,a			;12c0
	ld a,(hl)			;12c1   ; el azul...
	and 00fh		;12c2
	call por_paso		;12c4   ; ...por el paso
	or d			;12c7   ; junto al rojo
	ld d,a			;12c8
	inc hl			;12c9
	ld a,(hl)			;12ca   ; el verde...
	call por_paso		;12cb   ; ...por el paso
	ld e,a			;12ce
	inc hl			;12cf
	pop af			;12d0   ; el color
	call 08141h		;12d1   ; -> carg2 pon_color | puesto
	jr cp_uno		;12d4
por_paso:		; A x C / 16 (0 si C es 0)
	push hl			;12d6
	push bc			;12d7
	push de			;12d8
	ld b,c			;12d9   ; el paso...
	ld c,a			;12da   ; ...y la componente
	ld a,b			;12db
	and a			;12dc   ; paso 0?
	ld a,000h		;12dd   ; 0
	jr z,L_12EA		;12df
pp_suma:		; la componente C veces...
	add a,c			;12e1   ; suma
	djnz pp_suma		;12e2
	rra			;12e4   ; ...entre 16
	rra			;12e5
	rra			;12e6
	rra			;12e7
	and 00fh		;12e8
L_12EA:
	pop de			;12ea
	pop bc			;12eb
	pop hl			;12ec
	ret			;12ed
colores_negro:		; los colores de 0x1304 (todo negro y el 15 apagado) y las letras de 0x1B13; luego se encienden de uno en uno cada 30 cuadros
	xor a			;12ee
	ld (0ca40h),a		;12ef   ; el paso 0
	ld (0ca18h),a		;12f2   ; sin llegar
	ld a,01eh		;12f5   ; 30 cuadros
	ld (0ca04h),a		;12f7
	ld hl,01304h		;12fa   ; los colores
	call 0818dh		;12fd   ; -> carg2 paleta_lista
	call letras_fin		;1300   ; las letras
	ret			;1303

; ----------------------------------------------------------------------
; DATOS colores_negro_t: el 0 y el 15 a negro; 0xFF
;   0x1304..0x130b  (7 bytes)
DATA_colores_negro_t:
	defb 000h,000h,000h,00fh,000h,000h,0ffh	; 1304

; ======================================================================
; CODIGO 0x130b..0x132e  (35 bytes)
; ======================================================================


enciende:		; cada 30 cuadros el color 15 sube un paso (tabla 0x132E); al octavo, 0xCA18 = 1
	ld hl,0ca04h		;130b   ; la cuenta
	dec (hl)			;130e
	ret nz			;130f
	ld (hl),01eh		;1310   ; 30 otra vez
	ld hl,0ca40h		;1312   ; el paso...
	inc (hl)			;1315   ; ...siguiente
	ld a,(hl)			;1316
	cp 008h		;1317   ; 8?
	jr nc,en_acabo		;1319
	ld hl,0132eh		;131b   ; su color
	call 08062h		;131e   ; -> carg2 palabra_tabla
	ld a,00fh		;1321   ; el 15
	ex de,hl			;1323
	call 08141h		;1324   ; -> carg2 pon_color | puesto
	ret			;1327
en_acabo:		; 0xCA18 = 1
	ld a,001h		;1328
	ld (0ca18h),a		;132a
	ret			;132d

; ----------------------------------------------------------------------
; DATOS pasos_naranja: 8 pasos del color 15, de negro a un naranja (rojo 7,
;   verde 4)
;   0x132e..0x133e  (16 bytes)
DATA_pasos_naranja:
	defb 000h,000h,000h,010h,000h,020h,000h,030h,001h,040h,002h,050h,003h,060h,004h,070h	; 132e  ..... .0.@.P.`.p

; ======================================================================
; CODIGO 0x133e..0x1344  (6 bytes)
; ======================================================================


escena_fin:		; la escena del fin de temporada sin ser campeon por su paso (0xCA01, tabla 0x1344)
	ld a,(0ca01h)		;133e   ; el paso
	call 08075h		;1341   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_fin: 0 = pinta, 1 = espera, 2 = espera, 3 = anima, 4 = anima y
;   colores, 5 = enciende, 6 = acaba
;   0x1344..0x1352  (14 bytes)
DATA_tabla_fin:
	defb 052h,013h,082h,013h,097h,013h,0a9h,013h,0c2h,013h,0e0h,013h,0f1h,013h	; 1344  R.............

; ======================================================================
; CODIGO 0x1352..0x14cf  (381 bytes)
; ======================================================================


ef_pinta:		; todo limpio, los dibujos, la pagina 3 a 0, las copias 0x1A2D, la animacion 0x1A35 (250 cuadros por paso), pantalla, la musica 12, los colores a negro y 240 cuadros
	call limpia		;1352   ; todo limpio
	call dibujos_fin		;1355   ; los dibujos
	ld a,003h		;1358   ; la pagina 3...
	call borra_pagina		;135a   ; ...a 0
	ld ix,01a2dh		;135d   ; las copias
	call copias		;1361
	ld hl,01a35h		;1364   ; la animacion...
	ld a,0fah		;1367   ; ...250 cuadros
	call anima_pon		;1369
	call 08109h		;136c   ; -> carg2 enciende_pantalla | pantalla
	ld a,00ch		;136f   ; la musica 12
	call 09003h		;1371   ; -> son2fm entrada_pide o son2 entrada_pide
	call todo_negro		;1374   ; los 16 colores a negro
	ld hl,000f0h		;1377   ; 240 cuadros
	ld (0ca02h),hl		;137a
ef_sig:		; 0xCA01 + 1
	ld hl,0ca01h		;137d   ; el paso...
	inc (hl)			;1380   ; ...siguiente
	ret			;1381
ef_espera:		; 240 cuadros; luego los 13 colores de 0x14CF y 60 cuadros
	ld hl,(0ca02h)		;1382   ; la cuenta...
	dec hl			;1385   ; ...menos 1
	ld (0ca02h),hl		;1386
	ld a,h			;1389
	or l			;138a
	ret nz			;138b
	call colores_fin		;138c   ; los colores
	ld hl,0003ch		;138f   ; 60 cuadros
	ld (0ca02h),hl		;1392
	jr ef_sig		;1395
ef_espera2:		; 60 cuadros; luego 480
	ld hl,(0ca02h)		;1397   ; la cuenta...
	dec hl			;139a   ; ...menos 1
	ld (0ca02h),hl		;139b
	ld a,h			;139e
	or l			;139f
	ret nz			;13a0
	ld hl,001e0h		;13a1   ; 480 cuadros
	ld (0ca02h),hl		;13a4
	jr ef_sig		;13a7
ef_anima:		; la animacion y 480 cuadros; luego 960
	ld a,(0ca10h)		;13a9   ; acabo la animacion?
	and a			;13ac
	call z,anima_paso		;13ad   ; no: un paso
	ld hl,(0ca02h)		;13b0   ; la cuenta...
	dec hl			;13b3   ; ...menos 1
	ld (0ca02h),hl		;13b4
	ld a,l			;13b7
	or h			;13b8
	ret nz			;13b9
	ld hl,003c0h		;13ba   ; 960 cuadros
	ld (0ca02h),hl		;13bd
	jr ef_sig		;13c0
ef_anima2:		; la animacion y los colores que se van apagando; a los 960, todo negro y la pagina 3 a la vista
	ld a,(0ca10h)		;13c2   ; acabo la animacion?
	and a			;13c5
	call z,anima_paso		;13c6   ; no: un paso
	call colores_apaga		;13c9   ; los colores
	ld hl,(0ca02h)		;13cc   ; la cuenta...
	dec hl			;13cf   ; ...menos 1
	ld (0ca02h),hl		;13d0
	ld a,l			;13d3
	or h			;13d4
	ret nz			;13d5
	call colores_negro		;13d6   ; todo negro
	ld a,003h		;13d9   ; la pagina 3...
	call pagina_vista		;13db   ; ...a la vista
	jr ef_sig		;13de
ef_enciende:		; el color 15 se enciende; al acabar, 450 cuadros
	call enciende		;13e0   ; un paso
	ld a,(0ca18h)		;13e3   ; acabo?
	and a			;13e6
	ret z			;13e7
	ld hl,001c2h		;13e8   ; 450 cuadros
	ld (0ca02h),hl		;13eb
	jp ef_sig		;13ee
ef_acaba:		; la cuenta; a 0, la musica 1, pantalla negra, la pagina 0 a la vista y la escena acabo
	ld hl,(0ca02h)		;13f1   ; la cuenta...
	dec hl			;13f4   ; ...menos 1
	ld (0ca02h),hl		;13f5
	ld a,h			;13f8
	or l			;13f9
	ret nz			;13fa
	ld a,001h		;13fb   ; la musica 1
	call 09003h		;13fd   ; -> son2fm entrada_pide o son2 entrada_pide
	call 08116h		;1400   ; -> carg2 apaga_pantalla | pantalla negra
	xor a			;1403   ; la pagina 0...
	call pagina_vista		;1404   ; ...a la vista
	ld a,001h		;1407   ; acabo
	ld (0ca00h),a		;1409
	ret			;140c
pagina_vista:		; la pagina A a la vista: R#2 = A x 32 + los 5 bits bajos de la copia (0xF3E1)
	add a,a			;140d   ; A...
	add a,a			;140e   ; ...x 32
	add a,a			;140f
	add a,a			;1410
	add a,a			;1411
	ld h,a			;1412
	ld a,(0f3e1h)		;1413   ; la copia de R#2...
	and 01fh		;1416   ; ...sus 5 bits bajos
	or h			;1418
	ld b,a			;1419   ; B = R#2
	ld c,002h		;141a   ; R#2
	call 08d95h		;141c   ; -> carg2 escribe_reg
	ret			;141f
todo_negro:		; los 16 colores a negro
	ld b,010h		;1420   ; 16
tn_uno:		; uno
	ld a,b			;1422   ; el color...
	dec a			;1423   ; ...de 15 a 0
	ld de,00000h		;1424   ; negro
	call 08141h		;1427   ; -> carg2 pon_color | puesto
	djnz tn_uno		;142a
	ret			;142c
colores_fin:		; los 13 colores de 0x14CF a 0xCB00 (39 bytes) y puestos como colores 0 a 12
	ld hl,014cfh		;142d   ; desde 0x14CF...
	ld de,0cb00h		;1430   ; ...a 0xCB00...
	ld bc,00027h		;1433   ; ...13 x 3
	ldir		;1436
	ld a,001h		;1438   ; 0xCA04 = 1
	ld (0ca04h),a		;143a
	ld a,0ffh		;143d   ; el color 0...
	ld (0d000h),a		;143f
	ld b,00dh		;1442   ; 13
	ld hl,0cb00h		;1444   ; desde 0xCB00
cf_uno:		; uno
	push bc			;1447
	push hl			;1448
	ld (0d001h),hl		;1449   ; su sitio
	ld hl,0d000h		;144c   ; el color...
	inc (hl)			;144f   ; ...siguiente
	xor a			;1450
	call pon_color3		;1451   ; puesto
	pop hl			;1454
	inc hl			;1455   ; tres bytes...
	inc hl			;1456
	inc hl			;1457
	pop bc			;1458   ; ...el siguiente
	djnz cf_uno		;1459
	ret			;145b
colores_apaga:		; cada 8 cuadros, un paso del color siguiente de la lista 0x14F6
	ld a,(0ca02h)		;145c   ; la cuenta...
	and 007h		;145f   ; ...cada 8
	ret nz			;1461
	xor a			;1462   ; desde el primero
	ld (0ca40h),a		;1463
	call ca_sig		;1466   ; el que toque
	call pon_color3		;1469   ; puesto
	ret			;146c
ca_sig:		; el color siguiente (por la lista 0x14F6) que no este ya en negro, y una componente menos; acarreo si ya no queda ninguno
	ld hl,0ca40h		;146d   ; uno mas...
	inc (hl)			;1470
	ld a,(hl)			;1471   ; ...13?
	cp 00dh		;1472
	jr nc,ca_fin		;1474
	ld hl,0ca04h		;1476   ; el puntero...
	ld a,(hl)			;1479
	inc a			;147a   ; ...de 1 a 11
	cp 00ch		;147b
	jr c,L_1481		;147d
	ld a,001h		;147f   ; vuelta al 1
L_1481:
	ld (hl),a			;1481
	dec a			;1482   ; de 0 a 10
	ld hl,014f6h		;1483   ; en la lista
	call 0806bh		;1486   ; -> carg2 suma_hl
	ld a,(hl)			;1489   ; el color...
	ld (0d000h),a		;148a   ; ...guardado
	ld b,a			;148d   ; por 3
	add a,a			;148e
	add a,b			;148f
	ld hl,0cb00h		;1490   ; en 0xCB00
	call 0806bh		;1493   ; -> carg2 suma_hl
	ld (0d001h),hl		;1496   ; su sitio
	inc hl			;1499   ; el azul...
	ld a,(hl)			;149a
	and a			;149b
	jr nz,ca_baja		;149c   ; ...queda?
	inc hl			;149e   ; el verde...
	ld a,(hl)			;149f
	and a			;14a0
	jr nz,ca_baja		;14a1   ; ...queda?
	dec hl			;14a3   ; el rojo...
	dec hl			;14a4
	ld a,(hl)			;14a5
	and a			;14a6
	jr z,ca_sig		;14a7   ; ...tampoco: el siguiente
ca_baja:		; esa componente - 1
	dec a			;14a9   ; menos 1
	ld (hl),a			;14aa
	xor a			;14ab   ; sin acarreo
	ret			;14ac
ca_fin:		; todos en negro
	ld a,001h		;14ad
	ret			;14af
pon_color3:		; el color 0xD000 con sus tres componentes de (0xD001): (rojo, azul, verde)
	and a			;14b0   ; si A no es 0, nada
	ret nz			;14b1
	ld hl,(0d001h)		;14b2   ; el sitio
	ld a,(hl)			;14b5   ; el rojo...
	add a,a			;14b6   ; ...arriba
	add a,a			;14b7
	add a,a			;14b8
	add a,a			;14b9
	and 0f0h		;14ba
	ld b,a			;14bc
	inc hl			;14bd   ; el azul
	ld a,(hl)			;14be
	and 00fh		;14bf
	or b			;14c1   ; junto
	ld d,a			;14c2   ; D
	inc hl			;14c3
	ld a,(hl)			;14c4   ; el verde
	and 00fh		;14c5
	ld e,a			;14c7   ; E
	ld a,(0d000h)		;14c8   ; el color
	call 08141h		;14cb   ; -> carg2 pon_color | puesto
	ret			;14ce

; ----------------------------------------------------------------------
; DATOS colores_13: 13 colores de tres bytes (rojo, azul, verde): los de la
;   escena del fin
;   0x14cf..0x14f6  (39 bytes)
DATA_colores_13:
	defb 000h,000h,000h,007h,007h,007h,007h,004h,007h,007h,000h,007h,007h,000h,005h,007h	; 14cf  ................
	defb 000h,003h,007h,000h,002h,007h,000h,000h,005h,000h,000h,004h,000h,000h,003h,000h	; 14df  ................
	defb 000h,002h,000h,000h,000h,000h,000h	; 14ef

; ----------------------------------------------------------------------
; DATOS orden_apaga: 11 colores en el orden en que se apagan: 1, 11, 3, 9, 5,
;   7, 4, 8, 2, 10, 6
;   0x14f6..0x1501  (11 bytes)
DATA_orden_apaga:
	defb 001h,00bh,003h,009h,005h,007h,004h,008h,002h,00ah,006h	; 14f6  ...........

; ======================================================================
; CODIGO 0x1501..0x1562  (97 bytes)
; ======================================================================


limpia:		; sin sprites y pantalla limpia
	call 08123h		;1501   ; -> carg2 esconde_sprites | sin sprites
pantalla_limpia:		; pantalla negra, la pagina 0 entera a 0, sin desplazamiento vertical (R#23 = 0) y pantalla
	call 08116h		;1504   ; -> carg2 apaga_pantalla | pantalla negra
	ld hl,00000h		;1507   ; desde (0, 0)...
	ld bc,00000h		;150a   ; ...256 x 256...
	xor a			;150d   ; ...a 0...
	ld d,000h		;150e   ; ...en la pagina 0
	call 08273h		;1510   ; -> carg2 rellena
	call 0819bh		;1513   ; -> carg2 espera_vdp | a que acabe
	ld b,000h		;1516   ; R#23...
	ld c,017h		;1518   ; ...= 0
	call 08d95h		;151a   ; -> carg2 escribe_reg
	jp 08109h		;151d   ; -> carg2 enciende_pantalla | pantalla
borra_pagina:		; la pagina A entera a 0 y R#23 = 0
	ld d,a			;1520   ; la pagina
	ld hl,00000h		;1521   ; desde (0, 0)...
	ld bc,00000h		;1524   ; ...256 x 256...
	ld a,000h		;1527   ; ...a 0
	call 08273h		;1529   ; -> carg2 rellena
	ld b,000h		;152c   ; R#23...
	ld c,017h		;152e   ; ...= 0
	call 08d95h		;1530   ; -> carg2 escribe_reg
	ret			;1533
borra_23:		; sprites fuera y las paginas 2 y 3 a 0
	call sprites_fuera2		;1534   ; sprites fuera
	ld a,002h		;1537   ; la 2
	call borra_pagina		;1539
	ld a,003h		;153c   ; la 3
	call borra_pagina		;153e
	ret			;1541
borra_0:		; sprites fuera y la pagina 0 a 0
	call sprites_fuera2		;1542   ; sprites fuera
	xor a			;1545   ; la 0
	jr borra_pagina		;1546
todo_limpio:		; sprites fuera y las paginas 0 y 1 a 0
	call borra_0		;1548   ; la 0
	jr borra_1		;154b
borra_1:		; la pagina 1 (256 x 212) a 0 y R#23 = 0
	ld hl,00000h		;154d   ; desde (0, 0)...
	ld bc,000d4h		;1550   ; ...256 x 212...
	ld a,000h		;1553   ; ...a 0...
	ld d,001h		;1555   ; ...en la pagina 1
	call 08273h		;1557   ; -> carg2 rellena
	ld b,000h		;155a   ; R#23...
	ld c,017h		;155c   ; ...= 0
	call 08d95h		;155e   ; -> carg2 escribe_reg
	ret			;1561

; ----------------------------------------------------------------------
; DATOS otros_borra: 28 bytes de codigo al que no salta nada del trazado:
;   borra_23 y borra_0 con borra_1 detras
;   0x1562..0x157e  (28 bytes)
DATA_otros_borra:
	defb 0cdh,07eh,015h,03eh,003h,0cdh,020h,015h,03eh,002h,0cdh,020h,015h,0cdh,04dh,015h	; 1562  .~.>.. .>.. ..M.
	defb 0afh,018h,0abh,0cdh,07eh,015h,0cdh,04dh,015h,0afh,018h,0a2h	; 1572  ....~..M....

; ======================================================================
; CODIGO 0x157e..0x1594  (22 bytes)
; ======================================================================


sprites_fuera2:		; los 32 sprites con y = 0xE0
	ld hl,0c780h		;157e   ; la copia
	ld a,0e0h		;1581   ; y 0xE0
	ld b,020h		;1583   ; 32
sf_uno:		; uno
	ld (hl),a			;1585   ; la y
	inc hl			;1586   ; cuatro bytes...
	inc hl			;1587
	inc hl			;1588
	inc hl			;1589
	djnz sf_uno		;158a   ; ...cada uno
	ret			;158c
paleta_campeon:		; los colores de 0x1594
	ld hl,01594h		;158d   ; la lista
	call 0818dh		;1590   ; -> carg2 paleta_lista
	ret			;1593

; ----------------------------------------------------------------------
; DATOS colores_campeon: los colores de la escena del campeon (color,
;   rojo-azul, verde) y 0xFF; los que se funden
;   0x1594..0x15c5  (49 bytes)
DATA_colores_campeon:
	defb 000h,000h,000h,001h,063h,003h,002h,037h,004h,003h,074h,004h,004h,055h,005h,005h	; 1594  ....c..7..t..U..
	defb 007h,000h,006h,023h,002h,007h,050h,000h,008h,030h,000h,009h,003h,000h,00ah,070h	; 15a4  ...#..P..0.....p
	defb 004h,00bh,077h,007h,00ch,041h,002h,00dh,070h,007h,00eh,033h,003h,00fh,000h,000h	; 15b4  ..w..A..p..3....
	defb 0ffh	; 15c4

; ======================================================================
; CODIGO 0x15c5..0x15f0  (43 bytes)
; ======================================================================


copias:		; B copias de 7 bytes desde IX (y, x de donde; y, x de destino; alto, ancho; paginas)
	ld b,(ix+000h)		;15c5   ; cuantas
	inc ix		;15c8
copia_sig:		; una copia
	push ix		;15ca
	push bc			;15cc
	ld l,(ix+000h)		;15cd   ; L = SY, H = SX
	ld h,(ix+001h)		;15d0
	ld e,(ix+002h)		;15d3   ; E = DY, D = DX
	ld d,(ix+003h)		;15d6
	ld c,(ix+004h)		;15d9   ; C = alto, B = ancho
	ld b,(ix+005h)		;15dc
	ld a,(ix+006h)		;15df   ; las paginas
	call 082afh		;15e2   ; -> carg2 copia | copia
	pop bc			;15e5
	pop ix		;15e6
	ld de,00007h		;15e8   ; 7 bytes por copia
	add ix,de		;15eb
	djnz copia_sig		;15ed   ; las n
	ret			;15ef

; ----------------------------------------------------------------------
; DATOS otra_tira: 42 bytes de codigo al que no salta nada del trazado: tira
;   con 8 lineas fijas
;   0x15f0..0x161a  (42 bytes)
DATA_otra_tira:
	defb 0ddh,023h,0ddh,06eh,000h,0ddh,066h,001h,0ddh,05eh,002h,0ddh,056h,003h,0ddh,04eh	; 15f0  .#.n..f..^..V..N
	defb 004h,0b9h,030h,015h,0f5h,0f5h,083h,05fh,0f1h,085h,06fh,00eh,008h,0ddh,046h,005h	; 1600  ..0...._..o...F.
	defb 0ddh,07eh,006h,0cdh,0afh,082h,0f1h,0c6h,008h,0c9h	; 1610  .~........

; ======================================================================
; CODIGO 0x161a..0x16f9  (223 bytes)
; ======================================================================


tira:		; un paso de una tira (IX): si A no ha llegado al tope (IX+5), copia la columna A de alto IX+4 corrida A puntos; A + B
	inc ix		;161a   ; la tira
	ld l,(ix+000h)		;161c   ; y, x de donde
	ld h,(ix+001h)		;161f
	ld e,(ix+002h)		;1622   ; y, x de destino
	ld d,(ix+003h)		;1625
	ld c,(ix+005h)		;1628   ; el tope
	cp c			;162b   ; llego?
	jr nc,L_1642		;162c
	push bc			;162e
	push af			;162f
	push af			;1630
	add a,d			;1631   ; x de destino + A
	ld d,a			;1632
	pop af			;1633
	add a,h			;1634   ; x de donde + A
	ld h,a			;1635
	ld c,(ix+004h)		;1636   ; el alto
	ld a,(ix+006h)		;1639   ; las paginas
	call 082afh		;163c   ; -> carg2 copia | copia
	pop af			;163f
	pop bc			;1640
	add a,b			;1641   ; A + el paso
L_1642:
	ret			;1642
anima_pon:		; la animacion HL con A cuadros por paso; sin acabar (0xCA10 = 0)
	ld (0ca11h),a		;1643   ; cuadros por paso
	xor a			;1646   ; sin acabar
	ld (0ca10h),a		;1647
	ld (0ca12h),hl		;164a   ; la lista
	ret			;164d
anima_paso:		; cuenta los cuadros; al llegar, la copia siguiente de la lista (0xCA10 = 1 al acabar)
	xor a			;164e   ; 0xCA14 = 0
	ld (0ca14h),a		;164f
	ld hl,0ca11h		;1652   ; la cuenta...
	dec (hl)			;1655   ; ...menos 1
	ret nz			;1656
	ld a,001h		;1657   ; 0xCA14 = 1: toca
	ld (0ca14h),a		;1659
	call anima_copia		;165c   ; una copia
	ret z			;165f   ; acabo?
	ld (0ca10h),a		;1660
	ret			;1663
anima_paso_todo:		; igual, pero cada paso hace todas sus copias
	xor a			;1664   ; 0xCA14 = 0
	ld (0ca14h),a		;1665
	ld hl,0ca11h		;1668   ; la cuenta...
	dec (hl)			;166b   ; ...menos 1
	ret nz			;166c
	ld a,001h		;166d   ; toca
	ld (0ca14h),a		;166f
	call anima_copias		;1672   ; un paso entero
	ret z			;1675
	ld (0ca10h),a		;1676
	ret			;1679
anima_vuelta:		; igual que anima_paso, pero al acabar vuelve a empezar con la lista que diga la entrada final
	xor a			;167a   ; 0xCA14 = 0
	ld (0ca14h),a		;167b
	ld hl,0ca11h		;167e   ; la cuenta...
	dec (hl)			;1681   ; ...menos 1
	ret nz			;1682
	ld a,001h		;1683   ; toca
	ld (0ca14h),a		;1685
	call anima_copia		;1688   ; una copia
	ret z			;168b   ; no acabo
	ld l,(ix+001h)		;168c   ; la lista...
	ld h,(ix+002h)		;168f
	ld a,(ix+003h)		;1692   ; ...y sus cuadros...
	jr anima_pon		;1695   ; ...otra vez
anima_copia:		; la entrada siguiente de la lista: sus cuadros (0 = fin) y una copia de 7 bytes
	ld ix,(0ca12h)		;1697   ; la lista
	ld a,(ix+000h)		;169b   ; sus cuadros
	and a			;169e   ; 0: fin
	jr z,anima_fin		;169f
	ld (0ca11h),a		;16a1   ; la espera
	inc ix		;16a4
	ld b,001h		;16a6   ; una copia
	call copia_sig		;16a8   ; hecha
	ld (0ca12h),ix		;16ab   ; la siguiente
	xor a			;16af   ; Z: sigue
	ret			;16b0
anima_copias:		; la entrada siguiente: sus cuadros y sus copias (cuantas y 7 bytes cada una)
	ld ix,(0ca12h)		;16b1   ; la lista
	ld a,(ix+000h)		;16b5   ; sus cuadros
	and a			;16b8   ; 0: fin
	jr z,anima_fin		;16b9
	ld (0ca11h),a		;16bb   ; la espera
	inc ix		;16be
	call copias		;16c0   ; las copias
	ld (0ca12h),ix		;16c3   ; la siguiente
	ret			;16c7
anima_fin:		; A = 1, NZ: acabo
	inc a			;16c8
	ret			;16c9
bandas_cero:		; las tres bandas a 0 y R#26 = R#27 = 0
	ld hl,00000h		;16ca   ; a 0...
	ld (0ca25h),hl		;16cd   ; ...la de 0xCA25...
	ld (0ca23h),hl		;16d0   ; ...la de 0xCA23...
	ld (0ca21h),hl		;16d3   ; ...y la de 0xCA21
	ld a,(0c02fh)		;16d6   ; el puerto del VDP...
	inc a			;16d9   ; ...+ 1
	ld c,a			;16da
	xor a			;16db   ; R#26...
	out (c),a		;16dc
	ld a,09ah		;16de
	out (c),a		;16e0
	xor a			;16e2   ; ...y R#27...
	out (c),a		;16e3
	ld a,09bh		;16e5   ; ...a 0
	out (c),a		;16e7
	ret			;16e9
loading3:		; la paleta, LOADING en la pagina 3 y esa pagina a la vista
	call paleta_menus		;16ea   ; la paleta
	ld hl,016f9h		;16ed   ; LOADING...
	call escribe_lista		;16f0   ; ...en la pagina 3
	ld a,003h		;16f3   ; a la vista
	call pagina_vista		;16f5
	ret			;16f8

; ----------------------------------------------------------------------
; DATOS texto_loading3: (100, 96) "LOADING" en la pagina 3 y lo que sigue
;   0x16f9..0x172e  (53 bytes)
DATA_texto_loading3:
	defb 064h,060h,003h,04ch,04fh,041h,044h,049h,04eh,047h,0ffh,047h,03ah,007h,0c0h,01fh	; 16f9  d`.LOADING.G:...
	defb 030h,001h,005h,01fh,030h,001h,004h,078h,0c9h,047h,03ah,007h,0c0h,01fh,0dch,020h	; 1709  0...0..x.G:....
	defb 017h,01fh,0dch,023h,017h,078h,0c9h,006h,001h,0c9h,006h,000h,0c9h,047h,03ah,007h	; 1719  ...#.x.......G:.
	defb 0c0h,01fh,01fh,018h,0dah	; 1729

; ======================================================================
; CODIGO 0x172e..0x1746  (24 bytes)
; ======================================================================


regs_sprites:		; R#5 = 0xEF, R#6 = 0x0F y R#11 = 0 (la tabla 0x1746) y sprites apagados
	call 0819bh		;172e   ; -> carg2 espera_vdp | a que acabe el VDP
	ld b,003h		;1731   ; tres
	ld hl,01746h		;1733   ; la tabla
rs_uno:		; uno
	push bc			;1736
	ld c,(hl)			;1737   ; el registro
	inc hl			;1738
	ld b,(hl)			;1739   ; el valor
	inc hl			;173a
	push hl			;173b
	call 08d95h		;173c   ; -> carg2 escribe_reg | escrito
	pop hl			;173f
	pop bc			;1740
	djnz rs_uno		;1741
	jp 0812bh		;1743   ; -> carg2 apaga_sprites | sin sprites

; ----------------------------------------------------------------------
; DATOS regs_t: (registro, valor): (5, 0xEF), (6, 0x0F), (11, 0)
;   0x1746..0x174c  (6 bytes)
DATA_regs_t:
	defb 005h,0efh,006h,00fh,00bh,000h	; 1746

; ======================================================================
; CODIGO 0x174c..0x176c  (32 bytes)
; ======================================================================


sprites_vram:		; la copia de los sprites (0xC780, 128 bytes) a la tabla de atributos (VRAM 0x7600)
	xor a			;174c   ; 0xFAF6 = 0
	ld (0faf6h),a		;174d
	ld de,07600h		;1750   ; a 0x7600...
	ld hl,0c780h		;1753   ; ...desde 0xC780...
	ld bc,00080h		;1756   ; ...32 sprites
	call 08d08h		;1759   ; -> carg2 ldirvm
	ret			;175c
pantalla_partidas:		; los dibujos de fondo de FULL ENTRY: el grande de 0x176C y los rectangulos de 0x1772
	ld ix,0176ch		;175d   ; el grande
	call dibujo_grande		;1761
	ld ix,01772h		;1764   ; los rectangulos
	call dibujos		;1768
	ret			;176b

; ----------------------------------------------------------------------
; DATOS listas_partidas: las dos listas de dibujos (como las de los menus)
;   0x176c..0x17ad  (65 bytes)
DATA_listas_partidas:
	defb 030h,000h,000h,000h,000h,0ffh,050h,000h,020h,000h,080h,000h,040h,040h,000h,080h	; 176c  0.....P. ...@@..
	defb 040h,040h,040h,000h,080h,080h,040h,040h,000h,080h,0c0h,040h,040h,000h,0c0h,000h	; 177c  @@@...@@...@@...
	defb 014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,040h,014h,040h,002h,000h,000h,02ch	; 178c  .@...,@..@.@...,
	defb 040h,000h,0c0h,080h,014h,040h,002h,000h,000h,02ch,040h,000h,0c0h,0c0h,014h,040h	; 179c  @....@...,@....@
	defb 0ffh	; 17ac

; ======================================================================
; CODIGO 0x17ad..0x17b4  (7 bytes)
; ======================================================================


paleta_menus:		; los colores de los menus (0x17B4)
	ld hl,017b4h		;17ad   ; la lista
	call 0818dh		;17b0   ; -> carg2 paleta_lista
	ret			;17b3

; ----------------------------------------------------------------------
; DATOS colores_menus: los 16 colores (color, rojo-azul, verde) y 0xFF
;   0x17b4..0x17e5  (49 bytes)
DATA_colores_menus:
	defb 000h,003h,001h,001h,000h,000h,002h,023h,002h,003h,045h,004h,004h,056h,005h,005h	; 17b4  .......#..E..V..
	defb 067h,006h,006h,030h,000h,007h,050h,000h,008h,070h,000h,009h,074h,004h,00ah,060h	; 17c4  g..0..P..p..t..`
	defb 003h,00bh,070h,004h,00ch,074h,006h,00dh,004h,003h,00eh,007h,006h,00fh,077h,007h	; 17d4  ..p..t........w.
	defb 0ffh	; 17e4

; ======================================================================
; CODIGO 0x17e5..0x1882  (157 bytes)
; ======================================================================


L_17E5:
	inc ix		;17e5
dibujo_grande:		; lee 32 sectores desde el sector de la lista (IX) a 0x4000 y manda a la VRAM cada dibujo de 256 x 128 (pagina, y, x) hasta un 0xFF
	ld e,(ix+000h)		;17e7   ; el sector
	ld d,(ix+001h)		;17ea
	inc ix		;17ed
	inc ix		;17ef
	push ix		;17f1
	ld hl,02000h		;17f3   ; 32 sectores...
	call 08a33h		;17f6   ; -> carg2 lee_4000_hl | ...a 0x4000
	pop ix		;17f9
	ld hl,04000h		;17fb   ; desde el principio
dg_sig:		; el siguiente
	ld a,(ix+000h)		;17fe
	inc a			;1801   ; 0xFF: fin
	jr z,L_181E		;1802
	inc a			;1804   ; 0xFE: otro sector
	jr z,L_17E5		;1805
	ld a,(ix+000h)		;1807   ; la pagina
	ld e,(ix+001h)		;180a   ; y
	ld d,(ix+002h)		;180d   ; x
	push ix		;1810
	call manda_256x128		;1812   ; lo manda
	pop ix		;1815
	ld bc,00003h		;1817
	add ix,bc		;181a
	jr dg_sig		;181c
L_181E:
	ret			;181e
manda_256x128:		; 8 rectangulos de 64 x 64: cuatro a lo ancho y otra fila de cuatro debajo
	ld b,008h		;181f   ; 8 trozos
L_1821:
	push bc			;1821
	push af			;1822
	push de			;1823
	ld bc,04040h		;1824   ; de 64 x 64
	call 082f3h		;1827   ; -> carg2 manda_bytes
	pop de			;182a
	ld a,d			;182b   ; x + 64...
	add a,040h		;182c
	ld d,a			;182e
	jr nc,L_1835		;182f   ; ...si da la vuelta...
	ld a,e			;1831   ; ...y + 64
	add a,040h		;1832
	ld e,a			;1834
L_1835:
	pop af			;1835
	pop bc			;1836
	djnz L_1821		;1837
	ret			;1839
L_183A:
	inc ix		;183a
dibujos:		; lee los sectores de la lista (IX: sector, cuantos) a 0x4000 y manda a la VRAM cada rectangulo (pagina, y, x, alto, ancho) seguidos, hasta un 0xFF
	ld e,(ix+000h)		;183c   ; el sector...
	ld d,(ix+001h)		;183f
	ld l,000h		;1842
	ld h,(ix+002h)		;1844   ; ...cuantos
	inc ix		;1847
	inc ix		;1849
	inc ix		;184b
	push ix		;184d
	call 08a33h		;184f   ; -> carg2 lee_4000_hl | a 0x4000
	pop ix		;1852
	ld hl,04000h		;1854   ; desde el principio
L_1857:
	ld a,(ix+000h)		;1857   ; el siguiente
	inc a			;185a   ; 0xFF: fin
	jr z,L_187D		;185b
	inc a			;185d   ; 0xFE: otro sector
	jr z,L_183A		;185e
	ld a,(ix+000h)		;1860   ; la pagina
	ld e,(ix+001h)		;1863   ; y
	ld d,(ix+002h)		;1866   ; x
	ld c,(ix+003h)		;1869   ; alto
	ld b,(ix+004h)		;186c   ; ancho
	push ix		;186f
	call 082f3h		;1871   ; -> carg2 manda_bytes | lo manda
	pop ix		;1874
	ld bc,00005h		;1876
	add ix,bc		;1879
	jr L_1857		;187b
L_187D:
	ret			;187d
escribe_lista:		; escribe la lista de textos HL: (x, y, pagina, letras...), 0xFE = otro, 0xFF = fin; con la mascara C = 0xFF
	ld c,0ffh		;187e   ; mascara 0xFF
	jr $+7		;1880   ; a la primera

; ----------------------------------------------------------------------
; DATOS con_mascara: 4 bytes de codigo al que no salta nada del trazado: ld
;   c,0 y a la primera
;   0x1882..0x1886  (4 bytes)
DATA_con_mascara:
	defb 00eh,000h,018h,001h	; 1882

; ======================================================================
; CODIGO 0x1886..0x18a5  (31 bytes)
; ======================================================================


el_sig:		; 0xFE: el siguiente
	inc hl			;1886
escribe_uno:		; (x, y, pagina) y sus letras
	ld d,(hl)			;1887   ; x
	inc hl			;1888
	ld e,(hl)			;1889   ; y
	inc hl			;188a
	ld b,(hl)			;188b   ; la pagina
	inc hl			;188c
escribe_letras:		; letras hasta 0xFF (fin) o 0xFE (otro); las que van desde '0' son el caracter - 0x20 de la fuente
	ld a,(hl)			;188d   ; la letra
	inc a			;188e   ; 0xFF: fin
	ret z			;188f
	inc a			;1890   ; 0xFE: otro
	jr z,el_sig		;1891
	ld a,(hl)			;1893   ; la letra
	inc hl			;1894
	cp 030h		;1895   ; desde '0'...
	jr c,L_189B		;1897
	sub 020h		;1899   ; ...- 0x20
L_189B:
	and c			;189b   ; la mascara
	call pinta_letra		;189c   ; pintada
	ld a,d			;189f   ; x...
	add a,008h		;18a0   ; ...+ 8
	ld d,a			;18a2
	jr escribe_letras		;18a3

; ----------------------------------------------------------------------
; DATOS pinta_opaco: 22 bytes de codigo al que no salta nada del trazado:
;   pinta el caracter tapando lo de debajo
;   0x18a5..0x18bb  (22 bytes)
DATA_pinta_opaco:
	defb 0c5h,0e5h,0d5h,0c5h,0cdh,0e0h,084h,001h,008h,008h,0f1h,087h,087h,0f6h,001h,0cdh	; 18a5  ................
	defb 0afh,082h,0d1h,0e1h,0c1h,0c9h	; 18b5

; ======================================================================
; CODIGO 0x18bb..0x18d3  (24 bytes)
; ======================================================================


pinta_letra:		; el caracter A de la fuente en (D, E) de la pagina B, transparente (LMMM con TIMP)
	push bc			;18bb
	push hl			;18bc
	push de			;18bd
	push bc			;18be
	call 084e0h		;18bf   ; -> carg2 en_fuente | donde esta
	ld bc,00808h		;18c2   ; 8 x 8
	pop af			;18c5   ; la pagina...
	rlca			;18c6   ; ...x 16...
	rlca			;18c7
	rlca			;18c8
	rlca			;18c9
	or 048h		;18ca   ; ...desde la 1 y TIMP
	call 08386h		;18cc   ; -> carg2 copia_logica | copia
	pop de			;18cf
	pop hl			;18d0
	pop bc			;18d1
	ret			;18d2

; ----------------------------------------------------------------------
; DATOS listas_escenas: las listas de copias, tiras y animaciones de las
;   escenas (0x18D3 titulo, 0x18DB-0x18F3 tiras, 0x18FB, 0x1911 y 0x1935
;   animaciones, 0x1959, 0x1962, 0x1A0F y 0x1A1E el parpadeo, 0x1A2D, 0x1A35,
;   0x1A5E, 0x1A7B, 0x1A91, 0x1AA7, 0x1ACB, 0x1AEF)
;   0x18d3..0x1b13  (576 bytes)
DATA_listas_escenas:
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


letras_fin:		; seis letras de 1 bit (desde 0x297C) en color 15, en los sitios de 0x1B37, con 0xFAF6 = 3
	ld a,003h		;1b13   ; la VRAM alta
	ld (0faf6h),a		;1b15
	ld hl,0297ch		;1b18   ; las letras
	ld ix,01b37h		;1b1b   ; donde
	ld b,006h		;1b1f   ; seis
lf_uno:		; una
	push bc			;1b21
	ld e,(ix+000h)		;1b22   ; y...
	ld d,(ix+001h)		;1b25   ; ...x
	ld b,(ix+002h)		;1b28   ; cuantas
	call pinta_15		;1b2b   ; pintadas
	ld de,00003h		;1b2e   ; tres bytes...
	add ix,de		;1b31   ; ...la siguiente
	pop bc			;1b33
	djnz lf_uno		;1b34
	ret			;1b36

; ----------------------------------------------------------------------
; DATOS sitios_letras: 6 sitios (y, x, cuantas)
;   0x1b37..0x1b49  (18 bytes)
DATA_sitios_letras:
	defb 050h,060h,005h,058h,060h,002h,058h,078h,002h,060h,060h,008h,068h,060h,009h,070h	; 1b37  P`.X`.Xx.``.h`.p
	defb 060h,009h	; 1b47

; ======================================================================
; CODIGO 0x1b49..0x1b54  (11 bytes)
; ======================================================================


pinta_15:		; pinta_letras en color 15
	ld c,00fh		;1b49   ; color 15
	jp 083d2h		;1b4b   ; -> carg2 pinta_letras
graba:		; grabar la temporada por su paso (0xCA01, tabla 0x1B54)
	ld a,(0ca01h)		;1b4e   ; el paso
	call 08075h		;1b51   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_graba: 0 = graba (o FULL ENTRY), 1 = elige, 2 = espera y graba
;   0x1b54..0x1b5a  (6 bytes)
DATA_tabla_graba:
	defb 05ah,01bh,028h,01ch,052h,01ch	; 1b54

; ======================================================================
; CODIGO 0x1b5a..0x1d0b  (433 bytes)
; ======================================================================


gr_graba:		; lee el sector 1088; con partida, la pone en su sitio; sin partida, en una nueva (si hay mas de 4 se borran todas; con 4, FULL ENTRY)
	call lee_partidas		;1b5a   ; lee las partidas
	ld a,(0c05ch)		;1b5d   ; la partida...
	dec a			;1b60   ; ...de 0 a 3...
	cp 0ffh		;1b61   ; ...o ninguna?
	jr nz,gr_pon		;1b63
	ld hl,0d200h		;1b65   ; cuantas hay?
	ld a,(hl)			;1b68
	cp 004h		;1b69   ; 4: FULL ENTRY
	jp z,full_entry		;1b6b
	call nc,gr_borra_todas		;1b6e   ; mas de 4: todas a 0
	inc (hl)			;1b71   ; una mas...
	inc a			;1b72   ; ...y es la nuestra
	ld (0c05ch),a		;1b73
	dec a			;1b76
gr_pon:		; la partida A (128 bytes en 0xD201 + A x 128): la carrera siguiente, la carroceria, el color, los puntos del jugador, los ajustes, el nombre, la clasificacion y los puntos de todos; y la graba
	call sitio_partida		;1b77   ; su sitio
	push hl			;1b7a
	ex de,hl			;1b7b   ; a DE
	ld a,(0c039h)		;1b7c   ; +00 la carrera siguiente
	ld (de),a			;1b7f
	inc de			;1b80
	ld a,(0c339h)		;1b81   ; +01 la carroceria
	ld (de),a			;1b84
	inc de			;1b85
	ld a,(0c33ah)		;1b86   ; +02 el color
	ld (de),a			;1b89
	inc de			;1b8a
	ld hl,(0c150h)		;1b8b   ; +03 los puntos...
	ex de,hl			;1b8e
	ld (hl),e			;1b8f   ; ...del jugador
	inc hl			;1b90
	ld (hl),d			;1b91
	ex de,hl			;1b92
	inc de			;1b93
	ld hl,0c350h		;1b94   ; +05 los ajustes...
	ld bc,0000bh		;1b97   ; ...11 bytes
	ldir		;1b9a
	ld hl,0c170h		;1b9c   ; +10 el nombre...
	ld bc,0000ch		;1b9f   ; ...12 letras
	ldir		;1ba2
	pop hl			;1ba4
	ld de,00020h		;1ba5   ; +20...
	add hl,de			;1ba8
	ex de,hl			;1ba9
	ld hl,0c140h		;1baa   ; ...la clasificacion...
	ld bc,00010h		;1bad   ; ...16 bytes
	ldir		;1bb0
	ld hl,0c150h		;1bb2   ; +30 los puntos...
	ld bc,00020h		;1bb5   ; ...16 palabras
	ldir		;1bb8
gr_escribe:		; 0xD200 a 0xD000 y lo graba en el sector 1088 con el BDOS (0x1A: la direccion; 0x30: escribe); acabo
	ld hl,0d200h		;1bba   ; las partidas...
	ld de,0d000h		;1bbd   ; ...a 0xD000...
	ld bc,00200h		;1bc0   ; ...512 bytes
	ldir		;1bc3
	ld hl,00100h		;1bc5   ; un sector...
	ld de,00440h		;1bc8   ; ...el 1088
	push de			;1bcb
	push hl			;1bcc
	ld de,0d000h		;1bcd   ; desde 0xD000...
	ld c,01ah		;1bd0   ; ...0x1A
	call 0890bh		;1bd2   ; -> carg2 bdos
	pop hl			;1bd5
	pop de			;1bd6
	ld c,030h		;1bd7   ; 0x30: escribe
	call 0890bh		;1bd9   ; -> carg2 bdos
gr_acabo:		; 0xCA00 = 1
	ld a,001h		;1bdc   ; acabo
	ld (0ca00h),a		;1bde
	ret			;1be1
gr_borra_todas:		; las 512 bytes de 0xD200 a 0: ninguna partida
	push hl			;1be2
	ld hl,0d200h		;1be3   ; desde 0xD200...
	ld de,0d201h		;1be6
	ld bc,001ffh		;1be9   ; ...512 bytes...
	ld (hl),000h		;1bec   ; ...a 0
	ldir		;1bee
	xor a			;1bf0   ; ninguna
	pop hl			;1bf1
	ret			;1bf2
full_entry:		; las cuatro ocupadas: pantalla limpia, los fondos, FULL ENTRY / DELETE ANY ENTRY NUMBER, las cuatro partidas y la de ahora en una quinta linea, y la flecha en la 1
	call limpia		;1bf3   ; limpia
	call 08116h		;1bf6   ; -> carg2 apaga_pantalla | pantalla negra
	call pantalla_partidas		;1bf9   ; los fondos
	call paleta_menus		;1bfc   ; la paleta
	ld hl,01d1bh		;1bff   ; los textos
	call escribe_lista		;1c02
	ld hl,01df8h		;1c05   ; un dibujo de 16 x 8...
	ld de,030c0h		;1c08   ; ...en (0x30, 0xC0)...
	ld bc,01008h		;1c0b   ; ...de la pagina 0
	xor a			;1c0e
	call 082f3h		;1c0f   ; -> carg2 manda_bytes
	call pinta_partidas		;1c12   ; las partidas
	call sprites_partidas		;1c15   ; la flecha
	ld a,001h		;1c18   ; la 1
	ld (0c05ch),a		;1c1a
	call flecha_partida		;1c1d   ; en su linea
	call 08109h		;1c20   ; -> carg2 enciende_pantalla | pantalla
gr_sig:		; 0xCA01 + 1
	ld hl,0ca01h		;1c23   ; el paso...
	inc (hl)			;1c26   ; ...siguiente
	ret			;1c27
gr_elige:		; arriba o abajo entre las cinco lineas (0xC05C de 1 a 5); un disparo elige
	ld a,(0c007h)		;1c28   ; un disparo?
	and 030h		;1c2b
	jr nz,gr_acepta		;1c2d
	ld a,(0c05ch)		;1c2f   ; la linea...
	dec a			;1c32   ; ...de 0 a 4...
	call arriba_abajo_5		;1c33   ; ...arriba o abajo
	inc a			;1c36   ; ...de 1 a 5
	ld hl,0c05ch		;1c37
	cp (hl)			;1c3a   ; cambio?
	ret z			;1c3b
	ld (hl),a			;1c3c   ; la nueva
	call flecha_partida		;1c3d   ; la flecha
	ld a,010h		;1c40   ; el sonido de mover
	call 09003h		;1c42   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;1c45
gr_acepta:		; el sonido de aceptar y 60 cuadros
	ld a,011h		;1c46   ; el sonido de aceptar
	call 09003h		;1c48   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,03ch		;1c4b   ; 60 cuadros
	ld (0ca02h),a		;1c4d
	jr gr_sig		;1c50
gr_espera:		; la flecha parpadea; luego, si es una de las cuatro, se pisa con la de ahora; la quinta (la de ahora) no se graba
	call flecha_fuera		;1c52   ; la flecha fuera
	ld a,(0c003h)		;1c55   ; el contador de cuadros...
	bit 2,a		;1c58   ; ...en su bit 2...
	call nz,flecha_partida		;1c5a   ; ...la pone
	ld hl,0ca02h		;1c5d   ; la espera
	dec (hl)			;1c60
	ret nz			;1c61
	call flecha_partida		;1c62   ; la flecha
	ld a,(0c05ch)		;1c65   ; la linea...
	dec a			;1c68   ; ...de 0 a 4...
	cp 004h		;1c69   ; ...una de las cuatro?
	jp c,gr_pon		;1c6b   ; si: se pisa
	xor a			;1c6e   ; la quinta: ninguna partida...
	ld (0c05ch),a		;1c6f
	jp gr_acabo		;1c72   ; ...y sin grabar
lee_partidas:		; lee el sector 1088 en 0xD000 y lo corre a 0xD200
	ld hl,00100h		;1c75   ; un sector...
	ld de,00440h		;1c78   ; ...el 1088...
	call 0892bh		;1c7b   ; -> carg2 lee_d000 | ...a 0xD000
	ld hl,0d1ffh		;1c7e   ; y se corre...
	ld de,0d3ffh		;1c81   ; ...a 0xD200...
	ld bc,00200h		;1c84   ; ...entero
	lddr		;1c87
	ret			;1c89
sitio_partida:		; HL = 0xD201 + (A & 3) x 128
	and 003h		;1c8a   ; de 0 a 3...
	rrca			;1c8c   ; ...x 64...
	rrca			;1c8d
	ld h,000h		;1c8e
	ld l,a			;1c90
	add hl,hl			;1c91   ; ...x 128
	ld de,0d201h		;1c92   ; desde 0xD201
	add hl,de			;1c95
	ret			;1c96
pinta_partidas:		; las cuatro partidas en las lineas 160-184 (carrera, puntos y nombre) y la de ahora en la 192
	ld b,004h		;1c97   ; cuatro
	ld hl,0d201h		;1c99   ; la primera
	ld e,0a0h		;1c9c   ; y = 160
pp_una:		; una
	push bc			;1c9e
	ld (0d010h),hl		;1c9f   ; la partida
	ld a,e			;1ca2   ; la y
	ld (0d012h),a		;1ca3
	ld d,0a0h		;1ca6   ; x 0xA0...
	call numero_carrera		;1ca8   ; ...la carrera
	ld hl,(0d010h)		;1cab
	ld bc,00003h		;1cae   ; +03...
	add hl,bc			;1cb1
	ld d,0d8h		;1cb2   ; ...x 0xD8...
	ld a,(0d012h)		;1cb4
	ld e,a			;1cb7
	call puntos		;1cb8   ; ...los puntos
	ld hl,(0d010h)		;1cbb
	ld bc,00010h		;1cbe   ; +10...
	add hl,bc			;1cc1
	ld d,040h		;1cc2   ; ...x 0x40...
	ld a,(0d012h)		;1cc4
	ld e,a			;1cc7
	ld bc,000ffh		;1cc8   ; ...el nombre
	call escribe_letras		;1ccb
	ld a,(0d012h)		;1cce   ; la linea...
	add a,008h		;1cd1   ; ...siguiente
	ld e,a			;1cd3
	ld hl,(0d010h)		;1cd4
	ld bc,00080h		;1cd7   ; +128...
	add hl,bc			;1cda   ; ...la siguiente
	pop bc			;1cdb
	djnz pp_una		;1cdc
	ld hl,0c039h		;1cde   ; la de ahora: la carrera...
	ld de,0a0c0h		;1ce1   ; ...en (0xA0, 0xC0)
	call numero_carrera		;1ce4
	ld hl,0c150h		;1ce7   ; los puntos...
	ld de,0d8c0h		;1cea   ; ...en (0xD8, 0xC0)
	call puntos		;1ced
	ld hl,0c170h		;1cf0   ; el nombre...
	ld de,048c0h		;1cf3   ; ...en (0x48, 0xC0)
	ld bc,000ffh		;1cf6
	call escribe_letras		;1cf9
	ret			;1cfc
flecha_partida:		; el sprite 0 en la linea de la partida 0xC05C (tabla 0x1D0B)
	ld a,(0c05ch)		;1cfd   ; la partida...
	dec a			;1d00   ; ...de 0 a 3
	ld hl,01d0bh		;1d01
	call 08062h		;1d04   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;1d07   ; al sprite 0
	ret			;1d0a

; ----------------------------------------------------------------------
; DATOS flecha_lineas (tramo): (y, x) de las cinco lineas: y 0xA0 a 0xC0 de 8
;   en 8 con x 0x28
;   0x1d0b..0x1d15  (10 bytes)  de 0x1d0b..0x1d1b (16 bytes)
DATA_flecha_lineas:
	defb 0a0h,028h,0a8h,028h,0b0h,028h,0b8h,028h,0c0h,028h	; 1d0b  .(.(.(.(.(

; ======================================================================
; CODIGO 0x1d15..0x1d1b  (6 bytes)
; ======================================================================


flecha_fuera:		; el sprite 0 fuera de la vista
	ld hl,0c780h		;1d15   ; y 0xE0
	ld (hl),0e0h		;1d18
	ret			;1d1a

; ----------------------------------------------------------------------
; DATOS texto_full: (48, 136) "FULL ENTRY", (64, 144) "DELETE ANY ENTRY
;   NUMBER", las lineas "1" a "4" con "R." y "P." y una quinta solo con "R." y
;   "P."
;   0x1d1b..0x1d94  (121 bytes)
DATA_texto_full:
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


arriba_abajo_5:		; A - 1 con arriba y A + 1 con abajo (0xC007), dando la vuelta en 5
	ld b,a			;1d94   ; el valor
	ld a,(0c007h)		;1d95   ; el mando
	rra			;1d98   ; arriba?
	jr nc,L_1D9C		;1d99
	dec b			;1d9b   ; menos 1
L_1D9C:
	rra			;1d9c   ; abajo?
	jr nc,L_1DA0		;1d9d
	inc b			;1d9f   ; mas 1
L_1DA0:
	ld a,b			;1da0
	and a			;1da1   ; menos de 0?
	jp p,L_1DA7		;1da2
	ld a,004h		;1da5   ; a la 4
L_1DA7:
	cp 005h		;1da7   ; pasado?
	jr c,L_1DAC		;1da9
	xor a			;1dab   ; a la 0
L_1DAC:
	ret			;1dac
sprites_partidas:		; el dibujo 0 (0x1DD8, la flecha) a VRAM 0x7800 y el sprite 0
	xor a			;1dad   ; 0xFAF6 = 0
	ld (0faf6h),a		;1dae
	ld hl,01dd8h		;1db1   ; desde 0x1DD8...
	ld de,07800h		;1db4   ; ...a 0x7800...
	ld bc,00020h		;1db7   ; ...un dibujo
	call 08d08h		;1dba   ; -> carg2 ldirvm
sprite0:		; el sprite 0 (0x1DD4: fuera de la vista, dibujo 0) a la copia y sus 16 lineas en color 15
	ld hl,01dd4h		;1dbd   ; desde 0x1DD4...
	ld de,0c780h		;1dc0   ; ...al sprite 0...
	ld bc,00004h		;1dc3   ; ...4 bytes
	ldir		;1dc6
	ld hl,07400h		;1dc8   ; sus colores...
	ld bc,00010h		;1dcb   ; ...16 lineas...
	ld a,00fh		;1dce   ; ...color 15
	call 08d1bh		;1dd0   ; -> carg2 rellena_vram
	ret			;1dd3

; ----------------------------------------------------------------------
; DATOS sprite_partidas: el sprite 0 (y 0xE0, x 0, dibujo 0), el dibujo 0 de
;   los sprites (la flecha, 32 bytes) y un dibujo de 16 x 8 (64 bytes) que se
;   pone en (0x30, 0xC0), al principio de la quinta linea
;   0x1dd4..0x1e38  (100 bytes)
DATA_sprite_partidas:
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


puntos:		; tres cifras BCD (las centenas en HL + 1 y las dos de HL) en (D, E), sin ceros a la izquierda
	inc hl			;1e38   ; la alta primero
	ld b,003h		;1e39   ; tres cifras
	ld c,000h		;1e3b   ; en blanco hasta la primera que no sea 0
	jp L_1E4F		;1e3d

; ----------------------------------------------------------------------
; DATOS c_cero: ld c,0: dos bytes que no se ejecutan
;   0x1e40..0x1e42  (2 bytes)
DATA_c_cero:
	defb 00eh,000h	; 1e40

; ======================================================================
; CODIGO 0x1e42..0x1ed8  (150 bytes)
; ======================================================================


cifras_par:		; las dos de un byte
	dec b			;1e42   ; la ultima?
	jr nz,dos_cifras		;1e43
	ld c,0ffh		;1e45   ; ...el 0 se pinta
dos_cifras:		; las dos cifras BCD de (HL) en (D, E), en blanco los ceros de la izquierda (C = 0) hasta la ultima
	ld a,(hl)			;1e47
	rra			;1e48   ; la alta
	rra			;1e49
	rra			;1e4a
	rra			;1e4b
	call cifra		;1e4c
L_1E4F:
	ld a,(hl)			;1e4f   ; la baja
	dec b			;1e50   ; la ultima?
	jr nz,L_1E55		;1e51
	ld c,0ffh		;1e53   ; si: el 0 se pinta
L_1E55:
	inc b			;1e55
	call cifra		;1e56   ; pintada
	dec hl			;1e59   ; el byte de antes
	djnz cifras_par		;1e5a
	ret			;1e5c
cifra:		; la cifra A (0x10 + A en la fuente: '0'-'9'); en blanco si es un 0 de la izquierda (C = 0)
	and 00fh		;1e5d   ; la cifra
	jr z,L_1E63		;1e5f   ; 0: sigue la mascara
	ld c,0ffh		;1e61   ; las de despues se pintan
L_1E63:
	add a,010h		;1e63   ; su caracter
	and c			;1e65   ; la mascara
	push bc			;1e66
	ld b,000h		;1e67   ; pagina 0
	call pinta_letra		;1e69   ; pintada
	pop bc			;1e6c
	ld a,d			;1e6d   ; x...
	add a,008h		;1e6e   ; ...+ 8
	ld d,a			;1e70
	ret			;1e71
numero_carrera:		; el byte (HL) (de 0 a 15) pasado a BCD en 0xD000 y sus dos cifras
	ld a,(hl)			;1e72   ; el numero
	add a,000h		;1e73   ; a BCD...
	daa			;1e75
	ld hl,0d000h		;1e76   ; ...en 0xD000
	ld (hl),a			;1e79
	ld c,000h		;1e7a   ; en blanco...
	ld a,(hl)			;1e7c   ; ...la alta si es 0
	rra			;1e7d
	rra			;1e7e
	rra			;1e7f
	rra			;1e80
	and 00fh		;1e81
	jr z,L_1E87		;1e83
	ld c,0ffh		;1e85
L_1E87:
	call cifra_b		;1e87   ; la alta
	ld a,(hl)			;1e8a   ; la baja...
	and 00fh		;1e8b
	ld c,0ffh		;1e8d   ; ...siempre
cifra_b:		; el caracter 0x10 + A con la mascara C en (D, E) de la pagina 0 y x + 8
	add a,010h		;1e8f   ; su caracter
	and c			;1e91   ; la mascara
	ld b,000h		;1e92   ; pagina 0
	call pinta_letra		;1e94   ; pintada
	ld a,d			;1e97   ; x...
	add a,008h		;1e98   ; ...+ 8
	ld d,a			;1e9a
	ret			;1e9b
borra_temporada:		; tras la ultima carrera, la partida de la temporada (0xC05C) se deja sin carrera ni puntos y se graba
	ld a,(0c05ch)		;1e9c   ; la partida
	and a			;1e9f   ; ninguna: nada
	ret z			;1ea0
	call lee_partidas		;1ea1   ; lee las partidas
	ld a,(0d200h)		;1ea4   ; cuantas
	ld hl,0c05ch		;1ea7
	cp (hl)			;1eaa   ; existe?
	ret c			;1eab
	ld a,(0c05ch)		;1eac   ; la partida...
	dec a			;1eaf   ; ...de 0 a 3
	call sitio_partida		;1eb0   ; su sitio
	push hl			;1eb3
	pop ix		;1eb4
	xor a			;1eb6   ; 0...
	ld (ix+000h),a		;1eb7   ; ...la carrera
	ld (ix+003h),a		;1eba   ; ...y los puntos
	ld (ix+004h),a		;1ebd
	ld de,00020h		;1ec0   ; +20...
	add hl,de			;1ec3
	ld e,l			;1ec4   ; ...la clasificacion y los puntos...
	ld d,h			;1ec5
	inc de			;1ec6
	ld bc,0002fh		;1ec7   ; ...48 bytes...
	ld (hl),000h		;1eca   ; ...a 0
	ldir		;1ecc
	call gr_escribe		;1ece   ; y la graba
	ret			;1ed1
tablas:		; las tablas por su paso (0xC027, tabla 0x1ED8)
	ld a,(0c027h)		;1ed2   ; el paso
	call 08075h		;1ed5   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_tablas: 0 = pinta, 1 = resultados, 2 = espera, 3 = campeonato, 4
;   = NEXT RACE o GAME END, 5 = espera, 6 = BATTLE: disco A, 7 = espera, 8 =
;   acaba
;   0x1ed8..0x1eea  (18 bytes)
DATA_tabla_tablas:
	defb 0eah,01eh,055h,01fh,05ah,020h,068h,020h,0c3h,020h,0c9h,020h,0f3h,020h,0e1h,020h	; 1ed8  ..U.Z h . . . .
	defb 0eeh,020h	; 1ee8

; ======================================================================
; CODIGO 0x1eea..0x1fac  (194 bytes)
; ======================================================================


tb_pinta:		; limpia, la pantalla normal, la fuente, el dibujo del circuito, sus colores, su marco, el jugador en su puesto del orden de la carrera, el nombre cerrado y lee_extra 9
	call limpia		;1eea   ; limpia
	ld de,(0c02eh)		;1eed   ; los puertos del VDP...
	inc d			;1ef1   ; ...+ 1
	inc e			;1ef2
	ld c,d			;1ef3
	di			;1ef4   ; sin interrupciones
	ld a,(0f3dfh)		;1ef5   ; R#0...
	res 4,a		;1ef8   ; ...sin la interrupcion de linea
	out (c),a		;1efa
	ld (0f3dfh),a		;1efc   ; tambien en la copia
	ld a,080h		;1eff
	out (c),a		;1f01
	ld a,01fh		;1f03   ; R#2 = 0x1F
	out (c),a		;1f05
	ld a,082h		;1f07
	out (c),a		;1f09
	ld a,002h		;1f0b   ; R#25 = 2
	out (c),a		;1f0d
	ld a,099h		;1f0f
	out (c),a		;1f11
	call 087d2h		;1f13   ; -> carg2 scroll_a_0 | R#26 = R#27 = 0
	ld hl,00000h		;1f16   ; sin desplazamiento
	ld (0c022h),hl		;1f19
	ld hl,0867bh		;1f1c   ; el gestor de cada cuadro
	ld (0c016h),hl		;1f1f
	ei			;1f22   ; con interrupciones
	ld hl,000c0h		;1f23   ; desde (0, 0xC0)...
	ld bc,00040h		;1f26   ; ...256 x 64...
	xor a			;1f29   ; ...a 0...
	ld d,001h		;1f2a   ; ...en la pagina 1
	call 08273h		;1f2c   ; -> carg2 rellena
	call dibujo_circuito		;1f2f   ; el dibujo del circuito
	call colores_circuito		;1f32   ; sus colores
	call marco		;1f35   ; su marco
	call 08e58h		;1f38   ; -> carg2 fuente_15 | la fuente
	xor a			;1f3b   ; 0xFAF6 = 0
	ld (0faf6h),a		;1f3c
	call mete_jugador		;1f3f   ; el jugador en su puesto
	ld a,0ffh		;1f42   ; el nombre cerrado (0xC17B = 0xFF)
	ld (0c17bh),a		;1f44
	ld a,009h		;1f47   ; lee_extra 9
	call 0897dh		;1f49   ; -> carg2 lee_extra
	xor a			;1f4c   ; 0xC0A7 = 0
	ld (0c0a7h),a		;1f4d
tb_sig:		; 0xC027 + 1
	ld hl,0c027h		;1f50   ; el paso...
	inc (hl)			;1f53   ; ...siguiente
	ret			;1f54
tb_resultados:		; el primer cuadro la musica 6; luego las cajas y, en BATTLE, YOU WON THE BATTLE, YOU ARE DEFEATED o RETIRE con los tiempos; si no, RESULT, RANKING y POINT con los seis primeros, el jugador y sus tiempos
	ld hl,0c0a7h		;1f55   ; la primera vez?
	ld a,(hl)			;1f58
	and a			;1f59
	jr nz,L_1F63		;1f5a
	inc (hl)			;1f5c   ; ya no
	ld a,006h		;1f5d   ; la musica 6
	call 09003h		;1f5f   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;1f62
L_1F63:
	call cajas		;1f63   ; las cajas
	ld a,(0c047h)		;1f66   ; el modo...
	cp 003h		;1f69   ; ...BATTLE?
	jr z,tb_batalla		;1f6b
	ld hl,023a5h		;1f6d   ; RESULT, BEST LAP, TOTAL TIME
	call 08476h		;1f70   ; -> carg2 escribe
	ld hl,02410h		;1f73   ; RANKING, POINT
	call 08476h		;1f76   ; -> carg2 escribe | los seis primeros
	call nombres_seis		;1f79   ; el jugador
	call puesto_jugador		;1f7c   ; sus tiempos
	call tiempos		;1f7f
	jr tb_sig		;1f82
tb_batalla:		; YOU WON THE BATTLE (0xC446 = 0) o YOU ARE DEFEATED; RETIRE si se retiro (0xC19A = 14); YOUR RESULT y OPPONENT con los tiempos, y al paso 6
	ld a,(0c446h)		;1f84   ; gano?
	and a			;1f87
	ld hl,01fach		;1f88   ; YOU WON THE BATTLE
	jr z,L_1F90		;1f8b
	ld hl,01fc1h		;1f8d   ; YOU ARE DEFEATED
L_1F90:
	ld a,(0c19ah)		;1f90   ; se retiro?
	cp 00eh		;1f93
	jr nz,L_1F9A		;1f95
	ld hl,021a8h		;1f97   ; RETIRE
L_1F9A:
	call 08476h		;1f9a   ; -> carg2 escribe | escrito
	ld hl,01fd4h		;1f9d   ; YOUR RESULT, OPPONENT
	call 08476h		;1fa0   ; -> carg2 escribe
	call tiempos_batalla		;1fa3   ; los tiempos
	ld a,006h		;1fa6   ; al paso 6
	ld (0c027h),a		;1fa8
	ret			;1fab

; ----------------------------------------------------------------------
; DATOS textos_batalla: (24, 32) "YOU WON THE BATTLE" y "YOU ARE DEFEATED";
;   YOUR RESULT (TIME, BEST LAP), OPPONENT (TIME, BEST LAP) y PLEASE SET DISK
;   A AND PUSH SPACE
;   0x1fac..0x205a  (174 bytes)
DATA_textos_batalla:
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


tb_espera:		; un disparo: el sonido de aceptar y al paso siguiente
	ld a,(0c007h)		;205a   ; un disparo?
	and 030h		;205d
	ret z			;205f
	ld a,011h		;2060   ; el sonido de aceptar
	call 09003h		;2062   ; -> son2fm entrada_pide o son2 entrada_pide
	jp tb_sig		;2065
tb_campeonato:		; WORLD CHAMPIONSHIP: borra la tabla, los puntos de la carrera a cada uno, la clasificacion por puntos, los seis primeros con sus puntos, el jugador y NEXT RACE / GAME END (o PUSH SPACE tras la ultima)
	ld hl,01820h		;2068   ; desde (0x18, 0x20)...
	ld bc,09050h		;206b   ; ...0x90 x 0x50...
	xor a			;206e   ; ...a 0
	ld d,a			;206f
	call 08273h		;2070   ; -> carg2 rellena
	ld hl,01878h		;2073   ; desde (0x18, 0x78)...
	ld bc,09040h		;2076   ; ...0x90 x 0x40...
	xor a			;2079   ; ...a 0
	ld d,a			;207a
	call 08273h		;207b   ; -> carg2 rellena
	ld hl,023ech		;207e   ; NEXT RACE, GAME END
	ld a,(0c039h)		;2081   ; la ultima?
	cp 00fh		;2084
	jr nz,L_208B		;2086
	ld hl,02403h		;2088   ; PUSH SPACE
L_208B:
	call 08476h		;208b   ; -> carg2 escribe
	ld hl,023d4h		;208e   ; WORLD CHAMPIONSHIP
	call 08476h		;2091   ; -> carg2 escribe
	ld hl,02410h		;2094   ; RANKING, POINT
	call 08476h		;2097   ; -> carg2 escribe
	ld hl,0243ah		;209a   ; sin la columna 9 6 4 3 2 1
	call 0847ah		;209d   ; -> carg2 borra_texto
	call suma_puntos		;20a0   ; los puntos de la carrera
	call ordena		;20a3   ; la clasificacion por puntos
	call nombres_seis		;20a6   ; los seis primeros
	call puntos_seis		;20a9   ; sus puntos
	call jugador_campeonato		;20ac   ; el jugador
	ld a,(0c058h)		;20af   ; la flecha
	call flecha_sigue		;20b2
	ld a,(0c039h)		;20b5   ; la ultima?
	cp 00fh		;20b8   ; no: al paso 4
	jp nz,tb_sig		;20ba
	ld a,005h		;20bd   ; si: al paso 5
	ld (0c027h),a		;20bf
	ret			;20c2
tb_sigue:		; arriba o abajo eligen NEXT RACE o GAME END; un disparo acepta
	call elige_sigue		;20c3   ; el mando
	ret nc			;20c6   ; sin disparo
	jr tb_acepta		;20c7
tb_espera2:		; un disparo acepta
	ld a,(0c007h)		;20c9   ; un disparo?
	and 030h		;20cc
	jr nz,tb_acepta		;20ce
	ret			;20d0
tb_acepta:		; el sonido de aceptar, 60 cuadros y al paso 7
	ld a,011h		;20d1   ; el sonido de aceptar
	call 09003h		;20d3   ; -> son2fm entrada_pide o son2 entrada_pide
	ld hl,0c004h		;20d6   ; 60 cuadros
	ld (hl),03ch		;20d9
	ld hl,0c027h		;20db   ; al paso 7
	ld (hl),007h		;20de
	ret			;20e0
tb_cuenta:		; los 60 cuadros
	ld hl,0c004h		;20e1   ; la cuenta
	dec (hl)			;20e4
	ret nz			;20e5
tb_musica:		; la musica 1 y al paso siguiente
	ld a,001h		;20e6   ; la musica 1
	call 09003h		;20e8   ; -> son2fm entrada_pide o son2 entrada_pide
	jp tb_sig		;20eb
tb_acaba:		; 0xC028 = 0: las tablas acabaron
	xor a			;20ee
	ld (0c028h),a		;20ef   ; acabaron
	ret			;20f2
tb_disco:		; en BATTLE: con un disparo, la musica 1 y mira que este el disco A
	ld a,(0c007h)		;20f3   ; un disparo?
	and 030h		;20f6
	ret z			;20f8
	ld a,001h		;20f9   ; la musica 1
	call 09003h		;20fb   ; -> son2fm entrada_pide o son2 entrada_pide
	call 08116h		;20fe   ; -> carg2 apaga_pantalla | pantalla negra
	ld a,031h		;2101   ; el disco 1...
	ld (0c08fh),a		;2103
	call 08f8bh		;2106   ; -> carg2 que_disco | ...es el puesto?
	ld a,(0c08eh)		;2109   ; no?
	and a			;210c
	jr z,tb_musica		;210d   ; si: sigue
	jp 08109h		;210f   ; -> carg2 enciende_pantalla | no: pantalla y a esperar
elige_sigue:		; arriba o abajo cambian 0xC058 (1 = NEXT RACE, 0 = GAME END) y la flecha; acarreo con un disparo
	ld a,(0c007h)		;2112   ; algo pulsado?
	and 03fh		;2115
	ret z			;2117
	ld c,a			;2118   ; guardado
	and 030h		;2119   ; un disparo?
	jr nz,elige_disparo		;211b
	ld a,c			;211d   ; arriba o abajo...
	and 003h		;211e   ; ...uno solo?
	ret pe			;2120
	ld a,010h		;2121   ; el sonido de mover
	call 09003h		;2123   ; -> son2fm entrada_pide o son2 entrada_pide
	ld hl,0c058h		;2126   ; 0xC058...
	ld a,(hl)			;2129
	inc a			;212a   ; ...cambia
	and 001h		;212b
	ld (hl),a			;212d
flecha_sigue:		; la flecha en NEXT RACE (0xC058 = 1) o en GAME END
	ld hl,02144h		;212e   ; en GAME END
	and a			;2131   ; NEXT RACE?
	jr z,L_2137		;2132
	ld hl,0213ch		;2134   ; en NEXT RACE
L_2137:
	jp 08476h		;2137   ; -> carg2 escribe | escrita
elige_disparo:		; acarreo: disparo
	scf			;213a
	ret			;213b

; ----------------------------------------------------------------------
; DATOS flechas_sigue: la flecha (el caracter '?') en (52, 152) o en (52,
;   168), con un blanco en la otra
;   0x213c..0x214c  (16 bytes)
DATA_flechas_sigue:
	defb 034h,098h,03fh,0feh,034h,0a8h,000h,0ffh,034h,098h,000h,0feh,034h,0a8h,03fh,0ffh	; 213c  4.?.4...4...4.?.

; ======================================================================
; CODIGO 0x214c..0x21a1  (85 bytes)
; ======================================================================


tiempos:		; la mejor vuelta (0xC43E, 3 bytes BCD) en la linea de BEST LAP (y 0x90), o el texto de 0x21A1 si es 0x99; el tiempo total (0xC182) en la de TOTAL TIME (y 0xA8), o el de 0x21AA si es 0xFF (retirado)
	ld de,04090h		;214c   ; en (0x40, 0x90)
	ld hl,0c43eh		;214f   ; la mejor vuelta
	ld a,(hl)			;2152
	cp 099h		;2153   ; 0x99: ninguna
	jr z,sin_mejor		;2155
	ld bc,001ffh		;2157   ; el primer byte
	call 080c9h		;215a   ; -> carg2 bcd_par
	ld de,05890h		;215d   ; el segundo...
	ld b,001h		;2160
	call 080c9h		;2162   ; -> carg2 bcd_par
	ld de,07090h		;2165   ; ...y el tercero
	ld b,001h		;2168
	call 080c9h		;216a   ; -> carg2 bcd_par
	jr tiempo_total		;216d
sin_mejor:		; sin mejor vuelta: el texto de 0x21A1
	ld hl,021a1h		;216f   ; el texto
	ld c,0ffh		;2172
	call 08480h		;2174   ; -> carg2 bucle_texto
tiempo_total:		; el tiempo total (0xC182), o el texto de 0x21AA si es 0xFF
	ld hl,0c182h		;2177   ; el tiempo total
	ld a,(hl)			;217a
	inc a			;217b   ; 0xFF: retirado
	jr z,sin_total		;217c
	ld de,040a8h		;217e   ; el primer byte
	ld b,001h		;2181
	call 080c9h		;2183   ; -> carg2 bcd_par
	ld de,058a8h		;2186   ; el segundo...
	ld b,001h		;2189
	call 080c9h		;218b   ; -> carg2 bcd_par
	ld de,070a8h		;218e   ; ...y el tercero
	ld b,001h		;2191
	jp 080c9h		;2193   ; -> carg2 bcd_par
sin_total:		; sin tiempo total: el texto de 0x21AA
	ld de,040a8h		;2196   ; en (0x40, 0xA8)
	ld hl,021aah		;2199
	ld c,0ffh		;219c
	jp 08480h		;219e   ; -> carg2 bucle_texto

; ----------------------------------------------------------------------
; DATOS textos_sin: los textos de sin tiempo y sin vuelta, y "RETIRE" (24, 32)
;   0x21a1..0x21b1  (16 bytes)
DATA_textos_sin:
	defb 000h,000h,000h,000h,000h,000h,0ffh,018h,020h,052h,045h,054h,049h,052h,045h,0ffh	; 21a1  ........ RETIRE.

; ======================================================================
; CODIGO 0x21b1..0x2327  (374 bytes)
; ======================================================================


tiempos_batalla:		; los tiempos del jugador y los del otro
	call tb_jugador		;21b1   ; el jugador
	call tb_otro		;21b4   ; el otro
	ret			;21b7
tb_jugador:		; la mejor vuelta (0xC43E) en la linea BEST LAP (y 0x40) y el tiempo (0xC182) en la de TIME (y 0x38), o sin tiempo
	ld hl,0c43eh		;21b8   ; la mejor vuelta
	ld de,06840h		;21bb   ; el primer byte
	ld bc,001ffh		;21be
	call 080c9h		;21c1   ; -> carg2 bcd_par
	ld de,08040h		;21c4   ; el segundo...
	ld b,001h		;21c7
	call 080c9h		;21c9   ; -> carg2 bcd_par
	ld de,09840h		;21cc   ; ...y el tercero
	ld b,001h		;21cf
	call 080c9h		;21d1   ; -> carg2 bcd_par
	ld hl,0c182h		;21d4   ; el tiempo
	ld a,(hl)			;21d7
	inc a			;21d8   ; retirado?
	jr z,tj_sin		;21d9
	ld de,06838h		;21db   ; el primer byte
	ld b,001h		;21de
	call 080c9h		;21e0   ; -> carg2 bcd_par
	ld de,08038h		;21e3   ; el segundo...
	ld b,001h		;21e6
	call 080c9h		;21e8   ; -> carg2 bcd_par
	ld de,09838h		;21eb   ; ...y el tercero
	ld b,001h		;21ee
	call 080c9h		;21f0   ; -> carg2 bcd_par
	ret			;21f3
tj_sin:		; sin tiempo
	ld de,06838h		;21f4
	ld hl,021aah		;21f7
	ld c,0ffh		;21fa
	jp 08480h		;21fc   ; -> carg2 bucle_texto
tb_otro:		; los del otro ordenador: la mejor vuelta (0xC1E2) en y 0x60 y el tiempo (0xC1E5) en y 0x58
	ld hl,0c1e2h		;21ff   ; su mejor vuelta
	ld de,06860h		;2202   ; el primer byte
	ld bc,001ffh		;2205
	call 080c9h		;2208   ; -> carg2 bcd_par
	ld de,08060h		;220b   ; el segundo...
	ld b,001h		;220e
	call 080c9h		;2210   ; -> carg2 bcd_par
	ld de,09860h		;2213   ; ...y el tercero
	ld b,001h		;2216
	call 080c9h		;2218   ; -> carg2 bcd_par
	ld hl,0c1e5h		;221b   ; su tiempo
	ld a,(hl)			;221e
	inc a			;221f   ; retirado?
	jr z,to_sin		;2220
	ld de,06858h		;2222   ; el primer byte
	ld b,001h		;2225
	call 080c9h		;2227   ; -> carg2 bcd_par
	ld de,08058h		;222a   ; el segundo...
	ld b,001h		;222d
	call 080c9h		;222f   ; -> carg2 bcd_par
	ld de,09858h		;2232   ; ...y el tercero
	ld b,001h		;2235
	call 080c9h		;2237   ; -> carg2 bcd_par
	ret			;223a
to_sin:		; sin tiempo
	ld de,06858h		;223b
	ld hl,021aah		;223e
	ld c,0ffh		;2241
	jp 08480h		;2243   ; -> carg2 bucle_texto
puesto_jugador:		; si el puesto (0xC103) es del 7 en adelante, el puesto en (0x18, 0x78); y el nombre
	ld a,(0c103h)		;2246   ; el puesto...
	inc a			;2249   ; ...0xFF?
	jr z,nombre_jugador		;224a
	ld hl,0c103h		;224c   ; el puesto
	ld a,(hl)			;224f
	cp 007h		;2250   ; 7 o mas?
	ret c			;2252
	ld b,001h		;2253   ; su numero...
	ld de,01878h		;2255   ; ...en (0x18, 0x78)
	call 080c7h		;2258   ; -> carg2 pinta_bcd
nombre_jugador:		; el nombre (0xC170) en (0x30, 0x78)
	ld hl,0c170h		;225b   ; el nombre
	ld de,03078h		;225e   ; en (0x30, 0x78)
	ld c,0ffh		;2261
	call 08480h		;2263   ; -> carg2 bucle_texto
	ret			;2266
jugador_campeonato:		; borra la linea; si el jugador va del 7 en adelante en la clasificacion, su nombre, sus puntos y su puesto
	ld hl,01878h		;2267   ; desde (0x18, 0x78)...
	ld bc,09008h		;226a   ; ...0x90 x 8...
	xor a			;226d   ; ...a 0
	ld d,a			;226e
	call 08273h		;226f   ; -> carg2 rellena
	call puesto_en_clasif		;2272   ; su puesto
	ld a,c			;2275
	cp 007h		;2276   ; 7 o mas?
	ret c			;2278
	push bc			;2279
	call nombre_jugador		;227a   ; el nombre
	ld hl,0c150h		;227d   ; sus puntos...
	ld de,09078h		;2280   ; ...en (0x90, 0x78)
	ld b,001h		;2283
	call 080c7h		;2285   ; -> carg2 pinta_bcd
	pop bc			;2288
	ld a,(0c150h)		;2289   ; tiene puntos?
	and a			;228c
	ret z			;228d
	ld hl,0d040h		;228e   ; su puesto...
	ld (hl),c			;2291
	ld de,01878h		;2292   ; ...en (0x18, 0x78)
	ld b,001h		;2295
	jp 080c7h		;2297   ; -> carg2 pinta_bcd
puesto_en_clasif:		; C = el puesto (BCD, desde 1) del jugador (el piloto 0) en la clasificacion 0xC140
	ld hl,0c140h		;229a   ; la clasificacion
	ld b,010h		;229d   ; 16
	ld c,001h		;229f   ; desde el 1
pc_uno:		; uno
	ld a,(hl)			;22a1   ; el piloto
	and a			;22a2   ; el 0: es el jugador
	ret z			;22a3
	inc hl			;22a4
	ld a,c			;22a5   ; el puesto...
	add a,001h		;22a6   ; ...+ 1...
	daa			;22a8   ; ...en BCD
	ld c,a			;22a9
	djnz pc_uno		;22aa
	ret			;22ac
puntos_seis:		; los puntos de los seis primeros (0xD000, dos bytes cada uno) en x 0x80, de abajo arriba
	ld hl,0d00bh		;22ad   ; desde el sexto
	ld de,08068h		;22b0   ; (0x80, 0x68)
	ld b,006h		;22b3   ; seis
L_22B5:
	push bc			;22b5
	push de			;22b6
	ld b,002h		;22b7   ; dos bytes
	call 080c7h		;22b9   ; -> carg2 pinta_bcd | pintados
	pop de			;22bc
	ld a,e			;22bd   ; la linea...
	sub 008h		;22be   ; ...de arriba
	ld e,a			;22c0
	pop bc			;22c1
	djnz L_22B5		;22c2
	ret			;22c4
ordena:		; la clasificacion por puntos: de 144 (BCD) a 0, cada piloto con esos puntos se pone el siguiente en 0xC140, y sus puntos en 0xD000
	ld c,000h		;22c5   ; ninguno puesto
	ld de,00144h		;22c7   ; desde 144
or_puntos:		; los 16 pilotos con estos puntos
	ld hl,0c150h		;22ca   ; los puntos
	ld b,010h		;22cd   ; 16
or_uno:		; uno
	ld a,(hl)			;22cf   ; el byte bajo...
	inc hl			;22d0
	cp e			;22d1   ; ...igual?
	jr nz,or_sig		;22d2
	ld a,(hl)			;22d4   ; el alto...
	cp d			;22d5   ; ...igual?
	jr nz,or_sig		;22d6
	call or_pon		;22d8   ; se pone
	ld a,c			;22db   ; ya los 16?
	cp 010h		;22dc
	ret nc			;22de
or_sig:		; el piloto siguiente; acabados, un punto menos (BCD)
	inc hl			;22df
	djnz or_uno		;22e0   ; el siguiente
	ld a,e			;22e2   ; un punto...
	sub 001h		;22e3   ; ...menos...
	daa			;22e5   ; ...en BCD
	ld e,a			;22e6
	jr nc,or_puntos		;22e7
	dec d			;22e9   ; la centena
	jr or_puntos		;22ea
or_pon:		; el piloto 16 - B al puesto C, sus puntos a 0xD000 + C x 2
	push hl			;22ec
	ld a,c			;22ed   ; el puesto
	ld hl,0c140h		;22ee   ; en la clasificacion
	call 0806bh		;22f1   ; -> carg2 suma_hl
	ld a,010h		;22f4   ; el piloto...
	sub b			;22f6   ; ...16 - B
	ld (hl),a			;22f7
	ld hl,0d000h		;22f8   ; sus puntos...
	ld a,c			;22fb   ; ...en 0xD000 + puesto x 2
	add a,a			;22fc
	call 0806bh		;22fd   ; -> carg2 suma_hl
	ld (hl),e			;2300
	inc hl			;2301
	ld (hl),d			;2302
	pop hl			;2303
	inc c			;2304   ; un puesto mas
	ret			;2305
suma_puntos:		; 9, 6, 4, 3, 2 y 1 puntos (BCD, tabla 0x2327) a los seis primeros de la carrera (0xC140)
	ld b,006h		;2306   ; seis
	ld de,0c140h		;2308   ; el orden de la carrera
	exx			;230b
	ld hl,02327h		;230c   ; los puntos
	exx			;230f
sp_uno:		; uno
	ld hl,0c150h		;2310   ; los puntos...
	ld a,(de)			;2313   ; ...del piloto...
	add a,a			;2314   ; ...x 2
	call 0806bh		;2315   ; -> carg2 suma_hl
	exx			;2318
	ld a,(hl)			;2319   ; los de su puesto
	inc hl			;231a
	exx			;231b
	add a,(hl)			;231c   ; sumados...
	daa			;231d   ; ...en BCD
	ld (hl),a			;231e
	jr nc,sp_sig		;231f   ; sin acarreo?
	inc hl			;2321   ; la centena
	inc (hl)			;2322
sp_sig:		; el siguiente
	inc de			;2323
	djnz sp_uno		;2324
	ret			;2326

; ----------------------------------------------------------------------
; DATOS puntos_puesto: 9, 6, 4, 3, 2 y 1: el reparto de la Formula 1 de 1988
;   0x2327..0x232d  (6 bytes)
DATA_puntos_puesto:
	defb 009h,006h,004h,003h,002h,001h	; 2327

; ======================================================================
; CODIGO 0x232d..0x238b  (94 bytes)
; ======================================================================


mete_jugador:		; el jugador (el piloto 0) en su puesto (0xC103, si es del 1 al 6) del orden de la carrera: los de detras bajan uno
	ld a,(0c103h)		;232d   ; el puesto
	and a			;2330   ; 0: nada
	ret z			;2331
	sub 007h		;2332   ; del 7 en adelante?
	ret nc			;2334
	neg		;2335   ; los de detras
	ld c,a			;2337
	ld b,000h		;2338   ; ...cuantos
	ld hl,0c145h		;233a   ; desde el sexto...
	ld de,0c146h		;233d   ; ...uno abajo
	lddr		;2340
	inc hl			;2342   ; en su sitio...
	ld (hl),000h		;2343   ; ...el piloto 0
	ret			;2345
nombres_seis:		; los nombres de los seis primeros (0xC140) de la tabla 0x25A4, en x 0x30 desde y 0x40
	ld bc,00600h		;2346   ; seis, desde el 0
	ld hl,0c140h		;2349   ; la clasificacion
ns_uno:		; uno
	push bc			;234c
	push hl			;234d
	ld a,(hl)			;234e   ; el piloto
	ld hl,025a4h		;234f   ; su nombre
	call 08062h		;2352   ; -> carg2 palabra_tabla
	call nombre_linea		;2355   ; escrito
	pop hl			;2358
	pop bc			;2359
	inc hl			;235a   ; el siguiente
	inc c			;235b
	djnz ns_uno		;235c
	ret			;235e
nombre_linea:		; el nombre HL en la linea C: y = 0x40 + C x 8, x 0x30
	push hl			;235f
	ld a,c			;2360   ; la linea...
	add a,a			;2361   ; ...x 8...
	add a,a			;2362
	add a,a			;2363
	add a,040h		;2364   ; ...+ 0x40
	ld e,a			;2366
	ld d,030h		;2367   ; x 0x30
	ld c,0ffh		;2369   ; mascara 0xFF
	call 08480h		;236b   ; -> carg2 bucle_texto | escrito
	pop hl			;236e
	ret			;236f
cajas:		; las cajas de la tabla 0x238B: rellena (x, y, ancho, alto, color) hasta un 0xFF
	ld hl,0238bh		;2370   ; la lista
cj_una:		; una
	ld a,(hl)			;2373   ; fin?
	cp 0ffh		;2374
	ret z			;2376
	ld d,(hl)			;2377   ; x
	inc hl			;2378
	ld e,(hl)			;2379   ; y
	inc hl			;237a
	ld b,(hl)			;237b   ; ancho
	inc hl			;237c
	ld c,(hl)			;237d   ; alto
	inc hl			;237e
	ld a,(hl)			;237f   ; color
	inc hl			;2380
	push hl			;2381
	ex de,hl			;2382
	ld d,000h		;2383   ; pagina 0
	call 08273h		;2385   ; -> carg2 rellena | rellena
	pop hl			;2388
	jr cj_una		;2389

; ----------------------------------------------------------------------
; DATOS cajas_t: 5 rayas (x, y, ancho, alto, 0xFF): el marco de la tabla y una
;   raya en y 0x74; 0xFF fin
;   0x238b..0x23a5  (26 bytes)
DATA_cajas_t:
	defb 010h,018h,0a8h,002h,0ffh,010h,018h,002h,0a8h,0ffh,0b6h,018h,002h,0a8h,0ffh,010h	; 238b  ................
	defb 0beh,0a8h,002h,0ffh,018h,074h,098h,001h,0ffh,0ffh	; 239b  .....t....

; ----------------------------------------------------------------------
; DATOS textos_tablas: RESULT, BEST LAP, TOTAL TIME; WORLD CHAMPIONSHIP; NEXT
;   RACE, GAME END; PUSH SPACE; RANKING, POINT y la columna 1-6 / 9 6 4 3 2 1
;   0x23a5..0x2452  (173 bytes)
DATA_textos_tablas:
	defb 048h,020h,052h,045h,053h,055h,04ch,054h,0feh,020h,088h,042h,045h,053h,054h,000h	; 23a5  H RESULT. .BEST.
	defb 04ch,041h,050h,0feh,050h,090h,03eh,000h,000h,03eh,0feh,020h,0a0h,054h,04fh,054h	; 23b5  LAP.P.>..>. .TOT
	defb 041h,04ch,000h,054h,049h,04dh,045h,0feh,050h,0a8h,03eh,000h,000h,03eh,0ffh,048h	; 23c5  AL.TIME.P.>..>.H
	defb 020h,057h,04fh,052h,04ch,044h,000h,0feh,030h,028h,043h,048h,041h,04dh,050h,049h	; 23d5   WORLD..0(CHAMPI
	defb 04fh,04eh,053h,048h,049h,050h,0ffh,040h,098h,04eh,045h,058h,054h,000h,052h,041h	; 23e5  ONSHIP.@.NEXT.RA
	defb 043h,045h,0feh,040h,0a8h,047h,041h,04dh,045h,000h,045h,04eh,044h,0ffh,040h,098h	; 23f5  CE.@.GAME.END.@.
	defb 050h,055h,053h,048h,000h,053h,050h,041h,043h,045h,0ffh,028h,030h,052h,041h,04eh	; 2405  PUSH.SPACE.(0RAN
	defb 04bh,049h,04eh,047h,0feh,070h,030h,050h,04fh,049h,04eh,054h,0feh,020h,040h,031h	; 2415  KING.p0POINT. @1
	defb 0feh,020h,048h,032h,0feh,020h,050h,033h,0feh,020h,058h,034h,0feh,020h,060h,035h	; 2425  . H2. P3. X4. `5
	defb 0feh,020h,068h,036h,0feh,098h,040h,039h,0feh,098h,048h,036h,0feh,098h,050h,034h	; 2435  . h6..@9..H6..P4
	defb 0feh,098h,058h,033h,0feh,098h,060h,032h,0feh,098h,068h,031h,0ffh	; 2445  ..X3..`2..h1.

; ======================================================================
; CODIGO 0x2452..0x248b  (57 bytes)
; ======================================================================


dibujo_circuito:		; 49 bloques de 8 x 8 (4 sectores desde el 2) a VRAM 0xEA04 y los 49 del circuito (3 sectores desde el de la tabla 0x248B) a 0xEE48, con 0xFAF6 = 1
	ld a,001h		;2452   ; 0xFAF6 = 1
	ld (0faf6h),a		;2454
	ld de,00002h		;2457   ; desde el sector 2...
	ld hl,00400h		;245a   ; ...4 sectores
	call 0893dh		;245d   ; -> carg2 lee_4000
	ld hl,04000h		;2460   ; a 0xEA04...
	ld de,0ea04h		;2463
	ld b,031h		;2466   ; ...49 bloques
	call 08437h		;2468   ; -> carg2 copia_bloques
	ld a,(0c039h)		;246b   ; el circuito
	ld hl,0248bh		;246e   ; su sector
	call 08062h		;2471   ; -> carg2 palabra_tabla
	ex de,hl			;2474
	ld hl,00300h		;2475   ; 3 sectores
	call 0893dh		;2478   ; -> carg2 lee_4000
	ld hl,04000h		;247b   ; a 0xEE48...
	ld de,0ee48h		;247e
	ld b,031h		;2481   ; ...49 bloques
	call 08437h		;2483   ; -> carg2 copia_bloques
	xor a			;2486   ; 0xFAF6 = 0
	ld (0faf6h),a		;2487
	ret			;248a

; ----------------------------------------------------------------------
; DATOS sectores_circuito: 16 sectores, uno por circuito: 6, 9, 12, 15, 18,
;   21, 848, 851, 854, 857, 860, 944, 947, 950, 953 y 956
;   0x248b..0x24ab  (32 bytes)
DATA_sectores_circuito:
	defb 006h,000h,009h,000h,00ch,000h,00fh,000h,012h,000h,015h,000h,050h,003h,053h,003h	; 248b  ............P.S.
	defb 056h,003h,059h,003h,05ch,003h,0b0h,003h,0b3h,003h,0b6h,003h,0b9h,003h,0bch,003h	; 249b  V.Y.\...........

; ======================================================================
; CODIGO 0x24ab..0x24e9  (62 bytes)
; ======================================================================


colores_circuito:		; los colores del circuito 0xC039 (tabla 0x264C)
	ld a,(0c039h)		;24ab   ; el circuito
	ld hl,0264ch		;24ae   ; su lista
	call 08062h		;24b1   ; -> carg2 palabra_tabla
	jp 0818dh		;24b4   ; -> carg2 paleta_lista
marco:		; una rejilla de 9 x 19 caracteres (0x24F9) desde (0xB8, 0x20): los 0x54 solo se pintan en los circuitos que lo dice 0x24E9
	ld c,013h		;24b7   ; 19 filas
	ld de,0b820h		;24b9   ; desde (0xB8, 0x20)
	ld hl,024f9h		;24bc   ; la rejilla
mc_fila:		; una fila de 9
	ld b,009h		;24bf   ; 9
	push de			;24c1
mc_uno:		; uno
	ld a,(hl)			;24c2   ; el caracter
	cp 054h		;24c3   ; 0x54?
	call z,caracter_circuito		;24c5   ; el del circuito
	and a			;24c8   ; 0: nada
	call nz,084aah		;24c9   ; -> carg2 pinta_caracter2 | pintado
	inc hl			;24cc
	ld a,d			;24cd   ; x...
	add a,008h		;24ce   ; ...+ 8
	ld d,a			;24d0
	djnz mc_uno		;24d1
	pop de			;24d3
	ld a,e			;24d4   ; la fila...
	add a,008h		;24d5   ; ...siguiente
	ld e,a			;24d7
	dec c			;24d8
	jr nz,mc_fila		;24d9
	ret			;24db
caracter_circuito:		; el caracter de la tabla 0x24E9[circuito]
	exx			;24dc
	ld a,(0c039h)		;24dd   ; el circuito
	ld hl,024e9h		;24e0   ; su caracter
	call 0806bh		;24e3   ; -> carg2 suma_hl
	ld a,(hl)			;24e6
	exx			;24e7
	ret			;24e8

; ----------------------------------------------------------------------
; DATOS caracter_t: 16 bytes, uno por circuito: 0x54 en BRAZIL, GREAT BRITAIN
;   y AUSTRALIA (el caracter se pinta), 0 en los demas (no)
;   0x24e9..0x24f9  (16 bytes)
DATA_caracter_t:
	defb 054h,000h,000h,000h,000h,000h,000h,054h,000h,000h,000h,000h,000h,000h,000h,054h	; 24e9  T......T.......T

; ----------------------------------------------------------------------
; DATOS rejilla: 9 x 19 caracteres
;   0x24f9..0x25a4  (171 bytes)
DATA_rejilla:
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
	defb 000h,000h,000h,000h,000h,000h,049h,04ah,000h,000h,000h	; 2599  ......IJ...

; ----------------------------------------------------------------------
; DATOS pilotos: 16 punteros a los nombres: el 0 es el del jugador (0xC170);
;   luego S.SILVER, P.FROST, D.PIKE, M.NANINA, G.BELGAR, T.BOUTEN, K.AOBA,
;   I.KAPELI, N.NONSEL, M.ALBRET, E.CEEBAR, J.PARMAR, L.SOLO, R.ALNOU, C.FOSS;
;   detras va un decimosexto, S.NAKAYA, al que no apunta nadie
;   0x25a4..0x264c  (168 bytes)
DATA_pilotos:
	defb 070h,0c1h,0c6h,025h,0cfh,025h,0d7h,025h,0deh,025h,0e7h,025h,0f0h,025h,0f9h,025h	; 25a4  p..%.%.%.%.%.%.%
	defb 000h,026h,009h,026h,012h,026h,01bh,026h,024h,026h,02dh,026h,034h,026h,03ch,026h	; 25b4  .&.&.&.&$&-&4&<&
	defb 043h,026h,053h,05bh,053h,049h,04ch,056h,045h,052h,0ffh,050h,05bh,046h,052h,04fh	; 25c4  C&S[SILVER.P[FRO
	defb 053h,054h,0ffh,044h,05bh,050h,049h,04bh,045h,0ffh,04dh,05bh,04eh,041h,04eh,049h	; 25d4  ST.D[PIKE.M[NANI
	defb 04eh,041h,0ffh,047h,05bh,042h,045h,04ch,047h,041h,052h,0ffh,054h,05bh,042h,04fh	; 25e4  NA.G[BELGAR.T[BO
	defb 055h,054h,045h,04eh,0ffh,04bh,05bh,041h,04fh,042h,041h,0ffh,049h,05bh,04bh,041h	; 25f4  UTEN.K[AOBA.I[KA
	defb 050h,045h,04ch,049h,0ffh,04eh,05bh,04eh,04fh,04eh,053h,045h,04ch,0ffh,04dh,05bh	; 2604  PELI.N[NONSEL.M[
	defb 041h,04ch,042h,052h,045h,054h,0ffh,045h,05bh,043h,045h,045h,042h,041h,052h,0ffh	; 2614  ALBRET.E[CEEBAR.
	defb 04ah,05bh,050h,041h,052h,04dh,041h,052h,0ffh,04ch,05bh,053h,04fh,04ch,04fh,0ffh	; 2624  J[PARMAR.L[SOLO.
	defb 052h,05bh,041h,04ch,04eh,04fh,055h,0ffh,043h,05bh,046h,04fh,053h,053h,0ffh,053h	; 2634  R[ALNOU.C[FOSS.S
	defb 05bh,04eh,041h,04bh,041h,059h,041h,0ffh	; 2644  [NAKAYA.

; ----------------------------------------------------------------------
; DATOS colores_circuitos: 16 punteros (uno por circuito) a sus listas de
;   colores, y las listas
;   0x264c..0x297c  (816 bytes)
DATA_colores_circuitos:
	defb 06ch,026h,09dh,026h,0ceh,026h,0ffh,026h,030h,027h,061h,027h,092h,027h,0c3h,027h	; 264c  l&.&.&.&0'a'.'.'
	defb 0f4h,027h,025h,028h,056h,028h,087h,028h,0b8h,028h,0e9h,028h,01ah,029h,04bh,029h	; 265c  .'%(V(.(.(.(.)K)
	defb 000h,007h,000h,001h,000h,000h,002h,030h,001h,003h,040h,002h,004h,051h,003h,005h	; 266c  .......0..@..Q..
	defb 062h,004h,006h,073h,005h,007h,074h,003h,008h,056h,005h,009h,000h,006h,00ah,003h	; 267c  b..s..t..V......
	defb 005h,00bh,070h,007h,00ch,070h,006h,00dh,007h,006h,00eh,003h,004h,00fh,077h,007h	; 268c  ..p..p........w.
	defb 0ffh,000h,007h,000h,001h,000h,000h,002h,052h,003h,003h,063h,004h,004h,074h,005h	; 269c  ........R..c..t.
	defb 005h,075h,006h,006h,076h,007h,007h,075h,003h,008h,056h,005h,009h,047h,007h,00ah	; 26ac  .u..v..u..V..G..
	defb 003h,005h,00bh,072h,007h,00ch,073h,005h,00dh,007h,006h,00eh,016h,002h,00fh,077h	; 26bc  ...r..s........w
	defb 007h,0ffh,000h,007h,000h,001h,000h,000h,002h,052h,003h,003h,063h,004h,004h,074h	; 26cc  .........R..c..t
	defb 005h,005h,075h,006h,006h,076h,007h,007h,071h,001h,008h,056h,005h,009h,026h,001h	; 26dc  ..u..v..q..V..&.
	defb 00ah,067h,006h,00bh,050h,000h,00ch,040h,000h,00dh,070h,007h,00eh,060h,005h,00fh	; 26ec  .g..P..@..p..`..
	defb 077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,062h,003h,003h,073h,004h,004h	; 26fc  w.........b..s..
	defb 074h,005h,005h,075h,006h,006h,076h,007h,007h,070h,000h,008h,046h,005h,009h,072h	; 270c  t..u..v..p..F..r
	defb 007h,00ah,003h,005h,00bh,005h,006h,00ch,026h,002h,00dh,050h,000h,00eh,047h,007h	; 271c  ........&..P..G.
	defb 00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,062h,003h,003h,073h,004h	; 272c  .w.........b..s.
	defb 004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,070h,000h,008h,046h,005h,009h	; 273c  .t..u..v..p..F..
	defb 074h,007h,00ah,062h,005h,00bh,040h,000h,00ch,050h,000h,00dh,007h,002h,00eh,057h	; 274c  t..b..@..P.....W
	defb 006h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,052h,003h,003h,063h	; 275c  ..w.........R..c
	defb 004h,004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,070h,000h,008h,056h,005h	; 276c  ..t..u..v..p..V.
	defb 009h,007h,003h,00ah,006h,001h,00bh,074h,003h,00ch,040h,000h,00dh,074h,007h,00eh	; 277c  .......t..@..t..
	defb 071h,006h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,052h,003h,003h	; 278c  q..w.........R..
	defb 063h,004h,004h,074h,005h,005h,075h,006h,006h,076h,007h,007h,072h,002h,008h,046h	; 279c  c..t..u..v..r..F
	defb 005h,009h,007h,004h,00ah,007h,002h,00bh,006h,000h,00ch,050h,000h,00dh,060h,003h	; 27ac  ...........P..`.
	defb 00eh,057h,006h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,053h,003h	; 27bc  .W..w.........S.
	defb 003h,064h,004h,004h,074h,005h,005h,075h,005h,006h,075h,006h,007h,070h,000h,008h	; 27cc  .d..t..u..u..p..
	defb 056h,005h,009h,005h,000h,00ah,017h,002h,00bh,006h,001h,00ch,050h,000h,00dh,040h	; 27dc  V...........P..@
	defb 000h,00eh,037h,005h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h,042h	; 27ec  ..7..w.........B
	defb 003h,003h,053h,004h,004h,064h,005h,005h,075h,006h,006h,076h,007h,007h,070h,000h	; 27fc  ..S..d..u..v..p.
	defb 008h,067h,006h,009h,022h,002h,00ah,033h,003h,00bh,057h,006h,00ch,040h,000h,00dh	; 280c  .g.."..3..W..@..
	defb 030h,000h,00eh,074h,007h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h,002h	; 281c  0..t..w.........
	defb 042h,003h,003h,053h,004h,004h,064h,005h,005h,075h,006h,006h,076h,007h,007h,070h	; 282c  B..S..d..u..v..p
	defb 000h,008h,037h,006h,009h,000h,004h,00ah,003h,005h,00bh,004h,006h,00ch,050h,000h	; 283c  ..7...........P.
	defb 00dh,040h,000h,00eh,067h,006h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h,000h	; 284c  .@..g..w........
	defb 002h,042h,003h,003h,053h,004h,004h,064h,005h,005h,075h,006h,006h,076h,007h,007h	; 285c  .B..S..d..u..v..
	defb 070h,000h,008h,056h,005h,009h,022h,002h,00ah,070h,007h,00bh,070h,005h,00ch,050h	; 286c  p..V.."..p..p..P
	defb 000h,00dh,030h,000h,00eh,074h,002h,00fh,077h,007h,0ffh,000h,007h,000h,001h,000h	; 287c  ..0..t..w.......
	defb 000h,002h,042h,003h,003h,053h,004h,004h,064h,005h,005h,074h,006h,006h,075h,006h	; 288c  ..B..S..d..t..u.
	defb 007h,070h,000h,008h,037h,005h,009h,000h,003h,00ah,003h,004h,00bh,004h,005h,00ch	; 289c  .p..7...........
	defb 050h,000h,00dh,040h,000h,00eh,047h,007h,00fh,077h,007h,0ffh,000h,007h,000h,001h	; 28ac  P..@..G..w......
	defb 000h,000h,002h,042h,003h,003h,053h,004h,004h,064h,005h,005h,075h,006h,006h,076h	; 28bc  ...B..S..d..u..v
	defb 007h,007h,070h,000h,008h,056h,005h,009h,000h,003h,00ah,000h,004h,00bh,002h,005h	; 28cc  ..p..V..........
	defb 00ch,050h,000h,00dh,040h,000h,00eh,057h,006h,00fh,077h,007h,0ffh,000h,007h,000h	; 28dc  .P..@..W..w.....
	defb 001h,000h,000h,002h,040h,004h,003h,051h,004h,004h,062h,005h,005h,073h,006h,006h	; 28ec  ....@..Q..b..s..
	defb 074h,007h,007h,070h,000h,008h,057h,006h,009h,070h,007h,00ah,060h,005h,00bh,050h	; 28fc  t..p..W..p..`..P
	defb 004h,00ch,050h,000h,00dh,040h,000h,00eh,043h,003h,00fh,077h,007h,0ffh,000h,007h	; 290c  ..P..@..C..w....
	defb 000h,001h,000h,000h,002h,040h,003h,003h,051h,004h,004h,062h,005h,005h,073h,006h	; 291c  .....@..Q..b..s.
	defb 006h,074h,007h,007h,074h,002h,008h,056h,006h,009h,050h,001h,00ah,070h,003h,00bh	; 292c  .t..t..V..P..p..
	defb 060h,002h,00ch,050h,000h,00dh,040h,000h,00eh,046h,005h,00fh,077h,007h,0ffh,000h	; 293c  `..P..@..F..w...
	defb 007h,000h,001h,000h,000h,002h,053h,003h,003h,064h,004h,004h,075h,005h,005h,076h	; 294c  ......S..d..u..v
	defb 006h,006h,076h,007h,007h,070h,000h,008h,056h,005h,009h,005h,000h,00ah,007h,002h	; 295c  ..v..p..V.......
	defb 00bh,006h,000h,00ch,040h,000h,00dh,074h,007h,00eh,063h,005h,00fh,077h,007h,0ffh	; 296c  ....@..t..c..w..

; ----------------------------------------------------------------------
; DATOS letras_fin: 35 caracteres de 1 bit (8 bytes cada uno) para letras_fin
;   0x297c..0x2a94  (280 bytes)
DATA_letras_fin:
	defb 000h,000h,000h,000h,001h,003h,006h,00ch,000h,000h,000h,07fh,0c1h,000h,000h,040h	; 297c  ...............@
	defb 000h,000h,000h,0f8h,0ffh,03fh,007h,000h,000h,000h,000h,000h,080h,0ffh,0ffh,0ffh	; 298c  .....?..........
	defb 000h,000h,001h,003h,00eh,0feh,0fch,0f0h,008h,018h,010h,010h,010h,010h,010h,018h	; 299c  ................
	defb 020h,030h,030h,030h,030h,070h,070h,0e0h,01fh,000h,008h,010h,030h,060h,060h,0e0h	; 29ac   0000pp.....0``.
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,00fh,007h,000h,000h,000h,000h,000h,000h	; 29bc  ................
	defb 0e0h,080h,000h,000h,000h,000h,000h,001h,000h,001h,001h,003h,003h,007h,07fh,087h	; 29cc  ................
	defb 0c2h,0c2h,0c6h,086h,08eh,0feh,08eh,08eh,000h,000h,000h,000h,000h,000h,000h,003h	; 29dc  ................
	defb 0e0h,0e0h,0e0h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,003h	; 29ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,087h,000h,000h,000h,000h,038h,07ch,07ch,07ch	; 29fc  ............8|||
	defb 002h,004h,000h,000h,000h,000h,000h,000h,00fh,00fh,01fh,01eh,03eh,03ch,07ch,078h	; 2a0c  ............><|x
	defb 00ch,008h,000h,000h,000h,000h,000h,000h,003h,007h,007h,00fh,00fh,01eh,01eh,03eh	; 2a1c  ...............>
	defb 080h,080h,000h,000h,000h,000h,001h,001h,007h,009h,011h,023h,043h,083h,007h,007h	; 2a2c  ...........#C...
	defb 0cbh,0d3h,0e3h,0c3h,087h,087h,007h,00eh,080h,080h,080h,080h,000h,000h,000h,000h	; 2a3c  ................
	defb 078h,060h,030h,018h,00eh,003h,000h,000h,000h,001h,003h,007h,01eh,0f8h,000h,000h	; 2a4c  x`0.............
	defb 0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,001h,003h,00eh,000h,000h	; 2a5c  ................
	defb 03ch,06ch,0cch,08ch,006h,003h,000h,000h,002h,004h,008h,010h,020h,0c0h,000h,000h	; 2a6c  <l.......... ...
	defb 007h,00eh,00eh,00eh,01ch,01ch,000h,000h,00eh,00eh,00eh,006h,007h,003h,000h,000h	; 2a7c  ................
	defb 000h,004h,008h,010h,020h,0c0h,000h,000h	; 2a8c  .... ...

; ----------------------------------------------------------------------
; DATOS resto_carrera: 876 bytes iguales a los que tiene la carrera (carr3a)
;   en las mismas direcciones 0x2A94-0x2DFF: al leer este modulo encima, esa
;   parte de la carrera queda igual
;   0x2a94..0x2e00  (876 bytes)
DATA_resto_carrera:
	defb 018h,01fh,008h,018h,02fh,034h,087h,05fh,016h,000h,021h,0ech,02ah,019h,05eh,023h	; 2a94  ..../4._..!.*.^#
	defb 056h,03ah,011h,0c1h,01fh,01fh,01fh,01fh,0e6h,00fh,083h,05fh,030h,001h,014h,01ah	; 2aa4  V:........._0...
	defb 023h,0ddh,023h,0ddh,077h,0feh,0d1h,0e1h,0ddh,07eh,000h,0e6h,03fh,0ddh,0beh,0ffh	; 2ab4  #.#.w....~..?...
	defb 0c4h,0cdh,02ah,008h,03dh,0c2h,060h,02ah,0c9h,04fh,006h,000h,0cbh,06fh,0c8h,005h	; 2ac4  ..*.=.`*.O...o..
	defb 0f6h,0c0h,04fh,0c9h,0edh,04bh,018h,0c1h,060h,069h,078h,02fh,047h,079h,02fh,04fh	; 2ad4  ..O..K..`ix/Gy/O
	defb 003h,029h,029h,029h,029h,029h,029h,0c9h,014h,02bh,024h,02bh,034h,02bh,044h,02bh	; 2ae4  .))))))..+$+4+D+
	defb 032h,032h,033h,033h,034h,034h,035h,035h,036h,036h,037h,037h,038h,039h,039h,039h	; 2af4  2233445566778999
	defb 03ah,03ah,03bh,03bh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,047h	; 2b04  ::..<=>?@ABCDEFG
	defb 027h,027h,028h,028h,029h,029h,02ah,02ah,02bh,02bh,02ch,02dh,02eh,02fh,030h,031h	; 2b14  ''(())**++,-./01
	defb 021h,021h,021h,022h,022h,022h,023h,023h,024h,024h,025h,025h,026h,026h,027h,027h	; 2b24  !!!"""##$$%%&&''
	defb 01dh,01dh,01dh,01dh,01dh,01dh,01eh,01eh,01eh,01eh,01eh,01fh,01fh,01fh,020h,020h	; 2b34  ..............
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01bh,01bh,01bh,01bh,01bh,01ch,01ch,01ch	; 2b44  ................
	defb 0cdh,0d8h,02ah,011h,09fh,0d8h,03eh,04eh,0ebh,072h,02dh,073h,02dh,0ebh,009h,03dh	; 2b54  ..*...>N.r-s-..=
	defb 020h,0f6h,03ah,021h,0c1h,057h,01eh,000h,02ah,011h,0c1h,0a7h,0edh,052h,029h,029h	; 2b64   .:!.W..*....R))
	defb 029h,029h,04ch,021h,023h,0c1h,07eh,011h,0c9h,02bh,0cdh,070h,080h,07eh,0feh,050h	; 2b74  ))L!#.~..+.p.~.P
	defb 030h,008h,01ah,0b9h,030h,009h,034h,013h,018h,0f3h,0afh,032h,00fh,0c4h,0c9h,07eh	; 2b84  0...0.4....2...~
	defb 021h,09fh,0d8h,011h,09fh,0c6h,0d6h,050h,028h,008h,0edh,044h,087h,04fh,006h,000h	; 2b94  !......P(..D.O..
	defb 0edh,0b8h,03ah,023h,0c1h,0a7h,0c8h,001h,0feh,0c4h,01dh,02dh,0d9h,047h,0d9h,00ah	; 2ba4  ..:#.......-.G..
	defb 086h,012h,00ch,02ch,01ch,00ah,08eh,012h,00dh,00dh,00dh,02dh,02dh,02dh,01dh,01dh	; 2bb4  ...,.......---..
	defb 01dh,0d9h,010h,0eah,0c9h,000h,010h,020h,030h,040h,050h,060h,068h,070h,078h,080h	; 2bc4  ....... 0@P`hpx.
	defb 088h,090h,096h,09ch,09eh,0a0h,0a5h,0aah,0ach,0b0h,0b2h,0b4h,0b6h,0b8h,0bah,0bch	; 2bd4  ................
	defb 0beh,0c0h,0c2h,0c4h,0c6h,0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h	; 2be4  ................
	defb 0d3h,0d4h,0d5h,0d6h,0d7h,0d8h,0d8h,0d9h,0d9h,0dah,0dah,0dbh,0dbh,0dch,0dch,0deh	; 2bf4  ................
	defb 0deh,0dfh,0dfh,0dfh,0e0h,02ah,022h,0c0h,022h,001h,0d0h,0cdh,0ceh,02dh,02ah,022h	; 2c04  .....*"."....-*"
	defb 0c0h,0edh,05bh,001h,0d0h,0a7h,0edh,052h,022h,036h,0c4h,03ah,023h,0c0h,04fh,03ah	; 2c14  ..[....R"6.:#.O:
	defb 002h,0d0h,0a9h,0fah,046h,02ch,0cdh,0ach,02ch,078h,03dh,0c8h,0cdh,0c0h,02ch,0cdh	; 2c24  ....F,..,x=...,.
	defb 0d5h,02ch,0cdh,0deh,02ch,0cdh,0f9h,02ch,01eh,010h,00eh,020h,03eh,003h,0cdh,0afh	; 2c34  .,..,..,... >...
	defb 082h,0c9h,0cdh,009h,02dh,078h,03dh,028h,015h,0cdh,0c0h,02ch,0cdh,0d5h,02ch,0cdh	; 2c44  ....-x=(...,..,.
	defb 01eh,02dh,0cdh,030h,02dh,01eh,010h,00eh,020h,03eh,003h,0cdh,0afh,082h,0cdh,03eh	; 2c54  .-.0-... >.....>
	defb 02dh,0cdh,099h,02dh,0cdh,0c0h,02ch,0cdh,0d5h,02ch,0cdh,0aeh,02dh,0cdh,0c0h,02dh	; 2c64  -..-..,..,..-..-
	defb 01eh,010h,00eh,020h,03eh,003h,0cdh,0afh,082h,0c9h,021h,000h,000h,022h,022h,0c0h	; 2c74  ... >.....!.."".
	defb 03eh,002h,032h,09eh,0c1h,0afh,032h,09dh,0c1h,03ah,039h,0c0h,021h,0e0h,02eh,0cdh	; 2c84  >.2...2..:9.!...
	defb 062h,080h,011h,09fh,0c1h,0cdh,0a3h,02ch,013h,07eh,0e6h,00fh,012h,023h,013h,07eh	; 2c94  b......,.~...#.~
	defb 01fh,01fh,01fh,01fh,0e6h,00fh,012h,0c9h,03ah,023h,0c0h,021h,002h,0d0h,096h,030h	; 2ca4  ........:#.!...0
	defb 002h,0edh,044h,03ch,047h,03ah,000h,0d0h,0a7h,0c8h,004h,0c9h,03ah,000h,0d0h,0a7h	; 2cb4  ..D<G:......:...
	defb 03ah,09dh,0c1h,020h,002h,0c6h,002h,0e6h,003h,021h,09fh,0c1h,0cdh,06bh,080h,04eh	; 2cc4  :.. .....!...k.N
	defb 0c9h,079h,0e6h,006h,087h,087h,087h,087h,06fh,0c9h,079h,0e6h,001h,00fh,05fh,03ah	; 2cd4  .y......o.y..._:
	defb 000h,0d0h,0a7h,020h,008h,03ah,002h,0d0h,0e6h,07fh,083h,067h,0c9h,03ah,023h,0c0h	; 2ce4  ... .:.....g.:#.
	defb 0e6h,07fh,083h,067h,0c9h,03ah,000h,0d0h,0a7h,020h,005h,03ah,002h,0d0h,057h,0c9h	; 2cf4  ...g.:... .:..W.
	defb 03ah,023h,0c0h,057h,0c9h,03ah,002h,0d0h,0e6h,07fh,047h,03ah,000h,0d0h,0a7h,020h	; 2d04  :#.W.:....G:...
	defb 006h,03eh,080h,090h,03ch,047h,0c9h,004h,004h,0c9h,079h,0e6h,001h,00fh,067h,03ah	; 2d14  .>..<G....y...g:
	defb 000h,0d0h,0a7h,0c0h,03ah,002h,0d0h,0e6h,07fh,084h,067h,0c9h,03ah,002h,0d0h,057h	; 2d24  ....:.....g.:..W
	defb 03ah,000h,0d0h,0a7h,0c8h,07ah,0e6h,080h,057h,0c9h,03ah,000h,0d0h,00eh,001h,0a7h	; 2d34  :....z..W.:.....
	defb 028h,002h,00eh,0ffh,021h,09dh,0c1h,07eh,081h,0e6h,003h,077h,04fh,021h,09eh,0c1h	; 2d44  (...!..~...wO!..
	defb 034h,05eh,0cbh,03bh,016h,000h,021h,0e0h,02eh,03ah,039h,0c0h,0d5h,0cdh,062h,080h	; 2d54  4^....!..:9...b.
	defb 0d1h,019h,03ah,09eh,0c1h,01fh,07eh,038h,004h,01fh,01fh,01fh,01fh,0e6h,00fh,0feh	; 2d64  ..:...~8........
	defb 00fh,020h,00eh,03eh,001h,032h,035h,0c4h,032h,09eh,0c1h,0a7h,0edh,052h,07eh,0e6h	; 2d74  . .>.25.2....R~.
	defb 00fh,047h,03ah,000h,0d0h,0a7h,079h,020h,002h,0c6h,002h,0e6h,003h,021h,09fh,0c1h	; 2d84  .G:...y .....!..
	defb 0cdh,06bh,080h,070h,0c9h,03ah,023h,0c0h,0e6h,07fh,047h,03ah,000h,0d0h,0a7h,020h	; 2d94  .k.p.:#...G:...
	defb 003h,004h,004h,0c9h,03eh,080h,090h,047h,004h,0c9h,079h,0e6h,001h,00fh,067h,03ah	; 2da4  ....>..G..y...g:
	defb 000h,0d0h,0a7h,0c8h,03ah,023h,0c0h,0e6h,07fh,084h,067h,0c9h,03ah,023h,0c0h,057h	; 2db4  ....:#....g.:#.W
	defb 03ah,000h,0d0h,0a7h,0c0h,07ah,0e6h,080h,057h,0c9h,02ah,012h,0c1h,011h,002h,0cch	; 2dc4  :....z..W.*.....
	defb 019h,07eh,0e6h,03fh,0cbh,06fh,028h,002h,0f6h,0c0h,04fh,021h,043h,0c4h,0beh,028h	; 2dd4  .~.?.o(...O!C..(
	defb 020h,079h,0a7h,028h,028h,07eh,0a7h,020h,034h,02ah,011h,0c1h,02eh,000h,022h,047h	; 2de4   y.((~. 4*...."G
	defb 0c4h,02ah,022h,0c0h,022h,044h,0c4h,079h,032h,043h,0c4h,00eh	; 2df4  .*"."D.y2C..
