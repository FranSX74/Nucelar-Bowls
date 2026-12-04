; ==========================================================================
; NUCLEAR BOWLS - MSX - NB3: la RAM de la pagina 0 y las dos copias (0x8700)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08700


; ======================================================================
; CODIGO 0x8700..0x8761  (97 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA RAM DE LA PAGINA 0 (BLOAD"cas:",R) =====
; ----------------------------------------------------------------------
busca_ram:		; Busca la ranura que da RAM en las paginas 0 y 1 a la vez, la apunta en 0x87FF y deja la de antes
	di			;8700   ; sin interrupciones: la BIOS de la pagina 0 se va a quitar
	in a,(0a8h)		;8701   ; las ranuras de ahora
	push af			;8703   ; se guardan para volver
	and 0fch		;8704   ; las paginas 2 y 3 como estan; se prueba con 0 en las 0 y 1
L_8706:
	call prueba_ranuras		;8706   ; hay RAM en la 0 y la 1 con este valor?
	jr z,apunta_ram		;8709   ; si: ya esta
	inc a			;870b   ; el siguiente: la pagina 0 cambia primero y la 1 cada cuatro
	jr L_8706		;870c   ; otra vez
prueba_ranuras:		; Pone las ranuras A y mira si hay RAM en 0x0000 y en 0x4000 (Z si en las dos)
	ld b,a			;870e   ; se guarda el valor
	out (0a8h),a		;870f   ; las ranuras de prueba
	ld hl,00000h		;8711   ; la pagina 0
	call es_ram		;8714   ; es RAM?
	ld a,b			;8717   ; el valor, para devolverlo
	ret nz			;8718   ; no: NZ
	ld hl,04000h		;8719   ; la pagina 1
	call es_ram		;871c   ; es RAM?
	ld a,b			;871f   ; el valor; Z si las dos
	ret			;8720
es_ram:		; Escribe 7 en (HL), lo lee y deja lo que habia: Z si es RAM
	ld a,007h		;8721   ; la prueba
	ld d,(hl)			;8723   ; lo que habia
	ld (hl),a			;8724   ; se escribe 7...
	ld a,(hl)			;8725   ; ...y se lee
	cp 007h		;8726   ; Z si se ha quedado
	ld (hl),d			;8728   ; lo de antes, en su sitio
	ret			;8729   ; vuelve con Z o NZ
apunta_ram:		; La ranura encontrada, en 0x87FF, y las de antes otra vez
	ld (087ffh),a		;872a   ; 0x87FF la ranura de la RAM de la pagina 0 (0x8706)
	pop af			;872d   ; las ranuras de antes
	out (0a8h),a		;872e   ; de nuevo la BIOS y el BASIC
	ei			;8730   ; interrupciones otra vez
	ret			;8731   ; vuelta al BASIC (linea 80)
copia_musica:		; USR de la linea 90: NBMUSC, de 0x8800 a 0x0000 (0x1100 bytes, el ultimo del fichero no)
	di			;8732   ; sin interrupciones: la BIOS se quita
	in a,(0a8h)		;8733   ; las ranuras de ahora...
	push af			;8735   ; ...guardadas
	ld a,(087ffh)		;8736   ; la RAM en las paginas 0 y 1
	out (0a8h),a		;8739   ; se pone
	ld hl,08800h		;873b   ; NBMUSC, donde lo deja el BLOAD
	ld de,00000h		;873e   ; a 0x0000
	ld bc,01100h		;8741   ; 0x1100 bytes
	ldir		;8744   ; se copia
	jr vuelve_basic		;8746   ; y vuelta
copia_movdec:		; USR de la linea 110: MOVDEC, de 0x8800 a 0x1200 (0x4CBB bytes)
	di			;8748   ; sin interrupciones
	in a,(0a8h)		;8749   ; las ranuras de ahora...
	push af			;874b   ; ...guardadas
	ld a,(087ffh)		;874c   ; la RAM en las paginas 0 y 1
	out (0a8h),a		;874f   ; se pone
	ld hl,08800h		;8751   ; MOVDEC, donde lo deja el BLOAD
	ld de,01200h		;8754   ; a 0x1200
	ld bc,04cbbh		;8757   ; el fichero entero
	ldir		;875a   ; se copia
vuelve_basic:		; Las ranuras de antes y vuelta al BASIC
	pop af			;875c   ; las de antes
	out (0a8h),a		;875d   ; la BIOS y el BASIC otra vez
	ei			;875f   ; interrupciones
	ret			;8760   ; vuelta al BASIC

; ----------------------------------------------------------------------
; DATOS ceros: Ceros hasta el final del fichero
;   0x8761..0x8771  (16 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8761  ................
