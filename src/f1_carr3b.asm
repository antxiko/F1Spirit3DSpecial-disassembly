; ==========================================================================
; F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB - carr3b (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_5930:	equ 0x05930

; ----------------------------------------------------------------------
; DATOS tabla_4000: 61 bytes al principio de la segunda pieza de la carrera,
;   en ternas
;   0x4000..0x403d  (61 bytes)
DATA_tabla_4000:
	defb 06dh,003h,0a9h,06eh,011h,0a8h,070h,004h,0a8h,074h,012h,0a8h,076h,005h,0a7h,078h	; 4000  m..n..p..t..v..x
	defb 013h,0a7h,07bh,006h,0a7h,07dh,014h,0a7h,07dh,007h,0a7h,07eh,015h,0a8h,07fh,008h	; 4010  ..{..}..}..~....
	defb 0a8h,080h,016h,0a8h,081h,009h,0a9h,081h,017h,0a9h,082h,00ah,0a9h,081h,018h,0abh	; 4020  ................
	defb 082h,00bh,0abh,082h,019h,0ach,083h,00ch,0adh,083h,01ah,0adh,083h	; 4030  .............

; ======================================================================
; CODIGO 0x403d..0x415c  (287 bytes)
; ======================================================================


diferencia:		; en el GRAND PRIX con RACE: la diferencia con el de delante del marcador (DIFFERENCE): el puesto en binario, los segundos de la tabla del circuito y las centesimas al azar; y se pinta
	call es_gp_race		;403d   ; GRAND PRIX con RACE?
	ret nc			;4040
	call puesto_bin		;4041   ; el puesto en binario
	call dif_calcula		;4044   ; los segundos
	call diferencia_bcd		;4047   ; a BCD
	call dif_pinta		;404a   ; se pinta
	ret			;404d
puesto_bin:		; 0xCA29 = el puesto (0xC103) en binario
	ld a,(0c103h)		;404e   ; el puesto en BCD
	call bcd_a_bin		;4051   ; a binario
	ld (0ca29h),a		;4054
	ret			;4057
es_gp_race:		; acarreo si es el GRAND PRIX (0xC047 = 0) con RACE (0xC04E = 1)
	ld a,(0c047h)		;4058   ; 0xC047 = 0?
	sub 001h		;405b
	ret nc			;405d
	ld a,(0c04eh)		;405e   ; 0xC04E = 1?
	sub 001h		;4061
	ccf			;4063
	ret			;4064
diferencia_bcd:		; 0xCA23-0xCA25 = la diferencia (0xCA20: segundos) en BCD: minutos, segundos y, salvo en primer puesto, centesimas al azar (R)
	xor a			;4065   ; a 0
	ld hl,0ca23h		;4066   ; 0xCA23-0xCA25
	ld (hl),a			;4069
	inc l			;406a
	ld (hl),a			;406b
	inc l			;406c
	ld (hl),a			;406d
	ld de,(0ca20h)		;406e   ; los segundos
	ld a,e			;4072   ; los segundos
	cp 03ch		;4073   ; menos de 60?
	jr c,dif_segundos		;4075
	ld bc,0003ch		;4077   ; / 60
	call divide2		;407a   ; / 60
	push hl			;407d
	ld a,e			;407e   ; los minutos
	ld d,00ah		;407f   ; a BCD
	call a_bcd8		;4081   ; a BCD
	ld (0ca25h),a		;4084   ; los minutos
	pop de			;4087   ; DE = el resto
dif_segundos:		; los segundos en BCD
	ld a,e			;4088   ; los segundos
	ld d,00ah		;4089
	call a_bcd8		;408b   ; a BCD
	ld (0ca24h),a		;408e   ; 0xCA24
	xor a			;4091   ; centesimas 0...
	ld (0ca23h),a		;4092
	ld a,(0ca29h)		;4095   ; ...el primero no tiene
	dec a			;4098   ; el primero?
	ret z			;4099
	ld a,r		;409a   ; R: una cifra de 0 a 9...
	and 00fh		;409c   ; de 0 a 15
	cp 00ah		;409e   ; 10 o mas...
	jr c,dif_cifra2		;40a0
	sub 00ah		;40a2   ; ...- 10
dif_cifra2:		; ...y otra
	ld b,a			;40a4
	ld a,r		;40a5   ; R otra vez
	rrca			;40a7   ; / 16
	rrca			;40a8
	rrca			;40a9
	rrca			;40aa
	and 00fh		;40ab
	cp 00ah		;40ad   ; 10 o mas...
	jr c,dif_centesimas		;40af
	sub 00ah		;40b1   ; ...- 10
dif_centesimas:		; las dos cifras en 0xCA23
	rrca			;40b3   ; la primera cifra arriba
	rrca			;40b4
	rrca			;40b5
	rrca			;40b6
	or b			;40b7   ; con la segunda
	ld (0ca23h),a		;40b8
	ret			;40bb
a_bcd8:		; A = A en BCD (decenas de D en D)
	ld c,000h		;40bc   ; las decenas
bcd8_resta:		; una decena
	ld e,a			;40be   ; se guarda
	sub d			;40bf   ; - 10
	jr c,bcd8_junta		;40c0
	inc c			;40c2   ; una decena
	jr bcd8_resta		;40c3
bcd8_junta:		; decenas arriba, unidades abajo
	ld a,c			;40c5   ; las decenas...
	rla			;40c6
	rla			;40c7
	rla			;40c8
	rla			;40c9
	and 0f0h		;40ca   ; ...arriba
	or e			;40cc   ; con las unidades
	ret			;40cd
dif_calcula:		; 0xCA20 = segundos de detras del de delante: con el puesto 1, 0; con el 2, 0xC52B; del 3 al 6, la tabla del circuito (0x415D) por el puesto x las vueltas hechas; del 7 en adelante, la del 7 x las vueltas x (puesto - 1)
	ld hl,0415dh		;40ce   ; la tabla
	ld a,(0c039h)		;40d1   ; del circuito
	call 08062h		;40d4   ; -> carg2 palabra_tabla
	ld a,(0ca29h)		;40d7   ; el puesto
	dec a			;40da
	jr z,dif_primero		;40db   ; el primero
	dec a			;40dd
	jr z,dif_segundo		;40de   ; el segundo
	cp 006h		;40e0   ; 7 o mas?
	jr nc,dif_lejos		;40e2
	ld e,a			;40e4
	ld d,000h		;40e5
	add hl,de			;40e7   ; la del puesto
	ld a,(0c101h)		;40e8   ; las vueltas hechas: las del circuito...
	ld c,a			;40eb
	ld a,(0ca28h)		;40ec
	sub c			;40ef   ; ...menos las que quedan
	ld b,a			;40f0
	ld a,(hl)			;40f1   ; x las vueltas
	call multiplica8		;40f2
	ld hl,0ca20h		;40f5   ; 0xCA20
	ld (hl),a			;40f8
	inc hl			;40f9
	ld (hl),d			;40fa
	ret			;40fb
dif_lejos:		; del 7 en adelante: la del 7 x vueltas x (puesto - 1)
	ld de,00007h		;40fc   ; la del 7
	add hl,de			;40ff   ; + 7
	ld a,(0c101h)		;4100   ; las vueltas que quedan
	ld c,a			;4103
	ld a,(0ca28h)		;4104   ; las del circuito
	sub c			;4107   ; hechas
	ld b,a			;4108
	ld a,(hl)			;4109
	call multiplica8		;410a   ; x vueltas
	ld c,a			;410d
	ld a,(0ca29h)		;410e   ; x (puesto - 1)
	dec a			;4111
	ld b,a			;4112
	ld a,c			;4113
	call multiplica8		;4114
	ld hl,0ca20h		;4117   ; los segundos
	ld (hl),a			;411a
	inc hl			;411b
	ld (hl),d			;411c   ; la parte alta
	ret			;411d
dif_segundo:		; el segundo: 0xC52B
	ld hl,0ca20h		;411e
	ld a,(0c52bh)		;4121   ; 0xC52B segundos
	ld (hl),a			;4124
	inc hl			;4125
	ld (hl),000h		;4126   ; parte alta 0
	ret			;4128
dif_primero:		; el primero: 0
	xor a			;4129   ; 0 segundos
	ld hl,0ca20h		;412a
	ld (hl),a			;412d
	inc hl			;412e
	ld (hl),a			;412f
	ret			;4130
multiplica8:		; D:A = A x B
	ld d,000h		;4131
	ld c,a			;4133
	inc b			;4134
	dec b			;4135
	ret z			;4136   ; B = 0: A tal cual
mult8_suma:		; una vez mas
	add a,c			;4137
	jr nc,mult8_sig		;4138
	inc d			;413a
mult8_sig:		; sigue
	dec b			;413b
	jr nz,mult8_suma		;413c
	ret			;413e
dif_pinta:		; si los minutos son menos de 10: centesimas, segundos y minutos en (0xB8, 0xC8), (0xA0, 0xC8) y (0x88, 0xC8)
	ld a,(0ca25h)		;413f   ; los minutos
	cp 00ah		;4142
	ret nc			;4144
	ld hl,0ca23h		;4145   ; las centesimas
	ld de,0b8c8h		;4148   ; en (0xB8, 0xC8)
	call 01ff4h		;414b   ; -> carr3a dos_cifras
	inc hl			;414e   ; los segundos
	ld de,0a0c8h		;414f   ; en (0xA0, 0xC8)
	call 01ff4h		;4152   ; -> carr3a dos_cifras
	inc hl			;4155   ; los minutos
	ld de,088c8h		;4156   ; en (0x88, 0xC8)
	jp 02009h		;4159   ; -> carr3a dos_cifras_b

; ----------------------------------------------------------------------
; DATOS tablas_dif: un byte y 16 palabras por circuito (0x415D) y sus listas
;   de 8 bytes: segundos de diferencia por puesto
;   0x415c..0x41fb  (159 bytes)
DATA_tablas_dif:
	defb 0c9h,07bh,041h,083h,041h,08bh,041h,093h,041h,09bh,041h,0a3h,041h,0abh,041h,0b3h	; 415c  .{A.A.A.A.A.A.A.
	defb 041h,0bbh,041h,0c3h,041h,0d3h,041h,0dbh,041h,0e3h,041h,0ebh,041h,0f3h,041h,001h	; 416c  A.A.A.A.A.A.A.A.
	defb 001h,002h,003h,004h,005h,006h,002h,001h,001h,002h,003h,006h,007h,008h,001h,001h	; 417c  ................
	defb 001h,002h,003h,005h,008h,009h,001h,001h,001h,002h,004h,004h,007h,008h,001h,001h	; 418c  ................
	defb 001h,002h,003h,004h,005h,006h,001h,001h,001h,002h,004h,006h,007h,008h,001h,001h	; 419c  ................
	defb 001h,002h,003h,006h,006h,007h,001h,001h,001h,002h,004h,005h,006h,008h,001h,001h	; 41ac  ................
	defb 001h,002h,003h,004h,005h,006h,001h,001h,001h,002h,004h,005h,006h,007h,001h,001h	; 41bc  ................
	defb 001h,002h,003h,006h,007h,008h,001h,001h,001h,002h,004h,005h,006h,007h,001h,001h	; 41cc  ................
	defb 001h,002h,004h,006h,007h,008h,001h,001h,001h,002h,003h,004h,005h,006h,001h,001h	; 41dc  ................
	defb 001h,002h,004h,005h,006h,007h,002h,001h,001h,002h,003h,004h,005h,006h,001h	; 41ec  ...............

; ======================================================================
; CODIGO 0x41fb..0x4336  (315 bytes)
; ======================================================================


divide2:		; DE = DE / BC; HL = el resto
	ld hl,00000h		;41fb
	exx			;41fe
	ld b,010h		;41ff   ; 16 bits
div2_bit:		; un bit
	exx			;4201   ; los normales
	sla e		;4202   ; DE x 2...
	rl d		;4204
	adc hl,hl		;4206   ; ...al resto
	sbc hl,bc		;4208   ; cabe?
	jr c,div2_no		;420a   ; no cabe
	inc e			;420c   ; cabe: 1
	jr div2_sig		;420d
div2_no:		; no
	add hl,bc			;420f
div2_sig:		; el siguiente
	exx			;4210
	djnz div2_bit		;4211
	exx			;4213
	ret			;4214
bcd_a_bin:		; A = el BCD A en binario
	ld b,a			;4215
	and 00fh		;4216   ; unidades
	ld c,a			;4218
	ld a,b			;4219   ; decenas...
	rrca			;421a   ; / 16
	rrca			;421b
	rrca			;421c
	rrca			;421d
	and 00fh		;421e
	add a,a			;4220   ; ...x 10
	ld b,a			;4221
	add a,a			;4222
	add a,a			;4223
	add a,b			;4224   ; +
	add a,c			;4225
	ret			;4226
cable:		; en BATTLE, antes de correr: el saludo con el otro MSX por el cable del puerto del mando ("WAITING", "CANCEL>STOP"): quien llega primero (0xC049 = 1) espera al otro y le manda circuito y 0xC0A3; el otro los recibe. STOP cancela
	ld a,(0c047h)		;4227   ; BATTLE?
	cp 003h		;422a   ; tiras de 32
	ret nz			;422c
	ld hl,04352h		;422d   ; borra...
	call 0847ah		;4230   ; -> carg2 borra_texto
	ld hl,04336h		;4233   ; ...y escribe WAITING
	call 08476h		;4236   ; -> carg2 escribe
	xor a			;4239   ; 0xC099 = 0
	ld (0c099h),a		;423a
	ld a,00fh		;423d   ; PSG R#15 = 0xFF
	ld e,0ffh		;423f
	call 08028h		;4241   ; -> carg2 escribe_psg
	call cable_mira		;4244   ; hay alguien al otro lado?
	and a			;4247   ; no: espera a que llegue
	jr z,llega_segundo		;4248
	ld (0c049h),a		;424a   ; 0xC049 = 1
espera_otro:		; STOP cancela; espera el bit 1 del puerto (R#14)
	ld a,007h		;424d   ; fila 7
	call 08039h		;424f   ; -> carg2 lee_teclado
	bit 4,a		;4252   ; STOP: cancela
	jp z,cable_cancela		;4254   ; STOP: cancela
	di			;4257   ; sin interrupciones
	ld a,00eh		;4258   ; R#14
	out (0a0h),a		;425a   ; R#14
	in a,(0a2h)		;425c
	ei			;425e
	and 002h		;425f   ; bit 1
	jr nz,espera_otro		;4261   ; espera el 0
	ld a,00fh		;4263   ; R#15 = 0xDF
	di			;4265
	out (0a0h),a		;4266   ; R#15...
	ld a,0dfh		;4268   ; ...= 0xDF
	out (0a1h),a		;426a
	ei			;426c
espera_otro2:		; espera el bit 1 a 1 y manda circuito y 0xC0A3; recibe 0xC09D
	ld a,00eh		;426d   ; R#14
	di			;426f
	out (0a0h),a		;4270
	in a,(0a2h)		;4272
	ei			;4274
	and 002h		;4275   ; bit 1
	jr z,espera_otro2		;4277
	ld a,(0c039h)		;4279   ; el circuito...
	ld c,a			;427c
	call manda8		;427d   ; ...se manda
	ld a,(0c0a3h)		;4280   ; 0xC0A3
	ld c,a			;4283
	call manda8		;4284
	call recibe8		;4287   ; recibe
	inc a			;428a   ; + 1: 0xC09D
	ld (0c09dh),a		;428b
	jr cable_fin		;428e
llega_segundo:		; 0xC049 = 0: el otro ya estaba
	ld (0c049h),a		;4290
espera_bit0:		; STOP cancela; espera el bit 0 de R#14; recibe el circuito y 0xC09D, manda 0xC0A3
	ld a,007h		;4293   ; fila 7
	call 08039h		;4295   ; -> carg2 lee_teclado
	bit 4,a		;4298   ; STOP?
	jp z,cable_cancela		;429a
	di			;429d
	ld a,00eh		;429e
	out (0a0h),a		;42a0   ; R#14
	in a,(0a2h)		;42a2
	ei			;42a4
	rra			;42a5   ; bit 0
	jr nc,espera_bit0		;42a6   ; espera el 1
	ld a,00fh		;42a8   ; R#15 = 0xFF
	di			;42aa
	out (0a0h),a		;42ab   ; R#15...
	ld a,0ffh		;42ad   ; ...= 0xFF
	out (0a1h),a		;42af
	ei			;42b1
	call recibe8		;42b2   ; recibe...
	ld (0c039h),a		;42b5   ; ...el circuito
	call recibe8		;42b8   ; recibe
	inc a			;42bb   ; + 1: 0xC09D
	ld (0c09dh),a		;42bc   ; 0xC09D
	ld a,(0c0a3h)		;42bf   ; 0xC0A3...
	ld c,a			;42c2   ; manda
	call manda8		;42c3   ; ...se manda
cable_fin:		; la pantalla visible
	ld a,(0f3e0h)		;42c6   ; R#1...
	set 6,a		;42c9   ; ...con la pantalla visible
	ld b,a			;42cb
	ld c,001h		;42cc
	call 08d95h		;42ce   ; -> carg2 escribe_reg | escribe_reg
	ret			;42d1
cable_mira:		; A = 0 si el bit 0 de R#14 esta a 0 (y R#15 = 0xF7); si no, R#15 = 0x5B y A = 1
	ld a,00eh		;42d2   ; R#14
	di			;42d4
	call 08032h		;42d5   ; -> carg2 lee_psg | lee_psg
	ei			;42d8
	bit 0,a		;42d9   ; bit 0?
	jr nz,cable_hay		;42db
	ld a,00fh		;42dd   ; R#15 = 0xF7
	di			;42df
	out (0a0h),a		;42e0
	ld a,0f7h		;42e2
	out (0a1h),a		;42e4
	ei			;42e6
	xor a			;42e7   ; A = 0
	ret			;42e8
cable_hay:		; R#15 = 0x5B, A = 1
	ld e,05bh		;42e9   ; 0x5B
	ld a,00fh		;42eb   ; a R#15
	call 08028h		;42ed   ; -> carg2 escribe_psg
	ld a,001h		;42f0   ; A = 1
	ret			;42f2
cable_cancela:		; STOP: R#15 = 0xFF, "PLEASE SET DISK A AND PUSH SPACE KEY", espera el espacio y el disco A, y vuelve al cargador (0xC001 = 0xC00F = 0)
	ld a,00fh		;42f3   ; R#15 = 0xFF
	di			;42f5
	out (0a0h),a		;42f6
	ld a,0ffh		;42f8
	out (0a1h),a		;42fa
	ei			;42fc
	ld hl,04336h		;42fd   ; borra WAITING
	call 0847ah		;4300   ; -> carg2 borra_texto
	ld hl,0435ch		;4303   ; escribe el mensaje del disco
	call 08476h		;4306   ; -> carg2 escribe
	ld a,031h		;4309   ; la cifra esperada: 1
	ld (0c08fh),a		;430b
cancela_espera:		; espera el espacio y que sea el disco A
	ld a,008h		;430e   ; fila 8
	call 08039h		;4310   ; -> carg2 lee_teclado
	rra			;4313   ; espacio?
	jr c,cancela_espera		;4314
	call 08f8bh		;4316   ; -> carg2 que_disco | que_disco
	ld a,(0c08eh)		;4319   ; 0xC08E: otro disco
	and a			;431c
	jr nz,cancela_espera		;431d
	ld hl,0435ch		;431f   ; borra el mensaje
	call 0847ah		;4322   ; -> carg2 borra_texto
	ld hl,04352h		;4325   ; escribe LOADING
	call 08476h		;4328   ; -> carg2 escribe
	call 08643h		;432b   ; -> carg2 modo_normal | modo_normal
	xor a			;432e   ; paso 0 del cargador
	ld (0c001h),a		;432f
	ld (0c00fh),a		;4332   ; el paso del programa
	ret			;4335

; ----------------------------------------------------------------------
; DATOS textos_cable: "WAITING" y "CANCEL>STOP" (0x4336), "LOADING" (0x4352) y
;   "PLEASE SET DISK A AND PUSH SPACE KEY" (0x435C), con su posicion
;   0x4336..0x4385  (79 bytes)
DATA_textos_cable:
	defb 040h,050h,057h,041h,049h,054h,049h,04eh,047h,0feh,040h,060h,043h,041h,04eh,043h	; 4336  @PWAITING.@`CANC
	defb 045h,04ch,03eh,053h,054h,04fh,050h,000h,04bh,045h,059h,0ffh,064h,060h,04ch,04fh	; 4346  EL>STOP.KEY.d`LO
	defb 041h,044h,049h,04eh,047h,0ffh,020h,040h,050h,04ch,045h,041h,053h,045h,000h,053h	; 4356  ADING. @PLEASE.S
	defb 045h,054h,000h,044h,049h,053h,04bh,000h,041h,0feh,030h,050h,041h,04eh,044h,000h	; 4366  ET.DISK.A.0PAND.
	defb 050h,055h,053h,048h,000h,053h,050h,041h,043h,045h,000h,04bh,045h,059h,0ffh	; 4376  PUSH.SPACE.KEY.

; ======================================================================
; CODIGO 0x4385..0x44fb  (374 bytes)
; ======================================================================


cable_cuadro:		; en BATTLE, cada cuadro: se guarda la pila (0xC09F) y se cruzan los datos con el otro MSX (quien llego primero manda primero, salvo con la cuenta de 0xC0A4)
	ld a,(0c047h)		;4385   ; BATTLE?
	cp 003h		;4388
	ret nz			;438a
	ld (0c09fh),sp		;438b   ; la pila, para abandonar si el otro no contesta
	xor a			;438f   ; 0xC0A1 = 0
	ld (0c0a1h),a		;4390
	inc a			;4393   ; 0xC0A2 = 1: la cuenta de en_cuadro en marcha
	ld (0c0a2h),a		;4394
	ld hl,0c099h		;4397   ; 0xC099 + 1
	inc (hl)			;439a
	ld a,00fh		;439b   ; R#15 = 0xFF
	ld e,0ffh		;439d
	call 08028h		;439f   ; -> carg2 escribe_psg
	ld a,(0c049h)		;43a2   ; el primero?
	and a			;43a5
	jr z,cable_recibe1		;43a6
	ld hl,0c0a4h		;43a8   ; 0xC0A4
	ld a,(hl)			;43ab
	and a			;43ac
	jr z,cable_manda1		;43ad
	dec (hl)			;43af   ; - 1
	ret			;43b0
cable_manda1:		; manda y recibe
	call cable_manda		;43b1
	call cable_recibe		;43b4
	xor a			;43b7   ; cuenta parada
	ld (0c0a2h),a		;43b8
	ret			;43bb
cable_recibe1:		; recibe y manda
	call cable_recibe		;43bc   ; recibe
	call cable_manda		;43bf   ; manda
	xor a			;43c2   ; cuenta parada
	ld (0c0a2h),a		;43c3
	ret			;43c6
cable_manda:		; manda la posicion (0xC111-0xC113), 0xC19A, el lado (0xC404) y la postura (0xC405, 4 bits)
	ld a,(0c111h)		;43c7   ; 0xC111
	ld c,a			;43ca
	call manda8		;43cb   ; manda
	ld hl,(0c112h)		;43ce   ; 0xC112
	ld c,l			;43d1
	call manda8		;43d2   ; manda
	ld a,(0c19ah)		;43d5   ; 0xC19A x 16...
	add a,a			;43d8
	add a,a			;43d9
	add a,a			;43da
	add a,a			;43db
	ld c,a			;43dc
	ld a,h			;43dd   ; ...con el nibble bajo de 0xC113
	and 00fh		;43de
	or c			;43e0
	ld c,a			;43e1
	call manda8		;43e2   ; manda
	ld a,(0c404h)		;43e5   ; el lado
	ld c,a			;43e8
	call manda8		;43e9   ; manda
	ld a,(0c405h)		;43ec   ; la postura
	ld c,a			;43ef
	jp manda4		;43f0   ; 4 bits
cable_recibe:		; recibe 4 bytes en 0xC1E1-0xC1E4 y 4 bits en 0xC1E5 (0-4); separa 0xC1E3 en 0xC1E0 (alto) y 0xC1E3 (bajo)
	ld b,004h		;43f3   ; 4 bytes
	ld hl,0c1e1h		;43f5
recibe_sig:		; uno
	call recibe8		;43f8
	ld (hl),a			;43fb   ; a su sitio
	inc hl			;43fc
	djnz recibe_sig		;43fd   ; los 4
	call recibe4		;43ff   ; 4 bits
	rrca			;4402   ; / 16
	rrca			;4403
	rrca			;4404
	rrca			;4405
	and 00fh		;4406
	cp 005h		;4408   ; mas de 4: 0
	jr c,pon_figura		;440a
	xor a			;440c
pon_figura:		; 0xC1E5 y el nibble bajo de 0xC1E3
	ld (hl),a			;440d   ; 0xC1E5
	ld l,0e3h		;440e   ; 0xC1E3...
	ld a,(hl)			;4410
	ld c,a			;4411
	and 00fh		;4412   ; ...el nibble bajo
	ld (hl),a			;4414
	ld l,0e0h		;4415   ; 0xC1E0 = el alto
	ld a,c			;4417
	rrca			;4418
	rrca			;4419
	rrca			;441a
	rrca			;441b
	and 00fh		;441c
	ld (hl),a			;441e   ; 0xC1E0
	ret			;441f
cable_tiempos:		; al acabar: cruza el mejor tiempo (0xC43C-0xC43E) y el total (0xC180-0xC182) con el otro: 6 bytes en 0xC1E0
	ld a,00fh		;4420   ; R#15 = 0xFF
	ld e,0ffh		;4422   ; R#15 = 0xFF
	call 08028h		;4424   ; -> carg2 escribe_psg
	ld a,(0c049h)		;4427   ; el primero?
	and a			;442a   ; el primero?
	jr z,tiempos_recibe		;442b
	call manda_tiempos		;442d   ; manda
	ld b,008h		;4430
	call recibe6		;4432   ; recibe
	ret			;4435
tiempos_recibe:		; recibe y manda
	call recibe6		;4436
	call manda_tiempos		;4439
	ret			;443c
recibe6:		; 6 bytes en 0xC1E0
	ld b,006h		;443d   ; 6
	ld hl,0c1e0h		;443f
recibe6_sig:		; uno
	call recibe8		;4442   ; uno
	ld (hl),a			;4445   ; a su sitio
	inc hl			;4446
	djnz recibe6_sig		;4447   ; los 6
	ret			;4449
manda_tiempos:		; el mejor tiempo y el total
	ld a,(0c43ch)		;444a   ; el mejor tiempo
	ld c,a			;444d
	call manda8		;444e
	ld a,(0c43dh)		;4451   ; 2.o byte
	ld c,a			;4454
	call manda8		;4455
	ld a,(0c43eh)		;4458   ; 3.o
	ld c,a			;445b
	call manda8		;445c
	ld a,(0c180h)		;445f   ; el total
	ld c,a			;4462
	call manda8		;4463
	ld a,(0c181h)		;4466   ; 2.o
	ld c,a			;4469
	call manda8		;446a
	ld a,(0c182h)		;446d   ; 3.o
	ld c,a			;4470
	call manda8		;4471
	ret			;4474   ; vuelve
manda4:		; manda los 4 bits bajos de C
	push bc			;4475
	ld b,004h		;4476   ; 4 bits
	jr manda_bit		;4478
manda8:		; manda C (8 bits) por el cable: un bit cada vez en R#15 (bit 5) con el saludo en el bit 1 de R#14
	push bc			;447a
	ld b,008h		;447b   ; 8 bits
manda_bit:		; el bit de abajo de C al bit 5 de R#15
	ld a,c			;447d   ; el bit...
	rrca			;447e
	rrca			;447f
	rrca			;4480
	and 020h		;4481   ; ...al bit 5
	or 0dbh		;4483   ; con el resto de R#15
	ld e,a			;4485
	ld a,00fh		;4486   ; R#15
	di			;4488
	out (0a0h),a		;4489
	ld a,e			;448b
	out (0a1h),a		;448c
	ei			;448e
manda_espera:		; espera el bit 1 de R#14 a 0
	ld a,00eh		;448f   ; R#14
	di			;4491   ; sin interrupciones
	out (0a0h),a		;4492   ; R#14
	in a,(0a2h)		;4494   ; su valor
	ei			;4496
	and 002h		;4497   ; bit 1
	jr nz,manda_espera		;4499   ; espera el 0
	ld a,00fh		;449b   ; R#15 = 0xDF
	di			;449d
	out (0a0h),a		;449e   ; R#15...
	ld a,0dfh		;44a0   ; ...= 0xDF
	out (0a1h),a		;44a2
	ei			;44a4
manda_espera2:		; espera el bit 1 a 1
	ld a,00eh		;44a5   ; R#14
	di			;44a7
	out (0a0h),a		;44a8
	in a,(0a2h)		;44aa
	ei			;44ac
	and 002h		;44ad   ; bit 1
	jr z,manda_espera2		;44af   ; espera el 1
	rrc c		;44b1   ; el bit siguiente
	djnz manda_bit		;44b3   ; los 8
	pop bc			;44b5   ; vuelve
	ret			;44b6
recibe4:		; 4 bits en A
	push bc			;44b7
	ld bc,00400h		;44b8   ; 4 bits
	jr recibe_bit		;44bb
recibe8:		; un byte del cable en A: espera el bit 0 de R#14 a 0, toma el bit 1 y contesta por R#15
	push bc			;44bd
	ld bc,00800h		;44be   ; 8 bits
recibe_bit:		; espera el bit 0 a 0
	ld a,00eh		;44c1   ; R#14
	di			;44c3
	out (0a0h),a		;44c4   ; R#14
	in a,(0a2h)		;44c6   ; su valor
	ei			;44c8
	rra			;44c9   ; bit 0
	jr c,recibe_bit		;44ca   ; espera el 0
	ex af,af'			;44cc
	ld a,00fh		;44cd   ; R#15 = 0xF7
	di			;44cf
	out (0a0h),a		;44d0   ; R#15...
	ld a,0f7h		;44d2   ; ...= 0xF7
	out (0a1h),a		;44d4
	ei			;44d6
	ex af,af'			;44d7
	rra			;44d8   ; el bit 1 de R#14...
	and 001h		;44d9   ; el bit
	or c			;44db   ; ...entra por arriba
	rrca			;44dc   ; al bit 7
	ld c,a			;44dd   ; C
recibe_espera:		; espera R#14 and 7 = 3
	ld a,00eh		;44de   ; R#14
	di			;44e0
	out (0a0h),a		;44e1
	in a,(0a2h)		;44e3
	ei			;44e5
	and 007h		;44e6   ; los 3 bits
	cp 003h		;44e8   ; = 3?
	jr nz,recibe_espera		;44ea
	ld a,00fh		;44ec   ; R#15 = 0xFF
	di			;44ee
	out (0a0h),a		;44ef
	ld a,0ffh		;44f1
	out (0a1h),a		;44f3
	ei			;44f5
	djnz recibe_bit		;44f6   ; los 8
	ld a,c			;44f8   ; el byte
	pop bc			;44f9
	ret			;44fa

; ----------------------------------------------------------------------
; DATOS tablas_carrera: las tablas que usa la carrera (rivales, sus dibujos y
;   sprites, escalas, aceleraciones, factores, coches)
;   0x44fb..0x58b8  (5053 bytes)
DATA_tablas_carrera:
	defb 050h,046h,066h,046h,07ch,046h,092h,046h,0a8h,046h,0beh,046h,0d4h,046h,0eah,046h	; 44fb  PFfF|F.F.F.F.F.F
	defb 000h,047h,0a1h,045h,0b4h,045h,0c7h,045h,0dah,045h,0edh,045h,000h,046h,013h,046h	; 450b  .G.E.E.E.E.E.F.F
	defb 026h,046h,039h,046h,04ch,046h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 451b  &F9FLF..........
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,002h	; 452b  ................
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 453b  ................
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 454b  ................
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 455b  ................
	defb 002h,005h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,007h	; 456b  ................
	defb 007h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 457b  ................
	defb 002h,003h,004h,005h,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h,001h,001h	; 458b  ................
	defb 006h,006h,006h,005h,006h,007h,000h,00ah,002h,000h,005h,002h,000h,00ah,001h,000h	; 459b  ................
	defb 014h,002h,000h,00ah,001h,000h,00ah,002h,0ffh,001h,014h,000h,001h,005h,001h,001h	; 45ab  ................
	defb 00ah,002h,001h,014h,001h,001h,00ah,001h,001h,00ah,002h,0ffh,002h,014h,001h,002h	; 45bb  ................
	defb 005h,001h,002h,00ah,002h,002h,014h,001h,002h,00ah,001h,002h,00ah,002h,0ffh,003h	; 45cb  ................
	defb 014h,001h,003h,005h,001h,003h,00ah,002h,003h,014h,001h,003h,00ah,001h,003h,00ah	; 45db  ................
	defb 002h,0ffh,004h,014h,002h,004h,005h,002h,004h,00ah,002h,004h,014h,001h,004h,00ah	; 45eb  ................
	defb 001h,004h,00ah,002h,0ffh,005h,014h,001h,005h,005h,001h,005h,00ah,001h,005h,014h	; 45fb  ................
	defb 001h,005h,00ah,001h,005h,00ah,001h,0ffh,006h,014h,001h,006h,005h,001h,006h,00ah	; 460b  ................
	defb 001h,006h,014h,001h,006h,00ah,001h,006h,00ah,001h,0ffh,007h,014h,001h,007h,005h	; 461b  ................
	defb 001h,007h,00ah,002h,007h,014h,001h,007h,00ah,001h,007h,00ah,002h,0ffh,008h,014h	; 462b  ................
	defb 001h,008h,005h,001h,008h,00ah,002h,008h,014h,001h,008h,00ah,001h,008h,00ah,002h	; 463b  ................
	defb 0ffh,000h,000h,000h,0ffh,030h,008h,000h,044h,008h,000h,044h,007h,000h,024h,007h	; 464b  .....0..D..D..$.
	defb 000h,034h,008h,000h,042h,008h,000h,040h,007h,000h,0ffh,090h,008h,000h,084h,007h	; 465b  .4..B..@........
	defb 000h,084h,007h,000h,074h,008h,000h,094h,008h,000h,082h,007h,000h,080h,007h,000h	; 466b  ....t...........
	defb 0ffh,040h,007h,000h,054h,007h,000h,054h,007h,000h,034h,006h,000h,054h,007h,000h	; 467b  .@..T..T..4..T..
	defb 052h,006h,000h,040h,006h,000h,0ffh,080h,007h,000h,084h,006h,000h,084h,006h,000h	; 468b  R..@............
	defb 074h,006h,000h,054h,006h,000h,082h,007h,000h,080h,007h,000h,0ffh,050h,005h,000h	; 469b  t..T.........P..
	defb 064h,005h,000h,044h,007h,000h,044h,006h,000h,054h,006h,000h,032h,005h,000h,040h	; 46ab  d..D..D..T..2..@
	defb 005h,000h,0ffh,060h,005h,000h,084h,006h,000h,084h,006h,000h,064h,007h,000h,054h	; 46bb  ...`........d..T
	defb 005h,000h,082h,005h,000h,040h,006h,000h,0ffh,050h,006h,000h,064h,006h,000h,064h	; 46cb  .....@...P..d..d
	defb 005h,000h,064h,007h,000h,024h,007h,000h,062h,005h,000h,050h,006h,000h,0ffh,030h	; 46db  ..d..$..b..P...0
	defb 006h,000h,084h,007h,000h,054h,005h,000h,034h,007h,000h,054h,006h,000h,052h,008h	; 46eb  .....T..4..T..R.
	defb 000h,020h,005h,000h,0ffh,020h,005h,000h,034h,008h,000h,084h,005h,000h,034h,008h	; 46fb  . ... ..4.....4.
	defb 000h,054h,005h,000h,080h,008h,000h,020h,005h,000h,0ffh,050h,080h,000h,050h,080h	; 470b  .T..... ...P..P.
	defb 000h,050h,080h,000h,050h,006h,000h,050h,006h,000h,060h,007h,000h,084h,080h,000h	; 471b  .P..P..P..`.....
	defb 084h,005h,000h,034h,007h,000h,054h,007h,000h,084h,080h,000h,084h,080h,000h,020h	; 472b  ...4..T........
	defb 008h,000h,084h,006h,000h,054h,005h,000h,080h,005h,000h,0ffh,057h,047h,05fh,047h	; 473b  .....T......WG_G
	defb 067h,047h,06fh,047h,077h,047h,07fh,047h,087h,047h,08fh,047h,000h,002h,003h,010h	; 474b  gGoGwG.G.G.G....
	defb 000h,001h,000h,001h,000h,000h,001h,010h,000h,001h,000h,001h,000h,000h,004h,015h	; 475b  ................
	defb 000h,001h,000h,001h,000h,002h,003h,015h,000h,001h,000h,001h,001h,002h,001h,020h	; 476b  ...............
	defb 000h,001h,000h,001h,001h,001h,001h,020h,000h,001h,000h,001h,002h,000h,001h,020h	; 477b  ....... .......
	defb 000h,001h,000h,001h,002h,000h,001h,020h,000h,001h,000h,001h,002h,001h,002h,002h	; 478b  ....... ........
	defb 001h,002h,001h,001h,002h,002h,001h,000h,000h,001h,000h,000h,0b9h,047h,0c9h,047h	; 479b  .............G.G
	defb 0d9h,047h,0e9h,047h,0f9h,047h,009h,048h,019h,048h,029h,048h,039h,048h,05dh,048h	; 47ab  .G.G.G.H.H)H9H]H
	defb 061h,048h,067h,048h,063h,048h,063h,048h,067h,048h,06bh,048h,06bh,048h,05bh,048h	; 47bb  aHgHcHcHgHkHkH[H
	defb 059h,048h,05dh,048h,061h,048h,071h,048h,081h,048h,089h,048h,089h,048h,099h,048h	; 47cb  YH]HaHqH.H.H.H.H
	defb 09bh,048h,09bh,048h,0a3h,048h,099h,048h,0b1h,048h,0b1h,048h,0b1h,048h,05dh,048h	; 47db  .H.H.H.H.H.H.H]H
	defb 061h,048h,067h,048h,067h,048h,067h,048h,067h,048h,06bh,048h,06bh,048h,067h,048h	; 47eb  aHgHgHgHgHkHkHgH
	defb 065h,048h,069h,048h,06dh,048h,06dh,048h,089h,048h,091h,048h,091h,048h,099h,048h	; 47fb  eHiHmHmH.H.H.H.H
	defb 099h,048h,091h,048h,0a9h,048h,0b1h,048h,0b1h,048h,0b1h,048h,0b9h,048h,061h,048h	; 480b  .H.H.H.H.H.H.HaH
	defb 061h,048h,067h,048h,067h,048h,067h,048h,06dh,048h,071h,048h,071h,048h,06bh,048h	; 481b  aHgHgHgHmHqHqHkH
	defb 069h,048h,06dh,048h,071h,048h,071h,048h,089h,048h,091h,048h,091h,048h,0a1h,048h	; 482b  iHmHqHqH.H.H.H.H
	defb 0a1h,048h,099h,048h,0a1h,048h,0a1h,048h,0b1h,048h,0b1h,048h,0b9h,048h,000h,024h	; 483b  .H.H.H.H.H.H.H.$
	defb 000h,024h,000h,024h,000h,024h,000h,023h,000h,023h,000h,023h,000h,023h,000h,023h	; 484b  .$.$.$.#.#.#.#.#
	defb 000h,023h,000h,022h,000h,022h,000h,021h,000h,021h,000h,020h,000h,020h,000h,019h	; 485b  .#.".".!.!. . ..
	defb 000h,019h,000h,019h,000h,019h,000h,018h,000h,018h,000h,018h,000h,018h,000h,017h	; 486b  ................
	defb 000h,017h,000h,017h,000h,017h,000h,016h,000h,016h,000h,016h,000h,016h,000h,016h	; 487b  ................
	defb 000h,016h,000h,016h,000h,016h,000h,014h,000h,014h,000h,014h,000h,014h,000h,012h	; 488b  ................
	defb 000h,012h,000h,012h,000h,012h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h	; 489b  ................
	defb 000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h	; 48ab  ................
	defb 000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,0f4h,000h	; 48bb  ................
	defb 0f8h,000h,0e1h,000h,0e2h,000h,0a0h,0c7h,0c0h,0c7h,069h,04bh,09bh,04bh,09bh,04bh	; 48cb  ..........iK.K.K
	defb 0cdh,04bh,037h,04bh,037h,04bh,037h,04bh,037h,04bh,0e3h,04eh,015h,04fh,079h,04fh	; 48db  .K7K7K7K7K.N.OyO
	defb 047h,04fh,0efh,04ch,021h,04dh,053h,04dh,021h,04dh,09fh,052h,0d1h,052h,0d1h,052h	; 48eb  GO.L!MSM!M.R.R.R
	defb 003h,053h,06dh,052h,06dh,052h,06dh,052h,06dh,052h,05ch,055h,084h,055h,0d4h,055h	; 48fb  .SmRmRmRmR\U.U.U
	defb 0ach,055h,0e4h,054h,00ch,055h,034h,055h,00ch,055h,026h,000h,002h,004h,005h,001h	; 490b  .U.T.U4U.U&.....
	defb 003h,027h,006h,008h,00ah,00bh,00ch,007h,009h,027h,00dh,00fh,011h,012h,013h,00eh	; 491b  .'.......'......
	defb 010h,026h,014h,016h,018h,019h,015h,017h,027h,01ah,01ch,01eh,01fh,020h,01bh,01dh	; 492b  .&......'.... ..
	defb 027h,021h,023h,025h,026h,027h,022h,024h,026h,028h,029h,02ah,02bh,028h,029h,026h	; 493b  '!#%&'"$&()*+()&
	defb 02ch,02dh,02eh,02fh,02ch,02dh,026h,030h,031h,032h,033h,030h,031h,026h,034h,036h	; 494b  ,-./,-&012301&46
	defb 037h,038h,035h,036h,026h,039h,03bh,03ch,03dh,03ah,03bh,025h,03eh,0ffh,03fh,03eh	; 495b  7856&9.<=:.%>.?>
	defb 0ffh,026h,040h,041h,042h,043h,040h,041h,026h,044h,045h,046h,047h,044h,045h,026h	; 496b  .&@ABC@A&DEFGDE&
	defb 048h,049h,04ah,04bh,048h,049h,026h,04ch,04dh,04eh,04fh,04ch,04dh,022h,050h,051h	; 497b  HIJKHI&LMNOLM"PQ
	defb 022h,052h,053h,022h,054h,055h,022h,056h,057h,022h,058h,059h,029h,05ah,05ch,05eh	; 498b  "RS"TU"VW"XY)Z\^
	defb 05fh,060h,061h,062h,05bh,05dh,029h,063h,065h,067h,068h,069h,06ah,06bh,064h,066h	; 499b  _`ab[])ceghijkdf
	defb 029h,06ch,06eh,070h,071h,072h,073h,074h,06dh,06fh,027h,075h,077h,079h,07ah,07bh	; 49ab  )lnpqrstmo'uwyz{
	defb 076h,078h,028h,07ch,07eh,080h,081h,082h,083h,07dh,07fh,028h,084h,086h,088h,089h	; 49bb  vx(|~....}.(....
	defb 08ah,08bh,085h,087h,027h,08ch,08dh,08eh,08fh,090h,08ch,08dh,027h,091h,092h,093h	; 49cb  ....'.......'...
	defb 094h,095h,091h,092h,027h,096h,097h,098h,099h,09ah,096h,097h,027h,09bh,09dh,09eh	; 49db  ....'.......'...
	defb 09fh,0a0h,09ch,09dh,027h,0a1h,0a3h,0a4h,0a5h,0a6h,0a2h,0a3h,026h,0a7h,0ffh,0a8h	; 49eb  ....'.......&...
	defb 0a9h,0a7h,0ffh,027h,0aah,0abh,0ach,0adh,0aeh,0aah,0abh,027h,0afh,0b0h,0b1h,0b2h	; 49fb  ...'.......'....
	defb 0b3h,0afh,0b0h,027h,0b4h,0b5h,0b6h,0b7h,0b8h,0b4h,0b5h,027h,0b9h,0bah,0bbh,0bch	; 4a0b  ...'.......'....
	defb 0bdh,0b9h,0bah,024h,0beh,0bfh,0c0h,0c1h,024h,0c2h,0c3h,0c4h,0c5h,024h,0c6h,0c7h	; 4a1b  ...$....$....$..
	defb 0c8h,0c9h,024h,0cah,0cbh,0cch,0cdh,024h,0ceh,0cfh,0d0h,0d1h,029h,0d2h,0d4h,0d6h	; 4a2b  ..$....$....)...
	defb 0d7h,0d8h,0d9h,0dah,0d3h,0d5h,029h,0dbh,0ddh,0dfh,0e0h,0e1h,0e2h,0e3h,0dch,0deh	; 4a3b  ......).........
	defb 029h,0e4h,0e6h,0e8h,0e9h,0eah,0ebh,0ech,0e5h,0e7h,026h,0edh,0efh,0f1h,0f2h,0eeh	; 4a4b  ).........&.....
	defb 0f0h,028h,0f3h,0f5h,0f7h,0f8h,0f9h,0fah,0f4h,0f6h,068h,000h,002h,004h,005h,006h	; 4a5b  .(........h.....
	defb 007h,001h,003h,066h,008h,009h,00ah,00bh,008h,009h,066h,00ch,00dh,00eh,00fh,00ch	; 4a6b  ...f......f.....
	defb 00dh,066h,010h,011h,012h,013h,010h,011h,066h,014h,015h,016h,017h,014h,015h,066h	; 4a7b  .f......f......f
	defb 018h,019h,01ah,01bh,018h,019h,065h,01ch,0ffh,01dh,01ch,0ffh,066h,01eh,01fh,020h	; 4a8b  ......e.....f..
	defb 021h,01eh,01fh,066h,022h,023h,024h,025h,022h,023h,066h,026h,027h,028h,029h,026h	; 4a9b  !..f"#$%"#f&'()&
	defb 027h,066h,02ah,02bh,02ch,02dh,02ah,02bh,069h,02eh,030h,032h,033h,034h,035h,036h	; 4aab  'f*+,-*+i.023456
	defb 02fh,031h,069h,037h,039h,03bh,03ch,03dh,03eh,03fh,038h,03ah,069h,040h,042h,044h	; 4abb  /1i79.<=>?8:i@BD
	defb 045h,046h,047h,048h,041h,043h,067h,049h,04bh,04dh,04eh,04fh,04ah,04ch,068h,050h	; 4acb  EFGHACgIKMNOJLhP
	defb 052h,054h,055h,056h,057h,051h,053h,068h,058h,05ah,05ch,05dh,05eh,05fh,059h,05bh	; 4adb  RTUVWQShXZ\]^_Y[
	defb 066h,060h,062h,064h,065h,061h,063h,067h,066h,067h,069h,06ah,06bh,066h,068h,067h	; 4aeb  f`bdeacgfgijkfhg
	defb 06ch,06dh,06fh,070h,071h,06ch,06eh,067h,072h,073h,074h,075h,076h,072h,073h,067h	; 4afb  lmopqlngrstuvrsg
	defb 077h,078h,079h,07ah,07bh,077h,078h,066h,07ch,0ffh,07dh,07eh,07ch,0ffh,066h,07fh	; 4b0b  wxyz{wxf|.}~|.f.
	defb 081h,082h,083h,080h,081h,066h,084h,086h,087h,088h,085h,086h,067h,089h,08ah,08bh	; 4b1b  .....f......g...
	defb 08ch,08dh,089h,08ah,067h,08eh,08fh,090h,091h,092h,08eh,08fh,015h,049h,01ch,049h	; 4b2b  ....g........I.I
	defb 024h,049h,01ch,049h,024h,049h,02ch,049h,033h,049h,03bh,049h,033h,049h,03bh,049h	; 4b3b  $I.I$I,I3I.I3I.I
	defb 043h,049h,04ah,049h,051h,049h,058h,049h,05fh,049h,066h,049h,06ch,049h,073h,049h	; 4b4b  CIJIQIXI_IfIlIsI
	defb 07ah,049h,081h,049h,088h,049h,08bh,049h,08eh,049h,091h,049h,094h,049h,097h,049h	; 4b5b  zI.I.I.I.I.I.I.I
	defb 0a1h,049h,0abh,049h,0a1h,049h,0abh,049h,0b5h,049h,0bdh,049h,0c6h,049h,0bdh,049h	; 4b6b  .I.I.I.I.I.I.I.I
	defb 0c6h,049h,0cfh,049h,0d7h,049h,0dfh,049h,0e7h,049h,0efh,049h,0f7h,049h,0feh,049h	; 4b7b  .I.I.I.I.I.I.I.I
	defb 006h,04ah,00eh,04ah,016h,04ah,01eh,04ah,023h,04ah,028h,04ah,02dh,04ah,032h,04ah	; 4b8b  .J.J.J.J#J(J-J2J
	defb 037h,04ah,041h,04ah,04bh,04ah,041h,04ah,04bh,04ah,055h,04ah,05ch,04ah,065h,04ah	; 4b9b  7JAJKJAJKJUJ\JeJ
	defb 05ch,04ah,065h,04ah,06eh,04ah,075h,04ah,07ch,04ah,083h,04ah,08ah,04ah,091h,04ah	; 4bab  \JeJnJuJ|J.J.J.J
	defb 097h,04ah,09eh,04ah,0a5h,04ah,0ach,04ah,01eh,04ah,023h,04ah,028h,04ah,02dh,04ah	; 4bbb  .J.J.J.J.J#J(J-J
	defb 032h,04ah,0b3h,04ah,0bdh,04ah,0c7h,04ah,0bdh,04ah,0c7h,04ah,0d1h,04ah,0d9h,04ah	; 4bcb  2J.J.J.J.J.J.J.J
	defb 0e2h,04ah,0d9h,04ah,0e2h,04ah,0ebh,04ah,0f2h,04ah,0fah,04ah,002h,04bh,00ah,04bh	; 4bdb  .J.J.J.J.J.J.K.K
	defb 012h,04bh,019h,04bh,020h,04bh,027h,04bh,02fh,04bh,01eh,04ah,023h,04ah,028h,04ah	; 4beb  .K.K K'K/K.J#J(J
	defb 02dh,04ah,032h,04ah,024h,000h,001h,002h,003h,025h,000h,088h,004h,005h,006h,024h	; 4bfb  -J2J$....%.....$
	defb 007h,009h,00bh,00bh,025h,000h,001h,00ch,00dh,00eh,024h,00fh,011h,013h,013h,024h	; 4c0b  ....%.....$....$
	defb 014h,016h,018h,019h,024h,01ah,016h,01ch,01dh,023h,01eh,0ffh,020h,024h,021h,023h	; 4c1b  ....$....#.. $!#
	defb 025h,026h,024h,027h,023h,029h,02ah,022h,02bh,02ch,022h,02dh,02eh,022h,02fh,02eh	; 4c2b  %&$'#)*"+,"-."/.
	defb 024h,000h,001h,030h,031h,025h,000h,088h,032h,033h,034h,024h,035h,037h,039h,039h	; 4c3b  $..01%..234$5799
	defb 025h,000h,001h,03ah,03bh,03ch,024h,03dh,03fh,041h,041h,024h,042h,044h,046h,047h	; 4c4b  %..:.<$=?AA$BDFG
	defb 024h,048h,044h,04ah,04bh,023h,04ch,0ffh,04eh,024h,04fh,051h,053h,054h,024h,055h	; 4c5b  $HDJK#L.N$OQST$U
	defb 051h,057h,058h,022h,02bh,059h,022h,02dh,05ah,022h,02fh,05ah,024h,000h,001h,05bh	; 4c6b  QWX"+Y"-Z"/Z$..[
	defb 05ch,025h,000h,088h,05dh,05eh,05fh,024h,060h,062h,064h,064h,025h,000h,001h,065h	; 4c7b  \%..]^_$`bdd%..e
	defb 066h,067h,024h,068h,06ah,06ch,06ch,024h,06dh,06fh,071h,072h,024h,073h,06fh,075h	; 4c8b  fg$hjll$moqr$sou
	defb 076h,023h,077h,0ffh,079h,024h,07ah,07ch,07eh,07fh,024h,080h,07ch,082h,083h,022h	; 4c9b  v#w.y$z|~.$.|.."
	defb 084h,085h,022h,086h,087h,022h,086h,087h,024h,000h,000h,002h,003h,025h,000h,000h	; 4cab  ..".."..$....%..
	defb 004h,005h,006h,024h,007h,009h,00bh,00bh,025h,000h,001h,00ch,00dh,00eh,024h,00fh	; 4cbb  ...$....%.....$.
	defb 011h,013h,013h,024h,014h,016h,018h,019h,024h,01ah,016h,01ch,01dh,023h,01eh,0ffh	; 4ccb  ...$....$....#..
	defb 020h,024h,021h,023h,025h,026h,024h,027h,023h,029h,02ah,022h,02bh,0ffh,022h,02dh	; 4cdb   $!#%&$'#)*"+."-
	defb 0ffh,022h,02fh,0ffh,0ffh,04bh,004h,04ch,004h,04ch,004h,04ch,004h,04ch,00ah,04ch	; 4ceb  ."/..K.L.L.L.L.L
	defb 00fh,04ch,00fh,04ch,00fh,04ch,00fh,04ch,015h,04ch,01ah,04ch,01ah,04ch,01fh,04ch	; 4cfb  .L.L.L.L.L.L.L.L
	defb 01fh,04ch,024h,04ch,028h,04ch,028h,04ch,02dh,04ch,02dh,04ch,032h,04ch,035h,04ch	; 4d0b  .L$L(L(L-L-L2L5L
	defb 035h,04ch,038h,04ch,038h,04ch,03bh,04ch,040h,04ch,040h,04ch,040h,04ch,040h,04ch	; 4d1b  5L8L8L.L@L@L@L@L
	defb 046h,04ch,04bh,04ch,04bh,04ch,04bh,04ch,04bh,04ch,051h,04ch,056h,04ch,056h,04ch	; 4d2b  FLKLKLKLKLQLVLVL
	defb 05bh,04ch,05bh,04ch,060h,04ch,064h,04ch,064h,04ch,069h,04ch,069h,04ch,06eh,04ch	; 4d3b  [L[L`LdLdLiLiLnL
	defb 071h,04ch,071h,04ch,074h,04ch,074h,04ch,077h,04ch,07ch,04ch,07ch,04ch,07ch,04ch	; 4d4b  qLqLtLtLwL|L|L|L
	defb 07ch,04ch,082h,04ch,087h,04ch,087h,04ch,087h,04ch,087h,04ch,08dh,04ch,092h,04ch	; 4d5b  |L.L.L.L.L.L.L.L
	defb 092h,04ch,097h,04ch,097h,04ch,09ch,04ch,0a0h,04ch,0a0h,04ch,0a5h,04ch,0a5h,04ch	; 4d6b  .L.L.L.L.L.L.L.L
	defb 0aah,04ch,0adh,04ch,0adh,04ch,0b0h,04ch,0b0h,04ch,0b3h,04ch,0b8h,04ch,0b8h,04ch	; 4d7b  .L.L.L.L.L.L.L.L
	defb 0b8h,04ch,0b8h,04ch,0beh,04ch,0c3h,04ch,0c3h,04ch,0c3h,04ch,0c3h,04ch,0c9h,04ch	; 4d8b  .L.L.L.L.L.L.L.L
	defb 0ceh,04ch,0ceh,04ch,0d3h,04ch,0d3h,04ch,0d8h,04ch,0dch,04ch,0dch,04ch,0e1h,04ch	; 4d9b  .L.L.L.L.L.L.L.L
	defb 0e1h,04ch,0e6h,04ch,0e9h,04ch,0e9h,04ch,0ech,04ch,0ech,04ch,027h,089h,08bh,08dh	; 4dab  .L.L.L.L.L.L'...
	defb 08eh,08fh,090h,091h,027h,092h,094h,096h,097h,098h,099h,09ah,025h,09bh,09dh,09fh	; 4dbb  ....'.......%...
	defb 09fh,0a0h,026h,0a1h,0a3h,0a5h,0a6h,0a7h,0a8h,025h,0a9h,0abh,0adh,0adh,0aeh,025h	; 4dcb  ..&......%.....%
	defb 0afh,0b1h,0b3h,0b4h,0b5h,025h,0b6h,0b8h,0bah,0bbh,0bch,024h,0bdh,0ffh,0bfh,0c0h	; 4ddb  .....%.....$....
	defb 025h,0c1h,0c3h,0c5h,0c6h,0c7h,025h,0c8h,0c3h,0cah,0cah,0c7h,024h,0cbh,0cch,0cdh	; 4deb  %.....%.....$...
	defb 0ceh,024h,0cfh,0cch,0cdh,0d0h,024h,0d1h,0cch,0d2h,0d0h,027h,0d3h,0d5h,0d7h,0d8h	; 4dfb  .$....$....'....
	defb 0d9h,0dah,0dbh,027h,0dch,0deh,0e0h,0e1h,0e2h,0e3h,0e4h,024h,0e5h,0e7h,0e9h,0eah	; 4e0b  ...'.......$....
	defb 026h,0ebh,0edh,0efh,0f0h,0f1h,0f2h,024h,0f3h,0f5h,0f7h,0f7h,024h,0f8h,0fah,0fch	; 4e1b  &......$....$...
	defb 0fdh,064h,000h,002h,004h,005h,063h,006h,0ffh,008h,064h,009h,00bh,00dh,00eh,064h	; 4e2b  .d....c...d....d
	defb 00fh,00bh,011h,00eh,064h,012h,013h,014h,015h,064h,016h,013h,014h,017h,064h,018h	; 4e3b  ....d....d....d.
	defb 013h,019h,017h,067h,05bh,05dh,05fh,060h,061h,062h,063h,067h,064h,066h,068h,069h	; 4e4b  ...g[]_`abcgdfhi
	defb 06ah,06bh,06ch,065h,06dh,06fh,071h,071h,072h,066h,073h,075h,077h,078h,079h,07ah	; 4e5b  jklemoqqrfsuwxyz
	defb 064h,07bh,07dh,07fh,07fh,065h,080h,082h,084h,085h,086h,065h,087h,089h,08bh,08ch	; 4e6b  d{}..e.....e....
	defb 08dh,064h,08eh,0ffh,090h,091h,064h,092h,094h,096h,097h,065h,098h,09ah,09ch,09dh	; 4e7b  .d....d....e....
	defb 09eh,064h,012h,013h,09fh,0a0h,064h,016h,013h,09fh,0a1h,064h,018h,013h,0a2h,0a1h	; 4e8b  .d....d....d....
	defb 067h,01ah,01ch,01eh,01fh,020h,021h,022h,067h,023h,025h,027h,028h,029h,02ah,02bh	; 4e9b  g.... !"g#%'()*+
	defb 064h,02ch,02eh,030h,031h,066h,032h,034h,036h,037h,038h,039h,064h,03ah,03ch,03eh	; 4eab  d,.01f246789d:<>
	defb 03eh,064h,03fh,041h,043h,044h,064h,045h,047h,049h,04ah,063h,04bh,0ffh,04dh,064h	; 4ebb  >d?ACDdEGIJcK.Md
	defb 04eh,050h,052h,053h,064h,054h,050h,056h,053h,064h,012h,013h,057h,058h,064h,016h	; 4ecb  NPRSdTPVSd..WXd.
	defb 013h,057h,059h,064h,018h,013h,05ah,059h,0b7h,04dh,0bfh,04dh,0bfh,04dh,0bfh,04dh	; 4edb  .WYd..ZY.M.M.M.M
	defb 0bfh,04dh,0c7h,04dh,0cdh,04dh,0cdh,04dh,0cdh,04dh,0cdh,04dh,0d4h,04dh,0dah,04dh	; 4eeb  .M.M.M.M.M.M.M.M
	defb 0dah,04dh,0e0h,04dh,0e0h,04dh,0e6h,04dh,0ebh,04dh,0ebh,04dh,0f1h,04dh,0f1h,04dh	; 4efb  .M.M.M.M.M.M.M.M
	defb 0f7h,04dh,0fch,04dh,0fch,04dh,001h,04eh,001h,04eh,006h,04eh,00eh,04eh,00eh,04eh	; 4f0b  .M.M.M.N.N.N.N.N
	defb 00eh,04eh,00eh,04eh,016h,04eh,01bh,04eh,01bh,04eh,01bh,04eh,01bh,04eh,022h,04eh	; 4f1b  .N.N.N.N.N.N.N"N
	defb 027h,04eh,027h,04eh,02ch,04eh,02ch,04eh,031h,04eh,035h,04eh,035h,04eh,03ah,04eh	; 4f2b  'N'N,N,N1N5N5N:N
	defb 03ah,04eh,03fh,04eh,044h,04eh,044h,04eh,049h,04eh,049h,04eh,04eh,04eh,056h,04eh	; 4f3b  :N?NDNDNININNNVN
	defb 056h,04eh,056h,04eh,056h,04eh,05eh,04eh,064h,04eh,064h,04eh,064h,04eh,064h,04eh	; 4f4b  VNVNVN^NdNdNdNdN
	defb 06bh,04eh,070h,04eh,070h,04eh,076h,04eh,076h,04eh,07ch,04eh,081h,04eh,081h,04eh	; 4f5b  kNpNpNvNvN|N.N.N
	defb 086h,04eh,086h,04eh,08ch,04eh,091h,04eh,091h,04eh,096h,04eh,096h,04eh,09bh,04eh	; 4f6b  .N.N.N.N.N.N.N.N
	defb 0a3h,04eh,0a3h,04eh,0a3h,04eh,0a3h,04eh,0abh,04eh,0b0h,04eh,0b0h,04eh,0b0h,04eh	; 4f7b  .N.N.N.N.N.N.N.N
	defb 0b0h,04eh,0b7h,04eh,0bch,04eh,0bch,04eh,0c1h,04eh,0c1h,04eh,0c6h,04eh,0cah,04eh	; 4f8b  .N.N.N.N.N.N.N.N
	defb 0cah,04eh,0cfh,04eh,0cfh,04eh,0d4h,04eh,0d9h,04eh,0d9h,04eh,0deh,04eh,0deh,04eh	; 4f9b  .N.N.N.N.N.N.N.N
	defb 004h,0f0h,0ech,0f0h,004h,0efh,0f5h,0eeh,0fbh,005h,0f1h,0e9h,0f0h,008h,0eeh,0f1h	; 4fab  ................
	defb 0eeh,001h,0efh,0f8h,005h,0f1h,007h,0f0h,0e8h,0eeh,0ffh,0eeh,0efh,0efh,0f8h,004h	; 4fbb  ................
	defb 0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,000h,005h,0f1h,0edh,0f1h,005h,0f0h,0f0h,0f0h	; 4fcb  ................
	defb 000h,0f0h,0f8h,005h,0f1h,003h,0f1h,0ebh,0f0h,000h,0f0h,0f0h,0f0h,0f8h,004h,0f1h	; 4fdb  ................
	defb 0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h	; 4feb  ................
	defb 004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h	; 4ffb  ................
	defb 0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,003h,0f1h,0f8h,0f1h,0f8h	; 500b  ................
	defb 0f1h,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h	; 501b  ................
	defb 0f1h,000h,0f1h,0f0h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h	; 502b  ................
	defb 0f1h,0f0h,0f1h,000h,0f1h,0f0h,002h,0f1h,0f8h,0f1h,0f8h,007h,0efh,0ech,0efh,004h	; 503b  ................
	defb 0f0h,0ech,0f0h,004h,0eeh,0f8h,0e7h,0f8h,0f7h,0f8h,007h,0f1h,0e9h,0efh,008h,0f1h	; 504b  ................
	defb 0e9h,0f0h,008h,0eeh,0f8h,0e9h,0f8h,0f9h,0f8h,007h,0f1h,007h,0efh,0e8h,0f1h,007h	; 505b  ................
	defb 0f0h,0e8h,0eeh,0f8h,0e9h,0f8h,0f9h,0f8h,005h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h	; 506b  ................
	defb 000h,0efh,0f8h,006h,0f1h,0edh,0f1h,008h,0f1h,0edh,0f1h,008h,0eeh,0f8h,0efh,0f8h	; 507b  ................
	defb 006h,0f1h,003h,0f1h,0e8h,0f1h,003h,0f1h,0e8h,0eeh,0f8h,0efh,0f8h,005h,0f0h,0f0h	; 508b  ................
	defb 0f0h,000h,0f0h,0f0h,0f0h,000h,0f0h,0f8h,005h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h	; 509b  ................
	defb 000h,0f1h,0f9h,005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,0f7h,005h,0f1h	; 50ab  ................
	defb 0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0fah,005h,0f1h,000h,0f1h,0f0h,0f1h,000h	; 50bb  ................
	defb 0f1h,0f0h,0f1h,0f6h,004h,0f0h,0f8h,000h,000h,0f0h,0f8h,0f0h,0f8h,005h,0f1h,0f0h	; 50cb  ................
	defb 0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f8h,005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h	; 50db  ................
	defb 0f0h,0f1h,0f8h,005h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f8h,005h,0f1h	; 50eb  ................
	defb 000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,0f8h,004h,0f1h,0f8h,0f1h,0f8h,0f1h,0f8h	; 50fb  ................
	defb 0f1h,0f8h,007h,0efh,0ech,0efh,004h,0f0h,0ech,0f0h,004h,0edh,0f8h,0e9h,0f8h,0f9h	; 510b  ................
	defb 0f8h,007h,0f0h,0e9h,0efh,008h,0f1h,0e9h,0f0h,008h,0eeh,0f8h,0e1h,0f8h,0f0h,0f8h	; 511b  ................
	defb 007h,0f0h,007h,0efh,0e8h,0f1h,007h,0f0h,0e8h,0eeh,0f8h,0e1h,0f8h,0f0h,0f8h,004h	; 512b  ................
	defb 0efh,0f0h,0efh,000h,0f0h,0f0h,0f0h,000h,006h,0f1h,0edh,0f1h,008h,0f1h,0edh,0f1h	; 513b  ................
	defb 008h,0eeh,0f8h,0efh,0f8h,006h,0f1h,003h,0f1h,0e8h,0f1h,003h,0f1h,0e8h,0eeh,0f8h	; 514b  ................
	defb 0efh,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,0eeh,0f1h,0feh	; 515b  ................
	defb 0f1h,0eeh,0f1h,0feh,004h,0f1h,002h,0f1h,0f2h,0f1h,002h,0f1h,0f2h,004h,0f1h,0f0h	; 516b  ................
	defb 0f1h,000h,0f1h,0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,003h	; 517b  ................
	defb 0f1h,0f8h,000h,000h,0f1h,0f8h,004h,0f1h,0efh,0f1h,0ffh,0f1h,0efh,0f1h,0ffh,004h	; 518b  ................
	defb 0f1h,001h,0f1h,0f1h,0f1h,001h,0f1h,0f1h,004h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h	; 519b  ................
	defb 000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,007h,0efh,0ech,0efh,004h,0f0h	; 51ab  ................
	defb 0ech,0f0h,004h,0ebh,0f8h,0e9h,0f8h,0f9h,0f8h,007h,0f0h,0e9h,0efh,008h,0f1h,0e9h	; 51bb  ................
	defb 0f0h,008h,0ech,0f8h,0e9h,0f8h,0f9h,0f8h,007h,0f0h,007h,0efh,0e8h,0f1h,007h,0f0h	; 51cb  ................
	defb 0e8h,0ech,0f8h,0e9h,0f8h,0f9h,0f8h,005h,0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,000h	; 51db  ................
	defb 0efh,0f8h,006h,0f1h,0edh,0f1h,008h,0f1h,0edh,0f1h,008h,0eeh,0f8h,0efh,0f8h,006h	; 51eb  ................
	defb 0f1h,003h,0f1h,0e8h,0f1h,003h,0f1h,0e8h,0eeh,0f8h,0efh,0f8h,004h,0f1h,0f0h,0f1h	; 51fb  ................
	defb 000h,0f1h,0f0h,0f1h,000h,005h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f8h	; 520b  ................
	defb 005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h,0f8h,005h,0f1h,0f0h,0f1h,000h	; 521b  ................
	defb 0f1h,0f0h,0f1h,000h,0f1h,0f7h,005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,0f1h	; 522b  ................
	defb 0f9h,004h,0f0h,0f8h,0f1h,0f0h,0f0h,0f8h,0f0h,0f8h,004h,0f1h,0f0h,0f1h,000h,0f1h	; 523b  ................
	defb 0f0h,0f1h,000h,004h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h,005h,0f1h,0f0h,0f1h	; 524b  ................
	defb 000h,0f1h,0f0h,0f1h,000h,0f1h,0f8h,005h,0f1h,000h,0f1h,0f0h,0f1h,000h,0f1h,0f0h	; 525b  ................
	defb 0f1h,0f8h,0abh,04fh,0b4h,04fh,0bfh,04fh,0b4h,04fh,0bfh,04fh,0cah,04fh,0d3h,04fh	; 526b  ...O.O.O.O.O.O.O
	defb 0deh,04fh,0d3h,04fh,0deh,04fh,0e9h,04fh,0f2h,04fh,0fbh,04fh,004h,050h,00dh,050h	; 527b  .O.O.O.O.O.O.P.P
	defb 016h,050h,01dh,050h,026h,050h,02fh,050h,038h,050h,041h,050h,041h,050h,041h,050h	; 528b  .P.P&P/P8PAPAPAP
	defb 041h,050h,041h,050h,046h,050h,055h,050h,064h,050h,055h,050h,064h,050h,073h,050h	; 529b  APAPFPUPdPUPdPsP
	defb 07eh,050h,08bh,050h,07eh,050h,08bh,050h,098h,050h,0a3h,050h,0aeh,050h,0b9h,050h	; 52ab  ~P.P~P.P.P.P.P.P
	defb 0c4h,050h,0cfh,050h,0d8h,050h,0e3h,050h,0eeh,050h,0f9h,050h,004h,051h,004h,051h	; 52bb  .P.P.P.P.P.P.Q.Q
	defb 004h,051h,004h,051h,004h,051h,00dh,051h,01ch,051h,02bh,051h,01ch,051h,02bh,051h	; 52cb  .Q.Q.Q.Q.Q+Q.Q+Q
	defb 03ah,051h,043h,051h,050h,051h,043h,051h,050h,051h,05dh,051h,066h,051h,06fh,051h	; 52db  :QCQPQCQPQ]QfQoQ
	defb 078h,051h,081h,051h,08ah,051h,091h,051h,09ah,051h,0a3h,051h,0ach,051h,004h,051h	; 52eb  xQ.Q.Q.Q.Q.Q.Q.Q
	defb 004h,051h,004h,051h,004h,051h,004h,051h,0b5h,051h,0c4h,051h,0d3h,051h,0c4h,051h	; 52fb  .Q.Q.Q.Q.Q.Q.Q.Q
	defb 0d3h,051h,0e2h,051h,0edh,051h,0fah,051h,0edh,051h,0fah,051h,007h,052h,010h,052h	; 530b  .Q.Q.Q.Q.Q.Q.R.R
	defb 01bh,052h,026h,052h,031h,052h,03ch,052h,045h,052h,04eh,052h,057h,052h,062h,052h	; 531b  .R&R1R<RERNRWRbR
	defb 004h,051h,004h,051h,004h,051h,004h,051h,004h,051h,000h,004h,008h,00dh,011h,016h	; 532b  .Q.Q.Q.Q.Q......
	defb 01ah,01fh,023h,028h,02ch,030h,035h,039h,03dh,042h,046h,04ah,04fh,053h,057h,05bh	; 533b  ..#(,059=BFJOSW[
	defb 05fh,064h,068h,06ch,070h,074h,078h,07ch,080h,083h,087h,08bh,08fh,092h,096h,09ah	; 534b  _dhlptx|........
	defb 09dh,0a1h,0a4h,0a7h,0abh,0aeh,0b1h,0b5h,0b8h,0bbh,0beh,0c1h,0c4h,0c6h,0c9h,0cch	; 535b  ................
	defb 0cfh,0d1h,0d4h,0d6h,0d9h,0dbh,0ddh,0dfh,0e2h,0e4h,0e6h,0e8h,0e9h,0ebh,0edh,0eeh	; 536b  ................
	defb 0f0h,0f2h,0f3h,0f4h,0f6h,0f7h,0f8h,0f9h,0fah,0fbh,0fch,0fch,0fdh,0feh,0feh,0ffh	; 537b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,002h,004h,006h,008h,00ah,00ch,00eh,010h,012h,014h,016h	; 538b  ................
	defb 018h,01ah,01ch,01eh,020h,024h,028h,03ch,040h,044h,048h,04ch,050h,054h,058h,05ch	; 539b  .... $(<@DHLPTX\
	defb 060h,064h,068h,06ch,070h,075h,07ah,07fh,084h,089h,08eh,093h,098h,09dh,0a2h,0a7h	; 53ab  `dhlpuz.........
	defb 0ach,0b0h,0b4h,0b8h,0bch,0c0h,0c4h,0c8h,0cch,0d0h,0d4h,0d8h,0dch,0e0h,0e4h,0e8h	; 53bb  ................
	defb 0ech,0f0h,0f4h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,014h,018h,01ch	; 53cb  ................
	defb 020h,020h,020h,024h,024h,024h,028h,02ch,02ch,028h,028h,02ch,02ch,030h,030h,034h	; 53db     $$$(,,((,,004
	defb 038h,038h,03ch,03ch,03ch,040h,044h,044h,048h,048h,04ch,04ch,050h,050h,030h,034h	; 53eb  88<<<@DDHHLLPP04
	defb 034h,038h,03ch,03ch,040h,044h,044h,048h,048h,04ch,050h,050h,054h,054h,054h,054h	; 53fb  48<<@DDHHLPPTTTT
	defb 058h,05ch,05ch,060h,064h,064h,068h,068h,06ch,070h,070h,074h,074h,078h,07ch,07ch	; 540b  X\\`ddhhlppttx||
	defb 080h,04ch,050h,050h,050h,054h,058h,058h,058h,05ch,05ch,060h,060h,064h,064h,064h	; 541b  .LPPPTXXX\\``ddd
	defb 068h,068h,06ch,070h,070h,074h,074h,078h,078h,078h,07ch,07ch,080h,080h,084h,084h	; 542b  hhlppttxxx||....
	defb 088h,088h,08ch,08ch,090h,090h,003h,005h,007h,009h,00bh,00dh,00fh,011h,013h,015h	; 543b  ................
	defb 017h,019h,01bh,01dh,01fh,021h,023h,025h,027h,029h,02bh,02dh,02fh,031h,033h,037h	; 544b  .....!#%')+-/137
	defb 039h,03bh,03dh,03fh,041h,043h,045h,047h,049h,04bh,04dh,04fh,051h,053h,055h,057h	; 545b  9.=?ACEGIKMOQSUW
	defb 059h,05bh,05dh,05fh,061h,063h,065h,067h,069h,06bh,06dh,06fh,071h,073h,075h,077h	; 546b  Y[]_acegikmoqsuw
	defb 079h,07bh,07dh,07fh,081h,083h,083h,083h,083h,000h,000h,001h,002h,002h,003h,004h	; 547b  y{}.............
	defb 004h,005h,005h,006h,007h,007h,008h,009h,009h,00ah,00ah,00bh,00ch,00dh,00dh,00dh	; 548b  ................
	defb 00eh,00fh,00fh,010h,010h,011h,012h,012h,013h,013h,014h,015h,015h,016h,017h,017h	; 549b  ................
	defb 018h,019h,019h,01ah,01bh,01ch,01dh,01dh,01dh,01fh,01fh,020h,020h,021h,022h,022h	; 54ab  ...........  !""
	defb 022h,023h,023h,024h,025h,025h,026h,027h,027h,000h,001h,0e0h,000h,0c0h,000h,070h	; 54bb  "##$%%&''......p
	defb 000h,080h,000h,080h,000h,080h,000h,060h,000h,080h,0ffh,080h,0ffh,080h,0ffh,080h	; 54cb  .......`........
	defb 0ffh,080h,0ffh,000h,0feh,000h,0feh,000h,0feh,0fch,055h,002h,056h,002h,056h,002h	; 54db  ..........U.V.V.
	defb 056h,002h,056h,008h,056h,00eh,056h,00eh,056h,00eh,056h,00eh,056h,014h,056h,01ah	; 54eb  V.V.V.V.V.V.V.V.
	defb 056h,01ah,056h,020h,056h,020h,056h,026h,056h,02ch,056h,02ch,056h,032h,056h,032h	; 54fb  V.V V V&V,V,V2V2
	defb 056h,038h,056h,03eh,056h,03eh,056h,03eh,056h,03eh,056h,044h,056h,04ah,056h,04ah	; 550b  V8V>V>V>V>VDVJVJ
	defb 056h,04ah,056h,04ah,056h,050h,056h,056h,056h,056h,056h,05ch,056h,05ch,056h,062h	; 551b  VJVJVPVVVVV\V\Vb
	defb 056h,068h,056h,068h,056h,06eh,056h,06eh,056h,074h,056h,07ah,056h,07ah,056h,07ah	; 552b  VhVhVnVnVtVzVzVz
	defb 056h,07ah,056h,080h,056h,086h,056h,086h,056h,086h,056h,086h,056h,08ch,056h,092h	; 553b  VzV.V.V.V.V.V.V.
	defb 056h,092h,056h,098h,056h,098h,056h,09eh,056h,0a4h,056h,0a4h,056h,0aah,056h,0aah	; 554b  V.V.V.V.V.V.V.V.
	defb 056h,0b0h,056h,0b6h,056h,0b6h,056h,0b6h,056h,0b6h,056h,0bch,056h,0c2h,056h,0c2h	; 555b  V.V.V.V.V.V.V.V.
	defb 056h,0c2h,056h,0c2h,056h,0c8h,056h,0ceh,056h,0ceh,056h,0d4h,056h,0d4h,056h,0dah	; 556b  V.V.V.V.V.V.V.V.
	defb 056h,0e0h,056h,0e0h,056h,0e6h,056h,0e6h,056h,0ech,056h,0f2h,056h,0f2h,056h,0f2h	; 557b  V.V.V.V.V.V.V.V.
	defb 056h,0f2h,056h,0f8h,056h,0feh,056h,0feh,056h,0feh,056h,0feh,056h,004h,057h,00ah	; 558b  V.V.V.V.V.V.V.W.
	defb 057h,00ah,057h,010h,057h,010h,057h,016h,057h,01ch,057h,01ch,057h,022h,057h,022h	; 559b  W.W.W.W.W.W.W"W"
	defb 057h,028h,057h,02eh,057h,02eh,057h,02eh,057h,02eh,057h,034h,057h,03ah,057h,03ah	; 55ab  W(W.W.W.W.W4W:W:
	defb 057h,03ah,057h,03ah,057h,040h,057h,046h,057h,046h,057h,04ch,057h,04ch,057h,052h	; 55bb  W:W:W@WFWFWLWLWR
	defb 057h,058h,057h,058h,057h,05eh,057h,05eh,057h,064h,057h,06ah,057h,06ah,057h,06ah	; 55cb  WXWXW^W^WdWjWjWj
	defb 057h,06ah,057h,070h,057h,076h,057h,076h,057h,076h,057h,076h,057h,07ch,057h,082h	; 55db  WjWpWvWvWvWvW|W.
	defb 057h,082h,057h,088h,057h,088h,057h,08eh,057h,094h,057h,094h,057h,09ah,057h,09ah	; 55eb  W.W.W.W.W.W.W.W.
	defb 057h,022h,000h,001h,022h,000h,001h,022h,000h,088h,022h,000h,088h,022h,007h,009h	; 55fb  W"..".."..".."..
	defb 022h,008h,00ah,022h,000h,001h,022h,000h,001h,022h,00fh,011h,022h,010h,012h,022h	; 560b  ".."..".."..".."
	defb 014h,016h,022h,015h,017h,022h,01ah,016h,022h,01bh,017h,022h,01eh,0ffh,022h,01fh	; 561b  ..".."..".."..".
	defb 0ffh,022h,021h,023h,022h,022h,024h,022h,027h,023h,022h,028h,024h,022h,000h,001h	; 562b  ."!#""$"'#"($"..
	defb 022h,000h,001h,022h,000h,088h,022h,000h,088h,022h,035h,037h,022h,036h,038h,022h	; 563b  ".."..".."57"68"
	defb 000h,001h,022h,000h,001h,022h,03dh,03fh,022h,03eh,040h,022h,042h,044h,022h,043h	; 564b  ..".."=?">@"BD"C
	defb 045h,022h,048h,044h,022h,049h,045h,022h,04ch,0ffh,022h,04dh,0ffh,022h,04fh,051h	; 565b  E"HD"IE"L."M."OQ
	defb 022h,050h,052h,022h,055h,051h,022h,056h,052h,022h,000h,001h,022h,000h,001h,022h	; 566b  "PR"UQ"VR"..".."
	defb 000h,088h,022h,000h,088h,022h,060h,062h,022h,061h,063h,022h,000h,001h,022h,000h	; 567b  ..".."`b"ac"..".
	defb 001h,022h,068h,06ah,022h,069h,06bh,022h,06dh,06fh,022h,06eh,070h,022h,073h,06fh	; 568b  ."hj"ik"mo"np"so
	defb 022h,074h,070h,022h,077h,0ffh,022h,078h,0ffh,022h,07ah,07ch,022h,07bh,07dh,022h	; 569b  "tp"w."x."z|"{}"
	defb 080h,07ch,022h,081h,07dh,022h,089h,08bh,022h,08ah,08ch,022h,092h,094h,022h,093h	; 56ab  .|".}"..".."..".
	defb 095h,022h,09bh,09dh,022h,09ch,09eh,022h,0a1h,0a3h,022h,0a2h,0a4h,022h,0a9h,0abh	; 56bb  ."..".."..".."..
	defb 022h,0aah,0ach,022h,0afh,0b1h,022h,0b0h,0b2h,022h,0b6h,0b8h,022h,0b7h,0b9h,022h	; 56cb  ".."..".."..".."
	defb 0bdh,0ffh,022h,0beh,0ffh,022h,0c1h,0c3h,022h,0c2h,0c4h,022h,0c8h,0c3h,022h,0c9h	; 56db  ..".."..".."..".
	defb 0c4h,022h,0d3h,0d5h,022h,0d4h,0d6h,022h,0dch,0deh,022h,0ddh,0dfh,022h,0e5h,0e7h	; 56eb  ."..".."..".."..
	defb 022h,0e6h,0e8h,022h,0ebh,0edh,022h,0ech,0eeh,022h,0f3h,0f5h,022h,0f4h,0f6h,022h	; 56fb  ".."..".."..".."
	defb 0f8h,0fah,022h,0f9h,0fbh,062h,000h,002h,062h,001h,003h,062h,006h,0ffh,062h,007h	; 570b  .."..b..b..b..b.
	defb 0ffh,062h,009h,00bh,062h,00ah,00ch,062h,00fh,00bh,062h,010h,00ch,062h,05bh,05dh	; 571b  .b..b..b..b..b[]
	defb 062h,05ch,05eh,062h,064h,066h,062h,065h,067h,062h,06dh,06fh,062h,06eh,070h,062h	; 572b  b\^bdfbegbmobnpb
	defb 073h,075h,062h,074h,076h,062h,07bh,07dh,062h,07ch,07eh,062h,080h,082h,062h,081h	; 573b  subtvb{}b|~b..b.
	defb 083h,062h,087h,089h,062h,088h,08ah,062h,08eh,0ffh,062h,08fh,0ffh,062h,092h,094h	; 574b  .b..b..b..b..b..
	defb 062h,093h,095h,062h,098h,09ah,062h,099h,09bh,062h,01ah,01ch,062h,01bh,01dh,062h	; 575b  b..b..b..b..b..b
	defb 023h,025h,062h,024h,026h,062h,02ch,02eh,062h,02dh,02fh,062h,032h,034h,062h,033h	; 576b  #%b$&b,.b-/b24b3
	defb 035h,062h,03ah,03ch,062h,03bh,03dh,062h,03fh,041h,062h,040h,042h,062h,045h,047h	; 577b  5b:<b.=b?Ab@BbEG
	defb 062h,046h,048h,062h,04bh,0ffh,062h,04ch,0ffh,062h,04eh,050h,062h,04fh,051h,062h	; 578b  bFHbK.bL.bNPbOQb
	defb 054h,050h,062h,055h,051h,0a8h,057h,0bch,057h,0d0h,057h,0e4h,057h,0f8h,057h,0feh	; 579b  TPbUQ.W.W.W.W.W.
	defb 057h,0feh,057h,004h,058h,004h,058h,00ah,058h,010h,058h,016h,058h,01ch,058h,022h	; 57ab  W.W.X.X.X.X.X.X"
	defb 058h,028h,058h,02eh,058h,02eh,058h,034h,058h,034h,058h,03ah,058h,040h,058h,046h	; 57bb  X(X.X.X4X4X:X@XF
	defb 058h,04ch,058h,052h,058h,058h,058h,05eh,058h,05eh,058h,064h,058h,064h,058h,06ah	; 57cb  XLXRXXX^X^XdXdXj
	defb 058h,070h,058h,076h,058h,07ch,058h,082h,058h,088h,058h,08eh,058h,08eh,058h,094h	; 57db  XpXvX|X.X.X.X.X.
	defb 058h,094h,058h,09ah,058h,0a0h,058h,0a6h,058h,0ach,058h,0b2h,058h,0f2h,000h,002h	; 57eb  X.X.X.X.X.X.X...
	defb 0f2h,001h,003h,0f2h,009h,00bh,0f2h,00ah,00ch,0f2h,012h,014h,0f2h,013h,015h,0f2h	; 57fb  ................
	defb 02ah,02ch,0f2h,02bh,02dh,0f2h,030h,032h,0f2h,031h,033h,0f2h,036h,0ffh,0f2h,037h	; 580b  *,.+-.02.13.6..7
	defb 0ffh,0f2h,03ch,03eh,0f2h,03dh,03fh,0f2h,045h,047h,0f2h,046h,048h,0f2h,000h,002h	; 581b  ..<>.=?.EG.FH...
	defb 0f2h,001h,003h,0f2h,009h,00bh,0f2h,00ah,00ch,0f2h,012h,014h,0f2h,013h,015h,0f2h	; 582b  ................
	defb 02ah,02ch,0f2h,02bh,02dh,0f2h,030h,032h,0f2h,031h,033h,0f2h,035h,0ffh,0f2h,036h	; 583b  *,.+-.02.13.5..6
	defb 0ffh,0f2h,03ch,03eh,0f2h,03dh,03fh,0f2h,045h,047h,0f2h,046h,048h,0f2h,000h,002h	; 584b  ..<>.=?.EG.FH...
	defb 0f2h,001h,003h,0f2h,009h,00bh,0f2h,00ah,00ch,0f2h,012h,014h,0f2h,013h,015h,0f2h	; 585b  ................
	defb 029h,02bh,0f2h,02ah,02ch,0f2h,02fh,031h,0f2h,030h,032h,0f2h,034h,0ffh,0f2h,035h	; 586b  )+.*,./1.02.4..5
	defb 0ffh,0f2h,03ah,03ch,0f2h,03bh,03dh,0f2h,043h,045h,0f2h,044h,046h,0f2h,000h,002h	; 587b  ..:<..=.CE.DF...
	defb 0f2h,001h,003h,0f2h,009h,00bh,0f2h,00ah,00ch,0f2h,012h,014h,0f2h,013h,015h,0f2h	; 588b  ................
	defb 029h,02bh,0f2h,02ah,02ch,0f2h,02fh,031h,0f2h,030h,032h,0f2h,034h,0ffh,0f2h,035h	; 589b  )+.*,./1.02.4..5
	defb 0ffh,0f2h,03bh,03dh,0f2h,03ch,03eh,0f2h,044h,046h,0f2h,045h,047h	; 58ab  ...=.<>.DF.EG

; ======================================================================
; CODIGO 0x58b8..0x594c  (148 bytes)
; ======================================================================


choques:		; el choque del jugador con un rival: si estan en pantalla a menos de 8 lineas y 28 puntos, el golpe (efecto 0x14 o 0x15 segun la velocidad), de que lado (12 casos) y lo que pasa
	ld a,(0c420h)		;58b8   ; acabada?
	and a			;58bb
	ret nz			;58bc
	ld a,(0c412h)		;58bd   ; ya chocando?
	and a			;58c0
	ret nz			;58c1
	ld a,(0c19ah)		;58c2   ; 0xC19A >= 15: nada
	cp 00fh		;58c5
	ret nc			;58c7
	xor a			;58c8   ; 0xD000 = 0: el primero
	ld (0d000h),a		;58c9
	ld de,(0c407h)		;58cc   ; la linea y la x del jugador
	ld a,(0c575h)		;58d0   ; el primero ya empujado?
	and a			;58d3
	jr nz,choque_2		;58d4
	ld hl,(0c573h)		;58d6   ; su linea y su x
	ld a,(0c550h)		;58d9   ; activo?
	and a			;58dc
	call nz,choque_mira		;58dd
choque_2:		; el segundo
	ld a,(0c5b5h)		;58e0   ; ya empujado?
	and a			;58e3   ; sin el: nada
	ret nz			;58e4   ; ya: nada
	ld a,001h		;58e5   ; 0xD000 = 1
	ld (0d000h),a		;58e7   ; 0xD000 = 1
	ld de,(0c407h)		;58ea   ; el jugador
	ld hl,(0c5b3h)		;58ee   ; la linea y la x del segundo
	ld a,(0c590h)		;58f1   ; activo?
	and a			;58f4   ; 0?
	ret z			;58f5   ; si: nada
choque_mira:		; H = dx, L = dy - 8; fuera de alcance, nada
	ld a,h			;58f6   ; dx
	sub d			;58f7   ; - el del jugador
	ld h,a			;58f8   ; en H
	ld a,l			;58f9   ; dy - 8
	sub 008h		;58fa   ; - 8...
	sub e			;58fc   ; ...- el del jugador
	ld l,a			;58fd   ; en L
	add a,008h		;58fe   ; a menos de 8?
	cp 011h		;5900   ; de -8 a 8?
	ret nc			;5902   ; no: nada
	ld a,h			;5903   ; a menos de 28?
	add a,01ch		;5904   ; + 28...
	cp 039h		;5906   ; ...de -28 a 28?
	ret nc			;5908   ; no: nada
	ld a,(0c115h)		;5909   ; la velocidad
	cp 012h		;590c   ; 18 o mas?
	ld a,014h		;590e   ; 0x14...
	jr c,L_5914		;5910   ; no: 0x14
	ld a,015h		;5912   ; ...o 0x15 a 18 o mas
L_5914:
	call 09003h		;5914   ; -> son2fm entrada_pide o son2 entrada_pide | el golpe
	ld a,h			;5917   ; de frente (dx entre -4 y 4)?
	add a,004h		;5918   ; + 4...
	cp 009h		;591a   ; ...de -4 a 4?
	jr c,$+122		;591c   ; si: de frente
	ld a,l			;591e   ; dy = 0?
	and a			;591f   ; 0?
	jr z,$+112		;5920   ; si
	ld a,l			;5922   ; |dy| x 4
	add a,a			;5923   ; x 2
	add a,a			;5924   ; x 4
	jr nc,L_5929		;5925   ; positivo?
	neg		;5927   ; sin signo
L_5929:
	ld c,a			;5929   ; |dy| x 4
	ld a,h			;592a   ; |dx| / 8
	and a			;592b   ; el signo
	jp p,L_5930		;592c   ; positivo?
	neg		;592f   ; sin signo
	rra			;5931   ; / 8
	rra			;5932
	rra			;5933
	and 01fh		;5934   ; de 0 a 31
	add a,c			;5936   ; +
	ld de,0594ch		;5937   ; la tabla de contacto
	call 08070h		;593a   ; -> carg2 suma_de
	ld a,h			;593d   ; el bit de dx and 7
	and 007h		;593e   ; los 3 bits bajos
	inc a			;5940   ; + 1
	ld b,a			;5941   ; en B
	ld a,(de)			;5942   ; el byte
contacto_bit:		; rota hasta el bit
	rlca			;5943   ; rota
	djnz contacto_bit		;5944   ; las B veces
	and 001h		;5946   ; el bit
	jr z,$+40		;5948   ; sin contacto
	jr $+54		;594a   ; con contacto

; ----------------------------------------------------------------------
; DATOS tabla_contacto: 36 bytes: si hay contacto segun dy y dx
;   0x594c..0x5970  (36 bytes)
DATA_tabla_contacto:
	defb 0ffh,0feh,000h,000h,0ffh,0feh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 594c  ................
	defb 0ffh,0ffh,0c0h,000h,0ffh,0ffh,0fch,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0f0h	; 595c  ................
	defb 0ffh,0ffh,0ffh,0fch	; 596c

; ======================================================================
; CODIGO 0x5970..0x5a4a  (218 bytes)
; ======================================================================


caso_a:		; los casos 0, 1, 4 y 5 segun los signos de dx y dy
	ld a,h			;5970   ; dx negativo?
	add a,a			;5971   ; el signo
	jr nc,caso_a2		;5972   ; positivo
	ld a,l			;5974   ; dy negativo?
	add a,a			;5975   ; el signo
	jr nc,caso_1		;5976   ; positivo: el 1
	jr caso_5		;5978   ; negativo: el 5
caso_a2:		; dx positivo
	ld a,l			;597a   ; dy
	add a,a			;597b   ; el signo
	jr nc,caso_0		;597c   ; positivo: el 0
	jr caso_4		;597e   ; negativo: el 4
caso_b:		; los casos 8 a 11
	ld a,l			;5980   ; dy negativo?
	add a,a			;5981   ; el signo
	jr nc,caso_b2		;5982   ; positivo
	ld a,h			;5984   ; dx negativo?
	add a,a			;5985   ; el signo
	jr nc,caso_10		;5986   ; positivo: el 10
	jr caso_11		;5988   ; negativo: el 11
caso_b2:		; dy positivo
	ld a,h			;598a   ; dx
	add a,a			;598b   ; el signo
	jr nc,caso_6		;598c   ; positivo: el 6
	jr caso_7		;598e   ; negativo: el 7
caso_c:		; los casos 2 y 3
	ld a,h			;5990   ; dx
	add a,a			;5991   ; el signo
	jr nc,caso_3		;5992   ; positivo: el 3
	jr caso_2		;5994   ; negativo: el 2
caso_d:		; los casos 6 y 7
	ld a,l			;5996   ; dy
	add a,a			;5997   ; el signo
	jr nc,caso_8		;5998   ; positivo: el 8
	jr caso_9		;599a   ; negativo: el 9
caso_0:		; C = 0
	ld c,000h		;599c   ; el 0
	jr caso_haz		;599e   ; a hacerlo
caso_1:		; 1
	ld c,001h		;59a0   ; el 1
	jr caso_haz		;59a2   ; a hacerlo
caso_2:		; 2
	ld c,002h		;59a4   ; el 2
	jr caso_haz		;59a6   ; a hacerlo
caso_3:		; 3
	ld c,003h		;59a8   ; el 3
	jr caso_haz		;59aa   ; a hacerlo
caso_4:		; 4
	ld c,004h		;59ac   ; el 4
	jr caso_haz		;59ae   ; a hacerlo
caso_5:		; 5
	ld c,005h		;59b0   ; el 5
	jr caso_haz		;59b2   ; a hacerlo
caso_6:		; 6
	ld c,006h		;59b4   ; el 6
	jr caso_haz		;59b6   ; a hacerlo
caso_7:		; 7
	ld c,007h		;59b8   ; el 7
	jr caso_haz		;59ba   ; a hacerlo
caso_8:		; 8
	ld c,008h		;59bc   ; el 8
	jr caso_haz		;59be   ; a hacerlo
caso_9:		; 9
	ld c,009h		;59c0   ; el 9
	jr caso_haz		;59c2   ; a hacerlo
caso_10:		; 10
	ld c,00ah		;59c4   ; el 10
	jr caso_haz		;59c6   ; a hacerlo
caso_11:		; 11
	ld c,00bh		;59c8   ; el 11
caso_haz:		; el empujon del rival y las averias
	push bc			;59ca   ; el caso a salvo
	call choque_jugador		;59cb   ; el empujon y el jugador
	pop bc			;59ce   ; el caso
	jp averias		;59cf   ; las averias
choque_jugador:		; pide al rival el empujon C + 1 (+0x32) y lo que le pasa al jugador: 2 y 3 rebote, 8 se para casi, 9 en adelante media velocidad; los demas, el trompo (0xC412 = 1) con su sentido (tabla 0x5A4A) y su fuerza segun la velocidad (en BATTLE, solo rebote)
	ld a,(0d000h)		;59d2   ; cual
	and a			;59d5
	ld de,0c582h		;59d6   ; el +0x32 del primero
	jr z,L_59DE		;59d9
	ld de,0c5c2h		;59db   ; el del segundo
L_59DE:
	ld a,c			;59de   ; el empujon
	inc a			;59df
	ld (de),a			;59e0
	ld b,h			;59e1   ; B = dx
	ld a,c			;59e2
	cp 002h		;59e3   ; 2?
	jp z,rebote		;59e5
	cp 003h		;59e8   ; 3?
	jp z,rebote		;59ea
	cp 008h		;59ed   ; 8?
	jp z,choque_frente		;59ef
	cp 009h		;59f2   ; 9?
	jp z,media_velocidad		;59f4
	cp 00ah		;59f7   ; 10 u 11: media velocidad y sigue
	call nc,media_velocidad		;59f9
	ld a,c			;59fc
	ld hl,05a4ah		;59fd   ; el sentido del trompo
	call 0806bh		;5a00   ; -> carg2 suma_hl
	ld a,(hl)			;5a03
	ld (0c418h),a		;5a04   ; 0xC418
	call empuje_lado		;5a07   ; el empuje de lado
	ld a,(0c047h)		;5a0a   ; BATTLE?
	cp 003h		;5a0d
	jr c,trompo		;5a0f
	ld a,002h		;5a11   ; solo rebote
	ld (0c412h),a		;5a13   ; el trompo
	ret			;5a16
trompo:		; la fuerza: 0xC416 = (32 - min(velocidad, 31)) / 4 + 1 (mas lento, mas vueltas), 0xC43F = 0xC416 / 2 + 1, 0xC415 = 1, 0xC412 = 1 y el efecto 0x1D
	ld a,(0c115h)		;5a17   ; la velocidad
	cp 020h		;5a1a   ; 32 o mas?
	jr c,L_5A20		;5a1c   ; no: tal cual
	ld a,01fh		;5a1e   ; 31 como mucho
L_5A20:
	sub 020h		;5a20   ; 32 - ...
	neg		;5a22   ; ...en positivo
	rra			;5a24   ; ... / 4
	rra			;5a25
	and 007h		;5a26   ; de 0 a 7
	add a,001h		;5a28   ; + 1
	ld (0c416h),a		;5a2a   ; 0xC416
	sra a		;5a2d   ; / 2 + 1
	inc a			;5a2f
	ld (0c43fh),a		;5a30   ; 0xC43F
	ld a,001h		;5a33   ; 1...
	ld (0c415h),a		;5a35   ; 0xC415 = 1
	ld a,001h		;5a38   ; 1...
	ld (0c412h),a		;5a3a   ; 0xC412 = 1: trompo
	ld a,01dh		;5a3d   ; el chirrido
	jp 09003h		;5a3f   ; -> son2fm entrada_pide o son2 entrada_pide
negativo2:		; HL = -HL
	ld a,l			;5a42
	cpl			;5a43   ; complemento...
	ld l,a			;5a44   ; L
	ld a,h			;5a45   ; la alta...
	cpl			;5a46   ; ...complemento a 1
	ld h,a			;5a47   ; H
	inc hl			;5a48   ; ...+ 1
	ret			;5a49   ; y vuelve

; ----------------------------------------------------------------------
; DATOS sentido_trompo: 12 bytes: el sentido del trompo por caso
;   0x5a4a..0x5a56  (12 bytes)
DATA_sentido_trompo:
	defb 000h,001h,000h,000h,001h,000h,001h,000h,000h,000h,000h,001h	; 5a4a  ............

; ======================================================================
; CODIGO 0x5a56..0x5ab4  (94 bytes)
; ======================================================================


rebote:		; 0xC412 = 2
	ld a,002h		;5a56   ; 2...
	ld (0c412h),a		;5a58   ; el trompo
empuje_lado:		; 0xC434 = 6 y 0xC413 = velocidad x 64 hacia el lado de dx
	ld a,006h		;5a5b   ; 6 cuadros
	ld (0c434h),a		;5a5d   ; 0xC434
	ld a,(0c115h)		;5a60   ; la velocidad...
	ld l,a			;5a63   ; en HL
	ld h,000h		;5a64
	add hl,hl			;5a66   ; ...x 64
	add hl,hl			;5a67
	add hl,hl			;5a68
	add hl,hl			;5a69
	add hl,hl			;5a6a
	add hl,hl			;5a6b
	bit 7,b		;5a6c   ; dx positivo: en negativo
	call z,negativo2		;5a6e   ; en negativo
	ld (0c413h),hl		;5a71   ; 0xC413
	ret			;5a74   ; y vuelve
choque_frente:		; de frente: velocidad 5 (en BATTLE, 11 como mucho... o al menos)
	ld a,(0c115h)		;5a75   ; la velocidad (byte alto)
	ld a,005h		;5a78   ; 5
	ld (0c115h),a		;5a7a   ; la velocidad (byte alto)
	ld h,a			;5a7d
	ld a,(0c047h)		;5a7e   ; BATTLE?
	cp 003h		;5a81
	jp nz,revoluciones		;5a83
	ld a,h			;5a86   ; 11 o mas?
	cp 00bh		;5a87
	jp nc,revoluciones		;5a89
	ld a,00bh		;5a8c   ; 11
	ld (0c115h),a		;5a8e   ; la velocidad (byte alto)
	jp revoluciones		;5a91
media_velocidad:		; la velocidad / 2 (en BATTLE, al menos 8)
	ld hl,(0c114h)		;5a94   ; la velocidad...
	srl h		;5a97   ; .../ 2
	rr l		;5a99
	ld (0c114h),hl		;5a9b   ; la velocidad
	ld a,(0c047h)		;5a9e   ; BATTLE?
	cp 003h		;5aa1
	jp nz,revoluciones		;5aa3
	ld a,h			;5aa6   ; 8 o mas?
	cp 008h		;5aa7
	jp c,revoluciones		;5aa9
	ld a,008h		;5aac   ; 8
	ld (0c115h),a		;5aae   ; la velocidad (byte alto)
	jp revoluciones		;5ab1

; ----------------------------------------------------------------------
; DATOS resto: codigo que nadie llama: otra version del trompo con 0xC404
;   0x5ab4..0x5acd  (25 bytes)
DATA_5AB4:
	defb 03ah,004h,0c4h,0feh,080h,030h,006h,03eh,001h,006h,000h,018h,003h,0afh,006h,0ffh	; 5ab4  :....0.>........
	defb 032h,018h,0c4h,0cdh,05bh,05ah,0c3h,00ah,05ah	; 5ac4  2...[Z..Z

; ======================================================================
; CODIGO 0x5acd..0x5bdf  (274 bytes)
; ======================================================================


averias:		; con el trompo (casos 0-8), al azar (R): de 0 a 3 la suspension (0xC13C, una vez), de 4 a 6 el 0xC13B, la 7 el 0xC13D, la 8 el 0xC13E; casos 9-11, la mitad de las veces el aleron (0xC139, una vez)
	ld a,c			;5acd   ; 9 o mas?
	cp 009h		;5ace   ; 9 o mas?
	jr nc,averia_aleron		;5ad0   ; si: el aleron
	ld a,(0c412h)		;5ad2   ; trompo?
	dec a			;5ad5   ; 1?
	ret nz			;5ad6   ; no: nada
	ld a,r		;5ad7   ; R
	and 00fh		;5ad9   ; de 0 a 15
	cp 004h		;5adb   ; 0-3
	jr c,averia_susp		;5add   ; si: la suspension
	cp 007h		;5adf   ; 4-6
	jr c,averia_c13b		;5ae1   ; si: 0xC13B
	cp 008h		;5ae3   ; 7
	jr c,averia_c13d		;5ae5   ; si: 0xC13D
	cp 009h		;5ae7   ; 8
	jr c,averia_c13e		;5ae9   ; si: 0xC13E
	ret			;5aeb   ; del 9 al 15: nada
averia_susp:		; la suspension: 0xC13C = 1 y 0xC11F empeora con la tabla de la suspension
	ld hl,0c13ch		;5aec   ; ya rota?
	ld a,(hl)			;5aef
	and a			;5af0
	ret nz			;5af1
	inc (hl)			;5af2
	ld a,(0c355h)		;5af3   ; la suspension
	ld hl,022b3h		;5af6   ; su tabla
	call empeora		;5af9
	jr averia_ruido		;5afc
averia_aleron:		; la mitad de las veces: 0xC139 = 1, 0xC36C = 0xC000 y 0xC11F empeora con la del aleron
	ld a,r		;5afe   ; R
	rra			;5b00   ; R
	ret c			;5b01   ; la mitad: nada
	ld hl,0c139h		;5b02   ; ya roto?
	ld a,(hl)			;5b05   ; ya roto?
	and a			;5b06
	ret nz			;5b07
	inc (hl)			;5b08   ; se rompe
	ld hl,0c000h		;5b09   ; 0xC36C = 0xC000
	ld (0c36ch),hl		;5b0c   ; 0xC36C
	ld a,(0c357h)		;5b0f   ; el aleron
	ld hl,022c3h		;5b12   ; la tabla
	call empeora		;5b15   ; empeora
	jr averia_ruido		;5b18   ; el ruido
empeora:		; 0xC11F combinado (0x6A92) con la palabra A de la tabla HL
	call 08062h		;5b1a   ; -> carg2 palabra_tabla | la palabra de la tabla
	ex de,hl			;5b1d
	ld b,e			;5b1e
	ld hl,(0c11fh)		;5b1f   ; 0xC11F
	ld c,l			;5b22
	call resta_f		;5b23   ; se combinan
	ld l,c			;5b26
	ld (0c11fh),hl		;5b27   ; el nuevo
	ret			;5b2a
averia_c13b:		; 0xC13B + 1 hasta 3
	ld hl,0c13bh		;5b2b   ; 0xC13B
averia_sube:		; + 1 hasta 3
	ld a,(hl)			;5b2e   ; la averia
	inc a			;5b2f   ; + 1
	cp 004h		;5b30   ; 4?
	ret nc			;5b32   ; si: nada
	ld (hl),a			;5b33   ; + 1
averia_ruido:		; el efecto 0x16
	ld a,016h		;5b34   ; el efecto 0x16
	jp 09003h		;5b36   ; -> son2fm entrada_pide o son2 entrada_pide
averia_c13d:		; 0xC13D + 1 hasta 3
	ld hl,0c13dh		;5b39   ; 0xC13D
	jr averia_sube		;5b3c   ; a subirla
averia_c13e:		; 0xC13E - 1 sin bajar de 3
	ld hl,0c13eh		;5b3e   ; las marchas que funcionan
	ld a,(hl)			;5b41   ; cuantas
	cp 003h		;5b42   ; 3: no baja mas
	ret c			;5b44   ; si: nada
	dec (hl)			;5b45   ; una menos
	jr averia_ruido		;5b46   ; y el ruido
trompo_cuadro:		; el trompo de cada cuadro (0xC412 = 1): tras 0xC434 cuadros, empuje de lado, frena, gira la postura, gasta neumaticos y chirria; parado y de frente, se acaba. El rebote (2): el empuje de lado hasta que el jugador gira
	ld a,(0c412h)		;5b48   ; 0xC412
	dec a			;5b4b   ; 1?
	ret m			;5b4c   ; 0: nada
	jp nz,rebote_cuadro		;5b4d   ; el rebote
	ld hl,0c434h		;5b50   ; la espera
	ld a,(hl)			;5b53   ; cuantos quedan
	and a			;5b54   ; 0?
	jr z,trompo_sigue		;5b55   ; si: el trompo
	dec (hl)			;5b57   ; uno menos
	jp rebote_cuadro		;5b58   ; y el rebote
trompo_sigue:		; el trompo
	ld de,00030h		;5b5b   ; de 0x30 en 0x30
	call empuja		;5b5e   ; el empuje de lado
	call frena		;5b61   ; frena
	call gira		;5b64   ; gira
	call gasta_neumaticos		;5b67   ; gasta neumaticos
	call chirrido		;5b6a   ; el chirrido
	ld a,(0c115h)		;5b6d   ; parado?
	and a			;5b70   ; 0?
	ret nz			;5b71   ; no: sigue
	ld a,(0c405h)		;5b72   ; de frente?
	cp 005h		;5b75   ; menos de 5?
	ret nc			;5b77   ; no: sigue
	xor a			;5b78   ; se acabo
	ld (0c412h),a		;5b79   ; el trompo
	jp revoluciones		;5b7c   ; y las revoluciones
chirrido:		; cada 0xC43F cuadros el efecto 0x1D (cada vez mas espaciados)
	ld hl,0c43fh		;5b7f   ; la cuenta
	dec (hl)			;5b82
	ret nz			;5b83
	ld a,(0c416h)		;5b84   ; la fuerza del trompo...
	srl a		;5b87   ; .../ 2 + 1
	inc a			;5b89
	ld (hl),a			;5b8a
	ld a,01dh		;5b8b   ; el chirrido
	jp 09003h		;5b8d   ; -> son2fm entrada_pide o son2 entrada_pide
gasta_neumaticos:		; los cuatro neumaticos (0xC129-0xC130) + 16; al pasar de 65535, su desgaste (0xC135-0xC138) + 1
	ld hl,0c129h		;5b90   ; los neumaticos
	ld de,0c135h		;5b93   ; su desgaste
	ld b,004h		;5b96   ; 4
gasta_uno:		; uno
	ld a,010h		;5b98   ; + 16
	add a,(hl)			;5b9a
	ld (hl),a			;5b9b
	inc hl			;5b9c
	ld a,000h		;5b9d   ; con acarreo
	adc a,(hl)			;5b9f
	ld (hl),a			;5ba0
	call c,desgaste_mas		;5ba1   ; desgaste
	inc hl			;5ba4   ; el siguiente
	inc de			;5ba5
	djnz gasta_uno		;5ba6
	ret			;5ba8
gira:		; cada 0xC415 cuadros, la postura siguiente de la tabla de un sentido u otro (0xC418); cada 8 giros, mas lento
	ld hl,0c415h		;5ba9   ; la cuenta
	dec (hl)			;5bac   ; menos 1
	ret nz			;5bad   ; aun no
	ld de,0c416h		;5bae   ; la fuerza
	ld a,(de)			;5bb1   ; la fuerza
	ld (hl),a			;5bb2   ; la cuenta otra vez
	ld hl,0c43ah		;5bb3   ; 0xC43A
	inc (hl)			;5bb6   ; + 1
	ld a,(hl)			;5bb7   ; el valor
	and 007h		;5bb8   ; cada 8
	jr nz,gira_tabla		;5bba   ; no: la postura
	ld a,(de)			;5bbc   ; mas lento
	inc a			;5bbd   ; + 1...
	cp 008h		;5bbe   ; 8 o mas?
	jr nc,gira_pon		;5bc0   ; si: + 1
	inc a			;5bc2   ; ...+ 2
gira_pon:		; 0xC416
	ld (de),a			;5bc3   ; guardada
gira_tabla:		; la postura siguiente
	ld hl,05bdfh		;5bc4   ; un sentido
	ld a,(0c418h)		;5bc7   ; el sentido
	and a			;5bca   ; 0?
	jr nz,gira_postura		;5bcb   ; no: este
	ld hl,05be7h		;5bcd   ; el otro
gira_postura:		; la postura
	ld de,0c405h		;5bd0   ; la postura
	ld a,(de)			;5bd3   ; la de ahora
	cp 00ch		;5bd4   ; 12 o mas?
	jr c,gira_pon2		;5bd6   ; no: sigue
	xor a			;5bd8   ; 0
gira_pon2:		; 0xC405 = la siguiente
	call 0806bh		;5bd9   ; -> carg2 suma_hl
	ld a,(hl)			;5bdc
	ld (de),a			;5bdd
	ret			;5bde

; ----------------------------------------------------------------------
; DATOS giros: la postura siguiente en cada sentido (8 + 8)
;   0x5bdf..0x5bef  (16 bytes)
DATA_giros:
	defb 003h,003h,000h,005h,000h,006h,007h,004h,004h,000h,004h,000h,007h,003h,005h,006h	; 5bdf  ................

; ======================================================================
; CODIGO 0x5bef..0x5d60  (369 bytes)
; ======================================================================


frena:		; la velocidad (0xC114) - 0x80, sin bajar de 0
	ld hl,(0c114h)		;5bef   ; la velocidad
	ld de,00080h		;5bf2   ; 0x80
	and a			;5bf5   ; sin acarreo
	sbc hl,de		;5bf6   ; - 0x80
	jr nc,pon_velocidad_j		;5bf8   ; no baja de 0
	ld hl,00000h		;5bfa   ; a 0
pon_velocidad_j:		; 0xC114
	ld (0c114h),hl		;5bfd   ; la velocidad
	ret			;5c00   ; y vuelve
rebote_cuadro:		; el empuje de lado hasta que se gira hacia el o se acaba
	call gira_contra		;5c01   ; gira contra?
	jr c,rebote_fin		;5c04   ; se acaba
	ld de,00080h		;5c06   ; de 0x80 en 0x80
	call empuja		;5c09   ; empuja
	ret nc			;5c0c   ; aun no
rebote_fin:		; 0xC412 = 0
	xor a			;5c0d   ; 0...
	ld (0c412h),a		;5c0e   ; el trompo
	ret			;5c11   ; y vuelve
gira_contra:		; acarreo si el jugador gira contra el empuje (bit 2 o 3 recien pulsado, segun el signo de 0xC414)
	ld a,(0c007h)		;5c12   ; lo recien pulsado
	ld c,a			;5c15   ; guardado
	ld a,(0c414h)		;5c16   ; el sentido del empuje
	add a,a			;5c19   ; el signo
	jp c,gira_contra2		;5c1a   ; negativo: al reves
	ld a,c			;5c1d   ; la izquierda...
	and 004h		;5c1e   ; bit 2
	jr nz,sin_espera		;5c20   ; si: sin espera
	ld a,c			;5c22   ; la derecha: acarreo
	and 008h		;5c23   ; bit 3
	ret z			;5c25   ; no: sin acarreo
	scf			;5c26   ; acarreo
	ret			;5c27   ; y vuelve
gira_contra2:		; al reves
	ld a,c			;5c28   ; lo recien pulsado: derecha?
	and 008h		;5c29   ; bit 3
	jr nz,sin_espera		;5c2b   ; si: sin espera
	ld a,c			;5c2d   ; izquierda?
	and 004h		;5c2e   ; bit 2
	ret z			;5c30   ; no: sin acarreo
	scf			;5c31   ; acarreo
	ret			;5c32   ; y vuelve
sin_espera:		; 0xC434 = 0
	xor a			;5c33   ; 0...
	ld (0c434h),a		;5c34   ; ...0xC434
	ret			;5c37   ; y vuelve
empuja:		; el empuje de lado (0xC413) se gasta en DE y se suma al lado del jugador (0xC403/0xC404), entre 0 y 0xFF00; acarreo cuando se acaba
	ld hl,(0c413h)		;5c38   ; el empuje
	ld a,h			;5c3b
	or l			;5c3c   ; 0?
	scf			;5c3d   ; acarreo
	ret z			;5c3e   ; 0: acarreo
	bit 7,h		;5c3f   ; negativo?
	jr z,empuja_pos		;5c41   ; no: positivo
	add hl,de			;5c43   ; + DE
	jr c,empuje_fin		;5c44   ; pasa de 0: se acaba
	ld (0c413h),hl		;5c46   ; lo que queda
	ld de,(0c403h)		;5c49   ; el lado
	add hl,de			;5c4d   ; + el empuje
	jr c,pon_lado_j		;5c4e   ; por debajo de 0: 0
	ld hl,00000h		;5c50   ; 0
pon_lado_j:		; 0xC403
	ld (0c403h),hl		;5c53   ; el lado
	and a			;5c56   ; sin acarreo
	ret			;5c57   ; y vuelve
empuje_fin:		; 0 y acarreo
	ld hl,00000h		;5c58   ; 0...
	ld (0c413h),hl		;5c5b   ; ...el empuje
	scf			;5c5e   ; acarreo
	ret			;5c5f   ; y vuelve
empuja_pos:		; positivo: - DE
	and a			;5c60   ; positivo
	sbc hl,de		;5c61   ; - DE
	jr c,empuje_fin		;5c63   ; se acabo
	ld (0c413h),hl		;5c65   ; lo que queda
	ld de,(0c403h)		;5c68   ; el lado
	add hl,de			;5c6c   ; +
	jr nc,pon_lado_j2		;5c6d   ; por encima: 0xFF00
	ld hl,0ff00h		;5c6f   ; 0xFF00
pon_lado_j2:		; 0xC403
	ld (0c403h),hl		;5c72   ; el lado
	and a			;5c75   ; sin acarreo
	ret			;5c76   ; y vuelve
agarre:		; 0xC124 = el agarre: 0xC11F (o 0x8005/0x8004/0x8003 en curva con los neumaticos de ese lado gastados, 0xC137/0xC138) menos 1 o 2 segun 0xC449 y el tipo de neumatico (0xC352)
	ld hl,(0c11fh)		;5c77   ; 0xC11F
	ld a,(0c417h)		;5c7a   ; la curva (0xC417)
	and a			;5c7d
	jr z,agarre2		;5c7e
	ld c,a			;5c80
	ld hl,0c138h		;5c81   ; el desgaste...
	and a			;5c84
	ret z			;5c85
	jp p,L_5C8A		;5c86
	dec l			;5c89   ; ...del otro lado
L_5C8A:
	ld a,(hl)			;5c8a
	dec a			;5c8b
	ret m			;5c8c
	ld hl,08005h		;5c8d   ; gastado 1
	jr z,agarre2		;5c90
	ld hl,08004h		;5c92   ; 2
	dec a			;5c95
	jr z,agarre2		;5c96
	ld hl,08003h		;5c98   ; 3
agarre2:		; segun 0xC449 y el neumatico
	ld a,(0c449h)		;5c9b   ; el tiempo (seco o lluvia)
	cp 003h		;5c9e   ; 0xC449 = 3?
	jr z,agarre3		;5ca0
	ld a,(0c352h)		;5ca2   ; lluvia?
	and a			;5ca5
	jr z,pon_agarre		;5ca6
	ld a,l			;5ca8   ; - 2
	sub 002h		;5ca9
	jr pon_agarre		;5cab
agarre3:		; - 1 (lluvia) o - 2
	ld c,001h		;5cad   ; - 1...
	ld a,(0c352h)		;5caf   ; ...con lluvia
	and a			;5cb2
	jr nz,L_5CB7		;5cb3
	ld c,002h		;5cb5   ; - 2
L_5CB7:
	ld a,l			;5cb7
	sub c			;5cb8
	ld l,a			;5cb9
pon_agarre:		; 0xC124
	ld (0c124h),hl		;5cba   ; el agarre
	ret			;5cbd   ; y vuelve
gasolina:		; el consumo: 0xC419 += tabla por revoluciones (0xC11B: 0-2, 3, 4, 5, 6 en adelante) + motor (0xC1A3); al pasar de 65535, la gasolina (0xC41B) - 1 y su indicador
	ld a,(0c11bh)		;5cbe   ; las revoluciones
	ld h,a			;5cc1
	ld c,000h		;5cc2
	cp 003h		;5cc4   ; 0-2: 0
	jr c,L_5CDC		;5cc6
	ld c,001h		;5cc8   ; 3: 1
	cp 004h		;5cca
	jr c,L_5CDC		;5ccc
	ld c,002h		;5cce   ; 4: 2
	cp 005h		;5cd0
	jr c,L_5CDC		;5cd2
	ld c,004h		;5cd4   ; 5: 4
	cp 006h		;5cd6
	jr c,L_5CDC		;5cd8
	ld c,006h		;5cda   ; 6 o mas: 6
L_5CDC:
	ld a,(0c1a3h)		;5cdc   ; + el motor
	add a,c			;5cdf
	ld e,a			;5ce0
	call mult8x8		;5ce1   ; el consumo de la tabla
	ld de,(0c419h)		;5ce4   ; lo acumulado
	add hl,de			;5ce8
	ld (0c419h),hl		;5ce9
	ret nc			;5cec
	ld hl,0c41bh		;5ced   ; la gasolina
	ld a,(hl)			;5cf0
	and a			;5cf1
	ret z			;5cf2
	dec (hl)			;5cf3
	jp 01f3ch		;5cf4   ; -> carr3a indicador | el indicador
tira:		; con los neumaticos de un lado gastados (0xC135, 0xC136) y a 13 o mas, el coche tira hacia ese lado (al azar); con los dos, 0xC199 = el disparo 1
	xor a			;5cf7   ; 0xC199 = 0
	ld (0c199h),a		;5cf8   ; 0xC199 = 0
	ld a,(0c115h)		;5cfb   ; la velocidad
	cp 00dh		;5cfe   ; 13 o mas?
	ret c			;5d00   ; no: nada
	ld c,000h		;5d01   ; C = 0
	ld a,(0c136h)		;5d03   ; un lado
	and a			;5d06   ; gastado?
	jr z,L_5D0A		;5d07   ; no
	inc c			;5d09   ; + 1
L_5D0A:
	ld a,(0c135h)		;5d0a   ; el otro
	and a			;5d0d   ; gastado?
	jr z,tira_cual		;5d0e   ; no
	set 1,c		;5d10   ; + 2
tira_cual:		; 0: nada, 1: hacia un lado, 2: al otro, 3: los dos
	ld a,c			;5d12   ; nada
	and a			;5d13   ; 0?
	ret z			;5d14   ; nada
	dec a			;5d15   ; 1
	jr z,tira_izq		;5d16   ; si: hacia un lado
	dec a			;5d18   ; 2
	jr z,tira_dch		;5d19   ; si: al otro
	ld a,(0c008h)		;5d1b   ; los dos: el disparo 1...
	and 010h		;5d1e   ; el bit 4
	jr z,L_5D25		;5d20   ; no
	ld (0c199h),a		;5d22   ; 0xC199
L_5D25:
	ld a,r		;5d25   ; ...y un lado al azar
	ld hl,0c003h		;5d27   ; el contador de cuadros
	add a,(hl)			;5d2a   ; + R
	and 004h		;5d2b   ; el bit 2
	jr z,tira_izq		;5d2d   ; 0: hacia un lado
	jr tira_dch		;5d2f   ; 1: al otro
tira_izq:		; hacia un lado
	ld a,(0c136h)		;5d31   ; el desgaste de ese lado
	dec a			;5d34   ; - 1
	ret m			;5d35   ; 0: nada
	call tira_cuanto		;5d36   ; cuanto
	sbc hl,de		;5d39   ; -
	ret c			;5d3b   ; pasa de 0: nada
	ld (0c403h),hl		;5d3c   ; el lado
	ret			;5d3f   ; y vuelve
tira_dch:		; hacia el otro
	ld a,(0c135h)		;5d40   ; el del otro lado
	dec a			;5d43   ; - 1
	ret m			;5d44   ; 0: nada
	call tira_cuanto		;5d45   ; cuanto
	add hl,de			;5d48   ; +
	ret c			;5d49   ; pasa: nada
	ld (0c403h),hl		;5d4a   ; el lado
	ret			;5d4d   ; y vuelve
tira_cuanto:		; DE = byte al azar de la tabla del desgaste; HL = el lado
	ld hl,05d60h		;5d4e   ; la tabla del desgaste
	call 08062h		;5d51   ; -> carg2 palabra_tabla
	ld a,r		;5d54   ; R...
	and 03fh		;5d56   ; ...de 0 a 63
	call 0806bh		;5d58   ; -> carg2 suma_hl
	ex de,hl			;5d5b   ; DE = cuanto
	ld hl,(0c403h)		;5d5c   ; el lado
	ret			;5d5f

; ----------------------------------------------------------------------
; DATOS tablas_tira: 3 palabras por desgaste
;   0x5d60..0x5d66  (6 bytes)
DATA_tablas_tira:
	defb 080h,001h,080h,002h,000h,004h	; 5d60

; ======================================================================
; CODIGO 0x5d66..0x5e43  (221 bytes)
; ======================================================================


neumaticos:		; el desgaste de cada cuadro (con 0xC449 = 3, un cuadro si y otro no)
	ld a,(0c449h)		;5d66   ; lluvia?
	cp 003h		;5d69
	jr nz,neumaticos2		;5d6b
	ld a,(0c003h)		;5d6d   ; un cuadro si y otro no
	rra			;5d70
	ret c			;5d71
neumaticos2:		; traseros con el disparo 2, en curva, y todos cada 16 cuadros a 18 o mas
	call desgaste_traseros		;5d72   ; los traseros
	call desgaste_curva		;5d75   ; en curva
	call desgaste_todos		;5d78   ; todos
	ret			;5d7b   ; y vuelve
desgaste_todos:		; a 18 o mas, cada 16 cuadros, los cuatro + 1
	ld a,(0c114h)		;5d7c   ; la velocidad
	cp 012h		;5d7f
	ret c			;5d81
	ld a,(0c003h)		;5d82   ; cada 16 cuadros
	and 00fh		;5d85
	ret nz			;5d87
	ld bc,00401h		;5d88   ; 4 neumaticos, + 1
	ld hl,0c129h		;5d8b
	ld de,0c135h		;5d8e
	jr desgaste_suma		;5d91
desgaste_traseros:		; a 10 o mas y con el disparo 2, dos + 2
	ld a,(0c114h)		;5d93   ; la velocidad
	cp 00ah		;5d96   ; menos de 10: nada
	ret c			;5d98
	ld a,(0c008h)		;5d99   ; el disparo 2 (0xC008)
	and 020h		;5d9c   ; el disparo 2 (frenando)?
	ret z			;5d9e
	ld bc,00202h		;5d9f   ; 2 neumaticos, + 2
	ld hl,0c12dh		;5da2   ; los traseros
	ld de,0c137h		;5da5   ; su desgaste
desgaste_suma:		; + C a cada uno; al pasar, su desgaste
	ld a,(hl)			;5da8   ; + C
	add a,c			;5da9   ; + C
	ld (hl),a			;5daa   ; guardado
	inc l			;5dab   ; el byte alto
	ld a,000h		;5dac   ; con acarreo
	adc a,(hl)			;5dae   ; con acarreo
	call c,desgaste_mas		;5daf   ; desgaste
	inc l			;5db2   ; el siguiente
	inc e			;5db3   ; su desgaste
	djnz desgaste_suma		;5db4   ; los B
	ret			;5db6   ; y vuelve
desgaste_mas:		; su desgaste + 1 (hasta 3) y el neumatico vuelve a la cuenta de su dureza
	ld a,(de)			;5db7   ; el desgaste
	cp 003h		;5db8   ; 3?
	ret nc			;5dba   ; si: nada
	inc a			;5dbb   ; + 1
	ld (de),a			;5dbc   ; guardado
neumatico_nuevo:		; el neumatico (2 bytes) = la palabra de 0x2465[dureza]
	ex de,hl			;5dbd   ; HL = el neumatico
	push hl			;5dbe   ; a salvo
	ld hl,02465h		;5dbf   ; la tabla
	ld a,(0c353h)		;5dc2   ; la dureza
	call 08062h		;5dc5   ; -> carg2 palabra_tabla
	ld a,h			;5dc8   ; la parte alta
	ld (de),a			;5dc9   ; la parte alta
	dec e			;5dca   ; el byte bajo
	ld a,l			;5dcb   ; la baja
	ld (de),a			;5dcc   ; la baja
	inc e			;5dcd   ; el alto
	pop hl			;5dce   ; HL otra vez
	ex de,hl			;5dcf   ; y DE
	ret			;5dd0   ; y vuelve
neumaticos_nuevos:		; los cuatro
	ld hl,0c129h		;5dd1
	ld b,004h		;5dd4
neumatico_sig:		; uno
	call neumatico_nuevo		;5dd6
	djnz neumatico_sig		;5dd9
	ret			;5ddb
desgaste_curva:		; en curva (0xC417), segun cuanta y la velocidad (con lluvia, otra tabla)
	ld a,(0c417h)		;5ddc   ; la curva
	and a			;5ddf
	ret z			;5de0
	jp p,L_5DE6		;5de1   ; sin signo
	neg		;5de4
L_5DE6:
	ld hl,05e43h		;5de6   ; su factor
	call 0806bh		;5de9   ; -> carg2 suma_hl
	ld e,(hl)			;5dec
	ld c,000h		;5ded
	ld a,(0c352h)		;5def   ; lluvia?
	and a			;5df2
	jr z,L_5DF7		;5df3
	ld c,008h		;5df5   ; la otra mitad de la tabla
L_5DF7:
	ld a,(0c115h)		;5df7   ; + la velocidad
	add a,c			;5dfa
	ld hl,05e53h		;5dfb
	call 0806bh		;5dfe   ; -> carg2 suma_hl
	ld h,(hl)			;5e01   ; x el factor
	call mult8x8		;5e02
	ld b,h			;5e05   ; B = el desgaste...
	srl h		;5e06   ; ...C = la mitad
	ld c,h			;5e08
	ld a,(0c417h)		;5e09   ; hacia que lado
	add a,a			;5e0c
	jr c,desgaste_lados		;5e0d
	ld a,c			;5e0f   ; al reves
	ld c,b			;5e10
	ld b,a			;5e11
desgaste_lados:		; los traseros (0xC12D) con B y C, los delanteros (0xC129) con la mitad
	ld hl,0c12dh		;5e12   ; los traseros
	ld de,0c137h		;5e15
	call desgaste_par		;5e18
	srl b		;5e1b   ; la mitad
	srl c		;5e1d
	ld hl,0c129h		;5e1f   ; los delanteros
	ld de,0c135h		;5e22
desgaste_par:		; B al primero y C al segundo
	ld a,b			;5e25   ; B
	call desgaste_uno		;5e26   ; al primero
	ld a,c			;5e29   ; C, al segundo
desgaste_uno:		; + A; al pasar, su desgaste
	add a,(hl)			;5e2a   ; + A
	ld (hl),a			;5e2b   ; guardado
	inc l			;5e2c   ; el byte alto
	ld a,000h		;5e2d   ; con el acarreo
	adc a,(hl)			;5e2f   ; con acarreo
	ld (hl),a			;5e30   ; guardado
	call c,desgaste_mas		;5e31   ; desgaste + 1
	inc l			;5e34   ; el siguiente
	inc e			;5e35   ; su desgaste
	ret			;5e36   ; y vuelve
mult8x8:		; HL = H x E
	ld b,008h		;5e37   ; 8 bits
	ld d,000h		;5e39
	ld l,d			;5e3b
mult8_bit:		; uno
	add hl,hl			;5e3c
	jr nc,mult8_sig2		;5e3d
	add hl,de			;5e3f
mult8_sig2:		; sigue
	djnz mult8_bit		;5e40
	ret			;5e42

; ----------------------------------------------------------------------
; DATOS tablas_desgaste: factores por curva (0x5E43) y desgaste por velocidad,
;   con y sin lluvia (0x5E53)
;   0x5e43..0x5e8b  (72 bytes)
DATA_tablas_desgaste:
	defb 008h,00ch,010h,018h,020h,038h,030h,038h,040h,050h,060h,070h,080h,090h,0a0h,0b0h	; 5e43  .... 808@P`p....
	defb 000h,000h,000h,001h,001h,002h,003h,004h,005h,006h,007h,009h,00ah,00bh,00dh,010h	; 5e53  ................
	defb 012h,014h,016h,019h,01bh,01eh,021h,024h,027h,02ah,02dh,031h,034h,038h,03ch,040h	; 5e63  ......!$'*-148<@
	defb 044h,048h,04ch,051h,055h,059h,05eh,064h,068h,06dh,072h,079h,07ch,082h,088h,090h	; 5e73  DHLQUY^dhmry|...
	defb 096h,09ch,0a4h,0a9h,0b0h,0b8h,0c0h,0c4h	; 5e83  ........

; ======================================================================
; CODIGO 0x5e8b..0x5fb6  (299 bytes)
; ======================================================================


meta:		; acabada la carrera (0xC420 = 1): el coche va a su linea de la meta y a los 60 cuadros (o al llegar) se para todo (0xC420 = 2: resultados); el efecto 0x1C al principio
	ld a,(0c420h)		;5e8b   ; acabada?
	and a			;5e8e
	ret z			;5e8f
	call meta_linea		;5e90   ; llega?
	jr c,meta_fin		;5e93
	ld hl,0c19ch		;5e95   ; la cuenta
	ld a,(hl)			;5e98
	inc (hl)			;5e99
	cp 03ch		;5e9a   ; 60?
	jr z,meta_fin		;5e9c
	and a			;5e9e   ; el primer cuadro...
	ret nz			;5e9f
	ld a,01ch		;5ea0   ; ...el efecto 0x1C
	jp 09003h		;5ea2   ; -> son2fm entrada_pide o son2 entrada_pide
meta_fin:		; 0xC402 = 0xE0, 0xC19A = 15, 0xC446 = 1 si el otro MSX acabo (0xC1E0 = 15), 0xC420 = 2
	ld a,0e0h		;5ea5   ; 0xC402 = 0xE0
	ld (0c402h),a		;5ea7
	ld a,00fh		;5eaa   ; 0xC19A = 15
	ld (0c19ah),a		;5eac
	ld a,(0c1e0h)		;5eaf   ; el otro MSX
	cp 00fh		;5eb2
	ld a,000h		;5eb4
	jr nz,L_5EB9		;5eb6
	inc a			;5eb8
L_5EB9:
	ld (0c446h),a		;5eb9
	ld a,002h		;5ebc   ; a los resultados
	ld (0c420h),a		;5ebe   ; la carrera acabada?
	ret			;5ec1
battle_fin:		; en BATTLE: si el otro ha acabado (0xC1E0 >= 14), se cruzan los tiempos y acarreo
	ld a,(0c1e0h)		;5ec2   ; el otro
	cp 00eh		;5ec5
	jr nc,L_5ECB		;5ec7
	and a			;5ec9   ; aun no
	ret			;5eca
L_5ECB:
	call cable_tiempos		;5ecb   ; los tiempos
	scf			;5ece
	ret			;5ecf
meta_linea:		; la linea del coche (0xC402) = 0x40 + tabla 0x5FB7 por lo que queda para la meta (0x38 - posicion x 4 / 256), y su tamano; acarreo al pasarla
	ld hl,(0c111h)		;5ed0   ; la posicion...
	add hl,hl			;5ed3   ; ...x 4
	add hl,hl			;5ed4
	ld a,038h		;5ed5   ; lo que queda
	sub h			;5ed7   ; - lo recorrido
	ret c			;5ed8   ; pasada
	add a,a			;5ed9   ; x 2
	ld de,05fb7h		;5eda   ; la tabla
	call 08070h		;5edd   ; -> carg2 suma_de
	ld a,(de)			;5ee0   ; el byte
	add a,040h		;5ee1   ; + 0x40
	ld (0c402h),a		;5ee3   ; la linea
	call tamano_coche		;5ee6   ; el tamano
	xor a			;5ee9   ; sin acarreo
	ret			;5eea   ; y vuelve
tamano_coche:		; la postura (0xC405) = 8-11 segun la linea (0xC402): mas pequeno mas arriba
	ld a,(0c402h)		;5eeb   ; la linea
	call tamano_linea		;5eee   ; el tamano
	ld a,b			;5ef1   ; el tamano
	ld (0c405h),a		;5ef2   ; la postura
	ret			;5ef5   ; y vuelve
tamano_linea:		; B = nada (>= 0x70), 8 (>= 0x60), 9 (>= 0x54), 10 (>= 0x48) u 11
	cp 070h		;5ef6   ; muy abajo: nada
	ret nc			;5ef8   ; si
	ld b,008h		;5ef9   ; 8
	cp 060h		;5efb   ; 0x60 o mas?
	ret nc			;5efd   ; si
	ld b,009h		;5efe   ; 9
	cp 054h		;5f00   ; 0x54 o mas?
	ret nc			;5f02   ; si
	ld b,00ah		;5f03   ; 10
	cp 048h		;5f05   ; 0x48 o mas?
	ret nc			;5f07   ; si
	ld b,00bh		;5f08   ; 11
	ret			;5f0a   ; y vuelve
linea_salida:		; la raya de salida: se acerca y se pinta; al llegar a 59, se acaba
	call salida_acerca		;5f0b   ; se acerca
	call salida_pinta		;5f0e   ; se pinta
	ld a,(0c425h)		;5f11   ; 59?
	cp 03bh		;5f14   ; 59?
	ret c			;5f16   ; no: sigue
	xor a			;5f17   ; se acabo
	ld (0c423h),a		;5f18   ; 0xC423 = 0
	ld (0c425h),a		;5f1b   ; 0xC425 = 0
	ret			;5f1e   ; y vuelve
salida_acerca:		; con la raya en marcha (0xC423): 0xC426-0xC428 += velocidad; 0xC425 = (0xC427 x 32) / 256, hasta 59. Si no, empieza al llegar al tramo 0xC429
	ld a,(0c423h)		;5f1f   ; en marcha?
	and a			;5f22   ; 0?
	jr z,salida_empieza		;5f23   ; no: a ver si empieza
	ld hl,(0c114h)		;5f25   ; la velocidad
	ld de,(0c426h)		;5f28   ; + lo recorrido
	add hl,de			;5f2c   ; sumado
	ld (0c426h),hl		;5f2d   ; guardado
	ld hl,0c428h		;5f30   ; el byte alto
	jr nc,L_5F36		;5f33   ; sin acarreo
	inc (hl)			;5f35   ; + 1
L_5F36:
	ld hl,(0c427h)		;5f36   ; lo recorrido...
	add hl,hl			;5f39   ; ...x 32
	add hl,hl			;5f3a
	add hl,hl			;5f3b
	add hl,hl			;5f3c
	add hl,hl			;5f3d
	ld a,h			;5f3e   ; la alta
	cp 03bh		;5f3f   ; 59 como mucho
	jr c,salida_pon		;5f41   ; vale
	ld a,03bh		;5f43   ; 59
salida_pon:		; 0xC425
	ld (0c425h),a		;5f45   ; guardado
	ret			;5f48   ; y vuelve
salida_empieza:		; en el tramo 0xC429: en marcha, desde 0x48 + 0xC111
	ld hl,(0c429h)		;5f49   ; el tramo de la raya
	ld de,(0c112h)		;5f4c   ; el del jugador
	and a			;5f50   ; sin acarreo
	sbc hl,de		;5f51   ; el mismo?
	ret nz			;5f53   ; no: nada
	ld a,001h		;5f54   ; en marcha
	ld (0c423h),a		;5f56   ; 0xC423 = 1
	xor a			;5f59   ; 0...
	ld (0c426h),a		;5f5a   ; ...0xC426
	ld hl,(0c111h)		;5f5d   ; el punto del tramo
	ld h,000h		;5f60   ; la baja
	ld de,00048h		;5f62   ; + 0x48
	add hl,de			;5f65   ; sumado
	ld (0c427h),hl		;5f66   ; 0xC427
	ret			;5f69   ; y vuelve
salida_pinta:		; si 0xC425 ha cambiado: borra la de antes (color 6) y pinta la nueva (color 11) con rayas de la tabla 0x5FB6
	ld a,(0c425h)		;5f6a   ; el paso
	and a			;5f6d   ; 0?
	ret z			;5f6e   ; si: nada
	ld hl,0c424h		;5f6f   ; el de antes
	cp (hl)			;5f72   ; el mismo?
	ret z			;5f73   ; si: nada
	ld c,(hl)			;5f74   ; el de antes en C
	ld (hl),a			;5f75   ; se guarda
	call salida_borra		;5f76   ; borra la de antes
	ld a,(0c425h)		;5f79   ; el nuevo
	cp 03bh		;5f7c   ; 59: no se pinta
	ret nc			;5f7e   ; si: nada
	ld c,00bh		;5f7f   ; color 11
	jr salida_rayas		;5f81   ; a pintarla
salida_borra:		; color 6 (si habia una)
	ld a,c			;5f83   ; la de antes
	and a			;5f84   ; 0?
	ret z			;5f85   ; si: nada
	ld c,006h		;5f86   ; color 6
salida_rayas:		; las rayas del paso A: B rayas desde la linea 0x40 + E, con x y largo de la tabla 0x602E
	dec a			;5f88   ; n - 1
	ld hl,05fb6h		;5f89   ; la tabla
	call 08062h		;5f8c   ; -> carg2 palabra_tabla
	ld b,l			;5f8f   ; B = cuantas, E = desde
	ld e,h			;5f90   ; E = desde
	ld h,000h		;5f91
	ld d,h			;5f93   ; DE = desde
	ld hl,0602eh		;5f94   ; las x
	add hl,de			;5f97   ; + desde
	push hl			;5f98   ; a IX
	pop ix		;5f99   ; en IX
	ld a,e			;5f9b   ; la linea...
	add a,040h		;5f9c   ; la linea
	ld l,a			;5f9e   ; ...+ 0x40
salida_raya:		; una raya horizontal de la x (IX) y el largo (IX + 0x40)
	push bc			;5f9f   ; a salvo
	push hl			;5fa0   ; la linea a salvo
	ld h,(ix+000h)		;5fa1   ; la x
	ld b,(ix+040h)		;5fa4   ; el largo
	push ix		;5fa7   ; a salvo
	call 081c5h		;5fa9   ; -> carg2 raya_h | raya_h
	pop ix		;5fac   ; IX otra vez
	inc ix		;5fae   ; la siguiente
	pop hl			;5fb0   ; la linea
	inc l			;5fb1   ; la linea siguiente
	pop bc			;5fb2   ; la cuenta
	djnz salida_raya		;5fb3   ; las demas
	ret			;5fb5   ; y vuelve

; ----------------------------------------------------------------------
; DATOS tablas_salida: las rayas de la salida por paso (0x5FB6), las lineas de
;   la meta (0x5FB7) y las x y largos (0x602E, 0x606E)
;   0x5fb6..0x60ae  (248 bytes)
DATA_tablas_salida:
	defb 001h,005h,001h,005h,001h,005h,001h,005h,001h,006h,001h,006h,001h,006h,001h,006h	; 5fb6  ................
	defb 001h,007h,001h,007h,001h,007h,001h,007h,001h,008h,001h,008h,001h,009h,001h,009h	; 5fc6  ................
	defb 001h,00ah,001h,00ah,001h,00bh,001h,00bh,001h,00ch,001h,00ch,001h,00dh,001h,00dh	; 5fd6  ................
	defb 001h,00eh,001h,00eh,001h,00fh,001h,00fh,001h,010h,001h,010h,001h,011h,001h,011h	; 5fe6  ................
	defb 001h,012h,001h,012h,001h,013h,001h,013h,002h,014h,002h,015h,002h,016h,002h,017h	; 5ff6  ................
	defb 002h,018h,002h,019h,002h,01ah,001h,01bh,003h,01ch,003h,01dh,003h,01eh,003h,01fh	; 6006  ................
	defb 003h,020h,003h,022h,003h,024h,003h,026h,004h,028h,004h,02ah,004h,02ch,004h,02eh	; 6016  . .".$.&.(.*.,..
	defb 004h,030h,004h,035h,004h,03ch,040h,001h,081h,07fh,07dh,07ch,07ah,079h,077h,076h	; 6026  .0.5.<@...}|zywv
	defb 074h,073h,071h,06fh,06eh,06ch,06bh,069h,068h,066h,065h,063h,062h,060h,05eh,05dh	; 6036  tsqonlkihfecb`^]
	defb 05bh,05ah,058h,057h,055h,054h,052h,051h,04fh,04dh,04ch,04ah,049h,047h,046h,044h	; 6046  [ZXWUTRQOMLJIGFD
	defb 043h,041h,040h,03eh,03ch,03bh,039h,038h,036h,035h,033h,032h,030h,02fh,02dh,02bh	; 6056  CA@><.9865320/-+
	defb 02ah,028h,027h,025h,024h,022h,021h,01fh,006h,008h,00bh,00eh,011h,014h,017h,01ah	; 6066  *('%$"!.........
	defb 01dh,020h,023h,026h,029h,02ch,02fh,032h,035h,038h,03bh,03eh,041h,044h,046h,049h	; 6076  . #&),/258.>ADFI
	defb 04ch,04fh,052h,055h,058h,05bh,05eh,061h,064h,067h,06ah,06dh,070h,073h,076h,079h	; 6086  LORUX[^adgjmpsvy
	defb 07ch,07fh,082h,084h,087h,08ah,08dh,090h,093h,096h,099h,09ch,09fh,0a2h,0a5h,0a8h	; 6096  |...............
	defb 0abh,0aeh,0b1h,0b4h,0b7h,0bah,0bdh,0c0h	; 60a6  ........

; ======================================================================
; CODIGO 0x60ae..0x6244  (406 bytes)
; ======================================================================


rival_cerca:		; 0xC051/0xC052 = lo que los rivales estan de lado respecto al jugador (0x80 sin rival); 0xC053 = el del mas cercano y 0xC054 = lo que ha cambiado
	ld a,(0c550h)		;60ae   ; el primero
	call rival_lado		;60b1   ; de lado
	ld (0c051h),a		;60b4   ; 0xC051
	ld a,(0c590h)		;60b7   ; el segundo
	call rival_lado		;60ba   ; de lado
	ld (0c052h),a		;60bd   ; 0xC052
	ld hl,(0c051h)		;60c0   ; los dos
	ld a,l			;60c3   ; |el primero|
	and a			;60c4   ; el signo
	jp p,L_60CA		;60c5   ; positivo
	neg		;60c8   ; sin signo
L_60CA:
	ld l,a			;60ca   ; L
	ld a,h			;60cb   ; |el segundo|
	and a			;60cc   ; el signo
	jp p,L_60D2		;60cd   ; positivo
	neg		;60d0   ; sin signo
L_60D2:
	ld h,a			;60d2   ; H
	cp l			;60d3   ; cual es menor
	ld a,(0c052h)		;60d4   ; el segundo
	jr c,pon_cerca		;60d7   ; si: el segundo
	ld a,(0c051h)		;60d9   ; el primero
pon_cerca:		; 0xC053 = A y 0xC054 = A - el de antes
	ld hl,0c053h		;60dc   ; el de antes
	ld c,(hl)			;60df   ; el de antes
	ld (hl),a			;60e0   ; el nuevo
	sub c			;60e1   ; la diferencia
	inc l			;60e2   ; el siguiente
	ld (hl),a			;60e3   ; 0xC054
	ret			;60e4   ; y vuelve
rival_lado:		; con el rival, (su +0x1F x 8) / 256 - 4; sin el, 0x80
	and a			;60e5   ; hay rival?
	jr z,sin_rival		;60e6   ; no: 0x80
	ld hl,(0c56fh)		;60e8   ; +0x1F
	add hl,hl			;60eb   ; x 8
	add hl,hl			;60ec
	add hl,hl			;60ed
	ld a,h			;60ee   ; la alta
	sub 004h		;60ef   ; - 4
	ret			;60f1   ; y vuelve
sin_rival:		; 0x80
	ld a,080h		;60f2   ; 0x80
	ret			;60f4   ; y vuelve
jugador_cuadro:		; el coche del jugador cada cuadro: acabada la carrera, solo la meta; antes de la salida, el motor en vacio; en carrera, todo lo demas
	ld a,(0c420h)		;60f5   ; acabada?
	and a			;60f8   ; 0?
	jp nz,camara		;60f9   ; no: solo la camara
	ld a,(0c02ch)		;60fc   ; en marcha?
	and a			;60ff   ; 0?
	jr z,antes_salida		;6100   ; si: antes de la salida
	ld hl,(0c11ah)		;6102   ; las revoluciones de antes (0xC11A a 0xC037)
	ld (0c037h),hl		;6105   ; a 0xC037
	call curva_tramo		;6108   ; la curva del tramo
	call agarre		;610b   ; el agarre
	call tira		;610e   ; el desgaste que tira de lado
	call gasolina		;6111   ; la gasolina
	call cambio		;6114   ; el cambio
	call trompo_cuadro		;6117   ; el trompo
	call acelera		;611a   ; el acelerador
	call freno		;611d   ; el freno
	call volante		;6120   ; el volante
	call empuje_curva		;6123   ; la curva empuja hacia fuera
	call fuera_pista		;6126   ; fuera de la pista
	call camara		;6129
	call pasado		;612c   ; el motor pasado de vueltas
	call c410		;612f
	call velocidad_j		;6132
	call postura		;6135
	call neumaticos		;6138   ; los neumaticos
	call aguja_suave		;613b
	call ruido_pista		;613e
	ret			;6141   ; y vuelve
antes_salida:		; antes de la salida: el motor en vacio
	call camara		;6142   ; la camara
	call vacio		;6145   ; el motor en vacio
	jp aguja_suave		;6148   ; y la aguja
vacio:		; con el disparo 1 (o sin mando, de 32 en 32 cuadros) las revoluciones (0xC11A) suben 0x190 hasta 0x32C8; si no, bajan hasta 0x320
	ld hl,(0c11ah)		;614b   ; las revoluciones
	ld de,00190h		;614e   ; el paso
	ld a,(0c059h)		;6151   ; sin mando (la demostracion)?
	and a			;6154   ; 0?
	jr z,vacio_mando		;6155   ; si: con el mando
	ld a,(0c003h)		;6157   ; 20 de cada 32 cuadros acelera
	and 01fh		;615a   ; de 0 a 31
	cp 014h		;615c   ; menos de 20?
	jr c,vacio_sube		;615e   ; si: sube
	jr vacio_baja		;6160   ; no: baja
vacio_mando:		; el disparo 1
	ld a,(0c008h)		;6162   ; 0xC008
	and 010h		;6165   ; el bit 4
	jr z,vacio_baja		;6167   ; no: baja
vacio_sube:		; + 0x190 hasta 0x32C8
	add hl,de			;6169   ; + 0x190
	ld de,032c8h		;616a   ; el tope
	call 017e3h		;616d   ; -> carr3a compara
	ret nc			;6170   ; pasado: nada
pon_revol:		; 0xC11A y 0xC410 = 0xC411 = 3
	ld (0c11ah),hl		;6171   ; las revoluciones
	jp c410_3		;6174   ; 0xC410 = 0xC411 = 3
vacio_baja:		; - 0x190 hasta 0x320
	sbc hl,de		;6177   ; - 0x190
	ld de,00320h		;6179   ; 0x320
	call 017e3h		;617c   ; -> carr3a compara
	ret c			;617f   ; por encima: ya
	jr pon_revol		;6180   ; a guardarlas
ruido_pista:		; el turbo y, fuera de la pista (0xC055), el ruido 0x1A o 0x1B cada tanto camino recorrido
	call turbo		;6182   ; el turbo
	ld a,(0c055h)		;6185   ; fuera de la pista?
	and a			;6188   ; 0?
	ret z			;6189   ; si: nada
	ld hl,(0c114h)		;618a   ; la velocidad x 16 (sin pasar de 0xFFFF)
	add hl,hl			;618d   ; x 2
	add hl,hl			;618e   ; x 4
	add hl,hl			;618f   ; x 8
	jr nc,L_6195		;6190   ; sin pasarse
	ld hl,0ffffh		;6192   ; el tope
L_6195:
	add hl,hl			;6195   ; x 16
	jr nc,L_619B		;6196   ; sin pasarse
	ld hl,0ffffh		;6198   ; el tope
L_619B:
	ld de,(0c438h)		;619b   ; lo acumulado
	add hl,de			;619f   ; sumado
	ld (0c438h),hl		;61a0   ; guardado
	ret nc			;61a3   ; sin dar la vuelta: nada
	ld a,(0c055h)		;61a4   ; cuanto fuera
	cp 003h		;61a7   ; 3 o mas?
	ld a,01ah		;61a9   ; 0x1A...
	jr c,L_61AF		;61ab   ; no: 0x1A
	ld a,01bh		;61ad   ; ...o 0x1B
L_61AF:
	jp 09003h		;61af   ; -> son2fm entrada_pide o son2 entrada_pide
turbo:		; con 0xC351 (motor turbo): el efecto 0x17 al pasar de 0x1770 revoluciones y el 0x18 al bajar de 0x9C4
	ld a,(0c351h)		;61b2   ; turbo?
	and a			;61b5   ; sin turbo: nada
	ret z			;61b6
	ld hl,0c43bh		;61b7   ; ya sonando?
	ld a,(hl)			;61ba   ; sonando?
	and a			;61bb
	jr nz,turbo_baja		;61bc
	ld hl,(0c11ah)		;61be   ; las revoluciones
	ld de,01770h		;61c1   ; 0x1770
	call 017e3h		;61c4   ; -> carr3a compara
	ret c			;61c7   ; por debajo: nada
	ld a,001h		;61c8   ; 0xC43B = 1
	ld (0c43bh),a		;61ca   ; 0xC43B = 1
	ld a,017h		;61cd   ; el efecto 0x17
	jp 09003h		;61cf   ; -> son2fm entrada_pide o son2 entrada_pide
turbo_baja:		; al bajar de 0x9C4: 0xC43B = 0 y el efecto 0x18
	ld hl,(0c11ah)		;61d2   ; las revoluciones
	ld de,009c4h		;61d5   ; 0x9C4
	call 017e3h		;61d8   ; -> carr3a compara
	ret nc			;61db   ; aun por encima
	xor a			;61dc   ; 0xC43B = 0
	ld (0c43bh),a		;61dd
	ld a,018h		;61e0   ; el efecto 0x18
	jp 09003h		;61e2   ; -> son2fm entrada_pide o son2 entrada_pide
pasado:		; el motor pasado de vueltas: entre 0x36B0 y 0x4650, cada 4 cuadros 0xC133 + 1 y al dar la vuelta la averia del motor (0xC13D) + 1 hasta 3; por encima, 0x4650
	ld hl,(0c11ah)		;61e5   ; las revoluciones
	ld de,036b0h		;61e8   ; 0x36B0
	call 017e3h		;61eb   ; -> carr3a compara
	ret c			;61ee   ; por debajo: nada
	ld de,04650h		;61ef   ; el tope
	call 017e3h		;61f2   ; -> carr3a compara
	jr nc,pon_tope		;61f5   ; pasado del tope
	ld a,(0c003h)		;61f7   ; cada 4 cuadros
	and 003h		;61fa   ; cada 4
	ret nz			;61fc   ; no toca
	ld hl,0c133h		;61fd   ; la cuenta
	inc (hl)			;6200   ; + 1
	ret nz			;6201   ; aun no da la vuelta
	xor a			;6202
	ld (0c133h),a		;6203
	ld hl,0c13dh		;6206   ; la averia del motor
	ld a,(hl)			;6209   ; la averia
	cp 003h		;620a   ; 3?
	ret nc			;620c   ; 3: ya
	inc (hl)			;620d   ; + 1
	ret			;620e   ; y vuelve
pon_tope:		; 0x4650
	ld hl,04650h		;620f   ; el tope
	ld (0c11ah),hl		;6212   ; las revoluciones
	ret			;6215   ; y vuelve
postura:		; la postura del coche (0xC405) segun el volante (0xC40B, tabla 0x6244); recto y con un evento de la pista (0xC196 2-3 o 5-7), la 0x0C o la 0x0D
	ld a,(0c412h)		;6216   ; en trompo, nada
	dec a			;6219   ; 1?
	ret z			;621a   ; si: nada
	ld a,(0c40bh)		;621b   ; el volante
	ld hl,06244h		;621e   ; la tabla
	call 0806bh		;6221   ; -> carg2 suma_hl
	ld a,(hl)			;6224   ; la postura
	ld (0c405h),a		;6225   ; la postura del coche
	and a			;6228   ; recto?
	ret nz			;6229   ; no: ya esta
	ld a,(0c196h)		;622a   ; el evento
	sub 002h		;622d   ; 2-3?
	cp 002h		;622f   ; 0 o 1?
	jr c,postura_c		;6231   ; si: la 0x0C
	sub 003h		;6233   ; 5-7?
	cp 003h		;6235   ; 0 a 2?
	ret nc			;6237   ; no: nada
	ld a,00dh		;6238   ; 0x0D
	ld (0c405h),a		;623a   ; la postura del coche
	ret			;623d   ; y vuelve
postura_c:		; 0x0C
	ld a,00ch		;623e   ; 0x0C
	ld (0c405h),a		;6240   ; la postura del coche
	ret			;6243   ; y vuelve

; ----------------------------------------------------------------------
; DATOS posturas: la postura por posicion del volante (16)
;   0x6244..0x6254  (16 bytes)
DATA_posturas:
	defb 003h,003h,003h,001h,001h,001h,000h,000h,000h,000h,002h,002h,002h,004h,004h,004h	; 6244  ................

; ======================================================================
; CODIGO 0x6254..0x6443  (495 bytes)
; ======================================================================


c410:		; con 0xC410: con el disparo 1 cuenta 0xC411 de 3 en 3 y baja 0xC410; sin el, las revoluciones a 0x320
	ld hl,0c410h		;6254   ; 0xC410
	ld a,(hl)			;6257   ; el valor
	and a			;6258   ; 0?
	ret z			;6259   ; 0: nada
	ld a,(0c008h)		;625a   ; el disparo 1
	and 010h		;625d   ; el bit 4
	jr z,L_6269		;625f   ; no: las revoluciones
	inc l			;6261   ; 0xC411 - 1
	dec (hl)			;6262   ; - 1
	ret nz			;6263   ; aun no
	ld (hl),003h		;6264   ; otra vez 3...
	dec l			;6266   ; 0xC410
	dec (hl)			;6267   ; ...y 0xC410 - 1
	ret			;6268   ; y vuelve
L_6269:
	ld hl,(0c11ah)		;6269   ; las revoluciones
	ld de,00320h		;626c   ; 0x320
	call 017e3h		;626f   ; -> carr3a compara
	ret z			;6272   ; iguales: nada
	ld (0c11ah),de		;6273   ; las revoluciones
	ret			;6277   ; y vuelve
fuera_pista:		; segun lo lejos del centro (0xC404) se sale de la pista (0xC055 = 0-3): a 10 o mas de velocidad, desgasta neumaticos y suspension y frena
	ld a,(0c412h)		;6278   ; en trompo, nada
	dec a			;627b   ; 1?
	ret z			;627c   ; si: nada
	call cuanto_fuera		;627d   ; cuanto fuera
	ld a,c			;6280   ; / 2
	inc a			;6281   ; + 1
	srl a		;6282   ; / 2
	ld (0c055h),a		;6284   ; 0xC055
	ret z			;6287   ; 0: nada
	ld a,(0c115h)		;6288   ; la velocidad
	cp 00ah		;628b   ; menos de 10?
	ret c			;628d   ; si: nada
	ld a,c			;628e   ; fuera de verdad?
	cp 003h		;628f   ; menos de 3?
	ret c			;6291   ; si: nada
	cp 005h		;6292   ; mucho?
	jr nc,muy_fuera		;6294   ; si
	call desgasta_lado		;6296   ; neumaticos de ese lado
	call susp8		;6299   ; la suspension
	ld de,00030h		;629c   ; frena 0x30
frena_hasta:		; la velocidad - DE, sin bajar de 0x300
	push de			;629f   ; DE
	ld hl,(0c114h)		;62a0   ; la velocidad
	ld de,00300h		;62a3   ; 0x300
	call 017e3h		;62a6   ; -> carr3a compara
	pop de			;62a9   ; DE otra vez
	ret c			;62aa   ; ya por debajo: nada
	sbc hl,de		;62ab   ; - DE
	jr nc,pon_vel		;62ad   ; sin pasar de 0
	ld hl,00000h		;62af   ; a 0
pon_vel:		; 0xC114 y 0x6764
	ld (0c114h),hl		;62b2   ; la velocidad
	jp revoluciones		;62b5   ; y las revoluciones
desgasta_lado:		; a 15 o mas: los neumaticos del lado de fuera + (suspension x 2 + 6)
	ld a,(0c115h)		;62b8   ; la velocidad
	cp 00fh		;62bb
	ret c			;62bd
	ld a,(0c404h)		;62be   ; de que lado
	cp 080h		;62c1
	ld hl,0c129h		;62c3   ; los de un lado
	ld de,0c135h		;62c6
	jr nc,L_62CE		;62c9
	inc e			;62cb   ; los del otro
	inc l			;62cc
	inc l			;62cd
L_62CE:
	ld b,002h		;62ce   ; 2
	ld a,(0c355h)		;62d0   ; la suspension
	add a,a			;62d3
	add a,006h		;62d4
	ld c,a			;62d6
desgasta_uno:		; uno
	ld a,c			;62d7   ; + C
	add a,(hl)			;62d8
	ld (hl),a			;62d9
	inc l			;62da
	ld a,000h		;62db   ; con el acarreo
	adc a,(hl)			;62dd
	ld (hl),a			;62de
	call c,desgaste_mas		;62df   ; desgaste
	inc l			;62e2   ; el siguiente de este lado
	inc l			;62e3
	inc l			;62e4
	inc e			;62e5
	inc e			;62e6
	djnz desgasta_uno		;62e7   ; 2
	ret			;62e9
muy_fuera:		; todos los neumaticos, la suspension x 16 y frena 0x50
	call desgasta_todos		;62ea   ; todos
	call susp16		;62ed   ; la suspension
	ld de,00050h		;62f0   ; frena 0x50
	ld a,(0c115h)		;62f3   ; la velocidad (byte alto)
	jr frena_hasta		;62f6   ; a frenar
susp8:		; 0xC131 += velocidad x 8
	ld a,(0c115h)		;62f8   ; la velocidad
	ld l,a			;62fb
	ld h,000h		;62fc
	add hl,hl			;62fe   ; x 8
	add hl,hl			;62ff
	add hl,hl			;6300
	jr susp_suma		;6301
susp16:		; 0xC131 += velocidad x 16
	ld a,(0c115h)		;6303   ; la velocidad
	ld l,a			;6306
	ld h,000h		;6307
	add hl,hl			;6309   ; x 16
	add hl,hl			;630a
	add hl,hl			;630b
	add hl,hl			;630c
susp_suma:		; al pasar de 65535, la averia de la suspension
	ld de,(0c131h)		;630d   ; 0xC131
	add hl,de			;6311   ; +
	ld (0c131h),hl		;6312
	ret nc			;6315   ; sin vuelta: ya
	jp averia_susp		;6316   ; la averia
desgasta_todos:		; a 15 o mas, los cuatro + (suspension x 2 + 6)
	ld a,(0c115h)		;6319   ; la velocidad
	cp 00fh		;631c
	ret c			;631e
	ld hl,0c129h		;631f   ; los cuatro
	ld de,0c135h		;6322
	ld b,004h		;6325
	ld a,(0c355h)		;6327   ; la suspension...
	add a,a			;632a   ; ...x 2 + 6
	add a,006h		;632b
	ld c,a			;632d
desgasta_t:		; uno
	ld a,c			;632e   ; + C
	add a,(hl)			;632f
	ld (hl),a			;6330
	inc l			;6331
	ld a,000h		;6332   ; con acarreo
	adc a,(hl)			;6334
	ld (hl),a			;6335
	call c,desgaste_mas		;6336   ; desgaste
	inc l			;6339
	inc e			;633a
	djnz desgasta_t		;633b   ; los 4
	ret			;633d
cuanto_fuera:		; C = 0 en el centro (0x58-0xA6), 1-6 hacia los bordes (0x4D, 0x34 por un lado; 0xA7, 0xB6, 0xD1 por el otro)
	ld c,006h		;633e   ; 6: muy fuera por la derecha
	ld a,(0c404h)		;6340   ; el lado
	cp 0d1h		;6343   ; 0xD1 o mas
	ret nc			;6345   ; si
	ld c,004h		;6346   ; 4
	cp 0b6h		;6348   ; 0xB6 o mas?
	ret nc			;634a   ; si
	ld c,002h		;634b   ; 2
	cp 0a7h		;634d   ; 0xA7 o mas?
	ret nc			;634f   ; si
	ld c,000h		;6350   ; 0: en la pista
	cp 058h		;6352   ; 0x58 o mas?
	ret nc			;6354   ; si
	ld c,001h		;6355   ; 1
	cp 04dh		;6357   ; 0x4D o mas?
	ret nc			;6359   ; si
	ld c,003h		;635a   ; 3
	cp 034h		;635c   ; 0x34 o mas?
	ret nc			;635e   ; si
	ld c,005h		;635f   ; 5: muy fuera por la izquierda
	ret			;6361   ; y vuelve
curva_tramo:		; 0xC450 de la velocidad; la curva del tramo (0xC417, con signo) y su byte (0xC42B); la del tramo de antes (0xC41C); el lado de antes (0xC430)
	ld hl,(0c114h)		;6362   ; la velocidad
	call a_flotante		;6365   ; a coma flotante
	ld b,c			;6368   ; el exponente
	ld d,h			;6369   ; la mantisa
	call multiplica_f		;636a   ; al cuadrado
	ld l,c			;636d   ; el exponente
	ld (0c450h),hl		;636e   ; 0xC450
	ld de,(0c112h)		;6371   ; el tramo
	ld hl,0cc02h		;6375   ; + la pista
	add hl,de			;6378   ; su byte
	ld a,(hl)			;6379   ; el byte
	ld (0c42bh),a		;637a   ; 0xC42B
	and 03fh		;637d   ; la curva
	bit 5,a		;637f   ; negativa?
	jr z,pon_curva		;6381   ; no
	or 0c0h		;6383   ; con signo
pon_curva:		; 0xC417 y la del tramo de antes
	ld (0c417h),a		;6385   ; la curva
	dec de			;6388   ; el de antes
	ld a,d			;6389   ; tramo -1?
	add a,a			;638a   ; el signo
	ld a,000h		;638b   ; 0...
	jp c,pon_curva_antes		;638d   ; ...si no hay
	dec hl			;6390   ; el byte de antes
	ld a,(hl)			;6391   ; el byte
	and 03fh		;6392   ; 6 bits
	bit 5,a		;6394   ; negativa?
	jr z,pon_curva_antes		;6396   ; no
	or 0c0h		;6398   ; con signo
pon_curva_antes:		; 0xC41C y el lado a 0xC430
	ld (0c41ch),a		;639a   ; 0xC41C
	ld hl,(0c403h)		;639d   ; el lado...
	ld (0c430h),hl		;63a0   ; ...a 0xC430
	ret			;63a3   ; y vuelve
empuje_curva:		; comprueba el cargador: si el byte 0x8C3B (el call de mira_disco) no es 0xCD, la tabla del empuje en curva se corre (0x6437) en CADA llamada; la curva empuja el coche hacia fuera; 0xC42E/0xC42D = lo que se ha movido de lado y hacia donde
	ld a,(08c3bh)		;63a4   ; el primer byte de mira_disco
	cp 0cdh		;63a7   ; call?
	call nz,corre_tabla		;63a9   ; si no, la tabla se corre
	call empuje		;63ac   ; el empuje
	ld hl,(0c430h)		;63af   ; el lado de antes
	ld de,(0c403h)		;63b2
	xor a			;63b6
	sbc hl,de		;63b7   ; lo movido
	jr nc,pon_movido		;63b9
	ex de,hl			;63bb
	and a			;63bc
	ld hl,00000h		;63bd
	sbc hl,de		;63c0
	dec a			;63c2
pon_movido:		; 0xC42E y 0xC42D
	ld (0c42eh),hl		;63c3   ; lo movido
	ld (0c42dh),a		;63c6   ; hacia donde
	ret			;63c9   ; y vuelve
empuje:		; segun la curva de antes (0xC41C), el lado (0xC403) se mueve la cantidad de la tabla (0x6443) x la velocidad, sin pasarse del borde
	ld a,(0c41ch)		;63ca   ; la curva
	and a			;63cd   ; 0?
	ret z			;63ce   ; si: nada
	jp p,empuje_otro		;63cf   ; hacia un lado
	neg		;63d2   ; sin signo
	call empuje_cuanto		;63d4   ; cuanto
empuje_suma:		; + la cantidad
	ld a,h			;63d7   ; el byte alto de antes
	add hl,de			;63d8   ; + la cantidad
empuje_borde:		; si da la vuelta, el borde (0 o 0xFF00)
	sub h			;63d9   ; cuanto cambio
	jr nc,pon_borde		;63da   ; positivo?
	neg		;63dc   ; sin signo
pon_borde:		; 0 o 0xFF00 en el borde
	cp 080h		;63de   ; da la vuelta?
	jr c,pon_lado		;63e0   ; no: tal cual
	bit 7,h		;63e2   ; hacia donde
	ld hl,00000h		;63e4   ; 0
	jr nz,pon_lado		;63e7   ; hacia abajo: 0
	dec h			;63e9   ; 0xFF00
pon_lado:		; 0xC403
	ld (0c403h),hl		;63ea   ; el lado
	ret			;63ed   ; y vuelve
empuje_otro:		; hacia el otro lado
	call empuje_cuanto		;63ee   ; cuanto
empuje_resta:		; - la cantidad
	and a			;63f1   ; sin acarreo
	ld a,h			;63f2   ; el byte alto de antes
	sbc hl,de		;63f3   ; - la cantidad
	jr empuje_borde		;63f5   ; al borde
empuje_cuanto:		; DE = la palabra (curva - 1) de 0x6443 x la velocidad; si se gira hacia dentro (izquierda o derecha recien pulsada segun la curva) y la curva no cambia de lado, menos lo que ya se ha movido
	dec a			;63f7   ; la curva - 1
	ld hl,06443h		;63f8   ; la tabla
	call 08062h		;63fb   ; -> carg2 palabra_tabla
	push hl			;63fe   ; a salvo
	ld hl,(0c114h)		;63ff   ; la velocidad
	call a_flotante		;6402   ; a coma flotante
	pop de			;6405   ; la tabla
	ld b,e			;6406   ; el exponente
	call multiplica_f		;6407   ; x la velocidad
	call a_entero		;640a   ; a entero
	ld a,(0c41ch)		;640d   ; la curva
	ld c,a			;6410   ; en C
	ld a,(0c42dh)		;6411   ; hacia donde se movio
	xor c			;6414   ; lados distintos?
	and 080h		;6415   ; el bit 7
	jr nz,empuje_sale		;6417   ; si: nada mas
	call gira_dentro		;6419   ; se gira hacia dentro?
	jr nz,empuje_sale		;641c
	ld de,(0c42eh)		;641e   ; menos lo movido
	and a			;6422   ; sin acarreo
	sbc hl,de		;6423   ; restado
empuje_sale:		; DE = la cantidad, HL = el lado
	ex de,hl			;6425
	ld hl,(0c403h)		;6426
	ret			;6429
gira_dentro:		; Z si no se gira hacia dentro de la curva (bit 3 o 2 de 0xC008)
	ld a,c			;642a   ; la curva
	add a,a			;642b
	ld c,008h		;642c   ; derecha...
	jr nc,L_6432		;642e
	ld c,004h		;6430   ; ...o izquierda
L_6432:
	ld a,(0c008h)		;6432   ; el mando
	and c			;6435
	ret			;6436
corre_tabla:		; 64 bytes de 0x6463 encima de 0x6443: la tabla (32 palabras) avanza 16 entradas y su mitad alta se llena con los bytes de freno (0x6483-0x64A2); a la segunda vez la tabla entera son bytes del freno
	ld hl,06463h		;6437   ; desde 0x6463
	ld de,06443h		;643a   ; a 0x6443
	ld bc,00040h		;643d   ; 64 bytes
	ldir		;6440
	ret			;6442

; ----------------------------------------------------------------------
; DATOS tabla_empuje: el empuje en curva: 32 palabras (0x04C0, 0x04D0 ...
;   0x08B0), una por curva; no hay otra tabla: 0x6437 copia su mitad alta
;   encima
;   0x6443..0x6483  (64 bytes)
DATA_tabla_empuje:
	defb 004h,0c0h,004h,0d0h,004h,0e0h,004h,0f0h,005h,080h,005h,090h,005h,0a0h,005h,0b0h	; 6443  ................
	defb 005h,0c0h,005h,0d0h,005h,0e0h,005h,0f0h,006h,080h,006h,090h,006h,0a0h,006h,0b0h	; 6453  ................
	defb 006h,0c0h,006h,0d0h,006h,0e0h,006h,0f0h,007h,080h,007h,090h,007h,0a0h,007h,0b0h	; 6463  ................
	defb 007h,0c0h,007h,0d0h,007h,0e0h,007h,0f0h,008h,080h,008h,090h,008h,0a0h,008h,0b0h	; 6473  ................

; ======================================================================
; CODIGO 0x6483..0x6517  (148 bytes)
; ======================================================================


freno:		; el freno (disparo 2): 0xC42C sube hasta 15; la frenada = tabla 0x652F[0xC42C / 8 + 4 - frenos x 2 - averia 0xC13B] menos el desgaste de los neumaticos; la velocidad baja eso
	ld a,(0c412h)		;6483   ; en trompo, nada
	dec a			;6486   ; 1?
	ret z			;6487   ; si: nada
	ld a,(0c008h)		;6488   ; el disparo 2
	and 020h		;648b   ; el bit 5
	jr nz,frena_ya		;648d   ; si: frena
	xor a			;648f   ; sin freno: 0xC42C = 0
	ld (0c42ch),a		;6490   ; 0xC42C = 0
	ret			;6493   ; y vuelve
frena_ya:		; el chirrido y la frenada
	call chirrido_freno		;6494   ; el chirrido
	ld hl,0c42ch		;6497   ; cuanto tiempo frenando
	ld a,(hl)			;649a   ; el valor
	cp 00fh		;649b   ; 15 como mucho
	jr nc,frenada		;649d   ; si: ya
	inc a			;649f   ; + 1
	ld (hl),a			;64a0   ; guardado
frenada:		; / 8
	rra			;64a1
	rra			;64a2
	rra			;64a3
	and 01fh		;64a4
	ld c,a			;64a6   ; C
	ld a,(0c356h)		;64a7   ; los frenos (0xC356)...
	add a,a			;64aa   ; ...x 2 - 4, en negativo
	sub 004h		;64ab   ; - 4...
	neg		;64ad   ; ...en negativo
	add a,c			;64af   ; + C
	cp 007h		;64b0   ; 7 como mucho
	jr c,L_64B6		;64b2
	ld a,007h		;64b4   ; 7
L_64B6:
	ld hl,0c13bh		;64b6   ; la averia
	sub (hl)			;64b9
	jr nc,frenada2		;64ba
	xor a			;64bc
frenada2:		; de la tabla, menos el desgaste
	ld hl,0652fh		;64bd   ; la tabla
	call 0806bh		;64c0   ; -> carg2 suma_hl
	ld e,(hl)			;64c3   ; la frenada
	ld d,000h		;64c4   ; en DE
	call menos_desgaste		;64c6   ; el desgaste
	ld hl,(0c114h)		;64c9   ; la velocidad
	and a			;64cc   ; sin acarreo
	sbc hl,de		;64cd   ; - la frenada
	jr nc,pon_vel2		;64cf   ; sin pasar de 0
	ld hl,00000h		;64d1   ; 0
pon_vel2:		; 0xC114
	ld (0c114h),hl		;64d4   ; la velocidad
	call revoluciones		;64d7   ; 0x6764
	ld hl,(0c114h)		;64da   ; por debajo de 0x320...
	ld de,00320h		;64dd
	call 017e3h		;64e0   ; -> carr3a compara
	ret nc			;64e3
c410_3:		; 0xC410 = 0xC411 = 3
	ld a,003h		;64e4   ; 3...
	ld (0c410h),a		;64e6   ; ...0xC410...
	ld (0c411h),a		;64e9   ; ...y 0xC411
	ret			;64ec   ; y vuelve
menos_desgaste:		; E = E - tabla 0x6517[desgaste]: 0xC137 y 0xC138 cuentan 2 cada uno y el 0xC135 se mira dos veces (el 0xC136 no cuenta)
	ld c,000h		;64ed   ; C = 0
	ld a,(0c137h)		;64ef   ; trasero
	and a			;64f2   ; gastado?
	jr z,L_64F7		;64f3   ; no
	inc c			;64f5   ; + 2
	inc c			;64f6
L_64F7:
	ld a,(0c138h)		;64f7   ; el otro trasero
	and a			;64fa   ; gastado?
	jr z,L_64FF		;64fb   ; no
	inc c			;64fd   ; + 2
	inc c			;64fe
L_64FF:
	ld a,(0c135h)		;64ff   ; delantero
	and a			;6502   ; gastado?
	jr z,L_6506		;6503   ; no
	inc c			;6505   ; + 1
L_6506:
	ld a,(0c135h)		;6506   ; el mismo otra vez
	and a			;6509   ; gastado?
	jr z,quita_desgaste		;650a   ; no
	inc c			;650c   ; + 1
quita_desgaste:		; E - el byte de la tabla 0x6517
	ld b,000h		;650d
	ld hl,06517h		;650f   ; la tabla
	add hl,bc			;6512
	ld a,e			;6513
	sub (hl)			;6514   ; menos
	ld e,a			;6515
	ret			;6516

; ----------------------------------------------------------------------
; DATOS desgaste_freno: lo que se pierde de frenada por el desgaste
;   0x6517..0x651e  (7 bytes)
DATA_desgaste_freno:
	defb 000h,008h,010h,018h,01ch,020h,024h	; 6517

; ======================================================================
; CODIGO 0x651e..0x652f  (17 bytes)
; ======================================================================


chirrido_freno:		; a 2 o mas de velocidad, 3 de cada 4 cuadros el efecto 0x13
	ld a,(0c115h)		;651e   ; la velocidad
	cp 002h		;6521   ; menos de 2: nada
	ret c			;6523   ; si
	ld a,(0c003h)		;6524   ; el contador de cuadros
	and 003h		;6527   ; de 0 a 3
	ret z			;6529   ; uno de cada 4 no
	ld a,013h		;652a   ; el efecto 0x13
	jp 09003h		;652c   ; -> son2fm entrada_pide o son2 entrada_pide

; ----------------------------------------------------------------------
; DATOS frenadas: 8 frenadas
;   0x652f..0x6537  (8 bytes)
DATA_frenadas:
	defb 040h,050h,060h,070h,080h,088h,090h,0a0h	; 652f  @P`p....

; ======================================================================
; CODIGO 0x6537..0x6679  (322 bytes)
; ======================================================================


volante:		; el volante (0xC40B, 8 = recto, 0-7 izquierda, 9-15 derecha): con izquierda o derecha se mueve un paso hacia ese lado (al cambiar de lado, va directo al 8); suelto, vuelve al 8 de dos en dos; y el coche se mueve de lado (0x658E)
	ld a,(0c412h)		;6537   ; en trompo, nada
	and a			;653a   ; 0?
	ret nz			;653b   ; no: nada
	ld a,(0c008h)		;653c   ; izquierda y derecha (0xC008)
	and 00ch		;653f   ; bits 2 y 3
	jr z,vol_suelto		;6541   ; ninguna: vuelve
	cp 00ch		;6543   ; las dos: nada nuevo
	jr z,de_lado_j		;6545   ; si
	and 008h		;6547   ; derecha?
	jr nz,vol_dch		;6549   ; si
	ld hl,0c40bh		;654b   ; izquierda: el volante
	ld a,(hl)			;654e   ; el valor
	cp 009h		;654f   ; a la derecha?
	jr c,vol_izq		;6551   ; no: un paso
	ld a,008h		;6553   ; directo al 8
	jr pon_volante		;6555   ; a guardarlo
vol_izq:		; un paso a la izquierda (sin bajar de 0)
	and a			;6557   ; 0?
	jr z,de_lado_j		;6558   ; si: nada
	dec a			;655a   ; - 1
	jr pon_volante		;655b   ; a guardarlo
vol_dch:		; derecha
	ld hl,0c40bh		;655d   ; el volante
	ld a,(hl)			;6560   ; el valor
	cp 008h		;6561   ; a la izquierda?
	jr nc,vol_dch2		;6563   ; no: un paso
	ld a,008h		;6565   ; 8
	jr pon_volante		;6567   ; a guardarlo
vol_dch2:		; un paso a la derecha (sin pasar de 15)
	cp 00fh		;6569   ; 15?
	jr nc,de_lado_j		;656b   ; si: nada
	inc a			;656d   ; + 1
pon_volante:		; 0xC40B
	ld (hl),a			;656e   ; guardado
	jr de_lado_j		;656f   ; y de lado
vol_suelto:		; suelto: hacia el 8 de dos en dos
	ld hl,0c40bh		;6571   ; el volante
	ld a,(hl)			;6574   ; el valor
	cp 008h		;6575   ; ya recto
	ret z			;6577   ; si: nada
	jr c,vol_suelto2		;6578   ; izquierda?
	sub 002h		;657a   ; - 2
	cp 008h		;657c   ; pasa del 8?
	jr nc,pon_volante		;657e   ; no: vale
	ld a,008h		;6580   ; directo al 8
	jr pon_volante		;6582   ; a guardarlo
vol_suelto2:		; desde la izquierda
	add a,002h		;6584   ; + 2
	cp 008h		;6586   ; 8?
	jr c,pon_volante		;6588   ; aun no: vale
	ld a,008h		;658a   ; directo al 8
	jr pon_volante		;658c   ; a guardarlo
de_lado_j:		; el lado del jugador (0xC403) se mueve segun el volante, la velocidad y la curva (0x65CE); con la repeticion de la izquierda o la derecha del cargador (0xC08B, 0xC088), el volante salta a 4 o 12
	ld a,(0c40bh)		;658e   ; el volante
	cp 008h		;6591   ; recto: nada
	ret z			;6593
	jr nc,de_lado_dch		;6594   ; derecha?
	ld c,a			;6596
	cp 004h		;6597   ; poco?
	jr nc,de_lado_izq		;6599
	ld a,(0c08bh)		;659b   ; la repeticion de la izquierda
	and a			;659e
	jr z,de_lado_izq		;659f
	ld c,004h		;65a1   ; directo al 4
	ld a,c			;65a3
	ld (0c40bh),a		;65a4   ; el volante
de_lado_izq:		; hacia un lado
	ld a,c			;65a7   ; cuanto (8 - volante - 1)
	sub 008h		;65a8
	neg		;65aa
	dec a			;65ac
	call cuanto_lado		;65ad   ; la cantidad
	jp empuje_resta		;65b0   ; empuje_resta
de_lado_dch:		; hacia el otro
	ld c,a			;65b3
	cp 00ch		;65b4   ; mucho?
	jr c,de_lado_dch2		;65b6
	ld a,(0c088h)		;65b8   ; la repeticion de la derecha
	and a			;65bb
	jr z,de_lado_dch2		;65bc
	ld c,00ch		;65be   ; directo al 12
	ld a,c			;65c0
	ld (0c40bh),a		;65c1   ; el volante
de_lado_dch2:		; cuanto (volante - 8 - 1)
	ld a,c			;65c4
	sub 008h		;65c5
	dec a			;65c7
	call cuanto_lado		;65c8
	jp empuje_suma		;65cb   ; empuje_suma
cuanto_lado:		; DE = lo que se mueve: la tabla del volante (0x6679), menos lo que pide la curva (0x65FA), x la velocidad, menos el empuje de la curva si se gira hacia dentro (0x6639); HL = el lado
	ld hl,06679h		;65ce   ; la tabla del volante
	call 08062h		;65d1   ; -> carg2 palabra_tabla
	call curva_lado		;65d4   ; con la curva
	push hl			;65d7   ; a salvo
	ld hl,(0c114h)		;65d8   ; la velocidad...
	call a_flotante		;65db   ; ...en coma flotante
	pop de			;65de   ; la tabla
	ld b,e			;65df   ; el exponente
	call multiplica_f		;65e0   ; x
	ld l,c			;65e3   ; el exponente
	push hl			;65e4   ; a salvo
	call contra_curva		;65e5   ; lo de la curva
	pop hl			;65e8   ; el producto
	ld c,l			;65e9   ; el exponente
	call resta_f		;65ea   ; restado
	jr nc,cuanto_entero		;65ed   ; negativo: 0
	ld h,000h		;65ef   ; 0...
	ld c,h			;65f1
cuanto_entero:		; a entero
	call a_entero		;65f2   ; a entero
	ex de,hl			;65f5   ; en DE
	ld hl,(0c403h)		;65f6   ; el lado
	ret			;65f9   ; y vuelve
curva_lado:		; con curva (0xC41C): la tabla 0x6687 sumada, y menos segun lo lejos del borde de fuera (0xC404)
	ld a,(0c41ch)		;65fa   ; la curva
	and a			;65fd   ; 0?
	ret z			;65fe   ; si: tal cual
	jp p,L_6604		;65ff   ; positiva?
	neg		;6602   ; sin signo
L_6604:
	push hl			;6604   ; a salvo
	ld hl,06687h		;6605   ; la tabla de la curva
	call 08062h		;6608   ; -> carg2 palabra_tabla
	ld d,h			;660b   ; la mantisa...
	ld b,l			;660c   ; ...y el exponente
	pop hl			;660d   ; HL otra vez
	ld c,l			;660e   ; el exponente
	call suma_f		;660f   ; +
	ld l,c			;6612   ; el resultado
	ld a,(0c41ch)		;6613   ; de que lado
	add a,a			;6616   ; el signo
	ld a,(0c404h)		;6617   ; el lado del coche
	jr c,curva_lado3		;661a   ; negativa: el otro borde
	sub 040h		;661c   ; a cuanto del borde
curva_lado2:		; (distancia / 4) en coma flotante restado
	rra			;661e   ; / 4
	rra			;661f   ; / 4
	and 03fh		;6620   ; 6 bits
	push hl			;6622   ; a salvo
	ld h,a			;6623   ; en H
	ld l,000h		;6624   ; L = 0
	call a_flotante		;6626   ; a coma flotante
	ld b,c			;6629   ; el exponente
	ld d,h			;662a   ; la mantisa
	pop hl			;662b   ; HL otra vez
	ld c,l			;662c   ; el exponente
	call resta_f		;662d   ; restado
	ld l,c			;6630   ; el resultado
	ret			;6631   ; y vuelve
curva_lado3:		; desde el otro borde
	sub 0c0h		;6632   ; - 0xC0
	ret nc			;6634   ; por debajo: nada
	neg		;6635   ; sin signo
	jr curva_lado2		;6637   ; a restarla
contra_curva:		; si se gira hacia dentro de la curva (el volante del lado de la curva): la tabla 0x66B1[curva] x 0xC450 / el agarre (0xC124); si eso pasa de cierto valor, 0x1E0 x eso; si no se gira hacia dentro, 0
	ld hl,0c41ch		;6639   ; la curva
	ld a,(0c40bh)		;663c   ; el volante...
	sub 008h		;663f   ; ...hacia el mismo lado?
	xor (hl)			;6641   ; la curva
	and 080h		;6642   ; el signo
	jr nz,cero_f		;6644   ; no: 0
	ld a,(hl)			;6646   ; sin curva
	and a			;6647   ; 0?
	jr z,cero_f		;6648   ; si: 0
	jp p,L_664F		;664a   ; positiva?
	neg		;664d   ; sin signo
L_664F:
	dec a			;664f   ; curva - 1
	ld hl,066b1h		;6650   ; la tabla
	call 08062h		;6653   ; -> carg2 palabra_tabla
	ex de,hl			;6656   ; la palabra
	ld b,e			;6657   ; el exponente
	ld hl,(0c450h)		;6658   ; 0xC450
	ld c,l			;665b   ; la mantisa
	call divide_f		;665c   ; x
	ld d,h			;665f   ; el resultado
	ld b,c			;6660   ; el exponente
	ld hl,(0c124h)		;6661   ; el agarre
	ld c,l			;6664   ; el agarre
	call resta_f		;6665   ; comparado
	jr nc,cero_f		;6668   ; por debajo: 0
	ld d,0e0h		;666a   ; x 0x1E0
	ld b,001h		;666c   ; x 0x1E0
	call multiplica_f		;666e   ; x
	ld d,h			;6671   ; el resultado
	ld b,c			;6672   ; el exponente
	ret			;6673   ; y vuelve
cero_f:		; DE = B = 0
	ld d,000h		;6674   ; D = 0...
	ld b,d			;6676   ; ...B = 0...
	ld e,d			;6677   ; ...E = 0
	ret			;6678   ; y vuelve

; ----------------------------------------------------------------------
; DATOS tablas_lado: en coma flotante (mantisa, exponente): lo que mueve el
;   volante (0x6679), la curva (0x6687) y la curva hacia dentro (0x66B1)
;   0x6679..0x66d9  (96 bytes)
DATA_tablas_lado:
	defb 004h,080h,004h,0a0h,004h,0c0h,004h,0e0h,005h,0c0h,006h,0c0h,006h,0e0h,007h,080h	; 6679  ................
	defb 004h,080h,005h,0a0h,005h,0c0h,005h,0e0h,005h,080h,005h,0a0h,005h,0b0h,005h,0c0h	; 6689  ................
	defb 005h,0d0h,005h,0e0h,005h,0f0h,006h,080h,006h,088h,006h,090h,006h,098h,006h,0a0h	; 6699  ................
	defb 006h,0a0h,006h,0a0h,006h,0a0h,006h,0a0h,0ffh,0c0h,0ffh,0b0h,0ffh,0a0h,0ffh,090h	; 66a9  ................
	defb 0ffh,0a0h,0feh,0f8h,0feh,0f0h,0feh,0e8h,0feh,0e0h,0feh,0d8h,0feh,0d0h,0feh,0c8h	; 66b9  ................
	defb 0feh,0c0h,0feh,0b8h,0feh,0b0h,0feh,0a8h,0feh,0a0h,0feh,098h,0feh,090h,0feh,088h	; 66c9  ................

; ======================================================================
; CODIGO 0x66d9..0x68a1  (456 bytes)
; ======================================================================


camara:		; la linea del coche (0xC407 = 0xC402) y su x en pantalla (0xC408): en el centro de la pista (0xC404 de 0x40 a 0xBF) el coche se queda en el centro (0x80) y se mueve la carretera (0xC118 = (0x80 - lado) x 4); en los bordes la carretera se queda (0xC118 = 0x100 o -0x100) y se mueve el coche
	ld a,(0c402h)		;66d9   ; la linea
	ld (0c407h),a		;66dc   ; a 0xC407
	ld a,(0c404h)		;66df   ; el lado
	ld c,a			;66e2   ; guardado
	cp 040h		;66e3   ; borde izquierdo?
	jr c,camara_izq		;66e5   ; si
	cp 0c0h		;66e7   ; borde derecho?
	jr nc,camara_dch		;66e9   ; si
	sub 080h		;66eb   ; 0x80 - lado...
	neg		;66ed   ; ...en negativo
	ld l,a			;66ef   ; en HL
	ld h,000h		;66f0
	add a,a			;66f2   ; el signo
	jr nc,L_66F6		;66f3   ; positivo
	dec h			;66f5   ; negativo
L_66F6:
	add hl,hl			;66f6   ; ...x 4
	add hl,hl			;66f7
	ld (0c118h),hl		;66f8   ; la carretera se mueve
	ld a,080h		;66fb   ; el coche en el centro
	ld (0c408h),a		;66fd   ; a 0xC408
	ret			;6700   ; y vuelve
camara_izq:		; el coche en lado + 0x40
	add a,040h		;6701   ; + 0x40
	ld (0c408h),a		;6703   ; la x del coche
	ld hl,00100h		;6706   ; 0x100
	ld (0c118h),hl		;6709   ; a 0xC118
	ret			;670c   ; y vuelve
camara_dch:		; el coche en lado - 0x40
	sub 040h		;670d   ; - 0x40
	ld (0c408h),a		;670f   ; la x del coche
	ld hl,0ff00h		;6712   ; -0x100
	ld (0c118h),hl		;6715   ; a 0xC118
	ret			;6718   ; y vuelve
cambio:		; las marchas (0xC11E): en automatico (0xC100) sube a 0x2EE0 revoluciones y baja por debajo de 0x1D4C; en manual, arriba sube y abajo baja (recien pulsadas, no las dos); no se pasa de las que funcionan (0xC13E) ni de 5
	ld a,(0c100h)		;6719   ; automatico?
	and a			;671c
	jr z,cambio_manual		;671d
	ld hl,(0c11ah)		;671f   ; las revoluciones
	ld de,02ee0h		;6722   ; 0x2EE0 o mas: sube
	call 017e3h		;6725   ; -> carr3a compara
	jr nc,sube_marcha		;6728
	ld de,01d4ch		;672a
	sbc hl,de		;672d   ; por debajo de 0x1D4C: baja
	ret nc			;672f
	jr baja_marcha		;6730
cambio_manual:		; arriba o abajo recien pulsadas (0xC007), no las dos
	ld a,(0c007h)		;6732   ; lo recien pulsado del mando
	and 003h		;6735   ; bits 0 y 1
	ret pe			;6737   ; las dos o ninguna: nada
cambio_cual:		; arriba: sube
	and 001h		;6738   ; el bit 0
	jr nz,sube_marcha		;673a   ; si: sube
baja_marcha:		; una marcha menos (sin bajar de 0); 0xC035 = 2
	ld hl,0c11eh		;673c   ; la marcha
	ld a,(hl)			;673f
	dec a			;6740
	ret m			;6741
	ld (hl),a			;6742
	ld a,002h		;6743
	jr marcha_cambia		;6745
sube_marcha:		; una mas, hasta 4 y por debajo de 0xC13E; 0xC035 = 1
	ld hl,0c11eh		;6747   ; la marcha
	ld a,(0c13eh)		;674a   ; las que funcionan
	ld c,a			;674d
	ld a,(hl)			;674e
	inc a			;674f
	cp 005h		;6750   ; 5 como mucho
	ret nc			;6752
	cp c			;6753
	ret nc			;6754
	ld (hl),a			;6755
	ld a,001h		;6756
marcha_cambia:		; 0xC035 = A (1 subir, 2 bajar), 0xC036 = 0 y, sin trompo, las revoluciones
	ld (0c035h),a		;6758   ; 1 o 2
	xor a			;675b   ; la cuenta a 0
	ld (0c036h),a		;675c   ; 0xC036
	ld a,(0c412h)		;675f   ; en trompo, nada mas
	dec a			;6762   ; 1?
	ret z			;6763   ; si: nada
revoluciones:		; si 0xC410 es 0 y la marcha funciona: revoluciones (0xC11A) = velocidad x (relacion de la marcha + 8) x una constante
	ld a,(0c410h)		;6764   ; 0xC410
	and a			;6767   ; 0?
	ret nz			;6768   ; no: nada
	ld hl,0c13eh		;6769   ; las que funcionan
	ld a,(0c11eh)		;676c   ; la marcha
	cp (hl)			;676f   ; la marcha rota?
	ret nc			;6770   ; si: nada
	call relacion		;6771   ; la relacion
	ld a,c			;6774   ; + 8
	add a,008h		;6775   ; + 8
	ld l,a			;6777   ; en L
	push hl			;6778   ; a salvo
	ld hl,(0c114h)		;6779   ; la velocidad...
	call a_flotante		;677c   ; ...en coma flotante
	pop de			;677f   ; la relacion
	ld b,e			;6780   ; el exponente
	call multiplica_f		;6781   ; x la relacion
	ld d,0d3h		;6784   ; x la constante
	ld b,0ffh		;6786   ; (exp 0xFF)
	call divide_f		;6788   ; /
	call a_entero		;678b   ; a entero
	ld (0c11ah),hl		;678e   ; las revoluciones
	ret			;6791   ; y vuelve
relacion:		; C = el byte de la marcha en la tabla del cambio (0xC360)
	ld a,(0c11eh)		;6792   ; la marcha
	ld hl,0c360h		;6795   ; la tabla del cambio
	call 08062h		;6798   ; -> carg2 palabra_tabla
	ld c,l			;679b   ; C = su relacion
	ret			;679c   ; y vuelve
aguja_suave:		; despues de un cambio (0xC035), la aguja (0xC031) va a las revoluciones poco a poco (0xC033 = el paso)
	ld a,(0c035h)		;679d   ; 1: subida
	dec a			;67a0   ; 1?
	jr z,aguja_sube		;67a1   ; si: sube
	dec a			;67a3   ; 2: bajada
	jr z,aguja_baja		;67a4   ; si: baja
aguja_igual:		; 0xC031 = las revoluciones y 0xC033 = lo que han cambiado
	ld hl,(0c11ah)		;67a6   ; las revoluciones
	ld de,(0c037h)		;67a9   ; las de antes
	ld (0c031h),hl		;67ad   ; la aguja
	and a			;67b0   ; sin acarreo
	sbc hl,de		;67b1   ; lo cambiado
	ld (0c033h),hl		;67b3   ; 0xC033
	ret			;67b6   ; y vuelve
aguja_sube:		; subida: 2 cuadros + 100, luego de un cuarto en un cuarto hasta el 5
	ld hl,0c036h		;67b7   ; la cuenta
	ld a,(hl)			;67ba   ; el valor
	inc (hl)			;67bb   ; + 1
	cp 002h		;67bc   ; menos de 2?
	jr c,aguja_100		;67be   ; si: + 100
	cp 005h		;67c0   ; 5 o mas?
	jr nc,aguja_fin		;67c2   ; si: se acaba
aguja_cuarto:		; un cuarto de lo que falta
	ld hl,(0c11ah)		;67c4   ; las revoluciones
	ld de,(0c031h)		;67c7   ; menos la aguja
	and a			;67cb   ; sin acarreo
	sbc hl,de		;67cc   ; lo que falta
	sra h		;67ce   ; / 4
	rr l		;67d0
	sra h		;67d2
	rr l		;67d4
	ld (0c033h),hl		;67d6   ; el paso
	ex de,hl			;67d9   ; en DE
	ld hl,(0c031h)		;67da   ; la aguja + el paso
	add hl,de			;67dd   ; sumado
	ld (0c031h),hl		;67de   ; guardada
	ret			;67e1   ; y vuelve
aguja_fin:		; 0xC035 = 0
	xor a			;67e2   ; 0...
	ld (0c035h),a		;67e3   ; ...0xC035
	jr aguja_igual		;67e6   ; y la aguja igual
aguja_100:		; + 100
	ld hl,(0c031h)		;67e8   ; la aguja
	ld de,00064h		;67eb   ; + 100
	add hl,de			;67ee   ; sumado
	ld (0c031h),hl		;67ef   ; guardada
	ld (0c033h),de		;67f2   ; el paso
	ret			;67f6   ; y vuelve
aguja_baja:		; bajada: de un cuarto en un cuarto hasta el 5
	ld hl,0c036h		;67f7   ; la cuenta
	ld a,(hl)			;67fa   ; el valor
	exx			;67fb   ; sin tocar BC
	cp 005h		;67fc   ; 5?
	jr nc,aguja_fin		;67fe   ; si: se acaba
	jr aguja_cuarto		;6800   ; un cuarto
acelera:		; con el disparo 1 (sin freno, con gasolina y sin trompo): las revoluciones suben segun la curva de par (0xC200), la averia del motor (0xC13D, tabla 0x68A1), la marcha y la resistencia; con la marcha rota (por encima de 0xC13E), suben poco y la velocidad baja un octavo
	ld a,(0c412h)		;6802   ; en trompo
	and a			;6805   ; en trompo?
	jp nz,rev_trompo		;6806   ; si: las del trompo
	ld a,(0c41bh)		;6809   ; sin gasolina
	and a			;680c   ; 0: sin gasolina
	jp z,sin_gas		;680d   ; si
	ld a,(0c008h)		;6810   ; frenando?
	bit 5,a		;6813   ; bit 5: freno
	jp nz,sin_gas		;6815   ; si: sin acelerar
	and 010h		;6818   ; el disparo 1?
	jp z,sin_gas		;681a   ; sin acelerar
	ld hl,0c13eh		;681d   ; las que funcionan
	ld a,(0c11eh)		;6820   ; la marcha
	cp (hl)			;6823   ; rota?
	jp nc,marcha_rota		;6824   ; si
	ld hl,(0c11ah)		;6827   ; las revoluciones...
	add hl,hl			;682a   ; .../ 128...
	ld l,h			;682b   ; .../ 128
	ld h,000h		;682c   ; en HL
	ld de,0c200h		;682e   ; ...en la curva de par
	add hl,de			;6831   ; la entrada
	ld h,(hl)			;6832   ; el par
	ld l,000h		;6833   ; L = 0
	call a_flotante		;6835   ; en coma flotante
	push hl			;6838   ; se guarda
	ld a,(0c13dh)		;6839   ; la averia del motor
	ld hl,068a1h		;683c   ; su factor
	add a,a			;683f   ; x 2
	ld e,a			;6840   ; en DE
	ld d,000h		;6841
	add hl,de			;6843   ; la entrada
	ld d,(hl)			;6844   ; la mantisa
	inc hl			;6845   ; el siguiente
	ld b,(hl)			;6846   ; el exponente
	pop hl			;6847   ; el par
	call multiplica_f		;6848   ; x
	ld l,c			;684b   ; el exponente en L
	ld (0d000h),hl		;684c   ; en 0xD000
	call relacion		;684f   ; la relacion
	ld de,(0d000h)		;6852   ; el par
	ld b,e			;6856   ; el exponente
	call multiplica_f		;6857   ; x
	ld l,c			;685a   ; el exponente en L
	ld (0d002h),hl		;685b   ; en 0xD002
	ld hl,(0d002h)		;685e   ; el resultado
	ld c,l			;6861   ; el exponente
	ld de,(0c36ah)		;6862   ; 0xC36A (el aleron)
	ld b,e			;6866   ; B
	call divide_f		;6867   ; /
	ld l,c			;686a   ; el exponente en L
	ld (0c11ch),hl		;686b   ; 0xC11C
	call resistencia		;686e   ; la resistencia
	ld b,c			;6871   ; la resistencia
	ld d,h			;6872   ; la mantisa
	ld hl,(0c11ch)		;6873   ; 0xC11C
	ld c,l			;6876   ; el exponente
	call resta_f		;6877   ; comparado
	push af			;687a   ; el resultado a salvo
	call a_entero		;687b   ; a entero
	ex de,hl			;687e   ; DE = la diferencia
	ld hl,(0c11ah)		;687f   ; las revoluciones
	pop af			;6882   ; el resultado
	jr c,rev_baja		;6883   ; la resistencia gana
	add hl,de			;6885   ; suben
	ld de,03a98h		;6886   ; hasta 0x3A98
	call 017e3h		;6889   ; -> carr3a compara
	jr c,pon_rev		;688c   ; por debajo
	ld hl,03a98h		;688e   ; el tope
pon_rev:		; 0xC11A
	ld (0c11ah),hl		;6891   ; las revoluciones
	ret			;6894   ; y vuelve
rev_baja:		; bajan (sin bajar de 0)
	and a			;6895   ; sin acarreo
	sbc hl,de		;6896   ; - la diferencia
	jr nc,pon_rev2		;6898   ; sin pasar de 0
	ld hl,00000h		;689a   ; 0
pon_rev2:		; 0xC11A
	ld (0c11ah),hl		;689d   ; las revoluciones
	ret			;68a0   ; y vuelve

; ----------------------------------------------------------------------
; DATOS averia_motor: 4 factores en coma flotante por la averia del motor
;   0x68a1..0x68a9  (8 bytes)
DATA_averia_motor:
	defb 0a0h,009h,0c0h,008h,080h,008h,0c0h,007h	; 68a1  ........

; ======================================================================
; CODIGO 0x68a9..0x6ae4  (571 bytes)
; ======================================================================


marcha_rota:		; las revoluciones + 0x20 hasta 0x32C8 y la velocidad - un octavo
	ld hl,(0c11ah)		;68a9   ; las revoluciones
	ld de,00020h		;68ac   ; + 0x20
	add hl,de			;68af   ; + 0x20
	ld de,032c8h		;68b0   ; 0x32C8
	call 017e3h		;68b3   ; -> carr3a compara | el tope
	jr c,L_68B9		;68b6   ; por debajo: vale
	ex de,hl			;68b8   ; el tope
L_68B9:
	ld (0c11ah),hl		;68b9   ; las revoluciones
	ld hl,(0c114h)		;68bc   ; la velocidad...
	ld a,l			;68bf   ; la baja
	ld d,h			;68c0   ; la alta
	sra d		;68c1   ; .../ 8
	rra			;68c3
	sra d		;68c4
	rra			;68c6
	sra d		;68c7
	rra			;68c9
	ld e,a			;68ca   ; en DE
	and a			;68cb   ; sin acarreo
	sbc hl,de		;68cc   ; menos eso
	ld (0c114h),hl		;68ce   ; la velocidad
	ret			;68d1   ; vuelve
sin_gas:		; sin acelerar (o sin gasolina): las revoluciones bajan segun la resistencia
	ld a,(0c41bh)		;68d2   ; sin gasolina: siempre
	and a			;68d5
	jr z,rev_resistencia		;68d6
	ld a,(0c410h)		;68d8   ; 0xC410?
	and a			;68db
	ret nz			;68dc
rev_resistencia:		; - (resistencia + revoluciones x relacion x 0x0B80) / 0xC36A
	call resistencia		;68dd   ; la resistencia
	ld l,c			;68e0   ; el exponente en L
	ld (0d000h),hl		;68e1   ; en 0xD000
	call relacion		;68e4   ; la relacion
	ld l,c			;68e7   ; el exponente en L
	push hl			;68e8   ; a salvo
	ld hl,(0c11ah)		;68e9   ; las revoluciones
	call a_flotante		;68ec   ; a coma flotante
	pop de			;68ef   ; la relacion
	ld b,e			;68f0   ; el exponente
	call multiplica_f		;68f1   ; x la relacion
	ld d,080h		;68f4   ; x 0x80 (exp 0x0B)
	ld b,00bh		;68f6
	call multiplica_f		;68f8   ; x
	ld de,(0d000h)		;68fb   ; la resistencia
	ld b,e			;68ff   ; el exponente
	call suma_f		;6900   ; + la resistencia
	ld de,(0c36ah)		;6903   ; 0xC36A
	ld b,e			;6907   ; el exponente
	call divide_f		;6908   ; / 0xC36A
	call a_entero		;690b   ; a entero
	ex de,hl			;690e   ; en DE
rev_resta:		; las revoluciones - DE, sin bajar de 0
	ld hl,(0c11ah)		;690f   ; las revoluciones
	and a			;6912   ; sin acarreo
	sbc hl,de		;6913   ; - DE
	jr nc,L_691A		;6915   ; sin pasar de 0
	ld hl,00000h		;6917   ; a 0
L_691A:
	ld (0c11ah),hl		;691a   ; las revoluciones
	ret			;691d   ; y vuelve
rev_trompo:		; en trompo: - 0x100
	ld de,00100h		;691e   ; 0x100
	jr rev_resta		;6921   ; a restar
velocidad_j:		; la velocidad (0xC114) = revoluciones x 0x80 (exp 0xFFD3) / la relacion, con el retoque de la salida (0x6957)
	ld a,(0c412h)		;6923   ; en trompo, nada
	dec a			;6926   ; 1?
	ret z			;6927   ; si: nada
	ld hl,(0c11ah)		;6928   ; las revoluciones
	call a_flotante		;692b   ; a coma flotante
	ld a,c			;692e   ; + 8 al exponente
	add a,008h		;692f   ; + 8
	ld c,a			;6931   ; el exponente
	ld d,0d3h		;6932   ; 0xD3 / 0xFF
	ld b,0ffh		;6934
	ld l,c			;6936   ; el exponente en L
	push hl			;6937   ; a salvo
	call retoque		;6938   ; el retoque
	pop hl			;693b   ; HL otra vez
	ld c,l			;693c   ; el exponente
	call multiplica_f		;693d   ; x
	ld l,c			;6940   ; el exponente en L
	push hl			;6941   ; a salvo
	call relacion		;6942   ; la relacion
	ld b,c			;6945   ; el exponente
	ld d,h			;6946   ; la mantisa
	pop hl			;6947   ; HL otra vez
	ld c,l			;6948   ; el exponente
	call divide_f		;6949   ; /
	ld l,c			;694c   ; el exponente en L
	ld (0c11ch),hl		;694d   ; 0xC11C
	call a_entero		;6950   ; a entero
	ld (0c114h),hl		;6953   ; la velocidad
	ret			;6956   ; y vuelve
retoque:		; en la salida (0xC433), 0x6978; si no, con 0xC410 el exponente baja 1 o 2; con 0xC199 (los dos neumaticos de un lado), la mantisa - 3
	ld a,(0c433h)		;6957   ; en la salida?
	and a			;695a   ; 0?
	jr nz,salida_retoque		;695b   ; no: el de la salida
	ld a,(0c410h)		;695d   ; 0xC410
	and a			;6960   ; 0?
	jr nz,retoque_410		;6961   ; no: el de 0xC410
	ld a,(0c199h)		;6963   ; 0xC199
	and a			;6966   ; 0?
	ret z			;6967   ; si: nada
	ld a,d			;6968   ; - 3
	sub 003h		;6969   ; - 3
	ld d,a			;696b   ; la mantisa
	ret			;696c   ; y vuelve
retoque_410:		; segun 0xC410: el exponente - 1 o - 2 (con 3, a 0)
	dec b			;696d   ; exponente - 1
	dec a			;696e   ; 1: ya
	ret z			;696f   ; si
	dec b			;6970   ; - 2
	dec a			;6971   ; 2?
	ret z			;6972   ; si
	ld b,000h		;6973   ; 3: a 0
	ld d,000h		;6975   ; la mantisa a 0
	ret			;6977   ; y vuelve
salida_retoque:		; en marcha y con 0xC433 (que cuenta): de 0x1400 revoluciones arriba, se dividen entre 2 con el efecto 0x13 (patina) y el exponente - 3; luego - 2, - 1 y se acaba
	ld a,(0c02ch)		;6978   ; en marcha?
	dec a			;697b   ; en marcha?
	ret nz			;697c   ; no: nada
	ld hl,0c433h		;697d   ; la cuenta
	ld a,(hl)			;6980   ; la cuenta
	and a			;6981   ; 0?
	ret z			;6982   ; 0: nada
	inc (hl)			;6983   ; + 1
	dec a			;6984   ; 1: patina
	jr z,patina		;6985   ; si: patina
	srl a		;6987   ; / 2
	dec a			;6989   ; 2-3
	jr z,retoque2		;698a   ; si: - 2
	dec a			;698c   ; 4-5
	jr z,retoque1		;698d   ; si: - 1
	dec a			;698f   ; 6-7
	jr z,salida_fin		;6990   ; 4: se acaba
patina:		; las revoluciones a la mitad, el chirrido y el exponente - 3
	ld hl,(0c11ah)		;6992   ; las revoluciones
	ld a,h			;6995   ; la alta
	cp 014h		;6996   ; 0x14xx: ya
	jr z,salida_fin		;6998   ; si: se acaba
	srl h		;699a   ; / 2
	rr l		;699c
	ld (0c11ah),hl		;699e   ; las revoluciones
	ld a,013h		;69a1   ; el chirrido
	call 09003h		;69a3   ; -> son2fm entrada_pide o son2 entrada_pide
	dec b			;69a6   ; el exponente...
	dec b			;69a7   ; ...- 3
	dec b			;69a8
	ret			;69a9   ; y vuelve
retoque2:		; - 2
	dec b			;69aa   ; el exponente - 2
	dec b			;69ab
	ret			;69ac   ; y vuelve
retoque1:		; - 1
	dec b			;69ad   ; el exponente - 1
	ret			;69ae   ; y vuelve
salida_fin:		; 0xC433 = 0
	xor a			;69af   ; 0...
	ld (0c433h),a		;69b0   ; ...0xC433
	ret			;69b3   ; y vuelve
resistencia:		; la resistencia: 0xC450 x el aleron (0xC36C), + 0x80 (exp 8) y otro tanto girando, + o - 0x80 (exp 0x0A) en los eventos de la pista (cuesta), x la relacion, x 0xD0 (exp 0xFB)
	ld hl,(0c450h)		;69b4   ; 0xC450
	ld c,l			;69b7   ; el exponente
	ld de,(0c36ch)		;69b8   ; el aleron
	ld b,e			;69bc   ; el exponente
	call multiplica_f		;69bd   ; x
	ld b,008h		;69c0   ; + 0x80 (exp 8)
	ld d,080h		;69c2
	call suma_f		;69c4   ; sumado
	ld a,(0c40bh)		;69c7   ; girando?
	cp 008h		;69ca   ; 8?
	jr z,resistencia2		;69cc   ; si: recto
	ld b,008h		;69ce   ; + otro
	ld d,080h		;69d0
	call suma_f		;69d2   ; sumado
resistencia2:		; segun el evento de la pista (0xC196)
	ld b,00ah		;69d5   ; 0x80 (exp 0x0A)
	ld d,080h		;69d7
	ld a,(0c196h)		;69d9   ; el evento
	sub 002h		;69dc   ; 2-3: sube
	cp 002h		;69de
	jr c,resistencia_sube		;69e0
	sub 003h		;69e2   ; 5-7: baja
	cp 003h		;69e4
	jr nc,resistencia3		;69e6
	call resta_f		;69e8   ; bajando: -
	jr resistencia3		;69eb   ; y sigue
resistencia_sube:		; subiendo: +
	call suma_f		;69ed   ; sumado
resistencia3:		; x la relacion y x 0xD0 (exp 0xFB)
	ld l,c			;69f0   ; el exponente en L
	push hl			;69f1   ; a salvo
	call relacion		;69f2   ; la relacion
	ld d,h			;69f5   ; la relacion
	ld b,c			;69f6   ; el exponente
	pop hl			;69f7   ; HL otra vez
	ld c,l			;69f8   ; el exponente
	call divide_f		;69f9   ; x
	ld d,0d0h		;69fc   ; 0xD0...
	ld b,0fbh		;69fe   ; ...exp 0xFB
	call multiplica_f		;6a00   ; x
	ret			;6a03   ; vuelve
a_entero:		; el numero en coma flotante (H mantisa, C exponente) a entero en HL: H x 2^(C - 7); con C de 15 o mas, 0xFFFF; negativo, 0
	ld l,h			;6a04   ; la mantisa
	ld h,000h		;6a05   ; en HL
	ld a,c			;6a07   ; el exponente
	and a			;6a08   ; el signo
	jp m,a_ent_cero		;6a09   ; negativo: 0
	sub 007h		;6a0c   ; - 7
	ret z			;6a0e   ; 7: tal cual
	jr c,a_ent_der		;6a0f   ; menos de 7: hacia la derecha
	cp 008h		;6a11   ; 15 o mas: 0xFFFF
	jr nc,a_ent_max		;6a13   ; si
	ld b,a			;6a15   ; cuantas veces
a_ent_izq:		; x 2 cada vez
	add hl,hl			;6a16   ; x 2
	djnz a_ent_izq		;6a17   ; las B
	ret			;6a19   ; y vuelve
a_ent_der:		; / 2 cada vez
	neg		;6a1a   ; cuantas veces
	ld b,a			;6a1c   ; en B
	ld a,l			;6a1d   ; la baja
a_ent_der1:		; uno
	srl h		;6a1e   ; / 2
	rra			;6a20
	djnz a_ent_der1		;6a21   ; las B
	ld l,a			;6a23   ; L
	ret			;6a24   ; y vuelve
a_ent_max:		; 0xFFFF
	ld hl,0ffffh		;6a25   ; el tope
	ret			;6a28   ; y vuelve
a_ent_cero:		; 0
	ld hl,00000h		;6a29   ; 0
	ret			;6a2c   ; y vuelve
a_flotante:		; HL entero a coma flotante: se corre a la izquierda hasta el bit 15 (H = mantisa) y C = 7 - lo corrido (0 si HL es 0)
	ld c,007h		;6a2d   ; exponente 7
normaliza:		; hasta el bit 15
	ld a,h			;6a2f   ; 0?
	or l			;6a30
	jr nz,normaliza1		;6a31   ; no: a normalizar
	ld c,a			;6a33   ; C = 0
	ret			;6a34   ; y vuelve
normaliza1:		; uno
	bit 7,h		;6a35   ; bit 15?
	ret nz			;6a37   ; si: ya
	add hl,hl			;6a38   ; x 2...
	dec c			;6a39   ; ...y el exponente - 1
	jr normaliza1		;6a3a   ; otra vez
multiplica_f:		; (H, C) x (D, B): exponentes sumados y mantisas multiplicadas (8 x 8)
	ld a,c			;6a3c   ; los exponentes
	add a,b			;6a3d
	ld c,a			;6a3e   ; C
	ld b,008h		;6a3f   ; 8 bits
	ld e,d			;6a41   ; E = D
	ld l,000h		;6a42   ; L = 0
	ld d,l			;6a44   ; D = 0
multf_bit:		; un bit
	add hl,hl			;6a45   ; x 2
	jr nc,multf_sig		;6a46   ; sin el bit: nada
	add hl,de			;6a48   ; + DE
multf_sig:		; sigue
	djnz multf_bit		;6a49   ; los 8
	inc c			;6a4b   ; + 1 al exponente
	call normaliza		;6a4c   ; normaliza
	ret			;6a4f   ; y vuelve
divide_f:		; (H, C) / (D, B); entre 0, lo mas grande (H = 0xFF, C = 0x7F); 0 entre algo, 0
	ld a,d			;6a50   ; entre 0?
	and a			;6a51   ; 0?
	jr z,divf_max		;6a52   ; si: lo mas grande
	ld a,h			;6a54   ; 0?
	and a			;6a55   ; 0?
	jr nz,divf		;6a56   ; no: a dividir
	ld c,a			;6a58   ; C = 0
	ret			;6a59   ; y vuelve
divf:		; los exponentes restados y las mantisas divididas
	ld a,c			;6a5a   ; los exponentes
	sub b			;6a5b
	ld c,a			;6a5c   ; C
	ld b,000h		;6a5d   ; B = 0
	ld a,h			;6a5f   ; H < D?
	cp d			;6a60
	jr nc,divf_prep		;6a61   ; no
	dec b			;6a63   ; uno menos
divf_prep:		; la division
	ld l,h			;6a64   ; L = H
	xor a			;6a65   ; A = 0
	ld e,d			;6a66   ; E = D
	ld h,a			;6a67   ; H = 0
	ld d,h			;6a68   ; D = 0
divf_bit:		; cabe?
	and a			;6a69   ; sin acarreo
	sbc hl,de		;6a6a   ; cabe?
	jr c,divf_no		;6a6c   ; no
	inc a			;6a6e   ; 1
divf_sig:		; el siguiente
	add a,a			;6a6f   ; x 2
	add hl,hl			;6a70   ; el resto x 2
	and a			;6a71   ; el bit 7?
	jp p,divf_bit		;6a72   ; hasta llenar la mantisa
	ld h,a			;6a75   ; la mantisa
	ld a,c			;6a76   ; el exponente
	add a,b			;6a77   ; + B
	ld c,a			;6a78   ; C
	ret			;6a79   ; y vuelve
divf_no:		; no cabe
	add hl,de			;6a7a   ; se devuelve
	jr divf_sig		;6a7b   ; el siguiente
divf_max:		; 0xFF, 0x7F
	ld h,0ffh		;6a7d   ; 0xFF
	ld c,07fh		;6a7f   ; 0x7F
	ret			;6a81   ; y vuelve
suma_f:		; (H, C) + (D, B): igualados los exponentes, las mantisas sumadas
	call iguala		;6a82   ; iguala
	ld a,h			;6a85   ; suma
	add a,d			;6a86   ; + D
	jr nc,sumf_norm		;6a87   ; sin pasarse
	rra			;6a89   ; se corre y el exponente + 1
	inc c			;6a8a   ; + 1
sumf_norm:		; normaliza
	ld h,a			;6a8b   ; H
	ld l,000h		;6a8c   ; L = 0
	call normaliza		;6a8e   ; normaliza
	ret			;6a91   ; y vuelve
resta_f:		; (H, C) - (D, B); acarreo si da negativo (y se da su valor absoluto)
	call iguala		;6a92   ; iguala
	ld b,000h		;6a95   ; B = 0
	ld a,h			;6a97   ; resta
	sub d			;6a98   ; - D
	jr nc,restf_norm		;6a99   ; positiva
	neg		;6a9b   ; negativa: su valor
	ld h,a			;6a9d   ; H
	ld l,000h		;6a9e   ; L = 0
	call normaliza		;6aa0   ; normaliza
	scf			;6aa3   ; acarreo: negativo
	ret			;6aa4   ; y vuelve
restf_norm:		; normaliza
	ld h,a			;6aa5   ; H
	ld l,000h		;6aa6   ; L = 0
	call normaliza		;6aa8   ; normaliza
	ret			;6aab   ; y vuelve
iguala:		; corre a la derecha la mantisa del menor exponente; C = el mayor
	ld a,c			;6aac   ; la diferencia
	sub b			;6aad   ; - B
	ret z			;6aae   ; iguales
	jp p,iguala_d		;6aaf   ; el de C es mayor
	ld c,b			;6ab2   ; C = B
	neg		;6ab3   ; en positivo
	cp 008h		;6ab5   ; 8 o mas: H = 0
	jr c,iguala_h		;6ab7   ; no
	ld h,000h		;6ab9   ; H = 0
	ret			;6abb   ; y vuelve
iguala_h:		; H corrido
	ld b,a			;6abc   ; cuantas
iguala_h1:		; uno
	srl h		;6abd   ; / 2
	djnz iguala_h1		;6abf   ; las demas
	ret			;6ac1   ; y vuelve
iguala_d:		; D corrido (8 o mas: 0)
	cp 008h		;6ac2   ; 8 o mas?
	jr c,iguala_d0		;6ac4   ; no
	ld d,000h		;6ac6   ; D = 0
	ret			;6ac8   ; y vuelve
iguala_d0:		; sigue
	ld b,a			;6ac9   ; cuantas
iguala_d1:		; uno
	srl d		;6aca   ; / 2
	djnz iguala_d1		;6acc   ; las demas
	ret			;6ace   ; y vuelve
boxes_pantalla:		; el paso 4 de la carrera: la parada en boxes. Cada cuadro, las tablas de sprites, los marcadores (si 0xC026 no es 0) y el subpaso 0xC026 de la tabla 0x6AE4
	call 01ab3h		;6acf   ; -> carr3a sprites_arriba | la tabla de sprites de arriba
	call 01ac9h		;6ad2   ; -> carr3a sprites_abajo16 | y la de abajo
	ld a,(0c026h)		;6ad5   ; el subpaso
	and a			;6ad8
	jr z,boxes_paso		;6ad9
	call 01cfdh		;6adb   ; -> carr3a marcadores | los marcadores
boxes_paso:		; a su rutina
	ld a,(0c026h)		;6ade
	call 08075h		;6ae1   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_boxes: 0 = prepara, 1 = espera, 2 = el GP, 3-4 = el menu, 5 =
;   los testigos, 6 = arreglos, 7 = espera, 8 = sale, 9 = otra vez la carrera
;   0x6ae4..0x6af8  (20 bytes)
DATA_tabla_boxes:
	defb 0f8h,06ah,02ah,06bh,03dh,06bh,04ch,06bh,057h,06bh,069h,06bh,071h,06bh,086h,06bh	; 6ae4  .j*k=kLkWkikqk.k
	defb 08ch,06bh,099h,06bh	; 6af4

; ======================================================================
; CODIGO 0x6af8..0x6bb1  (185 bytes)
; ======================================================================


boxes_prepara:		; pantalla negra, modo_carrera, los dibujos de boxes y de los ajustes, la pantalla, la musica (bloque 10 y cancion 5) y la pantalla visible
	call 08116h		;6af8   ; -> carg2 apaga_pantalla | pantalla negra
	call 08e83h		;6afb   ; -> carg2 modo_carrera | modo_carrera
	call 00469h		;6afe   ; -> carr3a lee_todo | los dibujos de los ajustes
	call copia_ajustes		;6b01
	call dibujo_0		;6b04
	call dibujos_1_2		;6b07
	call fuentes_boxes		;6b0a
	call boxes_dibujos		;6b0d
	call figuras_fijas		;6b10
	ld a,00ah		;6b13   ; el bloque 10 de musica
	call 0897dh		;6b15   ; -> carg2 lee_extra
	call 08136h		;6b18   ; -> carg2 enciende_sprites | los sprites...
	call 08109h		;6b1b   ; -> carg2 enciende_pantalla | ...y la pantalla
	ld a,005h		;6b1e   ; la cancion 5
	call 09003h		;6b20   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,001h		;6b23   ; 0xC042 = 1
	ld (0c042h),a		;6b25
	jr boxes_sig		;6b28
boxes_espera:		; espera (0x6E60); luego 0xCB54 = 0, la espera de 0x40, sprites limpios y 0x7270
	call entra_boxes		;6b2a   ; entra
	ret nc			;6b2d   ; aun no
	xor a			;6b2e
	ld (0cb54h),a		;6b2f   ; paso 0
	call espera_40		;6b32   ; 0x40
	call limpia_sprites_b		;6b35   ; sprites limpios
	call prepara_boxes		;6b38   ; los dibujos de los mecanicos
	jr boxes_sig2		;6b3b   ; y el paso siguiente
boxes_gp:		; fuera del GRAND PRIX con RACE, sigue; en el, los subpasos de 0xCB62
	call es_gp_race2		;6b3d   ; GRAND PRIX con RACE?
	jr c,boxes_sig2		;6b40
	call gp_paso		;6b42   ; su paso
	ret nc			;6b45
	call espera_40		;6b46
	jp gp_vuelta		;6b49
boxes_menu:		; prepara el menu
	call dibujos_7_8		;6b4c   ; los dibujos 7 y 8
	call textos_menu		;6b4f   ; los textos
	call menu_pinta		;6b52   ; las opciones
	jr boxes_sig		;6b55   ; y el paso siguiente
boxes_elige:		; el menu (0x6CFB) hasta que se acepta
	call boxes_menu_cuadro		;6b57   ; el menu
	ret nc			;6b5a   ; aun no
	call dibujos_9_10		;6b5b   ; los dibujos
	call dibujo_11		;6b5e   ; el 11
	call textos_1		;6b61   ; los textos
	call pinta_tiempo		;6b64   ; el reloj
	jr boxes_sig		;6b67
boxes_testigos:		; los testigos de la cabina
	call testigos_apaga		;6b69
	call 01e3eh		;6b6c   ; -> carr3a testigos_otra_vez
	jr boxes_sig		;6b6f
boxes_arregla:		; lo que se ha pedido se arregla (0x72AE) y se vuelve a pintar
	call arreglos		;6b71   ; los arreglos
	ret nc			;6b74
	call suma_parada		;6b75   ; el tiempo a la vuelta
	call orden_rivales		;6b78   ; el orden de los rivales
	call limpia_sprites_b		;6b7b
	call figuras_fijas		;6b7e
	call dibujo_12		;6b81
	jr boxes_sig		;6b84
boxes_espera2:		; espera (0x6EED)
	call sale_boxes		;6b86   ; sale
	ret nc			;6b89   ; aun no
	jr boxes_sig		;6b8a   ; y el paso siguiente
boxes_sale:		; el coche al centro, la musica parada y pantalla negra
	call coche_centro		;6b8c   ; el coche al centro
	ld a,001h		;6b8f   ; orden 1 a la musica
	call 09003h		;6b91   ; -> son2fm entrada_pide o son2 entrada_pide
	call 08116h		;6b94   ; -> carg2 apaga_pantalla | pantalla negra
	jr boxes_sig		;6b97
boxes_fin:		; la carrera al paso 6 (se vuelve a leer)
	ld a,006h		;6b99   ; 6
	ld hl,0c00fh		;6b9b   ; el paso del programa
	ld (hl),a			;6b9e   ; guardado
	ret			;6b9f   ; y vuelve
boxes_sig:		; 0xCB59 = 0 y subpaso + 1
	ld hl,0cb59h		;6ba0   ; 0xCB59...
	xor a			;6ba3   ; ...= 0
	ld (hl),a			;6ba4
boxes_sig2:		; 0xC026 + 1
	ld hl,0c026h		;6ba5   ; el subpaso...
	inc (hl)			;6ba8   ; ...+ 1
	ret			;6ba9   ; y vuelve
espera_40:		; 0xCB59 = 0x40
	ld a,040h		;6baa   ; 0x40...
	ld hl,0cb59h		;6bac   ; ...a 0xCB59
	ld (hl),a			;6baf
	ret			;6bb0   ; y vuelve

; ----------------------------------------------------------------------
; DATOS resto: 5 bytes que nadie lee
;   0x6bb1..0x6bb6  (5 bytes)
DATA_6BB1:
	defb 021h,059h,0cbh,035h,0c9h	; 6bb1

; ======================================================================
; CODIGO 0x6bb6..0x6bcb  (21 bytes)
; ======================================================================


es_gp_race2:		; acarreo si es el GRAND PRIX con RACE
	ld a,(0c047h)		;6bb6   ; GRAND PRIX?
	sub 001h		;6bb9
	ret nc			;6bbb
	ld a,(0c04eh)		;6bbc   ; RACE?
	sub 001h		;6bbf
	ccf			;6bc1
	ret			;6bc2
gp_vuelta:		; vuelve a boxes_gp
	jr $-35		;6bc3
gp_paso:		; el subpaso 0xCB62 de la tabla 0x6BCB
	ld a,(0cb62h)		;6bc5
	call 08075h		;6bc8   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_gp: 0x6BD5, 0x6BDA, 0x6BE7, 0x6BF1, 0x6BF9
;   0x6bcb..0x6bd5  (10 bytes)
DATA_tabla_gp:
	defb 0d5h,06bh,0dah,06bh,0e7h,06bh,0f1h,06bh,0f9h,06bh	; 6bcb  .k.k.k.k.k

; ======================================================================
; CODIGO 0x6bd5..0x6ce3  (270 bytes)
; ======================================================================


gp_0:		; 0x7270
	call prepara_boxes		;6bd5
	jr gp_sig		;6bd8
gp_1:		; 0x6E1F, 0x6F4F y el cursor en 10
	call dibujo_13		;6bda   ; el dibujo 13
	call textos_2		;6bdd   ; los textos
	ld a,00ah		;6be0   ; cursor 10
	ld (0cb57h),a		;6be2   ; 0xCB57
	jr gp_sig		;6be5
gp_2:		; la eleccion de dos (0x6DC9); al acabar, cursor 0
	call elige_dos		;6be7   ; elige
	ret nc			;6bea
	xor a			;6beb   ; cursor 0
	ld (0cb57h),a		;6bec
	jr gp_sig		;6bef
gp_3:		; sprites limpios y 0x6E3E
	call limpia_sprites_b		;6bf1
	call dibujo_14		;6bf4
	jr gp_sig		;6bf7
gp_4:		; con 0xCB90, al subpaso 8 de boxes (sale); sin el, fin con acarreo
	ld a,(0cb90h)		;6bf9
	and a			;6bfc
	jr z,gp_fin		;6bfd
	jr gp_sale		;6bff
gp_sig:		; 0xCB62 + 1
	ld hl,0cb62h		;6c01   ; el paso...
	inc (hl)			;6c04   ; ...+ 1
	ret			;6c05   ; y vuelve
gp_fin:		; 0xCB62 = 0 y acarreo
	xor a			;6c06   ; 0...
	ld (0cb62h),a		;6c07   ; ...0xCB62
	scf			;6c0a   ; acarreo
	ret			;6c0b
gp_sale:		; 0xCB62 = 0 y 0xC026 = 8
	xor a			;6c0c   ; paso 0
	ld (0cb62h),a		;6c0d
	ld a,008h		;6c10   ; al 8: sale
	ld (0c026h),a		;6c12
	ret			;6c15
boxes_dibujos:		; los colores de los ajustes, sprites limpios, opciones a 0, 0x757D, variables, cuenta, el orden de los rivales y 0xCB7F = el tipo de neumatico
	call boxes_colores		;6c16   ; los colores
	call limpia_sprites_b		;6c19   ; sprites limpios
	call opciones_a_0		;6c1c   ; las opciones a 0
	call opciones_iniciales		;6c1f   ; su estado inicial
	call boxes_vars		;6c22   ; las variables
	call cuenta_a_0		;6c25   ; el reloj
	call orden_rivales		;6c28   ; los rivales
	ld a,(0c352h)		;6c2b   ; el neumatico (0xC352)
	ld (0cb7fh),a		;6c2e
	ret			;6c31
boxes_colores:		; 6 colores de la paleta de la tabla 0x7643[ajustes]: (color, rojo-azul, verde)
	ld a,(0c060h)		;6c32   ; los ajustes
	ld hl,07643h		;6c35
	call 08062h		;6c38   ; -> carg2 palabra_tabla
	ld b,006h		;6c3b   ; 6 colores
color_sig:		; uno
	call lee_color		;6c3d   ; un color
	push bc			;6c40   ; a salvo
	push hl			;6c41   ; la lista
	call 08141h		;6c42   ; -> carg2 pon_color | pon_color
	pop hl			;6c45   ; la lista
	pop bc			;6c46   ; la cuenta
	djnz color_sig		;6c47   ; los 6
	ret			;6c49   ; y vuelve
lee_color:		; A, E, D de la lista
	ld a,(hl)			;6c4a   ; el color
	inc hl			;6c4b   ; el siguiente
	ld e,(hl)			;6c4c   ; rojo-azul
	inc hl			;6c4d   ; el siguiente
	ld d,(hl)			;6c4e   ; verde
	inc hl			;6c4f   ; el siguiente
	ret			;6c50   ; y vuelve
limpia_sprites_b:		; 32 sprites con Y = 0xD5 y el cursor (0xCB57) a 0
	ld hl,0c780h		;6c51   ; la copia de los sprites
	ld a,0d5h		;6c54   ; Y = 0xD5
	ld b,020h		;6c56   ; 32 sprites
limpia_uno:		; uno
	ld (hl),a			;6c58   ; Y
	inc hl			;6c59   ; la X
	inc hl			;6c5a   ; 4 bytes
	inc hl			;6c5b
	inc hl			;6c5c
	djnz limpia_uno		;6c5d   ; los demas
	xor a			;6c5f   ; cursor 0
	ld (0cb57h),a		;6c60
	ret			;6c63   ; y vuelve
opciones_a_0:		; las 7 opciones (0xCB70-0xCB76) a 0
	ld hl,0cb70h		;6c64   ; desde 0xCB70
	ld b,007h		;6c67   ; 7
	xor a			;6c69   ; a 0
opcion0:		; una
	ld (hl),a			;6c6a   ; una
	inc hl			;6c6b   ; la siguiente
	djnz opcion0		;6c6c   ; las demas
	ret			;6c6e   ; y vuelve
boxes_vars:		; 0xCB59, 0xCB54 a 0, el desplazamiento (0xC022) y 0xCB63 a 0, 0xCB55 = 0x800, 0xCB67 = 0xA000
	xor a			;6c6f
	ld (0cb59h),a		;6c70   ; 0xCB59 = 0
	ld (0cb54h),a		;6c73   ; paso 0
	ld hl,00000h		;6c76
	ld (0c022h),hl		;6c79   ; sin desplazamiento
	ld (0cb63h),hl		;6c7c
	call nada_6c8f		;6c7f
	ld hl,00800h		;6c82   ; 0xCB55 = 0x800
	ld (0cb55h),hl		;6c85
	ld hl,0a000h		;6c88   ; 0xCB67 = 0xA000
	ld (0cb67h),hl		;6c8b
	ret			;6c8e
nada_6c8f:		; ret
	ret			;6c8f   ; y vuelve
cuenta_a_0:		; 0xCB69 y 0xCB80-0xCB83 a 0
	xor a			;6c90   ; 0
	ld (0cb69h),a		;6c91   ; la opcion 0
	ld hl,0cb80h		;6c94   ; el reloj a 0
	ld (hl),a			;6c97   ; b0
	inc l			;6c98   ; el siguiente
	ld (hl),a			;6c99   ; b1
	inc l			;6c9a   ; el siguiente
	ld (hl),a			;6c9b   ; b2
	inc l			;6c9c   ; el siguiente
	ld (hl),a			;6c9d   ; b3
	inc l			;6c9e   ; el siguiente
	ret			;6c9f   ; y vuelve
coche_centro:		; el coche al centro (0xC404 = 0x80), 0xC410 = 0, 0xCA0B = 0 y su dibujo
	ld a,080h		;6ca0   ; el coche al centro
	ld (0c404h),a		;6ca2   ; el lado del coche
	xor a			;6ca5   ; 0xC410 = 0
	ld (0c410h),a		;6ca6   ; 0xC410
	ld (0ca0bh),a		;6ca9   ; 0xCA0B = 0
	call 03577h		;6cac   ; -> carr3a coche_redibuja | su dibujo
	ret			;6caf
orden_rivales:		; segun el puesto: del 1 al 4, 0xC53B = puesto - 5 y las marcas de 0xC53E a 1 hasta el puesto y a 0 despues; del 5 en adelante, 0xC53B = 0 y todas a 1
	ld a,(0c103h)		;6cb0   ; el puesto
	cp 005h		;6cb3   ; 5 o mas?
	jr nc,orden_5		;6cb5
	dec a			;6cb7   ; puesto - 1
	ld b,a			;6cb8
	ld c,a			;6cb9
	sub 004h		;6cba   ; - 4
	ld (0c53bh),a		;6cbc
	ld hl,0c53eh		;6cbf   ; las marcas
	ld a,001h		;6cc2   ; a 1...
	call marcas		;6cc4   ; ...las del puesto
	ld a,004h		;6cc7   ; las demas
	sub c			;6cc9
	ld b,a			;6cca
	xor a			;6ccb   ; a 0
	call marcas		;6ccc
	ret			;6ccf
orden_5:		; del 5 en adelante
	xor a			;6cd0   ; 0xC53B = 0
	ld (0c53bh),a		;6cd1
	ld b,004h		;6cd4   ; las 4...
	ld a,001h		;6cd6   ; ...a 1
	ld hl,0c53eh		;6cd8
marcas:		; B marcas = A, de 4 en 4 bytes
	ld (hl),a			;6cdb   ; la marca
	inc l			;6cdc   ; 4 bytes por entrada
	inc l			;6cdd
	inc l			;6cde
	inc l			;6cdf
	djnz marcas		;6ce0
	ret			;6ce2

; ----------------------------------------------------------------------
; DATOS cursor_pos: 12 palabras: Y y X del sprite del cursor por opcion
;   0x6ce3..0x6cfb  (24 bytes)
DATA_cursor_pos:
	defb 008h,0a0h,010h,0a0h,018h,0a0h,020h,0a0h,028h,0a0h,030h,0a0h,038h,0a0h,040h,0a0h	; 6ce3  ...... .(.0.8.@.
	defb 038h,0d0h,038h,0e8h,008h,0a0h,010h,0a0h	; 6cf3  8.8.....

; ======================================================================
; CODIGO 0x6cfb..0x6fbd  (706 bytes)
; ======================================================================


boxes_menu_cuadro:		; el cursor, sus dibujos y la tecla pulsada; Z si nada
	call pon_cursor		;6cfb   ; el cursor
	call menu_pinta		;6cfe   ; las opciones
	call tecla		;6d01   ; la tecla
	ret z			;6d04   ; nada
	call menu_tecla		;6d05   ; la accion
	ex af,af'			;6d08   ; el resultado a salvo
	call menu_neum		;6d09   ; el submenu
	ex af,af'			;6d0c   ; otra vez
	ret			;6d0d   ; y vuelve
pon_cursor:		; el sprite del cursor (0xC780) en la opcion 0xCB57
	ld a,(0cb57h)		;6d0e   ; la opcion
	ld hl,06ce3h		;6d11   ; la tabla de posiciones
	call 08062h		;6d14   ; -> carg2 palabra_tabla
	ld (0c780h),hl		;6d17   ; Y y X del cursor
	ret			;6d1a   ; y vuelve
tecla:		; HL = 0xCB57, C = lo recien pulsado (0xC007), Z si nada
	ld hl,0cb57h		;6d1b   ; el cursor
	ld a,(0c007h)		;6d1e   ; lo recien pulsado
	ld c,a			;6d21   ; guardado
	and 01fh		;6d22   ; Z si nada
	ret			;6d24   ; y vuelve
menu_tecla:		; arriba o abajo mueven el cursor (efecto 0x10); un disparo cambia la opcion (efecto 0x12) o, en la 7, acepta (efecto 0x11); en el submenu del neumatico (0xCB5A), otra cosa
	ld a,(0cb5ah)		;6d25   ; en el submenu?
	and a			;6d28   ; en el submenu?
	jr nz,neum_tecla		;6d29
	ld a,c			;6d2b   ; arriba o abajo?
	and 003h		;6d2c   ; arriba o abajo?
	jr nz,menu_mueve		;6d2e
	ld a,c			;6d30   ; un disparo?
	and 030h		;6d31   ; un disparo?
	ret z			;6d33
	call menu_acepta		;6d34   ; la 7?
	ret c			;6d37   ; la 7: ya
	push af			;6d38
	ld a,012h		;6d39   ; el efecto 0x12
	call 09003h		;6d3b   ; -> son2fm entrada_pide o son2 entrada_pide
	pop af			;6d3e
	ld a,(hl)			;6d3f   ; la opcion
	ld b,a			;6d40   ; B = la opcion
	ld hl,0cb70h		;6d41   ; su estado
	call 0806bh		;6d44   ; -> carg2 suma_hl
	ld a,(hl)			;6d47   ; su estado
	xor 002h		;6d48   ; el bit 1 cambia
	ld (hl),a			;6d4a   ; cambiado
	ld c,a			;6d4b   ; C
	ret			;6d4c
menu_mueve:		; el cursor arriba o abajo, de 0 a 7 dando la vuelta (efecto 0x10)
	push af			;6d4d
	ld a,010h		;6d4e   ; el efecto 0x10
	call 09003h		;6d50   ; -> son2fm entrada_pide o son2 entrada_pide
	pop af			;6d53
	ld b,(hl)			;6d54   ; el cursor...
	dec b			;6d55   ; ...arriba...
	and 001h		;6d56
	jr nz,menu_pon		;6d58
	inc b			;6d5a   ; ...o abajo
	inc b			;6d5b
menu_pon:		; 0xCB57
	call vuelta8		;6d5c   ; de 0 a 7
	ld (hl),a			;6d5f   ; guardado
	or a			;6d60   ; sin acarreo
	ret			;6d61   ; y vuelve
vuelta8:		; A entre 0 y 7
	ld a,b			;6d62   ; el valor
	ld b,008h		;6d63   ; 8 opciones
	bit 7,a		;6d65   ; negativo?
	jr z,L_6D6A		;6d67   ; no
	add a,b			;6d69   ; + 8
L_6D6A:
	cp b			;6d6a   ; 8 o mas?
	ret c			;6d6b   ; no: vale
	sub b			;6d6c   ; - 8
	ret			;6d6d   ; y vuelve
menu_acepta:		; en la 7: el efecto 0x11, cursor 0 y sin acarreo
	ld a,(hl)			;6d6e   ; la opcion
	cp 007h		;6d6f   ; la 7 (aceptar)?
	jr nz,menu_cf		;6d71
	push af			;6d73
	ld a,011h		;6d74   ; el efecto 0x11
	call 09003h		;6d76   ; -> son2fm entrada_pide o son2 entrada_pide
	pop af			;6d79
	xor a			;6d7a   ; cursor 0
	ld (0cb57h),a		;6d7b
menu_cf:		; ccf
	ccf			;6d7e   ; el acarreo al reves
	ret			;6d7f   ; y vuelve
menu_neum:		; en la opcion 6 marcada, el submenu del neumatico (0xCB5A, cursor 8)
	ld a,b			;6d80   ; la opcion 6?
	cp 006h		;6d81   ; 6?
	ret nz			;6d83   ; no: nada
	ld a,c			;6d84   ; marcada?
	bit 1,a		;6d85   ; el bit 1
	ret z			;6d87   ; no: nada
	ld (0cb5ah),a		;6d88   ; al submenu
	ld a,008h		;6d8b   ; cursor 8
	ld (0cb57h),a		;6d8d   ; 0xCB57
	or a			;6d90   ; sin acarreo
	ret			;6d91   ; y vuelve
neum_tecla:		; en el submenu: izquierda o derecha entre 8 y 9 (efecto 0x10); un disparo elige: 0xCB7F = 0 (seco) o 1 (lluvia), cursor 6 y fuera del submenu
	ld a,c			;6d92   ; izquierda o derecha?
	and 00ch		;6d93   ; izquierda o derecha?
	jr nz,neum_mueve		;6d95
	ld a,c			;6d97   ; un disparo?
	and 030h		;6d98   ; un disparo?
	ret z			;6d9a
	push af			;6d9b
	ld a,012h		;6d9c   ; el efecto 0x12
	call 09003h		;6d9e   ; -> son2fm entrada_pide o son2 entrada_pide
	pop af			;6da1
	ld b,000h		;6da2   ; B = 0
	ld a,(hl)			;6da4   ; 8 o 9
	cp 008h		;6da5   ; el 8: seco
	jr z,neum_elige		;6da7
	inc b			;6da9   ; el 9: lluvia
neum_elige:		; 0xCB7F = B
	ld a,b			;6daa   ; el elegido
	ld (0cb7fh),a		;6dab   ; 0xCB7F
	ld a,006h		;6dae   ; la opcion 6...
	ld (0cb57h),a		;6db0   ; ...otra vez
	xor a			;6db3   ; fuera del submenu
	ld (0cb5ah),a		;6db4
	ret			;6db7   ; y vuelve
neum_mueve:		; el cursor a 8 o 9 (efecto 0x10)
	push af			;6db8
	ld a,010h		;6db9   ; el efecto 0x10
	call 09003h		;6dbb   ; -> son2fm entrada_pide o son2 entrada_pide
	pop af			;6dbe
	ld b,008h		;6dbf   ; 8...
	and 008h		;6dc1   ; ...o 9 con la derecha
	jr z,neum_pon		;6dc3
	ld b,009h		;6dc5
neum_pon:		; el cursor
	ld (hl),b			;6dc7   ; el cursor
	ret			;6dc8   ; y vuelve
elige_dos:		; dos opciones con el cursor: izquierda o derecha cambian (efecto 0x10); un disparo acepta (efecto 0x11) y 0xCB90 = la elegida
	call pon_cursor		;6dc9
	call textos_dos		;6dcc
	ld hl,0cb57h		;6dcf   ; el cursor
	ld a,(0c007h)		;6dd2   ; lo recien pulsado
	ld c,a			;6dd5
	and 01fh		;6dd6   ; nada?
	jr z,dos_nada		;6dd8
	ld a,c			;6dda
	and 003h		;6ddb   ; izquierda o derecha (bits 0-1)?
	jr nz,dos_mueve		;6ddd
	ld a,c			;6ddf
	and 030h		;6de0   ; un disparo?
	ret z			;6de2
	push af			;6de3
	ld a,011h		;6de4   ; el efecto 0x11
	call 09003h		;6de6   ; -> son2fm entrada_pide o son2 entrada_pide
	pop af			;6de9
	ld a,(hl)			;6dea   ; la elegida
	and 001h		;6deb
	ld (0cb90h),a		;6ded   ; 0xCB90
	scf			;6df0   ; acarreo
	ret			;6df1
dos_mueve:		; la otra (efecto 0x10)
	ld a,010h		;6df2   ; el efecto 0x10
	call 09003h		;6df4   ; -> son2fm entrada_pide o son2 entrada_pide
	ld a,(hl)			;6df7
	xor 001h		;6df8   ; la otra
	ld (hl),a			;6dfa
dos_nada:		; sin acarreo
	xor a			;6dfb   ; A = 0
	ret			;6dfc   ; y vuelve
dibujo_0:		; el dibujo de boxes 0
	ld a,000h		;6dfd   ; el 0
	call dibujo_boxes		;6dff   ; pintado
	ret			;6e02   ; y vuelve
dibujos_1_2:		; los 1 y 2
	ld a,001h		;6e03   ; el 1
	call dibujo_boxes		;6e05   ; pintado
	ld a,002h		;6e08   ; el 2
	call dibujo_boxes		;6e0a   ; pintado
	ret			;6e0d   ; y vuelve
dibujos_7_8:		; los 7 y 8
	ld a,007h		;6e0e   ; el 7
	call dibujo_boxes		;6e10   ; pintado
	ld a,008h		;6e13   ; el 8
	call dibujo_boxes		;6e15   ; pintado
	ret			;6e18   ; y vuelve
dibujo_11:		; el 11
	ld a,00bh		;6e19   ; el 11
	call dibujo_boxes		;6e1b   ; pintado
	ret			;6e1e   ; y vuelve
dibujo_13:		; el 13
	ld a,00dh		;6e1f   ; el 13
	call dibujo_boxes		;6e21   ; pintado
	ret			;6e24   ; y vuelve
dibujos_9_10:		; sprites limpios, los 9 y 10 y 0xCB54 = 0
	call limpia_sprites_b		;6e25   ; sprites limpios
	ld a,009h		;6e28   ; el 9
	call dibujo_boxes		;6e2a   ; pintado
	ld a,00ah		;6e2d   ; el 10
	call dibujo_boxes		;6e2f   ; pintado
	ld hl,0cb54h		;6e32   ; paso 0
	xor a			;6e35   ; 0
	ld (hl),a			;6e36   ; guardado
	ret			;6e37   ; y vuelve
dibujo_12:		; el 12
	ld a,00ch		;6e38   ; el 12
	call dibujo_boxes		;6e3a   ; pintado
	ret			;6e3d   ; y vuelve
dibujo_14:		; el 14
	ld a,00eh		;6e3e   ; el 14
	call dibujo_boxes		;6e40   ; pintado
	ret			;6e43   ; y vuelve
copia_ajustes:		; tres copias de 64 x 64 de la pagina 0: (0, 64), (64, 64) y (128, 64) a la fila 64, (64, 0)...
	ld b,003h		;6e44   ; 3
	ld hl,04040h		;6e46   ; desde (64, 64)
copia_aj1:		; una
	push bc			;6e49   ; a salvo
	push hl			;6e4a   ; a salvo
	ld de,00040h		;6e4b   ; a 64 de alto...
	ex de,hl			;6e4e   ; ...origen y destino
	ld bc,04040h		;6e4f   ; 64 x 64
	ld a,000h		;6e52   ; pagina 0
	call 082afh		;6e54   ; -> carg2 copia
	pop hl			;6e57   ; la siguiente
	pop bc			;6e58   ; la cuenta
	ld de,04000h		;6e59   ; 64 a la derecha
	add hl,de			;6e5c   ; + 64
	djnz copia_aj1		;6e5d   ; las 3
	ret			;6e5f   ; y vuelve
entra_boxes:		; el coche entra en boxes: el fondo se desplaza (0xCB63) y frena al llegar (paso 5 de 0xCB54); acarreo al pararse
	call coche_boxes		;6e60   ; los sprites
	call cb67		;6e63   ; 0xCB67
	ld a,(0cb54h)		;6e66   ; el paso
	ld b,a			;6e69   ; guardado
	cp 005h		;6e6a   ; 5: frenando
	jr z,frena_boxes		;6e6c   ; si
	call avanza_boxes		;6e6e   ; avanza
	jr nz,desplaza_boxes		;6e71   ; si: desplaza
	or a			;6e73   ; sin acarreo
	ret			;6e74   ; y vuelve
cb67:		; 0xCB67 (si no es 0) + 0x80 y a 0xCB65
	ld de,00080h		;6e75   ; 0x80
	ld hl,(0cb67h)		;6e78   ; 0xCB67
	ld a,h			;6e7b   ; la alta
	and a			;6e7c   ; 0?
	ret z			;6e7d   ; 0: nada
	add hl,de			;6e7e   ; + 0x80
	ld (0cb67h),hl		;6e7f   ; guardado
	ld (0cb65h),hl		;6e82   ; a 0xCB65
	ret			;6e85   ; y vuelve
avanza_boxes:		; 0xCB63 += 0xCB55; al pasar de 256, el paso (0xCB54) + 1; B = el paso
	ld de,(0cb55h)		;6e86   ; el paso
	ld hl,(0cb63h)		;6e8a   ; + lo avanzado
	add hl,de			;6e8d   ; sumado
	ld (0cb63h),hl		;6e8e   ; guardado
	ld a,h			;6e91   ; la parte alta
	ld hl,0cb54h		;6e92   ; el paso
	jr c,paso_mas		;6e95   ; pasa de 65535: + 1
	and a			;6e97   ; 0?
	jr nz,paso_b		;6e98   ; no: tal cual
paso_mas:		; + 1
	inc (hl)			;6e9a   ; + 1
paso_b:		; B = el paso
	ld b,(hl)			;6e9b   ; B
	ret			;6e9c   ; y vuelve
desplaza_boxes:		; el desplazamiento horizontal de arriba (0xC023) = - 0xCB63 / 256
	ld hl,(0cb63h)		;6e9d   ; lo avanzado
	ld a,h			;6ea0   ; la alta
	neg		;6ea1   ; en negativo
	ld (0c023h),a		;6ea3   ; el desplazamiento de arriba
	or a			;6ea6   ; sin acarreo
	ret			;6ea7   ; y vuelve
frena_boxes:		; frena (las revoluciones bajan de marcha), el paso 0xCB55 baja 16 hasta 0x100; al pararse, revoluciones 0 y acarreo
	call freno_boxes		;6ea8   ; freno
	ld de,0fff0h		;6eab   ; - 16
	ld hl,(0cb55h)		;6eae   ; el paso
	add hl,de			;6eb1   ; - 16
	ld a,h			;6eb2   ; la alta
	and a			;6eb3   ; 0?
	jr nz,pon_paso		;6eb4   ; no: vale
	ld hl,00100h		;6eb6   ; 0x100 como poco
pon_paso:		; 0xCB55 y avanza
	ld (0cb55h),hl		;6eb9   ; el paso
	ld de,(0cb63h)		;6ebc   ; + lo avanzado
	add hl,de			;6ec0
	ld (0cb63h),hl		;6ec1
	ld b,h			;6ec4   ; B = la parte alta
	call desplaza_boxes		;6ec5   ; el fondo se mueve
	ld a,b			;6ec8   ; aun no parado
	and a			;6ec9
	ret nz			;6eca
	ld hl,0c11ah		;6ecb   ; revoluciones a 0
	xor a			;6ece
	ld (hl),a			;6ecf
	inc hl			;6ed0
	ld (hl),a			;6ed1
	scf			;6ed2   ; parado: acarreo
	ret			;6ed3
freno_boxes:		; frena y, por debajo de 0x1388 revoluciones, baja una marcha
	call frena_ya		;6ed4   ; el freno
	ld hl,(0c11ah)		;6ed7   ; las revoluciones
	ld de,01388h		;6eda   ; 0x1388
	call 017e3h		;6edd   ; -> carr3a compara
	ret nc			;6ee0   ; por encima: nada
	ld a,002h		;6ee1   ; baja una marcha
	ld hl,0c11eh		;6ee3   ; la marcha
	call cambio_cual		;6ee6   ; cambia
	call aguja_suave		;6ee9   ; la aguja
	ret			;6eec   ; y vuelve
sale_boxes:		; el coche acelera para salir: desplaza; acarreo al llegar al paso 3
	call coche_boxes		;6eed   ; los sprites del coche
	call sale_motor		;6ef0   ; el motor
	call sale_avanza		;6ef3   ; avanza
	call desplaza_boxes		;6ef6   ; el fondo
	ld a,(0cb54h)		;6ef9   ; el paso
	cp 003h		;6efc   ; 3?
	ccf			;6efe
	ret			;6eff
sale_motor:		; una espera y el motor como en carrera (curva, cambio, acelerar, frenar, revoluciones, velocidad, aguja)
	call espera_898		;6f00   ; una espera
	ld hl,(0c11ah)		;6f03   ; las revoluciones de antes
	ld (0c037h),hl		;6f06
	call curva_tramo		;6f09   ; la curva
	call cambio		;6f0c   ; el cambio
	call acelera		;6f0f   ; el acelerador
	call freno		;6f12   ; el freno
	call pasado		;6f15   ; pasado de vueltas
	call c410		;6f18
	call velocidad_j		;6f1b   ; la velocidad
	call aguja_suave		;6f1e   ; la aguja
	ret			;6f21
espera_898:		; un bucle de 0x898 vueltas
	ld hl,00898h		;6f22
espera1:		; una
	dec hl			;6f25   ; una menos
	ld a,l			;6f26
	or h			;6f27
	jr nz,espera1		;6f28   ; hasta 0
	ret			;6f2a
sale_avanza:		; 0xCB63 += velocidad / 2; al pasar de 65535, el paso + 1
	ld de,(0c114h)		;6f2b   ; la velocidad
	nop			;6f2f   ; tres nop
	nop			;6f30
	nop			;6f31
	srl d		;6f32   ; / 2
	rr e		;6f34
	xor a			;6f36
	ld hl,(0cb63h)		;6f37   ; + lo avanzado
	add hl,de			;6f3a
	jr nc,pon_cb63		;6f3b
	ld a,(0cb54h)		;6f3d   ; el paso + 1
	inc a			;6f40
	ld (0cb54h),a		;6f41
pon_cb63:		; 0xCB63
	ld (0cb63h),hl		;6f44   ; 0xCB63
	ret			;6f47   ; y vuelve
textos_menu:		; los 10 textos del menu (lista 0)
	ld bc,00a00h		;6f48   ; 10 de la 0
	call textos		;6f4b   ; escritos
	ret			;6f4e   ; y vuelve
textos_2:		; 4 textos de la lista 2
	ld bc,00402h		;6f4f   ; 4 de la 2
	call textos		;6f52   ; escritos
	ret			;6f55   ; y vuelve
textos_1:		; 3 de la lista 1
	ld bc,00301h		;6f56   ; 3 de la 1
	call textos		;6f59   ; escritos
	ret			;6f5c   ; y vuelve
textos:		; B textos de la lista C, uno debajo de otro
	xor a			;6f5d   ; desde el 0
	ld (0cb52h),a		;6f5e   ; 0xCB52
texto_sig:		; uno: en blanco y con 0xCA10 = 2
	push bc			;6f61   ; la cuenta
	call texto_de		;6f62   ; el texto
	push hl			;6f65   ; a salvo
	call texto_pos		;6f66   ; su posicion
	pop hl			;6f69   ; el texto
	ld c,000h		;6f6a   ; sin sumar nada
	ld a,002h		;6f6c   ; fuente 2
	ld (0ca10h),a		;6f6e   ; 0xCA10 = 2
	call texto_b		;6f71   ; se escribe
	ld hl,0cb52h		;6f74   ; el siguiente
	inc (hl)			;6f77   ; + 1
	pop bc			;6f78   ; la cuenta
	djnz texto_sig		;6f79   ; los demas
	ret			;6f7b   ; y vuelve
texto_de:		; HL = el texto 0x7357[0x7351[C][n]]
	ld a,c			;6f7c   ; la lista
	ld hl,07351h		;6f7d   ; la tabla de listas
	call 08062h		;6f80   ; -> carg2 palabra_tabla
	ld a,(0cb52h)		;6f83   ; el texto n
	call 0806bh		;6f86   ; -> carg2 suma_hl
	ld a,(hl)			;6f89   ; su numero
	ld hl,07357h		;6f8a   ; la tabla de textos
	call 08062h		;6f8d   ; -> carg2 palabra_tabla
	ret			;6f90
texto_pos:		; DE = la posicion 0x734B[C] + n x 8 en vertical
	ld a,c			;6f91   ; la lista
	ld hl,0734bh		;6f92   ; la tabla de posiciones
	call 08062h		;6f95   ; -> carg2 palabra_tabla
	ex de,hl			;6f98   ; en DE
	ld a,(0cb52h)		;6f99   ; el texto n...
	add a,a			;6f9c   ; ...x 8 lineas
	add a,a			;6f9d
	add a,a			;6f9e
	add a,e			;6f9f   ; + la y
	ld e,a			;6fa0   ; E
	ret			;6fa1   ; y vuelve
menu_pinta:		; el tipo de neumatico y las 10 opciones con su color segun su estado (0x80 nada, 0xA0, 0xC0)
	call neum_tipo		;6fa2   ; el tipo de neumatico
	xor a			;6fa5   ; desde la 0
	ld (0cb53h),a		;6fa6   ; 0xCB53
menu_opcion:		; una
	call color_opcion		;6fa9   ; su color
	call texto_opcion		;6fac   ; su texto
	call texto_xy_b		;6faf   ; se escribe
	ld hl,0cb53h		;6fb2   ; la siguiente
	inc (hl)			;6fb5   ; + 1
	ld a,(hl)			;6fb6   ; cual
	cp 00ah		;6fb7   ; las 10
	call nz,menu_opcion		;6fb9   ; no: otra
	ret			;6fbc   ; y vuelve

; ----------------------------------------------------------------------
; DATOS resto: 19 bytes que nadie lee
;   0x6fbd..0x6fd0  (19 bytes)
DATA_6FBD:
	defb 03ah,078h,0cbh,021h,047h,074h,0cdh,066h,074h,03ah,079h,0cbh,021h,04bh,074h,0cdh	; 6fbd  :x.!Gt.ft:y.!Kt.
	defb 066h,074h,0c9h	; 6fcd

; ======================================================================
; CODIGO 0x6fd0..0x7033  (99 bytes)
; ======================================================================


color_opcion:		; C = 0x80, 0xA0 o 0xC0 segun el estado de la opcion (0, 1, 2)
	ld a,(0cb53h)		;6fd0   ; la opcion
	ld hl,0cb70h		;6fd3   ; su estado
	call 0806bh		;6fd6   ; -> carg2 suma_hl
	ld a,(hl)			;6fd9   ; el estado
	ld c,080h		;6fda   ; 0: 0x80
	and a			;6fdc   ; 0?
	jr z,sale_color		;6fdd   ; si
	ld c,0a0h		;6fdf   ; 1: 0xA0
	dec a			;6fe1   ; 1?
	jr z,sale_color		;6fe2   ; si
	ld c,0c0h		;6fe4   ; 2: 0xC0
sale_color:		; vuelve
	ret			;6fe6   ; y vuelve
neum_tipo:		; 0xCB78/0xCB79 = (0, 2) o (2, 0) segun el neumatico elegido (0xCB7F)
	ld a,(0cb7fh)		;6fe7   ; el neumatico
	ld bc,00002h		;6fea   ; (0, 2)
	and a			;6fed   ; 0?
	jr nz,L_6FF3		;6fee   ; no: (0, 2)
	ld bc,00200h		;6ff0   ; (2, 0)
L_6FF3:
	ld hl,0cb78h		;6ff3   ; 0xCB78...
	ld (hl),b			;6ff6   ; ...= B
	inc hl			;6ff7   ; el siguiente
	ld (hl),c			;6ff8   ; ...= C
	ret			;6ff9   ; y vuelve
texto_opcion:		; HL = el texto 0x73E9[n]
	ld hl,073e9h		;6ffa   ; la tabla
texto_n:		; HL = palabra n de la tabla HL
	ld a,(0cb53h)		;6ffd
	call 08062h		;7000   ; -> carg2 palabra_tabla
	ret			;7003
textos_dos:		; los dos textos de 0x744F
	xor a			;7004   ; desde el 0
	ld (0cb53h),a		;7005   ; 0xCB53
texto_dos:		; uno
	ld c,080h		;7008   ; color 0x80
	ld hl,0744fh		;700a   ; los dos textos
	call texto_n		;700d   ; el n
	call texto_xy_b		;7010   ; se escribe
	ld hl,0cb53h		;7013   ; el siguiente
	inc (hl)			;7016   ; + 1
	ld a,(hl)			;7017   ; cual
	cp 002h		;7018   ; los 2
	call nz,texto_dos		;701a   ; no: otro
	ret			;701d   ; y vuelve
codigo_texto:		; un codigo de 0x80 en adelante en un texto: su rutina de la tabla 0x7033 y 0x7119
	sub 080h		;701e   ; el codigo - 0x80
	ld hl,07033h		;7020   ; la tabla de rutinas
	call 08062h		;7023   ; -> carg2 palabra_tabla
	call salta_hl		;7026   ; a su rutina
	ld hl,0cb5ch		;7029   ; el paso siguiente del guion
	ld a,(hl)			;702c   ; el paso
	inc (hl)			;702d   ; + 1
	ld b,a			;702e   ; en B
	jp guion_paso		;702f   ; a seguir
salta_hl:		; jp (hl)
	jp (hl)			;7032   ; a la rutina

; ----------------------------------------------------------------------
; DATOS codigos_texto: 13 palabras: las rutinas de los codigos de los textos
;   0x7033..0x704d  (26 bytes)
DATA_codigos_texto:
	defb 037h,070h,042h,070h,03eh,005h,0cdh,04dh,070h,03eh,006h,0cdh,04dh,070h,0c9h,03eh	; 7033  7pBp>..Mp>..Mp.>
	defb 003h,0cdh,04dh,070h,03eh,004h,0cdh,04dh,070h,0c9h	; 7043  ..Mp>..Mp.

; ======================================================================
; CODIGO 0x704d..0x729f  (594 bytes)
; ======================================================================


dibujo_boxes:		; el dibujo n de boxes: una copia de la tabla 0x75CB (8 bytes por dibujo)
	call dibujo_entrada		;704d   ; la entrada
	call dibujo_lee		;7050   ; sus datos
	call 082afh		;7053   ; -> carg2 copia
	ret			;7056   ; y vuelve
dibujo_entrada:		; HL = 0x75CB + n x 8
	ld l,a			;7057   ; n
	ld h,000h		;7058   ; en HL
	add hl,hl			;705a   ; x 8
	add hl,hl			;705b
	add hl,hl			;705c
	ex de,hl			;705d   ; en DE
	ld hl,075cbh		;705e   ; + la tabla
	add hl,de			;7061   ; la entrada
	ret			;7062   ; y vuelve
dibujo_lee:		; A = paginas, C, B, E, D, H, L de la entrada
	ld a,(hl)			;7063   ; A = paginas
	inc hl			;7064   ; el siguiente
	inc hl			;7065   ; salta un byte
	ld c,(hl)			;7066   ; C, B: alto y ancho
	inc hl			;7067   ; el siguiente
	ld b,(hl)			;7068   ; B = ancho
	inc hl			;7069   ; el siguiente
	ld e,(hl)			;706a   ; E, D: destino
	inc hl			;706b   ; el siguiente
	ld d,(hl)			;706c   ; D
	inc hl			;706d   ; el siguiente
	ex af,af'			;706e   ; A a salvo
	ld a,(hl)			;706f   ; L, H: origen
	inc hl			;7070   ; el siguiente
	ld h,(hl)			;7071   ; H
	ld l,a			;7072   ; L
	ex af,af'			;7073   ; A otra vez
	ret			;7074   ; y vuelve
pinta_tiempo:		; las 6 cifras de 0xCB80-0xCB85 (de la ultima a la primera) en (0x10, 0x10), separadas de 8 en 8 y 16 cada dos
	ld hl,0cb85h		;7075   ; desde la ultima
	ld de,01010h		;7078   ; en (0x10, 0x10)
	ld b,006h		;707b   ; 6 cifras
tiempo_cifra:		; una
	ld a,002h		;707d   ; fuente 2
	ld (0ca10h),a		;707f   ; 0xCA10 = 2
	ld a,(hl)			;7082   ; la cifra
	add a,040h		;7083   ; + 0x40
	call letra_b		;7085   ; escrita
	ld c,008h		;7088   ; 8 a la derecha...
	ld a,b			;708a   ; la cuenta
	bit 0,a		;708b   ; par?
	jr z,tiempo_sig		;708d   ; si: 8
	ld c,010h		;708f   ; ...o 16
tiempo_sig:		; la siguiente posicion
	ld a,d			;7091   ; x...
	add a,c			;7092   ; ...+ C
	ld d,a			;7093   ; guardada
	dec hl			;7094   ; la anterior
	djnz tiempo_cifra		;7095   ; las demas
	ret			;7097   ; y vuelve
suma_parada:		; el tiempo de la parada (0xCB82-0xCB85) se suma al de la vuelta (0xC184, 0xC185) en BCD
	ld de,0cb82h		;7098   ; los segundos de la parada
	ld a,(de)			;709b
	ld b,a			;709c
	inc de			;709d
	ld a,(de)			;709e
	call dos_cifras_bin		;709f   ; a binario
	ld b,a			;70a2
	ld hl,0c184h		;70a3   ; los de la vuelta
	ld a,(hl)			;70a6
	call bcd_bin2		;70a7   ; a binario
	add a,b			;70aa   ; +
	call bin_bcd		;70ab   ; a BCD
	ld (hl),a			;70ae   ; se guardan
	inc de			;70af   ; los minutos
	inc hl			;70b0
	ld a,(de)			;70b1
	ld b,a			;70b2
	inc de			;70b3
	ld a,(de)			;70b4
	call dos_cifras_bin		;70b5   ; a binario
	add a,c			;70b8   ; + lo que paso de 60
	ld b,a			;70b9
	ld a,(hl)			;70ba
	call bcd_bin2		;70bb   ; los de la vuelta
	add a,b			;70be
	call bin_bcd		;70bf   ; a BCD
	ld (hl),a			;70c2
	ret			;70c3
dos_cifras_bin:		; A = las dos cifras de DE en binario (x 10)
	exx			;70c4   ; los de reserva
	add a,a			;70c5   ; x 10
	ld c,a			;70c6   ; x 2
	add a,a			;70c7
	add a,a			;70c8
	add a,c			;70c9   ; x 10
	exx			;70ca
	add a,b			;70cb   ; + la otra cifra
	inc de			;70cc   ; la siguiente
	ret			;70cd
bcd_bin2:		; A en BCD a binario
	exx			;70ce   ; en los de reserva
	ld b,a			;70cf   ; las unidades
	and 00fh		;70d0
	ld c,a			;70d2   ; en C
	ld a,b			;70d3   ; las decenas...
	rrca			;70d4   ; / 16
	rrca			;70d5
	rrca			;70d6
	rrca			;70d7
	and 00fh		;70d8   ; decenas
	add a,a			;70da   ; ...x 10
	ld b,a			;70db
	add a,a			;70dc
	add a,a			;70dd
	add a,b			;70de   ; x 10
	add a,c			;70df   ; + unidades
	exx			;70e0   ; vuelve a los normales
	ret			;70e1
bin_bcd:		; A en binario a BCD (C = las veces que pasa de 60)
	ld bc,00000h		;70e2
	cp 03ch		;70e5
	jr c,bin_bcd1		;70e7
	sub 03ch		;70e9
	inc c			;70eb
bin_bcd1:		; decenas
	cp 00ah		;70ec
	jr c,bin_bcd2		;70ee
	sub 00ah		;70f0
	inc b			;70f2
	jr bin_bcd1		;70f3
bin_bcd2:		; junta
	sla b		;70f5   ; decenas arriba
	sla b		;70f7
	sla b		;70f9
	sla b		;70fb
	add a,b			;70fd   ; + unidades
	ret			;70fe
anima_mecanicos:		; la animacion de los mecanicos: cuando se acaba la espera (0xCB5B), los sprites a 0 y el paso siguiente del guion; al final del guion, acarreo
	call espera_cb5b		;70ff   ; la espera
	ret nz			;7102   ; aun no
	call sprites_cero		;7103   ; los sprites
	call guion_sig		;7106   ; el paso siguiente
	ret c			;7109   ; fin: acarreo
	jr lista_dibujos		;710a   ; y su lista
espera_cb5b:		; 0xCB5B - 1; NZ si aun no habia llegado a 0
	ld hl,0cb5bh		;710c   ; la espera
	ld a,(hl)			;710f   ; el valor
	dec (hl)			;7110   ; - 1
	and a			;7111   ; era 0?
	ret			;7112   ; y vuelve
guion_sig:		; el paso 0xCB5C (+ 1) del guion 0x7783[0xCB69]: su espera y su lista de dibujos (0x7838[n]); 0xFF fin (acarreo); 0x80 o mas, un codigo
	ld hl,0cb5ch		;7113   ; el paso
	ld a,(hl)			;7116   ; el valor
	ld b,a			;7117   ; en B
	inc (hl)			;7118   ; + 1
guion_paso:		; el paso B del guion
	call guion_de		;7119   ; el guion
	ld a,b			;711c   ; 2 bytes por paso
	ld l,a			;711d   ; en HL
	ld h,000h		;711e
	add hl,hl			;7120   ; x 2
	add hl,de			;7121   ; + el guion
	ld a,(hl)			;7122   ; el primer byte
	inc a			;7123   ; 0xFF: fin
	jr z,guion_fin		;7124   ; si
	dec a			;7126   ; el valor
	ld (0cb5bh),a		;7127   ; la espera
	inc hl			;712a   ; el siguiente
	ld a,(hl)			;712b   ; el dibujo
	cp 080h		;712c   ; un codigo?
	jp nc,codigo_texto		;712e   ; si
	ld hl,07838h		;7131   ; la lista del dibujo
	call 08062h		;7134   ; -> carg2 palabra_tabla
	or a			;7137   ; sin acarreo
	ret			;7138   ; y vuelve
guion_fin:		; acarreo
	scf			;7139   ; acarreo
	ret			;713a   ; y vuelve
guion_de:		; DE = el guion 0x7783[0xCB69]
	ld a,(0cb69h)		;713b   ; el arreglo
	ld hl,07783h		;713e   ; la tabla
	call 08062h		;7141   ; -> carg2 palabra_tabla
	ex de,hl			;7144   ; en DE
	ret			;7145   ; y vuelve
lista_dibujos:		; la lista: (figura, y, x)... hasta 0xFF: cada figura en su sitio
	ld a,(hl)			;7146   ; 0xFF: fin
	inc a			;7147   ; + 1
	jr z,lista_fin		;7148   ; 0xFF: fin
	dec a			;714a   ; la figura
	inc hl			;714b   ; el siguiente
	ld c,(hl)			;714c   ; y
	inc hl			;714d   ; el siguiente
	ld b,(hl)			;714e   ; x
	ld (0cb5dh),a		;714f   ; la figura
	ld (0cb5eh),bc		;7152   ; la posicion
	inc hl			;7156   ; el siguiente
	push hl			;7157   ; la lista a salvo
	call figura		;7158   ; la figura
	pop hl			;715b   ; la lista
	jr lista_dibujos		;715c   ; la siguiente
lista_fin:		; 0xCB61 = 0
	xor a			;715e   ; 0...
	ld (0cb61h),a		;715f   ; ...0xCB61
	ret			;7162   ; y vuelve
figura:		; sus sprites y sus dos partes de dibujo
	call figura_sprites		;7163
	call figura_grande		;7166
	call figura_pequena		;7169
	ret			;716c   ; y vuelve
sprites_cero:		; los 32 sprites con Y = 0xE0 y el patron n x 4
	ld hl,0c780h		;716d   ; la tabla
	xor a			;7170   ; el patron 0
	ld b,020h		;7171   ; 32
	ld c,0e0h		;7173   ; Y = 0xE0
sprite_cero:		; uno
	ld (hl),c			;7175   ; Y
	inc hl			;7176   ; la X
	inc hl			;7177
	ld (hl),a			;7178   ; el patron
	inc hl			;7179   ; el color
	inc hl			;717a
	add a,004h		;717b   ; el siguiente
	djnz sprite_cero		;717d   ; los 32
	ret			;717f   ; y vuelve
figura_sprites:		; sus sprites
	call figura_lista		;7180   ; la lista
	call figura_pon		;7183   ; los sprites
	ret			;7186   ; y vuelve
figura_lista:		; la lista de sprites de la figura (0x78F2): cuantos y donde empiezan en la tabla (0xCB60, 0xCB61)
	ld hl,078f2h		;7187   ; la tabla
	ld a,(0cb5dh)		;718a   ; la figura
	call 08062h		;718d   ; -> carg2 palabra_tabla
	ld a,(hl)			;7190   ; cuantos sprites
	inc hl			;7191   ; el siguiente
	push hl			;7192   ; a salvo
	ld hl,0cb60h		;7193   ; 0xCB60
	ld (hl),a			;7196   ; cuantos
	inc hl			;7197   ; el siguiente
	ld b,(hl)			;7198   ; los usados
	add a,b			;7199   ; + los usados
	ld (hl),a			;719a   ; + estos
	ld a,b			;719b   ; los usados
	ld l,a			;719c   ; en HL
	ld h,000h		;719d
	add hl,hl			;719f   ; x 4 bytes
	add hl,hl			;71a0
	ld de,0c780h		;71a1   ; + la tabla
	add hl,de			;71a4   ; el primero libre
	pop de			;71a5   ; DE = la lista
	ret			;71a6   ; y vuelve
figura_pon:		; los sprites: (dy, dx, patron) + la posicion
	ld a,(0cb60h)		;71a7   ; cuantos
	ld b,a			;71aa   ; en B
figura_sprite:		; uno
	ld a,(de)			;71ab   ; dy
	ld c,a			;71ac   ; en C
	ld a,(0cb5eh)		;71ad   ; + y
	add a,c			;71b0   ; + dy
	ld (hl),a			;71b1   ; Y
	inc hl			;71b2   ; la X
	inc de			;71b3   ; el siguiente
	ld a,(de)			;71b4   ; dx
	ld c,a			;71b5   ; en C
	ld a,(0cb5fh)		;71b6   ; + x
	add a,c			;71b9   ; + dx
	ld (hl),a			;71ba   ; X
	inc hl			;71bb   ; salta el patron...
	inc hl			;71bc   ; ...de la tabla
	ld a,(de)			;71bd   ; el patron
	ld (hl),a			;71be   ; en su sitio
	inc hl			;71bf   ; el siguiente sprite
	inc de			;71c0   ; el siguiente
	djnz figura_sprite		;71c1   ; los n
	ret			;71c3   ; y vuelve
figura_grande:		; la parte grande: tiras de 64 x 1 de 0x7912 a la fila 0xF0
	call figura_grande_de		;71c4
	call 0151dh		;71c7   ; -> carr3a tiras_64
	ret			;71ca
figura_grande_de:		; la lista y la fila de destino
	ld hl,07912h		;71cb   ; la tabla
	ld a,(0cb5dh)		;71ce   ; la figura
	call 08062h		;71d1   ; -> carg2 palabra_tabla | su lista
	push hl			;71d4   ; a salvo
	ld hl,0cb61h		;71d5   ; las filas usadas...
	ld a,(hl)			;71d8   ; el valor
	dec hl			;71d9   ; 0xCB60
	sub (hl)			;71da   ; ...menos
	ld b,a			;71db   ; guardado
	rrca			;71dc   ; x 64
	rrca			;71dd
	and 0c0h		;71de   ; la parte alta
	ld h,a			;71e0   ; H
	ld a,b			;71e1   ; el valor
	rrca			;71e2   ; / 4
	rrca			;71e3
	and 003h		;71e4   ; de 0 a 3
	ld l,a			;71e6   ; L
	ld de,000f0h		;71e7   ; + 0xF0
	add hl,de			;71ea   ; DE = la fila
	ex de,hl			;71eb   ; en DE
	pop hl			;71ec   ; la lista
	ret			;71ed   ; y vuelve
figura_pequena:		; la parte pequena: tiras de 32 x 1 de 0x7932 a la fila 0xE8
	call figura_pequena_de		;71ee
	call 01578h		;71f1   ; -> carr3a tiras_32
	ret			;71f4
figura_pequena_de:		; la lista y la fila de destino
	ld hl,07932h		;71f5   ; la tabla
	ld a,(0cb5dh)		;71f8   ; la figura
	nop			;71fb   ; nop
	call 08062h		;71fc   ; -> carg2 palabra_tabla | su lista
	push hl			;71ff   ; a salvo
	ld hl,0cb61h		;7200   ; las filas usadas...
	ld a,(hl)			;7203   ; el valor
	dec hl			;7204   ; 0xCB60
	sub (hl)			;7205   ; ...menos las de la figura
	ld b,a			;7206   ; guardado
	rrca			;7207   ; x 32: la parte alta
	rrca			;7208
	rrca			;7209
	and 0e0h		;720a   ; la parte alta
	ld h,a			;720c   ; H
	ld a,b			;720d   ; el valor
	rrca			;720e   ; / 8: la baja
	rrca			;720f
	rrca			;7210
	and 007h		;7211   ; de 0 a 7
	ld l,a			;7213   ; L
	ld de,000e8h		;7214   ; + 0xE8
	add hl,de			;7217   ; DE = la fila
	ex de,hl			;7218   ; en DE
	pop hl			;7219   ; la lista
	ret			;721a   ; y vuelve
figuras_fijas:		; las tiras de 0x79E7 (64 x 1, fila 0xF0) y de 0x79EE (32 x 1, fila 0xE8)
	ld hl,079e7h		;721b   ; la parte grande...
	ld de,000f0h		;721e   ; ...a la fila 0xF0
	call 0151dh		;7221   ; -> carr3a tiras_64 | tiras de 64
	ld hl,079eeh		;7224   ; la pequena...
	ld de,000e8h		;7227   ; ...a la 0xE8
	call 01578h		;722a   ; -> carr3a tiras_32
	ret			;722d
coche_boxes:		; los sprites del coche en boxes: dos dibujos alternos (como en carrera) de 0x79F7 o 0x7A17 (segun los ajustes) a la tabla, con la Y menos 0xCB68
	call 01af1h		;722e   ; -> carr3a limpia_sprites | los sprites a su sitio
	ld a,(0c115h)		;7231   ; la velocidad
	cp 00ah		;7234
	ld a,(0c003h)		;7236   ; el contador de cuadros
	ld c,001h		;7239
	jr nc,coche_boxes2		;723b
	ld a,(0c023h)		;723d   ; o el desplazamiento
	ld c,010h		;7240
coche_boxes2:		; cual de los dos
	and c			;7242
	ret z			;7243   ; no toca: nada
	ld hl,079f7h		;7244   ; unos ajustes...
	call ajustes_12		;7247
	jr c,coche_boxes3		;724a
	ld hl,07a17h		;724c   ; ...u otros
coche_boxes3:		; los 8 sprites
	ld de,0c780h		;724f   ; la copia de los sprites
	ld bc,00020h		;7252   ; 8 sprites
	ldir		;7255   ; copiados
	ld a,(0cb68h)		;7257   ; 0xCB68
	ld c,a			;725a   ; en C
	ld b,008h		;725b   ; 8
	ld hl,0c781h		;725d   ; desde la X del sprite 0
coche_boxes_x:		; la X - 0xCB68 (HL empieza en 0xC781, la X del sprite 0)
	ld a,(hl)			;7260   ; X
	sub c			;7261   ; - 0xCB68
	ld (hl),a			;7262   ; guardada
	ld de,00004h		;7263   ; 4 bytes por sprite
	add hl,de			;7266   ; el siguiente
	djnz coche_boxes_x		;7267   ; los 8
	ret			;7269   ; y vuelve
ajustes_12:		; acarreo si los ajustes (0xC060) son menos de 12
	ld a,(0c060h)		;726a
	cp 00ch		;726d
	ret			;726f
prepara_boxes:		; los dibujos de sprites de 0x72A3 (comprimidos, a la VRAM 0xF800), sus colores (16 x 0x0B en 0xF400) y un sprite de 0x729F
	call boxes_dibujos_s		;7270   ; los dibujos
	call boxes_colores_s		;7273
	call boxes_sprite0		;7276   ; el sprite
	ret			;7279   ; y vuelve
boxes_dibujos_s:		; rle_vram0
	ld a,001h		;727a
	ld (0faf6h),a		;727c
	ld de,072a3h		;727f
	ld hl,0f800h		;7282
	jp 08de9h		;7285   ; -> carg2 rle_vram0
boxes_colores_s:		; rellena_vram
	ld a,00bh		;7288
	ld bc,00010h		;728a
	ld hl,0f400h		;728d
	jp 08d1bh		;7290   ; -> carg2 rellena_vram
boxes_sprite0:		; 4 bytes de 0x729F a 0xC780
	ld hl,0729fh		;7293   ; desde 0x729F
	ld de,0c780h		;7296   ; la copia de los sprites
	ld bc,00004h		;7299   ; 4 bytes
	ldir		;729c   ; copiados
	ret			;729e   ; y vuelve

; ----------------------------------------------------------------------
; DATOS datos_boxes: un sprite (4 bytes) y los datos comprimidos de los
;   dibujos
;   0x729f..0x72ae  (15 bytes)
DATA_datos_boxes:
	defb 0e0h,000h,000h,000h,087h,080h,0c0h,0e0h,0f0h,0e0h,0c0h,080h,019h,000h,000h	; 729f  ...............

; ======================================================================
; CODIGO 0x72ae..0x72d2  (36 bytes)
; ======================================================================


arreglos:		; cada opcion marcada (bit 1 de su estado) de las 8 se arregla por turno (0xCB69): el tiempo, su arreglo (0x75A7) y los pasos de 0xCB62; mientras, el puesto puede empeorar (0x731A)
	call pierde_puesto		;72ae   ; el puesto
	ld hl,0cb70h		;72b1   ; las opciones
	ld a,(0cb69h)		;72b4   ; la que toca
	cp 008h		;72b7   ; las 8 hechas?
	jr nc,$+49		;72b9
	ld b,a			;72bb
	ld e,a			;72bc
	ld d,000h		;72bd
	add hl,de			;72bf
	ld a,(hl)			;72c0   ; su estado
	bit 1,a		;72c1   ; marcada?
	jr z,$+29		;72c3
	call pinta_tiempo		;72c5   ; el tiempo
	call suma_tiempo		;72c8   ; el arreglo
	ld a,(0cb62h)		;72cb   ; el paso
	ld c,a			;72ce
	call 08075h		;72cf   ; -> carg2 despacha

; ----------------------------------------------------------------------
; DATOS tabla_arreglo: los pasos de cada arreglo
;   0x72d2..0x72e0  (14 bytes)
DATA_tabla_arreglo:
	defb 0ech,072h,0f1h,072h,0f3h,072h,0f9h,072h,0fbh,072h,0fdh,072h,0fdh,072h	; 72d2  .r.r.r.r.r.r.r

; ======================================================================
; CODIGO 0x72e0..0x734b  (107 bytes)
; ======================================================================


arreglo_fin:		; la siguiente opcion y acarreo
	ld a,b			;72e0   ; la siguiente
	inc a			;72e1   ; + 1
	ld (0cb69h),a		;72e2   ; 0xCB69
	xor a			;72e5   ; 0
	ld (0cb62h),a		;72e6   ; paso 0
	scf			;72e9   ; acarreo
arr_cf:		; ccf
	ccf			;72ea   ; el acarreo al reves
	ret			;72eb   ; y vuelve
arr_0:		; borra el guion y paso siguiente
	call guion_borra		;72ec   ; borra el guion
	jr arr_sig		;72ef   ; y paso siguiente
arr_1:		; paso siguiente
	jr arr_sig		;72f1   ; paso siguiente
arr_2:		; la animacion; al acabar, paso siguiente
	call anima_mecanicos		;72f3   ; la animacion
	ret nc			;72f6   ; aun no
	jr arr_sig		;72f7   ; y paso siguiente
arr_3:		; paso siguiente
	jr arr_sig		;72f9   ; paso siguiente
arr_4:		; la opcion siguiente
	jr arr_opcion		;72fb   ; la opcion siguiente
arr_sig:		; 0xCB62 + 1
	ld hl,0cb62h		;72fd   ; el paso...
	inc (hl)			;7300   ; ...+ 1
	or a			;7301   ; sin acarreo
	ret			;7302   ; y vuelve
arr_opcion:		; 0xCB69 + 1 y paso 0
	ld hl,0cb69h		;7303   ; la opcion...
	inc (hl)			;7306   ; ...+ 1
	xor a			;7307   ; 0
	ld (0cb62h),a		;7308   ; paso 0
	ret			;730b   ; y vuelve
guion_borra:		; 0xCB5B-0xCB61 a 0
	ld hl,0cb5bh		;730c   ; desde 0xCB5B
	ld de,0cb5ch		;730f
	ld bc,00006h		;7312   ; 7 bytes
	xor a			;7315   ; 0
	ld (hl),a			;7316   ; el primero
	ldir		;7317   ; los demas
	ret			;7319   ; y vuelve
pierde_puesto:		; cada 128 cuadros, la mitad de las veces (R), el puesto (0xC103) + 1 hasta 20: los rivales pasan mientras se esta en boxes
	ld a,(0c003h)		;731a   ; cada 128 cuadros
	and 07fh		;731d
	ret nz			;731f
	ld a,r		;7320   ; la mitad de las veces
	and 001h		;7322
	ret nz			;7324
	ld a,(0c103h)		;7325   ; el puesto
	call bcd_bin3		;7328   ; en binario
	cp 014h		;732b   ; 20 o mas: no
	ret nc			;732d
	ld hl,0c103h		;732e   ; el puesto
	ld a,(hl)			;7331
	add a,001h		;7332   ; + 1 en BCD
	daa			;7334
	ld (hl),a			;7335
	jp 01f6ch		;7336   ; -> carr3a puesto_pinta | se pinta
bcd_bin3:		; A en BCD a binario
	ld b,a			;7339   ; unidades
	and 00fh		;733a   ; las unidades
	ld c,a			;733c   ; en C
	ld a,b			;733d   ; las decenas
	rrca			;733e
	rrca			;733f
	rrca			;7340
	rrca			;7341
	and 00fh		;7342   ; las decenas
	add a,a			;7344   ; decenas x 10
	ld b,a			;7345
	add a,a			;7346
	add a,a			;7347
	add a,b			;7348   ; x 10
	add a,c			;7349   ; + unidades
	ret			;734a

; ----------------------------------------------------------------------
; DATOS tablas_textos: posiciones y listas de los textos de boxes y los textos
;   (codigos de caracteres)
;   0x734b..0x7466  (283 bytes)
DATA_tablas_textos:
	defb 000h,098h,008h,008h,000h,098h,069h,073h,073h,073h,076h,073h,07ah,073h,088h,073h	; 734b  ......isssvszs.s
	defb 096h,073h,0a4h,073h,0afh,073h,0bah,073h,0c5h,073h,0d1h,073h,0ddh,073h,000h,001h	; 735b  .s.s.s.s.s.s.s..
	defb 001h,001h,001h,001h,001h,001h,001h,002h,003h,004h,005h,006h,007h,007h,008h,060h	; 736b  ...............`
	defb 064h,064h,064h,064h,064h,064h,064h,064h,064h,064h,064h,061h,0ffh,066h,068h,068h	; 737b  ddddddddddda.fhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,065h,0ffh,062h,067h,067h,067h,067h	; 738b  hhhhhhhhhe.bgggg
	defb 067h,067h,067h,067h,067h,067h,067h,063h,0ffh,060h,064h,064h,064h,064h,064h,064h	; 739b  gggggggc.`dddddd
	defb 064h,064h,061h,0ffh,066h,068h,068h,069h,068h,068h,069h,068h,068h,065h,0ffh,062h	; 73ab  dda.fhhihhihhe.b
	defb 067h,067h,067h,067h,067h,067h,067h,067h,063h,0ffh,060h,064h,064h,064h,064h,064h	; 73bb  ggggggggc.`ddddd
	defb 064h,064h,064h,064h,061h,0ffh,066h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 73cb  dddda.fhhhhhhhhh
	defb 065h,0ffh,062h,067h,067h,067h,067h,067h,067h,067h,067h,067h,063h,0ffh,0fdh,073h	; 73db  e.bgggggggggc..s
	defb 00ah,074h,016h,074h,01eh,074h,02bh,074h,034h,074h,03bh,074h,042h,074h,047h,074h	; 73eb  .t.t.t+t4t.tBtGt
	defb 04bh,074h,0a8h,008h,017h,009h,00eh,007h,01dh,006h,012h,00fh,00eh,014h,0ffh,0a8h	; 73fb  Kt..............
	defb 010h,017h,009h,00eh,007h,01dh,012h,005h,001h,012h,0ffh,0a8h,018h,002h,012h,005h	; 740b  ................
	defb 001h,00bh,0ffh,0a8h,020h,013h,015h,013h,010h,005h,00eh,014h,009h,00fh,00eh,0ffh	; 741b  .... ...........
	defb 0a8h,028h,005h,00eh,007h,009h,00eh,005h,0ffh,0a8h,030h,007h,005h,001h,012h,0ffh	; 742b  .(........0.....
	defb 0a8h,038h,014h,009h,012h,005h,0ffh,0a8h,040h,00fh,00bh,0ffh,0d8h,038h,013h,0ffh	; 743b  .8......@....8..
	defb 0f0h,038h,012h,0ffh,053h,074h,05ch,074h,0a8h,008h,012h,005h,010h,001h,009h,012h	; 744b  .8..St\t........
	defb 0ffh,0a8h,010h,005h,00eh,004h,0ffh,07eh,032h,010h,0cah	; 745b  .......~2..

; ======================================================================
; CODIGO 0x7466..0x7559  (243 bytes)
; ======================================================================


texto_xy_b:		; D = x, E = y
	ld d,(hl)			;7466   ; x
	inc hl			;7467   ; el siguiente
	ld e,(hl)			;7468   ; y
	inc hl			;7469   ; el siguiente
texto_b:		; escribe la lista HL (x, y, letras..., 0xFE otra posicion, 0xFF fin) con los caracteres + C, de la fuente que diga 0xCA10
	ld a,(hl)			;746a   ; la letra
	inc hl			;746b   ; el siguiente
	ld b,a			;746c   ; guardada
	inc b			;746d   ; 0xFF: fin
	jr z,texto_fin		;746e   ; si
	inc b			;7470   ; 0xFE: otra posicion
	jr z,texto_xy_b		;7471   ; si
	add a,c			;7473   ; + C
	call letra_b		;7474   ; la pinta
	ld a,d			;7477   ; 8 a la derecha
	add a,008h		;7478   ; + 8
	ld d,a			;747a   ; guardada
	jr texto_b		;747b   ; la siguiente
texto_fin:		; 0xCA10 = 0
	xor a			;747d   ; 0...
	ld (0ca10h),a		;747e   ; ...0xCA10
	ret			;7481   ; y vuelve
letra_b:		; el caracter A (8 x 8) de la fuente de la pagina 1 en (D, E) de la pagina 0
	push bc			;7482   ; guarda...
	push hl			;7483
	push de			;7484
	call en_fuente_b		;7485   ; donde esta
	ld bc,00808h		;7488   ; 8 x 8
	ld a,001h		;748b   ; de la pagina 1 a la 0
	call 082afh		;748d   ; -> carg2 copia
	pop de			;7490   ; ...y vuelve
	pop hl			;7491
	pop bc			;7492
	ret			;7493   ; y vuelve
en_fuente_b:		; H, L del caracter A: la fuente 0 (y desde 0), 1 (desde 0x40) o 2 (desde 0x80) segun 0xCA10
	ld b,a			;7494   ; guardado
	ld hl,00000h		;7495   ; la 0: desde (0, 0)
	ld a,(0ca10h)		;7498   ; cual
	and a			;749b   ; 0?
	jr z,fuente_pos		;749c   ; si
	sub 001h		;749e   ; 1?
	ld hl,00040h		;74a0   ; la 1
	jr z,fuente_pos		;74a3   ; si
	ld hl,00080h		;74a5   ; la 2
fuente_pos:		; x = (A mod 32) x 8, y = base + (A / 32) x 8
	ld a,b			;74a8   ; la columna...
	add a,a			;74a9   ; ...x 8...
	add a,a			;74aa
	add a,a			;74ab
	add a,h			;74ac   ; ...+ la base
	ld h,a			;74ad   ; H
	ld a,b			;74ae   ; la fila...
	and 0e0h		;74af   ; bits 5-7
	rrca			;74b1   ; ...x 8
	rrca			;74b2
	add a,l			;74b3   ; + la base
	ld l,a			;74b4   ; L
	ret			;74b5   ; y vuelve
fuentes_boxes:		; la fuente del sector 1 en tres colores (3, 10 y 11) en las filas 0x20, 0x28 y 0x30 de la pagina 1
	call 0045fh		;74b6   ; -> carr3a lee_fuente | lee la fuente
	ld a,001h		;74b9   ; 0xFAF6 = 1
	ld (0faf6h),a		;74bb
	ld c,003h		;74be   ; color 3...
	ld de,00020h		;74c0   ; ...fila 0x20
	call fuente_color		;74c3
	ld c,00ah		;74c6   ; color 10, fila 0x28
	ld de,00028h		;74c8
	call fuente_color		;74cb
	ld c,00bh		;74ce   ; color 11, fila 0x30
	ld de,00030h		;74d0
	call fuente_color		;74d3
	xor a			;74d6   ; 0xFAF6 = 0
	ld (0faf6h),a		;74d7
	ret			;74da
fuente_color:		; 32 caracteres de 0xD080 en el color C
	ld b,020h		;74db   ; 32
	ld hl,0d080h		;74dd
	jp 083d2h		;74e0   ; -> carg2 pinta_letras
testigos_apaga:		; las opciones arregladas apagan sus testigos: las 3 primeras ponen a 0 0xC139-0xC13B (la del aleron lo recalcula), la 4 la suspension, la 5 el motor y la 6 las marchas (5); la 7, los neumaticos
	xor a			;74e3   ; opcion 0
	ld c,000h		;74e4   ; C = 0
	ld (0cb58h),a		;74e6   ; 0xCB58
	ld hl,0c139h		;74e9   ; los testigos
	ld de,0cb70h		;74ec   ; las opciones
testigos_tres:		; las tres primeras
	ld a,(de)			;74ef   ; su estado
	bit 1,a		;74f0   ; marcada?
	call nz,apaga_testigo		;74f2   ; si: lo apaga
	inc de			;74f5   ; la siguiente
	inc hl			;74f6   ; el testigo siguiente
	ld a,(0cb58h)		;74f7   ; 0xCB58 + 1
	inc a			;74fa   ; + 1
	ld (0cb58h),a		;74fb   ; guardado
	cp 003h		;74fe   ; las 3?
	jr nz,testigos_tres		;7500   ; no: la siguiente
	ld a,(de)			;7502   ; la 4
	bit 1,a		;7503   ; la 4
	call nz,arregla_susp		;7505   ; la suspension
	inc de			;7508   ; la siguiente
	inc hl			;7509   ; el testigo
	ld a,(de)			;750a   ; la 5
	bit 1,a		;750b   ; la 5
	call nz,arregla_motor		;750d   ; el motor
	inc de			;7510   ; la siguiente
	inc hl			;7511   ; el testigo
	ld a,(de)			;7512   ; la 6
	bit 1,a		;7513   ; la 6
	call nz,arregla_cambio		;7515   ; la 6: las marchas
	inc de			;7518   ; la siguiente
	ld a,(de)			;7519   ; la 7
	bit 1,a		;751a   ; la 7
	jr nz,$+62		;751c   ; la 7: los neumaticos
	ret			;751e   ; vuelve
apaga_testigo:		; (HL) = C (0); la primera (el aleron), si se cambio, recalcula
	ld (hl),c			;751f   ; a 0
	ld a,(0cb58h)		;7520   ; la primera opcion?
	and a			;7523   ; las demas no
	ret nz			;7524
	push de			;7525
	push hl			;7526
	push bc			;7527
	ld a,(0cb70h)		;7528   ; el aleron cambiado?
	and a			;752b   ; cambiado?
	call nz,022f0h		;752c   ; -> carr3a recalcula_aleron | recalcula
	pop bc			;752f
	pop hl			;7530
	pop de			;7531
	ret			;7532
arregla_susp:		; la suspension: 0xC13C a 0, 0xC131 a 0 y, si se cambio, recalcula
	ld (hl),c			;7533
	exx			;7534
	ld hl,00000h		;7535   ; en los de reserva
	ld (0c131h),hl		;7538   ; 0xC131 = 0
	exx			;753b
	push de			;753c
	push hl			;753d
	push bc			;753e
	ld a,(0cb73h)		;753f   ; cambiada?
	and a			;7542
	jr z,arregla_fin		;7543
	call 0230ah		;7545   ; -> carr3a recalcula_susp | recalcula
arregla_fin:		; vuelve
	pop bc			;7548
	pop hl			;7549
	pop de			;754a
	ret			;754b
arregla_motor:		; 0xC13D = 0 y 0xC133 = 0
	ld (hl),c			;754c   ; el testigo a 0
	exx			;754d   ; en los de reserva
	ld hl,00000h		;754e   ; 0
	ld (0c133h),hl		;7551   ; 0xC133 = 0
	exx			;7554   ; otra vez
	ret			;7555   ; y vuelve
arregla_cambio:		; 0xC13E = 5: todas las marchas
	ld (hl),005h		;7556   ; 5: todas
	ret			;7558   ; y vuelve

; ----------------------------------------------------------------------
; DATOS resto: un byte
;   0x7559..0x755a  (1 bytes)
DATA_7559:
	defb 0c9h	; 7559

; ======================================================================
; CODIGO 0x755a..0x75c6  (108 bytes)
; ======================================================================


neumaticos_cambia:		; los neumaticos nuevos: 0xC129-0xC130 y el desgaste (0xC135-0xC138) a 0, el tipo elegido (0xCB7F) a 0xC352 y la cuenta de su dureza
	xor a			;755a   ; a 0
	ld hl,0c129h		;755b   ; los neumaticos...
	ld de,0c12ah		;755e
	ld bc,00007h		;7561   ; ...8 bytes a 0
	ld (hl),a			;7564   ; el primero
	ldir		;7565   ; los demas
	ld hl,0c135h		;7567   ; el desgaste a 0
	ld de,0c136h		;756a   ; el desgaste...
	ld bc,00003h		;756d   ; ...4 bytes a 0
	ld (hl),a			;7570   ; el primero
	ldir		;7571   ; los demas
	ld a,(0cb7fh)		;7573   ; el tipo
	ld (0c352h),a		;7576   ; 0xC352
	call neumaticos_nuevos		;7579   ; la cuenta
	ret			;757c   ; y vuelve
opciones_iniciales:		; el estado inicial de las opciones: la 6 (neumaticos) a 1 si alguno esta gastado; las 5 primeras + 1 si su testigo esta encendido (0xC139-0xC13D); la de las marchas + 1 si faltan
	ld hl,0c135h		;757d   ; el desgaste de los cuatro
	ld a,(hl)			;7580   ; el primero...
	inc hl			;7581   ; el siguiente
	or (hl)			;7582   ; junto
	inc hl			;7583   ; el siguiente
	or (hl)			;7584   ; junto
	inc hl			;7585   ; el siguiente
	or (hl)			;7586   ; ...los cuatro
	and a			;7587   ; alguno?
	ld a,001h		;7588   ; 1 si hay
	jr nz,L_758D		;758a   ; si
	xor a			;758c   ; 0 si no
L_758D:
	ld (0cb76h),a		;758d   ; 0xCB76
	ld de,0c139h		;7590   ; los testigos
	ld hl,0cb70h		;7593   ; las opciones
	ld b,005h		;7596   ; 5
opcion_ini:		; una
	ld a,(de)			;7598   ; el testigo
	and a			;7599   ; 0?
	jr z,opcion_ini2		;759a   ; si: nada
	inc (hl)			;759c   ; + 1
opcion_ini2:		; la siguiente
	inc hl			;759d   ; la siguiente
	inc de			;759e   ; el siguiente
	djnz opcion_ini		;759f   ; las 5
	ld a,(de)			;75a1   ; las marchas (0xC13E)
	cp 005h		;75a2   ; menos de 5?
	ret nc			;75a4   ; no: nada
	inc (hl)			;75a5   ; + 1
	ret			;75a6   ; y vuelve
suma_tiempo:		; el reloj de la parada (0xCB80-0xCB85) + 1 en cada cifra con su tope (tabla 0x75C6), como un cuentakilometros
	ld de,0cb80h		;75a7   ; el reloj
	ld hl,075c6h		;75aa   ; los topes
	ld b,006h		;75ad   ; 6 cifras
tiempo_cifra2:		; una cifra + 1
	ld a,(de)			;75af   ; la cifra
	inc a			;75b0   ; + 1
	ld c,a			;75b1   ; guardada
	ld a,b			;75b2   ; la primera...
	cp 006h		;75b3   ; 6?
	ld a,c			;75b5   ; la cifra
	jr nz,tope_cifra		;75b6   ; no
	add a,a			;75b8   ; ...cuenta doble
tope_cifra:		; si llega al tope, 0 y la siguiente
	ld c,(hl)			;75b9   ; el tope
	cp c			;75ba   ; llego?
	jr c,pon_cifra2		;75bb   ; por debajo: ya
	ld a,000h		;75bd   ; a 0
pon_cifra2:		; la cifra y, si no llego al tope, se acaba
	ld (de),a			;75bf   ; la cifra
	ret c			;75c0   ; sin tope: ya
	inc hl			;75c1   ; la siguiente
	inc de			;75c2   ; la siguiente cifra
	djnz tiempo_cifra2		;75c3   ; las demas
	ret			;75c5   ; y vuelve

; ----------------------------------------------------------------------
; DATOS datos_boxes2: topes del reloj, dibujos de boxes (8 bytes cada uno,
;   0x75CB), colores por ajustes (0x7643), guiones (0x7783), listas (0x7838),
;   sprites (0x78F2) y tiras (0x7912, 0x7932) de los mecanicos, y los sprites
;   del coche (0x79F7, 0x7A17)
;   0x75c6..0x7a37  (1137 bytes)
DATA_datos_boxes2:
	defb 00ah,00ah,00ah,006h,00ah,001h,000h,030h,060h,048h,050h,040h,000h,005h,000h,030h	; 75c6  .......0`HP@...0
	defb 018h,040h,020h,040h,040h,005h,000h,030h,030h,040h,038h,040h,080h,001h,000h,030h	; 75d6  .@ @@..00@8@...0
	defb 018h,048h,058h,040h,008h,001h,000h,030h,018h,048h,090h,040h,020h,001h,000h,030h	; 75e6  .HX@...0.H.@ ..0
	defb 018h,048h,058h,040h,038h,001h,000h,030h,018h,048h,090h,040h,050h,004h,000h,040h	; 75f6  .HX@8..0.H.@P..@
	defb 068h,040h,098h,000h,098h,004h,000h,010h,068h,070h,000h,040h,098h,001h,000h,040h	; 7606  h@......hp.@...@
	defb 068h,000h,098h,040h,098h,001h,000h,010h,068h,040h,098h,070h,000h,004h,000h,018h	; 7616  h..@....h@.p....
	defb 050h,040h,098h,008h,008h,001h,000h,018h,050h,008h,008h,040h,098h,004h,000h,020h	; 7626  P@......P..@...
	defb 058h,040h,098h,000h,098h,001h,000h,020h,058h,000h,098h,040h,098h,063h,076h,075h	; 7636  X@..... X..@.cvu
	defb 076h,087h,076h,099h,076h,0abh,076h,0bdh,076h,0cfh,076h,0e1h,076h,0f3h,076h,005h	; 7646  v.v.v.v.v.v.v.v.
	defb 077h,017h,077h,029h,077h,03bh,077h,04dh,077h,05fh,077h,071h,077h,001h,002h,023h	; 7656  w.w)w.wMw_wqw..#
	defb 002h,004h,045h,004h,007h,077h,008h,003h,000h,009h,000h,070h,00ch,000h,040h,001h	; 7666  ..E..w.....p..@.
	defb 002h,023h,002h,004h,045h,004h,007h,077h,008h,003h,000h,009h,000h,007h,00ch,000h	; 7676  .#..E..w........
	defb 004h,001h,003h,040h,002h,005h,060h,004h,007h,070h,008h,003h,000h,009h,000h,070h	; 7686  ...@..`..p.....p
	defb 00ch,000h,040h,001h,000h,004h,002h,000h,007h,004h,003h,027h,008h,003h,000h,009h	; 7696  ..@........'....
	defb 002h,070h,00ch,001h,040h,001h,003h,034h,002h,005h,056h,004h,003h,050h,008h,003h	; 76a6  .p..@..4..V..P..
	defb 000h,009h,004h,060h,00ch,000h,003h,001h,000h,030h,002h,000h,040h,004h,000h,050h	; 76b6  ...`.....0..@..P
	defb 008h,003h,000h,009h,000h,070h,00ch,002h,072h,001h,000h,030h,002h,000h,050h,004h	; 76c6  .....p..r..0..P.
	defb 000h,004h,008h,003h,000h,009h,003h,017h,00ch,004h,044h,001h,003h,050h,002h,004h	; 76d6  ..........D..P..
	defb 060h,004h,004h,045h,008h,003h,000h,009h,006h,067h,00ch,002h,013h,001h,000h,030h	; 76e6  `..E.....g.....0
	defb 002h,000h,050h,004h,001h,071h,008h,003h,000h,009h,003h,033h,00ch,002h,022h,001h	; 76f6  ..P..q.....3..".
	defb 003h,050h,002h,005h,070h,004h,007h,071h,008h,003h,000h,009h,005h,070h,00ch,003h	; 7706  .P..p..q.....p..
	defb 050h,001h,003h,033h,002h,005h,055h,004h,007h,077h,008h,003h,000h,009h,005h,055h	; 7716  P..3..U..w.....U
	defb 00ch,003h,033h,001h,000h,014h,002h,000h,026h,004h,002h,027h,008h,003h,000h,009h	; 7726  ..3.....&..'....
	defb 005h,032h,00ch,003h,011h,001h,002h,000h,002h,004h,070h,004h,001h,004h,008h,003h	; 7736  .2........p.....
	defb 000h,009h,000h,030h,00ch,001h,003h,001h,000h,004h,002h,000h,005h,004h,002h,017h	; 7746  ...0............
	defb 008h,003h,000h,009h,003h,027h,00ch,000h,003h,001h,004h,045h,002h,002h,071h,004h	; 7756  .....'.....E..q.
	defb 005h,056h,008h,003h,000h,009h,000h,040h,00ch,000h,030h,001h,000h,004h,002h,004h	; 7766  .V.....@..0.....
	defb 070h,004h,005h,056h,008h,003h,000h,009h,003h,017h,00ch,003h,050h,091h,077h,0aah	; 7776  p..V........P.w.
	defb 077h,0c3h,077h,0dch,077h,0f5h,077h,00eh,078h,027h,078h,010h,010h,010h,011h,010h	; 7786  w.w.w.w.x'x.....
	defb 010h,010h,011h,010h,010h,010h,011h,010h,010h,010h,011h,010h,010h,010h,011h,010h	; 7796  ................
	defb 010h,010h,011h,0ffh,010h,00eh,010h,00fh,010h,00eh,010h,00fh,010h,00eh,010h,00fh	; 77a6  ................
	defb 010h,00eh,010h,00fh,010h,00eh,010h,00fh,010h,00eh,010h,00fh,0ffh,010h,00ch,010h	; 77b6  ................
	defb 00dh,010h,00ch,010h,00dh,010h,00ch,010h,00dh,010h,00ch,010h,00dh,010h,00ch,010h	; 77c6  ................
	defb 00dh,010h,00ch,010h,00dh,0ffh,010h,00ah,010h,00bh,010h,00ah,010h,00bh,010h,00ah	; 77d6  ................
	defb 010h,00bh,010h,00ah,010h,00bh,010h,00ah,010h,00bh,010h,00ah,010h,00bh,0ffh,010h	; 77e6  ................
	defb 006h,010h,007h,010h,006h,010h,007h,010h,006h,010h,007h,010h,006h,010h,007h,010h	; 77f6  ................
	defb 006h,010h,007h,010h,006h,010h,007h,0ffh,010h,008h,010h,009h,010h,008h,010h,009h	; 7806  ................
	defb 010h,008h,010h,009h,010h,008h,010h,009h,010h,008h,010h,009h,010h,008h,010h,009h	; 7816  ................
	defb 0ffh,030h,000h,001h,080h,030h,001h,030h,002h,030h,003h,001h,081h,030h,004h,060h	; 7826  .0...0.0.0...0.`
	defb 005h,0ffh,05ch,078h,069h,078h,076h,078h,083h,078h,090h,078h,09dh,078h,0aah,078h	; 7836  ..\xixvx.x.x.x.x
	defb 0b1h,078h,0b8h,078h,0bfh,078h,0c6h,078h,0cdh,078h,0d4h,078h,0dbh,078h,0e2h,078h	; 7846  .x.x.x.x.x.x.x.x
	defb 0e6h,078h,0eah,078h,0eeh,078h,000h,050h,068h,000h,050h,09ch,006h,080h,065h,006h	; 7856  .x.x.x.Ph.P...e.
	defb 080h,09dh,0ffh,001h,050h,068h,001h,050h,09ch,007h,080h,065h,007h,080h,09dh,0ffh	; 7866  ....Ph.P...e....
	defb 002h,050h,068h,002h,050h,09ch,008h,080h,065h,008h,080h,09dh,0ffh,003h,050h,068h	; 7876  .Ph.P...e.....Ph
	defb 003h,050h,09ch,009h,080h,065h,009h,080h,09dh,0ffh,004h,050h,068h,004h,050h,09ch	; 7886  .P...e.....Ph.P.
	defb 00ah,080h,065h,00ah,080h,09dh,0ffh,005h,050h,068h,005h,050h,09ch,00bh,088h,065h	; 7896  ..e.....Ph.P...e
	defb 00bh,088h,09dh,0ffh,00eh,07bh,094h,00eh,07ah,076h,0ffh,00fh,07bh,094h,00fh,07ah	; 78a6  .....{..zv..{..z
	defb 076h,0ffh,00eh,07bh,094h,00eh,07ah,076h,0ffh,00fh,07bh,094h,00fh,07ah,076h,0ffh	; 78b6  v..{..zv..{..zv.
	defb 00eh,07bh,094h,00ch,07dh,072h,0ffh,00fh,07bh,094h,00dh,07dh,072h,0ffh,00eh,07bh	; 78c6  .{..}r..{..}r..{
	defb 094h,00ch,07dh,072h,0ffh,00fh,07bh,094h,00dh,07dh,072h,0ffh,00ch,07ah,0b0h,0ffh	; 78d6  ..}r..{..}r..z..
	defb 00dh,07ah,0b0h,0ffh,00eh,07dh,052h,0ffh,00fh,07dh,052h,0ffh,0d9h,079h,0d9h,079h	; 78e6  .z...}R..}R..y.y
	defb 0d9h,079h,0d9h,079h,0d9h,079h,0d9h,079h,0e2h,079h,0e2h,079h,0e2h,079h,0e2h,079h	; 78f6  .y.y.y.y.y.y.y.y
	defb 0e2h,079h,0d9h,079h,0d9h,079h,0d9h,079h,0d9h,079h,0d9h,079h,052h,079h,057h,079h	; 7906  .y.y.y.y.y.yRyWy
	defb 05ch,079h,061h,079h,066h,079h,06bh,079h,070h,079h,073h,079h,076h,079h,079h,079h	; 7916  \yayfykypysyvyyy
	defb 07ch,079h,07fh,079h,084h,079h,089h,079h,08eh,079h,093h,079h,098h,079h,09dh,079h	; 7926  |y.y.y.y.y.y.y.y
	defb 0a2h,079h,0a7h,079h,098h,079h,0ach,079h,0b1h,079h,0b4h,079h,0b7h,079h,0bah,079h	; 7936  .y.y.y.y.y.y.y.y
	defb 0bdh,079h,0c0h,079h,0c5h,079h,0cah,079h,0cfh,079h,0d4h,079h,064h,099h,09ah,09bh	; 7946  .y.y.y.y.y.yd...
	defb 09ch,064h,09dh,09eh,09fh,0a0h,064h,0a1h,0a2h,0a3h,0a4h,064h,0a5h,0a6h,0a7h,0a8h	; 7956  .d....d....d....
	defb 064h,0a9h,0aah,0abh,0ach,064h,0adh,0aeh,0afh,0b0h,062h,0b1h,0b2h,062h,0b3h,0b4h	; 7966  d....d....b..b..
	defb 062h,0b5h,0b6h,062h,0b7h,0b8h,062h,0b9h,0bah,064h,0bbh,0bch,0bdh,0beh,064h,0bfh	; 7976  b..b..b..d....d.
	defb 0c0h,0c1h,0c2h,064h,0c3h,0c4h,0c1h,0c2h,064h,0c5h,0c6h,0c7h,0c8h,064h,0c9h,0cah	; 7986  ...d....d....d..
	defb 0c7h,0c8h,064h,0b2h,0b3h,0b4h,0b5h,064h,0b6h,0b7h,0b8h,0b9h,064h,0bah,0b3h,0bbh	; 7996  ..d....d....d...
	defb 0bch,064h,0b6h,0b7h,0bdh,0b9h,064h,0beh,0bfh,0c0h,0c1h,062h,0c2h,0c3h,062h,0c4h	; 79a6  .d....d....b..b.
	defb 0c5h,062h,0c6h,0c7h,062h,0c8h,0c9h,062h,0cah,0cbh,064h,0cch,0cdh,0ceh,0cfh,064h	; 79b6  .b..b..b..d....d
	defb 0d0h,0d1h,0d2h,0d3h,064h,0d4h,0d5h,0d2h,0d3h,064h,0d6h,0d7h,0d8h,0d9h,064h,0dah	; 79c6  ....d....d....d.
	defb 0dbh,0d8h,0d9h,004h,0e0h,0f8h,0e0h,0f8h,0f0h,0f8h,0f0h,0f8h,002h,0f0h,0f8h,0f0h	; 79d6  ................
	defb 0f8h,066h,093h,094h,095h,096h,097h,098h,068h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h	; 79e6  .f......h.......
	defb 0b1h,047h,060h,000h,000h,047h,060h,004h,000h,063h,05eh,000h,000h,063h,05eh,004h	; 79f6  .G`..G`..c^..c^.
	defb 000h,047h,090h,008h,000h,047h,090h,00ch,000h,05fh,090h,010h,000h,05fh,090h,014h	; 7a06  .G...G..._..._..
	defb 000h,047h,062h,000h,000h,047h,062h,004h,000h,063h,060h,000h,000h,063h,060h,004h	; 7a16  .Gb..Gb..c`..c`.
	defb 000h,047h,090h,008h,000h,047h,090h,00ch,000h,05fh,090h,010h,000h,05fh,090h,014h	; 7a26  .G...G..._..._..
	defb 000h	; 7a36

; ======================================================================
; CODIGO 0x7a37..0x7a38  (1 bytes)
; ======================================================================


nada_7a37:		; ret
	ret			;7a37   ; y vuelve

; ----------------------------------------------------------------------
; DATOS resto2: 4 bytes que nadie lee
;   0x7a38..0x7a3c  (4 bytes)
DATA_resto2:
	defb 0cdh,069h,07dh,0c9h	; 7a38

; ======================================================================
; CODIGO 0x7a3c..0x7ba3  (359 bytes)
; ======================================================================


objetos:		; los objetos de la pista (fuera de la salida y sin acabar): al empezar cada vuelta se vuelve a la lista; se sacan de la lista de la cabecera del circuito (0xC800) cuando se llega a su tramo, se mueven y se quitan
	ld a,(0c432h)		;7a3c   ; en la salida?
	and a			;7a3f
	ret nz			;7a40
	ld a,(0c420h)		;7a41   ; acabada?
	and a			;7a44
	ret nz			;7a45
	call vuelta_nueva		;7a46   ; vuelta nueva?
	call saca_objeto		;7a49   ; sacar
	call mueve_objetos		;7a4c   ; mover
	call quita_objetos		;7a4f   ; quitar
	ret			;7a52
vuelta_nueva:		; si las vueltas que quedan (0xC101) han cambiado (0xCA33), la lista vuelve a empezar
	ld hl,0ca33h		;7a53
	ld a,(0c101h)		;7a56   ; las vueltas que quedan
	cp (hl)			;7a59
	ld (hl),a			;7a5a
	ret z			;7a5b
objetos_a_0:		; 0xCA34, 0xCA30 y los tres huecos (0xCA50, 0xCA70, 0xCA90) a 0
	xor a			;7a5c   ; todo a 0
	ld (0ca34h),a		;7a5d
	ld (0ca30h),a		;7a60
	ld (0ca50h),a		;7a63   ; 0xCA50
	ld (0ca70h),a		;7a66   ; 0xCA70
	ld (0ca90h),a		;7a69   ; 0xCA90
	ret			;7a6c   ; y vuelve
saca_objeto:		; el siguiente de la lista (3 bytes: tipo, tramo): si su tramo ya ha llegado y hay hueco (menos de 3), se pone en el hueco libre con su tipo, posicion y lado
	ld a,(0ca34h)		;7a6d   ; lista acabada?
	and a			;7a70   ; acabada?
	ret nz			;7a71
	ld de,0c800h		;7a72   ; la lista
	ld a,(0ca30h)		;7a75   ; el siguiente
	ld b,a			;7a78   ; x 3 bytes
	add a,a			;7a79   ; x 3
	add a,b			;7a7a
	ld l,a			;7a7b
	ld h,000h		;7a7c
	add hl,de			;7a7e
	ld a,(hl)			;7a7f   ; el tipo
	ld b,a			;7a80   ; B = el byte
	and 00fh		;7a81   ; 4 bits
	ld c,a			;7a83   ; C = el tipo
	call tipo_1		;7a84   ; tipo 1 en BATTLE: fin
	call c,objetos_fin		;7a87   ; fin
	ld a,b			;7a8a   ; el bit 7: el lado
	and 080h		;7a8b
	ld b,a			;7a8d   ; B = el lado
	inc hl			;7a8e
	ld e,(hl)			;7a8f   ; el tramo
	inc hl			;7a90
	ld d,(hl)			;7a91   ; el tramo
	call fin_lista		;7a92   ; 0xFF: fin
	ret c			;7a95   ; fin
	ld hl,(0c112h)		;7a96   ; el tramo del jugador
	call 017e3h		;7a99   ; -> carr3a compara | aun no
	ret c			;7a9c   ; aun no ha llegado
	ld a,(0ca31h)		;7a9d   ; 3 objetos ya?
	cp 003h		;7aa0   ; 3?
	jr nc,salta_objeto		;7aa2
	exx			;7aa4   ; los de reserva
	call cuenta_objetos		;7aa5   ; el siguiente de la lista
	exx			;7aa8
	ld de,00004h		;7aa9   ; al +4 del hueco
	add hl,de			;7aac   ; +4
	ex de,hl			;7aad
	call hueco_libre		;7aae   ; el hueco libre
	ld (hl),c			;7ab1   ; el tipo
	inc l			;7ab2
	inc l			;7ab3
	inc l			;7ab4
	ld (hl),e			;7ab5   ; el tramo
	inc hl			;7ab6   ; b1
	ld (hl),d			;7ab7
	inc hl			;7ab8   ; el lado
	ld a,b			;7ab9   ; el lado: 0 o 1
	ld de,00001h		;7aba
	and a			;7abd   ; 0: 1
	jr z,pon_lado_o		;7abe
	ld de,00000h		;7ac0   ; 0 con el bit
pon_lado_o:		; el lado
	ld (hl),e			;7ac3
	inc hl			;7ac4
	ld (hl),d			;7ac5
	ld hl,0ca46h		;7ac6   ; 0xCA46 + 1
	inc (hl)			;7ac9
	ret			;7aca
tipo_1:		; acarreo con el tipo 1 en BATTLE (alli la lista acaba)
	dec a			;7acb   ; tipo 1?
	ret nz			;7acc
	ld a,(0c047h)		;7acd   ; BATTLE?
	cp 003h		;7ad0
	jr z,tipo_cf		;7ad2
	scf			;7ad4   ; fuera de BATTLE: sin acarreo (scf y ccf)
tipo_cf:		; ccf
	ccf			;7ad5
	ret			;7ad6
salta_objeto:		; 0xCA30 + 1
	ld hl,0ca30h		;7ad7
	inc (hl)			;7ada
	ret			;7adb
cuenta_objetos:		; 0xCA30 y 0xCA31 + 1
	ld hl,0ca30h		;7adc
	inc (hl)			;7adf
	inc l			;7ae0
	inc (hl)			;7ae1
	ret			;7ae2
fin_lista:		; 0xFF: fin
	inc hl			;7ae3   ; el siguiente
	ld a,(hl)			;7ae4   ; el byte
	inc a			;7ae5   ; 0xFF?
	ret nz			;7ae6   ; no: sigue
objetos_fin:		; 0xCA30 = 0xCA46 = 0, 0xCA34 = 1 y acarreo
	xor a			;7ae7
	ld hl,0ca30h		;7ae8   ; la lista a 0
	ld (hl),a			;7aeb
	ld (0ca46h),a		;7aec
	inc a			;7aef   ; 0xCA34 = 1: acabada
	ld (0ca34h),a		;7af0
	scf			;7af3
	ret			;7af4
hueco_libre:		; HL = el primero de 0xCA50, 0xCA70 o 0xCA90 que este a 0
	ld hl,0ca50h		;7af5   ; el primero libre?
	ld a,(hl)			;7af8
	and a			;7af9
	ret z			;7afa
	ld hl,0ca70h		;7afb   ; el segundo?
	ld a,(hl)			;7afe
	and a			;7aff
	ret z			;7b00
	ld hl,0ca90h		;7b01   ; el tercero
	ret			;7b04
mueve_objetos:		; los tres huecos con objeto: su distancia, linea, x y tamano, como los rivales (con IX = 0xCAB0)
	ld ix,0cab0h		;7b05   ; los datos de trabajo
	ld hl,0ca50h		;7b09   ; el primero
	ld a,(hl)			;7b0c   ; con objeto?
	and a			;7b0d
	jr z,mueve_o2		;7b0e
	push hl			;7b10
	call objeto_lee		;7b11   ; a IX
	call objeto_calcula		;7b14   ; los calculos
	pop hl			;7b17
	call objeto_guarda		;7b18   ; de vuelta
mueve_o2:		; el segundo
	ld hl,0ca70h		;7b1b   ; el segundo
	ld a,(hl)			;7b1e   ; con objeto?
	and a			;7b1f   ; 0?
	jr z,mueve_o3		;7b20   ; si: el tercero
	push hl			;7b22   ; el hueco a salvo
	call objeto_lee		;7b23   ; a IX
	call objeto_calcula		;7b26   ; los calculos
	pop hl			;7b29   ; el hueco
	call objeto_guarda		;7b2a   ; de vuelta
mueve_o3:		; el tercero
	ld hl,0ca90h		;7b2d   ; el tercero
	ld a,(hl)			;7b30   ; con objeto?
	and a			;7b31   ; 0?
	ret z			;7b32   ; si: nada
	push hl			;7b33   ; el hueco a salvo
	call objeto_lee		;7b34   ; a IX
	call objeto_calcula		;7b37   ; los calculos
	pop hl			;7b3a   ; el hueco
	call objeto_guarda		;7b3b   ; de vuelta
	ret			;7b3e   ; y vuelve
objeto_lee:		; el objeto (HL) a IX: tipo, posicion y lado
	ld a,(hl)			;7b3f   ; el tipo
	ld (0cab0h),a		;7b40   ; 0xCAB0
	inc l			;7b43   ; el siguiente
	ld c,(hl)			;7b44   ; la posicion
	inc l			;7b45   ; el siguiente
	ld b,(hl)			;7b46   ; b1
	inc l			;7b47   ; el siguiente
	ld e,(hl)			;7b48   ; b2
	inc l			;7b49   ; el siguiente
	ld d,(hl)			;7b4a   ; b3
	ld (0cac5h),bc		;7b4b   ; en 0xCAC5-0xCAC8
	ld (0cac7h),de		;7b4f   ; b2-b3
	inc l			;7b53   ; el siguiente
	ld c,(hl)			;7b54   ; el lado
	inc l			;7b55   ; el siguiente
	ld b,(hl)			;7b56   ; b1
	ld (0cad1h),bc		;7b57   ; en 0xCAD1
	ret			;7b5b   ; y vuelve
objeto_calcula:		; distancia (como un rival), linea, x y tamano
	ld a,(0c101h)		;7b5c   ; las vueltas que quedan
	ld (0cacdh),a		;7b5f
	call 010bdh		;7b62   ; -> carr3a distancia2 | la distancia
	call objeto_linea		;7b65   ; la linea
	call objeto_x		;7b68   ; la x
	call 012dch		;7b6b   ; -> carr3a tamano | el tamano
	ld a,b			;7b6e
	ld (0cab4h),a		;7b6f
	ret			;7b72
objeto_guarda:		; de IX al hueco
	ld de,00001h		;7b73   ; desde el byte 1
	add hl,de			;7b76   ; sumado
	ld bc,(0cac5h)		;7b77   ; la posicion...
	ld de,(0cac7h)		;7b7b
	ld (hl),c			;7b7f   ; ...4 bytes
	inc l			;7b80   ; b1
	ld (hl),b			;7b81   ; b1
	inc l			;7b82   ; el siguiente
	ld (hl),e			;7b83   ; b2
	inc l			;7b84   ; el siguiente
	ld (hl),d			;7b85   ; b3
	inc l			;7b86   ; el siguiente
	inc l			;7b87   ; salta dos
	inc l			;7b88
	ld a,(0cad3h)		;7b89   ; 0xCAD3
	ld (hl),a			;7b8c   ; a su sitio
	inc l			;7b8d   ; el siguiente
	ld de,(0cad4h)		;7b8e   ; 0xCAD4
	ld (hl),e			;7b92   ; 2 bytes
	inc l			;7b93   ; el siguiente
	ld (hl),d			;7b94
	inc l			;7b95   ; el siguiente
	ld a,(0cab4h)		;7b96   ; el tamano
	ld (hl),a			;7b99   ; a su sitio
	inc l			;7b9a   ; el siguiente
	ld de,(0cacfh)		;7b9b   ; 0xCACF
	ld (hl),e			;7b9f   ; 2 bytes
	inc l			;7ba0   ; el siguiente
	ld (hl),d			;7ba1
	ret			;7ba2   ; y vuelve

; ----------------------------------------------------------------------
; DATOS resto3: 24 bytes que nadie lee
;   0x7ba3..0x7bbb  (24 bytes)
DATA_resto3:
	defb 0afh,077h,0c9h,0e5h,02ah,015h,0c1h,029h,029h,044h,0e1h,0e5h,02ch,02ch,02ch,07eh	; 7ba3  .w..*..))D..,,,~
	defb 090h,077h,02ch,030h,001h,035h,0e1h,0c9h	; 7bb3  .w,0.5..

; ======================================================================
; CODIGO 0x7bbb..0x7c26  (107 bytes)
; ======================================================================


objeto_x:		; la x en pantalla del objeto: segun su linea (tablas 0x5443, o 0x5484 con eventos de la pista), su lado y la curva de la carretera en esa linea (0xD820)
	ld a,(0c190h)		;7bbb   ; un evento?
	and a			;7bbe
	jr z,objeto_x2		;7bbf
	cp 00fh		;7bc1
	jr nc,objeto_x2		;7bc3
	dec a			;7bc5
	ld hl,07c26h		;7bc6   ; la tabla del evento
	add a,a			;7bc9   ; x 2
	call 0806bh		;7bca   ; -> carg2 suma_hl
	exx			;7bcd   ; la linea del objeto
	ld a,d			;7bce
	exx			;7bcf
	sub 03ah		;7bd0   ; - 0x3A
	ld e,(hl)			;7bd2   ; hasta que linea
	inc hl			;7bd3
	ld d,(hl)			;7bd4
	cp e			;7bd5   ; por debajo: la normal
	jr nc,objeto_x2		;7bd6
	ld hl,05484h		;7bd8   ; la tabla del evento
	ld c,a			;7bdb   ; C = la fila
	ld a,e			;7bdc
	sub c			;7bdd
	call 0806bh		;7bde   ; -> carg2 suma_hl
	ld a,d			;7be1   ; menos
	ld d,(hl)			;7be2
	sub d			;7be3
	jr objeto_x3		;7be4
objeto_x2:		; la tabla normal
	exx			;7be6   ; la linea
	ld a,d			;7be7
	exx			;7be8
	sub 03ah		;7be9   ; - 0x3A
	ld b,a			;7beb
	ld hl,05443h		;7bec   ; la tabla normal
	call 0806bh		;7bef   ; -> carg2 suma_hl
	ld a,(hl)			;7bf2   ; la x
objeto_x3:		; con su lado
	ld l,a			;7bf3
	ld h,000h		;7bf4
	ld a,(ix+021h)		;7bf6
	and a			;7bf9
	jr z,objeto_x4		;7bfa
	call 01811h		;7bfc   ; -> carr3a negativo | al otro lado
objeto_x4:		; + 0x8A + la curva
	ld de,0008ah		;7bff   ; + 0x8A
	add hl,de			;7c02
	push hl			;7c03
	exx			;7c04   ; la linea
	ld a,d			;7c05
	exx			;7c06
	sub 03ah		;7c07   ; - 0x3A
	ld hl,0d820h		;7c09   ; la carretera
	call 08062h		;7c0c   ; -> carg2 palabra_tabla
	ld a,h			;7c0f   ; su desplazamiento...
	add hl,hl			;7c10   ; ...x 2 / 256
	ld l,h			;7c11
	ld h,000h		;7c12
	and 080h		;7c14   ; con signo
	jr z,objeto_x5		;7c16
	dec h			;7c18
objeto_x5:		; suma
	pop de			;7c19
	add hl,de			;7c1a
	ld (ix+024h),l		;7c1b   ; la x
	ld (ix+025h),h		;7c1e
	xor a			;7c21
	ld (0c506h),a		;7c22
	ret			;7c25

; ----------------------------------------------------------------------
; DATOS tabla_obj_evento: por evento: hasta que linea y su tabla
;   0x7c26..0x7c42  (28 bytes)
DATA_tabla_obj_evento:
	defb 008h,012h,00bh,019h,010h,022h,014h,029h,018h,030h,01ch,038h,020h,03fh,023h,046h	; 7c26  .....".).0.8 ?#F
	defb 024h,045h,024h,045h,020h,045h,023h,045h,023h,045h,023h,045h	; 7c36  $E$E E#E#E#E

; ======================================================================
; CODIGO 0x7c42..0x7d90  (334 bytes)
; ======================================================================


dibuja_objetos:		; los objetos por debajo de la linea 0x42: sus sprites y sus dos partes de dibujo
	ld a,(0ca57h)		;7c42   ; la linea del primero
	cp 042h		;7c45   ; por encima de 0x42: no
	jr c,dibuja_o2		;7c47
	ld b,000h		;7c49   ; B = 0
	ld hl,0ca50h		;7c4b
	ld a,(hl)			;7c4e   ; con objeto?
	and a			;7c4f
	call nz,dibuja_objeto		;7c50
dibuja_o2:		; el segundo
	ld a,(0ca77h)		;7c53   ; la del segundo
	cp 042h		;7c56
	jr c,dibuja_o3		;7c58
	ld b,001h		;7c5a   ; B = 1
	ld hl,0ca70h		;7c5c
	ld a,(hl)			;7c5f
	and a			;7c60
	call nz,dibuja_objeto		;7c61
dibuja_o3:		; el tercero
	ld a,(0ca97h)		;7c64   ; la del tercero
	cp 042h		;7c67   ; 0x42 o mas?
	ret c			;7c69   ; no: nada
	ld b,002h		;7c6a   ; B = 2
	ld hl,0ca90h		;7c6c   ; el hueco
	ld a,(hl)			;7c6f   ; el tipo
	and a			;7c70   ; 0?
	ret z			;7c71   ; si: nada
dibuja_objeto:		; el objeto B (HL)
	call objeto_ve		;7c72   ; se ve?
	ret c			;7c75   ; no: nada
	call objeto_lista		;7c76   ; su lista de sprites
	call objeto_sprites_de		;7c79   ; sus sprites
	ld b,002h		;7c7c   ; B = 2
objeto_sprite:		; dos sprites: + la x y la linea
	ld a,(0ca38h)		;7c7e   ; + la linea
	add a,(hl)			;7c81
	ld (de),a			;7c82   ; Y
	inc hl			;7c83
	inc de			;7c84
	ld a,(0ca39h)		;7c85   ; + la x
	add a,(hl)			;7c88
	ld (de),a			;7c89   ; X
	inc hl			;7c8a
	inc e			;7c8b   ; 4 bytes por sprite
	inc e			;7c8c
	inc e			;7c8d
	djnz objeto_sprite		;7c8e   ; los 2
	call objeto_tiras		;7c90   ; la parte grande
	call objeto_fila		;7c93
	call 0151dh		;7c96   ; -> carr3a tiras_64 | tiras de 64
	call objeto_tiras2		;7c99   ; la pequena
	call objeto_fila2		;7c9c
	call 01578h		;7c9f   ; -> carr3a tiras_32 | tiras de 32
	ret			;7ca2
objeto_ve:		; 0xCA35 = tipo, 0xCA36 = tamano, 0xCA37 = cual, 0xCA38/0xCA39 = linea y x; acarreo si no se ve
	ld de,00007h		;7ca3   ; +7: linea y x
	add hl,de			;7ca6   ; sumado
	ld e,(hl)			;7ca7   ; E = +7
	inc l			;7ca8   ; el siguiente
	ld d,(hl)			;7ca9   ; D = +8
	inc l			;7caa   ; el siguiente
	inc l			;7cab   ; el siguiente
	ld c,(hl)			;7cac   ; el tamano
	ld (0ca35h),a		;7cad   ; el tipo
	ld (0ca36h),bc		;7cb0
	ld (0ca38h),de		;7cb4   ; linea y x
	dec l			;7cb8   ; el de antes
	ld a,(hl)			;7cb9   ; +9
	and a			;7cba   ; 0?
	jr nz,objeto_ve2		;7cbb   ; no
	ld a,009h		;7cbd   ; si es 0, linea >= 9?
	cp d			;7cbf   ; contra D
objeto_ve2:		; ccf
	ccf			;7cc0   ; el acarreo al reves
	ret			;7cc1   ; y vuelve
objeto_sprites_de:		; DE = 0xC7E0, 0xC7E8 o 0xC7F0 segun cual
	ld a,(0ca37h)		;7cc2   ; cual
	ld de,0c7e0h		;7cc5   ; el primero
	and a			;7cc8
	ret z			;7cc9
	ld de,0c7e8h		;7cca   ; el segundo
	dec a			;7ccd
	ret z			;7cce
	ld de,0c7f0h		;7ccf   ; el tercero
	ret			;7cd2
objeto_lista:		; HL = 0x7D90[tipo - 1][tamano]
	ld a,(0ca35h)		;7cd3   ; el tipo - 1
	dec a			;7cd6
	ld hl,07d90h		;7cd7   ; la tabla
	call 08062h		;7cda   ; -> carg2 palabra_tabla
	ld a,(0ca36h)		;7cdd   ; el tamano
	call 08062h		;7ce0   ; -> carg2 palabra_tabla
	ret			;7ce3
objeto_tiras:		; HL = 0x7DA6[tipo - 1][tamano]
	ld a,(0ca35h)		;7ce4   ; el tipo - 1
	dec a			;7ce7
	ld hl,07da6h		;7ce8   ; la tabla
	call 08062h		;7ceb   ; -> carg2 palabra_tabla
	ld a,(0ca36h)		;7cee   ; el tamano
	call 08062h		;7cf1   ; -> carg2 palabra_tabla
	ret			;7cf4
objeto_fila:		; DE = la fila de destino de su parte grande
	ld a,(0ca37h)		;7cf5   ; cual
	ld de,000fch		;7cf8   ; el primero
	and a			;7cfb
	ret z			;7cfc
	ld de,080fch		;7cfd   ; el segundo
	dec a			;7d00
	ret z			;7d01
	ld de,000fdh		;7d02   ; el tercero
	ret			;7d05
objeto_tiras2:		; HL = 0x7DBC[tipo - 1][tamano]
	ld a,(0ca35h)		;7d06   ; el tipo - 1
	dec a			;7d09
	ld hl,07dbch		;7d0a   ; la tabla
	call 08062h		;7d0d   ; -> carg2 palabra_tabla
	ld a,(0ca36h)		;7d10   ; el tamano
	call 08062h		;7d13   ; -> carg2 palabra_tabla
	ret			;7d16
objeto_fila2:		; DE = la de su parte pequena
	ld a,(0ca37h)		;7d17   ; cual
	ld de,000ebh		;7d1a   ; el primero
	and a			;7d1d
	ret z			;7d1e
	ld de,040ebh		;7d1f   ; el segundo
	dec a			;7d22
	ret z			;7d23
	ld de,080ebh		;7d24   ; el tercero
	ret			;7d27
quita_objetos:		; el que pasa de la linea 0x79 se quita
	ld hl,0ca50h		;7d28   ; el primero
	ld a,(hl)			;7d2b
	and a			;7d2c
	jr z,quita_o2		;7d2d
	ld a,(0ca57h)		;7d2f   ; su linea
	cp 079h		;7d32   ; 0x79 o mas?
	jr c,quita_o2		;7d34
	ld (hl),000h		;7d36   ; fuera
	call uno_menos		;7d38
quita_o2:		; el segundo
	ld hl,0ca70h		;7d3b   ; el segundo
	ld a,(hl)			;7d3e   ; el tipo
	and a			;7d3f   ; 0?
	jr z,quita_o3		;7d40   ; si: el tercero
	ld a,(0ca77h)		;7d42   ; su linea
	cp 079h		;7d45   ; 0x79 o mas?
	jr c,quita_o3		;7d47   ; no
	ld (hl),000h		;7d49   ; fuera
	call uno_menos		;7d4b   ; uno menos
quita_o3:		; el tercero
	ld hl,0ca90h		;7d4e   ; el tercero
	ld a,(hl)			;7d51   ; el tipo
	and a			;7d52   ; 0?
	ret z			;7d53   ; si: nada
	ld a,(0ca97h)		;7d54   ; su linea
	cp 079h		;7d57   ; por debajo de 0x79?
	ret c			;7d59   ; si: nada
	ld (hl),000h		;7d5a   ; fuera
	ld de,00007h		;7d5c   ; su +7 y +8 a 0
	add hl,de			;7d5f   ; +7
	ld (hl),000h		;7d60   ; a 0
	inc l			;7d62   ; +8
	ld (hl),000h		;7d63   ; a 0
	call uno_menos		;7d65   ; uno menos
	ret			;7d68   ; y vuelve
uno_menos:		; 0xCA31 - 1
	ld hl,0ca31h		;7d69
	dec (hl)			;7d6c
	ret			;7d6d
objeto_linea:		; la linea de pantalla: 0x38 + 0x3000 / (distancia + 0x1F4)
	ld a,(ix+023h)		;7d6e   ; la linea
	ld (ix+02dh),a		;7d71   ; la de antes
	ld e,(ix+01fh)		;7d74   ; la distancia
	ld d,(ix+020h)		;7d77   ; en DE
	ld hl,001f4h		;7d7a   ; + 0x1F4
	add hl,de			;7d7d   ; sumado
	ld b,h			;7d7e   ; BC
	ld c,l			;7d7f
	ld de,03000h		;7d80   ; 0x3000 / eso
	call 0182ah		;7d83   ; -> carr3a divide
	ld a,e			;7d86   ; el cociente
	add a,038h		;7d87   ; + 0x38
	exx			;7d89   ; a los otros
	ld d,a			;7d8a   ; D'
	exx			;7d8b   ; otra vez
	ld (ix+023h),a		;7d8c   ; la linea
	ret			;7d8f   ; y vuelve

; ----------------------------------------------------------------------
; DATOS tablas_objetos: sprites y tiras de los objetos por tipo y tamano
;   0x7d90..0x7fb1  (545 bytes)
DATA_tablas_objetos:
	defb 0d2h,07dh,0d2h,07dh,0d2h,07dh,0d2h,07dh,0d2h,07dh,0dch,07dh,0dch,07dh,0dch,07dh	; 7d90  .}.}.}.}.}.}.}.}
	defb 0dch,07dh,0dch,07dh,0dch,07dh,0e6h,07dh,0f0h,07dh,0fah,07dh,004h,07eh,00eh,07eh	; 7da0  .}.}.}.}.}.}.~.~
	defb 018h,07eh,022h,07eh,02ch,07eh,036h,07eh,040h,07eh,04ah,07eh,054h,07eh,05eh,07eh	; 7db0  .~"~,~6~@~J~T~^~
	defb 05eh,07eh,05eh,07eh,05eh,07eh,068h,07eh,072h,07eh,07ch,07eh,086h,07eh,090h,07eh	; 7dc0  ^~^~^~h~r~|~.~.~
	defb 09ah,07eh,004h,07fh,004h,07fh,004h,07fh,004h,07fh,004h,07fh,008h,07fh,004h,07fh	; 7dd0  .~..............
	defb 004h,07fh,004h,07fh,004h,07fh,00ch,07fh,00fh,07fh,012h,07fh,015h,07fh,018h,07fh	; 7de0  ................
	defb 01bh,07fh,01eh,07fh,021h,07fh,024h,07fh,027h,07fh,02ah,07fh,02dh,07fh,030h,07fh	; 7df0  ....!.$.'.*.-.0.
	defb 033h,07fh,036h,07fh,039h,07fh,03ch,07fh,03fh,07fh,042h,07fh,045h,07fh,048h,07fh	; 7e00  3.6.9.<.?.B.E.H.
	defb 04bh,07fh,04eh,07fh,051h,07fh,054h,07fh,057h,07fh,05ah,07fh,05dh,07fh,060h,07fh	; 7e10  K.N.Q.T.W.Z.].`.
	defb 063h,07fh,066h,07fh,069h,07fh,06ch,07fh,06fh,07fh,072h,07fh,075h,07fh,078h,07fh	; 7e20  c.f.i.l.o.r.u.x.
	defb 07bh,07fh,07eh,07fh,081h,07fh,084h,07fh,087h,07fh,08ah,07fh,08dh,07fh,090h,07fh	; 7e30  {.~.............
	defb 093h,07fh,096h,07fh,099h,07fh,09ch,07fh,09fh,07fh,0a2h,07fh,0a5h,07fh,0a8h,07fh	; 7e40  ................
	defb 0abh,07fh,0aeh,07fh,0a4h,07eh,0a4h,07eh,0a4h,07eh,0a4h,07eh,0a4h,07eh,0a7h,07eh	; 7e50  .....~.~.~.~.~.~
	defb 0a7h,07eh,0a7h,07eh,0a7h,07eh,0a7h,07eh,0aah,07eh,0adh,07eh,0b0h,07eh,0b3h,07eh	; 7e60  .~.~.~.~.~.~.~.~
	defb 0b6h,07eh,0b9h,07eh,0bch,07eh,0bfh,07eh,0c2h,07eh,0c5h,07eh,0c8h,07eh,0cbh,07eh	; 7e70  .~.~.~.~.~.~.~.~
	defb 0ceh,07eh,0d1h,07eh,0d4h,07eh,0d7h,07eh,0dah,07eh,0ddh,07eh,0e0h,07eh,0e3h,07eh	; 7e80  .~.~.~.~.~.~.~.~
	defb 0e6h,07eh,0e9h,07eh,0ech,07eh,0efh,07eh,0f2h,07eh,0f5h,07eh,0f8h,07eh,0fbh,07eh	; 7e90  .~.~.~.~.~.~.~.~
	defb 0feh,07eh,001h,07fh,0a2h,000h,001h,0a2h,002h,003h,0a2h,004h,005h,0a2h,006h,007h	; 7ea0  .~..............
	defb 0a2h,008h,009h,0a2h,00ah,00bh,0a2h,00ch,00dh,0a2h,00eh,00fh,0a2h,010h,011h,0a2h	; 7eb0  ................
	defb 012h,013h,0a2h,014h,015h,0a2h,016h,017h,0a2h,018h,019h,0a2h,01ah,01bh,0a2h,01ch	; 7ec0  ................
	defb 01dh,0a2h,01eh,01fh,0a2h,020h,021h,0a2h,022h,023h,0a2h,024h,025h,0a2h,026h,027h	; 7ed0  ..... !."#.$%.&'
	defb 0a2h,028h,029h,0a2h,02ah,02bh,0a2h,02ch,02dh,0a2h,02eh,02fh,0a2h,030h,031h,0a2h	; 7ee0  .().*+.,-../.01.
	defb 032h,033h,0a2h,034h,035h,0a2h,036h,037h,0a2h,038h,039h,0a2h,03ah,03bh,0a2h,03ch	; 7ef0  23.45.67.89.:..<
	defb 03dh,0a2h,03eh,03fh,0f8h,0f0h,0f8h,0f0h,0f7h,0f0h,0f8h,0f0h,0a2h,000h,001h,0a2h	; 7f00  =.>?............
	defb 002h,003h,0a2h,004h,005h,0a2h,006h,007h,0a2h,008h,009h,0a2h,00ah,00bh,0a2h,00ch	; 7f10  ................
	defb 00dh,0a2h,00eh,00fh,0a2h,010h,011h,0a2h,012h,013h,0a2h,014h,015h,0a2h,016h,017h	; 7f20  ................
	defb 0a2h,018h,019h,0a2h,01ah,01bh,0a2h,01ch,01dh,0a2h,01eh,01fh,0a2h,020h,021h,0a2h	; 7f30  ............. !.
	defb 022h,023h,0a2h,024h,025h,0a2h,026h,027h,0a2h,028h,029h,0a2h,02ah,02bh,0a2h,02ch	; 7f40  "#.$%.&'.().*+.,
	defb 02dh,0a2h,02eh,02fh,0a2h,030h,031h,0a2h,032h,033h,0a2h,034h,035h,0a2h,036h,037h	; 7f50  -../.01.23.45.67
	defb 0a2h,038h,039h,0a2h,03ah,03bh,0a2h,03ch,03dh,0a2h,03eh,03fh,0a2h,040h,041h,0a2h	; 7f60  .89.:..<=.>?.@A.
	defb 042h,043h,0a2h,044h,045h,0a2h,046h,047h,0a2h,048h,049h,0a2h,04ah,04bh,0a2h,04ch	; 7f70  BC.DE.FG.HI.JK.L
	defb 04dh,0a2h,04eh,04fh,0a2h,050h,051h,0a2h,052h,053h,0a2h,054h,055h,0a2h,056h,057h	; 7f80  M.NO.PQ.RS.TU.VW
	defb 0a2h,058h,059h,0a2h,05ah,05bh,0a2h,05ch,05dh,0a2h,05eh,05fh,0a2h,060h,061h,0a2h	; 7f90  .XY.Z[.\].^_.`a.
	defb 062h,063h,0a2h,064h,065h,0a2h,066h,067h,0a2h,068h,069h,0a2h,06ah,06bh,0a2h,06ch	; 7fa0  bc.de.fg.hi.jk.l
	defb 06dh	; 7fb0

; ======================================================================
; CODIGO 0x7fb1..0x7ff5  (68 bytes)
; ======================================================================


tiempo_gp:		; en el GRAND PRIX, cada 0x41A cuadros el tiempo (0xC449) se acerca un paso al de destino (0xC05E) y cambia el color 4 (el cielo)
	ld a,(0c047h)		;7fb1   ; GRAND PRIX?
	and a			;7fb4
	ret nz			;7fb5
	ld hl,(0c44ah)		;7fb6   ; la cuenta
	dec hl			;7fb9
	ld (0c44ah),hl		;7fba
	ld a,l			;7fbd
	or h			;7fbe
	ret nz			;7fbf
	ld hl,0041ah		;7fc0   ; otra vez
	ld (0c44ah),hl		;7fc3
	call acerca_tiempo		;7fc6   ; se acerca
	ret z			;7fc9   ; igual: nada
	call color_cielo		;7fca
	ret			;7fcd
acerca_tiempo:		; 0xC449 un paso hacia 0xC05E; Z si ya esta
	ld a,(0c05eh)		;7fce   ; el de destino
	ld hl,0c449h		;7fd1   ; el de ahora
	cp (hl)			;7fd4
	ret z			;7fd5   ; igual: Z
	jr c,tiempo_baja		;7fd6   ; mayor: baja
	inc (hl)			;7fd8   ; menor: sube
	or 0ffh		;7fd9   ; NZ
	ret			;7fdb
tiempo_baja:		; - 1
	dec (hl)			;7fdc
	or 0ffh		;7fdd
	ret			;7fdf
color_cielo:		; en el GRAND PRIX, el color 4 de la paleta de la tabla 0x7FF5[0xC449]
	ld a,(0c047h)		;7fe0   ; GRAND PRIX?
	and a			;7fe3
	ret nz			;7fe4
	ld a,(0c449h)		;7fe5   ; el tiempo
	ld hl,07ff5h		;7fe8   ; la tabla
	call 08062h		;7feb   ; -> carg2 palabra_tabla
	ex de,hl			;7fee   ; DE = rojo-azul, verde
	ld a,004h		;7fef   ; el color 4
	call 08141h		;7ff1   ; -> carg2 pon_color
	ret			;7ff4

; ----------------------------------------------------------------------
; DATOS colores_tiempo: el color 4 por tiempo
;   0x7ff5..0x8000  (11 bytes)
DATA_colores_tiempo:
	defb 003h,007h,003h,016h,003h,034h,002h,032h,0ffh,0ffh,0ffh	; 7ff5  .....4.2...
