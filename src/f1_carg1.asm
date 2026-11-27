; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - carg1 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x803a  (58 bytes)
; ======================================================================


inicio:		; el sector 0 salta aqui con el cargador recien leido en 0x8000-0x8FFF
	di			;8000   ; nada de interrupciones hasta poner las suyas
	ld sp,0d800h		;8001   ; la pila bajo 0xD800
	jp prepara		;8004   ; a preparar la maquina
lee_s0:		; lee el registro de estado 0 del VDP (y con eso calla su interrupcion); A = S#0
	di			;8007
	ld hl,(0c02eh)		;8008   ; L = puerto de lectura del VDP, H = el de escritura (los de la BIOS)
	inc l			;800b   ; +1: el puerto de estado...
	inc h			;800c   ; ...y el de registros
	ld c,h			;800d
	xor a			;800e   ; R#15 = 0: el registro de estado que se lee sera el S#0
	out (c),a		;800f
	ld a,08fh		;8011
	out (c),a		;8013
	ld c,l			;8015
	in a,(c)		;8016   ; A = S#0
	ret			;8018
chgmod:		; SCREEN A: CHGMOD de la BIOS principal (0x005F)
	push ix		;8019
	ld ix,0005fh		;801b   ; la rutina de la BIOS...
	jr $+48		;801f   ; ...se llama en llama_bios
chgclr:		; pone los colores de 0xF3E9-0xF3EB: CHGCLR de la BIOS principal (0x0062)
	push ix		;8021
	ld ix,00062h		;8023   ; la rutina de la BIOS...
	jr $+40		;8027   ; ...se llama en llama_bios
escribe_psg:		; registro A del PSG = E
	di			;8029
	out (0a0h),a		;802a   ; el registro
	push af			;802c   ; A se guarda...
	ld a,e			;802d
	ei			;802e
	out (0a1h),a		;802f   ; el valor
	pop af			;8031   ; ...y vuelve intacto
	ret			;8032
lee_psg:		; A = registro A del PSG
	di			;8033
	out (0a0h),a		;8034   ; el registro
	in a,(0a2h)		;8036   ; su valor
	ei			;8038
	ret			;8039

; ----------------------------------------------------------------------
; DATOS sin identificar  0x803a..0x8042  (8 bytes)
DATA_803A:
	defb 0ddh,0e5h,0ddh,021h,096h,000h,018h,00dh	; 803a  ...!....

; ======================================================================
; CODIGO 0x8042..0x80c6  (132 bytes)
; ======================================================================


lee_teclado:		; A = fila A del teclado (a 0 los bits de las teclas pulsadas)
	ld c,a			;8042
	di			;8043
	in a,(0aah)		;8044   ; los 4 bits altos de la PPI se conservan...
	and 0f0h		;8046   ; sin tocar la fila...
	add a,c			;8048   ; ...y en los bajos va la fila
	out (0aah),a		;8049   ; ...elegida
	ei			;804b
	in a,(0a9h)		;804c   ; la fila
	ret			;804e
llama_bios:		; llama a la rutina IX de la BIOS principal (0xFCC0 = su slot) con 0xC050 = 1 mientras dura; deshace el push ix de quien la usa
	push iy		;804f
	ld iy,(0fcc0h)		;8051   ; IY alto = slot de la BIOS
	push af			;8055   ; A tambien
	ld a,001h		;8056   ; marca: dentro de la BIOS
	ld (0c050h),a		;8058
	pop af			;805b
	call 0001ch		;805c   ; BIOS CALSLT - Executes inter-slot call | CALSLT
	push af			;805f
	xor a			;8060   ; fuera de la BIOS
	ld (0c050h),a		;8061
	pop af			;8064   ; lo que devolvio la BIOS
	pop iy		;8065
	pop ix		;8067   ; el IX que guardo chgmod o chgclr
	ei			;8069   ; con interrupciones
	ret			;806a
palabra_tabla:		; HL = palabra A de la tabla HL
	add a,a			;806b   ; dos bytes por entrada
	call suma_hl		;806c   ; HL + 2A
	ld a,(hl)			;806f   ; la palabra
	inc hl			;8070
	ld h,(hl)			;8071
	ld l,a			;8072   ; en HL
	ret			;8073
suma_hl:		; HL += A
	add a,l			;8074   ; parte baja
	ld l,a			;8075
	ret nc			;8076   ; sin acarreo, hecho
	inc h			;8077   ; con acarreo, la alta
	ret			;8078
suma_de:		; DE += A
	add a,e			;8079   ; parte baja
	ld e,a			;807a
	ret nc			;807b   ; sin acarreo, hecho
	inc d			;807c   ; con acarreo, la alta
	ret			;807d
despacha:		; salta a la entrada A de la tabla de palabras que va justo detras del call
	pop hl			;807e   ; la tabla es la direccion de vuelta
	add a,a			;807f   ; dos bytes por entrada
	call suma_hl		;8080   ; HL + 2A
	ld a,(hl)			;8083   ; la palabra...
	inc hl			;8084
	ld h,(hl)			;8085
	ld l,a			;8086   ; ...en HL
	jp (hl)			;8087   ; a la entrada, sin volver aqui
prepara_video:		; pone en marcha la musica, el borde a 15 y sigue en borra_pantallas
	call 09000h		;8088   ; -> son1 entrada_inicia | la puesta en marcha del modulo de musica
	ld a,00fh		;808b   ; color del borde = 15...
	ld (0f3ebh),a		;808d
	call chgclr		;8090   ; ...CHGCLR
borra_pantallas:		; SCREEN 5, borra las paginas 0 y 1 a color 0, escribe 5 registros del VDP, la paleta, y apaga los sprites
	ld a,005h		;8093   ; SCREEN 5
	call chgmod		;8095   ; CHGMOD
	xor a			;8098   ; desde (0,0), 256 x 256, color 0...
	ld h,a			;8099
	ld l,a			;809a
	ld b,a			;809b
	ld c,a			;809c
	ld d,a			;809d   ; ...en la pagina 0
	call rellena		;809e   ; rellena
	xor a			;80a1   ; y lo mismo en la pagina 1
	ld h,a			;80a2
	ld l,a			;80a3
	ld b,a			;80a4
	ld c,a			;80a5
	ld d,001h		;80a6   ; pagina 1
	call rellena		;80a8   ; rellena
	call espera_vdp		;80ab   ; espera a que acabe
	ld b,005h		;80ae   ; 5 registros (registro, valor): R#1 = 0x62, R#5 = 0xEF, R#6 = 0x0F, R#11 = 0, R#25 = 3
	ld hl,080c6h		;80b0   ; la tabla de registros
bucle_registros:		; escribe un registro del VDP de la tabla y pasa al siguiente
	push bc			;80b3
	ld c,(hl)			;80b4   ; C = registro
	inc hl			;80b5
	ld b,(hl)			;80b6   ; B = valor
	inc hl			;80b7
	push hl			;80b8   ; la tabla, para el siguiente
	call escribe_reg		;80b9   ; escribe_reg
	pop hl			;80bc
	pop bc			;80bd
	djnz bucle_registros		;80be   ; los 5
	call paleta_inicial		;80c0   ; la paleta de 0x8178
	jp apaga_sprites		;80c3   ; y los sprites apagados

; ----------------------------------------------------------------------
; DATOS registros: (registro, valor) x 5 para bucle_registros: R#1 = 0x62
;   (pantalla visible, interrupcion de cuadro, sprites de 16 x 16), R#5 = 0xEF
;   y R#11 = 0 (tabla de sprites), R#6 = 0x0F (sus dibujos), R#25 = 3 (V9958:
;   los 8 puntos de la izquierda tapados y desplazamiento horizontal por dos
;   paginas)
;   0x80c6..0x80d0  (10 bytes)
DATA_registros:
	defb 001h,062h,005h,0efh,006h,00fh,00bh,000h,019h,003h	; 80c6  .b........

; ======================================================================
; CODIGO 0x80d0..0x8178  (168 bytes)
; ======================================================================


pinta_bcd:		; pinta las B cifras de un numero en BCD (de HL hacia atras, la mas alta primero) en (D, E); los ceros de delante en blanco
	ld c,000h		;80d0   ; C = 0: aun no ha salido una cifra distinta de 0
bcd_par:		; las dos cifras de un byte
	ld a,(hl)			;80d2
	rra			;80d3   ; la cifra alta...
	rra			;80d4
	rra			;80d5
	rra			;80d6
	call pinta_cifra		;80d7   ; ...a pantalla
	dec b			;80da   ; en la ultima cifra...
	jr nz,L_80DF		;80db
	ld c,0ffh		;80dd   ; ...el 0 se pinta siempre
L_80DF:
	inc b			;80df   ; (deshace el dec)
	ld a,(hl)			;80e0   ; la cifra baja
	call pinta_cifra		;80e1   ; a pantalla
	dec hl			;80e4   ; el byte anterior
	djnz bcd_par		;80e5   ; todas las cifras
	ret			;80e7
pinta_cifra:		; pinta la cifra A en (D, E) y avanza D 8 puntos; un 0 delante de las demas cifras sale en blanco
	and 00fh		;80e8   ; una cifra distinta de 0...
	jr z,L_80EE		;80ea
	ld c,0ffh		;80ec   ; ...hace que se pinten las siguientes
L_80EE:
	add a,010h		;80ee   ; las cifras son los caracteres 0x10-0x19; con C = 0, el 0 (blanco)
	and c			;80f0
	call pinta_caracter		;80f1   ; al dibujo
	ld a,d			;80f4   ; 8 puntos a la derecha
	add a,008h		;80f5
	ld d,a			;80f7
	ret			;80f8
limpia_todo:		; esconde los sprites y hace limpia_pantalla
	call esconde_sprites		;80f9   ; Y = 216 en los atributos: no se pinta ningun sprite
limpia_pantalla:		; apaga la pantalla, borra la pagina 0, pone el desplazamiento vertical a 0 y vuelve a encender pantalla y sprites
	call apaga_pantalla		;80fc
	ld hl,00000h		;80ff   ; desde (0,0), 256 x 256...
	ld bc,00000h		;8102   ; 256 x 256
	xor a			;8105   ; ...color 0, pagina 0
	ld d,000h		;8106
	call rellena		;8108   ; rellena
	ld b,000h		;810b   ; R#23 = 0: sin desplazamiento vertical
	ld c,017h		;810d   ; C = 23
	call escribe_reg		;810f   ; escribe_reg
enciende_pantalla:		; R#1 con el bit 6 (pantalla visible) puesto; y enciende los sprites
	ld a,(0f3e0h)		;8112   ; la copia de R#1 que guarda la BIOS
	or 040h		;8115   ; BL: pantalla visible
	ld b,a			;8117   ; B = R#1 nuevo
	ld c,001h		;8118   ; C = 1
	call escribe_reg		;811a   ; escribe_reg (y la copia)
	jr enciende_sprites		;811d   ; y los sprites
apaga_pantalla:		; R#1 sin el bit 6: pantalla negra; y apaga los sprites
	ld a,(0f3e0h)		;811f   ; la copia de R#1 que guarda la BIOS
	and 0bfh		;8122   ; sin BL: pantalla negra
	ld b,a			;8124   ; B = R#1 nuevo
	ld c,001h		;8125   ; C = 1
	call escribe_reg		;8127   ; escribe_reg
	jr apaga_sprites		;812a   ; y los sprites fuera
esconde_sprites:		; escribe 0xD8 (216) en VRAM 0x7600: con esa Y no se pinta ese sprite ni los que van detras
	ld hl,07600h		;812c   ; en la tabla de sprites (R#5 = 0xEF, R#11 = 0)
	ld a,0d8h		;812f   ; 216: ninguno
	jp escribe_vram		;8131   ; un byte a la VRAM
apaga_sprites:		; R#8 con el bit 1 (SPD) puesto: el VDP no pinta sprites
	ld a,(0ffe7h)		;8134   ; la copia de R#8 que guarda la BIOS
	or 002h		;8137   ; SPD
	ld b,a			;8139   ; B = R#8 nuevo
	ld c,008h		;813a   ; C = 8
	jp escribe_reg		;813c   ; escribe_reg
enciende_sprites:		; R#8 sin el bit 1: el VDP vuelve a pintar sprites
	ld a,(0ffe7h)		;813f   ; la copia de R#8 que guarda la BIOS
	and 0fdh		;8142   ; sin SPD
	ld b,a			;8144   ; B = R#8 nuevo
	ld c,008h		;8145   ; C = 8
	jp escribe_reg		;8147   ; escribe_reg
pon_color:		; color A de la paleta = D (rojo y azul) y E (verde)
	push bc			;814a   ; guarda B y HL
	push hl			;814b
	ld b,a			;814c   ; B = color
	ld a,(0c02fh)		;814d   ; el puerto de registros del VDP
	inc a			;8150
	ld c,a			;8151
	di			;8152
	out (c),b		;8153   ; R#16 = color...
	ld a,090h		;8155   ; ...de la paleta
	out (c),a		;8157
	inc c			;8159   ; el puerto de la paleta
	out (c),d		;815a   ; rojo y azul
	push af			;815c   ; una pausa para el VDP
	pop af			;815d
	out (c),e		;815e   ; verde
	pop hl			;8160
	pop bc			;8161
	ei			;8162
	ret			;8163
paleta_inicial:		; los 16 colores de la tabla 0x8178 (dos bytes cada uno)
	ld hl,08178h		;8164   ; la tabla
	ld b,010h		;8167   ; 16 colores...
	ld a,000h		;8169   ; ...desde el 0
bucle_paleta:		; un color de la tabla y el siguiente
	ld d,(hl)			;816b   ; rojo y azul
	inc hl			;816c
	ld e,(hl)			;816d   ; verde
	inc hl			;816e
	push af			;816f
	call pon_color		;8170   ; pon_color
	pop af			;8173
	inc a			;8174   ; el color siguiente
	djnz bucle_paleta		;8175   ; los 16
	ret			;8177

; ----------------------------------------------------------------------
; DATOS paleta: los 16 colores de paleta_inicial: (rojo x 16 + azul, verde)
;   cada uno
;   0x8178..0x8198  (32 bytes)
DATA_paleta:
	defb 000h,000h,000h,000h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,027h,006h	; 8178  ......3...'.Q.'.
	defb 071h,001h,073h,003h,061h,006h,077h,007h,011h,004h,065h,002h,055h,005h,077h,007h	; 8188  q.s.a.w...e.U.w.

; ======================================================================
; CODIGO 0x8198..0x8245  (173 bytes)
; ======================================================================


paleta_lista:		; pone los colores de la lista HL: (color, rojo-azul, verde) hasta un 0xFF
	ld a,(hl)			;8198   ; el numero del color
	inc hl			;8199
	inc a			;819a   ; 0xFF: se acabo
	ret z			;819b
	dec a			;819c
	ld d,(hl)			;819d   ; rojo y azul
	inc hl			;819e
	ld e,(hl)			;819f   ; verde
	inc hl			;81a0
	call pon_color		;81a1   ; pon_color
	jr paleta_lista		;81a4   ; el siguiente de la lista
espera_vdp:		; espera a que el VDP acabe la orden que este haciendo (bit CE de S#2)
	ld a,002h		;81a6   ; S#2
	call lee_estado		;81a8   ; lee_estado
	rra			;81ab   ; CE al acarreo: 1 mientras trabaja
	jp c,espera_vdp		;81ac   ; trabajando: otra vez
	ret			;81af
lee_estado:		; A = registro de estado A del VDP; deja R#15 a 0
	push bc			;81b0
	push hl			;81b1
	ld hl,(0c02eh)		;81b2   ; los puertos del VDP
	inc h			;81b5   ; +1: registros...
	inc l			;81b6   ; ...y estado
	ld c,h			;81b7
	di			;81b8
	out (c),a		;81b9   ; R#15 = A...
	ld a,08fh		;81bb   ; R#15
	out (c),a		;81bd
	ld c,l			;81bf
	in a,(c)		;81c0   ; ...y se lee
	push af			;81c2   ; A, para devolverlo
	xor a			;81c3   ; R#15 = 0 otra vez
	ld c,h			;81c4
	out (c),a		;81c5   ; R#15...
	ld a,08fh		;81c7   ; ...= 0
	out (c),a		;81c9
	pop af			;81cb
	pop hl			;81cc
	pop bc			;81cd
	ei			;81ce   ; con interrupciones
	ret			;81cf
raya_h:		; orden LINE del VDP en la pagina 0: raya horizontal de B puntos (0 = 256) desde (H, L), color C
	ld e,000h		;81d0   ; E = pagina
raya_h_pag:		; la misma raya en la pagina E
	push de			;81d2
	call espera_vdp		;81d3   ; espera a que el VDP este libre
	pop de			;81d6
	push bc			;81d7
	ld a,(0c02fh)		;81d8   ; el puerto de registros
	inc a			;81db
	ld c,a			;81dc
	ld a,024h		;81dd   ; R#17 = 36: desde DX, con avance
	di			;81df   ; sin interrupciones mientras
	out (c),a		;81e0   ; R#17...
	ld a,091h		;81e2
	out (c),a		;81e4
	inc c			;81e6   ; el puerto de registros indirectos
	inc c			;81e7
	out (c),h		;81e8   ; DX = H
	xor a			;81ea   ; DX alto = 0
	out (c),a		;81eb
	out (c),l		;81ed   ; DY = L, en la pagina E
	out (c),e		;81ef
	pop hl			;81f1   ; H = largo, L = color
	out (c),h		;81f2   ; largo...
	xor a			;81f4   ; ...0 es 256
	cp h			;81f5
	jr nz,L_81F9		;81f6   ; B distinto de 0...
	inc a			;81f8   ; ...0 es 256
L_81F9:
	out (c),a		;81f9   ; NX alto
	xor a			;81fb   ; el lado corto a 0
	out (c),a		;81fc
	out (c),a		;81fe
	out (c),l		;8200   ; color
	out (c),a		;8202   ; ARG = 0: el lado largo es el horizontal
	ld a,070h		;8204   ; LINE
	out (c),a		;8206
	ei			;8208   ; con interrupciones
	ret			;8209
raya_v:		; orden LINE del VDP en la pagina 0: raya vertical de B puntos (0 = 256) desde (H, L), color C
	ld e,000h		;820a   ; pagina 0
	push de			;820c
	call espera_vdp		;820d   ; espera a que el VDP este libre
	pop de			;8210
	push bc			;8211
	ld a,(0c02fh)		;8212
	inc a			;8215
	ld c,a			;8216
	ld a,024h		;8217   ; R#17 = 36: desde DX, con avance
	di			;8219   ; sin interrupciones mientras
	out (c),a		;821a   ; R#17...
	ld a,091h		;821c
	out (c),a		;821e
	inc c			;8220
	inc c			;8221
	out (c),h		;8222   ; DX = H
	xor a			;8224   ; DX alto = 0
	out (c),a		;8225
	out (c),l		;8227   ; DY = L, en la pagina E
	out (c),e		;8229
	pop hl			;822b   ; H = largo, L = color
	out (c),h		;822c   ; largo...
	xor a			;822e   ; ...0 es 256
	cp h			;822f
	jr nz,L_8233		;8230   ; B distinto de 0...
	inc a			;8232   ; ...0 es 256
L_8233:
	out (c),a		;8233   ; NX alto
	xor a			;8235   ; el lado corto a 0
	out (c),a		;8236
	out (c),a		;8238
	out (c),l		;823a   ; color
	inc a			;823c   ; ARG = 1: el lado largo es el vertical
	out (c),a		;823d
	ld a,070h		;823f   ; LINE
	out (c),a		;8241
	ei			;8243   ; con interrupciones
	ret			;8244

; ----------------------------------------------------------------------
; DATOS restos_dibujo: codigo que nadie llama ni salta (no se ejecuto en
;   ninguna pasada de f1run): envolturas de raya_h, raya_v y rellena que
;   guardan los registros
;   0x8245..0x8292  (77 bytes)
DATA_restos_dibujo:
	defb 0afh,043h,0cdh,064h,082h,042h,0cdh,071h,082h,0e5h,008h,07dh,03dh,083h,06fh,042h	; 8245  .C.d.B.q...}=.oB
	defb 008h,0cdh,071h,082h,0e1h,008h,07ch,03dh,082h,067h,043h,008h,0c3h,064h,082h,0e5h	; 8255  ..q...|=.gC..d..
	defb 0d5h,0c5h,0f5h,05fh,0cdh,00ch,082h,0f1h,0c1h,0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0f5h	; 8265  ..._............
	defb 05fh,0cdh,0d2h,081h,0f1h,0c1h,0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0cdh,00ah,082h,0c1h	; 8275  _...............
	defb 0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0cdh,0d0h,081h,0c1h,0d1h,0e1h,0c9h	; 8285  .............

; ======================================================================
; CODIGO 0x8292..0x846b  (473 bytes)
; ======================================================================


rellena:		; orden HMMV del VDP: rellena el rectangulo de B x C (0 = 256) desde (H, L) en la pagina D con el byte A (dos puntos)
	ex af,af'			;8292   ; A, para luego
	call espera_vdp		;8293   ; espera a que el VDP este libre
	push bc			;8296
	ld a,(0c02fh)		;8297   ; el puerto de registros
	inc a			;829a
	ld c,a			;829b
	ld a,024h		;829c   ; R#17 = 36: desde DX, con avance
	di			;829e   ; sin interrupciones mientras
	out (c),a		;829f   ; R#17...
	ld a,091h		;82a1
	out (c),a		;82a3
	inc c			;82a5
	inc c			;82a6
	out (c),h		;82a7   ; DX = H
	xor a			;82a9   ; DX alto = 0
	out (c),a		;82aa
	out (c),l		;82ac   ; DY = L...
	out (c),d		;82ae   ; ...pagina D
	pop hl			;82b0   ; H = ancho, L = alto
	out (c),h		;82b1   ; NX = ancho...
	cp h			;82b3   ; ...0 es 256
	jr nz,L_82B7		;82b4   ; ancho distinto de 0...
	inc a			;82b6   ; ...0 es 256
L_82B7:
	out (c),a		;82b7   ; NX alto
	xor a			;82b9
	out (c),l		;82ba   ; NY = alto...
	cp l			;82bc   ; ...0 es 256
	jr nz,L_82C0		;82bd   ; alto distinto de 0...
	inc a			;82bf   ; ...0 es 256
L_82C0:
	out (c),a		;82c0   ; NY alto
	ex af,af'			;82c2   ; el byte de relleno
	out (c),a		;82c3
	xor a			;82c5   ; ARG = 0
	out (c),a		;82c6
	ld a,0c0h		;82c8   ; HMMV
	out (c),a		;82ca
	ei			;82cc   ; con interrupciones
	ret			;82cd
copia:		; orden HMMM del VDP: copia B x C puntos de (H, L) a (D, E); A = pagina de destino x 4 + pagina de origen
	ex af,af'			;82ce   ; las paginas, para luego
	call espera_vdp		;82cf   ; espera a que el VDP este libre
	push bc			;82d2
	ld a,(0c02fh)		;82d3   ; el puerto de registros
	inc a			;82d6
	ld c,a			;82d7
	ld a,020h		;82d8   ; R#17 = 32: desde SX, con avance
	di			;82da   ; sin interrupciones mientras
	out (c),a		;82db   ; R#17...
	ld a,091h		;82dd
	out (c),a		;82df
	inc c			;82e1
	inc c			;82e2
	out (c),h		;82e3   ; SX = H
	xor a			;82e5   ; SX alto = 0
	out (c),a		;82e6
	out (c),l		;82e8   ; SY = L...
	ex af,af'			;82ea   ; las paginas
	ld l,a			;82eb
	and 003h		;82ec   ; ...en la pagina de origen (bits 0-1 de A)
	out (c),a		;82ee
	out (c),d		;82f0   ; DX = D
	xor a			;82f2   ; DX alto = 0
	out (c),a		;82f3
	out (c),e		;82f5   ; DY = E...
	ld a,l			;82f7   ; ...en la pagina de destino (bits 2-3 de A)
	rra			;82f8
	rra			;82f9
	and 003h		;82fa
	out (c),a		;82fc
	pop hl			;82fe   ; H = ancho, L = alto
	out (c),h		;82ff   ; NX
	xor a			;8301   ; NX alto = 0
	out (c),a		;8302
	out (c),l		;8304   ; NY
	out (c),a		;8306   ; ARG y lo demas a 0
	out (c),a		;8308
	out (c),a		;830a
	ld a,0d0h		;830c   ; HMMM
	out (c),a		;830e
	ei			;8310   ; con interrupciones
	ret			;8311
manda_bytes:		; orden HMMC del VDP: el rectangulo de B x C puntos en (D, E) de la pagina A se llena con los bytes de HL, uno cada vez que el VDP lo pide
	ex af,af'			;8312   ; la pagina, para luego
	call espera_vdp		;8313   ; espera a que el VDP este libre
	push bc			;8316
	ld a,(0c02fh)		;8317   ; el puerto de registros
	inc a			;831a
	ld c,a			;831b
	ld a,024h		;831c   ; R#17 = 36: desde DX, con avance
	di			;831e   ; sin interrupciones mientras
	out (c),a		;831f   ; R#17...
	ld a,091h		;8321
	out (c),a		;8323
	inc c			;8325
	inc c			;8326
	out (c),d		;8327   ; DX = D
	xor a			;8329   ; DX alto = 0
	out (c),a		;832a
	out (c),e		;832c   ; DY = E...
	ex af,af'			;832e
	out (c),a		;832f   ; ...pagina A
	pop de			;8331   ; D = ancho, E = alto
	out (c),d		;8332   ; NX
	xor a			;8334
	out (c),a		;8335   ; NX alto = 0
	out (c),e		;8337   ; NY
	out (c),a		;8339   ; NY alto = 0
	ld a,(hl)			;833b   ; el primer byte va con la orden
	inc hl			;833c
	out (c),a		;833d
	xor a			;833f   ; ARG = 0
	out (c),a		;8340
	ld a,0f0h		;8342   ; HMMC
	out (c),a		;8344
	dec c			;8346
	dec c			;8347
	ld a,0ach		;8348   ; R#17 = 44 sin avance: todo lo que se mande ira al registro de color
	out (c),a		;834a   ; R#17...
	ld a,091h		;834c
	out (c),a		;834e
	inc c			;8350   ; el puerto de registros indirectos
	inc c			;8351
bucle_bytes:		; manda el siguiente byte cuando el VDP lo pide (TR) hasta que acaba (CE)
	ld a,002h		;8352   ; S#2
	call lee_estado		;8354
	rra			;8357   ; CE al acarreo
	ret nc			;8358   ; ha acabado
	add a,a			;8359   ; TR...
	add a,a			;835a   ; ...al acarreo
	jr nc,bucle_bytes		;835b   ; aun no quiere otro
	ld a,(hl)			;835d   ; el siguiente byte
	inc hl			;835e
	out (c),a		;835f   ; al VDP
	jr bucle_bytes		;8361
copia_lineas:		; orden YMMM del VDP: copia D lineas (0 = 256) de la fila L a la E, desde la columna H hasta el borde; A = pagina de destino x 4 + de origen
	ex af,af'			;8363   ; las paginas, para luego
	call espera_vdp		;8364   ; espera a que el VDP este libre
	ld a,(0c02fh)		;8367   ; el puerto de registros
	inc a			;836a
	ld c,a			;836b
	ld a,022h		;836c   ; R#17 = 34: desde SY, con avance
	di			;836e   ; sin interrupciones mientras
	out (c),a		;836f   ; R#17...
	ld a,091h		;8371
	out (c),a		;8373
	inc c			;8375
	inc c			;8376
	out (c),l		;8377   ; SY = L...
	ex af,af'			;8379   ; las paginas
	ld l,a			;837a
	and 003h		;837b
	out (c),a		;837d   ; ...pagina de origen
	out (c),h		;837f   ; DX = H
	xor a			;8381   ; DX alto = 0
	out (c),a		;8382
	out (c),e		;8384   ; DY = E...
	ld a,l			;8386
	rra			;8387
	rra			;8388
	and 003h		;8389
	out (c),a		;838b   ; ...pagina de destino
	xor a			;838d   ; NX no cuenta
	out (c),a		;838e
	out (c),a		;8390
	out (c),d		;8392   ; NY = D...
	cp d			;8394   ; ...0 es 256
	jr nz,L_8398		;8395
	inc a			;8397   ; ...0 es 256
L_8398:
	out (c),a		;8398   ; NY alto
	xor a			;839a   ; ARG = 0
	out (c),a		;839b
	out (c),a		;839d
	ld a,0e0h		;839f   ; YMMM
	out (c),a		;83a1
	ei			;83a3   ; con interrupciones
	ret			;83a4
copia_logica:		; orden LMMM del VDP: copia B x C puntos de (H, L) a (D, E) con operacion logica; A = pagina de origen x 64 + de destino x 16 + operacion
	ex af,af'			;83a5   ; las paginas y la operacion, para luego
	call espera_vdp		;83a6   ; espera a que el VDP este libre
	push bc			;83a9
	ld a,(0c02fh)		;83aa   ; el puerto de registros
	inc a			;83ad
	ld c,a			;83ae
	ld a,020h		;83af   ; R#17 = 32: desde SX, con avance
	di			;83b1   ; sin interrupciones mientras
	out (c),a		;83b2   ; R#17...
	ld a,091h		;83b4
	out (c),a		;83b6
	inc c			;83b8
	inc c			;83b9
	out (c),h		;83ba   ; SX = H
	xor a			;83bc   ; SX alto = 0
	out (c),a		;83bd
	out (c),l		;83bf   ; SY = L...
	ex af,af'			;83c1
	rlca			;83c2   ; ...pagina de origen (bits 6-7 de A)
	rlca			;83c3
	ld l,a			;83c4
	and 003h		;83c5
	out (c),a		;83c7
	out (c),d		;83c9   ; DX = D
	xor a			;83cb   ; DX alto = 0
	out (c),a		;83cc
	out (c),e		;83ce   ; DY = E...
	ld a,l			;83d0   ; ...pagina de destino (bits 4-5 de A)
	ld e,a			;83d1
	rlca			;83d2
	rlca			;83d3
	and 003h		;83d4
	out (c),a		;83d6
	pop hl			;83d8   ; H = ancho, L = alto
	out (c),h		;83d9   ; NX
	xor a			;83db   ; NX alto = 0
	out (c),a		;83dc
	out (c),l		;83de   ; NY
	out (c),a		;83e0   ; NY alto = 0
	out (c),a		;83e2   ; color y ARG a 0
	out (c),a		;83e4
	ld a,e			;83e6   ; la operacion (bits 0-3 de A)...
	rra			;83e7
	rra			;83e8
	and 00fh		;83e9
	or 090h		;83eb   ; ...con LMMM
	out (c),a		;83ed
	ei			;83ef   ; con interrupciones
	ret			;83f0
pinta_letras:		; pinta B caracteres de 1 bit por punto (8 bytes cada uno, en HL) en la pagina 1 desde (D, E), en el color C
	call pinta_letra		;83f1   ; uno
	call avanza_letra		;83f4   ; 8 puntos a la derecha (o a la fila siguiente)
	djnz pinta_letras		;83f7   ; B caracteres
	ret			;83f9
expande:		; convierte el caracter de 8 x 8 de HL (1 bit por punto) en 32 bytes de SCREEN 5 en 0xD5C0: color C donde hay punto, 0 donde no
	ld b,008h		;83fa   ; 8 filas
	ld de,0d5c0h		;83fc   ; el bufer
expande_fila:		; una fila del caracter: 8 puntos en 4 bytes
	push bc			;83ff   ; las filas que faltan
	push hl			;8400   ; el caracter
	ex de,hl			;8401   ; DE = caracter, HL = bufer
	ld a,(de)			;8402   ; los 8 puntos de la fila
	ld d,a			;8403
	ld b,004h		;8404   ; 4 bytes de dos puntos
expande_par:		; dos puntos: 4 bits cada uno, entran por la derecha con rld
	ld a,c			;8406   ; color si el bit esta...
	rl d		;8407
	jr c,L_840C		;8409
	xor a			;840b   ; ...0 si no
L_840C:
	rld		;840c   ; al byte del bufer
	ld a,c			;840e
	rl d		;840f   ; el bit siguiente
	jr c,L_8414		;8411
	xor a			;8413
L_8414:
	rld		;8414
	inc hl			;8416   ; el byte siguiente
	djnz expande_par		;8417
	ex de,hl			;8419   ; HL = caracter, DE = bufer
	pop hl			;841a
	inc hl			;841b   ; la fila siguiente del caracter
	pop bc			;841c
	djnz expande_fila		;841d   ; las 8
	ret			;841f
pinta_letra:		; pinta un caracter de 1 bit por punto (HL) en (D, E) de la pagina 1, color C; HL queda en el siguiente
	push bc			;8420   ; guarda todo
	push de			;8421
	push hl			;8422
	push de			;8423
	call expande		;8424   ; al bufer
	pop de			;8427
	ld b,d			;8428   ; cambia D y E: D = fila, E = columna
	ld d,e			;8429
	ld e,b			;842a
	srl d		;842b   ; (fila x 256 + columna) / 2...
	rr e		;842d
	ld a,d			;842f   ; ...+ 0x8000: la direccion en la pagina 1
	add a,080h		;8430
	ld d,a			;8432
	ld hl,0d5c0h		;8433   ; desde el bufer
	call copia_bloque		;8436   ; 8 filas de 4 bytes
	pop hl			;8439
	ld bc,00008h		;843a   ; el caracter siguiente
	add hl,bc			;843d
	pop de			;843e
	pop bc			;843f
	ret			;8440
copia_bloque:		; copia 8 filas de 4 bytes (8 x 8 puntos de SCREEN 5) de HL a la VRAM DE, 128 bytes (una fila de pantalla) entre una y otra
	push de			;8441   ; la direccion de VRAM
	ld b,008h		;8442   ; 8 filas
L_8444:
	push bc			;8444   ; las filas que faltan
	ld bc,00004h		;8445   ; 4 bytes
	call ldirvm		;8448   ; a la VRAM
	ex de,hl			;844b
	ld bc,00080h		;844c   ; la fila siguiente de la pantalla
	add hl,bc			;844f
	ex de,hl			;8450
	pop bc			;8451   ; una menos
	djnz L_8444		;8452   ; las 8
	pop de			;8454
	ret			;8455
copia_bloques:		; copia B bloques de 8 x 8 puntos (32 bytes cada uno, seguidos en HL) a la VRAM desde DE, uno al lado del otro en una pagina de 256 puntos
	push bc			;8456   ; los que faltan
	call copia_bloque		;8457   ; un bloque
	ld a,004h		;845a   ; 8 puntos a la derecha...
	add a,e			;845c
	cp 080h		;845d   ; ...hasta el borde de la pagina...
	jr nz,L_8466		;845f
	ld a,004h		;8461   ; ...y entonces 8 filas abajo, columna 0
	add a,d			;8463   ; 8 filas abajo
	ld d,a			;8464
	xor a			;8465
L_8466:
	ld e,a			;8466   ; la columna
	pop bc			;8467
	djnz copia_bloques		;8468   ; los B
	ret			;846a

; ----------------------------------------------------------------------
; DATOS restos_bloques: codigo que nadie llama: lo mismo que copia_bloque y
;   copia_bloques para bloques de 16 x 16 (16 filas de 8 bytes)
;   0x846b..0x8495  (42 bytes)
DATA_restos_bloques:
	defb 0d5h,006h,010h,0c5h,001h,008h,000h,0cdh,0deh,08bh,0ebh,001h,080h,000h,009h,0ebh	; 846b  ................
	defb 0c1h,010h,0f0h,0d1h,0c9h,0c5h,0cdh,06bh,084h,03eh,008h,083h,0feh,080h,020h,005h	; 847b  .......k.>.... .
	defb 03eh,008h,082h,057h,0afh,05fh,0c1h,010h,0ech,0c9h	; 848b  >..W._....

; ======================================================================
; CODIGO 0x8495..0x84db  (70 bytes)
; ======================================================================


escribe:		; escribe la lista de textos HL: (x, y, letras...), 0xFE = otro (x, y), 0xFF = fin
	ld c,0ffh		;8495   ; C = 0xFF: las letras se pintan
	jr texto_xy		;8497
borra_texto:		; la misma lista pero pintando el caracter 0 (blanco): borra lo que escribio escribe
	ld c,000h		;8499   ; C = 0: todo en blanco
texto_xy:		; D = x, E = y
	ld d,(hl)			;849b   ; x
	inc hl			;849c
	ld e,(hl)			;849d   ; y
	inc hl			;849e
bucle_texto:		; una letra y la siguiente
	ld a,(hl)			;849f   ; la letra
	inc hl			;84a0
	ld b,a			;84a1
	inc b			;84a2   ; 0xFF: fin
	ret z			;84a3
	inc b			;84a4   ; 0xFE: otra posicion
	jr z,texto_xy		;84a5
	cp 030h		;84a7   ; las letras desde el 0 (0x30) van 0x20 mas abajo...
	jr c,L_84AD		;84a9   ; por debajo del 0, tal cual
	sub 020h		;84ab   ; la A (0x41) es el 0x21
L_84AD:
	and c			;84ad   ; ...en blanco si C = 0
	call pinta_caracter		;84ae   ; pinta_caracter
	ld a,d			;84b1   ; 8 puntos a la derecha
	add a,008h		;84b2
	ld d,a			;84b4
	jr bucle_texto		;84b5   ; la siguiente
pinta_caracter:		; pinta el caracter A (8 x 8, de la fuente de la pagina 1) en (D, E) de la pagina 0
	push bc			;84b7   ; guarda BC, HL y DE
	push hl			;84b8
	push de			;84b9
	call en_fuente		;84ba   ; donde esta en la fuente
	ld bc,00808h		;84bd   ; 8 x 8
	ld a,001h		;84c0   ; de la pagina 1 a la 0
	call copia		;84c2   ; copia
	pop de			;84c5
	pop hl			;84c6
	pop bc			;84c7
	ret			;84c8
pinta_caracter2:		; lo mismo que pinta_caracter: otra copia de la rutina
	push bc			;84c9   ; guarda BC, HL y DE
	push hl			;84ca
	push de			;84cb
	call en_fuente		;84cc   ; donde esta en la fuente
	ld bc,00808h		;84cf   ; 8 x 8
	ld a,001h		;84d2   ; de la pagina 1 a la 0
	call copia		;84d4   ; copia
	pop de			;84d7
	pop hl			;84d8
	pop bc			;84d9
	ret			;84da

; ----------------------------------------------------------------------
; DATOS resto_caracter: codigo que nadie llama: pinta_caracter con
;   copia_logica (operacion 8, el color 0 no tapa)
;   0x84db..0x84ed  (18 bytes)
DATA_resto_caracter:
	defb 0c5h,0e5h,0d5h,0cdh,0ffh,084h,001h,008h,008h,03eh,048h,0cdh,0a5h,083h,0d1h,0e1h	; 84db  .........>H.....
	defb 0c1h,0c9h	; 84eb

; ======================================================================
; CODIGO 0x84ed..0x85af  (194 bytes)
; ======================================================================


pinta_caracter_p1:		; pinta el caracter A (8 x 8) de la fuente en (D, E) de la pagina 1
	push bc			;84ed   ; guarda BC, HL y DE
	push hl			;84ee
	push de			;84ef
	call en_fuente		;84f0   ; donde esta en la fuente
	ld bc,00808h		;84f3   ; 8 x 8
	ld a,005h		;84f6   ; de la pagina 1 a la 1
	call copia		;84f8   ; copia
	pop de			;84fb
	pop hl			;84fc
	pop bc			;84fd
	ret			;84fe
en_fuente:		; H, L = donde esta el caracter A en la fuente: 32 por fila, a partir de la fila 0xD4 de la pagina 1
	ld b,a			;84ff   ; el caracter
	and 01fh		;8500   ; columna = (A mod 32) x 8
	add a,a			;8502   ; x 8
	add a,a			;8503
	add a,a			;8504
	ld h,a			;8505   ; H = columna
	ld a,b			;8506   ; fila = 0xD4 + (A / 32) x 8
	and 0e0h		;8507   ; la fila del caracter (32 por fila)...
	rrca			;8509   ; ...x 8 puntos
	rrca			;850a
	add a,0d4h		;850b   ; + 0xD4
	ld l,a			;850d   ; L = fila
	ret			;850e
avanza_letra:		; D += 8; al pasar del borde derecho, E += 8 (la linea siguiente)
	ld a,d			;850f   ; x...
	add a,008h		;8510   ; ...+ 8
	ld d,a			;8512
	ret nz			;8513   ; sin pasar del borde, hecho
	ld a,e			;8514   ; y...
	add a,008h		;8515   ; ...+ 8
	ld e,a			;8517
	ret			;8518
prepara:		; borra la RAM del juego, guarda el gancho del reloj, lee los puertos del VDP, pone su interrupcion y se queda esperando: todo lo demas va por interrupcion
	nop			;8519   ; cuatro nop
	nop			;851a
	nop			;851b
	nop			;851c
	di			;851d
	ld a,(0c015h)		;851e   ; 0xC015 sobrevive al borrado
	exx			;8521   ; lo deja en los registros de reserva
	ld hl,0c000h		;8522   ; 0xC000-0xD7FF a 0
	ld de,0c001h		;8525
	ld bc,017ffh		;8528
	ld (hl),000h		;852b   ; a 0
	ldir		;852d
	exx			;852f   ; A otra vez
	ld (0c015h),a		;8530   ; y en 0xC015
	ld hl,0fd9fh		;8533   ; los 5 bytes de H.TIMI (0xFD9F), el gancho de cada cuadro...
	ld de,0c03dh		;8536   ; ...en 0xC03D: mientras se lee el disco se le sigue llamando
	ld bc,00005h		;8539
	ldir		;853c   ; 5 bytes
	ld hl,00024h		;853e   ; los 4 bytes de 0x0024 en 0xC04A (ningun listado los lee)
	ld de,0c04ah		;8541   ; en 0xC04A
	ld bc,00004h		;8544
	ldir		;8547   ; 4 bytes
	ld a,(0fcc1h)		;8549   ; en la BIOS principal...
	ld hl,00006h		;854c   ; ...0x0006: el puerto de lectura del VDP
	call 0000ch		;854f   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	ld (0c02eh),a		;8552   ; en 0xC02E
	ld a,(0fcc1h)		;8555
	ld hl,00007h		;8558   ; 0x0007: el de escritura
	call 0000ch		;855b   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	ld (0c02fh),a		;855e   ; en 0xC02F
	di			;8561   ; sin interrupciones
	ld a,001h		;8562   ; 0xC005 y 0xC006 a 1: cada_cuadro no hace nada aun
	ld (0c005h),a		;8564
	ld (0c006h),a		;8567
	ld hl,085afh		;856a   ; 15 bytes a 0x0100: ld hl,(0xC03B) / ld sp,hl / ei / ret, un 0 y "F1SPIRIT" (ningun listado lo llama)
	ld de,00100h		;856d   ; en 0x0100
	ld bc,0000fh		;8570
	ldir		;8573   ; 15 bytes
	call lee_esc		;8575   ; mira si se pulsa ESC
	call lee_musica		;8578   ; sin ESC, la musica FM
	call prepara_video		;857b   ; SCREEN 5 y lo demas
	ld hl,08673h		;857e   ; el gestor de cada cuadro: cuadro_normal
	ld (0c016h),hl		;8581
	ld a,0c3h		;8584   ; jp interrupcion en 0x0038...
	ld (00038h),a		;8586   ; 0xC3 = jp
	ld hl,085fbh		;8589   ; a interrupcion
	ld (00039h),hl		;858c
	ld (0fd9ah),a		;858f   ; ...y en H.KEYI (0xFD9A)
	ld hl,085fbh		;8592   ; lo mismo
	ld (0fd9bh),hl		;8595
	ld a,0c9h		;8598   ; H.TIMI = ret
	ld (0fd9fh),a		;859a   ; 0xC9 = ret
	xor a			;859d   ; sin el clic de las teclas (CLIKSW)
	ld (0f3dbh),a		;859e
	xor a			;85a1   ; cada_cuadro ya puede trabajar
	ld (0c005h),a		;85a2
	ld (0c006h),a		;85a5
	inc a			;85a8   ; 0xC059 = 1: este disco no lee el mando (el del disco 2 pone 0)
	ld (0c059h),a		;85a9
	ei			;85ac   ; y ya
espera:		; el bucle de siempre: todo pasa en la interrupcion
	jr espera		;85ad

; ----------------------------------------------------------------------
; DATOS copia_0100: los 15 bytes que prepara copia en 0x0100: ld hl,(0xC03B) /
;   ld sp,hl / ei / ret, un 0 y el nombre "F1SPIRIT"
;   0x85af..0x85be  (15 bytes)
DATA_copia_0100:
	defb 02ah,03bh,0c0h,0f9h,0fbh,0c9h,000h,046h,031h,053h,050h,049h,052h,049h,054h	; 85af  *......F1SPIRIT

; ======================================================================
; CODIGO 0x85be..0x85c9  (11 bytes)
; ======================================================================


lee_esc:		; 0xC05B = 0 si se tiene pulsado ESC al arrancar (entonces no se lee la musica FM ni lo que pide lee_extra)
	ld a,007h		;85be   ; fila 7
	call lee_teclado		;85c0
	and 004h		;85c3   ; bit 2 = ESC
	ld (0c05bh),a		;85c5   ; 0 si ESC estaba pulsado
	ret			;85c8

; ----------------------------------------------------------------------
; DATOS resto_phydio: codigo que nadie llama: lee el sector 14 en 0xD000 con
;   PHYDIO (rst 0x30 a 0x0144 de la BIOS) y da acarreo si no devuelve 4
;   0x85c9..0x85fb  (50 bytes)
DATA_resto_phydio:
	defb 0cdh,0d4h,085h,0feh,004h,028h,002h,037h,0c9h,0b7h,0c9h,0c5h,0d5h,0e5h,0ddh,0e5h	; 85c9  .....(.7........
	defb 0fdh,0e5h,03ah,0c1h,0fch,032h,0f0h,085h,03eh,000h,006h,001h,00eh,0f9h,01eh,00eh	; 85d9  ..:..2..>.......
	defb 016h,000h,021h,000h,0d0h,0b7h,0f7h,000h,044h,001h,0fdh,0e1h,0ddh,0e1h,0e1h,0d1h	; 85e9  ..!.....D.......
	defb 0c1h,0c9h	; 85f9

; ======================================================================
; CODIGO 0x85fb..0x884e  (595 bytes)
; ======================================================================


interrupcion:		; la de cada cuadro y la de linea: guarda todos los registros, atiende y calla al VDP
	push af			;85fb   ; todos los registros...
	push bc			;85fc
	push de			;85fd
	push hl			;85fe
	push ix		;85ff
	push iy		;8601
	ex af,af'			;8603   ; ...y los de reserva
	push af			;8604
	exx			;8605
	push bc			;8606
	push de			;8607
	push hl			;8608
	call atiende		;8609   ; atiende
	call lee_s0		;860c   ; calla al VDP (S#0)
	pop hl			;860f   ; y se devuelven
	pop de			;8610
	pop bc			;8611
	exx			;8612
	pop af			;8613
	ex af,af'			;8614
	pop iy		;8615
	pop ix		;8617
	pop hl			;8619
	pop de			;861a
	pop bc			;861b
	pop af			;861c
	ei			;861d   ; con interrupciones
	ret			;861e
atiende:		; si se esta leyendo el disco (0xC01F) solo llama al H.TIMI de antes; si no, al gestor de 0xC016
	ld a,(0c01fh)		;861f   ; leyendo el disco?
	and a			;8622   ; 0: no
	jr nz,en_disco		;8623
	ld hl,(0c016h)		;8625   ; el gestor de turno
	jp (hl)			;8628   ; al gestor (vuelve a interrupcion)
en_disco:		; durante la BDOS: el H.TIMI de la BIOS (el motor de la disquetera) y calla al VDP
	call 0c03dh		;8629   ; el H.TIMI guardado
	call lee_s0		;862c   ; S#0
	ld de,(0c02eh)		;862f
	inc d			;8633   ; +1: registros...
	inc e			;8634   ; ...y estado
	call lee_s1		;8635   ; S#1 (la interrupcion de linea)
	jp r15_0		;8638   ; R#15 = 0
modo_normal:		; sin interrupcion de linea, pagina 0, sin desplazamientos; gestor = cuadro_normal
	di			;863b   ; sin interrupciones mientras
	ld a,(0c02fh)		;863c   ; el puerto de registros
	ld c,a			;863f
	inc c			;8640
	ld a,(0f3dfh)		;8641   ; R#0 sin IE1...
	res 4,a		;8644   ; IE1 fuera
	out (c),a		;8646   ; R#0...
	ld (0f3dfh),a		;8648   ; ...y su copia
	ld a,080h		;864b   ; R#0
	out (c),a		;864d
	ld a,01fh		;864f   ; R#2 = 0x1F: se ve la pagina 0
	out (c),a		;8651
	ld a,082h		;8653   ; R#2
	out (c),a		;8655
	xor a			;8657   ; R#23 = 0
	ld b,a			;8658
	out (c),a		;8659
	ld a,097h		;865b   ; R#23
	out (c),a		;865d
	out (c),b		;865f   ; R#26 = 0 y R#27 = 0: sin desplazamiento horizontal (V9958)
	ld a,09ah		;8661   ; R#26
	out (c),a		;8663
	out (c),b		;8665   ; R#27
	ld a,09bh		;8667
	out (c),a		;8669
	ld hl,cuadro_normal		;866b   ; el gestor
	ld (0c016h),hl		;866e
	ei			;8671   ; con interrupciones
	ret			;8672
cuadro_normal:		; gestor de 0xC016 sin interrupcion de linea: calla al VDP y hace cada_cuadro
	call lee_s0		;8673   ; S#0
cuadro_normal2:		; calla S#1 y pasa a cada_cuadro
	ld de,(0c02eh)		;8676   ; los puertos del VDP
	inc d			;867a   ; +1: registros...
	inc e			;867b   ; ...y estado
	call lee_s1		;867c   ; S#1
	call r15_0		;867f   ; R#15 = 0
	jp cada_cuadro		;8682   ; y cada_cuadro
modo_carretera:		; interrupcion de linea, pagina 1 visible y R#25 = 7; gestor = cuadro_carretera
	di			;8685   ; sin interrupciones mientras
	ld a,(0c02fh)		;8686   ; el puerto de registros
	ld c,a			;8689
	inc c			;868a
	ld a,(0f3dfh)		;868b   ; R#0 con IE1: interrupcion de linea
	set 4,a		;868e   ; IE1
	out (c),a		;8690   ; R#0...
	ld (0f3dfh),a		;8692   ; ...y su copia
	ld a,080h		;8695
	out (c),a		;8697   ; R#0
	ld a,03fh		;8699   ; R#2 = 0x3F: se ve la pagina 1
	out (c),a		;869b
	ld a,082h		;869d
	out (c),a		;869f   ; R#2
	ld a,007h		;86a1   ; R#25 = 7 (V9958: tapa los 8 puntos de la izquierda, dos paginas en horizontal y WTE)
	out (c),a		;86a3
	ld a,099h		;86a5
	out (c),a		;86a7   ; R#25
	ld hl,cuadro_carretera		;86a9   ; el gestor
	ld (0c016h),hl		;86ac
	ei			;86af   ; con interrupciones
	ret			;86b0
cuadro_carretera:		; gestor de modo_carretera: en la linea, el desplazamiento linea a linea; en el cuadro, la parte de arriba
	call lee_s0		;86b1   ; S#0
en_linea:		; la interrupcion de linea: enciende sprites, espera el borde de la linea y desplaza linea a linea
	and a			;86b4   ; bit 7 = interrupcion de cuadro
	jp m,en_cuadro		;86b5
	di			;86b8
	ld de,(0c02eh)		;86b9   ; los puertos del VDP
	inc d			;86bd
	inc e			;86be
	ld c,d			;86bf   ; el de registros
	ld a,(0ffe7h)		;86c0   ; R#8 sin SPD: sprites
	and 0fdh		;86c3
	out (c),a		;86c5   ; R#8...
	ld (0ffe7h),a		;86c7   ; ...y su copia
	ld a,088h		;86ca   ; R#8
	out (c),a		;86cc
	ld a,002h		;86ce   ; R#15 = 2
	out (c),a		;86d0
	ld a,08fh		;86d2   ; R#15
	out (c),a		;86d4
	ld c,e			;86d6   ; el de estado
espera_hr:		; espera el retrazado horizontal (bit HR de S#2)
	in a,(c)		;86d7   ; S#2
	and 020h		;86d9   ; HR
	jr z,espera_hr		;86db   ; aun no
	call scroll_lineas		;86dd   ; el desplazamiento de cada linea
	ld a,001h		;86e0   ; S#1: calla la interrupcion de linea
	out (c),a		;86e2   ; R#15 = 1...
	ld a,08fh		;86e4
	out (c),a		;86e6
	ld c,e			;86e8
	in a,(c)		;86e9   ; ...S#1
	ld c,d			;86eb
	xor a			;86ec   ; R#15 = 0
	out (c),a		;86ed   ; R#15 = 0
	ld a,08fh		;86ef
	out (c),a		;86f1
	ei			;86f3   ; con interrupciones
	ret			;86f4
en_cuadro:		; la interrupcion de cuadro: desplazamiento horizontal de arriba (0xC023), desplazamiento vertical, linea de la siguiente interrupcion, pagina 0 y sin sprites; luego cada_cuadro
	ld de,(0c02eh)		;86f5   ; los puertos del VDP
	inc d			;86f9   ; +1: registros...
	inc e			;86fa   ; ...y estado
	call lee_s1		;86fb   ; S#1
	ld c,d			;86fe   ; el de registros
	ld a,(0c023h)		;86ff   ; el desplazamiento de arriba
	ld l,a			;8702
	neg		;8703   ; los 3 bits finos: R#27 = (-x) and 7...
	and 007h		;8705   ; finos
	ld b,a			;8707
	ld a,l			;8708   ; ...y R#26 = x / 8 (+1 si hay finos)
	rra			;8709   ; / 8
	rra			;870a
	rra			;870b
	ld h,a			;870c
	ld a,b			;870d
	and a			;870e
	jr z,L_8712		;870f   ; sin finos, tal cual
	inc h			;8711   ; con finos, una columna mas
L_8712:
	ld a,h			;8712
	and 01fh		;8713   ; hasta 31
	out (c),a		;8715   ; R#26
	ld a,09ah		;8717   ; R#26
	out (c),a		;8719
	out (c),b		;871b   ; R#27
	inc a			;871d   ; R#27
	out (c),a		;871e
	ld a,(0c029h)		;8720   ; R#23 = (0xC029) - 13
	sub 00dh		;8723   ; - 13
	out (c),a		;8725
	ld a,097h		;8727   ; R#23
	out (c),a		;8729
	ld a,(0c029h)		;872b   ; 0xC029 negativa, cuenta...
	and a			;872e
	jp m,L_8733		;872f
	xor a			;8732   ; ...si no, 0
L_8733:
	add a,030h		;8733   ; + 0x30 + (0xC03A)...
	ld b,a			;8735   ; B
	ld a,(0c03ah)		;8736
	add a,b			;8739
	out (c),a		;873a   ; ...= R#19: la linea de la interrupcion
	ld a,093h		;873c   ; R#19
	out (c),a		;873e
	ld a,01fh		;8740   ; R#2 = 0x1F: pagina 0 arriba
	out (c),a		;8742
	ld a,082h		;8744   ; R#2
	out (c),a		;8746
	ld a,(0ffe7h)		;8748   ; R#8 con SPD: sin sprites arriba
	or 002h		;874b   ; SPD
	out (c),a		;874d   ; R#8...
	ld (0ffe7h),a		;874f   ; ...y su copia
	ld a,088h		;8752
	out (c),a		;8754   ; R#8
cada_cuadro:		; lo de cada cuadro: la musica, el mando y el estado del cargador (sin entrar dos veces)
	ei			;8756   ; con interrupciones
	ld hl,0c006h		;8757   ; ya dentro?
	ld a,(hl)			;875a
	and a			;875b
	ret nz			;875c   ; si, fuera
	ld (hl),001h		;875d   ; dentro
	call 09006h		;875f   ; -> son1 entrada_cuadro | la musica de cada cuadro
	xor a			;8762   ; fuera
	ld (0c006h),a		;8763
	ld hl,0c005h		;8766   ; el mando y el estado, si no estan ya en marcha
	ld a,(hl)			;8769   ; ya en marcha?
	and a			;876a
	jr nz,calla_vdp		;876b   ; si
	inc (hl)			;876d   ; dentro
	ei			;876e
	call mando_cuadro		;876f   ; el mando (en este disco se vuelve sin leerlo)
	call estado		;8772   ; el estado
	xor a			;8775   ; fuera
	ld (0c005h),a		;8776
calla_vdp:		; S#0 otra vez
	call lee_s0		;8779
	ei			;877c
	ret			;877d
scroll_a_0:		; R#26 = R#27 = 0: sin desplazamiento horizontal (C = puerto de registros)
	ld c,d			;877e
	xor a			;877f   ; 0
	out (c),a		;8780   ; R#26...
	ld a,09ah		;8782
	out (c),a		;8784   ; ...= 0
	xor a			;8786
	out (c),a		;8787   ; R#27...
	ld a,09bh		;8789
	out (c),a		;878b   ; ...= 0
	ret			;878d
scroll_lineas:		; el efecto de la carretera: en cada linea un desplazamiento horizontal sacado de la tabla 0xD820 (o 0xC620, un cuadro si y otro no si 0xC40F no es 0), leida con la pila
	ld (0c01dh),sp		;878e   ; la pila de verdad
tabla_pila:		; la pila apunta a la tabla
	ld sp,0d820h		;8792   ; la tabla
	ld a,(0c40fh)		;8795   ; dos tablas?
	and a			;8798
	jr z,salta_lineas		;8799   ; una sola
	ld hl,0c021h		;879b   ; un cuadro cada una
	inc (hl)			;879e   ; cuadro par o impar
	bit 0,(hl)		;879f
	jr z,salta_lineas		;87a1
	ld sp,0c620h		;87a3   ; la otra tabla
salta_lineas:		; B = 0x3D - (0xC03A) lineas; se saltan las de arriba que no se ven
	ld a,(0c03ah)		;87a6   ; lineas tapadas arriba
	ld l,a			;87a9
	ld a,03dh		;87aa   ; lineas de la tabla...
	sub l			;87ac
	sla l		;87ad   ; dos bytes por linea
	ld b,a			;87af   ; B = lineas que se ven
	ld h,000h		;87b0
	ld a,(0c029h)		;87b2   ; con 0xC029 entre 1 y 15, se ven mas lineas y la tabla empieza antes
	dec a			;87b5
	cp 00fh		;87b6   ; entre 1 y 15?
	jr nc,L_87C6		;87b8   ; no: tal cual
	inc a			;87ba
	ld c,a			;87bb   ; C = las de mas
	add a,b			;87bc
	ld b,a			;87bd   ; B = lineas que se ven
	ld a,l			;87be
	sla c		;87bf   ; dos bytes por linea...
	sub c			;87c1   ; ...la tabla empieza antes
	ld l,a			;87c2
	jr nc,L_87C6		;87c3   ; sin pasar del 0
	dec h			;87c5   ; con acarreo
L_87C6:
	add hl,sp			;87c6   ; la pila...
	ld sp,hl			;87c7   ; ...en la tabla
	ld c,d			;87c8   ; R#2 = 0x3F: desde aqui la pagina 1
	ld a,03fh		;87c9
	out (c),a		;87cb   ; R#2...
	ld a,082h		;87cd   ; ...pagina 1
	out (c),a		;87cf
	pop hl			;87d1   ; la palabra de la primera linea...
	ld a,h			;87d2   ; R#26 = -(palabra / 1024) and 0x3F
	rra			;87d3
	rra			;87d4
	neg		;87d5
	and 03fh		;87d7
	add hl,hl			;87d9   ; R#27 = (palabra x 2 / 256) and 7
	ld l,a			;87da
	ld a,h			;87db
	and 007h		;87dc
	ld h,a			;87de
	xor a			;87df   ; R#23 = 0
	out (c),a		;87e0
	ld a,097h		;87e2
	out (c),a		;87e4   ; R#23
	jr pon_scroll		;87e6   ; la primera sin esperar
linea_sig:		; la palabra de la linea siguiente: R#26 y R#27 que tocan
	pop hl			;87e8
	ld a,h			;87e9   ; R#26 = -(palabra / 1024) and 0x3F
	rra			;87ea
	rra			;87eb
	neg		;87ec
	and 03fh		;87ee
	add hl,hl			;87f0   ; R#27 = (palabra x 2 / 256) and 7
	ld l,a			;87f1
	ld a,h			;87f2
	and 007h		;87f3
	ld h,a			;87f5
	ld c,e			;87f6   ; el puerto de estado
espera_hr2:		; espera el retrazado horizontal
	in a,(c)		;87f7   ; S#2
	and 020h		;87f9   ; HR
	jr z,espera_hr2		;87fb   ; aun no
pon_scroll:		; escribe R#26 y R#27 de esta linea
	ld c,d			;87fd   ; el de registros
	out (c),l		;87fe   ; R#26
	ld a,09ah		;8800
	out (c),a		;8802   ; R#26
	out (c),h		;8804   ; R#27
	inc a			;8806
	out (c),a		;8807   ; R#27
	djnz linea_sig		;8809   ; B lineas
	ld b,000h		;880b   ; al acabar, sin desplazamiento
	out (c),b		;880d   ; R#26 = 0...
	ld a,09ah		;880f
	out (c),a		;8811
	out (c),b		;8813   ; ...R#27 = 0
	inc a			;8815
	out (c),a		;8816
	ld sp,(0c01dh)		;8818   ; la pila de verdad
	ret			;881c   ; vuelve
lee_s1:		; A = S#1: calla la interrupcion de linea (deja R#15 = 1)
	ld c,d			;881d   ; el puerto de registros
	ld a,001h		;881e   ; R#15 = 1
	out (c),a		;8820
	ld a,08fh		;8822   ; R#15
	out (c),a		;8824
	ld c,e			;8826   ; el puerto de estado
	in a,(c)		;8827   ; S#1
	ret			;8829
r15_2:		; R#15 = 2 (C = puerto de registros)
	ld c,d			;882a   ; el puerto de registros
	ld a,002h		;882b
	out (c),a		;882d   ; R#15...
	ld a,08fh		;882f
	out (c),a		;8831   ; ...= 2
	ret			;8833
r15_0:		; R#15 = 0 (C = puerto de registros)
	xor a			;8834   ; R#15 = 0
	out (c),a		;8835
	ld a,08fh		;8837
	out (c),a		;8839
	ret			;883b
estado:		; cuenta el cuadro y hace el estado del cargador (0xC000) de la tabla 0x884E; en los estados 0-2 mira luego el mando
	ld hl,0c003h		;883c   ; 0xC003: cuadros
L_883F:
	inc (hl)			;883f   ; + 1
	ld a,(0c000h)		;8840   ; estados 0, 1 y 2...
	cp 003h		;8843
	jr nc,por_estado		;8845
	ld hl,088adh		;8847   ; ...al volver, el mando
	push hl			;884a
por_estado:		; despacha 0xC000
	call despacha		;884b   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_estados: 0 = la primera pantalla, 1 = el titulo, 2 = vuelta al
;   0, 3 = prepara, 4 = la introduccion y la demostracion
;   0x884e..0x8858  (10 bytes)
DATA_tabla_estados:
	defb 058h,088h,06ch,088h,085h,088h,087h,088h,091h,088h	; 884e  X.l.......

; ======================================================================
; CODIGO 0x8858..0x8982  (298 bytes)
; ======================================================================


estado_pre:		; la primera pantalla (sectores 2-3 en 0x4000) hasta que pone 0xC010 a 0; entonces 0xC05A = 0x90 y al titulo
	call paso_pre		;8858   ; su paso
	ld a,(0c010h)		;885b   ; aun corriendo
	and a			;885e
	ret nz			;885f   ; aun no
	ld a,001h		;8860
	ld (0c010h),a		;8862   ; se marca otra vez...
	ld a,090h		;8865   ; la cuenta del titulo: 0x90 x 16 cuadros
	ld (0c05ah),a		;8867
	jr estado_sig		;886a   ; ...y al estado siguiente
estado_titulo:		; el titulo; en este disco (sin mando) cada 16 cuadros baja 0xC05A y a 0 pasa al estado 3
	call paso_titulo		;886c   ; su paso
	ld a,(0c059h)		;886f   ; con mando, no cuenta
	and a			;8872
	ret z			;8873   ; sin mando, no hay cuenta
	ld a,(0c003h)		;8874   ; una vez cada 16 cuadros
	and 00fh		;8877
	ret nz			;8879
	ld hl,0c05ah		;887a   ; 0x90 al empezar
	dec (hl)			;887d
	ret nz			;887e   ; aun no
	ld a,003h		;887f   ; a la introduccion
	ld (0c000h),a		;8881   ; al estado 3
	ret			;8884
estado_2:		; vuelve al estado 0
	jr al_estado_0		;8885   ; al estado 0
estado_prepara:		; para la musica, borra las pantallas y pasa al estado 4
	ld a,001h		;8887   ; orden 1 a la musica
	call 09003h		;8889   ; -> son1 entrada_pide
	call limpia		;888c   ; SCREEN 5, borra las dos paginas
	jr estado_sig		;888f   ; estado siguiente
estado_intro:		; la introduccion y la demostracion; cuando 0xC010 queda a 0, otra vez el estado 0
	call paso_intro		;8891   ; su paso
	ld a,(0c010h)		;8894   ; sigue en marcha?
	and a			;8897
	ret nz			;8898   ; si
al_estado_0:		; 0xC000 = 0xC001 = 0
	xor a			;8899   ; estado y paso a 0
	ld (0c000h),a		;889a
	ld (0c001h),a		;889d
	ret			;88a0
estado_sig:		; 0xC000 + 1, paso y subpaso a 0
	ld hl,0c000h		;88a1   ; estado + 1
	inc (hl)			;88a4
	xor a			;88a5   ; paso 0
	ld (0c001h),a		;88a6
	ld (0c00fh),a		;88a9   ; subpaso 0
	ret			;88ac
L_88AD:
	ld a,(0c059h)		;88ad
tras_estado2:		; el mando (solo si 0xC059 = 0): una pulsacion nueva en el titulo con el disparo y 0xC00F = 2 pasa al estado 3; en otro estado, al titulo
	and a			;88b0   ; este disco no lo mira
	ret nz			;88b1
	call lee_mando		;88b2   ; lee el mando
	ld hl,0c00ch		;88b5   ; 0xC00C actual, 0xC00B recien pulsado
	call flancos		;88b8
	or a			;88bb   ; nada nuevo
	ret z			;88bc
	ld hl,0c004h		;88bd   ; algo pulsado: 0xC004 = 0
	ld (hl),000h		;88c0
	ld hl,0c000h		;88c2
	ld b,(hl)			;88c5   ; en el titulo?
	djnz al_titulo		;88c6   ; no es el titulo
	and 030h		;88c8   ; un disparo...
	jr z,titulo_otra		;88ca
	ld a,(0c00fh)		;88cc   ; ...con el titulo en su pantalla 2...
	cp 002h		;88cf   ; la pantalla PUSH SPACE?
	jr z,titulo_sale		;88d1   ; si: a la introduccion
titulo_otra:		; otra tecla: el titulo vuelve a su paso 1
	ld a,001h		;88d3   ; paso 1 del titulo
	ld (0c00fh),a		;88d5
	ret			;88d8
titulo_sale:		; al estado 3 con 0xC002 = 0x40
	ld a,040h		;88d9   ; 0xC002 = 0x40
	ld (0c002h),a		;88db
	ld (hl),003h		;88de   ; estado 3...
	inc hl			;88e0
	ld (hl),b			;88e1   ; ...paso 0
	ret			;88e2
al_titulo:		; al estado 1 desde el principio
	ld a,001h		;88e3   ; estado 1
	ld (0c000h),a		;88e5
	xor a			;88e8
	ld (0c001h),a		;88e9   ; paso 0
	ld (0c00fh),a		;88ec   ; subpaso 0
	ret			;88ef
bdos:		; llama a la BDOS (0xF37D) con 0xC01F = 1: mientras, la interrupcion solo atiende al disco
	push af			;88f0   ; A intacto
	ld a,001h		;88f1   ; leyendo
	ld (0c01fh),a		;88f3
	pop af			;88f6
	call 0f37dh		;88f7   ; la BDOS
	push af			;88fa
	xor a			;88fb   ; ya no
	ld (0c01fh),a		;88fc   ; 0xC01F = 0
	pop af			;88ff
	ret			;8900
lee_d000:		; lee H sectores desde el DE en 0xD000 (L = unidad)
	push de			;8901
	push hl			;8902
	ld de,0d000h		;8903   ; alli
	ld c,01ah		;8906   ; BDOS 0x1A
	call bdos		;8908   ; bdos
	pop hl			;890b
	pop de			;890c
	ld c,02fh		;890d   ; BDOS 0x2F: leer
	call bdos		;890f   ; bdos
	ret			;8912
lee_4000:		; lee H sectores desde el DE en 0x4000
	push de			;8913
	push hl			;8914
	ld de,04000h		;8915   ; alli
	ld c,01ah		;8918   ; BDOS 0x1A
	call bdos		;891a   ; bdos
	pop hl			;891d
	pop de			;891e
	ld c,02fh		;891f   ; BDOS 0x2F: leer
	call bdos		;8921   ; bdos
	ret			;8924
lee_musica:		; sin ESC, lee la musica FM: 16 sectores desde el 912 en 0x9000
	ld a,(0c05bh)		;8925   ; ESC al arrancar?
	and a			;8928
	jr z,sin_musica		;8929
	ld de,09000h		;892b   ; alli
	ld c,01ah		;892e
	call bdos		;8930   ; bdos
	ld hl,01000h		;8933   ; 16 sectores, unidad 0
	ld de,00390h		;8936   ; desde el 912
	ld c,02fh		;8939
	call bdos		;893b   ; bdos
	ret			;893e
sin_musica:		; ESC: no se lee
	ret			;893f
lee_extra:		; sin ESC, el bloque A de la tabla 0x8980 (2 = sector 928, 3 = 935, 5 = 942; los demas, nada): 6 sectores en 0xB000; luego su primer sector otra vez en 0xD000 y la mitad de este en 0xBC00
	ex af,af'			;8940
	ld a,(0c05bh)		;8941   ; ESC al arrancar?
	and a			;8944
	jr z,extra_sin		;8945   ; ESC: nada
	ex af,af'			;8947
	ld hl,ret_8980		;8948   ; el sector del bloque A
	call palabra_tabla		;894b   ; HL = su sector
	ld a,l			;894e   ; 0: nada que leer
	or h			;894f
	ret z			;8950
	push hl			;8951
	ld de,0b000h		;8952   ; 6 sectores...
	ld c,01ah		;8955   ; BDOS 0x1A
	call bdos		;8957   ; bdos
	pop de			;895a
	push de			;895b
	ld hl,00600h		;895c   ; ...en 0xB000
	ld c,02fh		;895f   ; BDOS 0x2F
	call bdos		;8961   ; bdos
	ld de,0d000h		;8964   ; 1 sector desde el mismo...
	ld c,01ah		;8967   ; BDOS 0x1A
	call bdos		;8969   ; bdos
	ld hl,00100h		;896c   ; 1 sector
	ld c,02fh		;896f
	pop de			;8971
	call bdos		;8972   ; bdos
	ld hl,0d000h		;8975   ; ...y sus primeros 256 bytes...
	ld de,0bc00h		;8978   ; ...detras de lo leido
	ld bc,00100h		;897b   ; 256 bytes
	ldir		;897e
ret_8980:		; ret: la tabla de lee_extra empieza aqui (sus dos primeros bytes son estos ret)
	ret			;8980
extra_sin:		; ESC: no se lee
	ret			;8981

; ----------------------------------------------------------------------
; DATOS sectores_extra: la tabla de lee_extra, una palabra por bloque desde el
;   1: 0, 928, 935, 0, 942 y ceros
;   0x8982..0x8996  (20 bytes)
DATA_sectores_extra:
	defb 000h,000h,0a0h,003h,0a7h,003h,000h,000h,0aeh,003h,000h,000h,000h,000h,000h,000h	; 8982  ................
	defb 000h,000h,000h,000h	; 8992

; ======================================================================
; CODIGO 0x8996..0x8ac0  (298 bytes)
; ======================================================================


lee_d000_2:		; lee 2 sectores desde el DE en 0xD000
	push de			;8996
	ld de,0d000h		;8997   ; alli
	ld c,01ah		;899a   ; BDOS 0x1A
	call bdos		;899c   ; bdos
	pop de			;899f
	ld hl,00200h		;89a0   ; 2 sectores
	ld c,02fh		;89a3   ; BDOS 0x2F
	call bdos		;89a5   ; bdos
	ret			;89a8
lee_4000_hl:		; lee H sectores desde el DE en 0x4000 (lo mismo que lee_4000)
	push de			;89a9
	push hl			;89aa
	ld de,04000h		;89ab   ; alli
	ld c,01ah		;89ae   ; BDOS 0x1A
	call bdos		;89b0   ; bdos
	pop hl			;89b3
	pop de			;89b4
	ld c,02fh		;89b5   ; BDOS 0x2F: leer
	call bdos		;89b7   ; bdos
	ret			;89ba
lee_pre:		; los sectores 2-3 en 0x4000: la primera pantalla
	ld de,04000h		;89bb   ; alli
lee_pre2:		; en DE
	ld c,01ah		;89be   ; BDOS 0x1A
	call bdos		;89c0   ; bdos
	ld hl,00200h		;89c3   ; 2 sectores...
	ld c,02fh		;89c6   ; BDOS 0x2F
	ld de,00002h		;89c8   ; ...desde el 2
	call bdos		;89cb   ; bdos
	ret			;89ce
lee_titulo:		; el titulo: 3 sectores desde el 1424 en 0x0200 (llama a la BDOS sin bdos)
	ld de,00200h		;89cf   ; alli
	ld c,01ah		;89d2   ; BDOS 0x1A
	call bdos		;89d4   ; bdos
	ld hl,00300h		;89d7   ; 3 sectores
	ld c,02fh		;89da   ; BDOS 0x2F
	ld de,00590h		;89dc   ; desde el 1424
	call 0f37dh		;89df   ; la BDOS directa: 0xC01F sigue a 0
	ret			;89e2
lee_intro:		; la introduccion: 32 sectores desde el 16 en 0x0200
	ld de,00200h		;89e3   ; alli
	ld c,01ah		;89e6   ; BDOS 0x1A
	call bdos		;89e8   ; bdos
	ld hl,02000h		;89eb   ; 32 sectores
	ld de,00010h		;89ee   ; desde el 16
	ld c,02fh		;89f1   ; BDOS 0x2F
	call bdos		;89f3   ; bdos
	ret			;89f6
lee_demo:		; la demostracion: 31 sectores desde el 1040 en 0x0200 y 32 desde el 1071 en 0x4000
	ld de,00200h		;89f7   ; alli
	ld c,01ah		;89fa   ; BDOS 0x1A
	call bdos		;89fc   ; bdos
	ld hl,01f00h		;89ff   ; 31 sectores
	ld de,00410h		;8a02   ; desde el 1040
	ld c,02fh		;8a05   ; BDOS 0x2F
	call bdos		;8a07   ; bdos
	ld de,04000h		;8a0a   ; y en 0x4000...
	ld c,01ah		;8a0d   ; BDOS 0x1A
	call bdos		;8a0f   ; bdos
	ld hl,02000h		;8a12   ; ...32 sectores...
	ld de,0042fh		;8a15   ; ...desde el 1071
	ld c,02fh		;8a18   ; BDOS 0x2F
	call bdos		;8a1a   ; bdos
	ret			;8a1d
lee_32:		; 32 sectores desde el DE en 0x4000
	push de			;8a1e
	ld de,04000h		;8a1f   ; alli
	ld c,01ah		;8a22   ; BDOS 0x1A
	call bdos		;8a24   ; bdos
	pop de			;8a27
	ld hl,02000h		;8a28   ; 32 sectores
	ld c,02fh		;8a2b   ; BDOS 0x2F
	call bdos		;8a2d   ; bdos
	ret			;8a30
lee_cc00:		; 2 sectores desde el DE en 0xCC00
	push de			;8a31
	ld de,0cc00h		;8a32   ; alli
	ld c,01ah		;8a35   ; BDOS 0x1A
	call bdos		;8a37   ; bdos
	pop de			;8a3a
	ld hl,00200h		;8a3b   ; 2 sectores
	ld c,02fh		;8a3e   ; BDOS 0x2F
	call bdos		;8a40   ; bdos
	ret			;8a43
mando_cuadro:		; el mando de cada cuadro; en este disco se vuelve en el ret nz (cada_cuadro llega con NZ) y lo de detras no se ejecuta: el ld b,0xCD se come el call 0x8A66
	ld a,(0c059h)		;8a44   ; 0xC059 se lee pero no se compara
sale_mando:		; NZ: vuelve (medido en f1run: nunca pasa de aqui)
	ret nz			;8a47
	nop			;8a48   ; nop / ld b,0xCD / ld h,(hl) / adc a,d: los bytes del call 0x8A66 desplazados
	ld b,0cdh		;8a49
	ld h,(hl)			;8a4b
	adc a,d			;8a4c
	call flancos_mando		;8a4d   ; 0xC008: el mando
	call teclas_funcion		;8a50   ; las teclas de funcion
	ld hl,0c00ah		;8a53   ; en 0xC00A
	jr flancos		;8a56
flancos_mando:		; guarda A en 0xC008 y lo recien pulsado en 0xC007
	ld hl,0c008h		;8a58
flancos:		; (HL) = A; (HL-1) = los bits que estan ahora y antes no
	ld c,(hl)			;8a5b   ; lo de antes
	ld (hl),a			;8a5c   ; lo nuevo
	xor c			;8a5d   ; lo que cambia...
	and (hl)			;8a5e   ; ...y esta pulsado
	dec hl			;8a5f
	ld (hl),a			;8a60   ; lo recien pulsado
	ret			;8a61
lee_mando:		; el mando
	call mando		;8a62
	ret			;8a65
mando:		; A = joystick 1 + teclado: bit 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 disparo 1 (o espacio), 5 disparo 2 (o M o N)
	ld e,08fh		;8a66   ; PSG R#15 = 0x8F: el puerto 1
	ld a,00fh		;8a68
	call escribe_psg		;8a6a   ; escribe_psg
	ld a,00eh		;8a6d   ; PSG R#14: el joystick
	di			;8a6f
	call lee_psg		;8a70   ; lee_psg
	ei			;8a73
	cpl			;8a74   ; a 1 lo pulsado
	and 03fh		;8a75   ; 6 bits del joystick
	push af			;8a77
	ld a,004h		;8a78   ; fila 4
	call lee_teclado		;8a7a   ; lee_teclado
	cpl			;8a7d   ; M o N...
	and 00ch		;8a7e
	jr z,L_8A84		;8a80   ; ninguna
	ld a,020h		;8a82   ; ...= disparo 2
L_8A84:
	ld e,a			;8a84
	ld a,008h		;8a85   ; fila 8: espacio y cursores
	call lee_teclado		;8a87   ; lee_teclado
	cpl			;8a8a   ; a 1 lo pulsado
	rrca			;8a8b   ; la izquierda al bit 2
	rrca			;8a8c
	ld b,a			;8a8d
	and 004h		;8a8e   ; izquierda
	or e			;8a90
	ld c,a			;8a91
	ld a,b			;8a92   ; la derecha al bit 3 y el espacio al 4
	rrca			;8a93
	rrca			;8a94
	ld b,a			;8a95
	and 018h		;8a96   ; derecha y espacio
	or c			;8a98
	ld c,a			;8a99
	ld a,b			;8a9a   ; arriba y abajo a los bits 0 y 1
	rrca			;8a9b
	and 003h		;8a9c   ; arriba y abajo
	or c			;8a9e
	pop bc			;8a9f   ; y el joystick
	or b			;8aa0
	ret			;8aa1
teclas_funcion:		; A = F1-F5 en los bits 0-4
	ld a,006h		;8aa2   ; fila 6: F1, F2, F3
	call lee_teclado		;8aa4   ; lee_teclado
	cpl			;8aa7   ; a 1 lo pulsado
	and 0e0h		;8aa8
	ld e,a			;8aaa
	ld a,007h		;8aab   ; fila 7: F4, F5
	call lee_teclado		;8aad   ; lee_teclado
	cpl			;8ab0   ; a 1 lo pulsado
	and 003h		;8ab1
	or e			;8ab3
	rlca			;8ab4   ; los 5 abajo
	rlca			;8ab5
	rlca			;8ab6
	and 01fh		;8ab7
	ret			;8ab9
paso_intro:		; el paso 0xC001 del estado 4, de la tabla 0x8AC0
	ld a,(0c001h)		;8aba
	call despacha		;8abd   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_intro: 0 = lee la introduccion, 1 = la corre, 2 = lee la
;   demostracion, 3 = la corre, 4 = paso 0
;   0x8ac0..0x8aca  (10 bytes)
DATA_tabla_intro:
	defb 0cah,08ah,0edh,08ah,001h,08bh,018h,08bh,027h,08bh	; 8ac0  ........'.

; ======================================================================
; CODIGO 0x8aca..0x8af7  (45 bytes)
; ======================================================================


intro_lee:		; lee la introduccion y el bloque extra 3 y pasa a correrla
	call lee_intro		;8aca   ; lee la introduccion
	ld a,003h		;8acd   ; el bloque 3 (sector 935)
	call lee_extra		;8acf
	xor a			;8ad2   ; su paso 0
	ld (0c00fh),a		;8ad3
	inc a			;8ad6   ; 0xC010 = 0xC018 = 1: en marcha
	ld (0c010h),a		;8ad7
	ld (0c018h),a		;8ada
paso_sig:		; 0xC001 + 1
	ld hl,0c001h		;8add   ; paso + 1
	inc (hl)			;8ae0
	ret			;8ae1
a_demo:		; paso 2: a leer la demostracion
	ld a,001h		;8ae2   ; en marcha
	ld (0c010h),a		;8ae4
	ld a,002h		;8ae7   ; paso 2
	ld (0c001h),a		;8ae9
	ret			;8aec
intro_corre:		; la introduccion cada cuadro, hasta que pone 0xC018 a 0
	call 00200h		;8aed   ; -> intro1 L_0200 | la introduccion
	ld a,(0c018h)		;8af0   ; aun no ha acabado
	and a			;8af3
	ret nz			;8af4
	jr paso_sig		;8af5   ; al paso siguiente

; ----------------------------------------------------------------------
; DATOS resto_esc: codigo que nadie llama: mira ESC (fila 7, bit 2) y da
;   acarreo si esta pulsado
;   0x8af7..0x8b01  (10 bytes)
DATA_resto_esc:
	defb 03eh,007h,0cdh,042h,080h,0e6h,004h,0c0h,037h,0c9h	; 8af7  >..B....7.

; ======================================================================
; CODIGO 0x8b01..0x8b22  (33 bytes)
; ======================================================================


demo_lee:		; para la musica, lee la demostracion y el bloque extra 5 y pasa a correrla
	ld a,001h		;8b01   ; orden 1 a la musica
	call 09003h		;8b03   ; -> son1 entrada_pide
	call lee_demo		;8b06   ; lee la demostracion
	ld a,005h		;8b09   ; el bloque 5 (sector 942)
	call lee_extra		;8b0b
	xor a			;8b0e   ; su paso 0
	ld (0c00fh),a		;8b0f
	inc a			;8b12   ; en marcha
	ld (0c018h),a		;8b13   ; 0xC018 = 1
	jr $-57		;8b16   ; al paso siguiente
demo_corre:		; la demostracion cada cuadro; al acabar (0xC018 = 0), otra vez a leerla
	call 00200h		;8b18   ; -> demo1a L_0200 | la demostracion
	ld a,(0c018h)		;8b1b   ; ha acabado?
	and a			;8b1e
	ret nz			;8b1f   ; aun no
	jr $-62		;8b20   ; se vuelve a leer y empieza de nuevo

; ----------------------------------------------------------------------
; DATOS resto_paso0: codigo que nadie llama: xor a / ld (0xC001),a / ret
;   0x8b22..0x8b27  (5 bytes)
DATA_resto_paso0:
	defb 0afh,032h,001h,0c0h,0c9h	; 8b22

; ======================================================================
; CODIGO 0x8b27..0x8b32  (11 bytes)
; ======================================================================


paso_0:		; 0xC001 = 0
	xor a			;8b27   ; paso 0
	ld (0c001h),a		;8b28
	ret			;8b2b
paso_pre:		; el paso 0xC001 del estado 0, de la tabla 0x8B32
	ld a,(0c001h)		;8b2c
	call despacha		;8b2f   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pre: 0 = lee la primera pantalla, 1 = la corre
;   0x8b32..0x8b36  (4 bytes)
DATA_tabla_pre:
	defb 036h,08bh,043h,08bh	; 8b32

; ======================================================================
; CODIGO 0x8b36..0x8bc3  (141 bytes)
; ======================================================================


pre_lee:		; lee la primera pantalla (sectores 2-3 en 0x4000) y pasa a correrla
	call lee_pre		;8b36   ; lee los sectores 2-3
	ld a,001h		;8b39   ; en marcha
	ld (0c010h),a		;8b3b
	ld hl,0c001h		;8b3e   ; paso siguiente
	inc (hl)			;8b41
	ret			;8b42
pre_corre:		; la primera pantalla cada cuadro
	jp 04000h		;8b43   ; -> pre1 pre | la pantalla, cada cuadro
limpia:		; borra_pantallas
	call borra_pantallas		;8b46
	ret			;8b49
modo_intro:		; interrupcion de linea en la 86 (0x56), pagina 1 visible, R#25 = 7; gestor = cuadro_intro
	di			;8b4a   ; sin interrupciones mientras
	ld a,(0c02fh)		;8b4b   ; el puerto de registros
	ld c,a			;8b4e
	inc c			;8b4f
	ld a,(0f3dfh)		;8b50   ; R#0 con IE1
	set 4,a		;8b53
	out (c),a		;8b55   ; R#0...
	ld (0f3dfh),a		;8b57   ; ...y su copia
	ld a,080h		;8b5a
	out (c),a		;8b5c
	ld a,03fh		;8b5e   ; R#2 = 0x3F: la pagina 1
	out (c),a		;8b60
	ld a,082h		;8b62
	out (c),a		;8b64
	ld a,007h		;8b66   ; R#25 = 7
	out (c),a		;8b68
	ld a,099h		;8b6a
	out (c),a		;8b6c
	ld a,056h		;8b6e   ; R#19 = 0x56: la linea de la interrupcion
	out (c),a		;8b70
	ld a,093h		;8b72
	out (c),a		;8b74
	ld hl,cuadro_intro		;8b76   ; el gestor
	ld (0c016h),hl		;8b79
	ei			;8b7c   ; con interrupciones
	ret			;8b7d
cuadro_intro:		; gestor de modo_intro: en el cuadro, desplazamiento horizontal de 0xC022; en la linea 86, a 0
	call lee_s0		;8b7e   ; S#0
intro_cuadro:		; la interrupcion de cuadro
	and a			;8b81   ; de linea?
	jp p,intro_linea		;8b82
	ld a,(0c02fh)		;8b85   ; el puerto de registros
	ld c,a			;8b88
	inc c			;8b89
	ld hl,(0c022h)		;8b8a   ; el desplazamiento, en dos bytes
	ld a,h			;8b8d   ; R#26 = -(x / 1024) and 0x3F...
	rra			;8b8e
	rra			;8b8f
	and 03fh		;8b90
	neg		;8b92
	add hl,hl			;8b94   ; ...R#27 = (x x 2 / 256) and 7
	ld l,a			;8b95
	ld a,h			;8b96
	and 007h		;8b97
	ld h,a			;8b99
	out (c),l		;8b9a   ; R#26
	ld a,09ah		;8b9c
	out (c),a		;8b9e
	nop			;8ba0
	out (c),h		;8ba1   ; R#27
	inc a			;8ba3
	out (c),a		;8ba4
	ld de,(0c02eh)		;8ba6   ; los puertos del VDP
	inc d			;8baa
	inc e			;8bab
	call lee_s1		;8bac   ; calla S#1
	ei			;8baf
	jp cada_cuadro		;8bb0   ; y cada_cuadro
intro_linea:		; la interrupcion de linea: calla S#1 y quita el desplazamiento horizontal
	ld de,(0c02eh)		;8bb3   ; los puertos del VDP
	inc d			;8bb7
	inc e			;8bb8
	call lee_s1		;8bb9   ; S#1
	call scroll_a_0		;8bbc   ; sin desplazamiento
	call r15_0		;8bbf   ; R#15 = 0
	ret			;8bc2

; ----------------------------------------------------------------------
; DATOS resto_lee_vram: codigo que nadie llama: lee BC bytes de la VRAM HL en
;   DE (inir)
;   0x8bc3..0x8bd6  (19 bytes)
DATA_resto_lee_vram:
	defb 0cdh,04eh,08ch,0cdh,0d6h,08bh,008h,03ah,02eh,0c0h,04fh,008h,0edh,0b2h,03dh,020h	; 8bc3  .N.....:..O...=
	defb 0fbh,0ebh,0c9h	; 8bd3

; ======================================================================
; CODIGO 0x8bd6..0x8c0a  (52 bytes)
; ======================================================================


cuenta_otir:		; de BC saca las vueltas de otir: A = bloques de 256 (+1 si sobra), B = lo que sobra (0 = 256)
	ex de,hl			;8bd6   ; HL = origen, DE = VRAM (al reves que al entrar)
	ld a,c			;8bd7   ; lo que sobra de 256...
	or a			;8bd8
	ld a,b			;8bd9   ; A = bloques de 256
	ld b,c			;8bda   ; B = lo que sobra
	ret z			;8bdb   ; nada sobra
	inc a			;8bdc   ; una vuelta mas
	ret			;8bdd
ldirvm:		; copia BC bytes de HL a la VRAM DE
	ex de,hl			;8bde   ; HL = VRAM
	call dir_vram		;8bdf   ; la direccion de VRAM
	call cuenta_otir		;8be2   ; A vueltas de B bytes
	ex af,af'			;8be5
	ld a,(0c02fh)		;8be6   ; el puerto de datos
	ld c,a			;8be9
	ex af,af'			;8bea
bucle_otir:		; una vuelta
	otir		;8beb   ; B bytes
	dec a			;8bed   ; las vueltas
	jr nz,bucle_otir		;8bee
	ret			;8bf0
rellena_vram:		; BC bytes de la VRAM desde HL con el byte A
	push de			;8bf1   ; DE y el byte
	push af			;8bf2
	call dir_vram		;8bf3   ; la direccion de VRAM
	ld d,c			;8bf6   ; D = bytes de la ultima vuelta
	ld a,c			;8bf7   ; sobra algo?
	or a			;8bf8
	jr z,rellena2		;8bf9
	inc b			;8bfb   ; una vuelta mas
rellena2:		; el puerto de datos
	ld a,(0c02fh)		;8bfc
	ld c,a			;8bff
	pop af			;8c00   ; el byte
bucle_rellena:		; un byte
	out (c),a		;8c01   ; un byte
	dec d			;8c03   ; los de la vuelta
	jr nz,bucle_rellena		;8c04
	djnz bucle_rellena		;8c06   ; las vueltas
	pop de			;8c08
	ret			;8c09

; ----------------------------------------------------------------------
; DATOS resto_lee1: codigo que nadie llama: lee un byte de la VRAM HL
;   0x8c0a..0x8c16  (12 bytes)
DATA_resto_lee1:
	defb 0c5h,0cdh,04eh,08ch,03ah,02eh,0c0h,04fh,0edh,078h,0c1h,0c9h	; 8c0a  ..N.:..O.x..

; ======================================================================
; CODIGO 0x8c16..0x8c24  (14 bytes)
; ======================================================================


escribe_vram:		; un byte A en la VRAM HL
	push bc			;8c16
	push af			;8c17   ; el byte
	call dir_vram		;8c18   ; la direccion
	ld a,(0c02fh)		;8c1b   ; el puerto de datos
	ld c,a			;8c1e
	pop af			;8c1f
	out (c),a		;8c20   ; a la VRAM
	pop bc			;8c22
	ret			;8c23

; ----------------------------------------------------------------------
; DATOS resto: ld (0xFAF6),a: tres bytes que nadie ejecuta
;   0x8c24..0x8c27  (3 bytes)
DATA_resto:
	defb 032h,0f6h,0fah	; 8c24

; ======================================================================
; CODIGO 0x8c27..0x8c4e  (39 bytes)
; ======================================================================


dir_vram:		; la direccion de escritura de la VRAM = HL (bit 16 = bit 1 de 0xFAF6)
	push bc			;8c27
	ld a,(0c02fh)		;8c28   ; el puerto de registros
	inc a			;8c2b
	ld c,a			;8c2c
	ld a,h			;8c2d   ; A14-A15 de H
	rlca			;8c2e
	rlca			;8c2f
	and 003h		;8c30
	ld b,a			;8c32
	ld a,(0faf6h)		;8c33   ; A16 de 0xFAF6
	add a,a			;8c36
	and 004h		;8c37
	or b			;8c39
	di			;8c3a   ; R#14
	out (c),a		;8c3b
	ld a,08eh		;8c3d   ; R#14...
	out (c),a		;8c3f
	ld a,l			;8c41   ; A0-A7
	out (c),a		;8c42   ; ...y la direccion
	ld a,h			;8c44   ; A8-A13, con el bit de escribir
	and 03fh		;8c45
	or 040h		;8c47
	out (c),a		;8c49
	pop bc			;8c4b
	ei			;8c4c   ; con interrupciones
	ret			;8c4d

; ----------------------------------------------------------------------
; DATOS resto_dir_leer: codigo que nadie llama: la direccion de lectura de la
;   VRAM = HL (lo usan los restos de 0x8BC3 y 0x8C0A)
;   0x8c4e..0x8c6b  (29 bytes)
DATA_resto_dir_leer:
	defb 0c5h,03ah,02fh,0c0h,03ch,04fh,07ch,007h,007h,0e6h,003h,0f3h,0edh,079h,03eh,08eh	; 8c4e  .:/.<O|......y>.
	defb 0edh,079h,07dh,0edh,079h,07ch,0e6h,03fh,0edh,079h,0c1h,0fbh,0c9h	; 8c5e  .y}.y|.?.y...

; ======================================================================
; CODIGO 0x8c6b..0x8cc3  (88 bytes)
; ======================================================================


escribe_reg:		; registro C del VDP = B; si es de R#0 a R#7, tambien en la copia de la BIOS (0xF3DF + C)
	ld a,c			;8c6b   ; el registro, para luego
	ex af,af'			;8c6c
	ld a,(0c02fh)		;8c6d   ; el puerto de registros
	inc a			;8c70
	ld c,a			;8c71
	ld a,b			;8c72   ; el valor
	di			;8c73   ; sin interrupciones
	out (c),a		;8c74
	ex af,af'			;8c76
	or 080h		;8c77   ; el registro
	out (c),a		;8c79   ; R#C
	ei			;8c7b   ; con interrupciones
	and 07fh		;8c7c   ; el numero del registro
	cp 008h		;8c7e   ; de R#0 a R#7...
	ret nc			;8c80   ; de R#8 en adelante, sin copia
	push hl			;8c81
	ld hl,0f3dfh		;8c82   ; ...la copia
	add a,l			;8c85
	ld l,a			;8c86
	ld (hl),b			;8c87   ; en 0xF3DF + C
	pop hl			;8c88
	ret			;8c89
rle_dir:		; lee la direccion de VRAM de los dos primeros bytes de DE y sigue en rle_vram (sin dar la vuelta a los bytes)
	ld c,000h		;8c8a   ; sin espejo
	ex de,hl			;8c8c   ; los dos bytes...
	ld e,(hl)			;8c8d
	inc hl			;8c8e
	ld d,(hl)			;8c8f
	inc hl			;8c90
	ex de,hl			;8c91   ; ...en HL
rle_vram:		; descomprime DE en la VRAM HL: 0 = fin; 1-0x7F = repite el byte siguiente; 0x81-0xFF = copia (n - 0x80) bytes; 0x80 = otra direccion
	call dir_vram		;8c92   ; la direccion de VRAM
	exx			;8c95
	ld a,(0c02fh)		;8c96   ; el puerto de datos
	ld c,a			;8c99
	exx			;8c9a
rle_sig:		; el siguiente codigo
	ld a,(de)			;8c9b
	and a			;8c9c   ; 0: fin
	ret z			;8c9d
	inc de			;8c9e   ; al siguiente
	ld b,a			;8c9f
	and 07fh		;8ca0   ; sin el bit 7...
	cp b			;8ca2
	jr z,rle_repite		;8ca3   ; ...es una repeticion
	and a			;8ca5   ; 0x80: otra direccion
	jr z,rle_dir		;8ca6
	ld b,a			;8ca8   ; B = n
rle_copia:		; bytes tal cual
	call rle_byte		;8ca9   ; un byte
	exx			;8cac
	out (c),a		;8cad   ; a la VRAM
	exx			;8caf
	djnz rle_copia		;8cb0   ; los n
	jr rle_sig		;8cb2
rle_repite:		; el mismo byte n veces
	call rle_byte		;8cb4   ; el byte que se repite
rle_bucle:		; uno
	exx			;8cb7
	out (c),a		;8cb8   ; a la VRAM
	exx			;8cba
	djnz rle_bucle		;8cbb   ; n veces
	jr rle_sig		;8cbd
rle_vram0:		; rle_vram sin dar la vuelta a los bytes
	ld c,000h		;8cbf
	jr rle_vram		;8cc1

; ----------------------------------------------------------------------
; DATOS resto_rle: codigo que nadie llama: entradas de rle_vram con la vuelta
;   a los bytes (C = 1) y un bucle que escribe 16 lineas
;   0x8cc3..0x8cf3  (48 bytes)
DATA_resto_rle:
	defb 00eh,001h,018h,0c5h,00eh,001h,018h,0c7h,0cdh,0d7h,08ch,03eh,020h,0cdh,079h,080h	; 8cc3  ...........> .y.
	defb 00dh,020h,0f5h,0c9h,0d5h,006h,010h,0cdh,00ah,08ch,0cdh,0f8h,08ch,0ebh,0cdh,016h	; 8cd3  . ..............
	defb 08ch,0ebh,01ch,023h,010h,0f1h,07bh,0d6h,020h,05fh,0cbh,063h,028h,0e7h,0d1h,0c9h	; 8ce3  ...#..{. _.c(...

; ======================================================================
; CODIGO 0x8cf3..0x8e54  (353 bytes)
; ======================================================================


rle_byte:		; A = siguiente byte de DE; con el bit 0 de C, con los bits al reves (el dibujo de espejo)
	ld a,(de)			;8cf3
	inc de			;8cf4
	bit 0,c		;8cf5   ; espejo?
	ret z			;8cf7   ; no
	push bc			;8cf8
	ld c,a			;8cf9   ; el byte en C
	ld b,008h		;8cfa   ; 8 bits
bucle_espejo:		; un bit
	rr c		;8cfc   ; el bit 0 de C...
	rla			;8cfe   ; ...entra por la derecha de A
	djnz bucle_espejo		;8cff   ; los 8
	pop bc			;8d01
	ret			;8d02
rle_caja_dir:		; lee la direccion de VRAM de DE y sigue en rle_caja
	ex de,hl			;8d03   ; los dos bytes...
	ld e,(hl)			;8d04
	inc hl			;8d05
	ld d,(hl)			;8d06
	inc hl			;8d07
	ex de,hl			;8d08   ; ...en HL
rle_caja:		; como rle_vram pero en un rectangulo de A bytes de ancho: tras cada fila, la VRAM salta a la fila siguiente (128 bytes)
	ex af,af'			;8d09
	call dir_vram		;8d0a   ; la direccion de VRAM
	exx			;8d0d
	ld a,(0c02fh)		;8d0e   ; el puerto de datos
	ld c,a			;8d11
	exx			;8d12
	ex af,af'			;8d13   ; C = ancho (A)
	ld c,a			;8d14
	ex af,af'			;8d15
caja_sig:		; el siguiente codigo
	ld a,(de)			;8d16
	and a			;8d17   ; 0: fin
	ret z			;8d18
	inc de			;8d19   ; al siguiente
	ld b,a			;8d1a
	and 07fh		;8d1b   ; sin el bit 7, repeticion
	cp b			;8d1d
	jr z,caja_repite		;8d1e
	and a			;8d20   ; 0x80: otra direccion
	jr z,caja_dir		;8d21
	ld b,a			;8d23   ; B = n
caja_copia:		; bytes tal cual
	call caja_byte		;8d24   ; un byte
	exx			;8d27
	out (c),a		;8d28   ; a la VRAM
	exx			;8d2a
	call caja_fila		;8d2b   ; cuenta la fila
	djnz caja_copia		;8d2e   ; los n
	jr caja_sig		;8d30
caja_repite:		; el mismo byte n veces
	call caja_byte		;8d32   ; el byte que se repite
caja_bucle:		; uno
	exx			;8d35
	out (c),a		;8d36   ; a la VRAM
	exx			;8d38
	call caja_fila		;8d39   ; cuenta la fila
	djnz caja_bucle		;8d3c   ; n veces
	jr caja_sig		;8d3e
caja_dir:		; otra direccion
	ex af,af'			;8d40   ; el ancho a los de reserva
	jr rle_caja_dir		;8d41
caja_byte:		; A = siguiente byte de DE
	ld a,(de)			;8d43   ; el byte
	inc de			;8d44
	ret			;8d45
caja_fila:		; cuenta los bytes de la fila; al acabarla, HL + 128 y la nueva direccion de VRAM
	dec c			;8d46   ; un byte menos en la fila
	ret nz			;8d47   ; aun en ella
	ld c,a			;8d48
	ld a,080h		;8d49   ; la fila siguiente
	call suma_hl		;8d4b
	call dir_vram		;8d4e   ; la nueva direccion
	ld a,c			;8d51   ; el ancho otra vez en C
	ex af,af'			;8d52
	ld c,a			;8d53
	ex af,af'			;8d54
	ret			;8d55
fuente_15:		; lee la fuente del sector 1 en 0xD000 y la pinta en color 15: 43 caracteres desde (128, 212) de la pagina 1
	ld a,001h		;8d56   ; 0xFAF6 = 1 mientras
	ld (0faf6h),a		;8d58
	ld c,00fh		;8d5b   ; color 15
fuente_c:		; la fuente en el color C
	push bc			;8d5d
	ld hl,00100h		;8d5e   ; 1 sector...
	ld de,00001h		;8d61   ; ...el 1
	call lee_d000		;8d64   ; lee_d000
	pop bc			;8d67
	ld b,02bh		;8d68   ; 43 caracteres...
	ld de,080d4h		;8d6a   ; ...desde (128, 212): los caracteres 0x10 a 0x3A
	ld hl,0d000h		;8d6d   ; desde lo leido
	call pinta_letras		;8d70   ; pinta_letras
	xor a			;8d73   ; 0xFAF6 = 0
	ld (0faf6h),a		;8d74
	ret			;8d77
fuente_11:		; la fuente en color 11
	ld a,001h		;8d78
	ld (0faf6h),a		;8d7a
	ld c,00bh		;8d7d   ; color 11
	jr fuente_c		;8d7f
modo_carrera:		; interrupcion de linea en la 71 (0x47), pagina 0, R#25 = 2, sin desplazamiento vertical; gestor = cuadro_carrera
	di			;8d81   ; sin interrupciones mientras
	ld a,(0c02fh)		;8d82   ; el puerto de registros
	ld c,a			;8d85
	inc c			;8d86
	ld a,(0f3dfh)		;8d87   ; R#0 con IE1
	set 4,a		;8d8a
	out (c),a		;8d8c   ; R#0...
	ld (0f3dfh),a		;8d8e   ; ...y su copia
	ld a,080h		;8d91
	out (c),a		;8d93
	ld a,01fh		;8d95   ; R#2 = 0x1F: la pagina 0
	out (c),a		;8d97
	ld a,082h		;8d99
	out (c),a		;8d9b
	ld a,002h		;8d9d   ; R#25 = 2: tapa los 8 puntos de la izquierda
	out (c),a		;8d9f
	ld a,099h		;8da1
	out (c),a		;8da3
	ld a,047h		;8da5   ; R#19 = 0x47
	out (c),a		;8da7
	ld a,093h		;8da9
	out (c),a		;8dab
	xor a			;8dad   ; R#23 = 0
	out (c),a		;8dae
	ld a,097h		;8db0
	out (c),a		;8db2
	ld hl,cuadro_carrera		;8db4   ; el gestor
	ld (0c016h),hl		;8db7
	ei			;8dba   ; con interrupciones
	xor a			;8dbb   ; 0xC082 = 0
	ld (0c082h),a		;8dbc
	ret			;8dbf
cuadro_carrera:		; gestor de modo_carrera: en el cuadro, desplazamiento de 0xC023 e interrupcion en la 71; en la linea 71, el de 0xCB66 e interrupcion en la 116; en la 116 se quita
	call lee_s0		;8dc0   ; S#0
	and a			;8dc3   ; de linea?
	jp p,carrera_linea		;8dc4
	ld a,(0c02fh)		;8dc7   ; el puerto de registros
	ld c,a			;8dca
	inc c			;8dcb
	ld hl,(0c023h)		;8dcc   ; el desplazamiento de arriba
	call scroll_x		;8dcf   ; R#26 y R#27
	ld a,047h		;8dd2   ; R#19 = 0x47
	out (c),a		;8dd4   ; R#19...
	ld a,093h		;8dd6
	out (c),a		;8dd8
	ld de,(0c02eh)		;8dda
	inc d			;8dde
	inc e			;8ddf
	call lee_s1		;8de0   ; calla S#1
	xor a			;8de3   ; 0xC02A = 0: la proxima linea es la primera
	ld (0c02ah),a		;8de4
	ei			;8de7
	jp cada_cuadro		;8de8   ; y cada_cuadro
scroll_x:		; R#26 y R#27 para el desplazamiento HL (0-511 puntos)
	ld a,l			;8deb   ; R#27 = (-x) and 7
	neg		;8dec
	and 007h		;8dee   ; finos
	ld b,a			;8df0
	ld a,l			;8df1   ; R#26 = x / 8 (+1 si hay finos)
	rr h		;8df2   ; x / 2...
	rra			;8df4
	rra			;8df5   ; ...x / 8
	rra			;8df6
	ld h,a			;8df7
	ld a,b			;8df8
	and a			;8df9
	jr z,L_8DFD		;8dfa   ; sin finos, tal cual
	inc h			;8dfc   ; con finos, una columna mas
L_8DFD:
	ld a,h			;8dfd
	and 03fh		;8dfe   ; hasta 63
	out (c),a		;8e00   ; R#26
	ld a,09ah		;8e02   ; R#26
	out (c),a		;8e04
	out (c),b		;8e06   ; R#27
	inc a			;8e08   ; R#27
	out (c),a		;8e09
	ret			;8e0b
carrera_linea:		; la interrupcion de linea
	ld de,(0c02eh)		;8e0c   ; los puertos del VDP
	inc d			;8e10
	inc e			;8e11
	call lee_s1		;8e12   ; S#1
	ld hl,0c02ah		;8e15
	ld a,(hl)			;8e18   ; primera o segunda?
	and a			;8e19
	jr nz,carrera_linea2		;8e1a
	inc (hl)			;8e1c   ; la primera
	ld c,d			;8e1d
	ld hl,(0cb66h)		;8e1e   ; la primera: el desplazamiento de 0xCB66...
	call scroll_x		;8e21
	ld a,074h		;8e24   ; ...y R#19 = 0x74
	out (c),a		;8e26
	ld a,093h		;8e28   ; R#19
	out (c),a		;8e2a
	ei			;8e2c
	ret			;8e2d   ; vuelve
carrera_linea2:		; la segunda: el de 0xC023, y tras tres lineas sin desplazamiento
	ld hl,(0c023h)		;8e2e   ; el de arriba otra vez
	call scroll_x		;8e31
	ld b,003h		;8e34   ; tres lineas
	call tres_lineas		;8e36
	ld c,d			;8e39
	call r15_0		;8e3a   ; R#15 = 0
	call scroll_a_0		;8e3d   ; sin desplazamiento
	ei			;8e40
tres_lineas:		; R#15 = 2 y espera B retrazados horizontales
	call r15_2		;8e41   ; R#15 = 2
	ld c,e			;8e44   ; el puerto de estado
bucle_hr:		; uno
	in a,(c)		;8e45   ; S#2
	and 020h		;8e47   ; HR
	jr z,bucle_hr		;8e49   ; aun no
	djnz bucle_hr		;8e4b   ; B veces
	ret			;8e4d
paso_titulo:		; el paso 0xC001 del estado 1, de la tabla 0x8E54
	ld a,(0c001h)		;8e4e
	call despacha		;8e51   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_titulo: 0 = lee el titulo, 1 = lo corre
;   0x8e54..0x8e58  (4 bytes)
DATA_tabla_titulo:
	defb 058h,08eh,060h,08eh	; 8e54

; ======================================================================
; CODIGO 0x8e58..0x8e64  (12 bytes)
; ======================================================================


titulo_lee:		; lee el titulo y pasa a correrlo
	call lee_titulo		;8e58   ; lee el titulo
	ld hl,0c001h		;8e5b   ; paso siguiente
	inc (hl)			;8e5e
	ret			;8e5f
titulo_corre:		; el titulo cada cuadro
	call 00200h		;8e60   ; -> tit1 titulo
	ret			;8e63

; ----------------------------------------------------------------------
; DATOS ceros: a 0 hasta el final del cargador
;   0x8e64..0x9000  (412 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ea4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8eb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ec4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ed4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ee4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ef4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fe4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ff4  ............
