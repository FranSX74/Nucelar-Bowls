; ==========================================================================
; NUCLEAR BOWLS - MSX - NB2: la rutina que dice la voz (0xC52C)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c52c


; ======================================================================
; CODIGO 0xc52c..0xc550  (36 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA VOZ (BLOAD"cas:",R) =====
; ----------------------------------------------------------------------
voz:		; Dice la voz: 0x5A0 bytes desde 0xCF7A, un bit por muestra, por el bit del clic del PPI (CHGSND)
	di			;c52c   ; sin interrupciones: el tiempo entre muestras lo da el bucle
	ld hl,0cf7ah		;c52d   ; la voz, dentro de NB1
	ld bc,005a0h		;c530   ; 0x5A0 bytes (el fichero NB1 acaba 0x36 antes)
voz_byte:		; Un byte: sus 8 bits, del 7 al 0
	ld d,008h		;c533   ; 8 bits
	ld e,(hl)			;c535   ; el byte
voz_bit:		; Un bit: espera y lo pone en el altavoz
	exx			;c536   ; B del otro juego de registros: la espera
	ld b,01eh		;c537   ; 30 vueltas de djnz
espera:		; La espera entre muestras (30 x 13 ciclos)
	djnz espera		;c539   ; 30 x 13 - 5 ciclos
	exx			;c53b   ; los registros de la voz otra vez
	xor a			;c53c   ; A = 0
	rl e		;c53d   ; el bit de arriba de E...
	rla			;c53f   ; ...a A (0 o 1)
	call 00135h		;c540   ; CHGSND: el bit del clic del teclado
	dec d			;c543   ; el bit siguiente
	jp nz,voz_bit		;c544   ; voz_bit: Un bit: espera y lo pone en el altavoz
	inc hl			;c547   ; el byte siguiente
	dec bc			;c548   ; cuenta de bytes
	ld a,b			;c549
	or c			;c54a
	jp nz,voz_byte		;c54b   ; hasta los 0x5A0
	ei			;c54e   ; interrupciones otra vez
	ret			;c54f   ; vuelta al BASIC (linea 70)
