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
	ld sp,0f200h		;f980   ; la pila por encima de todo lo que se mueve
	in a,(0a8h)		;f983   ; las ranuras de ahora...
	push af			;f985   ; ...guardadas
	ld a,(087ffh)		;f986   ; la ranura con RAM en las paginas 0 y 1 (la busco NB3)
	out (0a8h),a		;f989   ; se pone: ahora todo es RAM
	ld hl,0c000h		;f98b   ; STINPR, donde lo dejo el BLOAD con &H3800 (0xC000)...
	ld de,0dc00h		;f98e   ; ...a 0xDC00
	ld bc,014ffh		;f991   ; 0x14FF bytes: los dos ultimos del fichero no (el POKE de la linea 140 escribe aqui el 0xFF que ya hay)
	ldir		;f994   ; se copia hacia arriba
	ld hl,0b985h		;f996   ; MPDBPP, desde su ultimo byte (0xB985)...
	ld de,0da10h		;f999   ; ...a 0xDA10, de arriba abajo porque se solapa
	ld bc,03185h		;f99c   ; 0x3185 bytes: el primero del fichero (0x8800) no
	lddr		;f99f   ; se copia
	ld hl,05ebah		;f9a1   ; MOVDEC, desde su ultimo byte en 0x1200 + 0x4CBA...
	ld de,0a88ah		;f9a4   ; ...a 0xA88A
	ld bc,04cbah		;f9a7   ; 0x4CBA bytes: su primer byte tampoco llega
	lddr		;f9aa   ; se copia
	ld hl,00000h		;f9ac   ; la musica, de 0x0000...
	ld de,02000h		;f9af   ; ...a 0x2000
	ld bc,01100h		;f9b2   ; 0x1100 bytes
	ldir		;f9b5   ; se copia
	ld hl,00000h		;f9b7   ; y 0x0000-0x1FFF...
	ld bc,01fffh		;f9ba   ; ...0x2000 bytes...
	ld de,00001h		;f9bd   ; ...a cero
	ld (hl),000h		;f9c0   ; el primero
	ldir		;f9c2   ; y los demas detras
	ld hl,03100h		;f9c4   ; y 0x3100-0x5BCF...
	ld de,03101h		;f9c7   ; ...(entre la musica y MOVDEC)...
	ld bc,02acfh		;f9ca   ; ...0x2AD0 bytes...
	ld (hl),000h		;f9cd   ; ...a cero
	ldir		;f9cf   ; se borra
	pop af			;f9d1   ; las ranuras de antes: la BIOS y el BASIC
	out (0a8h),a		;f9d2   ; se ponen
	ei			;f9d4   ; interrupciones
	jp 0e980h		;f9d5   ; al juego (STINPR)

; ----------------------------------------------------------------------
; DATOS ceros: Ceros hasta el final del fichero
;   0xf9d8..0xf9e0  (8 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f9d8  ........
