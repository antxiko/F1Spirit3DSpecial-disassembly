; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - carg2 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x80bd  (189 bytes)
; ======================================================================


inicio:		; el sector 0 (del disco A, o el del B tras pedir el A) salta aqui con el cargador recien leido en 0x8000-0x8FFF
	di			;8000   ; nada de interrupciones hasta poner las suyas
	ld sp,0d800h		;8001   ; la pila bajo 0xD800
	jp prepara		;8004   ; a preparar la maquina
lee_s0:		; lee el registro de estado 0 del VDP (y con eso calla su interrupcion); A = S#0
	ld hl,(0c02eh)		;8007   ; L = puerto de lectura del VDP, H = el de escritura
	inc l			;800a   ; +1: el puerto de estado...
	inc h			;800b   ; ...y el de registros
	ld c,h			;800c
	xor a			;800d   ; R#15 = 0: el registro de estado que se lee sera el S#0
	out (c),a		;800e
	ld a,08fh		;8010
	out (c),a		;8012
	ld c,l			;8014
	in a,(c)		;8015   ; A = S#0
	ret			;8017
chgmod:		; SCREEN A: CHGMOD de la BIOS principal (0x005F)
	push ix		;8018
	ld ix,0005fh		;801a   ; la rutina de la BIOS...
	jr llama_bios		;801e   ; ...se llama en llama_bios
chgclr:		; pone los colores de 0xF3E9-0xF3EB: CHGCLR de la BIOS principal (0x0062)
	push ix		;8020
	ld ix,00062h		;8022   ; la rutina de la BIOS...
	jr llama_bios		;8026   ; ...se llama en llama_bios
escribe_psg:		; registro A del PSG = E
	di			;8028
	out (0a0h),a		;8029   ; el registro
	push af			;802b   ; A se guarda...
	ld a,e			;802c
	out (0a1h),a		;802d   ; el valor
	ei			;802f
	pop af			;8030   ; ...y vuelve intacto
	ret			;8031   ; A intacto
lee_psg:		; A = registro A del PSG
	di			;8032
	out (0a0h),a		;8033   ; el registro
	in a,(0a2h)		;8035   ; su valor
	ei			;8037   ; con interrupciones
	ret			;8038
lee_teclado:		; A = fila A del teclado (a 0 los bits de las teclas pulsadas)
	ld c,a			;8039   ; la fila en C
	di			;803a
	in a,(0aah)		;803b   ; los 4 bits altos de la PPI se conservan...
	and 0f0h		;803d   ; sin tocar la fila...
	add a,c			;803f   ; ...y en los bajos va la fila
	out (0aah),a		;8040   ; ...elegida
	in a,(0a9h)		;8042   ; la fila
	ei			;8044   ; con interrupciones
	ret			;8045
llama_bios:		; llama a la rutina IX de la BIOS principal (0xFCC0 = su slot) con 0xC050 = 1 mientras dura; deshace el push ix de quien la usa
	push iy		;8046
	ld iy,(0fcc0h)		;8048   ; IY alto = slot de la BIOS
	push af			;804c   ; A tambien
	ld a,001h		;804d   ; marca: dentro de la BIOS
	ld (0c050h),a		;804f
	pop af			;8052
	call 0001ch		;8053   ; BIOS CALSLT - Executes inter-slot call | CALSLT
	push af			;8056
	xor a			;8057   ; fuera de la BIOS
	ld (0c050h),a		;8058
	pop af			;805b   ; lo que devolvio la BIOS
	pop iy		;805c
	pop ix		;805e   ; el IX que guardo chgmod o chgclr
	ei			;8060   ; con interrupciones
	ret			;8061   ; vuelve
palabra_tabla:		; HL = palabra A de la tabla HL
	add a,a			;8062   ; dos bytes por entrada
	call suma_hl		;8063   ; HL + 2A
	ld a,(hl)			;8066   ; la palabra
	inc hl			;8067
	ld h,(hl)			;8068   ; la palabra en HL
	ld l,a			;8069   ; en HL
	ret			;806a
suma_hl:		; HL += A
	add a,l			;806b   ; parte baja
	ld l,a			;806c   ; parte baja
	ret nc			;806d   ; sin acarreo, hecho
	inc h			;806e   ; con acarreo, la alta
	ret			;806f
suma_de:		; DE += A
	add a,e			;8070   ; parte baja
	ld e,a			;8071   ; parte baja
	ret nc			;8072   ; sin acarreo, hecho
	inc d			;8073   ; con acarreo, la alta
	ret			;8074
despacha:		; salta a la entrada A de la tabla de palabras que va justo detras del call
	pop hl			;8075   ; la tabla es la direccion de vuelta
	add a,a			;8076   ; dos bytes por entrada
	call suma_hl		;8077   ; HL + 2A
	ld a,(hl)			;807a   ; la palabra...
	inc hl			;807b
	ld h,(hl)			;807c   ; la palabra en HL
	ld l,a			;807d   ; ...en HL
	jp (hl)			;807e   ; a la entrada, sin volver aqui
prepara_video:		; pone en marcha la musica, el borde a 15 y sigue en borra_pantallas
	call 09000h		;807f   ; -> son2fm entrada_inicia o son2 entrada_inicia | la puesta en marcha del modulo de musica
	ld a,00fh		;8082   ; color del borde = 15...
	ld (0f3ebh),a		;8084   ; color del borde
	call chgclr		;8087   ; ...CHGCLR
borra_pantallas:		; SCREEN 5, borra las paginas 0 y 1 a color 0, escribe 5 registros del VDP, la paleta, y apaga los sprites
	ld a,005h		;808a   ; SCREEN 5
	call chgmod		;808c   ; CHGMOD
	xor a			;808f   ; desde (0,0), 256 x 256, color 0...
	ld h,a			;8090   ; desde (0,0), 256 x 256...
	ld l,a			;8091
	ld b,a			;8092
	ld c,a			;8093
	ld d,a			;8094   ; ...en la pagina 0
	call rellena		;8095   ; rellena
	xor a			;8098   ; y lo mismo en la pagina 1
	ld h,a			;8099   ; ...y lo mismo en la pagina 1
	ld l,a			;809a
	ld b,a			;809b
	ld c,a			;809c
	ld d,001h		;809d   ; pagina 1
	call rellena		;809f   ; rellena
	call espera_vdp		;80a2   ; espera a que acabe
	ld b,005h		;80a5   ; 5 registros (registro, valor): R#1 = 0x62, R#5 = 0xEF, R#6 = 0x0F, R#11 = 0, R#25 = 3
	ld hl,080bdh		;80a7   ; la tabla de registros
bucle_registros:		; escribe un registro del VDP de la tabla y pasa al siguiente
	push bc			;80aa
	ld c,(hl)			;80ab   ; C = registro
	inc hl			;80ac   ; C = registro
	ld b,(hl)			;80ad   ; B = valor
	inc hl			;80ae   ; B = valor
	push hl			;80af   ; la tabla, para el siguiente
	call escribe_reg		;80b0   ; escribe_reg
	pop hl			;80b3
	pop bc			;80b4
	djnz bucle_registros		;80b5   ; los 5
	call paleta_inicial		;80b7   ; la paleta de 0x8178
	jp apaga_sprites		;80ba   ; y los sprites apagados

; ----------------------------------------------------------------------
; DATOS registros: (registro, valor) x 5 para bucle_registros: R#1 = 0x62, R#5
;   = 0xEF, R#6 = 0x0F, R#11 = 0, R#25 = 3 (los mismos que el cargador del
;   disco 1)
;   0x80bd..0x80c7  (10 bytes)
DATA_registros:
	defb 001h,062h,005h,0efh,006h,00fh,00bh,000h,019h,003h	; 80bd  .b........

; ======================================================================
; CODIGO 0x80c7..0x80f0  (41 bytes)
; ======================================================================


pinta_bcd:		; pinta las B cifras de un numero en BCD (de HL hacia atras, la mas alta primero) en (D, E); los ceros de delante en blanco
	ld c,000h		;80c7   ; C = 0: aun no ha salido una cifra distinta de 0
bcd_par:		; las dos cifras de un byte
	ld a,(hl)			;80c9   ; la cifra alta...
	rra			;80ca   ; la cifra alta...
	rra			;80cb
	rra			;80cc
	rra			;80cd
	call pinta_cifra		;80ce   ; ...a pantalla
	dec b			;80d1   ; en la ultima cifra...
	jr nz,L_80D6		;80d2   ; en la ultima cifra el 0 se pinta siempre
	ld c,0ffh		;80d4   ; ...el 0 se pinta siempre
L_80D6:
	inc b			;80d6   ; (deshace el dec)
	ld a,(hl)			;80d7   ; la cifra baja
	call pinta_cifra		;80d8   ; a pantalla
	dec hl			;80db   ; el byte anterior
	djnz bcd_par		;80dc   ; todas las cifras
	ret			;80de
pinta_cifra:		; pinta la cifra A en (D, E) y avanza D 8 puntos; un 0 delante de las demas cifras sale en blanco
	and 00fh		;80df   ; una cifra distinta de 0...
	jr z,L_80E5		;80e1   ; un 0...
	ld c,0ffh		;80e3   ; ...hace que se pinten las siguientes
L_80E5:
	add a,010h		;80e5   ; las cifras son los caracteres 0x10-0x19; con C = 0, el 0 (blanco)
	and c			;80e7   ; ...en blanco si aun no ha salido otra cifra
	call pinta_caracter		;80e8   ; al dibujo
	ld a,d			;80eb   ; 8 puntos a la derecha
	add a,008h		;80ec   ; 8 puntos a la derecha
	ld d,a			;80ee
	ret			;80ef

; ----------------------------------------------------------------------
; DATOS resto_limpia: codigo que nadie llama: limpia_todo y limpia_pantalla,
;   como en el cargador del disco 1
;   0x80f0..0x8109  (25 bytes)
DATA_resto_limpia:
	defb 0cdh,023h,081h,0cdh,016h,081h,021h,000h,000h,001h,000h,000h,0afh,016h,000h,0cdh	; 80f0  .#....!.........
	defb 073h,082h,006h,000h,00eh,017h,0cdh,095h,08dh	; 8100  s........

; ======================================================================
; CODIGO 0x8109..0x816d  (100 bytes)
; ======================================================================


enciende_pantalla:		; R#1 con el bit 6 (pantalla visible) puesto; y enciende los sprites
	ld a,(0f3e0h)		;8109   ; la copia de R#1 que guarda la BIOS
	or 040h		;810c   ; BL: pantalla visible
	ld b,a			;810e   ; B = R#1 nuevo
	ld c,001h		;810f   ; C = 1
	call escribe_reg		;8111   ; escribe_reg (y la copia)
	jr enciende_sprites		;8114   ; y los sprites
apaga_pantalla:		; R#1 sin el bit 6: pantalla negra; y apaga los sprites
	ld a,(0f3e0h)		;8116   ; la copia de R#1 que guarda la BIOS
	and 0bfh		;8119   ; sin BL: pantalla negra
	ld b,a			;811b   ; B = R#1 nuevo
	ld c,001h		;811c   ; C = 1
	call escribe_reg		;811e   ; escribe_reg
	jr apaga_sprites		;8121   ; y los sprites fuera
esconde_sprites:		; escribe 0xD8 (216) en VRAM 0x7600: con esa Y no se pinta ese sprite ni los que van detras
	ld hl,07600h		;8123   ; en la tabla de sprites (R#5 = 0xEF, R#11 = 0)
	ld a,0d8h		;8126   ; 216: ninguno
	jp escribe_vram		;8128   ; un byte a la VRAM
apaga_sprites:		; R#8 con el bit 1 (SPD) puesto: el VDP no pinta sprites
	ld a,(0ffe7h)		;812b   ; la copia de R#8 que guarda la BIOS
	or 002h		;812e   ; SPD
	ld b,a			;8130   ; B = R#8 nuevo
	ld c,008h		;8131   ; C = 8
	jp escribe_reg		;8133   ; escribe_reg
enciende_sprites:		; R#8 sin el bit 1: el VDP vuelve a pintar sprites
	ld a,(0ffe7h)		;8136   ; la copia de R#8 que guarda la BIOS
	and 0fdh		;8139   ; sin SPD
	ld b,a			;813b   ; B = R#8 nuevo
	ld c,008h		;813c   ; C = 8
	jp escribe_reg		;813e   ; escribe_reg
pon_color:		; color A de la paleta = D (rojo y azul) y E (verde)
	push bc			;8141   ; guarda B y HL
	push hl			;8142
	ld b,a			;8143   ; B = color
	ld a,(0c02fh)		;8144   ; el puerto de registros del VDP
	inc a			;8147
	ld c,a			;8148
	di			;8149   ; sin interrupciones
	out (c),b		;814a   ; R#16 = color...
	ld a,090h		;814c   ; ...de la paleta
	out (c),a		;814e
	inc c			;8150   ; el puerto de la paleta
	out (c),d		;8151   ; rojo y azul
	out (c),e		;8153   ; verde
	ei			;8155   ; con interrupciones
	pop hl			;8156
	pop bc			;8157
	ret			;8158
paleta_inicial:		; los 16 colores de la tabla 0x8178 (dos bytes cada uno)
	ld hl,0816dh		;8159   ; la tabla
	ld b,010h		;815c   ; 16 colores...
	ld a,000h		;815e   ; ...desde el 0
bucle_paleta:		; un color de la tabla y el siguiente
	ld d,(hl)			;8160   ; rojo y azul
	inc hl			;8161   ; rojo y azul
	ld e,(hl)			;8162   ; verde
	inc hl			;8163   ; verde
	push af			;8164   ; el color
	call pon_color		;8165   ; pon_color
	pop af			;8168
	inc a			;8169   ; el color siguiente
	djnz bucle_paleta		;816a   ; los 16
	ret			;816c

; ----------------------------------------------------------------------
; DATOS paleta: los 16 colores de paleta_inicial: (rojo x 16 + azul, verde)
;   cada uno
;   0x816d..0x818d  (32 bytes)
DATA_paleta:
	defb 000h,000h,000h,000h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,027h,006h	; 816d  ......3...'.Q.'.
	defb 071h,001h,073h,003h,061h,006h,077h,007h,011h,004h,065h,002h,055h,005h,077h,007h	; 817d  q.s.a.w...e.U.w.

; ======================================================================
; CODIGO 0x818d..0x823a  (173 bytes)
; ======================================================================


paleta_lista:		; pone los colores de la lista HL: (color, rojo-azul, verde) hasta un 0xFF
	ld a,(hl)			;818d   ; el numero del color
	inc hl			;818e   ; 0xFF: se acabo
	inc a			;818f   ; 0xFF: se acabo
	ret z			;8190
	dec a			;8191
	ld d,(hl)			;8192   ; rojo y azul
	inc hl			;8193   ; rojo y azul
	ld e,(hl)			;8194   ; verde
	inc hl			;8195   ; verde
	call pon_color		;8196   ; pon_color
	jr paleta_lista		;8199   ; el siguiente de la lista
espera_vdp:		; espera a que el VDP acabe la orden que este haciendo (bit CE de S#2)
	ld a,002h		;819b   ; S#2
	call lee_estado		;819d   ; lee_estado
	rra			;81a0   ; CE al acarreo: 1 mientras trabaja
	jp c,espera_vdp		;81a1   ; trabajando: otra vez
	ret			;81a4
lee_estado:		; A = registro de estado A del VDP; deja R#15 a 0
	push bc			;81a5   ; guarda BC y HL
	push hl			;81a6
	ld hl,(0c02eh)		;81a7   ; los puertos del VDP
	inc h			;81aa   ; +1: registros...
	inc l			;81ab   ; ...y estado
	ld c,h			;81ac
	di			;81ad   ; sin interrupciones
	out (c),a		;81ae   ; R#15 = A...
	ld a,08fh		;81b0   ; R#15
	out (c),a		;81b2
	ld c,l			;81b4   ; ...y se lee
	in a,(c)		;81b5   ; ...y se lee
	push af			;81b7   ; A, para devolverlo
	xor a			;81b8   ; R#15 = 0 otra vez
	ld c,h			;81b9
	out (c),a		;81ba   ; R#15...
	ld a,08fh		;81bc   ; ...= 0
	out (c),a		;81be
	ei			;81c0   ; con interrupciones
	pop af			;81c1
	pop hl			;81c2
	pop bc			;81c3
	ret			;81c4
raya_h:		; orden LINE del VDP en la pagina 0: raya horizontal de B puntos (0 = 256) desde (H, L), color C
	ld e,000h		;81c5   ; E = pagina
raya_h_pag:		; la misma raya en la pagina E
	push de			;81c7   ; espera a que el VDP este libre
	call espera_vdp		;81c8   ; espera a que el VDP este libre
	pop de			;81cb
	push bc			;81cc   ; el largo y el color
	ld a,(0c02fh)		;81cd   ; el puerto de registros
	inc a			;81d0
	ld c,a			;81d1
	ld a,024h		;81d2   ; R#17 = 36: desde DX, con avance
	di			;81d4   ; sin interrupciones mientras
	out (c),a		;81d5   ; R#17...
	ld a,091h		;81d7   ; R#17 = 36
	out (c),a		;81d9
	inc c			;81db   ; el puerto de registros indirectos
	inc c			;81dc
	out (c),h		;81dd   ; DX = H
	xor a			;81df   ; DX alto = 0
	out (c),a		;81e0   ; DX alto = 0
	out (c),l		;81e2   ; DY = L, en la pagina E
	out (c),e		;81e4   ; DY alto = pagina
	pop hl			;81e6   ; H = largo, L = color
	out (c),h		;81e7   ; largo...
	xor a			;81e9   ; ...0 es 256
	cp h			;81ea   ; 0 es 256
	jr nz,L_81EE		;81eb   ; B distinto de 0...
	inc a			;81ed   ; ...0 es 256
L_81EE:
	out (c),a		;81ee   ; NX alto
	xor a			;81f0   ; el lado corto a 0
	out (c),a		;81f1
	out (c),a		;81f3
	out (c),l		;81f5   ; color
	out (c),a		;81f7   ; ARG = 0: el lado largo es el horizontal
	ld a,070h		;81f9   ; LINE
	out (c),a		;81fb   ; LINE
	ei			;81fd   ; con interrupciones
	ret			;81fe
raya_v:		; orden LINE del VDP en la pagina 0: raya vertical de B puntos (0 = 256) desde (H, L), color C
	ld e,000h		;81ff   ; pagina 0
	push de			;8201   ; espera a que el VDP este libre
	call espera_vdp		;8202   ; espera a que el VDP este libre
	pop de			;8205
	push bc			;8206   ; el largo y el color
	ld a,(0c02fh)		;8207   ; el puerto de registros
	inc a			;820a
	ld c,a			;820b
	ld a,024h		;820c   ; R#17 = 36: desde DX, con avance
	di			;820e   ; sin interrupciones mientras
	out (c),a		;820f   ; R#17...
	ld a,091h		;8211   ; R#17 = 36
	out (c),a		;8213
	inc c			;8215   ; el puerto de registros indirectos
	inc c			;8216
	out (c),h		;8217   ; DX = H
	xor a			;8219   ; DX alto = 0
	out (c),a		;821a   ; DX alto = 0
	out (c),l		;821c   ; DY = L, en la pagina E
	out (c),e		;821e   ; DY alto = pagina
	pop hl			;8220   ; H = largo, L = color
	out (c),h		;8221   ; largo...
	xor a			;8223   ; ...0 es 256
	cp h			;8224   ; 0 es 256
	jr nz,L_8228		;8225   ; B distinto de 0...
	inc a			;8227   ; ...0 es 256
L_8228:
	out (c),a		;8228   ; NX alto
	xor a			;822a   ; el lado corto a 0
	out (c),a		;822b
	out (c),a		;822d
	out (c),l		;822f   ; color
	inc a			;8231   ; ARG = 1: el lado largo es el vertical
	out (c),a		;8232
	ld a,070h		;8234   ; LINE
	out (c),a		;8236   ; LINE
	ei			;8238   ; con interrupciones
	ret			;8239

; ----------------------------------------------------------------------
; DATOS restos_dibujo: codigo que nadie llama: envolturas de raya_h, raya_v y
;   rellena que guardan los registros (las mismas del disco 1)
;   0x823a..0x8273  (57 bytes)
DATA_restos_dibujo:
	defb 0afh,043h,0cdh,059h,082h,042h,0cdh,066h,082h,0e5h,008h,07dh,03dh,083h,06fh,042h	; 823a  .C.Y.B.f...}=.oB
	defb 008h,0cdh,066h,082h,0e1h,008h,07ch,03dh,082h,067h,043h,008h,0c3h,059h,082h,0e5h	; 824a  ..f...|=.gC..Y..
	defb 0d5h,0c5h,0f5h,05fh,0cdh,001h,082h,0f1h,0c1h,0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0f5h	; 825a  ..._............
	defb 05fh,0cdh,0c7h,081h,0f1h,0c1h,0d1h,0e1h,0c9h	; 826a  _........

; ======================================================================
; CODIGO 0x8273..0x844c  (473 bytes)
; ======================================================================


rellena:		; orden HMMV del VDP: rellena el rectangulo de B x C (0 = 256) desde (H, L) en la pagina D con el byte A (dos puntos)
	ex af,af'			;8273   ; A, para luego
	call espera_vdp		;8274   ; espera a que el VDP este libre
	push bc			;8277
	ld a,(0c02fh)		;8278   ; el puerto de registros
	inc a			;827b
	ld c,a			;827c
	ld a,024h		;827d   ; R#17 = 36: desde DX, con avance
	di			;827f   ; sin interrupciones mientras
	out (c),a		;8280   ; R#17...
	ld a,091h		;8282
	out (c),a		;8284
	inc c			;8286
	inc c			;8287
	out (c),h		;8288   ; DX = H
	xor a			;828a   ; DX alto = 0
	out (c),a		;828b
	out (c),l		;828d   ; DY = L...
	out (c),d		;828f   ; ...pagina D
	pop hl			;8291   ; H = ancho, L = alto
	out (c),h		;8292   ; NX = ancho...
	cp h			;8294   ; ...0 es 256
	jr nz,L_8298		;8295   ; ancho distinto de 0...
	inc a			;8297   ; ...0 es 256
L_8298:
	out (c),a		;8298   ; NX alto
	xor a			;829a
	out (c),l		;829b   ; NY = alto...
	cp l			;829d   ; ...0 es 256
	jr nz,L_82A1		;829e   ; alto distinto de 0...
	inc a			;82a0   ; ...0 es 256
L_82A1:
	out (c),a		;82a1   ; NY alto
	ex af,af'			;82a3   ; el byte de relleno
	out (c),a		;82a4
	xor a			;82a6   ; ARG = 0
	out (c),a		;82a7
	ld a,0c0h		;82a9   ; HMMV
	out (c),a		;82ab
	ei			;82ad   ; con interrupciones
	ret			;82ae
copia:		; orden HMMM del VDP: copia B x C puntos de (H, L) a (D, E); A = pagina de destino x 4 + pagina de origen
	ex af,af'			;82af   ; las paginas, para luego
	call espera_vdp		;82b0   ; espera a que el VDP este libre
	push bc			;82b3
	ld a,(0c02fh)		;82b4   ; el puerto de registros
	inc a			;82b7
	ld c,a			;82b8
	ld a,020h		;82b9   ; R#17 = 32: desde SX, con avance
	di			;82bb   ; sin interrupciones mientras
	out (c),a		;82bc   ; R#17...
	ld a,091h		;82be
	out (c),a		;82c0
	inc c			;82c2
	inc c			;82c3
	out (c),h		;82c4   ; SX = H
	xor a			;82c6   ; SX alto = 0
	out (c),a		;82c7
	out (c),l		;82c9   ; SY = L...
	ex af,af'			;82cb   ; las paginas
	ld l,a			;82cc
	and 003h		;82cd   ; ...en la pagina de origen (bits 0-1 de A)
	out (c),a		;82cf
	out (c),d		;82d1   ; DX = D
	xor a			;82d3   ; DX alto = 0
	out (c),a		;82d4
	out (c),e		;82d6   ; DY = E...
	ld a,l			;82d8   ; ...en la pagina de destino (bits 2-3 de A)
	rra			;82d9
	rra			;82da
	and 003h		;82db
	out (c),a		;82dd
	pop hl			;82df   ; H = ancho, L = alto
	out (c),h		;82e0   ; NX
	xor a			;82e2   ; NX alto = 0
	out (c),a		;82e3
	out (c),l		;82e5   ; NY
	out (c),a		;82e7   ; ARG y lo demas a 0
	out (c),a		;82e9
	out (c),a		;82eb
	ld a,0d0h		;82ed   ; HMMM
	out (c),a		;82ef
	ei			;82f1   ; con interrupciones
	ret			;82f2
manda_bytes:		; orden HMMC del VDP: el rectangulo de B x C puntos en (D, E) de la pagina A se llena con los bytes de HL, uno cada vez que el VDP lo pide
	ex af,af'			;82f3   ; la pagina, para luego
	call espera_vdp		;82f4   ; espera a que el VDP este libre
	push bc			;82f7
	ld a,(0c02fh)		;82f8   ; el puerto de registros
	inc a			;82fb
	ld c,a			;82fc
	ld a,024h		;82fd   ; R#17 = 36: desde DX, con avance
	di			;82ff   ; sin interrupciones mientras
	out (c),a		;8300   ; R#17...
	ld a,091h		;8302
	out (c),a		;8304
	inc c			;8306
	inc c			;8307
	out (c),d		;8308   ; DX = D
	xor a			;830a   ; DX alto = 0
	out (c),a		;830b
	out (c),e		;830d   ; DY = E...
	ex af,af'			;830f
	out (c),a		;8310   ; ...pagina A
	pop de			;8312   ; D = ancho, E = alto
	out (c),d		;8313   ; NX
	xor a			;8315
	out (c),a		;8316   ; NX alto = 0
	out (c),e		;8318   ; NY
	out (c),a		;831a   ; NY alto = 0
	ld a,(hl)			;831c   ; el primer byte va con la orden
	inc hl			;831d
	out (c),a		;831e
	xor a			;8320   ; ARG = 0
	out (c),a		;8321
	ld a,0f0h		;8323   ; HMMC
	out (c),a		;8325
	dec c			;8327
	dec c			;8328
	ld a,0ach		;8329   ; R#17 = 44 sin avance: todo lo que se mande ira al registro de color
	out (c),a		;832b   ; R#17...
	ld a,091h		;832d
	out (c),a		;832f
	inc c			;8331   ; el puerto de registros indirectos
	inc c			;8332
bucle_bytes:		; manda el siguiente byte cuando el VDP lo pide (TR) hasta que acaba (CE)
	ld a,002h		;8333   ; S#2
	call lee_estado		;8335
	rra			;8338   ; CE al acarreo
	ret nc			;8339   ; ha acabado
	add a,a			;833a   ; TR...
	add a,a			;833b   ; ...al acarreo
	jr nc,bucle_bytes		;833c   ; aun no quiere otro
	ld a,(hl)			;833e   ; el siguiente byte
	inc hl			;833f
	out (c),a		;8340   ; al VDP
	jr bucle_bytes		;8342
copia_lineas:		; orden YMMM del VDP: copia D lineas (0 = 256) de la fila L a la E, desde la columna H hasta el borde; A = pagina de destino x 4 + de origen
	ex af,af'			;8344   ; las paginas, para luego
	call espera_vdp		;8345   ; espera a que el VDP este libre
	ld a,(0c02fh)		;8348   ; el puerto de registros
	inc a			;834b
	ld c,a			;834c
	ld a,022h		;834d   ; R#17 = 34: desde SY, con avance
	di			;834f   ; sin interrupciones mientras
	out (c),a		;8350   ; R#17...
	ld a,091h		;8352
	out (c),a		;8354
	inc c			;8356
	inc c			;8357
	out (c),l		;8358   ; SY = L...
	ex af,af'			;835a   ; las paginas
	ld l,a			;835b
	and 003h		;835c
	out (c),a		;835e   ; ...pagina de origen
	out (c),h		;8360   ; DX = H
	xor a			;8362   ; DX alto = 0
	out (c),a		;8363
	out (c),e		;8365   ; DY = E...
	ld a,l			;8367
	rra			;8368
	rra			;8369
	and 003h		;836a
	out (c),a		;836c   ; ...pagina de destino
	xor a			;836e   ; NX no cuenta
	out (c),a		;836f
	out (c),a		;8371
	out (c),d		;8373   ; NY = D...
	cp d			;8375   ; ...0 es 256
	jr nz,L_8379		;8376
	inc a			;8378   ; ...0 es 256
L_8379:
	out (c),a		;8379   ; NY alto
	xor a			;837b   ; ARG = 0
	out (c),a		;837c
	out (c),a		;837e
	ld a,0e0h		;8380   ; YMMM
	out (c),a		;8382
	ei			;8384   ; con interrupciones
	ret			;8385
copia_logica:		; orden LMMM del VDP: copia B x C puntos de (H, L) a (D, E) con operacion logica; A = pagina de origen x 64 + de destino x 16 + operacion
	ex af,af'			;8386   ; las paginas y la operacion, para luego
	call espera_vdp		;8387   ; espera a que el VDP este libre
	push bc			;838a
	ld a,(0c02fh)		;838b   ; el puerto de registros
	inc a			;838e
	ld c,a			;838f
	ld a,020h		;8390   ; R#17 = 32: desde SX, con avance
	di			;8392   ; sin interrupciones mientras
	out (c),a		;8393   ; R#17...
	ld a,091h		;8395
	out (c),a		;8397
	inc c			;8399
	inc c			;839a
	out (c),h		;839b   ; SX = H
	xor a			;839d   ; SX alto = 0
	out (c),a		;839e
	out (c),l		;83a0   ; SY = L...
	ex af,af'			;83a2
	rlca			;83a3   ; ...pagina de origen (bits 6-7 de A)
	rlca			;83a4
	ld l,a			;83a5
	and 003h		;83a6
	out (c),a		;83a8
	out (c),d		;83aa   ; DX = D
	xor a			;83ac   ; DX alto = 0
	out (c),a		;83ad
	out (c),e		;83af   ; DY = E...
	ld a,l			;83b1   ; ...pagina de destino (bits 4-5 de A)
	ld e,a			;83b2
	rlca			;83b3
	rlca			;83b4
	and 003h		;83b5
	out (c),a		;83b7
	pop hl			;83b9   ; H = ancho, L = alto
	out (c),h		;83ba   ; NX
	xor a			;83bc   ; NX alto = 0
	out (c),a		;83bd
	out (c),l		;83bf   ; NY
	out (c),a		;83c1   ; NY alto = 0
	out (c),a		;83c3   ; color y ARG a 0
	out (c),a		;83c5
	ld a,e			;83c7   ; la operacion (bits 0-3 de A)...
	rra			;83c8
	rra			;83c9
	and 00fh		;83ca
	or 090h		;83cc   ; ...con LMMM
	out (c),a		;83ce
	ei			;83d0   ; con interrupciones
	ret			;83d1
pinta_letras:		; pinta B caracteres de 1 bit por punto (8 bytes cada uno, en HL) en la pagina 1 desde (D, E), en el color C
	call pinta_letra		;83d2   ; uno
	call avanza_letra		;83d5   ; 8 puntos a la derecha (o a la fila siguiente)
	djnz pinta_letras		;83d8   ; B caracteres
	ret			;83da
expande:		; convierte el caracter de 8 x 8 de HL (1 bit por punto) en 32 bytes de SCREEN 5 en 0xD5C0: color C donde hay punto, 0 donde no
	ld b,008h		;83db   ; 8 filas
	ld de,0d5c0h		;83dd   ; el bufer
expande_fila:		; una fila del caracter: 8 puntos en 4 bytes
	push bc			;83e0   ; las filas que faltan
	push hl			;83e1   ; el caracter
	ex de,hl			;83e2   ; DE = caracter, HL = bufer
	ld a,(de)			;83e3   ; los 8 puntos de la fila
	ld d,a			;83e4
	ld b,004h		;83e5   ; 4 bytes de dos puntos
expande_par:		; dos puntos: 4 bits cada uno, entran por la derecha con rld
	ld a,c			;83e7   ; color si el bit esta...
	rl d		;83e8
	jr c,L_83ED		;83ea
	xor a			;83ec   ; ...0 si no
L_83ED:
	rld		;83ed   ; al byte del bufer
	ld a,c			;83ef
	rl d		;83f0   ; el bit siguiente
	jr c,L_83F5		;83f2
	xor a			;83f4
L_83F5:
	rld		;83f5
	inc hl			;83f7   ; el byte siguiente
	djnz expande_par		;83f8
	ex de,hl			;83fa   ; HL = caracter, DE = bufer
	pop hl			;83fb
	inc hl			;83fc   ; la fila siguiente del caracter
	pop bc			;83fd
	djnz expande_fila		;83fe   ; las 8
	ret			;8400
pinta_letra:		; pinta un caracter de 1 bit por punto (HL) en (D, E) de la pagina 1, color C; HL queda en el siguiente
	push bc			;8401   ; guarda todo
	push de			;8402
	push hl			;8403
	push de			;8404
	call expande		;8405   ; al bufer
	pop de			;8408
	ld b,d			;8409   ; cambia D y E: D = fila, E = columna
	ld d,e			;840a
	ld e,b			;840b
	srl d		;840c   ; (fila x 256 + columna) / 2...
	rr e		;840e
	ld a,d			;8410   ; ...+ 0x8000: la direccion en la pagina 1
	add a,080h		;8411
	ld d,a			;8413
	ld hl,0d5c0h		;8414   ; desde el bufer
	call copia_bloque		;8417   ; 8 filas de 4 bytes
	pop hl			;841a
	ld bc,00008h		;841b   ; el caracter siguiente
	add hl,bc			;841e
	pop de			;841f
	pop bc			;8420
	ret			;8421
copia_bloque:		; copia 8 filas de 4 bytes (8 x 8 puntos de SCREEN 5) de HL a la VRAM DE, 128 bytes (una fila de pantalla) entre una y otra
	push de			;8422   ; la direccion de VRAM
	ld b,008h		;8423   ; 8 filas
L_8425:
	push bc			;8425   ; las filas que faltan
	ld bc,00004h		;8426   ; 4 bytes
	call ldirvm		;8429   ; a la VRAM
	ex de,hl			;842c
	ld bc,00080h		;842d   ; la fila siguiente de la pantalla
	add hl,bc			;8430
	ex de,hl			;8431
	pop bc			;8432   ; una menos
	djnz L_8425		;8433   ; las 8
	pop de			;8435
	ret			;8436
copia_bloques:		; copia B bloques de 8 x 8 puntos (32 bytes cada uno, seguidos en HL) a la VRAM desde DE, uno al lado del otro en una pagina de 256 puntos
	push bc			;8437   ; los que faltan
	call copia_bloque		;8438   ; un bloque
	ld a,004h		;843b   ; 8 puntos a la derecha...
	add a,e			;843d
	cp 080h		;843e   ; ...hasta el borde de la pagina...
	jr nz,L_8447		;8440
	ld a,004h		;8442   ; ...y entonces 8 filas abajo, columna 0
	add a,d			;8444   ; 8 filas abajo
	ld d,a			;8445
	xor a			;8446
L_8447:
	ld e,a			;8447   ; la columna
	pop bc			;8448
	djnz copia_bloques		;8449   ; los B
	ret			;844b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x844c..0x8476  (42 bytes)
DATA_844C:
	defb 0d5h,006h,010h,0c5h,001h,008h,000h,0cdh,008h,08dh,0ebh,001h,080h,000h,009h,0ebh	; 844c  ................
	defb 0c1h,010h,0f0h,0d1h,0c9h,0c5h,0cdh,04ch,084h,03eh,008h,083h,0feh,080h,020h,005h	; 845c  .......L.>.... .
	defb 03eh,008h,082h,057h,0afh,05fh,0c1h,010h,0ech,0c9h	; 846c  >..W._....

; ======================================================================
; CODIGO 0x8476..0x84bc  (70 bytes)
; ======================================================================


escribe:		; escribe la lista de textos HL: (x, y, letras...), 0xFE = otro (x, y), 0xFF = fin
	ld c,0ffh		;8476   ; C = 0xFF: las letras se pintan
	jr texto_xy		;8478
borra_texto:		; la misma lista pero pintando el caracter 0 (blanco): borra lo que escribio escribe
	ld c,000h		;847a   ; C = 0: todo en blanco
texto_xy:		; D = x, E = y
	ld d,(hl)			;847c   ; x
	inc hl			;847d
	ld e,(hl)			;847e   ; y
	inc hl			;847f
bucle_texto:		; una letra y la siguiente
	ld a,(hl)			;8480   ; la letra
	inc hl			;8481
	ld b,a			;8482
	inc b			;8483   ; 0xFF: fin
	ret z			;8484
	inc b			;8485   ; 0xFE: otra posicion
	jr z,texto_xy		;8486
	cp 030h		;8488   ; las letras desde el 0 (0x30) van 0x20 mas abajo...
	jr c,L_848E		;848a   ; por debajo del 0, tal cual
	sub 020h		;848c   ; la A (0x41) es el 0x21
L_848E:
	and c			;848e   ; ...en blanco si C = 0
	call pinta_caracter		;848f   ; pinta_caracter
	ld a,d			;8492   ; 8 puntos a la derecha
	add a,008h		;8493
	ld d,a			;8495
	jr bucle_texto		;8496   ; la siguiente
pinta_caracter:		; pinta el caracter A (8 x 8, de la fuente de la pagina 1) en (D, E) de la pagina 0
	push bc			;8498   ; guarda BC, HL y DE
	push hl			;8499
	push de			;849a
	call en_fuente		;849b   ; donde esta en la fuente
	ld bc,00808h		;849e   ; 8 x 8
	ld a,001h		;84a1   ; de la pagina 1 a la 0
	call copia		;84a3   ; copia
	pop de			;84a6
	pop hl			;84a7
	pop bc			;84a8
	ret			;84a9
pinta_caracter2:		; lo mismo que pinta_caracter: otra copia de la rutina
	push bc			;84aa   ; guarda BC, HL y DE
	push hl			;84ab
	push de			;84ac
	call en_fuente		;84ad   ; donde esta en la fuente
	ld bc,00808h		;84b0   ; 8 x 8
	ld a,001h		;84b3   ; de la pagina 1 a la 0
	call copia		;84b5   ; copia
	pop de			;84b8
	pop hl			;84b9
	pop bc			;84ba
	ret			;84bb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x84bc..0x84ce  (18 bytes)
DATA_84BC:
	defb 0c5h,0e5h,0d5h,0cdh,0e0h,084h,001h,008h,008h,03eh,048h,0cdh,086h,083h,0d1h,0e1h	; 84bc  .........>H.....
	defb 0c1h,0c9h	; 84cc

; ======================================================================
; CODIGO 0x84ce..0x85fa  (300 bytes)
; ======================================================================


pinta_caracter_p1:		; pinta el caracter A (8 x 8) de la fuente en (D, E) de la pagina 1
	push bc			;84ce   ; guarda BC, HL y DE
	push hl			;84cf
	push de			;84d0
	call en_fuente		;84d1   ; donde esta en la fuente
	ld bc,00808h		;84d4   ; 8 x 8
	ld a,005h		;84d7   ; de la pagina 1 a la 1
	call copia		;84d9   ; copia
	pop de			;84dc
	pop hl			;84dd
	pop bc			;84de
	ret			;84df
en_fuente:		; H, L = donde esta el caracter A en la fuente: 32 por fila, a partir de la fila 0xD4 de la pagina 1
	ld b,a			;84e0   ; el caracter
	and 01fh		;84e1   ; columna = (A mod 32) x 8
	add a,a			;84e3   ; x 8
	add a,a			;84e4
	add a,a			;84e5
	ld h,a			;84e6   ; H = columna
	ld a,b			;84e7   ; fila = 0xD4 + (A / 32) x 8
	and 0e0h		;84e8   ; la fila del caracter (32 por fila)...
	rrca			;84ea   ; ...x 8 puntos
	rrca			;84eb
	add a,0d4h		;84ec   ; + 0xD4
	ld l,a			;84ee   ; L = fila
	ret			;84ef
avanza_letra:		; D += 8; al pasar del borde derecho, E += 8 (la linea siguiente)
	ld a,d			;84f0   ; x...
	add a,008h		;84f1   ; ...+ 8
	ld d,a			;84f3
	ret nz			;84f4   ; sin pasar del borde, hecho
	ld a,e			;84f5   ; y...
	add a,008h		;84f6   ; ...+ 8
	ld e,a			;84f8
	ret			;84f9
prepara:		; borra la RAM del juego, pone el gestor de errores de disco, guarda el gancho del reloj, lee los puertos del VDP, busca la FM, lee la musica y pone su interrupcion; luego todo va por interrupcion
	di			;84fa
	ld a,(0c015h)		;84fb   ; 0xC015 sobrevive al borrado
	exx			;84fe
	ld hl,0c000h		;84ff   ; 0xC000-0xD7FF a 0
	ld de,0c001h		;8502
	ld bc,017ffh		;8505
	ld (hl),000h		;8508
	ldir		;850a
	exx			;850c
	ld (0c015h),a		;850d   ; y en 0xC015
	call gestor_errores		;8510   ; su gestor de errores de disco
	ld hl,0fd9fh		;8513   ; los 5 bytes de H.TIMI (0xFD9F)...
	ld de,0c03dh		;8516   ; ...en 0xC03D
	ld bc,00005h		;8519
	ldir		;851c
	ld a,(0fcc1h)		;851e   ; en la BIOS principal...
	ld hl,00006h		;8521   ; ...0x0006: el puerto de lectura del VDP
	call 0000ch		;8524   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0c02eh),a		;8527   ; en 0xC02E
	ld a,(0fcc1h)		;852a
	ld hl,00007h		;852d   ; 0x0007: el de escritura
	call 0000ch		;8530   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0c02fh),a		;8533   ; en 0xC02F
	di			;8536   ; sin interrupciones
	call busca_fm		;8537   ; busca la FM...
	ld (0c062h),a		;853a   ; ...y lo que encontro en 0xC062
	call lee_musica		;853d   ; la musica que toque
	ld hl,0867bh		;8540   ; el gestor de cada cuadro: cuadro_normal
	ld (0c016h),hl		;8543
	ld a,0c3h		;8546   ; 0xC3 = jp
	ld (00038h),a		;8548   ; en 0x0038...
	ld hl,08602h		;854b
	ld (00039h),hl		;854e
	ld (0fd9ah),a		;8551   ; ...y en H.KEYI (0xFD9A)
	ld hl,08602h		;8554
	ld (0fd9bh),hl		;8557
	ld a,0c9h		;855a   ; H.TIMI = ret
	ld (0fd9fh),a		;855c
	ld a,001h		;855f   ; 0xC005 y 0xC006 a 1: cada_cuadro no hace nada aun
	ld (0c005h),a		;8561
	ld (0c006h),a		;8564
	call prepara_video		;8567   ; SCREEN 5 y lo demas
	xor a			;856a
	ld (0f3dbh),a		;856b   ; sin el clic de las teclas (CLIKSW)
	xor a			;856e
	ld (0c005h),a		;856f   ; cada_cuadro ya puede trabajar
	ld (0c006h),a		;8572
	xor a			;8575
	ld (0c059h),a		;8576   ; 0xC059 = 0: este disco SI lee el mando
	ei			;8579
espera:		; el bucle de siempre: todo pasa en la interrupcion
	jr espera		;857a
busca_fm:		; busca MSX-MUSIC en todos los slots: "OPLL" en 0x401C; con "APRL" en 0x4018 es la de dentro del ordenador (bit 0 de 0xD000), si no un cartucho (bit 1, y su slot en 0xBEFA); 0xC05B = 1 si la hay. Devuelve 0xD000
	xor a			;857c   ; 0xD000: lo encontrado
	ld (0d000h),a		;857d
	ld bc,00400h		;8580   ; B = 4 slots, C = el primero
	ld hl,0fcc1h		;8583   ; la tabla de slots ampliados de la BIOS
slot_sig:		; un slot primario
	push bc			;8586
	push hl			;8587
	ld a,(hl)			;8588
	bit 7,a		;8589   ; ampliado?
	jr nz,slot_ampliado		;858b
	ld a,c			;858d   ; sin ampliar: mira el slot tal cual
	call mira_slot		;858e
slot_otro:		; el siguiente
	pop hl			;8591
	pop bc			;8592
	inc hl			;8593
	inc c			;8594
	djnz slot_sig		;8595   ; los 4
	ld a,(0f342h)		;8597   ; la RAM otra vez en la pagina 1
	ld h,040h		;859a
	call 00024h		;859c   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0d000h)		;859f   ; lo encontrado
	ret			;85a2
slot_ampliado:		; un slot ampliado: sus 4 subslots
	call subslots		;85a3
	jr slot_otro		;85a6
subslots:		; mira los 4 subslots del slot C
	and 080h		;85a8   ; la marca de ampliado...
	or c			;85aa   ; ...con el primario
	ld b,004h		;85ab   ; 4 subslots
subslot_sig:		; uno
	push af			;85ad
	push bc			;85ae
	call mira_slot		;85af
	pop bc			;85b2
	pop af			;85b3
	add a,004h		;85b4   ; subslot siguiente
	djnz subslot_sig		;85b6
	ret			;85b8
mira_slot:		; pone el slot A en la pagina 1 y busca las marcas de MSX-MUSIC
	ld (0d001h),a		;85b9   ; el slot que se mira
	ld h,040h		;85bc
	call 00024h		;85be   ; BIOS ENASLT - Switches to specified slot and page definitively | en la pagina 1
	ld hl,0401ch		;85c1   ; en 0x401C...
	ld de,085fah		;85c4   ; ..."OPLL"
	call compara4		;85c7
	ret nz			;85ca   ; no: nada
	ld hl,04018h		;85cb   ; en 0x4018...
	ld de,085feh		;85ce   ; ..."APRL"
	call compara4		;85d1
	ld hl,0d000h		;85d4
	jr nz,fm_cartucho		;85d7
	set 0,(hl)		;85d9   ; la de dentro
	ld a,001h		;85db
	ld (0c05bh),a		;85dd   ; hay FM
	ret			;85e0
fm_cartucho:		; "OPLL" sin "APRL": un cartucho; su slot en 0xBEFA
	set 1,(hl)		;85e1   ; bit 1
	ld a,(0d001h)		;85e3
	ld (0befah),a		;85e6   ; su slot
	ld a,001h		;85e9
	ld (0c05bh),a		;85eb   ; hay FM
	ret			;85ee
compara4:		; Z si los 4 bytes de HL y DE son iguales
	ld b,004h		;85ef   ; 4 bytes
compara_sig:		; uno
	ld a,(de)			;85f1
	cp (hl)			;85f2
	ret nz			;85f3   ; distinto
	inc hl			;85f4
	inc de			;85f5
	djnz compara_sig		;85f6
	xor a			;85f8   ; iguales: Z
	ret			;85f9

; ----------------------------------------------------------------------
; DATOS marcas_fm: "OPLL" y "APRL", las marcas que busca busca_fm
;   0x85fa..0x8602  (8 bytes)
DATA_marcas_fm:
	defb 04fh,050h,04ch,04ch,041h,050h,052h,04ch	; 85fa  OPLLAPRL

; ======================================================================
; CODIGO 0x8602..0x88a6  (676 bytes)
; ======================================================================


interrupcion:		; la de cada cuadro y la de linea: guarda todos los registros, atiende y calla al VDP
	push af			;8602   ; todos los registros...
	push bc			;8603
	push de			;8604
	push hl			;8605
	push ix		;8606
	push iy		;8608
	ex af,af'			;860a   ; ...y los de reserva
	push af			;860b
	exx			;860c
	push bc			;860d
	push de			;860e
	push hl			;860f
	call atiende		;8610   ; atiende
	pop hl			;8613   ; y se devuelven
	pop de			;8614
	pop bc			;8615
	exx			;8616
	pop af			;8617
	ex af,af'			;8618
	pop iy		;8619
	pop ix		;861b
	pop hl			;861d
	pop de			;861e
	pop bc			;861f
	pop af			;8620
	ei			;8621   ; con interrupciones
	ret			;8622
atiende:		; si se esta leyendo el disco (0xC01F) solo llama al H.TIMI de antes; si no, al gestor de 0xC016
	ld a,(0c01fh)		;8623   ; leyendo el disco?
	and a			;8626   ; 0: no
	jr nz,en_disco		;8627
	ld hl,(0c016h)		;8629   ; el gestor de turno
	jp (hl)			;862c   ; al gestor (vuelve a interrupcion)
en_disco:		; durante la BDOS: calla al VDP y llama al H.TIMI de la BIOS (el motor de la disquetera)
	di			;862d   ; sin interrupciones
	call lee_s0		;862e   ; S#0
	ld de,(0c02eh)		;8631   ; los puertos del VDP
	inc d			;8635
	inc e			;8636
	di			;8637
	call lee_s1		;8638   ; S#1
	call r15_0		;863b   ; R#15 = 0
	ei			;863e   ; con interrupciones
	call 0c03dh		;863f   ; el H.TIMI guardado
	ret			;8642
modo_normal:		; sin interrupcion de linea, pagina 0, sin desplazamientos; gestor = cuadro_normal
	di			;8643   ; sin interrupciones mientras
	ld a,(0c02fh)		;8644   ; el puerto de registros
	ld c,a			;8647
	inc c			;8648
	ld a,(0f3dfh)		;8649   ; R#0 sin IE1...
	res 4,a		;864c   ; IE1 fuera
	out (c),a		;864e   ; R#0...
	ld (0f3dfh),a		;8650   ; ...y su copia
	ld a,080h		;8653   ; R#0
	out (c),a		;8655
	ld a,01fh		;8657   ; R#2 = 0x1F: se ve la pagina 0
	out (c),a		;8659
	ld a,082h		;865b   ; R#2
	out (c),a		;865d
	xor a			;865f   ; R#23 = 0
	ld b,a			;8660
	out (c),a		;8661
	ld a,097h		;8663   ; R#23
	out (c),a		;8665
	out (c),b		;8667   ; R#26 = 0 y R#27 = 0: sin desplazamiento horizontal (V9958)
	ld a,09ah		;8669   ; R#26
	out (c),a		;866b
	out (c),b		;866d   ; R#27
	ld a,09bh		;866f
	out (c),a		;8671
	ld hl,cuadro_normal		;8673   ; el gestor
	ld (0c016h),hl		;8676
	ei			;8679   ; con interrupciones
	ret			;867a
cuadro_normal:		; gestor de 0xC016 sin interrupcion de linea: calla al VDP y hace cada_cuadro
	call lee_s0		;867b   ; S#0
cuadro_normal2:		; calla S#1 y pasa a cada_cuadro
	ld de,(0c02eh)		;867e   ; los puertos del VDP
	inc d			;8682   ; +1: registros...
	inc e			;8683   ; ...y estado
	call lee_s1		;8684   ; S#1
	call r15_0		;8687   ; R#15 = 0
	jp cada_cuadro		;868a   ; y cada_cuadro
modo_carretera:		; interrupcion de linea, pagina 1 visible y R#25 = 7; gestor = cuadro_carretera
	di			;868d   ; sin interrupciones mientras
	ld a,(0c02fh)		;868e   ; el puerto de registros
	ld c,a			;8691
	inc c			;8692
	ld a,(0f3dfh)		;8693   ; R#0 con IE1: interrupcion de linea
	set 4,a		;8696   ; IE1
	out (c),a		;8698   ; R#0...
	ld (0f3dfh),a		;869a   ; ...y su copia
	ld a,080h		;869d
	out (c),a		;869f   ; R#0
	ld a,03fh		;86a1   ; R#2 = 0x3F: se ve la pagina 1
	out (c),a		;86a3
	ld a,082h		;86a5
	out (c),a		;86a7   ; R#2
	ld a,007h		;86a9   ; R#25 = 7 (V9958: tapa los 8 puntos de la izquierda, dos paginas en horizontal y WTE)
	out (c),a		;86ab
	ld a,099h		;86ad
	out (c),a		;86af   ; R#25
	ld hl,cuadro_carretera		;86b1   ; el gestor
	ld (0c016h),hl		;86b4
	ei			;86b7   ; con interrupciones
	ret			;86b8
cuadro_carretera:		; gestor de modo_carretera: en la linea, el desplazamiento linea a linea; en el cuadro, la parte de arriba
	call lee_s0		;86b9   ; S#0
en_linea:		; la interrupcion de linea: enciende sprites, espera el borde de la linea y desplaza linea a linea
	and a			;86bc   ; bit 7 = interrupcion de cuadro
	jp m,en_cuadro		;86bd
	di			;86c0
	ld de,(0c02eh)		;86c1   ; los puertos del VDP
	inc d			;86c5
	inc e			;86c6
	ld c,d			;86c7   ; el de registros
	ld a,(0ffe7h)		;86c8   ; R#8 sin SPD: sprites
	and 0fdh		;86cb
	out (c),a		;86cd   ; R#8...
	ld (0ffe7h),a		;86cf   ; ...y su copia
	ld a,088h		;86d2   ; R#8
	out (c),a		;86d4
	ld a,002h		;86d6   ; R#15 = 2
	out (c),a		;86d8
	ld a,08fh		;86da   ; R#15
	out (c),a		;86dc
	ld c,e			;86de   ; el de estado
espera_hr:		; espera el retrazado horizontal (bit HR de S#2)
	in a,(c)		;86df   ; S#2
	and 020h		;86e1   ; HR
	jr z,espera_hr		;86e3   ; aun no
	call scroll_lineas		;86e5   ; el desplazamiento de cada linea
	ld a,001h		;86e8   ; S#1: calla la interrupcion de linea
	di			;86ea
	out (c),a		;86eb   ; R#15 = 1...
	ld a,08fh		;86ed
	out (c),a		;86ef
	ld c,e			;86f1
	in a,(c)		;86f2   ; ...S#1
	ld c,d			;86f4
	xor a			;86f5   ; R#15 = 0
	di			;86f6
	out (c),a		;86f7   ; R#15 = 0
	ld a,08fh		;86f9
	out (c),a		;86fb
	ld a,003h		;86fd   ; R#11 = 3...
	out (c),a		;86ff
	ld a,08bh		;8701
	out (c),a		;8703
	ld a,03fh		;8705   ; ...y R#6 = 0x3F: abajo, otra tabla de sprites y otros dibujos
	out (c),a		;8707
	ld a,086h		;8709
	out (c),a		;870b
cada_cuadro:		; lo de cada cuadro: la musica, el mando y el estado del cargador (sin entrar dos veces)
	ei			;870d   ; con interrupciones
	ld hl,0c006h		;870e   ; ya dentro?
	ld a,(hl)			;8711
	and a			;8712
	ret nz			;8713   ; si, fuera
	ld (hl),001h		;8714   ; dentro
	call 09006h		;8716   ; -> son2fm entrada_cuadro o son2 entrada_cuadro | la musica de cada cuadro
	xor a			;8719   ; fuera
	ld (0c006h),a		;871a
	ld hl,0c005h		;871d   ; el mando y el estado, si no estan ya en marcha
	ld a,(hl)			;8720   ; ya en marcha?
	and a			;8721
	jr nz,sale_cuadro		;8722   ; si
	inc (hl)			;8724   ; dentro
	ei			;8725
	call mando_cuadro		;8726   ; el mando
	call estado		;8729   ; el estado
	xor a			;872c   ; fuera
	ld (0c005h),a		;872d
sale_cuadro:		; vuelve
	ret			;8730
en_cuadro:		; la interrupcion de cuadro: desplazamiento horizontal de arriba (0xC023), desplazamiento vertical, linea de la siguiente interrupcion, pagina 0 y sin sprites; con 0xC09B = 0, la tabla de sprites de arriba; y en el paso 3 del juego, una cuenta que a los 24 cuadros abandona lo que estaba en marcha (pila de 0xC09F)
	ld de,(0c02eh)		;8731   ; los puertos del VDP
	inc d			;8735   ; +1: registros...
	inc e			;8736   ; ...y estado
	ld c,d			;8737
	ld a,001h		;8738   ; R#15 = 1...
	out (c),a		;873a
	ld a,08fh		;873c
	out (c),a		;873e
	ld c,e			;8740
	in a,(c)		;8741   ; ...S#1
	ld a,(0c023h)		;8743   ; el desplazamiento de arriba
	ld l,a			;8746
	neg		;8747   ; los 3 bits finos: R#27 = (-x) and 7...
	and 007h		;8749   ; finos
	ld b,a			;874b
	ld a,l			;874c   ; ...y R#26 = x / 8 (+1 si hay finos)
	rra			;874d   ; / 8
	rra			;874e
	rra			;874f
	ld h,a			;8750
	ld a,b			;8751
	and a			;8752
	jr z,L_8756		;8753   ; sin finos, tal cual
	inc h			;8755   ; con finos, una columna mas
L_8756:
	ld a,h			;8756
	and 01fh		;8757   ; hasta 31
	out (c),a		;8759   ; R#26
	ld a,09ah		;875b   ; R#26
	out (c),a		;875d
	out (c),b		;875f   ; R#27
	inc a			;8761   ; R#27
	out (c),a		;8762
	ld a,(0c029h)		;8764   ; R#23 = (0xC029) - 13
	sub 00dh		;8767   ; - 13
	out (c),a		;8769
	ld a,097h		;876b   ; R#23
	out (c),a		;876d
	ld a,(0c029h)		;876f   ; 0xC029 negativa, cuenta...
	and a			;8772
	jp m,L_8777		;8773
	xor a			;8776   ; ...si no, 0
L_8777:
	add a,030h		;8777   ; + 0x30 + (0xC03A)...
	ld b,a			;8779   ; B
	ld a,(0c03ah)		;877a
	add a,b			;877d
	out (c),a		;877e   ; ...= R#19: la linea de la interrupcion
	ld a,093h		;8780   ; R#19
	out (c),a		;8782
	ld a,01fh		;8784   ; R#2 = 0x1F: pagina 0 arriba
	out (c),a		;8786
	ld a,082h		;8788   ; R#2
	out (c),a		;878a
	ld a,(0ffe7h)		;878c   ; R#8 con SPD: sin sprites arriba
	or 002h		;878f   ; SPD
	out (c),a		;8791   ; R#8...
	ld (0ffe7h),a		;8793   ; ...y su copia
	ld a,088h		;8796
	out (c),a		;8798   ; R#8
	ld a,(0c09bh)		;879a   ; 0xC09B a 0...
	and a			;879d
	ret nz			;879e
	ld a,001h		;879f   ; ...R#11 = 1 y R#6 = 0x1F: arriba, la tabla de sprites y los dibujos de siempre
	out (c),a		;87a1
	ld a,08bh		;87a3
	out (c),a		;87a5
	ld a,01fh		;87a7
	out (c),a		;87a9
	ld a,086h		;87ab
	out (c),a		;87ad
	ld a,(0c047h)		;87af   ; en el paso 3 del juego (0xC047)...
	cp 003h		;87b2
	ret nz			;87b4
	ld a,(0c0a2h)		;87b5   ; ...con la cuenta de 0xC0A2 en marcha...
	and a			;87b8
	ret z			;87b9
	ld hl,0c0a1h		;87ba   ; ...cada cuadro hasta 24...
	inc (hl)			;87bd
	ld a,(hl)			;87be
	cp 018h		;87bf
	ret c			;87c1
	xor a			;87c2   ; ...se para, 0xC0A4 = 4...
	ld (hl),a			;87c3
	ld (0c0a2h),a		;87c4
	ld a,004h		;87c7
	ld (0c0a4h),a		;87c9
	ld sp,(0c09fh)		;87cc   ; ...y se vuelve a la pila guardada en 0xC09F: lo que estaba en marcha se abandona
	ei			;87d0
	ret			;87d1
scroll_a_0:		; R#26 = R#27 = 0: sin desplazamiento horizontal (C = puerto de registros)
	ld c,d			;87d2
	xor a			;87d3   ; 0
	out (c),a		;87d4   ; R#26...
	ld a,09ah		;87d6
	out (c),a		;87d8   ; ...= 0
	xor a			;87da
	out (c),a		;87db   ; R#27...
	ld a,09bh		;87dd
	out (c),a		;87df   ; ...= 0
	ret			;87e1
scroll_lineas:		; el efecto de la carretera: en cada linea un desplazamiento horizontal sacado de la tabla 0xD820 (o 0xC620, un cuadro si y otro no si 0xC40F no es 0), leida con la pila
	ld (0c01dh),sp		;87e2   ; la pila de verdad
tabla_pila:		; la pila apunta a la tabla
	ld sp,0d820h		;87e6   ; la tabla
	ld a,(0c020h)		;87e9   ; la tabla doble solo si 0xC020 no es 1...
	dec a			;87ec
	jr z,salta_lineas		;87ed
	ld a,(0c40fh)		;87ef   ; ...0xC40F no es 0...
	and a			;87f2
	jr z,salta_lineas		;87f3
	ld a,(0c123h)		;87f5   ; ...y 0xC123 no es 0
	and a			;87f8
	jr z,salta_lineas		;87f9   ; una sola
	ld hl,0c021h		;87fb   ; un cuadro cada una
	inc (hl)			;87fe   ; cuadro par o impar
	bit 0,(hl)		;87ff
	jr z,salta_lineas		;8801
	ld sp,0c620h		;8803   ; la otra tabla
salta_lineas:		; B = 0x3D - (0xC03A) lineas; se saltan las de arriba que no se ven
	ld a,(0c03ah)		;8806   ; lineas tapadas arriba
	ld l,a			;8809
	ld a,03dh		;880a   ; lineas de la tabla...
	sub l			;880c
	sla l		;880d   ; dos bytes por linea
	ld b,a			;880f   ; B = lineas que se ven
	ld h,000h		;8810
	ld a,(0c029h)		;8812   ; con 0xC029 entre 1 y 15, se ven mas lineas y la tabla empieza antes
	dec a			;8815
	cp 00fh		;8816   ; entre 1 y 15?
	jr nc,L_8826		;8818   ; no: tal cual
	inc a			;881a
	ld c,a			;881b   ; C = las de mas
	add a,b			;881c
	ld b,a			;881d   ; B = lineas que se ven
	ld a,l			;881e
	sla c		;881f   ; dos bytes por linea...
	sub c			;8821   ; ...la tabla empieza antes
	ld l,a			;8822
	jr nc,L_8826		;8823   ; sin pasar del 0
	dec h			;8825   ; con acarreo
L_8826:
	add hl,sp			;8826   ; la pila...
	ld sp,hl			;8827   ; ...en la tabla
	ld c,d			;8828   ; R#2 = 0x3F: desde aqui la pagina 1
	ld a,03fh		;8829
	out (c),a		;882b   ; R#2...
	ld a,082h		;882d   ; ...pagina 1
	out (c),a		;882f
	pop hl			;8831   ; la palabra de la primera linea...
	ld a,h			;8832   ; R#26 = -(palabra / 1024) and 0x3F
	rra			;8833
	rra			;8834
	neg		;8835
	and 03fh		;8837
	add hl,hl			;8839   ; R#27 = (palabra x 2 / 256) and 7
	ld l,a			;883a
	ld a,h			;883b
	and 007h		;883c
	ld h,a			;883e
	xor a			;883f   ; R#23 = 0
	out (c),a		;8840
	ld a,097h		;8842
	out (c),a		;8844   ; R#23
	jr pon_scroll		;8846   ; la primera sin esperar
linea_sig:		; la palabra de la linea siguiente: R#26 y R#27 que tocan
	pop hl			;8848
	ld a,h			;8849   ; R#26 = -(palabra / 1024) and 0x3F
	rra			;884a
	rra			;884b
	neg		;884c
	and 03fh		;884e
	add hl,hl			;8850   ; R#27 = (palabra x 2 / 256) and 7
	ld l,a			;8851
	ld a,h			;8852
	and 007h		;8853
	ld h,a			;8855
	ld c,e			;8856   ; el puerto de estado
espera_hr2:		; espera el retrazado horizontal
	in a,(c)		;8857   ; S#2
	and 020h		;8859   ; HR
	jr z,espera_hr2		;885b   ; aun no
pon_scroll:		; escribe R#26 y R#27 de esta linea
	ld c,d			;885d   ; el de registros
	out (c),l		;885e   ; R#26
	ld a,09ah		;8860
	out (c),a		;8862   ; R#26
	out (c),h		;8864   ; R#27
	inc a			;8866
	out (c),a		;8867   ; R#27
	djnz linea_sig		;8869   ; B lineas
	ld b,000h		;886b   ; al acabar, sin desplazamiento
	out (c),b		;886d   ; R#26 = 0...
	ld a,09ah		;886f
	out (c),a		;8871
	out (c),b		;8873   ; ...R#27 = 0
	inc a			;8875
	out (c),a		;8876
	ld sp,(0c01dh)		;8878   ; la pila de verdad
	ret			;887c   ; vuelve
lee_s1:		; A = S#1: calla la interrupcion de linea (deja R#15 = 1)
	ld c,d			;887d   ; el puerto de registros
	ld a,001h		;887e   ; R#15 = 1
	out (c),a		;8880
	ld a,08fh		;8882   ; R#15
	out (c),a		;8884
	ld c,e			;8886   ; el puerto de estado
	in a,(c)		;8887   ; S#1
	ret			;8889
r15_2:		; R#15 = 2 (C = puerto de registros)
	ld c,d			;888a   ; el puerto de registros
	ld a,002h		;888b
	out (c),a		;888d   ; R#15...
	ld a,08fh		;888f
	out (c),a		;8891   ; ...= 2
	ret			;8893
r15_0:		; R#15 = 0 (C = puerto de registros)
	xor a			;8894   ; R#15 = 0
	out (c),a		;8895
	ld a,08fh		;8897
	out (c),a		;8899
	ret			;889b
estado:		; cuenta el cuadro y hace el estado del cargador (0xC000) de la tabla 0x88A6
	ld hl,0c003h		;889c   ; 0xC003: cuadros
L_889F:
	inc (hl)			;889f
	ld a,(0c000h)		;88a0   ; el estado
por_estado:		; despacha 0xC000
	call despacha		;88a3   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_estados: 0 = la primera pantalla, 1 = el titulo, 2 = vuelta al
;   0, 3 = prepara, 4 = el juego
;   0x88a6..0x88b0  (10 bytes)
DATA_tabla_estados:
	defb 0b0h,088h,0c4h,088h,0e0h,088h,0e2h,088h,0ech,088h	; 88a6  ..........

; ======================================================================
; CODIGO 0x88b0..0x89f8  (328 bytes)
; ======================================================================


estado_pre:		; la primera pantalla (sectores 2-3 en 0x4000) hasta que pone 0xC010 a 0; entonces 0xC05A = 0x90 y al titulo
	call paso_pre		;88b0   ; su paso
	ld a,(0c010h)		;88b3   ; aun corriendo
	and a			;88b6
	ret nz			;88b7   ; aun no
	ld a,001h		;88b8
	ld (0c010h),a		;88ba   ; se marca otra vez...
	ld a,090h		;88bd   ; la cuenta del titulo: 0x90 x 16 cuadros
	ld (0c05ah),a		;88bf
	jr estado_sig		;88c2   ; ...y al estado siguiente
estado_titulo:		; el titulo; con 0xC059 = 0 (este disco) no hay cuenta: se sale con el mando
	call paso_titulo		;88c4   ; su paso
	ld a,(0c059h)		;88c7   ; sin mando (0xC059 = 1) cuenta...
	and a			;88ca
	ret z			;88cb   ; ...con mando, nada
	ld a,(0c003h)		;88cc   ; una vez cada 16 cuadros
	and 00fh		;88cf
	ret nz			;88d1
	ld hl,0c05ah		;88d2   ; 0x90 al empezar
	dec (hl)			;88d5
	ret nz			;88d6   ; aun no
	call modo_normal		;88d7   ; antes, modo_normal
	ld a,003h		;88da   ; al estado 3
	ld (0c000h),a		;88dc   ; al estado 3
	ret			;88df
estado_2:		; vuelve al estado 0
	jr al_estado_0		;88e0   ; al estado 0
estado_prepara:		; para la musica, borra las pantallas y pasa al estado 4
	ld a,001h		;88e2   ; orden 1 a la musica
	call 09003h		;88e4   ; -> son2fm entrada_pide o son2 entrada_pide
	call borra_pantallas		;88e7   ; SCREEN 5, borra las dos paginas
	jr estado_sig		;88ea   ; estado siguiente
estado_juego:		; los menus y la carrera; cuando 0xC010 queda a 0, otra vez el estado 0
	call paso_juego		;88ec   ; su paso
	ld a,(0c010h)		;88ef   ; sigue en marcha?
	and a			;88f2
	ret nz			;88f3   ; si
al_estado_0:		; 0xC000 = 0xC001 = 0
	xor a			;88f4   ; estado y paso a 0
	ld (0c000h),a		;88f5
	ld (0c001h),a		;88f8
	ret			;88fb
estado_sig:		; 0xC000 + 1, paso y subpaso a 0
	ld hl,0c000h		;88fc   ; estado + 1
	inc (hl)			;88ff
	xor a			;8900   ; paso 0
	ld (0c001h),a		;8901
	ld (0c00fh),a		;8904   ; subpaso 0
	ret			;8907
bdos_sin:		; llama a la BDOS como bdos pero sin mandar parar la musica
	push af			;8908   ; A intacto
	jr bdos_espera		;8909
bdos:		; manda parar la musica, espera a que 0xC0A6 sea 0 y llama a la BDOS (0xF37D) con 0xC01F = 1
	push af			;890b
	ld a,001h		;890c   ; orden 1 a la musica
	call 09003h		;890e   ; -> son2fm entrada_pide o son2 entrada_pide
bdos_espera:		; espera 0xC0A6 = 0 y llama
	ei			;8911   ; con interrupciones
	ld a,(0c0a6h)		;8912
	and a			;8915
	jr nz,bdos_espera		;8916   ; aun no
	xor a			;8918   ; 0xC08E = 0
	ld (0c08eh),a		;8919
	inc a			;891c   ; 0xC01F = 1: leyendo
	ld (0c01fh),a		;891d
	pop af			;8920
	call 0f37dh		;8921   ; la BDOS
	push af			;8924
	xor a			;8925   ; ya no
	ld (0c01fh),a		;8926
	pop af			;8929
	ret			;892a
lee_d000:		; lee H sectores desde el DE en 0xD000 (L = unidad)
	push de			;892b
	push hl			;892c
	ld de,0d000h		;892d   ; alli
	ld c,01ah		;8930   ; BDOS 0x1A
	call bdos		;8932   ; bdos
	pop hl			;8935
	pop de			;8936
	ld c,02fh		;8937   ; BDOS 0x2F: leer
	call bdos		;8939   ; bdos
	ret			;893c
lee_4000:		; lee H sectores desde el DE en 0x4000
	push de			;893d
	push hl			;893e
	ld de,04000h		;893f   ; alli
	ld c,01ah		;8942   ; BDOS 0x1A
	call bdos		;8944   ; bdos
	pop hl			;8947
	pop de			;8948
	ld c,02fh		;8949   ; BDOS 0x2F: leer
	call bdos		;894b   ; bdos
	ret			;894e
lee_musica:		; con MSX-MUSIC (0xC05B), la musica FM: 16 sectores desde el 768 en 0x9000; sin ella, la del PSG: 13 sectores desde el 800
	ld a,(0c05bh)		;894f   ; hay FM?
	and a			;8952
	jr z,musica_psg		;8953
	ld de,09000h		;8955   ; alli
	ld c,01ah		;8958
	call bdos_sin		;895a   ; bdos
	ld hl,01000h		;895d   ; 16 sectores, unidad 0
	ld de,00300h		;8960   ; desde el 768
	ld c,02fh		;8963
	call bdos_sin		;8965   ; bdos
	ret			;8968
musica_psg:		; sin FM: 13 sectores desde el 800 en 0x9000
	ld de,09000h		;8969   ; alli
	ld c,01ah		;896c
	call bdos_sin		;896e
	ld hl,00d00h		;8971   ; 13 sectores
	ld de,00320h		;8974   ; desde el 800
	ld c,02fh		;8977
	call bdos_sin		;8979
sale_musica:		; vuelve
	ret			;897c
lee_extra:		; el bloque A: con FM, de la tabla 0x89F6 (palabra = sector): 6 sectores en 0xB000 y el septimo en 0xD000, cuyos 256 primeros bytes van a 0xBC00; sin FM, de la tabla 0x8A0E (sector y cuantos) en 0xAA00
	ex af,af'			;897d
	ld a,(0c05bh)		;897e   ; hay FM?
	and a			;8981
	jr z,extra_psg		;8982   ; sin FM
	ex af,af'			;8984
	ld hl,089f6h		;8985   ; el sector del bloque A
	call palabra_tabla		;8988   ; HL = su sector
	ld a,l			;898b   ; 0: nada que leer
	or h			;898c
	ret z			;898d
	push hl			;898e
	ld de,0b000h		;898f   ; 6 sectores...
	ld c,01ah		;8992   ; BDOS 0x1A
	call bdos		;8994   ; bdos
	pop de			;8997
	push de			;8998
	ld hl,00600h		;8999   ; ...en 0xB000
	ld c,02fh		;899c   ; BDOS 0x2F
	call bdos		;899e   ; bdos
	ld de,0d000h		;89a1   ; el septimo sector...
	ld c,01ah		;89a4   ; BDOS 0x1A
	call bdos		;89a6   ; bdos
	ld hl,00100h		;89a9   ; 1 sector
	ld c,02fh		;89ac
	pop de			;89ae
	ld a,006h		;89af   ; ...es el sector + 6
	call suma_de		;89b1
	call bdos		;89b4   ; bdos
	ld hl,0d000h		;89b7   ; ...y sus primeros 256 bytes...
	ld de,0bc00h		;89ba   ; ...detras de lo leido
	ld bc,00100h		;89bd   ; 256 bytes
	ldir		;89c0
sale_extra:		; vuelve
	ret			;89c2
extra_psg:		; sin FM: el bloque A (1-4 tal cual, 8 = 5, 10 = 4; los demas nada) de la tabla 0x8A0E en 0xAA00
	ex af,af'			;89c3
	dec a			;89c4   ; desde 0
	cp 004h		;89c5
	jr c,L_89D5		;89c7   ; 1-4: tal cual
	cp 008h		;89c9   ; el 8...
	ld c,005h		;89cb   ; ...es el 5
	jr z,L_89D4		;89cd
	cp 00ah		;89cf   ; el 10...
	ret nz			;89d1   ; ...es el 4; los demas, nada
	ld c,004h		;89d2
L_89D4:
	ld a,c			;89d4
L_89D5:
	ld c,a			;89d5   ; 3 bytes por bloque
	add a,a			;89d6
	add a,c			;89d7
	ld hl,08a0eh		;89d8
	call suma_hl		;89db
	ld e,(hl)			;89de   ; el sector
	inc hl			;89df
	ld d,(hl)			;89e0
	inc hl			;89e1
	ld c,(hl)			;89e2   ; cuantos
	push de			;89e3
	push bc			;89e4
	ld de,0aa00h		;89e5   ; en 0xAA00
	ld c,01ah		;89e8
	call bdos		;89ea   ; bdos
	pop bc			;89ed
	pop de			;89ee
	ld l,000h		;89ef   ; L = unidad 0
	ld h,c			;89f1   ; H = cuantos
	ld c,02fh		;89f2   ; BDOS 0x2F
	call bdos		;89f4   ; bdos
extra_fin:		; vuelve
	ret			;89f7

; ----------------------------------------------------------------------
; DATOS sectores_extra: dos tablas de lee_extra: palabras desde el bloque 1
;   (0, 784, 791, 915, 880, 887, 894, 901, 908, 922, 934) y, desde 0x8A0E,
;   (sector, cuantos) para extra_psg: (0, 1), (813, 4), (817, 9), (929, 5),
;   (1168, 6), (1173, 4)
;   0x89f8..0x8a20  (40 bytes)
DATA_sectores_extra:
	defb 000h,000h,010h,003h,017h,003h,093h,003h,070h,003h,077h,003h,07eh,003h,085h,003h	; 89f8  ........p.w.~...
	defb 08ch,003h,09ah,003h,0a6h,003h,000h,000h,001h,02dh,003h,004h,031h,003h,009h,0a1h	; 8a08  .........-..1...
	defb 003h,005h,090h,004h,006h,095h,004h,004h	; 8a18  ........

; ======================================================================
; CODIGO 0x8a20..0x8bac  (396 bytes)
; ======================================================================


lee_d000_2:		; lee 2 sectores desde el DE en 0xD000
	push de			;8a20
	ld de,0d000h		;8a21   ; alli
	ld c,01ah		;8a24   ; BDOS 0x1A
	call bdos		;8a26   ; bdos
	pop de			;8a29
	ld hl,00200h		;8a2a   ; 2 sectores
	ld c,02fh		;8a2d   ; BDOS 0x2F
	call bdos		;8a2f   ; bdos
	ret			;8a32
lee_4000_hl:		; lee H sectores desde el DE en 0x4000 (lo mismo que lee_4000)
	push de			;8a33
	push hl			;8a34
	ld de,04000h		;8a35   ; alli
	ld c,01ah		;8a38   ; BDOS 0x1A
	call bdos		;8a3a   ; bdos
	pop hl			;8a3d
	pop de			;8a3e
	ld c,02fh		;8a3f   ; BDOS 0x2F: leer
	call bdos		;8a41   ; bdos
	ret			;8a44
lee_pre:		; los sectores 2-3 en 0x4000: la primera pantalla
	ld de,04000h		;8a45   ; alli
lee_pre2:		; en DE
	ld c,01ah		;8a48   ; BDOS 0x1A
	call bdos		;8a4a   ; bdos
	ld hl,00200h		;8a4d   ; 2 sectores...
	ld c,02fh		;8a50   ; BDOS 0x2F
	ld de,00002h		;8a52   ; ...desde el 2
	call bdos		;8a55   ; bdos
	ret			;8a58
lee_titulo:		; el titulo: 4 sectores desde el 880 en 0x0200
	ld de,00200h		;8a59   ; alli
	ld c,01ah		;8a5c
	call bdos		;8a5e   ; bdos
	ld hl,00400h		;8a61   ; 4 sectores
	ld c,02fh		;8a64   ; BDOS 0x2F
	ld de,00370h		;8a66   ; desde el 880
	call bdos		;8a69   ; bdos
	ret			;8a6c
lee_juego:		; el programa de los menus: 31 sectores desde el 16 en 0x0200
	ld de,00200h		;8a6d   ; alli
	ld c,01ah		;8a70   ; BDOS 0x1A
	call bdos		;8a72   ; bdos
	ld hl,01f00h		;8a75   ; 31 sectores
	ld de,00010h		;8a78   ; desde el 16
	ld c,02fh		;8a7b   ; BDOS 0x2F
	call bdos		;8a7d   ; bdos
	ret			;8a80
lee_carrera:		; la carrera, del disco 3: 31 sectores desde el 24 en 0x0200 y 32 desde el 55 en 0x4000
	ld de,00200h		;8a81   ; alli
	ld c,01ah		;8a84   ; BDOS 0x1A
	call bdos		;8a86   ; bdos
	ld hl,01f00h		;8a89   ; 31 sectores
	ld de,00018h		;8a8c   ; desde el 24
	ld c,02fh		;8a8f   ; BDOS 0x2F
	call bdos		;8a91   ; bdos
	ld de,04000h		;8a94   ; y en 0x4000...
	ld c,01ah		;8a97   ; BDOS 0x1A
	call bdos		;8a99   ; bdos
	ld hl,02000h		;8a9c   ; ...32 sectores...
	ld de,00037h		;8a9f   ; desde el 55
	ld c,02fh		;8aa2   ; BDOS 0x2F
	call bdos		;8aa4   ; bdos
	ret			;8aa7
lee_resultados:		; los resultados, del disco 3: 19 sectores desde el 960 en 0x0800
	ld de,00800h		;8aa8   ; alli
	ld c,01ah		;8aab   ; BDOS 0x1A
	call bdos		;8aad   ; bdos
	ld hl,01300h		;8ab0   ; 19 sectores
	ld de,003c0h		;8ab3   ; desde el 960
	ld c,02fh		;8ab6   ; BDOS 0x2F
	call bdos		;8ab8   ; bdos
	ret			;8abb
lee_32:		; 32 sectores desde el DE en 0x4000
	push de			;8abc
	ld de,04000h		;8abd   ; alli
	ld c,01ah		;8ac0   ; BDOS 0x1A
	call bdos		;8ac2   ; bdos
	pop de			;8ac5
	ld hl,02000h		;8ac6   ; 32 sectores
	ld c,02fh		;8ac9   ; BDOS 0x2F
	call bdos		;8acb   ; bdos
	ret			;8ace
lee_cc00:		; 2 sectores desde el DE en 0xCC00
	push de			;8acf
	ld de,0cc00h		;8ad0   ; alli
	ld c,01ah		;8ad3   ; BDOS 0x1A
	call bdos		;8ad5   ; bdos
	pop de			;8ad8
	ld hl,00200h		;8ad9   ; 2 sectores
	ld c,02fh		;8adc   ; BDOS 0x2F
	call bdos		;8ade   ; bdos
	ret			;8ae1
mando_cuadro:		; el mando de cada cuadro (si 0xC059 = 0): mando y sus flancos en 0xC008/0xC007, la repeticion de izquierda y derecha y las teclas de funcion en 0xC00A/0xC009
	ld a,(0c059h)		;8ae2   ; 0 en este disco
mando_si:		; NZ: sin mando
	and a			;8ae5
	ret nz			;8ae6
	call mando		;8ae7   ; el mando
	call flancos_mando		;8aea   ; en 0xC008
	call repeticion		;8aed   ; la repeticion
	call teclas_funcion		;8af0   ; F1-F5...
	ld hl,0c00ah		;8af3   ; ...en 0xC00A
	jr flancos		;8af6
flancos_mando:		; guarda A en 0xC008 y lo recien pulsado en 0xC007
	ld hl,0c008h		;8af8
flancos:		; (HL) = A; (HL-1) = los bits que estan ahora y antes no
	ld c,(hl)			;8afb   ; lo de antes
	ld (hl),a			;8afc   ; lo nuevo
	xor c			;8afd   ; lo que cambia...
	and (hl)			;8afe   ; ...y esta pulsado
	dec hl			;8aff
	ld (hl),a			;8b00   ; lo recien pulsado
	ret			;8b01
repeticion:		; cuenta cuanto se mantiene la derecha (0xC086-0xC088) y la izquierda (0xC089-0xC08B); pulsar y soltar en menos de 5 cuadros cuenta como mantenerla pulsada
	ld hl,0c086h		;8b02
L_8B05:
	ld de,0c087h		;8b05   ; derecha: cuenta pulsada, cuenta suelta, marca
	ld bc,0c088h		;8b08
	ld a,008h		;8b0b   ; bit 3: derecha
	call cuenta_tecla		;8b0d
	ld a,(bc)			;8b10   ; marcada?
	and a			;8b11
	jr z,rep_izquierda		;8b12
	ld hl,0c008h		;8b14   ; la derecha se da por pulsada en 0xC008
	set 3,(hl)		;8b17
rep_izquierda:		; lo mismo con la izquierda
	ld hl,0c089h		;8b19
	ld de,0c08ah		;8b1c
	ld bc,0c08bh		;8b1f
	ld a,004h		;8b22   ; bit 2: izquierda
	call cuenta_tecla		;8b24
	ld a,(bc)			;8b27
	and a			;8b28
	ret z			;8b29
	ld hl,0c008h		;8b2a   ; la izquierda se da por pulsada en 0xC008
	set 2,(hl)		;8b2d
	ret			;8b2f
cuenta_tecla:		; con el bit A del mando pulsado cuenta en (HL), suelto en (DE); marca (BC) = 1 si las dos cuentas estan por debajo de 5
	exx			;8b30
	ld hl,0c008h		;8b31   ; el mando
	and (hl)			;8b34   ; el bit
	exx			;8b35
	jr nz,cuenta_sube		;8b36   ; pulsado: HL
	ex de,hl			;8b38   ; suelto: DE
cuenta_sube:		; + 1 sin pasar de 255
	inc (hl)			;8b39
	jr nz,cuenta_mira		;8b3a
	dec (hl)			;8b3c
cuenta_mira:		; por debajo de 5 las dos?
	ld a,(hl)			;8b3d
	cp 005h		;8b3e
	jr nc,cuenta_no		;8b40
	ld a,(de)			;8b42
	cp 005h		;8b43
	jr nc,cuenta_no		;8b45
	xor a			;8b47   ; la otra a 0...
	ld (de),a			;8b48
	inc a			;8b49   ; ...y marca
	ld (bc),a			;8b4a
	ret			;8b4b
cuenta_no:		; sin marca
	xor a			;8b4c   ; la otra a 0...
	ld (de),a			;8b4d
	ld (bc),a			;8b4e   ; ...y sin marca
	ret			;8b4f
lee_mando:		; el mando
	call mando		;8b50
	ret			;8b53
mando:		; A = joystick 1 + teclado: bit 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 disparo 1 (o espacio), 5 disparo 2 (o M o N)
	ld e,08fh		;8b54   ; PSG R#15 = 0x8F: el puerto 1
	ld a,00fh		;8b56
	call escribe_psg		;8b58   ; escribe_psg
	ld a,00eh		;8b5b   ; PSG R#14: el joystick
	call lee_psg		;8b5d
	cpl			;8b60   ; a 1 lo pulsado
	and 03fh		;8b61   ; 6 bits del joystick
	push af			;8b63
	ld a,004h		;8b64   ; fila 4
	call lee_teclado		;8b66   ; lee_teclado
	cpl			;8b69   ; M o N...
	and 00ch		;8b6a
	jr z,L_8B70		;8b6c   ; ninguna
	ld a,020h		;8b6e   ; ...= disparo 2
L_8B70:
	ld e,a			;8b70
	ld a,008h		;8b71   ; fila 8: espacio y cursores
	call lee_teclado		;8b73   ; lee_teclado
	cpl			;8b76   ; a 1 lo pulsado
	rrca			;8b77   ; la izquierda al bit 2
	rrca			;8b78
	ld b,a			;8b79
	and 004h		;8b7a   ; izquierda
	or e			;8b7c
	ld c,a			;8b7d
	ld a,b			;8b7e   ; la derecha al bit 3 y el espacio al 4
	rrca			;8b7f
	rrca			;8b80
	ld b,a			;8b81
	and 018h		;8b82   ; derecha y espacio
	or c			;8b84
	ld c,a			;8b85
	ld a,b			;8b86   ; arriba y abajo a los bits 0 y 1
	rrca			;8b87
	and 003h		;8b88   ; arriba y abajo
	or c			;8b8a
	pop bc			;8b8b   ; y el joystick
	or b			;8b8c
	ret			;8b8d
teclas_funcion:		; A = F1-F5 en los bits 0-4
	ld a,006h		;8b8e   ; fila 6: F1, F2, F3
lee_filas:		; (lo mismo que teclas_funcion desde la fila A)
	call lee_teclado		;8b90   ; lee_teclado
	cpl			;8b93   ; a 1 lo pulsado
	and 0e0h		;8b94
	ld e,a			;8b96
	ld a,007h		;8b97   ; fila 7: F4, F5
	call lee_teclado		;8b99   ; lee_teclado
	cpl			;8b9c   ; a 1 lo pulsado
	and 003h		;8b9d
	or e			;8b9f
	rlca			;8ba0   ; los 5 abajo
	rlca			;8ba1
	rlca			;8ba2
	and 01fh		;8ba3
	ret			;8ba5
paso_juego:		; el paso 0xC001 del estado 4, de la tabla 0x8BAC
	ld a,(0c001h)		;8ba6
	call despacha		;8ba9   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_juego: 0 = lee el programa de los menus, 1 = lo corre, 2 = lee
;   la carrera, 3 = la corre, 4 = paso 0
;   0x8bac..0x8bb6  (10 bytes)
DATA_tabla_juego:
	defb 0b6h,08bh,0d9h,08bh,0edh,08bh,007h,08ch,01ch,08ch	; 8bac  ..........

; ======================================================================
; CODIGO 0x8bb6..0x8bce  (24 bytes)
; ======================================================================


juego_lee:		; lee el programa de los menus y el bloque extra 3 y pasa a correrlo
	call lee_juego		;8bb6   ; lee el programa
	ld a,003h		;8bb9   ; el bloque 3
	call lee_extra		;8bbb
	xor a			;8bbe   ; su paso 0
	ld (0c00fh),a		;8bbf
	inc a			;8bc2   ; 0xC010 = 0xC018 = 1: en marcha
	ld (0c010h),a		;8bc3
	ld (0c018h),a		;8bc6
paso_sig:		; 0xC001 + 1
	ld hl,0c001h		;8bc9   ; paso + 1
	inc (hl)			;8bcc
	ret			;8bcd

; ----------------------------------------------------------------------
; DATOS resto_paso2: codigo que nadie llama: 0xC010 = 1 y 0xC001 = 2
;   0x8bce..0x8bd9  (11 bytes)
DATA_resto_paso2:
	defb 03eh,001h,032h,010h,0c0h,03eh,002h,032h,001h,0c0h,0c9h	; 8bce  >.2..>.2...

; ======================================================================
; CODIGO 0x8bd9..0x8be3  (10 bytes)
; ======================================================================


juego_corre:		; el programa de los menus cada cuadro, hasta que pone 0xC018 a 0; entonces al paso siguiente
	call 00200h		;8bd9   ; -> juego2 menus | los menus
	ld a,(0c018h)		;8bdc   ; aun no ha acabado
	and a			;8bdf
	ret nz			;8be0
	jr $-24		;8be1   ; al paso siguiente

; ----------------------------------------------------------------------
; DATOS resto_esc: codigo que nadie llama: mira ESC (fila 7, bit 2) y da
;   acarreo si esta pulsado
;   0x8be3..0x8bed  (10 bytes)
DATA_resto_esc:
	defb 03eh,007h,0cdh,039h,080h,0e6h,004h,0c0h,037h,0c9h	; 8be3  >..9....7.

; ======================================================================
; CODIGO 0x8bed..0x8c27  (58 bytes)
; ======================================================================


carrera_lee:		; para la musica, lee la carrera y el bloque extra 5 + 0xC090 y pasa a correrla
	ld a,001h		;8bed   ; orden 1 a la musica
	call 09003h		;8bef   ; -> son2fm entrada_pide o son2 entrada_pide
	call lee_carrera		;8bf2   ; lee la carrera
	ld a,(0c090h)		;8bf5   ; el bloque 5, 6, 7 u 8 segun 0xC090
	add a,005h		;8bf8
	call lee_extra		;8bfa
	xor a			;8bfd   ; su paso 0
	ld (0c00fh),a		;8bfe
	inc a			;8c01   ; en marcha
	ld (0c018h),a		;8c02   ; 0xC018 = 1
	jr $-60		;8c05   ; al paso siguiente
carrera_corre:		; la carrera cada cuadro; al acabar (0xC018 = 0), 0xC090 + 1 (de 0 a 3) y el paso 0: vuelta al programa de los menus
	call 00200h		;8c07   ; -> carr3a carrera | la carrera
	ld a,(0c018h)		;8c0a   ; ha acabado?
	and a			;8c0d
	ret nz			;8c0e   ; aun no
	ld hl,0c090h		;8c0f   ; 0xC090...
	ld a,(hl)			;8c12
	inc a			;8c13
	and 003h		;8c14   ; ...de 0 a 3
	ld (hl),a			;8c16
	xor a			;8c17   ; paso 0
	ld (0c001h),a		;8c18
	ret			;8c1b
paso_0:		; 0xC001 = 0
	xor a			;8c1c   ; paso 0
	ld (0c001h),a		;8c1d
	ret			;8c20
paso_pre:		; el paso 0xC001 del estado 0, de la tabla 0x8C27
	ld a,(0c001h)		;8c21
	call despacha		;8c24   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pre: 0 = lee la primera pantalla, 1 = la corre
;   0x8c27..0x8c2b  (4 bytes)
DATA_tabla_pre:
	defb 02bh,08ch,038h,08ch	; 8c27

; ======================================================================
; CODIGO 0x8c2b..0x8c49  (30 bytes)
; ======================================================================


pre_lee:		; lee la primera pantalla (sectores 2-3 en 0x4000) y pasa a correrla
	call lee_pre		;8c2b   ; lee los sectores 2-3
	ld a,001h		;8c2e   ; en marcha
	ld (0c010h),a		;8c30
	ld hl,0c001h		;8c33   ; paso siguiente
	inc (hl)			;8c36
	ret			;8c37
pre_corre:		; la primera pantalla cada cuadro
	jp 04000h		;8c38   ; -> pre2 pre | la pantalla, cada cuadro
mira_disco:		; sin acarreo si la comprobacion del disco da 4: la de 0x8C46 da 4 siempre (la lectura del sector 14 con PHYDIO esta detras, en 0x8C49, y nadie la llama)
	call da_4		;8c3b   ; la comprobacion
	cp 004h		;8c3e   ; 4?
	jr z,disco_bien		;8c40
	scf			;8c42   ; no: acarreo
	ret			;8c43
disco_bien:		; sin acarreo
	or a			;8c44
	ret			;8c45
da_4:		; A = 4
	ld a,004h		;8c46
	ret			;8c48

; ----------------------------------------------------------------------
; DATOS resto_phydio: codigo que nadie llama: lee el sector 14 en 0xD000 con
;   PHYDIO (rst 0x30 a 0x0144 de la BIOS); detras, call borra_pantallas / ret
;   0x8c49..0x8c74  (43 bytes)
DATA_resto_phydio:
	defb 0c5h,0d5h,0e5h,0ddh,0e5h,0fdh,0e5h,03ah,0c1h,0fch,032h,065h,08ch,03eh,000h,006h	; 8c49  .......:..2e.>..
	defb 001h,00eh,0f9h,01eh,00eh,016h,000h,021h,000h,0d0h,0b7h,0f7h,000h,044h,001h,0fdh	; 8c59  .......!.....D..
	defb 0e1h,0ddh,0e1h,0e1h,0d1h,0c1h,0c9h,0cdh,08ah,080h,0c9h	; 8c69  ...........

; ======================================================================
; CODIGO 0x8c74..0x8ced  (121 bytes)
; ======================================================================


modo_intro:		; interrupcion de linea en la 86 (0x56), pagina 1 visible, R#25 = 7; gestor = cuadro_intro
	di			;8c74   ; sin interrupciones mientras
	ld a,(0c02fh)		;8c75   ; el puerto de registros
	ld c,a			;8c78
	inc c			;8c79
	ld a,(0f3dfh)		;8c7a   ; R#0 con IE1
	set 4,a		;8c7d
	out (c),a		;8c7f   ; R#0...
	ld (0f3dfh),a		;8c81   ; ...y su copia
	ld a,080h		;8c84
	out (c),a		;8c86
	ld a,03fh		;8c88   ; R#2 = 0x3F: la pagina 1
	out (c),a		;8c8a
	ld a,082h		;8c8c
	out (c),a		;8c8e
	ld a,007h		;8c90   ; R#25 = 7
	out (c),a		;8c92
	ld a,099h		;8c94
	out (c),a		;8c96
	ld a,056h		;8c98   ; R#19 = 0x56: la linea de la interrupcion
	out (c),a		;8c9a
	ld a,093h		;8c9c
	out (c),a		;8c9e
	ld hl,cuadro_intro		;8ca0   ; el gestor
	ld (0c016h),hl		;8ca3
	ei			;8ca6   ; con interrupciones
	ret			;8ca7
cuadro_intro:		; gestor de modo_intro: en el cuadro, desplazamiento horizontal de 0xC022; en la linea 86, a 0
	call lee_s0		;8ca8   ; S#0
intro_cuadro:		; la interrupcion de cuadro
	and a			;8cab   ; de linea?
	jp p,intro_linea		;8cac
	ld a,(0c02fh)		;8caf   ; el puerto de registros
	ld c,a			;8cb2
	inc c			;8cb3
	ld hl,(0c022h)		;8cb4   ; el desplazamiento, en dos bytes
	ld a,h			;8cb7   ; R#26 = -(x / 1024) and 0x3F...
	rra			;8cb8
	rra			;8cb9
	and 03fh		;8cba
	neg		;8cbc
	add hl,hl			;8cbe   ; ...R#27 = (x x 2 / 256) and 7
	ld l,a			;8cbf
	ld a,h			;8cc0
	and 007h		;8cc1
	ld h,a			;8cc3
	out (c),l		;8cc4   ; R#26
	ld a,09ah		;8cc6
	out (c),a		;8cc8
	nop			;8cca
	out (c),h		;8ccb   ; R#27
	inc a			;8ccd
	out (c),a		;8cce
	ld de,(0c02eh)		;8cd0   ; los puertos del VDP
	inc d			;8cd4
	inc e			;8cd5
	call lee_s1		;8cd6   ; calla S#1
	ei			;8cd9
	jp cada_cuadro		;8cda   ; y cada_cuadro
intro_linea:		; la interrupcion de linea: calla S#1 y quita el desplazamiento horizontal
	ld de,(0c02eh)		;8cdd   ; los puertos del VDP
	inc d			;8ce1
	inc e			;8ce2
	call lee_s1		;8ce3   ; S#1
	call scroll_a_0		;8ce6   ; sin desplazamiento
	call r15_0		;8ce9   ; R#15 = 0
	ret			;8cec

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ced..0x8d00  (19 bytes)
DATA_8CED:
	defb 0cdh,078h,08dh,0cdh,000h,08dh,008h,03ah,02eh,0c0h,04fh,008h,0edh,0b2h,03dh,020h	; 8ced  .x.....:..O...=
	defb 0fbh,0ebh,0c9h	; 8cfd

; ======================================================================
; CODIGO 0x8d00..0x8d34  (52 bytes)
; ======================================================================


cuenta_otir:		; de BC saca las vueltas de otir: A = bloques de 256 (+1 si sobra), B = lo que sobra (0 = 256)
	ex de,hl			;8d00   ; HL = origen, DE = VRAM (al reves que al entrar)
	ld a,c			;8d01   ; lo que sobra de 256...
	or a			;8d02
	ld a,b			;8d03   ; A = bloques de 256
	ld b,c			;8d04   ; B = lo que sobra
	ret z			;8d05   ; nada sobra
	inc a			;8d06   ; una vuelta mas
	ret			;8d07
ldirvm:		; copia BC bytes de HL a la VRAM DE
	ex de,hl			;8d08   ; HL = VRAM
	call dir_vram		;8d09   ; la direccion de VRAM
	call cuenta_otir		;8d0c   ; A vueltas de B bytes
	ex af,af'			;8d0f
	ld a,(0c02fh)		;8d10   ; el puerto de datos
	ld c,a			;8d13
	ex af,af'			;8d14
bucle_otir:		; una vuelta
	otir		;8d15   ; B bytes
	dec a			;8d17   ; las vueltas
	jr nz,bucle_otir		;8d18
	ret			;8d1a
rellena_vram:		; BC bytes de la VRAM desde HL con el byte A
	push de			;8d1b   ; DE y el byte
	push af			;8d1c
	call dir_vram		;8d1d   ; la direccion de VRAM
	ld d,c			;8d20   ; D = bytes de la ultima vuelta
	ld a,c			;8d21   ; sobra algo?
	or a			;8d22
	jr z,rellena2		;8d23
	inc b			;8d25   ; una vuelta mas
rellena2:		; el puerto de datos
	ld a,(0c02fh)		;8d26
	ld c,a			;8d29
	pop af			;8d2a   ; el byte
bucle_rellena:		; un byte
	out (c),a		;8d2b   ; un byte
	dec d			;8d2d   ; los de la vuelta
	jr nz,bucle_rellena		;8d2e
	djnz bucle_rellena		;8d30   ; las vueltas
	pop de			;8d32
	ret			;8d33

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8d34..0x8d40  (12 bytes)
DATA_8D34:
	defb 0c5h,0cdh,078h,08dh,03ah,02eh,0c0h,04fh,0edh,078h,0c1h,0c9h	; 8d34  ..x.:..O.x..

; ======================================================================
; CODIGO 0x8d40..0x8d4e  (14 bytes)
; ======================================================================


escribe_vram:		; un byte A en la VRAM HL
	push bc			;8d40
	push af			;8d41   ; el byte
	call dir_vram		;8d42   ; la direccion
	ld a,(0c02fh)		;8d45   ; el puerto de datos
	ld c,a			;8d48
	pop af			;8d49
	out (c),a		;8d4a   ; a la VRAM
	pop bc			;8d4c
	ret			;8d4d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8d4e..0x8d51  (3 bytes)
DATA_8D4E:
	defb 032h,0f6h,0fah	; 8d4e

; ======================================================================
; CODIGO 0x8d51..0x8d78  (39 bytes)
; ======================================================================


dir_vram:		; la direccion de escritura de la VRAM = HL (bit 16 = bit 1 de 0xFAF6)
	push bc			;8d51
	ld a,(0c02fh)		;8d52   ; el puerto de registros
	inc a			;8d55
	ld c,a			;8d56
	ld a,h			;8d57   ; A14-A15 de H
	rlca			;8d58
	rlca			;8d59
	and 003h		;8d5a
	ld b,a			;8d5c
	ld a,(0faf6h)		;8d5d   ; A16 de 0xFAF6
	add a,a			;8d60
	and 004h		;8d61
	or b			;8d63
	di			;8d64   ; R#14
	out (c),a		;8d65
	ld a,08eh		;8d67   ; R#14...
	out (c),a		;8d69
	ld a,l			;8d6b   ; A0-A7
	out (c),a		;8d6c   ; ...y la direccion
	ld a,h			;8d6e   ; A8-A13, con el bit de escribir
	and 03fh		;8d6f
	or 040h		;8d71
	out (c),a		;8d73
	ei			;8d75
	pop bc			;8d76
	ret			;8d77

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8d78..0x8d95  (29 bytes)
DATA_8D78:
	defb 0c5h,03ah,02fh,0c0h,03ch,04fh,07ch,007h,007h,0e6h,003h,0f3h,0edh,079h,03eh,08eh	; 8d78  .:/.<O|......y>.
	defb 0edh,079h,07dh,0edh,079h,07ch,0e6h,03fh,0edh,079h,0fbh,0c1h,0c9h	; 8d88  .y}.y|.?.y...

; ======================================================================
; CODIGO 0x8d95..0x8ded  (88 bytes)
; ======================================================================


escribe_reg:		; registro C del VDP = B; si es de R#0 a R#7, tambien en la copia de la BIOS (0xF3DF + C)
	ld a,c			;8d95   ; el registro, para luego
	ex af,af'			;8d96
	ld a,(0c02fh)		;8d97   ; el puerto de registros
	inc a			;8d9a
	ld c,a			;8d9b
	ld a,b			;8d9c   ; el valor
	di			;8d9d   ; sin interrupciones
	out (c),a		;8d9e
	ex af,af'			;8da0
	or 080h		;8da1   ; el registro
	out (c),a		;8da3   ; R#C
	ei			;8da5   ; con interrupciones
	and 07fh		;8da6   ; el numero del registro
	cp 008h		;8da8   ; de R#0 a R#7...
	ret nc			;8daa   ; de R#8 en adelante, sin copia
	push hl			;8dab
	ld hl,0f3dfh		;8dac   ; ...la copia
	add a,l			;8daf
	ld l,a			;8db0
	ld (hl),b			;8db1   ; en 0xF3DF + C
	pop hl			;8db2
	ret			;8db3
rle_dir:		; lee la direccion de VRAM de los dos primeros bytes de DE y sigue en rle_vram (sin dar la vuelta a los bytes)
	ld c,000h		;8db4   ; sin espejo
	ex de,hl			;8db6   ; los dos bytes...
	ld e,(hl)			;8db7
	inc hl			;8db8
	ld d,(hl)			;8db9
	inc hl			;8dba
	ex de,hl			;8dbb   ; ...en HL
rle_vram:		; descomprime DE en la VRAM HL: 0 = fin; 1-0x7F = repite el byte siguiente; 0x81-0xFF = copia (n - 0x80) bytes; 0x80 = otra direccion
	call dir_vram		;8dbc   ; la direccion de VRAM
	exx			;8dbf
	ld a,(0c02fh)		;8dc0   ; el puerto de datos
	ld c,a			;8dc3
	exx			;8dc4
rle_sig:		; el siguiente codigo
	ld a,(de)			;8dc5
	and a			;8dc6   ; 0: fin
	ret z			;8dc7
	inc de			;8dc8   ; al siguiente
	ld b,a			;8dc9
	and 07fh		;8dca   ; sin el bit 7...
	cp b			;8dcc
	jr z,rle_repite		;8dcd   ; ...es una repeticion
	and a			;8dcf   ; 0x80: otra direccion
	jr z,rle_dir		;8dd0
	ld b,a			;8dd2   ; B = n
rle_copia:		; bytes tal cual
	call rle_byte		;8dd3   ; un byte
	exx			;8dd6
	out (c),a		;8dd7   ; a la VRAM
	exx			;8dd9
	djnz rle_copia		;8dda   ; los n
	jr rle_sig		;8ddc
rle_repite:		; el mismo byte n veces
	call rle_byte		;8dde   ; el byte que se repite
rle_bucle:		; uno
	exx			;8de1
	out (c),a		;8de2   ; a la VRAM
	exx			;8de4
	djnz rle_bucle		;8de5   ; n veces
	jr rle_sig		;8de7
rle_vram0:		; rle_vram sin dar la vuelta a los bytes
	ld c,000h		;8de9
	jr rle_vram		;8deb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ded..0x8df5  (8 bytes)
DATA_8DED:
	defb 00eh,001h,018h,0c5h,00eh,001h,018h,0c7h	; 8ded  ........

; ======================================================================
; CODIGO 0x8df5..0x8f7b  (390 bytes)
; ======================================================================


rle_byte:		; A = siguiente byte de DE; con el bit 0 de C, con los bits al reves (el dibujo de espejo)
	ld a,(de)			;8df5
	inc de			;8df6
	bit 0,c		;8df7   ; espejo?
	ret z			;8df9   ; no
	push bc			;8dfa
	ld c,a			;8dfb   ; el byte en C
	ld b,008h		;8dfc   ; 8 bits
bucle_espejo:		; un bit
	rr c		;8dfe   ; el bit 0 de C...
	rla			;8e00   ; ...entra por la derecha de A
	djnz bucle_espejo		;8e01   ; los 8
	pop bc			;8e03
	ret			;8e04
rle_caja_dir:		; lee la direccion de VRAM de DE y sigue en rle_caja
	ex de,hl			;8e05   ; los dos bytes...
	ld e,(hl)			;8e06
	inc hl			;8e07
	ld d,(hl)			;8e08
	inc hl			;8e09
	ex de,hl			;8e0a   ; ...en HL
rle_caja:		; como rle_vram pero en un rectangulo de A bytes de ancho: tras cada fila, la VRAM salta a la fila siguiente (128 bytes)
	ex af,af'			;8e0b
	call dir_vram		;8e0c   ; la direccion de VRAM
	exx			;8e0f
	ld a,(0c02fh)		;8e10   ; el puerto de datos
	ld c,a			;8e13
	exx			;8e14
	ex af,af'			;8e15   ; C = ancho (A)
	ld c,a			;8e16
	ex af,af'			;8e17
caja_sig:		; el siguiente codigo
	ld a,(de)			;8e18
	and a			;8e19   ; 0: fin
	ret z			;8e1a
	inc de			;8e1b   ; al siguiente
	ld b,a			;8e1c
	and 07fh		;8e1d   ; sin el bit 7, repeticion
	cp b			;8e1f
	jr z,caja_repite		;8e20
	and a			;8e22   ; 0x80: otra direccion
	jr z,caja_dir		;8e23
	ld b,a			;8e25   ; B = n
caja_copia:		; bytes tal cual
	call caja_byte		;8e26   ; un byte
	exx			;8e29
	out (c),a		;8e2a   ; a la VRAM
	exx			;8e2c
	call caja_fila		;8e2d   ; cuenta la fila
	djnz caja_copia		;8e30   ; los n
	jr caja_sig		;8e32
caja_repite:		; el mismo byte n veces
	call caja_byte		;8e34   ; el byte que se repite
caja_bucle:		; uno
	exx			;8e37
	out (c),a		;8e38   ; a la VRAM
	exx			;8e3a
	call caja_fila		;8e3b   ; cuenta la fila
	djnz caja_bucle		;8e3e   ; n veces
	jr caja_sig		;8e40
caja_dir:		; otra direccion
	ex af,af'			;8e42   ; el ancho a los de reserva
	jr rle_caja_dir		;8e43
caja_byte:		; A = siguiente byte de DE
	ld a,(de)			;8e45   ; el byte
	inc de			;8e46
	ret			;8e47
caja_fila:		; cuenta los bytes de la fila; al acabarla, HL + 128 y la nueva direccion de VRAM
	dec c			;8e48   ; un byte menos en la fila
	ret nz			;8e49   ; aun en ella
	ld c,a			;8e4a
	ld a,080h		;8e4b   ; la fila siguiente
	call suma_hl		;8e4d
	call dir_vram		;8e50   ; la nueva direccion
	ld a,c			;8e53   ; el ancho otra vez en C
	ex af,af'			;8e54
	ld c,a			;8e55
	ex af,af'			;8e56
	ret			;8e57
fuente_15:		; lee la fuente del sector 1 en 0xD000 y la pinta en color 15: 46 caracteres desde (128, 212) de la pagina 1
	ld a,001h		;8e58   ; 0xFAF6 = 1 mientras
	ld (0faf6h),a		;8e5a
	ld c,00fh		;8e5d   ; color 15
fuente_c:		; la fuente en el color C
	push bc			;8e5f
	ld hl,00100h		;8e60   ; 1 sector...
	ld de,00001h		;8e63   ; ...el 1
	call lee_d000		;8e66   ; lee_d000
	pop bc			;8e69
	ld b,02eh		;8e6a   ; 46 caracteres...
	ld de,080d4h		;8e6c   ; ...desde (128, 212): los caracteres 0x10 a 0x3D
	ld hl,0d000h		;8e6f   ; desde lo leido
	call pinta_letras		;8e72   ; pinta_letras
	xor a			;8e75   ; 0xFAF6 = 0
	ld (0faf6h),a		;8e76
	ret			;8e79
fuente_11:		; la fuente en color 11
	ld a,001h		;8e7a
	ld (0faf6h),a		;8e7c
	ld c,00bh		;8e7f   ; color 11
	jr fuente_c		;8e81
modo_carrera:		; interrupcion de linea en la 71 (0x47), pagina 0, R#25 = 2, sin desplazamiento vertical; gestor = cuadro_carrera
	di			;8e83   ; sin interrupciones mientras
	ld a,(0c02fh)		;8e84   ; el puerto de registros
	ld c,a			;8e87
	inc c			;8e88
	ld a,(0f3dfh)		;8e89   ; R#0 con IE1
	set 4,a		;8e8c
	out (c),a		;8e8e   ; R#0...
	ld (0f3dfh),a		;8e90   ; ...y su copia
	ld a,080h		;8e93
	out (c),a		;8e95
	ld a,01fh		;8e97   ; R#2 = 0x1F: la pagina 0
	out (c),a		;8e99
	ld a,082h		;8e9b
	out (c),a		;8e9d
	ld a,002h		;8e9f   ; R#25 = 2: tapa los 8 puntos de la izquierda
	out (c),a		;8ea1
	ld a,099h		;8ea3
	out (c),a		;8ea5
	ld a,047h		;8ea7   ; R#19 = 0x47
	out (c),a		;8ea9
	ld a,093h		;8eab
	out (c),a		;8ead
	xor a			;8eaf   ; R#23 = 0
	out (c),a		;8eb0
	ld a,097h		;8eb2
	out (c),a		;8eb4
	ld hl,cuadro_carrera		;8eb6   ; el gestor
	ld (0c016h),hl		;8eb9
	ei			;8ebc   ; con interrupciones
	xor a			;8ebd   ; 0xC082 = 0
	ld (0c082h),a		;8ebe
	ret			;8ec1
cuadro_carrera:		; gestor de modo_carrera: en el cuadro, desplazamiento de 0xC023, interrupcion en la 71 y la tabla de sprites de arriba; en la 71, el de 0xCB66 e interrupcion en la 116; en la 116 se quita y se pasa a la tabla de sprites de abajo
	call lee_s0		;8ec2   ; S#0
	and a			;8ec5   ; de linea?
	jp p,carrera_linea		;8ec6
	ld a,(0c02fh)		;8ec9   ; el puerto de registros
	ld c,a			;8ecc
	inc c			;8ecd
	ld hl,(0c023h)		;8ece   ; el desplazamiento de arriba
	call scroll_x		;8ed1   ; R#26 y R#27
	ld a,047h		;8ed4   ; R#19 = 0x47
	out (c),a		;8ed6   ; R#19...
	ld a,093h		;8ed8
	out (c),a		;8eda
	ld de,(0c02eh)		;8edc   ; los puertos del VDP
	inc d			;8ee0
	inc e			;8ee1
	call lee_s1		;8ee2   ; calla S#1
	xor a			;8ee5   ; 0xC02A = 0: la proxima linea es la primera
	ld (0c02ah),a		;8ee6
	ld a,001h		;8ee9   ; R#11 = 1...
	out (c),a		;8eeb
	ld a,08bh		;8eed
	out (c),a		;8eef
	ld a,01fh		;8ef1   ; ...y R#6 = 0x1F: la tabla de sprites y los dibujos de arriba
	out (c),a		;8ef3
	ld a,086h		;8ef5
	out (c),a		;8ef7
	ei			;8ef9   ; con interrupciones
	jp cada_cuadro		;8efa   ; y cada_cuadro
scroll_x:		; R#26 y R#27 para el desplazamiento HL (0-511 puntos)
	ld a,l			;8efd   ; R#27 = (-x) and 7
	neg		;8efe
	and 007h		;8f00   ; finos
	ld b,a			;8f02
	ld a,l			;8f03   ; R#26 = x / 8 (+1 si hay finos)
	rr h		;8f04   ; x / 2...
	rra			;8f06
	rra			;8f07   ; ...x / 8
	rra			;8f08
	ld h,a			;8f09
	ld a,b			;8f0a
	and a			;8f0b
	jr z,L_8F0F		;8f0c   ; sin finos, tal cual
	inc h			;8f0e   ; con finos, una columna mas
L_8F0F:
	ld a,h			;8f0f
	and 03fh		;8f10   ; hasta 63
	out (c),a		;8f12   ; R#26
	ld a,09ah		;8f14   ; R#26
	out (c),a		;8f16
	out (c),b		;8f18   ; R#27
	inc a			;8f1a   ; R#27
	out (c),a		;8f1b
	ret			;8f1d
carrera_linea:		; la interrupcion de linea
	ld de,(0c02eh)		;8f1e   ; los puertos del VDP
	inc d			;8f22
	inc e			;8f23
	call lee_s1		;8f24   ; S#1
	ld hl,0c02ah		;8f27
	ld a,(hl)			;8f2a   ; primera o segunda?
	and a			;8f2b
	jr nz,carrera_linea2		;8f2c
	inc (hl)			;8f2e   ; la primera
	ld c,d			;8f2f
	ld hl,(0cb66h)		;8f30   ; la primera: el desplazamiento de 0xCB66...
	call scroll_x		;8f33
	ld a,074h		;8f36   ; ...y R#19 = 0x74
	out (c),a		;8f38
	ld a,093h		;8f3a   ; R#19
	out (c),a		;8f3c
	ei			;8f3e
	ret			;8f3f   ; vuelve
carrera_linea2:		; la segunda: el de 0xC023, y tras tres lineas sin desplazamiento
	ld hl,(0c023h)		;8f40   ; el de arriba otra vez
	call scroll_x		;8f43
	ld b,003h		;8f46   ; tres lineas
	call tres_lineas		;8f48
	ld c,d			;8f4b   ; el puerto de registros
	call r15_0		;8f4c   ; R#15 = 0
	call scroll_a_0		;8f4f   ; sin desplazamiento
	ld b,000h		;8f52
espera_256:		; una espera de 256 vueltas de djnz; luego R#11 = 3 y R#6 = 0x3F: la tabla de sprites y los dibujos de abajo
	djnz espera_256		;8f54   ; 256 vueltas
	ld a,003h		;8f56   ; R#11 = 3...
	out (c),a		;8f58
	ld a,08bh		;8f5a   ; R#11
	out (c),a		;8f5c
	ld a,03fh		;8f5e   ; ...y R#6 = 0x3F
	out (c),a		;8f60
	ld a,086h		;8f62   ; R#6
	out (c),a		;8f64
	ei			;8f66   ; con interrupciones
	ret			;8f67
tres_lineas:		; R#15 = 2 y espera B retrazados horizontales
	call r15_2		;8f68   ; R#15 = 2
	ld c,e			;8f6b   ; el puerto de estado
bucle_hr:		; uno
	in a,(c)		;8f6c   ; S#2
	and 020h		;8f6e   ; HR
	jr z,bucle_hr		;8f70   ; aun no
	djnz bucle_hr		;8f72   ; B veces
	ret			;8f74
paso_titulo:		; el paso 0xC001 del estado 1, de la tabla 0x8F7B
	ld a,(0c001h)		;8f75
	call despacha		;8f78   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_titulo: 0 = lee el titulo, 1 = lo corre
;   0x8f7b..0x8f7f  (4 bytes)
DATA_tabla_titulo:
	defb 07fh,08fh,087h,08fh	; 8f7b

; ======================================================================
; CODIGO 0x8f7f..0x8fb5  (54 bytes)
; ======================================================================


titulo_lee:		; lee el titulo y pasa a correrlo
	call lee_titulo		;8f7f   ; lee el titulo
	ld hl,0c001h		;8f82   ; paso siguiente
	inc (hl)			;8f85
	ret			;8f86
titulo_corre:		; el titulo cada cuadro
	call 00200h		;8f87   ; -> tit2 titulo
	ret			;8f8a
que_disco:		; lee el sector 0 del disco puesto en 0xD000 y mira que lleve "NO." y la cifra de 0xC08F; si no, 0xC08E = 1
	call gestor_errores2		;8f8b   ; el gestor de errores de 0x8FE4
	ld de,00000h		;8f8e   ; el sector 0...
	ld hl,00100h		;8f91   ; ...1 sector
	call lee_d000		;8f94
	call gestor_errores		;8f97   ; el gestor de errores de 0x8FD6 otra vez
	ld hl,0d00dh		;8f9a   ; la etiqueta del sector 0
	ld de,08fb5h		;8f9d   ; "NO."
	ld b,003h		;8fa0   ; 3 letras
compara_no:		; una letra
	ld a,(de)			;8fa2
	cp (hl)			;8fa3
	jr nz,otro_disco		;8fa4   ; otro disco
	inc hl			;8fa6
	inc de			;8fa7
	djnz compara_no		;8fa8
	ld a,(0c08fh)		;8faa   ; la cifra que se espera
	cp (hl)			;8fad
	ret z			;8fae   ; es el disco que toca
otro_disco:		; 0xC08E = 1
	ld a,001h		;8faf
	ld (0c08eh),a		;8fb1
	ret			;8fb4

; ----------------------------------------------------------------------
; DATOS texto_no: "NO.", la etiqueta del sector 0
;   0x8fb5..0x8fb8  (3 bytes)
DATA_texto_no:
	defb 04eh,04fh,02eh	; 8fb5

; ======================================================================
; CODIGO 0x8fb8..0x8fec  (52 bytes)
; ======================================================================


gestor_errores:		; DISKVE (0xF323) apunta a 0xC08C, que lleva 0x8FD6: el gestor de errores de disco de siempre
	ld hl,0c08ch		;8fb8   ; la palabra con el gestor
	ld (0f323h),hl		;8fbb   ; DISKVE
	ld hl,error_disco		;8fbe   ; el gestor
	ld (0c08ch),hl		;8fc1
	ret			;8fc4
gestor_errores2:		; DISKVE apunta a 0xC08C con 0x8FE4 (para que_disco), y 0xC08E = 0
	ld hl,0c08ch		;8fc5
	ld (0f323h),hl		;8fc8   ; DISKVE
	ld hl,error_disco2		;8fcb   ; el gestor
	ld (0c08ch),hl		;8fce
	xor a			;8fd1   ; 0xC08E = 0
	ld (0c08eh),a		;8fd2
	ret			;8fd5
error_disco:		; el gestor de errores de disco (DISKVE): con un error que no sea solo el bit 0 de C, C = 1; si no, C = 0 y 0xC08E = 2
	ld a,c			;8fd6   ; el error
	and 0feh		;8fd7   ; sin el bit 0
	ld c,001h		;8fd9   ; C = 1...
	ret nz			;8fdb   ; ...si queda algo
	ld c,000h		;8fdc   ; si no, C = 0...
	ld a,002h		;8fde   ; ...y 0xC08E = 2
	ld (0c08eh),a		;8fe0
	ret			;8fe3
error_disco2:		; el gestor de que_disco: 0xC08E = 1 y C = 0
	ld a,001h		;8fe4   ; 0xC08E = 1
	ld (0c08eh),a		;8fe6
	ld c,000h		;8fe9   ; C = 0
	ret			;8feb

; ----------------------------------------------------------------------
; DATOS ceros: a 0 hasta el final del cargador
;   0x8fec..0x9000  (20 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fec  ................
	defb 000h,000h,000h,000h	; 8ffc
