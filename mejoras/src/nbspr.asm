; ==========================================================================
; NUCLEAR BOWLS MEJORADO - NBSPR: los patrones de Bowls y SB0, a la VRAM
; ==========================================================================
; El cargador BASIC lo carga con BLOAD"cas:",R en 0x8800 (la musica ya esta en la pagina 0). Deja la imagen
; (out/imagen.bin: patrones de arte.py y SB0) en la VRAM: 2 KB en 0x3800 (patrones de sprites) y el resto en
; 0x1B80, que nadie usa durante la carga. INIT_ARTE (MPDBPP), llamado desde NB4, la pasa a la RAM 0x3100.
	include "../out/imagen.inc"
	org 08800h
	ld hl,NS_DATOS
	ld de,03800h
	ld bc,2048
	call 0005ch		; LDIRVM
	ld hl,NS_DATOS+2048
	ld de,01b80h
	ld bc,IMG_LEN-2048
	jp 0005ch		; y vuelve al BASIC
NS_DATOS:
	incbin "../out/imagen.bin"
