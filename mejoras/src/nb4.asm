; ==========================================================================
; NUCLEAR BOWLS - MSX - NB4: coloca los ficheros y arranca el juego (0xF97F)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0f97f


; ======================================================================
; CODIGO 0xf97f..0xf9d8  (89 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== NB4: TODO A SU SITIO (DEFUSR=&HF97F) =====
; ----------------------------------------------------------------------
coloca:		; Con la RAM en las paginas 0 y 1, sube cada fichero a donde se ejecuta, borra lo que sobra y salta al juego
	di			;f97f   ; sin interrupciones: la BIOS se quita
	ld sp,0f300h		;f980   ; MEJORA: 0xF300, por encima de STINPR, que ahora llega a 0xF23F; la pila por encima de todo lo que se mueve
	in a,(0a8h)		;f983   ; las ranuras de ahora...
	push af			;f985   ; ...guardadas
	ld a,(087ffh)		;f986   ; la ranura con RAM en las paginas 0 y 1 (la busco NB3)
	out (0a8h),a		;f989   ; se pone: ahora todo es RAM
	ld hl,0c000h		;f98b   ; STINPR, donde lo dejo el BLOAD con &H3800 (0xC000)...
	ld de,0dc00h		;f98e   ; ...a 0xDC00
	ld bc,0163fh		;f991   ; MEJORA: 0x163F bytes (STINPR crece hasta 0xF23F; el cargador propio ya no hace el POKE). Antes: 0x14FF bytes: los dos ultimos del fichero no (el POKE de la linea 140 escribe aqui el 0xFF que ya hay)
	ldir		;f994   ; se copia hacia arriba
	ld hl,0b985h		;f996   ; MPDBPP, desde su ultimo byte (0xB985)...
	ld de,0da10h		;f999   ; ...a 0xDA10, de arriba abajo porque se solapa
	ld bc,03186h		;f99c   ; MEJORA: 0x3186 bytes, con el primero (0xA88B, el principio de la sala 0: sin el, la sala 0 se monta mal y el juego se cuelga). Antes: 0x3185 bytes: el primero del fichero (0x8800) no
	lddr		;f99f   ; se copia
	ld hl,03100h+04cbah	;f9a1   ; MEJORA: MOVDEC, desde su ultimo byte en 0x3100 + 0x4CBA (NB3 lo deja ahora en 0x3100,
				; detras de la musica). Antes: en 0x1200
	ld de,0a88ah		;f9a4   ; ...a 0xA88A
	ld bc,04cbbh		;f9a7   ; MEJORA: 0x4CBB bytes, el fichero entero. Antes: 0x4CBA, y su primer byte (0x5BD0, un pixel del
				; primer cuadro del rombo) se quedaba con lo que hubiera: 0x20 en la cinta original
	lddr		;f9aa   ; se copia (de arriba abajo: el destino esta encima)
	; MEJORA: la musica (el reproductor de PT3 y las canciones, musica.py) ya esta en su sitio: NB3 la deja en
	; 0x0100-0x30FF. Antes: la musica vieja se copiaba de 0x0000 a 0x2000 y 0x0000-0x1FFF se ponia a cero
	ld hl,00000h		;       ; 0x0000-0x00FF (por donde pasan los volcados a la VRAM)...
	ld de,00001h
	ld bc,000ffh
	ld (hl),000h		;       ; ...a cero
	ldir
	ld hl,03100h		;f9c4   ; y 0x3100-0x5BCF (donde estaba MOVDEC, hasta su sitio)...
	ld de,03101h		;f9c7
	ld bc,02acfh		;f9ca   ; ...0x2AD0 bytes...
	ld (hl),000h		;f9cd   ; ...a cero
	ldir		;f9cf   ; se borra
	call 0d8ech		; MEJORA: INIT_ARTE (MPDBPP): las capas de color de Bowls, de la VRAM a la RAM 0x3100
	pop af			;f9d1   ; las ranuras de antes: la BIOS y el BASIC
	out (0a8h),a		;f9d2   ; se ponen
	ei			;f9d4   ; interrupciones
	jp 0ee8bh		;f9d5   ; MEJORA: CARGA_ESPERA (STINPR): una tecla y al juego. Antes: jp 0xE980

; ----------------------------------------------------------------------
; DATOS ceros: Ceros hasta el final del fichero
;   0xf9d8..0xf9e0  (8 bytes)
	defs 0f9dbh-$,0		; MEJORA: el mismo tamano que antes (0xF97F-0xF9E2)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f9d8  ........
