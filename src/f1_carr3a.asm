; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - carr3a (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ======================================================================
; CODIGO 0x0200..0x0206  (6 bytes)
; ======================================================================


carrera:		; el programa de la carrera (disco 3): el cargador lo llama cada cuadro; nueve pasos (0xC00F) de la tabla 0x0206
	ld a,(0c00fh)		;0200   ; el paso
	call 08075h		;0203   ; -> carg2 despacha | a su rutina

; ----------------------------------------------------------------------
; DATOS tabla_pasos: 0 = prepara, 1 = modo_carretera, 2 = salida, 3 = la
;   carrera, 4 = 0x6ACF, 5 = resultados, 6 = vuelve a leer la carrera, 7 =
;   sigue tras la pausa, 8 = la pausa
;   0x0206..0x0218  (18 bytes)
DATA_tabla_pasos:
	defb 018h,002h,041h,002h,046h,002h,062h,002h,0aeh,002h,0b2h,002h,0d9h,002h,0fch,002h	; 0206  ..A.F.b.........
	defb 018h,003h	; 0216

; ======================================================================
; CODIGO 0x0218..0x034e  (310 bytes)
; ======================================================================


paso_prepara:		; la segunda pieza (0x4227) y, cuando el cargador ya esta en su paso 1, prepara todo lo de la carrera
	call 04227h		;0218   ; -> carr3b cable | en 0x4000
	ld a,(0c001h)		;021b   ; 0xC001 = 0: aun no
	and a			;021e
	ret z			;021f
	call prepara_carrera		;0220   ; la puesta a cero
	call prepara_todo		;0223   ; los dibujos y la pantalla
	call salida_battle		;0226   ; la salida en BATTLE
	call 07fe0h		;0229   ; -> carr3b color_cielo | de la segunda pieza
	call sortea_c144		;022c   ; 0xC144 al azar
	call prepara_c5		;022f   ; el orden de los rivales y el puesto
	call 07a37h		;0232   ; -> carr3b nada_7a37 | de la segunda pieza
	call prepara_sprites		;0235   ; los dibujos de los sprites
	xor a			;0238   ; 0xC09A = 0 (la musica)...
	ld (0c09ah),a		;0239
	ld (0c09bh),a		;023c   ; ...y 0xC09B = 0
	jr paso_sig		;023f
paso_carretera:		; la interrupcion de la carretera (modo_carretera del cargador)
	call 0868dh		;0241   ; -> carg2 modo_carretera | modo_carretera
	jr paso_sig		;0244
paso_salida:		; pone a 0 0xC02B, 0xC02C y 0xC043, 0xC042 = 1; en BATTLE (0xC047 = 3), 0x4385
	xor a			;0246
	ld (0c02bh),a		;0247
	ld (0c02ch),a		;024a
	ld (0c043h),a		;024d   ; 0xC043 = 0
	ld a,001h		;0250   ; 0xC042 = 1
	ld (0c042h),a		;0252
	ld a,(0c047h)		;0255   ; el modo de juego
	cp 003h		;0258   ; BATTLE?
	call z,04385h		;025a   ; -> carr3b cable_cuadro
paso_sig:		; 0xC00F + 1
	ld hl,0c00fh		;025d   ; el paso del programa
	inc (hl)			;0260   ; + 1
	ret			;0261   ; y vuelve
paso_carrera:		; un cuadro de carrera: lo comun, la pausa (F1), la musica (F2), el final y la logica de la carrera
	call enciende_luego		;0262   ; la pantalla, si toca encenderla
	call cada_cuadro		;0265   ; lo de cada cuadro
	call 04385h		;0268   ; -> carr3b cable_cuadro
	call tecla_f1		;026b   ; F1: la pausa
	ret c			;026e   ; en pausa: nada mas
	call tecla_f2		;026f   ; F2: musica si o no
	ld a,(0c420h)		;0272   ; 0xC420 = 2...
	cp 002h		;0275   ; ...se acabo la carrera
	jp z,acaba		;0277
	ld a,(0c09ch)		;027a   ; 0xC09C no es 0...
	and a			;027d
	jp nz,acaba2		;027e   ; ...tambien
	ld a,(0c020h)		;0281   ; 0xC020 = 2...
	cp 002h		;0284
	jp z,paso_2b		;0286   ; ...a 0x0445
	call cuenta_retira		;0289
	call 07fb1h		;028c   ; -> carr3b tiempo_gp
	call cronometros		;028f
	call 05e8bh		;0292   ; -> carr3b meta
	call jugador		;0295
	call 060f5h		;0298   ; -> carr3b jugador_cuadro
	call marcadores		;029b
	call rivales		;029e
	call 060aeh		;02a1   ; -> carr3b rival_cerca
	call 05f0bh		;02a4   ; -> carr3b linea_salida
	call 07a3ch		;02a7   ; -> carr3b objetos
	call 058b8h		;02aa   ; -> carr3b choques
	ret			;02ad
paso_4:		; 0x6ACF de la segunda pieza
	call 06acfh		;02ae   ; -> carr3b boxes_pantalla
	ret			;02b1
paso_resultados:		; el modulo de resultados (0x0800) cada cuadro; cuando pone 0xC057 a 0, segun 0xC058 vuelve a leer la carrera o acaba
	call rivales6b		;02b2   ; los resultados
	ld a,(0c057h)		;02b5   ; aun en marcha
	and a			;02b8
	ret nz			;02b9
	ld a,(0c058h)		;02ba   ; 0xC058...
	and a			;02bd
	jr z,fin_carrera		;02be   ; ...0: se acabo
	xor a			;02c0   ; otra vez la carrera: paso 0...
	ld (0c00fh),a		;02c1   ; el paso del programa
	ld (0c018h),a		;02c4   ; ...y 0xC018 = 0 (el cargador pasa al paso siguiente)
	ret			;02c7
fin_carrera:		; 0xC010, 0xC00F, 0xC001, 0xC042 y el circuito (0xC039) a 0: el cargador vuelve al principio
	xor a			;02c8   ; todo a 0
	ld (0c010h),a		;02c9   ; 0xC010 = 0: el cargador da la carrera por acabada
	ld (0c00fh),a		;02cc   ; el paso
	ld (0c001h),a		;02cf   ; el paso del cargador
	ld (0c042h),a		;02d2   ; 0xC042
	ld (0c039h),a		;02d5   ; el circuito
	ret			;02d8   ; y vuelve
paso_relee:		; vuelve a leer la carrera del disco y su musica (bloque 5 + 0xC090) y pasa al paso siguiente
	xor a			;02d9   ; 0xC042 = 0
	ld (0c042h),a		;02da
	call prepara_otra		;02dd
	call borra_c5		;02e0
	call prepara_aguja		;02e3
	call sprites_plano		;02e6
	call 08a81h		;02e9   ; -> carg2 lee_carrera | lee_carrera
	ld a,(0c090h)		;02ec   ; el bloque de musica...
	add a,005h		;02ef   ; ...5 + 0xC090
	call 0897dh		;02f1   ; -> carg2 lee_extra
	ld a,002h		;02f4   ; 0xC09E = 2: la pantalla se enciende dentro de 2 cuadros
	ld (0c09eh),a		;02f6
	jp paso_sig		;02f9
paso_sigue:		; tras la pausa: modo_carretera, vuelta al paso 3 y la musica; si 0xCB90 no es 0, se acaba
	call 0868dh		;02fc   ; -> carg2 modo_carretera | modo_carretera
	ld a,003h		;02ff   ; al paso 3
	ld (0c00fh),a		;0301   ; el paso del programa
	xor a			;0304   ; 0xC020 = 0
	ld (0c020h),a		;0305
	ld a,(0cb90h)		;0308   ; 0xCB90...
	and a			;030b   ; ...a 0x0398
	jp nz,acaba		;030c
	call pon_musica		;030f   ; la musica de la carrera
	ld a,001h		;0312   ; 0xC042 = 1
	ld (0c042h),a		;0314
	ret			;0317
paso_pausa:		; la pausa (0xC00D: 1 = musica 2, 2 = espera F1, 3 = sigue)
	call cada_cuadro		;0318   ; lo de cada cuadro
	ld hl,0c00dh		;031b   ; el subpaso
	ld a,(hl)			;031e
	dec a			;031f
	jr z,pausa_musica		;0320   ; 1
	dec a			;0322
	jr z,pausa_espera		;0323   ; 2
	dec a			;0325
	jr z,pausa_sale		;0326   ; 3
	inc (hl)			;0328   ; 0: al 1...
	xor a			;0329   ; ...0xC042 = 0
	ld (0c042h),a		;032a
	inc a			;032d
	ld (0c00dh),a		;032e
	ret			;0331
pausa_musica:		; subpaso 1: orden 2 a la musica
	inc (hl)			;0332
	ld a,002h		;0333   ; orden 2
	call 09003h		;0335   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;0338
pausa_espera:		; subpaso 2: espera F1 y vuelve a poner la musica
	ld a,(0c009h)		;0339   ; las teclas de funcion recien pulsadas
	rra			;033c   ; F1?
	ret nc			;033d
	inc (hl)			;033e
	call pon_musica		;033f   ; la musica de la carrera
	ret			;0342
pausa_sale:		; subpaso 3: 0xC042 = 1 y otra vez el paso 3
	ld a,001h		;0343
	ld (0c042h),a		;0345
	ld a,003h		;0348   ; al paso 3
	ld (0c00fh),a		;034a   ; el paso del programa
	ret			;034d

; ----------------------------------------------------------------------
; DATOS resto_retira: codigo que nadie llama: 0xC182 = 0xC103 = 0xFF, 0xC061 =
;   0 y jp 0x03A1
;   0x034e..0x035d  (15 bytes)
DATA_resto_retira:
	defb 03eh,0ffh,032h,082h,0c1h,032h,003h,0c1h,0afh,032h,061h,0c0h,0c3h,0a1h,003h	; 034e  >.2..2...2a....

; ======================================================================
; CODIGO 0x035d..0x0394  (55 bytes)
; ======================================================================


cuenta_retira:		; si 0xC454 no es 0 la baja; al llegar a 0: 0xC09C = 1, 0xC19A = 14, 0xC182 = 0xC103 = 0xFF y 0xC061 = 0; si es 0, la pone a 60 cuando 0xC182 >= 32 o 0xC41B y 0xC115 son 0
	ld hl,0c454h		;035d   ; la cuenta
	ld a,(hl)			;0360
	and a			;0361
	jr z,mira_retira		;0362   ; parada
	dec (hl)			;0364   ; - 1
	ret nz			;0365
	ld a,001h		;0366   ; se acabo: 0xC09C = 1
	ld (0c09ch),a		;0368
	ld a,00eh		;036b   ; 0xC19A = 14
	ld (0c19ah),a		;036d
	ld a,0ffh		;0370   ; 0xC182 = 0xC103 = 0xFF
	ld (0c182h),a		;0372
	ld (0c103h),a		;0375   ; el puesto
	xor a			;0378   ; 0xC061 = 0
	ld (0c061h),a		;0379
	ret			;037c
mira_retira:		; pone la cuenta (60) si 0xC182 >= 32, o si 0xC41B y 0xC115 son 0
	ld a,(0c182h)		;037d   ; 0xC182...
	cp 020h		;0380   ; ...>= 32: la cuenta
	jr nc,pon_cuenta		;0382
	ld a,(0c41bh)		;0384   ; 0xC41B...
	and a			;0387
	ret nz			;0388
	ld a,(0c115h)		;0389   ; ...y 0xC115
	and a			;038c
	ret nz			;038d
pon_cuenta:		; 0xC454 = 60
	ld a,03ch		;038e
	ld (0c454h),a		;0390
	ret			;0393

; ----------------------------------------------------------------------
; DATOS resto: ld a,1 / jr +1: nadie salta aqui
;   0x0394..0x0398  (4 bytes)
DATA_0394:
	defb 03eh,001h,018h,001h	; 0394

; ======================================================================
; CODIGO 0x0398..0x0519  (385 bytes)
; ======================================================================


acaba:		; 0xC061 = 0, 0xC19A = 15 y a acaba2
	xor a			;0398
	ld (0c061h),a		;0399
	ld a,00fh		;039c
	ld (0c19ah),a		;039e
acaba2:		; 0xC402 = 0xE0; en BATTLE, 0x5EC2 decide; para la musica y lee los resultados (disco 3, 960 x 19 en 0x0800): paso 5
	ld a,0e0h		;03a1   ; 0xC402 = 0xE0
	ld (0c402h),a		;03a3
	ld a,(0c047h)		;03a6   ; BATTLE?
	cp 003h		;03a9
	jr nz,L_03B1		;03ab
	call 05ec2h		;03ad   ; -> carr3b battle_fin | sin acarreo, aun no
	ret nc			;03b0
L_03B1:
	call 08116h		;03b1   ; -> carg2 apaga_pantalla | pantalla negra
	ld a,001h		;03b4   ; orden 1 a la musica...
	call 09003h		;03b6   ; -> son2fm entrada_pide o son2 entrada_pide
	call 09000h		;03b9   ; -> son2fm entrada_inicia o son2 entrada_inicia | ...y la puesta en marcha
	xor a			;03bc   ; 0xC056 = 0 (paso de los resultados)
	ld (0c056h),a		;03bd
	ld (0c042h),a		;03c0
	ld a,001h		;03c3   ; 0xC057 = 1: resultados en marcha
	ld (0c057h),a		;03c5
	call 08aa8h		;03c8   ; -> carg2 lee_resultados | lee_resultados
	ld a,005h		;03cb   ; al paso 5
	ld (0c00fh),a		;03cd   ; el paso del programa
	ret			;03d0
enciende_luego:		; si 0xC09E no es 0 la baja; al llegar a 0 enciende la pantalla
	ld hl,0c09eh		;03d1   ; la cuenta
	ld a,(hl)			;03d4
	and a			;03d5
	ret z			;03d6
	dec (hl)			;03d7
	ret nz			;03d8
	jp 08109h		;03d9   ; -> carg2 enciende_pantalla | enciende_pantalla
cada_cuadro:		; lo de cada cuadro de la carrera, tambien en la pausa
	call limpia_sprites		;03dc   ; los sprites a su sitio
	call coche_jugador		;03df   ; el coche del jugador
	call battle_otro		;03e2   ; el del otro MSX en BATTLE
	ld a,(0c00fh)		;03e5   ; en la pausa no...
	cp 008h		;03e8
	call nz,mira_c043		;03ea   ; ...0x0457
	call dibuja_coche		;03ed   ; el dibujo del coche
	call anima_rivales		;03f0   ; los rivales
	call rota_lineas		;03f3   ; las lineas que rotan
	call 07c42h		;03f6   ; -> carr3b dibuja_objetos | de la segunda pieza
	call coche_humo		;03f9   ; los sprites de atras del coche
	call sprites_arriba		;03fc   ; la tabla de sprites de arriba...
	call sprites_abajo16		;03ff   ; ...y 16 bytes de la de abajo
	ret			;0402
tecla_f2:		; F2 cambia 0xC09A: impar = orden 0x20 a la musica (callar), par = la musica de la carrera
	ld a,(0c009h)		;0403   ; las teclas de funcion recien pulsadas
	and 002h		;0406   ; F2?
	ret z			;0408
	ld hl,0c09ah		;0409   ; 0xC09A + 1
	inc (hl)			;040c
	ld a,(hl)			;040d
	and 001h		;040e   ; par: la musica
	jp z,pon_musica		;0410
	ld a,020h		;0413   ; impar: orden 0x20
	jp 09003h		;0415   ; -> son2fm entrada_pide o son2 entrada_pide
tecla_f1:		; F1 (no en BATTLE): para la musica, 0xC00D = 0 y al paso 8 (la pausa); acarreo
	ld a,(0c047h)		;0418   ; BATTLE: no hay pausa
	cp 003h		;041b
	ret z			;041d
	ld a,(0c009h)		;041e   ; las teclas de funcion recien pulsadas
	rra			;0421   ; F1?
	ret nc			;0422
	ld a,001h		;0423   ; orden 1 a la musica
	call 09003h		;0425   ; -> son2fm entrada_pide o son2 entrada_pide
	xor a			;0428   ; subpaso 0
	ld (0c00dh),a		;0429
	ld a,008h		;042c   ; paso 8
	ld (0c00fh),a		;042e   ; el paso del programa
	scf			;0431   ; acarreo: en pausa
	ret			;0432
pon_musica:		; si 0xC0A5 no es 0 y la musica no esta callada (0xC09A par): la cancion 8 + 0xC090
	ld a,(0c0a5h)		;0433   ; 0xC0A5
	and a			;0436
	ret z			;0437
	ld a,(0c09ah)		;0438   ; callada?
	rra			;043b
	ret c			;043c
	ld a,(0c090h)		;043d   ; la cancion...
	add a,008h		;0440   ; ...8 + 0xC090
	jp 09003h		;0442   ; -> son2fm entrada_pide o son2 entrada_pide
paso_2b:		; para la musica, 0xC026 = 0xC042 = 0xC412 = 0 y al paso siguiente
	ld a,001h		;0445   ; orden 1 a la musica
	call 09003h		;0447   ; -> son2fm entrada_pide o son2 entrada_pide
	xor a			;044a
	ld (0c026h),a		;044b
	ld (0c042h),a		;044e
	ld (0c412h),a		;0451   ; el trompo
	jp paso_sig		;0454
mira_c043:		; con 0xC043 = 0, 0x368C
	ld a,(0c043h)		;0457
	and a			;045a
	call z,semaforo		;045b
	ret			;045e
lee_fuente:		; el sector 1 en 0xD000
	ld hl,00100h		;045f   ; 1 sector...
	ld de,00001h		;0462   ; ...el 1
	call 0892bh		;0465   ; -> carg2 lee_d000
	ret			;0468
lee_todo:		; los dibujos del modo (0x0473), los de los ajustes (0x0494) y otra vez la carrera
	call lee_fondo		;0469
	call lee_ajustes		;046c
	call 08a81h		;046f   ; -> carg2 lee_carrera | lee_carrera
	ret			;0472
lee_fondo:		; 16 sectores desde el 704 (circuito par) o el 720 (impar) a la pagina 0 y 4 desde el 736
	ld a,(0c039h)		;0473   ; el circuito
	ld de,002c0h		;0476   ; 704...
	and 001h		;0479   ; ...impar?
	jr z,lee_fondo2		;047b
	ld de,002d0h		;047d   ; ...720
lee_fondo2:		; 16 sectores en 0x4000 y a la pagina 0
	ld hl,01000h		;0480   ; 16 sectores
	call 0893dh		;0483   ; -> carg2 lee_4000 | lee_4000
	call manda_fondo		;0486   ; a la pagina 0
	ld de,002e0h		;0489   ; desde el 736...
	ld hl,00400h		;048c   ; ...4 sectores
	call 0893dh		;048f   ; -> carg2 lee_4000 | lee_4000
	jr manda_fondo2		;0492
lee_ajustes:		; 7 sectores desde 0x400 + tabla 0x0519[0xC060] y tres piezas de 48 x 48 a la pagina 1
	ld hl,00519h		;0494   ; la tabla
	ld a,(0c060h)		;0497   ; el ajuste
	call 08062h		;049a   ; -> carg2 palabra_tabla | el sector
	ex de,hl			;049d
	ld hl,00700h		;049e   ; 7 sectores
	call 0893dh		;04a1   ; -> carg2 lee_4000 | lee_4000
	jr manda_ajustes		;04a4
manda_ajustes:		; tres rectangulos de 48 x 48 (0x4000, 0x4480, 0x4900) a (0, 64), (48, 64) y (128, 64) de la pagina 1
	ld hl,04000h		;04a6   ; desde 0x4000...
	ld de,00040h		;04a9   ; ...a (0, 64)...
	ld bc,03030h		;04ac   ; ...48 x 48...
	ld a,001h		;04af   ; ...pagina 1
	call 082f3h		;04b1   ; -> carg2 manda_bytes
	ld hl,04480h		;04b4   ; desde 0x4480 a (48, 64)
	ld de,03040h		;04b7
	ld bc,03030h		;04ba
	ld a,001h		;04bd
	call 082f3h		;04bf   ; -> carg2 manda_bytes
	ld hl,04900h		;04c2   ; desde 0x4900 a (128, 64)
	ld de,08040h		;04c5
	ld bc,03030h		;04c8
	ld a,001h		;04cb
	call 082f3h		;04cd   ; -> carg2 manda_bytes
	ret			;04d0
manda_fondo:		; cuatro rectangulos de 64 x 64 (0x4000, 0x4800, 0x5000, 0x5800) a (0, 0), (64, 0), (128, 0) y (192, 0) de la pagina 0
	ld hl,04000h		;04d1   ; desde 0x4000...
	ld de,00000h		;04d4   ; ...a (0, 0)...
	ld bc,04040h		;04d7   ; ...64 x 64...
	ld a,000h		;04da   ; ...pagina 0
	call 082f3h		;04dc   ; -> carg2 manda_bytes | manda_bytes
	ld hl,04800h		;04df   ; desde 0x4800 a (64, 0)
	ld de,04000h		;04e2
	ld bc,04040h		;04e5
	ld a,000h		;04e8
	call 082f3h		;04ea   ; -> carg2 manda_bytes | manda_bytes
	ld hl,05000h		;04ed   ; desde 0x5000 a (128, 0)
	ld de,08000h		;04f0
	ld bc,04040h		;04f3
	ld a,000h		;04f6
	call 082f3h		;04f8   ; -> carg2 manda_bytes | manda_bytes
	ld hl,05800h		;04fb   ; desde 0x5800 a (192, 0)
	ld de,0c000h		;04fe
	ld bc,04040h		;0501
	ld a,000h		;0504
	call 082f3h		;0506   ; -> carg2 manda_bytes | manda_bytes
	ret			;0509
manda_fondo2:		; un rectangulo de 64 x 64 desde 0x4000 a (0, 64) de la pagina 0
	ld hl,04000h		;050a   ; desde 0x4000...
	ld de,00040h		;050d   ; ...a (0, 64)...
	ld bc,04040h		;0510   ; ...64 x 64...
	ld a,000h		;0513   ; ...pagina 0
	call 082f3h		;0515   ; -> carg2 manda_bytes
	ret			;0518

; ----------------------------------------------------------------------
; DATOS sectores_ajustes: 16 palabras por 0xC060 (ajustes): sectores 1024 x 4,
;   1031, 1038, 1045, 1052, 1059 x 4, 1066, 1073, 1080, 1087
;   0x0519..0x0539  (32 bytes)
DATA_sectores_ajustes:
	defb 000h,004h,000h,004h,000h,004h,000h,004h,007h,004h,00eh,004h,015h,004h,01ch,004h	; 0519  ................
	defb 023h,004h,023h,004h,023h,004h,023h,004h,02ah,004h,031h,004h,038h,004h,03fh,004h	; 0529  #.#.#.#.*.1.8.?.

; ======================================================================
; CODIGO 0x0539..0x05d5  (156 bytes)
; ======================================================================


lee_cabecera:		; el sector 740 + circuito (0xC039) en 0xD000 y sus 512 bytes a 0xC800
	ld hl,(0c039h)		;0539   ; el circuito
	ld de,002e4h		;053c   ; 740...
	ld h,000h		;053f
	add hl,de			;0541
	ex de,hl			;0542   ; ...+ circuito
	ld hl,00100h		;0543   ; 1 sector
	call 0892bh		;0546   ; -> carg2 lee_d000 | lee_d000
	ld hl,0d000h		;0549   ; a 0xC800
	ld de,0c800h		;054c
	ld bc,00200h		;054f
	ldir		;0552
	ret			;0554
cambia_puesto:		; cambia el puesto de la carrera (0xC103, en BCD; 0xC102 es una espera): con A = 0 el numero sube (A distinto de 0: baja); con C distinto de 0 va derecho hasta C; al cambiar, 0x1F6C
	ld hl,0c102h		;0555   ; 0xC102: espera; 0xC103: el puesto
	and a			;0558   ; A = 0: hacia arriba
	jr z,sube		;0559
	ld a,c			;055b   ; C = 0: un paso
	and a			;055c
	jr z,baja_uno		;055d
	ld a,(hl)			;055f   ; esperando: nada
	and a			;0560
	ret nz			;0561
	inc hl			;0562
	ld a,c			;0563   ; ya por delante de C?
	cp (hl)			;0564
	ret nc			;0565
	ld (hl),c			;0566   ; el puesto = C
	call marca_0		;0567   ; la marca de 0xC53D a 0
	jp puesto_pinta		;056a   ; y 0x1F6C
baja_uno:		; un puesto mejor: con 0xC102 = 0 y el puesto >= 6, puesto - 1 en BCD y 0x1F6C; si no, 0xC102 - 1
	ld a,(hl)			;056d   ; espera?
	and a			;056e
	jr nz,espera_menos		;056f
	inc hl			;0571
	ld a,(hl)			;0572   ; puesto < 6: nada
	cp 006h		;0573
	ret c			;0575
	ld a,(hl)			;0576   ; puesto - 1 en BCD
	sub 001h		;0577
	daa			;0579
	ld (hl),a			;057a
	jp puesto_pinta		;057b   ; y 0x1F6C
espera_menos:		; 0xC102 - 1
	dec (hl)			;057e
	ret			;057f
sube:		; hacia atras: con C, el puesto hasta C (y la marca de su entrada de 0xC53D a 1); sin C, un puesto
	ld a,c			;0580   ; C = 0: un paso
	and a			;0581
	jr z,sube_uno		;0582
	inc hl			;0584
	ld a,c			;0585   ; ya por detras de C?
	cp (hl)			;0586
	ret c			;0587
	inc (hl)			;0588   ; puesto + 1
	call marca_1		;0589   ; la marca de 0xC53D a 1
	jp puesto_pinta		;058c   ; y 0x1F6C
sube_uno:		; un puesto peor: con el puesto entre 5 y 29, + 1 en BCD y 0x1F6C; con 30 o mas, 0xC102 + 1
	inc hl			;058f
	ld a,(hl)			;0590   ; 30 o mas...
	cp 01eh		;0591
	jr nc,espera_mas		;0593
	ld a,(hl)			;0595   ; menos de 5: nada
	cp 005h		;0596
	ret c			;0598
	add a,001h		;0599   ; puesto + 1 en BCD
	daa			;059b
	ld (hl),a			;059c
	jp puesto_pinta		;059d
espera_mas:		; 0xC102 + 1
	dec hl			;05a0
	inc (hl)			;05a1
	ret			;05a2
marca_1:		; si (IX+0x35) no es 0, pone a 1 el segundo byte de su entrada de 0xC53D
	ld a,(ix+035h)		;05a3   ; la entrada (desde 1)
	and a			;05a6
	ret z			;05a7
	call entrada_c53d		;05a8   ; su entrada
	inc l			;05ab   ; la marca
	ld a,001h		;05ac   ; a 1
	ld (hl),a			;05ae
	ret			;05af
marca_0:		; si (IX+0x35) no es 0, pone a 0 el segundo byte de su entrada de 0xC53D
	ld a,(ix+035h)		;05b0   ; la entrada (desde 1)
	and a			;05b3
	ret z			;05b4
	call entrada_c53d		;05b5   ; su entrada
	inc l			;05b8   ; la marca
	xor a			;05b9   ; a 0
	ld (hl),a			;05ba
	ret			;05bb
entrada_c53d:		; HL = 0xC53D + (A - 1) x 4
	ld de,0c53dh		;05bc   ; la tabla de 4 bytes por entrada
	dec a			;05bf   ; desde 0
	ld l,a			;05c0
	ld h,000h		;05c1
	add hl,hl			;05c3   ; x 4
	add hl,hl			;05c4
	add hl,de			;05c5
	ret			;05c6
sortea_c144:		; 0xC144 = una de las 32 palabras de 0x05D5, elegida con R
	ld a,r		;05c7   ; R: al azar
	and 01fh		;05c9   ; de 0 a 31
	ld hl,005d5h		;05cb   ; la tabla
	call 08062h		;05ce   ; -> carg2 palabra_tabla
	ld (0c144h),hl		;05d1
	ret			;05d4

; ----------------------------------------------------------------------
; DATOS tabla_c144: 32 palabras: la que sortea_c144 deja en 0xC144
;   0x05d5..0x0615  (64 bytes)
DATA_tabla_c144:
	defb 005h,006h,005h,008h,006h,009h,007h,005h,005h,007h,006h,00ah,009h,005h,007h,006h	; 05d5  ................
	defb 005h,00eh,008h,007h,005h,00bh,00fh,009h,006h,008h,005h,006h,007h,005h,00dh,00ah	; 05e5  ................
	defb 005h,008h,009h,006h,005h,006h,006h,005h,007h,005h,00ah,005h,006h,007h,00fh,005h	; 05f5  ................
	defb 005h,006h,008h,005h,005h,00bh,007h,005h,00ch,006h,005h,008h,005h,007h,005h,006h	; 0605  ................

; ======================================================================
; CODIGO 0x0615..0x0aa0  (1163 bytes)
; ======================================================================


prepara_c5:		; pone a 0 0xC514 y 0xC515, a 1 0xC518, 0xC51A y 0xC084, ordena las cuatro entradas de 0xC53D, 0xC103 = 0x15 y 0x1F6C, 0xC52B = 4
	xor a			;0615   ; 0xC514 = 0xC515 = 0
	ld (0c514h),a		;0616
	ld (0c515h),a		;0619
	inc a			;061c   ; 0xC518 = 0xC51A = 0xC084 = 1
	ld (0c518h),a		;061d
	ld (0c51ah),a		;0620
	ld (0c084h),a		;0623
	call sortea_orden		;0626   ; el orden de 0xC53D
	call copia_orden		;0629   ; y su copia en 0xC140
	ld a,015h		;062c   ; el puesto de salida: 15 (en BCD)
	ld (0c103h),a		;062e   ; el puesto
	call puesto_pinta		;0631
	ld a,004h		;0634   ; 0xC52B = 4
	ld (0c52bh),a		;0636
	ret			;0639
borra_c5:		; 0xC519, 0xC512, 0xC550, 0xC590, 0xC501, 0xC527, 0xC515 y 0xC514 a 0
	xor a			;063a   ; todo a 0
	ld (0c519h),a		;063b   ; la lista de llegadas
	ld (0c512h),a		;063e
	ld (0c550h),a		;0641   ; los dos rivales fuera
	ld (0c590h),a		;0644   ; el segundo rival
	ld (0c501h),a		;0647   ; 0xC501
	ld (0c527h),a		;064a
	ld (0c515h),a		;064d   ; las ternas
	ld (0c514h),a		;0650
	ret			;0653
sortea_orden:		; pone en 0xC53D, de 4 en 4 bytes, los numeros 1 a 4 en un orden sacado de R (1-2 y 3-4 en parejas, cada pareja al derecho o al reves y la que va primero tambien) y un 1 detras de cada uno
	ld hl,0c53dh		;0654
	ld a,r		;0657   ; R: al azar
	rrca			;0659
	rrca			;065a
	and 003h		;065b   ; 0: el 3-4 delante
	jr z,orden_34		;065d
	rrca			;065f   ; la pareja 1-2...
	and 001h		;0660
	ld bc,00102h		;0662   ; ...al derecho...
	jr z,orden_12b		;0665
	ld bc,00201h		;0667   ; ...o al reves
orden_12b:		; la pareja 1-2 delante y luego la 3-4
	call pon_entrada		;066a   ; el primero
	ld c,b			;066d
	call pon_entrada		;066e   ; el segundo
	rrca			;0671   ; la pareja 3-4
	and 001h		;0672
	ld bc,00304h		;0674   ; al derecho...
	jr z,L_067C		;0677
	ld bc,00403h		;0679   ; ...o al reves
L_067C:
	call pon_entrada		;067c
	ld c,b			;067f
	jr pon_entrada		;0680
orden_34:		; la pareja 3-4 delante y luego la 1-2
	rrca			;0682   ; la pareja 3-4...
	and 001h		;0683
	ld bc,00304h		;0685   ; ...al derecho...
	jr z,orden_12		;0688
	ld bc,00403h		;068a   ; ...o al reves
orden_12:		; la pareja 3-4 ya puesta: la 1-2 detras
	call pon_entrada		;068d   ; el primero
	ld c,b			;0690
	call pon_entrada		;0691   ; el segundo
	rrca			;0694   ; la pareja 1-2...
	and 001h		;0695
	ld bc,00102h		;0697   ; ...al derecho...
	jr z,L_069F		;069a
	ld bc,00201h		;069c   ; ...o al reves
L_069F:
	call pon_entrada		;069f
	ld c,b			;06a2
pon_entrada:		; (HL) = C, (HL+1) = 1 y HL al siguiente de 4 bytes
	ld (hl),c			;06a3   ; el numero
	inc hl			;06a4
	ld (hl),001h		;06a5   ; la marca a 1
	inc hl			;06a7   ; 4 bytes por entrada
	inc hl			;06a8
	inc hl			;06a9
	ret			;06aa
copia_orden:		; los primeros bytes de las cuatro entradas de 0xC53D en 0xC140-0xC143
	ld hl,0c53dh		;06ab   ; desde
	ld de,0c140h		;06ae   ; a
	ld b,004h		;06b1   ; 4
copia_orden1:		; uno
	ld a,(hl)			;06b3   ; el numero de la entrada
	ld (de),a			;06b4
	inc l			;06b5   ; 4 bytes por entrada
	inc l			;06b6
	inc l			;06b7
	inc l			;06b8
	inc de			;06b9
	djnz copia_orden1		;06ba   ; las 4
	ret			;06bc
rivales:		; en FREE RUN B (0xC047 = 2), o en el GRAND PRIX con 0xC04E (RACE), y con 0xC02C, mientras no se acabe: lo de 0x0DF6, 0x06EB, 0x0AA4 y 0x1757; acabada, borra_c5
	ld a,(0c047h)		;06bd   ; el modo de juego
	cp 002h		;06c0   ; FREE RUN B
	jr z,L_06CB		;06c2
	and a			;06c4   ; otro distinto del GRAND PRIX: nada
	ret nz			;06c5
	ld a,(0c04eh)		;06c6   ; GRAND PRIX: PRACTICE o RACE
	and a			;06c9
	ret z			;06ca
L_06CB:
	ld a,(0c02ch)		;06cb   ; 0xC02C
	and a			;06ce
	ret z			;06cf
	ld a,(0c420h)		;06d0   ; se acabo (0xC420)?
	and a			;06d3
	jp nz,borra_c5		;06d4
	ld a,(0c020h)		;06d7   ; 0xC020?
	and a			;06da
	jp nz,borra_c5		;06db
	call mira_c502		;06de   ; la franja del jugador
	call rivales2		;06e1   ; la llegada de rivales
	call mueve_rivales		;06e4   ; los dos rivales
	call mira_puesto		;06e7   ; el puesto
	ret			;06ea
rivales2:		; 0x0A70, 0x06F6 y, sin acarreo, 0x07CC
	call mira_pista		;06eb   ; la pista bajo el jugador
	call rivales3		;06ee   ; las ternas
	ret c			;06f1   ; aun no toca
	call rivales4		;06f2   ; un rival nuevo
	ret			;06f5   ; y vuelve
rivales3:		; 0x0700, 0x071C y 0x075B
	call lee_tramo		;06f6   ; el tramo de la pista
	call cada_16		;06f9   ; la terna de cada 16 cuadros
	call baja_c51a		;06fc   ; y la de 0xC51A
	ret			;06ff   ; y vuelve
lee_tramo:		; 0xC516 = byte de la tabla 0x4521 + circuito x 8 + (0xCA28 - vueltas que quedan (0xC101))
	ld hl,(0c039h)		;0700   ; el circuito
	ld h,000h		;0703
	add hl,hl			;0705   ; x 8
	add hl,hl			;0706
	add hl,hl			;0707
	ld de,04521h		;0708   ; la tabla
	add hl,de			;070b
	ld a,(0c101h)		;070c   ; las vueltas que quedan (0xC101)
	ld b,a			;070f
	ld a,(0ca28h)		;0710
	sub b			;0713
	call 0806bh		;0714   ; -> carg2 suma_hl
	ld a,(hl)			;0717   ; la tabla de rivales del tramo de la carrera
	ld (0c516h),a		;0718   ; 0xC516
	ret			;071b
cada_16:		; cada 16 cuadros baja 0xC518; a 0, la siguiente terna de 0x0733 a 0xC517-0xC519
	ld a,(0c003h)		;071c   ; cada 16 cuadros
	and 00fh		;071f   ; de 0 a 15...
	ret nz			;0721   ; ...solo en el 0
	ld hl,0c518h		;0722   ; la cuenta
	dec (hl)			;0725   ; - 1
	ret nz			;0726   ; aun no
	call terna_c516		;0727   ; la terna siguiente
	ld hl,0c517h		;072a   ; a 0xC517-0xC519
	ld (hl),c			;072d   ; 0xC517 = C
	inc l			;072e   ; el siguiente
	ld (hl),b			;072f   ; 0xC518 = B
	inc l			;0730   ; el siguiente
	ld (hl),e			;0731   ; 0xC519 = E
	ret			;0732   ; y vuelve
terna_c516:		; la terna siguiente (0xC515) de la lista 0x450D[0xC516]: C, B, E; con 0xFF detras, 0xC515 = 0xC514 = 0
	ld hl,0450dh		;0733   ; la tabla
	ld a,(0c516h)		;0736   ; 0xC516
	call 08062h		;0739   ; -> carg2 palabra_tabla | su lista
	ld de,0c515h		;073c   ; la terna que toca...
	ld a,(de)			;073f
	inc a			;0740   ; ...y la siguiente
	ld (de),a			;0741
	dec a			;0742
	ld b,a			;0743
	add a,a			;0744   ; 3 bytes por terna
	add a,b			;0745
	call 0806bh		;0746   ; -> carg2 suma_hl
	ld c,(hl)			;0749   ; C
	inc hl			;074a
	ld b,(hl)			;074b   ; B
	inc hl			;074c
	ld e,(hl)			;074d   ; E
	inc hl			;074e
	ld a,(hl)			;074f   ; 0xFF: la lista acaba
	cp 0ffh		;0750
	ret nz			;0752
	xor a			;0753   ; al principio de las dos listas
	ld (0c515h),a		;0754
	ld (0c514h),a		;0757
	ret			;075a
baja_c51a:		; baja 0xC51A; a 0, la terna siguiente de 0x077C a 0xC51A-0xC51C y, con 0x07B0 sin acarreo, 0xC512 + 1; acarreo si no ha llegado a 0
	ld hl,0c51ah		;075b   ; la cuenta
	dec (hl)			;075e   ; - 1
	jr nz,aun_no		;075f   ; aun no
	call terna_c514		;0761   ; la terna siguiente
	ld hl,0c51ah		;0764   ; a 0xC51A-0xC51C
	ld (hl),c			;0767   ; 0xC51A = C
	inc l			;0768   ; el siguiente
	ld (hl),b			;0769   ; 0xC51B = B
	inc l			;076a   ; el siguiente
	ld (hl),e			;076b   ; 0xC51C = E
	call mira_c512		;076c   ; hay sitio para otro rival?
	ld (0c511h),a		;076f   ; cual (0xC511)
	ret c			;0772   ; no
	exx			;0773   ; sin tocar HL
	ld hl,0c512h		;0774   ; 0xC512 + 1: uno mas
	inc (hl)			;0777   ; uno mas
	exx			;0778   ; HL otra vez
	ret			;0779   ; sin acarreo
aun_no:		; acarreo
	scf			;077a   ; acarreo...
	ret			;077b   ; ...y vuelve
terna_c514:		; la terna siguiente (0xC514) de 0x4716 (con 0xC103 < 6) o de 0x44FB[0xC517]
	ld a,(0c103h)		;077c   ; 0xC103
	cp 006h		;077f
	jr nc,L_0788		;0781
	ld hl,04716h		;0783   ; la lista fija
	jr terna_sig		;0786
L_0788:
	ld a,(0c517h)		;0788   ; la de 0xC517
	ld hl,044fbh		;078b
	call 08062h		;078e   ; -> carg2 palabra_tabla
terna_sig:		; C, B, E de la terna; con 0xFF detras, 0xC514 = 0
	ld de,0c514h		;0791   ; la terna que toca...
	ld a,(de)			;0794   ; su numero
	inc a			;0795   ; ...y la siguiente
	ld (de),a			;0796   ; guardado + 1
	dec a			;0797   ; el de antes
	ld b,a			;0798   ; x 3
	add a,a			;0799   ; x 2...
	add a,b			;079a   ; ...+ 1: x 3
	call 0806bh		;079b   ; -> carg2 suma_hl
	ld c,(hl)			;079e   ; C
	inc hl			;079f   ; siguiente
	ld b,(hl)			;07a0   ; B
	inc hl			;07a1   ; siguiente
	ld e,(hl)			;07a2   ; E
	inc hl			;07a3   ; siguiente
	ld a,(hl)			;07a4   ; detras, 0xFF?
	cp 0ffh		;07a5   ; 0xFF?
	jr z,terna_fin		;07a7   ; si: la lista acaba
	ret			;07a9   ; no: vuelve
terna_fin:		; 0xC514 = 0
	ld a,000h		;07aa   ; 0...
	ld (0c514h),a		;07ac   ; ...en 0xC514
	ret			;07af   ; y vuelve
mira_c512:		; acarreo si 0xC512 >= 0xC519; si no, A = 0 si 0xC550 es 0, A = 1 si 0xC590 es 0
	ld hl,0c519h		;07b0   ; el maximo
	ld a,(0c512h)		;07b3   ; los que hay
	cp (hl)			;07b6   ; ya estan todos
	jr nc,invierte		;07b7   ; si: acarreo
	ld hl,0c550h		;07b9   ; el primero libre?
	ld a,(hl)			;07bc   ; su tipo
	and a			;07bd   ; 0?
	ld a,000h		;07be   ; A = 0
	ret z			;07c0   ; libre: el primero
	ld a,040h		;07c1   ; el segundo (0x40 mas alla)
	add a,l			;07c3   ; + 0x40...
	ld l,a			;07c4   ; ...el segundo
	ld a,(hl)			;07c5   ; su tipo
	and a			;07c6   ; 0?
	ld a,001h		;07c7   ; A = 1
	ret z			;07c9   ; libre: el segundo
invierte:		; da la vuelta al acarreo
	ccf			;07ca   ; el acarreo al reves...
	ret			;07cb   ; ...y vuelve
rivales4:		; 0x0927, 0x0946 y luego segun 0xC51C y 0xC51B
	call nuevo_rival		;07cc   ; el rival a 0 con su tipo
	call calcula_c521		;07cf   ; 0xC521
	ld a,(0c51ch)		;07d2   ; 0xC51C?
	and a			;07d5   ; 0?
	jr nz,rivales6		;07d6   ; no: rivales6
	ld a,(0c51bh)		;07d8   ; el tipo 0x80?
	cp 080h		;07db   ; 0x80?
	jr z,rivales7		;07dd   ; si: rivales7
	jr rivales5		;07df
rivales5:		; 0x096D, 0x09AE, 0x09BF, 0x09FC, 0x09D8, 0x0A21 y 0x0A5B (para si alguna da acarreo)
	call pon_velocidad		;07e1   ; la velocidad
	call mira_c114		;07e4   ; 0xC523
	call pon_15		;07e7   ; la posicion
	call prueba_c502		;07ea   ; cabe?
	jp c,anula		;07ed   ; no: anula
	call pon_1a		;07f0   ; lado y vueltas
	call hay_rival		;07f3   ; el otro rival estorba?
	jp c,anula		;07f6
	call pon_0a		;07f9   ; los 8 bytes de su tipo
	ret			;07fc
rivales6:		; con 0xC51C distinto de 0
	call mira_c527		;07fd
rivales6b:		; sigue
	jr nz,anula		;0800
	call elige_b		;0802   ; la entrada que toca
	jr nc,anula		;0805
	call pon_15		;0807   ; la posicion
	call prueba_c502		;080a   ; cabe?
	jr c,anula		;080d
	call pon_1a		;080f   ; lado y vueltas
	call hay_rival		;0812   ; el otro rival estorba?
	jr c,anula		;0815
	push hl			;0817
	call pon_0a		;0818   ; los 8 bytes de su tipo
	pop hl			;081b
	call pon_35		;081c   ; su entrada
	call c53b_mas		;081f   ; la entrada siguiente
	call marca_c527		;0822   ; 0xC527 = 1
	ret			;0825
rivales7:		; 0xC51B = 0x80: segun 0xC103 (1, 2 o mas)
	call mira_c527		;0826   ; ya hay uno de estos?
	jr nz,anula		;0829
	ld a,(0c103h)		;082b   ; el puesto
	cp 001h		;082e
	jr z,c103_1		;0830   ; el primero
	cp 002h		;0832
	jr z,c103_2		;0834   ; el segundo
	jr c103_otro		;0836
c103_1:		; 0xC103 = 1
	ld a,(0c52eh)		;0838   ; 0xC52E?
	and a			;083b
	jr nz,anula		;083c
	call prueba_b		;083e   ; por delante
	ret nc			;0841
	jr anula		;0842
c103_2:		; 0xC103 = 2
	ld a,(0c52bh)		;0844   ; 0xC52B?
	and a			;0847
	jr nz,c103_2b		;0848
	call prueba_a		;084a   ; por detras
	ret nc			;084d
c103_2b:		; 0x088D
	call prueba_b		;084e
	ret nc			;0851
	jr anula		;0852
c103_otro:		; 0x086B y, salvo con 0xC103 = 5, 0x088D
	call prueba_a		;0854   ; por detras
	ret nc			;0857
	ld a,(0c103h)		;0858   ; quinto?
	cp 005h		;085b
	jp z,anula		;085d
	call prueba_b		;0860   ; por delante
	ret nc			;0863
anula:		; (HL) = 0 y 0xC512 - 1
	xor a			;0864   ; (HL) = 0
	ld (hl),a			;0865
	ld hl,0c512h		;0866   ; un rival menos
	dec (hl)			;0869
	ret			;086a
prueba_a:		; 0x08B0 y las comprobaciones; sin acarreo si todo va bien
	call elige_a		;086b   ; la entrada anterior
	ret c			;086e
	call pon_15		;086f   ; la posicion
	call prueba_c502		;0872   ; cabe?
	ret c			;0875
	call pon_1a		;0876   ; lado y vueltas
	call hay_rival		;0879   ; estorba?
	ret c			;087c
	push hl			;087d
	call pon_0a		;087e   ; los 8 bytes
	pop hl			;0881
	call pon_35		;0882   ; su entrada
	call c53b_menos		;0885   ; la entrada anterior
	call marca_c527		;0888   ; 0xC527 = 1
	and a			;088b   ; sin acarreo
	ret			;088c
prueba_b:		; 0x08BF y las comprobaciones; sin acarreo si todo va bien
	call elige_b		;088d   ; la entrada que toca
	ccf			;0890
	ret c			;0891
	call pon_15		;0892   ; la posicion
	call prueba_c502		;0895   ; cabe?
	ret c			;0898
	call pon_1a		;0899   ; lado y vueltas
	call hay_rival		;089c   ; estorba?
	ret c			;089f
	push hl			;08a0
	call pon_0a		;08a1   ; los 8 bytes
	pop hl			;08a4
	call pon_35		;08a5   ; su entrada
	call c53b_mas		;08a8   ; la siguiente
	call marca_c527		;08ab   ; 0xC527 = 1
	and a			;08ae   ; sin acarreo
	ret			;08af
elige_a:		; la entrada anterior de 0xC53D (0x08CE) y, si su marca es 0, 0x096D y 0x09AE
	call entrada_ant		;08b0
	ld a,(0c528h)		;08b3   ; su marca
	and a			;08b6
	jr z,da_vuelta		;08b7
	call pon_velocidad		;08b9   ; la velocidad
	jp mira_c114		;08bc
elige_b:		; la entrada de 0xC53D (0x08D6) y, si su marca no es 0, 0x096D y 0x09AE
	call entrada_act		;08bf   ; la entrada
	ld a,(0c528h)		;08c2   ; su marca
	and a			;08c5   ; 0?
	jr nz,sin_acarreo		;08c6   ; no: sin acarreo
	call pon_velocidad		;08c8   ; la velocidad
	jp mira_c114		;08cb   ; y 0xC523
entrada_ant:		; la entrada (0xC53B - 1) mod 4
	ld a,(0c53bh)		;08ce   ; el contador de entradas...
	dec a			;08d1   ; ...- 1...
	and 003h		;08d2   ; ...de 0 a 3
	jr entrada_lee		;08d4   ; a leerla
entrada_act:		; la entrada 0xC53B mod 4
	ld a,(0c53bh)		;08d6   ; el contador de entradas...
	and 003h		;08d9   ; ...de 0 a 3
entrada_lee:		; 0xC529 = el numero; de la entrada de 0xC53D: su primer byte a (HL) y a 0xC51B, el segundo a 0xC528
	exx			;08db   ; HL a salvo
	ld (0c529h),a		;08dc   ; el numero
	ld hl,0c53dh		;08df   ; las entradas
	add a,a			;08e2   ; x 4
	add a,a			;08e3   ; por 4
	ld e,a			;08e4   ; en DE
	ld d,000h		;08e5
	add hl,de			;08e7   ; la entrada
	ld b,(hl)			;08e8   ; el primer byte
	inc hl			;08e9   ; el siguiente
	ld a,(hl)			;08ea   ; el segundo: la marca
	ld (0c528h),a		;08eb
	ld a,b			;08ee   ; el primero
	exx			;08ef   ; HL otra vez
	ld (hl),a			;08f0   ; el primero a (HL)...
	ld (0c51bh),a		;08f1   ; ...y a 0xC51B
	ret			;08f4   ; y vuelve
c53b_menos:		; 0xC53B - 1
	ld a,(0c53bh)		;08f5   ; el contador...
	dec a			;08f8   ; ...- 1
	ld (0c53bh),a		;08f9   ; guardado
	ret			;08fc   ; y vuelve
c53b_mas:		; 0xC53B + 1
	ld a,(0c53bh)		;08fd   ; el contador...
	inc a			;0900   ; ...+ 1
	ld (0c53bh),a		;0901   ; guardado
	ret			;0904   ; y vuelve
sin_acarreo:		; scf / ccf: sin acarreo
	scf			;0905   ; acarreo...
da_vuelta:		; ccf
	ccf			;0906   ; ...al reves
	ret			;0907   ; y vuelve
marca_c527:		; 0xC527 = 1
	ld a,001h		;0908
	ld (0c527h),a		;090a
	ret			;090d
mira_c527:		; A = 0xC527 (Z si es 0)
	ld a,(0c527h)		;090e
	and a			;0911
	ret			;0912
pon_35:		; en el rival HL: +0x35 = 0xC529 + 1, +0x36 = 0xC528, +0x37 = 0xC523
	ld de,00035h		;0913   ; +0x35
	add hl,de			;0916
	ld a,(0c529h)		;0917   ; el numero de la entrada + 1
	inc a			;091a
	ld (hl),a			;091b
	inc l			;091c
	ld a,(0c528h)		;091d   ; su marca
	ld (hl),a			;0920
	inc l			;0921
	ld a,(0c523h)		;0922   ; 0xC523
	ld (hl),a			;0925
	ret			;0926
nuevo_rival:		; borra los 64 bytes del rival HL, pone en +0 el tipo (0xC51B) y 0xFF en +0x23 y +0x2D
	push hl			;0927   ; el rival
	xor a			;0928   ; 64 bytes a 0
	ld (hl),a			;0929   ; el primero
	ld e,l			;092a   ; DE = HL + 1
	ld d,h			;092b   ; ...desde el siguiente
	ld bc,0003fh		;092c   ; 63 bytes mas
	inc e			;092f   ; DE + 1
	ldir		;0930   ; copia el 0 hacia delante
	pop hl			;0932   ; el rival
	ld a,(0c51bh)		;0933   ; +0 = 0xC51B
	ld (hl),a			;0936   ; a +0
	push hl			;0937   ; el rival a salvo
	ld de,00023h		;0938   ; +0x23...
	add hl,de			;093b   ; HL + 0x23
	ld c,0ffh		;093c   ; ...= 0xFF
	ld (hl),c			;093e   ; 0xFF
	ld de,0000ah		;093f   ; +0x2D = 0xFF
	add hl,de			;0942   ; HL + 0x0A
	ld (hl),c			;0943   ; +0x2D
	pop hl			;0944   ; el rival
	ret			;0945   ; y vuelve
calcula_c521:		; 0xC521 = 0 si 0xC51D y 0xC51E (5 bits) son 0; 1 si solo 0xC51E; 2 si 0xC51D; 0xC520 = 0
	ld de,00000h		;0946   ; D = E = 0
	ld a,(0c51dh)		;0949   ; 0xC51D...
	and 01fh		;094c   ; sus 5 bits
	ld b,a			;094e   ; en B
	ld a,(0c51eh)		;094f   ; ...y 0xC51E
	and 01fh		;0952   ; sus 5 bits
	ld c,a			;0954   ; en C
	add a,b			;0955   ; los dos juntos...
	and a			;0956   ; ...0?
	jr z,L_0962		;0957   ; los dos 0: 0
	inc d			;0959   ; 2...
	inc d			;095a   ; ...2
	ld a,b			;095b   ; 0xC51D...
	ld e,b			;095c   ; ...a E
	and a			;095d   ; 0?
	jr nz,L_0962		;095e   ; ...si 0xC51D no es 0
	ld e,c			;0960   ; E = 0xC51E
	dec d			;0961   ; ...1 si no
L_0962:
	ld a,d			;0962   ; el resultado
	ld (0c521h),a		;0963   ; 0xC521
	ld e,000h		;0966   ; 0...
	ld a,e			;0968   ; ...en A
	ld (0c520h),a		;0969   ; 0xC520 = 0
	ret			;096c   ; y vuelve
pon_velocidad:		; en el rival HL, la velocidad de salida (+0x13/+0x14) = palabra de las tablas del circuito (0x0996) [0xC521][tipo - 1][0xC520] - 0x300
	push hl			;096d
	ld de,00013h		;096e   ; +0x13
	add hl,de			;0971
	push hl			;0972
	call tabla_circuito		;0973   ; la tabla del circuito
	ld a,(0c521h)		;0976   ; [0xC521]
	call 08062h		;0979   ; -> carg2 palabra_tabla
	ld a,(0c51bh)		;097c   ; [tipo - 1]
	dec a			;097f
	call 08062h		;0980   ; -> carg2 palabra_tabla
	ld a,(0c520h)		;0983   ; [0xC520]
	call 08062h		;0986   ; -> carg2 palabra_tabla
	and a			;0989
	ld de,00300h		;098a   ; - 0x300
	sbc hl,de		;098d
	ex de,hl			;098f   ; DE = la velocidad
	pop hl			;0990
	ld (hl),e			;0991   ; a +0x13/+0x14
	inc l			;0992
	ld (hl),d			;0993
	pop hl			;0994
	ret			;0995
tabla_circuito:		; HL = 0x47A7, 0x47AD o 0x47B3 segun el byte de 0x4797 + circuito (0, 1 u otro)
	ld hl,(0c039h)		;0996   ; el circuito
	ld h,000h		;0999
	ld de,04797h		;099b   ; la tabla de 16
	add hl,de			;099e
	ld a,(hl)			;099f   ; 0, 1 u otro
	ld hl,047a7h		;09a0   ; 0: 0x47A7
	and a			;09a3
	ret z			;09a4
	ld hl,047adh		;09a5   ; 1: 0x47AD
	dec a			;09a8
	ret z			;09a9
	ld hl,047b3h		;09aa   ; otro: 0x47B3
	ret			;09ad
mira_c114:		; 0xC523 = 0 si 0xC114 < DE (la posicion que dejo pon_13), 1 si no
	push hl			;09ae   ; HL a salvo
	ld hl,(0c114h)		;09af   ; 0xC114
	call compara		;09b2   ; con DE
	ld a,000h		;09b5   ; 0...
	jr c,pon_c523		;09b7   ; ...si es menor
	inc a			;09b9   ; 1 si no
pon_c523:		; 0xC523
	ld (0c523h),a		;09ba   ; guardado
	pop hl			;09bd   ; HL otra vez
	ret			;09be   ; y vuelve
pon_15:		; en el rival HL, +0x15..+0x18 = 4 bytes de 0xC535 (con 0xC523) o de 0xC110
	push hl			;09bf   ; el rival a salvo
	ld de,00015h		;09c0   ; +0x15
	add hl,de			;09c3   ; HL + 0x15...
	ex de,hl			;09c4   ; ...en DE
	ld a,(0c523h)		;09c5   ; 0xC523?
	and a			;09c8   ; 0?
	ld hl,0c535h		;09c9   ; si no: desde 0xC535
	jr nz,L_09D1		;09cc   ; no es 0
	ld hl,0c110h		;09ce   ; si es 0: desde 0xC110
L_09D1:
	ld bc,00004h		;09d1   ; 4 bytes
	ldir		;09d4   ; copiados
	pop hl			;09d6   ; el rival
	ret			;09d7   ; y vuelve
pon_1a:		; en el rival HL, +0x1A/+0x1B = 0x60 (con los bits 4-7 de 0xC502) o -0x60 (y 0xC524 = 1), +0x1D = vueltas que quedan
	push hl			;09d8
	ld de,0001ah		;09d9   ; +0x1A
	add hl,de			;09dc
	ld a,(0c502h)		;09dd   ; 0xC502
	ld b,000h		;09e0
	ld de,00060h		;09e2   ; + 0x60...
	and 0f0h		;09e5
	jr nz,pon_1a2		;09e7   ; ...si hay bits altos
	inc b			;09e9
	ld de,0ffa0h		;09ea   ; - 0x60
pon_1a2:		; +0x1A/+0x1B = DE y +0x1D = las vueltas que quedan
	ld (hl),e			;09ed   ; +0x1A
	inc l			;09ee   ; el siguiente
	ld (hl),d			;09ef   ; +0x1B
	inc l			;09f0   ; el siguiente
	ld a,(0c101h)		;09f1   ; las vueltas que quedan
	inc l			;09f4   ; el siguiente
	ld (hl),a			;09f5   ; +0x1D
	pop hl			;09f6   ; el rival
	ld a,b			;09f7
	ld (0c524h),a		;09f8   ; 0xC524 = 1 con - 0x60
	ret			;09fb
prueba_c502:		; con 0xC523 = 0 y 0xC115 < 16: acarreo si 0xC51D (sin el bit 5) tiene el bit 7 y 0xC502 los bits 6-7, o no lo tiene y 0xC502 los bits 0-1
	ld a,(0c523h)		;09fc   ; 0xC523 distinto de 0: sin acarreo
	and a			;09ff
	ret nz			;0a00
	ld a,(0c115h)		;0a01   ; 0xC115 >= 16: sin acarreo
	cp 010h		;0a04
	ccf			;0a06
	ret nc			;0a07
	ld a,(0c51dh)		;0a08   ; 0xC51D
	and 0dfh		;0a0b   ; sin el bit 5
	ret z			;0a0d   ; 0: sin acarreo
	rla			;0a0e   ; bit 7?
	jr c,prueba_c502b		;0a0f
	ld a,(0c502h)		;0a11   ; 0xC502 bits 0-1
	and 003h		;0a14
	ret z			;0a16   ; sin esos bits: sin acarreo
	scf			;0a17   ; acarreo
	ret			;0a18
prueba_c502b:		; 0xC502 bits 6-7
	ld a,(0c502h)		;0a19   ; 0xC502 bits 6-7
	and 0c0h		;0a1c   ; los bits 6 y 7
	ret z			;0a1e   ; sin ellos: sin acarreo
	scf			;0a1f   ; acarreo
	ret			;0a20   ; y vuelve
hay_rival:		; con 0xC523 = 0: acarreo si el otro rival (0xC550 o 0xC590 segun 0xC511) esta activo, con +0x23 >= 0x70 y su +7 con los bits (0x0F o 0xF0 segun 0xC524)
	ld a,(0c523h)		;0a21   ; 0xC523: no
	and a			;0a24
	ret nz			;0a25
	exx			;0a26
	ld b,000h		;0a27   ; B = 0
	ld hl,0c550h		;0a29   ; el primero...
	ld a,(0c511h)		;0a2c   ; ...o el segundo, segun 0xC511
	and a			;0a2f
	jr nz,L_0A35		;0a30
	ld hl,0c590h		;0a32   ; el segundo rival
L_0A35:
	ld a,(hl)			;0a35   ; activo?
	and a			;0a36
	jr z,da_b		;0a37
	ld de,00023h		;0a39   ; +0x23
	add hl,de			;0a3c
	ld a,(hl)			;0a3d
	cp 070h		;0a3e   ; >= 0x70?
	jr c,da_b		;0a40
	ld de,0ffe4h		;0a42   ; +7
	add hl,de			;0a45
	ld c,(hl)			;0a46
	ld a,(0c524h)		;0a47   ; 0xC524
	and a			;0a4a
	ld a,00fh		;0a4b
	jr z,mira_bits		;0a4d
	ld a,0f0h		;0a4f
mira_bits:		; los bits de +7
	and c			;0a51
	jr c,da_b		;0a52
	inc b			;0a54
da_b:		; acarreo si B = 0
	ld a,b			;0a55   ; B
	exx			;0a56
	sub 001h		;0a57   ; B = 0: acarreo
	ccf			;0a59
	ret			;0a5a
pon_0a:		; en el rival HL, 8 bytes desde +0x0A con la entrada (tipo - 1) de la tabla 0x4747
	ld a,(hl)			;0a5b   ; el tipo
	dec a			;0a5c   ; - 1
	ld de,0000ah		;0a5d   ; +0x0A
	add hl,de			;0a60   ; HL + 0x0A
	push hl			;0a61   ; a salvo
	ld hl,04747h		;0a62   ; la tabla
	call 08062h		;0a65   ; -> carg2 palabra_tabla
	pop de			;0a68   ; a donde
	ld bc,00008h		;0a69   ; 8 bytes
	ldir		;0a6c   ; copiados
	ex de,hl			;0a6e   ; HL detras
	ret			;0a6f   ; y vuelve
mira_pista:		; 0xC535/0xC537 = 0xC110/0xC112; 0xC51D y 0xC51E con 0x0DA0 (A = 0 y 3); 0xC533 = 1 si 0xC112 + 7 pasa de 0xCC00
	ld hl,(0c110h)		;0a70   ; copia de 0xC110...
	ld (0c535h),hl		;0a73   ; ...a 0xC535
	ld hl,(0c112h)		;0a76   ; ...y 0xC112
	ld (0c537h),hl		;0a79   ; ...a 0xC537
	ld a,000h		;0a7c   ; A = 0...
	call mira_pista_hl		;0a7e   ; la pista
	ld (0c51dh),a		;0a81   ; ...0xC51D
	ld a,003h		;0a84   ; A = 3...
	call mira_pista_hl		;0a86   ; la pista
	ld (0c51eh),a		;0a89   ; ...0xC51E
	ld a,007h		;0a8c   ; + 7
	call 0806bh		;0a8e   ; -> carg2 suma_hl
	call dentro		;0a91   ; dentro?
	ld a,000h		;0a94   ; 0...
	jr c,L_0A99		;0a96   ; ...si
	inc a			;0a98   ; 1 si no
L_0A99:
	ld (0c533h),a		;0a99   ; 0xC533
	ld (0c537h),hl		;0a9c   ; 0xC537 = HL
	ret			;0a9f   ; y vuelve

; ----------------------------------------------------------------------
; DATOS resto: 4 bytes que nadie lee
;   0x0aa0..0x0aa4  (4 bytes)
DATA_0AA0:
	defb 0c9h,0edh,05fh,0c9h	; 0aa0

; ======================================================================
; CODIGO 0x0aa4..0x0bb8  (276 bytes)
; ======================================================================


mueve_rivales:		; los dos rivales: 0xC550 (0xC50C = 0) y 0xC590 (0xC50C = 1)
	xor a			;0aa4   ; 0xC50C = 0
	ld (0c50ch),a		;0aa5
	ld ix,0c550h		;0aa8   ; el primero
	call mueve_rival		;0aac
	ld a,001h		;0aaf   ; 0xC50C = 1
	ld (0c50ch),a		;0ab1
	ld ix,0c590h		;0ab4   ; el segundo
	call mueve_rival		;0ab8
	ret			;0abb
mueve_rival:		; un rival (IX): +0x28 cuenta los cuadros; si esta activo (+0 = tipo), su maniobra y todo lo demas
	inc (ix+028h)		;0abc   ; + 1 cada cuadro
	ld a,(ix+000h)		;0abf   ; activo?
	and a			;0ac2   ; 0?
	ret z			;0ac3   ; no esta: nada
	call pon_29		;0ac4   ; +0x29
	call mira_lados		;0ac7   ; los lados
	call baja_0d		;0aca   ; +0x0D
	jr nz,rival_resto		;0acd   ; aun no
	call elige_maniobra		;0acf   ; elige maniobra
	call haz_maniobra		;0ad2   ; y la hace
rival_resto:		; lo de cada cuadro del rival
	call rival_aceleracion		;0ad5   ; la aceleracion
	call tope_9		;0ad8   ; lo torcido, con tope
	call rival_mueve		;0adb   ; se mueve
	call empujon		;0ade   ; los empujones
	call por_tipo		;0ae1   ; lo de su tipo
	call se_ve		;0ae4   ; se ve?
	call adelantamiento		;0ae7   ; adelanta o le adelantan
	ret			;0aea   ; y vuelve
elige_maniobra:		; si no esta en la 3: la 3 (0x0B61), la 1 (0x0B4B) o la 2 (0x0B56)
	ld a,(ix+002h)		;0aeb   ; la maniobra (+2)
	cp 003h		;0aee
	ret z			;0af0
	call prueba_3		;0af1   ; la 3?
	ret c			;0af4
	ld a,(ix+002h)		;0af5   ; ya en la 1?
	cp 001h		;0af8
	ret z			;0afa
	call prueba_1		;0afb   ; la 1?
	ret c			;0afe
	ld a,(ix+002h)		;0aff   ; ya en la 2?
	cp 002h		;0b02
	ret z			;0b04
	call prueba_2		;0b05   ; la 2?
	ret			;0b08
haz_maniobra:		; la maniobra +2: 1 = tabla +0x0A, 2 = tabla +0x0B, 3 = tabla +0x0E
	ld a,(ix+002h)		;0b09   ; la maniobra
	and a			;0b0c
	ret z			;0b0d
	dec a			;0b0e
	jp z,maniobra_1		;0b0f   ; 1
	dec a			;0b12
	jp z,maniobra_2		;0b13   ; 2
	dec a			;0b16
	jp z,maniobra_3		;0b17   ; 3
mira_lados:		; +8 = 0x0D8E con A = 6, +0x2C = con A = 0; 0xC51D/0xC51E igual, y +0x30/+0x31 = 0xC521/0xC520
	ld a,006h		;0b1a   ; A = 6
	call mira_pista_rival		;0b1c
	ld (ix+008h),a		;0b1f   ; +8
	ld b,a			;0b22
	ld a,000h		;0b23   ; A = 0
	call mira_pista_rival		;0b25
	ld (ix+02ch),a		;0b28   ; +0x2C
	ld (0c51eh),a		;0b2b
	ld a,b			;0b2e
	ld (0c51dh),a		;0b2f
	call calcula_c521		;0b32   ; calcula_c521
	ld a,(0c521h)		;0b35
	ld (ix+030h),a		;0b38   ; +0x30
	ld a,(0c520h)		;0b3b
	ld (ix+031h),a		;0b3e   ; +0x31
	ret			;0b41
baja_0d:		; +0x0D - 1 sin bajar de 1 (Z cuando ya era 1)
	ld a,(ix+00dh)		;0b42   ; +0x0D
	dec a			;0b45   ; - 1
	ret z			;0b46   ; a 1 se queda
	ld (ix+00dh),a		;0b47   ; guardado
	ret			;0b4a   ; y vuelve (NZ)
prueba_1:		; con los bits 6-7 de +8: la maniobra 1
	ld a,(ix+008h)		;0b4b   ; +8
	and 0c0h		;0b4e
	ret z			;0b50   ; sin los bits 6-7: nada
	ld bc,00001h		;0b51   ; la maniobra 1, variante 0
	jr pon_maniobra		;0b54
prueba_2:		; con el bit 5 de +8: la maniobra 2
	ld a,(ix+008h)		;0b56   ; +8
	and 020h		;0b59
	ret z			;0b5b   ; sin el bit 5: nada
	ld bc,00002h		;0b5c   ; la maniobra 2, variante 0
	jr pon_maniobra		;0b5f
prueba_3:		; si el otro rival esta a menos de 3 de distancia (+0x17) por detras y su +7 coincide con el nuestro, la maniobra 3 (+0x0E = 1, o 2 con +0x23 >= 0x60)
	ld a,(0c50ch)		;0b61   ; el otro rival
	ld hl,0c550h		;0b64   ; el primer rival
	and a			;0b67
	jr nz,L_0B6D		;0b68
	ld hl,0c590h		;0b6a   ; el segundo rival
L_0B6D:
	ld a,(hl)			;0b6d   ; activo?
	and a			;0b6e
	ret z			;0b6f
	ld de,00017h		;0b70   ; su +0x17
	add hl,de			;0b73
	ld e,(hl)			;0b74
	inc l			;0b75
	ld d,(hl)			;0b76
	ld l,(ix+017h)		;0b77   ; el nuestro
	ld h,(ix+018h)		;0b7a
	call compara		;0b7d   ; delante?
	ret nc			;0b80
	ex de,hl			;0b81   ; DE = el nuestro, HL = el suyo
	or a			;0b82   ; la distancia
	sbc hl,de		;0b83
	ld a,l			;0b85
	cp 003h		;0b86   ; menos de 3?
	ret nc			;0b88
	ld a,(0c50ch)		;0b89   ; el otro rival
	ld hl,0c557h		;0b8c   ; su +7
	and a			;0b8f
	jr nz,L_0B95		;0b90
	ld hl,0c597h		;0b92
L_0B95:
	ld a,(ix+007h)		;0b95   ; los bits de +7 en comun?
	and (hl)			;0b98
	ret z			;0b99
	ld bc,00103h		;0b9a   ; maniobra 3, variante 1
	ld a,(ix+023h)		;0b9d   ; +0x23 >= 0x60...
	cp 060h		;0ba0
	jr c,pon_maniobra		;0ba2
	ld b,002h		;0ba4   ; ...variante 2
pon_maniobra:		; +0x0E = B, +2 = C (la maniobra), +1 = 0 (su paso); acarreo
	ld (ix+00eh),b		;0ba6   ; la variante
	ld (ix+002h),c		;0ba9   ; la maniobra
	xor a			;0bac   ; el paso 0
	ld (ix+001h),a		;0bad
	ccf			;0bb0   ; acarreo
	ret			;0bb1
maniobra_1:		; por la tabla de +0x0A
	ld a,(ix+00ah)		;0bb2
	call 08075h		;0bb5   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_m1: tres variantes de la maniobra 1: 0x0BD7, 0x0BEB, 0x0BFB
;   0x0bb8..0x0bbe  (6 bytes)
DATA_tabla_m1:
	defb 0d7h,00bh,0ebh,00bh,0fbh,00bh	; 0bb8

; ======================================================================
; CODIGO 0x0bbe..0x0bc4  (6 bytes)
; ======================================================================


maniobra_2:		; por la tabla de +0x0B
	ld a,(ix+00bh)		;0bbe
	call 08075h		;0bc1   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_m2: tres variantes de la maniobra 2: 0x0C07, 0x0C08, 0x0C18
;   0x0bc4..0x0bca  (6 bytes)
DATA_tabla_m2:
	defb 007h,00ch,008h,00ch,018h,00ch	; 0bc4

; ======================================================================
; CODIGO 0x0bca..0x0bd1  (7 bytes)
; ======================================================================


maniobra_3:		; por la variante +0x0E
	ld a,(ix+00eh)		;0bca
	dec a			;0bcd
	call 08075h		;0bce   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_m3: tres variantes de la maniobra 3: 0x0C24, 0x0C2E, 0x0C36
;   0x0bd1..0x0bd7  (6 bytes)
DATA_tabla_m3:
	defb 024h,00ch,02eh,00ch,036h,00ch	; 0bd1

; ======================================================================
; CODIGO 0x0bd7..0x0bdd  (6 bytes)
; ======================================================================


m1_a:		; pasos (+1) de 0x0BDD
	ld a,(ix+001h)		;0bd7
	call 08075h		;0bda   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS pasos_m1_a: 0x0C40, 0x0C46, 0x0C4D, 0x0C5D, 0x0C63, 0x0C68, 0x0C75
;   0x0bdd..0x0beb  (14 bytes)
DATA_pasos_m1_a:
	defb 040h,00ch,046h,00ch,04dh,00ch,05dh,00ch,063h,00ch,068h,00ch,075h,00ch	; 0bdd  @.F.M.].c.h.u.

; ======================================================================
; CODIGO 0x0beb..0x0bf1  (6 bytes)
; ======================================================================


m1_b:		; pasos de 0x0BF1
	ld a,(ix+001h)		;0beb
	call 08075h		;0bee   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS pasos_m1_b: 0x0C40, 0x0C46, 0x0C4D, 0x0C5D, 0x0C75
;   0x0bf1..0x0bfb  (10 bytes)
DATA_pasos_m1_b:
	defb 040h,00ch,046h,00ch,04dh,00ch,05dh,00ch,075h,00ch	; 0bf1  @.F.M.].u.

; ======================================================================
; CODIGO 0x0bfb..0x0c01  (6 bytes)
; ======================================================================


m1_c:		; pasos de 0x0C01
	ld a,(ix+001h)		;0bfb
	call 08075h		;0bfe   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS pasos_m1_c: 0x0C40, 0x0C46, 0x0C75
;   0x0c01..0x0c07  (6 bytes)
DATA_pasos_m1_c:
	defb 040h,00ch,046h,00ch,075h,00ch	; 0c01

; ======================================================================
; CODIGO 0x0c07..0x0c12  (11 bytes)
; ======================================================================


m2_a:		; nada
	ret			;0c07   ; y vuelve
m2_b:		; la mitad de las veces (R), pasos de 0x0C12
	call moneda		;0c08   ; la mitad de las veces...
	ret z			;0c0b   ; ...nada
	ld a,(ix+001h)		;0c0c   ; el paso
	call 08075h		;0c0f   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS pasos_m2_b: tres pasos
;   0x0c12..0x0c18  (6 bytes)
DATA_pasos_m2_b:
	defb 082h,00ch,08dh,00ch,096h,00ch	; 0c12

; ======================================================================
; CODIGO 0x0c18..0x0c1e  (6 bytes)
; ======================================================================


m2_c:		; pasos de 0x0C1E
	ld a,(ix+001h)		;0c18
	call 08075h		;0c1b   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS pasos_m2_c: tres pasos
;   0x0c1e..0x0c24  (6 bytes)
DATA_pasos_m2_c:
	defb 082h,00ch,09dh,00ch,0a6h,00ch	; 0c1e

; ======================================================================
; CODIGO 0x0c24..0x0c2a  (6 bytes)
; ======================================================================


m3_a:		; pasos de 0x0C2A
	ld a,(ix+001h)		;0c24
	call 08075h		;0c27   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS pasos_m3_a: dos pasos
;   0x0c2a..0x0c2e  (4 bytes)
DATA_pasos_m3_a:
	defb 0adh,00ch,0b3h,00ch	; 0c2a

; ======================================================================
; CODIGO 0x0c2e..0x0c34  (6 bytes)
; ======================================================================


m3_b:		; pasos de 0x0C34
	ld a,(ix+001h)		;0c2e
	call 08075h		;0c31   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS pasos_m3_b: un paso
;   0x0c34..0x0c36  (2 bytes)
DATA_pasos_m3_b:
	defb 0bah,00ch	; 0c34

; ======================================================================
; CODIGO 0x0c36..0x0c3c  (6 bytes)
; ======================================================================


m3_c:		; pasos de 0x0C3C
	ld a,(ix+001h)		;0c36
	call 08075h		;0c39   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS pasos_m3_c: dos pasos
;   0x0c3c..0x0c40  (4 bytes)
DATA_pasos_m3_c:
	defb 0c0h,00ch,0c3h,00ch	; 0c3c

; ======================================================================
; CODIGO 0x0c40..0x0dc5  (389 bytes)
; ======================================================================


paso_lado:		; +6 hacia un lado (0x0CD8) y paso siguiente
	call lado_a		;0c40
	jp paso_mas		;0c43
paso_mueve:		; mueve (0x0D20); al llegar, paso siguiente
	call mueve		;0c46
	ret nc			;0c49
	jp paso_mas		;0c4a
paso_vuelve:		; 0x0D62 y, si 0x0D8E (A = 3) no tiene los bits 6-7, el otro lado y paso siguiente
	call mueve2		;0c4d   ; hacia el lado
	ld a,003h		;0c50   ; la columna 3 de la pista
	call mira_pista_rival		;0c52   ; que hay alli
	and 0c0h		;0c55   ; libre?
	ret nz			;0c57   ; no: espera
	call lado_b		;0c58   ; al otro lado
	jr paso_mas		;0c5b   ; y paso siguiente
paso_mueve2:		; como paso_mueve
	call mueve		;0c5d   ; se mueve
	ret nc			;0c60   ; aun no llega
	jr paso_mas		;0c61   ; llego: paso siguiente
paso_lado2:		; como paso_lado
	call lado_a		;0c63   ; al lado
	jr paso_mas		;0c66   ; y paso siguiente
paso_c68:		; 0x0D6C y, sin el bit 5 de 0x0D8E (A = 2), paso siguiente
	call frena_y_mueve		;0c68   ; frena y vuelve
	ld a,002h		;0c6b   ; la columna 2
	call mira_pista_rival		;0c6d   ; que hay alli
	and 020h		;0c70   ; bit 5?
	ret nz			;0c72   ; si: espera
	jr paso_mas		;0c73   ; no: paso siguiente
paso_fin:		; 0x0D62 y, con el bit 5 de 0x0D8E (A = 0), se acaba la maniobra
	call mueve2		;0c75   ; hacia el lado
	ld a,000h		;0c78   ; la columna 0
	call mira_pista_rival		;0c7a   ; que hay alli
	and 020h		;0c7d   ; bit 5?
	ret z			;0c7f   ; no: sigue
	jr fin_maniobra		;0c80   ; si: se acaba
paso_c82:		; con +0x23 >= 0x58 se acaba; si no, paso siguiente
	ld a,(ix+023h)		;0c82   ; +0x23...
	cp 058h		;0c85   ; ...>= 0x58?
	jp nc,fin_maniobra		;0c87   ; si: se acaba
	jp paso_mas		;0c8a   ; no: paso siguiente
paso_c8d:		; +6 = un bit al azar (0x0D76) y paso siguiente
	call bit_azar		;0c8d   ; un bit al azar...
	ld (ix+006h),a		;0c90   ; ...a +6
	jp paso_mas		;0c93   ; y paso siguiente
paso_c96:		; mueve; al llegar, se acaba
	call mueve		;0c96   ; se mueve
	ret nc			;0c99   ; aun no
	jp fin_maniobra		;0c9a   ; llego: se acaba
paso_c9d:		; +6 = 0xC502 y paso siguiente
	ld a,(0c502h)		;0c9d   ; 0xC502...
	ld (ix+006h),a		;0ca0   ; ...a +6
	jp paso_mas		;0ca3   ; y paso siguiente
paso_ca6:		; mueve; al llegar, se acaba
	call mueve		;0ca6   ; se mueve
	ret nc			;0ca9   ; aun no
	jp fin_maniobra		;0caa   ; llego: se acaba
paso_cad:		; +6 segun el otro rival (0x0E43) y paso siguiente
	call lado_otro		;0cad
	jp paso_mas		;0cb0
paso_cb3:		; mueve; al llegar, se acaba
	call mueve		;0cb3
	ret nc			;0cb6
	jp fin_maniobra		;0cb7
paso_cba:		; 0x0E5C y se acaba
	call pon_33		;0cba
	jp fin_maniobra		;0cbd
paso_cc0:		; paso siguiente
	jp paso_mas		;0cc0
paso_cc3:		; se acaba
	jp fin_maniobra		;0cc3
fin_maniobra:		; +1, +2, +6 y +0x0E a 0
	xor a			;0cc6   ; todo a 0
	ld (ix+001h),a		;0cc7   ; el paso
	ld (ix+002h),a		;0cca   ; la maniobra
	ld (ix+006h),a		;0ccd   ; el lado objetivo
	ld (ix+00eh),a		;0cd0   ; la variante
	ret			;0cd3   ; y vuelve
paso_mas:		; +1 + 1
	inc (ix+001h)		;0cd4   ; el paso + 1
	ret			;0cd7   ; y vuelve
lado_a:		; +6 = 0x03 o 0x0C (segun el bit 7 de +8: con el, 0x03/0x0C; sin el, 0xC0/0x30); con +0x23 >= 0x58 y 0xC502 con los bits D, el segundo
	ld bc,0030ch		;0cd8   ; B = 0x03, C = 0x0C
	ld d,007h		;0cdb   ; D = 7
	ld a,(ix+008h)		;0cdd   ; +8
	rla			;0ce0   ; el bit 7...
	jr c,L_0CE8		;0ce1
	ld bc,0c030h		;0ce3   ; B = 0xC0, C = 0x30
	ld d,0e0h		;0ce6   ; D = 0xE0
L_0CE8:
	ld a,(ix+023h)		;0ce8   ; +0x23
	cp 058h		;0ceb   ; ...>= 0x58?
	jr c,pon_06		;0ced   ; no: el primero
	ld a,(0c502h)		;0cef   ; 0xC502
	and d			;0cf2   ; con los bits D?
	and a			;0cf3   ; 0?
	jr z,pon_06		;0cf4   ; no: el primero
	ld b,c			;0cf6   ; el segundo
pon_06:		; +6 = B
	ld a,b			;0cf7   ; el elegido...
	ld (ix+006h),a		;0cf8   ; ...a +6
	ret			;0cfb   ; y vuelve
lado_b:		; lo mismo con los dos lados al reves
	ld bc,0c030h		;0cfc   ; B = 0xC0, C = 0x30
	ld d,0e0h		;0cff   ; D = 0xE0
	ld a,(ix+008h)		;0d01   ; +8
	rla			;0d04   ; el bit 7...
	jr c,lado_b2		;0d05
	ld bc,0030ch		;0d07   ; B = 0x03, C = 0x0C
	ld d,007h		;0d0a   ; D = 7
lado_b2:		; con +0x23 >= 0x58 y 0xC502 con los bits D, el segundo
	ld a,(ix+023h)		;0d0c   ; +0x23
	cp 058h		;0d0f   ; ...>= 0x58?
	jr c,pon_06b		;0d11   ; no: el primero
	ld a,(0c502h)		;0d13   ; 0xC502
	and d			;0d16   ; con los bits D?
	and a			;0d17   ; 0?
	jr z,pon_06b		;0d18   ; no: el primero
	ld b,c			;0d1a   ; el segundo
pon_06b:		; +6 = B
	ld a,b			;0d1b   ; el elegido...
	ld (ix+006h),a		;0d1c   ; ...a +6
	ret			;0d1f   ; y vuelve
mueve:		; si +6 y +7 no tienen bits en comun, +9 += +0x0C (o -, segun cual es mayor) y sin acarreo; si los tienen, frena +9 (0x0D3C)
	ld a,(ix+006h)		;0d20   ; el objetivo
	ld b,a			;0d23   ; guardado
	and (ix+007h)		;0d24   ; ya alli?
	jr nz,frena_9		;0d27   ; si: frena
acelera_9:		; +9 += +0x0C (o -= si +6 < +7)
	ld a,b			;0d29   ; el objetivo
	cp (ix+007h)		;0d2a   ; +6 < +7?
	ld a,(ix+00ch)		;0d2d   ; el paso
	jr c,L_0D34		;0d30   ; si: hacia arriba
	neg		;0d32   ; si no, hacia abajo
L_0D34:
	add a,(ix+009h)		;0d34   ; + +9
	ld (ix+009h),a		;0d37   ; guardado
	or a			;0d3a   ; sin acarreo
	ret			;0d3b   ; y vuelve
frena_9:		; +9 hacia 0 en +0x0C; a 0, acarreo
	ld a,(ix+009h)		;0d3c   ; +9
	ld b,a			;0d3f   ; guardado
	and a			;0d40   ; 0?
	jr z,para_9		;0d41   ; ya 0
	ld c,000h		;0d43   ; C = 0: positivo
	rl b		;0d45   ; el signo
	jr nc,L_0D4C		;0d47   ; positivo?
	neg		;0d49   ; sin signo
	inc c			;0d4b   ; C = 1: era negativo
L_0D4C:
	sub (ix+00ch)		;0d4c   ; menos el paso
	jr c,para_9		;0d4f   ; pasa de 0
	srl c		;0d51   ; el signo otra vez
	jr nc,L_0D57		;0d53   ; positivo?
	neg		;0d55   ; negativo otra vez
L_0D57:
	ld (ix+009h),a		;0d57   ; guardado
	or a			;0d5a   ; sin acarreo
	ret			;0d5b   ; y vuelve
para_9:		; +9 = 0 y acarreo
	ld (ix+009h),000h		;0d5c   ; +9 = 0
	scf			;0d60   ; acarreo
	ret			;0d61   ; y vuelve
mueve2:		; si +7 y +6 no tienen bits en comun, acelera_9
	ld a,(ix+007h)		;0d62   ; la franja de ahora
	ld b,a			;0d65   ; guardada
	and (ix+006h)		;0d66   ; ya en el objetivo?
	ret nz			;0d69   ; si: nada
	jr acelera_9		;0d6a   ; si no, hacia el
frena_y_mueve:		; frena_9 y acelera_9 hacia +6
	call frena_9		;0d6c   ; frena
	ld a,(ix+006h)		;0d6f   ; el objetivo
	call acelera_9		;0d72   ; hacia el
	ret			;0d75   ; y vuelve
bit_azar:		; A = 1 << (R and 7) (0 = +7)
	call azar		;0d76   ; R
	and 007h		;0d79   ; de 0 a 7
	jr z,bit_7		;0d7b   ; 0: la franja de ahora
	ld b,a			;0d7d   ; cuantas vueltas
	ld a,001h		;0d7e   ; desde 1
bit_rota:		; un bit mas
	rla			;0d80   ; un bit a la izquierda
	djnz bit_rota		;0d81   ; las que toque
	ret			;0d83   ; y vuelve
bit_7:		; A = +7
	ld a,(ix+007h)		;0d84   ; la franja de ahora
	ret			;0d87   ; y vuelve
moneda:		; A = R and 1 (Z la mitad de las veces)
	call azar		;0d88   ; R
	and 001h		;0d8b   ; el bit 0
	ret			;0d8d   ; y vuelve
mira_pista_rival:		; A = byte de la pista en la posicion del rival (+0x29) + la columna A
	exx			;0d8e   ; a salvo
	call columna		;0d8f   ; la columna
	ld l,(ix+029h)		;0d92   ; +0x29
	ld h,(ix+02ah)		;0d95   ; ...su posicion en la pista
	call pista_byte		;0d98   ; el byte
	call pista_bits		;0d9b   ; sus bits
	exx			;0d9e   ; otra vez
	ret			;0d9f   ; y vuelve
mira_pista_hl:		; A = byte de la pista en la posicion HL + la columna A
	push hl			;0da0   ; HL a salvo
	ex de,hl			;0da1   ; HL = la columna
	call columna		;0da2   ; columna
	ex de,hl			;0da5   ; la posicion en HL, la columna en DE
	call pista_byte		;0da6   ; el byte
	call pista_bits		;0da9   ; sus bits
	pop hl			;0dac   ; HL otra vez
	ret			;0dad   ; y vuelve
columna:		; A = byte A de la tabla 0x0DC5
	ld hl,00dc5h		;0dae   ; la tabla
	call 0806bh		;0db1   ; -> carg2 suma_hl
	ld a,(hl)			;0db4   ; la columna
	ret			;0db5   ; y vuelve
pista_bits:		; los 6 bits de abajo del byte de la pista, con el signo de 0x0DCC
	and 03fh		;0db6   ; 6 bits
	ld c,a			;0db8   ; guardados
	call pista_signo		;0db9   ; el signo
	cp c			;0dbc   ; igual?
	jr z,pista_bits2		;0dbd   ; si: tal cual
	neg		;0dbf   ; si no, en negativo
pista_bits2:		; los 5 bits con el signo
	and 01fh		;0dc1   ; 5 bits
	or b			;0dc3   ; con B
	ret			;0dc4   ; y vuelve

; ----------------------------------------------------------------------
; DATOS columnas: 7 bytes de columnas para mira_pista
;   0x0dc5..0x0dcc  (7 bytes)
DATA_columnas:
	defb 000h,003h,006h,008h,00ah,00ch,00eh	; 0dc5

; ======================================================================
; CODIGO 0x0dcc..0x1056  (650 bytes)
; ======================================================================


pista_signo:		; B = 0x20, 0x40 o 0x80 segun A
	ld b,020h		;0dcc   ; 0x20
	and a			;0dce   ; 0?
	ret z			;0dcf   ; A = 0: ya
	sla b		;0dd0   ; 0x40
	bit 5,a		;0dd2   ; bit 5?
	ret z			;0dd4   ; no: 0x40
	or 0e0h		;0dd5   ; negativo...
	sla b		;0dd7   ; ...0x80
	ret			;0dd9   ; y vuelve
pista_byte:		; A = 0xCC02 + (HL + A, dentro de la pista de 0xCC00 bytes)
	call 0806bh		;0dda   ; -> carg2 suma_hl | la posicion + la columna
	call dentro		;0ddd   ; dentro de la pista
	ex de,hl			;0de0
	ld hl,0cc02h		;0de1   ; + 0xCC02
	add hl,de			;0de4
	ld a,(hl)			;0de5   ; el byte
	ret			;0de6
dentro:		; si HL >= la palabra de 0xCC00 (el largo de la pista), HL - ese largo
	push de			;0de7   ; DE a salvo
	ld de,(0cc00h)		;0de8   ; el largo
	call compara		;0dec   ; por debajo: ya
	jr c,L_0DF4		;0def   ; por debajo: tal cual
	and a			;0df1   ; sin acarreo
	sbc hl,de		;0df2   ; menos el largo
L_0DF4:
	pop de			;0df4   ; DE otra vez
	ret			;0df5   ; y vuelve
mira_c502:		; 0xC507 y 0xC502 (0x0E00)
	call mira_c112		;0df6   ; 0xC507
	call lado_c404		;0df9   ; el bit del lado
	ld (0c502h),a		;0dfc   ; a 0xC502
	ret			;0dff   ; y vuelve
lado_c404:		; A = un bit segun 0xC404 - 0x80: de 16 en 16 hacia un lado u otro; desde 64, 0x80 o 0x01
	ld c,000h		;0e00   ; C = 0: cuantas veces 16
	ld a,(0c404h)		;0e02   ; 0xC404 - 0x80
	sub 080h		;0e05   ; ...- 0x80
	ld d,a			;0e07   ; guardado
	rla			;0e08   ; negativo?
	ld a,d			;0e09   ; el lado
	jr nc,L_0E0E		;0e0a   ; positivo?
	neg		;0e0c   ; sin signo
L_0E0E:
	cp 040h		;0e0e   ; 64 o mas?
	jr nc,extremo		;0e10   ; si: un extremo
cuenta16:		; cuantas veces 16
	sub 010h		;0e12   ; - 16
	inc c			;0e14   ; una mas
	jr nc,cuenta16		;0e15   ; aun cabe otra
	ld b,c			;0e17   ; B = cuantas
	ld a,d			;0e18   ; el lado
	and 080h		;0e19   ; hacia donde?
	jr nz,rota_i		;0e1b   ; a la izquierda
	ld a,010h		;0e1d   ; desde 0x10
rota_d:		; hacia la derecha
	rra			;0e1f   ; un bit a la derecha
	djnz rota_d		;0e20   ; B veces
	ret			;0e22   ; y vuelve
rota_i:		; hacia la izquierda
	ld a,008h		;0e23   ; desde 0x08
L_0E25:
	rlca			;0e25   ; un bit a la izquierda
	djnz L_0E25		;0e26   ; B veces
	ret			;0e28   ; y vuelve
extremo:		; 0x80 o 0x01
	ld c,080h		;0e29   ; 0x80...
	ld a,d			;0e2b   ; el lado
	and 080h		;0e2c   ; ...hacia un lado
	jr nz,L_0E32		;0e2e   ; negativo: 0x80
	ld c,001h		;0e30   ; 0x01 hacia el otro
L_0E32:
	ld a,c			;0e32   ; el bit
	ret			;0e33   ; y vuelve
mira_c112:		; 0xC507 = byte de la pista en 0xC112
	ld a,000h		;0e34   ; columna 0
	ld hl,(0c112h)		;0e36   ; el tramo del jugador
	call mira_pista_hl		;0e39   ; el byte
	ld (0c507h),a		;0e3c   ; 0xC507
	ret			;0e3f   ; y vuelve
azar:		; A = R
	ld a,r		;0e40   ; el registro de refresco: al azar
	ret			;0e42   ; y vuelve
lado_otro:		; +6 = 0x01 si el +7 del otro rival tiene bits altos, 0x80 si no
	ld hl,0c557h		;0e43   ; el +7 del otro rival
	ld a,(0c50ch)		;0e46
	and a			;0e49
	jr z,L_0E4F		;0e4a
	ld hl,0c597h		;0e4c
L_0E4F:
	ld a,(hl)			;0e4f   ; su franja
	and 0f0h		;0e50   ; bits altos?
	ld a,001h		;0e52   ; 0x01
	jr nz,L_0E58		;0e54
	ld a,080h		;0e56   ; 0x80
L_0E58:
	ld (ix+006h),a		;0e58
	ret			;0e5b
pon_33:		; +0x33 = 15 (o 16 con tipo < 5 y distinto de 2), +0x34 = 8
	ld a,(ix+000h)		;0e5c   ; el tipo
	ld b,00fh		;0e5f   ; 15
	cp 005h		;0e61   ; 5 o mas: 15
	jr nc,L_0E6A		;0e63
	cp 002h		;0e65   ; el 2: 15
	jr z,L_0E6A		;0e67
	inc b			;0e69   ; los demas: 16
L_0E6A:
	ld (ix+033h),b		;0e6a
	ld a,008h		;0e6d
	ld (ix+034h),a		;0e6f
	ret			;0e72
tope_9:		; +9 entre -16 y 16
	ld a,(ix+009h)		;0e73   ; lo torcido
	ld b,a			;0e76   ; guardado
	and 080h		;0e77   ; el signo
	ld c,a			;0e79   ; en C
	ld a,b			;0e7a   ; lo torcido
	jr z,tope16		;0e7b   ; positivo: tal cual
	neg		;0e7d   ; sin signo
tope16:		; 16 como mucho
	ld b,010h		;0e7f   ; 16
	cp b			;0e81   ; pasa de 16?
	ret c			;0e82   ; menos: ya
	ld a,c			;0e83   ; el signo
	and a			;0e84   ; positivo?
	ld a,b			;0e85   ; 16
	jr z,L_0E8A		;0e86   ; si
	neg		;0e88   ; negativo
L_0E8A:
	ld (ix+009h),a		;0e8a   ; guardado
	ret			;0e8d   ; y vuelve
rival_aceleracion:		; con +0x33 = 16, copia del otro rival aceleracion, velocidad y lo de alrededor (6 bytes); si no, compara velocidad y objetivo (0x0EBD) y elige la aceleracion (0x0E9C)
	ld a,(ix+033h)		;0e8e   ; +0x33
	cp 010h		;0e91   ; 16: copia el otro
	jr z,copia_otro		;0e93
	call mira_objetivo		;0e95   ; velocidad y objetivo
	call elige_aceleracion		;0e98   ; la aceleracion
	ret			;0e9b
elige_aceleracion:		; +0x10/+0x11 = palabra (tipo - 1) de 0x54C4 si hay que acelerar (+0x0F = 1) o de 0x54D4 si no
	ld c,(ix+000h)		;0e9c   ; el tipo - 1
	dec c			;0e9f
	ld a,(ix+00fh)		;0ea0   ; acelerar?
	and a			;0ea3
	jr z,L_0EAF		;0ea4
	ld a,c			;0ea6
	ld hl,054c4h		;0ea7   ; la tabla de acelerar
	call 08062h		;0eaa   ; -> carg2 palabra_tabla
	jr pon_10		;0ead
L_0EAF:
	ld a,c			;0eaf
	ld hl,054d4h		;0eb0   ; la de frenar
	call 08062h		;0eb3   ; -> carg2 palabra_tabla
pon_10:		; +0x10/+0x11
	ld (ix+010h),l		;0eb6   ; +0x10 = L
	ld (ix+011h),h		;0eb9   ; +0x11 = H
	ret			;0ebc   ; y vuelve
mira_objetivo:		; calcula la velocidad objetivo (0x0F02) y +0x0F = 1 si la velocidad (+0x13) no la pasa, 0 si la pasa
	call velocidad_objetivo		;0ebd   ; el objetivo
	ld e,(ix+013h)		;0ec0   ; la velocidad
	ld d,(ix+014h)		;0ec3   ; en DE
	ld l,(ix+02eh)		;0ec6   ; el objetivo
	ld h,(ix+02fh)		;0ec9   ; en HL
	call compara		;0ecc   ; objetivo < velocidad?
	ld a,000h		;0ecf   ; frenar
	jr c,pon_acelerar		;0ed1   ; si: frenar
	inc a			;0ed3   ; acelerar
pon_acelerar:		; +0x0F
	ld (ix+00fh),a		;0ed4   ; +0x0F
	ret			;0ed7   ; y vuelve
copia_otro:		; +0x0F..+0x14 (acelerar, aceleracion, velocidad) = los del otro rival
	ld hl,0c55fh		;0ed8   ; el +0x0F del otro rival
	ld a,(0c50ch)		;0edb
	and a			;0ede
	jr nz,copia6		;0edf
	ld hl,0c59fh		;0ee1
copia6:		; los 6 bytes de (HL) a +0x0F..+0x14
	ld e,(hl)			;0ee4   ; +0x0F: acelerar
	inc l			;0ee5
	ld d,(hl)			;0ee6   ; +0x10..
	inc l			;0ee7
	ld c,(hl)			;0ee8   ; +0x11
	inc l			;0ee9
	ld b,(hl)			;0eea   ; +0x12
	inc l			;0eeb
	ld a,(hl)			;0eec   ; +0x13
	inc l			;0eed
	ld h,(hl)			;0eee   ; +0x14
	ld (ix+00fh),e		;0eef
	ld (ix+010h),d		;0ef2
	ld (ix+011h),c		;0ef5
	ld (ix+012h),b		;0ef8
	ld (ix+013h),a		;0efb
	ld (ix+014h),h		;0efe
	ret			;0f01
velocidad_objetivo:		; +0x2E/+0x2F = palabra de las tablas del circuito [+0x30][tipo - 1] + (+0x31) x 256, - 0x1000 con el bit 0 de +0x3A, y un 1/256 menos con 0xC449 = 3
	call tabla_circuito		;0f02   ; la tabla del circuito
	ld c,(ix+000h)		;0f05   ; el tipo
	ld a,(ix+030h)		;0f08   ; [+0x30]
	call 08062h		;0f0b   ; -> carg2 palabra_tabla
	ld a,c			;0f0e   ; [tipo - 1]
	dec a			;0f0f
	call 08062h		;0f10   ; -> carg2 palabra_tabla
	call de_31		;0f13   ; + (+0x31) x 256
	add hl,de			;0f16
	ld e,(hl)			;0f17
	inc hl			;0f18
	ld d,(hl)			;0f19
	call menos_1000		;0f1a   ; - 0x1000 con el bit 0 de +0x3A
	add hl,de			;0f1d
	call con_c449		;0f1e
	ld (ix+02eh),l		;0f21   ; la velocidad objetivo
	ld (ix+02fh),h		;0f24
	ret			;0f27
de_31:		; DE = (+0x31) x 256
	ld a,(ix+031h)		;0f28   ; +0x31...
	ld d,a			;0f2b   ; ...en D
	ld e,000h		;0f2c   ; E = 0
	ret			;0f2e   ; y vuelve
menos_1000:		; HL = 0xF000 (- 0x1000) si el bit 0 de +0x3A, 0 si no
	ld hl,00000h		;0f2f   ; 0
	ld a,(ix+03ah)		;0f32   ; +0x3A
	rra			;0f35   ; bit 0?
	ret nc			;0f36   ; no: 0
	ld h,0f0h		;0f37   ; - 0x1000
	ret			;0f39
con_c449:		; con 0xC449 = 3, HL = HL - HL / 256
	ld a,(0c449h)		;0f3a   ; 0xC449
	cp 003h		;0f3d
	ret nz			;0f3f
	ex de,hl			;0f40
	ld a,h			;0f41   ; HL / 256...
	ld h,000h		;0f42
	ld l,a			;0f44
	call negativo		;0f45   ; ...en negativo
	add hl,de			;0f48
	ret			;0f49
rival_mueve:		; velocidad, avance, lado, distancia al jugador, franja, linea de pantalla, x de pantalla y lo demas
	call acelera		;0f4a   ; velocidad += aceleracion
	call velocidad_x2		;0f4d   ; x 2 en +0x26
	call avanza		;0f50   ; avance por la pista
	call de_lado		;0f53   ; movimiento de lado
	call distancia		;0f56   ; distancia al jugador
	call pon_franja		;0f59   ; la franja
	call linea_pantalla		;0f5c   ; la linea de pantalla
	call x_pantalla		;0f5f   ; la x de pantalla
	call figura		;0f62   ; su figura
	ret			;0f65   ; y vuelve
acelera:		; velocidad (+0x13/+0x14) += aceleracion (+0x10/+0x11); si pasa de 0xF000 (por debajo de 0), 0
	ld a,(ix+000h)		;0f66   ; el tipo
	ld e,(ix+013h)		;0f69   ; la velocidad
	ld d,(ix+014h)		;0f6c   ; en DE
	ld l,(ix+010h)		;0f6f   ; la aceleracion
	ld h,(ix+011h)		;0f72   ; en HL
	add hl,de			;0f75   ; sumadas
	ld de,0f000h		;0f76   ; 0xF000 o mas...
	call compara		;0f79   ; por debajo de 0xF000?
	jr c,pon_velocidad2		;0f7c   ; si: vale
	ld hl,00000h		;0f7e   ; ...es negativa: 0
pon_velocidad2:		; +0x13/+0x14
	ld (ix+013h),l		;0f81   ; +0x13
	ld (ix+014h),h		;0f84   ; +0x14
	ret			;0f87   ; y vuelve
velocidad_x2:		; +0x26/+0x27 = velocidad x 2
	ld l,(ix+013h)		;0f88   ; la velocidad
	ld h,(ix+014h)		;0f8b   ; en HL
	add hl,hl			;0f8e   ; x 2
	ld (ix+026h),l		;0f8f   ; +0x26
	ld (ix+027h),h		;0f92   ; +0x27
	ret			;0f95   ; y vuelve
avanza:		; la posicion en la pista (+0x15..+0x18) += velocidad x 2 x tabla 0x5335[0x5A - |+9|] (lo que avanza segun lo torcido); al dar la vuelta a la pista, +0x1D (vueltas que le quedan) - 1
	ld a,(ix+009h)		;0f96   ; lo torcido (+9)...
	call valor_abs		;0f99   ; ...sin signo
	ld b,a			;0f9c   ; en B
	ld a,05ah		;0f9d   ; 0x5A - |+9|
	sub b			;0f9f   ; menos lo torcido
	call factor		;0fa0   ; el factor de la tabla 0x5335
	ld e,(ix+026h)		;0fa3   ; la velocidad x 2
	ld d,(ix+027h)		;0fa6   ; x el factor: A:H
	call multiplica		;0fa9   ; la multiplicacion
	ld c,h			;0fac   ; el avance en 4 bytes (0, H, A, 0)...
	ld b,a			;0fad   ; B
	ld de,00000h		;0fae   ; DE = 0
	ld hl,0c5d0h		;0fb1   ; ...en 0xC5D0
	call guarda4		;0fb4   ; guardado en 0xC5D0
	inc hl			;0fb7   ; el siguiente
	ld c,(ix+015h)		;0fb8   ; y la posicion del rival en 0xC5D4
	ld b,(ix+016h)		;0fbb   ; +0x16
	ld e,(ix+017h)		;0fbe   ; +0x17
	ld d,(ix+018h)		;0fc1   ; +0x18
	call guarda4		;0fc4   ; guardada
	call suma4		;0fc7   ; sumados
	ld hl,0c5d0h		;0fca   ; el resultado
	call lee4		;0fcd   ; leido
	ex de,hl			;0fd0   ; la parte alta en HL
	call dentro		;0fd1   ; da la vuelta a la pista?
	jr c,pon_posicion		;0fd4   ; no: la misma vuelta
	dec (ix+01dh)		;0fd6   ; una vuelta menos
pon_posicion:		; la posicion nueva en +0x15..+0x18
	ld (ix+015h),c		;0fd9   ; +0x15
	ld (ix+016h),b		;0fdc   ; +0x16
	ld (ix+017h),l		;0fdf   ; +0x17
	ld (ix+018h),h		;0fe2   ; +0x18
	ret			;0fe5   ; y vuelve
de_lado:		; la posicion lateral (+0x19..+0x1B) += velocidad x 2 x tabla 0x5335[|+9|] con el signo de +9; luego, entre -0xA0 y 0xA0
	ld a,(ix+009h)		;0fe6   ; lo torcido
	ld b,a			;0fe9   ; guardado
	ex af,af'			;0fea   ; en A'
	ld a,b			;0feb   ; lo torcido
	and 080h		;0fec   ; el signo
	ld a,b			;0fee   ; lo torcido
	jr z,L_0FF3		;0fef   ; positivo?
	neg		;0ff1   ; sin signo
L_0FF3:
	call factor		;0ff3   ; el factor
	ld e,(ix+026h)		;0ff6   ; la velocidad x 2
	ld d,(ix+027h)		;0ff9   ; en DE
	call multiplica		;0ffc   ; x la velocidad x 2
	ld l,h			;0fff   ; A:H en HL
	ld h,a			;1000   ; en HL
	ex af,af'			;1001   ; negativo?
	and 080h		;1002   ; el signo
	ld b,000h		;1004   ; B = 0
	ex af,af'			;1006   ; en A'
	call anulada		;1007   ; (no hace nada)
	ex af,af'			;100a   ; el signo
	jr z,suma_lado		;100b   ; positivo: tal cual
	ld a,l			;100d   ; si no es 0...
	add a,h			;100e
	and a			;100f
	jr z,suma_lado		;1010
	ld b,0ffh		;1012   ; ...en negativo
	call negativo		;1014   ; HL en negativo
suma_lado:		; + la posicion lateral
	ld e,(ix+019h)		;1017   ; la posicion lateral...
	ld d,(ix+01ah)		;101a   ; ...en C:D:E
	ld c,(ix+01bh)		;101d
	call suma24		;1020   ; sumada
	ld (ix+019h),l		;1023   ; la posicion lateral nueva
	ld (ix+01ah),h		;1026   ; +0x1A
	ld (ix+01bh),b		;1029   ; +0x1B
	call tope_lado		;102c   ; y entre -0xA0 y 0xA0
	ret			;102f
tope_lado:		; la posicion lateral (+0x1A/+0x1B) entre -0xA0 y 0xA0
	ld de,000a0h		;1030   ; 0xA0
	ld l,(ix+01ah)		;1033
	ld a,(ix+01bh)		;1036
	ld h,a			;1039
	and 080h		;103a   ; negativa?
	jr z,tope_dcha		;103c
	ld de,0ff60h		;103e   ; -0xA0
	call compara		;1041
	jr nc,pon_lado		;1044
	jr pon_tope		;1046
tope_dcha:		; por la derecha
	call compara		;1048
	jr c,pon_lado		;104b
pon_tope:		; el tope
	ex de,hl			;104d
pon_lado:		; +0x1A/+0x1B
	ld (ix+01ah),l		;104e
	ld (ix+01bh),h		;1051
	ret			;1054
anulada:		; ret: lo de detras (22 bytes en 0x1056) nadie lo ejecuta
	ret			;1055

; ----------------------------------------------------------------------
; DATOS resto_anulado: codigo detras de un ret, que nadie llama: sumaba a HL
;   un valor sacado de +8 y C
;   0x1056..0x106c  (22 bytes)
DATA_resto_anulado:
	defb 0ddh,07eh,008h,079h,0a7h,0c8h,079h,0e6h,01fh,0cbh,011h,01eh,000h,030h,002h,0edh	; 1056  .~.y..y......0..
	defb 044h,00fh,00fh,057h,019h,0c9h	; 1066

; ======================================================================
; CODIGO 0x106c..0x11ef  (387 bytes)
; ======================================================================


factor:		; C = byte A de la tabla 0x5335
	ld hl,05335h		;106c
	call 0806bh		;106f   ; -> carg2 suma_hl
	ld c,(hl)			;1072
	ret			;1073
distancia:		; +0x1F/+0x20 = lo que el rival va por delante del jugador (posicion del rival - 0xC110..0xC113, con las vueltas); en BATTLE, respecto a 0xC111/0xC112 y si va 8 o mas por delante se quita (tipo = 0)
	ld a,(0c047h)		;1074   ; BATTLE?
	cp 003h		;1077   ; 3?
	jr nz,distancia2		;1079   ; fuera de BATTLE
	ld a,(0c111h)		;107b   ; la posicion del otro (0xC111..)
	ld c,a			;107e   ; en C
	ld de,(0c112h)		;107f   ; (0xC112)
	ld a,(ix+016h)		;1083   ; la del rival
	ld l,(ix+017h)		;1086   ; +0x17
	ld h,(ix+018h)		;1089   ; +0x18
	sub c			;108c   ; la diferencia
	ld c,a			;108d   ; guardada
	sbc hl,de		;108e   ; la parte alta
	ld b,l			;1090   ; B = la baja
	ld a,h			;1091   ; la alta
	and a			;1092   ; 0?
	jr z,pon_distancia		;1093   ; menos de 256
	jp p,lejos		;1095   ; negativa?
	ld de,(0cc00h)		;1098   ; + el largo de la pista
	add hl,de			;109c   ; sumado
	ld a,h			;109d   ; la alta
	and a			;109e   ; sigue lejos?
	jr nz,lejos		;109f   ; si: lejos
	ld b,l			;10a1   ; B
	jr pon_distancia		;10a2   ; a guardarla
lejos:		; B = 0xFF
	ld b,0ffh		;10a4   ; B = 0xFF: muy lejos
pon_distancia:		; +0x1F/+0x20; con 8 o mas, el rival se quita: tipo = 0, +0x23 = 0xFF, +5 = 0xFF
	ld (ix+01fh),c		;10a6   ; +0x1F
	ld (ix+020h),b		;10a9   ; +0x20
	ld a,b			;10ac
	cp 008h		;10ad   ; 8 o mas?
	ret c			;10af
	ld (ix+000h),000h		;10b0   ; se quita: tipo 0
	ld (ix+023h),0ffh		;10b4   ; sin linea
	ld (ix+005h),0ffh		;10b8   ; +5 = 0xFF
	ret			;10bc
distancia2:		; fuera de BATTLE: la posicion del rival (con una vuelta mas si no va en la misma que el jugador) - la del jugador (0xC110..0xC113)
	ld c,(ix+015h)		;10bd   ; la posicion del rival
	ld b,(ix+016h)		;10c0   ; +0x16
	ld e,(ix+017h)		;10c3   ; +0x17
	ld d,(ix+018h)		;10c6   ; +0x18
	ld a,(0c101h)		;10c9   ; las vueltas que le quedan al jugador
	cp (ix+01dh)		;10cc   ; las mismas?
	jr z,resta_jugador		;10cf   ; si: tal cual
	ld hl,(0cc00h)		;10d1   ; si no, + el largo de la pista
	add hl,de			;10d4   ; sumado
	ex de,hl			;10d5   ; en DE
resta_jugador:		; la diferencia
	ld hl,0c5d0h		;10d6
	call guarda4		;10d9
	ld bc,(0c110h)		;10dc   ; la posicion del jugador
	ld de,(0c112h)		;10e0   ; el tramo del jugador
	ld hl,0c5d0h		;10e4
	call resta4		;10e7   ; rival - jugador
	ld (ix+01fh),b		;10ea   ; +0x1F/+0x20: los dos bytes del medio
	ld (ix+020h),e		;10ed
	ret			;10f0
pon_franja:		; +0x21/+0x22 = la posicion lateral y +7 = su franja
	ld l,(ix+01ah)		;10f1   ; la posicion lateral
	ld h,(ix+01bh)		;10f4   ; +0x1B
	ld (ix+021h),l		;10f7   ; a +0x21/+0x22
	ld (ix+022h),h		;10fa   ; +0x22
	call franja		;10fd   ; su franja
	ld (ix+007h),c		;1100   ; a +7
	ret			;1103   ; y vuelve
franja:		; C = un bit por franja de 0x30 de la posicion lateral HL: hacia un lado 0x08, 0x04, 0x02, 0x01; hacia el otro 0x10, 0x20, 0x40, 0x80
	ld a,h			;1104   ; negativa?
	rla			;1105   ; el signo
	ld a,l			;1106   ; la baja
	jr nc,L_110B		;1107   ; positiva?
	neg		;1109   ; sin signo
L_110B:
	ld e,000h		;110b   ; cuantas franjas de 0x30...
	ld b,003h		;110d   ; ...hasta 3
cuenta_franjas:		; una
	sub 030h		;110f
	jr c,elige_bit		;1111
	inc e			;1113
	djnz cuenta_franjas		;1114
elige_bit:		; el bit
	ld b,e			;1116   ; B = cuantas
	ld a,h			;1117   ; el signo
	rla			;1118   ; el signo
	jr c,bit_arriba		;1119   ; negativa: hacia arriba
	ld c,008h		;111b   ; positiva: desde 0x08 hacia abajo
	ld a,e			;111d   ; ninguna: 0x08
	and a			;111e   ; ninguna?
	ret z			;111f   ; 0x08
bit_abajo:		; uno
	srl c		;1120   ; un bit a la derecha
	djnz bit_abajo		;1122   ; B veces
	ret			;1124   ; y vuelve
bit_arriba:		; negativa: desde 0x10 hacia arriba
	ld c,010h		;1125   ; desde 0x10
	ld a,e			;1127   ; cuantas
	and a			;1128   ; ninguna?
	ret z			;1129   ; 0x10
bit_arriba2:		; uno
	sla c		;112a   ; un bit a la izquierda
	djnz bit_arriba2		;112c   ; B veces
	ret			;112e   ; y vuelve
linea_pantalla:		; +0x2D = la linea de antes; +0x23 = 0x38 + 20000 / (distancia + 0x113): la linea de pantalla del rival (perspectiva)
	ld a,(ix+023h)		;112f   ; la de antes
	ld (ix+02dh),a		;1132   ; a +0x2D
	ld e,(ix+01fh)		;1135   ; la distancia
	ld d,(ix+020h)		;1138   ; en DE
	ld hl,00113h		;113b   ; + 0x113
	add hl,de			;113e   ; sumada
	ld b,h			;113f   ; el divisor...
	ld c,l			;1140   ; ...en BC
	ld de,04e20h		;1141   ; 20000...
	call divide		;1144   ; ...entre eso
	ld a,e			;1147   ; + 0x38
	add a,038h		;1148   ; + 0x38
	exx			;114a   ; tambien en D de reserva
	ld d,a			;114b   ; en D'
	exx			;114c   ; otra vez
	ld (ix+023h),a		;114d   ; la linea
	ret			;1150   ; y vuelve
x_pantalla:		; +0x24/+0x25 = 0x82 + lado x escala de su linea (0x11AB) x 0x75 / 65536 + la curva de la carretera en esa linea (tabla 0xD820); fuera de 16-239, +0x25 = 1 (no se ve)
	call escala		;1151   ; la escala de la linea
	ld l,(ix+021h)		;1154   ; la posicion lateral
	ld h,(ix+022h)		;1157   ; en HL
	ld a,h			;115a   ; el signo
	and 080h		;115b   ; el signo
	push af			;115d   ; guardado
	call nz,negativo		;115e   ; sin signo
	ld c,e			;1161   ; C = la escala
	ex de,hl			;1162   ; el lado en DE
	call multiplica		;1163   ; x la escala
	ld d,a			;1166   ; DE = el resultado / 256
	ld e,h			;1167   ; / 256
	ld c,075h		;1168   ; x 0x75
	call multiplica		;116a   ; la multiplicacion
	ld l,h			;116d   ; / 256
	ld h,000h		;116e   ; en HL
	pop af			;1170   ; el signo
	call nz,negativo		;1171   ; con su signo
	push hl			;1174   ; guardado
	ld hl,0d820h		;1175   ; la tabla de la carretera (una palabra por linea)
	exx			;1178   ; la linea...
	ld a,d			;1179   ; la linea (de reserva)
	exx			;117a   ; ...de D'
	sub 040h		;117b   ; la linea - 0x40
	call 08062h		;117d   ; -> carg2 palabra_tabla
	ld a,h			;1180   ; su desplazamiento x 2...
	add hl,hl			;1181   ; x 2
	and 080h		;1182   ; el signo
	ld l,h			;1184   ; la alta...
	ld h,000h		;1185   ; ...en HL
	jr z,L_118B		;1187   ; ...con signo
	ld h,0ffh		;1189   ; negativa
L_118B:
	pop de			;118b   ; el lado
	add hl,de			;118c   ; sumados
	ld de,00082h		;118d   ; + 0x82
	add hl,de			;1190   ; + 0x82
	ld (ix+024h),l		;1191   ; la x de pantalla
	ld (ix+025h),h		;1194   ; +0x25
	ld a,l			;1197   ; por la izquierda?
	cp 010h		;1198
	jr c,no_se_ve		;119a
	cp 0f0h		;119c   ; por la derecha?
	jr nc,no_se_ve		;119e
	xor a			;11a0   ; se ve: 0xC506 = 0
	ld (0c506h),a		;11a1
	ret			;11a4
no_se_ve:		; +0x25 = 1
	ld a,001h		;11a5
	ld (ix+025h),a		;11a7
	ret			;11aa
escala:		; E = la escala de la linea (D de reserva - 0x40): de 0x5390, o con 0xC190 entre 1 y 14, de la tabla de 0x11D8 hasta la linea 0x11EF[0xC190 - 1]
	exx			;11ab   ; la linea
	ld a,d			;11ac   ; D'
	exx			;11ad   ; otra vez
	sub 040h		;11ae   ; - 0x40
	ld b,a			;11b0   ; B = la fila de la tabla
	ld a,(0c190h)		;11b1   ; 0xC190
	and a			;11b4   ; 0?
	jr z,escala_normal		;11b5   ; si: la normal
	cp 00fh		;11b7   ; 14 o menos?
	jr nc,escala_normal		;11b9   ; 15 o mas: la normal
	ld d,a			;11bb   ; D = 0xC190
	dec a			;11bc   ; de 0 a 13
	ld hl,011efh		;11bd   ; hasta que linea
	call 0806bh		;11c0   ; -> carg2 suma_hl
	ld c,(hl)			;11c3   ; la ultima linea
	inc c			;11c4   ; + 1
	call tabla_c190		;11c5   ; la tabla
	ld a,b			;11c8   ; la fila
	cp c			;11c9   ; por debajo?
	jr nc,escala_normal		;11ca   ; si: la normal
	ld b,a			;11cc   ; la fila
	jr lee_escala		;11cd   ; su escala
escala_normal:		; la tabla 0x5390
	ld hl,05390h		;11cf
lee_escala:		; E = byte B de la tabla HL
	ld a,b			;11d2
	call 0806bh		;11d3   ; -> carg2 suma_hl
	ld e,(hl)			;11d6
	ret			;11d7
tabla_c190:		; HL = 0x53D8 (0xC190 < 3), 0x53E4 (< 5), 0x53F9 (< 8) o 0x541C
	ld a,d			;11d8   ; 0xC190
	ld hl,053d8h		;11d9   ; menos de 3
	cp 003h		;11dc
	ret c			;11de
	ld hl,053e4h		;11df   ; menos de 5
	cp 005h		;11e2
	ret c			;11e4
	ld hl,053f9h		;11e5   ; menos de 8
	cp 008h		;11e8
	ret c			;11ea
	ld hl,0541ch		;11eb   ; el resto
	ret			;11ee

; ----------------------------------------------------------------------
; DATOS lineas_c190: 14 bytes: hasta que linea vale la tabla de 0x11D8 para
;   cada 0xC190
;   0x11ef..0x11fd  (14 bytes)
DATA_lineas_c190:
	defb 00bh,00bh,014h,014h,020h,020h,020h,024h,024h,024h,024h,024h,024h,024h	; 11ef  ....   $$$$$$$

; ======================================================================
; CODIGO 0x11fd..0x122c  (47 bytes)
; ======================================================================


pon_29:		; +0x29/+0x2A = la posicion en la pista (+0x17/+0x18), la que mira mira_pista_rival
	ld l,(ix+017h)		;11fd   ; la posicion
	ld h,(ix+018h)		;1200   ; en HL
	ld (ix+029h),l		;1203   ; a +0x29/+0x2A
	ld (ix+02ah),h		;1206   ; +0x2A
	ret			;1209   ; y vuelve
empujon:		; si hay empujon en marcha (+0x33) lo hace; si no y hay uno pedido (+0x32), lo empieza: 8 cuadros, sin maniobra ni giro
	ld a,(ix+033h)		;120a   ; en marcha?
	and a			;120d
	jr nz,empujon_haz		;120e
	ld a,(ix+032h)		;1210   ; pedido?
	and a			;1213
	ret z			;1214
	ld (ix+033h),a		;1215   ; en marcha
	ld a,008h		;1218   ; 8 cuadros
	ld (ix+034h),a		;121a
	xor a			;121d   ; sin maniobra...
	ld (ix+001h),a		;121e
	ld (ix+002h),a		;1221
	ld (ix+009h),a		;1224   ; ...ni giro
	ret			;1227
empujon_haz:		; el empujon +0x33 - 1 de la tabla 0x122C
	dec a			;1228
	call 08075h		;1229   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_empujon: 16 empujones: combinaciones de adelante (0x1291), atras
;   (0x1296), a un lado (0x12A7) y al otro (0x12AE)
;   0x122c..0x124c  (32 bytes)
DATA_tabla_empujon:
	defb 05eh,012h,06bh,012h,073h,012h,059h,012h,059h,012h,073h,012h,05eh,012h,06bh,012h	; 122c  ^.k.s.Y.Y.s.^.k.
	defb 066h,012h,04ch,012h,051h,012h,073h,012h,073h,012h,078h,012h,080h,012h,080h,012h	; 123c  f.L.Q.s.s.x.....

; ======================================================================
; CODIGO 0x124c..0x1371  (293 bytes)
; ======================================================================


emp_adelante:		; adelante
	call adelanta		;124c
	jr emp_cuenta		;124f
emp_adelante_lado:		; adelante y a un lado
	call adelanta		;1251
	call a_un_lado		;1254
	jr emp_cuenta		;1257
emp_lado:		; a un lado
	call a_un_lado		;1259
	jr emp_cuenta		;125c
emp_atras_lado:		; atras y a un lado
	call atrasa		;125e
	call a_un_lado		;1261
	jr emp_cuenta		;1264
emp_atras:		; atras
	call atrasa		;1266
	jr emp_cuenta		;1269
emp_atras_otro:		; atras y al otro lado
	call atrasa		;126b
	call al_otro		;126e
	jr emp_cuenta		;1271
emp_otro:		; al otro lado
	call al_otro		;1273
	jr emp_cuenta		;1276
emp_adelante_otro:		; adelante y al otro lado
	call adelanta		;1278
	call al_otro		;127b
	jr emp_cuenta		;127e
emp_nada:		; nada
	jr emp_cuenta		;1280
emp_cuenta:		; +0x34 - 1; a 0, el empujon se acaba (+0x32 = +0x33 = 0)
	dec (ix+034h)		;1282   ; un cuadro menos
	ld a,(ix+034h)		;1285
	and a			;1288
	ret nz			;1289   ; aun no
	ld (ix+032h),a		;128a   ; se acabo
	ld (ix+033h),a		;128d
	ret			;1290
adelanta:		; la posicion en la pista (+0x16/+0x17) + 0x20
	ld de,00020h		;1291   ; + 0x20
	jr suma_16		;1294   ; a sumar
atrasa:		; - 0x30
	ld de,0ffd0h		;1296   ; - 0x30
suma_16:		; +0x16/+0x17 += DE
	ld l,(ix+016h)		;1299   ; la posicion
	ld h,(ix+017h)		;129c   ; en HL
	add hl,de			;129f   ; + DE
	ld (ix+016h),l		;12a0   ; +0x16
	ld (ix+017h),h		;12a3   ; +0x17
	ret			;12a6   ; y vuelve
a_un_lado:		; la posicion lateral + 0x10 y el bit 5 en +4 (la figura)
	ld de,00010h		;12a7
	ld c,020h		;12aa
	jr empuja_lado		;12ac
al_otro:		; - 0x10 y el bit 6 en +4
	ld c,040h		;12ae
	ld de,0fff0h		;12b0
empuja_lado:		; +0x1A/+0x1B += DE, +4 or C y el tope
	ld l,(ix+01ah)		;12b3   ; el lado
	ld h,(ix+01bh)		;12b6   ; en HL
	add hl,de			;12b9   ; + DE
	ld (ix+01ah),l		;12ba   ; +0x1A
	ld (ix+01bh),h		;12bd   ; +0x1B
	ld a,(ix+004h)		;12c0   ; la figura...
	or c			;12c3   ; ...con el bit de C
	ld (ix+004h),a		;12c4   ; guardado
	call tope_lado		;12c7   ; entre -0xA0 y 0xA0
	ret			;12ca   ; y vuelve
figura:		; +4 = el tamano segun la linea (0x12DC) + el giro (0x1313)
	call tamano		;12cb   ; el tamano
	ld (ix+004h),b		;12ce   ; el tamano
	call giro		;12d1   ; el giro
	ld a,(ix+004h)		;12d4   ; la figura
	add a,c			;12d7   ; + el giro
	ld (ix+004h),a		;12d8   ; guardada
	ret			;12db   ; y vuelve
tamano:		; B = 0 (linea >= 0x70), 1 (>= 0x60), 2 (>= 0x54), 3 (>= 0x48) o 4: mas pequeno cuanto mas lejos; con 0xC190 entre 4 y 14, solo hasta 2
	ld a,(0c190h)		;12dc   ; 0xC190
	cp 004h		;12df   ; menos de 4?
	jr c,tamano5		;12e1   ; si: de 0 a 4
	cp 00fh		;12e3   ; menos de 15?
	jr c,tamano3		;12e5   ; si: de 0 a 2
tamano5:		; B de 0 a 4 por la linea
	ld a,(ix+023h)		;12e7   ; la linea de pantalla
	ld b,000h		;12ea   ; 0
	cp 070h		;12ec   ; muy abajo: 0
	ret nc			;12ee   ; si
	ld b,001h		;12ef   ; 1
	cp 060h		;12f1   ; 1
	ret nc			;12f3   ; si
	ld b,002h		;12f4   ; 2
	cp 054h		;12f6   ; 2
	ret nc			;12f8   ; si
	ld b,003h		;12f9   ; 3
	cp 048h		;12fb   ; 3
	ret nc			;12fd   ; si
	ld b,004h		;12fe   ; 4: el mas pequeno
	ret			;1300   ; y vuelve
tamano3:		; solo 0, 1 o 2
	ld a,(ix+023h)		;1301   ; la linea
	ld b,000h		;1304   ; 0
	cp 070h		;1306   ; 0
	ret nc			;1308   ; si
	ld b,001h		;1309   ; 1
	cp 060h		;130b   ; 1
	ret nc			;130d   ; si
	ld b,002h		;130e   ; 2
	cp 054h		;1310   ; 2 como mucho
	ret			;1312   ; y vuelve
giro:		; C = 0x10 o 0x20 (hacia un lado u otro) segun la curva de la pista bajo el rival (+0x2C) o bajo el jugador (0xC507), o segun lo lejos que esta de la x del jugador (0xC408); 0 de frente
	ld c,000h		;1313
	ld a,(ix+033h)		;1315   ; con empujon (menos el 15), sin giro
	and a			;1318
	jr z,L_131E		;1319
	cp 00fh		;131b
	ret c			;131d
L_131E:
	ld a,(ix+02ch)		;131e   ; la pista bajo el rival
	ld b,a			;1321
	and 0c0h		;1322   ; curva?
	jr nz,giro_fuerte		;1324
	ld a,b			;1326
	and 01fh		;1327   ; poca?
	cp 004h		;1329
	jr c,giro_x		;132b
	ld a,(0c507h)		;132d   ; la del jugador
	ld b,a			;1330
	and 0c0h		;1331
	jr nz,giro_curva		;1333
giro_x:		; si la x del rival esta a 24 o mas de la del jugador (0xC408): 0x10 o 0x20 segun el lado de la pantalla
	ld a,(0c408h)		;1335   ; la x del jugador
	ld d,(ix+024h)		;1338   ; la del rival
	ld e,d			;133b
	cp d			;133c   ; cual es mayor?
	jr nc,L_1342		;133d   ; A
	ld b,a			;133f   ; si no, se cambian
	ld a,d			;1340   ; el mayor
	ld d,b			;1341   ; el menor
L_1342:
	sub d			;1342   ; la diferencia
	cp 018h		;1343   ; menos de 24: de frente
	ret c			;1345   ; si
	ld a,e			;1346
	cp 080h		;1347   ; a la izquierda o la derecha de la pantalla
	set 4,c		;1349
	jr nc,L_134F		;134b
	sla c		;134d   ; 0x20
L_134F:
	ret			;134f   ; y vuelve
giro_curva:		; 0x10 o 0x20 segun el bit 7 de A
	set 4,c		;1350   ; 0x10
	rla			;1352   ; el bit 7 de A
	ret c			;1353   ; 0x10
	sla c		;1354   ; 0x20
	ret			;1356   ; y vuelve
giro_fuerte:		; con mucha curva (5 bits >= 7), 0x20 mas
	call giro_curva		;1357   ; hacia un lado
	ld a,b			;135a   ; cuanta curva
	and 01fh		;135b   ; 5 bits
	cp 007h		;135d   ; 7 o mas?
	ret c			;135f   ; no: tal cual
	ld a,c			;1360   ; + 0x20
	add a,010h		;1361   ; + 0x10...
	add a,010h		;1363   ; ...+ 0x10
	ld c,a			;1365   ; guardado
	ret			;1366   ; y vuelve
por_tipo:		; lo de cada tipo de rival (1-4) de la tabla 0x1371
	ld a,(ix+000h)		;1367   ; el tipo
	cp 005h		;136a   ; 5 o mas?
	ret nc			;136c   ; si: nada
	dec a			;136d   ; de 0 a 3
	call 08075h		;136e   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_tipos: 1 = 0x1379, 2 = 0x13B2, 3 y 4 = nada
;   0x1371..0x1379  (8 bytes)
DATA_tabla_tipos:
	defb 079h,013h,0b2h,013h,0d7h,013h,0d8h,013h	; 1371  y.......

; ======================================================================
; CODIGO 0x1379..0x143a  (193 bytes)
; ======================================================================


tipo_1:		; si esta a menos de 32 lineas del jugador (0xC407) 48 cuadros seguidos, +0x3A = 3 (va mas despacio); lejos 16 cuadros, vuelve a 0
	ld a,(0c407h)		;1379   ; la linea del jugador
	sub (ix+023h)		;137c   ; menos la del rival
	bit 7,a		;137f   ; negativa?
	jr z,L_1385		;1381   ; no
	neg		;1383   ; sin signo
L_1385:
	cp 020h		;1385   ; cerca?
	jr c,cerca		;1387   ; si
	ld a,(ix+038h)		;1389   ; lejos: un cuadro mas
	inc a			;138c   ; + 1
	cp 010h		;138d   ; 16?
	jr c,pon_38		;138f   ; aun no
	xor a			;1391   ; 16: se olvida
	ld (ix+039h),a		;1392   ; +0x39 = 0...
	ld (ix+03ah),a		;1395   ; ...y +0x3A = 0
pon_38:		; +0x38
	ld (ix+038h),a		;1398   ; la cuenta
	ret			;139b   ; y vuelve
cerca:		; un cuadro mas cerca; a 48, +0x3A = 3
	ld a,(ix+039h)		;139c   ; la cuenta
	inc a			;139f   ; + 1
	cp 030h		;13a0   ; 48?
	jr c,pon_39		;13a2   ; aun no
	ld a,003h		;13a4   ; +0x3A = 3
	ld (ix+03ah),a		;13a6   ; guardado
	xor a			;13a9   ; la cuenta a 0
pon_39:		; +0x39 y +0x38 = 0
	ld (ix+039h),a		;13aa   ; +0x39
	xor a			;13ad   ; 0...
	ld (ix+038h),a		;13ae   ; ...a +0x38
	ret			;13b1   ; y vuelve
tipo_2:		; +0x3A = 1 (va mas despacio) si hay dos rivales y el otro esta mas arriba en la pantalla
	ld c,000h		;13b2   ; C = 0
	ld a,(0c512h)		;13b4   ; un solo rival?
	cp 001h		;13b7   ; 1?
	jr z,pon_3a		;13b9   ; si: +0x3A = 0
	ld hl,0c590h		;13bb   ; el otro
	ld a,(0c550h)		;13be   ; el primer rival
	cp 002h		;13c1   ; es el 2?
	jr nz,L_13C8		;13c3   ; no: el otro es 0xC590
	ld hl,0c550h		;13c5   ; el primer rival
L_13C8:
	ld de,00023h		;13c8   ; + 0x23...
	add hl,de			;13cb   ; ...la linea del otro
	ld a,(hl)			;13cc   ; su linea
	cp (ix+023h)		;13cd   ; igual o mas abajo que la de este?
	jr nc,pon_3a		;13d0   ; si: 0
	inc c			;13d2   ; si no: 1
pon_3a:		; +0x3A
	ld (ix+03ah),c		;13d3   ; +0x3A
	ret			;13d6   ; y vuelve
tipo_3:		; nada
	ret			;13d7   ; y vuelve
tipo_4:		; nada
	ret			;13d8   ; y vuelve
battle_otro:		; en BATTLE, el coche del otro MSX en 0xC550 con lo que llega por el cable (0xC1E0-0xC1E5): tipo, posicion, lado y figura; luego los dibujos
	ld a,(0c047h)		;13d9   ; BATTLE?
	cp 003h		;13dc
	jr nz,$+108		;13de
	ld a,(0c1e0h)		;13e0   ; 0xC1E0 = 15...
	sub 00fh		;13e3
	jr z,L_13EA		;13e5
	ld a,(0c09dh)		;13e7   ; ...si no, 0xC09D
L_13EA:
	ld (0c550h),a		;13ea   ; el tipo
	ld a,(0c1e1h)		;13ed   ; la posicion...
	ld hl,(0c1e2h)		;13f0
	add a,040h		;13f3   ; ...+ 0x40
	jr nc,L_13F8		;13f5
	inc hl			;13f7
L_13F8:
	ld (0c566h),a		;13f8   ; en +0x16..+0x18
	ld (0c567h),hl		;13fb
	ld a,(0c1e4h)		;13fe   ; el lado: (0xC1E4 - 0x80) x 3
	sub 080h		;1401
	ld h,000h		;1403
	jr nc,L_1408		;1405
	dec h			;1407
L_1408:
	ld l,a			;1408
	ld e,l			;1409
	ld d,h			;140a
	add hl,hl			;140b
	add hl,de			;140c
	ld (0c571h),hl		;140d   ; en +0x21/+0x22
	ld ix,0c550h		;1410   ; el coche del otro
	call distancia		;1414   ; la distancia
	ld a,(ix+000h)		;1417
	and a			;141a
	ret z			;141b
	call linea_pantalla		;141c   ; la linea
	call x_pantalla		;141f   ; la x
	call tamano		;1422   ; el tamano
	ld a,(0c1e5h)		;1425   ; la figura de 0xC1E5...
	ld hl,0143ah		;1428
	call 0806bh		;142b   ; -> carg2 suma_hl
	ld a,(hl)			;142e   ; ...con el tamano
	or b			;142f
	ld (ix+004h),a		;1430
	call se_ve		;1433   ; se ve?
	call dibuja_rivales		;1436   ; los dibujos
	ret			;1439

; ----------------------------------------------------------------------
; DATOS figuras_battle: la parte de la figura para cada valor de 0xC1E5
;   0x143a..0x144a  (16 bytes)
DATA_figuras_battle:
	defb 000h,010h,020h,030h,040h,030h,040h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; 143a  .. 0@0@0........

; ======================================================================
; CODIGO 0x144a..0x1570  (294 bytes)
; ======================================================================


dibuja_rivales:		; los dibujos de los dos rivales (0xC505 = 0 y 1)
	ld ix,0c550h		;144a   ; el primer rival
	ld b,000h		;144e   ; el 0
	call dibuja_rival		;1450   ; el primero
	ld ix,0c590h		;1453   ; el segundo rival
	ld b,001h		;1457   ; el 1
dibuja_rival:		; la figura, su dibujo si ha cambiado y sus sprites
	ld hl,0c505h		;1459   ; 0xC505 = cual
	ld (hl),b			;145c   ; 0xC505
	call num_figura		;145d   ; la figura
	call cambia_dibujo		;1460   ; su dibujo
	call pon_sprites		;1463   ; sus sprites
	ret			;1466   ; y vuelve
num_figura:		; +5 = la figura de antes; +0x2B = (+4 and 15) x 5 + (+4 / 16): la de ahora
	ld a,(ix+004h)		;1467   ; +4: tamano (bits 0-3) y giro (bits 4-7)
	ld b,a			;146a   ; guardado
	and 00fh		;146b   ; el tamano...
	ld c,a			;146d   ; guardado
	add a,a			;146e   ; ...x 5
	add a,a			;146f   ; x 4...
	add a,c			;1470   ; ...+ 1: x 5
	ld c,a			;1471   ; en C
	ld a,b			;1472   ; el giro...
	rra			;1473   ; / 16
	rra			;1474
	rra			;1475
	rra			;1476
	and 00fh		;1477   ; de 0 a 15
	add a,c			;1479   ; ...+
	ld c,(ix+02bh)		;147a   ; la de antes
	ld (ix+005h),c		;147d   ; a +5
	ld (ix+02bh),a		;1480   ; la de ahora
	ret			;1483   ; y vuelve
cambia_dibujo:		; si la figura ha cambiado, pinta sus dos partes (tiras de 64 x 1 y de 32 x 1 de las tablas de su tipo) donde van los dibujos de este rival
	ld a,(ix+000h)		;1484   ; activo?
	and a			;1487   ; 0?
	ret z			;1488   ; si: nada
	dec a			;1489   ; el tipo - 1
	ld c,a			;148a   ; en C
	ld a,(ix+005h)		;148b   ; la de antes
	cp (ix+02bh)		;148e   ; la misma: nada
	ret z			;1491   ; la misma: nada
	call donde_grande		;1492   ; donde (0x48C9[0xC505])
	push hl			;1495   ; a salvo
	ld a,c			;1496   ; el tipo - 1
	call lista_grande		;1497   ; la lista de la parte grande
	pop de			;149a   ; a donde
	call tiras_64		;149b   ; tiras de 64 x 1
	ld a,(ix+000h)		;149e   ; el tipo - 1
	dec a			;14a1   ; - 1
	ld c,a			;14a2   ; en C
	call donde_pequena		;14a3   ; donde la otra (0x48CD[0xC505])
	push hl			;14a6   ; a salvo
	ld a,c			;14a7   ; el tipo - 1
	call lista_pequena		;14a8   ; la lista de la parte pequena
	pop de			;14ab   ; a donde
	call tiras_32		;14ac   ; tiras de 32 x 1
	ret			;14af   ; y vuelve
lista_grande:		; HL = 0x48D5[tipo - 1][figura]
	ld hl,048d5h		;14b0
	call palabra_a		;14b3
	ld a,(ix+02bh)		;14b6
	jr palabra_a		;14b9
lista_pequena:		; HL = 0x48E5[tipo - 1][figura]
	ld hl,048e5h		;14bb
	call palabra_a		;14be
	ld a,(ix+02bh)		;14c1
	jr palabra_a		;14c4
donde_grande:		; HL = 0x48C9[0xC505]
	ld a,(0c505h)		;14c6
	ld hl,048c9h		;14c9
	jr palabra_a		;14cc
donde_pequena:		; HL = 0x48CD[0xC505]
	ld a,(0c505h)		;14ce
	ld hl,048cdh		;14d1
	jr palabra_a		;14d4
lista_sprites:		; HL = 0x48F5[tipo - 1][figura]
	ld a,(ix+000h)		;14d6   ; el tipo
	dec a			;14d9   ; - 1
	ld hl,048f5h		;14da   ; la tabla
	call palabra_a		;14dd   ; la de su tipo
	ld a,(ix+02bh)		;14e0   ; la figura
	jr palabra_a		;14e3   ; la de su figura
donde_sprites:		; HL = 0x48D1[0xC505]
	ld a,(0c505h)		;14e5
	ld hl,048d1h		;14e8
	jr palabra_a		;14eb
palabra_a:		; HL = palabra A de la tabla HL
	add a,a			;14ed   ; x 2
	call 0806bh		;14ee   ; -> carg2 suma_hl | + la tabla
	ld e,(hl)			;14f1   ; la palabra
	inc hl			;14f2
	ld d,(hl)			;14f3
	ex de,hl			;14f4   ; en HL
	ret			;14f5
pon_sprites:		; si se ve (+3), sus sprites: (dy, dx) de la lista + (linea, x) del rival en la tabla de atributos de 4 en 4
	ld a,(ix+000h)		;14f6   ; activo?
	and a			;14f9   ; 0?
	ret z			;14fa   ; si: nada
	ld a,(ix+003h)		;14fb   ; se ve?
	and a			;14fe   ; 0?
	ret z			;14ff   ; si: nada
	call lista_sprites		;1500   ; la lista
	ld b,(hl)			;1503   ; cuantos
	inc hl			;1504   ; el primero
	push hl			;1505   ; a salvo
	call donde_sprites		;1506   ; la tabla de atributos
	pop de			;1509   ; la lista en DE
sprite_sig:		; uno: Y = dy + linea, X = dx + x
	ld a,(de)			;150a   ; dy
	add a,(ix+023h)		;150b   ; + la linea
	ld (hl),a			;150e   ; Y
	inc hl			;150f   ; X
	inc de			;1510   ; el siguiente
	ld a,(de)			;1511   ; dx
	add a,(ix+024h)		;1512   ; + la x
	ld (hl),a			;1515   ; X
	inc hl			;1516   ; sin tocar el dibujo...
	inc hl			;1517   ; 4 bytes por sprite
	inc hl			;1518   ; ...ni el cuarto byte
	inc de			;1519   ; el siguiente
	djnz sprite_sig		;151a   ; los demas
	ret			;151c   ; y vuelve
tiras_64:		; copia las n tiras de 64 x 1 de la lista HL: el byte de cabecera da la pagina (bits 4-5) y la base de origen (bits 6-7, tabla 0x1570); cada byte, la fila de origen y la de destino
	ld a,(hl)			;151d   ; la cabecera
	rrca			;151e   ; bits 4-7...
	rrca			;151f
	rrca			;1520
	rrca			;1521
	ld c,a			;1522   ; guardado
	and 003h		;1523   ; ...pagina (bits 4-5)
	or 004h		;1525   ; + 4
	ld (0c081h),a		;1527   ; 0xC081 = 4 + pagina
	ld a,c			;152a   ; bits 6-7...
	rrca			;152b   ; / 4
	rrca			;152c
	and 003h		;152d   ; ...la base
	exx			;152f   ; HL a salvo
	ld hl,01570h		;1530   ; la base de origen
	call palabra_a		;1533   ; la de su numero
	ex de,hl			;1536   ; DE = la base
	exx			;1537   ; HL otra vez
	ld a,(hl)			;1538   ; bits 0-3...
	and 00fh		;1539   ; bits 0-3
	ld (0c503h),a		;153b   ; n tiras
	ld b,a			;153e   ; en B
tira_64:		; una tira
	inc hl			;153f   ; la siguiente
	push bc			;1540   ; a salvo
	push hl			;1541   ; la lista
	push de			;1542   ; la base de origen
	ld a,(hl)			;1543   ; la fila de origen
	exx			;1544   ; a los otros
	call fila_64		;1545   ; la fila de origen
	add hl,de			;1548   ; + la base
	push hl			;1549   ; a salvo
	exx			;154a   ; otra vez
	ld a,(0c503h)		;154b   ; la de destino: n - las que faltan
	sub b			;154e   ; - las que faltan
	call fila_64		;154f   ; la de destino
	add hl,de			;1552   ; + la base de destino
	ex de,hl			;1553   ; en DE
	pop hl			;1554   ; HL = origen
	ld a,(0c081h)		;1555   ; las paginas
	ld bc,04001h		;1558   ; 64 x 1
	call 082afh		;155b   ; -> carg2 copia | copia
	pop de			;155e   ; la base
	pop hl			;155f   ; la lista
	pop bc			;1560   ; la cuenta
	djnz tira_64		;1561   ; las n
	ret			;1563   ; y vuelve
fila_64:		; HL = posicion de la fila A en 64 de ancho
	ld c,a			;1564   ; la fila...
	rrca			;1565   ; ...los bits 0-1 x 64
	rrca			;1566
	and 0c0h		;1567   ; bits 6-7
	ld h,a			;1569   ; H
	ld l,c			;156a   ; la fila / 4
	srl l		;156b   ; / 2...
	srl l		;156d   ; ...y / 4
	ret			;156f   ; y vuelve

; ----------------------------------------------------------------------
; DATOS bases_64: x de origen 0, 64, 192 y 128
;   0x1570..0x1578  (8 bytes)
DATA_bases_64:
	defb 000h,000h,040h,000h,0c0h,000h,080h,000h	; 1570  ..@.....

; ======================================================================
; CODIGO 0x1578..0x15ce  (86 bytes)
; ======================================================================


tiras_32:		; lo mismo con tiras de 32 x 1 (tabla 0x15CE)
	ld a,(hl)			;1578   ; la cabecera
	rrca			;1579   ; bits 4-7...
	rrca			;157a   ; rotado
	rrca			;157b   ; rotado
	rrca			;157c   ; rotado
	ld c,a			;157d   ; guardado
	and 003h		;157e   ; ...pagina (bits 4-5)
	or 004h		;1580   ; + 4
	ld (0c081h),a		;1582   ; 0xC081 = 4 + pagina
	ld a,c			;1585   ; bits 6-7...
	rrca			;1586   ; / 4
	rrca			;1587   ; / 4
	and 003h		;1588   ; ...la base
	exx			;158a   ; HL a salvo
	ld hl,015ceh		;158b   ; la base de origen
	call palabra_a		;158e   ; la de su numero
	ex de,hl			;1591   ; DE = la base
	exx			;1592   ; HL otra vez
	ld a,(hl)			;1593   ; bits 0-3...
	and 00fh		;1594   ; bits 0-3
	ld (0c503h),a		;1596   ; n tiras
	ld b,a			;1599   ; en B
tira_32:		; una tira
	inc hl			;159a   ; la siguiente
	push bc			;159b   ; a salvo
	push hl			;159c   ; la lista
	push de			;159d   ; la base de destino
	ld a,(hl)			;159e   ; la fila de origen
	exx			;159f   ; la base de origen
	call fila_32		;15a0   ; su posicion
	add hl,de			;15a3   ; + la base
	push hl			;15a4   ; a salvo
	exx			;15a5   ; otra vez
	ld a,(0c503h)		;15a6   ; la de destino: n - las que faltan
	sub b			;15a9   ; - las que faltan
	call fila_32		;15aa   ; su posicion
	add hl,de			;15ad   ; + la base de destino
	ex de,hl			;15ae   ; en DE
	pop hl			;15af   ; HL = origen, DE = destino
	ld a,(0c081h)		;15b0   ; las paginas
	ld bc,02001h		;15b3   ; 32 x 1
	call 082afh		;15b6   ; -> carg2 copia
	pop de			;15b9   ; la base
	pop hl			;15ba   ; la lista
	pop bc			;15bb   ; la cuenta
	djnz tira_32		;15bc   ; las n
	ret			;15be   ; y vuelve
fila_32:		; HL = posicion de la fila A en 32 de ancho
	ld l,a			;15bf   ; la fila
	rrca			;15c0   ; los bits 0-2 x 32
	rrca			;15c1   ; rotada
	rrca			;15c2   ; rotada
	and 0e0h		;15c3   ; bits 5-7
	ld h,a			;15c5   ; H
	ld a,l			;15c6   ; la fila / 8
	rra			;15c7   ; / 2
	rra			;15c8   ; / 4
	rra			;15c9   ; / 8
	and 01fh		;15ca   ; de 0 a 31
	ld l,a			;15cc   ; L
	ret			;15cd   ; y vuelve

; ----------------------------------------------------------------------
; DATOS bases_32: x de origen 128, 160, 224 y 160
;   0x15ce..0x15d6  (8 bytes)
DATA_bases_32:
	defb 080h,000h,0a0h,000h,0e0h,000h,0a0h,000h	; 15ce  ........

; ======================================================================
; CODIGO 0x15d6..0x164b  (117 bytes)
; ======================================================================


se_ve:		; si el rival se ve (+3) segun 0xC190 (las cuestas o lo que tape) y su linea; con 0xC190 = 0, 15 o 28 en adelante, solo la linea (0x167A)
	ld a,(0c190h)		;15d6   ; 0xC190
	ld d,a			;15d9   ; guardado
	and a			;15da   ; 0?
	jp z,por_linea		;15db   ; sin evento: solo la linea
	cp 01ch		;15de   ; 28 o mas: solo la linea
	jp nc,por_linea		;15e0
	cp 00fh		;15e3   ; 15?
	jp z,por_linea		;15e5   ; si: solo la linea
	jr c,tapa_c		;15e8   ; 1-14
	cp 017h		;15ea   ; 23 o mas?
	jr c,tapa_a		;15ec   ; si: de 16 a 22
	jr tapa_b		;15ee   ; 23-27
tapa_a:		; 0xC190 de 16 a 22: tapado por debajo de la linea de 0x1705
	call por_linea		;15f0   ; por la linea
	ret nc			;15f3   ; no se ve
	ld a,d			;15f4   ; 0xC190 - 16
	sub 010h		;15f5   ; - 16
	ld hl,01705h		;15f7   ; la tabla de lineas
	call 0806bh		;15fa   ; -> carg2 suma_hl
	ld a,(hl)			;15fd   ; la linea que tapa
	jp mira_linea		;15fe   ; por encima?
tapa_b:		; 0xC190 de 23 a 27: la pareja de 0x170C (0xFF = nada) y la linea sube
	call por_linea		;1601   ; por la linea
	ret nc			;1604   ; no se ve
	ld a,d			;1605   ; 0xC190 - 23
	sub 017h		;1606   ; - 23
	ld hl,0170ch		;1608   ; la tabla de parejas
	add a,a			;160b   ; x 2
	call 0806bh		;160c   ; -> carg2 suma_hl
	ld c,(hl)			;160f   ; C
	inc hl			;1610   ; el siguiente
	ld b,(hl)			;1611   ; B
	ld a,c			;1612   ; C
	cp 0ffh		;1613   ; 0xFF: nada
	ret z			;1615   ; si: tal cual
	call mira_linea		;1616   ; por encima?
	ret c			;1619   ; si: no se ve
	ld a,b			;161a   ; B contra la linea
	ld e,(ix+023h)		;161b   ; su linea
	cp e			;161e   ; B < linea?
	jr c,$+86		;161f   ; si: se ve tal cual
	ld a,c			;1621   ; la linea sube C - B
	sub b			;1622   ; - B
	add a,e			;1623   ; + la linea
	ld (ix+023h),a		;1624   ; la linea nueva
	ld a,001h		;1627   ; se ve
	jr $+77		;1629   ; a guardarlo
tapa_c:		; 0xC190 de 1 a 14: la pareja de 0x16E9
	ld a,d			;162b   ; 0xC190
	add a,a			;162c   ; x 2
	ld hl,016e9h		;162d   ; la tabla de parejas
	call 0806bh		;1630   ; -> carg2 suma_hl
	ld c,(hl)			;1633   ; C
	inc hl			;1634   ; el siguiente
	ld b,(hl)			;1635   ; B
	ld a,c			;1636   ; C
	call mira_linea		;1637   ; por encima?
	jr c,$+64		;163a   ; si: no se ve
	ld a,001h		;163c   ; se ve
	ld (ix+003h),a		;163e   ; +3 = 1
	ld a,(ix+023h)		;1641   ; la linea...
	ld (0c525h),a		;1644   ; ...en 0xC525
	ld e,a			;1647   ; en E
	sub c			;1648   ; - C
	jr $+49		;1649   ; a seguir

; ----------------------------------------------------------------------
; DATOS resto: codigo que nadie ejecuta (empieza con un ret)
;   0x164b..0x1671  (38 bytes)
DATA_164B:
	defb 0c9h,0ddh,07eh,014h,0d6h,002h,0ddh,077h,014h,0c9h,03ah,025h,0c5h,0cdh,064h,016h	; 164b  ..~....w..:%..d.
	defb 047h,03ah,026h,0c5h,0cdh,064h,016h,090h,0c9h,0d6h,040h,011h,020h,0d8h,06fh,026h	; 165b  G:&..d....@. .o&
	defb 000h,029h,019h,023h,07eh,0c9h	; 166b

; ======================================================================
; CODIGO 0x1671..0x16d1  (96 bytes)
; ======================================================================


mira_linea:		; acarreo si A < la linea del rival
	cp (ix+023h)		;1671   ; A < la linea?
	ret c			;1674   ; si: acarreo
oculto:		; +3 = 0
	xor a			;1675   ; 0
pon_3:		; +3 = A
	ld (ix+003h),a		;1676   ; +3
	ret			;1679   ; y vuelve
por_linea:		; por la linea: por encima de 0x41 se ha ido por delante; desde 0x80 ha pasado por detras (efecto 0x19); en los dos casos el rival se quita; si no, se ve si su x esta en pantalla
	ld c,001h		;167a   ; C = 1 si la x esta en pantalla
	ld a,(ix+025h)		;167c   ; la x de pantalla (alta)
	and a			;167f   ; 0?
	jr z,L_1683		;1680   ; si: dentro
	dec c			;1682   ; fuera: C = 0
L_1683:
	ld a,(ix+023h)		;1683   ; la linea
	ld b,001h		;1686   ; B = 1
	cp 042h		;1688   ; por encima de 0x42?
	jr c,lejos_o_no		;168a   ; si
	cp 080h		;168c   ; por debajo de 0x80?
	jr c,en_vista		;168e   ; si: se ve
	ld a,019h		;1690   ; efecto 0x19 de la musica
	call 09003h		;1692   ; -> son2fm entrada_pide o son2 entrada_pide
	jr quita		;1695   ; se quita
en_vista:		; se ve
	jr pon_visible		;1697   ; se ve
lejos_o_no:		; 0x41: no se ve; por encima, se quita
	cp 041h		;1699   ; 0x41 o mas?
	ld b,000h		;169b   ; B = 0
	jr nc,pon_visible		;169d   ; si: no se ve
quita:		; D = 0 (por delante) o 1 (por detras); si tenia entrada (+0x35), 0xC527 = 0 y 0x16C0; tipo = 0 y 0xC512 - 1
	ld d,000h		;169f   ; D = 0: por delante
	jr c,quita_entrada		;16a1   ; con entrada
	inc d			;16a3   ; D = 1: por detras
quita_entrada:		; si tenia entrada (+0x35): 0xC527 = 0 y cuenta_entradas
	ld a,(ix+035h)		;16a4   ; su entrada
	and a			;16a7
	jr z,quita2		;16a8
	xor a			;16aa
	ld (0c527h),a		;16ab   ; 0xC527 = 0
	call cuenta_entradas		;16ae
quita2:		; tipo = 0 y un rival menos
	xor a			;16b1   ; 0...
	ld (ix+000h),a		;16b2   ; ...el tipo: libre
	ld hl,0c512h		;16b5   ; los que hay...
	dec (hl)			;16b8   ; ...uno menos
pon_visible:		; +3 = B and C; acarreo si se ve
	ld a,b			;16b9   ; B...
	and c			;16ba   ; ...y C
	ld (ix+003h),a		;16bb   ; +3
	rra			;16be   ; al acarreo
	ret			;16bf   ; y vuelve
cuenta_entradas:		; por delante: si +0x37 no es 0, 0xC53B + 1
	ld a,d			;16c0   ; por delante o por detras
	and a			;16c1
	jr nz,$+26		;16c2   ; por detras: 0x16DC
	ld a,(ix+037h)		;16c4   ; +0x37
	and a			;16c7
	ret z			;16c8
	ld a,(0c53bh)		;16c9   ; 0xC53B + 1
	inc a			;16cc
	ld (0c53bh),a		;16cd
	ret			;16d0

; ----------------------------------------------------------------------
; DATOS resto2: codigo que nadie ejecuta
;   0x16d1..0x16dc  (11 bytes)
DATA_16D1:
	defb 011h,03dh,0c5h,03dh,06fh,026h,000h,029h,029h,019h,0c9h	; 16d1  .=.=o&.))..

; ======================================================================
; CODIGO 0x16dc..0x16e9  (13 bytes)
; ======================================================================


cuenta_entradas2:		; si +0x37 es 0, 0xC53B - 1 (nadie salta aqui: el jr nz de 0x16C2 si)
	ld a,(ix+037h)		;16dc   ; +0x37
	and a			;16df   ; 0?
	ret nz			;16e0
	ld a,(0c53bh)		;16e1   ; 0xC53B - 1
	dec a			;16e4   ; - 1
	ld (0c53bh),a		;16e5   ; guardado
	ret			;16e8   ; y vuelve

; ----------------------------------------------------------------------
; DATOS tablas_tapa: parejas por 0xC190 de 1 a 14 (0x16E9), lineas de 16 a 22
;   (0x1705) y parejas de 23 a 27 (0x170C)
;   0x16e9..0x171c  (51 bytes)
DATA_tablas_tapa:
	defb 048h,002h,04bh,002h,050h,003h,054h,003h,058h,004h,05bh,004h,060h,005h,064h,005h	; 16e9  H.K.P.T.X.[.`.d.
	defb 064h,005h,064h,005h,064h,005h,064h,005h,064h,005h,064h,005h,044h,048h,049h,04fh	; 16f9  d.d.d.d.d.d.DHIO
	defb 052h,054h,058h,05bh,044h,05bh,047h,05bh,04bh,05bh,04fh,05ch,054h,05ch,054h,05ch	; 1709  RTX[D[G[K[O\T\T\
	defb 054h,05eh,05ah	; 1719

; ======================================================================
; CODIGO 0x171c..0x17d8  (188 bytes)
; ======================================================================


adelantamiento:		; si el rival pasa de la linea 0xC407 o mas abajo a quedar por encima de la 0xC402, puesto + 1 (le adelantan); si pasa de encima de la 0xC407 a la 0xC402 o mas abajo, puesto - 1 (adelanta)
	call sin_linea		;171c   ; sin linea de antes, nada
	ret c			;171f   ; si: nada
	ld a,(0c402h)		;1720   ; la linea de arriba
	ld d,a			;1723   ; en D
	ld a,(0c407h)		;1724   ; la de abajo
	ld e,a			;1727   ; en E
	ld a,(ix+023h)		;1728   ; ahora...
	cp d			;172b   ; por encima de la de arriba?
	jr c,le_adelantan		;172c   ; si: le adelantan
	ld a,(ix+02dh)		;172e   ; ...y antes
	cp e			;1731   ; antes, por encima de la de abajo?
	ret nc			;1732   ; no: nada
	ld a,001h		;1733   ; el jugador adelanta: puesto - 1
	jp cambia_puesto		;1735
le_adelantan:		; antes abajo y ahora arriba: puesto + 1
	ld a,(ix+02dh)		;1738   ; antes...
	cp e			;173b   ; ...por debajo de la de abajo?
	ret c			;173c   ; no: nada
	xor a			;173d   ; A = 0
	jp cambia_puesto		;173e
sin_linea:		; acarreo si no hay linea de antes (+0x2D = 0xFF) o el tipo es 5 o mas; C = +0x35
	ld a,(ix+02dh)		;1741   ; sin linea de antes (0xFF)
	add a,001h		;1744   ; + 1
	ret c			;1746   ; 0xFF: acarreo
	ld c,000h		;1747   ; C = 0
	ld a,(ix+000h)		;1749   ; el tipo
	and a			;174c   ; 0?
	jr z,da_vuelta2		;174d   ; si: sin acarreo
	cp 005h		;174f   ; 5 o mas
	ret nc			;1751   ; si: acarreo
	ld c,(ix+035h)		;1752   ; su entrada
da_vuelta2:		; ccf
	ccf			;1755
	ret			;1756
mira_puesto:		; al cambiar el puesto (0xC103 contra 0xC52C): al llegar al 1, 0xC52F + 1; del 3 al 2, 0xC52A = 2; del 1 al 2, 0xC52B = 1 y 0xC52E = 0; del 2 al 3, 0xC52A = 1. Sin cambio, cada 256 cuadros 0xC52B sube (0xC52A = 1) o baja (2)
	ld hl,0c52ch		;1757   ; el puesto de antes
	ld a,(0c103h)		;175a   ; el de ahora
	ld b,(hl)			;175d
	cp b			;175e   ; el mismo?
	jr z,cada_256		;175f
	ld (hl),a			;1761   ; se guarda
	ld hl,0c52ah		;1762   ; 0xC52A = 0
	ld (hl),000h		;1765
	cp 001h		;1767   ; al 1?
	jr z,al_1		;1769
	cp 002h		;176b   ; al 2?
	jr z,al_2		;176d
	cp 003h		;176f   ; al 3?
	ret nz			;1771
	ld a,b			;1772   ; desde el 2...
	cp 002h		;1773
	ret nz			;1775
	dec a			;1776   ; ...0xC52A = 1
	ld (hl),a			;1777
	ret			;1778
al_2:		; desde el 3: 0xC52A = 2; desde el 1: 0xC52B = 1 y 0xC52E = 0
	ld a,b			;1779   ; desde el 3?
	cp 003h		;177a
	jr nz,del_1_al_2		;177c
	dec a			;177e   ; 0xC52A = 2
	ld (hl),a			;177f
	ret			;1780
del_1_al_2:		; desde el 1
	cp 001h		;1781
	ret nz			;1783
	ld hl,0c52bh		;1784   ; 0xC52B = 1
	ld (hl),a			;1787
	xor a			;1788   ; 0xC52E = 0
	ld (0c52eh),a		;1789
	ret			;178c
al_1:		; 0xC52F + 1
	ld hl,0c52fh		;178d
	inc (hl)			;1790
	ret			;1791
cada_256:		; cada 256 cuadros, 0xC52B + 1 (con 0xC52A = 1, sin pasar de 255) o - 1 (con 2, sin bajar de 0)
	ld a,(0c003h)		;1792   ; el contador de cuadros...
	and 0ffh		;1795   ; ...una vez cada 256
	ret nz			;1797
	cp 001h		;1798   ; A es 0 aqui: el salto a 0x17B5 no se da nunca
	jr z,alterna_c52e		;179a
	ld hl,0c52bh		;179c   ; 0xC52B
	ld a,(0c52ah)		;179f   ; 0xC52A
	and a			;17a2
	ret z			;17a3   ; 0: nada
	dec a			;17a4   ; 1?
	jr z,sube_c52b		;17a5
	dec a			;17a7   ; 2?
	jr z,baja_c52b		;17a8
sube_c52b:		; + 1 sin pasar de 255
	ld a,(hl)			;17aa
	inc a			;17ab
	ret c			;17ac
	ld (hl),a			;17ad
	ret			;17ae
baja_c52b:		; - 1 sin bajar de 0
	ld a,(hl)			;17af   ; el valor
	and a			;17b0
	ret z			;17b1   ; 0: se queda
	dec a			;17b2   ; - 1
	ld (hl),a			;17b3
	ret			;17b4
alterna_c52e:		; cada dos veces, 0xC52E y 0xC52F se cambian entre 0 y 1 (nadie llega aqui: ver 0x1798)
	ld hl,0c52dh		;17b5   ; la cuenta de dos
	inc (hl)			;17b8
	ld a,(hl)			;17b9
	cp 002h		;17ba   ; 2?
	ret nz			;17bc
	xor a			;17bd   ; a 0
	ld (hl),a			;17be
	ld a,(0c52fh)		;17bf   ; 0xC52F?
	and a			;17c2
	jr nz,L_17CE		;17c3
	xor a			;17c5   ; 0xC52E = 0
	ld (0c52eh),a		;17c6
	inc a			;17c9   ; 0xC52F = 1
	ld (0c52fh),a		;17ca
	ret			;17cd
L_17CE:
	ld a,001h		;17ce
	ld (0c52eh),a		;17d0
	xor a			;17d3
	ld (0c52fh),a		;17d4
	ret			;17d7

; ----------------------------------------------------------------------
; DATOS resto_c52d: codigo que nadie llama: cada 128 cuadros, 0xC52D + 1
;   0x17d8..0x17e3  (11 bytes)
DATA_resto_c52d:
	defb 03ah,003h,0c0h,0e6h,07fh,0c0h,021h,02dh,0c5h,034h,0c9h	; 17d8  :.....!-.4.

; ======================================================================
; CODIGO 0x17e3..0x1867  (132 bytes)
; ======================================================================


compara:		; compara HL con DE: acarreo si HL < DE, Z si son iguales
	ld a,h			;17e3   ; la parte alta
	cp d			;17e4   ; contra D
	ret nz			;17e5   ; distinta: ya esta
	ld a,l			;17e6   ; la baja
	cp e			;17e7   ; contra E
	ret			;17e8   ; y vuelve
guarda4:		; (HL..HL+3) = C, B, E, D
	ld (hl),c			;17e9   ; C
	inc hl			;17ea   ; el siguiente
	ld (hl),b			;17eb   ; B
	inc hl			;17ec   ; el siguiente
	ld (hl),e			;17ed   ; E
	inc hl			;17ee   ; el siguiente
	ld (hl),d			;17ef   ; D
	ret			;17f0   ; y vuelve
lee4:		; C, B, E, D = (HL..HL+3)
	ld c,(hl)			;17f1   ; C
	inc hl			;17f2   ; el siguiente
	ld b,(hl)			;17f3   ; B
	inc hl			;17f4   ; el siguiente
	ld e,(hl)			;17f5   ; E
	inc hl			;17f6   ; el siguiente
	ld d,(hl)			;17f7   ; D
	ret			;17f8   ; y vuelve
multiplica:		; A:HL = C x DE (24 bits)
	ld hl,00000h		;17f9   ; 0
	xor a			;17fc   ; A = 0...
	ld b,a			;17fd   ; ...B = 0
mult_bit:		; un bit de C
	inc c			;17fe   ; C = 0: acabado
	dec c			;17ff   ; 0?
	jr z,L_1810		;1800   ; si: acabado
	srl c		;1802   ; el bit de abajo
	jr nc,mult_dobla		;1804   ; 0: sin sumar
	add hl,de			;1806   ; + DE (y B arriba)
	adc a,b			;1807   ; con acarreo
mult_dobla:		; DE x 2
	sla e		;1808   ; DE...
	rl d		;180a   ; ...x 2...
	rl b		;180c   ; ...con B arriba
	jr mult_bit		;180e   ; el siguiente bit
L_1810:
	ret			;1810   ; y vuelve
negativo:		; HL = -HL
	ld a,l			;1811   ; complemento a 1...
	cpl			;1812
	ld l,a			;1813   ; L
	ld a,h			;1814   ; la alta...
	cpl			;1815   ; ...complemento a 1
	ld h,a			;1816   ; H
	inc hl			;1817   ; ...+ 1
	ret			;1818   ; y vuelve
suma4:		; 0xC5D0..0xC5D3 += 0xC5D4..0xC5D7 (32 bits)
	ld hl,0c5d0h		;1819
	ld de,0c5d4h		;181c
	ld b,004h		;181f   ; 4 bytes
	or a			;1821
suma4_byte:		; uno con el acarreo
	ld a,(de)			;1822   ; el sumando
	inc de			;1823   ; el siguiente
	adc a,(hl)			;1824   ; + con acarreo
	ld (hl),a			;1825   ; guardado
	inc hl			;1826   ; el siguiente
	djnz suma4_byte		;1827   ; los 4
	ret			;1829   ; y vuelve
divide:		; DE = DE / BC; HL = el resto
	ld hl,00000h		;182a   ; HL = 0: el resto
	exx			;182d   ; a los otros
	ld b,010h		;182e   ; 16 bits
div_bit:		; un bit
	exx			;1830
	sla e		;1831
	rl d		;1833   ; DE x 2...
	adc hl,hl		;1835
	sbc hl,bc		;1837   ; cabe?
	jr c,no_cabe		;1839
	inc e			;183b   ; si: 1
	jr div_sig		;183c   ; al siguiente
no_cabe:		; se devuelve
	add hl,bc			;183e   ; + BC
div_sig:		; el siguiente
	exx			;183f   ; a los otros
	djnz div_bit		;1840   ; los 16
	exx			;1842   ; otra vez
	ret			;1843   ; y vuelve
suma24:		; B:H:L += C:D:E
	ld a,l			;1844   ; L + E
	add a,e			;1845   ; + E
	ld l,a			;1846   ; L
	ld a,h			;1847   ; H + D + acarreo
	adc a,d			;1848   ; + D
	ld h,a			;1849   ; H
	ld a,b			;184a   ; B + C + acarreo
	adc a,c			;184b   ; + C
	ld b,a			;184c   ; B
	ret			;184d   ; y vuelve
resta4:		; C, B, E, D = (HL..HL+3) - C, B, E, D (32 bits)
	ld a,(hl)			;184e   ; byte 0
	sub c			;184f   ; - C
	ld c,a			;1850   ; C
	inc hl			;1851   ; el siguiente
	ld a,(hl)			;1852   ; byte 1, con el acarreo
	sbc a,b			;1853   ; - B
	ld b,a			;1854   ; B
	inc hl			;1855   ; el siguiente
	ld a,(hl)			;1856   ; byte 2
	sbc a,e			;1857   ; - E
	ld e,a			;1858   ; E
	inc hl			;1859   ; el siguiente
	ld a,(hl)			;185a   ; byte 3
	sbc a,d			;185b   ; - D
	ld d,a			;185c   ; D
	ret			;185d   ; y vuelve
valor_abs:		; A = |A|; acarreo si era negativo
	ld b,a			;185e   ; A en B
	rla			;185f   ; el signo al acarreo
	ld a,b			;1860   ; A otra vez
	jr nc,L_1866		;1861   ; positivo: tal cual
	scf			;1863   ; negativo: acarreo...
	neg		;1864   ; ...y sin signo
L_1866:
	ret			;1866   ; y vuelve

; ----------------------------------------------------------------------
; DATOS restos_carga: codigo que nadie llama: lecturas del disco a la VRAM con
;   copias de 32 x 64 y una tabla de piezas
;   0x1867..0x18dc  (117 bytes)
DATA_restos_carga:
	defb 0cdh,0bah,018h,0e5h,03ah,080h,0c0h,067h,02eh,000h,0e5h,0cdh,03dh,089h,0e1h,029h	; 1867  ....:..g....=..)
	defb 04dh,044h,03ah,081h,0c0h,032h,0f6h,0fah,0d1h,021h,000h,040h,0cdh,008h,08dh,0c9h	; 1877  MD:..2...!.@....
	defb 0cdh,0bah,018h,0cdh,0a5h,018h,0c5h,0d5h,0e5h,03ah,081h,0c0h,001h,020h,040h,0cdh	; 1887  .........:... @.
	defb 0f3h,082h,0e1h,0cdh,0cdh,018h,0d1h,0cdh,0d2h,018h,0c1h,010h,0e9h,0c9h,0e5h,03ah	; 1897  ...............:
	defb 080h,0c0h,067h,02eh,000h,0cdh,03dh,089h,0d1h,03ah,080h,0c0h,0cbh,03fh,047h,021h	; 18a7  ..g...=..:...?G!
	defb 000h,040h,0c9h,05eh,023h,056h,023h,07eh,032h,080h,0c0h,023h,07eh,032h,081h,0c0h	; 18b7  .@.^#V#~2..#~2..
	defb 023h,07eh,023h,066h,06fh,0c9h,011h,000h,004h,019h,0c9h,07ah,0c6h,040h,057h,0d0h	; 18c7  #~#fo......z.@W.
	defb 07bh,0c6h,020h,05fh,0c9h	; 18d7

; ======================================================================
; CODIGO 0x18dc..0x1990  (180 bytes)
; ======================================================================


lee_pista:		; los dos sectores de la pista del circuito (768 + circuito x 2) en 0xCC00
	ld a,(0c039h)		;18dc   ; el circuito
	add a,a			;18df   ; x 2
	ld hl,00300h		;18e0   ; + 768
	call 0806bh		;18e3   ; -> carg2 suma_hl
	ex de,hl			;18e6
	call 08acfh		;18e7   ; -> carg2 lee_cc00 | lee_cc00
	ret			;18ea
dibuja_coche:		; el coche del jugador: con 0xC405 de 0 a 4, 8, 9, 10 o 12 en adelante, su dibujo (0x18FF) y sus sprites (0x1945)
	ld a,(0c405h)		;18eb   ; 0xC405: la postura del coche
	cp 005h		;18ee
	jr c,dibuja_coche2		;18f0
	cp 008h		;18f2   ; 5 a 7: nada
	ret c			;18f4
	cp 00bh		;18f5   ; 11: nada
	ret z			;18f7
dibuja_coche2:		; el dibujo y los sprites
	call coche_dibujo		;18f8   ; el dibujo
	call coche_sprites		;18fb   ; los sprites
	ret			;18fe   ; y vuelve
coche_dibujo:		; las tiras de 32 x 1 del coche segun los ajustes (0xC060 / 4: tabla 0x57A0) y la postura (0xC405), con dos dibujos que se alternan (las ruedas): con velocidad 10 o mas (0xC115) cada cuadro, si no segun la posicion en la pista (bit 4 de 0xC111)
	ld a,(0c115h)		;18ff   ; la velocidad
	cp 00ah		;1902
	ld a,(0c003h)		;1904   ; el contador de cuadros, bit 0
	ld b,000h		;1907
	ld c,001h		;1909
	jr nc,coche_alterna		;190b
	ld a,(0c111h)		;190d   ; o la posicion, bit 4
	ld c,010h		;1910
coche_alterna:		; B = 0 o 1: cual de los dos dibujos
	and c			;1912
	jr z,coche_lista		;1913
	inc b			;1915
coche_lista:		; la lista de tiras
	ld a,(0c060h)		;1916   ; los ajustes...
	rrca			;1919   ; ...entre 4
	rrca			;191a
	and 00fh		;191b
	ld hl,057a0h		;191d   ; la tabla de coches
	call 08062h		;1920   ; -> carg2 palabra_tabla
	ld a,(0c405h)		;1923   ; la postura...
	ld d,000h		;1926
	cp 005h		;1928   ; ...0-4 tal cual
	jr c,coche_postura		;192a
	ld d,003h		;192c   ; ...8-10 menos 3
	cp 00bh		;192e
	jr c,coche_postura		;1930
	ld d,004h		;1932   ; ...12 en adelante menos 4
coche_postura:		; la lista de esa postura
	sub d			;1934
	call 08062h		;1935   ; -> carg2 palabra_tabla
	ld a,b			;1938
	and a			;1939   ; el otro dibujo...
	jr z,coche_tiras		;193a
	inc hl			;193c   ; ...3 bytes mas alla
	inc hl			;193d
	inc hl			;193e
coche_tiras:		; las tiras a la fila 0xE0
	ld de,000e0h		;193f
	jp tiras_32		;1942
coche_sprites:		; los dibujos de dos sprites del coche (en la tabla de 0xC782) segun la postura: 0-4 de la tabla 0x1990, 12 en adelante de 0x1994[ajustes]; y el par alterno como coche_dibujo
	ld a,(0c405h)		;1945   ; la postura
	cp 00bh		;1948   ; 11: nada
	ret z			;194a
	cp 00ch		;194b   ; 12 o mas?
	jr nc,sprites_ajustes		;194d
	cp 005h		;194f   ; 5 o mas: nada
	ret nc			;1951
	ld hl,01990h		;1952   ; 0-4: la tabla fija
	jr sprites_alterna		;1955
sprites_ajustes:		; de la tabla de los ajustes
	ld a,(0c060h)		;1957   ; los ajustes...
	rrca			;195a   ; ...entre 4
	rrca			;195b
	and 00fh		;195c
	ld hl,01994h		;195e
	call 08062h		;1961   ; -> carg2 palabra_tabla
	ld a,(0c405h)		;1964   ; la postura - 8
	sub 008h		;1967
	call 08062h		;1969   ; -> carg2 palabra_tabla
sprites_alterna:		; los dos bytes que tocan
	ld a,(0c115h)		;196c   ; la velocidad
	cp 00ah		;196f
	ld a,(0c003h)		;1971   ; el contador de cuadros
	ld c,001h		;1974
	jr nc,sprites_par		;1976
	ld a,(0c111h)		;1978   ; o la posicion
	ld c,010h		;197b
sprites_par:		; el par siguiente si toca
	and c			;197d
	jr z,pon_patrones		;197e
	inc hl			;1980
	inc hl			;1981
pon_patrones:		; en la tabla de sprites de 0xC780: el patron del primero (0xC782) y el del segundo (0xC786)
	ld de,0c782h		;1982   ; el patron del primero
	ex de,hl			;1985   ; HL = la tabla, DE = los patrones
	ld a,(de)			;1986
	ld (hl),a			;1987
	inc l			;1988   ; 4 bytes por sprite
	inc l			;1989
	inc l			;198a
	inc l			;198b
	inc de			;198c
	ld a,(de)			;198d   ; el del segundo
	ld (hl),a			;198e   ; a su sitio
	ret			;198f

; ----------------------------------------------------------------------
; DATOS tablas_sprites: los patrones de los sprites del coche: 4 bytes fijos
;   (0x1990) y, por ajustes, listas de parejas
;   0x1990..0x19e0  (80 bytes)
DATA_tablas_sprites:
	defb 000h,004h,01ch,020h,09ch,019h,0a8h,019h,0b4h,019h,0c0h,019h,0d4h,019h,0d4h,019h	; 1990  ... ............
	defb 0d0h,019h,0e0h,019h,0dch,019h,0d8h,019h,0d4h,019h,0d0h,019h,0d0h,019h,0e0h,019h	; 19a0  ................
	defb 0dch,019h,0dch,019h,0d4h,019h,0d0h,019h,0cch,019h,0e0h,019h,0dch,019h,0d8h,019h	; 19b0  ................
	defb 0d4h,019h,0d0h,019h,0d0h,019h,0e0h,019h,0dch,019h,0dch,019h,000h,004h,00ch,010h	; 19c0  ................
	defb 000h,004h,010h,014h,000h,004h,014h,018h,000h,004h,018h,01ch,000h,004h,01ch,020h	; 19d0  ...............

; ======================================================================
; CODIGO 0x19e0..0x1a97  (183 bytes)
; ======================================================================


anima_rivales:		; los dos dibujos alternos de cada rival (un cuadro si y otro no, 0xC508), solo con figura (+0x2B) menor de 20: sus tiras de 32 x 1 a la fila 0xE1 (el primero) o 0xE2 (el segundo) y sus patrones de sprite
	ld a,(0c003h)		;19e0   ; el contador de cuadros...
	rrca			;19e3
	and 001h		;19e4   ; ...bit 1: cual de los dos dibujos
	ld (0c508h),a		;19e6
	ld b,000h		;19e9   ; el primero
	ld hl,0c550h		;19eb   ; el primer rival
	ld a,(hl)			;19ee   ; activo?
	and a			;19ef
	jr z,anima_rival2		;19f0
	call rival_figura		;19f2   ; su figura
	jr c,anima_rival2		;19f5   ; 20 o mas: nada
	call rival_tiras		;19f7   ; las tiras
	call rival_patrones		;19fa   ; los patrones
anima_rival2:		; el segundo
	ld b,001h		;19fd   ; B = 1
	ld hl,0c590h		;19ff   ; el segundo
	ld a,(hl)			;1a02   ; activo?
	and a			;1a03
	ret z			;1a04
	call rival_figura		;1a05   ; la figura
	ret c			;1a08   ; 20 o mas: nada
	call rival_tiras		;1a09   ; las tiras
	call rival_patrones		;1a0c   ; los patrones
	ret			;1a0f
rival_figura:		; 0xC50A = tipo - 1, 0xC509 = cual, 0xC50B = la figura; acarreo si la figura es 20 o mas
	dec a			;1a10   ; el tipo - 1
	ld (0c50ah),a		;1a11
	ld a,b			;1a14   ; cual
	ld (0c509h),a		;1a15
	ld de,0002bh		;1a18   ; +0x2B
	add hl,de			;1a1b
	ld a,(hl)			;1a1c
	ld (0c50bh),a		;1a1d   ; la figura
	cp 014h		;1a20   ; 20 o mas?
	ccf			;1a22
	ret			;1a23
rival_tiras:		; la lista de 0x4905[tipo - 1][figura] (o 3 bytes mas alla en los cuadros impares) a su fila
	ld a,(0c50ah)		;1a24   ; el tipo
	ld hl,04905h		;1a27   ; la tabla
	call 08062h		;1a2a   ; -> carg2 palabra_tabla
	ld a,(0c50bh)		;1a2d   ; la figura
	call 08062h		;1a30   ; -> carg2 palabra_tabla
	ld a,(0c508h)		;1a33   ; cuadro impar?
	and a			;1a36
	jr z,rival_tiras2		;1a37
	ld a,003h		;1a39   ; el otro dibujo
	call 0806bh		;1a3b   ; -> carg2 suma_hl
rival_tiras2:		; a la fila
	call rival_fila		;1a3e
	call tiras_32		;1a41   ; tiras de 32 x 1
	ret			;1a44
rival_fila:		; DE = 0xE1 (el primero) o 0xE2 (el segundo)
	ld a,(0c509h)		;1a45
	ld de,000e1h		;1a48
	and a			;1a4b
	jr z,sale_fila		;1a4c
	ld de,000e2h		;1a4e
sale_fila:		; vuelve
	ret			;1a51
rival_patrones:		; suma a los patrones de sus dos primeros sprites (0xC7A2 o 0xC7C2) la pareja de 0x1A97 segun la figura (+2 en los cuadros impares)
	call rival_pareja		;1a52   ; la pareja
	call rival_atributos		;1a55   ; sus sprites
	ex de,hl			;1a58
	ld a,(0c508h)		;1a59   ; cuadro impar?
	and a			;1a5c
	jr z,suma_patron		;1a5d
	inc de			;1a5f   ; la otra pareja
	inc de			;1a60
suma_patron:		; + al patron del primero y del segundo (4 bytes mas alla)
	ld a,(de)			;1a61
	add a,(hl)			;1a62   ; el primero
	ld (hl),a			;1a63   ; a su sitio
	inc l			;1a64   ; 4 bytes por sprite
	inc l			;1a65
	inc l			;1a66
	inc l			;1a67
	inc de			;1a68
	ld a,(de)			;1a69
	add a,(hl)			;1a6a   ; el segundo
	ld (hl),a			;1a6b   ; a su sitio
	ret			;1a6c
rival_atributos:		; DE = 0xC7A2 (el primero) o 0xC7C2 (el segundo)
	ld a,(0c509h)		;1a6d
	ld de,0c7a2h		;1a70
	and a			;1a73
	jr z,sale_atrib		;1a74
	ld de,0c7c2h		;1a76
sale_atrib:		; vuelve
	ret			;1a79
rival_pareja:		; HL = 0x1A97 + ((primer byte de la lista 0x48D5[tipo - 1][figura] and 15) - 4) x 4
	ld a,(0c50ah)		;1a7a   ; el tipo
	ld hl,048d5h		;1a7d   ; la tabla de las tiras grandes
	call 08062h		;1a80   ; -> carg2 palabra_tabla
	ld a,(0c50bh)		;1a83   ; la figura
	call 08062h		;1a86   ; -> carg2 palabra_tabla
	ld a,(hl)			;1a89   ; su cabecera: n tiras
	and 00fh		;1a8a
	sub 004h		;1a8c   ; - 4...
	add a,a			;1a8e   ; ...x 4
	add a,a			;1a8f
	ld hl,01a97h		;1a90
	call 0806bh		;1a93   ; -> carg2 suma_hl
	ret			;1a96

; ----------------------------------------------------------------------
; DATOS parejas: 7 x 4 bytes: lo que se suma a los patrones de los dos sprites
;   de cada rival (0, 8, 0x0C, 0x10, 0x14, 0x18, 0x1C, 0x20)
;   0x1a97..0x1ab3  (28 bytes)
DATA_parejas:
	defb 000h,000h,008h,008h,000h,000h,00ch,00ch,000h,000h,010h,010h,000h,000h,014h,014h	; 1a97  ................
	defb 000h,000h,018h,018h,000h,000h,01ch,01ch,000h,000h,020h,020h	; 1aa7  ..........

; ======================================================================
; CODIGO 0x1ab3..0x1bbd  (266 bytes)
; ======================================================================


sprites_arriba:		; la tabla de sprites (128 bytes de 0xC780) a la VRAM 0xF600
	xor a			;1ab3   ; bit 16 a 0
	ld (0faf6h),a		;1ab4   ; 0xFAF6 = 0
	ld de,0f600h		;1ab7   ; a la VRAM 0xF600...
	ld hl,0c780h		;1aba   ; ...desde 0xC780...
	ld bc,00080h		;1abd   ; ...128 bytes
	call 08d08h		;1ac0   ; -> carg2 ldirvm
	ret			;1ac3
sprites_abajo:		; 128 bytes de 0xC700 a la VRAM 0x1F600
	ld bc,00080h		;1ac4
	jr sprites_abajo2		;1ac7
sprites_abajo16:		; solo 16
	ld bc,00010h		;1ac9
sprites_abajo2:		; BC bytes de 0xC700 a la VRAM 0x1F600
	ld a,003h		;1acc   ; bit 16 a 1
	ld (0faf6h),a		;1ace
	ld de,0f600h		;1ad1   ; a 0xF600 (+ 0x10000)
	ld hl,0c700h		;1ad4   ; desde 0xC700
	call 08d08h		;1ad7   ; -> carg2 ldirvm
	ret			;1ada
prepara_sprites:		; descomprime 0x1BF1 en la VRAM (con el bit 16 de 0xFAF6 = 1) y pone 32 bytes de 0x0B en la VRAM 0xF5E0
	ld a,001h		;1adb   ; 0xFAF6 = 1
	ld (0faf6h),a		;1add
	ld de,01bf1h		;1ae0   ; los datos
	call 08db4h		;1ae3   ; -> carg2 rle_dir | rle_dir
	ld a,00bh		;1ae6   ; 0x0B...
	ld hl,0f5e0h		;1ae8   ; ...en 0xF5E0...
	ld bc,00020h		;1aeb   ; ...32 bytes
	jp 08d1bh		;1aee   ; -> carg2 rellena_vram
limpia_sprites:		; los 30 sprites de 0xC780: Y = 0xD5 y el patron 0, 4, 8... con un salto de 0x20 cada 8
	ld c,000h		;1af1   ; el patron
	ld b,01eh		;1af3   ; 30 sprites
	ld hl,0c780h		;1af5   ; la copia de los sprites
sprite_limpio:		; uno
	ld d,000h		;1af8   ; D = 0
	ld a,0d5h		;1afa   ; Y = 0xD5
	ld (hl),a			;1afc   ; Y
	inc hl			;1afd   ; la X
	inc hl			;1afe   ; el patron
	ld a,c			;1aff   ; patron 32 o mas?
	cp 020h		;1b00   ; 32 o mas?
	jr c,pon_patron		;1b02   ; no: tal cual
	ld d,020h		;1b04   ; + 0x20
	cp 040h		;1b06   ; 64 o mas?
	jr c,pon_patron		;1b08   ; no
	ld d,040h		;1b0a   ; + 0x40
	cp 060h		;1b0c   ; 96 o mas?
	jr c,pon_patron		;1b0e   ; no
	ld d,060h		;1b10   ; + 0x60
pon_patron:		; el patron + el salto
	add a,d			;1b12   ; + el salto
	ld (hl),a			;1b13   ; el patron
	ld a,004h		;1b14   ; el siguiente: + 4
	add a,c			;1b16   ; + 4
	ld c,a			;1b17   ; el patron siguiente
	inc hl			;1b18   ; 4 bytes por sprite
	inc hl			;1b19   ; los otros 2
	djnz sprite_limpio		;1b1a   ; los demas
	ret			;1b1c   ; y vuelve
rota_lineas:		; salvo con un rival cerca (linea >= 0x58), 0xCA0B a 0; luego, segun 0xCA0B (que va de 0 a 1), copia tres lineas de la pagina 1 (224-226) a 232-234 en un orden u otro y cambia de sitio bloques de 32 bytes en 0xC780
	ld a,(0c550h)		;1b1d   ; el primero
	and a			;1b20   ; activo?
	jr z,L_1B2A		;1b21   ; no: el segundo
	ld a,(0c573h)		;1b23   ; su linea
	cp 058h		;1b26   ; cerca?
	jr nc,rota_tres		;1b28   ; si: a rotar
L_1B2A:
	ld a,(0c590h)		;1b2a   ; el segundo
	and a			;1b2d   ; activo?
	jr z,sin_rival_cerca		;1b2e   ; no: ninguno cerca
	ld a,(0c5b3h)		;1b30   ; su linea
	cp 058h		;1b33   ; cerca?
	jr nc,rota_tres		;1b35   ; si: a rotar
sin_rival_cerca:		; 0xCA0B = 0
	ld a,000h		;1b37   ; 0...
	call pon_ca0b		;1b39   ; ...a 0xCA0B
rota_tres:		; el orden de 0xCA0B
	call cuenta_ca0b		;1b3c   ; 0xCA0B + 1 (de 0 a 1)
	ld hl,01bbdh		;1b3f   ; orden 0
	and a			;1b42   ; 0?
	push af			;1b43   ; guardado
	jr z,rota_lineas2		;1b44   ; si: el orden 0
	ld hl,01bc9h		;1b46   ; orden 1
	dec a			;1b49   ; 1?
	jr z,rota_lineas2		;1b4a
	ld hl,01bd5h		;1b4c   ; orden 2
rota_lineas2:		; 3 copias
	exx			;1b4f   ; a los otros
	ld b,003h		;1b50   ; 3 copias
rota_una:		; YMMM de una linea en la pagina 1
	exx			;1b52   ; otra vez
	push hl			;1b53   ; la lista
	call lee_copia		;1b54   ; SY y DY
	ld a,005h		;1b57   ; de la pagina 1 a la 1
	call 08344h		;1b59   ; -> carg2 copia_lineas | copia_lineas
	pop hl			;1b5c   ; la lista
	ld de,00004h		;1b5d   ; 4 bytes por copia
	add hl,de			;1b60   ; la siguiente
	exx			;1b61   ; a los otros
	djnz rota_una		;1b62   ; las 3
	exx			;1b64   ; otra vez
	pop af			;1b65   ; orden 0: nada mas
	ret z			;1b66   ; si: vuelve
	ld hl,01be1h		;1b67   ; orden 1
	dec a			;1b6a   ; 1?
	jr z,rota_bloques		;1b6b
	ld hl,01be9h		;1b6d   ; orden 2
rota_bloques:		; 4 movimientos de 32 bytes
	exx			;1b70   ; a los otros
	ld b,004h		;1b71   ; 4 movimientos
rota_bloque:		; uno
	exx			;1b73   ; otra vez
	push hl			;1b74   ; la lista
	call dos_sitios		;1b75   ; desde y a donde
	ld bc,00020h		;1b78   ; 32 bytes
	ldir		;1b7b   ; copia
	pop hl			;1b7d   ; la lista
	inc hl			;1b7e   ; la pareja siguiente
	inc hl			;1b7f   ; ...de dos en dos
	exx			;1b80   ; a los otros
	djnz rota_bloque		;1b81   ; los 4
	exx			;1b83   ; otra vez
	ret			;1b84   ; y vuelve
dos_sitios:		; HL y DE de la pareja de bytes: 0xC780 + n (0xFF = 0xD000)
	ld a,(hl)			;1b85   ; el primero: origen
	call sitio		;1b86   ; en DE
	inc hl			;1b89   ; el siguiente
	ld a,(hl)			;1b8a   ; el segundo: destino
	push de			;1b8b   ; el origen a salvo
	call sitio		;1b8c   ; en DE
	pop hl			;1b8f   ; HL = el origen
	ret			;1b90   ; y vuelve
sitio:		; DE = 0xC780 + A (0xFF: 0xD000)
	push hl			;1b91   ; HL a salvo
	ld hl,0c780h		;1b92   ; la copia de los sprites
	ld de,00880h		;1b95   ; 0xFF: + 0x880
	inc a			;1b98   ; 0xFF?
	jr z,pon_sitio		;1b99   ; 0xFF?
	dec a			;1b9b   ; n
	ld e,a			;1b9c   ; n
	ld d,000h		;1b9d   ; en DE
pon_sitio:		; el sitio
	add hl,de			;1b9f   ; sumado
	ex de,hl			;1ba0   ; en DE
	pop hl			;1ba1   ; HL otra vez
	ret			;1ba2   ; y vuelve
cuenta_ca0b:		; 0xCA0B + 1, de 0 a 1
	ld hl,0ca0bh		;1ba3   ; 0xCA0B + 1
	inc (hl)			;1ba6   ; + 1
	ld a,(hl)			;1ba7   ; el valor
	ld b,002h		;1ba8   ; de 0 a 1
	cp b			;1baa   ; 2?
	jr c,sale_ca0b		;1bab   ; no: vale
	sub b			;1bad   ; vuelve a 0
pon_ca0b:		; 0xCA0B = A
	ld hl,0ca0bh		;1bae   ; 0xCA0B...
	ld (hl),a			;1bb1   ; ...= A
sale_ca0b:		; vuelve
	ret			;1bb2   ; y vuelve
lee_copia:		; HL = la primera palabra (H = x, L = SY), DE = la segunda (D = lineas, E = DY)
	ld e,(hl)			;1bb3   ; E, D
	inc hl			;1bb4   ; el siguiente
	ld d,(hl)			;1bb5   ; D
	inc hl			;1bb6   ; el siguiente
	ld a,(hl)			;1bb7   ; L, H
	inc hl			;1bb8   ; el siguiente
	ld h,(hl)			;1bb9   ; H
	ld l,a			;1bba   ; L
	ex de,hl			;1bbb   ; HL la primera, DE la segunda
	ret			;1bbc   ; y vuelve

; ----------------------------------------------------------------------
; DATOS ordenes: tres ordenes de 3 copias de linea (224, 225, 226 a 232, 233,
;   234 en distinto orden) y dos listas de 4 movimientos de bloques
;   0x1bbd..0x1bf1  (52 bytes)
DATA_ordenes:
	defb 0e0h,000h,0e8h,001h,0e1h,000h,0e9h,001h,0e2h,000h,0eah,001h,0e0h,000h,0eah,001h	; 1bbd  ................
	defb 0e1h,000h,0e8h,001h,0e2h,000h,0e9h,001h,0e0h,000h,0e9h,001h,0e1h,000h,0eah,001h	; 1bcd  ................
	defb 0e2h,000h,0e8h,001h,000h,0ffh,020h,000h,040h,020h,0ffh,040h,000h,0ffh,040h,000h	; 1bdd  ...... .@ .@..@.
	defb 020h,040h,0ffh,020h	; 1bed

; ----------------------------------------------------------------------
; DATOS dibujos_sprites: los datos comprimidos de prepara_sprites: direccion
;   de VRAM y codigos de rle_vram
;   0x1bf1..0x1c20  (47 bytes)
DATA_dibujos_sprites:
	defb 0c0h,0ffh,008h,000h,087h,008h,000h,012h,000h,085h,013h,005h,009h,000h,087h,004h	; 1bf1  ................
	defb 000h,002h,088h,011h,0a4h,070h,007h,000h,089h,080h,010h,000h,022h,000h,004h,042h	; 1c01  .....p......"..B
	defb 00bh,006h,008h,000h,089h,001h,008h,021h,008h,000h,0a4h,048h,0d0h,000h,000h	; 1c11  .......!...H...

; ======================================================================
; CODIGO 0x1c20..0x1c9c  (124 bytes)
; ======================================================================


lee_plano:		; el plano del circuito del marcador: 2 sectores desde el 648 + circuito x 2 en 0xD000, descomprimidos (rle_caja de 64 bytes de ancho) en (0, 0) de la pagina 0 y copiados (72 x 48) a (14, 136)
	ld a,(0c039h)		;1c20   ; el circuito
	add a,a			;1c23   ; x 2
	ld hl,00288h		;1c24   ; + 648
	call 0806bh		;1c27   ; -> carg2 suma_hl
	ex de,hl			;1c2a
	call 08a20h		;1c2b   ; -> carg2 lee_d000_2 | lee_d000_2
	ld de,0d000h		;1c2e   ; desde 0xD000...
	ld hl,00000h		;1c31   ; ...a la VRAM 0...
	ld a,040h		;1c34   ; ...64 bytes (128 puntos) de ancho
	call 08e0bh		;1c36   ; -> carg2 rle_caja
	ld hl,00000h		;1c39   ; desde (0, 0)...
	ld de,00e88h		;1c3c   ; ...a (14, 136)...
	ld bc,04830h		;1c3f   ; ...72 x 48...
	ld a,000h		;1c42   ; ...en la pagina 0
	jp 082afh		;1c44   ; -> carg2 copia
lee_cabina:		; los dibujos fijos del marcador: 6 tandas de 2 sectores desde el 600 y 6 desde el 616 (rectangulos de 128 x 16 con HMMC, lista 0x1CB2) y 4 desde el 632 (32 bloques de 8 x 8 cada una a la VRAM 0xC000, 0xC400, 0xC800 y 0xCC00)
	ld hl,01cb2h		;1c47   ; la lista
	ld de,00258h		;1c4a   ; desde el 600...
	ld b,006h		;1c4d   ; ...6 tandas
	call lee_rectangulos		;1c4f   ; los rectangulos
	ld de,00268h		;1c52   ; desde el 616
	ld b,006h		;1c55   ; 6 tandas
	call lee_rectangulos		;1c57   ; los rectangulos
	ld hl,0c000h		;1c5a   ; a la VRAM 0xC000
	ld de,00278h		;1c5d   ; desde el 632...
	ld b,004h		;1c60   ; ...4 tandas
lee_bloques:		; una tanda: 2 sectores y 32 bloques a la VRAM HL; HL + 0x400
	push de			;1c62   ; el sector, el contador y la VRAM
	push bc			;1c63   ; a salvo
	push hl			;1c64   ; a salvo
	call 08a20h		;1c65   ; -> carg2 lee_d000_2 | lee_d000_2
	pop hl			;1c68   ; la VRAM
	push hl			;1c69   ; HL = la VRAM
	ex de,hl			;1c6a   ; DE = la VRAM
	ld hl,0d000h		;1c6b   ; desde lo leido
	ld b,020h		;1c6e   ; 32 bloques
	call 08437h		;1c70   ; -> carg2 copia_bloques | copia_bloques
	pop hl			;1c73   ; la VRAM
	ld a,h			;1c74   ; HL + 0x400
	add a,004h		;1c75   ; + 4...
	ld h,a			;1c77   ; ...x 256
	pop bc			;1c78   ; la cuenta
	pop de			;1c79   ; el sector
	inc de			;1c7a   ; el sector siguiente (de 2 en 2)
	inc de			;1c7b
	djnz lee_bloques		;1c7c   ; las B tandas
	ret			;1c7e   ; y vuelve
lee_rectangulos:		; B tandas: 2 sectores y un rectangulo de la lista HL
	push de			;1c7f   ; el sector, el contador y la lista
	push bc			;1c80   ; a salvo
	push hl			;1c81   ; a salvo
	call 08a20h		;1c82   ; -> carg2 lee_d000_2 | lee_d000_2
	pop hl			;1c85   ; la lista
	call rect_datos		;1c86   ; posicion y alto
	push hl			;1c89   ; la lista a salvo
	call rect_manda		;1c8a   ; a la pagina 0
	pop hl			;1c8d   ; la lista
	pop bc			;1c8e   ; el sector siguiente
	pop de			;1c8f   ; el sector
	inc de			;1c90   ; de 2 en 2
	inc de			;1c91
	djnz lee_rectangulos		;1c92   ; las B tandas
	ret			;1c94   ; y vuelve
rect_datos:		; DE = (x, y), C = alto, B = 128 de ancho, A = pagina 0
	call lee3		;1c95
	ld b,080h		;1c98
	xor a			;1c9a
	ret			;1c9b

; ----------------------------------------------------------------------
; DATOS resto: codigo que nadie llama: otra version de rect_datos que lee
;   tambien el ancho
;   0x1c9c..0x1ca4  (8 bytes)
DATA_1C9C:
	defb 0cdh,0a4h,01ch,046h,023h,07eh,023h,0c9h	; 1c9c  ...F#~#.

; ======================================================================
; CODIGO 0x1ca4..0x1cb2  (14 bytes)
; ======================================================================


lee3:		; DE y C de la lista HL
	ld e,(hl)			;1ca4   ; E: y
	inc hl			;1ca5   ; el siguiente
	ld d,(hl)			;1ca6   ; D: x
	inc hl			;1ca7   ; el siguiente
	ld c,(hl)			;1ca8   ; C = alto
	inc hl			;1ca9   ; el siguiente
	ret			;1caa
rect_manda:		; desde 0xD000 con HMMC
	ld hl,0d000h		;1cab
	call 082f3h		;1cae   ; -> carg2 manda_bytes
	ret			;1cb1

; ----------------------------------------------------------------------
; DATOS lista_cabina: 12 rectangulos (x, y, alto): (128, 0x90-0xD0) de 16 y 4
;   de alto, y (0, 0x80-0xD0)
;   0x1cb2..0x1cd6  (36 bytes)
DATA_lista_cabina:
	defb 080h,000h,010h,090h,000h,010h,0a0h,000h,010h,0b0h,000h,010h,0c0h,000h,010h,0d0h	; 1cb2  ................
	defb 000h,004h,080h,080h,010h,090h,080h,010h,0a0h,080h,010h,0b0h,080h,010h,0c0h,080h	; 1cc2  ................
	defb 010h,0d0h,080h,004h	; 1cd2

; ======================================================================
; CODIGO 0x1cd6..0x1f38  (610 bytes)
; ======================================================================


prepara_cabina:		; los dibujos fijos, el plano, 0x2682 y los marcadores
	xor a			;1cd6   ; bit 16 a 0
	ld (0faf6h),a		;1cd7
	call lee_cabina		;1cda
	call lee_plano		;1cdd
	call prepara_pista		;1ce0
	call prepara_marcadores		;1ce3
	ret			;1ce6
prepara_marcadores:		; velocidad, 0x3F61, marcha, testigos, plano, indicador y vuelta
	call velocidad		;1ce7   ; la velocidad
	call prepara_aguja		;1cea   ; la aguja
	call marcha_inicial		;1ced   ; la marcha
	call testigos_a_0		;1cf0   ; los testigos a 0
	call prepara_plano		;1cf3   ; el punto en el plano
	call prepara_gasolina		;1cf6   ; el indicador de 0xC41B
	call vuelta_pinta		;1cf9   ; la vuelta
	ret			;1cfc   ; y vuelve
marcadores:		; uno de cuatro cada cuadro: 0 = marcha y punto del plano, 1 = testigos, 2 = 0x3F85, 3 = la velocidad
	ld a,(0c003h)		;1cfd   ; el contador de cuadros...
	and 003h		;1d00   ; ...de 0 a 3
	cp 003h		;1d02   ; 3?
	jr z,velocidad		;1d04   ; la velocidad
	cp 001h		;1d06   ; 1?
	jp z,testigos		;1d08   ; los testigos
	cp 002h		;1d0b   ; 2?
	jp z,aguja		;1d0d   ; la aguja
	call marcha		;1d10   ; la marcha
	call punto_plano		;1d13   ; el punto del plano
	ret			;1d16   ; y vuelve
velocidad:		; los km/h: 0xC114 x 8 / 256 en BCD, tres cifras en (0x6D, 0x88)
	xor a			;1d17   ; A = 0: la parte alta
	ld hl,(0c114h)		;1d18   ; 0xC114...
	add hl,hl			;1d1b   ; ...x 8...
	adc a,a			;1d1c   ; x 2...
	add hl,hl			;1d1d
	adc a,a			;1d1e   ; x 4...
	add hl,hl			;1d1f
	adc a,a			;1d20   ; x 8
	ld l,h			;1d21   ; .../ 256
	ld h,a			;1d22   ; la alta
	call a_bcd		;1d23   ; a BCD
	ld (0d000h),de		;1d26   ; en 0xD000
	ld hl,0d001h		;1d2a   ; la cifra mas alta
	ld b,003h		;1d2d   ; 3 cifras
	ld de,06d88h		;1d2f   ; en (0x6D, 0x88)
	ld a,050h		;1d32   ; caracteres desde el 0x50
	jp pinta_cifras		;1d34   ; pintadas
a_bcd:		; DE = HL en BCD (16 bits)
	ld b,010h		;1d37   ; 16 bits
	ld de,00000h		;1d39   ; DE = 0
bcd_bit:		; uno: DE x 2 + el bit, en decimal
	add hl,hl			;1d3c   ; el bit de arriba de HL...
	ld a,e			;1d3d   ; E...
	adc a,a			;1d3e   ; ...entra en E, en decimal
	daa			;1d3f   ; en decimal
	ld e,a			;1d40   ; E
	ld a,d			;1d41   ; D...
	adc a,a			;1d42   ; ...y en D
	daa			;1d43   ; en decimal
	ld d,a			;1d44   ; D
	djnz bcd_bit		;1d45   ; los 16
	ret			;1d47   ; y vuelve
marcha_inicial:		; la marcha (0xC11E) a 0xC370 y se pinta
	ld a,(0c11eh)		;1d48   ; la marcha
	ld (0c370h),a		;1d4b   ; a 0xC370
	jr marcha_pinta		;1d4e   ; y se pinta
marcha:		; si la marcha (0xC11E) ha cambiado, borra la de antes (0x207E) y pinta la nueva (0x208D)
	ld a,(0c11eh)		;1d50   ; la marcha
	ld hl,0c370h		;1d53   ; la de antes
	cp (hl)			;1d56   ; la misma: nada
	ret z			;1d57   ; si
	ld b,a			;1d58   ; la nueva
	ld a,(hl)			;1d59   ; la de antes
	ld (hl),b			;1d5a   ; se guarda
	ld hl,0207eh		;1d5b   ; la de antes...
	call tabla3		;1d5e   ; su entrada
	call pieza_lista		;1d61   ; ...en blanco
	ld a,(0c370h)		;1d64   ; la nueva
marcha_pinta:		; la de la tabla 0x208D: (caracter, y, x)
	ld hl,0208dh		;1d67   ; la tabla
	call tabla3		;1d6a   ; su entrada
	jp pieza_lista		;1d6d   ; pintada
testigos_a_0:		; 0xC376-0xC37F a 0
	ld hl,0c376h		;1d70   ; desde 0xC376
	ld de,0c377h		;1d73   ; al siguiente
	ld bc,00009h		;1d76   ; 10 bytes
	xor a			;1d79   ; 0
	ld (hl),a			;1d7a   ; el primero
	ldir		;1d7b   ; los demas
	ret			;1d7d   ; y vuelve
testigos:		; los testigos de la cabina: los de 0xC135-0xC13E (0x1DAA) y tres sueltos (0xC139, 0xC13C, 0xC13D) que se encienden una vez
	call testigos_pares		;1d7e   ; los pares
	ld hl,0c139h		;1d81   ; 0xC139
	ld de,0c37dh		;1d84   ; su marca
	call testigo_una_vez		;1d87   ; una vez
	ld hl,0c13ch		;1d8a   ; 0xC13C
	ld de,0c37eh		;1d8d   ; su marca
	ld c,016h		;1d90   ; el dibujo 0x16
	call testigo_una_vez6		;1d92   ; una vez (6 x 6)
	ld hl,0c13dh		;1d95   ; 0xC13D
	ld de,0c37fh		;1d98   ; su marca
	ld c,017h		;1d9b   ; el dibujo 0x17
testigo_una_vez:		; si (HL) no es 0 y su marca (DE) aun no, se marca y se pinta el dibujo C
	ld a,(hl)			;1d9d   ; encendido?
	and a			;1d9e   ; 0?
	ret z			;1d9f   ; si: nada
	ex de,hl			;1da0   ; la marca
	ld a,(hl)			;1da1   ; ya pintado?
	and a			;1da2   ; 0?
	ret nz			;1da3   ; no: ya
	ld (hl),001h		;1da4   ; se marca
	ld a,c			;1da6   ; el dibujo
	jp pinta_dibujo		;1da7   ; pintado
testigos_pares:		; cada testigo de 0xC376 (IX) segun dos variables (0xC135 con 0xC13B, ...): 4 + 1 + 2 pares
	ld ix,0c376h		;1daa   ; los estados
	ld hl,0c135h		;1dae   ; las primeras...
	ld de,0c13bh		;1db1   ; ...y las segundas
	ld c,000h		;1db4   ; dibujo 0
	ld b,004h		;1db6   ; 4 pares
	call testigo_par		;1db8   ; los 4
	ld a,(0c13eh)		;1dbb   ; 0xC13E - 5...
	sub 005h		;1dbe   ; - 5
	ld de,0d000h		;1dc0   ; ...en 0xD000 como segunda
	ld (de),a			;1dc3   ; guardado
	ld hl,0c13ah		;1dc4   ; 0xC13A
	ld b,001h		;1dc7   ; 1 par
	call testigo_par		;1dc9   ; el par
	ld hl,0c137h		;1dcc   ; 0xC137 con 0xC139
	ld de,0c139h		;1dcf   ; los testigos
	ld b,002h		;1dd2   ; 2 pares
testigo_par:		; uno y el siguiente (dibujo + 3)
	push hl			;1dd4   ; a salvo
	push de			;1dd5   ; a salvo
	push bc			;1dd6   ; a salvo
	ld b,c			;1dd7   ; B = el dibujo
	call testigo		;1dd8   ; testigo
	pop bc			;1ddb   ; la cuenta
	pop de			;1ddc   ; la segunda
	pop hl			;1ddd   ; la primera
	ld a,c			;1dde   ; el dibujo + 3
	add a,003h		;1ddf   ; + 3
	ld c,a			;1de1   ; en C
	inc ix		;1de2   ; el estado siguiente
	inc hl			;1de4   ; la variable siguiente
	djnz testigo_par		;1de5   ; los B
	ret			;1de7   ; y vuelve
testigo:		; C = 1 (la primera) + 2 (la segunda); si cambia y el estado no es ya 3, se suma y se pinta su dibujo
	ld c,000h		;1de8   ; la primera?
	ld a,(hl)			;1dea   ; la primera
	and a			;1deb   ; 0?
	jr z,L_1DEF		;1dec   ; si
	inc c			;1dee   ; + 1
L_1DEF:
	ex de,hl			;1def   ; la segunda?
	ld a,(hl)			;1df0   ; la segunda
	and a			;1df1   ; 0?
	jr z,L_1DF6		;1df2   ; si
	set 1,c		;1df4   ; + 2
L_1DF6:
	ld a,c			;1df6   ; ninguna: nada
	and a			;1df7   ; 0?
	ret z			;1df8   ; si: nada
	ld a,(ix+000h)		;1df9   ; el estado
	cp 003h		;1dfc   ; 3: ya todo
	ret z			;1dfe   ; si: nada
	cp c			;1dff   ; igual?
	ret z			;1e00   ; si: nada
	or c			;1e01   ; se suma
	ld (ix+000h),a		;1e02   ; el estado nuevo
	dec a			;1e05   ; el dibujo: estado - 1 + B
	add a,b			;1e06   ; + B
pinta_dibujo:		; el dibujo A de la tabla 0x209C: n piezas de 8 x 8 (caracter, y, x)
	ld hl,0209ch		;1e07   ; la tabla de dibujos
	call palabra_b		;1e0a   ; su lista
	ex de,hl			;1e0d   ; en HL
	ld b,(hl)			;1e0e   ; n
	ld a,b			;1e0f   ; 0?
	and a			;1e10   ; 0: nada
	ret z			;1e11   ; si: nada
	inc hl			;1e12   ; la primera
dibujo_pieza:		; una pieza
	ld a,(hl)			;1e13   ; el caracter
	inc hl			;1e14   ; el siguiente
	ld e,(hl)			;1e15   ; E: y
	inc hl			;1e16   ; el siguiente
	ld d,(hl)			;1e17   ; D: x
	inc hl			;1e18   ; el siguiente
	call pinta_car		;1e19   ; 8 x 8
	djnz dibujo_pieza		;1e1c   ; las n
	ret			;1e1e   ; y vuelve
testigo_una_vez6:		; como testigo_una_vez con piezas de 6 x 6
	ld a,(hl)			;1e1f   ; encendido?
	and a			;1e20   ; 0?
	ret z			;1e21   ; si: nada
	ex de,hl			;1e22   ; la marca
	ld a,(hl)			;1e23   ; ya pintado?
	and a			;1e24   ; 0?
	ret nz			;1e25   ; no: ya
	ld (hl),001h		;1e26   ; se marca
	ld a,c			;1e28   ; el dibujo
	ld hl,0209ch		;1e29   ; la tabla
	call palabra_b		;1e2c   ; su lista
	ex de,hl			;1e2f   ; en HL
	ld b,(hl)			;1e30   ; n piezas
	inc hl			;1e31   ; la primera
dibujo_pieza6:		; una pieza de 6 x 6
	ld a,(hl)			;1e32   ; el caracter
	inc hl			;1e33   ; el siguiente
	ld e,(hl)			;1e34   ; E: y
	inc hl			;1e35   ; el siguiente
	ld d,(hl)			;1e36   ; D: x
	inc hl			;1e37   ; el siguiente
	call pinta_car6		;1e38   ; 6 x 6
	djnz dibujo_pieza6		;1e3b   ; las n
	ret			;1e3d   ; y vuelve
testigos_otra_vez:		; pinta 0x214C, los testigos a 0 y otra vez
	call dibujo_214c		;1e3e   ; el dibujo
	call testigos_a_0		;1e41   ; los testigos a 0
	jp testigos		;1e44   ; y otra vez
dibujo_214c:		; las piezas de 0x214C
	ld hl,0214ch		;1e47   ; la lista
	ld b,(hl)			;1e4a   ; n
	inc hl			;1e4b   ; la primera
	jr dibujo_pieza		;1e4c   ; a pintar
prepara_plano:		; el punto del plano: 0xC374 = el byte de 0xCC12 + largo de la pista; 0xC044 = la tabla de puntos de detras; el sprite del punto y la posicion de antes a 0xFFFF
	ld hl,(0cc00h)		;1e4e   ; el largo de la pista
	ld de,0cc12h		;1e51   ; + 0xCC12
	add hl,de			;1e54   ; sumado
	ld a,(hl)			;1e55   ; el byte
	ld (0c374h),a		;1e56   ; 0xC374
	inc hl			;1e59   ; detras
	ld (0c044h),hl		;1e5a   ; la tabla de puntos
	call sprites_plano		;1e5d   ; los sprites del plano
	ld hl,0ffffh		;1e60   ; sin posicion de antes
	ld (0c371h),hl		;1e63
	ld (0c1a4h),hl		;1e66
punto_plano:		; el punto del jugador en el plano (y en BATTLE tambien el del otro)
	ld a,(0c047h)		;1e69   ; BATTLE?
	cp 003h		;1e6c
	call z,punto_otro		;1e6e
	call punto_jugador		;1e71
	ret			;1e74
punto_jugador:		; con la posicion del jugador (0xC111-0xC113): si el punto ha cambiado, su sprite (0xC708) = la palabra de la tabla del plano
	ld hl,0c111h		;1e75   ; la posicion...
	ld de,0d000h		;1e78   ; ...en 0xD000
	ld bc,00003h		;1e7b
	ldir		;1e7e
	ld hl,(0c371h)		;1e80   ; el punto de antes
	ld (0d003h),hl		;1e83
	call punto_indice		;1e86   ; el de ahora
	ret z			;1e89   ; el mismo: nada
	ld hl,(0d003h)		;1e8a
	ld (0c371h),hl		;1e8d
	ld hl,(0d005h)		;1e90   ; Y y X...
	ld (0c708h),hl		;1e93   ; ...del sprite
	ret			;1e96
punto_otro:		; lo mismo con la del otro MSX (0xC1E1) y el sprite 0xC70C
	ld hl,0c1e1h		;1e97   ; la posicion del otro MSX
	ld de,0d000h		;1e9a   ; a 0xD000
	ld bc,00003h		;1e9d
	ldir		;1ea0
	ld hl,(0c1a4h)		;1ea2   ; su punto de antes
	ld (0d003h),hl		;1ea5
	call punto_indice		;1ea8   ; el de ahora
	ret z			;1eab   ; el mismo: nada
	ld hl,(0d003h)		;1eac
	ld (0c1a4h),hl		;1eaf   ; se guarda
	ld hl,(0d005h)		;1eb2   ; Y y X...
	ld (0c70ch),hl		;1eb5   ; ...del sprite
	ret			;1eb8
punto_indice:		; el punto de la posicion de 0xD000 (si 0xC374, de una posicion /128 en vez de /256); Z si es el de antes; si no, 0xD003 = el nuevo y 0xD005 = su palabra de la tabla
	ld hl,(0d001h)		;1eb9   ; la posicion / 256
	ld a,(0c374h)		;1ebc   ; 0xC374?
	and a			;1ebf
	jr z,punto_igual		;1ec0
	ld a,(0d000h)		;1ec2   ; si: / 128
	ld b,a			;1ec5
	ld a,h			;1ec6   ; A:H:L = la posicion de 0xD000-0xD002...
	ld h,l			;1ec7
	ld l,b			;1ec8
	add hl,hl			;1ec9   ; ...x 2
	adc a,a			;1eca
	ld l,h			;1ecb   ; HL = / 128
	ld h,a			;1ecc
punto_igual:		; el mismo que antes?
	ex de,hl			;1ecd
	ld hl,0d004h		;1ece   ; el de antes
	ld a,d			;1ed1   ; la parte alta
	cp (hl)			;1ed2
	jr nz,punto_nuevo		;1ed3
	ld a,e			;1ed5   ; la baja
	dec hl			;1ed6
	cp (hl)			;1ed7
	ret z			;1ed8
punto_nuevo:		; el nuevo: (Y, X) de la tabla
	ex de,hl			;1ed9
	ld (0d003h),hl		;1eda   ; 0xD003 = el punto
	add hl,hl			;1edd   ; 2 bytes por punto
	ex de,hl			;1ede
	ld hl,(0c044h)		;1edf   ; la tabla
	add hl,de			;1ee2
	ld e,(hl)			;1ee3   ; su palabra
	inc hl			;1ee4
	ld d,(hl)			;1ee5
	ex de,hl			;1ee6
	ld (0d005h),hl		;1ee7   ; en 0xD005
	or 001h		;1eea   ; NZ
	ret			;1eec
sprites_plano:		; los patrones de los dos puntos (0x8C), sus colores (16 x 0x0B y 16 x 7 en la VRAM 0x1F420 y 0x1F430) y el del otro escondido
	ld a,003h		;1eed   ; bit 16 a 1
	ld (0faf6h),a		;1eef
	ld a,08ch		;1ef2   ; el patron 0x8C
	ld (0c70ah),a		;1ef4
	ld (0c70eh),a		;1ef7
	ld hl,0f420h		;1efa   ; los colores del primero...
	ld bc,00010h		;1efd
	ld a,00bh		;1f00   ; ...11
	call 08d1bh		;1f02   ; -> carg2 rellena_vram
	ld hl,0f430h		;1f05   ; los del segundo...
	ld bc,00010h		;1f08
	ld a,007h		;1f0b   ; ...7
	call 08d1bh		;1f0d   ; -> carg2 rellena_vram
	ld hl,0c70ch		;1f10   ; Y = 0xE0: no se ve
	ld (hl),0e0h		;1f13
	ret			;1f15
prepara_gasolina:		; el sprite del indicador de la gasolina (4 bytes de 0x1F38 a 0xC704), sus colores (7) y lleno
	ld hl,01f38h		;1f16   ; los 4 bytes
	ld de,0c704h		;1f19
	ld bc,00004h		;1f1c
	ldir		;1f1f
	ld a,003h		;1f21   ; bit 16 a 1
	ld (0faf6h),a		;1f23
	ld hl,0f410h		;1f26   ; sus colores...
	ld bc,00010h		;1f29
	ld a,007h		;1f2c   ; ...7
	call 08d1bh		;1f2e   ; -> carg2 rellena_vram
	ld a,007h		;1f31   ; el dibujo 7
	ld hl,0c373h		;1f33
	jr $+19		;1f36

; ----------------------------------------------------------------------
; DATOS sprite_indicador: Y, X, patron y color del sprite del indicador
;   0x1f38..0x1f3c  (4 bytes)
DATA_sprite_indicador:
	defb 000h,000h,0f4h,000h	; 1f38

; ======================================================================
; CODIGO 0x1f3c..0x1f5c  (32 bytes)
; ======================================================================


indicador:		; el indicador de la gasolina (FUEL): los 3 bits altos de 0xC41B (la gasolina) dan la posicion del sprite (0x1F5C) y su patron x 4
	ld a,(0c41bh)		;1f3c   ; 0xC41B...
	rlca			;1f3f   ; ...los 3 bits altos
	rlca			;1f40   ; rotado
	rlca			;1f41   ; rotado
	and 007h		;1f42   ; de 0 a 7
	ld hl,0c373h		;1f44
	cp (hl)			;1f47   ; el mismo: nada
	ret z			;1f48   ; si
indicador_pon:		; 0xC373 = A; Y y X de 0x1F5C[A]; patron A x 4
	ld (hl),a			;1f49
	ld hl,01f5ch		;1f4a   ; la tabla
	call 08062h		;1f4d   ; -> carg2 palabra_tabla
	ld (0c704h),hl		;1f50   ; Y y X
	ld a,(0c373h)		;1f53
	add a,a			;1f56   ; x 4
	add a,a			;1f57
	ld (0c706h),a		;1f58   ; el patron
	ret			;1f5b

; ----------------------------------------------------------------------
; DATOS pos_indicador: 8 palabras (Y, X) del sprite del indicador
;   0x1f5c..0x1f6c  (16 bytes)
DATA_pos_indicador:
	defb 08bh,0aah,08bh,0ach,08bh,0aeh,08bh,0b0h,08bh,0b3h,08bh,0b3h,08bh,0b3h,08bh,0b3h	; 1f5c  ................

; ======================================================================
; CODIGO 0x1f6c..0x1f91  (37 bytes)
; ======================================================================


puesto_pinta:		; en el GRAND PRIX con RACE: el puesto (0xC103) en (0xD8, 0xC8)
	ld a,(0c047h)		;1f6c   ; GRAND PRIX?
	and a			;1f6f
	ret nz			;1f70
	ld a,(0c04eh)		;1f71   ; RACE?
	and a			;1f74
	ret z			;1f75
	ld a,(0c103h)		;1f76   ; el puesto
	ld hl,0d000h		;1f79
	ld (hl),a			;1f7c
	ld de,0d8c8h		;1f7d   ; en (0xD8, 0xC8)
	jp dos_cifras		;1f80
vuelta_pinta:		; la vuelta: vueltas que quedan (0xC101) + 1 en (0x18, 0xC8)
	ld hl,0d000h		;1f83
	ld a,(0c101h)		;1f86   ; las que quedan...
	inc a			;1f89   ; ...+ 1
	ld (hl),a			;1f8a
	ld de,018c8h		;1f8b   ; en (0x18, 0xC8)
	jp dos_cifras_b		;1f8e

; ----------------------------------------------------------------------
; DATOS resto: codigo que nadie llama: dos parejas de cifras de 0xD005 en
;   (0xA8, 0xC8) y (0x90, 0xC8)
;   0x1f91..0x1fa1  (16 bytes)
DATA_1F91:
	defb 021h,005h,0d0h,011h,0c8h,0a8h,0cdh,0f4h,01fh,023h,011h,0c8h,090h,0c3h,0f4h,01fh	; 1f91  !........#......

; ======================================================================
; CODIGO 0x1fa1..0x1fc6  (37 bytes)
; ======================================================================


tiempo_pinta:		; 0x403D y, si 0xC185 < 10, el tiempo de la vuelta: 0xC183, 0xC184 y 0xC185 en (0x68, 0xC8), (0x50, 0xC8) y (0x38, 0xC8)
	call 0403dh		;1fa1   ; -> carr3b diferencia | de la segunda pieza
	ld a,(0c185h)		;1fa4   ; 0xC185
	cp 00ah		;1fa7   ; 10 o mas: no se pinta
	ret nc			;1fa9
	ld hl,0c183h		;1faa   ; las centesimas
	ld de,068c8h		;1fad   ; en (0x68, 0xC8)
	call dos_cifras		;1fb0
	inc hl			;1fb3   ; los segundos
	ld de,050c8h		;1fb4   ; en (0x50, 0xC8)
	call dos_cifras		;1fb7
	inc hl			;1fba   ; los minutos
	ld de,038c8h		;1fbb   ; en (0x38, 0xC8)
	jp dos_cifras_b		;1fbe
pinta_cifras:		; pinta B cifras BCD (de HL hacia atras) en (D, E): caracteres 0x50-0x59 y los ceros de delante en blanco
	ld c,000h		;1fc1   ; en blanco hasta la primera que no sea 0
	jp cifra_baja		;1fc3   ; a la baja

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1fc6..0x1fc8  (2 bytes)
DATA_1FC6:
	defb 00eh,000h	; 1fc6

; ======================================================================
; CODIGO 0x1fc8..0x202e  (102 bytes)
; ======================================================================


cifras_par:		; las dos de un byte
	dec b			;1fc8   ; la ultima?
	jr nz,L_1FCD		;1fc9   ; no: tal cual
	ld c,0ffh		;1fcb   ; ...el 0 se pinta
L_1FCD:
	ld a,(hl)			;1fcd   ; la cifra
	rra			;1fce   ; la alta
	rra			;1fcf   ; rotada
	rra			;1fd0   ; rotada
	rra			;1fd1   ; rotada
	call cifra		;1fd2   ; pintada
cifra_baja:		; la baja
	ld a,(hl)			;1fd5   ; la cifra
	dec b			;1fd6   ; la ultima?
	jr nz,cifra_baja2		;1fd7   ; no
	ld c,0ffh		;1fd9   ; si: el 0 se pinta
cifra_baja2:		; sigue
	inc b			;1fdb   ; otra vez
	call cifra		;1fdc   ; pintada
	dec hl			;1fdf   ; el byte anterior
	djnz cifras_par		;1fe0   ; las demas
	ret			;1fe2   ; y vuelve
cifra:		; pinta la cifra A (0 en blanco si aun no hubo otra) y avanza 8
	and 00fh		;1fe3   ; la cifra
	jr z,cifra_car		;1fe5   ; una cifra distinta de 0...
	ld c,0ffh		;1fe7   ; ...las de detras se pintan
cifra_car:		; el caracter 0x50 + cifra
	add a,050h		;1fe9   ; el caracter
	and c			;1feb   ; en blanco si C = 0
	call pinta_car		;1fec   ; pintada
	ld a,d			;1fef   ; x...
	add a,008h		;1ff0   ; ...+ 8
	ld d,a			;1ff2   ; guardada
	ret			;1ff3   ; y vuelve
dos_cifras:		; las dos cifras BCD de (HL) con los caracteres 0x40-0x49 en (D, E)
	ld a,(hl)			;1ff4   ; el byte
	rra			;1ff5   ; la alta
	rra			;1ff6   ; rotada
	rra			;1ff7   ; rotada
	rra			;1ff8   ; rotada
	call cifra40		;1ff9   ; pintada
	ld a,(hl)			;1ffc   ; la baja
cifra40:		; el caracter 0x40 + cifra y avanza 8
	and 00fh		;1ffd   ; la cifra
	add a,040h		;1fff   ; + 0x40
	call pinta_car		;2001   ; pinta_car
	ld a,d			;2004   ; 8 a la derecha
	add a,008h		;2005   ; + 8
	ld d,a			;2007   ; guardada
	ret			;2008   ; y vuelve
dos_cifras_b:		; igual, con la alta en blanco si es 0
	ld c,000h		;2009   ; C = 0: aun en blanco
	ld a,(hl)			;200b   ; la cifra alta
	rra			;200c   ; rotada
	rra			;200d   ; rotada
	rra			;200e   ; rotada
	rra			;200f   ; rotada
	and 00fh		;2010   ; de 0 a 9
	jr z,cifra40b		;2012   ; la alta 0: en blanco
	ld c,0ffh		;2014   ; C = 0xFF
cifra40b:		; pinta
	call cifra40c		;2016   ; la alta
	ld a,(hl)			;2019   ; la baja...
	ld c,0ffh		;201a   ; ...siempre
cifra40c:		; el caracter, en blanco si C = 0
	add a,040h		;201c   ; + 0x40
	and c			;201e   ; en blanco si C = 0
	call pinta_car		;201f   ; pinta_car
	ld a,d			;2022   ; 8 a la derecha
	add a,008h		;2023   ; + 8
	ld d,a			;2025   ; guardada
	ret			;2026   ; y vuelve
pieza_lista:		; una pieza (caracter, y, x) de HL
	call lee_pieza		;2027   ; el caracter y donde
	call pinta_car		;202a   ; pintado
	ret			;202d   ; y vuelve

; ----------------------------------------------------------------------
; DATOS resto2: codigo que nadie llama: una pieza de 6 x 6 de la lista
;   0x202e..0x2035  (7 bytes)
DATA_202E:
	defb 0cdh,035h,020h,0cdh,05ch,020h,0c9h	; 202e

; ======================================================================
; CODIGO 0x2035..0x207e  (73 bytes)
; ======================================================================


lee_pieza:		; A = caracter, DE = (x, y)
	ld a,(hl)			;2035   ; el caracter
	inc hl			;2036   ; el siguiente
	ld e,(hl)			;2037   ; E: y
	inc hl			;2038   ; el siguiente
	ld d,(hl)			;2039   ; D: x
	inc hl			;203a   ; el siguiente
	ret			;203b   ; y vuelve
tabla3:		; HL += A x 3
	ld b,a			;203c   ; A...
	add a,a			;203d   ; ...x 2...
	add a,b			;203e   ; ...+ A: x 3
	jp 0806bh		;203f   ; -> carg2 suma_hl
palabra_b:		; DE = palabra A de la tabla HL
	add a,a			;2042   ; x 2
	call 0806bh		;2043   ; -> carg2 suma_hl
	ld e,(hl)			;2046   ; la palabra en DE
	inc hl			;2047
	ld d,(hl)			;2048
	ret			;2049
pinta_car:		; el caracter A (8 x 8) de la fuente del marcador (pagina 1, desde la fila 0x80) en (D, E) de la pagina 0
	push bc			;204a   ; guarda...
	push hl			;204b
	push de			;204c
	call en_fuente_m		;204d   ; en la fuente
	ld bc,00808h		;2050   ; 8 x 8
	ld a,001h		;2053   ; de la pagina 1 a la 0
	call 082afh		;2055   ; -> carg2 copia
	pop de			;2058   ; ...y vuelve
	pop hl			;2059
	pop bc			;205a
	ret			;205b   ; y vuelve
pinta_car6:		; lo mismo con 6 x 6
	push bc			;205c   ; guarda...
	push hl			;205d
	push de			;205e
	call en_fuente_m		;205f   ; donde esta en la fuente
	ld bc,00606h		;2062   ; 6 x 6
	ld a,001h		;2065   ; de la pagina 1 a la 0
	call 082afh		;2067   ; -> carg2 copia
	pop de			;206a   ; ...y vuelve
	pop hl			;206b
	pop bc			;206c
	ret			;206d   ; y vuelve
en_fuente_m:		; H, L = el caracter A en la fuente del marcador: (A mod 32) x 8, 0x80 + (A / 32) x 8
	ld b,a			;206e   ; guardado
	and 01fh		;206f   ; columna
	add a,a			;2071   ; x 8
	add a,a			;2072
	add a,a			;2073
	ld h,a			;2074   ; H = x
	ld a,b			;2075   ; el caracter
	and 0e0h		;2076   ; fila
	rrca			;2078   ; / 4: x 8 por fila
	rrca			;2079
	add a,080h		;207a   ; + 0x80
	ld l,a			;207c   ; L = y
	ret			;207d   ; y vuelve

; ----------------------------------------------------------------------
; DATOS piezas: las piezas del marcador: la marcha en blanco (0x207E) y
;   pintada (0x208D), los dibujos de los testigos (palabras de 0x209C) y la
;   lista de 0x214C
;   0x207e..0x2189  (267 bytes)
DATA_piezas:
	defb 05ah,0a3h,0aah,05bh,0b3h,0aah,05ch,0a3h,0b4h,05dh,0b3h,0b4h,05eh,0a3h,0c0h,04ah	; 207e  Z..[..\..]..^..J
	defb 0a3h,0aah,04bh,0b3h,0aah,04ch,0a3h,0b4h,04dh,0b3h,0b4h,04eh,0a3h,0c0h,01ah,021h	; 208e  ..K..L..M..N...!
	defb 025h,021h,030h,021h,013h,021h,021h,021h,029h,021h,0efh,020h,0fbh,020h,003h,021h	; 209e  %!0!.!!!)!. . .!
	defb 0e7h,020h,0f7h,020h,0ffh,020h,03bh,021h,037h,021h,042h,021h,0f3h,020h,0cch,020h	; 20ae  . . . .!7!B!. .
	defb 00bh,021h,0ebh,020h,0cch,020h,007h,021h,0cdh,020h,0d4h,020h,00fh,021h,000h,002h	; 20be  .!. . .!. . .!..
	defb 001h,084h,0dfh,002h,084h,0eah,006h,00bh,08ch,0e0h,00ch,092h,0e0h,00dh,08ch,0eah	; 20ce  ................
	defb 00eh,092h,0eah,00fh,0adh,0e0h,010h,0adh,0eah,001h,004h,08dh,0d8h,001h,003h,085h	; 20de  ................
	defb 0d8h,001h,008h,08dh,0f0h,001h,007h,085h,0f0h,001h,005h,08dh,0d8h,001h,009h,08dh	; 20ee  ................
	defb 0f0h,001h,006h,08dh,0d8h,001h,00ah,08dh,0f0h,001h,034h,085h,0d8h,001h,035h,085h	; 20fe  ..........4...5.
	defb 0f0h,001h,019h,0a5h,0e4h,002h,011h,0a5h,0d8h,012h,0adh,0d8h,002h,015h,0a5h,0f0h	; 210e  ................
	defb 016h,0adh,0f0h,001h,013h,0adh,0d8h,001h,017h,0adh,0f0h,002h,011h,0a5h,0d8h,014h	; 211e  ................
	defb 0adh,0d8h,002h,015h,0a5h,0f0h,018h,0adh,0f0h,001h,01ah,0adh,0e4h,002h,01bh,0b3h	; 212e  ................
	defb 0e0h,01ch,0b3h,0e8h,003h,01ah,0adh,0e4h,01dh,0b3h,0e0h,01eh,0b3h,0e8h,014h,022h	; 213e  ..............."
	defb 085h,0d8h,023h,08dh,0d8h,024h,085h,0f0h,025h,08dh,0f0h,020h,084h,0dfh,021h,084h	; 214e  ..#..$..%.. ..!.
	defb 0eah,026h,08ch,0e0h,027h,094h,0e0h,028h,08ch,0e8h,029h,094h,0e8h,02ah,0adh,0e0h	; 215e  .&..'..(..)..*..
	defb 02bh,0adh,0eah,030h,0a5h,0e4h,02ch,0a5h,0d8h,02dh,0adh,0d8h,02eh,0a5h,0f0h,02fh	; 216e  +..0..,..-...../
	defb 0adh,0f0h,031h,0adh,0e4h,032h,0b3h,0e0h,033h,0b3h,0e8h	; 217e  ..1..2..3..

; ======================================================================
; CODIGO 0x2189..0x229f  (278 bytes)
; ======================================================================


prepara_carrera:		; la puesta a cero de la carrera: registros del VDP, 0xC100-0xC13F y 0xC400-0xCFFF a 0, variables de salida, los ajustes del coche pasados a sus valores, las vueltas, los dibujos de los sprites y la tabla de sprites de abajo
	ld a,002h		;2189   ; la pantalla se enciende dentro de 2 cuadros
	ld (0c09eh),a		;218b
	call registros_carrera		;218e   ; los registros del VDP
	ld hl,0c100h		;2191   ; 0xC100-0xC13F a 0
	ld de,0c101h		;2194   ; las vueltas que quedan
	ld bc,0003fh		;2197
	ld (hl),000h		;219a
	ldir		;219c
	ld hl,0c400h		;219e   ; 0xC400-0xCFFF a 0
	ld de,0c401h		;21a1
	ld bc,00bffh		;21a4
	ld (hl),000h		;21a7
	ldir		;21a9
	xor a			;21ab   ; a 0: 0xC190, 0xC029, 0xC196, 0xC03A, 0xC432, 0xC192, 0xC09C y 0xC0A5
	ld (0c190h),a		;21ac
	ld (0c029h),a		;21af   ; el desplazamiento vertical
	ld (0c196h),a		;21b2
	ld (0c03ah),a		;21b5
	ld (0c432h),a		;21b8
	ld (0c192h),a		;21bb
	ld (0c190h),a		;21be
	ld (0c09ch),a		;21c1
	ld (0c0a5h),a		;21c4
	inc a			;21c7   ; 0xC433 = 1
	ld (0c433h),a		;21c8
	ld a,0ffh		;21cb   ; 0xC053 = 0xFF
	ld (0c053h),a		;21cd
	ld hl,09999h		;21d0   ; 9999 en 0xC43C-0xC43E
	ld (0c43ch),hl		;21d3
	ld (0c43dh),hl		;21d6   ; (0xC43C-0xC43E)
	ld hl,(0c05dh)		;21d9   ; los ajustes de 0xC05D-0xC05F...
	ld a,l			;21dc   ; el primero
	call convierte		;21dd   ; ...0xC05D convertido a 0xC449
	ld (0c449h),a		;21e0   ; el tiempo (seco o lluvia)
	ld a,h			;21e3   ; ...0xC05E
	call convierte		;21e4
	ld (0c05eh),a		;21e7
	ld a,(0c05fh)		;21ea   ; ...0xC05F
	call convierte		;21ed
	ld (0c05fh),a		;21f0
	ld de,00708h		;21f3   ; 0xC44A = 0x708 + R x 4 (al azar)
	ld a,r		;21f6
	ld l,a			;21f8   ; R...
	ld h,000h		;21f9
	add hl,hl			;21fb   ; ...x 4
	add hl,hl			;21fc
	add hl,de			;21fd   ; + 0x708
	ld (0c44ah),hl		;21fe
	call calcula_c11f		;2201   ; 0xC11F de los neumaticos, la suspension y el aleron
	call calcula_c36c		;2204   ; 0xC36C del aleron
	call prepara_cambio		;2207   ; el cambio
	call prepara_motor		;220a   ; 0xC1A3 del motor
	call prepara_susp		;220d   ; 0xC131 de la suspension
	call prepara_salida		;2210   ; 0x356C y lo de la salida
	ld a,(0c059h)		;2213   ; sin mando (la demostracion)...
	and a			;2216
	jr z,prep_sprites		;2217
	ld a,002h		;2219   ; ...2 vueltas
	ld (0c101h),a		;221b   ; las vueltas que quedan
prep_sprites:		; los dibujos de los sprites, la tabla de abajo y 0xC09B = 1
	call lee_sprites		;221e   ; los dibujos de los sprites
	call sprites_abajo		;2221   ; la tabla de abajo
	ld a,001h		;2224
	ld (0c09bh),a		;2226
	ret			;2229
salida_battle:		; en BATTLE: el otro coche (0xC550) activo, 0xC104 = 1; con 0xC049 el jugador sale a un lado (0xC404 = 0x60); si no, al otro (0xA0), un poco por detras, y 0xC432 = 1, 0xC427 = 0x140, 0xC425 = 16
	ld a,(0c047h)		;222a   ; BATTLE?
	cp 003h		;222d
	ret nz			;222f
	ld a,001h		;2230   ; el otro coche activo
	ld (0c550h),a		;2232   ; el primer rival
	ld (0c104h),a		;2235
	ld a,(0c049h)		;2238   ; 0xC049?
	and a			;223b
	jr z,L_2244		;223c
	ld a,060h		;223e   ; un lado
	ld (0c404h),a		;2240   ; el lado del coche
	ret			;2243
L_2244:
	ld a,0a0h		;2244   ; el otro lado
	ld (0c404h),a		;2246   ; 0xC404 = 0xA0
	ld hl,(0c116h)		;2249   ; el largo de la pista - 1...
	dec hl			;224c
	ld (0c112h),hl		;224d   ; ...la posicion
	ld a,080h		;2250   ; 0xC111 = 0x80
	ld (0c111h),a		;2252
	ld a,001h		;2255   ; 0xC432 = 1: la salida no cuenta como vuelta
	ld (0c432h),a		;2257
	ld hl,00140h		;225a   ; 0xC427 = 0x140
	ld (0c427h),hl		;225d
	ld a,010h		;2260   ; 0xC425 = 16
	ld (0c425h),a		;2262
	ret			;2265
convierte:		; A: 0 = 0, 3 = 2, los demas + 1
	and a			;2266
	ret z			;2267
	cp 003h		;2268
	jr nz,mas1		;226a
	ld a,001h		;226c
mas1:		; A + 1
	inc a			;226e
	ret			;226f
calcula_c11f:		; 0xC11F/0xC120 a partir de los neumaticos (0xC353, tabla 0x229F), la suspension (0xC355, tabla 0x22B3) y el aleron (0xC357, tabla 0x22C3), combinados por 0x6A82
	ld a,(0c353h)		;2270   ; los neumaticos (dureza)
	ld hl,0229fh		;2273
	call 08062h		;2276   ; -> carg2 palabra_tabla
	ex de,hl			;2279   ; DE = el de los neumaticos
	ld a,(0c355h)		;227a   ; la suspension
	ld hl,022b3h		;227d
	call 08062h		;2280   ; -> carg2 palabra_tabla
	ex de,hl			;2283   ; HL = el de los neumaticos, DE = el de la suspension
	ld c,l			;2284
	ld b,e			;2285
	call 06a82h		;2286   ; -> carr3b suma_f | se combinan
	ld l,c			;2289   ; el resultado en HL
	ex de,hl			;228a   ; DE = el resultado
	ld a,(0c357h)		;228b   ; el aleron
	ld hl,022c3h		;228e
	call 08062h		;2291   ; -> carg2 palabra_tabla
	ex de,hl			;2294
	ld c,l			;2295
	ld b,e			;2296
	call 06a82h		;2297   ; -> carr3b suma_f | se combinan
	ld l,c			;229a   ; el resultado
	ld (0c11fh),hl		;229b   ; 0xC11F
	ret			;229e

; ----------------------------------------------------------------------
; DATOS tablas_ajustes: palabras por dureza de neumatico (0x229F), suspension
;   (0x22B3) y aleron (0x22C3)
;   0x229f..0x22d3  (52 bytes)
DATA_tablas_ajustes:
	defb 008h,0b0h,008h,0aah,008h,0a4h,008h,0a0h,008h,098h,008h,090h,008h,088h,008h,080h	; 229f  ................
	defb 007h,0f0h,007h,0e0h,005h,0d0h,005h,0e0h,005h,0f0h,006h,080h,006h,090h,006h,0a0h	; 22af  ................
	defb 006h,0b0h,006h,0c0h,006h,0f0h,007h,080h,007h,090h,007h,0a0h,007h,0a8h,007h,0b0h	; 22bf  ................
	defb 007h,0b8h,007h,0c0h	; 22cf

; ======================================================================
; CODIGO 0x22d3..0x22e0  (13 bytes)
; ======================================================================


calcula_c36c:		; 0xC36C = palabra de 0x22E0[aleron]
	ld a,(0c357h)		;22d3   ; el aleron
	ld hl,022e0h		;22d6
	call 08062h		;22d9   ; -> carg2 palabra_tabla
	ld (0c36ch),hl		;22dc
	ret			;22df

; ----------------------------------------------------------------------
; DATOS tabla_aleron: 8 palabras por el aleron (0xC357)
;   0x22e0..0x22f0  (16 bytes)
DATA_tabla_aleron:
	defb 0ffh,0e0h,0ffh,0e8h,0ffh,0f0h,0ffh,0f8h,000h,080h,000h,088h,000h,090h,000h,098h	; 22e0  ................

; ======================================================================
; CODIGO 0x22f0..0x2346  (86 bytes)
; ======================================================================


recalcula_aleron:		; 0xC36C y el aleron otra vez sobre 0xC11F
	call calcula_c36c		;22f0   ; 0xC36C
	ld a,(0c357h)		;22f3   ; el aleron
	ld hl,022c3h		;22f6   ; su tabla
	call 08062h		;22f9   ; -> carg2 palabra_tabla
	ex de,hl			;22fc
	ld b,e			;22fd
	ld hl,(0c11fh)		;22fe   ; 0xC11F
	ld c,l			;2301
	call 06a82h		;2302   ; -> carr3b suma_f | se combinan
	ld l,c			;2305
	ld (0c11fh),hl		;2306   ; 0xC11F
	ret			;2309
recalcula_susp:		; la suspension otra vez sobre 0xC11F y 0xC131
	ld a,(0c355h)		;230a   ; la suspension
	ld hl,022b3h		;230d   ; su tabla
	call 08062h		;2310   ; -> carg2 palabra_tabla
	ex de,hl			;2313
	ld hl,(0c11fh)		;2314   ; 0xC11F
	ld c,l			;2317
	ld b,e			;2318
	call 06a82h		;2319   ; -> carr3b suma_f | se combinan
	ld l,c			;231c
	ld (0c11fh),hl		;231d   ; 0xC11F
	call prepara_susp		;2320   ; y 0xC131
	ret			;2323
prepara_cambio:		; 0xC100 = manual o automatico (0xC35A), 0xC13E = 5 y los 10 bytes del cambio (0xC358, tabla 0x2346) a 0xC360
	ld a,(0c35ah)		;2324   ; manual o automatico
	ld (0c100h),a		;2327
	ld a,005h		;232a   ; 0xC13E = 5
	ld (0c13eh),a		;232c
	ld a,(0c358h)		;232f   ; el cambio...
	ld c,a			;2332
	add a,a			;2333   ; ...x 10
	add a,a			;2334
	add a,c			;2335
	add a,a			;2336
	ld hl,02346h		;2337
	call 0806bh		;233a   ; -> carg2 suma_hl
	ld de,0c360h		;233d   ; a 0xC360...
	ld bc,0000ah		;2340   ; ...10 bytes
	ldir		;2343
	ret			;2345

; ----------------------------------------------------------------------
; DATOS tabla_cambio: 10 bytes por cambio (HI GEAR, BALANCED, LOW GEAR)
;   0x2346..0x2364  (30 bytes)
DATA_tabla_cambio:
	defb 001h,0c8h,001h,080h,000h,0c0h,000h,090h,0ffh,0e0h,001h,0c8h,001h,090h,000h,0d0h	; 2346  ................
	defb 000h,0a0h,0ffh,0f0h,001h,0c8h,001h,0a0h,000h,0f0h,000h,0a0h,000h,098h	; 2356  ..............

; ======================================================================
; CODIGO 0x2364..0x23ea  (134 bytes)
; ======================================================================


prepara_motor:		; 0xC1A3 = 20, o con 0xC351 (la carroceria) 0x1C (motor V8) o 0x1E (V6)
	ld a,(0c351h)		;2364   ; 0xC351
	and a			;2367
	jr z,motor_20		;2368
	ld a,(0c350h)		;236a   ; el motor
	and a			;236d
	ld a,01ch		;236e   ; V8: 0x1C
	jr nz,L_2374		;2370
	ld a,01eh		;2372   ; V6: 0x1E
L_2374:
	ld (0c1a3h),a		;2374
	ret			;2377
motor_20:		; 0xC1A3 = 20
	ld a,014h		;2378
	ld (0c1a3h),a		;237a
	ret			;237d
prepara_salida:		; 0x356C y prepara_salida2
	call nada_356c		;237e   ; nada
	call prepara_salida2		;2381   ; lo demas
	ret			;2384   ; y vuelve
prepara_parrilla:		; la posicion del jugador en la parrilla (0xC121 = largo de la pista - 18, 0xC429 + 15), 0x2C7E, y una tabla de 80 palabras hacia atras desde 0xC4FE que crecen cada vez mas (pasos de 8 en 8)
	ld hl,(0c116h)		;2385   ; el largo de la pista...
	ld de,0ffeeh		;2388   ; ...- 18
	add hl,de			;238b   ; restado
	ld (0c121h),hl		;238c   ; 0xC121: la entrada de boxes
	ld de,0000fh		;238f   ; + 15
	add hl,de			;2392   ; sumado
	ld (0c429h),hl		;2393   ; 0xC429
	call prepara_paisaje		;2396   ; el paisaje
	ld hl,001c0h		;2399   ; 0xC427 = 0x1C0
	ld (0c427h),hl		;239c   ; guardado
	ld a,001h		;239f   ; 0xC423 = 1
	ld (0c423h),a		;23a1   ; guardado
	ld a,038h		;23a4   ; 0xC425 = 0x38
	ld (0c425h),a		;23a6   ; guardado
	ld hl,00800h		;23a9   ; 0xC421 = 0x800
	ld (0c421h),hl		;23ac   ; guardado
	ld hl,00000h		;23af   ; HL = 0...
	ld d,h			;23b2   ; ...DE = 0
	ld e,l			;23b3
	ld ix,0c4feh		;23b4   ; la tabla de detras a delante
	ld bc,00008h		;23b8   ; el paso crece 8
	exx			;23bb   ; a los otros
	ld b,050h		;23bc   ; 80 palabras
parrilla_sig:		; una palabra
	exx			;23be   ; otra vez
	ld a,c			;23bf   ; el paso += 8
	add a,e			;23c0   ; + E
	ld e,a			;23c1   ; E
	ld a,b			;23c2   ; + D
	adc a,d			;23c3   ; con acarreo
	ld d,a			;23c4   ; D
	add hl,de			;23c5   ; la curva += paso
	ld (ix+000h),l		;23c6   ; a la tabla
	ld (ix+001h),h		;23c9   ; la alta
	dec ix		;23cc   ; la palabra de antes
	dec ix		;23ce
	exx			;23d0   ; a los otros
	djnz parrilla_sig		;23d1   ; las 80
	ret			;23d3   ; y vuelve
registros_carrera:		; espera al VDP y escribe 5 registros de 0x23EA
	call 0819bh		;23d4   ; -> carg2 espera_vdp | espera_vdp
	ld b,005h		;23d7   ; 5
	ld hl,023eah		;23d9
registro_sig:		; uno
	push bc			;23dc   ; a salvo
	ld c,(hl)			;23dd   ; C = registro
	inc hl			;23de   ; el siguiente
	ld b,(hl)			;23df   ; B = valor
	inc hl			;23e0   ; el siguiente
	push hl			;23e1   ; a salvo
	call 08d95h		;23e2   ; -> carg2 escribe_reg | escribe_reg
	pop hl			;23e5   ; la lista
	pop bc			;23e6   ; la cuenta
	djnz registro_sig		;23e7   ; los 5
	ret			;23e9   ; y vuelve

; ----------------------------------------------------------------------
; DATOS registros: R#1 = 0x62, R#5 = 0xEF, R#6 = 0x1F, R#11 = 1, R#25 = 3
;   0x23ea..0x23f4  (10 bytes)
DATA_registros:
	defb 001h,062h,005h,0efh,006h,01fh,00bh,001h,019h,003h	; 23ea  .b........

; ======================================================================
; CODIGO 0x23f4..0x2448  (84 bytes)
; ======================================================================


prepara_salida2:		; 0xC400-0xC406 de 0x2448, 0xC40B = 8, 0xC40C = 0xC411 = 3, los tiempos (0xC180-0xC185) a 0, las vueltas del circuito (tabla 0x2492) en 0xC101 y 0xCA28, los neumaticos, 0xC11A = 0x320, 0xC41B = 0xFF, 0xC36A = 0xF009; en BATTLE, 0xC402 = 0x6C
	ld hl,02448h		;23f4   ; 7 bytes
	ld de,0c400h		;23f7   ; a 0xC400
	ld bc,00007h		;23fa
	ldir		;23fd
	ld a,008h		;23ff   ; 0xC40B = 8
	ld (0c40bh),a		;2401   ; el volante
	ld a,003h		;2404   ; 0xC40C = 0xC411 = 3
	ld (0c40ch),a		;2406
	ld (0c411h),a		;2409
	ld hl,00000h		;240c   ; los tiempos a 0
	ld (0c180h),hl		;240f
	ld (0c182h),hl		;2412
	ld (0c184h),hl		;2415
	ld de,02492h		;2418   ; la tabla de vueltas
	ld hl,(0c039h)		;241b   ; el circuito
	ld h,000h		;241e
	add hl,de			;2420
	ld a,(hl)			;2421
	ld (0c101h),a		;2422   ; las vueltas que quedan
	ld (0ca28h),a		;2425   ; y las del circuito
	call prepara_neumaticos		;2428   ; los neumaticos
	ld hl,00320h		;242b   ; 0xC11A = 0x320
	ld (0c11ah),hl		;242e   ; las revoluciones
	ld a,0ffh		;2431   ; 0xC41B = 0xFF
	ld (0c41bh),a		;2433
	ld hl,0f009h		;2436   ; 0xC36A = 0xF009
	ld (0c36ah),hl		;2439
	ld a,(0c047h)		;243c   ; BATTLE?
	cp 003h		;243f
	ret nz			;2441
	ld a,06ch		;2442   ; 0xC402 = 0x6C
	ld (0c402h),a		;2444
	ret			;2447

; ----------------------------------------------------------------------
; DATOS salida: 7 bytes de 0xC400
;   0x2448..0x244f  (7 bytes)
DATA_salida:
	defb 001h,000h,070h,000h,080h,000h,0ffh	; 2448

; ======================================================================
; CODIGO 0x244f..0x2465  (22 bytes)
; ======================================================================


prepara_neumaticos:		; 0xC129, 0xC12B, 0xC12D y 0xC12F = palabra de 0x2465[dureza (0xC353)]
	ld a,(0c353h)		;244f   ; la dureza de los neumaticos
	ld hl,02465h		;2452   ; su tabla
	call 08062h		;2455   ; -> carg2 palabra_tabla
	ld (0c129h),hl		;2458   ; los cuatro (0xC129-0xC130)
	ld (0c12bh),hl		;245b
	ld (0c12dh),hl		;245e
	ld (0c12fh),hl		;2461
	ret			;2464

; ----------------------------------------------------------------------
; DATOS tabla_neumaticos: 8 palabras por dureza
;   0x2465..0x2475  (16 bytes)
DATA_tabla_neumaticos:
	defb 000h,088h,000h,080h,000h,078h,000h,068h,000h,058h,000h,048h,000h,038h,000h,020h	; 2465  .....x.h.X.H.8.

; ======================================================================
; CODIGO 0x2475..0x2482  (13 bytes)
; ======================================================================


prepara_susp:		; 0xC131 = palabra de 0x2482[suspension (0xC355)]
	ld a,(0c355h)		;2475   ; la suspension
	ld hl,02482h		;2478
	call 08062h		;247b   ; -> carg2 palabra_tabla
	ld (0c131h),hl		;247e
	ret			;2481

; ----------------------------------------------------------------------
; DATOS tabla_susp: 8 palabras por suspension y las vueltas de cada circuito
;   desde 0x2492 (16 bytes)
;   0x2482..0x24a2  (32 bytes)
DATA_tabla_susp:
	defb 000h,000h,000h,010h,000h,030h,000h,040h,000h,060h,000h,080h,000h,090h,000h,0a0h	; 2482  .....0.@.`......
	defb 007h,006h,007h,007h,006h,007h,007h,006h,005h,007h,005h,006h,007h,007h,006h,007h	; 2492  ................

; ======================================================================
; CODIGO 0x24a2..0x2541  (159 bytes)
; ======================================================================


prepara_todo:		; el fondo de la pantalla, pantalla negra, la paleta, la cabina, la parrilla, los rellenos, 0x3032, 0x2651, los dibujos de 864, la cabecera del circuito, otra vez la carrera y 0x7FE0
	call paisaje		;24a2   ; el paisaje del circuito
	call 08116h		;24a5   ; -> carg2 apaga_pantalla | pantalla negra
	call paleta_carrera		;24a8   ; la paleta
	call prepara_cabina		;24ab   ; la cabina y los marcadores
	call prepara_parrilla		;24ae   ; la parrilla
	call rellenos		;24b1   ; los rellenos de color
	call pinta_carretera		;24b4
	call pinta_c19f		;24b7
	call lee_864		;24ba   ; los dibujos de 864
	call lee_cabecera		;24bd   ; la cabecera del circuito
	call 08a81h		;24c0   ; -> carg2 lee_carrera | lee_carrera
	call 07fe0h		;24c3   ; -> carr3b color_cielo
	ret			;24c6
prepara_otra:		; lo mismo para la carrera que vuelve a empezar (paso 6)
	call paleta_carrera		;24c7   ; la paleta
	call rellenos		;24ca   ; los rellenos
	call lee_864		;24cd   ; los dibujos de 864
	call pinta_carretera		;24d0
	call prepara_paisaje		;24d3   ; el paisaje
	call pinta_c19f		;24d6
	jp 07fe0h		;24d9   ; -> carr3b color_cielo
lee_sprites:		; los dibujos de los sprites: 2 sectores desde el 1104 descomprimidos en la VRAM 0x1F800, y la tabla de abajo (0xC700) con Y = 0xE0
	ld de,00450h		;24dc   ; desde el 1104...
	ld hl,00200h		;24df   ; ...2 sectores
	call 0892bh		;24e2   ; -> carg2 lee_d000
	ld a,003h		;24e5   ; bit 16 a 1
	ld (0faf6h),a		;24e7
	ld hl,0f800h		;24ea   ; a 0xF800 (+ 0x10000)
	ld de,0d000h		;24ed
	call 08de9h		;24f0   ; -> carg2 rle_vram0 | rle_vram0
	ld hl,0c700h		;24f3   ; la tabla de abajo
	ld a,0e0h		;24f6   ; Y = 0xE0...
	ld b,080h		;24f8   ; ...128 bytes
llena_e0:		; uno
	ld (hl),a			;24fa
	inc hl			;24fb
	djnz llena_e0		;24fc
	ret			;24fe
lee_864:		; 16 sectores desde el 864: 192 bloques de 8 x 8 a la VRAM 0x6800 y 64 desde 0x5800 a la 0; y un relleno de 4 lineas desde (0, 0xD0)
	ld de,00360h		;24ff   ; desde el 864...
	ld hl,01000h		;2502   ; ...16 sectores
	call 0893dh		;2505   ; -> carg2 lee_4000
	xor a			;2508   ; bit 16 a 0
	ld (0faf6h),a		;2509
	ld hl,04000h		;250c   ; desde 0x4000...
	ld de,06800h		;250f   ; ...a la VRAM 0x6800...
	ld b,0c0h		;2512   ; ...192 bloques
	call 08437h		;2514   ; -> carg2 copia_bloques
	ld hl,05800h		;2517   ; desde 0x5800...
	ld de,00000h		;251a   ; ...a la VRAM 0...
	ld b,040h		;251d   ; ...64 bloques
	call 08437h		;251f   ; -> carg2 copia_bloques
	ld hl,000d0h		;2522   ; desde (0, 0xD0)...
	ld bc,00004h		;2525   ; ...256 x 4...
	xor a			;2528   ; ...color 0, pagina 0
	ld d,000h		;2529
	call 08273h		;252b   ; -> carg2 rellena
	ret			;252e
paleta_carrera:		; la paleta comun (0x2541) y la del circuito (0x255D[circuito])
	ld hl,02541h		;252f   ; la comun
	call 0818dh		;2532   ; -> carg2 paleta_lista
	ld a,(0c039h)		;2535   ; la del circuito
	ld hl,0255dh		;2538
	call 08062h		;253b   ; -> carg2 palabra_tabla
	jp 0818dh		;253e   ; -> carg2 paleta_lista

; ----------------------------------------------------------------------
; DATOS paletas: la paleta comun y las 16 de los circuitos (palabras desde
;   0x255D y sus listas)
;   0x2541..0x2651  (272 bytes)
DATA_paletas:
	defb 000h,000h,000h,003h,000h,004h,005h,007h,000h,007h,060h,000h,00ah,070h,003h,00bh	; 2541  ..........`..p..
	defb 077h,007h,00dh,070h,006h,00eh,025h,003h,00fh,000h,000h,0ffh,07dh,025h,08bh,025h	; 2551  w..p..%.....}%.%
	defb 098h,025h,0a5h,025h,0b2h,025h,0bfh,025h,0cch,025h,0d9h,025h,0e6h,025h,0f3h,025h	; 2561  .%.%.%.%.%.%.%.%
	defb 000h,026h,00dh,026h,01ah,026h,027h,026h,037h,026h,044h,026h,004h,007h,004h,006h	; 2571  .&.&.&'&7&D&....
	defb 056h,005h,008h,010h,003h,00ch,030h,002h,0ffh,0ffh,004h,007h,004h,006h,056h,005h	; 2581  V.....0.......V.
	defb 008h,000h,003h,00ch,000h,002h,0ffh,004h,007h,004h,006h,056h,005h,008h,062h,004h	; 2591  ...........V..b.
	defb 00ch,000h,003h,0ffh,004h,027h,005h,006h,045h,005h,008h,022h,004h,00ch,041h,003h	; 25a1  .....'..E.."..A.
	defb 0ffh,004h,007h,002h,006h,055h,005h,008h,020h,003h,00ch,022h,002h,0ffh,004h,007h	; 25b1  .....U.. .."....
	defb 003h,006h,045h,004h,008h,023h,002h,00ch,000h,003h,0ffh,004h,007h,004h,006h,045h	; 25c1  ..E..#.........E
	defb 004h,008h,030h,002h,00ch,010h,002h,0ffh,004h,007h,004h,006h,045h,004h,008h,000h	; 25d1  ..0.........E...
	defb 003h,00ch,000h,002h,0ffh,004h,007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h	; 25e1  .........V......
	defb 002h,0ffh,004h,007h,004h,006h,056h,005h,008h,000h,003h,00ch,000h,002h,0ffh,004h	; 25f1  ......V.........
	defb 007h,004h,006h,045h,005h,008h,010h,003h,00ch,040h,003h,0ffh,004h,007h,004h,006h	; 2601  ...E.....@......
	defb 045h,005h,008h,001h,003h,00ch,050h,003h,0ffh,004h,007h,003h,006h,045h,005h,008h	; 2611  E.....P......E..
	defb 050h,003h,00ch,000h,003h,0ffh,004h,007h,003h,006h,045h,005h,008h,000h,003h,00ch	; 2621  P.........E.....
	defb 040h,002h,00eh,025h,003h,0ffh,004h,007h,001h,006h,045h,005h,008h,030h,002h,00ch	; 2631  @..%......E..0..
	defb 001h,003h,0ffh,004h,027h,005h,006h,046h,005h,008h,000h,003h,00ch,040h,002h,0ffh	; 2641  ....'..F.....@..

; ======================================================================
; CODIGO 0x2651..0x271b  (202 bytes)
; ======================================================================


pinta_c19f:		; dos copias de 128 x 32 segun 0xC19F y 0xC1A0 a (0, 0x10) y (0x80, 0x10)
	ld hl,0c19fh		;2651   ; 0xC19F
	ld c,000h		;2654   ; C = 0
	ld de,00010h		;2656   ; a (0, 0x10)
	call copia_c19f		;2659   ; la primera
	ld c,000h		;265c   ; C = 0
	ld de,08010h		;265e   ; a (0x80, 0x10)
	call copia_c19f		;2661   ; la segunda
	ret			;2664   ; y vuelve
copia_c19f:		; la copia de 128 x 32 desde (bit 0 de A: 0 o 128, bits 1-2 de A x 16) de la pagina 3 a la 0
	ld a,(hl)			;2665   ; el valor
	push hl			;2666   ; a salvo
	ld h,000h		;2667   ; x 0
	bit 0,a		;2669   ; bit 0: x = 128
	jr z,L_266F		;266b   ; no: 0
	ld h,080h		;266d   ; x 128
L_266F:
	and 006h		;266f   ; bits 1-2...
	add a,a			;2671   ; x 16
	add a,a			;2672
	add a,a			;2673
	add a,a			;2674
	ld l,a			;2675   ; ...la y
	ld a,c			;2676   ; de la pagina 3
	or 003h		;2677   ; + 3
	ld bc,08020h		;2679   ; 128 x 32
	call 082afh		;267c   ; -> carg2 copia
	pop hl			;267f   ; HL otra vez
	inc hl			;2680   ; el siguiente
	ret			;2681   ; y vuelve
prepara_pista:		; lee la pista (0xCC00) y su largo (la primera palabra) en 0xC116
	call lee_pista		;2682   ; lee_pista
	ld hl,0cc00h		;2685   ; el largo
	ld c,(hl)			;2688   ; la baja
	inc hl			;2689   ; el siguiente
	ld b,(hl)			;268a   ; la alta
	ld (0c116h),bc		;268b   ; a 0xC116
	ret			;268f   ; y vuelve
rellenos:		; cinco rellenos de color: lineas 0-47 y 212-255 (0x44), 48-127 (0x88) de la pagina 0; 0-127 y 160-223 (0x88) de la pagina 1
	ld hl,00000h		;2690   ; desde (0, 0)...
	ld bc,00030h		;2693   ; ...48 lineas...
	ld a,044h		;2696   ; ...color 0x44...
	ld d,000h		;2698   ; ...pagina 0
	call 08273h		;269a   ; -> carg2 rellena | rellena
	ld hl,000d4h		;269d   ; desde (0, 0xD4), 44 lineas
	ld bc,0002ch		;26a0   ; 256 x 44
	ld a,044h		;26a3   ; color 0x44
	ld d,000h		;26a5   ; pagina 0
	call 08273h		;26a7   ; -> carg2 rellena | rellena
	ld hl,00030h		;26aa   ; desde (0, 0x30), 80 lineas, color 0x88
	ld bc,00050h		;26ad   ; 256 x 80
	ld a,088h		;26b0   ; color 0x88
	ld d,000h		;26b2   ; pagina 0
	call 08273h		;26b4   ; -> carg2 rellena | rellena
	ld hl,00000h		;26b7   ; pagina 1, 128 lineas
	ld bc,00080h		;26ba   ; 256 x 128
	ld a,088h		;26bd   ; color 0x88
	ld d,001h		;26bf   ; pagina 1
	call 08273h		;26c1   ; -> carg2 rellena | rellena
	ld hl,000a0h		;26c4   ; pagina 1, desde 0xA0, 64 lineas
	ld bc,00040h		;26c7   ; 256 x 64
	ld a,088h		;26ca   ; color 0x88
	ld d,001h		;26cc   ; pagina 1
	call 08273h		;26ce   ; -> carg2 rellena | rellena
	ret			;26d1   ; y vuelve
paisaje:		; el paisaje del circuito: 32 sectores (tabla 0x271B[circuito]) en 0x4000 y 16 piezas de 64 x 32 a la pagina 3
	ld a,003h		;26d2   ; bit 16 a 1
	ld (0faf6h),a		;26d4
	ld a,(0c039h)		;26d7   ; el circuito
	ld hl,0271bh		;26da   ; la tabla
	call 08062h		;26dd   ; -> carg2 palabra_tabla
	ex de,hl			;26e0
	call 08abch		;26e1   ; -> carg2 lee_32 | lee_32
	ld b,010h		;26e4   ; 16 piezas
	ld hl,04000h		;26e6
paisaje_pieza:		; una: en la VRAM 0x18000 + (n / 4) x 0x1000 + (n mod 4) x 0x20, es decir x = (n mod 4) x 64, y = (n / 4) x 32 de la pagina 3
	ld a,010h		;26e9   ; n
	sub b			;26eb   ; - las que faltan
	and 003h		;26ec   ; la columna (n mod 4)...
	rrca			;26ee   ; ...x 0x20
	rrca			;26ef
	rrca			;26f0
	ld e,a			;26f1   ; E
	ld a,010h		;26f2   ; la fila
	sub b			;26f4   ; - las que faltan
	and 0fch		;26f5   ; la fila (n / 4)...
	add a,a			;26f7   ; ...x 0x10...
	add a,a			;26f8
	add a,080h		;26f9   ; ...+ 0x80
	ld d,a			;26fb   ; D
	ld (0c452h),de		;26fc   ; la direccion de VRAM
	push bc			;2700   ; a salvo
	call pieza_64x32		;2701   ; la pieza
	pop bc			;2704   ; la cuenta
	djnz paisaje_pieza		;2705   ; las 16
	ret			;2707   ; y vuelve
pieza_64x32:		; 32 filas de 32 bytes (64 puntos) de HL a la VRAM DE, 128 bytes entre fila y fila
	ld b,020h		;2708   ; 32 filas
pieza_fila:		; una
	push bc			;270a   ; a salvo
	ld bc,00020h		;270b   ; 32 bytes
	call 08d08h		;270e   ; -> carg2 ldirvm | ldirvm
	ex de,hl			;2711   ; en HL
	ld bc,00080h		;2712   ; la fila siguiente de la VRAM
	add hl,bc			;2715   ; sumada
	ex de,hl			;2716   ; en DE
	pop bc			;2717   ; la cuenta
	djnz pieza_fila		;2718   ; las demas
	ret			;271a   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sectores_paisaje: 16 palabras: el primer sector del paisaje de cada
;   circuito
;   0x271b..0x273b  (32 bytes)
DATA_sectores_paisaje:
	defb 058h,000h,078h,000h,098h,000h,0b8h,000h,0d8h,000h,0f8h,000h,018h,001h,038h,001h	; 271b  X.x...........8.
	defb 058h,001h,078h,001h,098h,001h,0b8h,001h,0d8h,001h,0f8h,001h,018h,002h,038h,002h	; 272b  X.x...........8.

; ======================================================================
; CODIGO 0x273b..0x2808  (205 bytes)
; ======================================================================


cronometros:		; con la carrera en marcha (0xC02C) y sin acabar: los dos cronometros en BCD, el total (0xC180-0xC182) y el de la vuelta (0xC183-0xC185)
	ld a,(0c02ch)		;273b   ; en marcha?
	and a			;273e
	ret z			;273f
	ld a,(0c420h)		;2740   ; acabada?
	and a			;2743
	ret nz			;2744
	ld hl,0c180h		;2745   ; el total
	call cronometro		;2748
	ld hl,0c183h		;274b   ; el de la vuelta
cronometro:		; el primer byte + 6 en BCD; al pasar de 99, el segundo + 1 (de 0 a 59); al pasar de 59, el tercero + 1 (sin pasar de 99)
	ld a,006h		;274e   ; + 6...
	add a,(hl)			;2750   ; + el byte
	daa			;2751   ; ...en BCD
	ld (hl),a			;2752   ; guardado
	ret nc			;2753   ; sin pasar de 99: ya esta
	inc l			;2754   ; el segundo + 1
	ld a,(hl)			;2755   ; el segundo...
	add a,001h		;2756   ; ...+ 1...
	daa			;2758   ; ...en BCD
	ld (hl),a			;2759   ; guardado
	cp 060h		;275a   ; 60?
	ret c			;275c   ; no: ya esta
	ld (hl),000h		;275d   ; a 0...
	inc l			;275f   ; ...y el tercero + 1
	ld a,(hl)			;2760   ; el tercero...
	add a,001h		;2761   ; ...+ 1...
	daa			;2763   ; ...en BCD
	ret c			;2764   ; 99: se queda
	ld (hl),a			;2765   ; guardado
	ret			;2766   ; y vuelve
jugador:		; mueve al jugador (0x2972) y guarda en 0xC440 lo que ha avanzado (0xC110 antes - despues); sin acabar, 0x278E
	ld hl,(0c110h)		;2767   ; la posicion de antes
	push hl			;276a
	call mueve_jugador		;276b   ; se mueve
	pop hl			;276e
	ld de,(0c110h)		;276f   ; la de despues
	and a			;2773
	sbc hl,de		;2774   ; la diferencia
	ld (0c440h),hl		;2776   ; en 0xC440
	ld a,(0c420h)		;2779   ; acabada?
	and a			;277c
	ret nz			;277d
	call boxes		;277e   ; boxes
	call carretera		;2781   ; la carretera de delante
	call evento_pista		;2784   ; 0x3200
	call paleta_franjas		;2787   ; la paleta de las franjas
	call paisaje_mueve		;278a   ; el paisaje
	ret			;278d
boxes:		; la entrada a boxes (no en BATTLE): al llegar al tramo 0xC121 (largo - 18) se marca 0xC40F (el carril de boxes); 14 tramos despues, con vueltas por hacer y pegado a la derecha (0xC404 >= 0xA8), 0xC020 = 1; 24 cuadros despues, 0xC020 = 2: la carrera pasa al paso 4 (la pantalla de los ajustes)
	ld a,(0c047h)		;278e   ; BATTLE: no hay boxes
	cp 003h		;2791   ; 3?
	ret z			;2793   ; si: nada
	ld a,(0c020h)		;2794   ; ya entrando?
	and a			;2797
	jr nz,boxes_cuenta		;2798
	ld hl,(0c112h)		;279a   ; el tramo del jugador
	ld de,(0c121h)		;279d   ; el de la entrada
	and a			;27a1   ; sin acarreo
	sbc hl,de		;27a2   ; la diferencia
	jr nz,boxes_entra		;27a4   ; otro tramo
	ld hl,0c40fh		;27a6   ; ya marcado?
	ld a,(hl)			;27a9   ; la marca
	and a			;27aa   ; 0?
	ret nz			;27ab   ; no: ya
	ld (hl),001h		;27ac   ; 0xC40F = 1
	xor a			;27ae   ; 0xC123 = 0
	ld (0c123h),a		;27af   ; guardado
	ret			;27b2   ; y vuelve
boxes_entra:		; 14 tramos despues de la entrada
	ld a,(0c101h)		;27b3   ; sin vueltas por hacer, nada
	and a			;27b6
	ret z			;27b7
	ld a,(0c40fh)		;27b8   ; sin marca, nada
	and a			;27bb
	ret z			;27bc
	ld de,0000eh		;27bd   ; 14 tramos mas?
	sbc hl,de		;27c0
	ret nz			;27c2
	ld a,(0c404h)		;27c3   ; pegado a la derecha?
	cp 0a8h		;27c6
	ret c			;27c8
	ld a,001h		;27c9   ; 0xC020 = 1: entrando
	ld (0c020h),a		;27cb
	ld a,018h		;27ce   ; 24 cuadros
	ld (0c44eh),a		;27d0
	ret			;27d3
boxes_cuenta:		; 24 cuadros y 0xC020 = 2, 0xC40F = 0
	ld hl,0c44eh		;27d4   ; la cuenta
	dec (hl)			;27d7
	ret nz			;27d8
	ld a,002h		;27d9   ; 0xC020 = 2: a la pantalla de los ajustes
	ld (0c020h),a		;27db
	xor a			;27de   ; fuera del carril de boxes
	ld (0c40fh),a		;27df
	ret			;27e2
paleta_franjas:		; los colores de la carretera segun por donde va el jugador en el tramo (0xC111 and 0x7F: menos de 0x2A, de 0x54 o el resto): una de tres listas de la paleta del circuito (tabla 0x2808): el movimiento de las franjas
	ld a,(0c039h)		;27e3   ; el circuito
	ld hl,02808h		;27e6   ; sus listas
	call 08062h		;27e9   ; -> carg2 palabra_tabla
	ld a,(0c111h)		;27ec   ; dentro del tramo
	and 07fh		;27ef   ; de 0 a 127
	ld de,00014h		;27f1   ; la tercera
	cp 02ah		;27f4   ; menos de 0x2A?
	jp c,paleta_pon		;27f6   ; si
	ld de,0000ah		;27f9   ; la segunda
	cp 054h		;27fc   ; menos de 0x54?
	jp c,paleta_pon		;27fe   ; si
	ld de,00000h		;2801   ; la primera
paleta_pon:		; paleta_lista
	add hl,de			;2804
	jp 0818dh		;2805   ; -> carg2 paleta_lista

; ----------------------------------------------------------------------
; DATOS paletas_franjas: por circuito, tres listas de colores (color,
;   rojo-azul, verde) para las franjas de la carretera
;   0x2808..0x2972  (362 bytes)
DATA_paletas_franjas:
	defb 028h,028h,046h,028h,064h,028h,018h,029h,028h,028h,082h,028h,0a0h,028h,0beh,028h	; 2808  ((F(d(.)((.(.(.(
	defb 0dch,028h,0fah,028h,018h,029h,028h,028h,054h,029h,036h,029h,028h,028h,028h,028h	; 2818  .(.(.)((T)6)((((
	defb 001h,070h,000h,002h,077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,070h,000h	; 2828  .p..w..w...w..p.
	defb 009h,077h,007h,0ffh,001h,077h,007h,002h,077h,007h,009h,070h,000h,0ffh,001h,070h	; 2838  .w...w..w..p...p
	defb 000h,002h,077h,007h,009h,000h,006h,0ffh,001h,000h,006h,002h,070h,000h,009h,077h	; 2848  ..w.........p..w
	defb 007h,0ffh,001h,077h,007h,002h,000h,006h,009h,070h,000h,0ffh,001h,007h,000h,002h	; 2858  ...w.....p......
	defb 077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,007h,000h,009h,077h,007h,0ffh	; 2868  w..w...w.....w..
	defb 001h,077h,007h,002h,077h,007h,009h,007h,000h,0ffh,001h,070h,000h,002h,070h,000h	; 2878  .w..w......p..p.
	defb 009h,077h,007h,0ffh,001h,077h,007h,002h,070h,000h,009h,070h,000h,0ffh,001h,070h	; 2888  .w...w..p..p...p
	defb 000h,002h,077h,007h,009h,070h,000h,0ffh,001h,070h,000h,002h,077h,007h,009h,017h	; 2898  ..w..p...p..w...
	defb 002h,0ffh,001h,017h,002h,002h,070h,000h,009h,077h,007h,0ffh,001h,077h,007h,002h	; 28a8  ......p..w...w..
	defb 017h,002h,009h,070h,000h,0ffh,001h,070h,003h,002h,077h,007h,009h,077h,007h,0ffh	; 28b8  ...p...p..w..w..
	defb 001h,077h,007h,002h,070h,003h,009h,077h,007h,0ffh,001h,077h,007h,002h,077h,007h	; 28c8  .w..p..w...w..w.
	defb 009h,070h,003h,0ffh,001h,077h,007h,002h,015h,001h,009h,040h,000h,0ffh,001h,040h	; 28d8  .p...w.....@...@
	defb 000h,002h,077h,007h,009h,015h,001h,0ffh,001h,015h,001h,002h,040h,000h,009h,077h	; 28e8  ..w.........@..w
	defb 007h,0ffh,001h,073h,007h,002h,027h,002h,009h,073h,007h,0ffh,001h,073h,007h,002h	; 28f8  ...s..'..s...s..
	defb 073h,007h,009h,027h,002h,0ffh,001h,027h,002h,002h,073h,007h,009h,073h,007h,0ffh	; 2908  s..'...'..s..s..
	defb 001h,060h,000h,002h,077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,060h,000h	; 2918  .`..w..w...w..`.
	defb 009h,077h,007h,0ffh,001h,077h,007h,002h,077h,007h,009h,060h,000h,0ffh,001h,005h	; 2928  .w...w..w..`....
	defb 001h,002h,077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,005h,001h,009h,077h	; 2938  ..w..w...w.....w
	defb 007h,0ffh,001h,077h,007h,002h,077h,007h,009h,005h,001h,0ffh,001h,000h,004h,002h	; 2948  ...w..w.........
	defb 077h,007h,009h,077h,007h,0ffh,001h,077h,007h,002h,000h,004h,009h,077h,007h,0ffh	; 2958  w..w...w.....w..
	defb 001h,077h,007h,002h,077h,007h,009h,000h,004h,0ffh	; 2968  .w..w.....

; ======================================================================
; CODIGO 0x2972..0x2aec  (378 bytes)
; ======================================================================


mueve_jugador:		; la posicion (0xC110) += velocidad (0xC114) x 2; al pasar de tramo, 0xC112 + 1; al dar la vuelta a la pista, la vuelta
	ld de,(0c110h)		;2972   ; la posicion dentro del tramo
	ld hl,(0c114h)		;2976   ; la velocidad
	add hl,hl			;2979   ; x 2
	add hl,de			;297a
	ld (0c110h),hl		;297b   ; la nueva
	ret nc			;297e   ; sin pasar de tramo: ya
	ld a,(0c020h)		;297f   ; entrando en boxes: no cuenta
	and a			;2982
	ret nz			;2983
	ld hl,(0c112h)		;2984   ; el tramo + 1
	inc hl			;2987
	ld (0c112h),hl		;2988   ; el tramo del jugador
	ld de,(0c116h)		;298b   ; el largo de la pista
	call compara		;298f   ; aun no da la vuelta
	ret c			;2992
	ld hl,0c432h		;2993   ; la salida (0xC432)?
	ld a,(hl)			;2996
	and a			;2997
	jr z,vuelta		;2998
	dec (hl)			;299a   ; la salida no cuenta como vuelta
	ld hl,00000h		;299b   ; tramo 0
	ld (0c112h),hl		;299e   ; el tramo del jugador
	ld a,(0c101h)		;29a1   ; 0xCA33 = las vueltas que quedan
	ld (0ca33h),a		;29a4
	call 07a5ch		;29a7   ; -> carr3b objetos_a_0
	ret			;29aa
vuelta:		; una vuelta: si el tiempo de la vuelta (0xC183-0xC185) es mejor que el mejor (0xC43C-0xC43E), se guarda; tramo 0, se pinta y se pone a 0 el tiempo, vueltas que quedan - 1 en BCD; a la ultima, 0xC420 = 1 (se acabo), 0xC19A = 2 y orden 1 a la musica
	ld hl,(0c184h)		;29ab   ; los minutos y segundos de la vuelta
	ld de,(0c43dh)		;29ae   ; los del mejor
	ld a,(0c183h)		;29b2   ; las centesimas
	ld b,a			;29b5
	call compara		;29b6   ; mejor?
	jr c,mejor_vuelta		;29b9
	jr nz,vuelta_cuenta		;29bb
	ld a,(0c43ch)		;29bd   ; empate: las centesimas
	ld c,a			;29c0
	ld a,b			;29c1
	cp c			;29c2
	jr nc,vuelta_cuenta		;29c3
mejor_vuelta:		; el mejor tiempo
	ld (0c43ch),a		;29c5
	ld (0c43dh),hl		;29c8
vuelta_cuenta:		; tramo 0, el tiempo pintado y a 0, una vuelta menos
	ld hl,00000h		;29cb
	ld (0c112h),hl		;29ce   ; el tramo del jugador
	call tiempo_pinta		;29d1   ; tiempo_pinta
	ld hl,00000h		;29d4   ; el tiempo de la vuelta a 0
	ld (0c183h),hl		;29d7
	ld (0c184h),hl		;29da
	ld hl,0c101h		;29dd   ; las vueltas que quedan...
	ld a,(hl)			;29e0
	sub 001h		;29e1   ; ...- 1 en BCD
	daa			;29e3
	ld (hl),a			;29e4
	jp nc,vuelta_pinta		;29e5   ; quedan: se pinta
	xor a			;29e8   ; la ultima: 0xC19C = 0
	ld (0c19ch),a		;29e9
	inc a			;29ec
	ld (0c420h),a		;29ed   ; 0xC420 = 1: se acabo
	ld a,002h		;29f0   ; 0xC19A = 2
	ld (0c19ah),a		;29f2
	ld a,001h		;29f5   ; orden 1 a la musica
	call 09003h		;29f7   ; -> son2fm entrada_pide o son2 entrada_pide
	ret			;29fa
carretera:		; la tabla de la carretera (0xD820-0xD89F, una palabra por linea, la que lee la interrupcion de linea): integra la curva de los 15 tramos de delante (de 0xCC02 + tramo) linea a linea; en boxes, 0x2B54
	ld a,(0c020h)		;29fb   ; entrando en boxes?
	and a			;29fe
	jr z,carretera_pista		;29ff
	ld hl,0d000h		;2a01   ; si: todo recto...
	ld b,00fh		;2a04   ; ...15 tramos de curva 8
	ld a,008h		;2a06
L_2A08:
	ld (hl),a			;2a08
	inc hl			;2a09
	djnz L_2A08		;2a0a
	jr carretera_lineas		;2a0c
carretera_pista:		; las curvas de los 15 tramos de delante a 0xD002
	ld a,(0c40fh)		;2a0e   ; en el carril de boxes?
	and a			;2a11   ; 0?
	jp nz,carretera_boxes		;2a12   ; no: la del carril de boxes
	ld hl,(0c112h)		;2a15   ; el tramo
	ld de,0cc02h		;2a18   ; + la pista
	add hl,de			;2a1b   ; la direccion
	ld de,0d002h		;2a1c   ; a 0xD002
	ld bc,0000fh		;2a1f   ; 15 tramos
	ldir		;2a22   ; copiados
carretera_lineas:		; 78 lineas de abajo arriba (IY desde 0xD89F): la curva de cada tramo (6 bits con signo) se suma dos veces (pendiente y desplazamiento) con el paso de perspectiva de 0x2AD8; donde toca, cambia de tramo
	xor a			;2a24   ; 0xD040 = 0
	ld (0d040h),a		;2a25   ; guardado
	ld ix,0d002h		;2a28   ; las curvas
	ld iy,0d89fh		;2a2c   ; la tabla, desde abajo
	ld a,(0c111h)		;2a30   ; el punto dentro del tramo...
	rra			;2a33   ; / 8
	rra			;2a34
	rra			;2a35
	and 01fh		;2a36   ; ...en 32 partes
	ld hl,02af4h		;2a38   ; la linea donde empieza el siguiente
	call 0806bh		;2a3b   ; -> carg2 suma_hl
	ld a,(hl)			;2a3e   ; la linea
	ld (ix-002h),a		;2a3f   ; a 0xD000
	ld hl,00000h		;2a42   ; a 0
	ld e,l			;2a45   ; E = 0...
	ld d,l			;2a46   ; ...D = 0...
	ld c,l			;2a47   ; ...C = 0...
	ld b,l			;2a48   ; ...B = 0
	ld a,(ix+000h)		;2a49   ; la curva del tramo
	and 03fh		;2a4c   ; 6 bits
	ld (ix-001h),a		;2a4e   ; a 0xD001
	bit 5,a		;2a51   ; negativa?
	jr z,L_2A58		;2a53   ; no
	or 0c0h		;2a55   ; con signo
	dec b			;2a57   ; B = 0xFF
L_2A58:
	ld c,a			;2a58   ; C = la curva
	exx			;2a59   ; a los otros
	call paso_perspectiva		;2a5a   ; el paso de perspectiva
	exx			;2a5d   ; otra vez
	ld a,04eh		;2a5e   ; 78 lineas
carretera_linea:		; una linea: la pendiente += curva; el desplazamiento += pendiente; a la tabla
	ex af,af'			;2a60   ; la cuenta a salvo
	ld a,c			;2a61   ; pendiente...
	add a,e			;2a62   ; + E
	ld e,a			;2a63   ; E
	ld a,b			;2a64   ; la alta...
	adc a,d			;2a65   ; ...con acarreo
	ld d,a			;2a66   ; D
	add hl,de			;2a67   ; ...desplazamiento
	exx			;2a68   ; a los otros
	ld a,h			;2a69   ; la parte alta de la curva de la parrilla (registros de reserva)
	exx			;2a6a   ; a los otros
	add a,l			;2a6b   ; + la baja
	ld (iy-001h),a		;2a6c   ; la parte baja
	exx			;2a6f   ; a los otros
	ld a,h			;2a70   ; su parte alta
	add hl,bc			;2a71   ; la curva de reserva += su paso
	exx			;2a72   ; otra vez
	add a,h			;2a73   ; + la alta
	ld (iy+000h),a		;2a74   ; la alta
	dec iy		;2a77   ; la linea de arriba
	dec iy		;2a79   ; dos bytes por linea
	ex af,af'			;2a7b   ; el contador de lineas
	cp (ix-002h)		;2a7c   ; empieza otro tramo aqui?
	jr nz,linea_sig2		;2a7f   ; no: la siguiente
	ex af,af'			;2a81   ; se guarda
	push hl			;2a82   ; a salvo
	push de			;2a83   ; a salvo
	ld hl,0d040h		;2a84   ; cuantos tramos
	ld a,(hl)			;2a87   ; cuantos
	cp 005h		;2a88   ; los 5 primeros: de la tabla 0x2AEC
	jr c,linea_tramo		;2a8a   ; si
	cp 00fh		;2a8c   ; del 5 al 14: la linea del siguiente
	jr nc,sin_cambio		;2a8e   ; 15 o mas: nada
	ex af,af'			;2a90   ; la linea de este tramo...
	ld e,a			;2a91   ; en E
	ex af,af'			;2a92   ; otra vez
	ld a,e			;2a93   ; ...= la de ahora
	jr tramo_sig		;2a94   ; al siguiente
sin_cambio:		; sigue
	ex af,af'			;2a96   ; el contador
	jr linea_sig2		;2a97   ; la siguiente
linea_tramo:		; la linea del siguiente cambio: de 0x2AEC[n] + 0xC111 / 16
	inc (hl)			;2a99   ; uno mas
	add a,a			;2a9a   ; x 2
	ld e,a			;2a9b   ; en DE
	ld d,000h		;2a9c
	ld hl,02aech		;2a9e   ; la tabla de 0x2AEC
	add hl,de			;2aa1   ; sumado
	ld e,(hl)			;2aa2   ; la tabla de ese tramo
	inc hl			;2aa3   ; el siguiente
	ld d,(hl)			;2aa4   ; la alta
	ld a,(0c111h)		;2aa5   ; el punto dentro del tramo
	rra			;2aa8   ; / 16
	rra			;2aa9
	rra			;2aaa
	rra			;2aab
	and 00fh		;2aac   ; de 0 a 15
	add a,e			;2aae   ; + la tabla
	ld e,a			;2aaf   ; guardado
	jr nc,L_2AB3		;2ab0   ; sin acarreo
	inc d			;2ab2   ; + 256
L_2AB3:
	ld a,(de)			;2ab3   ; la linea
	inc hl			;2ab4   ; sin uso: HL se recupera
tramo_sig:		; el tramo siguiente; si su curva es otra, se pone
	inc ix		;2ab5   ; la curva siguiente
	ld (ix-002h),a		;2ab7   ; la linea donde cambia
	pop de			;2aba   ; DE otra vez
	pop hl			;2abb   ; HL otra vez
	ld a,(ix+000h)		;2abc   ; la curva del tramo
	and 03fh		;2abf   ; 6 bits
	cp (ix-001h)		;2ac1   ; otra?
	call nz,curva_signo		;2ac4   ; si: la nueva
	ex af,af'			;2ac7   ; el contador
linea_sig2:		; la siguiente
	dec a			;2ac8   ; una menos
	jp nz,carretera_linea		;2ac9   ; las demas
	ret			;2acc   ; y vuelve
curva_signo:		; BC = la curva A con signo
	ld c,a			;2acd   ; positiva
	ld b,000h		;2ace   ; B = 0
	bit 5,a		;2ad0   ; negativa?
	ret z			;2ad2   ; no: ya
	dec b			;2ad3   ; B = 0xFF
	or 0c0h		;2ad4   ; C con el signo
	ld c,a			;2ad6   ; C
	ret			;2ad7   ; y vuelve
paso_perspectiva:		; BC = -0xC118 (lo que la carretera se aparta del coche, que pone la camara), HL = 0xC118 x 64: la carretera se corre linea a linea en perspectiva
	ld bc,(0c118h)		;2ad8   ; 0xC118
	ld h,b			;2adc   ; HL = 0xC118
	ld l,c			;2add
	ld a,b			;2ade   ; negativo
	cpl			;2adf   ; complemento...
	ld b,a			;2ae0   ; B
	ld a,c			;2ae1
	cpl			;2ae2   ; ...de las dos partes
	ld c,a			;2ae3   ; C
	inc bc			;2ae4   ; BC = -0xC118
	add hl,hl			;2ae5   ; x 64
	add hl,hl			;2ae6
	add hl,hl			;2ae7
	add hl,hl			;2ae8
	add hl,hl			;2ae9
	add hl,hl			;2aea
	ret			;2aeb   ; y vuelve

; ----------------------------------------------------------------------
; DATOS lineas_tramos: 5 punteros a tablas (por el punto dentro del tramo) de
;   la linea donde empieza cada uno de los 5 tramos de delante
;   0x2aec..0x2b54  (104 bytes)
DATA_lineas_tramos:
	defb 014h,02bh,024h,02bh,034h,02bh,044h,02bh,032h,032h,033h,033h,034h,034h,035h,035h	; 2aec  .+$+4+D+22334455
	defb 036h,036h,037h,037h,038h,039h,039h,039h,03ah,03ah,03bh,03bh,03ch,03dh,03eh,03fh	; 2afc  66778999::..<=>?
	defb 040h,041h,042h,043h,044h,045h,046h,047h,027h,027h,028h,028h,029h,029h,02ah,02ah	; 2b0c  @ABCDEFG''(())**
	defb 02bh,02bh,02ch,02dh,02eh,02fh,030h,031h,021h,021h,021h,022h,022h,022h,023h,023h	; 2b1c  ++,-./01!!!"""##
	defb 024h,024h,025h,025h,026h,026h,027h,027h,01dh,01dh,01dh,01dh,01dh,01dh,01eh,01eh	; 2b2c  $$%%&&''........
	defb 01eh,01eh,01eh,01fh,01fh,01fh,020h,020h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; 2b3c  ......  ........
	defb 01bh,01bh,01bh,01bh,01bh,01ch,01ch,01ch	; 2b4c  ........

; ======================================================================
; CODIGO 0x2b54..0x2bc9  (117 bytes)
; ======================================================================


carretera_boxes:		; en el carril de boxes: la carretera recta (solo el paso de perspectiva), y a partir de la linea que toca (0xC123, tabla 0x2BC9) la curva de la parrilla de 0xC4FE sumada en la segunda tabla (0xC620): la interrupcion las alterna
	call paso_perspectiva		;2b54   ; el paso
	ld de,0d89fh		;2b57   ; la tabla
	ld a,04eh		;2b5a   ; 78 lineas
recta_linea:		; una
	ex de,hl			;2b5c   ; a la tabla...
	ld (hl),d			;2b5d   ; ...la parte alta
	dec l			;2b5e   ; el byte de antes
	ld (hl),e			;2b5f   ; ...la baja
	dec l			;2b60   ; la palabra de antes
	ex de,hl			;2b61   ; HL otra vez
	add hl,bc			;2b62   ; + el paso
	dec a			;2b63   ; las 78
	jr nz,recta_linea		;2b64   ; las demas
	ld a,(0c121h)		;2b66   ; el tramo de la entrada
	ld d,a			;2b69   ; en D...
	ld e,000h		;2b6a   ; ...x 256
	ld hl,(0c111h)		;2b6c   ; lo que se ha avanzado desde ella...
	and a			;2b6f   ; sin acarreo
	sbc hl,de		;2b70   ; la diferencia
	add hl,hl			;2b72   ; ...x 16
	add hl,hl			;2b73
	add hl,hl			;2b74
	add hl,hl			;2b75
	ld c,h			;2b76   ; C = la linea a la que se ha llegado
	ld hl,0c123h		;2b77   ; la linea de 0xC123
	ld a,(hl)			;2b7a   ; la linea
	ld de,02bc9h		;2b7b   ; la tabla de lineas
	call 08070h		;2b7e   ; -> carg2 suma_de
boxes_linea:		; sube 0xC123 mientras la tabla lo pida (hasta 0x50)
	ld a,(hl)			;2b81   ; la linea de 0xC123
	cp 050h		;2b82   ; al final: se acabo el carril
	jr nc,boxes_fin		;2b84   ; si
	ld a,(de)			;2b86   ; la de la tabla
	cp c			;2b87   ; aun por debajo?
	jr nc,boxes_tabla		;2b88   ; no: a la segunda tabla
	inc (hl)			;2b8a   ; una mas
	inc de			;2b8b   ; la siguiente de la tabla
	jr boxes_linea		;2b8c   ; otra vez
boxes_fin:		; 0xC40F = 0
	xor a			;2b8e   ; 0...
	ld (0c40fh),a		;2b8f   ; ...fuera del carril
	ret			;2b92   ; y vuelve
boxes_tabla:		; la segunda tabla: copia de la primera y, desde la linea 0xC123, + la curva de 0xC4FE
	ld a,(hl)			;2b93   ; la linea a la que se llega
	ld hl,0d89fh		;2b94   ; la primera tabla
	ld de,0c69fh		;2b97   ; la segunda tabla
	sub 050h		;2b9a   ; desde la linea 0x50...
	jr z,boxes_suma		;2b9c   ; 0x50: nada que copiar
	neg		;2b9e   ; ...hacia atras: las que se copian
	add a,a			;2ba0   ; x 2 bytes
	ld c,a			;2ba1   ; en BC
	ld b,000h		;2ba2
	lddr		;2ba4   ; copia
boxes_suma:		; 0xC123 lineas con la curva sumada
	ld a,(0c123h)		;2ba6   ; lineas con la curva sumada
	and a			;2ba9   ; 0?
	ret z			;2baa   ; ninguna
	ld bc,0c4feh		;2bab   ; la curva
	dec e			;2bae   ; la palabra de arriba
	dec l			;2baf   ; la de la primera tabla
	exx			;2bb0   ; a los otros
	ld b,a			;2bb1   ; B = las lineas
boxes_suma1:		; una linea (16 bits)
	exx			;2bb2   ; BC = 0xC4FE, HL = la primera tabla, DE = la segunda
	ld a,(bc)			;2bb3   ; la curva de 0xC4FE...
	add a,(hl)			;2bb4   ; ...+ la de la carretera...
	ld (de),a			;2bb5   ; ...a la segunda tabla
	inc c			;2bb6   ; el byte alto
	inc l			;2bb7   ; el siguiente
	inc e			;2bb8   ; el siguiente
	ld a,(bc)			;2bb9   ; la parte alta
	adc a,(hl)			;2bba   ; con acarreo
	ld (de),a			;2bbb   ; a la segunda tabla
	dec c			;2bbc   ; la palabra de antes
	dec c			;2bbd
	dec c			;2bbe
	dec l			;2bbf   ; la de antes
	dec l			;2bc0
	dec l			;2bc1
	dec e			;2bc2   ; la de antes
	dec e			;2bc3
	dec e			;2bc4
	exx			;2bc5   ; a los otros
	djnz boxes_suma1		;2bc6   ; las lineas
	ret			;2bc8   ; y vuelve

; ----------------------------------------------------------------------
; DATOS lineas_boxes: 64 bytes: hasta donde llega 0xC123 segun lo avanzado en
;   el carril
;   0x2bc9..0x2c09  (64 bytes)
DATA_lineas_boxes:
	defb 000h,010h,020h,030h,040h,050h,060h,068h,070h,078h,080h,088h,090h,096h,09ch,09eh	; 2bc9  .. 0@P`hpx......
	defb 0a0h,0a5h,0aah,0ach,0b0h,0b2h,0b4h,0b6h,0b8h,0bah,0bch,0beh,0c0h,0c2h,0c4h,0c6h	; 2bd9  ................
	defb 0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 2be9  ................
	defb 0d8h,0d8h,0d9h,0d9h,0dah,0dah,0dbh,0dbh,0dch,0dch,0deh,0deh,0dfh,0dfh,0dfh,0e0h	; 2bf9  ................

; ======================================================================
; CODIGO 0x2c09..0x2ed0  (711 bytes)
; ======================================================================


paisaje_mueve:		; el desplazamiento del paisaje (0xC022) segun la curva (0x2DCE); 0xC436 = lo que se ha movido; y las piezas del paisaje que entran por un lado o por el otro se copian (32 de alto) a la pagina 0
	ld hl,(0c022h)		;2c09   ; el de antes
	ld (0d001h),hl		;2c0c   ; se guarda
	call paisaje_curva		;2c0f   ; se mueve
	ld hl,(0c022h)		;2c12   ; el de ahora
	ld de,(0d001h)		;2c15   ; el de antes
	and a			;2c19   ; sin acarreo
	sbc hl,de		;2c1a   ; - el de antes
	ld (0c436h),hl		;2c1c   ; 0xC436
	ld a,(0c023h)		;2c1f   ; la columna de antes...
	ld c,a			;2c22   ; en C
	ld a,(0d002h)		;2c23   ; ...y la de ahora
	xor c			;2c26   ; hacia el otro lado?
	jp m,paisaje_otro		;2c27   ; si
	call piezas_cuantas		;2c2a   ; cuantas columnas
	ld a,b			;2c2d   ; cuantas
	dec a			;2c2e   ; una sola columna: nada
	ret z			;2c2f   ; si
	call pieza_lado		;2c30   ; la pieza del borde
	call pieza_y		;2c33   ; su fila
	call pieza_x		;2c36   ; la x de origen
	call pieza_dx		;2c39   ; la de destino
	ld e,010h		;2c3c   ; a la fila 0x10, 32 de alto...
	ld c,020h		;2c3e
	ld a,003h		;2c40   ; ...de la pagina 3 a la 0
	call 082afh		;2c42   ; -> carg2 copia
	ret			;2c45   ; y vuelve
paisaje_otro:		; hacia el otro lado
	call piezas_borde		;2c46   ; cuanto falta
	ld a,b			;2c49   ; cuantas
	dec a			;2c4a   ; una sola?
	jr z,paisaje_otro2		;2c4b   ; si: la segunda
	call pieza_lado		;2c4d   ; la pieza del borde
	call pieza_y		;2c50   ; su fila
	call pieza_x3		;2c53   ; la x de origen
	call pieza_dx3		;2c56   ; la de destino
	ld e,010h		;2c59   ; a la fila 16, 32 de alto
	ld c,020h		;2c5b
	ld a,003h		;2c5d   ; de la pagina 3 a la 0
	call 082afh		;2c5f   ; -> carg2 copia
paisaje_otro2:		; la segunda pieza
	call pieza_nueva		;2c62   ; la pieza nueva
	call borde3		;2c65   ; cuanto
	call pieza_lado		;2c68   ; la del borde
	call pieza_y		;2c6b   ; su fila
	call pieza_x4		;2c6e   ; la x de origen
	call pieza_dx4		;2c71   ; la de destino
	ld e,010h		;2c74   ; a la fila 16, 32 de alto
	ld c,020h		;2c76
	ld a,003h		;2c78   ; de la pagina 3 a la 0
	call 082afh		;2c7a   ; -> carg2 copia
	ret			;2c7d
prepara_paisaje:		; el paisaje a 0 (0xC022), la pieza siguiente 2 (0xC19E), el giro 0 (0xC19D) y las cuatro piezas de salida (0xC19F-0xC1A2) de la lista del circuito (0x2EE0)
	ld hl,00000h		;2c7e   ; desplazamiento 0
	ld (0c022h),hl		;2c81   ; el desplazamiento horizontal
	ld a,002h		;2c84   ; 0xC19E = 2
	ld (0c19eh),a		;2c86
	xor a			;2c89   ; 0xC19D = 0
	ld (0c19dh),a		;2c8a
	ld a,(0c039h)		;2c8d   ; el circuito
	ld hl,02ee0h		;2c90   ; su lista de piezas (4 bits cada una)
	call 08062h		;2c93   ; -> carg2 palabra_tabla
	ld de,0c19fh		;2c96   ; a 0xC19F
	call pieza_alta		;2c99   ; la primera
	inc de			;2c9c
	ld a,(hl)			;2c9d   ; la segunda
	and 00fh		;2c9e
	ld (de),a			;2ca0
	inc hl			;2ca1
	inc de			;2ca2
pieza_alta:		; (DE) = los 4 bits altos de (HL)
	ld a,(hl)			;2ca3   ; el byte
	rra			;2ca4   ; los 4 bits altos
	rra			;2ca5
	rra			;2ca6
	rra			;2ca7
	and 00fh		;2ca8
	ld (de),a			;2caa
	ret			;2cab
piezas_cuantas:		; B = las columnas que se ha movido el paisaje + 1 (+ 1 mas hacia la derecha)
	ld a,(0c023h)		;2cac   ; la columna de ahora
	ld hl,0d002h		;2caf   ; menos la de antes
	sub (hl)			;2cb2   ; la diferencia
	jr nc,L_2CB7		;2cb3   ; positiva?
	neg		;2cb5   ; sin signo
L_2CB7:
	inc a			;2cb7   ; + 1
	ld b,a			;2cb8   ; en B
	ld a,(0d000h)		;2cb9   ; hacia que lado (0xD000)
	and a			;2cbc   ; 0?
	ret z			;2cbd   ; si: tal cual
	inc b			;2cbe   ; + 1
	ret			;2cbf   ; y vuelve
pieza_lado:		; C = la pieza del borde por el que entra el paisaje: 0xC19F[(0xC19D + 0 o 2) and 3]
	ld a,(0d000h)		;2cc0   ; el lado
	and a			;2cc3   ; 0?
	ld a,(0c19dh)		;2cc4   ; el giro
	jr nz,L_2CCB		;2cc7   ; no: este borde
	add a,002h		;2cc9   ; el otro borde
L_2CCB:
	and 003h		;2ccb   ; de 0 a 3
	ld hl,0c19fh		;2ccd   ; las piezas
	call 0806bh		;2cd0   ; -> carg2 suma_hl
	ld c,(hl)			;2cd3   ; la pieza
	ret			;2cd4   ; y vuelve
pieza_y:		; L = (bits 1-2 de la pieza) x 32: la fila en la pagina 3
	ld a,c			;2cd5   ; la pieza
	and 006h		;2cd6   ; bits 1-2
	add a,a			;2cd8   ; x 32
	add a,a			;2cd9
	add a,a			;2cda
	add a,a			;2cdb
	ld l,a			;2cdc   ; L
	ret			;2cdd   ; y vuelve
pieza_x:		; H = la x de origen: la columna (de antes o de ahora, segun el lado) + 128 si la pieza tiene el bit 0
	ld a,c			;2cde   ; bit 0 de la pieza: 128
	and 001h		;2cdf   ; el bit 0
	rrca			;2ce1   ; x 128
	ld e,a			;2ce2   ; en E
	ld a,(0d000h)		;2ce3   ; el lado
	and a			;2ce6   ; 0?
	jr nz,pieza_x2		;2ce7   ; no: la de ahora
	ld a,(0d002h)		;2ce9   ; la columna de antes
	and 07fh		;2cec   ; de 0 a 127
	add a,e			;2cee   ; + el bit
	ld h,a			;2cef   ; H
	ret			;2cf0   ; y vuelve
pieza_x2:		; la de ahora
	ld a,(0c023h)		;2cf1   ; la columna de ahora
	and 07fh		;2cf4   ; de 0 a 127
	add a,e			;2cf6   ; + el bit
	ld h,a			;2cf7   ; H
	ret			;2cf8   ; y vuelve
pieza_dx:		; D = la x de destino: la columna de antes (o la de ahora)
	ld a,(0d000h)		;2cf9   ; el lado
	and a			;2cfc   ; 0?
	jr nz,pieza_dx2		;2cfd   ; no: la de ahora
	ld a,(0d002h)		;2cff   ; la de antes
	ld d,a			;2d02   ; D
	ret			;2d03   ; y vuelve
pieza_dx2:		; la de ahora
	ld a,(0c023h)		;2d04   ; la columna de ahora
	ld d,a			;2d07   ; D
	ret			;2d08   ; y vuelve
piezas_borde:		; B = lo que falta hasta el borde de la pieza (hacia un lado u otro)
	ld a,(0d002h)		;2d09   ; la columna de antes
	and 07fh		;2d0c   ; de 0 a 127
	ld b,a			;2d0e   ; en B
	ld a,(0d000h)		;2d0f   ; el lado
	and a			;2d12   ; 0?
	jr nz,borde2		;2d13   ; no: al otro lado
	ld a,080h		;2d15   ; hasta 128
	sub b			;2d17   ; - la columna
	inc a			;2d18   ; + 1
	ld b,a			;2d19   ; B
	ret			;2d1a   ; y vuelve
borde2:		; + 2
	inc b			;2d1b
	inc b			;2d1c
	ret			;2d1d   ; y vuelve
pieza_x3:		; la x de origen para la segunda copia
	ld a,c			;2d1e   ; bit 0 de la pieza: 128
	and 001h		;2d1f   ; el bit 0
	rrca			;2d21   ; x 128
	ld h,a			;2d22   ; H
	ld a,(0d000h)		;2d23   ; el lado
	and a			;2d26   ; 0?
	ret nz			;2d27   ; no: tal cual
	ld a,(0d002h)		;2d28   ; la columna de antes
	and 07fh		;2d2b   ; de 0 a 127
	add a,h			;2d2d   ; + H
	ld h,a			;2d2e   ; H
	ret			;2d2f   ; y vuelve
pieza_dx3:		; la x de destino para la segunda copia
	ld a,(0d002h)		;2d30   ; la de antes
	ld d,a			;2d33   ; D
	ld a,(0d000h)		;2d34   ; el lado
	and a			;2d37   ; 0?
	ret z			;2d38   ; si: tal cual
	ld a,d			;2d39   ; solo el bit 7
	and 080h		;2d3a   ; el bit 7
	ld d,a			;2d3c   ; D
	ret			;2d3d   ; y vuelve
pieza_nueva:		; al pasar de pieza: el giro (0xC19D) + 1 o - 1 y la pieza siguiente de la lista del circuito (0xC19E, de 4 en 4 bits; 0xF = la lista vuelve a empezar y 0xC435 = 1) en el hueco que toca
	ld a,(0d000h)		;2d3e   ; el lado
	ld c,001h		;2d41
	and a			;2d43
	jr z,L_2D48		;2d44
	ld c,0ffh		;2d46   ; al otro lado: - 1
L_2D48:
	ld hl,0c19dh		;2d48   ; el giro
	ld a,(hl)			;2d4b
	add a,c			;2d4c   ; + 1 o - 1...
	and 003h		;2d4d   ; ...de 0 a 3
	ld (hl),a			;2d4f
	ld c,a			;2d50   ; C = el giro
	ld hl,0c19eh		;2d51   ; la siguiente de la lista
	inc (hl)			;2d54
	ld e,(hl)			;2d55   ; / 2: el byte
	srl e		;2d56
	ld d,000h		;2d58
	ld hl,02ee0h		;2d5a   ; la lista del circuito
	ld a,(0c039h)		;2d5d   ; el circuito
	push de			;2d60
	call 08062h		;2d61   ; -> carg2 palabra_tabla
	pop de			;2d64
	add hl,de			;2d65
	ld a,(0c19eh)		;2d66   ; par o impar
	rra			;2d69
	ld a,(hl)			;2d6a
	jr c,pieza_lee		;2d6b
	rra			;2d6d   ; par: los 4 bits altos
	rra			;2d6e
	rra			;2d6f
	rra			;2d70
pieza_lee:		; la pieza; 0xF: al principio de la lista
	and 00fh		;2d71
	cp 00fh		;2d73   ; 0xF?
	jr nz,pieza_pon		;2d75
	ld a,001h		;2d77   ; 0xC435 = 1 y 0xC19E = 1
	ld (0c435h),a		;2d79
	ld (0c19eh),a		;2d7c
	and a			;2d7f
	sbc hl,de		;2d80   ; la primera
	ld a,(hl)			;2d82
	and 00fh		;2d83
pieza_pon:		; en el hueco del borde
	ld b,a			;2d85   ; B = la pieza
	ld a,(0d000h)		;2d86   ; el lado
	and a			;2d89   ; 0?
	ld a,c			;2d8a   ; el giro
	jr nz,pieza_hueco		;2d8b   ; no: este borde
	add a,002h		;2d8d   ; el otro borde
pieza_hueco:		; 0xC19F[(giro + 0 o 2) and 3] = B
	and 003h		;2d8f   ; de 0 a 3
	ld hl,0c19fh		;2d91   ; las piezas
	call 0806bh		;2d94   ; -> carg2 suma_hl
	ld (hl),b			;2d97   ; la pieza nueva
	ret			;2d98   ; y vuelve
borde3:		; B = lo que falta hasta el borde (la columna de ahora)
	ld a,(0c023h)		;2d99   ; la columna de ahora
	and 07fh		;2d9c   ; de 0 a 127
	ld b,a			;2d9e   ; en B
	ld a,(0d000h)		;2d9f   ; el lado
	and a			;2da2   ; 0?
	jr nz,borde4		;2da3   ; no: al otro lado
	inc b			;2da5   ; + 2
	inc b			;2da6
	ret			;2da7   ; y vuelve
borde4:		; hacia el otro lado
	ld a,080h		;2da8   ; hasta 128
	sub b			;2daa   ; - la columna
	ld b,a			;2dab   ; B
	inc b			;2dac   ; + 1
	ret			;2dad   ; y vuelve
pieza_x4:		; la x de origen de la pieza nueva
	ld a,c			;2dae   ; bit 0 de la pieza: 128
	and 001h		;2daf   ; el bit 0
	rrca			;2db1   ; x 128
	ld h,a			;2db2   ; H
	ld a,(0d000h)		;2db3   ; el lado
	and a			;2db6   ; 0?
	ret z			;2db7   ; si: tal cual
	ld a,(0c023h)		;2db8   ; la columna de ahora
	and 07fh		;2dbb   ; de 0 a 127
	add a,h			;2dbd   ; + H
	ld h,a			;2dbe   ; H
	ret			;2dbf   ; y vuelve
pieza_dx4:		; la x de destino de la pieza nueva
	ld a,(0c023h)		;2dc0   ; la de ahora
	ld d,a			;2dc3   ; D
	ld a,(0d000h)		;2dc4   ; el lado
	and a			;2dc7   ; 0?
	ret nz			;2dc8   ; no: tal cual
	ld a,d			;2dc9   ; solo el bit 7
	and 080h		;2dca   ; el bit 7
	ld d,a			;2dcc   ; D
	ret			;2dcd   ; y vuelve
paisaje_curva:		; el paisaje sigue a la curva del tramo del jugador (6 bits con signo): al empezar una curva guarda posicion y desplazamiento (0xC447, 0xC444); mientras dura, desplazamiento = guardado +/- lo avanzado x factor de la curva (0x2ED0); al acabar, 0xC44C = la curva
	ld hl,(0c112h)		;2dce   ; el tramo
	ld de,0cc02h		;2dd1   ; en la pista
	add hl,de			;2dd4
	ld a,(hl)			;2dd5   ; su curva
	and 03fh		;2dd6
	bit 5,a		;2dd8   ; negativa?
	jr z,L_2DDE		;2dda
	or 0c0h		;2ddc
L_2DDE:
	ld c,a			;2dde   ; la de antes
	ld hl,0c443h		;2ddf
	cp (hl)			;2de2
	jr z,sigue_curva		;2de3   ; la misma
	ld a,c			;2de5
	and a			;2de6   ; recta?
	jr z,acaba_curva		;2de7
	ld a,(hl)			;2de9   ; de recta a curva?
	and a			;2dea
	jr nz,cambia_curva		;2deb
	ld hl,(0c111h)		;2ded   ; la posicion...
	ld l,000h		;2df0
	ld (0c447h),hl		;2df2   ; ...guardada
	ld hl,(0c022h)		;2df5   ; el desplazamiento guardado
	ld (0c444h),hl		;2df8
	ld a,c			;2dfb
	ld (0c443h),a		;2dfc   ; la curva
	ld c,0ffh		;2dff
	call desplaza		;2e01
	ret			;2e04
sigue_curva:		; la misma curva: el desplazamiento; en recta, 0x2E83
	ld a,c			;2e05   ; la curva
	and a			;2e06
	jp z,recta		;2e07   ; recta
	ld a,c			;2e0a
	ld c,0ffh		;2e0b
	call desplaza		;2e0d   ; desplaza
	ret			;2e10
acaba_curva:		; de curva a recta: el ultimo desplazamiento, 0xC443 = 0 y 0xC44C = la curva
	ld a,(hl)			;2e11   ; la de antes
	ld c,000h		;2e12
	call desplaza		;2e14   ; desplaza
	ld hl,0c443h		;2e17
	ld a,(hl)			;2e1a
	ld (hl),000h		;2e1b   ; 0xC443 = 0
	ld (0c44ch),a		;2e1d   ; 0xC44C = la de antes
	ret			;2e20
cambia_curva:		; de una curva a otra: el desplazamiento de la de antes y se guarda todo otra vez
	ld a,(hl)			;2e21   ; la de antes...
	ld (hl),c			;2e22   ; ...y se pone la nueva
	ld c,000h		;2e23
	call desplaza		;2e25   ; desplaza
	ld hl,(0c111h)		;2e28   ; se guarda la posicion...
	ld l,000h		;2e2b
	ld (0c447h),hl		;2e2d
	ld hl,(0c022h)		;2e30   ; ...y el desplazamiento
	ld (0c444h),hl		;2e33
	ret			;2e36
desplaza:		; 0xC022 = guardado (0xC444) +/- (posicion - guardada) x factor 0x2ED0[|curva| - 1]; 0xD000 = 1 si la curva es negativa
	ld b,a			;2e37   ; la curva
	ld hl,(0c111h)		;2e38   ; la posicion
	ld a,l			;2e3b
	and c			;2e3c
	ld l,a			;2e3d
	ld de,(0c447h)		;2e3e   ; menos la guardada
	sbc hl,de		;2e42
	ex de,hl			;2e44
	ld a,b			;2e45
	and a			;2e46
	jp p,desplaza_mas		;2e47   ; positiva?
	neg		;2e4a   ; sin signo
	dec a			;2e4c
	ld hl,02ed0h		;2e4d   ; el factor
	call 0806bh		;2e50   ; -> carg2 suma_hl
	ld c,(hl)			;2e53
	ld b,000h		;2e54
	call multiplica16		;2e56   ; x lo avanzado
	ex de,hl			;2e59
	ld hl,(0c444h)		;2e5a   ; el guardado...
	and a			;2e5d
	sbc hl,de		;2e5e   ; ...menos
	ld (0c022h),hl		;2e60   ; el desplazamiento horizontal
	ld a,001h		;2e63   ; 0xD000 = 1
	ld (0d000h),a		;2e65
	ret			;2e68
desplaza_mas:		; curva positiva: guardado + lo avanzado x factor; 0xD000 = 0
	ld hl,02ed0h		;2e69   ; el factor
	dec a			;2e6c
	call 0806bh		;2e6d   ; -> carg2 suma_hl
	ld c,(hl)			;2e70
	ld b,000h		;2e71
	call multiplica16		;2e73   ; x lo avanzado
	ex de,hl			;2e76
	ld hl,(0c444h)		;2e77   ; el guardado...
	add hl,de			;2e7a   ; ...+
	ld (0c022h),hl		;2e7b   ; el desplazamiento horizontal
	xor a			;2e7e   ; 0xD000 = 0
	ld (0d000h),a		;2e7f
	ret			;2e82
recta:		; en recta con 0xC435: si el paisaje ha cruzado la mitad (bit 7 de 0xC023), lo deja en la mitad justa y 0xC435 = 0
	ld a,(0c435h)		;2e83   ; 0xC435?
	and a			;2e86
	ret z			;2e87
	ld hl,(0c022h)		;2e88   ; el desplazamiento de ahora
	push hl			;2e8b
	ld a,(0c44ch)		;2e8c   ; la ultima curva
	ld c,0ffh		;2e8f   ; hasta el final de la curva
	call desplaza		;2e91   ; desplaza
	pop de			;2e94   ; el de antes
	ld a,(0c023h)		;2e95   ; ha cruzado la mitad?
	xor d			;2e98
	and 080h		;2e99
	ret z			;2e9b
	xor a			;2e9c   ; 0xC435 = 0
	ld (0c435h),a		;2e9d
	ld a,(0d000h)		;2ea0   ; el lado
	and a			;2ea3
	jr z,recta_mitad		;2ea4
	ld l,000h		;2ea6   ; al otro lado de la mitad
	ld a,h			;2ea8
	xor 080h		;2ea9
	and 080h		;2eab
	ld h,a			;2ead
	ld (0c022h),hl		;2eae   ; 0xC022
	ret			;2eb1
recta_mitad:		; la mitad justa
	ld l,000h		;2eb2   ; la mitad: solo el bit 7 de la parte alta
	ld a,h			;2eb4
	and 080h		;2eb5
	ld h,a			;2eb7
	ld (0c022h),hl		;2eb8   ; el desplazamiento horizontal
	ret			;2ebb
multiplica16:		; HL:DE... = DE x BC (16 x 16): DE la parte alta
	ld hl,00000h		;2ebc
	ld a,010h		;2ebf   ; 16 bits
mult16_bit:		; un bit
	add hl,hl			;2ec1   ; HL x 2...
	ex de,hl			;2ec2
	adc hl,hl		;2ec3   ; ...y DE x 2 con el acarreo
	ex de,hl			;2ec5
	jr nc,mult16_sig		;2ec6
	add hl,bc			;2ec8   ; + BC
	jr nc,mult16_sig		;2ec9
	inc de			;2ecb   ; acarreo a DE
mult16_sig:		; el siguiente
	dec a			;2ecc
	jr nz,mult16_bit		;2ecd
	ret			;2ecf

; ----------------------------------------------------------------------
; DATOS tablas_paisaje: 16 factores por curva (0x2ED0) y, desde 0x2EE0, las
;   palabras de las listas de piezas del paisaje de cada circuito y las listas
;   (4 bits por pieza, 0xF fin)
;   0x2ed0..0x3032  (354 bytes)
DATA_tablas_paisaje:
	defb 010h,014h,018h,01ch,020h,024h,028h,02ch,030h,034h,038h,03ch,040h,044h,048h,04ch	; 2ed0  .... $(,048<@DHL
	defb 000h,02fh,016h,02fh,02ah,02fh,03dh,02fh,04ch,02fh,05fh,02fh,073h,02fh,084h,02fh	; 2ee0  ././*/=/L/_/s/./
	defb 091h,02fh,0a9h,02fh,0c0h,02fh,0dah,02fh,0e8h,02fh,0fch,02fh,00dh,030h,025h,030h	; 2ef0  ././././././.0%0
	defb 012h,016h,066h,064h,054h,053h,077h,006h,062h,011h,016h,054h,054h,066h,066h,054h	; 2f00  ..fdTSw.b..TTffT
	defb 037h,077h,061h,011h,011h,0ffh,002h,044h,044h,056h,017h,075h,033h,047h,046h,075h	; 2f10  7wa....DDV.u3GFu
	defb 034h,044h,043h,037h,056h,022h,022h,022h,022h,00fh,067h,060h,012h,022h,022h,022h	; 2f20  4DC7V"""".g`."""
	defb 066h,066h,022h,077h,001h,022h,025h,044h,044h,044h,044h,057h,06fh,010h,054h,047h	; 2f30  ff"w."%DDDDWo.TG
	defb 073h,023h,026h,066h,066h,022h,022h,022h,066h,066h,061h,0ffh,077h,045h,031h,031h	; 2f40  s#&ff"""ffa.wE11
	defb 031h,025h,016h,066h,055h,025h,056h,066h,077h,031h,031h,031h,031h,077h,07fh,044h	; 2f50  1%.fU%Vfw1111w.D
	defb 044h,022h,033h,067h,072h,057h,063h,027h,044h,044h,001h,051h,032h,044h,044h,044h	; 2f60  D"3grWc'DD.Q2DDD
	defb 044h,044h,0ffh,023h,045h,045h,066h,001h,067h,076h,076h,024h,022h,022h,022h,025h	; 2f70  DD.#EEf.gvv$"""%
	defb 054h,052h,022h,02fh,023h,044h,045h,055h,056h,077h,070h,012h,046h,074h,042h,022h	; 2f80  TR"/#DEUVwp.FtB"
	defb 02fh,001h,057h,045h,077h,055h,077h,057h,057h,057h,056h,077h,055h,057h,035h,057h	; 2f90  /.WEwUwWWWVwUW5W
	defb 057h,057h,055h,077h,022h,022h,027h,075h,00fh,043h,022h,044h,044h,044h,044h,044h	; 2fa0  WWUw""'u.C"DDDDD
	defb 046h,056h,050h,012h,012h,012h,007h,067h,001h,077h,067h,077h,020h,044h,044h,0ffh	; 2fb0  FVP....g.wgw DD.
	defb 044h,044h,030h,015h,014h,046h,060h,067h,067h,066h,067h,076h,052h,023h,034h,045h	; 2fc0  DD0..F`ggfgvR#4E
	defb 044h,055h,054h,032h,066h,076h,077h,044h,044h,0ffh,001h,044h,044h,042h,044h,043h	; 2fd0  DUT2fvwDD..DDBDC
	defb 044h,045h,044h,044h,063h,025h,001h,00fh,001h,067h,032h,063h,024h,074h,067h,033h	; 2fe0  DEDDc%...g2c$tg3
	defb 033h,045h,055h,063h,034h,067h,042h,067h,062h,024h,050h,0ffh,001h,000h,003h,023h	; 2ff0  3EUc4gBgb$P....#
	defb 035h,036h,045h,036h,076h,075h,033h,023h,000h,023h,056h,035h,00fh,001h,024h,055h	; 3000  56E6vu3#.#V5..$U
	defb 055h,057h,047h,047h,047h,047h,055h,055h,055h,046h,074h,077h,065h,055h,047h,043h	; 3010  UWGGGGUUUFtweUGC
	defb 024h,047h,055h,050h,0ffh,001h,021h,066h,031h,031h,051h,035h,045h,035h,043h,066h	; 3020  $GUP..!f11Q5E5Cf
	defb 077h,00fh	; 3030

; ======================================================================
; CODIGO 0x3032..0x304f  (29 bytes)
; ======================================================================


pinta_carretera:		; la carretera en perspectiva en la pagina 1: 64 colores de linea (0xD010) a 6 y 16 trozos (listas de 13 bytes desde 0x304F) hechos con rayas horizontales
	ld hl,0d010h		;3032   ; los colores
	ld b,040h		;3035   ; 64 lineas
color_6:		; uno
	ld (hl),006h		;3037   ; color 6
	inc hl			;3039   ; el siguiente
	djnz color_6		;303a   ; los demas
	ld b,010h		;303c   ; 16 trozos
	ld hl,0304fh		;303e   ; sus listas
trozo_sig:		; uno
	push bc			;3041   ; a salvo
	push hl			;3042   ; la lista
	call trozo		;3043   ; un trozo
	pop hl			;3046   ; la lista
	ld de,0000dh		;3047   ; 13 bytes por trozo
	add hl,de			;304a   ; la siguiente
	pop bc			;304b   ; la cuenta
	djnz trozo_sig		;304c   ; los 16
	ret			;304e   ; y vuelve

; ----------------------------------------------------------------------
; DATOS trozos_carretera: 16 listas de 13 bytes: x y su paso, ancho y su paso
;   (coma fija), los colores, la pagina, la primera linea y cuantas
;   0x304f..0x311f  (208 bytes)
DATA_trozos_carretera:
	defb 000h,080h,020h,0feh,000h,001h,054h,000h,060h,031h,000h,040h,040h,000h,087h,06ch	; 304f  .. ...T.`1.@@..l
	defb 001h,000h,001h,054h,000h,060h,031h,000h,040h,040h,000h,081h,074h,0feh,000h,006h	; 305f  ...T.`1.@@..t...
	defb 0f4h,002h,010h,0d0h,000h,040h,040h,000h,082h,06ah,0ffh,000h,001h,01eh,000h,0a0h	; 306f  .....@@..j......
	defb 031h,000h,037h,00fh,000h,086h,05ah,000h,000h,001h,01eh,000h,0a0h,031h,000h,037h	; 307f  1.7...Z......1.7
	defb 00fh,000h,084h,088h,0ffh,000h,002h,0d2h,000h,010h,0d0h,000h,037h,00fh,000h,080h	; 308f  ............7...
	defb 020h,0feh,000h,001h,054h,000h,060h,031h,001h,000h,030h,000h,087h,06ch,001h,000h	; 309f   ...T.`1..0..l..
	defb 001h,054h,000h,060h,031h,001h,000h,030h,000h,081h,074h,0feh,000h,006h,0f4h,002h	; 30af  .T.`1..0..t.....
	defb 010h,0d0h,001h,000h,030h,000h,03fh,024h,0ffh,000h,001h,03ch,000h,0a0h,031h,001h	; 30bf  ....0.?$...<..1.
	defb 0a0h,040h,000h,048h,0a0h,000h,000h,001h,03ch,000h,0a0h,031h,001h,0a0h,040h,000h	; 30cf  .@.H....<..1..@.
	defb 040h,060h,0ffh,000h,008h,040h,001h,010h,0d0h,001h,0a0h,040h,000h,0f7h,060h,0fbh	; 30df  @`...@.....@..`.
	defb 000h,001h,0f6h,0ffh,0e0h,031h,001h,0a8h,018h,000h,0f8h,000h,0fch,000h,008h,000h	; 30ef  .....1..........
	defb 004h,010h,0d0h,001h,0a8h,018h,000h,088h,000h,004h,000h,001h,0a0h,000h,0e0h,031h	; 30ff  ...............1
	defb 001h,0c8h,018h,000h,080h,000h,000h,000h,008h,000h,004h,010h,0d0h,001h,0c8h,018h	; 310f  ................

; ======================================================================
; CODIGO 0x311f..0x3160  (65 bytes)
; ======================================================================


trozo:		; un trozo: sus 13 bytes a 0xD000 y una raya por linea; la x y el ancho crecen con su paso cada linea
	ld de,0d000h		;311f   ; a 0xD000
	ld bc,0000dh		;3122   ; 13 bytes
	ldir		;3125   ; copiados
	ld de,(0d008h)		;3127   ; los colores de cada linea
	ld bc,(0d00bh)		;312b   ; B = lineas, C = la primera
trozo_linea:		; una raya: desde la x, del ancho, con el color de la linea
	push bc			;312f   ; las lineas
	ld l,c			;3130   ; L = la linea
	ld a,(0d001h)		;3131   ; H = la x
	ld h,a			;3134   ; H
	ld a,(0d005h)		;3135   ; B = el ancho
	ld b,a			;3138   ; B
	ld a,(de)			;3139   ; C = el color
	ld c,a			;313a   ; C
	push de			;313b   ; los colores a salvo
	ld a,(0d00ah)		;313c   ; E = la pagina
	ld e,a			;313f   ; E
	call 081c7h		;3140   ; -> carg2 raya_h_pag | raya_h_pag
	ld hl,(0d000h)		;3143   ; x += su paso
	ld de,(0d002h)		;3146   ; su paso
	add hl,de			;314a   ; sumado
	ld (0d000h),hl		;314b   ; guardado
	ld hl,(0d004h)		;314e   ; ancho += su paso
	ld de,(0d006h)		;3151   ; su paso
	add hl,de			;3155   ; sumado
	ld (0d004h),hl		;3156   ; guardado
	pop de			;3159   ; los colores
	inc de			;315a   ; el color de la linea siguiente
	pop bc			;315b   ; las lineas
	inc c			;315c   ; la linea siguiente
	djnz trozo_linea		;315d   ; las demas
	ret			;315f   ; y vuelve

; ----------------------------------------------------------------------
; DATOS colores_carretera: los colores de las lineas de los trozos
;   0x3160..0x3200  (160 bytes)
DATA_colores_carretera:
	defb 001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,009h,002h	; 3160  ................
	defb 002h,001h,001h,009h,009h,002h,002h,002h,001h,001h,009h,009h,009h,002h,002h,002h	; 3170  ................
	defb 001h,001h,001h,001h,009h,009h,009h,002h,002h,002h,002h,002h,001h,001h,001h,001h	; 3180  ................
	defb 001h,009h,009h,009h,009h,009h,009h,009h,002h,002h,002h,002h,002h,002h,002h,002h	; 3190  ................
	defb 001h,009h,002h,002h,001h,001h,009h,009h,002h,002h,001h,001h,001h,009h,009h,009h	; 31a0  ................
	defb 002h,002h,002h,001h,001h,001h,001h,001h,009h,009h,009h,009h,009h,009h,002h,002h	; 31b0  ................
	defb 002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,009h,009h,009h,009h	; 31c0  ................
	defb 009h,009h,009h,009h,009h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 31d0  ................
	defb 001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h,009h,002h,001h	; 31e0  ................
	defb 009h,002h,001h,009h,002h,001h,001h,009h,009h,002h,002h,001h,001h,009h,009h,002h	; 31f0  ................

; ======================================================================
; CODIGO 0x3200..0x320d  (13 bytes)
; ======================================================================


evento_pista:		; lo que marca la pista en el tramo de delante (bits 6-7 del byte del tramo + 6): una animacion de 0xC190 pasos con su desplazamiento vertical (0xC029) y lineas tapadas (0xC03A), y su dibujo
	call evento_paso		;3200   ; el paso del evento
	call evento_dibujo		;3203   ; su dibujo
	ret			;3206   ; y vuelve
evento_paso:		; el paso 0xC196 de la tabla 0x320D
	ld a,(0c196h)		;3207
	call 08075h		;320a   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_evento: 0 = espera, 1-3 = el evento del bit 6, 4-7 = el del bit
;   7
;   0x320d..0x321d  (16 bytes)
DATA_tabla_evento:
	defb 01dh,032h,03ah,032h,04bh,032h,054h,032h,068h,032h,080h,032h,08bh,032h,091h,032h	; 320d  .2:2K2T2h2.2.2.2

; ======================================================================
; CODIGO 0x321d..0x32c1  (164 bytes)
; ======================================================================


evento_espera:		; 0xC190 = 0; si el tramo de delante tiene el bit 6, al paso 1; con el bit 7, al 4; las cuentas a 0
	xor a			;321d   ; 0...
	ld (0c190h),a		;321e   ; ...0xC190
	call tramo_marca		;3221   ; el tramo + 6
	ret z			;3224   ; nada
	ld hl,00000h		;3225   ; las cuentas a 0
	ld (0c193h),hl		;3228   ; 0xC193-0xC194...
	ld (0c194h),hl		;322b   ; ...0xC194-0xC195
	and 040h		;322e   ; el bit 6?
	ld a,001h		;3230   ; paso 1...
	jr nz,evento_pon		;3232   ; ...con el bit 6
	ld a,004h		;3234   ; el bit 7: paso 4
evento_pon:		; 0xC196 = A
	ld (0c196h),a		;3236   ; el paso del evento
	ret			;3239   ; y vuelve
evento_1:		; avanza la animacion (tabla 0x335F) y cada 4 cuadros baja el desplazamiento vertical; desde el paso 9 de la animacion, al paso 2
	call anima_a		;323a   ; la animacion
	call desplaz_baja4		;323d   ; el desplazamiento
	ld a,(0c190h)		;3240   ; 9 o mas?
	cp 009h		;3243   ; 9?
	ret c			;3245   ; no: sigue
evento_sig:		; 0xC196 + 1
	ld hl,0c196h		;3246   ; el paso...
	inc (hl)			;3249   ; ...+ 1
	ret			;324a   ; y vuelve
evento_2:		; baja el desplazamiento vertical mientras el tramo siga marcado; al acabar, al paso 3
	call desplaz_baja		;324b   ; baja
	call tramo_marca		;324e   ; marcado?
	ret nz			;3251   ; si: sigue
	jr evento_sig		;3252   ; no: el siguiente
evento_3:		; baja, avanza la animacion y las lineas tapadas; a los 15 pasos, vuelta a esperar
	call desplaz_baja		;3254   ; baja
	call anima_a		;3257   ; la animacion
	call lineas_tapadas		;325a   ; las lineas tapadas
	ld a,(0c190h)		;325d   ; 15?
	cp 00fh		;3260   ; 15?
	ret c			;3262   ; no: sigue
	xor a			;3263   ; vuelta a esperar
	ld (0c196h),a		;3264   ; 0xC196 = 0
	ret			;3267   ; y vuelve
evento_4:		; avanza la animacion (tabla 0x3372): hasta el paso 23, las lineas tapadas; desde el 23, el desplazamiento vertical en negativo; a los 29, paso 5
	call anima_b		;3268   ; la animacion
	ld a,(0c190h)		;326b   ; 23?
	cp 017h		;326e   ; 23?
	push af			;3270   ; guardado
	call c,lineas_tapadas		;3271   ; antes: las lineas tapadas
	pop af			;3274   ; otra vez
	call nc,desplaz_neg		;3275   ; desde el 23: en negativo
	ld a,(0c190h)		;3278   ; 29?
	cp 01dh		;327b   ; 29?
	ret c			;327d   ; no: sigue
	jr evento_sig		;327e   ; si: el siguiente
evento_5:		; sube el desplazamiento vertical (hasta 13); a 13, paso 6
	call desplaz_sube		;3280   ; sube
	ld a,(0c029h)		;3283   ; el desplazamiento vertical
	cp 00dh		;3286   ; 13?
	ret c			;3288   ; no: sigue
	jr evento_sig		;3289   ; si: el siguiente
evento_6:		; espera a que el tramo deje de estar marcado
	call tramo_marca		;328b   ; marcado?
	ret nz			;328e   ; si: espera
	jr evento_sig		;328f   ; no: el siguiente
evento_7:		; baja el desplazamiento vertical hasta 0 y vuelta a esperar
	call desplaz_baja0		;3291   ; baja
	ld a,(0c029h)		;3294   ; 0 ya?
	and a			;3297   ; 0?
	ret nz			;3298   ; no: sigue
	xor a			;3299   ; vuelta a esperar
	ld (0c196h),a		;329a   ; 0xC196 = 0
	ret			;329d   ; y vuelve
desplaz_neg:		; si las lineas tapadas no cambian, el desplazamiento vertical = - lo de la tabla
	call lineas_tapadas		;329e   ; las lineas
	ret c			;32a1   ; si: nada
	neg		;32a2   ; en negativo
	ld (0c029h),a		;32a4   ; el desplazamiento vertical
	ret			;32a7   ; y vuelve
lineas_tapadas:		; con la animacion en el paso 16 o mas: 0xC03A = 0x32C1[paso - 16] si es mayor que - desplazamiento; acarreo si no
	ld a,(0c190h)		;32a8   ; el paso
	sub 010h		;32ab   ; menos de 16: nada
	ret c			;32ad   ; si
	ld hl,032c1h		;32ae   ; la tabla
	ld e,a			;32b1   ; el paso - 16...
	ld d,000h		;32b2   ; ...en DE
	add hl,de			;32b4   ; la entrada
	ld a,(0c029h)		;32b5   ; - el desplazamiento
	neg		;32b8   ; sin signo
	cp (hl)			;32ba   ; contra la tabla
	ret c			;32bb   ; por debajo: nada
	ld a,(hl)			;32bc   ; la de la tabla
	ld (0c03ah),a		;32bd   ; las lineas tapadas
	ret			;32c0   ; y vuelve

; ----------------------------------------------------------------------
; DATOS tabla_tapadas: lineas tapadas por paso (desde el 16): 4, 8, 12, 15,
;   19, 23, 26, 24, 20, 16, 12, 8, 4, 0
;   0x32c1..0x32d1  (16 bytes)
DATA_tabla_tapadas:
	defb 004h,008h,00ch,00fh,013h,017h,01ah,018h,014h,010h,00ch,008h,004h,000h,000h,000h	; 32c1  ................

; ======================================================================
; CODIGO 0x32d1..0x32ea  (25 bytes)
; ======================================================================


desplaz_sube:		; cuando toca (0x3312), el desplazamiento vertical + 1 hasta 13
	call toca		;32d1   ; toca?
	ret nc			;32d4   ; no: nada
	ld hl,0c029h		;32d5   ; el desplazamiento vertical
	ld a,(hl)			;32d8   ; el valor
	cp 00dh		;32d9   ; 13?
	ret nc			;32db   ; si: nada
	inc (hl)			;32dc   ; + 1
	ret			;32dd   ; y vuelve
desplaz_baja0:		; cuando toca, - 1 hasta 0
	call toca		;32de   ; toca?
	ret nc			;32e1   ; no: nada
	ld hl,0c029h		;32e2   ; el desplazamiento vertical
	ld a,(hl)			;32e5   ; el valor
	and a			;32e6   ; 0?
	ret z			;32e7   ; 0: ya
	dec (hl)			;32e8   ; - 1
	ret			;32e9   ; y vuelve

; ----------------------------------------------------------------------
; DATOS resto: codigo que nadie llama: otra version de desplaz_sube
;   0x32ea..0x32fe  (20 bytes)
DATA_32EA:
	defb 03ah,090h,0c1h,0feh,017h,0d8h,0cdh,012h,033h,0d0h,021h,029h,0c0h,07eh,03ch,077h	; 32ea  :.......3.!).~<w
	defb 03dh,0c0h,077h,0c9h	; 32fa

; ======================================================================
; CODIGO 0x32fe..0x335f  (97 bytes)
; ======================================================================


desplaz_baja4:		; cada 4 cuadros, desplaz_baja
	ld a,(0c003h)		;32fe   ; el contador de cuadros
	and 003h		;3301   ; cada 4
	ret nz			;3303   ; no toca
desplaz_baja:		; cuando toca, - 1 sin bajar de -24
	call toca		;3304   ; toca?
	ret nc			;3307   ; no: nada
	ld hl,0c029h		;3308   ; el desplazamiento vertical
	ld a,(hl)			;330b   ; el valor
	dec a			;330c   ; - 1
	cp 0e8h		;330d   ; -24?
	ret c			;330f   ; si: se queda
	ld (hl),a			;3310   ; guardado
	ret			;3311   ; y vuelve
toca:		; 0xC197 += velocidad x 8; acarreo al pasar de 65535 (cada cierto camino recorrido)
	ld hl,(0c114h)		;3312   ; la velocidad
	ld de,(0c197h)		;3315   ; lo acumulado
	add hl,hl			;3319   ; x 8
	add hl,hl			;331a
	add hl,hl			;331b
	jr c,toca_si		;331c   ; pasa de 65535?
	add hl,de			;331e   ; + lo acumulado
	ld (0c197h),hl		;331f   ; guardado
	ret			;3322   ; y vuelve: acarreo si la suma pasa de 65535
toca_si:		; acarreo
	add hl,de			;3323   ; + lo acumulado
	ld (0c197h),hl		;3324   ; guardado
	scf			;3327   ; acarreo
	ret			;3328   ; y vuelve
tramo_marca:		; A = bits 6-7 del byte del tramo + 6 (Z si no hay marca)
	ld hl,(0c112h)		;3329   ; el tramo del jugador
	ld de,0cc02h		;332c   ; + la pista
	add hl,de			;332f
	ld de,00006h		;3330   ; + 6
	add hl,de			;3333   ; sumado
	ld a,(hl)			;3334   ; el byte
	and 0c0h		;3335   ; los bits 6 y 7
	ret			;3337   ; y vuelve
anima_b:		; la animacion por la tabla 0x3372
	ld bc,03372h		;3338   ; la tabla
	jr anima		;333b   ; a animar
anima_a:		; la animacion por la tabla 0x335F
	ld bc,0335fh		;333d   ; la tabla
anima:		; 0xC193-0xC195 += velocidad; 0xC190 = el byte de la tabla por lo recorrido (0xC194 x 2 / 256)
	ld hl,(0c114h)		;3340   ; la velocidad
	ld de,(0c193h)		;3343   ; lo recorrido
	add hl,de			;3347   ; sumado
	ld (0c193h),hl		;3348   ; guardado
	ld hl,0c195h		;334b   ; el byte alto...
	ld a,(hl)			;334e
	adc a,000h		;334f   ; ...con el acarreo
	ld (hl),a			;3351   ; guardado
	ld hl,(0c194h)		;3352   ; lo recorrido...
	add hl,hl			;3355   ; x 2
	ld l,h			;3356   ; .../ 128
	ld h,000h		;3357   ; en HL
	add hl,bc			;3359   ; + la tabla
	ld a,(hl)			;335a   ; el paso
	ld (0c190h),a		;335b   ; 0xC190
	ret			;335e   ; y vuelve

; ----------------------------------------------------------------------
; DATOS pasos_evento: los pasos de la animacion por lo recorrido: 0x335F
;   (1-16) y 0x3372 (16-29)
;   0x335f..0x3385  (38 bytes)
DATA_pasos_evento:
	defb 001h,001h,002h,002h,003h,003h,004h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch	; 335f  ................
	defb 00dh,00eh,00fh,010h,010h,010h,011h,011h,012h,012h,013h,013h,014h,015h,016h,017h	; 336f  ................
	defb 018h,019h,01ah,01bh,01ch,01dh	; 337f

; ======================================================================
; CODIGO 0x3385..0x33bf  (58 bytes)
; ======================================================================


evento_dibujo:		; si el paso (0xC190) ha cambiado y no es 0: las copias de la pagina 1 a la 0 de su lista (0x33BF[paso - 1]: n copias de 6 bytes)
	ld hl,(0c190h)		;3385   ; el paso y el de antes
	ld a,l			;3388   ; el paso
	and a			;3389   ; 0?
	ret z			;338a   ; 0: nada
	cp h			;338b   ; el mismo: nada
	ret z			;338c   ; si
	dec a			;338d   ; - 1
	ret m			;338e   ; negativo: nada
	ld hl,033bfh		;338f   ; la lista
	call 08062h		;3392   ; -> carg2 palabra_tabla
	ld b,(hl)			;3395   ; n
	inc hl			;3396   ; la primera
	push hl			;3397   ; en IX
	pop ix		;3398
evento_copia:		; una copia: SX, SY, DX, DY, ancho, alto
	push bc			;339a   ; la cuenta
	ld h,(ix+000h)		;339b   ; SX
	ld l,(ix+001h)		;339e   ; SY
	ld d,(ix+002h)		;33a1   ; DX
	ld e,(ix+003h)		;33a4   ; DY
	ld b,(ix+004h)		;33a7   ; ancho
	ld c,(ix+005h)		;33aa   ; alto
	ld a,001h		;33ad   ; de la pagina 1 a la 0
	push ix		;33af   ; IX a salvo
	call 082afh		;33b1   ; -> carg2 copia
	pop ix		;33b4   ; IX otra vez
	ld de,00006h		;33b6   ; 6 bytes
	add ix,de		;33b9   ; la siguiente
	pop bc			;33bb   ; la cuenta
	djnz evento_copia		;33bc   ; las demas
	ret			;33be   ; y vuelve

; ----------------------------------------------------------------------
; DATOS copias_evento: las palabras de las listas de copias por paso y las
;   listas
;   0x33bf..0x356c  (429 bytes)
DATA_copias_evento:
	defb 0f9h,033h,006h,034h,013h,034h,020h,034h,02dh,034h,03ah,034h,047h,034h,054h,034h	; 33bf  .3.4.4 4-4:4G4T4
	defb 061h,034h,06eh,034h,07bh,034h,088h,034h,095h,034h,0a2h,034h,0afh,034h,0bch,034h	; 33cf  a4n4{4.4.4.4.4.4
	defb 0c9h,034h,0dch,034h,0efh,034h,002h,035h,015h,035h,028h,035h,03bh,035h,042h,035h	; 33df  .4.4.4.5.5(5.5B5
	defb 049h,035h,050h,035h,057h,035h,05eh,035h,065h,035h,002h,038h,0a4h,072h,044h,010h	; 33ef  I5P5W5^5e5.8.rD.
	defb 004h,040h,0a4h,086h,044h,010h,004h,002h,031h,0a7h,06bh,044h,010h,007h,049h,0a7h	; 33ff  .@..D...1.kD..I.
	defb 08dh,044h,010h,007h,002h,02eh,0a7h,062h,044h,016h,00ch,046h,0a7h,08fh,044h,016h	; 340f  .D.....bD..F..D.
	defb 00ch,002h,026h,0ach,05bh,044h,01ch,010h,046h,0ach,091h,044h,01ch,010h,002h,024h	; 341f  ..&.[D..F..D...$
	defb 0ach,054h,044h,020h,014h,046h,0ach,094h,044h,020h,014h,002h,01dh,0b0h,04ch,044h	; 342f  .TD .F..D ....LD
	defb 020h,018h,04bh,0b0h,098h,044h,020h,018h,002h,016h,0b4h,045h,044h,024h,01ch,04eh	; 343f   .K..D ....ED$.N
	defb 0b4h,09dh,044h,024h,01ch,002h,013h,0b4h,03eh,044h,02ah,01fh,04bh,0b4h,09ah,044h	; 344f  ..D$....>D*.K..D
	defb 02ah,01fh,002h,05eh,00fh,056h,044h,018h,004h,092h,00fh,098h,044h,018h,004h,002h	; 345f  *..^.VD.....D...
	defb 05dh,00bh,052h,044h,024h,008h,08bh,00bh,093h,044h,024h,008h,002h,054h,00bh,04eh	; 346f  ].RD$....D$..T.N
	defb 044h,024h,00ch,090h,00bh,096h,044h,024h,00ch,002h,04ah,00dh,04bh,044h,02dh,010h	; 347f  D$....D$..J.KD-.
	defb 091h,00eh,090h,044h,02dh,010h,002h,045h,00ch,048h,044h,033h,014h,090h,00bh,08eh	; 348f  ...D-..E.HD3....
	defb 044h,033h,014h,002h,043h,009h,044h,044h,03ah,018h,08bh,009h,088h,044h,03ah,018h	; 349f  D3..C.DD:....D:.
	defb 002h,03eh,004h,03eh,044h,045h,01fh,081h,004h,081h,044h,045h,01fh,002h,0e4h,0a8h	; 34af  .>.>DE....DE....
	defb 072h,044h,014h,004h,08bh,0c8h,086h,044h,011h,004h,003h,0d2h,0ach,06ah,048h,015h	; 34bf  rD.....D.....jH.
	defb 004h,080h,0a0h,071h,044h,02fh,004h,095h,0cch,089h,048h,015h,004h,003h,0c9h,0aeh	; 34cf  ...qD/....H.....
	defb 063h,04ch,016h,004h,080h,0a0h,06ah,048h,03eh,004h,0a1h,0ceh,08fh,04ch,016h,004h	; 34df  cL....jH>....L..
	defb 003h,0c0h,0afh,05bh,04fh,013h,005h,080h,0a0h,061h,04bh,042h,006h,0adh,0cfh,098h	; 34ef  ...[O....aKB....
	defb 050h,013h,005h,003h,0b7h,0b1h,054h,053h,01dh,005h,080h,0a0h,063h,04dh,045h,006h	; 34ff  P.....TS....cME.
	defb 0ach,0d1h,097h,053h,01dh,005h,003h,0b2h,0b2h,04ch,057h,01eh,005h,080h,0a0h,054h	; 350f  ...S.....LW....T
	defb 052h,066h,005h,0b0h,0d2h,09eh,057h,01eh,005h,003h,0adh,0b4h,045h,05bh,020h,005h	; 351f  Rf....W.....E[ .
	defb 080h,0a0h,04bh,055h,070h,006h,0b3h,0d4h,0a0h,05bh,020h,005h,001h,07bh,000h,07bh	; 352f  ..KUp....[ ..{.{
	defb 058h,012h,003h,001h,073h,000h,073h,054h,022h,007h,001h,06ch,000h,06ch,050h,030h	; 353f  X...s.sT"..l.lP0
	defb 00bh,001h,063h,000h,063h,04ch,042h,00fh,001h,058h,000h,058h,048h,062h,014h,001h	; 354f  ..c.cLB..X.XHb..
	defb 050h,004h,050h,044h,072h,01ah,001h,042h,004h,042h,044h,082h,01ch	; 355f  P.PDr..B.BD..

; ======================================================================
; CODIGO 0x356c..0x35e1  (117 bytes)
; ======================================================================


nada_356c:		; ret
	ret			;356c   ; y vuelve
coche_jugador:		; el coche del jugador: su dibujo si ha cambiado la postura, sus sprites y los dos de 0x3585
	call coche_dibujo2		;356d   ; el dibujo
	call coche_sprites2		;3570   ; los sprites
	call coche_humo		;3573   ; los dos de atras
	ret			;3576
coche_redibuja:		; el dibujo de la postura (0xC405) aunque no haya cambiado, y los sprites
	ld hl,0c405h		;3577   ; la postura
	ld a,(0c405h)		;357a   ; la postura del coche
	inc l			;357d   ; HL = 0xC406: la de antes
	call coche_tiras2		;357e   ; las tiras
	call coche_sprites2		;3581   ; los sprites
	ret			;3584
coche_humo:		; con 0xC449 = 3 y el coche en marcha (0xC115), en las posturas 0-4 y 12 en adelante: dos sprites (0xC7F8 y 0xC7FC) junto al coche con los patrones 0xF8 o 0xFC alternos (cada cuadro a mas de 10 de velocidad, si no por la posicion); si no, escondidos
	ld a,(0c449h)		;3585   ; 0xC449 = 3?
	cp 003h		;3588
	jr nz,humo_no		;358a
	ld a,(0c115h)		;358c   ; parado?
	and a			;358f
	jr z,humo_no		;3590
	ld a,(0c405h)		;3592   ; la postura
	cp 005h		;3595
	jr c,humo_lista		;3597
	cp 00ch		;3599   ; 5-11: nada
	jr c,humo_no		;359b
	sub 007h		;359d   ; 12 en adelante, - 7
humo_lista:		; la pareja de (dy, dx) de 0x35E1[postura]
	add a,a			;359f
	add a,a			;35a0
	ld hl,035e1h		;35a1
	call 0806bh		;35a4   ; -> carg2 suma_hl
	ld a,(0c115h)		;35a7   ; la velocidad
	cp 00ah		;35aa
	ld a,(0c003h)		;35ac   ; el contador de cuadros
	ld c,002h		;35af
	jr nc,humo_patron		;35b1
	ld a,(0c111h)		;35b3   ; o la posicion
	ld c,020h		;35b6
humo_patron:		; 0xF8 o 0xFC
	and c			;35b8
	ld c,0f8h		;35b9
	jr z,humo_pon		;35bb
	ld c,0fch		;35bd
humo_pon:		; los dos sprites
	ld de,0c7f8h		;35bf   ; la tabla de sprites
	call humo_sprite		;35c2
humo_sprite:		; uno: Y = linea del coche (0xC407) + dy, X = 0xC408 + dx, el patron
	ld a,(0c407h)		;35c5   ; la linea del coche
	add a,(hl)			;35c8   ; + dy
	ld (de),a			;35c9   ; Y
	inc e			;35ca
	inc hl			;35cb
	ld a,(0c408h)		;35cc   ; su x
	add a,(hl)			;35cf   ; + dx
	ld (de),a			;35d0   ; X
	inc hl			;35d1
	inc e			;35d2
	ld a,c			;35d3   ; el patron
	ld (de),a			;35d4   ; el patron
	inc e			;35d5   ; 4 bytes por sprite
	inc e			;35d6
	ret			;35d7
humo_no:		; Y = 0xE0: escondidos
	ld a,0e0h		;35d8
	ld (0c7f8h),a		;35da
	ld (0c7fch),a		;35dd
	ret			;35e0

; ----------------------------------------------------------------------
; DATOS humo_pos: (dy, dx) x 2 por postura
;   0x35e1..0x35fd  (28 bytes)
DATA_humo_pos:
	defb 0fbh,0e8h,0fbh,008h,0fbh,0e8h,0fbh,00ah,0fbh,0e4h,0fch,005h,0fbh,0eah,0fbh,00bh	; 35e1  ................
	defb 0fbh,0e3h,0fch,004h,0fch,0e6h,0fch,008h,0fah,0e6h,0fah,008h	; 35f1  ............

; ======================================================================
; CODIGO 0x35fd..0x3692  (149 bytes)
; ======================================================================


coche_sprites2:		; los sprites del coche: lista 0x3F41[ajustes][postura] (n parejas (dy, dx)) desde la linea y la x del coche (0xC407, 0xC408) en la tabla de 0xC780; los que faltan hasta 8, escondidos
	ld de,03f41h		;35fd   ; la tabla
	ld hl,(0c060h)		;3600   ; los ajustes (0xC060)
	ld h,000h		;3603
	add hl,hl			;3605   ; x 2
	add hl,de			;3606
	ld e,(hl)			;3607   ; su tabla de posturas
	inc hl			;3608
	ld d,(hl)			;3609
	ld a,(0c408h)		;360a   ; la x del coche
	ld b,a			;360d
	ld a,(0c407h)		;360e   ; su linea
	ld c,a			;3611
	ld hl,(0c405h)		;3612   ; la postura
	ld h,000h		;3615
	add hl,hl			;3617   ; x 2
	add hl,de			;3618
	ld e,(hl)			;3619   ; la lista de la postura
	inc hl			;361a
	ld d,(hl)			;361b
	ex de,hl			;361c
	ld a,(hl)			;361d   ; n
	push af			;361e
	inc hl			;361f
	ld de,0c780h		;3620   ; la tabla de sprites
	exx			;3623
	ld b,a			;3624
coche_sprite:		; uno
	exx			;3625   ; HL = la lista
	ld a,(hl)			;3626   ; Y = linea + dy
	inc hl			;3627   ; el siguiente
	add a,c			;3628   ; + la linea
	ld (de),a			;3629   ; a la tabla
	inc e			;362a   ; el siguiente
	ld a,(hl)			;362b   ; X = x + dx
	inc hl			;362c   ; el siguiente
	add a,b			;362d   ; + la x
	ld (de),a			;362e   ; a la tabla
	inc e			;362f   ; 4 bytes por sprite
	inc e			;3630
	inc e			;3631
	exx			;3632   ; a los otros
	djnz coche_sprite		;3633   ; las n
	exx			;3635   ; otra vez
	pop af			;3636   ; n
	sub 008h		;3637   ; los que faltan hasta 8
	neg		;3639   ; 8 - n
	and a			;363b   ; 0?
	ret z			;363c   ; si: ya
	ld b,a			;363d   ; B = cuantos
	ld a,0e0h		;363e   ; Y = 0xE0
esconde4:		; Y = 0xE0
	ld (de),a			;3640   ; Y = 0xE0
	inc e			;3641   ; 4 bytes por sprite
	inc e			;3642
	inc e			;3643
	inc e			;3644
	djnz esconde4		;3645   ; los demas
	ret			;3647   ; y vuelve
coche_dibujo2:		; si la postura (0xC405) ha cambiado (0xC406): las tiras de 64 x 1 (0x3F01[ajustes][postura]) a la fila 0xF0 y las de 32 x 1 (0x3F21) a la 0xE0
	ld hl,0c405h		;3648   ; la postura
	ld a,(hl)			;364b   ; la de antes
	inc l			;364c   ; la de ahora
	cp (hl)			;364d   ; la misma: nada
	ret z			;364e   ; si
coche_tiras2:		; se guarda y se pinta
	ld (hl),a			;364f   ; la postura nueva en 0xC406
	ld de,03f01h		;3650   ; la tabla de tiras grandes
	ld hl,(0c060h)		;3653   ; los ajustes
	ld h,000h		;3656
	add hl,hl			;3658   ; x 2
	add hl,de			;3659
	ld e,(hl)			;365a   ; la tabla de esos ajustes
	inc hl			;365b
	ld d,(hl)			;365c
	ld l,a			;365d   ; la postura
	ld h,000h		;365e
	add hl,hl			;3660   ; x 2
	add hl,de			;3661
	ld e,(hl)			;3662   ; la lista
	inc hl			;3663
	ld d,(hl)			;3664
	ex de,hl			;3665
	ld de,000f0h		;3666   ; a la fila 0xF0
	call tiras_64		;3669   ; tiras_64
	ld hl,0c405h		;366c   ; la postura
	ld a,(hl)			;366f
	ld de,03f21h		;3670   ; la de tiras pequenas
	ld hl,(0c060h)		;3673
	ld h,000h		;3676
	add hl,hl			;3678   ; x 2
	add hl,de			;3679
	ld e,(hl)			;367a   ; la tabla de esos ajustes
	inc hl			;367b
	ld d,(hl)			;367c
	ld h,000h		;367d
	ld l,a			;367f
	add hl,hl			;3680   ; x 2
	add hl,de			;3681
	ld e,(hl)			;3682   ; la lista
	inc hl			;3683
	ld d,(hl)			;3684
	ex de,hl			;3685
	ld de,000e0h		;3686   ; a la fila 0xE0
	jp tiras_32		;3689
semaforo:		; el semaforo de la salida (0xC02B): prepara, rojo, rojo, verde (la carrera empieza: 0xC02C = 1) y se quita
	ld a,(0c02bh)		;368c   ; el paso
	call 08075h		;368f   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_semaforo: 0x369C, 0x36A7, 0x36B9, 0x36CB, 0x36E5
;   0x3692..0x369c  (10 bytes)
DATA_tabla_semaforo:
	defb 09ch,036h,0a7h,036h,0b9h,036h,0cbh,036h,0e5h,036h	; 3692  .6.6.6.6.6

; ======================================================================
; CODIGO 0x369c..0x37bd  (289 bytes)
; ======================================================================


semaforo_prepara:		; los dibujos y colores de sus sprites y 60 cuadros
	call semaforo_dibujos		;369c   ; los dibujos
	call semaforo_cuenta		;369f   ; la cuenta
semaforo_sig:		; 0xC02B + 1
	ld hl,0c02bh		;36a2   ; el paso...
	inc (hl)			;36a5   ; ...+ 1
	ret			;36a6   ; y vuelve
semaforo_1:		; 60 cuadros; luego los colores de 0x37D5 y el efecto 0x1E
	call semaforo_sprites		;36a7   ; sus sprites
	ld hl,0c02dh		;36aa   ; la cuenta
	dec (hl)			;36ad   ; - 1
	ret nz			;36ae   ; aun no
	call colores_1		;36af   ; los colores
	ld a,01eh		;36b2   ; el pitido
	call 09003h		;36b4   ; -> son2fm entrada_pide o son2 entrada_pide
	jr semaforo_sig		;36b7   ; y el paso siguiente
semaforo_2:		; 60 cuadros; los colores de 0x37ED y el efecto 0x1E
	call semaforo_sprites		;36b9   ; sus sprites
	ld hl,0c02dh		;36bc   ; la cuenta
	dec (hl)			;36bf   ; - 1
	ret nz			;36c0   ; aun no
	call colores_2		;36c1   ; los colores
	ld a,01eh		;36c4   ; el pitido
	call 09003h		;36c6   ; -> son2fm entrada_pide o son2 entrada_pide
	jr semaforo_sig		;36c9   ; y el paso siguiente
semaforo_3:		; 60 cuadros; los colores de 0x3805, el efecto 0x1F y la carrera en marcha (0xC02C = 1, 0xC19A = 1)
	call semaforo_sprites		;36cb   ; sus sprites
	ld hl,0c02dh		;36ce   ; la cuenta
	dec (hl)			;36d1   ; - 1
	ret nz			;36d2   ; aun no
	call colores_3		;36d3   ; los colores
	ld a,01fh		;36d6   ; el pitido de salida
	call 09003h		;36d8   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,001h		;36db   ; 0xC02C = 1: en marcha
	ld (0c02ch),a		;36dd   ; 0xC02C = 1
	ld (0c19ah),a		;36e0   ; 0xC19A = 1
	jr semaforo_sig		;36e3   ; y el paso siguiente
semaforo_4:		; 30 cuadros; fuera de BATTLE, la musica (0xC0A5 = 1); los 6 sprites escondidos y 0xC043 = 1
	call semaforo_sprites		;36e5
	ld hl,0c02dh		;36e8
	dec (hl)			;36eb
	ret nz			;36ec
	ld a,(0c047h)		;36ed   ; BATTLE?
	cp 003h		;36f0
	jr z,semaforo_quita		;36f2
	ld a,001h		;36f4   ; 0xC0A5 = 1
	ld (0c0a5h),a		;36f6
	call pon_musica		;36f9   ; la musica
semaforo_quita:		; los 6 sprites a Y = 0xE0
	ld hl,0c7d8h		;36fc   ; desde el sprite 22
	ld a,0e0h		;36ff   ; Y = 0xE0
	ld b,006h		;3701   ; 6
quita_uno:		; uno
	ld (hl),a			;3703   ; Y = 0xE0
	inc hl			;3704   ; 4 bytes por sprite
	inc hl			;3705
	inc hl			;3706
	inc hl			;3707
	djnz quita_uno		;3708   ; los 6
	ld a,001h		;370a   ; 0xC043 = 1: se acabo
	ld (0c043h),a		;370c   ; 0xC043
	ret			;370f   ; y vuelve
semaforo_cuenta:		; 0xC02D = 60 y los colores de sus sprites (32 x 0x0E en la VRAM 0xF160)
	ld a,03ch		;3710   ; 60 cuadros
	ld (0c02dh),a		;3712   ; 0xC02D
	xor a			;3715   ; bit 16 a 0
	ld (0faf6h),a		;3716   ; 0xFAF6 = 0
	ld hl,0f160h		;3719   ; los colores...
	ld bc,00020h		;371c   ; 32 bytes
	ld a,00eh		;371f   ; ...0x0E
	call 08d1bh		;3721   ; -> carg2 rellena_vram
	ld a,001h		;3724   ; 0xFAF6...
	ld (0faf6h),a		;3726   ; ...= 1
	ret			;3729   ; y vuelve
colores_1:		; 60 cuadros y los colores de 0x37D5
	ld a,03ch		;372a   ; 60 cuadros
	ld hl,037d5h		;372c   ; la lista
	jr colores_pon		;372f   ; a ponerlos
colores_2:		; 60 y los de 0x37ED
	ld a,03ch		;3731   ; 60 cuadros
	ld hl,037edh		;3733   ; la lista
	jr colores_pon		;3736   ; a ponerlos
colores_3:		; 30 y los de 0x3805
	ld a,01eh		;3738   ; 30 cuadros
	ld hl,03805h		;373a   ; la lista
colores_pon:		; 0xC02D = A y 32 bytes de colores de HL a la VRAM 0xF160
	ld (0c02dh),a		;373d   ; la cuenta
	xor a			;3740   ; bit 16 a 0
	ld (0faf6h),a		;3741   ; 0xFAF6 = 0
	push hl			;3744   ; a salvo
	ld de,0f160h		;3745   ; a 0xF160
	ld bc,00020h		;3748   ; 32 bytes
	call 08d08h		;374b   ; -> carg2 ldirvm | ldirvm
	pop hl			;374e   ; la lista
	ld a,001h		;374f   ; 0xFAF6 = 1
	ld (0faf6h),a		;3751   ; guardado
	ret			;3754   ; y vuelve
semaforo_sprites:		; los 6 sprites (24 bytes de 0x37BD) a 0xC7D8
	ld hl,037bdh		;3755   ; desde 0x37BD...
	ld de,0c7d8h		;3758   ; ...a 0xC7D8...
	ld bc,00018h		;375b   ; ...24 bytes
	ldir		;375e   ; copiados
	ret			;3760   ; y vuelve
semaforo_dibujos:		; los dibujos (192 bytes de 0x3845 a la VRAM 0xFE00) y colores (0xF160, 0xF580, 0xF5A0); en BATTLE sin 0xC049, los sprites cambian; y a 0xC7D8
	xor a			;3761   ; bit 16 a 0
	ld (0faf6h),a		;3762
	ld de,0fe00h		;3765   ; a 0xFE00...
	ld bc,000c0h		;3768   ; ...192 bytes...
	ld hl,03845h		;376b   ; ...de 0x3845
	call 08d08h		;376e   ; -> carg2 ldirvm | ldirvm
	ld a,00eh		;3771   ; 0x0E en 0xF160
	ld bc,00020h		;3773
	ld hl,0f160h		;3776
	call 08d1bh		;3779   ; -> carg2 rellena_vram | rellena_vram
	ld a,00fh		;377c   ; 0x0F en 0xF580
	ld bc,00020h		;377e
	ld hl,0f580h		;3781
	call 08d1bh		;3784   ; -> carg2 rellena_vram | rellena_vram
	ld a,006h		;3787   ; 6 en 0xF5A0
	ld bc,00020h		;3789
	ld hl,0f5a0h		;378c
	call 08d1bh		;378f   ; -> carg2 rellena_vram | rellena_vram
	ld a,(0c047h)		;3792   ; BATTLE?
	cp 003h		;3795
	jr nz,semaforo_copia		;3797
	ld a,(0c049h)		;3799   ; 0xC049?
	and a			;379c
	jr nz,semaforo_copia		;379d
	ld b,006h		;379f   ; 6 sprites
	ld de,00004h		;37a1   ; de 4 en 4 bytes...
	ld hl,037beh		;37a4   ; ...desde el segundo
semaforo_c0:		; el byte de 4 en 4 a 0xC0
	ld (hl),0c0h		;37a7
	add hl,de			;37a9
	djnz semaforo_c0		;37aa
semaforo_copia:		; a 0xC7D8
	ld hl,037bdh		;37ac   ; los 6 sprites...
	ld de,0c7d8h		;37af   ; ...a 0xC7D8...
	ld bc,00018h		;37b2   ; ...24 bytes
	ldir		;37b5   ; copiados
	ld a,001h		;37b7   ; 0xFAF6 = 1
	ld (0faf6h),a		;37b9   ; guardado
	ret			;37bc   ; y vuelve

; ----------------------------------------------------------------------
; DATOS datos_coche: los sprites del semaforo (0x37BD), sus colores (0x37D5,
;   0x37ED, 0x3805), sus dibujos (0x3845) y las tablas del coche del jugador
;   (0x3F01, 0x3F21, 0x3F41) con sus listas
;   0x37bd..0x3f61  (1956 bytes)
DATA_datos_coche:
	defb 048h,040h,0c0h,000h,058h,040h,0c4h,000h,048h,040h,0c8h,000h,058h,040h,0cch,000h	; 37bd  H@..X@..H@..X@..
	defb 048h,040h,0d0h,000h,058h,040h,0d4h,000h,00eh,00eh,00eh,00eh,007h,007h,007h,007h	; 37cd  H@..X@..........
	defb 007h,007h,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 37dd  ................
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh	; 37ed  ................
	defb 00dh,00dh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 37fd  ................
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,005h,005h,005h,005h	; 380d  ................
	defb 005h,005h,00eh,00eh,00eh,00eh,00eh,00eh,000h,000h,000h,000h,003h,007h,007h,006h	; 381d  ................
	defb 007h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,060h,060h	; 382d  ..............``
	defb 0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,006h	; 383d  ................
	defb 007h,003h,000h,000h,003h,007h,007h,006h,000h,000h,000h,000h,0c0h,0e0h,060h,060h	; 384d  ..............``
	defb 0e0h,0c0h,000h,000h,0c0h,0e0h,060h,060h,007h,003h,000h,000h,003h,007h,007h,006h	; 385d  ......``........
	defb 007h,003h,000h,000h,000h,000h,000h,000h,0e0h,0c0h,000h,000h,0c0h,0e0h,060h,060h	; 386d  ..............``
	defb 0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,01ch,01bh,01fh,01fh,01fh	; 387d  ................
	defb 01fh,01fh,01fh,01ch,01bh,01fh,01fh,01fh,000h,000h,0f8h,038h,0d8h,0f8h,0f8h,0f8h	; 388d  ...........8....
	defb 0f8h,0f8h,0f8h,038h,0d8h,0f8h,0f8h,0f8h,01fh,01fh,01fh,01ch,01bh,01fh,01fh,01fh	; 389d  ...8............
	defb 01fh,01fh,01fh,01fh,000h,000h,000h,000h,0f8h,0f8h,0f8h,038h,0d8h,0f8h,0f8h,0f8h	; 38ad  ...........8....
	defb 0f8h,0f8h,0f8h,0f8h,000h,000h,000h,000h,03fh,03fh,03fh,03fh,03ch,038h,038h,039h	; 38bd  ........????<889
	defb 038h,03ch,03fh,03fh,03ch,038h,038h,039h,0fch,0fch,0fch,0fch,03ch,01ch,09ch,09ch	; 38cd  8<??<889....<...
	defb 01ch,03ch,0fch,0fch,03ch,01ch,09ch,09ch,038h,03ch,03fh,03fh,03ch,038h,038h,039h	; 38dd  .<..<...8<??<889
	defb 038h,03ch,03fh,03fh,03fh,000h,000h,000h,01ch,03ch,0fch,0fch,03ch,01ch,09ch,09ch	; 38ed  8<???....<..<...
	defb 01ch,03ch,0fch,0fch,0fch,000h,000h,000h,087h,039h,091h,039h,09bh,039h,0a5h,039h	; 38fd  .<.......9.9.9.9
	defb 0afh,039h,0b9h,039h,0c2h,039h,0cbh,039h,0d4h,039h,0dch,039h,0e4h,039h,0ebh,039h	; 390d  .9.9.9.9.9.9.9.9
	defb 0eeh,039h,0f8h,039h,001h,03ah,001h,03ah,001h,03ah,087h,039h,091h,039h,09bh,039h	; 391d  .9.9.:.:.:.9.9.9
	defb 0a5h,039h,0afh,039h,0b9h,039h,0c2h,039h,0cbh,039h,0d4h,039h,001h,03ah,008h,03ah	; 392d  .9.9.9.9.9.9.:.:
	defb 00fh,03ah,0eeh,039h,013h,03ah,01dh,03ah,01dh,03ah,087h,039h,091h,039h,09bh,039h	; 393d  .:.9.:.:.:.9.9.9
	defb 0a5h,039h,0afh,039h,0b9h,039h,0c2h,039h,0cbh,039h,01dh,03ah,024h,03ah,02bh,03ah	; 394d  .9.9.9.9.9.:$:+:
	defb 031h,03ah,035h,03ah,03fh,03ah,048h,03ah,048h,03ah,087h,039h,091h,039h,09bh,039h	; 395d  1:5:?:H:H:.9.9.9
	defb 0a5h,039h,0afh,039h,0b9h,039h,0c2h,039h,0cbh,039h,0d4h,039h,048h,03ah,04fh,03ah	; 396d  .9.9.9.9.9.9H:O:
	defb 056h,03ah,05ah,03ah,064h,03ah,06eh,03ah,06eh,03ah,0f9h,000h,002h,004h,005h,006h	; 397d  V:Z:d:n:n:......
	defb 007h,008h,001h,003h,0f9h,009h,00bh,00dh,00eh,00fh,010h,011h,00ah,00ch,0f9h,012h	; 398d  ................
	defb 014h,016h,017h,018h,019h,01ah,013h,015h,0f9h,01bh,01dh,01fh,020h,021h,022h,023h	; 399d  ............ !"#
	defb 01ch,01eh,0f9h,024h,026h,028h,029h,02ah,02bh,02ch,025h,027h,0f8h,02dh,02eh,02fh	; 39ad  ...$&()*+,%'.-./
	defb 030h,031h,032h,033h,034h,0f8h,035h,036h,037h,038h,039h,03ah,03bh,03ch,0f8h,03dh	; 39bd  01234.56789:.<.=
	defb 03eh,03fh,040h,041h,042h,043h,044h,0f7h,045h,047h,049h,04ah,04bh,046h,048h,0f7h	; 39cd  >?@ABCD.EGIJKFH.
	defb 04ch,04dh,04eh,04fh,050h,04ch,04dh,0f6h,051h,0ffh,052h,053h,051h,0ffh,0f2h,054h	; 39dd  LMNOPLM.Q.RSQ..T
	defb 055h,0f9h,056h,058h,05ah,05bh,05ch,05dh,05eh,057h,059h,0f8h,05fh,061h,063h,064h	; 39ed  U.VXZ[\]^WY._acd
	defb 065h,066h,060h,062h,0f6h,04ch,04dh,04eh,04fh,04ch,04dh,0f6h,050h,0ffh,051h,052h	; 39fd  ef`b.LMNOLM.P.QR
	defb 050h,0ffh,0f3h,053h,054h,055h,0f9h,05fh,061h,063h,064h,065h,066h,067h,060h,062h	; 3a0d  P..STU._acdefg`b
	defb 0f6h,045h,047h,049h,04ah,046h,048h,0f6h,04bh,04ch,04dh,04eh,04bh,04ch,0f5h,04fh	; 3a1d  .EGIJFH.KLMNKL.O
	defb 0ffh,050h,04fh,0ffh,0f3h,051h,052h,053h,0f9h,054h,056h,058h,059h,05ah,05bh,05ch	; 3a2d  .PO..QRS.TVXYZ[\
	defb 055h,057h,0f8h,05dh,05fh,061h,062h,063h,064h,05eh,060h,0f6h,04ch,04eh,050h,051h	; 3a3d  UW.]_abcd^`.LNPQ
	defb 04dh,04fh,0f6h,052h,0ffh,053h,054h,052h,0ffh,0f3h,055h,057h,056h,0f9h,058h,05ah	; 3a4d  MO.R.STR..UWV.XZ
	defb 05ch,05dh,05eh,05fh,060h,059h,05bh,0f9h,061h,063h,065h,066h,067h,068h,069h,062h	; 3a5d  \]^_`Y[.acefghib
	defb 064h,0deh,03ah,0e6h,03ah,0e6h,03ah,0eeh,03ah,0eeh,03ah,0f6h,03ah,0ffh,03ah,008h	; 3a6d  d.:.:.:.:.:.:.:.
	defb 03bh,011h,03bh,017h,03bh,01dh,03bh,022h,03bh,025h,03bh,02dh,03bh,0deh,03ah,0e6h	; 3a7d  .......".%.-..:.
	defb 03ah,0e6h,03ah,0eeh,03ah,0eeh,03ah,0f6h,03ah,0ffh,03ah,008h,03bh,011h,03bh,034h	; 3a8d  :.:.:.:.:.:....4
	defb 03bh,039h,03bh,03eh,03bh,042h,03bh,04ah,03bh,0deh,03ah,0e6h,03ah,0e6h,03ah,0eeh	; 3a9d  .9.>.B.J..:.:.:.
	defb 03ah,0eeh,03ah,0f6h,03ah,052h,03bh,008h,03bh,05bh,03bh,060h,03bh,065h,03bh,069h	; 3aad  :.:.:R...[.`.e.i
	defb 03bh,06dh,03bh,075h,03bh,0deh,03ah,0e6h,03ah,0e6h,03ah,0eeh,03ah,0eeh,03ah,0f6h	; 3abd  .m.u..:.:.:.:.:.
	defb 03ah,052h,03bh,008h,03bh,07ch,03bh,082h,03bh,087h,03bh,08ch,03bh,090h,03bh,098h	; 3acd  :R...|..........
	defb 03bh,0f7h,000h,002h,004h,005h,006h,007h,008h,0f7h,009h,00bh,00dh,00eh,00fh,010h	; 3add  ................
	defb 011h,0f7h,012h,014h,016h,017h,018h,019h,01ah,0f8h,01bh,01ch,01dh,01eh,01fh,020h	; 3aed  ...............
	defb 021h,022h,0f8h,023h,024h,025h,026h,026h,027h,028h,029h,0f8h,01bh,01ch,01dh,01eh	; 3afd  !".#$%&&'().....
	defb 01fh,020h,021h,022h,0f5h,02ah,02ch,02eh,02eh,02fh,0f5h,030h,032h,034h,034h,035h	; 3b0d  . !".*,../.02445
	defb 0f4h,036h,0ffh,038h,039h,0f2h,03ah,03bh,0f7h,03ch,03eh,040h,041h,042h,043h,044h	; 3b1d  .6.89.:..<>@ABCD
	defb 0f6h,045h,047h,049h,04ah,04bh,04ch,0f4h,030h,032h,034h,034h,0f4h,035h,0ffh,037h	; 3b2d  .EGIJKL.0244.5.7
	defb 038h,0f3h,039h,03ah,03bh,0f7h,03ch,03eh,040h,041h,042h,043h,044h,0f7h,045h,047h	; 3b3d  8.9:..<>@ABCD.EG
	defb 049h,04ah,04bh,04ch,044h,0f8h,023h,024h,025h,026h,027h,028h,027h,028h,0f4h,029h	; 3b4d  IJKLD.#$%&'('(.)
	defb 02bh,02dh,02eh,0f4h,02fh,031h,033h,033h,0f3h,034h,0ffh,036h,0f3h,037h,038h,039h	; 3b5d  +-../133.4.6.789
	defb 0f7h,03ah,03ch,03eh,03fh,040h,041h,042h,0f6h,043h,045h,047h,048h,049h,04ah,0f5h	; 3b6d  .:<>?@AB.CEGHIJ.
	defb 029h,02bh,02dh,02dh,02eh,0f4h,02fh,031h,033h,033h,0f4h,034h,0ffh,036h,037h,0f3h	; 3b7d  )+--../133.4.67.
	defb 038h,039h,03ah,0f7h,03bh,03dh,03fh,040h,041h,042h,043h,0f7h,044h,046h,048h,049h	; 3b8d  89:..=?@ABC.DFHI
	defb 04ah,04bh,04ch,0c0h,03bh,0cfh,03bh,0deh,03bh,0edh,03bh,0fch,03bh,00bh,03ch,01ch	; 3b9d  JKL...........<.
	defb 03ch,02dh,03ch,03eh,03ch,049h,03ch,054h,03ch,05dh,03ch,062h,03ch,071h,03ch,07eh	; 3bad  <-<><I<T<]<b<q<~
	defb 03ch,07eh,03ch,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f6h,0f8h,0efh,0f8h	; 3bbd  <~<.............
	defb 0ffh,0f8h,007h,0f7h,0edh,0f7h,006h,0f8h,0edh,0f8h,006h,0f6h,0fah,0f1h,0fah,001h	; 3bcd  ................
	defb 0fah,007h,0f7h,003h,0f7h,0eah,0f8h,003h,0f8h,0eah,0f6h,0f6h,0f1h,0f6h,001h,0f6h	; 3bdd  ................
	defb 007h,0f9h,0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f6h,0f8h,0f1h,0f8h,001h,0f8h,007h	; 3bed  ................
	defb 0f9h,007h,0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f6h,0f8h,0f1h,0f8h,001h,0f8h,008h,0fah	; 3bfd  ................
	defb 005h,0f2h,005h,0f8h,0e6h,0f7h,0e9h,0f9h,0f6h,0f8h,0f6h,0e9h,0f8h,0e9h,0feh,008h	; 3c0d  ................
	defb 0f9h,0ech,0eah,0f0h,0f9h,004h,0f9h,004h,0f9h,0ech,0eah,000h,0fah,0f8h,0f9h,0f8h	; 3c1d  ................
	defb 008h,0fah,0ebh,0f2h,0ebh,0f8h,00ah,0f7h,007h,0f9h,0fah,0f8h,0fah,0e9h,0f8h,0e9h	; 3c2d  ................
	defb 0f2h,005h,0f9h,0f0h,0f9h,000h,0f9h,0f0h,0f9h,000h,0f7h,0f8h,005h,0f8h,0f0h,0f8h	; 3c3d  ................
	defb 000h,0f8h,0f0h,0f8h,000h,0f8h,0f8h,004h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 3c4d  ................
	defb 002h,0f8h,0f8h,0f8h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h,004h,0f3h,0f8h	; 3c5d  ................
	defb 0f6h,0f8h,003h,0f8h,006h,0f6h,0ech,0f6h,004h,0f7h,0ech,0f7h,004h,0f4h,0f8h,0f6h	; 3c6d  ................
	defb 0f8h,09eh,03ch,0adh,03ch,0bch,03ch,0cbh,03ch,0dah,03ch,0e9h,03ch,0fah,03ch,00bh	; 3c7d  ..<.<.<.<.<.<.<.
	defb 03dh,01ch,03dh,027h,03dh,030h,03dh,039h,03dh,040h,03dh,04fh,03dh,05eh,03dh,05eh	; 3c8d  =.='=0=9=@=O=^=^
	defb 03dh,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f4h,0f8h,0f1h,0f8h,001h,0f8h	; 3c9d  =...............
	defb 007h,0f7h,0edh,0f7h,008h,0f8h,0edh,0f8h,008h,0f4h,0f8h,0efh,0f8h,0fch,0f8h,007h	; 3cad  ................
	defb 0f7h,003h,0f7h,0e8h,0f8h,003h,0f8h,0e8h,0f4h,0f8h,0efh,0f8h,0fch,0f8h,007h,0f9h	; 3cbd  ................
	defb 0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f4h,0f8h,0eeh,0f8h,0f9h,0f8h,007h,0f9h,007h	; 3ccd  ................
	defb 0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f4h,0f8h,0eeh,0f8h,0f9h,0f8h,008h,0fah,005h,0f2h	; 3cdd  ................
	defb 005h,0f8h,0e6h,0f7h,0e9h,0f3h,0f8h,0f2h,0f6h,0f8h,0f6h,001h,0f6h,008h,0f9h,0ech	; 3ced  ................
	defb 0eah,0f0h,0f9h,004h,0f9h,004h,0f9h,0ech,0eah,000h,0f7h,0f8h,0fah,0f8h,008h,0fah	; 3cfd  ................
	defb 0ebh,0f2h,0ebh,0f8h,00ah,0f7h,007h,0f3h,0f8h,0f2h,0fah,0f8h,0fah,001h,0fah,005h	; 3d0d  ................
	defb 0f8h,0f0h,0f8h,000h,0f8h,0f0h,0f8h,000h,0f7h,0f8h,004h,0f9h,0f0h,0f9h,000h,0f9h	; 3d1d  ................
	defb 0f0h,0f9h,000h,004h,0f9h,0f8h,0f8h,0f8h,0f9h,0f8h,0f9h,0f8h,003h,0f9h,0f8h,0f9h	; 3d2d  ................
	defb 0f8h,0f9h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h,004h,0f3h,0f8h,0f5h,0f8h	; 3d3d  ................
	defb 003h,0f8h,007h,0f6h,0ech,0f6h,004h,0f7h,0ech,0f7h,004h,0f1h,0f8h,0f4h,0f8h,001h	; 3d4d  ................
	defb 0f8h,07eh,03dh,08dh,03dh,09ch,03dh,0abh,03dh,0bah,03dh,0c9h,03dh,0dah,03dh,0ebh	; 3d5d  .~=.=.=.=.=.=.=.
	defb 03dh,0fch,03dh,005h,03eh,00eh,03eh,039h,03dh,015h,03eh,024h,03eh,031h,03eh,031h	; 3d6d  =.=.>.>9=.>$>1>1
	defb 03eh,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f5h,0f8h,0f1h,0f8h,001h,0f8h	; 3d7d  >...............
	defb 007h,0f7h,0edh,0f7h,008h,0f8h,0edh,0f8h,008h,0f4h,0fah,0f1h,0fah,001h,0fah,007h	; 3d8d  ................
	defb 0f7h,003h,0f7h,0e8h,0f8h,003h,0f8h,0e8h,0f4h,0f6h,0f1h,0f6h,001h,0f6h,007h,0f8h	; 3d9d  ................
	defb 0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f6h,0f8h,0e9h,0f8h,0f8h,0f8h,007h,0f8h,007h	; 3dad  ................
	defb 0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f6h,0f8h,0e9h,0f8h,0f8h,0f8h,008h,0f2h,005h,0fah	; 3dbd  ................
	defb 005h,0f8h,0e6h,0f9h,0e9h,0eah,0f5h,0eah,0f5h,0f9h,0f6h,0f9h,0f6h,008h,0f2h,0f8h	; 3dcd  ................
	defb 002h,0f8h,0f2h,0f8h,002h,0f8h,0f8h,0e8h,0f9h,0e8h,0f8h,008h,0f9h,008h,008h,0f2h	; 3ddd  ................
	defb 0ebh,0fah,0ebh,0f8h,00ah,0f9h,007h,0eah,0fbh,0eah,0fbh,0f9h,0fah,0f9h,0fah,004h	; 3ded  ................
	defb 0f7h,0f0h,0f7h,000h,0f8h,0f0h,0f8h,000h,004h,0f9h,0f0h,0f9h,000h,0f9h,0f0h,0f9h	; 3dfd  ................
	defb 000h,003h,0f9h,0f8h,000h,000h,0f9h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h	; 3e0d  ................
	defb 004h,0f3h,0f8h,0f6h,0f8h,003h,0f8h,006h,0f6h,0ech,0f6h,004h,0f9h,0ech,0f9h,004h	; 3e1d  ................
	defb 0f4h,0f8h,0f6h,0f8h,051h,03eh,060h,03eh,06fh,03eh,07eh,03eh,08dh,03eh,09ch,03eh	; 3e2d  ....Q>`>o>~>.>.>
	defb 0adh,03eh,0beh,03eh,0cfh,03eh,027h,03dh,0dah,03eh,039h,03dh,0e3h,03eh,0f2h,03eh	; 3e3d  .>.>.>'=.>9=.>.>
	defb 001h,03fh,001h,03fh,007h,0f7h,0ech,0f7h,004h,0f8h,0ech,0f8h,004h,0f3h,0f8h,0f1h	; 3e4d  .?.?............
	defb 0f8h,001h,0f8h,007h,0f7h,0edh,0f9h,00ah,0f8h,0edh,0f9h,00ah,0f3h,0fbh,0f1h,0fbh	; 3e5d  ................
	defb 001h,0fbh,007h,0f7h,003h,0f9h,0e6h,0f8h,003h,0f9h,0e6h,0f3h,0f5h,0f1h,0f5h,001h	; 3e6d  ................
	defb 0f5h,007h,0f8h,0e9h,0f7h,008h,0f9h,0e9h,0f8h,008h,0f4h,0f8h,0f1h,0f8h,001h,0f8h	; 3e7d  ................
	defb 007h,0f8h,007h,0f7h,0e8h,0f9h,007h,0f8h,0e8h,0f4h,0f8h,0f1h,0f8h,001h,0f8h,008h	; 3e8d  ................
	defb 0f1h,0f6h,001h,0f6h,0f7h,0e6h,0f8h,0e6h,0f2h,005h,0fah,005h,0f2h,0f6h,0f9h,0f6h	; 3e9d  ................
	defb 008h,0f1h,0f8h,001h,0f8h,0f1h,0f8h,001h,0f8h,0f8h,0ech,0f9h,0ech,0f8h,004h,0f9h	; 3ead  ................
	defb 004h,008h,0f1h,0fah,001h,0fah,0f7h,00ah,0f8h,00ah,0f2h,0ebh,0fah,0ebh,0f2h,0fah	; 3ebd  ................
	defb 0f9h,0fah,005h,0f8h,0f0h,0f8h,000h,0f8h,0f0h,0f8h,000h,0f7h,0f8h,004h,0f8h,0f8h	; 3ecd  ................
	defb 000h,000h,0f8h,0f8h,0f8h,0f8h,007h,0f7h,0ech,0f7h,004h,0f9h,0ech,0f9h,004h,0f4h	; 3edd  ................
	defb 0f8h,0f1h,0f8h,001h,0f8h,007h,0f6h,0ech,0f6h,004h,0f9h,0ech,0f9h,004h,0f4h,0f8h	; 3eed  ................
	defb 0f1h,0f8h,001h,0f8h,005h,039h,005h,039h,005h,039h,005h,039h,027h,039h,027h,039h	; 3efd  .....9.9.9.9'9'9
	defb 027h,039h,027h,039h,047h,039h,047h,039h,047h,039h,047h,039h,067h,039h,067h,039h	; 3f0d  '9'9G9G9G9G9g9g9
	defb 067h,039h,067h,039h,06eh,03ah,06eh,03ah,06eh,03ah,06eh,03ah,08ah,03ah,08ah,03ah	; 3f1d  g9g9n:n:n:n:.:.:
	defb 08ah,03ah,08ah,03ah,0a6h,03ah,0a6h,03ah,0a6h,03ah,0a6h,03ah,0c2h,03ah,0c2h,03ah	; 3f2d  .:.:.:.:.:.:.:.:
	defb 0c2h,03ah,0c2h,03ah,0a0h,03bh,0a0h,03bh,0a0h,03bh,0a0h,03bh,07eh,03ch,07eh,03ch	; 3f3d  .:.:........~<~<
	defb 07eh,03ch,07eh,03ch,05eh,03dh,05eh,03dh,05eh,03dh,05eh,03dh,031h,03eh,031h,03eh	; 3f4d  ~<~<^=^=^=^=1>1>
	defb 031h,03eh,031h,03eh	; 3f5d

; ======================================================================
; CODIGO 0x3f61..0x3f81  (32 bytes)
; ======================================================================


prepara_aguja:		; el sprite de la aguja de las revoluciones (0xC11B; 4 bytes de 0x3F81 a 0xC700), sus colores (16 x 7 en la VRAM 0x1F400) y 0xC375 = 0
	ld hl,03f81h		;3f61   ; 4 bytes
	ld de,0c700h		;3f64
	ld bc,00004h		;3f67
	ldir		;3f6a
	ld a,003h		;3f6c   ; bit 16 a 1
	ld (0faf6h),a		;3f6e
	ld hl,0f400h		;3f71   ; sus colores...
	ld bc,00010h		;3f74
	ld a,007h		;3f77   ; ...7
	call 08d1bh		;3f79   ; -> carg2 rellena_vram
	xor a			;3f7c   ; 0xC375 = 0
	ld (0c375h),a		;3f7d
	ret			;3f80

; ----------------------------------------------------------------------
; DATOS sprite_aguja: Y, X, patron y color de la aguja
;   0x3f81..0x3f85  (4 bytes)
DATA_sprite_aguja:
	defb 0adh,068h,000h,000h	; 3f81

; ======================================================================
; CODIGO 0x3f85..0x3fac  (39 bytes)
; ======================================================================


aguja:		; si las revoluciones (0xC11B) han cambiado (0xC375), la posicion de la aguja
	ld a,(0c11bh)		;3f85   ; 0xC11B
	ld hl,0c375h		;3f88   ; la de antes
	cp (hl)			;3f8b   ; la misma: nada
	ret z			;3f8c   ; si
	ld (hl),a			;3f8d   ; se guarda
	call aguja_punto		;3f8e   ; el punto
	call aguja_sprite		;3f91   ; el sprite
	ret			;3f94   ; y vuelve
aguja_punto:		; 0xD000 = 0x3FAC[min(0xC11B / 2, 0x22)]
	ld a,(0c11bh)		;3f95   ; las revoluciones
	rra			;3f98   ; / 2
	and 07fh		;3f99   ; de 0 a 127
	cp 022h		;3f9b   ; hasta 0x22
	jr c,aguja_tabla		;3f9d   ; menos: vale
	ld a,022h		;3f9f   ; 0x22
aguja_tabla:		; el punto
	ld hl,03fach		;3fa1   ; la tabla
	call 0806bh		;3fa4   ; -> carg2 suma_hl
	ld a,(hl)			;3fa7   ; el punto
	ld (0d000h),a		;3fa8   ; 0xD000
	ret			;3fab   ; y vuelve

; ----------------------------------------------------------------------
; DATOS puntos_aguja: 35 bytes: el punto de la aguja por cada valor de 0xC11B
;   / 2
;   0x3fac..0x3fcf  (35 bytes)
DATA_puntos_aguja:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 3fac  ................
	defb 010h,011h,012h,012h,013h,013h,014h,014h,015h,015h,016h,016h,017h,017h,018h,018h	; 3fbc  ................
	defb 019h,019h,01ah	; 3fcc

; ======================================================================
; CODIGO 0x3fcf..0x3fec  (29 bytes)
; ======================================================================


aguja_sprite:		; del punto (0x3FEC, 3 bytes): Y y X a 0xC700 y el patron (n x 4 + 0x20) a 0xC702
	ld a,(0d000h)		;3fcf   ; el punto
	ld b,a			;3fd2   ; x 3
	add a,a			;3fd3
	add a,b			;3fd4
	ld hl,03fech		;3fd5   ; la tabla
	call 0806bh		;3fd8   ; -> carg2 suma_hl
	ld a,(hl)			;3fdb   ; n
	inc hl			;3fdc
	ld e,(hl)			;3fdd   ; Y y X
	inc hl			;3fde
	ld d,(hl)			;3fdf
	ex de,hl			;3fe0
	ld (0c700h),hl		;3fe1   ; a 0xC700
	add a,a			;3fe4   ; el patron
	add a,a			;3fe5
	add a,020h		;3fe6   ; n x 4 + 0x20
	ld (0c702h),a		;3fe8   ; a 0xC702
	ret			;3feb

; ----------------------------------------------------------------------
; DATOS tabla_aguja: por punto: n, Y, X
;   0x3fec..0x4000  (20 bytes)
DATA_tabla_aguja:
	defb 00dh,0adh,068h,000h,0adh,068h,00eh,0ach,068h,001h,0abh,06ah,00fh,0abh,06bh,002h	; 3fec  ..h..h..h..j..k.
	defb 0aah,06dh,010h,0a9h	; 3ffc
