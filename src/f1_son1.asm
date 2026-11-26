; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - son1 (se ejecuta en 0x9000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9161  (353 bytes)
; ======================================================================


entrada_inicia:		; 0x9000: prepara el sonido (0x900F)
	jp a_inicia		;9000
entrada_pide:		; 0x9003: arranca el sonido A en el acto (0x9169), sin cola
	jp pide		;9003
entrada_cuadro:		; 0x9006, una vez por cuadro: toca los 10 canales
	jp a_toca		;9006
a_inicia:		; salta a 0x900F
	jp inicia		;9009
a_toca:		; salta a toca
	jp toca		;900c
inicia:		; PSG R#7 = 0xBF; busca el FM en las ranuras (0x90ED): 1 = el del ordenador, 2 = un cartucho (se activan sus puertos con 0x11 en 0x7FF6), 3 = los dos (0x10); borra las variables, prepara el OPLL y vuelve la RAM a la pagina 1
	ld a,0bfh		;900f   ; los tonos del PSG apagados...
	ld (0becbh),a		;9011   ; el mezclador del PSG (R#7)
	ld e,a			;9014
	ld a,007h		;9015   ; ...R#7
	call 08029h		;9017   ; -> carg1 escribe_psg
	call busca_fm		;901a   ; el FM que haya
	cp 001h		;901d   ; solo el del ordenador?
	jr z,L_9041		;901f
	cp 002h		;9021   ; un cartucho?
	jr z,L_9036		;9023
	cp 003h		;9025   ; los dos?
	jr nz,L_9041		;9027
	ld a,(0befah)		;9029   ; la ranura del cartucho FM
	call 00024h		;902c   ; BIOS ENASLT - Switches to specified slot and page definitively | el cartucho en la pagina 1
	ld a,010h		;902f   ; 0x10
	ld (07ff6h),a		;9031   ; el registro del cartucho FM
	jr L_9041		;9034
L_9036:
	ld a,(0befah)		;9036   ; la ranura del cartucho FM
	call 00024h		;9039   ; BIOS ENASLT - Switches to specified slot and page definitively | el cartucho en la pagina 1
	ld a,011h		;903c   ; 0x11
	ld (07ff6h),a		;903e   ; el registro del cartucho FM
L_9041:
	call borra_vars		;9041   ; las variables a 0
	call opll_ritmo		;9044   ; ritmo
	call opll_apaga		;9047   ; notas sueltas
	call opll_silencio		;904a   ; instrumentos y volumenes
	ld a,(0f342h)		;904d   ; la RAM otra vez en la pagina 1
	ld h,040h		;9050
	call 00024h		;9052   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;9055
opll_ritmo:		; OPLL R#0x0E = 0x20 (modo ritmo, nada sonando) y R#0x0F = 0
	ld a,00eh		;9056
	ld e,020h		;9058   ; modo ritmo, sin golpe
	call opll_a_e		;905a   ; R#0x0E
	ld a,00fh		;905d   ; R#0x0F (pruebas) = 0
	ld e,000h		;905f
	jp opll_a_e		;9061
opll_apaga:		; OPLL R#0x20-0x28 = 0 (todas las notas sueltas), con una espera entre una y otra
	ld a,020h		;9064
	ld e,000h		;9066
	call opll_a_e		;9068
	ld b,010h		;906b   ; espera
L_906D:
	djnz L_906D		;906d
	ld a,021h		;906f
	call opll_a_e		;9071
	ld b,010h		;9074
L_9076:
	djnz L_9076		;9076
	ld a,022h		;9078
	call opll_a_e		;907a
	ld b,010h		;907d
L_907F:
	djnz L_907F		;907f
	ld a,023h		;9081
	call opll_a_e		;9083
	ld b,010h		;9086
L_9088:
	djnz L_9088		;9088
	ld a,024h		;908a
	call opll_a_e		;908c
	ld b,010h		;908f
L_9091:
	djnz L_9091		;9091
	ld a,025h		;9093
	call opll_a_e		;9095
	ld b,010h		;9098
L_909A:
	djnz L_909A		;909a
	ld a,026h		;909c
	call opll_a_e		;909e
	ld b,010h		;90a1
L_90A3:
	djnz L_90A3		;90a3
	ld a,027h		;90a5
	call opll_a_e		;90a7
	ld b,010h		;90aa
L_90AC:
	djnz L_90AC		;90ac
	ld a,028h		;90ae
	jp opll_a_e		;90b0
opll_silencio:		; OPLL R#0x30-0x38 = 0xBF (instrumento 11, volumen al minimo) en los 9 canales
	ld a,030h		;90b3
	ld e,0bfh		;90b5   ; instrumento 11, volumen 15
	call opll_a_e		;90b7   ; R#0x30
	ld a,031h		;90ba   ; R#0x31
	call opll_a_e		;90bc
	ld a,032h		;90bf   ; R#0x32
	call opll_a_e		;90c1
	ld a,033h		;90c4   ; R#0x33
	call opll_a_e		;90c6
	ld a,034h		;90c9   ; R#0x34
	call opll_a_e		;90cb
	ld a,035h		;90ce   ; R#0x35
	call opll_a_e		;90d0
	ld a,036h		;90d3   ; R#0x36
	call opll_a_e		;90d5
	ld a,037h		;90d8   ; R#0x37
	call opll_a_e		;90da
	ld a,038h		;90dd   ; R#0x38
borra_vars:		; 0xBD00-0xBFFF a 0 (los 10 canales y el resto)
	ld hl,0bd00h		;90df   ; el registro del canal 1 (PSG)
	ld de,0bd01h		;90e2   ; canal 1: su prioridad
	ld bc,002ffh		;90e5
	ld (hl),000h		;90e8
	ldir		;90ea
	ret			;90ec
busca_fm:		; mira las 4 ranuras (y sus subranuras si estan expandidas, 0xFCC1): 0xD000 bit 0 = hay MSX-MUSIC en el ordenador ("APRLOPLL" en 0x4018), bit 1 = hay un cartucho FM ("OPLL" en 0x401C sin "APRL"; su ranura en 0xBEFA); A = 0xD000
	xor a			;90ed   ; nada encontrado
	ld (0d000h),a		;90ee
	ld bc,00400h		;90f1   ; 4 ranuras
	ld hl,0fcc1h		;90f4   ; EXPTBL: si cada ranura esta expandida
L_90F7:
	push bc			;90f7
	push hl			;90f8
	ld a,(hl)			;90f9   ; la ranura
	bit 7,a		;90fa   ; expandida?
	jr nz,busca_sub		;90fc
	ld a,c			;90fe   ; sin expandir: tal cual
	call mira_ranura		;90ff
L_9102:
	pop hl			;9102
	pop bc			;9103
	inc hl			;9104   ; la siguiente
	inc c			;9105
	djnz L_90F7		;9106
	ld a,(0f342h)		;9108   ; la RAM otra vez en la pagina 1
	ld h,040h		;910b
	call 00024h		;910d   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0d000h)		;9110   ; lo encontrado
	ret			;9113
busca_sub:		; una ranura expandida: sus 4 subranuras
	call busca_sub2		;9114
	jr L_9102		;9117
busca_sub2:		; A = 0x80 + la ranura + 4 x la subranura
	and 080h		;9119
	or c			;911b
	ld b,004h		;911c   ; 4 subranuras
L_911E:
	push af			;911e
	push bc			;911f
	call mira_ranura		;9120
	pop bc			;9123
	pop af			;9124
	add a,004h		;9125   ; la siguiente
	djnz L_911E		;9127
	ret			;9129
mira_ranura:		; la ranura A en la pagina 1: sin "OPLL" en 0x401C nada; con "APRL" en 0x4018 es el del ordenador (bit 0), si no un cartucho (bit 1, y su ranura)
	ld (0d001h),a		;912a   ; la ranura que se mira
	ld h,040h		;912d
	call 00024h		;912f   ; BIOS ENASLT - Switches to specified slot and page definitively | en la pagina 1
	ld hl,0401ch		;9132   ; "OPLL"?
	ld de,09161h		;9135
	call compara4		;9138
	ret nz			;913b   ; no: nada
	ld hl,04018h		;913c   ; "APRL"?
	ld de,09165h		;913f
	call compara4		;9142
	ld hl,0d000h		;9145
	jr nz,es_cartucho		;9148
	set 0,(hl)		;914a   ; el del ordenador
	ret			;914c
es_cartucho:		; un cartucho FM: bit 1 y su ranura
	set 1,(hl)		;914d   ; cartucho
	ld a,(0d001h)		;914f   ; su ranura
	ld (0befah),a		;9152   ; la ranura del cartucho FM
	ret			;9155
compara4:		; Z si los 4 bytes de HL y DE son iguales
	ld b,004h		;9156
L_9158:
	ld a,(de)			;9158   ; el texto
	cp (hl)			;9159
	ret nz			;915a   ; distinto
	inc hl			;915b
	inc de			;915c
	djnz L_9158		;915d
	xor a			;915f   ; iguales: Z
	ret			;9160

; ----------------------------------------------------------------------
; DATOS textos_fm: "OPLL" y "APRL": lo que dice la ROM de MSX-MUSIC
;   0x9161..0x9169  (8 bytes)
DATA_textos_fm:
	defb 04fh,050h,04ch,04ch,041h,050h,052h,04ch	; 9161  OPLLAPRL

; ======================================================================
; CODIGO 0x9169..0x9318  (431 bytes)
; ======================================================================


pide:		; arranca el sonido A en el acto (0x918B), guardando todos los registros; 0xBEFF = 1 mientras
	push iy		;9169   ; guarda los registros
	push ix		;916b
	push hl			;916d
	push de			;916e
	push bc			;916f
	push af			;9170   ; A dos veces
	push af			;9171
	ld (0bf00h),a		;9172   ; el sonido que se atiende
	ld a,001h		;9175   ; arrancando
	ld (0beffh),a		;9177   ; arrancando
	pop af			;917a   ; el sonido
	call arranca		;917b   ; arranca
	xor a			;917e   ; ya
	ld (0beffh),a		;917f   ; ya
	pop af			;9182   ; los registros como estaban
	pop bc			;9183
	pop de			;9184
	pop hl			;9185
	pop ix		;9186
	pop iy		;9188
	ret			;918a
arranca:		; el sonido C: 0x80/0x81 nada, 0x82 quita el fundido, 0x83/0x84 empiezan un fundido; los demas: su cabecera (tabla 0xAC2C, 23 bytes a 0xBEBA): en 0xBEBA/0xBEBB un bit por canal y en 0xBEBC la prioridad; cada canal marcado se toma si su prioridad no es mayor (0x92F8)
	ld c,a			;918b
	cp 082h		;918c   ; 0x82?
	jp z,sin_fundido		;918e
	cp 083h		;9191   ; 0x83?
	jp z,fundido1		;9193
	cp 084h		;9196   ; 0x84?
	jp z,fundido2		;9198
	cp 080h		;919b   ; 0x80?
	jp z,nada_80		;919d
	cp 086h		;91a0   ; 0x86?
	jp z,nada_86		;91a2
	cp 085h		;91a5   ; 0x85?
	jp z,nada_85		;91a7
	cp 081h		;91aa   ; 0x81?
	call z,nada_81		;91ac
	ld hl,0beb9h		;91af   ; el sonido que se arranca
	ld (hl),c			;91b2
	ld hl,0ac2ch		;91b3   ; la tabla de cabeceras
	ld a,c			;91b6   ; el sonido x 2
	add a,c			;91b7
	ld e,a			;91b8
	ld d,000h		;91b9
	add hl,de			;91bb
	ld e,(hl)			;91bc   ; su cabecera
	inc hl			;91bd
	ld d,(hl)			;91be
	ex de,hl			;91bf
	ld de,0bebah		;91c0   ; su cabecera: los canales 1-8
	ld bc,00017h		;91c3   ; 23 bytes
	ldir		;91c6   ; a 0xBEBA
	ld ix,0bebdh		;91c8   ; su cabecera: los punteros de los canales
	ld hl,0bebah		;91cc   ; su cabecera: los canales 1-8
	bit 7,(hl)		;91cf   ; canal 1 (PSG)?
	jr z,L_91EB		;91d1
	push ix		;91d3   ; los punteros
	ld ix,0bd00h		;91d5   ; el registro del canal 1 (PSG)
	call canal_limpio		;91d9   ; el canal limpio
	pop ix		;91dc
	inc hl			;91de   ; la prioridad...
	inc hl			;91df
	ld a,(hl)			;91e0   ; la prioridad
	ld hl,0bd01h		;91e1   ; canal 1: su prioridad
	call toma_canal		;91e4   ; se toma si puede
	inc ix		;91e7   ; el puntero siguiente
	inc ix		;91e9
L_91EB:
	ld hl,0bebah		;91eb   ; su cabecera: los canales 1-8
	bit 6,(hl)		;91ee   ; canal 2 (PSG)?
	jr z,L_920A		;91f0
	push ix		;91f2
	ld ix,0bd2ch		;91f4   ; el registro del canal 2 (PSG)
	call canal_limpio		;91f8
	pop ix		;91fb
	inc hl			;91fd
	inc hl			;91fe
	ld a,(hl)			;91ff
	ld hl,0bd2dh		;9200   ; canal 2: su prioridad
	call toma_canal		;9203
	inc ix		;9206
	inc ix		;9208
L_920A:
	ld hl,0bebah		;920a   ; su cabecera: los canales 1-8
	bit 5,(hl)		;920d   ; canal 3 (PSG)?
	jr z,L_9229		;920f
	push ix		;9211
	ld ix,0bd58h		;9213   ; el registro del canal 3 (PSG)
	call canal_limpio		;9217
	pop ix		;921a
	inc hl			;921c
	inc hl			;921d
	ld a,(hl)			;921e
	ld hl,0bd59h		;921f   ; canal 3: su prioridad
	call toma_canal		;9222
	inc ix		;9225
	inc ix		;9227
L_9229:
	ld hl,0bebah		;9229   ; su cabecera: los canales 1-8
	bit 4,(hl)		;922c   ; canal 4 (FM)?
	jr z,L_9248		;922e
	push ix		;9230
	ld ix,0bd84h		;9232   ; el registro del canal 4 (FM)
	call canal_limpio		;9236
	pop ix		;9239
	inc hl			;923b
	inc hl			;923c
	ld a,(hl)			;923d
	ld hl,0bd85h		;923e   ; canal 4: su prioridad
	call toma_canal		;9241
	inc ix		;9244
	inc ix		;9246
L_9248:
	ld hl,0bebah		;9248   ; su cabecera: los canales 1-8
	bit 3,(hl)		;924b   ; canal 5 (FM)?
	jr z,L_9267		;924d
	push ix		;924f
	ld ix,0bdb0h		;9251   ; el registro del canal 5 (FM)
	call canal_limpio		;9255
	pop ix		;9258
	inc hl			;925a
	inc hl			;925b
	ld a,(hl)			;925c
	ld hl,0bdb1h		;925d   ; canal 5: su prioridad
	call toma_canal		;9260
	inc ix		;9263
	inc ix		;9265
L_9267:
	ld hl,0bebah		;9267   ; su cabecera: los canales 1-8
	bit 2,(hl)		;926a   ; canal 6 (FM)?
	jr z,L_9286		;926c
	push ix		;926e
	ld ix,0bddch		;9270   ; el registro del canal 6 (FM)
	call canal_limpio		;9274
	pop ix		;9277
	inc hl			;9279
	inc hl			;927a
	ld a,(hl)			;927b
	ld hl,0bdddh		;927c   ; canal 6: su prioridad
	call toma_canal		;927f
	inc ix		;9282
	inc ix		;9284
L_9286:
	ld hl,0bebah		;9286   ; su cabecera: los canales 1-8
	bit 1,(hl)		;9289   ; canal 7 (FM)?
	jr z,L_92A5		;928b
	push ix		;928d
	ld ix,0be08h		;928f   ; el registro del canal 7 (FM)
	call canal_limpio		;9293
	pop ix		;9296
	inc hl			;9298
	inc hl			;9299
	ld a,(hl)			;929a
	ld hl,0be09h		;929b   ; canal 7: su prioridad
	call toma_canal		;929e
	inc ix		;92a1
	inc ix		;92a3
L_92A5:
	ld hl,0bebah		;92a5   ; su cabecera: los canales 1-8
	bit 0,(hl)		;92a8   ; canal 8 (FM)?
	jr z,L_92C4		;92aa
	push ix		;92ac
	ld ix,0be34h		;92ae   ; el registro del canal 8 (FM)
	call canal_limpio		;92b2
	pop ix		;92b5
	inc hl			;92b7
	inc hl			;92b8
	ld a,(hl)			;92b9
	ld hl,0be35h		;92ba   ; canal 8: su prioridad
	call toma_canal		;92bd
	inc ix		;92c0
	inc ix		;92c2
L_92C4:
	ld hl,0bebbh		;92c4   ; su cabecera: los canales 9-10
	bit 7,(hl)		;92c7   ; canal 9 (FM)?
	jr z,L_92E2		;92c9
	push ix		;92cb
	ld ix,0be60h		;92cd   ; el registro del canal 9 (FM)
	call canal_limpio		;92d1
	pop ix		;92d4
	inc hl			;92d6
	ld a,(hl)			;92d7
	ld hl,0be61h		;92d8   ; canal 9: su prioridad
	call toma_canal		;92db
	inc ix		;92de
	inc ix		;92e0
L_92E2:
	ld hl,0bebbh		;92e2   ; su cabecera: los canales 9-10
	bit 6,(hl)		;92e5   ; canal 10 (ritmo)?
	ret z			;92e7
	push ix		;92e8
	ld ix,0be8ch		;92ea   ; el registro del canal 10 (ritmo)
	call canal_limpio		;92ee
	pop ix		;92f1
	inc hl			;92f3
	ld a,(hl)			;92f4
	ld hl,0be8dh		;92f5   ; canal 10: su prioridad
toma_canal:		; si la prioridad A no es menor que la del canal (HL): +1 prioridad, +0 el sonido, +2/+3 su puntero (de IX) y 40 bytes de la plantilla 0x9318 desde +4
	ld b,(hl)			;92f8
	cp b			;92f9
	ret c			;92fa   ; menor: no
	ex de,hl			;92fb
	ld (de),a			;92fc
	dec de			;92fd
	ld hl,0beb9h		;92fe   ; el sonido que se arranca
	ld a,(hl)			;9301
	ld (de),a			;9302
	inc de			;9303
	inc de			;9304
	ld a,(ix+000h)		;9305   ; el puntero
	ld (de),a			;9308
	inc de			;9309
	ld a,(ix+001h)		;930a   ; su prioridad
	ld (de),a			;930d
	inc de			;930e
	ld hl,09318h		;930f   ; la plantilla
	ld bc,00028h		;9312
	ldir		;9315
	ret			;9317

; ----------------------------------------------------------------------
; DATOS plantilla_canal: los 40 bytes con que empieza el registro de un canal
;   (desde +4) y uno mas
;   0x9318..0x9351  (57 bytes)
DATA_plantilla_canal:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9318  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9328  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,021h,0b8h,0beh,0cbh,0e6h,0cbh,086h	; 9338  .........!......
	defb 021h,0c8h,0beh,036h,000h,023h,036h,009h,0c9h	; 9348  !..6.#6..

; ======================================================================
; CODIGO 0x9351..0x951c  (459 bytes)
; ======================================================================


sin_fundido:		; 0x82: quita el fundido (bit 0 de 0xBEB8)
	ld hl,0beb8h		;9351   ; las banderas del fundido
	res 0,(hl)		;9354
	jr fundido_cero		;9356
fundido1:		; 0x83: fundido (0xBEC6 = 0x25, 0xBEC7 = 0x0A)
	ld hl,0bec6h		;9358   ; el fundido: paso
	ld (hl),025h		;935b
	inc hl			;935d
	ld (hl),00ah		;935e
	jp fundido_on		;9360
fundido2:		; 0x84: lo mismo
	ld hl,0bec6h		;9363   ; el fundido: paso
	ld (hl),025h		;9366
	inc hl			;9368
	ld (hl),00ah		;9369
fundido_on:		; bit 0 de 0xBEB8 = fundido en marcha
	ld hl,0beb8h		;936b   ; las banderas del fundido
	set 0,(hl)		;936e
	res 4,(hl)		;9370
fundido_cero:		; la cuenta del fundido (0xBEC8/0xBEC9) a 0
	ld hl,0bec8h		;9372   ; la cuenta del fundido
	xor a			;9375
	ld (hl),a			;9376
	inc hl			;9377
	ld (hl),a			;9378
	ret			;9379
nada_80:		; 0x80: nada
	ret			;937a
nada_81:		; 0x81: nada
	ret			;937b
canal_limpio:		; borra vibrato y desplazamientos del canal IX (+0x1A-+0x1E, +0x26)
	ld (ix+01ah),000h		;937c   ; el retraso del vibrato
	ld (ix+01bh),000h		;9380   ; cada cuantos cuadros el vibrato
	ld (ix+01ch),000h		;9384   ; cuanto vibra
	ld (ix+01dh),000h		;9388   ; el sentido del vibrato
	ld (ix+01eh),000h		;938c   ; la cuenta del vibrato
	ld (ix+026h),000h		;9390   ; el desafinado
	ret			;9394
nada_86:		; 0x86: nada (codigo que son2fm no tiene)
	ret			;9395
nada_85:		; 0x85: nada (codigo que son2fm no tiene)
	ret			;9396
toca:		; cada cuadro: R#7 del PSG, el fundido y los 10 canales (0xBECC = su numero; registros de 0x2C bytes desde 0xBD00): 1-3 PSG, 4-9 FM, 10 el ritmo; el 4 sin sonido deja sonar otra cosa (0xA2DA)
	ld a,(0becbh)		;9397   ; R#7
L_939A:
	call L_9D48		;939a
	ld a,(0beb8h)		;939d   ; fundido?
	bit 0,a		;93a0
	call nz,fundido		;93a2
	ld a,001h		;93a5   ; canal 1
	ld (0becch),a		;93a7   ; el canal que se toca
	ld ix,0bd00h		;93aa   ; el registro del canal 1 (PSG)
	call canal		;93ae
	ld a,002h		;93b1   ; canal 2
	ld (0becch),a		;93b3   ; el canal que se toca
	ld ix,0bd2ch		;93b6   ; el registro del canal 2 (PSG)
	call canal		;93ba
	ld a,003h		;93bd   ; canal 3
	ld (0becch),a		;93bf   ; el canal que se toca
	ld ix,0bd58h		;93c2   ; el registro del canal 3 (PSG)
	call canal		;93c6
	ld a,004h		;93c9   ; canal 4
	ld (0becch),a		;93cb   ; el canal que se toca
	ld ix,0bd84h		;93ce   ; el registro del canal 4 (FM)
	ld a,(ix+000h)		;93d2   ; el sonido que toca (0 = libre)
	or a			;93d5   ; sonando?
	push af			;93d6
	call nz,canal_paso		;93d7
	pop af			;93da
	call z,motor		;93db
	call fundido_paso		;93de
	ld a,005h		;93e1   ; canal 5
	ld (0becch),a		;93e3   ; el canal que se toca
	ld ix,0bdb0h		;93e6   ; el registro del canal 5 (FM)
	call canal		;93ea
	ld a,006h		;93ed   ; canal 6
	ld (0becch),a		;93ef   ; el canal que se toca
	ld ix,0bddch		;93f2   ; el registro del canal 6 (FM)
	call canal		;93f6
	ld a,007h		;93f9   ; canal 7
	ld (0becch),a		;93fb   ; el canal que se toca
	ld ix,0be08h		;93fe   ; el registro del canal 7 (FM)
	call canal		;9402
	ld a,008h		;9405   ; canal 8
	ld (0becch),a		;9407   ; el canal que se toca
	ld ix,0be34h		;940a   ; el registro del canal 8 (FM)
	call canal		;940e
	ld a,009h		;9411   ; canal 9
	ld (0becch),a		;9413   ; el canal que se toca
	ld ix,0be60h		;9416   ; el registro del canal 9 (FM)
	call canal		;941a
	ld a,00ah		;941d   ; canal 10: el ritmo
	ld (0becch),a		;941f   ; el canal que se toca
	ld ix,0be8ch		;9422   ; el registro del canal 10 (ritmo)
	call canal_ritmo		;9426
	call psg		;9429   ; el PSG
	ret			;942c
canal_ritmo:		; el canal de ritmo, si suena (0x9447)
	ld a,(ix+000h)		;942d   ; el sonido que toca (0 = libre)
	or a			;9430
	call nz,ritmo_paso		;9431
	jp fundido_paso		;9434
canal:		; un canal, si suena (0x9463)
	ld a,(ix+000h)		;9437   ; el sonido que toca (0 = libre)
	or a			;943a
	call nz,canal_paso		;943b
fundido_paso:		; con fundido, un paso (0x9839)
	ld a,(0beb8h)		;943e   ; las banderas del fundido
	bit 0,a		;9441
	call nz,fundido		;9443
	ret			;9446
ritmo_paso:		; cuando se acaba la espera (+4): lee codigos (0xD0 o mas, 0x990E) hasta un golpe (0x966C) o 0xFF (fin, 0x98CE)
	dec (ix+004h)		;9447   ; la espera
	ret nz			;944a
	ld l,(ix+002h)		;944b   ; el puntero
	ld h,(ix+003h)		;944e   ; el puntero de la partitura (alto)
L_9451:
	ld a,(hl)			;9451
	cp 0ffh		;9452   ; fin?
	jp z,calla		;9454
	cp 0d0h		;9457   ; golpe?
	jp c,L_966C		;9459
	call codigo		;945c
	inc hl			;945f
	jp L_9451		;9460
canal_paso:		; cuando se acaba la espera (+4) lee el canal: codigos de 0xD0 o mas (0x990E), 0xFF fin, y una nota; si no, el vibrato y el resto (0x9779)
	dec (ix+004h)		;9463   ; la espera
	jp nz,entre_notas		;9466
	ld l,(ix+002h)		;9469   ; el puntero
	ld h,(ix+003h)		;946c   ; el puntero de la partitura (alto)
	set 2,(ix+00fh)		;946f   ; nota nueva
L_9473:
	ld a,(hl)			;9473
	cp 0ffh		;9474   ; fin?
	jp z,calla		;9476
	cp 0d0h		;9479   ; un codigo?
	jr c,nota		;947b
	call codigo		;947d
	inc hl			;9480
	jp L_9473		;9481
nota:		; segun +0x1F: nota normal (0x949A), ligada (0x9541) o una lista (0x95E1)
	bit 0,(ix+01fh)		;9484   ; el modo de nota (normal, ligada, lista)
	call nz,nota_normal		;9488
	bit 1,(ix+01fh)		;948b   ; el modo de nota (normal, ligada, lista)
	call nz,nota_ligada		;948f
	bit 2,(ix+01fh)		;9492   ; el modo de nota (normal, ligada, lista)
	call nz,nota_lista		;9496
	ret			;9499
nota_normal:		; la nota (byte alto) y su largo (byte bajo x +0x14); de 12 en adelante es silencio (0x9513); PSG: periodo de la tabla 0x9534 por octava (+9); FM: F-number de 0x951C y el bit de nota sonando; el volumen (+0x15, con fundido 0x989A) y a sonar (0x971D)
	ld a,(hl)			;949a   ; el largo
	and 00fh		;949b
	ld b,a			;949d
	ld a,(ix+014h)		;949e   ; la unidad
	jr z,L_94A7		;94a1
	ld e,a			;94a3
L_94A4:
	add a,e			;94a4
	djnz L_94A4		;94a5
L_94A7:
	ld (ix+004h),a		;94a7   ; la espera
	ld a,(hl)			;94aa   ; la nota
	and 0f0h		;94ab
	rrca			;94ad
	rrca			;94ae
	rrca			;94af
	rrca			;94b0
	call avanza		;94b1   ; el puntero avanza
	bit 7,(ix+01fh)		;94b4   ; el modo de nota (normal, ligada, lista)
	ret nz			;94b8
	cp 00ch		;94b9   ; silencio?
	jr nc,silencio		;94bb
	ld c,a			;94bd
	ld a,(0becch)		;94be   ; el canal que se toca
	cp 004h		;94c1   ; PSG?
	ld a,c			;94c3
	ld hl,09534h		;94c4
	jr c,L_94E7		;94c7
	cp 007h		;94c9   ; FM: canal 7 o mas?
	ld a,(ix+009h)		;94cb   ; la octava (PSG) o el bloque (FM)
	jr c,L_94D4		;94ce
	set 7,a		;94d0
	jr L_94D6		;94d2
L_94D4:
	res 7,a		;94d4
L_94D6:
	ld (ix+009h),a		;94d6   ; la octava (PSG) o el bloque (FM)
	ld hl,0951ch		;94d9   ; la tabla FM
	ld a,c			;94dc
	add a,a			;94dd
	ld e,a			;94de
	ld d,000h		;94df
	add hl,de			;94e1
	ld l,(hl)			;94e2
	inc hl			;94e3
	ld h,(hl)			;94e4
	jr L_94F8		;94e5
L_94E7:
	ld e,a			;94e7   ; PSG: el periodo...
	ld d,000h		;94e8
	add hl,de			;94ea
	ld l,(hl)			;94eb
	ld h,000h		;94ec
	ld a,(ix+009h)		;94ee   ; ...por la octava
	or a			;94f1
	jr z,L_94F8		;94f2
	ld b,a			;94f4
L_94F5:
	add hl,hl			;94f5
	djnz L_94F5		;94f6
L_94F8:
	ld (ix+010h),l		;94f8   ; la frecuencia
	ld (ix+011h),h		;94fb   ; la frecuencia de la nota (alto)
	ld e,(ix+015h)		;94fe   ; el volumen
	ld a,(0beb8h)		;9501   ; las banderas del fundido
	bit 0,a		;9504
	call nz,vol_fundido2		;9506
	ld (ix+012h),e		;9509   ; el volumen de la nota
	ld (ix+00dh),002h		;950c   ; suena
	jp a_sonar		;9510
silencio:		; volumen 15 (apagado) y sin nota
	ld (ix+00ch),00fh		;9513   ; el volumen que se escribe
	ld (ix+00dh),000h		;9517   ; el modo PSG (tono/ruido) y la envolvente
	ret			;951b

; ----------------------------------------------------------------------
; DATOS tablas_notas: las frecuencias de las 12 notas: palabras para el FM y
;   bytes para el PSG
;   0x951c..0x9541  (37 bytes)
DATA_tablas_notas:
	defb 05ch,001h,071h,001h,088h,001h,09eh,001h,0b7h,001h,0d3h,001h,0f2h,001h,007h,001h	; 951c  \.q.............
	defb 017h,001h,025h,001h,038h,001h,049h,001h,06ah,064h,05eh,059h,054h,04fh,04ah,046h	; 952c  ..%.8.I.jd^YTOJF
	defb 042h,03fh,03bh,038h,035h	; 953c

; ======================================================================
; CODIGO 0x9541..0x98c4  (899 bytes)
; ======================================================================


nota_ligada:		; una frecuencia dada en el dato (2 bytes) en lugar de una nota, o solo el volumen; PSG y FM por separado
	ld a,(0becch)		;9541   ; el canal que se toca
	cp 004h		;9544   ; PSG?
	jr nc,ligada_fm		;9546
	ld a,(ix+00dh)		;9548   ; el modo PSG (tono/ruido) y la envolvente
	and 003h		;954b
	jp z,sigue		;954d
	cp 001h		;9550
	jr z,vol_bajo		;9552
	ld a,(hl)			;9554
	bit 6,(ix+00eh)		;9555   ; banderas: vibrato, ligado, lista, desafinado
	jr nz,solo_frec		;9559
	bit 5,(ix+00eh)		;955b   ; banderas: vibrato, ligado, lista, desafinado
	jr nz,solo_vol		;955f
	and 0f0h		;9561   ; la frecuencia del dato
	ld b,a			;9563
	xor (hl)			;9564
	ld d,a			;9565
	inc hl			;9566
	ld a,(hl)			;9567
	ld (ix+010h),a		;9568   ; la frecuencia de la nota
	ld (ix+011h),d		;956b   ; la frecuencia de la nota (alto)
	ld a,b			;956e
	rrca			;956f
	rrca			;9570
	rrca			;9571
	rrca			;9572
	ld b,a			;9573
	jr pon_vol		;9574
ligada_fm:		; FM: la frecuencia y el bloque (+9) del dato; el volumen al reves
	ld a,(hl)			;9576   ; el byte: frecuencia alta y bloque...
	and 0f0h		;9577   ; ...en los 4 bits altos
	ld b,a			;9579
	xor (hl)			;957a   ; los bajos
	ld d,a			;957b
	inc hl			;957c   ; la frecuencia baja
	ld a,(hl)			;957d
	ld (ix+010h),a		;957e   ; la frecuencia de la nota
	ld a,d			;9581
	bit 0,a		;9582   ; el bit 0 a 1
	jr nz,L_9588		;9584
	set 0,a		;9586
L_9588:
	ld (ix+009h),a		;9588   ; la octava (PSG) o el bloque (FM)
	ld a,b			;958b   ; el volumen...
	cpl			;958c   ; ...al reves
	rrca			;958d
	rrca			;958e
	rrca			;958f
	rrca			;9590
	dec a			;9591   ; - 1
	ld b,a			;9592
	jr pon_vol		;9593
solo_frec:		; solo la frecuencia
	ld (ix+010h),a		;9595   ; la frecuencia de la nota
	jr vol_fundido		;9598
solo_vol:		; el volumen del byte alto
	and 0f0h		;959a
	rrca			;959c
	rrca			;959d
	rrca			;959e
	rrca			;959f
	ld b,a			;95a0
	ld a,(hl)			;95a1
	and 00fh		;95a2
	ld (ix+011h),a		;95a4   ; la frecuencia de la nota (alto)
	jr pon_vol		;95a7
vol_bajo:		; el volumen del byte bajo
	ld a,(hl)			;95a9
	and 00fh		;95aa
	ld b,a			;95ac
pon_vol:		; PSG: +2 (o 0x12 con envolvente); a +0x12
	ld a,(0becch)		;95ad   ; el canal que se toca
	cp 004h		;95b0
	jr nc,L_95BE		;95b2
	bit 2,(ix+00dh)		;95b4   ; el modo PSG (tono/ruido) y la envolvente
	jr z,L_95BC		;95b8
	ld b,010h		;95ba
L_95BC:
	inc b			;95bc
	inc b			;95bd
L_95BE:
	ld (ix+012h),b		;95be   ; el volumen de la nota
vol_fundido:		; con fundido, el volumen baja (0x989A)
	ld e,(ix+012h)		;95c1   ; el volumen de la nota
	ld a,(0beb8h)		;95c4   ; las banderas del fundido
	bit 0,a		;95c7
	call nz,vol_fundido2		;95c9
	ld (ix+012h),e		;95cc   ; el volumen de la nota
	call a_sonar		;95cf
sigue:		; el puntero y la espera (+0x13)
	bit 7,(ix+01fh)		;95d2   ; el modo de nota (normal, ligada, lista)
	ret nz			;95d6
	call avanza		;95d7
	ld a,(ix+013h)		;95da   ; la espera de la nota de la lista
	ld (ix+004h),a		;95dd   ; la espera hasta la nota siguiente
	ret			;95e0
nota_lista:		; una lista de notas (tabla 0x9618, todas apuntan a 0xA4B1) que se toca dentro de la nota
	set 7,(ix+01fh)		;95e1   ; el modo de nota (normal, ligada, lista)
	call nota_normal		;95e5   ; la nota de la lista
	ld b,a			;95e8   ; su indice
	call tabla_listas		;95e9   ; la tabla
	ld a,b			;95ec
	add a,a			;95ed   ; x 2
	ld e,a			;95ee
	ld d,000h		;95ef
	add hl,de			;95f1   ; su lista
	ld e,(hl)			;95f2
	inc hl			;95f3
	ld d,(hl)			;95f4
	ex de,hl			;95f5   ; HL = la lista
	ld a,(hl)			;95f6   ; la primera nota
lista_toca:		; toca una nota de la lista y guarda donde sigue (+0x17/+0x18) y la espera (+0x19)
	set 1,(ix+01fh)		;95f7   ; el modo de nota (normal, ligada, lista)
	call L_9473		;95fb
	res 1,(ix+01fh)		;95fe   ; el modo de nota (normal, ligada, lista)
	res 7,(ix+01fh)		;9602   ; el modo de nota (normal, ligada, lista)
	ld a,(ix+013h)		;9606   ; la espera de la nota de la lista
	ld (ix+019h),a		;9609   ; la espera de la lista
	inc hl			;960c
	ld (ix+017h),l		;960d   ; donde sigue la lista
	ld (ix+018h),h		;9610   ; donde sigue la lista (alto)
	set 0,(ix+00eh)		;9613   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9617
tabla_listas:		; HL = 0xA4B1 (las seis ramas dan lo mismo)
	bit 2,(ix+01fh)		;9618   ; el modo de nota (normal, ligada, lista)
	jp nz,L_962D		;961c
	bit 3,(ix+01fh)		;961f   ; el modo de nota (normal, ligada, lista)
	jp nz,lista2		;9623
	bit 4,(ix+01fh)		;9626   ; el modo de nota (normal, ligada, lista)
	jp nz,lista3		;962a
L_962D:
	ld a,(ix+02ch)		;962d
	cp 000h		;9630
	jp z,L_963A		;9632
	cp 001h		;9635
	jp z,L_963E		;9637
L_963A:
	ld hl,0a4b1h		;963a   ; las listas de notas
	ret			;963d
L_963E:
	ld hl,0a4b1h		;963e   ; las listas de notas
	ret			;9641
lista2:		; HL = 0xA4B1
	ld a,(ix+02ch)		;9642
	cp 000h		;9645
	jp z,L_964F		;9647
	cp 001h		;964a
	jp z,L_9653		;964c
L_964F:
	ld hl,0a4b1h		;964f   ; las listas de notas
	ret			;9652
L_9653:
	ld hl,0a4b1h		;9653   ; las listas de notas
	ret			;9656
lista3:		; HL = 0xA4B1
	ld a,(ix+02ch)		;9657
	cp 000h		;965a
	jp z,L_9664		;965c
	cp 001h		;965f
	jp z,L_9668		;9661
L_9664:
	ld hl,0a4b1h		;9664   ; las listas de notas
	ret			;9667
L_9668:
	ld hl,0a4b1h		;9668   ; las listas de notas
	ret			;966b
L_966C:
	bit 6,(ix+00fh)		;966c   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	jr z,L_968C		;9670
	push hl			;9672
	ld l,(ix+022h)		;9673   ; las frecuencias de los tambores (puntero)
	ld h,(ix+023h)		;9676   ; las frecuencias de los tambores (alto)
	ld e,016h		;9679
	ld b,003h		;967b
	call opll_b1		;967d
	ld e,026h		;9680
	ld b,003h		;9682
	call opll_b2		;9684
	res 6,(ix+00fh)		;9687   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	pop hl			;968b
L_968C:
	bit 5,(ix+00fh)		;968c   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	jr z,L_96E6		;9690
	ld a,(ix+015h)		;9692   ; el volumen del canal
	or a			;9695
	jr z,L_9699		;9696
	dec a			;9698
L_9699:
	ld (0befch),a		;9699   ; volumen de tambor (R#0x36)
	ld e,a			;969c
	ld a,036h		;969d
	call opll_a_e		;969f
	ld a,(ix+015h)		;96a2   ; el volumen del canal
	or a			;96a5
	jr z,L_96A9		;96a6
	dec a			;96a8
L_96A9:
	ld (0befdh),a		;96a9   ; volumen de tambor (R#0x37)
	inc a			;96ac   ; + 2...
	inc a			;96ad
	rlca			;96ae   ; ...a los 4 bits altos
	rlca			;96af
	rlca			;96b0
	rlca			;96b1
	and 0f0h		;96b2
	ld b,a			;96b4   ; el otro tambor...
	ld a,(0befdh)		;96b5   ; volumen de tambor (R#0x37)
	or b			;96b8   ; ...con este
	ld (0befdh),a		;96b9   ; volumen de tambor (R#0x37)
	ld e,a			;96bc   ; el valor
	ld a,037h		;96bd   ; R#0x37
	call opll_a_e		;96bf
	ld a,(ix+015h)		;96c2   ; el volumen del canal
	rlca			;96c5   ; a los 4 bits altos
	rlca			;96c6
	rlca			;96c7
	rlca			;96c8
	and 0f0h		;96c9
	ld (0befeh),a		;96cb   ; volumen de tambor (R#0x38)
	ld a,(ix+015h)		;96ce   ; el volumen del canal
	inc a			;96d1   ; + 3
	inc a			;96d2
	inc a			;96d3
	ld b,a			;96d4   ; el otro tambor
	ld a,(0befeh)		;96d5   ; volumen de tambor (R#0x38)
	or b			;96d8   ; con este
	ld (0befeh),a		;96d9   ; volumen de tambor (R#0x38)
	ld e,a			;96dc   ; el valor
	ld a,038h		;96dd   ; R#0x38
	call opll_a_e		;96df
	res 5,(ix+00fh)		;96e2   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
L_96E6:
	set 7,(ix+01fh)		;96e6   ; el modo de nota (normal, ligada, lista)
	call nota_normal		;96ea
	ld (0bef6h),a		;96ed   ; los tambores que se golpean
	ld a,(0bef8h)		;96f0   ; el bit 4 del golpe siguiente (0xED)
	or a			;96f3
	ld a,(0bef6h)		;96f4   ; los tambores que se golpean
	jr z,L_9702		;96f7
	or 010h		;96f9
	ld (0bef6h),a		;96fb   ; los tambores que se golpean
	xor a			;96fe
	ld (0bef8h),a		;96ff   ; el bit 4 del golpe siguiente (0xED)
L_9702:
	ld a,00eh		;9702
	ld e,020h		;9704
	call opll_a_e		;9706
	ld b,010h		;9709
L_970B:
	djnz L_970B		;970b
	ld a,(0bef6h)		;970d   ; los tambores que se golpean
	or 020h		;9710
	ld e,a			;9712
	ld a,00eh		;9713
	call opll_a_e		;9715
	res 7,(ix+01fh)		;9718   ; el modo de nota (normal, ligada, lista)
	ret			;971c
a_sonar:		; la frecuencia (0x97AB), el volumen (+0xC) y, en FM, la cuenta de la nota (+0x24 x la espera: +0x28/+0x29)
	call pon_frec		;971d
	res 4,(ix+00eh)		;9720   ; banderas: vibrato, ligado, lista, desafinado
	xor a			;9724
	ld (ix+01dh),a		;9725   ; el sentido del vibrato
	ld (ix+01eh),a		;9728   ; la cuenta del vibrato
	ld a,(ix+012h)		;972b   ; el volumen de la nota
	bit 7,(ix+00eh)		;972e   ; banderas: vibrato, ligado, lista, desafinado
	jr z,L_973B		;9732
	ld e,(ix+015h)		;9734   ; el volumen del canal
	sub e			;9737
	call m,cero		;9738
L_973B:
	ld (ix+00ch),a		;973b   ; el volumen que se escribe
	ld a,(0becch)		;973e   ; el canal que se toca
	cp 004h		;9741
	jp nc,cuenta_nota		;9743
	bit 2,(ix+00dh)		;9746   ; el modo PSG (tono/ruido) y la envolvente
	ret nz			;974a
cero:		; A = 0
	xor a			;974b
	ret			;974c
cuenta_nota:		; FM: cuantos cuadros suena la nota antes de soltarla (+0x24 x la espera)
	ld a,(ix+024h)		;974d   ; cuanto suena la nota antes de soltarla
	cp 000h		;9750
	jr z,sin_cuenta		;9752
	ld b,a			;9754
	ld a,(ix+004h)		;9755   ; la espera hasta la nota siguiente
	ld e,a			;9758
L_9759:
	add a,e			;9759
	jr nc,L_975F		;975a
	inc (ix+029h)		;975c   ; la cuenta de la nota
L_975F:
	djnz L_9759		;975f
	ld (ix+028h),a		;9761   ; la cuenta de la nota (bajo)
	cp 080h		;9764
	jr c,L_976B		;9766
	inc (ix+029h)		;9768   ; la cuenta de la nota
L_976B:
	xor a			;976b
	ld (ix+025h),a		;976c   ; la cuenta para soltarla
	set 3,(ix+00fh)		;976f   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9773
sin_cuenta:		; sin soltar
	res 3,(ix+00fh)		;9774   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9778
entre_notas:		; sin nota nueva: la lista (0x978F), el vibrato (0x97C6) y soltar la nota (0x9814)
	bit 0,(ix+00eh)		;9779   ; banderas: vibrato, ligado, lista, desafinado
	call nz,lista_sigue		;977d
	bit 2,(ix+00eh)		;9780   ; banderas: vibrato, ligado, lista, desafinado
	call nz,vibrato		;9784
	bit 3,(ix+00fh)		;9787   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	call nz,suelta		;978b
	ret			;978e
lista_sigue:		; la nota siguiente de la lista cuando acaba su espera; 0xFF fin de la lista
	dec (ix+019h)		;978f   ; la espera de la lista
	ret nz			;9792
	ld l,(ix+017h)		;9793   ; donde sigue la lista
	ld h,(ix+018h)		;9796   ; donde sigue la lista (alto)
	ld a,(hl)			;9799
	cp 0ffh		;979a
	jr z,lista_fin		;979c
	call lista_toca		;979e
	ret			;97a1
lista_fin:		; fin de la lista
	res 0,(ix+00eh)		;97a2   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00dh),000h		;97a6   ; el modo PSG (tono/ruido) y la envolvente
	ret			;97aa
pon_frec:		; +0xA/+0xB = la frecuencia (+0x10/+0x11) + el desplazamiento (+0x26) si lo hay
	ld e,(ix+010h)		;97ab   ; la frecuencia de la nota
	ld d,(ix+011h)		;97ae   ; la frecuencia de la nota (alto)
	bit 1,(ix+00eh)		;97b1   ; banderas: vibrato, ligado, lista, desafinado
	jr z,L_97BF		;97b5
	ld a,(ix+026h)		;97b7   ; el desafinado
	add a,e			;97ba
	ld e,a			;97bb
	jr nc,L_97BF		;97bc
	inc d			;97be
L_97BF:
	ld (ix+00ah),e		;97bf   ; la frecuencia que se escribe
	ld (ix+00bh),d		;97c2   ; la frecuencia que se escribe (alto)
	ret			;97c5
vibrato:		; cada +0x1B cuadros (tras +0x1A de retraso) la frecuencia sube o baja +0x1C, alternando
	inc (ix+01eh)		;97c6   ; la cuenta
	ld a,(ix+01eh)		;97c9   ; la cuenta del vibrato
	ld b,(ix+00eh)		;97cc   ; banderas: vibrato, ligado, lista, desafinado
	bit 4,b		;97cf
	jr nz,L_97E5		;97d1
	bit 3,b		;97d3
	jr z,L_97E5		;97d5
	cp (ix+01ah)		;97d7   ; el retraso del vibrato
	ret nz			;97da
	ld (ix+01eh),000h		;97db   ; la cuenta del vibrato
	set 4,(ix+00eh)		;97df   ; banderas: vibrato, ligado, lista, desafinado
	jr L_97E9		;97e3
L_97E5:
	cp (ix+01bh)		;97e5   ; cada cuantos cuadros el vibrato
	ret nz			;97e8
L_97E9:
	ld e,(ix+00ah)		;97e9   ; la frecuencia
	ld d,(ix+00bh)		;97ec   ; la frecuencia que se escribe (alto)
	ld b,(ix+01ch)		;97ef   ; cuanto vibra
	ld a,(ix+01dh)		;97f2   ; el sentido del vibrato
	cpl			;97f5   ; arriba o abajo
	ld (ix+01dh),a		;97f6   ; el sentido del vibrato
	and a			;97f9
	ld a,e			;97fa
	jr nz,L_9804		;97fb
	add a,b			;97fd
	ld e,a			;97fe
	jr nc,L_9809		;97ff
	inc d			;9801
	jr L_9809		;9802
L_9804:
	sub b			;9804
	ld e,a			;9805
	jr nc,L_9809		;9806
	dec d			;9808
L_9809:
	ld (ix+00ah),e		;9809   ; la frecuencia que se escribe
	ld (ix+00bh),d		;980c   ; la frecuencia que se escribe (alto)
	ld (ix+01eh),000h		;980f   ; la cuenta del vibrato
	ret			;9813
suelta:		; al llegar la cuenta (+0x29), la nota se suelta (+0xF bit 1)
	inc (ix+025h)		;9814   ; la cuenta para soltarla
	ld a,(ix+025h)		;9817   ; la cuenta para soltarla
	cp (ix+029h)		;981a   ; la cuenta de la nota
	ret nz			;981d
	set 1,(ix+00fh)		;981e   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	res 3,(ix+00fh)		;9822   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	xor a			;9826
	ld (ix+025h),a		;9827   ; la cuenta para soltarla
	ld (ix+028h),a		;982a   ; la cuenta de la nota (bajo)
	ld (ix+029h),a		;982d   ; la cuenta de la nota
	ret			;9830
avanza:		; el puntero (+2/+3) = HL + 1
	inc hl			;9831
	ld (ix+002h),l		;9832   ; el puntero de la partitura
	ld (ix+003h),h		;9835   ; el puntero de la partitura (alto)
	ret			;9838
fundido:		; cada 32 cuadros (0xBECA) un paso del fundido
	ld hl,0becah		;9839   ; la cuenta de cuadros del fundido
	inc (hl)			;983c   ; un cuadro mas
	ld a,(hl)			;983d
	cp 020h		;983e   ; 32?
	ret nz			;9840
	ld (hl),000h		;9841   ; otra vez a 0
	inc hl			;9843   ; los pasos del fundido
	inc (hl)			;9844   ; un paso mas
	ld a,(hl)			;9845
	cp 009h		;9846   ; 9: acabado
	ret nz			;9848
	ld hl,0beb8h		;9849   ; las banderas del fundido
	res 0,(hl)		;984c
	xor a			;984e   ; las cuentas a 0
	ld hl,0becah		;984f   ; la cuenta de cuadros del fundido
	ld (hl),a			;9852
	inc hl			;9853
	ld (hl),a			;9854
	ld a,(0bd00h)		;9855   ; el registro del canal 1 (PSG)
	ld e,a			;9858
	ld a,(0bd2ch)		;9859   ; el registro del canal 2 (PSG)
	cp e			;985c
	jr nz,L_9874		;985d
	ld ix,0bd2ch		;985f   ; el registro del canal 2 (PSG)
	call calla		;9863
	ld ix,0bd58h		;9866   ; el registro del canal 3 (PSG)
	call calla		;986a
	ld ix,0bd84h		;986d   ; el registro del canal 4 (FM)
	call calla		;9871
L_9874:
	ld de,0002ch		;9874   ; de registro en registro
	ld ix,0bd00h		;9877   ; el registro del canal 1 (PSG)
	call calla		;987b
	ld ix,0bdb0h		;987e   ; el registro del canal 5 (FM)
	call calla		;9882
	add ix,de		;9885   ; canal 7
	call calla		;9887
	add ix,de		;988a   ; canal 8
	call calla		;988c
	add ix,de		;988f   ; canal 9
	call calla		;9891
	add ix,de		;9894   ; canal 10
	call calla		;9896
	ret			;9899
vol_fundido2:		; E = el volumen - lo que va de fundido (0xBEC9), sin bajar de 0; los canales PSG 2-4 solo si el canal 1 toca lo mismo que el 2
	ld a,(0bd00h)		;989a   ; el sonido del canal 1
	ld b,a			;989d
	ld a,(0bd2ch)		;989e   ; el del canal 2
	cp b			;98a1
	jr z,L_98B0		;98a2
	ld a,(0becch)		;98a4   ; el canal que se toca
	cp 002h		;98a7
	ret z			;98a9
	cp 003h		;98aa
	ret z			;98ac
	cp 004h		;98ad
	ret z			;98af
L_98B0:
	bit 2,(ix+00dh)		;98b0   ; el modo PSG (tono/ruido) y la envolvente
	jr nz,vol_cero		;98b4
	ld a,(0bec9h)		;98b6   ; lo que va de fundido
	ld b,a			;98b9
	ld a,e			;98ba   ; menos
	sub b			;98bb
	ld e,000h		;98bc
	ret m			;98be
	ld e,a			;98bf
	ret			;98c0
vol_cero:		; E = 0
	ld e,000h		;98c1
	ret			;98c3

; ----------------------------------------------------------------------
; DATOS resto_98c4: 10 bytes de codigo sin referencia: xor a / ld (0xBEFF),a /
;   ld a,(0xBF00) / jp 0x918B (volver a arrancar el ultimo sonido)
;   0x98c4..0x98ce  (10 bytes)
DATA_resto_98c4:
	defb 0afh,032h,0ffh,0beh,03ah,000h,0bfh,0c3h,08bh,091h	; 98c4  .2..:.....

; ======================================================================
; CODIGO 0x98ce..0x9923  (85 bytes)
; ======================================================================


calla:		; fin del canal IX (0xFF o fundido): su registro a 0 y la nota suelta; en el PSG, el ruido y la envolvente (0xBECF) del canal 3 se apagan
	xor a			;98ce   ; el registro a 0
	ld (ix+000h),a		;98cf   ; el sonido que toca (0 = libre)
	ld (ix+001h),a		;98d2   ; su prioridad
	ld (ix+005h),a		;98d5   ; la cuenta de la repeticion (0xFB)
	ld (ix+006h),a		;98d8   ; la cuenta de la otra repeticion (0xFC)
	ld (ix+009h),a		;98db   ; la octava (PSG) o el bloque (FM)
	ld (ix+00ah),a		;98de   ; la frecuencia que se escribe
	ld (ix+00bh),a		;98e1   ; la frecuencia que se escribe (alto)
	ld (ix+00ch),a		;98e4   ; el volumen que se escribe
	ld (ix+00dh),a		;98e7   ; el modo PSG (tono/ruido) y la envolvente
	ld (ix+00eh),a		;98ea   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00fh),a		;98ed   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	set 2,(ix+00fh)		;98f0   ; la nota suelta
	ld a,(0becch)		;98f4   ; FM: ya
	cp 004h		;98f7
	ret nc			;98f9
	cp 003h		;98fa   ; el canal 3?
	ld hl,0becfh		;98fc   ; banderas del ruido y de la envolvente del PSG
	jr nz,calla_ruido		;98ff
	res 1,(hl)		;9901
	bit 3,(hl)		;9903
	ret z			;9905
	res 3,(hl)		;9906
	set 2,(hl)		;9908
	ret			;990a
calla_ruido:		; el ruido del canal fuera
	res 3,(hl)		;990b
	ret			;990d
codigo:		; un codigo de la partitura: 0xD0-0xDF por la tabla 0x9BCF, 0xE0-0xFE por la tabla 0x9923 (cada rutina empieza con pop hl)
	cp 0e0h		;990e   ; 0xD0-0xDF?
	jp c,codigo_d		;9910
	and 01fh		;9913   ; 0xE0-0xFE: el indice
	push hl			;9915
	ld hl,09923h		;9916   ; la tabla
	add a,a			;9919
	ld e,a			;991a
	ld d,000h		;991b
	add hl,de			;991d
	ld e,(hl)			;991e
	inc hl			;991f
	ld d,(hl)			;9920
	ex de,hl			;9921
	jp (hl)			;9922   ; a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_codigos: 31 rutinas de los codigos 0xE0-0xFE
;   0x9923..0x9961  (62 bytes)
DATA_tabla_codigos:
	defb 061h,099h,077h,099h,061h,099h,077h,099h,094h,099h,0beh,099h,0ech,099h,0fbh,099h	; 9923  a.w.a.w.........
	defb 015h,09ah,01ch,09ah,023h,09ah,038h,09ah,03eh,09ah,044h,09ah,04bh,09ah,056h,09ah	; 9933  ....#.8.>.D.K.V.
	defb 05ch,09ah,066h,09ah,081h,09ah,090h,09ah,096h,09ah,09ch,09ah,0a2h,09ah,0ach,09ah	; 9943  \.f.............
	defb 0aeh,09ah,0d1h,09ah,0dch,09ah,0e4h,09ah,0feh,09ah,013h,09bh,016h,09bh	; 9953  ..............

; ======================================================================
; CODIGO 0x9961..0x9bcf  (622 bytes)
; ======================================================================


cod_e0:		; 0xE0 y 0xE2: el modo del PSG (+0xD: tono, ruido o los dos, 2 bits) y la espera de la nota (+0x13) del byte siguiente; con modo 0 el byte no se gasta
	pop hl			;9961
modo_psg:		; el modo y la espera
	res 7,(ix+00eh)		;9962   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(hl)			;9966
	and 003h		;9967   ; el modo
	ld (ix+00dh),a		;9969   ; el modo PSG (tono/ruido) y la envolvente
	ld b,a			;996c
	inc hl			;996d
	ld a,(hl)			;996e   ; la espera
	ld (ix+013h),a		;996f   ; la espera de la nota de la lista
	ld a,b			;9972
	or a			;9973
	ret nz			;9974
	dec hl			;9975
	ret			;9976
cod_e1:		; 0xE1 y 0xE3: igual, y ademas el ruido en marcha (0xBECF: bit 0 en el canal 3, bit 2 en los demas)
	pop hl			;9977
L_9978:
	ld a,(0becch)		;9978   ; el canal que se toca
	cp 004h		;997b   ; el canal 3?
	ld a,(0becfh)		;997d   ; banderas del ruido y de la envolvente del PSG
	jr nz,ruido_otro		;9980
	set 0,a		;9982
	res 1,a		;9984
	ld (0becfh),a		;9986   ; banderas del ruido y de la envolvente del PSG
	jr modo_psg		;9989
ruido_otro:		; el ruido para los demas
	set 2,a		;998b
	res 3,a		;998d
	ld (0becfh),a		;998f   ; banderas del ruido y de la envolvente del PSG
	jr modo_psg		;9992
cod_e4:		; 0xE4: el periodo del ruido (5 bits): 0xBECD en el canal 3, 0xBECE en los demas
	pop hl			;9994
L_9995:
	inc hl			;9995   ; el dato
	ld a,(hl)			;9996
	and 01fh		;9997   ; 5 bits
	ld b,a			;9999
	ld a,(0becch)		;999a   ; el canal que se toca
	cp 003h		;999d   ; el canal 3?
	ld a,b			;999f
	jr nz,ruido_otro2		;99a0
	ld (0becdh),a		;99a2   ; el periodo del ruido del canal 3
	ld a,(0becfh)		;99a5   ; banderas del ruido y de la envolvente del PSG
	set 0,a		;99a8   ; ruido del canal 3 por escribir
	res 1,a		;99aa
	ld (0becfh),a		;99ac   ; banderas del ruido y de la envolvente del PSG
	ret			;99af
ruido_otro2:		; 0xBECE
	ld (0beceh),a		;99b0   ; el periodo del ruido de los otros
	ld a,(0becfh)		;99b3   ; banderas del ruido y de la envolvente del PSG
	set 2,a		;99b6   ; ruido de otro por escribir
	res 3,a		;99b8
	ld (0becfh),a		;99ba   ; banderas del ruido y de la envolvente del PSG
	ret			;99bd
cod_e5:		; 0xE5: la envolvente del PSG: forma (0xBED0, R#13), periodo alto (0xBED2, R#12) y bajo (0xBED1, R#11), marcados en 0xBECF para escribirse
	pop hl			;99be
	inc hl			;99bf   ; el dato
	res 3,(ix+00dh)		;99c0   ; el modo PSG (tono/ruido) y la envolvente
	ld a,(hl)			;99c4   ; la forma
	ld (0bed0h),a		;99c5   ; la forma de la envolvente (R#13)
	ld de,0becfh		;99c8   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;99cb
	set 5,a		;99cc   ; la forma por escribir
	ld (de),a			;99ce
	inc hl			;99cf
	ld a,(hl)			;99d0   ; periodo alto
	ld (0bed2h),a		;99d1   ; el periodo de la envolvente, alto (R#12)
	ld de,0becfh		;99d4   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;99d7
	set 6,a		;99d8   ; el alto por escribir
	ld (de),a			;99da
	inc hl			;99db
	ld a,(hl)			;99dc   ; periodo bajo
	ld (0bed1h),a		;99dd   ; el periodo de la envolvente, bajo (R#11)
	ld de,0becfh		;99e0   ; banderas del ruido y de la envolvente del PSG
	ld a,(de)			;99e3
	set 7,a		;99e4   ; el bajo por escribir
	ld (de),a			;99e6
	set 2,(ix+00dh)		;99e7   ; con envolvente
	ret			;99eb
cod_e6:		; 0xE6: sin envolvente
	pop hl			;99ec
	ld de,0becfh		;99ed   ; banderas del ruido y de la envolvente del PSG
	xor a			;99f0
	ld (de),a			;99f1
	ld a,(ix+00dh)		;99f2   ; el modo PSG (tono/ruido) y la envolvente
	and 0f3h		;99f5
	ld (ix+00dh),a		;99f7   ; el modo PSG (tono/ruido) y la envolvente
	ret			;99fa
cod_e7:		; 0xE7: las frecuencias de los tambores (tabla 0xA43D[n] a +0x22/+0x23, se escriben en el golpe siguiente)
	pop hl			;99fb
	inc hl			;99fc
	ld a,(hl)			;99fd
	ld de,0a43dh		;99fe   ; las frecuencias de los tambores
	add a,a			;9a01
	add a,e			;9a02
	ld e,a			;9a03
	jr nc,tambor_pon		;9a04
	inc d			;9a06
tambor_pon:		; +0x22/+0x23
	ld a,(de)			;9a07
	ld (ix+022h),a		;9a08   ; las frecuencias de los tambores (puntero)
	inc de			;9a0b
	ld a,(de)			;9a0c
	ld (ix+023h),a		;9a0d   ; las frecuencias de los tambores (alto)
	set 6,(ix+00fh)		;9a10   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9a14
cod_e8:		; 0xE8: cuanto suena la nota antes de soltarse (+0x24)
	pop hl			;9a15
L_9A16:
	inc hl			;9a16
	ld a,(hl)			;9a17
	ld (ix+024h),a		;9a18   ; cuanto suena la nota antes de soltarla
	ret			;9a1b
cod_e9:		; 0xE9: la unidad de tiempo (+0x14)
	pop hl			;9a1c
L_9A1D:
	inc hl			;9a1d
	ld a,(hl)			;9a1e
	ld (ix+014h),a		;9a1f   ; la unidad de tiempo
	ret			;9a22
cod_ea:		; 0xEA: el volumen (+0x15; en FM al reves, 4 bits) y marca escribirlo
	pop hl			;9a23
L_9A24:
	inc hl			;9a24
	ld a,(0becch)		;9a25   ; el canal que se toca
	cp 004h		;9a28
	ld a,(hl)			;9a2a
	jr c,pon_volumen		;9a2b
	cpl			;9a2d
	and 00fh		;9a2e
pon_volumen:		; +0x15
	ld (ix+015h),a		;9a30   ; el volumen del canal
	set 5,(ix+00fh)		;9a33   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9a37
cod_eb:		; 0xEB: +0xF bit 0 a 1
	pop hl			;9a38
	set 0,(ix+00fh)		;9a39   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9a3d
cod_ec:		; 0xEC: +0xF bit 0 a 0
	pop hl			;9a3e
	res 0,(ix+00fh)		;9a3f   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9a43
cod_ed:		; 0xED: 0xBEF8 = 1 (el golpe siguiente lleva el bit 4 del ritmo)
	pop hl			;9a44
	ld a,001h		;9a45
	ld (0bef8h),a		;9a47   ; el bit 4 del golpe siguiente (0xED)
	ret			;9a4a
cod_ee:		; 0xEE: desafinado: +0x26 se suma a la frecuencia
	pop hl			;9a4b
L_9A4C:
	inc hl			;9a4c
	ld a,(hl)			;9a4d
	ld (ix+026h),a		;9a4e   ; el desafinado
	set 1,(ix+00eh)		;9a51   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a55
cod_ef:		; 0xEF: sin desafinar
	pop hl			;9a56
	res 1,(ix+00eh)		;9a57   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a5b
cod_f0:		; 0xF0: sin vibrato
	pop hl			;9a5c
	ld a,(ix+00eh)		;9a5d   ; banderas: vibrato, ligado, lista, desafinado
	and 0e2h		;9a60
	ld (ix+00eh),a		;9a62   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a65
cod_f1:		; 0xF1: vibrato: cuanto (+0x1C, 4 bits bajos) y cada cuantos cuadros (+0x1B, altos)
	pop hl			;9a66
	inc hl			;9a67
	ld a,(ix+00eh)		;9a68   ; banderas: vibrato, ligado, lista, desafinado
	or 014h		;9a6b
	ld (ix+00eh),a		;9a6d   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(hl)			;9a70
	and 00fh		;9a71
	ld (ix+01ch),a		;9a73   ; cuanto vibra
	ld a,(hl)			;9a76
	and 0f0h		;9a77
	rrca			;9a79
	rrca			;9a7a
	rrca			;9a7b
	rrca			;9a7c
	ld (ix+01bh),a		;9a7d   ; cada cuantos cuadros el vibrato
	ret			;9a80
cod_f2:		; 0xF2: el retraso del vibrato (+0x1A)
	pop hl			;9a81
	inc hl			;9a82
	ld a,(hl)			;9a83
	ld (ix+01ah),a		;9a84   ; el retraso del vibrato
	ld a,(ix+00eh)		;9a87   ; banderas: vibrato, ligado, lista, desafinado
	or 00ch		;9a8a
	ld (ix+00eh),a		;9a8c   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a8f
cod_f3:		; 0xF3: sin retraso
	pop hl			;9a90
	res 3,(ix+00eh)		;9a91   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a95
cod_f4:		; 0xF4: nota ligada: solo frecuencia (+0xE bit 6)
	pop hl			;9a96
	set 6,(ix+00eh)		;9a97   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9a9b
cod_f5:		; 0xF5: nota ligada: solo volumen (+0xE bit 5)
	pop hl			;9a9c
	set 5,(ix+00eh)		;9a9d   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9aa1
cod_f6:		; 0xF6: notas normales
	pop hl			;9aa2
	ld a,(ix+00eh)		;9aa3   ; banderas: vibrato, ligado, lista, desafinado
	and 09fh		;9aa6
	ld (ix+00eh),a		;9aa8   ; banderas: vibrato, ligado, lista, desafinado
	ret			;9aab
cod_f7:		; 0xF7: nada
	pop hl			;9aac
	ret			;9aad
cod_f8:		; 0xF8: el instrumento FM: los 4 bits altos (+0x27) uno del OPLL; 0, uno propio de la tabla 0xA3ED (+0x20/+0x21)
	pop hl			;9aae
	inc hl			;9aaf
	ld a,(hl)			;9ab0
	and 0f0h		;9ab1
	ld (ix+027h),a		;9ab3   ; el instrumento del OPLL
	or a			;9ab6
	jr nz,instr_marca		;9ab7
	ld a,(hl)			;9ab9
instr_propio:		; el puntero del instrumento propio
	ld de,0a3edh		;9aba   ; los instrumentos propios
	add a,a			;9abd
	add a,e			;9abe
	ld e,a			;9abf
	jr nc,L_9AC3		;9ac0
	inc d			;9ac2
L_9AC3:
	ld a,(de)			;9ac3
	ld (ix+020h),a		;9ac4   ; el instrumento propio (puntero)
	inc de			;9ac7
	ld a,(de)			;9ac8
	ld (ix+021h),a		;9ac9   ; el instrumento propio (alto)
instr_marca:		; +0xF bit 7: escribir el instrumento
	set 7,(ix+00fh)		;9acc   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9ad0
cod_f9:		; 0xF9: llamada: salta y guarda la vuelta en +7/+8
	pop hl			;9ad1
L_9AD2:
	call salta_a		;9ad2
	ld (ix+007h),e		;9ad5   ; la vuelta de la llamada (0xF9)
	ld (ix+008h),d		;9ad8   ; la vuelta de la llamada (alto)
	ret			;9adb
cod_fa:		; 0xFA: vuelve de la llamada
	pop hl			;9adc
L_9ADD:
	ld l,(ix+007h)		;9add   ; la vuelta de la llamada (0xF9)
	ld h,(ix+008h)		;9ae0   ; la vuelta de la llamada (alto)
	ret			;9ae3
cod_fb:		; 0xFB: repite: n veces (con la cuenta +5) salta a la direccion; luego sigue
	pop hl			;9ae4
L_9AE5:
	inc hl			;9ae5
	ld a,(ix+005h)		;9ae6   ; la cuenta + 1
	inc a			;9ae9
	cp (hl)			;9aea   ; hechas?
	jr z,repe_fin		;9aeb
	ld (ix+005h),a		;9aed   ; la cuenta de la repeticion (0xFB)
salta_a:		; HL = la direccion del dato - 1
	inc hl			;9af0   ; la direccion
	ld e,(hl)			;9af1
	inc hl			;9af2
	ld d,(hl)			;9af3
	ex de,hl			;9af4   ; a HL
	dec hl			;9af5   ; - 1: el bucle suma 1
	ret			;9af6
repe_fin:		; las veces hechas: cuenta a 0 y sigue
	inc hl			;9af7
L_9AF8:
	inc hl			;9af8
	ld (ix+005h),000h		;9af9   ; la cuenta de la repeticion (0xFB)
	ret			;9afd
cod_fc:		; 0xFC: otra repeticion (cuenta +6), para anidar
	pop hl			;9afe
	inc hl			;9aff
	ld a,(ix+006h)		;9b00   ; la cuenta de la otra repeticion (0xFC)
	inc a			;9b03
	cp (hl)			;9b04
	jr z,repe2_fin		;9b05
	ld (ix+006h),a		;9b07   ; la cuenta de la otra repeticion (0xFC)
	jr salta_a		;9b0a
repe2_fin:		; hechas: cuenta a 0
	inc hl			;9b0c
	inc hl			;9b0d
	ld (ix+006h),000h		;9b0e   ; la cuenta de la otra repeticion (0xFC)
	ret			;9b12
cod_fd:		; 0xFD: salta
	pop hl			;9b13
	jr salta_a		;9b14
cod_fe:		; 0xFE: el modo de nota (+0x1F: normal, ligada, lista); 0x40 prepara el ritmo (0x9B51); 1 guarda +0xE/+0xF en +0x2A/+0x2B y los pone a 0; al salir de 1, los recupera
	pop hl			;9b16
L_9B17:
	inc hl			;9b17   ; el dato
	ld b,(ix+01fh)		;9b18   ; el modo de nota (normal, ligada, lista)
	ld a,(hl)			;9b1b   ; el modo nuevo
	cp 040h		;9b1c   ; 0x40?
	call z,L_9B51		;9b1e
	ld (ix+01fh),a		;9b21   ; el modo de nota (normal, ligada, lista)
	cp 001h		;9b24   ; 1?
	ld a,b			;9b26   ; el de antes
	jp z,modo_vuelve		;9b27
	cp 001h		;9b2a   ; el de antes era 1?
	ret nz			;9b2c
	ld a,(ix+00eh)		;9b2d   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+02ah),a		;9b30   ; las banderas guardadas (+0xE)
	ld a,(ix+00fh)		;9b33   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ld (ix+02bh),a		;9b36   ; las banderas guardadas (+0xF)
	xor a			;9b39   ; a 0
	ld (ix+00eh),a		;9b3a   ; banderas: vibrato, ligado, lista, desafinado
	ld (ix+00fh),a		;9b3d   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9b40
modo_vuelve:		; al salir del modo 1, +0xE y +0xF como estaban
	cp 001h		;9b41
	ret nz			;9b43
	ld a,(ix+02ah)		;9b44   ; las banderas guardadas (+0xE)
	ld (ix+00eh),a		;9b47   ; banderas: vibrato, ligado, lista, desafinado
	ld a,(ix+02bh)		;9b4a   ; las banderas guardadas (+0xF)
	ld (ix+00fh),a		;9b4d   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ret			;9b50
L_9B51:
	ld a,00eh		;9b51
	ld e,020h		;9b53
	call opll_a_e		;9b55
	ld b,010h		;9b58
L_9B5A:
	djnz L_9B5A		;9b5a
	ld a,016h		;9b5c
	ld e,020h		;9b5e
	call opll_a_e		;9b60
	ld b,010h		;9b63
L_9B65:
	djnz L_9B65		;9b65
	ld a,017h		;9b67
	ld e,050h		;9b69
	call opll_a_e		;9b6b
	ld b,010h		;9b6e
L_9B70:
	djnz L_9B70		;9b70
	ld a,018h		;9b72
	ld e,0c0h		;9b74
	call opll_a_e		;9b76
	ld b,010h		;9b79
L_9B7B:
	djnz L_9B7B		;9b7b
	ld a,026h		;9b7d
	ld e,005h		;9b7f
	call opll_a_e		;9b81
	ld b,010h		;9b84
L_9B86:
	djnz L_9B86		;9b86
	ld a,027h		;9b88
	ld e,005h		;9b8a
	call opll_a_e		;9b8c
	ld b,010h		;9b8f
L_9B91:
	djnz L_9B91		;9b91
	ld a,028h		;9b93
	ld e,001h		;9b95
	call opll_a_e		;9b97
	ld b,010h		;9b9a
L_9B9C:
	djnz L_9B9C		;9b9c
	ld a,036h		;9b9e
	ld e,000h		;9ba0
	call opll_a_e		;9ba2
	ld b,010h		;9ba5
L_9BA7:
	djnz L_9BA7		;9ba7
	ld a,037h		;9ba9
	ld e,000h		;9bab
	call opll_a_e		;9bad
	ld b,010h		;9bb0
L_9BB2:
	djnz L_9BB2		;9bb2
	ld a,038h		;9bb4
	ld e,000h		;9bb6
	call opll_a_e		;9bb8
	ld b,010h		;9bbb
L_9BBD:
	djnz L_9BBD		;9bbd
codigo_d:		; 0xD0-0xDF: tabla 0x9BCF
	and 00fh		;9bbf   ; el indice
	push hl			;9bc1
	ld hl,09bcfh		;9bc2   ; la tabla
	add a,a			;9bc5   ; x 2
	ld e,a			;9bc6
	ld d,000h		;9bc7
	add hl,de			;9bc9
	ld e,(hl)			;9bca
	inc hl			;9bcb
	ld d,(hl)			;9bcc
	ex de,hl			;9bcd   ; HL = la rutina
	jp (hl)			;9bce   ; a ella

; ----------------------------------------------------------------------
; DATOS tabla_codigos_d: 16 rutinas de los codigos 0xD0-0xDF
;   0x9bcf..0x9bef  (32 bytes)
DATA_tabla_codigos_d:
	defb 0efh,09bh,0fbh,09bh,007h,09ch,013h,09ch,01fh,09ch,02bh,09ch,037h,09ch,043h,09ch	; 9bcf  ..........+.7.C.
	defb 056h,09ch,05dh,09ch,064h,09ch,06bh,09ch,072h,09ch,079h,09ch,080h,09ch,087h,09ch	; 9bdf  V.].d.k.r.y.....

; ======================================================================
; CODIGO 0x9bef..0x9d58  (361 bytes)
; ======================================================================


cod_d0:		; 0xD0-0xD7: la octava; en FM el bloque (+9 = 0x0F, 0x0D ... 0x01: bloque 7 a 0 con el bit 0); en el PSG, los 4 bits bajos del codigo
	pop hl			;9bef
	ld a,(0becch)		;9bf0   ; el canal que se toca
	cp 004h		;9bf3
	jr c,octava_psg		;9bf5
	ld a,00fh		;9bf7
	jr pon_octava		;9bf9
cod_d1:		; 0xD1: bloque 6
	pop hl			;9bfb
	ld a,(0becch)		;9bfc   ; el canal que se toca
	cp 004h		;9bff
	jr c,octava_psg		;9c01
	ld a,00dh		;9c03
	jr pon_octava		;9c05
cod_d2:		; 0xD2: bloque 5
	pop hl			;9c07
	ld a,(0becch)		;9c08   ; el canal que se toca
	cp 004h		;9c0b
	jr c,octava_psg		;9c0d
	ld a,00bh		;9c0f
	jr pon_octava		;9c11
cod_d3:		; 0xD3: bloque 4
	pop hl			;9c13
L_9C14:
	ld a,(0becch)		;9c14   ; el canal que se toca
	cp 004h		;9c17
	jr c,octava_psg		;9c19
	ld a,009h		;9c1b
	jr pon_octava		;9c1d
cod_d4:		; 0xD4: bloque 3
	pop hl			;9c1f
L_9C20:
	ld a,(0becch)		;9c20   ; el canal que se toca
	cp 004h		;9c23
	jr c,octava_psg		;9c25
	ld a,007h		;9c27
	jr pon_octava		;9c29
cod_d5:		; 0xD5: bloque 2
	pop hl			;9c2b
L_9C2C:
	ld a,(0becch)		;9c2c   ; el canal que se toca
	cp 004h		;9c2f
	jr c,octava_psg		;9c31
	ld a,005h		;9c33
	jr pon_octava		;9c35
cod_d6:		; 0xD6: bloque 1
	pop hl			;9c37
L_9C38:
	ld a,(0becch)		;9c38   ; el canal que se toca
	cp 004h		;9c3b
	jr c,octava_psg		;9c3d
	ld a,003h		;9c3f
	jr pon_octava		;9c41
cod_d7:		; 0xD7: bloque 0
	pop hl			;9c43
	ld a,(0becch)		;9c44   ; el canal que se toca
	cp 004h		;9c47
	jr c,octava_psg		;9c49
	ld a,001h		;9c4b
	jr pon_octava		;9c4d
octava_psg:		; PSG: la octava del codigo
	ld a,(hl)			;9c4f
	and 00fh		;9c50
pon_octava:		; +9
	ld (ix+009h),a		;9c52   ; la octava (PSG) o el bloque (FM)
	ret			;9c55
cod_d8:		; 0xD8-0xDF: un byte a 0xBEEE-0xBEF5 (uno por codigo)
	pop hl			;9c56
	inc hl			;9c57
	ld a,(hl)			;9c58
	ld (0beeeh),a		;9c59   ; el dato del codigo 0xD8
	ret			;9c5c
cod_d9:		; 0xD9: 0xBEEF
	pop hl			;9c5d
	inc hl			;9c5e
	ld a,(hl)			;9c5f
	ld (0beefh),a		;9c60   ; el dato del codigo 0xD9
	ret			;9c63
cod_da:		; 0xDA: 0xBEF0
	pop hl			;9c64
	inc hl			;9c65
	ld a,(hl)			;9c66
	ld (0bef0h),a		;9c67   ; el dato del codigo 0xDA
	ret			;9c6a
cod_db:		; 0xDB: 0xBEF1
	pop hl			;9c6b
	inc hl			;9c6c
	ld a,(hl)			;9c6d
	ld (0bef1h),a		;9c6e   ; el dato del codigo 0xDB
	ret			;9c71
cod_dc:		; 0xDC: 0xBEF2
	pop hl			;9c72
	inc hl			;9c73
	ld a,(hl)			;9c74
	ld (0bef2h),a		;9c75   ; el dato del codigo 0xDC
	ret			;9c78
cod_dd:		; 0xDD: 0xBEF3
	pop hl			;9c79
	inc hl			;9c7a
	ld a,(hl)			;9c7b
	ld (0bef3h),a		;9c7c   ; el dato del codigo 0xDD
	ret			;9c7f
cod_de:		; 0xDE: 0xBEF4
	pop hl			;9c80
	inc hl			;9c81
	ld a,(hl)			;9c82
	ld (0bef4h),a		;9c83   ; el dato del codigo 0xDE
	ret			;9c86
cod_df:		; 0xDF: 0xBEF5
	pop hl			;9c87
	inc hl			;9c88
	ld a,(hl)			;9c89
	ld (0bef5h),a		;9c8a   ; el dato del codigo 0xDF
	ret			;9c8d
psg:		; cada cuadro, el PSG (0x9C94) y el FM (0x9D64)
	call psg_escribe		;9c8e
	jp fm		;9c91
psg_escribe:		; tonos y volumenes, ruido, envolvente y mezclador
	call psg_canales		;9c94
	call psg_ruido		;9c97
	call psg_envolvente		;9c9a
	jp psg_mezcla		;9c9d
psg_canales:		; los 3 canales PSG: periodo (R#0-5) y volumen (R#8-10), de +0xA, +0xB y +0xC de cada registro
	ld b,000h		;9ca0   ; R#0 en adelante
	ld c,008h		;9ca2   ; R#8 en adelante
	ld hl,0bd0ah		;9ca4   ; canal 1: la frecuencia que se escribe
	call psg_canal		;9ca7
	ld hl,0bd36h		;9caa   ; canal 2: la frecuencia que se escribe
	call psg_canal		;9cad
	ld hl,0bd62h		;9cb0   ; canal 3: la frecuencia que se escribe
psg_canal:		; periodo bajo, alto y volumen (no si la envolvente ya esta escrita)
	ld e,(hl)			;9cb3   ; el periodo bajo
	ld a,b			;9cb4   ; R#0, 2 o 4
	call 08029h		;9cb5   ; -> carg1 escribe_psg
	inc hl			;9cb8   ; el periodo alto
	inc b			;9cb9
	ld e,(hl)			;9cba   ; el periodo alto
	ld a,b			;9cbb   ; R#1, 3 o 5
	call 08029h		;9cbc   ; -> carg1 escribe_psg
	inc hl			;9cbf   ; el volumen
	ld e,(hl)			;9cc0
	ld a,c			;9cc1   ; R#8, 9 o 10
	inc b			;9cc2
	inc c			;9cc3
	inc hl			;9cc4   ; el modo
	bit 3,(hl)		;9cc5   ; envolvente ya escrita?
	ret nz			;9cc7
	call 08029h		;9cc8   ; -> carg1 escribe_psg
	bit 2,(hl)		;9ccb   ; con envolvente...
	ret z			;9ccd
	set 3,(hl)		;9cce   ; ...marcada como escrita
	ret			;9cd0
psg_ruido:		; el periodo del ruido (R#6) del canal 3 (0xBECD) o de otro (0xBECE), segun 0xBECF
	ld hl,0becfh		;9cd1   ; banderas del ruido y de la envolvente del PSG
	bit 0,(hl)		;9cd4   ; el del canal 3?
	jr z,psg_ruido2		;9cd6
	res 0,(hl)		;9cd8   ; atendido
	set 1,(hl)		;9cda
	ld a,(0becdh)		;9cdc   ; el periodo del ruido del canal 3
	ld e,a			;9cdf
	ld a,006h		;9ce0   ; R#6
	jp 08029h		;9ce2   ; -> carg1 escribe_psg
psg_ruido2:		; el de los demas
	bit 1,(hl)		;9ce5   ; ya escrito el del 3?
	ret nz			;9ce7
	bit 2,(hl)		;9ce8   ; el de otro?
	ret z			;9cea
	res 2,(hl)		;9ceb   ; atendido
	set 3,(hl)		;9ced
	ld a,(0beceh)		;9cef   ; el periodo del ruido de los otros
	ld e,a			;9cf2
	ld a,006h		;9cf3   ; R#6
	jp 08029h		;9cf5   ; -> carg1 escribe_psg
psg_envolvente:		; la envolvente marcada en 0xBECF: R#11, R#12 y R#13
	ld hl,0becfh		;9cf8   ; banderas del ruido y de la envolvente del PSG
	bit 7,(hl)		;9cfb   ; envolvente nueva?
	ret z			;9cfd
	res 7,(hl)		;9cfe   ; atendida
	ld a,(0bed1h)		;9d00   ; el periodo de la envolvente, bajo (R#11)
	ld e,a			;9d03
	ld a,00bh		;9d04   ; R#11
	call 08029h		;9d06   ; -> carg1 escribe_psg
	bit 6,(hl)		;9d09   ; el alto?
	ret z			;9d0b
	res 6,(hl)		;9d0c
	ld a,(0bed2h)		;9d0e   ; el periodo de la envolvente, alto (R#12)
	ld e,a			;9d11
	ld a,00ch		;9d12   ; R#12
	call 08029h		;9d14   ; -> carg1 escribe_psg
	bit 5,(hl)		;9d17   ; la forma?
	ret z			;9d19
	res 5,(hl)		;9d1a
	ld a,(0bed0h)		;9d1c   ; la forma de la envolvente (R#13)
	ld e,a			;9d1f
	ld a,00dh		;9d20   ; R#13
	jp 08029h		;9d22   ; -> carg1 escribe_psg
psg_mezcla:		; R#7: tono y ruido de cada canal segun su modo (+0xD), de las tablas 0x9D58/0x9D5C/0x9D60
	ld hl,0bd0dh		;9d25   ; canal 1: el modo PSG (tono/ruido) y la envolvente
	ld a,(hl)			;9d28   ; su modo
	ld hl,09d58h		;9d29   ; sus bits de R#7
	call tabla_a		;9d2c
	ld b,(hl)			;9d2f   ; B
	ld hl,0bd39h		;9d30   ; canal 2: el modo PSG (tono/ruido) y la envolvente
	ld a,(hl)			;9d33   ; su modo
	ld hl,09d5ch		;9d34   ; sus bits
	call tabla_a		;9d37
	ld c,(hl)			;9d3a   ; C
	ld hl,0bd65h		;9d3b   ; canal 3: el modo PSG (tono/ruido) y la envolvente
	ld a,(hl)			;9d3e   ; su modo
	ld hl,09d60h		;9d3f   ; sus bits
	call tabla_a		;9d42
	ld a,(hl)			;9d45   ; los tres juntos
	or b			;9d46
	or c			;9d47
L_9D48:
	ld e,a			;9d48
	ld (0becbh),a		;9d49   ; el mezclador del PSG (R#7)
	ld a,007h		;9d4c
	jp 08029h		;9d4e   ; -> carg1 escribe_psg
tabla_a:		; HL = HL + (A and 3)
	and 003h		;9d51
	ld e,a			;9d53
	ld d,000h		;9d54
	add hl,de			;9d56
	ret			;9d57

; ----------------------------------------------------------------------
; DATOS bits_r7: los bits de R#7 por modo (nada, tono, ruido, los dos) de cada
;   canal PSG
;   0x9d58..0x9d64  (12 bytes)
DATA_bits_r7:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 9d58  ............

; ======================================================================
; CODIGO 0x9d64..0xa2ca  (1382 bytes)
; ======================================================================


fm:		; cada cuadro, el FM: calcula los registros que han cambiado (0x9D6A) y los escribe (0xA031)
	call fm_calcula		;9d64
	jp fm_escribe		;9d67
fm_calcula:		; copia de los registros del OPLL de los 6 canales FM (4-9): F-number bajo (R#0x10-0x15, 0xBED6-0xBEDB), bloque y nota (R#0x20-0x25, 0xBEDC-0xBEE1) e instrumento/volumen (R#0x30-0x35, 0xBEE2-0xBEE7); en 0xBED3-0xBED5 un bit por registro cambiado
	ld ix,0bed3h		;9d6a   ; los bits de cambiados
	ld bc,0bee8h		;9d6e   ; el valor que se calcula
	ld de,0bed6h		;9d71   ; copia de R#0x10-0x15 (frecuencias)
	ld hl,0bd8eh		;9d74   ; F-number del canal 4
	ld a,(de)			;9d77   ; la copia
	res 0,(ix+000h)		;9d78   ; sin cambio...
	cp (hl)			;9d7c   ; cambiado?
	jr z,fm_f5		;9d7d
	set 0,(ix+000h)		;9d7f   ; ...cambiado
	ld a,(hl)			;9d83   ; la nueva
	ld (de),a			;9d84   ; a la copia
fm_f5:		; canal 5
	ld hl,0bdbah		;9d85   ; canal 5: la frecuencia que se escribe
	inc de			;9d88
	ld a,(de)			;9d89
	res 1,(ix+000h)		;9d8a
	cp (hl)			;9d8e
	jr z,fm_f6		;9d8f
	set 1,(ix+000h)		;9d91
	ld a,(hl)			;9d95
	ld (de),a			;9d96
fm_f6:		; canal 6
	ld hl,0bde6h		;9d97   ; canal 6: la frecuencia que se escribe
	inc de			;9d9a
	ld a,(de)			;9d9b
	res 2,(ix+000h)		;9d9c
	cp (hl)			;9da0
	jr z,fm_f7		;9da1
	set 2,(ix+000h)		;9da3
	ld a,(hl)			;9da7
	ld (de),a			;9da8
fm_f7:		; canal 7
	ld hl,0be12h		;9da9   ; canal 7: la frecuencia que se escribe
	inc de			;9dac
	ld a,(de)			;9dad
	res 3,(ix+000h)		;9dae
	cp (hl)			;9db2
	jr z,fm_f8		;9db3
	set 3,(ix+000h)		;9db5
	ld a,(hl)			;9db9
	ld (de),a			;9dba
fm_f8:		; canal 8
	ld hl,0be3eh		;9dbb   ; canal 8: la frecuencia que se escribe
	inc de			;9dbe
	ld a,(de)			;9dbf
	res 4,(ix+000h)		;9dc0
	cp (hl)			;9dc4
	jr z,fm_f9		;9dc5
	set 4,(ix+000h)		;9dc7
	ld a,(hl)			;9dcb
	ld (de),a			;9dcc
fm_f9:		; canal 9
	ld hl,0be6ah		;9dcd   ; canal 9: la frecuencia que se escribe
	inc de			;9dd0
	ld a,(de)			;9dd1
	res 5,(ix+000h)		;9dd2
	cp (hl)			;9dd6
	jr z,fm_bloque4		;9dd7
	set 5,(ix+000h)		;9dd9
	ld a,(hl)			;9ddd
	ld (de),a			;9dde
fm_bloque4:		; canal 4: R#0x20 = la copia (bits altos) con el bloque y el bit 8 de la frecuencia (+9); con +9 bit 7 (canales 7-9) y bloque menor que 7, un bloque mas (+2); con +0xF bit 0, el sustain (bit 5)
	ld hl,0bd8dh		;9ddf   ; canal 4: la octava (PSG) o el bloque (FM)
	inc de			;9de2   ; la copia siguiente
	ld a,(hl)			;9de3   ; el bloque
	bit 7,a		;9de4   ; en silencio?
	jr z,fm_bloque4b		;9de6
	and 00fh		;9de8   ; el bloque 7 ya es el ultimo
	cp 00fh		;9dea
	jr z,fm_bloque4b		;9dec
	ld a,(de)			;9dee   ; la copia...
	and 0f0h		;9def   ; ...sin el bloque
	or (hl)			;9df1   ; con el nuevo
	inc a			;9df2   ; + 2: un bloque mas
	inc a			;9df3
	ld (bc),a			;9df4   ; el valor
	jr fm_sus4		;9df5
fm_bloque4b:		; sin sumar
	ld a,(de)			;9df7   ; la copia...
	and 0f0h		;9df8   ; ...sin el bloque
	or (hl)			;9dfa   ; con el nuevo
	ld (bc),a			;9dfb   ; el valor
fm_sus4:		; el sustain
	ld hl,0bd93h		;9dfc   ; canal 4: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9dff   ; sustain?
	jr z,fm_cambio4		;9e01
	ld a,(bc)			;9e03
	set 5,a		;9e04   ; bit 5
	ld (bc),a			;9e06
fm_cambio4:		; cambiado?
	ld a,(bc)			;9e07   ; el valor
	ex de,hl			;9e08
	res 6,(ix+000h)		;9e09   ; sin cambio...
	cp (hl)			;9e0d   ; igual que la copia?
	jr z,fm_bloque5		;9e0e
	set 6,(ix+000h)		;9e10   ; ...cambiado
	ld (hl),a			;9e14   ; a la copia
fm_bloque5:		; canal 5
	ex de,hl			;9e15
	ld hl,0bdb9h		;9e16   ; canal 5: la octava (PSG) o el bloque (FM)
	inc de			;9e19   ; la copia siguiente
	ld a,(hl)			;9e1a   ; el bloque
	bit 7,a		;9e1b   ; en silencio?
	jr z,fm_bloque5b		;9e1d
	and 00fh		;9e1f
	cp 00fh		;9e21
	jr z,fm_bloque5b		;9e23
	ld a,(de)			;9e25   ; la copia...
	and 0f0h		;9e26   ; ...sin el bloque
	or (hl)			;9e28   ; con el nuevo
	inc a			;9e29
	inc a			;9e2a
	ld (bc),a			;9e2b   ; el valor
	jr fm_sus5		;9e2c
fm_bloque5b:		; sin sumar
	ld a,(de)			;9e2e   ; la copia...
	and 0f0h		;9e2f   ; ...sin el bloque
	or (hl)			;9e31   ; con el nuevo
	ld (bc),a			;9e32   ; el valor
fm_sus5:		; el sustain
	ld hl,0bdbfh		;9e33   ; canal 5: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9e36   ; sustain?
	jr z,fm_cambio5		;9e38
	ld a,(bc)			;9e3a
	set 5,a		;9e3b
	ld (bc),a			;9e3d
fm_cambio5:		; cambiado?
	ld a,(bc)			;9e3e   ; el valor
	ex de,hl			;9e3f
	res 7,(ix+000h)		;9e40   ; sin cambio...
	cp (hl)			;9e44   ; igual que la copia?
	jr z,fm_bloque6		;9e45
	set 7,(ix+000h)		;9e47   ; ...cambiado
	ld (hl),a			;9e4b   ; a la copia
fm_bloque6:		; canal 6
	ex de,hl			;9e4c
	ld hl,0bde5h		;9e4d   ; canal 6: la octava (PSG) o el bloque (FM)
	inc de			;9e50   ; la copia siguiente
	ld a,(hl)			;9e51   ; el bloque
	bit 7,a		;9e52   ; en silencio?
	jr z,fm_bloque6b		;9e54
	and 00fh		;9e56
	cp 00fh		;9e58
	jr z,fm_bloque6b		;9e5a
	ld a,(de)			;9e5c   ; la copia...
	and 0f0h		;9e5d   ; ...sin el bloque
	or (hl)			;9e5f   ; con el nuevo
	inc a			;9e60
	inc a			;9e61
	ld (bc),a			;9e62   ; el valor
	jr fm_sus6		;9e63
fm_bloque6b:		; sin sumar
	ld a,(de)			;9e65   ; la copia...
	and 0f0h		;9e66   ; ...sin el bloque
	or (hl)			;9e68   ; con el nuevo
	ld (bc),a			;9e69   ; el valor
fm_sus6:		; el sustain
	ld hl,0bdebh		;9e6a   ; canal 6: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9e6d   ; sustain?
	jr z,fm_cambio6		;9e6f
	ld a,(bc)			;9e71
	set 5,a		;9e72
	ld (bc),a			;9e74
fm_cambio6:		; cambiado?
	ld a,(bc)			;9e75   ; el valor
	ex de,hl			;9e76
	res 0,(ix+001h)		;9e77   ; sin cambio...
	cp (hl)			;9e7b   ; igual que la copia?
	jr z,fm_bloque7		;9e7c
	set 0,(ix+001h)		;9e7e   ; ...cambiado
	ld (hl),a			;9e82   ; a la copia
fm_bloque7:		; canal 7
	ex de,hl			;9e83
	ld hl,0be11h		;9e84   ; canal 7: la octava (PSG) o el bloque (FM)
	inc de			;9e87   ; la copia siguiente
	ld a,(hl)			;9e88   ; el bloque
	bit 7,a		;9e89   ; en silencio?
	jr z,fm_bloque7b		;9e8b
	and 00fh		;9e8d
	cp 00fh		;9e8f
	jr z,fm_bloque7b		;9e91
	ld a,(de)			;9e93   ; la copia...
	and 0f0h		;9e94   ; ...sin el bloque
	or (hl)			;9e96   ; con el nuevo
	inc a			;9e97
	inc a			;9e98
	ld (bc),a			;9e99   ; el valor
	jr fm_sus7		;9e9a
fm_bloque7b:		; sin sumar
	ld a,(de)			;9e9c   ; la copia...
	and 0f0h		;9e9d   ; ...sin el bloque
	or (hl)			;9e9f   ; con el nuevo
	ld (bc),a			;9ea0   ; el valor
fm_sus7:		; el sustain
	ld hl,0be17h		;9ea1   ; canal 7: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9ea4   ; sustain?
	jr z,fm_cambio7		;9ea6
	ld a,(bc)			;9ea8
	set 5,a		;9ea9
	ld (bc),a			;9eab
fm_cambio7:		; cambiado?
	ld a,(bc)			;9eac   ; el valor
	ex de,hl			;9ead
	res 1,(ix+001h)		;9eae   ; sin cambio...
	cp (hl)			;9eb2   ; igual que la copia?
	jr z,fm_bloque8		;9eb3
	set 1,(ix+001h)		;9eb5   ; ...cambiado
	ld (hl),a			;9eb9   ; a la copia
fm_bloque8:		; canal 8
	ex de,hl			;9eba
	ld hl,0be3dh		;9ebb   ; canal 8: la octava (PSG) o el bloque (FM)
	inc de			;9ebe   ; la copia siguiente
	ld a,(hl)			;9ebf   ; el bloque
	bit 7,a		;9ec0   ; en silencio?
	jr z,fm_bloque8b		;9ec2
	and 00fh		;9ec4
	cp 00fh		;9ec6
	jr z,fm_bloque8b		;9ec8
	ld a,(de)			;9eca   ; la copia...
	and 0f0h		;9ecb   ; ...sin el bloque
	or (hl)			;9ecd   ; con el nuevo
	inc a			;9ece
	inc a			;9ecf
	ld (bc),a			;9ed0   ; el valor
	jr fm_sus8		;9ed1
fm_bloque8b:		; sin sumar
	ld a,(de)			;9ed3   ; la copia...
	and 0f0h		;9ed4   ; ...sin el bloque
	or (hl)			;9ed6   ; con el nuevo
	ld (bc),a			;9ed7   ; el valor
fm_sus8:		; el sustain
	ld hl,0be43h		;9ed8   ; canal 8: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9edb   ; sustain?
	jr z,fm_cambio8		;9edd
	ld a,(bc)			;9edf
	set 5,a		;9ee0
	ld (bc),a			;9ee2
fm_cambio8:		; cambiado?
	ld a,(bc)			;9ee3   ; el valor
	ex de,hl			;9ee4
	res 2,(ix+001h)		;9ee5   ; sin cambio...
	cp (hl)			;9ee9   ; igual que la copia?
	jr z,fm_bloque9		;9eea
	set 2,(ix+001h)		;9eec   ; ...cambiado
	ld (hl),a			;9ef0   ; a la copia
fm_bloque9:		; canal 9
	ex de,hl			;9ef1
	ld hl,0be69h		;9ef2   ; canal 9: la octava (PSG) o el bloque (FM)
	inc de			;9ef5   ; la copia siguiente
	ld a,(hl)			;9ef6   ; el bloque
	bit 7,a		;9ef7   ; en silencio?
	jr z,fm_bloque9b		;9ef9
	and 00fh		;9efb
	cp 00fh		;9efd
	jr z,fm_bloque9b		;9eff
	ld a,(de)			;9f01   ; la copia...
	and 0f0h		;9f02   ; ...sin el bloque
	or (hl)			;9f04   ; con el nuevo
	inc a			;9f05
	inc a			;9f06
	ld (bc),a			;9f07   ; el valor
	jr fm_sus9		;9f08
fm_bloque9b:		; sin sumar
	ld a,(de)			;9f0a   ; la copia...
	and 0f0h		;9f0b   ; ...sin el bloque
	or (hl)			;9f0d   ; con el nuevo
	ld (bc),a			;9f0e   ; el valor
fm_sus9:		; el sustain
	ld hl,0be6fh		;9f0f   ; canal 9: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 0,(hl)		;9f12   ; sustain?
	jr z,fm_cambio9		;9f14
	ld a,(bc)			;9f16
	set 5,a		;9f17
	ld (bc),a			;9f19
fm_cambio9:		; cambiado?
	ld a,(bc)			;9f1a   ; el valor
	ex de,hl			;9f1b
	res 3,(ix+001h)		;9f1c   ; sin cambio...
	cp (hl)			;9f20   ; igual que la copia?
	jr z,fm_vol4		;9f21
	set 3,(ix+001h)		;9f23   ; ...cambiado
	ld (hl),a			;9f27   ; a la copia
fm_vol4:		; canal 4: el volumen (+0xC, 4 bits bajos) y, con +0xF bit 7, el instrumento (+0x27, 4 bits altos)
	ex de,hl			;9f28
	ld hl,0bd90h		;9f29   ; canal 4: el volumen que se escribe
	inc de			;9f2c   ; la copia siguiente
	ld a,(de)			;9f2d   ; la copia
	and 00fh		;9f2e   ; el volumen
	res 4,(ix+001h)		;9f30   ; sin cambio...
	cp (hl)			;9f34   ; igual?
	jr z,fm_ins4		;9f35
	set 4,(ix+001h)		;9f37   ; ...cambiado
	ld a,(de)			;9f3b   ; la copia...
	and 0f0h		;9f3c   ; ...sin el volumen
	or (hl)			;9f3e   ; con el nuevo
	ld (de),a			;9f3f   ; a la copia
fm_ins4:		; el instrumento
	ld hl,0bd93h		;9f40   ; canal 4: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9f43   ; instrumento nuevo?
	jr z,fm_vol5		;9f45
	res 7,(hl)		;9f47   ; ya atendido
	set 4,(ix+001h)		;9f49   ; cambiado
	ld hl,0bdabh		;9f4d   ; canal 4: el instrumento del OPLL
	ld a,(de)			;9f50   ; la copia...
	and 00fh		;9f51   ; ...sin el instrumento
	or (hl)			;9f53   ; con el nuevo
	ld (de),a			;9f54   ; a la copia
fm_vol5:		; canal 5
	ld hl,0bdbch		;9f55   ; canal 5: el volumen que se escribe
	inc de			;9f58   ; la copia siguiente
	ld a,(de)			;9f59   ; la copia
	and 00fh		;9f5a   ; el volumen
	res 5,(ix+001h)		;9f5c   ; sin cambio...
	cp (hl)			;9f60   ; igual?
	jr z,fm_ins5		;9f61
	set 5,(ix+001h)		;9f63   ; ...cambiado
	ld a,(de)			;9f67   ; la copia...
	and 0f0h		;9f68   ; ...sin el volumen
	or (hl)			;9f6a   ; con el nuevo
	ld (de),a			;9f6b   ; a la copia
fm_ins5:		; el instrumento
	ld hl,0bdbfh		;9f6c   ; canal 5: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9f6f   ; instrumento nuevo?
	jr z,fm_vol6		;9f71
	res 7,(hl)		;9f73   ; ya atendido
	set 5,(ix+001h)		;9f75   ; cambiado
	ld hl,0bdd7h		;9f79   ; canal 5: el instrumento del OPLL
	ld a,(de)			;9f7c   ; la copia...
	and 00fh		;9f7d   ; ...sin el instrumento
	or (hl)			;9f7f   ; con el nuevo
	ld (de),a			;9f80   ; a la copia
fm_vol6:		; canal 6
	ld hl,0bde8h		;9f81   ; canal 6: el volumen que se escribe
	inc de			;9f84   ; la copia siguiente
	ld a,(de)			;9f85   ; la copia
	and 00fh		;9f86   ; el volumen
	res 6,(ix+001h)		;9f88   ; sin cambio...
	cp (hl)			;9f8c   ; igual?
	jr z,fm_ins6		;9f8d
	set 6,(ix+001h)		;9f8f   ; ...cambiado
	ld a,(de)			;9f93   ; la copia...
	and 0f0h		;9f94   ; ...sin el volumen
	or (hl)			;9f96   ; con el nuevo
	ld (de),a			;9f97   ; a la copia
fm_ins6:		; el instrumento
	ld hl,0bdebh		;9f98   ; canal 6: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9f9b   ; instrumento nuevo?
	jr z,fm_vol7		;9f9d
	res 7,(hl)		;9f9f   ; ya atendido
	set 6,(ix+001h)		;9fa1   ; cambiado
	ld hl,0be03h		;9fa5   ; canal 6: el instrumento del OPLL
	ld a,(de)			;9fa8   ; la copia...
	and 00fh		;9fa9   ; ...sin el instrumento
	or (hl)			;9fab   ; con el nuevo
	ld (de),a			;9fac   ; a la copia
fm_vol7:		; canal 7
	ld hl,0be14h		;9fad   ; canal 7: el volumen que se escribe
	inc de			;9fb0   ; la copia siguiente
	ld a,(de)			;9fb1   ; la copia
	and 00fh		;9fb2   ; el volumen
	res 7,(ix+001h)		;9fb4   ; sin cambio...
	cp (hl)			;9fb8   ; igual?
	jr z,fm_ins7		;9fb9
	set 7,(ix+001h)		;9fbb   ; ...cambiado
	ld a,(de)			;9fbf   ; la copia...
	and 0f0h		;9fc0   ; ...sin el volumen
	or (hl)			;9fc2   ; con el nuevo
	ld (de),a			;9fc3   ; a la copia
fm_ins7:		; el instrumento
	ld hl,0be17h		;9fc4   ; canal 7: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9fc7   ; instrumento nuevo?
	jr z,fm_vol8		;9fc9
	res 7,(hl)		;9fcb   ; ya atendido
	set 7,(ix+001h)		;9fcd   ; cambiado
	ld hl,0be2fh		;9fd1   ; canal 7: el instrumento del OPLL
	ld a,(de)			;9fd4   ; la copia...
	and 00fh		;9fd5   ; ...sin el instrumento
	or (hl)			;9fd7   ; con el nuevo
	ld (de),a			;9fd8   ; a la copia
fm_vol8:		; canal 8
	ld hl,0be40h		;9fd9   ; canal 8: el volumen que se escribe
	inc de			;9fdc   ; la copia siguiente
	ld a,(de)			;9fdd   ; la copia
	and 00fh		;9fde   ; el volumen
	res 0,(ix+002h)		;9fe0   ; sin cambio...
	cp (hl)			;9fe4   ; igual?
	jr z,fm_ins8		;9fe5
	set 0,(ix+002h)		;9fe7   ; ...cambiado
	ld a,(de)			;9feb   ; la copia...
	and 0f0h		;9fec   ; ...sin el volumen
	or (hl)			;9fee   ; con el nuevo
	ld (de),a			;9fef   ; a la copia
fm_ins8:		; el instrumento
	ld hl,0be43h		;9ff0   ; canal 8: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;9ff3   ; instrumento nuevo?
	jr z,fm_vol9		;9ff5
	res 7,(hl)		;9ff7   ; ya atendido
	set 0,(ix+002h)		;9ff9   ; cambiado
	ld hl,0be5bh		;9ffd   ; canal 8: el instrumento del OPLL
	ld a,(de)			;a000   ; la copia...
	and 00fh		;a001   ; ...sin el instrumento
	or (hl)			;a003   ; con el nuevo
	ld (de),a			;a004   ; a la copia
fm_vol9:		; canal 9
	ld hl,0be6ch		;a005   ; canal 9: el volumen que se escribe
	inc de			;a008   ; la copia siguiente
	ld a,(de)			;a009   ; la copia
	and 00fh		;a00a   ; el volumen
	res 1,(ix+002h)		;a00c   ; sin cambio...
	cp (hl)			;a010   ; igual?
	jr z,fm_ins9		;a011
	set 1,(ix+002h)		;a013   ; ...cambiado
	ld a,(de)			;a017   ; la copia...
	and 0f0h		;a018   ; ...sin el volumen
	or (hl)			;a01a   ; con el nuevo
	ld (de),a			;a01b   ; a la copia
fm_ins9:		; el instrumento
	ld hl,0be6fh		;a01c   ; canal 9: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 7,(hl)		;a01f
	ret z			;a021
	res 7,(hl)		;a022
	set 1,(ix+002h)		;a024
	ld hl,0be87h		;a028   ; canal 9: el instrumento del OPLL
	ld a,(de)			;a02b
	and 00fh		;a02c
	or (hl)			;a02e
	ld (de),a			;a02f
	ret			;a030
fm_escribe:		; escribe en el OPLL los registros marcados: R#0x10-0x15; R#0x20-0x25 con la nota suelta (para volver a pulsarla); R#0x30-0x35 y, con el instrumento 0, los 8 bytes del instrumento propio (R#0-7, 0xA288); una espera (no en BATTLE) y la nota pulsada (bit 4) o suelta
	ld ix,0bed3h		;a031   ; los registros FM cambiados (1)
L_A035:
	ld hl,0bed6h		;a035   ; copia de R#0x10-0x15 (frecuencias)
	ld e,010h		;a038   ; R#0x10
	bit 0,(ix+000h)		;a03a   ; F-number canal 4
	jr z,fm_esc5		;a03e   ; sin cambio
	call opll_hl2		;a040   ; se escribe
fm_esc5:		; canal 5
	inc hl			;a043
	inc e			;a044
	bit 1,(ix+000h)		;a045
	jr z,fm_esc6		;a049
	call opll_hl2		;a04b
fm_esc6:		; canal 6
	inc hl			;a04e
	inc e			;a04f
	bit 2,(ix+000h)		;a050
	jr z,fm_esc7		;a054
	call opll_hl2		;a056
fm_esc7:		; canal 7
	inc hl			;a059
	inc e			;a05a
	bit 3,(ix+000h)		;a05b
	jr z,fm_esc8		;a05f
	call opll_hl2		;a061
fm_esc8:		; canal 8
	inc hl			;a064
	inc e			;a065
	bit 4,(ix+000h)		;a066
	jr z,fm_esc9		;a06a
	call opll_hl2		;a06c
fm_esc9:		; canal 9
	inc hl			;a06f
	inc e			;a070
	bit 5,(ix+000h)		;a071
	jr z,L_A07A		;a075
	call opll_hl2		;a077
L_A07A:
	ld e,020h		;a07a
	ld hl,0bd93h		;a07c   ; canal 4: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a07f
	jr z,L_A089		;a081
	ld hl,0bedch		;a083   ; copia de R#0x20 (canal 4: bloque y nota)
	call opll_suelta		;a086
L_A089:
	inc e			;a089
	ld hl,0bdbfh		;a08a   ; canal 5: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a08d
	jr z,L_A097		;a08f
	ld hl,0beddh		;a091   ; copia de R#0x21
	call opll_suelta		;a094
L_A097:
	inc e			;a097
	ld hl,0bdebh		;a098   ; canal 6: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a09b
	jr z,L_A0A5		;a09d
	ld hl,0bedeh		;a09f   ; copia de R#0x22
	call opll_suelta		;a0a2
L_A0A5:
	inc e			;a0a5
	ld hl,0be17h		;a0a6   ; canal 7: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a0a9
	jr z,L_A0B3		;a0ab
	ld hl,0bedfh		;a0ad   ; copia de R#0x23
	call opll_suelta		;a0b0
L_A0B3:
	inc e			;a0b3
	ld hl,0be43h		;a0b4   ; canal 8: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a0b7
	jr z,L_A0C1		;a0b9
	ld hl,0bee0h		;a0bb   ; copia de R#0x24
	call opll_suelta		;a0be
L_A0C1:
	inc e			;a0c1
	ld hl,0be6fh		;a0c2   ; canal 9: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a0c5
	jr z,fm_ins_esc4		;a0c7
	ld hl,0bee1h		;a0c9   ; copia de R#0x25
	call opll_suelta		;a0cc
fm_ins_esc4:		; R#0x30; con instrumento 0, el propio (+0x20/+0x21) en R#0-7
	ld hl,0bee2h		;a0cf   ; copia de R#0x30 (canal 4: instrumento y volumen)
	ld e,030h		;a0d2   ; R#0x30
	bit 4,(ix+001h)		;a0d4   ; cambiado?
	jr z,fm_ins_esc5		;a0d8
	call opll_hl2		;a0da   ; se escribe
	ld a,(hl)			;a0dd   ; instrumento 0?
	and 0f0h		;a0de
	or a			;a0e0
	jr nz,fm_ins_esc5		;a0e1
	ld hl,0bda4h		;a0e3   ; canal 4: el instrumento propio (puntero)
	ld e,(hl)			;a0e6
	inc hl			;a0e7
	ld d,(hl)			;a0e8
	ex de,hl			;a0e9
	call opll_ins1		;a0ea   ; sus 8 bytes en R#0-7
fm_ins_esc5:		; R#0x31
	ld hl,0bee3h		;a0ed   ; copia de R#0x31
	ld e,031h		;a0f0
	bit 5,(ix+001h)		;a0f2
	jr z,fm_ins_esc6		;a0f6
	call opll_hl2		;a0f8
	ld a,(hl)			;a0fb
	and 0f0h		;a0fc
	or a			;a0fe
	jr nz,fm_ins_esc6		;a0ff
	ld hl,0bdd0h		;a101   ; canal 5: el instrumento propio (puntero)
	ld e,(hl)			;a104
	inc hl			;a105
	ld d,(hl)			;a106
	ex de,hl			;a107
	call opll_ins1		;a108
fm_ins_esc6:		; R#0x32
	ld hl,0bee4h		;a10b   ; copia de R#0x32
	ld e,032h		;a10e
	bit 6,(ix+001h)		;a110
	jr z,fm_ins_esc7		;a114
	call opll_hl2		;a116
	ld a,(hl)			;a119
	and 0f0h		;a11a
	or a			;a11c
	jr nz,fm_ins_esc7		;a11d
	ld hl,0bdfch		;a11f   ; canal 6: el instrumento propio (puntero)
	ld e,(hl)			;a122
	inc hl			;a123
	ld d,(hl)			;a124
	ex de,hl			;a125
	call opll_ins1		;a126
fm_ins_esc7:		; R#0x33
	ld hl,0bee5h		;a129   ; copia de R#0x33
	ld e,033h		;a12c
	bit 7,(ix+001h)		;a12e
	jr z,fm_ins_esc8		;a132
	call opll_hl2		;a134
	ld a,(hl)			;a137
	and 0f0h		;a138
	or a			;a13a
	jr nz,fm_ins_esc8		;a13b
	ld hl,0be28h		;a13d   ; canal 7: el instrumento propio (puntero)
	ld e,(hl)			;a140
	inc hl			;a141
	ld d,(hl)			;a142
	ex de,hl			;a143
	call opll_ins1		;a144
fm_ins_esc8:		; R#0x34
	ld hl,0bee6h		;a147   ; copia de R#0x34
	ld e,034h		;a14a
	bit 0,(ix+002h)		;a14c
	jr z,fm_ins_esc9		;a150
	call opll_hl2		;a152
	ld a,(hl)			;a155
	and 0f0h		;a156
	or a			;a158
	jr nz,fm_ins_esc9		;a159
	ld hl,0be54h		;a15b   ; canal 8: el instrumento propio (puntero)
	ld e,(hl)			;a15e
	inc hl			;a15f
	ld d,(hl)			;a160
	ex de,hl			;a161
	call opll_ins1		;a162
fm_ins_esc9:		; R#0x35
	ld hl,0bee7h		;a165   ; copia de R#0x35
	ld e,035h		;a168
	bit 1,(ix+002h)		;a16a
	jr z,fm_pulsa4		;a16e
	call opll_hl2		;a170
	ld a,(hl)			;a173
	and 0f0h		;a174
	or a			;a176
	jr nz,fm_pulsa4		;a177
	ld hl,0be80h		;a179   ; canal 9: el instrumento propio (puntero)
	ld e,(hl)			;a17c
	inc hl			;a17d
	ld d,(hl)			;a17e
	ex de,hl			;a17f
	call opll_ins1		;a180
fm_pulsa4:		; canal 4: nota nueva (+0xF bit 2): bit 4 a 1; suelta (bit 1): a 0; R#0x20
	ld hl,0bd93h		;a183   ; canal 4: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a186   ; nota nueva?
	jr z,fm_pulsa4b		;a188
	res 2,(hl)		;a18a   ; atendida
	ld hl,0bedch		;a18c   ; copia de R#0x20 (canal 4: bloque y nota)
	ld a,(hl)			;a18f
	or 010h		;a190   ; pulsada (bit 4)
	jr L_A1A0		;a192
fm_pulsa4b:		; soltar?
	bit 1,(hl)		;a194   ; soltar?
	jr z,fm_pulsa5		;a196
	res 1,(hl)		;a198   ; atendida
	ld hl,0bedch		;a19a   ; copia de R#0x20 (canal 4: bloque y nota)
	ld a,(hl)			;a19d
	and 0efh		;a19e
L_A1A0:
	ld e,a			;a1a0
	ld a,020h		;a1a1
	call opll_a_e		;a1a3
fm_pulsa5:		; canal 5
	ld hl,0bdbfh		;a1a6   ; canal 5: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a1a9   ; nota nueva?
	jr z,fm_pulsa5b		;a1ab
	res 2,(hl)		;a1ad   ; atendida
	ld hl,0beddh		;a1af   ; copia de R#0x21
	ld a,(hl)			;a1b2
	or 010h		;a1b3
	jr L_A1C3		;a1b5
fm_pulsa5b:		; soltar?
	bit 1,(hl)		;a1b7   ; soltar?
	jr z,fm_pulsa6		;a1b9
	res 1,(hl)		;a1bb   ; atendida
	ld hl,0beddh		;a1bd   ; copia de R#0x21
	ld a,(hl)			;a1c0
	and 0efh		;a1c1
L_A1C3:
	ld e,a			;a1c3
	ld a,021h		;a1c4
	call opll_a_e		;a1c6
fm_pulsa6:		; canal 6
	ld hl,0bdebh		;a1c9   ; canal 6: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a1cc   ; nota nueva?
	jr z,fm_pulsa6b		;a1ce
	res 2,(hl)		;a1d0   ; atendida
	ld hl,0bedeh		;a1d2   ; copia de R#0x22
	ld a,(hl)			;a1d5
	or 010h		;a1d6
	jr L_A1E6		;a1d8
fm_pulsa6b:		; soltar?
	bit 1,(hl)		;a1da   ; soltar?
	jr z,fm_pulsa7		;a1dc
	res 1,(hl)		;a1de   ; atendida
	ld hl,0bedeh		;a1e0   ; copia de R#0x22
	ld a,(hl)			;a1e3
	and 0efh		;a1e4
L_A1E6:
	ld e,a			;a1e6
	ld a,022h		;a1e7
	call opll_a_e		;a1e9
fm_pulsa7:		; canal 7
	ld hl,0be17h		;a1ec   ; canal 7: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a1ef   ; nota nueva?
	jr z,fm_pulsa7b		;a1f1
	res 2,(hl)		;a1f3   ; atendida
	ld hl,0bedfh		;a1f5   ; copia de R#0x23
	ld a,(hl)			;a1f8
	or 010h		;a1f9
	jr L_A209		;a1fb
fm_pulsa7b:		; soltar?
	bit 1,(hl)		;a1fd   ; soltar?
	jr z,fm_pulsa8		;a1ff
	res 1,(hl)		;a201   ; atendida
	ld hl,0bedfh		;a203   ; copia de R#0x23
	ld a,(hl)			;a206
	and 0efh		;a207
L_A209:
	ld e,a			;a209
	ld a,023h		;a20a
	call opll_a_e		;a20c
fm_pulsa8:		; canal 8
	ld hl,0be43h		;a20f   ; canal 8: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a212   ; nota nueva?
	jr z,fm_pulsa8b		;a214
	res 2,(hl)		;a216   ; atendida
	ld hl,0bee0h		;a218   ; copia de R#0x24
	ld a,(hl)			;a21b
	or 010h		;a21c
	jr L_A22C		;a21e
fm_pulsa8b:		; soltar?
	bit 1,(hl)		;a220   ; soltar?
	jr z,fm_pulsa9		;a222
	res 1,(hl)		;a224   ; atendida
	ld hl,0bee0h		;a226   ; copia de R#0x24
	ld a,(hl)			;a229
	and 0efh		;a22a
L_A22C:
	ld e,a			;a22c
	ld a,024h		;a22d
	call opll_a_e		;a22f
fm_pulsa9:		; canal 9
	ld hl,0be6fh		;a232   ; canal 9: banderas: nota nueva, suelta, instrumento, sustain, tambores
	bit 2,(hl)		;a235   ; nota nueva?
	jr z,fm_pulsa9b		;a237
	res 2,(hl)		;a239   ; atendida
	ld hl,0bee1h		;a23b   ; copia de R#0x25
	ld a,(hl)			;a23e
	or 010h		;a23f
	jr L_A24E		;a241
fm_pulsa9b:		; soltar?
	bit 1,(hl)		;a243
	ret z			;a245
	res 1,(hl)		;a246
	ld hl,0bee1h		;a248   ; copia de R#0x25
	ld a,(hl)			;a24b
	and 0efh		;a24c
L_A24E:
	ld e,a			;a24e
	ld a,025h		;a24f
	jp opll_a_e		;a251
opll_hl2:		; OPLL: el registro E = (HL), con 10 nop de espera (sin di)
	ld a,e			;a254
	out (07ch),a		;a255   ; el registro
	nop			;a257   ; espera del OPLL
	nop			;a258
	nop			;a259
	nop			;a25a
	nop			;a25b
	nop			;a25c
	nop			;a25d
	nop			;a25e
	nop			;a25f
	nop			;a260
	ld a,(hl)			;a261   ; el valor
	out (07dh),a		;a262   ; al OPLL
	ret			;a264
opll_suelta:		; OPLL: el registro E = (HL) con el bit 4 a 0 (la nota suelta)
	ld a,e			;a265
opll_suelta_a:		; lo mismo con el registro en A
	out (07ch),a		;a266   ; el registro
	nop			;a268   ; espera del OPLL
	nop			;a269
	nop			;a26a
	nop			;a26b
	nop			;a26c
	nop			;a26d
	nop			;a26e
	nop			;a26f
	nop			;a270
	nop			;a271
	ld a,(hl)			;a272   ; el valor...
	and 0efh		;a273   ; ...con la nota suelta
	out (07dh),a		;a275   ; al OPLL
	ret			;a277
opll_a_e:		; OPLL: el registro A = E
	out (07ch),a		;a278   ; el registro
	nop			;a27a   ; espera del OPLL
	nop			;a27b
	nop			;a27c
	nop			;a27d
	nop			;a27e
	nop			;a27f
	nop			;a280
	nop			;a281
	nop			;a282
	nop			;a283
	ld a,e			;a284   ; el valor
	out (07dh),a		;a285   ; al OPLL
	ret			;a287
opll_ins1:		; los 8 registros del instrumento propio (R#0-7) desde HL
	ld e,000h		;a288
	ld b,008h		;a28a
opll_b1:		; B registros seguidos desde E
	ld a,e			;a28c
	out (07ch),a		;a28d   ; el registro
	nop			;a28f   ; espera
	nop			;a290
	nop			;a291
	nop			;a292
	nop			;a293
	nop			;a294
	nop			;a295
	nop			;a296
	nop			;a297
	nop			;a298
	ld a,(hl)			;a299   ; el valor
	out (07dh),a		;a29a   ; al OPLL
	nop			;a29c   ; espera
	nop			;a29d
	nop			;a29e
	nop			;a29f
	nop			;a2a0
	nop			;a2a1
	nop			;a2a2
	nop			;a2a3
	nop			;a2a4
	nop			;a2a5
	inc hl			;a2a6   ; el siguiente
	inc e			;a2a7
	djnz opll_b1		;a2a8
	ret			;a2aa
opll_b2:		; B registros seguidos desde E (otra copia)
	ld a,e			;a2ab
opll_b2a:		; lo mismo, con el registro en A
	out (07ch),a		;a2ac   ; el registro
	nop			;a2ae   ; espera
	nop			;a2af
	nop			;a2b0
	nop			;a2b1
	nop			;a2b2
	nop			;a2b3
	nop			;a2b4
	nop			;a2b5
	nop			;a2b6
	nop			;a2b7
	ld a,(hl)			;a2b8   ; el valor
	out (07dh),a		;a2b9   ; al OPLL
	nop			;a2bb   ; espera
	nop			;a2bc
	nop			;a2bd
	nop			;a2be
	nop			;a2bf
	nop			;a2c0
	nop			;a2c1
	nop			;a2c2
	nop			;a2c3
	nop			;a2c4
	inc hl			;a2c5   ; el siguiente
	inc e			;a2c6
	djnz opll_b2		;a2c7
	ret			;a2c9

; ----------------------------------------------------------------------
; DATOS resto_a2ca: 5 bytes entre dos rutinas, sin referencia en el codigo
;   0xa2ca..0xa2cf  (5 bytes)
DATA_resto_a2ca:
	defb 021h,001h,0bfh,036h,001h	; a2ca

; ======================================================================
; CODIGO 0xa2cf..0xa3ed  (286 bytes)
; ======================================================================


motor_calla:		; el canal 4 sin carrera: instrumento propio 0 y volumen 15 (callado)
	ld a,000h		;a2cf
	call instr_propio		;a2d1
	ld a,00fh		;a2d4
	ld (ix+00ch),a		;a2d6   ; el volumen que se escribe
	ret			;a2d9
motor:		; EL RUIDO DEL MOTOR en el canal 4 cuando no toca musica: sin carrera (0xC042 = 0) callado; al cambiar de marcha (0xC11E) un golpe con el instrumento 1; la frecuencia sale de las revoluciones (0xC11A, 0xC031) y se pone cada 2 cuadros (cada cuadro de 0x400 revoluciones arriba)
	ld a,(0c042h)		;a2da   ; en carrera?
	or a			;a2dd
	jp z,motor_calla		;a2de
	ld a,(0c11eh)		;a2e1   ; la marcha
	ld hl,0bf07h		;a2e4   ; la marcha de antes
	cp (hl)			;a2e7
	call nz,motor_marcha		;a2e8   ; ha cambiado
	ld hl,(0c11ah)		;a2eb   ; las revoluciones
	ld a,h			;a2ee
	cp 004h		;a2ef   ; altas?
	jp nc,motor_alto		;a2f1
	ld hl,0bf06h		;a2f4   ; bajas: cada 2 cuadros
	inc (hl)			;a2f7
	ld a,(hl)			;a2f8
	and 002h		;a2f9
	jp z,motor_pon		;a2fb
	call motor_frec		;a2fe
	ret			;a301
motor_pon:		; el volumen y la nota
	call motor_vol		;a302
	call motor_nota		;a305
	ret			;a308
motor_alto:		; altas: cada cuadro
	ld hl,0bf06h		;a309   ; la cuenta de cuadros del motor
	inc (hl)			;a30c
	ld a,(hl)			;a30d
	and 001h		;a30e
	jp z,motor_pon2		;a310
	call motor_frec		;a313
	ret			;a316
motor_pon2:		; el volumen y la nota
	call motor_vol		;a317
	call motor_nota		;a31a
	ret			;a31d
motor_marcha:		; la marcha cambiada: 16 cuadros (0xBF01) con el instrumento 1; luego el 0 y la marcha nueva en 0xBF07
	ld a,(hl)			;a31e
	cp 0ffh		;a31f
	jp z,motor_marcha2		;a321
	ld (hl),0ffh		;a324
	ld a,001h		;a326
	call instr_propio		;a328
	ld a,010h		;a32b
	ld hl,0bf01h		;a32d   ; la cuenta del golpe de marcha
	ld (hl),a			;a330
	ret			;a331
motor_marcha2:		; la cuenta; a 0, el instrumento 0
	ld hl,0bf01h		;a332   ; la cuenta del golpe de marcha
	dec (hl)			;a335
	ret nz			;a336
	ld a,000h		;a337
	call instr_propio		;a339
	ld a,(0c11eh)		;a33c   ; la marcha
	ld hl,0bf07h		;a33f   ; la marcha de antes
	ld (hl),a			;a342
	ret			;a343
motor_frec:		; 0xBF0A = la frecuencia desde 0xC031 (por tramos: bajas / 32 x 1,5, medias / 32, altas / 32 con tope 0x1A0) y 0xBF0C = + 0x190
	ld hl,(0c031h)		;a344   ; las revoluciones (copia)
	ld a,h			;a347
	cp 004h		;a348
	jp nc,motor_medias		;a34a
	cp 003h		;a34d
	jp c,motor_bajas		;a34f
	ld a,l			;a352
	cp 021h		;a353
	jp nc,motor_medias		;a355
motor_bajas:		; / 32 x 1,5
	call div32		;a358   ; / 32
	push hl			;a35b   ; DE = la mitad...
	pop de			;a35c
	srl l		;a35d   ; / 2
	call div2		;a35f
	add hl,de			;a362   ; x 1,5
	jp motor_guarda		;a363
motor_medias:		; / 32
	ld a,h			;a366   ; 0x32C8 o mas: altas
	cp 032h		;a367
	jp nc,motor_altas		;a369
	ld a,l			;a36c
	cp 0c8h		;a36d
	jp nc,motor_altas		;a36f
	call div32		;a372   ; / 32
	jp motor_guarda		;a375
motor_altas:		; con tope
	call div32		;a378   ; / 32
	ld a,h			;a37b   ; menos de 0x100: tal cual
	cp 001h		;a37c
	jp c,motor_guarda		;a37e
	cp 002h		;a381   ; 0x200 o mas: tope
	jp nc,motor_tope		;a383
	ld a,l			;a386   ; 0x1A0 o mas: tope
	cp 0a0h		;a387
	jp c,motor_guarda		;a389
motor_tope:		; 0x1A0
	ld hl,001a0h		;a38c
motor_guarda:		; 0xBF0A y 0xBF0C
	ld (0bf0ah),hl		;a38f   ; el motor: frecuencia
	ld de,00190h		;a392
	add hl,de			;a395
	ld (0bf0ch),hl		;a396   ; el motor: frecuencia + 0x190
	ret			;a399
div32:		; HL = HL / 32
	srl l		;a39a   ; los 5 bits bajos fuera
	srl l		;a39c
	srl l		;a39e
	srl l		;a3a0
	srl l		;a3a2
	srl h		;a3a4   ; y los de H entran por arriba
	jp nc,L_A3AB		;a3a6
	set 3,l		;a3a9
L_A3AB:
	srl h		;a3ab
	jp nc,L_A3B2		;a3ad
	set 4,l		;a3b0
L_A3B2:
	srl h		;a3b2
	jp nc,L_A3B9		;a3b4
	set 5,l		;a3b7
L_A3B9:
	srl h		;a3b9
	jp nc,div2		;a3bb
	set 6,l		;a3be
div2:		; HL / 2 (la ultima vuelta)
	srl h		;a3c0
	jp nc,L_A3C7		;a3c2
	set 7,l		;a3c5
L_A3C7:
	ret			;a3c7
motor_vol:		; 0xBF08 = HL y el volumen 2 (0xBF10)
	ld (0bf08h),hl		;a3c8   ; el motor: valor
	ld a,002h		;a3cb
	ld (0bf10h),a		;a3cd   ; el motor: volumen
	ret			;a3d0
motor_nota:		; el canal 4: nota nueva, bloque y frecuencia de 0xBF0C, volumen 0xBF10
	set 2,(ix+00fh)		;a3d1   ; banderas: nota nueva, suelta, instrumento, sustain, tambores
	ld hl,(0bf0ch)		;a3d5   ; el motor: frecuencia + 0x190
	ld a,h			;a3d8
	sla a		;a3d9
	set 0,a		;a3db
	and 00fh		;a3dd
	ld (ix+009h),a		;a3df   ; la octava (PSG) o el bloque (FM)
	ld a,l			;a3e2
	ld (ix+00ah),a		;a3e3   ; la frecuencia que se escribe
	ld a,(0bf10h)		;a3e6   ; el motor: volumen
	ld (ix+00ch),a		;a3e9   ; el volumen que se escribe
	ret			;a3ec

; ----------------------------------------------------------------------
; DATOS instrumentos: punteros (0xA3ED) a los instrumentos propios del OPLL, 8
;   bytes cada uno
;   0xa3ed..0xa43d  (80 bytes)
DATA_instrumentos:
	defb 00dh,0a4h,015h,0a4h,01dh,0a4h,025h,0a4h,02dh,0a4h,035h,0a4h,035h,0a4h,035h,0a4h	; a3ed  ......%.-.5.5.5.
	defb 035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h,035h,0a4h	; a3fd  5.5.5.5.5.5.5.5.
	defb 011h,011h,011h,020h,0c0h,0b2h,001h,0f4h,011h,011h,011h,020h,0c0h,0b2h,001h,0f4h	; a40d  ... ....... ....
	defb 088h,088h,088h,088h,088h,088h,088h,088h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; a41d  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0d9h,062h,0e0h,062h,0edh,062h,062h,063h	; a42d  .........b.b.bbc

; ----------------------------------------------------------------------
; DATOS tambores: las frecuencias de los tambores (punteros a ternas de bytes,
;   R#0x16-0x18)
;   0xa43d..0xa4b1  (116 bytes)
DATA_tambores:
	defb 05dh,0a4h,063h,0a4h,069h,0a4h,06fh,0a4h,075h,0a4h,07bh,0a4h,081h,0a4h,087h,0a4h	; a43d  ].c.i.o.u.{.....
	defb 08dh,0a4h,093h,0a4h,099h,0a4h,09fh,0a4h,0a5h,0a4h,0abh,0a4h,0b1h,0a4h,0b1h,0a4h	; a44d  ................
	defb 020h,050h,0c0h,005h,005h,001h,0e0h,004h,0beh,003h,005h,001h,000h,050h,0c0h,005h	; a45d   P...........P..
	defb 005h,001h,020h,050h,020h,005h,005h,003h,020h,050h,0a0h,005h,005h,003h,020h,050h	; a46d  .. P ... P.... P
	defb 020h,005h,005h,003h,020h,050h,0c0h,005h,005h,002h,020h,050h,080h,005h,005h,002h	; a47d   ... P.... P....
	defb 020h,050h,040h,005h,005h,002h,020h,050h,000h,005h,005h,002h,020h,050h,0c0h,005h	; a48d   P@... P.... P..
	defb 005h,001h,020h,050h,080h,005h,005h,001h,020h,050h,040h,005h,005h,001h,020h,050h	; a49d  .. P.... P@... P
	defb 000h,005h,005h,001h	; a4ad

; ----------------------------------------------------------------------
; DATOS partituras: las listas de notas y las partituras de los canales
;   0xa4b1..0xac2c  (1915 bytes)
DATA_partituras:
	defb 0c5h,0a4h,0cch,0a4h,0d9h,0a4h,0eeh,0a4h,007h,0a5h,01fh,0a5h,038h,0a5h,051h,0a5h	; a4b1  ............8.Q.
	defb 06ch,0a5h,089h,0a5h,0e1h,001h,0e4h,000h,007h,005h,0ffh,0e3h,001h,0e4h,000h,08ah	; a4c1  l...............
	defb 000h,0e1h,004h,006h,005h,004h,003h,0ffh,0e1h,001h,0e4h,014h,007h,0e2h,001h,072h	; a4d1  ...............r
	defb 000h,0e1h,002h,0e4h,010h,003h,002h,0e1h,001h,0e4h,006h,002h,0ffh,0e2h,001h,0e5h	; a4e1  ................
	defb 00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h,006h,005h,004h,003h	; a4f1  ..B.............
	defb 002h,002h,001h,001h,000h,0ffh,0e2h,002h,0e5h,009h,000h,0d0h,0a2h,080h,0e1h,002h	; a501  ................
	defb 0e4h,007h,006h,0e1h,001h,0e4h,003h,005h,004h,003h,002h,001h,000h,0ffh,0e2h,001h	; a511  ................
	defb 0a1h,02ah,091h,04ah,081h,055h,071h,060h,061h,06ah,051h,075h,041h,080h,031h,08ah	; a521  .*.J.Uq`ajQuA.1.
	defb 021h,095h,011h,0a0h,001h,0b0h,0ffh,0e2h,001h,0b1h,05ah,091h,080h,081h,08ah,071h	; a531  !.........Z....q
	defb 095h,061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h,021h,0cah,011h,0d5h,001h,0e0h,0ffh	; a541  .a.Q.A.1.!......
	defb 0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h,061h,0eah,051h,0f5h	; a551  ..........q.a.Q.
	defb 042h,000h,032h,00ah,022h,015h,012h,020h,002h,030h,0ffh,0e2h,001h,0c1h,0e0h,0b2h	; a561  B.2.".. .0......
	defb 010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h,045h,052h,050h,042h,05ah,032h	; a571  ....%.0r:bERPBZ2
	defb 065h,022h,070h,012h,07ah,002h,085h,0ffh,0e2h,001h,0e5h,009h,001h,0a0h,094h,050h	; a581  e"p.z..........P
	defb 096h,000h,097h,000h,098h,000h,0ffh,0ffh,0feh,001h,0eah,00dh,0e9h,001h,0d1h,004h	; a591  ................
	defb 074h,044h,074h,0d0h,009h,0ffh,0ffh,0feh,002h,0eeh,001h,0e0h,002h,0e2h,001h,082h	; a5a1  tDt.............
	defb 010h,081h,07eh,081h,008h,080h,0c0h,070h,084h,070h,064h,070h,05eh,072h,010h,071h	; a5b1  ..~....p.pdp^r.q
	defb 07eh,071h,008h,070h,0c0h,060h,084h,060h,064h,060h,05eh,020h,011h,042h,010h,041h	; a5c1  ~q.p.`.`d`^ .B.A
	defb 07eh,031h,008h,030h,0c0h,020h,084h,020h,064h,020h,05eh,0ffh,0feh,002h,0e2h,001h	; a5d1  ~1.0. . d ^.....
	defb 0a2h,010h,0b1h,07eh,0c1h,008h,0b0h,0c0h,0a0h,084h,090h,064h,080h,05eh,0a1h,008h	; a5e1  ...~.......d.^..
	defb 0b0h,0bfh,0c0h,084h,0a0h,060h,080h,042h,070h,032h,060h,02fh,020h,011h,071h,008h	; a5f1  .....`.Bp2`/ .q.
	defb 070h,0bfh,060h,084h,060h,060h,050h,042h,040h,032h,030h,02fh,0ffh,0feh,002h,0f9h	; a601  p.`.``PB@20/....
	defb 01ah,0a6h,0ffh,0feh,002h,0f9h,037h,0a6h,0ffh,0e0h,001h,0e2h,003h,0a0h,0beh,0a0h	; a611  ......7.........
	defb 061h,0b0h,020h,0f4h,010h,015h,013h,0f6h,070h,020h,0f4h,010h,015h,013h,0f6h,050h	; a621  a. .....p .....P
	defb 020h,0f4h,010h,015h,013h,0fah,0e2h,003h,0c0h,0bah,0c0h,05dh,070h,080h,070h,040h	; a631   ..........]p.p@
	defb 0b0h,052h,0b0h,040h,040h,080h,0f4h,040h,052h,040h,0f6h,020h,080h,0f4h,040h,052h	; a641  .R.@@..@R@. ..@R
	defb 040h,0f6h,0e0h,001h,0fah,0feh,002h,0eeh,002h,0e2h,002h,082h,010h,081h,07eh,091h	; a651  @.............~.
	defb 008h,090h,0c0h,080h,084h,020h,011h,062h,010h,061h,07eh,061h,008h,060h,0c0h,020h	; a661  ..... .b.a~a.`.
	defb 011h,050h,084h,020h,011h,052h,010h,051h,07eh,051h,008h,040h,0c0h,040h,084h,020h	; a671  .P. .R.Q~Q.@.@.
	defb 011h,042h,010h,031h,07eh,031h,008h,020h,0c0h,020h,084h,0ffh,0feh,002h,0e0h,001h	; a681  .B.1~1. . ......
	defb 0e2h,002h,0b1h,008h,0b0h,0bfh,0c0h,084h,0c0h,060h,0b0h,042h,020h,011h,091h,008h	; a691  .........`.B ...
	defb 090h,0bfh,080h,084h,080h,060h,070h,042h,020h,011h,071h,008h,070h,0bfh,060h,084h	; a6a1  .....`pB .q.p.`.
	defb 060h,060h,060h,042h,020h,011h,051h,008h,050h,0bfh,040h,084h,040h,060h,030h,042h	; a6b1  ```B .Q.P.@.@`0B
	defb 0ffh,0feh,002h,0e2h,001h,077h,080h,0c6h,080h,0b7h,000h,078h,000h,0ffh,0feh,002h	; a6c1  .....w.....x....
	defb 0e1h,001h,0e4h,010h,008h,0e4h,00ah,009h,0e4h,00eh,008h,006h,0ffh,0feh,002h,0e3h	; a6d1  ................
	defb 001h,0e4h,01fh,090h,02fh,0e4h,01eh,090h,032h,0e4h,01dh,090h,02eh,0e4h,01ch,090h	; a6e1  ..../...2.......
	defb 02fh,0e4h,01bh,090h,02eh,0feh,002h,0e3h,001h,0e4h,019h,070h,029h,0e4h,018h,0a0h	; a6f1  /..........p)...
	defb 030h,0e4h,017h,090h,02dh,0e4h,018h,070h,02bh,0e4h,017h,080h,02dh,0e4h,016h,070h	; a701  0...-..p+...-..p
	defb 029h,0e4h,015h,0a0h,030h,0e4h,014h,090h,02dh,0e4h,013h,070h,02bh,0e4h,012h,080h	; a711  )...0...-..p+...
	defb 02dh,0e4h,011h,070h,029h,0e4h,010h,0a0h,030h,0e4h,00fh,090h,02dh,0e4h,00eh,070h	; a721  -..p)...0...-..p
	defb 02bh,0e4h,00dh,080h,02dh,0ffh,0feh,002h,0e2h,001h,093h,080h,0a0h,02fh,090h,031h	; a731  +...-......../.1
	defb 090h,02eh,090h,02fh,090h,02eh,090h,02fh,0feh,002h,0e2h,001h,080h,029h,080h,030h	; a741  .../.../.....).0
	defb 080h,02dh,080h,02bh,080h,02dh,080h,029h,080h,030h,080h,02dh,080h,02bh,080h,02dh	; a751  .-.+.-.).0.-.+.-
	defb 080h,029h,080h,030h,080h,02dh,080h,02bh,0ffh,0ffh,0ffh,0feh,002h,0e3h,001h,0e4h	; a761  .).0.-.+........
	defb 000h,0b0h,096h,0e4h,011h,0b0h,0c9h,0b1h,030h,0a0h,089h,000h,000h,0e4h,000h,090h	; a771  ........0.......
	defb 03bh,0e4h,011h,090h,04eh,090h,062h,080h,027h,000h,000h,0e4h,000h,080h,03bh,0e4h	; a781  ....N.b.'.......
	defb 011h,080h,04eh,080h,062h,070h,027h,000h,000h,0e4h,000h,070h,03bh,0e4h,011h,070h	; a791  ..N.bp'....p...p
	defb 04eh,070h,062h,060h,027h,000h,000h,0e4h,000h,050h,03bh,0e4h,011h,050h,04eh,050h	; a7a1  Npb`'....P...PNP
	defb 062h,040h,027h,000h,000h,0e4h,000h,040h,03bh,0e4h,011h,040h,04eh,040h,062h,020h	; a7b1  b@'....@...@N@b
	defb 037h,000h,000h,0e4h,000h,030h,03bh,0e4h,011h,020h,04eh,020h,062h,010h,027h,000h	; a7c1  7....0... N b.'.
	defb 000h,0ffh,0feh,002h,0e2h,001h,0c2h,0f0h,0c3h,0f0h,0c5h,0f0h,0c2h,0b0h,0c3h,0b0h	; a7d1  ................
	defb 0c4h,0c0h,000h,000h,0c2h,000h,0c3h,000h,0c4h,000h,0c5h,000h,0a2h,008h,0b3h,008h	; a7e1  ................
	defb 0b4h,008h,0b5h,008h,092h,000h,0a2h,0a0h,0a3h,040h,0a3h,0e0h,0a4h,080h,0a5h,020h	; a7f1  .........@.....
	defb 082h,000h,093h,000h,094h,000h,095h,000h,082h,008h,083h,008h,084h,008h,085h,008h	; a801  ................
	defb 073h,000h,074h,000h,075h,000h,052h,008h,053h,008h,054h,008h,055h,008h,042h,000h	; a811  s.t.u.R.S.T.U.B.
	defb 043h,000h,044h,000h,045h,000h,0ffh,0feh,002h,0eeh,001h,0e2h,001h,091h,073h,091h	; a821  C.D.E.........s.
	defb 060h,091h,043h,091h,034h,091h,030h,091h,020h,091h,01ch,000h,000h,0fbh,002h,02ch	; a831  `.C.4.0. ......,
	defb 0a8h,081h,073h,081h,060h,081h,043h,081h,034h,081h,030h,081h,020h,081h,01ch,000h	; a841  ..s.`.C.4.0. ...
	defb 000h,071h,073h,071h,060h,071h,043h,071h,034h,071h,030h,071h,020h,071h,01ch,000h	; a851  .qsq`qCq4q0q q..
	defb 000h,061h,073h,061h,060h,061h,023h,061h,034h,051h,030h,051h,020h,051h,01ch,000h	; a861  .asa`a#a4Q0Q Q..
	defb 000h,041h,073h,041h,060h,041h,023h,041h,034h,031h,030h,031h,020h,031h,01ch,000h	; a871  .AsA`A#A4101 1..
	defb 000h,0fbh,002h,072h,0a8h,0ffh,0feh,002h,0e2h,001h,0a0h,0b9h,0b0h,0b0h,0b0h,0a1h	; a881  ...r............
	defb 0a0h,09ah,0a0h,098h,090h,090h,090h,08eh,000h,000h,0fbh,002h,08bh,0a8h,0a0h,0b9h	; a891  ................
	defb 0a0h,0b0h,0a0h,0a1h,090h,09ah,090h,098h,090h,090h,080h,08eh,000h,000h,080h,0b9h	; a8a1  ................
	defb 080h,0b0h,080h,0a1h,070h,09ah,070h,098h,060h,090h,060h,08eh,000h,000h,060h,0b9h	; a8b1  ....p.p.`.`...`.
	defb 060h,0b0h,060h,0c1h,030h,0bah,030h,0b8h,030h,0b0h,030h,0aeh,000h,000h,050h,0b9h	; a8c1  `.`.0.0.0.0...P.
	defb 050h,0b0h,050h,0a1h,040h,09ah,040h,098h,040h,090h,030h,08eh,000h,000h,0fbh,002h	; a8d1  P.P.@.@.@.0.....
	defb 0cfh,0a8h,0ffh,0feh,002h,0e2h,001h,0a3h,000h,0a5h,070h,0e1h,002h,0e4h,018h,00ah	; a8e1  ..........p.....
	defb 0e4h,009h,00ah,0e4h,007h,00ah,0e2h,001h,0a6h,000h,0a3h,040h,0a5h,080h,0e1h,002h	; a8f1  ...........@....
	defb 0e4h,00eh,00ah,0e3h,004h,0e4h,01fh,090h,026h,090h,025h,090h,024h,090h,023h,090h	; a901  ........&.%.$.#.
	defb 022h,090h,021h,090h,020h,090h,01fh,090h,01eh,0e3h,003h,040h,026h,040h,025h,040h	; a911  ".!. ......@&@%@
	defb 024h,040h,023h,040h,022h,040h,021h,040h,020h,040h,01fh,040h,01eh,0ffh,0feh,002h	; a921  $@#@"@!@ @.@....
	defb 0e2h,001h,090h,0b8h,091h,080h,091h,000h,092h,080h,092h,000h,093h,000h,070h,0b8h	; a931  ..............p.
	defb 071h,080h,071h,000h,072h,080h,089h,000h,073h,000h,0e2h,002h,085h,0d0h,085h,060h	; a941  q.q.r...s......`
	defb 084h,0e0h,084h,060h,083h,0e0h,083h,0c0h,083h,0a0h,083h,080h,083h,060h,083h,040h	; a951  ...`.........`.@
	defb 083h,020h,083h,000h,082h,0f0h,082h,0d0h,082h,0b0h,082h,0a0h,065h,0d0h,065h,060h	; a961  . ..........e.e`
	defb 064h,0e0h,064h,060h,063h,0e0h,063h,0c0h,063h,0a0h,063h,080h,063h,060h,063h,040h	; a971  d.d`c.c.c.c.c`c@
	defb 063h,020h,063h,000h,052h,0f0h,052h,0d0h,042h,0b0h,042h,0a0h,0ffh,0feh,002h,0e3h	; a981  c c.R.R.B.B.....
	defb 002h,0e4h,01dh,090h,01eh,090h,01fh,090h,020h,090h,021h,090h,022h,090h,023h,090h	; a991  ........ .!.".#.
	defb 024h,080h,025h,080h,026h,080h,027h,080h,028h,080h,029h,080h,02ah,080h,02bh,080h	; a9a1  $.%.&.'.(.).*.+.
	defb 02ch,080h,02dh,080h,02eh,070h,02fh,070h,030h,070h,031h,070h,032h,070h,033h,060h	; a9b1  ,.-..p/p0p1p2p3`
	defb 034h,060h,035h,060h,036h,060h,037h,060h,038h,060h,039h,060h,03ah,060h,03bh,060h	; a9c1  4`5`6`7`8`9`:`.`
	defb 03ch,050h,03dh,050h,03eh,050h,03fh,0ffh,0feh,002h,0e2h,002h,092h,0a0h,092h,0b0h	; a9d1  <P=P>P?.........
	defb 092h,0d0h,092h,0f0h,093h,000h,093h,020h,093h,040h,093h,060h,093h,080h,093h,0a0h	; a9e1  ....... .@.`....
	defb 093h,0c0h,093h,0e0h,094h,060h,094h,0e0h,095h,060h,095h,0d0h,062h,0a0h,062h,0b0h	; a9f1  .....`...`..b.b.
	defb 062h,0d0h,062h,0f0h,063h,000h,063h,020h,063h,040h,063h,060h,063h,080h,063h,0a0h	; aa01  b.b.c.c c@c`c.c.
	defb 063h,0c0h,063h,0e0h,064h,060h,064h,0e0h,065h,060h,065h,0d0h,0ffh,0ffh,0feh,002h	; aa11  c.c.d`d.e`e.....
	defb 0e2h,002h,041h,039h,051h,03ah,061h,03bh,071h,03ch,071h,03dh,081h,03eh,081h,03fh	; aa21  ..A9Q:a.q<q=.>.?
	defb 0e2h,003h,091h,040h,091h,046h,0a1h,050h,0a1h,050h,0b1h,060h,0a1h,080h,091h,081h	; aa31  ...@.F.P.P.`....
	defb 091h,080h,081h,081h,081h,080h,071h,081h,071h,080h,061h,080h,061h,080h,051h,080h	; aa41  ......q.q.a.a.Q.
	defb 0e2h,00ah,031h,080h,0ffh,0feh,002h,0eeh,004h,0e2h,002h,000h,000h,021h,039h,021h	; aa51  ..1..........!9!
	defb 03ah,031h,03bh,041h,03ch,051h,03dh,061h,03eh,071h,03fh,0e2h,003h,081h,040h,091h	; aa61  :1.A<Q=a>q?...@.
	defb 046h,0a1h,050h,0b1h,060h,0b1h,070h,0b1h,080h,0a1h,081h,091h,080h,081h,081h,071h	; aa71  F.P.`.p........q
	defb 080h,061h,081h,051h,080h,041h,080h,031h,080h,021h,080h,0e2h,00ah,021h,080h,0ffh	; aa81  .a.Q.A.1.!...!..
	defb 0feh,002h,0e3h,001h,0e4h,019h,090h,029h,0e4h,018h,080h,030h,0e4h,017h,090h,02dh	; aa91  .......)...0...-
	defb 0e4h,016h,0a0h,02bh,0e4h,015h,090h,02dh,0e4h,014h,090h,02ch,0e4h,013h,090h,02fh	; aaa1  ...+...-...,.../
	defb 0e4h,012h,090h,028h,0fbh,003h,095h,0aah,0e4h,011h,070h,029h,0e4h,010h,080h,030h	; aab1  ...(......p)...0
	defb 0e4h,00fh,080h,02dh,0e4h,00eh,070h,02bh,0e4h,00dh,070h,02dh,0e4h,00ch,070h,02ch	; aac1  ...-..p+..p-..p,
	defb 0e4h,00bh,070h,02fh,0e4h,00ah,060h,028h,0e4h,009h,060h,029h,0e4h,008h,060h,030h	; aad1  ..p/..`(..`)..`0
	defb 0e4h,007h,060h,02dh,0e4h,006h,060h,02bh,0e4h,005h,060h,02dh,0e4h,004h,060h,02ch	; aae1  ..`-..`+..`-..`,
	defb 0e4h,003h,040h,02fh,0e4h,002h,040h,028h,0e4h,009h,040h,029h,0e4h,008h,040h,030h	; aaf1  ..@/..@(..@)..@0
	defb 0e4h,007h,040h,02dh,0e4h,006h,040h,02bh,0e4h,005h,040h,02dh,0e4h,004h,030h,02ch	; ab01  ..@-..@+..@-..0,
	defb 0e4h,003h,030h,02fh,0e4h,002h,030h,028h,0e4h,009h,030h,029h,0e4h,008h,030h,030h	; ab11  ..0/..0(..0)..00
	defb 0e4h,007h,030h,02dh,0e4h,006h,030h,02bh,0ffh,0feh,002h,0e2h,001h,084h,080h,0a0h	; ab21  ..0-..0+........
	defb 04eh,0a0h,058h,0a0h,054h,0a0h,052h,090h,057h,090h,05ah,090h,056h,090h,04eh,090h	; ab31  N.X.T.R.W.Z.V.N.
	defb 058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h,056h,0fbh,002h,03eh,0abh,090h	; ab41  X.T.R.W.Z.V..>..
	defb 04eh,090h,058h,090h,054h,090h,052h,090h,057h,090h,05ah,090h,056h,070h,04eh,070h	; ab51  N.X.T.R.W.Z.VpNp
	defb 058h,070h,054h,060h,052h,060h,057h,060h,05ah,060h,056h,040h,04eh,040h,058h,040h	; ab61  XpT`R`W`Z`V@N@X@
	defb 054h,040h,052h,040h,057h,040h,05ah,040h,056h,020h,04eh,020h,058h,020h,054h,020h	; ab71  T@R@W@Z@V N X T
	defb 052h,020h,057h,020h,05ah,020h,056h,0ffh,0feh,002h,0f9h,099h,0abh,0ffh,0feh,002h	; ab81  R W Z V.........
	defb 0eeh,003h,0e0h,001h,0f9h,099h,0abh,0ffh,0e2h,001h,0a1h,003h,0a1h,002h,0a1h,002h	; ab91  ................
	defb 0a1h,003h,0a1h,002h,0a1h,001h,091h,001h,091h,001h,091h,001h,091h,000h,091h,002h	; aba1  ................
	defb 091h,001h,081h,000h,081h,002h,081h,000h,081h,001h,081h,000h,081h,001h,071h,001h	; abb1  ..............q.
	defb 071h,001h,071h,000h,071h,001h,071h,001h,071h,000h,061h,000h,060h,0feh,061h,001h	; abc1  q.q.q.q.q.a.`.a.
	defb 061h,000h,061h,002h,060h,0feh,051h,001h,051h,001h,051h,000h,050h,0feh,051h,000h	; abd1  a.a.`.Q.Q.Q.P.Q.
	defb 051h,000h,0fah,0ffh,0feh,002h,0f9h,0f5h,0abh,0ffh,0feh,002h,0eeh,002h,0e0h,001h	; abe1  Q...............
	defb 0f9h,0f5h,0abh,0ffh,0e2h,002h,090h,081h,090h,081h,090h,080h,080h,081h,080h,080h	; abf1  ................
	defb 080h,081h,070h,080h,070h,081h,070h,080h,060h,081h,060h,080h,060h,080h,050h,080h	; ac01  ..p.p.p.`.`.`.P.
	defb 050h,080h,050h,080h,050h,07fh,050h,080h,050h,080h,050h,080h,040h,07fh,040h,080h	; ac11  P.P.P.P.P.P.@.@.
	defb 040h,07fh,040h,080h,040h,07fh,040h,080h,040h,080h,0fah	; ac21  @.@.@.@.@..

; ----------------------------------------------------------------------
; DATOS tabla_sonidos: 43 punteros a las cabeceras: el 0 no se usa (0xFFFF),
;   del 1 al 0x2A los sonidos
;   0xac2c..0xac82  (86 bytes)
DATA_tabla_sonidos:
	defb 0ffh,0ffh,082h,0ach,099h,0ach,0a0h,0ach,0b7h,0ach,0cah,0ach,0dbh,0ach,0f2h,0ach	; ac2c  ................
	defb 005h,0adh,016h,0adh,027h,0adh,038h,0adh,005h,0adh,016h,0adh,027h,0adh,038h,0adh	; ac3c  ....'.8.....'.8.
	defb 049h,0adh,050h,0adh,057h,0adh,06ch,0adh,07ah,0adh,081h,0adh,088h,0adh,08fh,0adh	; ac4c  I.P.W.l.z.......
	defb 096h,0adh,09dh,0adh,05eh,0adh,065h,0adh,073h,0adh,0a4h,0adh,0abh,0adh,0b2h,0adh	; ac5c  ....^.e.s.......
	defb 0b9h,0adh,0c0h,0adh,0c7h,0adh,0ceh,0adh,0d5h,0adh,0dch,0adh,0e3h,0adh,0eah,0adh	; ac6c  ................
	defb 0f1h,0adh,0f8h,0adh,0ffh,0adh	; ac7c

; ----------------------------------------------------------------------
; DATOS cabeceras: cabeceras de los sonidos (canales, prioridad y un puntero
;   por canal) y sus partituras
;   0xac82..0xb000  (894 bytes)
DATA_cabeceras:
	defb 0ffh,0c0h,0feh,098h,0a5h,098h,0a5h,098h,0a5h,098h,0a5h,098h,0a5h,098h,0a5h,098h	; ac82  ................
	defb 0a5h,098h,0a5h,098h,0a5h,098h,0a5h,030h,000h,0feh,099h,0a5h,0a7h,0a5h,0ffh,0c0h	; ac92  .......0........
	defb 040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,00fh,0b1h,0dbh,0b1h,0e5h,0b2h,005h	; aca2  @...............
	defb 0b4h,0cbh,0b4h,09ch,0b5h,0cfh,0c0h,040h,000h,0b0h,001h,0b0h,002h,0b0h,09ah,0b0h	; acb2  .......@........
	defb 005h,0b1h,0bah,0b1h,04dh,0b2h,0cdh,0b2h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,0b4h	; acc2  ....M.....@.....
	defb 0b6h,053h,0b3h,0f1h,0b8h,088h,0b7h,06eh,0bah,0ffh,0c0h,040h,000h,0b0h,001h,0b0h	; acd2  .S.....n...@....
	defb 002h,0b0h,003h,0b0h,005h,0b1h,008h,0b2h,019h,0b3h,001h,0b4h,06fh,0b4h,091h,0b5h	; ace2  ............o...
	defb 0ffh,000h,040h,000h,0b0h,001h,0b0h,002h,0b0h,003h,0b0h,046h,0b1h,08ch,0b2h,0cfh	; acf2  ..@........F....
	defb 0b2h,005h,0b3h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,07bh,0b1h,0f2h,0b2h,029h,0b4h	; ad02  .....@....{...).
	defb 04dh,0b5h,062h,0b7h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,045h,0b2h,0b8h,0b4h,0c4h	; ad12  M.b...@....E....
	defb 0b6h,067h,0b8h,0c0h,0b9h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,0fah,0b0h,0ech,0b1h	; ad22  .g.....@........
	defb 002h,0b3h,03ch,0b4h,023h,0b5h,08fh,0c0h,040h,000h,0b0h,001h,0b0h,0aeh,0b0h,05eh	; ad32  ..<.#...@......^
	defb 0b1h,08eh,0b2h,0b8h,0b3h,075h,0b6h,060h,000h,010h,0a8h,0a5h,0ddh,0a5h,060h,000h	; ad42  .....u.`......`.
	defb 010h,00eh,0a6h,014h,0a6h,060h,000h,010h,056h,0a6h,08dh,0a6h,060h,000h,002h,0c2h	; ad52  .....`..V...`...
	defb 0a6h,0cfh,0a6h,060h,000h,002h,0c2h,0a6h,0cfh,0a6h,060h,000h,010h,0deh,0a6h,037h	; ad62  ...`......`....7
	defb 0a7h,0c0h,000h,001h,06ah,0a7h,06bh,0a7h,060h,000h,030h,06ch,0a7h,0d3h,0a7h,060h	; ad72  ....j.k.`.0l...`
	defb 000h,030h,06ch,0a7h,0d3h,0a7h,060h,000h,001h,028h,0a8h,087h,0a8h,060h,000h,020h	; ad82  .0l...`..(...`.
	defb 0e4h,0a8h,02fh,0a9h,060h,000h,020h,08eh,0a9h,0d9h,0a9h,060h,000h,008h,01fh,0aah	; ad92  ../.`. ....`....
	defb 056h,0aah,060h,000h,028h,091h,0aah,02ah,0abh,060h,000h,030h,089h,0abh,08fh,0abh	; ada2  V.`.(..*.`.0....
	defb 060h,000h,030h,0e5h,0abh,0ebh,0abh,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h	; adb2  `.0....0..-.-.0.
	defb 001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh	; adc2  .-.-.0..-.-.0..-
	defb 0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh	; add2  .-.0..-.-.0..-.-
	defb 0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h	; ade2  .0..-.-.0..-.-.0
	defb 000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h,02dh,0ach,02dh,0ach,030h,000h,001h	; adf2  ..-.-.0..-.-.0..
	defb 02dh,0ach,02dh,0ach,030h,000h,001h,034h,0ach,034h,0ach,0ffh,0ffh,07fh,0ffh,0ffh	; ae02  -.-.0..4.4......
	defb 0ffh,0f7h,07fh,0f7h,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0f7h,0ffh,07dh,0ffh,0ffh,0ffh	; ae12  ............}...
	defb 0afh,0bfh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0fdh,0ffh,07fh,0ffh,0fdh,07fh,07fh,0ffh	; ae22  ................
	defb 0fbh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0bfh,0feh,0bfh,0bfh,0ffh,0ffh,0ffh	; ae32  ................
	defb 0d9h,0ffh,0fdh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0bfh,0efh,0efh,0efh,03fh,0ffh,0ffh	; ae42  .............?..
	defb 0fah,0ffh,0ffh,0ffh,0ffh,07dh,0ffh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0ffh,0ffh,0ffh	; ae52  .....}..........
	defb 0fbh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fdh,07fh,0ffh,0ffh	; ae62  ................
	defb 0ffh,0ffh,0cfh,0efh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,07fh,0ffh,0ffh	; ae72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0dfh,0feh,0ddh,0ffh,07eh,0ffh,0ffh	; ae82  .............~..
	defb 0efh,05fh,0ffh,0f7h,0dfh,07fh,0ffh,0ffh,0feh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh	; ae92  ._..............
	defb 0ffh,0dbh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0efh,0dfh,03fh,0ffh,0ffh	; aea2  .............?..
	defb 0f7h,0f7h,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0f9h,0beh,0feh,0dfh,0fdh,0ffh,0ffh,0ffh	; aeb2  ................
	defb 0feh,0fdh,0ffh,0deh,0fbh,0ffh,0ffh,0ffh,0fbh,0fbh,07fh,0f7h,0fdh,0ffh,0ffh,0ffh	; aec2  ................
	defb 0f7h,0ffh,0ffh,07bh,07fh,0feh,0ffh,0ffh,0f7h,0ffh,0ffh,07fh,0efh,0ffh,0ffh,0ffh	; aed2  ...{............
	defb 0feh,0efh,0feh,0ffh,0ffh,0fdh,0ffh,0ffh,06fh,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee2  ........o.......
	defb 0fdh,0ffh,05fh,0fdh,0ffh,0ffh,0ffh,0ffh,0bbh,0feh,0dfh,0ffh,0efh,0ffh,036h,0efh	; aef2  .._...........6.
	defb 080h,062h,000h,030h,028h,062h,0ffh,0fdh,002h,0c0h,002h,005h,092h,002h,0ffh,0dfh	; af02  .b.0(b..........
	defb 024h,000h,014h,080h,020h,024h,0ffh,03fh,055h,009h,050h,002h,04ah,008h,0ffh,07fh	; af12  $... $.?U.P.J...
	defb 040h,081h,010h,000h,086h,028h,0bdh,0fdh,000h,010h,034h,080h,010h,008h,0ffh,0ffh	; af22  @....(....4.....
	defb 040h,006h,071h,000h,019h,014h,0ffh,07fh,042h,000h,020h,000h,000h,012h,0fdh,0bbh	; af32  @.q.....B. .....
	defb 082h,008h,001h,010h,008h,009h,0ffh,0f7h,020h,089h,000h,002h,088h,02ah,0ffh,0fbh	; af42  ........ ....*..
	defb 040h,002h,001h,005h,040h,032h,07fh,0ffh,000h,000h,000h,010h,046h,000h,0ffh,0ffh	; af52  @...@2......F...
	defb 008h,000h,0beh,015h,01ch,021h,0f7h,07eh,000h,008h,006h,010h,000h,00ch,0bfh,07fh	; af62  .....!.~........
	defb 002h,000h,08ah,048h,002h,014h,09fh,0efh,046h,090h,020h,000h,000h,040h,0bfh,0b6h	; af72  ...H....F. ..@..
	defb 000h,081h,024h,004h,008h,002h,07fh,0bdh,008h,00ch,011h,00ch,042h,006h,0bfh,0ffh	; af82  ..$.........B...
	defb 018h,008h,0a0h,014h,00dh,000h,0ffh,0ffh,000h,008h,042h,020h,022h,060h,0feh,07fh	; af92  ..........B "`..
	defb 008h,044h,004h,020h,05dh,021h,0fdh,0bfh,010h,000h,002h,000h,048h,031h,0ffh,0b7h	; afa2  .D. ]!......H1..
	defb 000h,001h,000h,084h,03eh,024h,0ffh,0dfh,000h,002h,040h,080h,024h,000h,0ffh,03fh	; afb2  ....>$....@.$..?
	defb 000h,040h,0d8h,08ah,000h,003h,0bfh,07ah,000h,004h,000h,000h,080h,042h,0ffh,0ffh	; afc2  .@.....z.....B..
	defb 001h,002h,020h,079h,030h,002h,0ffh,07fh,000h,001h,040h,040h,0a4h,000h,0ffh,0ffh	; afd2  .. y0.....@@....
	defb 090h,00ch,008h,0a0h,050h,030h,03fh,0bfh,001h,084h,020h,006h,000h,020h,0dfh,0f7h	; afe2  ....P0?... .. ..
	defb 023h,041h,005h,092h,089h,050h,0ffh,07fh,002h,000h,050h,001h,021h,004h	; aff2  #A...P....P.!.
