; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - son2 (se ejecuta en 0x9000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9125  (293 bytes)
; ======================================================================


entrada_inicia:		; 0x9000: prepara el sonido (0x9026)
	jp inicia		;9000
entrada_pide:		; 0x9003: pide el sonido A (0x9017)
	jp pide		;9003
entrada_cuadro:		; 0x9006, una vez por cuadro: atiende la cola (0x9057), la espera 0xC0A6 y toca (0x9208)
	call atiende_cola		;9006
cuadro_sigue:		; la espera y a tocar
	call baja_c0a6		;9009
	jp toca		;900c
baja_c0a6:		; 0xC0A6 - 1 si no es 0
	ld hl,0c0a6h		;900f   ; la espera tras el sonido 1
	ld a,(hl)			;9012
	and a			;9013
	ret z			;9014   ; ya en 0
	dec (hl)			;9015
	ret			;9016
pide:		; A = el sonido; el 1 pone ademas 0xC0A6 = 2; a la cola (0x903E)
	cp 001h		;9017   ; el 1?
	jp nz,a_la_cola		;9019
	ld a,002h		;901c   ; espera de 2 cuadros
	ld (0c0a6h),a		;901e   ; la espera tras el sonido 1
	ld a,001h		;9021
	jp a_la_cola		;9023
inicia:		; variables a 0 (0xBD00-0xBFFF) y R#7 = 0xBF (los tonos apagados)
	ld hl,0bd00h		;9026   ; el registro del canal 1
	ld de,0bd01h		;9029   ; canal 1: su prioridad
	ld bc,002ffh		;902c
	ld (hl),000h		;902f
	ldir		;9031
	ld a,0bfh		;9033
	ld (0be17h),a		;9035   ; el mezclador del PSG (R#7)
	ld e,a			;9038
	ld a,007h		;9039
	jp 08028h		;903b   ; -> carg2 escribe_psg
a_la_cola:		; mete A en el primer hueco de la cola de 8 (0xC091-0xC098); llena, se pierde
	push hl			;903e
	push bc			;903f
	push af			;9040
	ld b,008h		;9041
	ld c,a			;9043
	ld hl,0c091h		;9044   ; la cola de sonidos pedidos
L_9047:
	ld a,(hl)			;9047
	and a			;9048   ; libre?
	jr z,en_cola		;9049
	inc l			;904b
	djnz L_9047		;904c
	pop af			;904e
	pop bc			;904f
	pop hl			;9050
	ret			;9051
en_cola:		; aqui
	ld (hl),c			;9052   ; aqui
	pop af			;9053
	pop bc			;9054
	pop hl			;9055
	ret			;9056
atiende_cola:		; cada peticion de la cola se borra y se arranca (0x906F)
	ld b,008h		;9057
L_9059:
	ld hl,0c091h		;9059   ; la cola de sonidos pedidos
L_905C:
	ld a,(hl)			;905c
	and a			;905d
	call nz,arranca_cola		;905e   ; una pedida?
	inc hl			;9061
	djnz L_905C		;9062
	ret			;9064
arranca_cola:		; la quita de la cola y la arranca
	ld (hl),000h		;9065   ; fuera de la cola
	push hl			;9067
	push bc			;9068
	call arranca		;9069   ; arranca
	pop bc			;906c
	pop hl			;906d
	ret			;906e
arranca:		; el sonido C: 0x80 fundido (0x9155), 0x81 pausa (0x9198); los demas: su cabecera (tabla 0xA85D, 12 bytes a 0xBE06): un bit por canal en 0xBE06, la prioridad en 0xBE07 y un puntero por canal; el canal 5 libre deja su parte al 4 (0x90FE)
	ld c,a			;906f
	cp 080h		;9070   ; 0x80?
	jp z,cod_80		;9072
	cp 081h		;9075   ; 0x81?
	jp z,cod_81		;9077
	ld hl,0be05h		;907a   ; el sonido que se arranca
	ld (hl),c			;907d
	ld hl,0a85dh		;907e   ; la tabla de los sonidos
	ld a,c			;9081   ; el sonido x 2
	add a,c			;9082
	ld e,a			;9083
	ld d,000h		;9084
	add hl,de			;9086
	ld e,(hl)			;9087   ; su cabecera
	inc hl			;9088
	ld d,(hl)			;9089
	ex de,hl			;908a
	ld de,0be06h		;908b   ; su cabecera: los canales
	ld bc,0000ch		;908e   ; 12 bytes
	ldir		;9091   ; a 0xBE06
	ld ix,0be08h		;9093   ; su cabecera: los punteros de los canales
	ld hl,0be06h		;9097   ; su cabecera: los canales
	bit 7,(hl)		;909a   ; canal 1?
	jp z,arr_canal2		;909c
	inc hl			;909f
	ld a,(hl)			;90a0   ; la prioridad
	ld hl,0bd01h		;90a1   ; canal 1: su prioridad
	call toma_canal		;90a4   ; se toma si puede
	inc ix		;90a7   ; el puntero siguiente
	inc ix		;90a9
arr_canal2:		; canal 2
	ld hl,0be06h		;90ab   ; su cabecera: los canales
	bit 6,(hl)		;90ae   ; canal 2?
	jp z,arr_canal3		;90b0
	inc hl			;90b3
	ld a,(hl)			;90b4
	ld hl,0bd35h		;90b5   ; canal 2: su prioridad
	call toma_canal		;90b8
	inc ix		;90bb
	inc ix		;90bd
arr_canal3:		; canal 3
	ld hl,0be06h		;90bf   ; su cabecera: los canales
	bit 5,(hl)		;90c2   ; canal 3?
	jp z,arr_canal4		;90c4
	inc hl			;90c7
	ld a,(hl)			;90c8
	ld hl,0bd69h		;90c9   ; canal 3: su prioridad
	call toma_canal		;90cc
	inc ix		;90cf
	inc ix		;90d1
arr_canal4:		; canal 4
	ld hl,0be06h		;90d3   ; su cabecera: los canales
	bit 4,(hl)		;90d6   ; canal 4?
	jp z,arr_canal5		;90d8
arr_canal4b:		; toma el canal 4
	inc hl			;90db
	ld a,(hl)			;90dc
	ld hl,0bd9dh		;90dd   ; canal 4: su prioridad
	call toma_canal		;90e0
	inc ix		;90e3
	inc ix		;90e5
arr_canal5:		; canal 5: si el 4 esta libre, la parte va al 4
	ld hl,0be06h		;90e7   ; su cabecera: los canales
	bit 3,(hl)		;90ea   ; canal 5?
	ret z			;90ec
	ld de,0bd9ch		;90ed   ; el registro del canal 4
	ld a,(de)			;90f0
	ld b,a			;90f1
	or b			;90f2   ; el 4 libre?
	jp z,al_canal4		;90f3
	inc hl			;90f6
	ld a,(hl)			;90f7
	ld hl,0bdd1h		;90f8   ; canal 5: su prioridad
	jp toma_canal		;90fb
al_canal4:		; el canal 4 en lugar del 5
	set 4,(hl)		;90fe   ; el bit del 4...
	res 3,(hl)		;9100   ; ...y no el del 5
	jp arr_canal4b		;9102
toma_canal:		; si la prioridad A no es menor que la del canal (HL): +1 prioridad, +0 el sonido, +2/+3 su puntero (de IX) y 48 bytes de la plantilla 0x9125 desde +4
	ld b,(hl)			;9105
	cp b			;9106
	ret c			;9107   ; menor: no
	ex de,hl			;9108
	ld (de),a			;9109
	dec de			;910a
	ld hl,0be05h		;910b   ; el sonido que se arranca
	ld a,(hl)			;910e
	ld (de),a			;910f
	inc de			;9110
	inc de			;9111
	ld a,(ix+000h)		;9112   ; el puntero
	ld (de),a			;9115
	inc de			;9116
	ld a,(ix+001h)		;9117
	ld (de),a			;911a
	inc de			;911b
	ld hl,09125h		;911c   ; la plantilla
	ld bc,00030h		;911f
	ldir		;9122
	ret			;9124

; ----------------------------------------------------------------------
; DATOS plantilla_canal: los 48 bytes con que empieza el registro de un canal
;   (desde +4)
;   0x9125..0x9155  (48 bytes)
DATA_plantilla_canal:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9125  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9135  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9145  ................

; ======================================================================
; CODIGO 0x9155..0x91a0  (75 bytes)
; ======================================================================


cod_80:		; 0x80: el fundido de salida (0xBE04 bit 3; bit 1 decide si sigue la pausa) y los modos de los canales 1-3 recuperados de 0xBE20
	ld hl,0be04h		;9155   ; banderas: fundido, pausa, silencio
	bit 1,(hl)		;9158
	ld b,000h		;915a
	jr nz,cod_80b		;915c
	ld b,001h		;915e
cod_80b:		; bits de 0xBE04 y los modos
	res 1,(hl)		;9160
	res 4,(hl)		;9162
	ld a,(0be04h)		;9164   ; banderas: fundido, pausa, silencio
	set 3,a		;9167
	ld (0be04h),a		;9169   ; banderas: fundido, pausa, silencio
	ld a,(0bd0dh)		;916c   ; canal 1: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld e,a			;916f
	ld a,(0be20h)		;9170   ; los modos guardados en la pausa
	and 00fh		;9173
	or e			;9175
	ld (0bd0dh),a		;9176   ; canal 1: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld a,(0bd41h)		;9179   ; canal 2: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld e,a			;917c
	ld a,(0be20h)		;917d   ; los modos guardados en la pausa
	and 0f0h		;9180
	rrca			;9182
	rrca			;9183
	rrca			;9184
	rrca			;9185
	or e			;9186
	ld (0bd41h),a		;9187   ; canal 2: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld a,(0bd75h)		;918a   ; canal 3: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld e,a			;918d
	ld a,(0be20h)		;918e   ; los modos guardados en la pausa
	and 00fh		;9191
	or e			;9193
	ld (0bd75h),a		;9194   ; canal 3: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;9197
cod_81:		; 0x81: pausa (0xBE04 bit 1, sin bit 6)
	ld hl,0be04h		;9198   ; banderas: fundido, pausa, silencio
	res 6,(hl)		;919b
	set 1,(hl)		;919d
	ret			;919f

; ----------------------------------------------------------------------
; DATOS resto_91a0: 104 bytes de codigo sin referencia: dos rutinas que
;   guardan y recuperan los modos de los canales 1-3 (nibbles de +0xD) segun
;   0xBE04; parecen otra version de la pausa
;   0x91a0..0x9208  (104 bytes)
DATA_resto_91a0:
	defb 021h,004h,0beh,0cbh,04eh,006h,000h,020h,002h,006h,001h,0cbh,08eh,0cbh,05eh,028h	; 91a0  !...N.. ......^(
	defb 004h,0cbh,09eh,0cbh,0c6h,078h,0b7h,0c0h,021h,00dh,0bdh,07eh,00fh,00fh,00fh,00fh	; 91b0  .....x..!..~....
	defb 077h,021h,041h,0bdh,07eh,00fh,00fh,00fh,00fh,077h,021h,075h,0bdh,07eh,00fh,00fh	; 91c0  w!A.~....w!u.~..
	defb 00fh,00fh,077h,0c9h,021h,004h,0beh,0cbh,04eh,006h,000h,028h,002h,006h,001h,0cbh	; 91d0  ..w.!...N..(....
	defb 0ceh,0cbh,046h,028h,004h,0cbh,086h,0cbh,0deh,078h,0b7h,0c0h,021h,00dh,0bdh,07eh	; 91e0  ..F(.....x..!..~
	defb 007h,007h,007h,007h,077h,021h,041h,0bdh,07eh,007h,007h,007h,007h,077h,021h,075h	; 91f0  ....w!A.~....w!u
	defb 0bdh,07eh,007h,007h,007h,007h,077h,0c9h	; 9200  .~....w.

; ======================================================================
; CODIGO 0x9208..0x9295  (141 bytes)
; ======================================================================


toca:		; cada cuadro: R#7, la pausa (0x928D), el fundido (0x98B0, 0x9991), el PSG (0x9E13), el motor (0x9F5C) y los 5 canales (0xBE18 = su bit); un canal libre de los 1-3 deja sonar el motor
	ld a,(0be17h)		;9208   ; el mezclador del PSG (R#7)
	call pon_r7		;920b   ; R#7
	ld a,(0be04h)		;920e   ; banderas: fundido, pausa, silencio
	bit 1,a		;9211   ; en pausa?
	jp nz,en_pausa		;9213
	ld a,(0be04h)		;9216   ; banderas: fundido, pausa, silencio
	bit 0,a		;9219   ; fundido de salida?
	call nz,fundido		;921b
	ld a,(0be04h)		;921e   ; banderas: fundido, pausa, silencio
	bit 5,a		;9221   ; fundido de entrada?
	call nz,fundido_entra		;9223
	ld a,(0be04h)		;9226   ; banderas: fundido, pausa, silencio
	bit 6,a		;9229   ; callado del todo?
	ret nz			;922b
	call psg		;922c   ; el PSG
	call motor		;922f   ; el motor
	ld a,001h		;9232   ; canal 1
	ld (0be18h),a		;9234   ; el canal que se toca (un bit)
	ld ix,0bd00h		;9237   ; el registro del canal 1
	call canal		;923b
	ld a,002h		;923e   ; canal 2
	ld (0be18h),a		;9240   ; el canal que se toca (un bit)
	ld ix,0bd34h		;9243   ; el registro del canal 2
	call canal		;9247
	ld a,004h		;924a   ; canal 3
	ld (0be18h),a		;924c   ; el canal que se toca (un bit)
	ld ix,0bd68h		;924f   ; el registro del canal 3
	call canal		;9253
	ld a,008h		;9256   ; canal 4
	ld (0be18h),a		;9258   ; el canal que se toca (un bit)
	ld ix,0bd9ch		;925b   ; el registro del canal 4
	call canal		;925f
	ld a,010h		;9262   ; canal 5
	ld (0be18h),a		;9264   ; el canal que se toca (un bit)
	ld ix,0bdd0h		;9267   ; el registro del canal 5
	call canal		;926b
	ret			;926e
canal:		; un canal: si suena, 0x92CA; libre: el 1 y el 2 tocan el motor (0xA041, 0xA0B4), el 3 se calla (0xA11F)
	ld a,(ix+000h)		;926f   ; el sonido que toca (0 = libre)
	or a			;9272
	jp nz,canal_paso		;9273
	ld a,(0be18h)		;9276   ; el canal que se toca (un bit)
	cp 002h		;9279
	jp z,canal2_motor		;927b
	cp 004h		;927e
	jp z,canal3_libre		;9280
	ret nc			;9283
	jp motor_canal1		;9284
canal2_motor:		; el motor en el canal 2
	jp motor_canal2		;9287
canal3_libre:		; el canal 3 libre
	jp canal3_calla		;928a
en_pausa:		; en pausa: R#7 = 0xBF (todo callado) y la envolvente fuera
	ld a,0bfh		;928d
	ld (0be17h),a		;928f   ; el mezclador del PSG (R#7)
	jp pausa_psg		;9292

; ----------------------------------------------------------------------
; DATOS resto_9295: 29 bytes de codigo saltados por el jp de 0x9292: callaba
;   los canales 1-3 (0x92BD) y marcaba 0xBE04 bit 4
;   0x9295..0x92b2  (29 bytes)
DATA_resto_9295:
	defb 0ddh,021h,000h,0bdh,0cdh,0bdh,092h,0ddh,021h,034h,0bdh,0cdh,0bdh,092h,0ddh,021h	; 9295  .!......!4.....!
	defb 068h,0bdh,0cdh,0bdh,092h,03ah,004h,0beh,0cbh,0e7h,032h,004h,0beh	; 92a5  h....:....2..

; ======================================================================
; CODIGO 0x92b2..0x92bd  (11 bytes)
; ======================================================================


pausa_psg:		; la envolvente fuera y el PSG escrito
	ld de,0be1bh		;92b2   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;92b5
	and 01fh		;92b6
	ld (de),a			;92b8
	call psg		;92b9
	ret			;92bc

; ----------------------------------------------------------------------
; DATOS resto_92bd: 13 bytes de codigo que solo llama lo saltado: volumen 0 y
;   modo sin tono ni ruido
;   0x92bd..0x92ca  (13 bytes)
DATA_resto_92bd:
	defb 0ddh,036h,00ch,000h,0ddh,07eh,00dh,0e6h,0f0h,0ddh,077h,00dh,0c9h	; 92bd  .6...~....w..

; ======================================================================
; CODIGO 0x92ca..0x936e  (164 bytes)
; ======================================================================


canal_paso:		; cuando se acaba la espera (+4) lee codigos (0xD0 o mas, 0x9A17), 0xFF (fin, 0x99A9) y una nota (0x92E8); si no, entre notas (0x953F)
	dec (ix+004h)		;92ca   ; la espera hasta la nota siguiente
	jp nz,entre_notas		;92cd
	ld l,(ix+002h)		;92d0   ; el puntero de la partitura
	ld h,(ix+003h)		;92d3   ; el puntero de la partitura (alto)
lee_partitura:		; el byte siguiente
	ld a,(hl)			;92d6
	cp 0ffh		;92d7   ; fin?
	jp z,calla		;92d9
	cp 0d0h		;92dc   ; un codigo?
	jp c,nota		;92de
	call codigo		;92e1   ; el codigo
	inc hl			;92e4   ; el siguiente
	jp lee_partitura		;92e5
nota:		; segun +9: normal (0x92FF), ligada (0x937A) o una lista (0x93F4)
	bit 0,(ix+009h)		;92e8   ; el modo de nota (normal, ligada, lista)
	jp nz,nota_normal		;92ec
	bit 1,(ix+009h)		;92ef   ; el modo de nota (normal, ligada, lista)
	jp nz,nota_ligada		;92f3
	ld a,(ix+009h)		;92f6   ; el modo de nota (normal, ligada, lista)
	and 01ch		;92f9
	jp nz,nota_lista		;92fb
	ret			;92fe
nota_normal:		; la nota (byte alto) y su largo (byte bajo x +0x14); 12 o mas es silencio (0x9365); el periodo de la tabla 0x936E por la octava (+0x16); el volumen con el fundido (0x997C) y a sonar (0x947C)
	ld a,(hl)			;92ff
	and 00fh		;9300   ; el largo
	ld b,a			;9302
	ld a,(ix+014h)		;9303   ; la unidad de tiempo
	jp z,pon_espera		;9306
	ld e,a			;9309
largo_por:		; largo x la unidad
	add a,e			;930a
	djnz largo_por		;930b
pon_espera:		; +4
	ld (ix+004h),a		;930d   ; la espera hasta la nota siguiente
	ld a,(hl)			;9310   ; la nota
	and 0f0h		;9311
	rrca			;9313
	rrca			;9314
	rrca			;9315
	rrca			;9316
	call avanza		;9317   ; avanza
	bit 7,(ix+009h)		;931a   ; el modo de nota (normal, ligada, lista)
	ret nz			;931e
	cp 00ch		;931f   ; silencio?
	jp nc,silencio		;9321
	ld hl,0936eh		;9324   ; la tabla de periodos
	ld e,a			;9327
	ld d,000h		;9328
	add hl,de			;932a
	ld l,(hl)			;932b   ; el periodo...
	ld h,000h		;932c
	ld a,(ix+016h)		;932e   ; la octava
	or a			;9331
	jp z,pon_periodo		;9332
	ld b,a			;9335
por_octava:		; el periodo / 2 por octava
	add hl,hl			;9336   ; / 2 por octava
	djnz por_octava		;9337
pon_periodo:		; +0x10/+0x11
	ld (ix+010h),l		;9339   ; el periodo de la nota
	ld (ix+011h),h		;933c   ; el periodo de la nota (alto)
	ld e,(ix+015h)		;933f   ; el volumen del canal
	ld a,(0be04h)		;9342   ; banderas: fundido, pausa, silencio
	and 021h		;9345
	call nz,vol_fundido		;9347   ; el volumen baja
	ld (ix+012h),e		;934a   ; el volumen de la nota
	ld a,(ix+00dh)		;934d   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	and 0f0h		;9350   ; ...sin los bits bajos
	ld (ix+00dh),a		;9352   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld a,(0be04h)		;9355   ; banderas: fundido, pausa, silencio
	and 042h		;9358   ; en pausa o callado?
	jp nz,a_sonar		;935a
	set 1,(ix+00dh)		;935d   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	call a_sonar		;9361   ; a sonar
	ret			;9364
silencio:		; sin tono ni ruido
	ld a,(ix+00dh)		;9365   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	and 0f0h		;9368
	ld (ix+00dh),a		;936a   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;936d

; ----------------------------------------------------------------------
; DATOS tabla_periodos: los periodos del PSG de las 12 notas (octava mas
;   grave)
;   0x936e..0x937a  (12 bytes)
DATA_tabla_periodos:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h	; 936e  jd^YTOJFB?.8

; ======================================================================
; CODIGO 0x937a..0x9a2c  (1714 bytes)
; ======================================================================


nota_ligada:		; una frecuencia dada en el dato en lugar de una nota, o solo el volumen
	ld a,(ix+00dh)		;937a   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	and 003h		;937d   ; el modo
	jp z,sigue		;937f   ; nada: sigue
	cp 001h		;9382   ; solo volumen?
	jp z,vol_bajo		;9384
	ld a,(hl)			;9387   ; el dato
	bit 6,(ix+00eh)		;9388   ; banderas: vibrato, ligado, lista, desafinado
	jp nz,solo_frec		;938c
	bit 5,(ix+00eh)		;938f   ; banderas: vibrato, ligado, lista, desafinado
	jp nz,solo_vol		;9393
	and 0f0h		;9396   ; los 4 bits altos...
	ld b,a			;9398
	xor (hl)			;9399   ; ...y los bajos
	ld d,a			;939a
	inc hl			;939b
	ld a,(hl)			;939c   ; el periodo bajo
	ld (ix+010h),a		;939d   ; el periodo de la nota
	ld (ix+011h),d		;93a0   ; el periodo de la nota (alto)
	ld a,b			;93a3   ; el volumen
	rrca			;93a4
	rrca			;93a5
	rrca			;93a6
	rrca			;93a7
	ld b,a			;93a8
	jp pon_vol		;93a9
solo_frec:		; solo la frecuencia
	ld (ix+010h),a		;93ac   ; el periodo de la nota
	jp vol_fundido_l		;93af
solo_vol:		; el volumen del byte alto
	and 0f0h		;93b2
	rrca			;93b4
	rrca			;93b5
	rrca			;93b6
	rrca			;93b7
	ld b,a			;93b8
	ld a,(hl)			;93b9
	and 00fh		;93ba
	ld (ix+011h),a		;93bc   ; el periodo de la nota (alto)
	jp pon_vol		;93bf
vol_bajo:		; el volumen del byte bajo
	ld a,(hl)			;93c2
	and 00fh		;93c3
	ld b,a			;93c5
pon_vol:		; +2 (o 0x12 con envolvente); a +0x12
	bit 2,(ix+00dh)		;93c6   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	jp z,pon_vol2		;93ca
	ld b,010h		;93cd
pon_vol2:		; + 2
	inc b			;93cf
	inc b			;93d0
	ld (ix+012h),b		;93d1   ; el volumen de la nota
vol_fundido_l:		; con fundido, el volumen baja (0x997C)
	ld e,(ix+012h)		;93d4   ; el volumen de la nota
	ld a,(0be04h)		;93d7   ; banderas: fundido, pausa, silencio
	and 021h		;93da
	call nz,vol_fundido		;93dc
	ld (ix+012h),e		;93df   ; el volumen de la nota
	call a_sonar		;93e2
sigue:		; el puntero y la espera (+0x13)
	bit 7,(ix+009h)		;93e5   ; el modo de nota (normal, ligada, lista)
	ret nz			;93e9
	call avanza		;93ea
	ld a,(ix+013h)		;93ed   ; la espera de la nota de la lista
	ld (ix+004h),a		;93f0   ; la espera hasta la nota siguiente
	ret			;93f3
nota_lista:		; una lista de notas (tabla 0x942B, todas a 0xA134) que se toca dentro de la nota
	set 7,(ix+009h)		;93f4   ; el modo de nota (normal, ligada, lista)
	call nota_normal		;93f8   ; la nota de la lista
	ld b,a			;93fb   ; su indice
	call tabla_listas		;93fc   ; la tabla
	ld a,b			;93ff
	add a,a			;9400   ; x 2
	ld e,a			;9401
	ld d,000h		;9402
	add hl,de			;9404   ; su lista
	ld e,(hl)			;9405
	inc hl			;9406
	ld d,(hl)			;9407
	ex de,hl			;9408   ; HL = la lista
	ld a,(hl)			;9409   ; la primera nota
lista_toca:		; una nota de la lista; guarda donde sigue (+0x17/+0x18) y la espera (+0x19)
	set 1,(ix+009h)		;940a   ; el modo de nota (normal, ligada, lista)
	call lee_partitura		;940e
	res 1,(ix+009h)		;9411   ; el modo de nota (normal, ligada, lista)
	res 7,(ix+009h)		;9415   ; el modo de nota (normal, ligada, lista)
	ld a,(ix+013h)		;9419   ; la espera de la nota de la lista
	ld (ix+019h),a		;941c   ; la espera de la lista
	inc hl			;941f
	ld (ix+017h),l		;9420   ; donde sigue la lista
	ld (ix+018h),h		;9423   ; donde sigue la lista (alto)
	set 0,(ix+00eh)		;9426   ; banderas: vibrato, ligado, lista, desafinado
	ret			;942a
tabla_listas:		; HL = 0xA134 (las seis ramas dan lo mismo)
	bit 2,(ix+009h)		;942b   ; el modo de nota (normal, ligada, lista)
	jp nz,lista_a		;942f
	bit 3,(ix+009h)		;9432   ; el modo de nota (normal, ligada, lista)
	jp nz,lista2		;9436
	bit 4,(ix+009h)		;9439   ; el modo de nota (normal, ligada, lista)
	jp nz,lista3		;943d
lista_a:		; HL = 0xA134
	ld a,(ix+030h)		;9440   ; la octava (copia)
	cp 000h		;9443
	jp z,lista_b		;9445
	cp 001h		;9448
	jp z,lista_c		;944a
lista_b:		; HL = 0xA134
	ld hl,0a134h		;944d   ; las listas de notas
	ret			;9450
lista_c:		; HL = 0xA134
	ld hl,0a134h		;9451   ; las listas de notas
	ret			;9454
lista2:		; HL = 0xA134
	ld a,(ix+030h)		;9455   ; la octava (copia)
	cp 000h		;9458
	jr z,lista2a		;945a
	cp 001h		;945c
	jr z,lista2b		;945e
lista2a:		; HL = 0xA134
	ld hl,0a134h		;9460   ; las listas de notas
	ret			;9463
lista2b:		; HL = 0xA134
	ld hl,0a134h		;9464   ; las listas de notas
	ret			;9467
lista3:		; HL = 0xA134
	ld a,(ix+030h)		;9468   ; la octava (copia)
	cp 000h		;946b
	jr z,lista3a		;946d
	cp 001h		;946f
	jp z,lista3b		;9471
lista3a:		; HL = 0xA134
	ld hl,0a134h		;9474   ; las listas de notas
	ret			;9477
lista3b:		; HL = 0xA134
	ld hl,0a134h		;9478   ; las listas de notas
	ret			;947b
a_sonar:		; el periodo (0x965D), la envolvente de volumen desde el principio y el volumen (+0xC); con la nota soltada antes (+0x2B), el volumen de soltar (+0x25)
	call pon_frec		;947c
	res 4,(ix+00eh)		;947f   ; banderas: vibrato, ligado, lista, desafinado
	bit 4,(ix+00dh)		;9483   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	jp z,a_sonar2		;9487
	set 6,(ix+00dh)		;948a   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
a_sonar2:		; con fundido de entrada
	ld a,(0be04h)		;948e   ; banderas: fundido, pausa, silencio
	bit 3,a		;9491
	jr z,a_sonar3		;9493
	set 6,(ix+00fh)		;9495   ; banderas de la envolvente de volumen
	ld a,(0be18h)		;9499   ; el canal que se toca (un bit)
	cp 004h		;949c
	jr nz,a_sonar3		;949e
	ld a,(0be04h)		;94a0   ; banderas: fundido, pausa, silencio
	res 3,a		;94a3
	ld (0be04h),a		;94a5   ; banderas: fundido, pausa, silencio
a_sonar3:		; la envolvente desde el principio
	res 5,(ix+00dh)		;94a8   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld a,(ix+00fh)		;94ac   ; banderas de la envolvente de volumen
	and 0d7h		;94af
	ld (ix+00fh),a		;94b1   ; banderas de la envolvente de volumen
	xor a			;94b4
	ld (ix+01dh),a		;94b5   ; el sentido del vibrato
	ld (ix+01eh),a		;94b8   ; la cuenta del vibrato
	res 5,(ix+02bh)		;94bb   ; banderas y cuenta del fundido del canal
	res 3,(ix+02bh)		;94bf   ; banderas y cuenta del fundido del canal
	ld (ix+01fh),a		;94c3   ; la cuenta de la envolvente de volumen
	ld (ix+020h),a		;94c6   ; envolvente: los pasos hechos
	set 2,(ix+00fh)		;94c9   ; banderas de la envolvente de volumen
	ld a,(ix+012h)		;94cd   ; el volumen de la nota
	bit 7,(ix+00eh)		;94d0   ; banderas: vibrato, ligado, lista, desafinado
	jp z,a_sonar4		;94d4
	ld e,(ix+015h)		;94d7   ; el volumen del canal
	sub e			;94da
	call m,cero		;94db
a_sonar4:		; el volumen
	ld (ix+00ch),a		;94de   ; el volumen que se escribe
	set 1,(ix+02bh)		;94e1   ; banderas y cuenta del fundido del canal
	bit 2,(ix+00dh)		;94e5   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret nz			;94e9
	bit 0,(ix+02bh)		;94ea   ; banderas y cuenta del fundido del canal
	jr z,a_sonar5		;94ee
	res 2,(ix+02bh)		;94f0   ; banderas y cuenta del fundido del canal
	res 1,(ix+02bh)		;94f4   ; banderas y cuenta del fundido del canal
	res 2,(ix+00fh)		;94f8   ; banderas de la envolvente de volumen
	ret			;94fc
a_sonar5:		; segun la envolvente
	bit 6,(ix+00fh)		;94fd   ; banderas de la envolvente de volumen
	jr z,a_sonar6		;9501
	bit 7,(ix+00fh)		;9503   ; banderas de la envolvente de volumen
	jr nz,a_sonar8		;9507
	res 6,(ix+00fh)		;9509   ; banderas de la envolvente de volumen
a_sonar6:		; en subida?
	bit 1,(ix+00fh)		;950d   ; banderas de la envolvente de volumen
	ret z			;9511
	ld a,(0be04h)		;9512   ; banderas: fundido, pausa, silencio
	bit 0,a		;9515
	jr z,vol_soltar		;9517
	bit 2,a		;9519
	jr z,a_sonar7		;951b
	set 7,(ix+00fh)		;951d   ; banderas de la envolvente de volumen
a_sonar7:		; sin subir
	res 1,(ix+00fh)		;9521   ; banderas de la envolvente de volumen
	ret			;9525
a_sonar8:		; soltada: el volumen de soltar
	res 7,(ix+00fh)		;9526   ; banderas de la envolvente de volumen
	res 6,(ix+00fh)		;952a   ; banderas de la envolvente de volumen
	set 1,(ix+00fh)		;952e   ; banderas de la envolvente de volumen
vol_soltar:		; +0xC = +0x25
	ld a,(ix+025h)		;9532   ; el volumen al soltar
	ld (ix+00ch),a		;9535   ; el volumen que se escribe
	res 2,(ix+00fh)		;9538   ; banderas de la envolvente de volumen
	ret			;953c
cero:		; A = 0
	xor a			;953d
	ret			;953e
entre_notas:		; sin nota nueva: la lista (0x9634), el deslizamiento (0x9587), el vibrato (0x967A), la envolvente de volumen (0x96CF, 0x97A0) y, con fundido, el volumen baja uno cada 11 cuadros
	bit 0,(ix+00eh)		;953f   ; banderas: vibrato, ligado, lista, desafinado
	jp nz,lista_sigue		;9543
	bit 4,(ix+00dh)		;9546   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	call nz,desliza		;954a
	bit 2,(ix+00eh)		;954d   ; banderas: vibrato, ligado, lista, desafinado
	call nz,vibrato		;9551
	bit 0,(ix+00fh)		;9554   ; banderas de la envolvente de volumen
	call nz,envolvente		;9558
	bit 6,(ix+02bh)		;955b   ; banderas y cuenta del fundido del canal
	call nz,envolvente2		;955f
	ld a,(0be04h)		;9562   ; banderas: fundido, pausa, silencio
	bit 0,a		;9565
	ret z			;9567
	ld a,(ix+009h)		;9568   ; el modo de nota (normal, ligada, lista)
	bit 1,a		;956b
	ret nz			;956d
	inc (ix+02bh)		;956e   ; banderas y cuenta del fundido del canal
	ld a,00bh		;9571
	cp (ix+02bh)		;9573   ; banderas y cuenta del fundido del canal
	ret nz			;9576
	xor a			;9577
	ld (ix+02bh),a		;9578   ; banderas y cuenta del fundido del canal
	ld b,(ix+00ch)		;957b   ; el volumen que se escribe
	dec b			;957e
	ld (ix+00ch),a		;957f   ; el volumen que se escribe
	ret m			;9582
	ld (ix+00ch),b		;9583   ; el volumen que se escribe
	ret			;9586
desliza:		; el deslizamiento del periodo (+0x27 cada paso, +0x28 pasos), hacia arriba o hacia abajo
	bit 6,(ix+00dh)		;9587   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret z			;958b
	bit 7,(ix+00dh)		;958c   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	jp nz,desliza_otro		;9590
	bit 5,(ix+00dh)		;9593   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	jp nz,desliza_baja		;9597
	ld l,(ix+010h)		;959a   ; el periodo de la nota
	ld h,(ix+011h)		;959d   ; el periodo de la nota (alto)
	ld b,(ix+028h)		;95a0   ; la cuenta del deslizamiento
desliza_suma:		; sube
	ld d,000h		;95a3
	ld e,(ix+027h)		;95a5   ; el paso del deslizamiento
	add hl,de			;95a8
	jp nc,desliza_paso		;95a9
	sbc hl,de		;95ac
desliza_paso:		; un paso
	djnz desliza_suma		;95ae
	jp desliza_fin		;95b0
desliza_baja:		; baja
	ld a,(ix+00ah)		;95b3   ; el periodo que se escribe
	ld d,(ix+00bh)		;95b6   ; el periodo que se escribe (alto)
	sbc a,(ix+027h)		;95b9   ; el paso del deslizamiento
	ld e,a			;95bc
	jp nc,desliza_pon		;95bd
	ld a,d			;95c0
	or a			;95c1
	jr nz,desliza_baja2		;95c2
	ld de,00001h		;95c4
	jr desliza_pon		;95c7
desliza_baja2:		; el alto - 1
	dec d			;95c9
desliza_pon:		; +0xA/+0xB
	ld (ix+00ah),e		;95ca   ; el periodo que se escribe
	ld (ix+00bh),d		;95cd   ; el periodo que se escribe (alto)
	dec (ix+028h)		;95d0   ; la cuenta del deslizamiento
	ld a,(ix+028h)		;95d3   ; la cuenta del deslizamiento
	or a			;95d6
	ret nz			;95d7
	jp desliza_vuelve		;95d8
desliza_otro:		; el otro sentido
	bit 5,(ix+00dh)		;95db   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	jp nz,desliza_sube		;95df
	ld l,(ix+010h)		;95e2   ; el periodo de la nota
	ld h,(ix+011h)		;95e5   ; el periodo de la nota (alto)
	ld b,(ix+028h)		;95e8   ; la cuenta del deslizamiento
desliza_resta:		; resta
	ld d,000h		;95eb
	ld e,(ix+027h)		;95ed   ; el paso del deslizamiento
	sbc hl,de		;95f0
	jp nc,desliza_paso2		;95f2
	add hl,de			;95f5
desliza_paso2:		; un paso
	djnz desliza_resta		;95f6
desliza_fin:		; el periodo y bit 5
	ld (ix+00ah),l		;95f8   ; el periodo que se escribe
	ld (ix+00bh),h		;95fb   ; el periodo que se escribe (alto)
	set 5,(ix+00dh)		;95fe   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;9602
desliza_sube:		; sube
	ld l,(ix+00ah)		;9603   ; el periodo que se escribe
	ld h,(ix+00bh)		;9606   ; el periodo que se escribe (alto)
	ld d,000h		;9609
	ld e,(ix+027h)		;960b   ; el paso del deslizamiento
	add hl,de			;960e
	ld (ix+00ah),l		;960f   ; el periodo que se escribe
	ld (ix+00bh),h		;9612   ; el periodo que se escribe (alto)
	dec (ix+028h)		;9615   ; la cuenta del deslizamiento
	ld a,(ix+028h)		;9618   ; la cuenta del deslizamiento
	or a			;961b
	ret nz			;961c
desliza_vuelve:		; acabado: el periodo de la nota y la cuenta otra vez
	res 6,(ix+00dh)		;961d   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld e,(ix+010h)		;9621   ; el periodo de la nota
	ld d,(ix+011h)		;9624   ; el periodo de la nota (alto)
	ld (ix+00ah),e		;9627   ; el periodo que se escribe
	ld (ix+00bh),d		;962a   ; el periodo que se escribe (alto)
	ld a,(ix+029h)		;962d   ; la cuenta del deslizamiento (inicial)
	ld (ix+028h),a		;9630   ; la cuenta del deslizamiento
	ret			;9633
lista_sigue:		; la nota siguiente de la lista cuando acaba su espera; 0xFF fin
	dec (ix+019h)		;9634   ; la espera de la lista
	ret nz			;9637
	ld l,(ix+017h)		;9638   ; donde sigue la lista
	ld h,(ix+018h)		;963b   ; donde sigue la lista (alto)
	ld a,(hl)			;963e
	cp 0ffh		;963f
	jp z,lista_fin		;9641
	set 7,(ix+009h)		;9644   ; el modo de nota (normal, ligada, lista)
	call lista_toca		;9648
	ret			;964b
lista_fin:		; fin de la lista: volumen 0
	res 0,(ix+00eh)		;964c   ; banderas: vibrato, ligado, lista, desafinado
	xor a			;9650
	ld (ix+00ch),a		;9651   ; el volumen que se escribe
	ld a,(ix+00dh)		;9654   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	and 0f0h		;9657
	ld (ix+00dh),a		;9659   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;965c
pon_frec:		; +0xA/+0xB = el periodo (+0x10/+0x11) + el desafinado (+0x26) si lo hay
	ld e,(ix+010h)		;965d   ; el periodo de la nota
	ld d,(ix+011h)		;9660   ; el periodo de la nota (alto)
	bit 1,(ix+00eh)		;9663   ; banderas: vibrato, ligado, lista, desafinado
	jp z,pon_frec2		;9667
	ld a,(ix+026h)		;966a   ; el desafinado
	add a,e			;966d
	ld e,a			;966e
	jp nc,pon_frec2		;966f
	inc d			;9672
pon_frec2:		; +0xA/+0xB
	ld (ix+00ah),e		;9673   ; el periodo que se escribe
	ld (ix+00bh),d		;9676   ; el periodo que se escribe (alto)
	ret			;9679
vibrato:		; cada +0x1B cuadros (tras +0x1A de retraso) el periodo sube o baja +0x1C, alternando
	inc (ix+01eh)		;967a   ; la cuenta del vibrato
	ld a,(ix+01eh)		;967d   ; la cuenta del vibrato
	ld b,(ix+00eh)		;9680   ; banderas: vibrato, ligado, lista, desafinado
	bit 4,b		;9683
	jp nz,vibrato2		;9685
	bit 3,b		;9688
	jp z,vibrato2		;968a
	cp (ix+01ah)		;968d   ; el retraso del vibrato
	ret nz			;9690
	ld (ix+01eh),000h		;9691   ; la cuenta del vibrato
	set 4,(ix+00eh)		;9695   ; banderas: vibrato, ligado, lista, desafinado
	jp vibrato3		;9699
vibrato2:		; la cuenta
	cp (ix+01bh)		;969c   ; cada cuantos cuadros el vibrato
	ret nz			;969f
vibrato3:		; arriba o abajo
	ld e,(ix+00ah)		;96a0   ; el periodo que se escribe
	ld d,(ix+00bh)		;96a3   ; el periodo que se escribe (alto)
	ld b,(ix+01ch)		;96a6   ; cuanto vibra
	ld a,(ix+01dh)		;96a9   ; el sentido del vibrato
	cpl			;96ac
	ld (ix+01dh),a		;96ad   ; el sentido del vibrato
	and a			;96b0
	ld a,e			;96b1
	jp nz,vibrato_baja		;96b2
	add a,b			;96b5
	ld e,a			;96b6
	jp nc,vibrato_pon		;96b7
	inc d			;96ba
	jp vibrato_pon		;96bb
vibrato_baja:		; baja
	sub b			;96be
	ld e,a			;96bf
	jp nc,vibrato_pon		;96c0
	dec d			;96c3
vibrato_pon:		; +0xA/+0xB
	ld (ix+00ah),e		;96c4   ; el periodo que se escribe
	ld (ix+00bh),d		;96c7   ; el periodo que se escribe (alto)
	ld (ix+01eh),000h		;96ca   ; la cuenta del vibrato
	ret			;96ce
envolvente:		; la envolvente de volumen (0x96DB), salvo con la envolvente del PSG
	bit 2,(ix+00dh)		;96cf   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret nz			;96d3
	call env_paso		;96d4
	ld (ix+00ch),e		;96d7   ; el volumen que se escribe
	ret			;96da
env_paso:		; un paso: sube hasta el volumen de la nota (+0x12), baja hasta el minimo (+0x2A) y se suelta segun +0x24
	ld e,(ix+00ch)		;96db   ; el volumen que se escribe
	inc (ix+01fh)		;96de   ; la cuenta de la envolvente de volumen
	ld b,(ix+01fh)		;96e1   ; la cuenta de la envolvente de volumen
	ld a,(ix+024h)		;96e4   ; envolvente: cuando se suelta
	cp (ix+004h)		;96e7   ; la espera hasta la nota siguiente
	call nc,env_soltada		;96ea
	bit 5,(ix+00fh)		;96ed   ; banderas de la envolvente de volumen
	jp nz,env_suelta		;96f1
	bit 3,(ix+00fh)		;96f4   ; banderas de la envolvente de volumen
	jp nz,env_sostiene		;96f8
	bit 2,(ix+00fh)		;96fb   ; banderas de la envolvente de volumen
	jp nz,env_baja		;96ff
env_sube:		; sube
	ld a,e			;9702
	inc a			;9703
	ld e,a			;9704
	cp (ix+012h)		;9705   ; el volumen de la nota
	ret c			;9708
	set 2,(ix+00fh)		;9709   ; banderas de la envolvente de volumen
	ld e,(ix+012h)		;970d   ; el volumen de la nota
	ld (ix+01fh),000h		;9710   ; la cuenta de la envolvente de volumen
	ret			;9714
env_baja:		; baja
	ld a,e			;9715
	dec a			;9716
	jp m,env_minimo		;9717
	cp (ix+02ah)		;971a   ; el volumen minimo
	jp c,env_minimo		;971d
	ld e,a			;9720
	jr env_baja2		;9721
env_minimo:		; el minimo
	ld a,(ix+02ah)		;9723   ; el volumen minimo
	ld e,a			;9726
env_baja2:		; hasta +0x21
	ld a,b			;9727
	cp (ix+021h)		;9728   ; envolvente: subida
	ret c			;972b
	ld (ix+01fh),000h		;972c   ; la cuenta de la envolvente de volumen
	set 3,(ix+00fh)		;9730   ; banderas de la envolvente de volumen
	ret			;9734
env_sostiene:		; sostenida
	bit 4,(ix+00fh)		;9735   ; banderas de la envolvente de volumen
	jp nz,env_baja3		;9739
	ld a,b			;973c
	cp (ix+022h)		;973d   ; envolvente: bajada
	ret nz			;9740
	ld a,e			;9741
	dec a			;9742
	jp m,env_minimo2		;9743
	cp (ix+02ah)		;9746   ; el volumen minimo
	jr c,env_minimo2		;9749
	ld e,a			;974b
	inc (ix+020h)		;974c   ; envolvente: los pasos hechos
	ld a,(ix+020h)		;974f   ; envolvente: los pasos hechos
	cp (ix+023h)		;9752   ; envolvente: cuantos pasos
	ld (ix+01fh),000h		;9755   ; la cuenta de la envolvente de volumen
	ret nz			;9759
	set 5,(ix+00fh)		;975a   ; banderas de la envolvente de volumen
	ret			;975e
env_minimo2:		; el minimo
	ld a,(ix+02ah)		;975f   ; el volumen minimo
	ld e,a			;9762
	ret			;9763
env_baja3:		; baja por pasos
	ld a,(ix+022h)		;9764   ; envolvente: bajada
	ld d,a			;9767
	ld a,e			;9768
	sub d			;9769
	jp c,env_minimo3		;976a
	cp (ix+02ah)		;976d   ; el volumen minimo
	jp nc,env_baja4		;9770
env_minimo3:		; el minimo
	ld a,(ix+02ah)		;9773   ; el volumen minimo
env_baja4:		; hasta +0x23
	ld e,a			;9776
	ld a,b			;9777
	cp (ix+023h)		;9778   ; envolvente: cuantos pasos
	ret nz			;977b
	set 5,(ix+00fh)		;977c   ; banderas de la envolvente de volumen
	ret			;9780
env_suelta:		; soltada
	ld a,(ix+024h)		;9781   ; envolvente: cuando se suelta
	cp (ix+004h)		;9784   ; la espera hasta la nota siguiente
	jr nc,env_suelta2		;9787
	ret			;9789
env_suelta2:		; baja
	ld a,e			;978a
	dec a			;978b
	jp m,env_minimo4		;978c
	cp (ix+02ah)		;978f   ; el volumen minimo
	jr c,env_minimo4		;9792
	jr env_pon		;9794
env_minimo4:		; el minimo
	ld a,(ix+02ah)		;9796   ; el volumen minimo
env_pon:		; E
	ld e,a			;9799
	ret			;979a
env_soltada:		; +0xF bit 5
	set 5,(ix+00fh)		;979b   ; banderas de la envolvente de volumen
	ret			;979f
envolvente2:		; la otra envolvente (fraccionaria, +0x2E), salvo con la del PSG
	bit 2,(ix+00dh)		;97a0   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret nz			;97a4
	call env2_paso		;97a5
	ld (ix+00ch),e		;97a8   ; el volumen que se escribe
	ret			;97ab
env2_paso:		; un paso
	ld e,(ix+00ch)		;97ac   ; el volumen que se escribe
	inc (ix+01fh)		;97af   ; la cuenta de la envolvente de volumen
	ld b,(ix+01fh)		;97b2   ; la cuenta de la envolvente de volumen
	bit 3,(ix+00fh)		;97b5   ; banderas de la envolvente de volumen
	jr nz,env2_baja		;97b9
	bit 2,(ix+00fh)		;97bb   ; banderas de la envolvente de volumen
	jp nz,env_baja		;97bf
	jp env_sube		;97c2
env2_baja:		; baja con fraccion
	bit 3,(ix+02bh)		;97c5   ; banderas y cuenta del fundido del canal
	ret nz			;97c9
	bit 5,(ix+00fh)		;97ca   ; banderas de la envolvente de volumen
	jp nz,env2_sube		;97ce
	ld a,(ix+023h)		;97d1   ; envolvente: cuantos pasos
	ld d,a			;97d4
	bit 5,(ix+02bh)		;97d5   ; banderas y cuenta del fundido del canal
	ld a,(ix+02eh)		;97d9   ; la fraccion del volumen
	jr nz,env2_resta		;97dc
	set 5,(ix+02bh)		;97de   ; banderas y cuenta del fundido del canal
	ld a,e			;97e2
	sub (ix+02fh)		;97e3   ; el paso de la fraccion
	jr c,env2_minimo		;97e6
	cp (ix+02ah)		;97e8   ; el volumen minimo
	jr nc,env2_guarda		;97eb
env2_minimo:		; el minimo
	ld a,(ix+02ah)		;97ed   ; el volumen minimo
env2_guarda:		; +0x20
	ld (ix+020h),a		;97f0   ; envolvente: los pasos hechos
	ld a,e			;97f3
	rlca			;97f4
	rlca			;97f5
	rlca			;97f6
	rlca			;97f7
env2_resta:		; resta
	sub d			;97f8
	jp c,env2_minimo2		;97f9
	ld (ix+02eh),a		;97fc   ; la fraccion del volumen
	rrca			;97ff
	rrca			;9800
	rrca			;9801
	rrca			;9802
	and 00fh		;9803
	cp (ix+02ah)		;9805   ; el volumen minimo
	jp c,env2_minimo2		;9808
	ld a,(ix+02eh)		;980b   ; la fraccion del volumen
	bit 3,a		;980e
	jr z,env2_vol		;9810
	add a,010h		;9812
env2_vol:		; el volumen entero
	rrca			;9814
	rrca			;9815
	rrca			;9816
	rrca			;9817
	and 00fh		;9818
	ld e,a			;981a
	cp (ix+02ah)		;981b   ; el volumen minimo
	jr nz,env2_fin		;981e
env2_tope:		; al minimo
	set 4,(ix+02bh)		;9820   ; banderas y cuenta del fundido del canal
env2_fin:		; acabado?
	ld a,b			;9824
	cp (ix+022h)		;9825   ; envolvente: bajada
	ret nz			;9828
	set 5,(ix+00fh)		;9829   ; banderas de la envolvente de volumen
	res 5,(ix+02bh)		;982d   ; banderas y cuenta del fundido del canal
	ld (ix+01fh),000h		;9831   ; la cuenta de la envolvente de volumen
	ret			;9835
env2_minimo2:		; el minimo
	ld a,(ix+02ah)		;9836   ; el volumen minimo
	rlca			;9839
	rlca			;983a
	rlca			;983b
	rlca			;983c
	ld (ix+02eh),a		;983d   ; la fraccion del volumen
	ld a,(ix+02ah)		;9840   ; el volumen minimo
	ld e,a			;9843
	jr env2_tope		;9844
env2_sube:		; sube con fraccion
	ld a,(ix+024h)		;9846   ; envolvente: cuando se suelta
	ld d,a			;9849
	bit 5,(ix+02bh)		;984a   ; banderas y cuenta del fundido del canal
	ld a,(ix+02eh)		;984e   ; la fraccion del volumen
	jr nz,env2_suma		;9851
	set 5,(ix+02bh)		;9853   ; banderas y cuenta del fundido del canal
	ld a,e			;9857
	bit 4,(ix+02bh)		;9858   ; banderas y cuenta del fundido del canal
	jr z,env2_sube2		;985c
	cp (ix+020h)		;985e   ; envolvente: los pasos hechos
	jr nc,env2_marca		;9861
env2_sube2:		; en los 4 bits altos
	rlca			;9863
	rlca			;9864
	rlca			;9865
	rlca			;9866
env2_suma:		; suma
	add a,d			;9867
	ld (ix+02eh),a		;9868   ; la fraccion del volumen
	jp c,env2_maximo		;986b
	bit 3,a		;986e
	jr z,env2_vol2		;9870
	add a,010h		;9872
	jr c,env2_maximo		;9874
env2_vol2:		; el volumen entero
	rrca			;9876
	rrca			;9877
	rrca			;9878
	rrca			;9879
	and 00fh		;987a
env2_pon:		; E
	ld e,a			;987c
	bit 4,(ix+02bh)		;987d   ; banderas y cuenta del fundido del canal
	jr z,env2_fin2		;9881
	cp (ix+020h)		;9883   ; envolvente: los pasos hechos
	jr nc,env2_acaba		;9886
env2_fin2:		; acabado?
	ld a,b			;9888
	cp (ix+022h)		;9889   ; envolvente: bajada
	ret nz			;988c
env2_acaba:		; acabado
	res 5,(ix+00fh)		;988d   ; banderas de la envolvente de volumen
	res 5,(ix+02bh)		;9891   ; banderas y cuenta del fundido del canal
	ld (ix+01fh),000h		;9895   ; la cuenta de la envolvente de volumen
	ret			;9899
env2_maximo:		; 15
	ld (ix+02eh),0f0h		;989a   ; la fraccion del volumen
	ld a,00fh		;989e
	jr env2_pon		;98a0
env2_marca:		; +0x30 bit 3
	set 3,(ix+030h)		;98a2   ; la octava (copia)
	jr env2_acaba		;98a6
avanza:		; el puntero (+2/+3) = HL + 1
	inc hl			;98a8
	ld (ix+002h),l		;98a9   ; el puntero de la partitura
	ld (ix+003h),h		;98ac   ; el puntero de la partitura (alto)
	ret			;98af
fundido:		; cada 0xBE12 cuadros un paso (0xBE15); a los 0xBE13 pasos, acabado y los canales callados
	ld hl,0be14h		;98b0   ; la cuenta del fundido
	ld de,0be12h		;98b3   ; el fundido: cada cuantos cuadros
	ld a,(de)			;98b6   ; cada cuantos cuadros
	ld b,a			;98b7
	inc de			;98b8
	ld a,(de)			;98b9   ; cuantos pasos
	ld c,a			;98ba
	inc (hl)			;98bb   ; un cuadro mas
	ld a,(hl)			;98bc
	cp b			;98bd   ; toca paso?
	ret nz			;98be
	ld (hl),000h		;98bf   ; la cuenta a 0
	inc hl			;98c1
	inc (hl)			;98c2   ; un paso mas
	ld a,(hl)			;98c3
	cp c			;98c4   ; acabado?
	ret nz			;98c5
	ld hl,0be04h		;98c6   ; banderas: fundido, pausa, silencio
	res 0,(hl)		;98c9   ; fin del fundido
	xor a			;98cb   ; las cuentas a 0
	ld hl,0be14h		;98cc   ; la cuenta del fundido
	ld (hl),a			;98cf
	inc hl			;98d0
	ld (hl),a			;98d1
	ld de,00034h		;98d2   ; de canal en canal
	ld ix,0bd00h		;98d5   ; el registro del canal 1
	ld hl,0be04h		;98d9   ; banderas: fundido, pausa, silencio
	bit 2,(hl)		;98dc   ; con silencio?
	jr nz,fundido_calla		;98de
	call calla		;98e0   ; canal 1
	add ix,de		;98e3
	call calla		;98e5   ; canal 2
	add ix,de		;98e8
	call calla		;98ea   ; canal 3
	add ix,de		;98ed
	call calla		;98ef   ; canal 4
	add ix,de		;98f2
	call calla		;98f4   ; canal 5
	ret			;98f7
fundido_calla:		; los canales 1-3 callados y sus modos guardados en 0xBE20
	xor a			;98f8   ; volumen 0
	ld (0bd0ch),a		;98f9   ; canal 1: el volumen que se escribe
	ld a,(0bd0dh)		;98fc   ; canal 1: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld d,a			;98ff   ; el modo...
	and 00fh		;9900   ; ...sus 4 bits bajos guardados
	ld (0be20h),a		;9902   ; los modos guardados en la pausa
	ld a,d			;9905
	and 0f0h		;9906   ; sin tono ni ruido
	ld (0bd0dh),a		;9908   ; canal 1: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	xor a			;990b   ; volumen 0
	ld (0bd40h),a		;990c   ; canal 2: el volumen que se escribe
	ld a,(0bd41h)		;990f   ; canal 2: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld d,a			;9912
	and 00fh		;9913   ; los bits bajos...
	rlca			;9915   ; ...arriba
	rlca			;9916
	rlca			;9917
	rlca			;9918
	ld e,a			;9919
	ld a,(0be20h)		;991a   ; los modos guardados en la pausa
	and e			;991d   ; junto a los del 1
	ld (0be20h),a		;991e   ; los modos guardados en la pausa
	ld a,d			;9921
	and 0f0h		;9922   ; sin tono ni ruido
	ld (0bd41h),a		;9924   ; canal 2: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	xor a			;9927   ; volumen 0
	ld (0bd74h),a		;9928   ; canal 3: el volumen que se escribe
	ld a,(0bd75h)		;992b   ; canal 3: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld d,a			;992e
	and 00fh		;992f   ; los bits bajos
	ld (0be21h),a		;9931   ; que canal suena por el B y por el C
	ld a,d			;9934
	and 0f0h		;9935   ; sin tono ni ruido
	ld (0bd75h),a		;9937   ; canal 3: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld de,0009ch		;993a   ; al canal 4
	ld ix,0bd00h		;993d   ; el registro del canal 1
	add ix,de		;9941
	call calla2		;9943   ; el 4 a 0
	add ix,de		;9946
	call calla2		;9948   ; el 5 a 0
	ld a,(0be04h)		;994b   ; banderas: fundido, pausa, silencio
	res 2,a		;994e   ; sin fundido...
	set 6,a		;9950   ; ...y callado
	ld (0be04h),a		;9952   ; banderas: fundido, pausa, silencio
	ret			;9955
calla2:		; el registro del canal IX a 0
	xor a			;9956
	ld (ix+000h),a		;9957   ; el sonido que toca (0 = libre)
	ld (ix+001h),a		;995a   ; su prioridad
	ld (ix+005h),a		;995d   ; la cuenta de la repeticion (0xFB)
	ld (ix+006h),a		;9960   ; la cuenta de la otra repeticion (0xFC)
	ld (ix+00ah),a		;9963   ; el periodo que se escribe
	ld (ix+00bh),a		;9966   ; el periodo que se escribe (alto)
	ld (ix+00ch),a		;9969   ; el volumen que se escribe
	ld (ix+00dh),a		;996c   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld (ix+00eh),a		;996f   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00fh),a		;9972   ; banderas de la envolvente de volumen
	ld (ix+029h),a		;9975   ; la cuenta del deslizamiento (inicial)
	ld (ix+02bh),a		;9978   ; banderas y cuenta del fundido del canal
	ret			;997b
vol_fundido:		; E = el volumen - lo que va de fundido (0xBE15), sin bajar de 0; con la envolvente del PSG, 0
	bit 2,(ix+00dh)		;997c   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	jp nz,vol_cero		;9980
	ld a,(0be15h)		;9983   ; lo que va de fundido
	ld b,a			;9986
	ld a,e			;9987
	sub b			;9988
	ld e,000h		;9989
	ret m			;998b
	ld e,a			;998c
	ret			;998d
vol_cero:		; E = 0
	ld e,000h		;998e
	ret			;9990
fundido_entra:		; el otro fundido (0xBE04 bit 5): cada 16 cuadros, 0xBE15 - 1; a 0, acabado
	ld hl,0be14h		;9991   ; la cuenta del fundido
	inc (hl)			;9994   ; un cuadro mas
	ld a,(hl)			;9995
	cp 010h		;9996   ; 16?
	ret nz			;9998
	ld (hl),000h		;9999   ; la cuenta a 0
	inc hl			;999b
	dec (hl)			;999c   ; el fundido baja uno
	ret nz			;999d   ; acabado?
	ld hl,0be04h		;999e   ; banderas: fundido, pausa, silencio
	res 5,(hl)		;99a1   ; fin del fundido de entrada
	ld hl,0be14h		;99a3   ; la cuenta del fundido
	ld (hl),000h		;99a6
	ret			;99a8
calla:		; fin del canal IX: su registro a 0 y fuera el ruido y la envolvente; 0xBE21 segun el canal
	xor a			;99a9
	ld (ix+000h),a		;99aa   ; el sonido que toca (0 = libre)
	ld (ix+001h),a		;99ad   ; su prioridad
	ld (ix+005h),a		;99b0   ; la cuenta de la repeticion (0xFB)
	ld (ix+006h),a		;99b3   ; la cuenta de la otra repeticion (0xFC)
	ld (ix+00ah),a		;99b6   ; el periodo que se escribe
	ld (ix+00bh),a		;99b9   ; el periodo que se escribe (alto)
	ld (ix+00ch),a		;99bc   ; el volumen que se escribe
	ld (ix+00dh),a		;99bf   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld (ix+00eh),a		;99c2   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00fh),a		;99c5   ; banderas de la envolvente de volumen
	ld (ix+029h),a		;99c8   ; la cuenta del deslizamiento (inicial)
	ld (ix+02bh),a		;99cb   ; banderas y cuenta del fundido del canal
	call calla_bc		;99ce
	ld hl,0be1bh		;99d1   ; banderas del ruido y de la envolvente del PSG
	ld a,(0be18h)		;99d4   ; el canal que se toca (un bit)
	cp 008h		;99d7
	jp nz,calla_ruido		;99d9
	res 1,(hl)		;99dc
	bit 3,(hl)		;99de
	ret z			;99e0
	res 3,(hl)		;99e1
	set 2,(hl)		;99e3
	ret			;99e5
calla_ruido:		; el ruido fuera
	res 3,(hl)		;99e6
	ret			;99e8
calla_bc:		; que canal suena por el B o el C (0xBE21)
	ld hl,0be21h		;99e9   ; que canal suena por el B y por el C
	ld a,(0be18h)		;99ec   ; el canal que se toca (un bit)
	cp 010h		;99ef
	jp z,calla_bc10		;99f1
	cp 008h		;99f4
	jp z,calla_bc8		;99f6
	cp 004h		;99f9
	jp z,calla_bc4		;99fb
	cp 002h		;99fe
	ret nz			;9a00
	res 3,(hl)		;9a01
	ret			;9a03
calla_bc4:		; el canal 3
	res 1,(hl)		;9a04
	ret			;9a06
calla_bc8:		; el canal 4: si el 3 suena
	ld a,(0bd68h)		;9a07   ; el registro del canal 3
	or a			;9a0a
	ret z			;9a0b
	set 1,(hl)		;9a0c
	ret			;9a0e
calla_bc10:		; el canal 5: si el 2 suena
	ld a,(0bd34h)		;9a0f   ; el registro del canal 2
	or a			;9a12
	ret z			;9a13
	set 3,(hl)		;9a14
	ret			;9a16
codigo:		; un codigo de la partitura: 0xD0-0xDF por la tabla 0x9CAF, 0xE0-0xFE por la tabla 0x9A2C
	cp 0e0h		;9a17   ; 0xD0-0xDF?
	jp c,codigo_d		;9a19
	and 01fh		;9a1c   ; 0xE0-0xFE: el indice
	push hl			;9a1e
	ld hl,09a2ch		;9a1f   ; la tabla
	add a,a			;9a22
	ld e,a			;9a23
	ld d,000h		;9a24
	add hl,de			;9a26
	ld e,(hl)			;9a27
	inc hl			;9a28
	ld d,(hl)			;9a29
	ex de,hl			;9a2a
	jp (hl)			;9a2b   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_codigos: 31 rutinas de los codigos 0xE0-0xFE
;   0x9a2c..0x9a6a  (62 bytes)
DATA_tabla_codigos:
	defb 06ah,09ah,080h,09ah,06ah,09ah,080h,09ah,0a0h,09ah,0cbh,09ah,0dfh,09ah,0efh,09ah	; 9a2c  j...j...........
	defb 001h,09bh,012h,09bh,019h,09bh,038h,09bh,08bh,09bh,095h,09bh,0b8h,09bh,0c3h,09bh	; 9a3c  ......8.........
	defb 0c9h,09bh,0d3h,09bh,0eeh,09bh,0fdh,09bh,003h,09ch,009h,09ch,00fh,09ch,019h,09ch	; 9a4c  ................
	defb 019h,09ch,020h,09ch,02bh,09ch,033h,09ch,04eh,09ch,065h,09ch,069h,09ch	; 9a5c  .. .+.3.N.e.i.

; ======================================================================
; CODIGO 0x9a6a..0x9caf  (581 bytes)
; ======================================================================


cod_e0:		; 0xE0 y 0xE2: el modo del PSG (+0xD, 2 bits) y la espera (+0x13)
	pop hl			;9a6a
modo_psg:		; el modo y la espera
	res 6,(ix+00eh)		;9a6b   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(hl)			;9a6f
	and 003h		;9a70
	ld (ix+00dh),a		;9a72   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld b,a			;9a75
	inc hl			;9a76
	ld a,(hl)			;9a77
	ld (ix+013h),a		;9a78   ; la espera de la nota de la lista
	ld a,b			;9a7b
	or a			;9a7c
	ret nz			;9a7d
	dec hl			;9a7e
	ret			;9a7f
cod_e1:		; 0xE1 y 0xE3: igual, y el ruido en marcha (0xBE1B: bit 0 en el canal 4, bit 2 en los demas)
	pop hl			;9a80
cod_e1b:		; el ruido
	ld a,(0be18h)		;9a81   ; el canal que se toca (un bit)
	cp 008h		;9a84
	ld a,(0be1bh)		;9a86   ; banderas del ruido y de la envolvente del PSG
	jp nz,ruido_otro		;9a89
	set 0,a		;9a8c
	res 1,a		;9a8e
	ld (0be1bh),a		;9a90   ; banderas del ruido y de la envolvente del PSG
	jp modo_psg		;9a93
ruido_otro:		; para los demas
	set 2,a		;9a96
	res 3,a		;9a98
	ld (0be1bh),a		;9a9a   ; banderas del ruido y de la envolvente del PSG
	jp modo_psg		;9a9d
cod_e4:		; 0xE4: el periodo del ruido (5 bits): 0xBE19 en el canal 4, 0xBE1A en los demas
	pop hl			;9aa0
cod_e4b:		; el periodo
	inc hl			;9aa1
	ld a,(hl)			;9aa2
	and 01fh		;9aa3
	ld b,a			;9aa5
	ld a,(0be18h)		;9aa6   ; el canal que se toca (un bit)
	cp 008h		;9aa9
	ld a,b			;9aab
	jp nz,ruido_otro2		;9aac
	ld (0be19h),a		;9aaf   ; el periodo del ruido del canal 4
	ld a,(0be1bh)		;9ab2   ; banderas del ruido y de la envolvente del PSG
	set 0,a		;9ab5
	res 1,a		;9ab7
	ld (0be1bh),a		;9ab9   ; banderas del ruido y de la envolvente del PSG
	ret			;9abc
ruido_otro2:		; 0xBE1A
	ld (0be1ah),a		;9abd   ; el periodo del ruido de los otros
	ld a,(0be1bh)		;9ac0   ; banderas del ruido y de la envolvente del PSG
	set 2,a		;9ac3
	res 3,a		;9ac5
	ld (0be1bh),a		;9ac7   ; banderas del ruido y de la envolvente del PSG
	ret			;9aca
cod_e5:		; 0xE5: la envolvente del PSG: forma (0xBE1C), periodo alto (0xBE1E) y bajo (0xBE1D)
	pop hl			;9acb
cod_e5b:		; la forma
	inc hl			;9acc
	res 3,(ix+00dh)		;9acd   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld a,(hl)			;9ad1
	ld (0be1ch),a		;9ad2   ; la forma de la envolvente (R#13)
	ld de,0be1bh		;9ad5   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;9ad8
	set 5,a		;9ad9
	ld (de),a			;9adb
	jp cod_e6b		;9adc
cod_e6:		; 0xE6: el periodo alto y el bajo de la envolvente
	pop hl			;9adf
cod_e6b:		; el alto
	inc hl			;9ae0
	ld a,(hl)			;9ae1
	ld (0be1eh),a		;9ae2   ; el periodo de la envolvente, alto (R#12)
	ld de,0be1bh		;9ae5   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;9ae8
	set 6,a		;9ae9
	ld (de),a			;9aeb
	jp cod_e7b		;9aec
cod_e7:		; 0xE7: el periodo bajo de la envolvente, y con envolvente
	pop hl			;9aef
cod_e7b:		; el bajo
	inc hl			;9af0
	ld a,(hl)			;9af1
	ld (0be1dh),a		;9af2   ; el periodo de la envolvente, bajo (R#11)
	ld de,0be1bh		;9af5   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;9af8
	set 7,a		;9af9
	ld (de),a			;9afb
	set 2,(ix+00dh)		;9afc   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;9b00
cod_e8:		; 0xE8: sin envolvente
	pop hl			;9b01
cod_e8b:		; fuera
	ld de,0be1bh		;9b02   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;9b05
	and 01fh		;9b06
	ld (de),a			;9b08
	ld a,(ix+00dh)		;9b09   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	and 0f3h		;9b0c
	ld (ix+00dh),a		;9b0e   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;9b11
cod_e9:		; 0xE9: la unidad de tiempo (+0x14)
	pop hl			;9b12
cod_e9b:		; +0x14
	inc hl			;9b13
	ld a,(hl)			;9b14
	ld (ix+014h),a		;9b15   ; la unidad de tiempo
	ret			;9b18
cod_ea:		; 0xEA: el volumen (+0x15, 4 bits bajos) y el fundido del canal (+0x2D, 4 bits altos)
	pop hl			;9b19
cod_eab:		; el dato
	inc hl			;9b1a
	ld a,(hl)			;9b1b
	and 0f0h		;9b1c
	jr z,cod_ea_sin		;9b1e
	rrca			;9b20
	rrca			;9b21
	rrca			;9b22
	rrca			;9b23
	ld (ix+02dh),a		;9b24   ; el fundido del canal
	set 0,(ix+02bh)		;9b27   ; banderas y cuenta del fundido del canal
	jr cod_ea_vol		;9b2b
cod_ea_sin:		; sin fundido del canal
	res 0,(ix+02bh)		;9b2d   ; banderas y cuenta del fundido del canal
cod_ea_vol:		; el volumen
	ld a,(hl)			;9b31
	and 00fh		;9b32
	ld (ix+015h),a		;9b34   ; el volumen del canal
	ret			;9b37
cod_eb:		; 0xEB: la envolvente de volumen: subida (+0x21), bajada (+0x22), pasos (+0x23) y cuando se suelta (+0x24)
	pop hl			;9b38
cod_ebb:		; los datos
	inc hl			;9b39
	ld a,(ix+00fh)		;9b3a   ; banderas de la envolvente de volumen
	and 080h		;9b3d
	ld (ix+00fh),a		;9b3f   ; banderas de la envolvente de volumen
	ld a,(hl)			;9b42
	and 0f0h		;9b43
	rrca			;9b45
	rrca			;9b46
	rrca			;9b47
	rrca			;9b48
	cp 008h		;9b49
	jp nc,cod_eb_baja		;9b4b
	set 2,(ix+00fh)		;9b4e   ; banderas de la envolvente de volumen
cod_eb_baja:		; la subida
	res 3,a		;9b52
	inc a			;9b54
	bit 2,(ix+00fh)		;9b55   ; banderas de la envolvente de volumen
	jp nz,cod_eb_sube		;9b59
	set 1,(ix+00fh)		;9b5c   ; banderas de la envolvente de volumen
cod_eb_sube:		; la bajada
	ld (ix+021h),a		;9b60   ; envolvente: subida
	ld a,(hl)			;9b63
	and 00fh		;9b64
	cp 008h		;9b66
	jp c,cod_eb_pasos		;9b68
	set 4,(ix+00fh)		;9b6b   ; banderas de la envolvente de volumen
cod_eb_pasos:		; pasos y soltar
	res 3,a		;9b6f
	inc a			;9b71
	ld (ix+022h),a		;9b72   ; envolvente: bajada
	inc hl			;9b75
	ld a,(hl)			;9b76
	and 0f0h		;9b77
	rrca			;9b79
	rrca			;9b7a
	rrca			;9b7b
	rrca			;9b7c
	ld (ix+023h),a		;9b7d   ; envolvente: cuantos pasos
	ld a,(hl)			;9b80
	and 00fh		;9b81
	ld (ix+024h),a		;9b83   ; envolvente: cuando se suelta
	set 0,(ix+00fh)		;9b86   ; banderas de la envolvente de volumen
	ret			;9b8a
cod_ec:		; 0xEC: sin envolvente de volumen
	pop hl			;9b8b
cod_ecb:		; fuera
	ld a,(ix+00fh)		;9b8c   ; banderas de la envolvente de volumen
	and 080h		;9b8f
	ld (ix+00fh),a		;9b91   ; banderas de la envolvente de volumen
	ret			;9b94
cod_ed:		; 0xED: al soltar: la bajada (+0x2C) y el volumen (+0x25)
	pop hl			;9b95
	inc hl			;9b96   ; el dato
	ld a,(hl)			;9b97   ; el dato
	and 0f0h		;9b98   ; los 4 bits altos
	rrca			;9b9a
	rrca			;9b9b
	rrca			;9b9c
	rrca			;9b9d
	jp z,cod_ed_sin		;9b9e   ; sin bajada?
	ld (ix+02ch),a		;9ba1   ; la bajada al soltar
	ld a,(hl)			;9ba4   ; los bajos
	and 00fh		;9ba5
	ld (ix+025h),a		;9ba7   ; el volumen al soltar
	set 0,(ix+02bh)		;9baa   ; banderas y cuenta del fundido del canal
	ret			;9bae
cod_ed_sin:		; solo el volumen
	res 0,(ix+02bh)		;9baf   ; banderas y cuenta del fundido del canal
	ld a,(hl)			;9bb3   ; el dato entero
	ld (ix+025h),a		;9bb4   ; el volumen al soltar
	ret			;9bb7
cod_ee:		; 0xEE: desafinado (+0x26)
	pop hl			;9bb8
	inc hl			;9bb9
	ld a,(hl)			;9bba
	ld (ix+026h),a		;9bbb   ; el desafinado
	set 1,(ix+00eh)		;9bbe   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9bc2
cod_ef:		; 0xEF: sin desafinar
	pop hl			;9bc3
	res 1,(ix+00eh)		;9bc4   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9bc8
cod_f0:		; 0xF0: sin vibrato
	pop hl			;9bc9
	ld a,(ix+00eh)		;9bca   ; banderas: vibrato, ligado, lista, desafinado
	and 0e2h		;9bcd
	ld (ix+00eh),a		;9bcf   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9bd2
cod_f1:		; 0xF1: vibrato: cuanto (+0x1C) y cada cuantos cuadros (+0x1B)
	pop hl			;9bd3
cod_f1b:		; los datos
	inc hl			;9bd4
	ld a,(ix+00eh)		;9bd5   ; banderas: vibrato, ligado, lista, desafinado
	or 014h		;9bd8
	ld (ix+00eh),a		;9bda   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(hl)			;9bdd
	and 00fh		;9bde
	ld (ix+01ch),a		;9be0   ; cuanto vibra
	ld a,(hl)			;9be3
	and 0f0h		;9be4
	rrca			;9be6
	rrca			;9be7
	rrca			;9be8
	rrca			;9be9
	ld (ix+01bh),a		;9bea   ; cada cuantos cuadros el vibrato
	ret			;9bed
cod_f2:		; 0xF2: el retraso del vibrato (+0x1A)
	pop hl			;9bee
cod_f2b:		; el dato
	inc hl			;9bef
	ld a,(hl)			;9bf0
	ld (ix+01ah),a		;9bf1   ; el retraso del vibrato
	ld a,(ix+00eh)		;9bf4   ; banderas: vibrato, ligado, lista, desafinado
	or 00ch		;9bf7
	ld (ix+00eh),a		;9bf9   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9bfc
cod_f3:		; 0xF3: sin retraso
	pop hl			;9bfd
cod_f3b:		; fuera
	res 3,(ix+00eh)		;9bfe   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9c02
cod_f4:		; 0xF4: nota ligada: solo frecuencia
	pop hl			;9c03
cod_f4b:		; +0xE bit 6
	set 6,(ix+00eh)		;9c04   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9c08
cod_f5:		; 0xF5: nota ligada: solo volumen
	pop hl			;9c09
	set 5,(ix+00eh)		;9c0a   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9c0e
cod_f6:		; 0xF6: notas normales
	pop hl			;9c0f
	ld a,(ix+00eh)		;9c10   ; banderas: vibrato, ligado, lista, desafinado
	and 09fh		;9c13
	ld (ix+00eh),a		;9c15   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9c18
cod_f7:		; 0xF7 y 0xF8: la prioridad del canal (+1)
	pop hl			;9c19
	inc hl			;9c1a
	ld a,(hl)			;9c1b
	ld (ix+001h),a		;9c1c   ; su prioridad
	ret			;9c1f
cod_f9:		; 0xF9: llamada: salta y guarda la vuelta en +7/+8
	pop hl			;9c20
	call salta_a		;9c21
	ld (ix+007h),e		;9c24   ; la vuelta de la llamada (0xF9)
	ld (ix+008h),d		;9c27   ; la vuelta de la llamada (alto)
	ret			;9c2a
cod_fa:		; 0xFA: vuelve de la llamada
	pop hl			;9c2b
cod_fab:		; la vuelta
	ld l,(ix+007h)		;9c2c   ; la vuelta de la llamada (0xF9)
	ld h,(ix+008h)		;9c2f   ; la vuelta de la llamada (alto)
	ret			;9c32
cod_fb:		; 0xFB: repite n veces (cuenta +5)
	pop hl			;9c33
cod_fbb:		; la cuenta + 1
	inc hl			;9c34
	ld a,(ix+005h)		;9c35   ; la cuenta de la repeticion (0xFB)
	inc a			;9c38
	cp (hl)			;9c39   ; hechas?
	jp z,repe_fin		;9c3a
	ld (ix+005h),a		;9c3d   ; la cuenta de la repeticion (0xFB)
salta_a:		; HL = la direccion del dato - 1
	inc hl			;9c40   ; la direccion
	ld e,(hl)			;9c41
	inc hl			;9c42
	ld d,(hl)			;9c43
	ex de,hl			;9c44   ; a HL
	dec hl			;9c45   ; - 1: el bucle suma 1
	ret			;9c46
repe_fin:		; hechas: sigue
	inc hl			;9c47
repe_fin2:		; la cuenta a 0
	inc hl			;9c48
	ld (ix+005h),000h		;9c49   ; la cuenta de la repeticion (0xFB)
	ret			;9c4d
cod_fc:		; 0xFC: otra repeticion (cuenta +6)
	pop hl			;9c4e
	inc hl			;9c4f
	ld a,(ix+006h)		;9c50   ; la cuenta de la otra repeticion (0xFC)
	inc a			;9c53
	cp (hl)			;9c54
	jp z,repe2_fin		;9c55
	ld (ix+006h),a		;9c58   ; la cuenta de la otra repeticion (0xFC)
	jp salta_a		;9c5b
repe2_fin:		; hechas
	inc hl			;9c5e
	inc hl			;9c5f
	ld (ix+006h),000h		;9c60   ; la cuenta de la otra repeticion (0xFC)
	ret			;9c64
cod_fd:		; 0xFD: salta
	pop hl			;9c65
	jp salta_a		;9c66
cod_fe:		; 0xFE: el modo de nota (+9); el modo 1 guarda +0xE/+0xF en +0x31/+0x32 y los pone a 0; al salir, los recupera
	pop hl			;9c69
cod_feb:		; el dato
	inc hl			;9c6a
	ld b,(ix+009h)		;9c6b   ; el modo de nota (normal, ligada, lista)
	ld a,(hl)			;9c6e
	ld (ix+009h),a		;9c6f   ; el modo de nota (normal, ligada, lista)
	cp 001h		;9c72
	ld a,b			;9c74
	jp z,modo_vuelve		;9c75
	cp 001h		;9c78
	ret nz			;9c7a
	ld a,(ix+00eh)		;9c7b   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+031h),a		;9c7e   ; las banderas guardadas (+0xE)
	ld a,(ix+00fh)		;9c81   ; banderas de la envolvente de volumen
	ld (ix+032h),a		;9c84   ; las banderas guardadas (+0xF)
	xor a			;9c87
	ld (ix+00eh),a		;9c88   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00fh),a		;9c8b   ; banderas de la envolvente de volumen
	ret			;9c8e
modo_vuelve:		; al salir del modo 1, como estaban
	cp 001h		;9c8f
	ret z			;9c91
	ld a,(ix+031h)		;9c92   ; las banderas guardadas (+0xE)
	ld (ix+00eh),a		;9c95   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(ix+032h)		;9c98   ; las banderas guardadas (+0xF)
	ld (ix+00fh),a		;9c9b   ; banderas de la envolvente de volumen
	ret			;9c9e
codigo_d:		; 0xD0-0xDF: tabla 0x9CAF
	and 00fh		;9c9f   ; el indice
	push hl			;9ca1
	ld hl,09cafh		;9ca2   ; la tabla
	add a,a			;9ca5   ; x 2
	ld e,a			;9ca6
	ld d,000h		;9ca7
	add hl,de			;9ca9
	ld e,(hl)			;9caa
	inc hl			;9cab
	ld d,(hl)			;9cac
	ex de,hl			;9cad   ; HL = la rutina
	jp (hl)			;9cae   ; a ella

; ----------------------------------------------------------------------
; DATOS tabla_codigos_d: 16 rutinas de los codigos 0xD0-0xDF
;   0x9caf..0x9ccf  (32 bytes)
DATA_tabla_codigos_d:
	defb 0cfh,09ch,0cfh,09ch,0cfh,09ch,0cfh,09ch,0cfh,09ch,0cfh,09ch,0dah,09ch,0f5h,09ch	; 9caf  ................
	defb 00ch,09dh,016h,09dh,016h,09dh,018h,09dh,01fh,09dh,025h,09dh,016h,09dh,008h,09eh	; 9cbf  ..........%.....

; ======================================================================
; CODIGO 0x9ccf..0x9f50  (641 bytes)
; ======================================================================


cod_d0:		; 0xD0-0xD5: la octava (+0x16 y +0x30) de los 4 bits bajos del codigo
	pop hl			;9ccf
	ld a,(hl)			;9cd0
	and 00fh		;9cd1
	ld (ix+016h),a		;9cd3   ; la octava
	ld (ix+030h),a		;9cd6   ; la octava (copia)
	ret			;9cd9
cod_d6:		; 0xD6: deslizamiento hacia arriba: paso (+0x27) y pasos (+0x28/+0x29)
	pop hl			;9cda
	ld a,(ix+00dh)		;9cdb   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	or 050h		;9cde
	ld (ix+00dh),a		;9ce0   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	res 7,(ix+00dh)		;9ce3   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	inc hl			;9ce7
	ld a,(hl)			;9ce8
	ld (ix+027h),a		;9ce9   ; el paso del deslizamiento
	inc hl			;9cec
	ld a,(hl)			;9ced
	ld (ix+028h),a		;9cee   ; la cuenta del deslizamiento
	ld (ix+029h),a		;9cf1   ; la cuenta del deslizamiento (inicial)
	ret			;9cf4
cod_d7:		; 0xD7: deslizamiento hacia abajo
	pop hl			;9cf5
	ld a,(ix+00dh)		;9cf6   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	or 0d0h		;9cf9
	ld (ix+00dh),a		;9cfb   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	inc hl			;9cfe
	ld a,(hl)			;9cff
	ld (ix+027h),a		;9d00   ; el paso del deslizamiento
	inc hl			;9d03
	ld a,(hl)			;9d04
	ld (ix+028h),a		;9d05   ; la cuenta del deslizamiento
	ld (ix+029h),a		;9d08   ; la cuenta del deslizamiento (inicial)
	ret			;9d0b
cod_d8:		; 0xD8: sin deslizamiento
	pop hl			;9d0c
	ld a,(ix+00dh)		;9d0d   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	and 00fh		;9d10
	ld (ix+00dh),a		;9d12   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;9d15
cod_d9:		; 0xD9, 0xDA y 0xDE: nada
	pop hl			;9d16
	ret			;9d17
cod_db:		; 0xDB: el volumen minimo (+0x2A)
	pop hl			;9d18
	inc hl			;9d19
	ld a,(hl)			;9d1a
	ld (ix+02ah),a		;9d1b   ; el volumen minimo
	ret			;9d1e
cod_dc:		; 0xDC: sin minimo
	pop hl			;9d1f
	xor a			;9d20
	ld (ix+02ah),a		;9d21   ; el volumen minimo
	ret			;9d24
cod_dd:		; 0xDD: la envolvente fraccionaria: como 0xEB y ademas el paso de cada tramo en dieciseisavos (+0x23/+0x24)
	pop hl			;9d25
	inc hl			;9d26
	ld a,(ix+00fh)		;9d27   ; banderas de la envolvente de volumen
	and 080h		;9d2a
	ld (ix+00fh),a		;9d2c   ; banderas de la envolvente de volumen
	ld a,(hl)			;9d2f
	and 0f0h		;9d30
	rrca			;9d32
	rrca			;9d33
	rrca			;9d34
	rrca			;9d35
	cp 008h		;9d36
	jp nc,cod_dd_sube		;9d38
	set 2,(ix+00fh)		;9d3b   ; banderas de la envolvente de volumen
cod_dd_sube:		; la subida
	res 3,a		;9d3f
	inc a			;9d41
	bit 2,(ix+00fh)		;9d42   ; banderas de la envolvente de volumen
	jp nz,cod_dd_baja		;9d46
	set 1,(ix+00fh)		;9d49   ; banderas de la envolvente de volumen
cod_dd_baja:		; la bajada
	ld (ix+021h),a		;9d4d   ; envolvente: subida
	ld a,(hl)			;9d50
	and 00fh		;9d51
	ld (ix+022h),a		;9d53   ; envolvente: bajada
	inc hl			;9d56
	ld a,(hl)			;9d57
	and 0f0h		;9d58
	rrca			;9d5a
	rrca			;9d5b
	rrca			;9d5c
	rrca			;9d5d
	ld (ix+023h),a		;9d5e   ; envolvente: cuantos pasos
	ld a,(hl)			;9d61
	and 00fh		;9d62
	ld (ix+024h),a		;9d64   ; envolvente: cuando se suelta
	ld b,a			;9d67
	ld a,(ix+023h)		;9d68   ; envolvente: cuantos pasos
	sub b			;9d6b
	ld (ix+02fh),a		;9d6c   ; el paso de la fraccion
	ld e,000h		;9d6f
	ld d,000h		;9d71
	ld b,(ix+022h)		;9d73   ; envolvente: bajada
	ld a,(ix+023h)		;9d76   ; envolvente: cuantos pasos
cod_dd_div:		; division por restas
	sub b			;9d79
	jr c,cod_dd_frac		;9d7a
	inc d			;9d7c
	ld (ix+023h),a		;9d7d   ; envolvente: cuantos pasos
	or a			;9d80
	jr z,cod_dd_pon		;9d81
	jr cod_dd_div		;9d83
cod_dd_frac:		; la fraccion
	ld a,b			;9d85
	ld b,(ix+023h)		;9d86   ; envolvente: cuantos pasos
	sub b			;9d89
	rlca			;9d8a
	rlca			;9d8b
	rlca			;9d8c
	rlca			;9d8d
	and 0f0h		;9d8e
	ld (ix+023h),a		;9d90   ; envolvente: cuantos pasos
	ld b,(ix+022h)		;9d93   ; envolvente: bajada
cod_dd_div2:		; division por restas
	sub b			;9d96
	jr c,cod_dd_pon		;9d97
	inc e			;9d99
	ld (ix+023h),a		;9d9a   ; envolvente: cuantos pasos
	or a			;9d9d
	jr z,cod_dd_pon		;9d9e
	jr cod_dd_div2		;9da0
cod_dd_pon:		; +0x23
	ld a,e			;9da2
	or a			;9da3
	jr z,cod_dd_pon2		;9da4
	cpl			;9da6
	and 00fh		;9da7
cod_dd_pon2:		; junto
	ld (ix+023h),a		;9da9   ; envolvente: cuantos pasos
	ld a,d			;9dac
	rlca			;9dad
	rlca			;9dae
	rlca			;9daf
	rlca			;9db0
	and 0f0h		;9db1
	or (ix+023h)		;9db3   ; envolvente: cuantos pasos
	ld (ix+023h),a		;9db6   ; envolvente: cuantos pasos
	ld e,000h		;9db9
	ld d,000h		;9dbb
	ld b,(ix+022h)		;9dbd   ; envolvente: bajada
	ld a,(ix+024h)		;9dc0   ; envolvente: cuando se suelta
cod_dd_div3:		; division por restas
	sub b			;9dc3
	jr c,cod_dd_frac2		;9dc4
	inc d			;9dc6
	ld (ix+024h),a		;9dc7   ; envolvente: cuando se suelta
	or a			;9dca
	jr z,cod_dd_pon3		;9dcb
	jr cod_dd_div3		;9dcd
cod_dd_frac2:		; la fraccion
	ld a,b			;9dcf
	ld b,(ix+024h)		;9dd0   ; envolvente: cuando se suelta
	sub b			;9dd3
	rlca			;9dd4
	rlca			;9dd5
	rlca			;9dd6
	rlca			;9dd7
	and 0f0h		;9dd8
	ld (ix+024h),a		;9dda   ; envolvente: cuando se suelta
	ld b,(ix+022h)		;9ddd   ; envolvente: bajada
cod_dd_div4:		; division por restas
	sub b			;9de0
	jr c,cod_dd_pon3		;9de1
	inc e			;9de3
	ld (ix+024h),a		;9de4   ; envolvente: cuando se suelta
	or a			;9de7
	jr z,cod_dd_pon3		;9de8
	jr cod_dd_div4		;9dea
cod_dd_pon3:		; +0x24
	ld a,e			;9dec
	or a			;9ded
	jr z,cod_dd_pon4		;9dee
	cpl			;9df0
	and 00fh		;9df1
cod_dd_pon4:		; junto
	ld (ix+024h),a		;9df3   ; envolvente: cuando se suelta
	ld a,d			;9df6
	rlca			;9df7
	rlca			;9df8
	rlca			;9df9
	rlca			;9dfa
	and 0f0h		;9dfb
	or (ix+024h)		;9dfd   ; envolvente: cuando se suelta
	ld (ix+024h),a		;9e00   ; envolvente: cuando se suelta
	set 6,(ix+00fh)		;9e03   ; banderas de la envolvente de volumen
	ret			;9e07
cod_df:		; 0xDF: volumen fijo (+0xE bit 7): +0x15 = el codigo - 5
	pop hl			;9e08
	set 7,(ix+00eh)		;9e09   ; banderas: vibrato, ligado, lista, desafinado
	sub 005h		;9e0d
	ld (ix+015h),a		;9e0f   ; el volumen del canal
	ret			;9e12
psg:		; cada cuadro, el PSG: que canal suena por el B (el 2 o el 5) y por el C (el 3 o el 4), el que va mas fuerte (0xBE21); tonos y volumenes, ruido, envolvente y mezclador
	ld hl,0be21h		;9e13   ; que canal suena por el B y por el C
	res 0,(hl)		;9e16
	ld a,(0bd69h)		;9e18   ; canal 3: su prioridad
	ld b,a			;9e1b
	ld a,(0bd9dh)		;9e1c   ; canal 4: su prioridad
	cp b			;9e1f
	jp c,psg_b		;9e20
	set 0,(hl)		;9e23
psg_b:		; el canal B
	res 2,(hl)		;9e25
	ld a,(0bd35h)		;9e27   ; canal 2: su prioridad
	ld b,a			;9e2a
	ld a,(0bdd1h)		;9e2b   ; canal 5: su prioridad
	cp b			;9e2e
	jp c,psg_escribe		;9e2f
	set 2,(hl)		;9e32
psg_escribe:		; todo
	call psg_canales		;9e34
	call psg_ruido		;9e37
	call psg_envolvente		;9e3a
	call psg_mezcla		;9e3d
	ret			;9e40
psg_canales:		; periodo (R#0-5) y volumen (R#8-10): canal A el 1; B el 2 o el 5; C el 3 o el 4
	ld b,000h		;9e41
	ld c,008h		;9e43
	ld hl,0bd0ah		;9e45   ; canal 1: el periodo que se escribe
	call psg_canal		;9e48
	ld hl,0be21h		;9e4b   ; que canal suena por el B y por el C
	bit 2,(hl)		;9e4e
	jp nz,psg_b5		;9e50
	bit 3,(hl)		;9e53
	jp z,psg_b2		;9e55
	res 3,(hl)		;9e58
	ld a,008h		;9e5a
	ld (0bd40h),a		;9e5c   ; canal 2: el volumen que se escribe
psg_b2:		; el 2 por el B
	ld hl,0bd3eh		;9e5f   ; canal 2: el periodo que se escribe
	call psg_canal		;9e62
	jp psg_c		;9e65
psg_b5:		; el 5 por el B
	ld hl,0bddah		;9e68   ; canal 5: el periodo que se escribe
	call psg_canal		;9e6b
psg_c:		; el canal C
	ld hl,0be21h		;9e6e   ; que canal suena por el B y por el C
	bit 0,(hl)		;9e71
	jp nz,psg_c4		;9e73
	bit 1,(hl)		;9e76
	jp z,psg_c3		;9e78
	res 1,(hl)		;9e7b
	ld a,006h		;9e7d
	ld (0bd74h),a		;9e7f   ; canal 3: el volumen que se escribe
psg_c3:		; el 3 por el C
	ld hl,0bd72h		;9e82   ; canal 3: el periodo que se escribe
	call psg_canal		;9e85
	ret			;9e88
psg_c4:		; el 4 por el C
	ld hl,0bda6h		;9e89   ; canal 4: el periodo que se escribe
	call psg_canal		;9e8c
	ret			;9e8f
psg_canal:		; periodo bajo, alto y volumen (no si la envolvente ya esta escrita)
	ld e,(hl)			;9e90   ; el periodo bajo
	ld a,b			;9e91   ; R#0, 2 o 4
	call 08028h		;9e92   ; -> carg2 escribe_psg
	inc hl			;9e95   ; el periodo alto
	inc b			;9e96
	ld e,(hl)			;9e97   ; el periodo alto
	ld a,b			;9e98   ; R#1, 3 o 5
	call 08028h		;9e99   ; -> carg2 escribe_psg
	inc hl			;9e9c   ; el volumen
	ld e,(hl)			;9e9d
	ld a,c			;9e9e   ; R#8, 9 o 10
	inc b			;9e9f
	inc c			;9ea0
	inc hl			;9ea1   ; el modo
	bit 3,(hl)		;9ea2   ; envolvente ya escrita?
	ret nz			;9ea4
	call 08028h		;9ea5   ; -> carg2 escribe_psg | se escribe
	bit 2,(hl)		;9ea8   ; con envolvente...
	ret z			;9eaa
	set 3,(hl)		;9eab   ; ...marcada como escrita
	ret			;9ead
psg_ruido:		; el periodo del ruido (R#6) del canal 4 (0xBE19) o de otro (0xBE1A)
	ld hl,0be1bh		;9eae   ; banderas del ruido y de la envolvente del PSG
	bit 0,(hl)		;9eb1
	jp z,psg_ruido2		;9eb3
	res 0,(hl)		;9eb6
	set 1,(hl)		;9eb8
	ld a,(0be19h)		;9eba   ; el periodo del ruido del canal 4
	ld e,a			;9ebd
	ld a,006h		;9ebe
	call 08028h		;9ec0   ; -> carg2 escribe_psg
	ret			;9ec3
psg_ruido2:		; el de los demas
	bit 1,(hl)		;9ec4   ; ya escrito el del 3?
	ret nz			;9ec6
	bit 2,(hl)		;9ec7   ; el de otro?
	ret z			;9ec9
	res 2,(hl)		;9eca   ; atendido
	set 3,(hl)		;9ecc
	ld a,(0be1ah)		;9ece   ; el periodo del ruido de los otros
	ld e,a			;9ed1
	ld a,006h		;9ed2   ; R#6
	call 08028h		;9ed4   ; -> carg2 escribe_psg
	ret			;9ed7
psg_envolvente:		; la envolvente marcada en 0xBE1B: R#11, R#12 y R#13
	ld hl,0be1bh		;9ed8   ; banderas del ruido y de la envolvente del PSG
	bit 7,(hl)		;9edb   ; el bajo por escribir?
	ret z			;9edd
	res 7,(hl)		;9ede   ; atendido
	ld a,(0be1dh)		;9ee0   ; el periodo de la envolvente, bajo (R#11)
	ld e,a			;9ee3
	ld a,00bh		;9ee4   ; R#11
	call 08028h		;9ee6   ; -> carg2 escribe_psg
	bit 6,(hl)		;9ee9   ; el alto?
	ret z			;9eeb
	res 6,(hl)		;9eec   ; atendido
	ld a,(0be1eh)		;9eee   ; el periodo de la envolvente, alto (R#12)
	ld e,a			;9ef1
	ld a,00ch		;9ef2   ; R#12
	call 08028h		;9ef4   ; -> carg2 escribe_psg
	bit 5,(hl)		;9ef7   ; la forma?
	ret z			;9ef9
	res 5,(hl)		;9efa   ; atendida
	ld a,(0be1ch)		;9efc   ; la forma de la envolvente (R#13)
	ld e,a			;9eff
	ld a,00dh		;9f00   ; R#13
	call 08028h		;9f02   ; -> carg2 escribe_psg
	ret			;9f05
psg_mezcla:		; R#7: tono y ruido de cada canal del PSG segun el modo (+0xD) del canal que suena por el
	ld hl,0bd0dh		;9f06   ; canal 1: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ld a,(hl)			;9f09   ; su modo
	ld hl,09f50h		;9f0a   ; sus bits de R#7
	call tabla_a		;9f0d
	ld b,(hl)			;9f10   ; B
	ld a,(0be21h)		;9f11   ; que canal suena por el B y por el C
	bit 2,a		;9f14   ; el 5 por el B?
	ld hl,0bd41h		;9f16   ; canal 2: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	jp z,psg_mezcla_b		;9f19
	ld hl,0bdddh		;9f1c   ; canal 5: el modo PSG (tono/ruido), la envolvente y el deslizamiento
psg_mezcla_b:		; el B
	ld a,(hl)			;9f1f   ; su modo
	ld hl,09f54h		;9f20   ; sus bits
	call tabla_a		;9f23
	ld c,(hl)			;9f26   ; C
	ld a,(0be21h)		;9f27   ; que canal suena por el B y por el C
	bit 0,a		;9f2a   ; el 4 por el C?
	ld hl,0bd75h		;9f2c   ; canal 3: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	jp z,psg_mezcla_c		;9f2f
	ld hl,0bda9h		;9f32   ; canal 4: el modo PSG (tono/ruido), la envolvente y el deslizamiento
psg_mezcla_c:		; el C
	ld a,(hl)			;9f35   ; su modo
	ld hl,09f58h		;9f36   ; sus bits
	call tabla_a		;9f39
	ld a,(hl)			;9f3c   ; los tres juntos
	or b			;9f3d   ; los tres juntos
	or c			;9f3e
pon_r7:		; R#7 = A (y en 0xBE17)
	ld e,a			;9f3f
	ld (0be17h),a		;9f40   ; el mezclador del PSG (R#7)
	ld a,007h		;9f43
	call 08028h		;9f45   ; -> carg2 escribe_psg
	ret			;9f48
tabla_a:		; HL = HL + (A and 3)
	and 003h		;9f49
	ld e,a			;9f4b
	ld d,000h		;9f4c
	add hl,de			;9f4e
	ret			;9f4f

; ----------------------------------------------------------------------
; DATOS bits_r7: los bits de R#7 por modo (nada, tono, ruido, los dos) de cada
;   canal
;   0x9f50..0x9f5c  (12 bytes)
DATA_bits_r7:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 9f50  ............

; ======================================================================
; CODIGO 0x9f5c..0xa134  (472 bytes)
; ======================================================================


motor:		; EL RUIDO DEL MOTOR en el PSG: con las revoluciones (0xC11A) bajas cada 2 cuadros; los periodos de 4 armonicos (0x9F90, 0xA020) desde 0xC031
	ld hl,0be25h		;9f5c   ; la cuenta de cuadros del motor
	inc (hl)			;9f5f
	ld hl,(0c11ah)		;9f60   ; las revoluciones
	ld a,h			;9f63
	cp 004h		;9f64
	jp nc,motor_paso		;9f66
	cp 003h		;9f69
	jp c,motor_bajas		;9f6b
	ld a,l			;9f6e
	cp 021h		;9f6f
	jp nc,motor_paso		;9f71
motor_bajas:		; cada 2 cuadros
	ld hl,0be24h		;9f74   ; la cuenta del motor a bajas vueltas
	inc (hl)			;9f77
	ld a,(hl)			;9f78
	and 001h		;9f79
	ret nz			;9f7b
motor_paso:		; cada 2 cuadros (0xBE23) se calcula
	ld hl,0be23h		;9f7c   ; la cuenta del motor
	ld a,(hl)			;9f7f
	and 001h		;9f80
	jp nz,motor_cuenta		;9f82
	call motor_periodo		;9f85
	call motor_armonicos		;9f88
motor_cuenta:		; 0xBE23 + 1
	ld hl,0be23h		;9f8b   ; la cuenta del motor
	inc (hl)			;9f8e
	ret			;9f8f
motor_periodo:		; HL = 0x3C0 - revoluciones / 16, por tramos (0xBE31: 0, 1 o 2), sin bajar de 0x110
	xor a			;9f90
	ld (0be31h),a		;9f91   ; el motor: tramo de revoluciones
	ld hl,(0c031h)		;9f94   ; las revoluciones (copia)
	call div16		;9f97
	ld de,003c0h		;9f9a
	ld a,e			;9f9d
	sub l			;9f9e
	ld l,a			;9f9f
	jp nc,motor_periodo2		;9fa0
	dec d			;9fa3
motor_periodo2:		; el alto
	ld a,d			;9fa4   ; el alto...
	sub h			;9fa5   ; ...menos el alto
	jp c,motor_minimo		;9fa6   ; negativo: el minimo
	ld h,a			;9fa9
	ld (0be27h),hl		;9faa   ; el motor: periodo base
	ld a,h			;9fad   ; tramo?
	cp 002h		;9fae
	jp c,motor_medio		;9fb0   ; menos de 0x200
	cp 003h		;9fb3   ; menos de 0x300: nada
	ret c			;9fb5
	jp nz,motor_alto		;9fb6
	ld a,l			;9fb9   ; 0x38E o mas?
	cp 08eh		;9fba
	ret c			;9fbc
motor_alto:		; tramo 1
	ld de,0038eh		;9fbd
	sbc hl,de		;9fc0
	ld de,(0be27h)		;9fc2   ; el motor: periodo base
	add hl,de			;9fc6
	ld a,001h		;9fc7
	ld (0be31h),a		;9fc9   ; el motor: tramo de revoluciones
	ret			;9fcc
motor_medio:		; tramo 2?
	or a			;9fcd
	jp z,motor_medio2		;9fce
	ld a,l			;9fd1
	cp 070h		;9fd2
	ret nc			;9fd4
motor_medio2:		; tramo 2
	ld a,002h		;9fd5
	ld (0be31h),a		;9fd7   ; el motor: tramo de revoluciones
	ld de,00170h		;9fda
	call motor_mezcla		;9fdd
	ld a,h			;9fe0
	or a			;9fe1
	jp z,motor_minimo		;9fe2
	ld a,l			;9fe5
	cp 011h		;9fe6
	ret nc			;9fe8
motor_minimo:		; 0x110
	ld hl,00110h		;9fe9
	ret			;9fec
motor_mezcla:		; HL = (DE - HL) / 2 + 0xBE27
	ex de,hl			;9fed
	sbc hl,de		;9fee
	srl l		;9ff0
	call div2		;9ff2
	ld de,(0be27h)		;9ff5   ; el motor: periodo base
	add hl,de			;9ff9
	ret			;9ffa
div16:		; HL = HL / 16
	srl l		;9ffb   ; los 5 bits bajos fuera
	srl l		;9ffd
	srl l		;9fff
	srl l		;a001
	srl h		;a003
	jp nc,div16b		;a005
	set 4,l		;a008
div16b:		; los bits de H
	srl h		;a00a
	jp nc,div16c		;a00c
	set 5,l		;a00f
div16c:		; los bits de H
	srl h		;a011
	jp nc,div2		;a013
	set 6,l		;a016
div2:		; HL / 2 (la ultima vuelta)
	srl h		;a018
	jp nc,div16_fin		;a01a
	set 7,l		;a01d
div16_fin:		; ya
	ret			;a01f
motor_armonicos:		; 0xBE29 = el periodo; 0xBE2B = x 1 + /16; 0xBE2D = x 2; 0xBE2F = x 3
	ld (0be29h),hl		;a020   ; el motor: periodo 1
motor_armonicos2:		; los cuatro
	call div16		;a023
	ld de,(0be29h)		;a026   ; el motor: periodo 1
	add hl,de			;a02a
	ld (0be2bh),hl		;a02b   ; el motor: periodo 2
	ld de,(0be29h)		;a02e   ; el motor: periodo 1
	ld l,e			;a032
	ld h,d			;a033
	add hl,de			;a034
	ld (0be2dh),hl		;a035   ; el motor: periodo 3
	ld de,(0be29h)		;a038   ; el motor: periodo 1
	add hl,de			;a03c
	ld (0be2fh),hl		;a03d   ; el motor: periodo 4
	ret			;a040
motor_canal1:		; el canal 1 libre en carrera: el motor (periodos alternos 3 y 4 de 0xBE2D/0xBE2F, volumen 11); sin carrera, callado
	ld a,(0c042h)		;a041   ; la carrera en marcha?
	or a			;a044
	jp z,motor_c1_calla		;a045
	call motor_c1_prep		;a048
	call motor_c1_per		;a04b
	jp motor_c1_vol		;a04e
motor_c1_prep:		; la envolvente fuera, prioridad 2, solo tono
	xor a			;a051
	ld (0be1bh),a		;a052   ; banderas del ruido y de la envolvente del PSG
	ld a,002h		;a055
	ld (0bd01h),a		;a057   ; canal 1: su prioridad
	ld (0bd0dh),a		;a05a   ; canal 1: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;a05d
motor_c1_per:		; el periodo
	ld hl,0be23h		;a05e   ; la cuenta del motor
	ld a,(hl)			;a061
	and 001h		;a062
	jp z,motor_c1_per2		;a064
	ld hl,(0be2dh)		;a067   ; el motor: periodo 3
	ld a,l			;a06a
	ld (0bd0ah),a		;a06b   ; canal 1: el periodo que se escribe
	ld a,h			;a06e
	ld (0bd0bh),a		;a06f   ; canal 1: el periodo que se escribe (alto)
	ret			;a072
motor_c1_per2:		; el otro
	ld hl,(0be2fh)		;a073   ; el motor: periodo 4
	ld a,l			;a076
	ld (0bd0ah),a		;a077   ; canal 1: el periodo que se escribe
	ld a,h			;a07a
	ld (0bd0bh),a		;a07b   ; canal 1: el periodo que se escribe (alto)
	ret			;a07e
motor_c1_vol:		; volumen 11
	ld de,0be31h		;a07f   ; el motor: tramo de revoluciones
	ld a,(de)			;a082
	or a			;a083
	jp z,motor_c1_vol2		;a084
	cp 002h		;a087
	jp z,motor_c1_vol3		;a089
	ld hl,0be23h		;a08c   ; la cuenta del motor
	ld a,(hl)			;a08f
	and 001h		;a090
	jp nz,motor_c1_vol2		;a092
	ld a,00bh		;a095
	ld (0bd0ch),a		;a097   ; canal 1: el volumen que se escribe
	ret			;a09a
motor_c1_vol2:		; 11
	ld a,00bh		;a09b
	ld (0bd0ch),a		;a09d   ; canal 1: el volumen que se escribe
	ret			;a0a0
motor_c1_vol3:		; 11
	ld a,00bh		;a0a1
	ld (0bd0ch),a		;a0a3   ; canal 1: el volumen que se escribe
	ret			;a0a6
motor_c1_calla:		; sin carrera: callado
	ld ix,0bd00h		;a0a7   ; el registro del canal 1
	ld (ix+001h),000h		;a0ab   ; su prioridad
	ld (ix+00dh),000h		;a0af   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;a0b3
motor_canal2:		; el canal 2 libre en carrera: el motor (periodos 1 y 2, volumen 9 o 10); sin carrera, callado
	ld a,(0c042h)		;a0b4   ; la carrera en marcha?
	or a			;a0b7
	jp z,motor_c2_calla		;a0b8
	ld a,002h		;a0bb
	ld (0bd35h),a		;a0bd   ; canal 2: su prioridad
	ld (0bd41h),a		;a0c0   ; canal 2: el modo PSG (tono/ruido), la envolvente y el deslizamiento
	call motor_c2_per		;a0c3
	jp motor_c2_vol		;a0c6
motor_c2_per:		; el periodo
	ld hl,0be23h		;a0c9   ; la cuenta del motor
	ld a,(hl)			;a0cc
	and 001h		;a0cd
	jp z,motor_c2_per2		;a0cf
	ld hl,(0be29h)		;a0d2   ; el motor: periodo 1
	ld a,l			;a0d5
	ld (0bd3eh),a		;a0d6   ; canal 2: el periodo que se escribe
	ld a,h			;a0d9
	ld (0bd3fh),a		;a0da   ; canal 2: el periodo que se escribe (alto)
	ret			;a0dd
motor_c2_per2:		; el otro
	ld hl,(0be2bh)		;a0de   ; el motor: periodo 2
	ld a,l			;a0e1
	ld (0bd3eh),a		;a0e2   ; canal 2: el periodo que se escribe
	ld a,h			;a0e5
	ld (0bd3fh),a		;a0e6   ; canal 2: el periodo que se escribe (alto)
	ret			;a0e9
motor_c2_vol:		; el volumen
	ld de,0be31h		;a0ea   ; el motor: tramo de revoluciones
	ld a,(de)			;a0ed
	or a			;a0ee
	jp z,motor_c2_vol2		;a0ef
	cp 002h		;a0f2
	jp z,motor_c2_vol3		;a0f4
	ld hl,0be23h		;a0f7   ; la cuenta del motor
	ld a,(hl)			;a0fa
	and 001h		;a0fb
	jp nz,motor_c2_vol2		;a0fd
	ld a,009h		;a100
	ld (0bd40h),a		;a102   ; canal 2: el volumen que se escribe
	ret			;a105
motor_c2_vol2:		; 10
	ld a,00ah		;a106
	ld (0bd40h),a		;a108   ; canal 2: el volumen que se escribe
	ret			;a10b
motor_c2_vol3:		; 9
	ld a,009h		;a10c
	ld (0bd40h),a		;a10e   ; canal 2: el volumen que se escribe
	ret			;a111
motor_c2_calla:		; callado
	ld ix,0bd34h		;a112   ; el registro del canal 2
	ld (ix+001h),000h		;a116   ; su prioridad
	ld (ix+00dh),000h		;a11a   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;a11e
canal3_calla:		; el canal 3 libre: sin carrera, callado (en carrera, nada)
	ld a,(0c042h)		;a11f   ; la carrera en marcha?
	or a			;a122
	jp z,canal3_calla2		;a123
	ret			;a126
canal3_calla2:		; callado
	ld ix,0bd68h		;a127   ; el registro del canal 3
	ld (ix+001h),000h		;a12b   ; su prioridad
	ld (ix+00dh),000h		;a12f   ; el modo PSG (tono/ruido), la envolvente y el deslizamiento
	ret			;a133

; ----------------------------------------------------------------------
; DATOS partituras: las listas de notas y las partituras de los canales
;   0xa134..0xa85d  (1833 bytes)
DATA_partituras:
	defb 048h,0a1h,04fh,0a1h,05ch,0a1h,071h,0a1h,08ah,0a1h,0a2h,0a1h,0bbh,0a1h,0d4h,0a1h	; a134  H.O.\.q.........
	defb 0efh,0a1h,00ch,0a2h,0e1h,001h,0e4h,000h,007h,005h,0ffh,0e3h,001h,0e4h,000h,08ah	; a144  ................
	defb 000h,0e1h,004h,006h,005h,004h,003h,0ffh,0e1h,001h,0e4h,014h,007h,0e2h,001h,072h	; a154  ...............r
	defb 000h,0e1h,002h,0e4h,010h,003h,002h,0e1h,001h,0e4h,006h,002h,0ffh,0e2h,001h,0e5h	; a164  ................
	defb 00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h,006h,005h,004h,003h	; a174  ..B.............
	defb 002h,002h,001h,001h,000h,0ffh,0e2h,002h,0e5h,009h,000h,0d0h,0a2h,080h,0e1h,002h	; a184  ................
	defb 0e4h,007h,006h,0e1h,001h,0e4h,003h,005h,004h,003h,002h,001h,000h,0ffh,0e2h,001h	; a194  ................
	defb 0a1h,02ah,091h,04ah,081h,055h,071h,060h,061h,06ah,051h,075h,041h,080h,031h,08ah	; a1a4  .*.J.Uq`ajQuA.1.
	defb 021h,095h,011h,0a0h,001h,0b0h,0ffh,0e2h,001h,0b1h,05ah,091h,080h,081h,08ah,071h	; a1b4  !.........Z....q
	defb 095h,061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h,021h,0cah,011h,0d5h,001h,0e0h,0ffh	; a1c4  .a.Q.A.1.!......
	defb 0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h,061h,0eah,051h,0f5h	; a1d4  ..........q.a.Q.
	defb 042h,000h,032h,00ah,022h,015h,012h,020h,002h,030h,0ffh,0e2h,001h,0c1h,0e0h,0b2h	; a1e4  B.2.".. .0......
	defb 010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h,045h,052h,050h,042h,05ah,032h	; a1f4  ....%.0r:bERPBZ2
	defb 065h,022h,070h,012h,07ah,002h,085h,0ffh,0e2h,001h,0e5h,009h,001h,0a0h,094h,050h	; a204  e"p.z..........P
	defb 096h,000h,097h,000h,098h,000h,0ffh,0ffh,0feh,001h,0eah,00fh,0e9h,001h,0d1h,0ebh	; a214  ................
	defb 001h,088h,004h,074h,044h,074h,0ebh,001h,023h,0d0h,009h,0ffh,0ffh,0feh,002h,0eeh	; a224  ...tDt..#.......
	defb 001h,0e0h,002h,0e2h,001h,072h,010h,071h,07eh,071h,008h,070h,0c0h,060h,084h,060h	; a234  .....r.q~q.p.`.`
	defb 064h,060h,05eh,062h,010h,061h,07eh,061h,008h,060h,0c0h,050h,084h,050h,064h,050h	; a244  d`^b.a~a.`.P.PdP
	defb 05eh,010h,011h,032h,010h,031h,07eh,021h,008h,020h,0c0h,010h,084h,010h,064h,010h	; a254  ^..2.1~!. ....d.
	defb 05eh,0ffh,0feh,002h,0e2h,001h,092h,010h,0a1h,07eh,0b1h,008h,0a0h,0c0h,090h,084h	; a264  ^........~......
	defb 080h,064h,070h,05eh,091h,008h,0a0h,0bfh,0b0h,084h,090h,060h,070h,042h,060h,032h	; a274  .dp^.......`pB`2
	defb 050h,02fh,010h,011h,061h,008h,060h,0bfh,050h,084h,050h,060h,040h,042h,030h,032h	; a284  P/..a.`.P.P`@B02
	defb 020h,02fh,0ffh,0feh,002h,0f9h,0a3h,0a2h,0ffh,0feh,002h,0f9h,0c0h,0a2h,0ffh,0e0h	; a294   /..............
	defb 001h,0e2h,003h,080h,0beh,080h,061h,090h,020h,0f4h,010h,015h,013h,0f6h,050h,020h	; a2a4  ......a. .....P
	defb 0f4h,010h,015h,013h,0f6h,030h,020h,0f4h,010h,015h,013h,0fah,0e2h,003h,0c0h,0bah	; a2b4  .....0 .........
	defb 0c0h,05dh,050h,080h,050h,040h,090h,052h,090h,040h,020h,080h,0f4h,040h,052h,040h	; a2c4  .]P.P@.R.@ ..@R@
	defb 0f6h,000h,080h,0f4h,040h,052h,040h,0f6h,0e0h,001h,0fah,0feh,002h,0eeh,002h,0e2h	; a2d4  ....@R@.........
	defb 002h,072h,010h,071h,07eh,081h,008h,080h,0c0h,070h,084h,010h,011h,052h,010h,051h	; a2e4  .r.q~....p...R.Q
	defb 07eh,051h,008h,050h,0c0h,010h,011h,040h,084h,010h,011h,042h,010h,041h,07eh,041h	; a2f4  ~Q.P...@...B.A~A
	defb 008h,030h,0c0h,030h,084h,010h,011h,032h,010h,021h,07eh,021h,008h,010h,0c0h,010h	; a304  .0.0...2.!~!....
	defb 084h,0ffh,0feh,002h,0e0h,001h,0e2h,002h,0a1h,008h,0a0h,0bfh,0b0h,084h,0b0h,060h	; a314  ...............`
	defb 0a0h,042h,010h,011h,081h,008h,080h,0bfh,070h,084h,070h,060h,060h,042h,010h,011h	; a324  .B......p.p``B..
	defb 061h,008h,060h,0bfh,050h,084h,050h,060h,050h,042h,010h,011h,041h,008h,040h,0bfh	; a334  a.`.P.P`PB..A.@.
	defb 030h,084h,030h,060h,020h,042h,0ffh,0feh,002h,0e3h,001h,0e4h,010h,047h,080h,0e4h	; a344  0.0` B.......G..
	defb 00ah,096h,080h,0e4h,00eh,087h,000h,048h,000h,0ffh,0feh,002h,0e3h,001h,0e4h,01fh	; a354  .......H........
	defb 090h,02fh,0e4h,01eh,090h,032h,0e4h,01dh,090h,02eh,0e4h,01ch,090h,02fh,0e4h,01bh	; a364  ./...2......./..
	defb 090h,02eh,0feh,002h,0e3h,001h,0e4h,019h,070h,029h,0e4h,018h,0a0h,030h,0e4h,017h	; a374  ........p)...0..
	defb 090h,02dh,0e4h,018h,070h,02bh,0e4h,017h,080h,02dh,0e4h,016h,070h,029h,0e4h,015h	; a384  .-..p+...-..p)..
	defb 0a0h,030h,0e4h,014h,090h,02dh,0e4h,013h,070h,02bh,0e4h,012h,080h,02dh,0e4h,011h	; a394  .0...-..p+...-..
	defb 070h,029h,0e4h,010h,0a0h,030h,0e4h,00fh,090h,02dh,0e4h,00eh,070h,02bh,0e4h,00dh	; a3a4  p)...0...-..p+..
	defb 080h,02dh,0ffh,0feh,002h,0e2h,001h,083h,090h,090h,02fh,090h,031h,090h,02eh,090h	; a3b4  .-......../.1...
	defb 02fh,090h,02eh,090h,02fh,0feh,002h,0e2h,001h,080h,029h,080h,030h,080h,02dh,080h	; a3c4  /.../.....).0.-.
	defb 02bh,080h,02dh,080h,029h,080h,030h,080h,02dh,080h,02bh,080h,02dh,080h,029h,080h	; a3d4  +.-.).0.-.+.-.).
	defb 030h,080h,02dh,080h,02bh,0ffh,0ffh,0feh,002h,0e3h,001h,0e4h,000h,0a0h,096h,0e4h	; a3e4  0.-.+...........
	defb 011h,0a0h,0c9h,0a1h,030h,090h,089h,000h,000h,0e4h,000h,080h,03bh,0e4h,011h,080h	; a3f4  ....0...........
	defb 04eh,080h,062h,070h,027h,000h,000h,0e4h,000h,070h,03bh,0e4h,011h,070h,04eh,070h	; a404  N.bp'....p...pNp
	defb 062h,060h,027h,000h,000h,0e4h,000h,060h,03bh,0e4h,011h,060h,04eh,060h,062h,050h	; a414  b`'....`...`N`bP
	defb 027h,000h,000h,0e4h,000h,040h,03bh,0e4h,011h,040h,04eh,040h,062h,030h,027h,000h	; a424  '....@...@N@b0'.
	defb 000h,0e4h,000h,030h,03bh,0e4h,011h,030h,04eh,030h,062h,020h,027h,000h,000h,0e4h	; a434  ...0...0N0b '...
	defb 000h,020h,03bh,0e4h,011h,020h,04eh,020h,062h,000h,027h,000h,000h,0ffh,0feh,002h	; a444  . ... N b.'.....
	defb 0e2h,001h,0c2h,0f0h,0c3h,0f0h,0b5h,0f0h,0b2h,0b0h,0c3h,0b0h,0c4h,0b0h,000h,000h	; a454  ................
	defb 0c2h,000h,0b3h,000h,0b4h,000h,0b5h,000h,092h,008h,0a3h,008h,0a4h,008h,0a5h,008h	; a464  ................
	defb 082h,000h,092h,0a0h,093h,040h,093h,0e0h,094h,080h,095h,020h,072h,000h,083h,000h	; a474  .....@..... r...
	defb 084h,000h,085h,000h,072h,008h,073h,008h,074h,008h,075h,008h,063h,000h,064h,000h	; a484  ....r.s.t.u.c.d.
	defb 065h,000h,042h,008h,043h,008h,044h,008h,045h,008h,032h,000h,033h,000h,034h,000h	; a494  e.B.C.D.E.2.3.4.
	defb 035h,000h,0ffh,0feh,002h,0e2h,001h,080h,0b9h,090h,0b0h,090h,0a1h,080h,09ah,080h	; a4a4  5...............
	defb 098h,070h,090h,070h,08eh,000h,000h,0fbh,002h,0abh,0a4h,080h,0b9h,080h,0b0h,080h	; a4b4  .p.p............
	defb 0a1h,070h,09ah,070h,098h,070h,090h,060h,08eh,000h,000h,060h,0b9h,060h,0b0h,060h	; a4c4  .p.p.p.`...`.`.`
	defb 0a1h,050h,09ah,050h,098h,040h,090h,040h,08eh,000h,000h,040h,0b9h,040h,0b0h,040h	; a4d4  .P.P.@.@...@.@.@
	defb 0a1h,030h,09ah,030h,098h,030h,090h,030h,08eh,000h,000h,030h,0b9h,030h,0b0h,030h	; a4e4  .0.0.0.0...0.0.0
	defb 0a1h,020h,09ah,020h,098h,020h,090h,010h,08eh,000h,000h,0fbh,002h,0efh,0a4h,0ffh	; a4f4  . . . ..........
	defb 0feh,002h,0e2h,001h,093h,000h,095h,070h,0e1h,002h,0e4h,018h,009h,0e4h,009h,009h	; a504  .......p........
	defb 0e4h,007h,009h,0e2h,001h,096h,000h,093h,040h,095h,080h,0e1h,002h,0e4h,00eh,009h	; a514  ........@.......
	defb 0e3h,004h,0e4h,01fh,080h,026h,080h,025h,080h,024h,080h,023h,080h,022h,080h,021h	; a524  .....&.%.$.#.".!
	defb 080h,020h,080h,01fh,080h,01eh,0e3h,003h,030h,026h,030h,025h,030h,024h,030h,023h	; a534  . ......0&0%0$0#
	defb 030h,022h,030h,021h,030h,020h,030h,01fh,030h,01eh,0ffh,0feh,002h,0e3h,002h,0e4h	; a544  0"0!0 0.0.......
	defb 01dh,080h,01eh,080h,01fh,080h,020h,080h,021h,080h,022h,080h,023h,080h,024h,070h	; a554  ...... .!.".#.$p
	defb 025h,070h,026h,070h,027h,070h,028h,070h,029h,070h,02ah,070h,02bh,070h,02ch,070h	; a564  %p&p'p(p)p*p+p,p
	defb 02dh,070h,02eh,060h,02fh,060h,030h,060h,031h,060h,032h,060h,033h,050h,034h,050h	; a574  -p.`/`0`1`2`3P4P
	defb 035h,050h,036h,050h,037h,050h,038h,050h,039h,050h,03ah,050h,03bh,050h,03ch,040h	; a584  5P6P7P8P9P:P.P<@
	defb 03dh,040h,03eh,040h,03fh,0ffh,0ffh,0feh,002h,0e2h,001h,061h,03bh,071h,03ch,071h	; a594  =@>@?......a.q<q
	defb 03dh,081h,03eh,081h,03fh,0e2h,003h,091h,040h,091h,046h,0a1h,050h,0a1h,050h,0b1h	; a5a4  =.>.?...@.F.P.P.
	defb 060h,0a1h,080h,091h,081h,091h,080h,081h,081h,081h,080h,071h,081h,071h,080h,061h	; a5b4  `..........q.q.a
	defb 080h,061h,080h,051h,080h,0e2h,00ah,031h,080h,0ffh,0feh,002h,0eeh,004h,0e2h,001h	; a5c4  .a.Q...1........
	defb 000h,000h,051h,03bh,061h,03ch,071h,03dh,081h,03eh,091h,03fh,0e2h,003h,0a1h,040h	; a5d4  ..Q.a<q=.>.?...@
	defb 0a1h,046h,0a1h,050h,0b1h,060h,0b1h,070h,0b1h,080h,0a1h,081h,091h,080h,081h,081h	; a5e4  .F.P.`.p........
	defb 071h,080h,061h,081h,051h,080h,041h,080h,031h,080h,021h,080h,0e2h,00ah,021h,080h	; a5f4  q.a.Q.A.1.!...!.
	defb 0ffh,0feh,002h,0e3h,001h,0e4h,019h,090h,029h,0e4h,018h,080h,030h,0e4h,017h,090h	; a604  ........)...0...
	defb 02dh,0e4h,016h,0a0h,02bh,0e4h,015h,090h,02dh,0e4h,014h,090h,02ch,0e4h,013h,090h	; a614  -...+...-...,...
	defb 02fh,0e4h,012h,090h,028h,0fbh,003h,009h,0a6h,0e4h,011h,070h,029h,0e4h,010h,080h	; a624  /...(......p)...
	defb 030h,0e4h,00fh,080h,02dh,0e4h,00eh,070h,02bh,0e4h,00dh,070h,02dh,0e4h,00ch,070h	; a634  0...-..p+..p-..p
	defb 02ch,0e4h,00bh,070h,02fh,0e4h,00ah,060h,028h,0e4h,009h,060h,029h,0e4h,008h,060h	; a644  ,..p/..`(..`)..`
	defb 030h,0e4h,007h,060h,02dh,0e4h,006h,060h,02bh,0e4h,005h,060h,02dh,0e4h,004h,060h	; a654  0..`-..`+..`-..`
	defb 02ch,0e4h,003h,040h,02fh,0e4h,002h,040h,028h,0e4h,009h,040h,029h,0e4h,008h,040h	; a664  ,..@/..@(..@)..@
	defb 030h,0e4h,007h,040h,02dh,0e4h,006h,040h,02bh,0e4h,005h,040h,02dh,0e4h,004h,030h	; a674  0..@-..@+..@-..0
	defb 02ch,0e4h,003h,030h,02fh,0e4h,002h,030h,028h,0e4h,009h,030h,029h,0e4h,008h,030h	; a684  ,..0/..0(..0)..0
	defb 030h,0e4h,007h,030h,02dh,0e4h,006h,030h,02bh,0ffh,0feh,002h,0e2h,001h,084h,080h	; a694  0..0-..0+.......
	defb 0a0h,04eh,0a0h,058h,0a0h,054h,0a0h,052h,090h,057h,090h,05ah,090h,056h,090h,04eh	; a6a4  .N.X.T.R.W.Z.V.N
	defb 090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h,056h,0fbh,002h,0b2h,0a6h	; a6b4  .X.T.R.W.Z.V....
	defb 090h,04eh,090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h,056h,070h,04eh	; a6c4  .N.X.T.R.W.Z.VpN
	defb 070h,058h,070h,054h,060h,052h,060h,057h,060h,05ah,060h,056h,040h,04eh,040h,058h	; a6d4  pXpT`R`W`Z`V@N@X
	defb 040h,054h,040h,052h,040h,057h,040h,05ah,040h,056h,020h,04eh,020h,058h,020h,054h	; a6e4  @T@R@W@Z@V N X T
	defb 020h,052h,020h,057h,020h,05ah,020h,056h,0ffh,0feh,002h,0f9h,00dh,0a7h,0ffh,0feh	; a6f4   R W Z V........
	defb 002h,0eeh,003h,0e0h,001h,0f9h,00dh,0a7h,0ffh,0e2h,001h,0a1h,003h,0a1h,002h,0a1h	; a704  ................
	defb 002h,0a1h,003h,0a1h,002h,0a1h,001h,091h,001h,091h,001h,091h,001h,091h,000h,091h	; a714  ................
	defb 002h,091h,001h,081h,000h,081h,002h,081h,000h,081h,001h,081h,000h,081h,001h,071h	; a724  ...............q
	defb 001h,071h,001h,071h,000h,071h,001h,071h,001h,071h,000h,061h,000h,060h,0feh,061h	; a734  .q.q.q.q.q.a.`.a
	defb 001h,061h,000h,061h,002h,060h,0feh,051h,001h,051h,001h,051h,000h,050h,0feh,051h	; a744  .a.a.`.Q.Q.Q.P.Q
	defb 000h,051h,000h,0fah,0ffh,0feh,002h,0f9h,069h,0a7h,0ffh,0feh,002h,0eeh,002h,0e0h	; a754  .Q......i.......
	defb 001h,0f9h,069h,0a7h,0ffh,0e2h,002h,090h,081h,090h,081h,090h,080h,080h,081h,080h	; a764  ..i.............
	defb 080h,080h,081h,070h,080h,070h,081h,070h,080h,060h,081h,060h,080h,060h,080h,050h	; a774  ...p.p.p.`.`.`.P
	defb 080h,050h,080h,050h,080h,050h,07fh,050h,080h,050h,080h,050h,080h,040h,07fh,040h	; a784  .P.P.P.P.P.P.@.@
	defb 080h,040h,07fh,040h,080h,040h,07fh,040h,080h,040h,080h,0fah,0ffh,0feh,002h,0e2h	; a794  .@.@.@.@.@......
	defb 003h,071h,039h,081h,03ah,081h,03bh,081h,03ch,091h,03dh,091h,03eh,091h,03fh,0e2h	; a7a4  .q9.:...<.=.>.?.
	defb 003h,0a1h,040h,0a1h,046h,0b1h,050h,0b1h,050h,0c1h,060h,0b1h,080h,0a1h,081h,0a1h	; a7b4  ..@.F.P.P.`.....
	defb 080h,091h,081h,091h,080h,081h,081h,081h,080h,071h,080h,071h,080h,061h,080h,0e2h	; a7c4  .........q.q.a..
	defb 00ah,041h,080h,0ffh,0feh,002h,0eeh,004h,0e2h,003h,000h,000h,061h,039h,071h,03ah	; a7d4  .A..........a9q:
	defb 071h,03bh,071h,03ch,081h,03dh,081h,03eh,081h,03fh,0e2h,003h,091h,040h,0a1h,046h	; a7e4  q.q<.=.>.?...@.F
	defb 0b1h,050h,0c1h,060h,0c1h,070h,0c1h,080h,0b1h,081h,0a1h,080h,091h,081h,081h,080h	; a7f4  .P.`.p..........
	defb 071h,081h,061h,080h,051h,080h,041h,080h,031h,080h,0e2h,00ah,031h,080h,0ffh,0feh	; a804  q.a.Q.A.1...1...
	defb 002h,0e2h,001h,0a3h,000h,0a5h,070h,0e1h,002h,0e4h,018h,00ah,0e4h,009h,00ah,0e4h	; a814  ......p.........
	defb 007h,00ah,0e2h,001h,0a6h,000h,0a3h,040h,0a5h,080h,0e1h,002h,0e4h,00eh,00ah,0e3h	; a824  .......@........
	defb 004h,0e4h,01fh,090h,026h,090h,025h,090h,024h,090h,023h,090h,022h,090h,021h,090h	; a834  ....&.%.$.#.".!.
	defb 020h,090h,01fh,090h,01eh,0e3h,003h,040h,026h,040h,025h,040h,024h,040h,023h,040h	; a844   ......@&@%@$@#@
	defb 022h,040h,021h,040h,020h,040h,01fh,040h,01eh	; a854  "@!@ @.@.

; ----------------------------------------------------------------------
; DATOS cabeceras: la tabla de los sonidos (0xA85D) y sus cabeceras
;   0xa85d..0xaa00  (419 bytes)
DATA_cabeceras:
	defb 0ffh,0ffh,09fh,0a8h,0adh,0a8h,0b9h,0a8h,0c1h,0a8h,0c9h,0a8h,0d1h,0a8h,0d9h,0a8h	; a85d  ................
	defb 04fh,0a9h,04fh,0a9h,04fh,0a9h,04fh,0a9h,0e1h,0a8h,0e9h,0a8h,0f1h,0a8h,04fh,0a9h	; a86d  O.O.O.O.......O.
	defb 0f9h,0a8h,0fdh,0a8h,003h,0a9h,019h,0a9h,01fh,0a9h,025h,0a9h,02bh,0a9h,02fh,0a9h	; a87d  ..........%.+./.
	defb 033h,0a9h,037h,0a9h,009h,0a9h,00dh,0a9h,011h,0a9h,03dh,0a9h,043h,0a9h,049h,0a9h	; a88d  3.7.......=.C.I.
	defb 0abh,0a8h,0f8h,0feh,01bh,0a2h,01bh,0a2h,01bh,0a2h,01bh,0a2h,01bh,0a2h,000h,001h	; a89d  ................
	defb 0f8h,0feh,01ch,0a2h,030h,0a2h,030h,0a2h,01bh,0a2h,01bh,0a2h,0e0h,016h,000h,0aah	; a8ad  ....0.0.........
	defb 00ch,0abh,021h,0ach,0e0h,016h,08fh,0adh,068h,0abh,000h,0aah,0e0h,016h,041h,0b1h	; a8bd  ..!.....h.....A.
	defb 02fh,0b0h,06fh,0afh,0e0h,016h,0d3h,0adh,0d9h,0abh,000h,0aah,0e0h,050h,000h,0aah	; a8cd  /.o..........P..
	defb 0a0h,0abh,070h,0adh,0e0h,050h,0a3h,0aeh,0a0h,0afh,0c6h,0b0h,0e0h,050h,000h,0aah	; a8dd  ..p..P.......P..
	defb 0d4h,0aah,087h,0ach,0e0h,050h,07ch,0adh,02ah,0aeh,0fah,0aeh,008h,020h,066h,0a2h	; a8ed  .....P|.*.... f.
	defb 018h,020h,097h,0a2h,09dh,0a2h,018h,020h,0dfh,0a2h,016h,0a3h,010h,002h,04bh,0a3h	; a8fd  . ..... ......K.
	defb 010h,002h,04bh,0a3h,0e0h,030h,0a1h,0a7h,0d8h,0a7h,013h,0a8h,018h,010h,05eh,0a3h	; a90d  ..K..0........^.
	defb 0b7h,0a3h,0c0h,030h,0ebh,0a3h,052h,0a4h,0c0h,030h,0ebh,0a3h,052h,0a4h,010h,001h	; a91d  ...0..R..0..R...
	defb 0a7h,0a4h,010h,020h,004h,0a5h,010h,020h,04fh,0a5h,018h,008h,09bh,0a5h,0ceh,0a5h	; a92d  ... ... O.......
	defb 018h,028h,005h,0a6h,09eh,0a6h,018h,030h,0fdh,0a6h,003h,0a7h,018h,030h,059h,0a7h	; a93d  .(.....0.....0Y.
	defb 05fh,0a7h,010h,001h,05eh,0a8h,060h,034h,060h,035h,060h,036h,060h,037h,060h,038h	; a94d  _...^.`4`5`6`7`8
	defb 060h,039h,060h,03ah,060h,03bh,060h,03ch,050h,03dh,050h,03eh,050h,03fh,0ffh,0feh	; a95d  `9`:`.`<P=P>P?..
	defb 002h,0e2h,002h,092h,0a0h,092h,0b0h,092h,0d0h,092h,0f0h,093h,000h,093h,020h,093h	; a96d  .............. .
	defb 040h,093h,060h,093h,080h,093h,0a0h,093h,0c0h,093h,0e0h,094h,060h,094h,0e0h,095h	; a97d  @.`.........`...
	defb 060h,095h,0d0h,062h,0a0h,062h,0b0h,062h,0d0h,062h,0f0h,063h,000h,063h,020h,063h	; a98d  `..b.b.b.b.c.c c
	defb 040h,063h,060h,063h,080h,063h,0a0h,063h,0c0h,063h,0e0h,064h,060h,064h,0e0h,065h	; a99d  @c`c.c.c.c.d`d.e
	defb 060h,065h,0d0h,0ffh,0feh,002h,0e2h,001h,061h,03bh,071h,03ch,071h,03dh,081h,03eh	; a9ad  `e......a.q<q=.>
	defb 081h,03fh,0e2h,003h,091h,040h,091h,046h,0a1h,050h,0a1h,050h,0b1h,060h,0a1h,080h	; a9bd  .?...@.F.P.P.`..
	defb 091h,081h,091h,080h,081h,081h,081h,080h,071h,081h,071h,080h,061h,080h,061h,080h	; a9cd  ........q.q.a.a.
	defb 051h,080h,0e2h,00ah,031h,080h,0ffh,0feh,002h,0eeh,004h,0e2h,001h,000h,000h,051h	; a9dd  Q...1..........Q
	defb 03bh,061h,03ch,071h,03dh,081h,03eh,091h,03fh,0e2h,003h,0a1h,040h,0a1h,046h,0a1h	; a9ed  .a<q=.>.?...@.F.
	defb 050h,0b1h,060h	; a9fd
