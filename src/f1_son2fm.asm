; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - son2fm (se ejecuta en 0x9000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x92ce  (718 bytes)
; ======================================================================


entrada_inicia:		; 0x9000: prepara el sonido (0x9026)
	jp inicia		;9000
entrada_pide:		; 0x9003: pide el sonido A (0x9017)
	jp pide		;9003
entrada_cuadro:		; 0x9006, una vez por cuadro: atiende lo pedido (0x912C), la espera 0xC0A6 y toca los 10 canales (0x934E)
	call atiende_cola		;9006
	call baja_c0a6		;9009
	jp toca		;900c
baja_c0a6:		; 0xC0A6 - 1 si no es 0 (una espera tras pedir el sonido 1)
	ld hl,0c0a6h		;900f   ; la espera tras el sonido 1
	ld a,(hl)			;9012
	and a			;9013
	ret z			;9014   ; ya en 0
	dec (hl)			;9015
	ret			;9016
pide:		; A = el sonido; el 1 pone ademas 0xC0A6 = 2; se mete en la cola (0x9113)
	cp 001h		;9017   ; el 1?
	jp nz,a_la_cola		;9019
	ld a,002h		;901c   ; espera de 2 cuadros
	ld (0c0a6h),a		;901e   ; la espera tras el sonido 1
	ld a,001h		;9021
	jp a_la_cola		;9023
inicia:		; PSG R#7 = 0xBF (0xBECB); con 0xC062 = 2 o 3 abre la ranura del cartucho FM en la pagina 1 y escribe 0x11 o 0x10 en 0x7FF6 (activa sus puertos); borra las variables (0xBD00-0xBFFF), prepara el OPLL y vuelve la RAM a la pagina 1
	ld a,0bfh		;9026   ; los tonos del PSG apagados...
	ld (0becbh),a		;9028   ; el mezclador del PSG (R#7)
	ld e,a			;902b
	ld a,007h		;902c
	call 08028h		;902e   ; -> carg2 escribe_psg | -> R#7
	ld a,(0c062h)		;9031   ; 0xC062: que FM hay
	cp 001h		;9034
	jr z,L_905C		;9036
	cp 002h		;9038
	jr z,L_904F		;903a
	cp 003h		;903c
	jr nz,L_905C		;903e
	ld a,(0befah)		;9040   ; la ranura del FM...
	ld h,040h		;9043
	call 00024h		;9045   ; BIOS ENASLT - Switches to specified slot and page definitively | ...en la pagina 1
	ld a,010h		;9048   ; 0x10 en 0x7FF6
	ld (07ff6h),a		;904a   ; el registro del cartucho FM
	jr L_905C		;904d
L_904F:
	ld a,(0befah)		;904f   ; la ranura del cartucho FM
	ld h,040h		;9052
	call 00024h		;9054   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,011h		;9057   ; 0x11 en 0x7FF6
	ld (07ff6h),a		;9059   ; el registro del cartucho FM
L_905C:
	call borra_vars		;905c   ; las variables a 0
	call opll_ritmo		;905f   ; ritmo
	call opll_apaga		;9062   ; notas apagadas
	call opll_silencio		;9065   ; instrumentos y volumenes
	ld a,(0f342h)		;9068   ; la RAM otra vez en la pagina 1
	ld h,040h		;906b
	call 00024h		;906d   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;9070
opll_ritmo:		; OPLL R#0x0E = 0x20 (modo ritmo, nada sonando) y R#0x0F = 0
	ld a,00eh		;9071
	ld e,020h		;9073   ; modo ritmo, sin golpe
	call escribe_opll		;9075   ; R#0x0E
	ld a,00fh		;9078   ; R#0x0F (pruebas) = 0
	ld e,000h		;907a
	jp escribe_opll		;907c
opll_apaga:		; OPLL R#0x20-0x28 = 0 (todas las notas sueltas), con una espera entre una y otra
	ld a,020h		;907f
	ld e,000h		;9081
	call escribe_opll		;9083
	ld b,010h		;9086   ; espera
L_9088:
	djnz L_9088		;9088
	ld a,021h		;908a
	call escribe_opll		;908c
	ld b,010h		;908f
L_9091:
	djnz L_9091		;9091
	ld a,022h		;9093
	call escribe_opll		;9095
	ld b,010h		;9098
L_909A:
	djnz L_909A		;909a
	ld a,023h		;909c
	call escribe_opll		;909e
	ld b,010h		;90a1
L_90A3:
	djnz L_90A3		;90a3
	ld a,024h		;90a5
	call escribe_opll		;90a7
	ld b,010h		;90aa
L_90AC:
	djnz L_90AC		;90ac
	ld a,025h		;90ae
	call escribe_opll		;90b0
	ld b,010h		;90b3
L_90B5:
	djnz L_90B5		;90b5
	ld a,026h		;90b7
	call escribe_opll		;90b9
	ld b,010h		;90bc
L_90BE:
	djnz L_90BE		;90be
	ld a,027h		;90c0
	call escribe_opll		;90c2
	ld b,010h		;90c5
L_90C7:
	djnz L_90C7		;90c7
	ld a,028h		;90c9
	jp escribe_opll		;90cb
opll_silencio:		; OPLL R#0x30-0x38 = 0xBF (instrumento 11, volumen al minimo) en los 9 canales
	ld a,030h		;90ce
	ld e,0bfh		;90d0   ; instrumento 11, volumen 15
	call escribe_opll		;90d2   ; R#0x30
	ld a,031h		;90d5   ; R#0x31
	call escribe_opll		;90d7
	ld a,032h		;90da   ; R#0x32
	call escribe_opll		;90dc
	ld a,033h		;90df   ; R#0x33
	call escribe_opll		;90e1
	ld a,034h		;90e4   ; R#0x34
	call escribe_opll		;90e6
	ld a,035h		;90e9   ; R#0x35
	call escribe_opll		;90eb
	ld a,036h		;90ee   ; R#0x36
	call escribe_opll		;90f0
	ld a,037h		;90f3   ; R#0x37
	call escribe_opll		;90f5
	ld a,038h		;90f8   ; R#0x38
escribe_opll:		; OPLL: el registro A (puerto 0x7C) = E (puerto 0x7D)
	di			;90fa
	out (07ch),a		;90fb   ; el registro
	ld a,e			;90fd
	nop			;90fe
	nop			;90ff
	nop			;9100
	ei			;9101
	out (07dh),a		;9102   ; el valor
	ret			;9104
borra_vars:		; 0xBD00-0xBFFF a 0 (los 10 canales y el resto)
	ld hl,0bd00h		;9105   ; el registro del canal 1 (PSG)
	ld de,0bd01h		;9108   ; canal 1: su prioridad
	ld bc,002ffh		;910b
	ld (hl),000h		;910e
	ldir		;9110
	ret			;9112
a_la_cola:		; mete A en el primer hueco de la cola de 8 peticiones (0xC091-0xC098); llena, se pierde
	push hl			;9113
	push bc			;9114
	push af			;9115
	ld b,008h		;9116
	ld c,a			;9118
	ld hl,0c091h		;9119   ; la cola de sonidos pedidos
L_911C:
	ld a,(hl)			;911c
	and a			;911d   ; libre?
	jr z,L_9127		;911e
	inc l			;9120
	djnz L_911C		;9121
	pop af			;9123
	pop bc			;9124
	pop hl			;9125
	ret			;9126
L_9127:
	ld (hl),c			;9127   ; aqui
	pop af			;9128
	pop bc			;9129
	pop hl			;912a
	ret			;912b
atiende_cola:		; cada peticion de la cola se borra y se arranca (0x9147)
	ld b,008h		;912c
	ld hl,0c091h		;912e   ; la cola de sonidos pedidos
L_9131:
	ld a,(hl)			;9131
	and a			;9132
	call nz,arranca_cola		;9133   ; una pedida?
	inc hl			;9136
	djnz L_9131		;9137
	ret			;9139
arranca_cola:		; la quita de la cola, 0xBF00 = el sonido y lo arranca
	ld (hl),000h		;913a
	push hl			;913c
	push bc			;913d
	ld (0bf00h),a		;913e   ; el sonido que se atiende
	call arranca		;9141
	pop bc			;9144
	pop hl			;9145
	ret			;9146
arranca:		; el sonido C: 0x80/0x81 nada, 0x82 quita el fundido, 0x83/0x84 empiezan un fundido; los demas: su cabecera (tabla 0xAC73, 23 bytes a 0xBEBA): en 0xBEBA/0xBEBB un bit por canal y en 0xBEBC la prioridad; cada canal marcado se toma si su prioridad no es mayor (0x92AE)
	ld c,a			;9147
	cp 082h		;9148   ; 0x82?
	jp z,sin_fundido		;914a
	cp 083h		;914d   ; 0x83?
	jp z,fundido1		;914f
	cp 084h		;9152   ; 0x84?
	jp z,fundido2		;9154
	cp 080h		;9157   ; 0x80?
	jp z,nada_80		;9159
	cp 081h		;915c   ; 0x81?
	call z,nada_81		;915e
	ld hl,0beb9h		;9161   ; 0xBEB9 = el sonido
	ld (hl),c			;9164
	ld hl,0ac73h		;9165   ; la tabla de cabeceras
	ld a,c			;9168   ; el sonido x 2
	add a,c			;9169
	ld e,a			;916a
	ld d,000h		;916b
	add hl,de			;916d
	ld e,(hl)			;916e   ; su cabecera
	inc hl			;916f
	ld d,(hl)			;9170
	ex de,hl			;9171
	ld de,0bebah		;9172   ; su cabecera: los canales 1-8
	ld bc,00017h		;9175   ; 23 bytes
	ldir		;9178   ; a 0xBEBA
	ld ix,0bebdh		;917a   ; los punteros de cada canal
	ld hl,0bebah		;917e   ; su cabecera: los canales 1-8
	bit 7,(hl)		;9181   ; canal 1 (PSG)?
	jr z,L_919D		;9183
	push ix		;9185   ; los punteros
	ld ix,0bd00h		;9187   ; su registro
	call canal_limpio		;918b   ; el canal limpio
	pop ix		;918e
	inc hl			;9190   ; la prioridad...
	inc hl			;9191
	ld a,(hl)			;9192   ; la prioridad
	ld hl,0bd01h		;9193   ; canal 1: su prioridad
	call toma_canal		;9196   ; se toma si puede
	inc ix		;9199   ; el puntero siguiente
	inc ix		;919b
L_919D:
	ld hl,0bebah		;919d   ; su cabecera: los canales 1-8
	bit 6,(hl)		;91a0   ; canal 2 (PSG)?
	jr z,L_91BC		;91a2
	push ix		;91a4
	ld ix,0bd2ch		;91a6   ; el registro del canal 2 (PSG)
	call canal_limpio		;91aa
	pop ix		;91ad
	inc hl			;91af
	inc hl			;91b0
	ld a,(hl)			;91b1
	ld hl,0bd2dh		;91b2   ; canal 2: su prioridad
	call toma_canal		;91b5
	inc ix		;91b8
	inc ix		;91ba
L_91BC:
	ld hl,0bebah		;91bc   ; su cabecera: los canales 1-8
	bit 5,(hl)		;91bf   ; canal 3 (PSG)?
	jr z,L_91DB		;91c1
	push ix		;91c3
	ld ix,0bd58h		;91c5   ; el registro del canal 3 (PSG)
	call canal_limpio		;91c9
	pop ix		;91cc
	inc hl			;91ce
	inc hl			;91cf
	ld a,(hl)			;91d0
	ld hl,0bd59h		;91d1   ; canal 3: su prioridad
	call toma_canal		;91d4
	inc ix		;91d7
	inc ix		;91d9
L_91DB:
	ld hl,0bebah		;91db   ; su cabecera: los canales 1-8
	bit 4,(hl)		;91de   ; canal 4 (FM)?
	jr z,L_91FA		;91e0
	push ix		;91e2
	ld ix,0bd84h		;91e4   ; el registro del canal 4 (FM)
	call canal_limpio		;91e8
	pop ix		;91eb
	inc hl			;91ed
	inc hl			;91ee
	ld a,(hl)			;91ef
	ld hl,0bd85h		;91f0   ; canal 4: su prioridad
	call toma_canal		;91f3
	inc ix		;91f6
	inc ix		;91f8
L_91FA:
	ld hl,0bebah		;91fa   ; su cabecera: los canales 1-8
	bit 3,(hl)		;91fd   ; canal 5 (FM)?
	jr z,L_9219		;91ff
	push ix		;9201
	ld ix,0bdb0h		;9203   ; el registro del canal 5 (FM)
	call canal_limpio		;9207
	pop ix		;920a
	inc hl			;920c
	inc hl			;920d
	ld a,(hl)			;920e
	ld hl,0bdb1h		;920f   ; canal 5: su prioridad
	call toma_canal		;9212
	inc ix		;9215
	inc ix		;9217
L_9219:
	ld hl,0bebah		;9219   ; su cabecera: los canales 1-8
	bit 2,(hl)		;921c   ; canal 6 (FM)?
	jr z,L_9238		;921e
	push ix		;9220
	ld ix,0bddch		;9222   ; el registro del canal 6 (FM)
	call canal_limpio		;9226
	pop ix		;9229
	inc hl			;922b
	inc hl			;922c
	ld a,(hl)			;922d
	ld hl,0bdddh		;922e   ; canal 6: su prioridad
	call toma_canal		;9231
	inc ix		;9234
	inc ix		;9236
L_9238:
	ld hl,0bebah		;9238   ; su cabecera: los canales 1-8
	bit 1,(hl)		;923b   ; canal 7 (FM)?
	jr z,L_9257		;923d
	push ix		;923f
	ld ix,0be08h		;9241   ; el registro del canal 7 (FM)
	call canal_limpio		;9245
	pop ix		;9248
	inc hl			;924a
	inc hl			;924b
	ld a,(hl)			;924c
	ld hl,0be09h		;924d   ; canal 7: su prioridad
	call toma_canal		;9250
	inc ix		;9253
	inc ix		;9255
L_9257:
	ld hl,0bebah		;9257   ; su cabecera: los canales 1-8
	bit 0,(hl)		;925a   ; canal 8 (FM)?
	jr z,L_9276		;925c
	push ix		;925e
	ld ix,0be34h		;9260   ; el registro del canal 8 (FM)
	call canal_limpio		;9264
	pop ix		;9267
	inc hl			;9269
	inc hl			;926a
	ld a,(hl)			;926b
	ld hl,0be35h		;926c   ; canal 8: su prioridad
	call toma_canal		;926f
	inc ix		;9272
	inc ix		;9274
L_9276:
	ld hl,0bebbh		;9276   ; su cabecera: los canales 9-10
	bit 7,(hl)		;9279   ; canal 9 (FM)?
	jr z,L_9294		;927b
	push ix		;927d
	ld ix,0be60h		;927f   ; el registro del canal 9 (FM)
	call canal_limpio		;9283
	pop ix		;9286
	inc hl			;9288
	ld a,(hl)			;9289
	ld hl,0be61h		;928a   ; canal 9: su prioridad
	call toma_canal		;928d
	inc ix		;9290
	inc ix		;9292
L_9294:
	ld hl,0bebbh		;9294   ; su cabecera: los canales 9-10
	bit 6,(hl)		;9297   ; canal 10 (ritmo)?
	ret z			;9299
	push ix		;929a
	ld ix,0be8ch		;929c   ; el registro del canal 10 (ritmo)
	call canal_limpio		;92a0
	pop ix		;92a3
	inc hl			;92a5
	ld a,(hl)			;92a6
	ld hl,0be8dh		;92a7   ; canal 10: su prioridad
	call toma_canal		;92aa
	ret			;92ad
toma_canal:		; si la prioridad A no es menor que la del canal (HL): +1 prioridad, +0 el sonido, +2/+3 su puntero (de IX) y 40 bytes de la plantilla 0x92CE desde +4
	ld b,(hl)			;92ae
	cp b			;92af
	ret c			;92b0   ; menor: no
	ex de,hl			;92b1
	ld (de),a			;92b2
	dec de			;92b3
	ld hl,0beb9h		;92b4   ; el sonido que se arranca
	ld a,(hl)			;92b7
	ld (de),a			;92b8
	inc de			;92b9
	inc de			;92ba
	ld a,(ix+000h)		;92bb   ; el puntero
	ld (de),a			;92be
	inc de			;92bf
	ld a,(ix+001h)		;92c0   ; su prioridad
	ld (de),a			;92c3
	inc de			;92c4
	ld hl,092ceh		;92c5   ; la plantilla
	ld bc,00028h		;92c8
	ldir		;92cb
	ret			;92cd

; ----------------------------------------------------------------------
; DATOS plantilla_canal: los 40 bytes con que empieza el registro de un canal
;   (desde +4)
;   0x92ce..0x9308  (58 bytes)
DATA_92CE:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,021h,0b8h,0beh,0cbh,0e6h,0cbh,086h	; 92ee  .........!......
	defb 021h,0c8h,0beh,036h,000h,023h,036h,009h,0fbh,0c9h	; 92fe  !..6.#6...

; ======================================================================
; CODIGO 0x9308..0x94d3  (459 bytes)
; ======================================================================


sin_fundido:		; 0x82: quita el fundido (bit 0 de 0xBEB8)
	ld hl,0beb8h		;9308   ; las banderas del fundido
	res 0,(hl)		;930b
	jr fundido_cero		;930d
fundido1:		; 0x83: fundido (0xBEC6 = 0x25, 0xBEC7 = 0x0A)
	ld hl,0bec6h		;930f   ; el fundido: paso
	ld (hl),025h		;9312
	inc hl			;9314
	ld (hl),00ah		;9315
	jp fundido_on		;9317
fundido2:		; 0x84: lo mismo
	ld hl,0bec6h		;931a   ; el fundido: paso
	ld (hl),025h		;931d
	inc hl			;931f
	ld (hl),00ah		;9320
fundido_on:		; bit 0 de 0xBEB8 = fundido en marcha
	ld hl,0beb8h		;9322   ; las banderas del fundido
	set 0,(hl)		;9325
	res 4,(hl)		;9327
fundido_cero:		; la cuenta del fundido (0xBEC8/0xBEC9) a 0
	ld hl,0bec8h		;9329   ; la cuenta del fundido
	xor a			;932c
	ld (hl),a			;932d
	inc hl			;932e
	ld (hl),a			;932f
	ei			;9330
	ret			;9331
nada_80:		; 0x80: nada
	ei			;9332
	ret			;9333
nada_81:		; 0x81: nada
	ret			;9334
canal_limpio:		; borra vibrato y desplazamientos del canal IX (+0x1A-+0x1E, +0x26)
	ld (ix+01ah),000h		;9335   ; el retraso del vibrato
	ld (ix+01bh),000h		;9339   ; cada cuantos cuadros el vibrato
	ld (ix+01ch),000h		;933d   ; cuanto vibra
	ld (ix+01dh),000h		;9341   ; el sentido del vibrato
	ld (ix+01eh),000h		;9345   ; la cuenta del vibrato
	ld (ix+026h),000h		;9349   ; el desafinado
	ret			;934d
toca:		; cada cuadro: R#7 del PSG, el fundido y los 10 canales (0xBECC = su numero; registros de 0x2C bytes desde 0xBD00): 1-3 PSG, 4-9 FM, 10 el ritmo; el 4 sin sonido deja sonar otra cosa (0xA26F)
	ld a,(0becbh)		;934e   ; R#7
	call pon_r7		;9351
	ld a,(0beb8h)		;9354   ; fundido?
	bit 0,a		;9357
	call nz,fundido		;9359
	ld a,001h		;935c   ; canal 1
	ld (0becch),a		;935e   ; el canal que se toca
	ld ix,0bd00h		;9361   ; el registro del canal 1 (PSG)
	call canal		;9365
	ld a,002h		;9368   ; canal 2
	ld (0becch),a		;936a   ; el canal que se toca
	ld ix,0bd2ch		;936d   ; el registro del canal 2 (PSG)
	call canal		;9371
	ld a,003h		;9374   ; canal 3
	ld (0becch),a		;9376   ; el canal que se toca
	ld ix,0bd58h		;9379   ; el registro del canal 3 (PSG)
	call canal		;937d
	ld a,004h		;9380   ; canal 4
	ld (0becch),a		;9382   ; el canal que se toca
	ld ix,0bd84h		;9385   ; el registro del canal 4 (FM)
	ld a,(ix+000h)		;9389   ; el sonido que toca (0 = libre)
	or a			;938c   ; sonando?
	push af			;938d
	call nz,canal_paso		;938e
	pop af			;9391
	call z,motor		;9392
	call fundido_paso		;9395
	ld a,005h		;9398   ; canal 5
	ld (0becch),a		;939a   ; el canal que se toca
	ld ix,0bdb0h		;939d   ; el registro del canal 5 (FM)
	call canal		;93a1
	ld a,006h		;93a4   ; canal 6
	ld (0becch),a		;93a6   ; el canal que se toca
	ld ix,0bddch		;93a9   ; el registro del canal 6 (FM)
	call canal		;93ad
	ld a,007h		;93b0   ; canal 7
	ld (0becch),a		;93b2   ; el canal que se toca
	ld ix,0be08h		;93b5   ; el registro del canal 7 (FM)
	call canal		;93b9
	ld a,008h		;93bc   ; canal 8
	ld (0becch),a		;93be   ; el canal que se toca
	ld ix,0be34h		;93c1   ; el registro del canal 8 (FM)
	call canal		;93c5
	ld a,009h		;93c8   ; canal 9
	ld (0becch),a		;93ca   ; el canal que se toca
	ld ix,0be60h		;93cd   ; el registro del canal 9 (FM)
	call canal		;93d1
	ld a,00ah		;93d4   ; canal 10: el ritmo
	ld (0becch),a		;93d6   ; el canal que se toca
	ld ix,0be8ch		;93d9   ; el registro del canal 10 (ritmo)
	call canal_ritmo		;93dd
	call psg		;93e0   ; el PSG
	ret			;93e3
canal_ritmo:		; el canal de ritmo, si suena (0x93FE)
	ld a,(ix+000h)		;93e4   ; el sonido que toca (0 = libre)
	or a			;93e7
	call nz,ritmo_paso		;93e8
	jp fundido_paso		;93eb
canal:		; un canal, si suena (0x941A)
	ld a,(ix+000h)		;93ee   ; el sonido que toca (0 = libre)
	or a			;93f1
	call nz,canal_paso		;93f2
fundido_paso:		; con fundido, un paso (0x9817)
	ld a,(0beb8h)		;93f5   ; las banderas del fundido
	bit 0,a		;93f8
	call nz,fundido		;93fa
	ret			;93fd
ritmo_paso:		; cuando se acaba la espera (+4): lee codigos (0xD0 o mas, 0x98DD) hasta un golpe (0x9623) o 0xFF (fin, 0x989D)
	dec (ix+004h)		;93fe   ; la espera
	ret nz			;9401
	ld l,(ix+002h)		;9402   ; el puntero
	ld h,(ix+003h)		;9405   ; el puntero de la partitura (alto)
L_9408:
	ld a,(hl)			;9408
	cp 0ffh		;9409   ; fin?
	jp z,calla		;940b
	cp 0d0h		;940e   ; golpe?
	jp c,golpe		;9410
	call codigo		;9413
	inc hl			;9416
	jp L_9408		;9417
canal_paso:		; cuando se acaba la espera (+4) lee el canal: codigos de 0xD0 o mas (0x98DD), 0xFF fin, y una nota; si no, el vibrato y el resto (0x9757)
	dec (ix+004h)		;941a   ; la espera
	jp nz,entre_notas		;941d
	ld l,(ix+002h)		;9420   ; el puntero
	ld h,(ix+003h)		;9423   ; el puntero de la partitura (alto)
	set 2,(ix+00fh)		;9426   ; nota nueva
L_942A:
	ld a,(hl)			;942a
	cp 0ffh		;942b   ; fin?
	jp z,calla		;942d
	cp 0d0h		;9430   ; un codigo?
	jr c,nota		;9432
	call codigo		;9434
	inc hl			;9437
	jp L_942A		;9438
nota:		; segun +0x1F: nota normal (0x9451), ligada (0x94F8) o una lista (0x9598)
	bit 0,(ix+01fh)		;943b   ; el modo de nota (normal, ligada, lista)
	call nz,nota_normal		;943f
	bit 1,(ix+01fh)		;9442   ; el modo de nota (normal, ligada, lista)
	call nz,nota_ligada		;9446
	bit 2,(ix+01fh)		;9449   ; el modo de nota (normal, ligada, lista)
	call nz,nota_lista		;944d
	ret			;9450
nota_normal:		; la nota (byte alto) y su largo (byte bajo x +0x14); de 12 en adelante es silencio (0x94CA); PSG: periodo de la tabla 0x94EB por octava (+9); FM: F-number de 0x94D3 y el bit de nota sonando; el volumen (+0x15, con fundido 0x9873) y a sonar (0x96EB)
	ld a,(hl)			;9451   ; el largo
	and 00fh		;9452
	ld b,a			;9454
	ld a,(ix+014h)		;9455   ; la unidad
	jr z,L_945E		;9458
	ld e,a			;945a
L_945B:
	add a,e			;945b
	djnz L_945B		;945c
L_945E:
	ld (ix+004h),a		;945e   ; la espera
	ld a,(hl)			;9461   ; la nota
	and 0f0h		;9462
	rrca			;9464
	rrca			;9465
	rrca			;9466
	rrca			;9467
	call avanza		;9468   ; el puntero avanza
	bit 7,(ix+01fh)		;946b   ; el modo de nota (normal, ligada, lista)
	ret nz			;946f
	cp 00ch		;9470   ; silencio?
	jr nc,silencio		;9472
	ld c,a			;9474
	ld a,(0becch)		;9475   ; el canal que se toca
	cp 004h		;9478   ; PSG?
	ld a,c			;947a
	ld hl,094ebh		;947b
	jr c,L_949E		;947e
	cp 007h		;9480   ; FM: canal 7 o mas?
	ld a,(ix+009h)		;9482   ; la octava (PSG) o el bloque (FM)
	jr c,L_948B		;9485
	set 7,a		;9487
	jr L_948D		;9489
L_948B:
	res 7,a		;948b
L_948D:
	ld (ix+009h),a		;948d   ; la octava (PSG) o el bloque (FM)
	ld hl,094d3h		;9490   ; la tabla FM
	ld a,c			;9493
	add a,a			;9494
	ld e,a			;9495
	ld d,000h		;9496
	add hl,de			;9498
	ld l,(hl)			;9499
	inc hl			;949a
	ld h,(hl)			;949b
	jr L_94AF		;949c
L_949E:
	ld e,a			;949e   ; PSG: el periodo...
	ld d,000h		;949f
	add hl,de			;94a1
	ld l,(hl)			;94a2
	ld h,000h		;94a3
	ld a,(ix+009h)		;94a5   ; ...por la octava
	or a			;94a8
	jr z,L_94AF		;94a9
	ld b,a			;94ab
L_94AC:
	add hl,hl			;94ac
	djnz L_94AC		;94ad
L_94AF:
	ld (ix+010h),l		;94af   ; la frecuencia
	ld (ix+011h),h		;94b2   ; la frecuencia de la nota (alto)
	ld e,(ix+015h)		;94b5   ; el volumen
	ld a,(0beb8h)		;94b8   ; las banderas del fundido
	bit 0,a		;94bb
	call nz,vol_fundido2		;94bd
	ld (ix+012h),e		;94c0   ; el volumen de la nota
	ld (ix+00dh),002h		;94c3   ; suena
	jp a_sonar		;94c7
silencio:		; volumen 15 (apagado) y sin nota
	ld (ix+00ch),00fh		;94ca   ; el volumen que se escribe
	ld (ix+00dh),000h		;94ce   ; el modo PSG (tono/ruido) y la envolvente
	ret			;94d2

; ----------------------------------------------------------------------
; DATOS tablas_notas: las frecuencias de las 12 notas: palabras para el FM y
;   bytes para el PSG (0x94EB)
;   0x94d3..0x94f8  (37 bytes)
DATA_94D3:
	defb 057h,001h,06bh,001h,081h,001h,098h,001h,0b0h,001h,0cah,001h,0e5h,001h,001h,001h	; 94d3  W.k.............
	defb 010h,001h,020h,001h,031h,001h,043h,001h,06ah,064h,05eh,059h,054h,04fh,04ah,046h	; 94e3  .. .1.C.jd^YTOJF
	defb 042h,03fh,03bh,038h,035h	; 94f3

; ======================================================================
; CODIGO 0x94f8..0x98f2  (1018 bytes)
; ======================================================================


nota_ligada:		; una frecuencia dada en el dato (2 bytes) en lugar de una nota, o solo el volumen; PSG y FM por separado
	ld a,(0becch)		;94f8   ; el canal que se toca
	cp 004h		;94fb   ; PSG?
	jr nc,ligada_fm		;94fd
	ld a,(ix+00dh)		;94ff   ; el modo PSG (tono/ruido) y la envolvente
	and 003h		;9502
	jp z,sigue		;9504
	cp 001h		;9507
	jr z,vol_bajo		;9509
	ld a,(hl)			;950b
	bit 6,(ix+00eh)		;950c   ; banderas: vibrato, ligado, lista, desafinado
	jr nz,solo_frec		;9510
	bit 5,(ix+00eh)		;9512   ; banderas: vibrato, ligado, lista, desafinado
	jr nz,solo_vol		;9516
	and 0f0h		;9518   ; la frecuencia del dato
	ld b,a			;951a
	xor (hl)			;951b
	ld d,a			;951c
	inc hl			;951d
	ld a,(hl)			;951e
	ld (ix+010h),a		;951f   ; la frecuencia de la nota
	ld (ix+011h),d		;9522   ; la frecuencia de la nota (alto)
	ld a,b			;9525
	rrca			;9526
	rrca			;9527
	rrca			;9528
	rrca			;9529
	ld b,a			;952a
	jr pon_vol		;952b
ligada_fm:		; FM: la frecuencia y el bloque (+9) del dato; el volumen al reves
	ld a,(hl)			;952d   ; el byte: frecuencia alta y bloque...
	and 0f0h		;952e   ; ...en los 4 bits altos
	ld b,a			;9530
	xor (hl)			;9531   ; los bajos
	ld d,a			;9532
	inc hl			;9533   ; la frecuencia baja
	ld a,(hl)			;9534
	ld (ix+010h),a		;9535   ; la frecuencia de la nota
	ld a,d			;9538
	bit 0,a		;9539   ; el bit 0 a 1
	jr nz,L_953F		;953b
	set 0,a		;953d
L_953F:
	ld (ix+009h),a		;953f   ; la octava (PSG) o el bloque (FM)
	ld a,b			;9542   ; el volumen...
	cpl			;9543   ; ...al reves
	rrca			;9544
	rrca			;9545
	rrca			;9546
	rrca			;9547
	dec a			;9548   ; - 1
	ld b,a			;9549
	jr pon_vol		;954a
solo_frec:		; solo la frecuencia
	ld (ix+010h),a		;954c   ; la frecuencia de la nota
	jr vol_fundido		;954f
solo_vol:		; el volumen del byte alto
	and 0f0h		;9551
	rrca			;9553
	rrca			;9554
	rrca			;9555
	rrca			;9556
	ld b,a			;9557
	ld a,(hl)			;9558
	and 00fh		;9559
	ld (ix+011h),a		;955b   ; la frecuencia de la nota (alto)
	jr pon_vol		;955e
vol_bajo:		; el volumen del byte bajo
	ld a,(hl)			;9560
	and 00fh		;9561
	ld b,a			;9563
pon_vol:		; PSG: +2 (o 0x12 con envolvente); a +0x12
	ld a,(0becch)		;9564   ; el canal que se toca
	cp 004h		;9567
	jr nc,L_9575		;9569
	bit 2,(ix+00dh)		;956b   ; el modo PSG (tono/ruido) y la envolvente
	jr z,L_9573		;956f
	ld b,010h		;9571
L_9573:
	inc b			;9573
	inc b			;9574
L_9575:
	ld (ix+012h),b		;9575   ; el volumen de la nota
vol_fundido:		; con fundido, el volumen baja (0x9873)
	ld e,(ix+012h)		;9578   ; el volumen de la nota
	ld a,(0beb8h)		;957b   ; las banderas del fundido
	bit 0,a		;957e
	call nz,vol_fundido2		;9580
	ld (ix+012h),e		;9583   ; el volumen de la nota
	call a_sonar		;9586
sigue:		; el puntero y la espera (+0x13)
	bit 7,(ix+01fh)		;9589   ; el modo de nota (normal, ligada, lista)
	ret nz			;958d
	call avanza		;958e
	ld a,(ix+013h)		;9591   ; la espera de la nota de la lista
	ld (ix+004h),a		;9594   ; la espera hasta la nota siguiente
	ret			;9597
nota_lista:		; una lista de notas (tabla 0x95CF, todas apuntan a 0xA446) que se toca dentro de la nota
	set 7,(ix+01fh)		;9598   ; el modo de nota (normal, ligada, lista)
	call nota_normal		;959c   ; la nota de la lista
	ld b,a			;959f   ; su indice
	call tabla_listas		;95a0   ; la tabla
	ld a,b			;95a3
	add a,a			;95a4   ; x 2
	ld e,a			;95a5
	ld d,000h		;95a6
	add hl,de			;95a8   ; su lista
	ld e,(hl)			;95a9
	inc hl			;95aa
	ld d,(hl)			;95ab
	ex de,hl			;95ac   ; HL = la lista
	ld a,(hl)			;95ad   ; la primera nota
lista_toca:		; toca una nota de la lista y guarda donde sigue (+0x17/+0x18) y la espera (+0x19)
	set 1,(ix+01fh)		;95ae   ; el modo de nota (normal, ligada, lista)
	call L_942A		;95b2
	res 1,(ix+01fh)		;95b5   ; el modo de nota (normal, ligada, lista)
	res 7,(ix+01fh)		;95b9   ; el modo de nota (normal, ligada, lista)
	ld a,(ix+013h)		;95bd   ; la espera de la nota de la lista
	ld (ix+019h),a		;95c0   ; la espera de la lista
	inc hl			;95c3
	ld (ix+017h),l		;95c4   ; donde sigue la lista
	ld (ix+018h),h		;95c7   ; donde sigue la lista (alto)
	set 0,(ix+00eh)		;95ca   ; banderas: vibrato, ligado, lista, desafinado
	ret			;95ce
tabla_listas:		; HL = 0xA446 (las seis ramas dan lo mismo)
	bit 2,(ix+01fh)		;95cf   ; el modo de nota (normal, ligada, lista)
	jp nz,L_95E4		;95d3
	bit 3,(ix+01fh)		;95d6   ; el modo de nota (normal, ligada, lista)
	jp nz,lista2		;95da
	bit 4,(ix+01fh)		;95dd   ; el modo de nota (normal, ligada, lista)
	jp nz,lista3		;95e1
L_95E4:
	ld a,(ix+02ch)		;95e4
	cp 000h		;95e7
	jp z,L_95F1		;95e9
	cp 001h		;95ec
	jp z,L_95F5		;95ee
L_95F1:
	ld hl,0a446h		;95f1   ; las listas de notas
	ret			;95f4
L_95F5:
	ld hl,0a446h		;95f5   ; las listas de notas
	ret			;95f8
lista2:		; HL = 0xA446
	ld a,(ix+02ch)		;95f9
	cp 000h		;95fc
	jp z,L_9606		;95fe
	cp 001h		;9601
	jp z,L_960A		;9603
L_9606:
	ld hl,0a446h		;9606   ; las listas de notas
	ret			;9609
L_960A:
	ld hl,0a446h		;960a   ; las listas de notas
	ret			;960d
lista3:		; HL = 0xA446
	ld a,(ix+02ch)		;960e
	cp 000h		;9611
	jp z,L_961B		;9613
	cp 001h		;9616
	jp z,L_961F		;9618
L_961B:
	ld hl,0a446h		;961b   ; las listas de notas
	ret			;961e
L_961F:
	ld hl,0a446h		;961f   ; las listas de notas
	ret			;9622
golpe:		; el canal de ritmo: con +0xF bit 6, las frecuencias de los tambores (0xA257); con bit 5, sus volumenes (OPLL R#0x36-0x38); y el golpe: R#0x0E = 0x20 y luego 0x20 + los tambores del byte
	push hl			;9623
	bit 6,(ix+00fh)		;9624   ; frecuencias nuevas?
	jr z,L_9642		;9628
	ld l,(ix+022h)		;962a   ; las frecuencias de los tambores (puntero)
	ld h,(ix+023h)		;962d   ; las frecuencias de los tambores (alto)
	ld e,016h		;9630
	ld b,003h		;9632
	call opll_b		;9634
	ld e,026h		;9637
	ld b,003h		;9639
	call opll_b		;963b
	res 6,(ix+00fh)		;963e   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
L_9642:
	bit 5,(ix+00fh)		;9642   ; volumenes nuevos?
	jr z,L_96A3		;9646
	ld a,(ix+015h)		;9648   ; el volumen del canal
	or a			;964b
	jr z,L_964F		;964c
	dec a			;964e
L_964F:
	ld (0befch),a		;964f   ; volumen de tambor (R#0x36)
	ld hl,0befch		;9652   ; volumen de tambor (R#0x36)
	ld e,036h		;9655
	call opll_hl		;9657
	ld a,(ix+015h)		;965a   ; el volumen del canal
	or a			;965d
	jr z,L_9661		;965e
	dec a			;9660
L_9661:
	ld (0befdh),a		;9661   ; volumen de tambor (R#0x37)
	inc a			;9664
	inc a			;9665
	inc a			;9666
	rlca			;9667
	rlca			;9668
	rlca			;9669
	rlca			;966a
	and 0f0h		;966b
	ld b,a			;966d
	ld a,(0befdh)		;966e   ; volumen de tambor (R#0x37)
	or b			;9671
	ld (0befdh),a		;9672   ; volumen de tambor (R#0x37)
	ld hl,0befdh		;9675   ; volumen de tambor (R#0x37)
	ld e,037h		;9678
	call opll_hl		;967a
	ld a,(ix+015h)		;967d   ; el volumen del canal
	rlca			;9680
	rlca			;9681
	rlca			;9682
	rlca			;9683
	and 0f0h		;9684
	ld (0befeh),a		;9686   ; volumen de tambor (R#0x38)
	ld a,(ix+015h)		;9689   ; el volumen del canal
	inc a			;968c
	inc a			;968d
	inc a			;968e
	ld b,a			;968f
	ld a,(0befeh)		;9690   ; volumen de tambor (R#0x38)
	or b			;9693
	ld (0befeh),a		;9694   ; volumen de tambor (R#0x38)
	ld hl,0befeh		;9697   ; volumen de tambor (R#0x38)
	ld e,038h		;969a
	call opll_hl		;969c
	res 5,(ix+00fh)		;969f   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
L_96A3:
	pop hl			;96a3
	set 7,(ix+01fh)		;96a4   ; el modo de nota (normal, ligada, lista)
	call nota_normal		;96a8   ; los tambores
	cp 00ch		;96ab   ; ninguno?
	jr nc,sin_golpe		;96ad
	ld (0bef6h),a		;96af   ; los tambores que se golpean
	ld a,(0bef8h)		;96b2   ; el bit 4 del golpe siguiente (0xED)
	or a			;96b5
	ld a,(0bef6h)		;96b6   ; los tambores que se golpean
	jr z,L_96C4		;96b9
	or 010h		;96bb
	ld (0bef6h),a		;96bd   ; los tambores que se golpean
	xor a			;96c0
	ld (0bef8h),a		;96c1   ; el bit 4 del golpe siguiente (0xED)
L_96C4:
	ld a,00eh		;96c4   ; sueltos...
	ld e,020h		;96c6
	call escribe_opll		;96c8
	ld b,010h		;96cb
L_96CD:
	djnz L_96CD		;96cd
	ld a,(0bef6h)		;96cf   ; ...y golpeados
	or 020h		;96d2
	ld e,a			;96d4
	ld a,00eh		;96d5
	call escribe_opll		;96d7
	res 7,(ix+01fh)		;96da   ; el modo de nota (normal, ligada, lista)
	ret			;96de
sin_golpe:		; R#0x0E = 0
	ld a,00eh		;96df
	ld e,000h		;96e1
	call escribe_opll		;96e3
	res 7,(ix+01fh)		;96e6   ; el modo de nota (normal, ligada, lista)
	ret			;96ea
a_sonar:		; la frecuencia (0x9789), el volumen (+0xC) y, en FM, la cuenta de la nota (+0x24 x la espera: +0x28/+0x29)
	call pon_frec		;96eb
	res 4,(ix+00eh)		;96ee   ; banderas: vibrato, ligado, lista, desafinado
	xor a			;96f2
	ld (ix+01dh),a		;96f3   ; el sentido del vibrato
	ld (ix+01eh),a		;96f6   ; la cuenta del vibrato
	ld a,(ix+012h)		;96f9   ; el volumen
	bit 7,(ix+00eh)		;96fc   ; banderas: vibrato, ligado, lista, desafinado
	jr z,L_9709		;9700
	ld e,(ix+015h)		;9702   ; el volumen del canal
	sub e			;9705
	call m,cero		;9706
L_9709:
	ld (ix+00ch),a		;9709   ; el volumen que se escribe
	xor a			;970c
	ld (ix+028h),a		;970d   ; la cuenta de la nota (bajo)
	ld (ix+029h),a		;9710   ; la cuenta de la nota
	ld (ix+025h),a		;9713   ; la cuenta para soltarla
	ld a,(0becch)		;9716   ; PSG?
	cp 004h		;9719
	jp nc,cuenta_nota		;971b
	bit 2,(ix+00dh)		;971e   ; el modo PSG (tono/ruido) y la envolvente
	ret nz			;9722
cero:		; A = 0
	xor a			;9723
	ret			;9724
cuenta_nota:		; FM: cuantos cuadros suena la nota antes de soltarla (+0x24 x la espera)
	ld a,(ix+024h)		;9725   ; cuanto suena la nota antes de soltarla
	cp 000h		;9728
	jr z,sin_cuenta		;972a
	ld b,a			;972c
	ld a,(ix+004h)		;972d   ; la espera hasta la nota siguiente
	ld e,a			;9730
L_9731:
	add a,e			;9731
	jr nc,L_9737		;9732
	inc (ix+029h)		;9734   ; la cuenta de la nota
L_9737:
	djnz L_9731		;9737
	ld (ix+028h),a		;9739   ; la cuenta de la nota (bajo)
	cp 080h		;973c
	jr c,L_9743		;973e
	inc (ix+029h)		;9740   ; la cuenta de la nota
L_9743:
	ld a,(ix+029h)		;9743   ; la cuenta de la nota
	or a			;9746
	jr z,sin_cuenta		;9747
	xor a			;9749
	ld (ix+025h),a		;974a   ; la cuenta para soltarla
	set 3,(ix+00fh)		;974d   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9751
sin_cuenta:		; sin soltar
	res 3,(ix+00fh)		;9752   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9756
entre_notas:		; sin nota nueva: la lista (0x976D), el vibrato (0x97A4) y soltar la nota (0x97F2)
	bit 0,(ix+00eh)		;9757   ; banderas: vibrato, ligado, lista, desafinado
	jp nz,lista_sigue		;975b
	bit 2,(ix+00eh)		;975e   ; banderas: vibrato, ligado, lista, desafinado
	call nz,vibrato		;9762
	bit 3,(ix+00fh)		;9765   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	call nz,suelta		;9769
	ret			;976c
lista_sigue:		; la nota siguiente de la lista cuando acaba su espera; 0xFF fin de la lista
	dec (ix+019h)		;976d   ; la espera de la lista
	ret nz			;9770
	ld l,(ix+017h)		;9771   ; donde sigue la lista
	ld h,(ix+018h)		;9774   ; donde sigue la lista (alto)
	ld a,(hl)			;9777
	cp 0ffh		;9778
	jr z,lista_fin		;977a
	call lista_toca		;977c
	ret			;977f
lista_fin:		; fin de la lista
	res 0,(ix+00eh)		;9780   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00dh),000h		;9784   ; el modo PSG (tono/ruido) y la envolvente
	ret			;9788
pon_frec:		; +0xA/+0xB = la frecuencia (+0x10/+0x11) + el desplazamiento (+0x26) si lo hay
	ld e,(ix+010h)		;9789   ; la frecuencia de la nota
	ld d,(ix+011h)		;978c   ; la frecuencia de la nota (alto)
	bit 1,(ix+00eh)		;978f   ; banderas: vibrato, ligado, lista, desafinado
	jr z,L_979D		;9793
	ld a,(ix+026h)		;9795   ; el desafinado
	add a,e			;9798
	ld e,a			;9799
	jr nc,L_979D		;979a
	inc d			;979c
L_979D:
	ld (ix+00ah),e		;979d   ; la frecuencia que se escribe
	ld (ix+00bh),d		;97a0   ; la frecuencia que se escribe (alto)
	ret			;97a3
vibrato:		; cada +0x1B cuadros (tras +0x1A de retraso) la frecuencia sube o baja +0x1C, alternando
	inc (ix+01eh)		;97a4   ; la cuenta
	ld a,(ix+01eh)		;97a7   ; la cuenta del vibrato
	ld b,(ix+00eh)		;97aa   ; banderas: vibrato, ligado, lista, desafinado
	bit 4,b		;97ad
	jr nz,L_97C3		;97af
	bit 3,b		;97b1
	jr z,L_97C3		;97b3
	cp (ix+01ah)		;97b5   ; el retraso del vibrato
	ret nz			;97b8
	ld (ix+01eh),000h		;97b9   ; la cuenta del vibrato
	set 4,(ix+00eh)		;97bd   ; banderas: vibrato, ligado, lista, desafinado
	jr L_97C7		;97c1
L_97C3:
	cp (ix+01bh)		;97c3   ; cada cuantos cuadros el vibrato
	ret nz			;97c6
L_97C7:
	ld e,(ix+00ah)		;97c7   ; la frecuencia
	ld d,(ix+00bh)		;97ca   ; la frecuencia que se escribe (alto)
	ld b,(ix+01ch)		;97cd   ; cuanto vibra
	ld a,(ix+01dh)		;97d0   ; el sentido del vibrato
	cpl			;97d3   ; arriba o abajo
	ld (ix+01dh),a		;97d4   ; el sentido del vibrato
	and a			;97d7
	ld a,e			;97d8
	jr nz,L_97E2		;97d9
	add a,b			;97db
	ld e,a			;97dc
	jr nc,L_97E7		;97dd
	inc d			;97df
	jr L_97E7		;97e0
L_97E2:
	sub b			;97e2
	ld e,a			;97e3
	jr nc,L_97E7		;97e4
	dec d			;97e6
L_97E7:
	ld (ix+00ah),e		;97e7   ; la frecuencia que se escribe
	ld (ix+00bh),d		;97ea   ; la frecuencia que se escribe (alto)
	ld (ix+01eh),000h		;97ed   ; la cuenta del vibrato
	ret			;97f1
suelta:		; al llegar la cuenta (+0x29), la nota se suelta (+0xF bit 1)
	inc (ix+025h)		;97f2   ; la cuenta para soltarla
	ld a,(ix+025h)		;97f5   ; la cuenta para soltarla
	cp (ix+029h)		;97f8   ; la cuenta de la nota
	ret nz			;97fb
	set 1,(ix+00fh)		;97fc   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	res 3,(ix+00fh)		;9800   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	xor a			;9804
	ld (ix+025h),a		;9805   ; la cuenta para soltarla
	ld (ix+028h),a		;9808   ; la cuenta de la nota (bajo)
	ld (ix+029h),a		;980b   ; la cuenta de la nota
	ret			;980e
avanza:		; el puntero (+2/+3) = HL + 1
	inc hl			;980f
	ld (ix+002h),l		;9810   ; el puntero de la partitura
	ld (ix+003h),h		;9813   ; el puntero de la partitura (alto)
	ret			;9816
fundido:		; cada 32 cuadros (0xBECA) un paso del fundido
	ld hl,0becah		;9817   ; la cuenta de cuadros del fundido
	inc (hl)			;981a   ; un cuadro mas
	ld a,(hl)			;981b
	cp 020h		;981c   ; 32?
	ret nz			;981e
	ld (hl),000h		;981f   ; otra vez a 0
	inc hl			;9821   ; los pasos del fundido
	inc (hl)			;9822   ; un paso mas
	ld a,(hl)			;9823
	cp 009h		;9824   ; 9: acabado
	ret nz			;9826
	ld hl,0beb8h		;9827   ; fin del fundido
	res 0,(hl)		;982a
	xor a			;982c   ; las cuentas a 0
	ld hl,0becah		;982d   ; la cuenta de cuadros del fundido
	ld (hl),a			;9830
	inc hl			;9831
	ld (hl),a			;9832
	ld ix,0bd2ch		;9833   ; y todos los canales callados
	call calla		;9837
	ld ix,0bd58h		;983a   ; el registro del canal 3 (PSG)
	call calla		;983e
	ld ix,0bd84h		;9841   ; el registro del canal 4 (FM)
	call calla		;9845
	ld de,0002ch		;9848   ; de registro en registro
	ld ix,0bd00h		;984b   ; el registro del canal 1 (PSG)
	call calla		;984f
	ld ix,0bdb0h		;9852   ; el registro del canal 5 (FM)
	call calla		;9856
	add ix,de		;9859   ; canal 6
	call calla		;985b
	add ix,de		;985e   ; canal 7
	call calla		;9860
	add ix,de		;9863   ; canal 8
	call calla		;9865
	add ix,de		;9868   ; canal 9
	call calla		;986a
	add ix,de		;986d   ; canal 10
	call calla		;986f
	ret			;9872
vol_fundido2:		; E = el volumen - lo que va de fundido (0xBEC9), sin bajar de 0; los canales PSG 2-4 solo si el canal 1 toca lo mismo que el 2
	ld a,(0bd00h)		;9873   ; el sonido del canal 1
	ld b,a			;9876
	ld a,(0bd2ch)		;9877   ; el del canal 2
	cp b			;987a
	jr z,L_9889		;987b
	ld a,(0becch)		;987d   ; el canal que se toca
	cp 002h		;9880
	ret z			;9882
	cp 003h		;9883
	ret z			;9885
	cp 004h		;9886
	ret z			;9888
L_9889:
	bit 2,(ix+00dh)		;9889   ; el modo PSG (tono/ruido) y la envolvente
	jr nz,vol_cero		;988d
	ld a,(0bec9h)		;988f   ; lo que va de fundido
	ld b,a			;9892
	ld a,e			;9893   ; menos
	sub b			;9894
	ld e,000h		;9895
	ret m			;9897
	ld e,a			;9898
	ret			;9899
vol_cero:		; E = 0
	ld e,000h		;989a
	ret			;989c
calla:		; fin del canal IX (0xFF o fundido): su registro a 0 y la nota suelta; en el PSG, el ruido y la envolvente (0xBECF) del canal 3 se apagan
	xor a			;989d   ; el registro a 0
	ld (ix+000h),a		;989e   ; el sonido que toca (0 = libre)
	ld (ix+001h),a		;98a1   ; su prioridad
	ld (ix+005h),a		;98a4   ; la cuenta de la repeticion (0xFB)
	ld (ix+006h),a		;98a7   ; la cuenta de la otra repeticion (0xFC)
	ld (ix+009h),a		;98aa   ; la octava (PSG) o el bloque (FM)
	ld (ix+00ah),a		;98ad   ; la frecuencia que se escribe
	ld (ix+00bh),a		;98b0   ; la frecuencia que se escribe (alto)
	ld (ix+00ch),a		;98b3   ; el volumen que se escribe
	ld (ix+00dh),a		;98b6   ; el modo PSG (tono/ruido) y la envolvente
	ld (ix+00eh),a		;98b9   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00fh),a		;98bc   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	set 2,(ix+00fh)		;98bf   ; la nota suelta
	ld a,(0becch)		;98c3   ; FM: ya
	cp 004h		;98c6
	ret nc			;98c8
	cp 003h		;98c9   ; el canal 3?
	ld hl,0becfh		;98cb   ; banderas del ruido y de la envolvente del PSG
	jr nz,calla_ruido		;98ce
	res 1,(hl)		;98d0
	bit 3,(hl)		;98d2
	ret z			;98d4
	res 3,(hl)		;98d5
	set 2,(hl)		;98d7
	ret			;98d9
calla_ruido:		; el ruido del canal fuera
	res 3,(hl)		;98da
	ret			;98dc
codigo:		; un codigo de la partitura: 0xD0-0xDF por la tabla 0x9B9D, 0xE0-0xFE por la tabla 0x98F2 (cada rutina empieza con pop hl)
	cp 0e0h		;98dd   ; 0xD0-0xDF?
	jp c,codigo_d		;98df
	and 01fh		;98e2   ; 0xE0-0xFE: el indice
	push hl			;98e4
	ld hl,098f2h		;98e5   ; la tabla
	add a,a			;98e8
	ld e,a			;98e9
	ld d,000h		;98ea
	add hl,de			;98ec
	ld e,(hl)			;98ed
	inc hl			;98ee
	ld d,(hl)			;98ef
	ex de,hl			;98f0
	jp (hl)			;98f1   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_codigos: 31 rutinas de los codigos 0xE0-0xFE
;   0x98f2..0x9930  (62 bytes)
DATA_98F2:
	defb 030h,099h,046h,099h,030h,099h,046h,099h,063h,099h,08dh,099h,0bbh,099h,0cah,099h	; 98f2  0.F.0.F.c.......
	defb 0e4h,099h,0ebh,099h,0f2h,099h,007h,09ah,00dh,09ah,013h,09ah,01ah,09ah,025h,09ah	; 9902  ..............%.
	defb 02bh,09ah,035h,09ah,050h,09ah,05fh,09ah,065h,09ah,06bh,09ah,071h,09ah,07bh,09ah	; 9912  +.5.P._.e.k.q.{.
	defb 07dh,09ah,0a0h,09ah,0abh,09ah,0b3h,09ah,0cdh,09ah,0e2h,09ah,0e5h,09ah	; 9922  }.............

; ======================================================================
; CODIGO 0x9930..0x9b9d  (621 bytes)
; ======================================================================


cod_e0:		; 0xE0 y 0xE2: el modo del PSG (+0xD: tono, ruido o los dos, 2 bits) y la espera de la nota (+0x13) del byte siguiente; con modo 0 el byte no se gasta
	pop hl			;9930
modo_psg:		; el modo y la espera
	res 7,(ix+00eh)		;9931   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(hl)			;9935
	and 003h		;9936   ; el modo
	ld (ix+00dh),a		;9938   ; el modo PSG (tono/ruido) y la envolvente
	ld b,a			;993b
	inc hl			;993c
	ld a,(hl)			;993d   ; la espera
	ld (ix+013h),a		;993e   ; la espera de la nota de la lista
	ld a,b			;9941
	or a			;9942
	ret nz			;9943
	dec hl			;9944
	ret			;9945
cod_e1:		; 0xE1 y 0xE3: igual, y ademas el ruido en marcha (0xBECF: bit 0 en el canal 3, bit 2 en los demas)
	pop hl			;9946
	ld a,(0becch)		;9947   ; el canal que se toca
	cp 004h		;994a   ; el canal 3?
	ld a,(0becfh)		;994c   ; banderas del ruido y de la envolvente del PSG
	jr nz,ruido_otro		;994f
	set 0,a		;9951
	res 1,a		;9953
	ld (0becfh),a		;9955   ; banderas del ruido y de la envolvente del PSG
	jr modo_psg		;9958
ruido_otro:		; el ruido para los demas
	set 2,a		;995a
	res 3,a		;995c
	ld (0becfh),a		;995e   ; banderas del ruido y de la envolvente del PSG
	jr modo_psg		;9961
cod_e4:		; 0xE4: el periodo del ruido (5 bits): 0xBECD en el canal 3, 0xBECE en los demas
	pop hl			;9963
	inc hl			;9964   ; el dato
	ld a,(hl)			;9965
	and 01fh		;9966   ; 5 bits
	ld b,a			;9968
	ld a,(0becch)		;9969   ; el canal que se toca
	cp 003h		;996c   ; el canal 3?
	ld a,b			;996e
	jr nz,ruido_otro2		;996f
	ld (0becdh),a		;9971   ; el periodo del ruido del canal 3
	ld a,(0becfh)		;9974   ; banderas del ruido y de la envolvente del PSG
	set 0,a		;9977   ; ruido del canal 3 por escribir
	res 1,a		;9979
	ld (0becfh),a		;997b   ; banderas del ruido y de la envolvente del PSG
	ret			;997e
ruido_otro2:		; 0xBECE
	ld (0beceh),a		;997f   ; el periodo del ruido de los otros
	ld a,(0becfh)		;9982   ; banderas del ruido y de la envolvente del PSG
	set 2,a		;9985   ; ruido de otro por escribir
	res 3,a		;9987
	ld (0becfh),a		;9989   ; banderas del ruido y de la envolvente del PSG
	ret			;998c
cod_e5:		; 0xE5: la envolvente del PSG: forma (0xBED0, R#13), periodo alto (0xBED2, R#12) y bajo (0xBED1, R#11), marcados en 0xBECF para escribirse
	pop hl			;998d
	inc hl			;998e   ; el dato
	res 3,(ix+00dh)		;998f   ; el modo PSG (tono/ruido) y la envolvente
	ld a,(hl)			;9993   ; la forma
	ld (0bed0h),a		;9994   ; la forma de la envolvente (R#13)
	ld de,0becfh		;9997   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;999a
	set 5,a		;999b   ; la forma por escribir
	ld (de),a			;999d
	inc hl			;999e
	ld a,(hl)			;999f   ; periodo alto
	ld (0bed2h),a		;99a0   ; el periodo de la envolvente, alto (R#12)
	ld de,0becfh		;99a3   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;99a6
	set 6,a		;99a7   ; el alto por escribir
	ld (de),a			;99a9
	inc hl			;99aa
	ld a,(hl)			;99ab   ; periodo bajo
	ld (0bed1h),a		;99ac   ; el periodo de la envolvente, bajo (R#11)
	ld de,0becfh		;99af   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;99b2
	set 7,a		;99b3   ; el bajo por escribir
	ld (de),a			;99b5
	set 2,(ix+00dh)		;99b6   ; con envolvente
	ret			;99ba
cod_e6:		; 0xE6: sin envolvente
	pop hl			;99bb
	ld de,0becfh		;99bc   ; banderas del ruido y de la envolvente del PSG
	xor a			;99bf
	ld (de),a			;99c0
	ld a,(ix+00dh)		;99c1   ; el modo PSG (tono/ruido) y la envolvente
	and 0f3h		;99c4
	ld (ix+00dh),a		;99c6   ; el modo PSG (tono/ruido) y la envolvente
	ret			;99c9
cod_e7:		; 0xE7: las frecuencias de los tambores (tabla 0xA3D2[n] a +0x22/+0x23, se escriben en el golpe siguiente)
	pop hl			;99ca
	inc hl			;99cb
	ld a,(hl)			;99cc
	ld de,0a3d2h		;99cd   ; las frecuencias de los tambores
	add a,a			;99d0
	add a,e			;99d1
	ld e,a			;99d2
	jr nc,tambor_pon		;99d3
	inc d			;99d5
tambor_pon:		; +0x22/+0x23
	ld a,(de)			;99d6
	ld (ix+022h),a		;99d7   ; las frecuencias de los tambores (puntero)
	inc de			;99da
	ld a,(de)			;99db
	ld (ix+023h),a		;99dc   ; las frecuencias de los tambores (alto)
	set 6,(ix+00fh)		;99df   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;99e3
cod_e8:		; 0xE8: cuanto suena la nota antes de soltarse (+0x24)
	pop hl			;99e4
	inc hl			;99e5
	ld a,(hl)			;99e6
	ld (ix+024h),a		;99e7   ; cuanto suena la nota antes de soltarla
	ret			;99ea
cod_e9:		; 0xE9: la unidad de tiempo (+0x14)
	pop hl			;99eb
	inc hl			;99ec
	ld a,(hl)			;99ed
	ld (ix+014h),a		;99ee   ; la unidad de tiempo
	ret			;99f1
cod_ea:		; 0xEA: el volumen (+0x15; en FM al reves, 4 bits) y marca escribirlo
	pop hl			;99f2
	inc hl			;99f3
	ld a,(0becch)		;99f4   ; el canal que se toca
	cp 004h		;99f7
	ld a,(hl)			;99f9
	jr c,pon_volumen		;99fa
	cpl			;99fc
	and 00fh		;99fd
pon_volumen:		; +0x15
	ld (ix+015h),a		;99ff   ; el volumen del canal
	set 5,(ix+00fh)		;9a02   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9a06
cod_eb:		; 0xEB: +0xF bit 0 a 1
	pop hl			;9a07
	set 0,(ix+00fh)		;9a08   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9a0c
cod_ec:		; 0xEC: +0xF bit 0 a 0
	pop hl			;9a0d
	res 0,(ix+00fh)		;9a0e   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9a12
cod_ed:		; 0xED: 0xBEF8 = 1 (el golpe siguiente lleva el bit 4 del ritmo)
	pop hl			;9a13
	ld a,001h		;9a14
	ld (0bef8h),a		;9a16   ; el bit 4 del golpe siguiente (0xED)
	ret			;9a19
cod_ee:		; 0xEE: desafinado: +0x26 se suma a la frecuencia
	pop hl			;9a1a
	inc hl			;9a1b
	ld a,(hl)			;9a1c
	ld (ix+026h),a		;9a1d   ; el desafinado
	set 1,(ix+00eh)		;9a20   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a24
cod_ef:		; 0xEF: sin desafinar
	pop hl			;9a25
	res 1,(ix+00eh)		;9a26   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a2a
cod_f0:		; 0xF0: sin vibrato
	pop hl			;9a2b
	ld a,(ix+00eh)		;9a2c   ; banderas: vibrato, ligado, lista, desafinado
	and 0e2h		;9a2f
	ld (ix+00eh),a		;9a31   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a34
cod_f1:		; 0xF1: vibrato: cuanto (+0x1C, 4 bits bajos) y cada cuantos cuadros (+0x1B, altos)
	pop hl			;9a35
	inc hl			;9a36
	ld a,(ix+00eh)		;9a37   ; banderas: vibrato, ligado, lista, desafinado
	or 014h		;9a3a
	ld (ix+00eh),a		;9a3c   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(hl)			;9a3f
	and 00fh		;9a40
	ld (ix+01ch),a		;9a42   ; cuanto vibra
	ld a,(hl)			;9a45
	and 0f0h		;9a46
	rrca			;9a48
	rrca			;9a49
	rrca			;9a4a
	rrca			;9a4b
	ld (ix+01bh),a		;9a4c   ; cada cuantos cuadros el vibrato
	ret			;9a4f
cod_f2:		; 0xF2: el retraso del vibrato (+0x1A)
	pop hl			;9a50
	inc hl			;9a51
	ld a,(hl)			;9a52
	ld (ix+01ah),a		;9a53   ; el retraso del vibrato
	ld a,(ix+00eh)		;9a56   ; banderas: vibrato, ligado, lista, desafinado
	or 00ch		;9a59
	ld (ix+00eh),a		;9a5b   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a5e
cod_f3:		; 0xF3: sin retraso
	pop hl			;9a5f
	res 3,(ix+00eh)		;9a60   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a64
cod_f4:		; 0xF4: nota ligada: solo frecuencia (+0xE bit 6)
	pop hl			;9a65
	set 6,(ix+00eh)		;9a66   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a6a
cod_f5:		; 0xF5: nota ligada: solo volumen (+0xE bit 5)
	pop hl			;9a6b
	set 5,(ix+00eh)		;9a6c   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a70
cod_f6:		; 0xF6: notas normales
	pop hl			;9a71
	ld a,(ix+00eh)		;9a72   ; banderas: vibrato, ligado, lista, desafinado
	and 09fh		;9a75
	ld (ix+00eh),a		;9a77   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a7a
cod_f7:		; 0xF7: nada
	pop hl			;9a7b
	ret			;9a7c
cod_f8:		; 0xF8: el instrumento FM: los 4 bits altos (+0x27) uno del OPLL; 0, uno propio de la tabla 0xA382 (+0x20/+0x21)
	pop hl			;9a7d
	inc hl			;9a7e
	ld a,(hl)			;9a7f
	and 0f0h		;9a80
	ld (ix+027h),a		;9a82   ; el instrumento del OPLL
	or a			;9a85
	jr nz,instr_marca		;9a86
	ld a,(hl)			;9a88
instr_propio:		; el puntero del instrumento propio
	ld de,0a382h		;9a89   ; los instrumentos propios
	add a,a			;9a8c
	add a,e			;9a8d
	ld e,a			;9a8e
	jr nc,L_9A92		;9a8f
	inc d			;9a91
L_9A92:
	ld a,(de)			;9a92
	ld (ix+020h),a		;9a93   ; el instrumento propio (puntero)
	inc de			;9a96
	ld a,(de)			;9a97
	ld (ix+021h),a		;9a98   ; el instrumento propio (alto)
instr_marca:		; +0xF bit 7: escribir el instrumento
	set 7,(ix+00fh)		;9a9b   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9a9f
cod_f9:		; 0xF9: llamada: salta y guarda la vuelta en +7/+8
	pop hl			;9aa0
	call salta_a		;9aa1
	ld (ix+007h),e		;9aa4   ; la vuelta de la llamada (0xF9)
	ld (ix+008h),d		;9aa7   ; la vuelta de la llamada (alto)
	ret			;9aaa
cod_fa:		; 0xFA: vuelve de la llamada
	pop hl			;9aab
	ld l,(ix+007h)		;9aac   ; la vuelta de la llamada (0xF9)
	ld h,(ix+008h)		;9aaf   ; la vuelta de la llamada (alto)
	ret			;9ab2
cod_fb:		; 0xFB: repite: n veces (con la cuenta +5) salta a la direccion; luego sigue
	pop hl			;9ab3
	inc hl			;9ab4
	ld a,(ix+005h)		;9ab5   ; la cuenta + 1
	inc a			;9ab8
	cp (hl)			;9ab9   ; hechas?
	jr z,repe_fin		;9aba
	ld (ix+005h),a		;9abc   ; la cuenta de la repeticion (0xFB)
salta_a:		; HL = la direccion del dato - 1
	inc hl			;9abf   ; la direccion
	ld e,(hl)			;9ac0
	inc hl			;9ac1
	ld d,(hl)			;9ac2
	ex de,hl			;9ac3   ; a HL
	dec hl			;9ac4   ; - 1: el bucle suma 1
	ret			;9ac5
repe_fin:		; las veces hechas: cuenta a 0 y sigue
	inc hl			;9ac6
	inc hl			;9ac7
	ld (ix+005h),000h		;9ac8   ; la cuenta de la repeticion (0xFB)
	ret			;9acc
cod_fc:		; 0xFC: otra repeticion (cuenta +6), para anidar
	pop hl			;9acd
	inc hl			;9ace
	ld a,(ix+006h)		;9acf   ; la cuenta de la otra repeticion (0xFC)
	inc a			;9ad2
	cp (hl)			;9ad3
	jr z,repe2_fin		;9ad4
	ld (ix+006h),a		;9ad6   ; la cuenta de la otra repeticion (0xFC)
	jr salta_a		;9ad9
repe2_fin:		; hechas: cuenta a 0
	inc hl			;9adb
	inc hl			;9adc
	ld (ix+006h),000h		;9add   ; la cuenta de la otra repeticion (0xFC)
	ret			;9ae1
cod_fd:		; 0xFD: salta
	pop hl			;9ae2
	jr salta_a		;9ae3
cod_fe:		; 0xFE: el modo de nota (+0x1F: normal, ligada, lista); 0x40 prepara el ritmo (0x9B20); 1 guarda +0xE/+0xF en +0x2A/+0x2B y los pone a 0; al salir de 1, los recupera
	pop hl			;9ae5
	inc hl			;9ae6   ; el dato
	ld b,(ix+01fh)		;9ae7   ; el modo de nota (normal, ligada, lista)
	ld a,(hl)			;9aea   ; el modo nuevo
	cp 040h		;9aeb   ; 0x40?
	call z,prepara_ritmo		;9aed
	ld (ix+01fh),a		;9af0   ; el modo de nota (normal, ligada, lista)
	cp 001h		;9af3   ; 1?
	ld a,b			;9af5   ; el de antes
	jp z,modo_vuelve		;9af6
	cp 001h		;9af9   ; el de antes era 1?
	ret nz			;9afb
	ld a,(ix+00eh)		;9afc   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+02ah),a		;9aff   ; las banderas guardadas (+0xE)
	ld a,(ix+00fh)		;9b02   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ld (ix+02bh),a		;9b05   ; las banderas guardadas (+0xF)
	xor a			;9b08   ; a 0
	ld (ix+00eh),a		;9b09   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00fh),a		;9b0c   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9b0f
modo_vuelve:		; al salir del modo 1, +0xE y +0xF como estaban
	cp 001h		;9b10
	ret nz			;9b12
	ld a,(ix+02ah)		;9b13   ; las banderas guardadas (+0xE)
	ld (ix+00eh),a		;9b16   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(ix+02bh)		;9b19   ; las banderas guardadas (+0xF)
	ld (ix+00fh),a		;9b1c   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9b1f
prepara_ritmo:		; OPLL: modo ritmo (R#0x0E), frecuencias de los tambores (R#0x16-0x18, 0x26-0x28) y volumenes al maximo (R#0x36-0x38), con esperas
	exx			;9b20
	ld a,00eh		;9b21   ; modo ritmo
	ld e,020h		;9b23
	call escribe_opll		;9b25
	ld b,010h		;9b28
L_9B2A:
	djnz L_9B2A		;9b2a
	ld a,016h		;9b2c   ; R#0x16
	ld e,020h		;9b2e
	call escribe_opll		;9b30
	ld b,010h		;9b33
L_9B35:
	djnz L_9B35		;9b35
	ld a,017h		;9b37   ; R#0x17
	ld e,050h		;9b39
	call escribe_opll		;9b3b
	ld b,010h		;9b3e
L_9B40:
	djnz L_9B40		;9b40
	ld a,018h		;9b42   ; R#0x18
	ld e,0c0h		;9b44
	call escribe_opll		;9b46
	ld b,010h		;9b49
L_9B4B:
	djnz L_9B4B		;9b4b
	ld a,026h		;9b4d   ; R#0x26
	ld e,005h		;9b4f
	call escribe_opll		;9b51
	ld b,010h		;9b54
L_9B56:
	djnz L_9B56		;9b56
	ld a,027h		;9b58   ; R#0x27
	ld e,005h		;9b5a
	call escribe_opll		;9b5c
	ld b,010h		;9b5f
L_9B61:
	djnz L_9B61		;9b61
	ld a,028h		;9b63   ; R#0x28
	ld e,001h		;9b65
	call escribe_opll		;9b67
	ld b,010h		;9b6a
L_9B6C:
	djnz L_9B6C		;9b6c
	ld a,036h		;9b6e   ; R#0x36: volumen al maximo
	ld e,000h		;9b70
	call escribe_opll		;9b72
	ld b,010h		;9b75
L_9B77:
	djnz L_9B77		;9b77
	ld a,037h		;9b79   ; R#0x37
	ld e,000h		;9b7b
	call escribe_opll		;9b7d
	ld b,010h		;9b80
L_9B82:
	djnz L_9B82		;9b82
	ld a,038h		;9b84   ; R#0x38
	ld e,000h		;9b86
	call escribe_opll		;9b88
	exx			;9b8b   ; los registros otra vez
	ret			;9b8c
codigo_d:		; 0xD0-0xDF: tabla 0x9B9D
	and 00fh		;9b8d   ; el indice
	push hl			;9b8f
	ld hl,09b9dh		;9b90   ; la tabla
	add a,a			;9b93   ; x 2
	ld e,a			;9b94
	ld d,000h		;9b95
	add hl,de			;9b97
	ld e,(hl)			;9b98
	inc hl			;9b99
	ld d,(hl)			;9b9a
	ex de,hl			;9b9b   ; HL = la rutina
	jp (hl)			;9b9c   ; a ella

; ----------------------------------------------------------------------
; DATOS tabla_codigos_d: 16 rutinas de los codigos 0xD0-0xDF
;   0x9b9d..0x9bbd  (32 bytes)
DATA_9B9D:
	defb 0bdh,09bh,0c9h,09bh,0d5h,09bh,0e1h,09bh,0edh,09bh,0f9h,09bh,005h,09ch,011h,09ch	; 9b9d  ................
	defb 024h,09ch,02bh,09ch,032h,09ch,039h,09ch,040h,09ch,047h,09ch,04eh,09ch,055h,09ch	; 9bad  $.+.2.9.@.G.N.U.

; ======================================================================
; CODIGO 0x9bbd..0x9d2a  (365 bytes)
; ======================================================================


cod_d0:		; 0xD0-0xD7: la octava; en FM el bloque (+9 = 0x0F, 0x0D ... 0x01: bloque 7 a 0 con el bit 0); en el PSG, los 4 bits bajos del codigo
	pop hl			;9bbd
	ld a,(0becch)		;9bbe   ; el canal que se toca
	cp 004h		;9bc1
	jr c,octava_psg		;9bc3
	ld a,00fh		;9bc5
	jr pon_octava		;9bc7
cod_d1:		; 0xD1: bloque 6
	pop hl			;9bc9
	ld a,(0becch)		;9bca   ; el canal que se toca
	cp 004h		;9bcd
	jr c,octava_psg		;9bcf
	ld a,00dh		;9bd1
	jr pon_octava		;9bd3
cod_d2:		; 0xD2: bloque 5
	pop hl			;9bd5
	ld a,(0becch)		;9bd6   ; el canal que se toca
	cp 004h		;9bd9
	jr c,octava_psg		;9bdb
	ld a,00bh		;9bdd
	jr pon_octava		;9bdf
cod_d3:		; 0xD3: bloque 4
	pop hl			;9be1
	ld a,(0becch)		;9be2   ; el canal que se toca
	cp 004h		;9be5
	jr c,octava_psg		;9be7
	ld a,009h		;9be9
	jr pon_octava		;9beb
cod_d4:		; 0xD4: bloque 3
	pop hl			;9bed
	ld a,(0becch)		;9bee   ; el canal que se toca
	cp 004h		;9bf1
	jr c,octava_psg		;9bf3
	ld a,007h		;9bf5
	jr pon_octava		;9bf7
cod_d5:		; 0xD5: bloque 2
	pop hl			;9bf9
	ld a,(0becch)		;9bfa   ; el canal que se toca
	cp 004h		;9bfd
	jr c,octava_psg		;9bff
	ld a,005h		;9c01
	jr pon_octava		;9c03
cod_d6:		; 0xD6: bloque 1
	pop hl			;9c05
	ld a,(0becch)		;9c06   ; el canal que se toca
	cp 004h		;9c09
	jr c,octava_psg		;9c0b
	ld a,003h		;9c0d
	jr pon_octava		;9c0f
cod_d7:		; 0xD7: bloque 0
	pop hl			;9c11
	ld a,(0becch)		;9c12   ; el canal que se toca
	cp 004h		;9c15
	jr c,octava_psg		;9c17
	ld a,001h		;9c19
	jr pon_octava		;9c1b
octava_psg:		; PSG: la octava del codigo
	ld a,(hl)			;9c1d
	and 00fh		;9c1e
pon_octava:		; +9
	ld (ix+009h),a		;9c20   ; la octava (PSG) o el bloque (FM)
	ret			;9c23
cod_d8:		; 0xD8-0xDF: un byte a 0xBEEE-0xBEF5 (uno por codigo)
	pop hl			;9c24
	inc hl			;9c25
	ld a,(hl)			;9c26
	ld (0beeeh),a		;9c27   ; el dato del codigo 0xD8
	ret			;9c2a
cod_d9:		; 0xD9: 0xBEEF
	pop hl			;9c2b
	inc hl			;9c2c
	ld a,(hl)			;9c2d
	ld (0beefh),a		;9c2e   ; el dato del codigo 0xD9
	ret			;9c31
cod_da:		; 0xDA: 0xBEF0
	pop hl			;9c32
	inc hl			;9c33
	ld a,(hl)			;9c34
	ld (0bef0h),a		;9c35   ; el dato del codigo 0xDA
	ret			;9c38
cod_db:		; 0xDB: 0xBEF1
	pop hl			;9c39
	inc hl			;9c3a
	ld a,(hl)			;9c3b
	ld (0bef1h),a		;9c3c   ; el dato del codigo 0xDB
	ret			;9c3f
cod_dc:		; 0xDC: 0xBEF2
	pop hl			;9c40
	inc hl			;9c41
	ld a,(hl)			;9c42
	ld (0bef2h),a		;9c43   ; el dato del codigo 0xDC
	ret			;9c46
cod_dd:		; 0xDD: 0xBEF3
	pop hl			;9c47
	inc hl			;9c48
	ld a,(hl)			;9c49
	ld (0bef3h),a		;9c4a   ; el dato del codigo 0xDD
	ret			;9c4d
cod_de:		; 0xDE: 0xBEF4
	pop hl			;9c4e
	inc hl			;9c4f
	ld a,(hl)			;9c50
	ld (0bef4h),a		;9c51   ; el dato del codigo 0xDE
	ret			;9c54
cod_df:		; 0xDF: 0xBEF5
	pop hl			;9c55
	inc hl			;9c56
	ld a,(hl)			;9c57
	ld (0bef5h),a		;9c58   ; el dato del codigo 0xDF
	ret			;9c5b
psg:		; cada cuadro, el PSG (0x9C62) y el FM (0x9D36)
	call psg_escribe		;9c5c
	jp fm		;9c5f
psg_escribe:		; tonos y volumenes, ruido, envolvente y mezclador
	call psg_canales		;9c62
	call psg_ruido		;9c65
	call psg_envolvente		;9c68
	jp psg_mezcla		;9c6b
psg_canales:		; los 3 canales PSG: periodo (R#0-5) y volumen (R#8-10), de +0xA, +0xB y +0xC de cada registro
	ld b,000h		;9c6e   ; R#0 en adelante
	ld c,008h		;9c70   ; R#8 en adelante
	ld hl,0bd0ah		;9c72   ; canal 1: la frecuencia que se escribe
	call psg_canal		;9c75
	ld hl,0bd36h		;9c78   ; canal 2: la frecuencia que se escribe
	call psg_canal		;9c7b
	ld hl,0bd62h		;9c7e   ; canal 3: la frecuencia que se escribe
psg_canal:		; periodo bajo, alto y volumen (no si la envolvente ya esta escrita)
	ld e,(hl)			;9c81   ; el periodo bajo
	ld a,b			;9c82   ; R#0, 2 o 4
	call 08028h		;9c83   ; -> carg2 escribe_psg
	inc hl			;9c86   ; el periodo alto
	inc b			;9c87
	ld e,(hl)			;9c88   ; el periodo alto
	ld a,b			;9c89   ; R#1, 3 o 5
	call 08028h		;9c8a   ; -> carg2 escribe_psg
	inc hl			;9c8d   ; el volumen
	ld e,(hl)			;9c8e
	ld a,c			;9c8f   ; R#8, 9 o 10
	inc b			;9c90
	inc c			;9c91
	inc hl			;9c92   ; el modo
	bit 3,(hl)		;9c93   ; envolvente ya escrita?
	ret nz			;9c95
	call 08028h		;9c96   ; -> carg2 escribe_psg | se escribe
	bit 2,(hl)		;9c99   ; con envolvente...
	ret z			;9c9b
	set 3,(hl)		;9c9c   ; ...marcada como escrita
	ret			;9c9e
psg_ruido:		; el periodo del ruido (R#6) del canal 3 (0xBECD) o de otro (0xBECE), segun 0xBECF
	ld hl,0becfh		;9c9f   ; banderas del ruido y de la envolvente del PSG
	bit 0,(hl)		;9ca2   ; el del canal 3?
	jr z,psg_ruido2		;9ca4
	res 0,(hl)		;9ca6   ; atendido
	set 1,(hl)		;9ca8
	ld a,(0becdh)		;9caa   ; el periodo del ruido del canal 3
	ld e,a			;9cad
	ld a,006h		;9cae   ; R#6
	call 08028h		;9cb0   ; -> carg2 escribe_psg
	ret			;9cb3
psg_ruido2:		; el de los demas
	bit 1,(hl)		;9cb4   ; ya escrito el del 3?
	ret nz			;9cb6
	bit 2,(hl)		;9cb7   ; el de otro?
	ret z			;9cb9
	res 2,(hl)		;9cba   ; atendido
	set 3,(hl)		;9cbc
	ld a,(0beceh)		;9cbe   ; el periodo del ruido de los otros
	ld e,a			;9cc1
	ld a,006h		;9cc2   ; R#6
	call 08028h		;9cc4   ; -> carg2 escribe_psg
	ret			;9cc7
psg_envolvente:		; la envolvente marcada en 0xBECF: R#11, R#12 y R#13
	ld hl,0becfh		;9cc8   ; banderas del ruido y de la envolvente del PSG
	bit 7,(hl)		;9ccb   ; envolvente nueva?
	ret z			;9ccd
	res 7,(hl)		;9cce   ; atendida
	ld a,(0bed1h)		;9cd0   ; el periodo de la envolvente, bajo (R#11)
	ld e,a			;9cd3
	ld a,00bh		;9cd4   ; R#11
	call 08028h		;9cd6   ; -> carg2 escribe_psg
	bit 6,(hl)		;9cd9   ; el alto?
	ret z			;9cdb
	res 6,(hl)		;9cdc
	ld a,(0bed2h)		;9cde   ; el periodo de la envolvente, alto (R#12)
	ld e,a			;9ce1
	ld a,00ch		;9ce2   ; R#12
	call 08028h		;9ce4   ; -> carg2 escribe_psg
	bit 5,(hl)		;9ce7   ; la forma?
	ret z			;9ce9
	res 5,(hl)		;9cea
	ld a,(0bed0h)		;9cec   ; la forma de la envolvente (R#13)
	ld e,a			;9cef
	ld a,00dh		;9cf0   ; R#13
	call 08028h		;9cf2   ; -> carg2 escribe_psg
	ret			;9cf5
psg_mezcla:		; R#7: tono y ruido de cada canal segun su modo (+0xD), de las tablas 0x9D2A/0x9D2E/0x9D32
	ld hl,0bd0dh		;9cf6   ; canal 1: el modo PSG (tono/ruido) y la envolvente
	ld a,(hl)			;9cf9   ; su modo
	ld hl,09d2ah		;9cfa   ; sus bits de R#7
	call tabla_a		;9cfd
	ld b,(hl)			;9d00   ; B
	ld hl,0bd39h		;9d01   ; canal 2: el modo PSG (tono/ruido) y la envolvente
	ld a,(hl)			;9d04   ; su modo
	ld hl,09d2eh		;9d05   ; sus bits
	call tabla_a		;9d08
	ld c,(hl)			;9d0b   ; C
	ld hl,0bd65h		;9d0c   ; canal 3: el modo PSG (tono/ruido) y la envolvente
	ld a,(hl)			;9d0f   ; su modo
	ld hl,09d32h		;9d10   ; sus bits
	call tabla_a		;9d13
	ld a,(hl)			;9d16   ; los tres juntos
	or b			;9d17
	or c			;9d18
pon_r7:		; R#7 = A (y en 0xBECB)
	ld e,a			;9d19
	ld (0becbh),a		;9d1a   ; el mezclador del PSG (R#7)
	ld a,007h		;9d1d
	call 08028h		;9d1f   ; -> carg2 escribe_psg
	ret			;9d22
tabla_a:		; HL = HL + (A and 3)
	and 003h		;9d23
	ld e,a			;9d25
	ld d,000h		;9d26
	add hl,de			;9d28
	ret			;9d29

; ----------------------------------------------------------------------
; DATOS bits_r7: los bits de R#7 por modo (nada, tono, ruido, los dos) de cada
;   canal PSG
;   0x9d2a..0x9d36  (12 bytes)
DATA_9D2A:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 9d2a  ............

; ======================================================================
; CODIGO 0x9d36..0xa25f  (1321 bytes)
; ======================================================================


fm:		; cada cuadro, el FM: calcula los registros que han cambiado (0x9D3C) y los escribe (0xA003)
	call fm_calcula		;9d36
	jp fm_escribe		;9d39
fm_calcula:		; copia de los registros del OPLL de los 6 canales FM (4-9): F-number bajo (R#0x10-0x15, 0xBED6-0xBEDB), bloque y nota (R#0x20-0x25, 0xBEDC-0xBEE1) e instrumento/volumen (R#0x30-0x35, 0xBEE2-0xBEE7); en 0xBED3-0xBED5 un bit por registro cambiado
	ld ix,0bed3h		;9d3c   ; los bits de cambiados
	ld bc,0bee8h		;9d40   ; el valor que se calcula
	ld de,0bed6h		;9d43   ; copia de R#0x10-0x15 (frecuencias)
	ld hl,0bd8eh		;9d46   ; F-number del canal 4
	ld a,(de)			;9d49   ; la copia
	res 0,(ix+000h)		;9d4a   ; sin cambio...
	cp (hl)			;9d4e   ; cambiado?
	jr z,fm_f5		;9d4f
	set 0,(ix+000h)		;9d51   ; ...cambiado
	ld a,(hl)			;9d55   ; la nueva
	ld (de),a			;9d56   ; a la copia
fm_f5:		; canal 5
	ld hl,0bdbah		;9d57   ; canal 5: la frecuencia que se escribe
	inc de			;9d5a
	ld a,(de)			;9d5b
	res 1,(ix+000h)		;9d5c
	cp (hl)			;9d60
	jr z,fm_f6		;9d61
	set 1,(ix+000h)		;9d63
	ld a,(hl)			;9d67
	ld (de),a			;9d68
fm_f6:		; canal 6
	ld hl,0bde6h		;9d69   ; canal 6: la frecuencia que se escribe
	inc de			;9d6c
	ld a,(de)			;9d6d
	res 2,(ix+000h)		;9d6e
	cp (hl)			;9d72
	jr z,fm_f7		;9d73
	set 2,(ix+000h)		;9d75
	ld a,(hl)			;9d79
	ld (de),a			;9d7a
fm_f7:		; canal 7
	ld hl,0be12h		;9d7b   ; canal 7: la frecuencia que se escribe
	inc de			;9d7e
	ld a,(de)			;9d7f
	res 3,(ix+000h)		;9d80
	cp (hl)			;9d84
	jr z,fm_f8		;9d85
	set 3,(ix+000h)		;9d87
	ld a,(hl)			;9d8b
	ld (de),a			;9d8c
fm_f8:		; canal 8
	ld hl,0be3eh		;9d8d   ; canal 8: la frecuencia que se escribe
	inc de			;9d90
	ld a,(de)			;9d91
	res 4,(ix+000h)		;9d92
	cp (hl)			;9d96
	jr z,fm_f9		;9d97
	set 4,(ix+000h)		;9d99
	ld a,(hl)			;9d9d
	ld (de),a			;9d9e
fm_f9:		; canal 9
	ld hl,0be6ah		;9d9f   ; canal 9: la frecuencia que se escribe
	inc de			;9da2
	ld a,(de)			;9da3
	res 5,(ix+000h)		;9da4
	cp (hl)			;9da8
	jr z,fm_bloque4		;9da9
	set 5,(ix+000h)		;9dab
	ld a,(hl)			;9daf
	ld (de),a			;9db0
fm_bloque4:		; canal 4: R#0x20 = la copia (bits altos) con el bloque y el bit 8 de la frecuencia (+9); con +9 bit 7 (canales 7-9) y bloque menor que 7, un bloque mas (+2); con +0xF bit 0, el sustain (bit 5)
	ld hl,0bd8dh		;9db1   ; canal 4: la octava (PSG) o el bloque (FM)
	inc de			;9db4   ; la copia siguiente
	ld a,(hl)			;9db5   ; el bloque
	bit 7,a		;9db6   ; en silencio?
	jr z,fm_bloque4b		;9db8
	and 00fh		;9dba   ; el bloque 7 ya es el ultimo
	cp 00fh		;9dbc
	jr z,fm_bloque4b		;9dbe
	ld a,(de)			;9dc0   ; la copia...
	and 0f0h		;9dc1   ; ...sin el bloque
	or (hl)			;9dc3   ; con el nuevo
	inc a			;9dc4   ; + 2: un bloque mas
	inc a			;9dc5
	ld (bc),a			;9dc6   ; el valor
	jr fm_sus4		;9dc7
fm_bloque4b:		; sin sumar
	ld a,(de)			;9dc9   ; la copia...
	and 0f0h		;9dca   ; ...sin el bloque
	or (hl)			;9dcc   ; con el nuevo
	ld (bc),a			;9dcd   ; el valor
fm_sus4:		; el sustain
	ld hl,0bd93h		;9dce   ; canal 4: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9dd1   ; sustain?
	jr z,fm_cambio4		;9dd3
	ld a,(bc)			;9dd5
	set 5,a		;9dd6   ; bit 5
	ld (bc),a			;9dd8
fm_cambio4:		; cambiado?
	ld a,(bc)			;9dd9   ; el valor
	ex de,hl			;9dda
	res 6,(ix+000h)		;9ddb   ; sin cambio...
	cp (hl)			;9ddf   ; igual que la copia?
	jr z,fm_bloque5		;9de0
	set 6,(ix+000h)		;9de2   ; ...cambiado
	ld (hl),a			;9de6   ; a la copia
fm_bloque5:		; canal 5
	ex de,hl			;9de7
	ld hl,0bdb9h		;9de8   ; canal 5: la octava (PSG) o el bloque (FM)
	inc de			;9deb   ; la copia siguiente
	ld a,(hl)			;9dec   ; el bloque
	bit 7,a		;9ded   ; en silencio?
	jr z,fm_bloque5b		;9def
	and 00fh		;9df1
	cp 00fh		;9df3
	jr z,fm_bloque5b		;9df5
	ld a,(de)			;9df7   ; la copia...
	and 0f0h		;9df8   ; ...sin el bloque
	or (hl)			;9dfa   ; con el nuevo
	inc a			;9dfb
	inc a			;9dfc
	ld (bc),a			;9dfd   ; el valor
	jr fm_sus5		;9dfe
fm_bloque5b:		; sin sumar
	ld a,(de)			;9e00   ; la copia...
	and 0f0h		;9e01   ; ...sin el bloque
	or (hl)			;9e03   ; con el nuevo
	ld (bc),a			;9e04   ; el valor
fm_sus5:		; el sustain
	ld hl,0bdbfh		;9e05   ; canal 5: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9e08   ; sustain?
	jr z,fm_cambio5		;9e0a
	ld a,(bc)			;9e0c
	set 5,a		;9e0d
	ld (bc),a			;9e0f
fm_cambio5:		; cambiado?
	ld a,(bc)			;9e10   ; el valor
	ex de,hl			;9e11
	res 7,(ix+000h)		;9e12   ; sin cambio...
	cp (hl)			;9e16   ; igual que la copia?
	jr z,fm_bloque6		;9e17
	set 7,(ix+000h)		;9e19   ; ...cambiado
	ld (hl),a			;9e1d   ; a la copia
fm_bloque6:		; canal 6
	ex de,hl			;9e1e
	ld hl,0bde5h		;9e1f   ; canal 6: la octava (PSG) o el bloque (FM)
	inc de			;9e22   ; la copia siguiente
	ld a,(hl)			;9e23   ; el bloque
	bit 7,a		;9e24   ; en silencio?
	jr z,fm_bloque6b		;9e26
	and 00fh		;9e28
	cp 00fh		;9e2a
	jr z,fm_bloque6b		;9e2c
	ld a,(de)			;9e2e   ; la copia...
	and 0f0h		;9e2f   ; ...sin el bloque
	or (hl)			;9e31   ; con el nuevo
	inc a			;9e32
	inc a			;9e33
	ld (bc),a			;9e34   ; el valor
	jr fm_sus6		;9e35
fm_bloque6b:		; sin sumar
	ld a,(de)			;9e37   ; la copia...
	and 0f0h		;9e38   ; ...sin el bloque
	or (hl)			;9e3a   ; con el nuevo
	ld (bc),a			;9e3b   ; el valor
fm_sus6:		; el sustain
	ld hl,0bdebh		;9e3c   ; canal 6: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9e3f   ; sustain?
	jr z,fm_cambio6		;9e41
	ld a,(bc)			;9e43
	set 5,a		;9e44
	ld (bc),a			;9e46
fm_cambio6:		; cambiado?
	ld a,(bc)			;9e47   ; el valor
	ex de,hl			;9e48
	res 0,(ix+001h)		;9e49   ; sin cambio...
	cp (hl)			;9e4d   ; igual que la copia?
	jr z,fm_bloque7		;9e4e
	set 0,(ix+001h)		;9e50   ; ...cambiado
	ld (hl),a			;9e54   ; a la copia
fm_bloque7:		; canal 7
	ex de,hl			;9e55
	ld hl,0be11h		;9e56   ; canal 7: la octava (PSG) o el bloque (FM)
	inc de			;9e59   ; la copia siguiente
	ld a,(hl)			;9e5a   ; el bloque
	bit 7,a		;9e5b   ; en silencio?
	jr z,fm_bloque7b		;9e5d
	and 00fh		;9e5f
	cp 00fh		;9e61
	jr z,fm_bloque7b		;9e63
	ld a,(de)			;9e65   ; la copia...
	and 0f0h		;9e66   ; ...sin el bloque
	or (hl)			;9e68   ; con el nuevo
	inc a			;9e69
	inc a			;9e6a
	ld (bc),a			;9e6b   ; el valor
	jr fm_sus7		;9e6c
fm_bloque7b:		; sin sumar
	ld a,(de)			;9e6e   ; la copia...
	and 0f0h		;9e6f   ; ...sin el bloque
	or (hl)			;9e71   ; con el nuevo
	ld (bc),a			;9e72   ; el valor
fm_sus7:		; el sustain
	ld hl,0be17h		;9e73   ; canal 7: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9e76   ; sustain?
	jr z,fm_cambio7		;9e78
	ld a,(bc)			;9e7a
	set 5,a		;9e7b
	ld (bc),a			;9e7d
fm_cambio7:		; cambiado?
	ld a,(bc)			;9e7e   ; el valor
	ex de,hl			;9e7f
	res 1,(ix+001h)		;9e80   ; sin cambio...
	cp (hl)			;9e84   ; igual que la copia?
	jr z,fm_bloque8		;9e85
	set 1,(ix+001h)		;9e87   ; ...cambiado
	ld (hl),a			;9e8b   ; a la copia
fm_bloque8:		; canal 8
	ex de,hl			;9e8c
	ld hl,0be3dh		;9e8d   ; canal 8: la octava (PSG) o el bloque (FM)
	inc de			;9e90   ; la copia siguiente
	ld a,(hl)			;9e91   ; el bloque
	bit 7,a		;9e92   ; en silencio?
	jr z,fm_bloque8b		;9e94
	and 00fh		;9e96
	cp 00fh		;9e98
	jr z,fm_bloque8b		;9e9a
	ld a,(de)			;9e9c   ; la copia...
	and 0f0h		;9e9d   ; ...sin el bloque
	or (hl)			;9e9f   ; con el nuevo
	inc a			;9ea0
	inc a			;9ea1
	ld (bc),a			;9ea2   ; el valor
	jr fm_sus8		;9ea3
fm_bloque8b:		; sin sumar
	ld a,(de)			;9ea5   ; la copia...
	and 0f0h		;9ea6   ; ...sin el bloque
	or (hl)			;9ea8   ; con el nuevo
	ld (bc),a			;9ea9   ; el valor
fm_sus8:		; el sustain
	ld hl,0be43h		;9eaa   ; canal 8: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9ead   ; sustain?
	jr z,fm_cambio8		;9eaf
	ld a,(bc)			;9eb1
	set 5,a		;9eb2
	ld (bc),a			;9eb4
fm_cambio8:		; cambiado?
	ld a,(bc)			;9eb5   ; el valor
	ex de,hl			;9eb6
	res 2,(ix+001h)		;9eb7   ; sin cambio...
	cp (hl)			;9ebb   ; igual que la copia?
	jr z,fm_bloque9		;9ebc
	set 2,(ix+001h)		;9ebe   ; ...cambiado
	ld (hl),a			;9ec2   ; a la copia
fm_bloque9:		; canal 9
	ex de,hl			;9ec3
	ld hl,0be69h		;9ec4   ; canal 9: la octava (PSG) o el bloque (FM)
	inc de			;9ec7   ; la copia siguiente
	ld a,(hl)			;9ec8   ; el bloque
	bit 7,a		;9ec9   ; en silencio?
	jr z,fm_bloque9b		;9ecb
	and 00fh		;9ecd
	cp 00fh		;9ecf
	jr z,fm_bloque9b		;9ed1
	ld a,(de)			;9ed3   ; la copia...
	and 0f0h		;9ed4   ; ...sin el bloque
	or (hl)			;9ed6   ; con el nuevo
	inc a			;9ed7
	inc a			;9ed8
	ld (bc),a			;9ed9   ; el valor
	jr fm_sus9		;9eda
fm_bloque9b:		; sin sumar
	ld a,(de)			;9edc   ; la copia...
	and 0f0h		;9edd   ; ...sin el bloque
	or (hl)			;9edf   ; con el nuevo
	ld (bc),a			;9ee0   ; el valor
fm_sus9:		; el sustain
	ld hl,0be6fh		;9ee1   ; canal 9: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9ee4   ; sustain?
	jr z,fm_cambio9		;9ee6
	ld a,(bc)			;9ee8
	set 5,a		;9ee9
	ld (bc),a			;9eeb
fm_cambio9:		; cambiado?
	ld a,(bc)			;9eec   ; el valor
	ex de,hl			;9eed
	res 3,(ix+001h)		;9eee   ; sin cambio...
	cp (hl)			;9ef2   ; igual que la copia?
	jr z,fm_vol4		;9ef3
	set 3,(ix+001h)		;9ef5   ; ...cambiado
	ld (hl),a			;9ef9   ; a la copia
fm_vol4:		; canal 4: el volumen (+0xC, 4 bits bajos) y, con +0xF bit 7, el instrumento (+0x27, 4 bits altos)
	ex de,hl			;9efa
	ld hl,0bd90h		;9efb   ; canal 4: el volumen que se escribe
	inc de			;9efe   ; la copia siguiente
	ld a,(de)			;9eff   ; la copia
	and 00fh		;9f00   ; el volumen
	res 4,(ix+001h)		;9f02   ; sin cambio...
	cp (hl)			;9f06   ; igual?
	jr z,fm_ins4		;9f07
	set 4,(ix+001h)		;9f09   ; ...cambiado
	ld a,(de)			;9f0d   ; la copia...
	and 0f0h		;9f0e   ; ...sin el volumen
	or (hl)			;9f10   ; con el nuevo
	ld (de),a			;9f11   ; a la copia
fm_ins4:		; el instrumento
	ld hl,0bd93h		;9f12   ; canal 4: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9f15   ; instrumento nuevo?
	jr z,fm_vol5		;9f17
	res 7,(hl)		;9f19   ; ya atendido
	set 4,(ix+001h)		;9f1b   ; cambiado
	ld hl,0bdabh		;9f1f   ; canal 4: el instrumento del OPLL
	ld a,(de)			;9f22   ; la copia...
	and 00fh		;9f23   ; ...sin el instrumento
	or (hl)			;9f25   ; con el nuevo
	ld (de),a			;9f26   ; a la copia
fm_vol5:		; canal 5
	ld hl,0bdbch		;9f27   ; canal 5: el volumen que se escribe
	inc de			;9f2a   ; la copia siguiente
	ld a,(de)			;9f2b   ; la copia
	and 00fh		;9f2c   ; el volumen
	res 5,(ix+001h)		;9f2e   ; sin cambio...
	cp (hl)			;9f32   ; igual?
	jr z,fm_ins5		;9f33
	set 5,(ix+001h)		;9f35   ; ...cambiado
	ld a,(de)			;9f39   ; la copia...
	and 0f0h		;9f3a   ; ...sin el volumen
	or (hl)			;9f3c   ; con el nuevo
	ld (de),a			;9f3d   ; a la copia
fm_ins5:		; el instrumento
	ld hl,0bdbfh		;9f3e   ; canal 5: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9f41   ; instrumento nuevo?
	jr z,fm_vol6		;9f43
	res 7,(hl)		;9f45   ; ya atendido
	set 5,(ix+001h)		;9f47   ; cambiado
	ld hl,0bdd7h		;9f4b   ; canal 5: el instrumento del OPLL
	ld a,(de)			;9f4e   ; la copia...
	and 00fh		;9f4f   ; ...sin el instrumento
	or (hl)			;9f51   ; con el nuevo
	ld (de),a			;9f52   ; a la copia
fm_vol6:		; canal 6
	ld hl,0bde8h		;9f53   ; canal 6: el volumen que se escribe
	inc de			;9f56   ; la copia siguiente
	ld a,(de)			;9f57   ; la copia
	and 00fh		;9f58   ; el volumen
	res 6,(ix+001h)		;9f5a   ; sin cambio...
	cp (hl)			;9f5e   ; igual?
	jr z,fm_ins6		;9f5f
	set 6,(ix+001h)		;9f61   ; ...cambiado
	ld a,(de)			;9f65   ; la copia...
	and 0f0h		;9f66   ; ...sin el volumen
	or (hl)			;9f68   ; con el nuevo
	ld (de),a			;9f69   ; a la copia
fm_ins6:		; el instrumento
	ld hl,0bdebh		;9f6a   ; canal 6: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9f6d   ; instrumento nuevo?
	jr z,fm_vol7		;9f6f
	res 7,(hl)		;9f71   ; ya atendido
	set 6,(ix+001h)		;9f73   ; cambiado
	ld hl,0be03h		;9f77   ; canal 6: el instrumento del OPLL
	ld a,(de)			;9f7a   ; la copia...
	and 00fh		;9f7b   ; ...sin el instrumento
	or (hl)			;9f7d   ; con el nuevo
	ld (de),a			;9f7e   ; a la copia
fm_vol7:		; canal 7
	ld hl,0be14h		;9f7f   ; canal 7: el volumen que se escribe
	inc de			;9f82   ; la copia siguiente
	ld a,(de)			;9f83   ; la copia
	and 00fh		;9f84   ; el volumen
	res 7,(ix+001h)		;9f86   ; sin cambio...
	cp (hl)			;9f8a   ; igual?
	jr z,fm_ins7		;9f8b
	set 7,(ix+001h)		;9f8d   ; ...cambiado
	ld a,(de)			;9f91   ; la copia...
	and 0f0h		;9f92   ; ...sin el volumen
	or (hl)			;9f94   ; con el nuevo
	ld (de),a			;9f95   ; a la copia
fm_ins7:		; el instrumento
	ld hl,0be17h		;9f96   ; canal 7: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9f99   ; instrumento nuevo?
	jr z,fm_vol8		;9f9b
	res 7,(hl)		;9f9d   ; ya atendido
	set 7,(ix+001h)		;9f9f   ; cambiado
	ld hl,0be2fh		;9fa3   ; canal 7: el instrumento del OPLL
	ld a,(de)			;9fa6   ; la copia...
	and 00fh		;9fa7   ; ...sin el instrumento
	or (hl)			;9fa9   ; con el nuevo
	ld (de),a			;9faa   ; a la copia
fm_vol8:		; canal 8
	ld hl,0be40h		;9fab   ; canal 8: el volumen que se escribe
	inc de			;9fae   ; la copia siguiente
	ld a,(de)			;9faf   ; la copia
	and 00fh		;9fb0   ; el volumen
	res 0,(ix+002h)		;9fb2   ; sin cambio...
	cp (hl)			;9fb6   ; igual?
	jr z,fm_ins8		;9fb7
	set 0,(ix+002h)		;9fb9   ; ...cambiado
	ld a,(de)			;9fbd   ; la copia...
	and 0f0h		;9fbe   ; ...sin el volumen
	or (hl)			;9fc0   ; con el nuevo
	ld (de),a			;9fc1   ; a la copia
fm_ins8:		; el instrumento
	ld hl,0be43h		;9fc2   ; canal 8: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9fc5   ; instrumento nuevo?
	jr z,fm_vol9		;9fc7
	res 7,(hl)		;9fc9   ; ya atendido
	set 0,(ix+002h)		;9fcb   ; cambiado
	ld hl,0be5bh		;9fcf   ; canal 8: el instrumento del OPLL
	ld a,(de)			;9fd2   ; la copia...
	and 00fh		;9fd3   ; ...sin el instrumento
	or (hl)			;9fd5   ; con el nuevo
	ld (de),a			;9fd6   ; a la copia
fm_vol9:		; canal 9
	ld hl,0be6ch		;9fd7   ; canal 9: el volumen que se escribe
	inc de			;9fda   ; la copia siguiente
	ld a,(de)			;9fdb   ; la copia
	and 00fh		;9fdc   ; el volumen
	res 1,(ix+002h)		;9fde   ; sin cambio...
	cp (hl)			;9fe2   ; igual?
	jr z,fm_ins9		;9fe3
	set 1,(ix+002h)		;9fe5   ; ...cambiado
	ld a,(de)			;9fe9   ; la copia...
	and 0f0h		;9fea   ; ...sin el volumen
	or (hl)			;9fec   ; con el nuevo
	ld (de),a			;9fed   ; a la copia
fm_ins9:		; el instrumento
	ld hl,0be6fh		;9fee   ; canal 9: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9ff1
	ret z			;9ff3
	res 7,(hl)		;9ff4
	set 1,(ix+002h)		;9ff6
	ld hl,0be87h		;9ffa   ; canal 9: el instrumento del OPLL
	ld a,(de)			;9ffd
	and 00fh		;9ffe
	or (hl)			;a000
	ld (de),a			;a001
	ret			;a002
fm_escribe:		; escribe en el OPLL los registros marcados: R#0x10-0x15; R#0x20-0x25 con la nota suelta (para volver a pulsarla); R#0x30-0x35 y, con el instrumento 0, los 8 bytes del instrumento propio (R#0-7, 0xA253); una espera (no en BATTLE) y la nota pulsada (bit 4) o suelta
	ld ix,0bed3h		;a003   ; los registros FM cambiados (1)
	ld hl,0bed6h		;a007   ; copia de R#0x10-0x15 (frecuencias)
	ld e,010h		;a00a   ; R#0x10
	bit 0,(ix+000h)		;a00c   ; F-number canal 4
	jr z,fm_esc5		;a010   ; sin cambio
	call opll_hl		;a012   ; se escribe
fm_esc5:		; canal 5
	inc hl			;a015
	inc e			;a016
	bit 1,(ix+000h)		;a017
	jr z,fm_esc6		;a01b
	call opll_hl		;a01d
fm_esc6:		; canal 6
	inc hl			;a020
	inc e			;a021
	bit 2,(ix+000h)		;a022
	jr z,fm_esc7		;a026
	call opll_hl		;a028
fm_esc7:		; canal 7
	inc hl			;a02b
	inc e			;a02c
	bit 3,(ix+000h)		;a02d
	jr z,fm_esc8		;a031
	call opll_hl		;a033
fm_esc8:		; canal 8
	inc hl			;a036
	inc e			;a037
	bit 4,(ix+000h)		;a038
	jr z,fm_esc9		;a03c
	call opll_hl		;a03e
fm_esc9:		; canal 9
	inc hl			;a041
	inc e			;a042
	bit 5,(ix+000h)		;a043
	jr z,fm_suelta4		;a047
	call opll_hl		;a049
fm_suelta4:		; nota nueva en el canal 4: R#0x20 con la nota suelta
	ld e,020h		;a04c
	ld hl,0bd93h		;a04e   ; canal 4: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a051   ; nota nueva?
	jr z,fm_suelta5		;a053
	ld hl,0bedch		;a055   ; copia de R#0x20 (canal 4: bloque y nota)
	ld a,(hl)			;a058   ; la copia...
	and 00fh		;a059   ; ...con la nota suelta
	ld (hl),a			;a05b
	call opll_hl		;a05c   ; se escribe
fm_suelta5:		; canal 5
	inc e			;a05f
	ld hl,0bdbfh		;a060   ; canal 5: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a063
	jr z,fm_suelta6		;a065
	ld hl,0beddh		;a067   ; copia de R#0x21
	ld a,(hl)			;a06a
	and 00fh		;a06b
	ld (hl),a			;a06d
	call opll_hl		;a06e
fm_suelta6:		; canal 6
	inc e			;a071
	ld hl,0bdebh		;a072   ; canal 6: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a075
	jr z,fm_suelta7		;a077
	ld hl,0bedeh		;a079   ; copia de R#0x22
	ld a,(hl)			;a07c
	and 00fh		;a07d
	ld (hl),a			;a07f
	call opll_hl		;a080
fm_suelta7:		; canal 7
	inc e			;a083
	ld hl,0be17h		;a084   ; canal 7: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a087
	jr z,fm_suelta8		;a089
	ld hl,0bedfh		;a08b   ; copia de R#0x23
	ld a,(hl)			;a08e
	and 00fh		;a08f
	ld (hl),a			;a091
	call opll_hl		;a092
fm_suelta8:		; canal 8
	inc e			;a095
	ld hl,0be43h		;a096   ; canal 8: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a099
	jr z,fm_suelta9		;a09b
	ld hl,0bee0h		;a09d   ; copia de R#0x24
	ld a,(hl)			;a0a0
	and 0cfh		;a0a1
	ld (hl),a			;a0a3
	call opll_hl		;a0a4
fm_suelta9:		; canal 9
	inc e			;a0a7
	ld hl,0be6fh		;a0a8   ; canal 9: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a0ab
	jr z,fm_ins_esc4		;a0ad
	ld hl,0bee1h		;a0af   ; copia de R#0x25
	ld a,(hl)			;a0b2
	and 00fh		;a0b3
	ld (hl),a			;a0b5
	call opll_hl		;a0b6
fm_ins_esc4:		; R#0x30; con instrumento 0, el propio (+0x20/+0x21) en R#0-7
	ld hl,0bee2h		;a0b9   ; copia de R#0x30 (canal 4: instrumento y volumen)
	ld e,030h		;a0bc   ; R#0x30
	bit 4,(ix+001h)		;a0be   ; cambiado?
	jr z,fm_ins_esc5		;a0c2
	call opll_hl		;a0c4   ; se escribe
	ld a,(hl)			;a0c7   ; instrumento 0?
	and 0f0h		;a0c8
	or a			;a0ca
	jr nz,fm_ins_esc5		;a0cb
	ld hl,0bda4h		;a0cd   ; canal 4: el instrumento propio (puntero)
	ld e,(hl)			;a0d0
	inc hl			;a0d1
	ld d,(hl)			;a0d2
	ex de,hl			;a0d3
	call opll_ins		;a0d4   ; sus 8 bytes en R#0-7
fm_ins_esc5:		; R#0x31
	ld hl,0bee3h		;a0d7   ; copia de R#0x31
	ld e,031h		;a0da
	bit 5,(ix+001h)		;a0dc
	jr z,fm_ins_esc6		;a0e0
	call opll_hl		;a0e2
	ld a,(hl)			;a0e5
	and 0f0h		;a0e6
	or a			;a0e8
	jr nz,fm_ins_esc6		;a0e9
	ld hl,0bdd0h		;a0eb   ; canal 5: el instrumento propio (puntero)
	ld e,(hl)			;a0ee
	inc hl			;a0ef
	ld d,(hl)			;a0f0
	ex de,hl			;a0f1
	call opll_ins		;a0f2
fm_ins_esc6:		; R#0x32
	ld hl,0bee4h		;a0f5   ; copia de R#0x32
	ld e,032h		;a0f8
	bit 6,(ix+001h)		;a0fa
	jr z,fm_ins_esc7		;a0fe
	call opll_hl		;a100
	ld a,(hl)			;a103
	and 0f0h		;a104
	or a			;a106
	jr nz,fm_ins_esc7		;a107
	ld hl,0bdfch		;a109   ; canal 6: el instrumento propio (puntero)
	ld e,(hl)			;a10c
	inc hl			;a10d
	ld d,(hl)			;a10e
	ex de,hl			;a10f
	call opll_ins		;a110
fm_ins_esc7:		; R#0x33
	ld hl,0bee5h		;a113   ; copia de R#0x33
	ld e,033h		;a116
	bit 7,(ix+001h)		;a118
	jr z,fm_ins_esc8		;a11c
	call opll_hl		;a11e
	ld a,(hl)			;a121
	and 0f0h		;a122
	or a			;a124
	jr nz,fm_ins_esc8		;a125
	ld hl,0be28h		;a127   ; canal 7: el instrumento propio (puntero)
	ld e,(hl)			;a12a
	inc hl			;a12b
	ld d,(hl)			;a12c
	ex de,hl			;a12d
	call opll_ins		;a12e
fm_ins_esc8:		; R#0x34
	ld hl,0bee6h		;a131   ; copia de R#0x34
	ld e,034h		;a134
	bit 0,(ix+002h)		;a136
	jr z,fm_ins_esc9		;a13a
	call opll_hl		;a13c
	ld a,(hl)			;a13f
	and 0f0h		;a140
	or a			;a142
	jr nz,fm_ins_esc9		;a143
	ld hl,0be54h		;a145   ; canal 8: el instrumento propio (puntero)
	ld e,(hl)			;a148
	inc hl			;a149
	ld d,(hl)			;a14a
	ex de,hl			;a14b
	call opll_ins		;a14c
fm_ins_esc9:		; R#0x35
	ld hl,0bee7h		;a14f   ; copia de R#0x35
	ld e,035h		;a152
	bit 1,(ix+002h)		;a154
	jr z,fm_espera		;a158
	call opll_hl		;a15a
	ld a,(hl)			;a15d
	and 0f0h		;a15e
	or a			;a160
	jr nz,fm_espera		;a161
	ld hl,0be80h		;a163   ; canal 9: el instrumento propio (puntero)
	ld e,(hl)			;a166
	inc hl			;a167
	ld d,(hl)			;a168
	ex de,hl			;a169
	call opll_ins		;a16a
fm_espera:		; una espera, salvo en BATTLE
	ld a,(0c047h)		;a16d   ; el modo (3 = BATTLE)
	cp 003h		;a170
	jr z,fm_pulsa4		;a172
	ld b,010h		;a174
L_A176:
	djnz L_A176		;a176
fm_pulsa4:		; canal 4: nota nueva (+0xF bit 2): bit 4 a 1; suelta (bit 1): a 0; R#0x20
	ld hl,0bd93h		;a178   ; canal 4: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a17b   ; nota nueva?
	jr z,fm_pulsa4b		;a17d
	res 2,(hl)		;a17f   ; atendida
	ld hl,0bedch		;a181   ; copia de R#0x20 (canal 4: bloque y nota)
	ld a,(hl)			;a184
	or 010h		;a185   ; pulsada (bit 4)
	jr fm_pulsa4c		;a187
fm_pulsa4b:		; soltar?
	bit 1,(hl)		;a189   ; soltar?
	jr z,fm_pulsa5		;a18b
	res 1,(hl)		;a18d   ; atendida
	ld hl,0bedch		;a18f   ; copia de R#0x20 (canal 4: bloque y nota)
	ld a,(hl)			;a192
	and 00fh		;a193   ; suelta
fm_pulsa4c:		; R#0x20
	ld (hl),a			;a195   ; la copia
	ld e,020h		;a196   ; R#0x20
	call opll_hl		;a198   ; se escribe
fm_pulsa5:		; canal 5
	ld hl,0bdbfh		;a19b   ; canal 5: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a19e   ; nota nueva?
	jr z,fm_pulsa5b		;a1a0
	res 2,(hl)		;a1a2   ; atendida
	ld hl,0beddh		;a1a4   ; copia de R#0x21
	ld a,(hl)			;a1a7
	or 010h		;a1a8
	jr fm_pulsa5c		;a1aa
fm_pulsa5b:		; soltar?
	bit 1,(hl)		;a1ac   ; soltar?
	jr z,fm_pulsa6		;a1ae
	res 1,(hl)		;a1b0   ; atendida
	ld hl,0beddh		;a1b2   ; copia de R#0x21
	ld a,(hl)			;a1b5
	and 00fh		;a1b6   ; suelta
fm_pulsa5c:		; R#0x21
	ld (hl),a			;a1b8
	ld e,021h		;a1b9
	call opll_hl		;a1bb
fm_pulsa6:		; canal 6
	ld hl,0bdebh		;a1be   ; canal 6: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a1c1   ; nota nueva?
	jr z,fm_pulsa6b		;a1c3
	res 2,(hl)		;a1c5   ; atendida
	ld hl,0bedeh		;a1c7   ; copia de R#0x22
	ld a,(hl)			;a1ca
	or 010h		;a1cb
	jr fm_pulsa6c		;a1cd
fm_pulsa6b:		; soltar?
	bit 1,(hl)		;a1cf   ; soltar?
	jr z,fm_pulsa7		;a1d1
	res 1,(hl)		;a1d3   ; atendida
	ld hl,0bedeh		;a1d5   ; copia de R#0x22
	ld a,(hl)			;a1d8
	and 00fh		;a1d9   ; suelta
fm_pulsa6c:		; R#0x22
	ld (hl),a			;a1db
	ld e,022h		;a1dc
	call opll_hl		;a1de
fm_pulsa7:		; canal 7
	ld hl,0be17h		;a1e1   ; canal 7: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a1e4   ; nota nueva?
	jr z,fm_pulsa7b		;a1e6
	res 2,(hl)		;a1e8   ; atendida
	ld hl,0bedfh		;a1ea   ; copia de R#0x23
	ld a,(hl)			;a1ed
	or 010h		;a1ee
	jr fm_pulsa7c		;a1f0
fm_pulsa7b:		; soltar?
	bit 1,(hl)		;a1f2   ; soltar?
	jr z,fm_pulsa8		;a1f4
	res 1,(hl)		;a1f6   ; atendida
	ld hl,0bedfh		;a1f8   ; copia de R#0x23
	ld a,(hl)			;a1fb
	and 00fh		;a1fc   ; suelta
fm_pulsa7c:		; R#0x23
	ld (hl),a			;a1fe
	ld e,023h		;a1ff
	call opll_hl		;a201
fm_pulsa8:		; canal 8
	ld hl,0be43h		;a204   ; canal 8: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a207   ; nota nueva?
	jr z,fm_pulsa8b		;a209
	res 2,(hl)		;a20b   ; atendida
	ld hl,0bee0h		;a20d   ; copia de R#0x24
	ld a,(hl)			;a210
	or 010h		;a211
	jr fm_pulsa8c		;a213
fm_pulsa8b:		; soltar?
	bit 1,(hl)		;a215   ; soltar?
	jr z,fm_pulsa9		;a217
	res 1,(hl)		;a219   ; atendida
	ld hl,0bee0h		;a21b   ; copia de R#0x24
	ld a,(hl)			;a21e
	and 00fh		;a21f   ; suelta
fm_pulsa8c:		; R#0x24
	ld (hl),a			;a221
	ld e,024h		;a222
	call opll_hl		;a224
fm_pulsa9:		; canal 9
	ld hl,0be6fh		;a227   ; canal 9: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a22a   ; nota nueva?
	jr z,fm_pulsa9b		;a22c
	res 2,(hl)		;a22e   ; atendida
	ld hl,0bee1h		;a230   ; copia de R#0x25
	ld a,(hl)			;a233
	or 010h		;a234
	jr fm_pulsa9c		;a236
fm_pulsa9b:		; soltar?
	bit 1,(hl)		;a238
	ret z			;a23a
	res 1,(hl)		;a23b
	ld hl,0bee1h		;a23d   ; copia de R#0x25
	ld a,(hl)			;a240
	and 00fh		;a241
fm_pulsa9c:		; R#0x25
	ld (hl),a			;a243
	ld e,025h		;a244
opll_hl:		; OPLL: el registro E = (HL)
	di			;a246
	ld a,e			;a247   ; el registro...
	out (07ch),a		;a248   ; ...al puerto 0x7C
	nop			;a24a   ; espera del OPLL
	nop			;a24b
	nop			;a24c
	nop			;a24d
	ld a,(hl)			;a24e   ; el valor...
	out (07dh),a		;a24f   ; ...al puerto 0x7D
	ei			;a251
	ret			;a252
opll_ins:		; los 8 registros del instrumento propio (R#0-7) desde HL
	ld e,000h		;a253
	ld b,008h		;a255
opll_b:		; B registros seguidos desde E, de HL
	call opll_hl		;a257
	inc hl			;a25a
	inc e			;a25b
	djnz opll_b		;a25c
	ret			;a25e

; ----------------------------------------------------------------------
; DATOS resto_a25f: 5 bytes entre dos rutinas, sin referencia en el codigo
;   0xa25f..0xa264  (5 bytes)
DATA_A25F:
	defb 021h,001h,0bfh,036h,001h	; a25f

; ======================================================================
; CODIGO 0xa264..0xa382  (286 bytes)
; ======================================================================


motor_calla:		; el canal 4 sin carrera: instrumento propio 0 y volumen 15 (callado)
	ld a,000h		;a264
	call instr_propio		;a266
	ld a,00fh		;a269
	ld (ix+00ch),a		;a26b   ; el volumen que se escribe
	ret			;a26e
motor:		; EL RUIDO DEL MOTOR en el canal 4 cuando no toca musica: sin carrera (0xC042 = 0) callado; al cambiar de marcha (0xC11E) un golpe con el instrumento 1; la frecuencia sale de las revoluciones (0xC11A, 0xC031) y se pone cada 2 cuadros (cada cuadro de 0x400 revoluciones arriba)
	ld a,(0c042h)		;a26f   ; en carrera?
	or a			;a272
	jp z,motor_calla		;a273
	ld a,(0c11eh)		;a276   ; la marcha
	ld hl,0bf07h		;a279   ; la marcha de antes
	cp (hl)			;a27c
	call nz,motor_marcha		;a27d   ; ha cambiado
	ld hl,(0c11ah)		;a280   ; las revoluciones
	ld a,h			;a283
	cp 004h		;a284   ; altas?
	jp nc,motor_alto		;a286
	ld hl,0bf06h		;a289   ; bajas: cada 2 cuadros
	inc (hl)			;a28c
	ld a,(hl)			;a28d
	and 002h		;a28e
	jp z,motor_pon		;a290
	call motor_frec		;a293
	ret			;a296
motor_pon:		; el volumen y la nota
	call motor_vol		;a297
	call motor_nota		;a29a
	ret			;a29d
motor_alto:		; altas: cada cuadro
	ld hl,0bf06h		;a29e   ; la cuenta de cuadros del motor
	inc (hl)			;a2a1
	ld a,(hl)			;a2a2
	and 001h		;a2a3
	jp z,motor_pon2		;a2a5
	call motor_frec		;a2a8
	ret			;a2ab
motor_pon2:		; el volumen y la nota
	call motor_vol		;a2ac
	call motor_nota		;a2af
	ret			;a2b2
motor_marcha:		; la marcha cambiada: 16 cuadros (0xBF01) con el instrumento 1; luego el 0 y la marcha nueva en 0xBF07
	ld a,(hl)			;a2b3
	cp 0ffh		;a2b4
	jp z,motor_marcha2		;a2b6
	ld (hl),0ffh		;a2b9
	ld a,001h		;a2bb
	call instr_propio		;a2bd
	ld a,010h		;a2c0
	ld hl,0bf01h		;a2c2   ; la cuenta del golpe de marcha
	ld (hl),a			;a2c5
	ret			;a2c6
motor_marcha2:		; la cuenta; a 0, el instrumento 0
	ld hl,0bf01h		;a2c7   ; la cuenta del golpe de marcha
	dec (hl)			;a2ca
	ret nz			;a2cb
	ld a,000h		;a2cc
	call instr_propio		;a2ce
	ld a,(0c11eh)		;a2d1   ; la marcha
	ld hl,0bf07h		;a2d4   ; la marcha de antes
	ld (hl),a			;a2d7
	ret			;a2d8
motor_frec:		; 0xBF0A = la frecuencia desde 0xC031 (por tramos: bajas / 32 x 1,5, medias / 32, altas / 32 con tope 0x1A0) y 0xBF0C = + 0x190
	ld hl,(0c031h)		;a2d9   ; las revoluciones (copia)
	ld a,h			;a2dc
	cp 004h		;a2dd
	jp nc,motor_medias		;a2df
	cp 003h		;a2e2
	jp c,motor_bajas		;a2e4
	ld a,l			;a2e7
	cp 021h		;a2e8
	jp nc,motor_medias		;a2ea
motor_bajas:		; / 32 x 1,5
	call div32		;a2ed   ; / 32
	push hl			;a2f0   ; DE = la mitad...
	pop de			;a2f1
	srl l		;a2f2   ; / 2
	call div2		;a2f4
	add hl,de			;a2f7   ; x 1,5
	jp motor_guarda		;a2f8
motor_medias:		; / 32
	ld a,h			;a2fb   ; 0x32C8 o mas: altas
	cp 032h		;a2fc
	jp nc,motor_altas		;a2fe
	ld a,l			;a301
	cp 0c8h		;a302
	jp nc,motor_altas		;a304
	call div32		;a307   ; / 32
	jp motor_guarda		;a30a
motor_altas:		; con tope
	call div32		;a30d   ; / 32
	ld a,h			;a310   ; menos de 0x100: tal cual
	cp 001h		;a311
	jp c,motor_guarda		;a313
	cp 002h		;a316   ; 0x200 o mas: tope
	jp nc,motor_tope		;a318
	ld a,l			;a31b   ; 0x1A0 o mas: tope
	cp 0a0h		;a31c
	jp c,motor_guarda		;a31e
motor_tope:		; 0x1A0
	ld hl,001a0h		;a321
motor_guarda:		; 0xBF0A y 0xBF0C
	ld (0bf0ah),hl		;a324   ; el motor: frecuencia
	ld de,00190h		;a327
	add hl,de			;a32a
	ld (0bf0ch),hl		;a32b   ; el motor: frecuencia + 0x190
	ret			;a32e
div32:		; HL = HL / 32
	srl l		;a32f   ; los 5 bits bajos fuera
	srl l		;a331
	srl l		;a333
	srl l		;a335
	srl l		;a337
	srl h		;a339   ; y los de H entran por arriba
	jp nc,L_A340		;a33b
	set 3,l		;a33e
L_A340:
	srl h		;a340
	jp nc,L_A347		;a342
	set 4,l		;a345
L_A347:
	srl h		;a347
	jp nc,L_A34E		;a349
	set 5,l		;a34c
L_A34E:
	srl h		;a34e
	jp nc,div2		;a350
	set 6,l		;a353
div2:		; HL / 2 (la ultima vuelta)
	srl h		;a355
	jp nc,L_A35C		;a357
	set 7,l		;a35a
L_A35C:
	ret			;a35c
motor_vol:		; 0xBF08 = HL y el volumen 2 (0xBF10)
	ld (0bf08h),hl		;a35d   ; el motor: valor
	ld a,002h		;a360
	ld (0bf10h),a		;a362   ; el motor: volumen
	ret			;a365
motor_nota:		; el canal 4: nota nueva, bloque y frecuencia de 0xBF0C, volumen 0xBF10
	set 2,(ix+00fh)		;a366   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ld hl,(0bf0ch)		;a36a   ; el motor: frecuencia + 0x190
	ld a,h			;a36d
	sla a		;a36e
	set 0,a		;a370
	and 00fh		;a372
	ld (ix+009h),a		;a374   ; la octava (PSG) o el bloque (FM)
	ld a,l			;a377
	ld (ix+00ah),a		;a378   ; la frecuencia que se escribe
	ld a,(0bf10h)		;a37b   ; el motor: volumen
	ld (ix+00ch),a		;a37e   ; el volumen que se escribe
	ret			;a381

; ----------------------------------------------------------------------
; DATOS instrumentos: punteros (0xA382) a los instrumentos propios del OPLL, 8
;   bytes cada uno (0xA3A2-0xA3D1)
;   0xa382..0xa3d2  (80 bytes)
DATA_A382:
	defb 0a2h,0a3h,0aah,0a3h,0b2h,0a3h,0bah,0a3h,0c2h,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h	; a382  ................
	defb 0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h,0cah,0a3h	; a392  ................
	defb 011h,011h,011h,020h,0c0h,0b2h,001h,0f4h,011h,011h,011h,020h,0c0h,0b2h,001h,0f4h	; a3a2  ... ....... ....
	defb 088h,088h,088h,088h,088h,088h,088h,088h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; a3b2  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0d9h,062h,0e0h,062h,0edh,062h,062h,063h	; a3c2  .........b.b.bbc

; ----------------------------------------------------------------------
; DATOS tambores: las frecuencias de los tambores (punteros a ternas de bytes,
;   R#0x16-0x18)
;   0xa3d2..0xa446  (116 bytes)
DATA_A3D2:
	defb 0f2h,0a3h,0f8h,0a3h,0feh,0a3h,004h,0a4h,00ah,0a4h,010h,0a4h,016h,0a4h,01ch,0a4h	; a3d2  ................
	defb 022h,0a4h,028h,0a4h,02eh,0a4h,034h,0a4h,03ah,0a4h,040h,0a4h,046h,0a4h,046h,0a4h	; a3e2  ".(...4.:.@.F.F.
	defb 020h,050h,0c0h,005h,005h,001h,0e0h,004h,0beh,003h,005h,001h,000h,050h,0c0h,005h	; a3f2   P...........P..
	defb 005h,001h,020h,050h,020h,005h,005h,003h,020h,050h,0a0h,005h,005h,003h,020h,050h	; a402  .. P ... P.... P
	defb 020h,005h,005h,003h,020h,050h,0c0h,005h,005h,002h,020h,050h,080h,005h,005h,002h	; a412   ... P.... P....
	defb 020h,050h,040h,005h,005h,002h,020h,050h,000h,005h,005h,002h,020h,050h,0c0h,005h	; a422   P@... P.... P..
	defb 005h,001h,020h,050h,080h,005h,005h,001h,020h,050h,040h,005h,005h,001h,020h,050h	; a432  .. P.... P@... P
	defb 000h,005h,005h,001h	; a442

; ----------------------------------------------------------------------
; DATOS partituras: las listas de notas y las partituras de los canales
;   0xa446..0xac73  (2093 bytes)
DATA_A446:
	defb 05ah,0a4h,061h,0a4h,06eh,0a4h,083h,0a4h,09ch,0a4h,0b4h,0a4h,0cdh,0a4h,0e6h,0a4h	; a446  Z.a.n...........
	defb 001h,0a5h,01eh,0a5h,0e1h,001h,0e4h,000h,007h,005h,0ffh,0e3h,001h,0e4h,000h,08ah	; a456  ................
	defb 000h,0e1h,004h,006h,005h,004h,003h,0ffh,0e1h,001h,0e4h,014h,007h,0e2h,001h,072h	; a466  ...............r
	defb 000h,0e1h,002h,0e4h,010h,003h,002h,0e1h,001h,0e4h,006h,002h,0ffh,0e2h,001h,0e5h	; a476  ................
	defb 00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h,006h,005h,004h,003h	; a486  ..B.............
	defb 002h,002h,001h,001h,000h,0ffh,0e2h,002h,0e5h,009h,000h,0d0h,0a2h,080h,0e1h,002h	; a496  ................
	defb 0e4h,007h,006h,0e1h,001h,0e4h,003h,005h,004h,003h,002h,001h,000h,0ffh,0e2h,001h	; a4a6  ................
	defb 0a1h,02ah,091h,04ah,081h,055h,071h,060h,061h,06ah,051h,075h,041h,080h,031h,08ah	; a4b6  .*.J.Uq`ajQuA.1.
	defb 021h,095h,011h,0a0h,001h,0b0h,0ffh,0e2h,001h,0b1h,05ah,091h,080h,081h,08ah,071h	; a4c6  !.........Z....q
	defb 095h,061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h,021h,0cah,011h,0d5h,001h,0e0h,0ffh	; a4d6  .a.Q.A.1.!......
	defb 0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h,061h,0eah,051h,0f5h	; a4e6  ..........q.a.Q.
	defb 042h,000h,032h,00ah,022h,015h,012h,020h,002h,030h,0ffh,0e2h,001h,0c1h,0e0h,0b2h	; a4f6  B.2.".. .0......
	defb 010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h,045h,052h,050h,042h,05ah,032h	; a506  ....%.0r:bERPBZ2
	defb 065h,022h,070h,012h,07ah,002h,085h,0ffh,0e2h,001h,0e5h,009h,001h,0a0h,094h,050h	; a516  e"p.z..........P
	defb 096h,000h,097h,000h,098h,000h,0ffh,0ffh,0feh,001h,0eah,00dh,0e9h,001h,0d1h,004h	; a526  ................
	defb 074h,044h,074h,0d0h,009h,0ffh,0ffh,0feh,002h,0eeh,001h,0e0h,002h,0e2h,001h,082h	; a536  tDt.............
	defb 010h,081h,07eh,081h,008h,080h,0c0h,070h,084h,070h,064h,070h,05eh,072h,010h,071h	; a546  ..~....p.pdp^r.q
	defb 07eh,071h,008h,070h,0c0h,060h,084h,060h,064h,060h,05eh,020h,011h,042h,010h,041h	; a556  ~q.p.`.`d`^ .B.A
	defb 07eh,031h,008h,030h,0c0h,020h,084h,020h,064h,020h,05eh,0ffh,0feh,002h,0e2h,001h	; a566  ~1.0. . d ^.....
	defb 0a2h,010h,0b1h,07eh,0c1h,008h,0b0h,0c0h,0a0h,084h,090h,064h,080h,05eh,0a1h,008h	; a576  ...~.......d.^..
	defb 0b0h,0bfh,0c0h,084h,0a0h,060h,080h,042h,070h,032h,060h,02fh,020h,011h,071h,008h	; a586  .....`.Bp2`/ .q.
	defb 070h,0bfh,060h,084h,060h,060h,050h,042h,040h,032h,030h,02fh,0ffh,0feh,002h,0f9h	; a596  p.`.``PB@20/....
	defb 0afh,0a5h,0ffh,0feh,002h,0f9h,0cch,0a5h,0ffh,0e0h,001h,0e2h,003h,0a0h,0beh,0a0h	; a5a6  ................
	defb 061h,0b0h,020h,0f4h,010h,015h,013h,0f6h,070h,020h,0f4h,010h,015h,013h,0f6h,050h	; a5b6  a. .....p .....P
	defb 020h,0f4h,010h,015h,013h,0fah,0e2h,003h,0c0h,0bah,0c0h,05dh,070h,080h,070h,040h	; a5c6   ..........]p.p@
	defb 0b0h,052h,0b0h,040h,040h,080h,0f4h,040h,052h,040h,0f6h,020h,080h,0f4h,040h,052h	; a5d6  .R.@@..@R@. ..@R
	defb 040h,0f6h,0e0h,001h,0fah,0feh,002h,0eeh,002h,0e2h,002h,082h,010h,081h,07eh,091h	; a5e6  @.............~.
	defb 008h,090h,0c0h,080h,084h,020h,011h,062h,010h,061h,07eh,061h,008h,060h,0c0h,020h	; a5f6  ..... .b.a~a.`.
	defb 011h,050h,084h,020h,011h,052h,010h,051h,07eh,051h,008h,040h,0c0h,040h,084h,020h	; a606  .P. .R.Q~Q.@.@.
	defb 011h,042h,010h,031h,07eh,031h,008h,020h,0c0h,020h,084h,0ffh,0feh,002h,0e0h,001h	; a616  .B.1~1. . ......
	defb 0e2h,002h,0b1h,008h,0b0h,0bfh,0c0h,084h,0c0h,060h,0b0h,042h,020h,011h,091h,008h	; a626  .........`.B ...
	defb 090h,0bfh,080h,084h,080h,060h,070h,042h,020h,011h,071h,008h,070h,0bfh,060h,084h	; a636  .....`pB .q.p.`.
	defb 060h,060h,060h,042h,020h,011h,051h,008h,050h,0bfh,040h,084h,040h,060h,030h,042h	; a646  ```B .Q.P.@.@`0B
	defb 0ffh,0feh,002h,0e2h,001h,077h,080h,0c6h,080h,0b7h,000h,078h,000h,0ffh,0feh,002h	; a656  .....w.....x....
	defb 0e1h,001h,0e4h,010h,008h,0e4h,00ah,009h,0e4h,00eh,008h,006h,0ffh,0feh,002h,0e3h	; a666  ................
	defb 001h,0e4h,01fh,090h,02fh,0e4h,01eh,090h,032h,0e4h,01dh,090h,02eh,0e4h,01ch,090h	; a676  ..../...2.......
	defb 02fh,0e4h,01bh,090h,02eh,0feh,002h,0e3h,001h,0e4h,019h,070h,029h,0e4h,018h,0a0h	; a686  /..........p)...
	defb 030h,0e4h,017h,090h,02dh,0e4h,018h,070h,02bh,0e4h,017h,080h,02dh,0e4h,016h,070h	; a696  0...-..p+...-..p
	defb 029h,0e4h,015h,0a0h,030h,0e4h,014h,090h,02dh,0e4h,013h,070h,02bh,0e4h,012h,080h	; a6a6  )...0...-..p+...
	defb 02dh,0e4h,011h,070h,029h,0e4h,010h,0a0h,030h,0e4h,00fh,090h,02dh,0e4h,00eh,070h	; a6b6  -..p)...0...-..p
	defb 02bh,0e4h,00dh,080h,02dh,0ffh,0feh,002h,0e2h,001h,093h,080h,0a0h,02fh,090h,031h	; a6c6  +...-......../.1
	defb 090h,02eh,090h,02fh,090h,02eh,090h,02fh,0feh,002h,0e2h,001h,080h,029h,080h,030h	; a6d6  .../.../.....).0
	defb 080h,02dh,080h,02bh,080h,02dh,080h,029h,080h,030h,080h,02dh,080h,02bh,080h,02dh	; a6e6  .-.+.-.).0.-.+.-
	defb 080h,029h,080h,030h,080h,02dh,080h,02bh,0ffh,0feh,002h,0e3h,001h,0e4h,000h,0b0h	; a6f6  .).0.-.+........
	defb 096h,0e4h,011h,0b0h,0c9h,0b1h,030h,0a0h,089h,000h,000h,0e4h,000h,090h,03bh,0e4h	; a706  ......0.........
	defb 011h,090h,04eh,090h,062h,080h,027h,000h,000h,0e4h,000h,080h,03bh,0e4h,011h,080h	; a716  ..N.b.'.........
	defb 04eh,080h,062h,070h,027h,000h,000h,0e4h,000h,070h,03bh,0e4h,011h,070h,04eh,070h	; a726  N.bp'....p...pNp
	defb 062h,060h,027h,000h,000h,0e4h,000h,050h,03bh,0e4h,011h,050h,04eh,050h,062h,040h	; a736  b`'....P...PNPb@
	defb 027h,000h,000h,0e4h,000h,040h,03bh,0e4h,011h,040h,04eh,040h,062h,020h,037h,000h	; a746  '....@...@N@b 7.
	defb 000h,0e4h,000h,030h,03bh,0e4h,011h,020h,04eh,020h,062h,010h,027h,000h,000h,0ffh	; a756  ...0... N b.'...
	defb 0feh,002h,0e2h,001h,0c2h,0f0h,0c3h,0f0h,0c5h,0f0h,0c2h,0b0h,0c3h,0b0h,0c4h,0c0h	; a766  ................
	defb 000h,000h,0c2h,000h,0c3h,000h,0c4h,000h,0c5h,000h,0a2h,008h,0b3h,008h,0b4h,008h	; a776  ................
	defb 0b5h,008h,092h,000h,0a2h,0a0h,0a3h,040h,0a3h,0e0h,0a4h,080h,0a5h,020h,082h,000h	; a786  .......@..... ..
	defb 093h,000h,094h,000h,095h,000h,082h,008h,083h,008h,084h,008h,085h,008h,073h,000h	; a796  ..............s.
	defb 074h,000h,075h,000h,052h,008h,053h,008h,054h,008h,055h,008h,042h,000h,043h,000h	; a7a6  t.u.R.S.T.U.B.C.
	defb 044h,000h,045h,000h,0ffh,0feh,002h,0eeh,001h,0e2h,001h,091h,073h,091h,060h,091h	; a7b6  D.E.........s.`.
	defb 043h,091h,034h,091h,030h,091h,020h,091h,01ch,000h,000h,0fbh,002h,0bfh,0a7h,081h	; a7c6  C.4.0. .........
	defb 073h,081h,060h,081h,043h,081h,034h,081h,030h,081h,020h,081h,01ch,000h,000h,071h	; a7d6  s.`.C.4.0. ....q
	defb 073h,071h,060h,071h,043h,071h,034h,071h,030h,071h,020h,071h,01ch,000h,000h,061h	; a7e6  sq`qCq4q0q q...a
	defb 073h,061h,060h,061h,023h,061h,034h,051h,030h,051h,020h,051h,01ch,000h,000h,041h	; a7f6  sa`a#a4Q0Q Q...A
	defb 073h,041h,060h,041h,023h,041h,034h,031h,030h,031h,020h,031h,01ch,000h,000h,0fbh	; a806  sA`A#A4101 1....
	defb 002h,005h,0a8h,0ffh,0feh,002h,0e2h,001h,0a0h,0b9h,0b0h,0b0h,0b0h,0a1h,0a0h,09ah	; a816  ................
	defb 0a0h,098h,090h,090h,090h,08eh,000h,000h,0fbh,002h,01eh,0a8h,0a0h,0b9h,0a0h,0b0h	; a826  ................
	defb 0a0h,0a1h,090h,09ah,090h,098h,090h,090h,080h,08eh,000h,000h,080h,0b9h,080h,0b0h	; a836  ................
	defb 080h,0a1h,070h,09ah,070h,098h,060h,090h,060h,08eh,000h,000h,060h,0b9h,060h,0b0h	; a846  ..p.p.`.`...`.`.
	defb 060h,0c1h,030h,0bah,030h,0b8h,030h,0b0h,030h,0aeh,000h,000h,050h,0b9h,050h,0b0h	; a856  `.0.0.0.0...P.P.
	defb 050h,0a1h,040h,09ah,040h,098h,040h,090h,030h,08eh,000h,000h,0fbh,002h,062h,0a8h	; a866  P.@.@.@.0.....b.
	defb 0ffh,0feh,002h,0e2h,001h,0a3h,000h,0a5h,070h,0e1h,002h,0e4h,018h,00ah,0e4h,009h	; a876  ........p.......
	defb 00ah,0e4h,007h,00ah,0e2h,001h,0a6h,000h,0a3h,040h,0a5h,080h,0e1h,002h,0e4h,00eh	; a886  .........@......
	defb 00ah,0e3h,004h,0e4h,01fh,090h,026h,090h,025h,090h,024h,090h,023h,090h,022h,090h	; a896  ......&.%.$.#.".
	defb 021h,090h,020h,090h,01fh,090h,01eh,0e3h,003h,040h,026h,040h,025h,040h,024h,040h	; a8a6  !. ......@&@%@$@
	defb 023h,040h,022h,040h,021h,040h,020h,040h,01fh,040h,01eh,0ffh,0feh,002h,0e2h,001h	; a8b6  #@"@!@ @.@......
	defb 090h,0b8h,091h,080h,091h,000h,092h,080h,092h,000h,093h,000h,070h,0b8h,071h,080h	; a8c6  ............p.q.
	defb 071h,000h,072h,080h,089h,000h,073h,000h,0e2h,002h,085h,0d0h,085h,060h,084h,0e0h	; a8d6  q.r...s......`..
	defb 084h,060h,083h,0e0h,083h,0c0h,083h,0a0h,083h,080h,083h,060h,083h,040h,083h,020h	; a8e6  .`.........`.@.
	defb 083h,000h,082h,0f0h,082h,0d0h,082h,0b0h,082h,0a0h,065h,0d0h,065h,060h,064h,0e0h	; a8f6  ..........e.e`d.
	defb 064h,060h,063h,0e0h,063h,0c0h,063h,0a0h,063h,080h,063h,060h,063h,040h,063h,020h	; a906  d`c.c.c.c.c`c@c
	defb 063h,000h,052h,0f0h,052h,0d0h,042h,0b0h,042h,0a0h,0ffh,0feh,002h,0e3h,002h,0e4h	; a916  c.R.R.B.B.......
	defb 01dh,090h,01eh,090h,01fh,090h,020h,090h,021h,090h,022h,090h,023h,090h,024h,080h	; a926  ...... .!.".#.$.
	defb 025h,080h,026h,080h,027h,080h,028h,080h,029h,080h,02ah,080h,02bh,080h,02ch,080h	; a936  %.&.'.(.).*.+.,.
	defb 02dh,080h,02eh,070h,02fh,070h,030h,070h,031h,070h,032h,070h,033h,060h,034h,060h	; a946  -..p/p0p1p2p3`4`
	defb 035h,060h,036h,060h,037h,060h,038h,060h,039h,060h,03ah,060h,03bh,060h,03ch,050h	; a956  5`6`7`8`9`:`.`<P
	defb 03dh,050h,03eh,050h,03fh,0ffh,0feh,002h,0e2h,002h,092h,0a0h,092h,0b0h,092h,0d0h	; a966  =P>P?...........
	defb 092h,0f0h,093h,000h,093h,020h,093h,040h,093h,060h,093h,080h,093h,0a0h,093h,0c0h	; a976  ..... .@.`......
	defb 093h,0e0h,094h,060h,094h,0e0h,095h,060h,095h,0d0h,062h,0a0h,062h,0b0h,062h,0d0h	; a986  ...`...`..b.b.b.
	defb 062h,0f0h,063h,000h,063h,020h,063h,040h,063h,060h,063h,080h,063h,0a0h,063h,0c0h	; a996  b.c.c c@c`c.c.c.
	defb 063h,0e0h,064h,060h,064h,0e0h,065h,060h,065h,0d0h,0ffh,0feh,002h,0e2h,001h,061h	; a9a6  c.d`d.e`e......a
	defb 03bh,071h,03ch,071h,03dh,081h,03eh,081h,03fh,0e2h,003h,091h,040h,091h,046h,0a1h	; a9b6  .q<q=.>.?...@.F.
	defb 050h,0a1h,050h,0b1h,060h,0a1h,080h,091h,081h,091h,080h,081h,081h,081h,080h,071h	; a9c6  P.P.`..........q
	defb 081h,071h,080h,061h,080h,061h,080h,051h,080h,0e2h,00ah,031h,080h,0ffh,0feh,002h	; a9d6  .q.a.a.Q...1....
	defb 0eeh,004h,0e2h,001h,000h,000h,051h,03bh,061h,03ch,071h,03dh,081h,03eh,091h,03fh	; a9e6  ......Q.a<q=.>.?
	defb 0e2h,003h,0a1h,040h,0a1h,046h,0a1h,050h,0b1h,060h,0b1h,070h,0b1h,080h,0a1h,081h	; a9f6  ...@.F.P.`.p....
	defb 091h,080h,081h,081h,071h,080h,061h,081h,051h,080h,041h,080h,031h,080h,021h,080h	; aa06  ....q.a.Q.A.1.!.
	defb 0e2h,00ah,021h,080h,0ffh,0feh,002h,0e3h,001h,0e4h,019h,090h,029h,0e4h,018h,080h	; aa16  ..!.........)...
	defb 030h,0e4h,017h,090h,02dh,0e4h,016h,0a0h,02bh,0e4h,015h,090h,02dh,0e4h,014h,090h	; aa26  0...-...+...-...
	defb 02ch,0e4h,013h,090h,02fh,0e4h,012h,090h,028h,0fbh,003h,01fh,0aah,0e4h,011h,070h	; aa36  ,.../...(......p
	defb 029h,0e4h,010h,080h,030h,0e4h,00fh,080h,02dh,0e4h,00eh,070h,02bh,0e4h,00dh,070h	; aa46  )...0...-..p+..p
	defb 02dh,0e4h,00ch,070h,02ch,0e4h,00bh,070h,02fh,0e4h,00ah,060h,028h,0e4h,009h,060h	; aa56  -..p,..p/..`(..`
	defb 029h,0e4h,008h,060h,030h,0e4h,007h,060h,02dh,0e4h,006h,060h,02bh,0e4h,005h,060h	; aa66  )..`0..`-..`+..`
	defb 02dh,0e4h,004h,060h,02ch,0e4h,003h,040h,02fh,0e4h,002h,040h,028h,0e4h,009h,040h	; aa76  -..`,..@/..@(..@
	defb 029h,0e4h,008h,040h,030h,0e4h,007h,040h,02dh,0e4h,006h,040h,02bh,0e4h,005h,040h	; aa86  )..@0..@-..@+..@
	defb 02dh,0e4h,004h,030h,02ch,0e4h,003h,030h,02fh,0e4h,002h,030h,028h,0e4h,009h,030h	; aa96  -..0,..0/..0(..0
	defb 029h,0e4h,008h,030h,030h,0e4h,007h,030h,02dh,0e4h,006h,030h,02bh,0ffh,0feh,002h	; aaa6  )..00..0-..0+...
	defb 0e2h,001h,084h,080h,0a0h,04eh,0a0h,058h,0a0h,054h,0a0h,052h,090h,057h,090h,05ah	; aab6  .....N.X.T.R.W.Z
	defb 090h,056h,090h,04eh,090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h,056h	; aac6  .V.N.X.T.R.W.Z.V
	defb 0fbh,002h,0c8h,0aah,090h,04eh,090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah	; aad6  .....N.X.T.R.W.Z
	defb 090h,056h,070h,04eh,070h,058h,070h,054h,060h,052h,060h,057h,060h,05ah,060h,056h	; aae6  .VpNpXpT`R`W`Z`V
	defb 040h,04eh,040h,058h,040h,054h,040h,052h,040h,057h,040h,05ah,040h,056h,020h,04eh	; aaf6  @N@X@T@R@W@Z@V N
	defb 020h,058h,020h,054h,020h,052h,020h,057h,020h,05ah,020h,056h,0ffh,0feh,002h,0f9h	; ab06   X T R W Z V....
	defb 023h,0abh,0ffh,0feh,002h,0eeh,003h,0e0h,001h,0f9h,023h,0abh,0ffh,0e2h,001h,0a1h	; ab16  #.........#.....
	defb 003h,0a1h,002h,0a1h,002h,0a1h,003h,0a1h,002h,0a1h,001h,091h,001h,091h,001h,091h	; ab26  ................
	defb 001h,091h,000h,091h,002h,091h,001h,081h,000h,081h,002h,081h,000h,081h,001h,081h	; ab36  ................
	defb 000h,081h,001h,071h,001h,071h,001h,071h,000h,071h,001h,071h,001h,071h,000h,061h	; ab46  ...q.q.q.q.q.q.a
	defb 000h,060h,0feh,061h,001h,061h,000h,061h,002h,060h,0feh,051h,001h,051h,001h,051h	; ab56  .`.a.a.a.`.Q.Q.Q
	defb 000h,050h,0feh,051h,000h,051h,000h,0fah,0ffh,0feh,002h,0f9h,07fh,0abh,0ffh,0feh	; ab66  .P.Q.Q..........
	defb 002h,0eeh,002h,0e0h,001h,0f9h,07fh,0abh,0ffh,0e2h,002h,090h,081h,090h,081h,090h	; ab76  ................
	defb 080h,080h,081h,080h,080h,080h,081h,070h,080h,070h,081h,070h,080h,060h,081h,060h	; ab86  .......p.p.p.`.`
	defb 080h,060h,080h,050h,080h,050h,080h,050h,080h,050h,07fh,050h,080h,050h,080h,050h	; ab96  .`.P.P.P.P.P.P.P
	defb 080h,040h,07fh,040h,080h,040h,07fh,040h,080h,040h,07fh,040h,080h,040h,080h,0fah	; aba6  .@.@.@.@.@.@.@..
	defb 0ffh,0feh,002h,0e2h,003h,071h,039h,081h,03ah,081h,03bh,081h,03ch,091h,03dh,091h	; abb6  .....q9.:...<.=.
	defb 03eh,091h,03fh,0e2h,003h,0a1h,040h,0a1h,046h,0b1h,050h,0b1h,050h,0c1h,060h,0b1h	; abc6  >.?...@.F.P.P.`.
	defb 080h,0a1h,081h,0a1h,080h,091h,081h,091h,080h,081h,081h,081h,080h,071h,080h,071h	; abd6  .............q.q
	defb 080h,061h,080h,0e2h,00ah,041h,080h,0ffh,0feh,002h,0eeh,004h,0e2h,003h,000h,000h	; abe6  .a...A..........
	defb 061h,039h,071h,03ah,071h,03bh,071h,03ch,081h,03dh,081h,03eh,081h,03fh,0e2h,003h	; abf6  a9q:q.q<.=.>.?..
	defb 091h,040h,0a1h,046h,0b1h,050h,0c1h,060h,0c1h,070h,0c1h,080h,0b1h,081h,0a1h,080h	; ac06  .@.F.P.`.p......
	defb 091h,081h,081h,080h,071h,081h,061h,080h,051h,080h,041h,080h,031h,080h,0e2h,00ah	; ac16  ....q.a.Q.A.1...
	defb 031h,080h,0ffh,0feh,002h,0e2h,001h,0a3h,000h,0a5h,070h,0e1h,002h,0e4h,018h,00ah	; ac26  1.........p.....
	defb 0e4h,009h,00ah,0e4h,007h,00ah,0e2h,001h,0a6h,000h,0a3h,040h,0a5h,080h,0e1h,002h	; ac36  ...........@....
	defb 0e4h,00eh,00ah,0e3h,004h,0e4h,01fh,090h,026h,090h,025h,090h,024h,090h,023h,090h	; ac46  ........&.%.$.#.
	defb 022h,090h,021h,090h,020h,090h,01fh,090h,01eh,0e3h,003h,040h,026h,040h,025h,040h	; ac56  ".!. ......@&@%@
	defb 024h,040h,023h,040h,022h,040h,021h,040h,020h,040h,01fh,040h,01eh	; ac66  $@#@"@!@ @.@.

; ----------------------------------------------------------------------
; DATOS tabla_sonidos: 33 punteros a las cabeceras: el 0 no se usa (0xFFFF),
;   del 1 al 0x20 los sonidos
;   0xac73..0xacb5  (66 bytes)
DATA_AC73:
	defb 0ffh,0ffh,0b5h,0ach,0dbh,0ach,0e2h,0ach,0f9h,0ach,00ch,0adh,01dh,0adh,034h,0adh	; ac73  ..............4.
	defb 04bh,0adh,05ch,0adh,06dh,0adh,07eh,0adh,08fh,0adh,0a6h,0adh,0bdh,0adh,046h,0aeh	; ac83  K.\.m.~.......F.
	defb 0d4h,0adh,0dbh,0adh,0e2h,0adh,000h,0aeh,007h,0aeh,00eh,0aeh,015h,0aeh,01ch,0aeh	; ac93  ................
	defb 023h,0aeh,02ah,0aeh,0e9h,0adh,0f0h,0adh,0f7h,0adh,031h,0aeh,038h,0aeh,03fh,0aeh	; aca3  #.*.......1.8.?.
	defb 0cch,0ach	; acb3

; ----------------------------------------------------------------------
; DATOS cabeceras: cabeceras de los sonidos (canales, prioridad y un puntero
;   por canal) y sus partituras
;   0xacb5..0xb000  (843 bytes)
DATA_ACB5:
	defb 0ffh,0c0h,0feh,02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,02dh	; acb5  ...-.-.-.-.-.-.-
	defb 0a5h,02dh,0a5h,02dh,0a5h,02dh,0a5h,00fh,0c0h,0feh,02dh,0a5h,02dh,0a5h,02dh,0a5h	; acc5  .-.-.-....-.-.-.
	defb 02dh,0a5h,02dh,0a5h,02dh,0a5h,030h,000h,0feh,02eh,0a5h,03ch,0a5h,0ffh,0c0h,040h	; acd5  -.-.-.0....<...@
	defb 000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,013h,0b1h,0f5h,0b1h,003h,0b3h,027h,0b4h	; ace5  ..............'.
	defb 0f1h,0b4h,0d9h,0b5h,0cfh,0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h,07bh,0b0h,0e7h	; acf5  ......@......{..
	defb 0b0h,07bh,0b1h,0edh,0b1h,04bh,0b2h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,0b4h,0b6h	; ad05  .{...K...@......
	defb 053h,0b3h,0f1h,0b8h,088h,0b7h,06eh,0bah,0ffh,0c0h,040h,000h,0b0h,001h,0b0h,002h	; ad15  S.....n...@.....
	defb 0b0h,003h,0b0h,005h,0b1h,008h,0b2h,019h,0b3h,001h,0b4h,06fh,0b4h,091h,0b5h,0ffh	; ad25  ...........o....
	defb 0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,0c1h,0b0h,080h,0b1h,06dh,0b2h	; ad35  .@............m.
	defb 0f6h,0b2h,089h,0b3h,033h,0b4h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,07bh,0b1h,0f2h	; ad45  ....3...@....{..
	defb 0b2h,029h,0b4h,04dh,0b5h,062h,0b7h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,045h,0b2h	; ad55  .).M.b...@....E.
	defb 0b8h,0b4h,0c4h,0b6h,067h,0b8h,0c0h,0b9h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,0fah	; ad65  ....g.....@.....
	defb 0b0h,0ech,0b1h,002h,0b3h,03ch,0b4h,023h,0b5h,08fh,0c0h,040h,000h,0b0h,001h,0b0h	; ad75  .....<.#...@....
	defb 0b0h,0b0h,061h,0b1h,091h,0b2h,0bbh,0b3h,078h,0b6h,0ffh,0c0h,040h,06fh,0b5h,070h	; ad85  ..a.....x...@o.p
	defb 0b5h,071h,0b5h,072h,0b5h,03bh,0b6h,005h,0b7h,0fdh,0b7h,091h,0b8h,02fh,0b9h,0e4h	; ad95  .q.r........./..
	defb 0b9h,0ffh,0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,09eh,0b0h,03ch,0b1h	; ada5  ...@..........<.
	defb 05ch,0b3h,0f9h,0b4h,00ch,0b5h,0afh,0b6h,0ffh,0c0h,040h,070h,0b8h,071h,0b8h,072h	; adb5  \.........@p.q.r
	defb 0b8h,073h,0b8h,0c6h,0b8h,01ch,0b9h,0beh,0b9h,011h,0bah,0b7h,0bah,074h,0bbh,060h	; adc5  .s...........t.`
	defb 000h,010h,03dh,0a5h,072h,0a5h,060h,000h,010h,0a3h,0a5h,0a9h,0a5h,060h,000h,010h	; add5  ..=.r.`......`..
	defb 0ebh,0a5h,022h,0a6h,060h,000h,002h,057h,0a6h,064h,0a6h,060h,000h,002h,057h,0a6h	; ade5  ..".`..W.d.`..W.
	defb 064h,0a6h,0e0h,000h,030h,0b7h,0abh,0eeh,0abh,029h,0ach,060h,000h,010h,073h,0a6h	; adf5  d...0....).`..s.
	defb 0cch,0a6h,060h,000h,030h,0ffh,0a6h,066h,0a7h,060h,000h,030h,0ffh,0a6h,066h,0a7h	; ae05  ..`.0..f.`.0..f.
	defb 060h,000h,001h,0bbh,0a7h,01ah,0a8h,060h,000h,020h,077h,0a8h,0c2h,0a8h,060h,000h	; ae15  `......`. w...`.
	defb 020h,021h,0a9h,06ch,0a9h,060h,000h,008h,0b1h,0a9h,0e4h,0a9h,060h,000h,028h,01bh	; ae25   !.l.`......`.(.
	defb 0aah,0b4h,0aah,060h,000h,030h,013h,0abh,019h,0abh,060h,000h,030h,06fh,0abh,075h	; ae35  ...`.0....`.0o.u
	defb 0abh,080h,000h,001h,074h,0ach,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae45  ....t...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae65  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aea5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aeb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aec5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aed5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aee5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aef5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af35  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af45  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af65  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afa5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afc5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afe5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aff5  ...........
