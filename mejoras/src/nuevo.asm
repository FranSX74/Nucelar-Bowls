	PUBLIC VUELCA_UNION
	PUBLIC LIMITE
	PUBLIC REPONE_RAPIDO
	PUBLIC PINTA_RAPIDO
	PUBLIC D24_RAPIDO
	PUBLIC D16_RAPIDO
	PUBLIC MT_PINTADO
	PUBLIC NIVEL
	PUBLIC TB_CALC
; ==========================================================================
; NUCLEAR BOWLS MEJORADO - codigo nuevo en el hueco libre de STINPR (0xDDA0-0xE32A)
; ==========================================================================

; --------------------------------------------------------------------------
; VUELCA_UNION: sustituye a vuelca_objetos (0xD82F). Cada ficha manda a la VRAM la union del rectangulo que
; ocupaba en la vuelta anterior y el que ocupa ahora, en caracteres, del bufer de patrones (0x4280). El original
; mandaba un rectangulo con un margen fijo (1 caracter, 2 para Bowls y el tipo 22, 4 en horizontal para la
; vagoneta) pasando por dos copias en la RAM de la pagina 0.
; RECT_PREV: 4 bytes por ficha: columna inicial, fila inicial, columna final y fila final (sin incluir);
; columna final 0 = nada. Va en la RAM libre entre la lista de rectangulos solidos (baja desde 0x5B80) y los
; dibujos de MOVDEC (0x5BD0): nadie la escribe, y el arranque la pone a cero con el bufer (0x4000-0x5BCE).
; 0x5B80-0x5B83 se quedan a cero: la lista de rectangulos se lee hacia arriba hasta un cero, el de 0x5B80.
; 17 fichas como mucho (68 bytes, 0x5B84-0x5BC7): en todas las salas, jugando, el juego usa 7 como mucho.
; Detras, 0x5BC8-0x5BCF libre.
; --------------------------------------------------------------------------
NFICHAS		equ 17
RECT_PREV	equ 05b84h
RECT_AHORA:	defs 4,0

VUELCA_UNION:
	call 0d9d9h		; LIMITA (MPDBPP): el ritmo fijo: se espera antes de ensenar la vuelta
	ld ix,0e3a0h
	ld iy,RECT_PREV
	ld bc,NFICHAS*256	; B = fichas, C = 0 mientras no se pase el final
VU_FICHA:
	push bc
	ld a,c
	and a
	jp nz,VU_SOLO_PREV	; pasado el final de la lista
	ld a,(ix+000h)
	cp 0ffh
	jr nz,VU_NOFIN
	pop bc
	inc c			; el final: las demas solo borran lo de antes
	push bc
	jp VU_SOLO_PREV
VU_NOFIN:
	cp 0feh
	jp z,VU_SOLO_PREV	; libre: se borra lo de antes
	call 0c40dh		; ES_BOWLS (MPDBPP): Bowls en sprites no esta en el bufer
	jp z,VU_SOLO_PREV
	cp 017h
	jr z,VU_ASCENSOR	; el ascensor: como el original, con margen 1 aunque no tenga sitio
	ld a,(ix+007h)
	and a
	jp z,VU_SOLO_PREV	; sin dibujar
	; el rectangulo de ahora: columnas X/8 .. +ancho, filas Y/8 .. +alto (+1 si Y no cae justa)
	ld a,(ix+001h)
	rrca
	rrca
	rrca
	and 01fh
	ld e,a			; E = columna inicial
	add a,(ix+008h)
	ld l,a			; L = columna final
	ld a,(ix+002h)
	ld c,a
	rrca
	rrca
	rrca
	and 01fh
	ld d,a			; D = fila inicial
	add a,(ix+00bh)
	ld h,a			; H = fila final
	ld a,c
	and 007h
	jr z,VU_AHORA
	inc h
	jr VU_AHORA
VU_ASCENSOR:			; el ascensor: con 1 caracter de margen arriba y a la izquierda y 2 abajo y a la
				; derecha (lo que mandaba el original con margen_x y margen_y, y algo mas)
	ld a,(ix+001h)
	rrca
	rrca
	rrca
	and 01fh
	jr z,VU_AS1
	dec a
VU_AS1:
	ld e,a
	add a,(ix+008h)
	add a,003h
	ld l,a
	ld a,(ix+002h)
	rrca
	rrca
	rrca
	and 01fh
	jr z,VU_AS2
	dec a
VU_AS2:
	ld d,a
	add a,(ix+00bh)
	add a,003h
	ld h,a
VU_AHORA:
	; recorte: columnas hasta 32, filas hasta 20
	ld a,l
	cp 021h
	jr c,VU_C1
	ld l,020h
VU_C1:
	ld a,h
	cp 015h
	jr c,VU_C2
	ld h,014h
VU_C2:
	ld (RECT_AHORA),de
	ld (RECT_AHORA+2),hl
	; la union con el de antes (si lo hay)
	ld a,(iy+002h)
	and a
	jr z,VU_GUARDA
	ld a,(iy+000h)
	cp e
	jr nc,VU_U1
	ld e,a
VU_U1:
	ld a,(iy+001h)
	cp d
	jr nc,VU_U2
	ld d,a
VU_U2:
	ld a,(iy+002h)
	cp l
	jr c,VU_U3
	ld l,a
VU_U3:
	ld a,(iy+003h)
	cp h
	jr c,VU_GUARDA
	ld h,a
VU_GUARDA:
	ld a,(RECT_AHORA)	; el de ahora pasa a ser el de antes
	ld (iy+000h),a
	ld a,(RECT_AHORA+1)
	ld (iy+001h),a
	ld a,(RECT_AHORA+2)
	ld (iy+002h),a
	ld a,(RECT_AHORA+3)
	ld (iy+003h),a
	call VU_RECT
	jr VU_SIGUE
VU_SOLO_PREV:
	ld a,(iy+002h)
	and a
	jr z,VU_SIGUE
	ld e,(iy+000h)
	ld d,(iy+001h)
	ld l,a
	ld h,(iy+003h)
	ld (iy+002h),000h	; ya no queda nada
	call VU_RECT
VU_SIGUE:
	ld de,00010h
	add ix,de
	ld de,00004h
	add iy,de
	pop bc
	dec b
	jp nz,VU_FICHA
	ret

; --------------------------------------------------------------------------
; VU_RECT: columnas E..L-1, filas D..H-1 (de la zona de juego) del bufer de patrones a la VRAM.
; Por cada fila de caracteres, una direccion de VRAM y las columnas seguidas, 8 lineas cada una con 32 ciclos
; entre OUT (lo que pide el TMS9918 en la zona visible).
; --------------------------------------------------------------------------
VU_RECT:
	ld a,l
	sub e
	ret z
	ret c
	ld c,a			; C = columnas
	ld a,h
	sub d
	ret z
	ret c
	ld b,a			; B = filas
	ld a,e
	add a,a
	add a,a
	add a,a
	ld (VR_VRAM),a		; la VRAM: E x 8 ...
	ld a,d
	add a,004h		; ... + (fila + 4) x 256
	ld (VR_VRAM+1),a
	ld a,e
	add a,080h
	ld l,a			; el bufer: 0x4280 + fila x 256 + columna
	ld a,d
	add a,042h
	ld h,a
	ld de,00020h
VR_FILA:
	push bc
	push hl
	ld a,(VR_VRAM)
	di
	out (099h),a
	ld a,(VR_VRAM+1)
	or 040h
	out (099h),a
	ei
	inc a
	and 03fh
	ld (VR_VRAM+1),a	; la fila siguiente en la VRAM
	ld b,c
VR_COL:
	ld a,(hl)
	out (098h),a
	add hl,de
	ld a,(hl)
	out (098h),a
	add hl,de
	ld a,(hl)
	out (098h),a
	add hl,de
	ld a,(hl)
	out (098h),a
	add hl,de
	ld a,(hl)
	out (098h),a
	add hl,de
	ld a,(hl)
	out (098h),a
	add hl,de
	ld a,(hl)
	out (098h),a
	add hl,de
	ld a,(hl)
	out (098h),a
	add hl,de
	dec h			; la primera linea de la columna siguiente
	inc l
	djnz VR_COL
	pop hl
	inc h			; la fila siguiente del bufer
	pop bc
	djnz VR_FILA
	ret
VR_VRAM:	defw 0

; --------------------------------------------------------------------------
; LIMITE: los cuadros que dura cada vuelta como poco (LIMITA, en MPDBPP 0xD9D9).
; --------------------------------------------------------------------------
LIMITE:		defb 3		; cuadros por vuelta: el nivel NORMAL (MENU_TECLAS cambia el nivel)

; --------------------------------------------------------------------------
; REPONE_RAPIDO: sustituye a repone_fondo (0xC406). Pinta el objeto IX en el bufer: cada byte del bufer se mezcla
; (OR) con el del dibujo de la lista y el de la lista guarda el del bufer (lo que hacia copia_bloque con 0xB1),
; con un bucle desenrollado por ancho. Los colores siguen con copia_bloque (intercambio, 0x79), como el original.
; --------------------------------------------------------------------------
REPONE_RAPIDO:
	call 0c437h		; sitio_objeto: DE = bufer, HL = lista, B = ancho, C = filas
	call OR_BLOQUE
	bit 7,(ix+00dh)		; sin fondo: ya esta
	ret nz
	ld a,079h		; los colores: intercambio
	ld (0c426h),a
	push hl
	call 0c758h		; sitio_bufer
	ex de,hl
	pop hl
	jp 0c421h		; copia_bloque

OR_BLOQUE:			; HL = lista, DE = bufer (filas de 32), B = ancho (1-6), C = filas
	ld a,b
	dec a
	cp 6
	jr c,OB_VALE
	ld a,0b1h		; otro ancho: el bucle del original
	ld (0c426h),a
	jp 0c421h
OB_VALE:
	ld a,020h		; el paso de fila: 32 - ancho
	sub b
	ld (OB_PASO+1),a
	ld a,6			; se salta (6 - ancho) x 7 bytes de instrucciones
	sub b
	ld b,a
	add a,a
	add a,a
	add a,a
	sub b
	ld (OB_SALTO+1),a
	ld b,c			; B = filas
OB_FILA:
OB_SALTO:
	jr OB_U			; desplazamiento reescrito
OB_U:
	REPT 6
	ld a,(de)		; el bufer...
	ld c,(hl)		; ...el dibujo...
	ld (hl),a		; ...la lista guarda el bufer...
	or c
	ld (de),a		; ...y el bufer lleva los dos
	inc hl
	inc de
	ENDM
	ld a,e
OB_PASO:
	add a,0			; reescrito: 32 - ancho
	ld e,a
	jr nc,OB_N
	inc d
OB_N:
	djnz OB_FILA
	ret

; --------------------------------------------------------------------------
; PINTA_RAPIDO: sustituye a pinta_objeto (0xC7C9): el fondo guardado en la lista vuelve al bufer, con LDI. Si el
; sentido de copia (0xC7E6, que reescribe pinta_dibujo) no es el normal, se usa la copia del original.
; --------------------------------------------------------------------------
PINTA_RAPIDO:
	ld a,(0c7e7h)
	cp 04ah			; adc hl,bc: hacia abajo
	jr nz,PR_ORIGINAL
	call 0c437h		; sitio_objeto: DE = bufer, HL = lista, B = ancho, C = filas
	call CP_BLOQUE
	bit 7,(ix+00dh)		; sin fondo: ya esta
	ret nz
	push hl
	call 0c758h		; sitio_bufer: HL = colores, B, C
	ex de,hl
	pop hl
CP_BLOQUE:			; B bytes por fila, C filas, de HL (seguido) a DE (filas de 32)
	ld a,b
	dec a
	cp 6
	jr nc,CB_ORIGINAL
	ld a,6			; se salta (6 - ancho) x 2 bytes (LDI)
	sub b
	add a,a
	ld (CB_SALTO+1),a
	ld b,c			; B = filas
CB_FILA:
	ld c,020h		; C = 32: tras las LDI queda en 32 - ancho, el paso de fila
CB_SALTO:
	jr CB_U			; desplazamiento reescrito
CB_U:
	REPT 6
	ldi
	ENDM
	ld a,e
	add a,c
	ld e,a
	jr nc,CB_N
	inc d
CB_N:
	djnz CB_FILA
	ret
CB_ORIGINAL:
	ex de,hl		; copia: DE origen, HL destino
	call 0c7dah
	ex de,hl
	ret
PR_ORIGINAL:			; lo mismo que pinta_objeto del original
	call 0c437h
	ex de,hl
	call 0c7dah
	bit 7,(ix+00dh)
	ret nz
	push de
	call 0c758h
	pop de
	jp 0c7dah

; --------------------------------------------------------------------------
; DIBUJOS DESPLAZADOS. Sustituyen al bucle de dibuja_24 (desde 0xCC10) y de dibuja_16 (desde 0xC320) cuando la X
; no cae justa en un byte. La fila sale igual que en el original: (b0 b1 [b2] 0) desplazada X AND 7 bits a la
; derecha; de 1 a 4 se desplaza a la derecha y de 5 a 7 a la izquierda (8 - X) un byte antes. Volteado: los bytes
; al reves e invertidos con la tabla 0xE800.
; Entrada (lo que deja sprite_24/sprite_16): B = filas, C = banderas (bit 0 volteado), IX = dibujo, IY = lista.
; Salida como el original: 0xE900 y IY = final de la lista, IX = la ficha (0xE912).
; 24 pixeles: 4 bytes por fila escritos con PUSH (la pila apunta al final de la lista y las filas se hacen de
; la ultima a la primera), con las interrupciones cortadas mientras tanto.
; --------------------------------------------------------------------------
D_SP:		defw 0
D_FIN:		defw 0

D_DESPL:			; A = desplazamiento (1-7) de la ficha 0xE912
	push hl
	ld hl,(0e912h)
	inc hl
	ld a,(hl)
	and 007h
	pop hl
	ret

D24_RAPIDO:
	ld a,c
	push af			; las banderas
	push ix
	pop hl			; HL = el dibujo
	ld a,b
	ld ixl,a		; IXL = filas
	ld c,b			; final de la lista: IY + 4 x filas
	ld b,000h
	push iy
	pop de
	ex de,hl
	add hl,bc
	add hl,bc
	add hl,bc
	add hl,bc
	ld (D_FIN),hl
	ex de,hl		; ultimo byte del dibujo: HL + 3 x filas - 1
	add hl,bc
	add hl,bc
	add hl,bc
	dec hl
	ld iy,0e800h		; IYH: la tabla de inversion
	call D_DESPL
	cp 005h
	jr nc,D24_IZQ
	cpl			; derecha: se saltan (4 - X) pasos de 8 bytes
	add a,005h
	add a,a
	add a,a
	add a,a
	ld (R24N_J+1),a
	ld (R24F_J+1),a
	pop af
	ld de,R24N
	rra
	jr nc,D24_VA
	ld de,R24F
	jr D24_VA
D24_IZQ:			; izquierda: 8 - X pasos (1-3): se saltan (X - 5) pasos de 8 bytes
	sub 005h
	add a,a
	add a,a
	add a,a
	ld (L24N_J+1),a
	ld (L24F_J+1),a
	pop af
	ld de,L24N
	rra
	jr nc,D24_VA
	ld de,L24F
D24_VA:
	ld a,i			; el estado de las interrupciones (P/V)
	push af
	di
	ld (D_SP),sp
	ld sp,(D_FIN)
	ex de,hl
	jp (hl)			; HL = el bucle, DE = el dibujo
	; los bucles usan DE como puntero al dibujo
R24N:				; derecha: C B E D = b0 b1 b2 0
	ld a,(de)
	dec de
	ld l,a			; b2
	ld a,(de)
	dec de
	ld b,a			; b1
	ld a,(de)
	dec de
	ld c,a			; b0
	ld h,000h
R24N_J:
	jr R24N_C
R24N_C:
	REPT 4
	srl c
	rr b
	rr l
	rr h
	ENDM
	push hl			; (fila+3) = H, (fila+2) = L
	push bc			; (fila+1) = B, (fila) = C
	dec ixl
	jr nz,R24N
	jp D24_FIN
R24F:				; derecha, volteado: rev(b2) rev(b1) rev(b0) 0
	ld a,(de)
	dec de
	ld iyl,a
	ld c,(iy+000h)
	ld a,(de)
	dec de
	ld iyl,a
	ld b,(iy+000h)
	ld a,(de)
	dec de
	ld iyl,a
	ld l,(iy+000h)
	ld h,000h
R24F_J:
	jr R24F_C
R24F_C:
	REPT 4
	srl c
	rr b
	rr l
	rr h
	ENDM
	push hl
	push bc
	dec ixl
	jr nz,R24F
	jp D24_FIN
L24N:				; izquierda: C B L H = 0 b0 b1 b2
	ld a,(de)
	dec de
	ld h,a
	ld a,(de)
	dec de
	ld l,a
	ld a,(de)
	dec de
	ld b,a
	ld c,000h
L24N_J:
	jr L24N_C
L24N_C:
	REPT 3
	sla h
	rl l
	rl b
	rl c
	ENDM
	push hl
	push bc
	dec ixl
	jr nz,L24N
	jp D24_FIN
L24F:				; izquierda, volteado: 0 rev(b2) rev(b1) rev(b0)
	ld a,(de)
	dec de
	ld iyl,a
	ld b,(iy+000h)
	ld a,(de)
	dec de
	ld iyl,a
	ld l,(iy+000h)
	ld a,(de)
	dec de
	ld iyl,a
	ld h,(iy+000h)
	ld c,000h
L24F_J:
	jr L24F_C
L24F_C:
	REPT 3
	sla h
	rl l
	rl b
	rl c
	ENDM
	push hl
	push bc
	dec ixl
	jr nz,L24F
D24_FIN:
	ld sp,(D_SP)
	pop af
	jp po,D24_SINEI
	ei
D24_SINEI:
	ld hl,(D_FIN)
	ld (0e900h),hl
	push hl
	pop iy
	ld ix,(0e912h)
	ret

; 16 pixeles: 3 bytes por fila, con DE apuntando a la lista y HL al dibujo
D16_RAPIDO:
	ld a,c
	push af
	push ix
	pop hl
	push iy
	pop de
	ld a,b
	ld ixl,a
	ld iy,0e800h
	call D_DESPL
	cp 005h
	jr nc,D16_IZQ
	cpl			; derecha: se saltan (4 - X) pasos de 5 bytes
	add a,005h
	ld c,a
	add a,a
	add a,a
	add a,c
	ld (R16N_J+1),a
	ld (R16F_J+1),a
	pop af
	rra
	jr c,R16F
	jr R16N
D16_IZQ:			; izquierda: se saltan (X - 5) pasos de 5 bytes
	sub 005h
	ld c,a
	add a,a
	add a,a
	add a,c
	ld (L16N_J+1),a
	ld (L16F_J+1),a
	pop af
	rra
	jp c,L16F
	jp L16N
R16N:				; derecha: C B A = b0 b1 0
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	xor a
R16N_J:
	jr R16N_C
R16N_C:
	REPT 4
	srl c
	rr b
	rra
	ENDM
	ex de,hl
	ld (hl),c
	inc hl
	ld (hl),b
	inc hl
	ld (hl),a
	inc hl
	ex de,hl
	dec ixl
	jr nz,R16N
	jp D16_FIN
R16F:				; derecha, volteado: rev(b1) rev(b0) 0
	ld a,(hl)
	inc hl
	ld iyl,a
	ld b,(iy+000h)
	ld a,(hl)
	inc hl
	ld iyl,a
	ld c,(iy+000h)
	xor a
R16F_J:
	jr R16F_C
R16F_C:
	REPT 4
	srl c
	rr b
	rra
	ENDM
	ex de,hl
	ld (hl),c
	inc hl
	ld (hl),b
	inc hl
	ld (hl),a
	inc hl
	ex de,hl
	dec ixl
	jr nz,R16F
	jr D16_FIN
L16N:				; izquierda: C B A = 0 b0 b1
	ld b,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld c,000h
L16N_J:
	jr L16N_C
L16N_C:
	REPT 3
	add a,a
	rl b
	rl c
	ENDM
	ex de,hl
	ld (hl),c
	inc hl
	ld (hl),b
	inc hl
	ld (hl),a
	inc hl
	ex de,hl
	dec ixl
	jr nz,L16N
	jr D16_FIN
L16F:				; izquierda, volteado: 0 rev(b1) rev(b0)
	ld a,(hl)
	inc hl
	push af			; rev(b0) va el ultimo
	ld a,(hl)
	inc hl
	ld iyl,a
	ld b,(iy+000h)
	pop af
	ld iyl,a
	ld a,(iy+000h)
	ld c,000h
L16F_J:
	jr L16F_C
L16F_C:
	REPT 3
	add a,a
	rl b
	rl c
	ENDM
	ex de,hl
	ld (hl),c
	inc hl
	ld (hl),b
	inc hl
	ld (hl),a
	inc hl
	ex de,hl
	dec ixl
	jr nz,L16F
D16_FIN:
	ld (0e900h),de
	push de
	pop iy
	ld ix,(0e912h)
	ret

; --------------------------------------------------------------------------
; MT_PINTADO: 0 = recien llegado al menu: MENU_TECLAS (MPDBPP 0xD960) espera a que se suelte todo. LIMITA lo pone a 0.
; --------------------------------------------------------------------------
MT_PINTADO:	defb 0
NIVEL:		defb 2		; 0 EPICO, 1 DIFICIL, 2 NORMAL, 3 FACIL (lo cambia MENU_TECLAS con arriba y abajo; LIMITE empieza con 4)

; --------------------------------------------------------------------------
; TB_CALC: el choque de Bowls mas pequeno, para TOCA_BYTE (MPDBPP 0xCC13). HL = un byte del dibujo de Bowls
; (en la lista), DE = el del objeto, IY = Bowls, A = R (2 en NORMAL, 3 en FACIL). Se recorta el borde de fuera de Bowls: un pixel
; cuenta si en su fila hay dibujo de Bowls R pixels o mas a la izquierda y R o mas a la derecha, y en su columna
; R o mas encima y R o mas debajo. Las lineas de dentro del dibujo siguen contando. Sale con NZ si se tocan.
; Conserva BC, DE y HL.
; --------------------------------------------------------------------------
TB_X:		defb 0
TB_Y:		defb 0
TB_R:		defb 0
TB_V:		defb 0
TB_P:		defw 0
TB_CALC:
	ld (TB_R),a
	ld (TB_P),hl
	push hl
	push de
	push bc
	ld a,l
	sub (iy+006h)		; el byte dentro del dibujo (menos de 96)
	ld c,(iy+008h)		; C = el ancho en bytes
	ld b,0ffh
TB_DIV:
	inc b
	sub c
	jr nc,TB_DIV
	add a,c
	ld (TB_X),a		; la columna (en bytes)
	ld a,b
	ld (TB_Y),a		; la fila
	; en vertical: los bits de la columna con dibujo en las filas 0..Y-R y en las Y+R..31
	ld e,c
	ld d,000h		; DE = el ancho
	ld l,(iy+006h)
	ld h,(iy+007h)
	ld a,(TB_X)
	add a,l
	ld l,a
	jr nc,TB_C0
	inc h
TB_C0:
	ld a,(TB_R)
	ld c,a			; C = R
	ld a,(TB_Y)
	sub c
	jr c,TB_NO
	inc a
	ld b,a
	xor a
TB_ARR:
	or (hl)
	add hl,de
	djnz TB_ARR
	ld (TB_V),a
	ld a,c
	add a,a
	dec a
	ld b,a			; 2R - 1 filas
TB_SAL:
	add hl,de
	djnz TB_SAL
	ld a,(TB_Y)
	add a,c
	sub 020h		; Bowls tiene 32 filas
	jr nc,TB_NO
	neg
	ld b,a
	xor a
TB_ABA:
	or (hl)
	add hl,de
	djnz TB_ABA
	ld hl,TB_V
	and (hl)
	ld (hl),a
	jr nz,TB_HOR
TB_NO:
	pop bc
	pop de
	pop hl
	xor a
	ret
TB_HOR:
	; en horizontal: la primera y la ultima columna con dibujo de la fila
	ld hl,(TB_P)
	ld a,(TB_X)
	ld e,a
	or a
	sbc hl,de		; el principio de la fila
	ld c,0
TB_PRI:
	ld a,(hl)
	and a
	jr nz,TB_PRI2
	inc hl
	ld a,c
	add a,8
	ld c,a
	jr TB_PRI
TB_PRI2:
	rla
	jr c,TB_PRI3
	inc c
	jr TB_PRI2
TB_PRI3:			; C = la primera
	ld a,(iy+008h)
	dec a
	ld hl,TB_X
	sub (hl)
	ld e,a
	ld hl,(TB_P)
	add hl,de		; el final de la fila
	ld a,(iy+008h)
	add a,a
	add a,a
	add a,a
	dec a
	ld b,a
TB_ULT:
	ld a,(hl)
	and a
	jr nz,TB_ULT2
	dec hl
	ld a,b
	sub 8
	ld b,a
	jr TB_ULT
TB_ULT2:
	rra
	jr c,TB_ULT3
	dec b
	jr TB_ULT2
TB_ULT3:			; B = la ultima
	ld a,(TB_X)
	add a,a
	add a,a
	add a,a
	ld e,a			; E = la primera columna de este byte
	ld a,(TB_R)
	ld d,a
	ld a,b			; hasta: ultima - R (en el byte, como mucho 7)
	sub d
	jr c,TB_NO
	sub e
	jr c,TB_NO
	cp 8
	jr c,TB_H1
	ld a,7
TB_H1:
	ld b,a
	ld a,c			; desde: primera + R (en el byte, como poco 0)
	add a,d
	sub e
	jr nc,TB_H2
	xor a
TB_H2:
	ld c,a
	ld a,b
	cp c
	jr c,TB_NO		; nada entre medias
	ld a,7			; la mascara: 0xFF << (7 - hasta) ...
	sub b
	ld b,a
	ld a,0ffh
	inc b
	jr TB_M1T
TB_M1:
	add a,a
TB_M1T:
	djnz TB_M1
	ld e,a
	ld b,c			; ... y 0xFF >> desde
	ld a,0ffh
	inc b
	jr TB_M2T
TB_M2:
	srl a
TB_M2T:
	djnz TB_M2
	and e
	ld hl,TB_V
	and (hl)
	ld hl,(TB_P)
	and (hl)		; con el byte de Bowls
	pop bc
	pop de
	pop hl
	ex de,hl
	and (hl)		; y con el del objeto
	ex de,hl
	ret
