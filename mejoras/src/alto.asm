	PUBLIC SPRITE_BOWLS
	PUBLIC SPR_ON
	PUBLIC PALANCA2
	PUBLIC PAUSA
	PUBLIC MT_PINTA
; ==========================================================================
; NUCLEAR BOWLS MEJORADO - codigo nuevo al final de STINPR (0xF101-0xF23E)
; ==========================================================================
; SPRITE_BOWLS: Bowls en sprites de 16x16 de colores (hasta 4 capas por mitad). Lo llama LIMITA (MPDBPP) al
; acabar la espera, cada vuelta, ya en el vblank. Pone R1 = 0xE2 (sprites de 16x16) y la RAM en la pagina 0, y
; llama a SB0 (src/sb0.asm), que esta alli con los patrones.
	include "../out/imagen.inc"
SPR_ON:		defb 1		; 1: Bowls en sprites; 0: en el bufer, como el original
SPRITE_BOWLS:
	ld a,(SPR_ON)
	and a
	ret z
	di
	ld a,0e2h		; R1: sprites de 16x16
	ld (0f3e0h),a		; RG1SAV
	out (099h),a
	ld a,081h
	out (099h),a
	push iy
	in a,(0a8h)		; la RAM en la pagina 0, como VA_RAPIDO
	push af
	ld a,(0e9bch)
	out (0a8h),a
	call SB0
	pop af			; las ranuras de antes
	out (0a8h),a
	pop iy
	ei
	ret

; --------------------------------------------------------------------------
; MANDOS COMO EN MSX: los cursores y el mando 1 valen siempre, sin elegir en el menu.
; PALANCA2: para palanca (MPDBPP 0xCAE2). Bit 0 derecha, 1 izquierda, 2 abajo, 3 arriba (con la tabla de
; 0xCAFB), bit 4 el disparo: el espacio o el boton 1. Si no se pulsan cursores, vale la direccion del mando 1.
PALANCA2:
	xor a
	call 000d5h		; GTSTCK 0: los cursores
	and a
	jr nz,PA_DIR
	inc a
	call 000d5h		; GTSTCK 1: el mando 1
PA_DIR:
	ld e,a
	ld d,000h
	ld hl,0cafbh		; la tabla de palanca (MPDBPP)
	add hl,de
	ld c,(hl)
	push bc
	xor a
	call 000d8h		; GTTRIG 0: el espacio
	push af
	ld a,001h
	call 000d8h		; GTTRIG 1: el boton 1 del mando 1
	pop de
	or d
	pop bc
	and 010h
	or c
	ret
; PAUSA: la llama teclas_stop (MPDBPP 0xC2B8) cada vuelta. STOP o el boton 2 del mando 1 paran el juego hasta
; que se vuelve a pulsar uno de los dos.
PAUSA:
	call PA_BOTON
	ret z
	call MUS_PARA		; la musica, callada durante la pausa
PA_SUELTA:
	call PA_BOTON
	jr nz,PA_SUELTA
PA_OTRA:
	call PA_BOTON
	jr z,PA_OTRA
PA_FIN:
	call PA_BOTON
	jr nz,PA_FIN
	call MUS_SIGUE
	jp 00156h		; KILBUF
PA_BOTON:			; NZ: STOP o el boton 2 del mando 1 pulsados
	ld a,007h
	call 00141h		; SNSMAT, fila 7: STOP en el bit 4
	cpl
	and 010h
	push af
	ld a,003h
	call 000d8h		; GTTRIG 3: el boton 2 del mando 1
	pop de
	or d
	ret
; ESPERA: para las pantallas del final (fin_mal y fin_bien). Una tecla o el disparo, despues de soltarlo.
ESPERA:
	call PALANCA2
	and 010h
	jr nz,ESPERA
	call 00156h		; KILBUF
ES_MIRA:
	call 0009ch		; CHSNS: NZ si hay una tecla
	jr nz,ES_FIN
	call PALANCA2
	and 010h
	jr z,ES_MIRA
ES_FIN:
	jp 00156h
; MT_PINTA: los colores de las opciones del menu (OPCIONES, STINPR): la del nivel en 0x81 (color 8), las otras
; en 0xD1 (color 13). Cada opcion tiene sus 2 filas de caracteres, con 2 vacias entre opciones: sin choque de
; colores. La llaman el menu al montarse y MENU_TECLAS (MPDBPP) al cambiar el nivel.
MT_PINTA:
	ld hl,02910h		; el color de la fila 9, columna 2
	ld d,3			; FACIL (nivel 3) arriba ... EPICO (nivel 0) abajo
MP_OPCION:
	ld a,(NIVEL)
	cp d
	ld a,0d1h
	jr nz,MP_COLOR
	ld a,081h
MP_COLOR:
	ld e,2
MP_FILA:
	push af
	push de
	push hl
	ld bc,80		; 10 caracteres
	call 00056h		; FILVRM
	pop hl
	pop de
	pop af
	inc h
	dec e
	jr nz,MP_FILA
	inc h			; dos filas vacias
	inc h
	dec d
	jp p,MP_OPCION
	ret
; --------------------------------------------------------------------------
; TRUCOS EN EL JUEGO: F3 la musica, F4 vidas infinitas, F5 inmunidad; cada tecla los enciende y los apaga. Se ven en el
; marcador (fila 2, columnas 27-28: V e I). TECLAS_TRUCO lo llama el bucle (0xC27A) cada vuelta.
; --------------------------------------------------------------------------
	IF TRUCOS
	ELSE
	PUBLIC TECLAS_TRUCO
	ENDIF
	PUBLIC VIDA_MENOS
	PUBLIC TT_PINTA
TT_ANT:		defb 0
TT_F3:		defb 0
TT_ESTADO:	defb 0		; bit 0 vidas infinitas, bit 1 inmunidad
TT_PINTA:	defb 1		; 1: hay que escribirlos en el marcador (MENU_TECLAS lo pone al volver al menu)
	IF TRUCOS
	ELSE			; (la cinta de trucos ya es inmune y usa el sitio del marcador para la sala)
TT_TEXTO:	defb "++"
TECLAS_TRUCO:
	ld a,007h
	call 00141h		; SNSMAT, fila 7: F4 en el bit 0, F5 en el bit 1
	cpl
	and 003h
	ld hl,TT_ANT
	ld b,(hl)
	ld (hl),a
	ld c,a
	ld a,b
	cpl
	and c			; las recien pulsadas
	ld hl,TT_ESTADO
	jr z,TT_IGUAL
	xor (hl)
	ld (hl),a
	ld a,1
	ld (TT_PINTA),a
TT_IGUAL:
	push hl
	ld a,006h		; F3 (fila 6, bit 7): la musica
	call 00141h
	cpl
	and 080h
	ld hl,TT_F3
	ld b,(hl)
	ld (hl),a
	ld c,a
	ld a,b
	cpl
	and c
	jr z,TT_MUSICA
	ld hl,MUS_ON
	ld a,(hl)
	xor 1
	ld (hl),a
	call z,MUS_PARA
	call nz,MUS_SIGUE
TT_MUSICA:
	pop hl
	bit 1,(hl)		; inmunidad: Bowls sin tocado
	jr z,TT_MARCA
	ld a,(0e3adh)
	res 1,a
	ld (0e3adh),a
TT_MARCA:
	ld a,(TT_PINTA)
	and a
	ret z
	xor a
	ld (TT_PINTA),a
	ld a,(hl)
	ld hl,02b2bh		; dos espacios
	rrca
	jr nc,TT_1
	ld l,'V'
TT_1:
	rrca
	jr nc,TT_2
	ld h,'I'
TT_2:
	ld (TT_TEXTO),hl
	ld hl,022d8h		; su color: blanco sobre negro
	ld bc,16
	ld a,0f1h
	call 00056h		; FILVRM
	ld ix,TT_TEXTO
	ld de,002d8h
	ld c,2
	jp texto
	ENDIF


	IF TRUCOS
; TRUCOS (solo en la cinta de trucos, build.py trucos): lo llama el bucle (0xC27A) cada vuelta. Bowls no muere
; (se le quita el tocado), el reloj no baja, F1 la sala anterior y F2 la siguiente (de 0 a 45; Bowls entra
; donde entro en la ultima sala). El numero de sala, en el marcador (TR_NUM, MPDBPP).
	PUBLIC TR_VUELTA
TR_NUM		equ 0d932h	; en MPDBPP, detras de INIT_ARTE (build.py lo comprueba)
TR_ANT		equ 05bc9h	; las teclas de la vuelta anterior
TR_VUELTA:
	ld hl,0e3adh		; Bowls: sin tocado
	res 1,(hl)
	ld hl,0e941h		; el reloj: nunca llega al paso
	ld (hl),0ffh
	ld a,006h		; fila 6: F1 (bit 5) y F2 (bit 6)
	call 00141h
	cpl
	and 060h
	ld hl,TR_ANT
	ld b,(hl)
	ld (hl),a
	ld c,a
	ld a,b
	cpl
	and c			; las recien pulsadas
	jp z,TR_NUM
	ld b,a
	ld a,(0e911h)
	bit 5,b
	jr z,TR_MAS
	sub 1			; F1: la anterior
	jr nc,TR_PON
	ld a,45
	jr TR_PON
TR_MAS:
	inc a			; F2: la siguiente
	cp 46
	jr c,TR_PON
	xor a
TR_PON:
	ld (0e942h),a		; la sala de vuelta...
	jp 0c233h		; ...y a ella, como tras morir (empieza_vida)
	ENDIF
