; ==========================================================================
; NUCLEAR BOWLS MEJORADO - SB0: Bowls en sprites, en la RAM de la pagina 0
; ==========================================================================
; Va detras de los patrones de Bowls (ARTE_FIN). Lo deja aqui INIT_ARTE (MPDBPP) al cargar, con los patrones.
; SPRITE_BOWLS (STINPR) lo llama cada vuelta sin interrupciones y con la RAM en la pagina 0: aqui no se puede
; llamar a la BIOS.
;
; Por detras: ZONAS (de arte.py) son rectangulos de cada sala, en caracteres. En las cortinas (tipo 1) Bowls no
; se ve; en las tuberias (tipo 2) solo se ve donde el fondo es negro (color 0 o 1). La mascara (MASC: 32 bytes
; de la columna izquierda y 32 de la derecha, fila a fila) se hace con el bufer del juego (0x4000 colores,
; 0x4280 dibujo) y se aplica a cada capa al mandarla a la VRAM.
	include "../out/arte.inc"
	org ARTE_FIN
MASC		equ 03e00h	; 64 bytes: la columna izquierda (filas 0-31) y la derecha
CELDAS		equ 03e40h	; 5 x 3 caracteres alrededor de Bowls: el tipo de zona de cada uno
SM_HAY		equ 03e4fh	; alguna zona toca a Bowls
SM_B		equ 03e50h	; 3 bytes: la mascara de los 3 caracteres de una fila
SM_FX		equ 03e53h	; la columna de Bowls (X / 8)
SB_LISTO	equ 03e54h	; la tabla REV ya esta hecha
SM_SUCIA	equ 03e55h	; MASC no esta toda a 0xFF
REV		equ 03f00h	; 256 bytes: cada byte con los bits al reves (para voltear)

SB0:
	ld a,(SB_LISTO)
	and a
	call z,SB_INI
	ld ix,0e3a0h
	ld a,(ix+000h)		; Bowls?
	and a
	jr nz,SB_FUERA
	ld a,(ix+007h)		; dibujado?
	and a
	jr z,SB_FUERA
	call SB_MASCARA
	ld a,(ix+005h)		; el cuadro: su entrada en ARTE (16 bytes cada una)
	add a,a
	add a,a
	add a,a
	add a,a
	ld l,a
	ld h,ARTE/256
	ld e,(hl)		; DE = el primer patron
	inc hl
	ld d,(hl)
	inc hl
	ld b,(hl)		; B = capas arriba, C = abajo
	inc hl
	ld c,(hl)
	inc hl
	push hl			; los colores
	push bc
	xor a			; los patrones: VRAM 0x3800
	out (099h),a
	ld a,078h
	out (099h),a
	ex de,hl		; HL = los patrones
	ld de,MASC		; arriba: filas 0-15 de la mascara
	call SB_CAPAS
	pop bc
	push bc
	ld b,c
	ld de,MASC+16		; abajo: filas 16-31
	call SB_CAPAS
	xor a			; los atributos: VRAM 0x1B00
	out (099h),a
	ld a,05bh
	out (099h),a
	pop bc
	pop hl
	ld a,(ix+002h)
	add a,31		; la zona de juego empieza en la linea 32 (el sprite sale una linea mas abajo)
	ld d,a
	ld e,000h		; el patron
	call SB_MITAD		; arriba: B capas
	ld a,d
	add a,16
	ld d,a
	ld b,c			; abajo: C capas
	call SB_MITAD
	ld a,0d0h		; y ya no hay mas
	jr SB_OUT
SB_FUERA:
	xor a			; VRAM 0x1B00: ningun sprite
	out (099h),a
	ld a,05bh
	out (099h),a
	ld a,0d0h
	out (098h),a
	ret

; SB_CAPAS: B capas desde HL (32 bytes cada una) a la VRAM, con la mascara desde DE (la columna izquierda en
; DE, la derecha en DE + 32). Volteado (bit 0 de las banderas): cada mitad, la de enfrente, con los bits al reves.
SB_CAPAS:
	inc b
	jr SB_C9
SB_C1:
	push bc
	push de
	bit 0,(ix+00dh)
	jr nz,SB_VOL
	call SB_16		; izquierda
	pop de
	push de
	ld a,e
	add a,32
	ld e,a
	call SB_16		; derecha
	jr SB_C8
SB_VOL:
	push hl
	ld bc,16
	add hl,bc
	call SB_16R		; izquierda: la derecha volteada
	pop hl
	ld a,e
	add a,16		; E ya ha avanzado 16
	ld e,a
	call SB_16R		; derecha: la izquierda volteada
	ld bc,16
	add hl,bc
SB_C8:
	pop de
	pop bc
SB_C9:
	djnz SB_C1
	ret
SB_16:				; 16 bytes de (HL) con la mascara (DE): 48 ciclos entre OUT
	ld b,16
S16:
	ld a,(de)
	and (hl)
	out (098h),a
	inc hl
	inc e
	djnz S16
	ret
SB_16R:				; lo mismo, con los bits al reves
	ld b,REV/256
S16R:
	ld c,(hl)
	ld a,(bc)
	ex de,hl
	and (hl)
	ex de,hl
	out (098h),a
	inc hl
	inc e
	ld a,e
	and 15
	jr nz,S16R
	ret

; SB_MITAD: B sprites con Y = D, X de la ficha, patrones desde E (de 4 en 4) y los colores desde HL.
SB_MITAD:
	inc b
	jr SB_M2
SB_M1:
	ld a,d			; Y
	call SB_OUT
	ld a,(ix+001h)		; X
	call SB_OUT
	ld a,e			; el patron
	call SB_OUT
	add a,4
	ld e,a
	ld a,(hl)		; el color
	inc hl
	call SB_OUT
SB_M2:
	djnz SB_M1
	ret
SB_OUT:
	out (098h),a		; con CALL y RET alrededor, mas de 29 ciclos entre OUT
	ret

; SB_INI: la tabla REV, la primera vez.
SB_INI:
	ld hl,REV
SI1:
	ld c,l
	ld b,8
SI2:
	rr c
	rla
	djnz SI2
	ld (hl),a
	inc l
	jr nz,SI1
	ld a,1
	ld (SB_LISTO),a
	jp SM_FF

; SB_MASCARA: MASC para Bowls (IX). Todo a 0xFF (se ve) si no toca ninguna zona de la sala.
SB_MASCARA:
	ld hl,CELDAS		; CELDAS y SM_HAY a 0
	ld b,16
SM1:
	ld (hl),0
	inc l
	djnz SM1
	ld a,(0e911h)		; las zonas de la sala: ZIDX da donde empiezan (0xFF: ninguna)
	ld l,a
	ld h,0
	ld de,ZIDX
	add hl,de
	ld a,(hl)
	cp 0ffh
	jr z,SM_ZF
	ld l,a
	ld h,0
	add hl,hl		; x 6
	ld e,l
	ld d,h
	add hl,hl
	add hl,de
	ld de,ZONAS
	add hl,de
	push hl
	pop iy
	ld a,(0e911h)
	ld b,a
SM_Z:
	ld a,(iy+000h)		; la sala (otra: fin)
	cp b
	jr nz,SM_ZF
	push bc
	call SM_ZONA
	pop bc
	ld de,6
	add iy,de
	jr SM_Z
SM_ZF:
	ld a,(SM_HAY)
	and a
	jr nz,SM_LLENA
	ld a,(SM_SUCIA)		; ninguna zona: MASC a 0xFF, si no lo esta ya
	and a
	ret z
	xor a
	ld (SM_SUCIA),a
	jp SM_FF
SM_LLENA:
	ld (SM_SUCIA),a
	call SM_FF
	ld a,(ix+001h)		; la columna de Bowls
	rrca
	rrca
	rrca
	and 01fh
	ld (SM_FX),a
	ld c,0			; C = la fila del sprite (0-31)
SM_FILA:
	ld a,(ix+002h)
	add a,c
	cp 160			; por debajo de la zona de juego: se ve
	jr nc,SM_SIG
	ld b,a			; B = la linea
	rrca			; CELDAS + (linea / 8 - Y / 8) x 3
	rrca
	rrca
	and 01fh
	ld e,a
	ld a,(ix+002h)
	rrca
	rrca
	rrca
	and 01fh
	neg
	add a,e
	ld e,a
	add a,a
	add a,e
	add a,040h		; CELDAS AND 0xFF
	ld e,a
	ld d,CELDAS/256
	push bc
	ld hl,SM_B
	ld a,(SM_FX)
	ld c,a			; C = la columna
	ld a,3
SM_CEL:
	push af
	ld a,(de)		; el tipo de zona de este caracter
	inc de
	and a
	jr nz,SC_1
	ld a,0ffh		; ninguna: se ve
	jr SM_PON
SC_1:
	cp 2
	jr nc,SC_2
	xor a			; cortina: no se ve
	jr SM_PON
SC_2:
	call SM_TUBO		; tuberia: se ve donde es negro
SM_PON:
	ld (hl),a
	inc hl
	inc c
	pop af
	dec a
	jr nz,SM_CEL
	pop bc
	push bc
	ld hl,(SM_B)		; L, H, y el tercero en D
	ld a,(SM_B+2)
	ld d,a
	ld a,(ix+001h)		; desplazado X AND 7
	and 7
	jr z,SM_ST
	ld b,a
SM_SH:
	sla d
	rl h
	rl l
	djnz SM_SH
SM_ST:
	pop bc
	push bc
	ld a,l			; la columna izquierda...
	ld b,MASC/256
	ld (bc),a
	ld a,c			; ...y la derecha, 32 mas alla
	add a,32
	ld c,a
	ld a,h
	ld (bc),a
	pop bc
SM_SIG:
	inc c
	ld a,c
	cp 32
	jr c,SM_FILA
	ret
SM_FF:				; MASC a 0xFF
	ld hl,MASC
	ld b,64
SMF:
	ld (hl),0ffh
	inc l
	djnz SMF
	ret
; SM_TUBO: la mascara del caracter de la columna C en la linea B, en una tuberia: se ve donde el color es 0 o 1.
SM_TUBO:
	push hl
	push de
	ld l,b			; el dibujo: 0x4280 + linea x 32 + columna
	ld h,0
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld e,c
	ld d,042h
	add hl,de
	ld de,00080h
	add hl,de
	ld e,(hl)		; E = el dibujo
	ld a,b			; el color: 0x4000 + (linea / 8) x 32 + columna
	and 0f8h
	ld l,a
	ld h,0
	add hl,hl
	add hl,hl
	ld a,c
	or l
	ld l,a
	ld a,h
	or 040h
	ld h,a
	ld d,(hl)		; D = el color (tinta y fondo)
	xor a			; A = la mascara
	bit 7,d			; tinta 0 o 1: se ve donde hay dibujo
	jr nz,ST_1
	bit 6,d
	jr nz,ST_1
	bit 5,d
	jr nz,ST_1
	or e
ST_1:
	ld h,a
	ld a,d			; fondo 0 o 1: se ve donde no hay dibujo
	and 00eh
	ld a,h
	jr nz,ST_2
	ld a,e
	cpl
	or h
ST_2:
	pop de
	pop hl
	ret
; SM_ZONA: la zona IY (sala, fila, columna, fila fin, columna fin, tipo) en CELDAS.
SM_ZONA:
	ld hl,CELDAS
	ld a,(ix+002h)
	rrca
	rrca
	rrca
	and 01fh
	ld d,a			; D = la fila
	ld b,5
SZ_F:
	ld a,(ix+001h)
	rrca
	rrca
	rrca
	and 01fh
	ld e,a			; E = la columna
	ld c,3
SZ_C:
	ld a,d
	cp (iy+001h)
	jr c,SZ_NO
	cp (iy+003h)
	jr nc,SZ_NO
	ld a,e
	cp (iy+002h)
	jr c,SZ_NO
	cp (iy+004h)
	jr nc,SZ_NO
	ld a,(iy+005h)
	ld (hl),a
	ld (SM_HAY),a
SZ_NO:
	inc hl
	inc e
	dec c
	jr nz,SZ_C
	inc d
	djnz SZ_F
	ret
ZIDX:				; por sala (0-45): la primera de sus zonas, o 0xFF
	include "../out/zidx.inc"
ZONAS:
	include "../out/zonas.inc"
	defb 0
SB0_FIN:
	if SB0_FIN > MASC
	.error "SB0 no cabe"
	endif
