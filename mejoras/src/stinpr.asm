; ==========================================================================
; NUCLEAR BOWLS - MSX - STINPR: arranque, menu, musica y textos (en 0xDC00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dc00


; ----------------------------------------------------------------------
; DATOS rotulo_star_bowls: El rotulo STAR BOWLS del final (0xEF39): cabecera
;   de 8x13 caracteres, datos desde 0xDC02 (0xEF39 lo pinta con A = 3 en
;   0xEA40)
;   0xdc00..0xdd00  (256 bytes)
DATA_rotulo_star_bowls:
	defb 008h,00dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dc00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,078h	; dc10  ...............x
	defb 007h,0ffh,000h,000h,000h,00fh,080h,03ch,003h,09fh,0ffh,0ffh,03bh,0f3h,0ffh,07fh	; dc20  .......<....;...
	defb 0ffh,0f3h,0efh,0bfh,0b9h,0fbh,0bfh,0ffh,0ffh,0bbh,0f9h,0ffh,07fh,0ffh,0fbh,0efh	; dc30  ................
	defb 0bfh,0bbh,0fbh,0b0h,006h,007h,0bbh,01dh,0ffh,063h,000h,018h,06fh,0b1h,0bbh,003h	; dc40  .........c..o...
	defb 0b9h,0f6h,0e7h,09bh,04dh,0ffh,06bh,06ch,0cdh,06fh,0b5h,0bbh,09fh,09ch,0f6h,0ech	; dc50  ....M.kl.o......
	defb 0dbh,01dh,0ffh,067h,06dh,0edh,068h,0b5h,0b9h,0cfh,0ceh,076h,0ech,0dbh,0f9h,0ffh	; dc60  ...gm.h....v....
	defb 07eh,06dh,0edh,062h,035h,0bch,0e7h,0e7h,036h,0cch,0cbh,0fbh,0ffh,067h,06dh,0edh	; dc70  ~m.b5...6....gm.
	defb 067h,035h,0beh,073h,0f3h,0b6h,0dfh,0ebh,019h,0ffh,06bh,06ch,0cdh,06fh,0b5h,0bfh	; dc80  g5.s......kl.o..
	defb 03bh,081h,0b6h,0dfh,0e3h,05ch,0ffh,063h,066h,019h,07fh,0f5h,080h,01bh,0bfh,0b6h	; dc90  ;....\.cf.......
	defb 0d8h,07fh,04eh,0ffh,07eh,077h,0fbh,038h,0e5h,0ffh,0fbh,0bfh,036h,0dbh,07fh,06eh	; dca0  ..N.~w.8....6..n
	defb 0ffh,07ch,0f3h,0f3h,092h,04dh,0ffh,0f3h,080h,070h,0c3h,000h,060h,0ffh,001h,0f8h	; dcb0  .|...M...p..`...
	defb 007h,0c7h,01ch,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dcc0  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; dcd0  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dce0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcf0  ................

; ======================================================================
; CODIGO 0xdd00..0xdd9a  (154 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA (H.KEYI) =====
; ----------------------------------------------------------------------
; MEJORA. La musica en PT3 (src/pt3.asm, en la RAM de la pagina 0: musica.py). Antes aqui: el reproductor de la
; cancion del menu, de dos canales.
	include "../out/musica.inc"
	PUBLIC MUS_PARA
	PUBLIC MUS_SIGUE
	PUBLIC MUS_ON
	PUBLIC MU_EMPIEZA
	PUBLIC PT_CANTAS
musica:		; En cada interrupcion (H.KEYI = call 0xDD00): un tick del PT3, con la RAM en la pagina 0
	push hl			;dd00
	push bc
	push de
	push af
	push ix
	push iy
	call RAM01		; la RAM en las paginas 0 y 1 (tambien la subranura: la sub-ROM puede estar en la 0)
	push bc
	push af
	call PT_FRAME
	pop af
	pop bc
	call RAM_VUELVE		; las ranuras de antes
	pop iy
	pop ix
	pop af
	pop de
	pop bc
	pop hl
	ret
MUS_MENU:		; la cancion del menu (y la de las pantallas del final), una vez
	ld c,0
	jr MU_EMPIEZA
MUS_JUEGO:		; las de la partida, una detras de otra; sin musica (F3), preparadas pero calladas
	ld c,1
MU_EMPIEZA:
	di
	ld a,0c9h
	ld (0fd9ah),a
	push bc			; C: menu o partida
	ld a,(0002bh)		; la BIOS: bit 7 = 50 Hz
	push af
	call RAM01
	pop de			; D: el byte de la BIOS
	pop hl			; L: menu o partida (RAM01 deja en C las subranuras)
	push hl
	push bc
	push af
	ld b,d
	ld c,l
	call PT_START
	pop af
	pop bc
	call RAM_VUELVE
	pop bc
	ld a,1
	ld (0f086h),a		; como empieza_musica: el camion se vuelca una vez
	dec c
	jr nz,MU_ENGANCHA	; la del menu, siempre
	ld a,(MUS_ON)
	and a
	jr z,MUS_PARA
MU_ENGANCHA:
	ld hl,0dd00h		; H.KEYI = call 0xDD00
	ld (0fd9bh),hl
	ld a,0cdh
	ld (0fd9ah),a
	ei
	ret
MUS_PARA:		; H.KEYI = ret y los tres volumenes a cero (la pausa, F3)
	di
	ld a,0c9h
	ld (0fd9ah),a
	ld a,8
MP_VOL:
	out (0a0h),a
	ld b,a
	xor a
	out (0a1h),a
	ld a,b
	inc a
	cp 11
	jr nz,MP_VOL
	ei
	ret
MUS_SIGUE:		; tras la pausa o F3: la musica de la partida otra vez, si esta encendida
	ld a,(MUS_ON)
	and a
	ret z
	di
	jr MU_ENGANCHA
MUS_ON:		defb 1		; F3 la apaga y la enciende
	defs 0dd9ah-$,0

; ----------------------------------------------------------------------
; DATOS vars_musica: La musica: puntero de cada canal y cuadros que le quedan
;   a cada nota
;   0xdd9a..0xdda0  (6 bytes)
DATA_vars_musica:
	defb 000h,020h,000h,02ah,005h,005h	; dd9a

; ----------------------------------------------------------------------
; DATOS libre_dda0: Ceros (y unos restos de 00 00 FF FF)
;   0xdda0..0xe32b  (1419 bytes)
DATA_libre_dda0:		; MEJORA: el hueco libre, con el codigo nuevo
MENU_TECLAS	equ 0d960h	; MEJORA: en MPDBPP (build.py lo comprueba)
	include "nuevo.asm"
	defs 0e32bh-$,0		; lo que sobra del hueco

; ----------------------------------------------------------------------
; DATOS vars_iniciales: Las variables de una partida nueva, que 0xC200 copia a
;   0xE93B: vidas, tiempo, sala de salida, ascensor, vagoneta, balas,
;   inventario y los 16 objetos (sala, Y, X)
;   0xe32b..0xe370  (69 bytes)
DATA_vars_iniciales:
	defb 005h,031h,02bh,033h,031h,001h,001h,010h	; e32b  .1+31...
	defb 002h,058h,05ch,027h,005h,000h,000h,000h	; e333  .X\'....
	defb 000h,000h,0ffh,0ffh,0ffh,013h,00ah,01ah	; e33b  ........
	defb 019h,007h,003h,024h,007h,008h,02dh,006h	; e343  ...$..-.
	defb 01ch,022h,00eh,012h,014h,010h,01ah,0ffh	; e34b  ."......
	defb 00dh,010h,005h,00fh,011h,026h,009h,01ch	; e353  .....&..
	defb 025h,010h,002h,016h,00bh,01ch,00ah,007h	; e35b  %.......
	defb 01ch,006h,002h,01bh,017h,00ah,003h,020h	; e363  ....... 
	defb 008h,019h,012h,00bh,019h	; e36b

; ----------------------------------------------------------------------
; DATOS ficha_bowls: Las fichas de Bowls: la de partida nueva (0xE370), la de
;   vuelta tras morir (0xE380) y la de la entrada en la sala (0xE390)
;   0xe370..0xe3a0  (48 bytes)
DATA_ficha_bowls:
	defb 000h,061h,070h,000h,000h,002h,000h,0e5h	; e370  .ap.....
	defb 003h,003h,000h,004h,000h,081h,000h,000h	; e378  ........
	defb 000h,0ech,070h,0fdh,000h,005h,000h,0e5h	; e380  ..p.....
	defb 003h,003h,000h,004h,000h,080h,000h,000h	; e388  ........
	defb 000h,0ech,070h,0fdh,000h,005h,000h,0e5h	; e390  ..p.....
	defb 003h,003h,000h,004h,000h,080h,000h,000h	; e398  ........

; ----------------------------------------------------------------------
; DATOS objetos: Las fichas de los objetos de la sala, 16 bytes cada una; 0xFF
;   acaba
;   0xe3a0..0xe448  (168 bytes)
DATA_objetos:
	defb 000h,061h,070h,000h,000h,002h,000h,0e5h	; e3a0  .ap.....
	defb 003h,003h,000h,004h,000h,081h,000h,000h	; e3a8  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; e3b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e400  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e408  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e410  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e418  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e420  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e428  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e430  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e438  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e440  ........

; ----------------------------------------------------------------------
; DATOS vecinos: Las salas vecinas de cada sala (4 bytes: izquierda, derecha,
;   arriba, abajo), de la 0 a la 45 (0xCBD1)
;   0xe448..0xe500  (184 bytes)
DATA_vecinos:
	defb 000h,000h,000h,000h	; e448
	defb 000h,002h,000h,006h	; e44c
	defb 001h,003h,000h,007h	; e450
	defb 002h,004h,000h,008h	; e454
	defb 003h,005h,000h,009h	; e458
	defb 004h,000h,000h,00ah	; e45c
	defb 000h,007h,001h,00bh	; e460
	defb 006h,008h,002h,00ch	; e464
	defb 007h,009h,003h,00dh	; e468
	defb 008h,00ah,004h,00eh	; e46c
	defb 009h,000h,005h,00fh	; e470
	defb 000h,00ch,006h,013h	; e474
	defb 00bh,00dh,007h,014h	; e478
	defb 00ch,00eh,008h,015h	; e47c
	defb 00dh,00fh,009h,016h	; e480
	defb 00eh,000h,00ah,017h	; e484
	defb 000h,011h,000h,019h	; e488
	defb 010h,012h,000h,01ah	; e48c
	defb 011h,013h,000h,01bh	; e490
	defb 012h,014h,00bh,01ch	; e494
	defb 013h,015h,00ch,01dh	; e498
	defb 014h,016h,00dh,01eh	; e49c
	defb 015h,017h,00eh,01fh	; e4a0
	defb 016h,018h,00fh,020h	; e4a4
	defb 017h,000h,000h,000h	; e4a8
	defb 000h,01ah,010h,021h	; e4ac
	defb 019h,01bh,011h,022h	; e4b0
	defb 01ah,01ch,012h,000h	; e4b4
	defb 01bh,01dh,013h,023h	; e4b8
	defb 01ch,01eh,014h,024h	; e4bc
	defb 01dh,01fh,015h,025h	; e4c0
	defb 01eh,020h,016h,026h	; e4c4
	defb 01fh,000h,017h,000h	; e4c8
	defb 000h,022h,019h,000h	; e4cc
	defb 021h,000h,01ah,027h	; e4d0
	defb 000h,024h,01ch,029h	; e4d4
	defb 023h,025h,01dh,000h	; e4d8
	defb 024h,026h,01eh,000h	; e4dc
	defb 025h,000h,01fh,02ah	; e4e0
	defb 000h,028h,022h,000h	; e4e4
	defb 027h,029h,000h,000h	; e4e8
	defb 028h,000h,023h,000h	; e4ec
	defb 000h,02bh,026h,02ch	; e4f0
	defb 02ah,000h,000h,02dh	; e4f4
	defb 000h,02dh,02ah,000h	; e4f8
	defb 02ch,000h,02bh,000h	; e4fc

; ----------------------------------------------------------------------
; DATOS lista_dibujo: La lista de lo que hay que dibujar en el cuadro (0xE900
;   apunta al final)
;   0xe500..0xe800  (768 bytes)
DATA_lista_dibujo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e550  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e560  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e570  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e590  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e600  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e610  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e620  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e630  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e640  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e650  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e660  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e670  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e680  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e690  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e700  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e710  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e720  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e730  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e740  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e750  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e760  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e770  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7f0  ................

; ----------------------------------------------------------------------
; DATOS inversion: Cada byte con sus bits al reves: los sprites mirando a la
;   izquierda
;   0xe800..0xe900  (256 bytes)
DATA_inversion:
	defb 000h,080h,040h,0c0h,020h,0a0h,060h,0e0h,010h,090h,050h,0d0h,030h,0b0h,070h,0f0h	; e800  ..@. .`...P.0.p.
	defb 008h,088h,048h,0c8h,028h,0a8h,068h,0e8h,018h,098h,058h,0d8h,038h,0b8h,078h,0f8h	; e810  ..H.(.h...X.8.x.
	defb 004h,084h,044h,0c4h,024h,0a4h,064h,0e4h,014h,094h,054h,0d4h,034h,0b4h,074h,0f4h	; e820  ..D.$.d...T.4.t.
	defb 00ch,08ch,04ch,0cch,02ch,0ach,06ch,0ech,01ch,09ch,05ch,0dch,03ch,0bch,07ch,0fch	; e830  ..L.,.l...\.<.|.
	defb 002h,082h,042h,0c2h,022h,0a2h,062h,0e2h,012h,092h,052h,0d2h,032h,0b2h,072h,0f2h	; e840  ..B.".b...R.2.r.
	defb 00ah,08ah,04ah,0cah,02ah,0aah,06ah,0eah,01ah,09ah,05ah,0dah,03ah,0bah,07ah,0fah	; e850  ..J.*.j...Z.:.z.
	defb 006h,086h,046h,0c6h,026h,0a6h,066h,0e6h,016h,096h,056h,0d6h,036h,0b6h,076h,0f6h	; e860  ..F.&.f...V.6.v.
	defb 00eh,08eh,04eh,0ceh,02eh,0aeh,06eh,0eeh,01eh,09eh,05eh,0deh,03eh,0beh,07eh,0feh	; e870  ..N...n...^.>.~.
	defb 001h,081h,041h,0c1h,021h,0a1h,061h,0e1h,011h,091h,051h,0d1h,031h,0b1h,071h,0f1h	; e880  ..A.!.a...Q.1.q.
	defb 009h,089h,049h,0c9h,029h,0a9h,069h,0e9h,019h,099h,059h,0d9h,039h,0b9h,079h,0f9h	; e890  ..I.).i...Y.9.y.
	defb 005h,085h,045h,0c5h,025h,0a5h,065h,0e5h,015h,095h,055h,0d5h,035h,0b5h,075h,0f5h	; e8a0  ..E.%.e...U.5.u.
	defb 00dh,08dh,04dh,0cdh,02dh,0adh,06dh,0edh,01dh,09dh,05dh,0ddh,03dh,0bdh,07dh,0fdh	; e8b0  ..M.-.m...].=.}.
	defb 003h,083h,043h,0c3h,023h,0a3h,063h,0e3h,013h,093h,053h,0d3h,033h,0b3h,073h,0f3h	; e8c0  ..C.#.c...S.3.s.
	defb 00bh,08bh,04bh,0cbh,02bh,0abh,06bh,0ebh,01bh,09bh,05bh,0dbh,03bh,0bbh,07bh,0fbh	; e8d0  ..K.+.k...[.;.{.
	defb 007h,087h,047h,0c7h,027h,0a7h,067h,0e7h,017h,097h,057h,0d7h,037h,0b7h,077h,0f7h	; e8e0  ..G.'.g...W.7.w.
	defb 00fh,08fh,04fh,0cfh,02fh,0afh,06fh,0efh,01fh,09fh,05fh,0dfh,03fh,0bfh,07fh,0ffh	; e8f0  ..O./.o..._.?...

; ----------------------------------------------------------------------
; DATOS vars: Variables del juego
;   0xe900..0xe980  (128 bytes)
DATA_vars:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e900  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e910  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e920  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e930  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e940  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e950  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e960  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e970  ................

; ======================================================================
; CODIGO 0xe980..0xe9bc  (60 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE =====
; ----------------------------------------------------------------------
arranque:		; Entrada desde NB4: busca la RAM de las paginas 0 y 1, deja solo la pagina 1 con RAM y monta el menu
	di			;e980   ; sin interrupciones
	ld sp,0f300h		;e981   ; la pila
	in a,(0a8h)		;e984   ; las ranuras de ahora (la BIOS en la 0 y el BASIC en la 1)
	push af			;e986   ; se guardan
	and 0f0h		;e987   ; se prueba desde 0 en las paginas 0 y 1
L_E989:
	call prueba_ranuras		;e989   ; prueba_ranuras: Como 0x870E de NB3: Z si con A hay RAM en 0x0000 y en 0x4000
	jr z,guarda_ranura		;e98c   ; encontrada
	inc a			;e98e   ; la siguiente
	jr L_E989		;e98f
prueba_ranuras:		; Como 0x870E de NB3: Z si con A hay RAM en 0x0000 y en 0x4000
	ld b,a			;e991   ; se guarda el valor
	out (0a8h),a		;e992   ; las ranuras de prueba
	ld hl,00000h		;e994   ; la pagina 0
	call es_ram		;e997   ; es RAM?
	ld a,b			;e99a
	ret nz			;e99b   ; no
	ld hl,04000h		;e99c   ; la pagina 1
	call es_ram		;e99f   ; es RAM?
	ld a,b			;e9a2
	ret			;e9a3
es_ram:		; Como 0x8721: Z si (HL) es RAM
	ld a,007h		;e9a4   ; la prueba
	ld d,(hl)			;e9a6   ; lo que habia
	ld (hl),a			;e9a7   ; se escribe 7...
	ld a,(hl)			;e9a8   ; ...y se lee
	cp 007h		;e9a9   ; Z si se ha quedado: RAM
	ld (hl),d			;e9ab   ; lo de antes en su sitio
	ret			;e9ac   ; vuelve con Z o NZ
guarda_ranura:		; La ranura de la RAM se apunta en 0xE9BC; la pagina 1 se queda con RAM y la 0 con la BIOS
	ld (0e9bch),a		;e9ad   ; la ranura de las paginas 0 y 1
	and 00ch		;e9b0   ; solo la de la pagina 1
	ld b,a			;e9b2
	pop af			;e9b3   ; las de antes...
	and 0f3h		;e9b4   ; ...sin la pagina 1...
	or b			;e9b6   ; ...con la RAM en la 1
	out (0a8h),a		;e9b7   ; la BIOS en la 0 y la RAM en la 1
	ei			;e9b9
	jr $+3		;e9ba   ; salta el byte de la variable

; ----------------------------------------------------------------------
; DATOS ranura_ram: La ranura de la RAM (0xE9AD); entre el arranque y el
;   bucle, la otra
;   0xe9bc..0xe9bd  (1 bytes)
DATA_ranura_ram:
	defb 000h	; e9bc

; ======================================================================
; CODIGO 0xe9bd..0xeab9  (252 bytes)
; ======================================================================


menu:		; El menu: pantalla, dibujos, textos y la musica, y espera 1, 2 o 0
	ld hl,0fcabh		;e9bd   ; CAPST = 1: mayusculas
	ld (hl),001h		;e9c0
	di			;e9c2
	call calla		;e9c3   ; la musica callada y el PSG a cero
	ei			;e9c6
	ld hl,04000h		;e9c7   ; el bufer de la pantalla (0x4000-0x5BCE) a cero
	ld de,04001h		;e9ca
	ld bc,01bceh		;e9cd
	ld (hl),000h		;e9d0
	ldir		;e9d2
	ld a,00fh		;e9d4   ; color 15 (blanco)...
	ld (0f3e9h),a		;e9d6   ; 0xF3E9 FORCLR
	ld a,001h		;e9d9   ; ...sobre negro, borde negro
	ld (0f3eah),a		;e9db   ; 0xF3EA BAKCLR
	ld (0f3ebh),a		;e9de   ; 0xF3EB BDRCLR
	ld a,002h		;e9e1   ; SCREEN 2
	call 0005fh		;e9e3   ; CHGMOD
	call 00041h		;e9e6   ; la pantalla apagada mientras se monta
	ld a,01bh		;e9e9   ; el primer tercio en 0x1B (negro sobre amarillo claro): el camion
	ld hl,02000h		;e9eb
	ld bc,00800h		;e9ee   ; 0x800 bytes de color
	call 00056h		;e9f1
	ld a,0f1h		;e9f4   ; los otros dos tercios en blanco sobre negro
	ld hl,02800h		;e9f6
	ld bc,01000h		;e9f9
	call 00056h		;e9fc
	call MT_PINTA		;e9ff   ; MEJORA: los colores de las opciones (alto.asm). Antes: tres franjas de color
	defs 0ea11h-$,0
	ld a,009h		;ea11   ; el camion: del dibujo 0xB553 al bufer...
	ld ix,0b553h		;ea13
	ld hl,0b555h		;ea17
	ld de,04003h		;ea1a
	call copia_camion		;ea1d   ; ...(0xEDA0)
	call OPCIONES		;ea20   ; MEJORA: las opciones grandes (0xBC98), 2 filas cada una. Antes: pinta_dibujo de 0xBC95 en 0x0914
	defs 0ea2fh-$,0
	ld ix,0b2d1h		;ea2f   ; el diablo (0xB2D1)...
	ld hl,0b2d3h		;ea33
	ld de,011b0h		;ea36   ; MEJORA: en la VRAM 0x11B0 (fila 17, columna 22: abajo a la derecha). Antes: 0x1008
	ld a,009h		;ea39   ; como el original: el dibujo ocupa 7 filas de la pantalla (16-22, ahora 17-23)
	call DIABLO		;ea3b   ; MEJORA: pinta_dibujo y repone los nombres que pisa (alto.asm)
	jr $+124		;ea3e   ; sigue en 0xEABA
pinta_dibujo:		; Un dibujo de B filas de C caracteres (8 bytes cada uno) de HL a la VRAM DE, columna a columna
	ld b,(ix+000h)		;ea40   ; filas
	ld c,(ix+001h)		;ea43   ; caracteres por fila
	dec a			;ea46
	ld (0eab9h),a		;ea47   ; cuantas veces mas
	jr z,fin_dibujo		;ea4a
dibujo_byte:		; Un byte del dibujo a la VRAM y el siguiente 8 bytes mas alla (la fila de abajo del caracter)
	ld a,(hl)			;ea4c
	ex de,hl			;ea4d
	call 0004dh		;ea4e   ; WRTVRM
	ex de,hl			;ea51
	inc hl			;ea52
	inc de			;ea53   ; ocho bytes mas
	inc de			;ea54
	inc de			;ea55
	inc de			;ea56
	inc de			;ea57
	inc de			;ea58
	inc de			;ea59
	inc de			;ea5a
	dec c			;ea5b   ; el siguiente
	jr nz,dibujo_byte		;ea5c
	djnz dibujo_linea		;ea5e   ; la fila siguiente
	push hl			;ea60
	ex de,hl			;ea61
	push hl			;ea62
	ld hl,00000h		;ea63   ; vuelve al principio de la fila, una fila de caracteres mas abajo
	ld a,(ix+001h)		;ea66
	sla a		;ea69
	sla a		;ea6b
	sla a		;ea6d
	ld e,a			;ea6f
	ld d,000h		;ea70
	scf			;ea72
	ccf			;ea73
	sbc hl,de		;ea74
	ld e,l			;ea76
	ld d,h			;ea77
	pop hl			;ea78
	xor a			;ea79
	add hl,de			;ea7a
	ex de,hl			;ea7b
	pop hl			;ea7c
	ld a,(0eab9h)		;ea7d
	jr pinta_dibujo		;ea80
dibujo_linea:		; La linea siguiente del caracter
	push hl			;ea82   ; se guarda el puntero
	ex de,hl			;ea83
	ld d,000h		;ea84   ; el ancho del dibujo...
	ld e,(ix+001h)		;ea86
	sla e		;ea89   ; ...x 8
	sla e		;ea8b
	sla e		;ea8d
	xor a			;ea8f   ; sin acarreo
	sbc hl,de		;ea90   ; vuelta al principio de la fila
	ex de,hl			;ea92
	pop hl			;ea93
	call siguiente_vram		;ea94   ; y una linea mas abajo
	jr dibujo_otra		;ea97   ; sigue con el ancho entero
siguiente_vram:		; El byte siguiente en el orden de SCREEN 2: al pasar de 8 lineas, al caracter de abajo
	push af			;ea99
	push hl			;ea9a
	inc de			;ea9b
	scf			;ea9c
	ccf			;ea9d
	ld a,e			;ea9e   ; la linea dentro del caracter
	srl a		;ea9f
	jr c,L_EAB0		;eaa1
	srl a		;eaa3
	jr c,L_EAB0		;eaa5
	srl a		;eaa7
	jr c,L_EAB0		;eaa9
	ld hl,000f8h		;eaab   ; al caracter de abajo: 0xF8 mas
	add hl,de			;eaae
	ex de,hl			;eaaf
L_EAB0:
	pop hl			;eab0
	pop af			;eab1
	ret			;eab2
dibujo_otra:		; Otra linea con el ancho entero
	ld c,(ix+001h)		;eab3
	jr dibujo_byte		;eab6
fin_dibujo:		; Ya esta
	ret			;eab8

; ----------------------------------------------------------------------
; DATOS cuenta_filas: Contador de 0xEA40
;   0xeab9..0xeaba  (1 bytes)
DATA_cuenta_filas:
	defb 000h	; eab9

; ======================================================================
; CODIGO 0xeaba..0xec68  (430 bytes)
; ======================================================================


colores_menu:		; Los colores del menu: franjas, recuadros y los textos de los autores
	ld a,091h		;eaba   ; 0x91 (rojo sobre negro)
	ld hl,031b0h		;eabc   ; MEJORA: desde 0x31B0 (el diablo en la fila 17, columna 22). Antes: 0x3008
	ld bc,00750h		;eabf   ; MEJORA: 7 filas de 0x50 bytes. Antes: 8 de 0x58
L_EAC2:
	call 0004dh		;eac2   ; WRTVRM
	inc hl			;eac5
	dec c			;eac6
	jr nz,L_EAC2		;eac7
	djnz L_EACD		;eac9
	jr L_EAD5		;eacb
L_EACD:
	ld de,000b0h		;eacd   ; la fila siguiente (MEJORA: antes 0xA8)
	add hl,de			;ead0
	ld c,050h		;ead1   ; MEJORA: antes 0x58
	jr L_EAC2		;ead3
L_EAD5:
	ld a,0b1h		;ead5   ; 0xB1 (amarillo sobre negro)
	ld hl,031b0h		;ead7   ; MEJORA: antes 0x3008
	ld b,018h		;eada
L_EADC:
	call 0004dh		;eadc   ; WRTVRM
	inc hl			;eadf   ; el siguiente
	djnz L_EADC		;eae0   ; 24 bytes
	ld de,000e8h		;eae2   ; la fila de abajo
	add hl,de			;eae5
	ld b,018h		;eae6   ; otros 24
L_EAE8:
	call 0004dh		;eae8   ; WRTVRM
	inc hl			;eaeb   ; el siguiente
	djnz L_EAE8		;eaec   ; 24 bytes
	ld de,000f0h		;eaee   ; la fila de abajo
	add hl,de			;eaf1
	ld b,008h		;eaf2   ; 8 bytes
	push hl			;eaf4
L_EAF5:
	call 0004dh		;eaf5
	inc hl			;eaf8
	djnz L_EAF5		;eaf9
	pop hl			;eafb
	ld b,008h		;eafc
L_EAFE:
	call 0004dh		;eafe
	inc hl			;eb01
	djnz L_EAFE		;eb02
	ld hl,036a8h		;eb04   ; 0xB1 debajo del diablo. MEJORA: antes 0x3500
	ld a,0b1h		;eb07
	ld b,058h		;eb09
L_EB0B:
	call 0004dh		;eb0b   ; WRTVRM
	inc hl			;eb0e   ; el siguiente
	djnz L_EB0B		;eb0f   ; 0x58 bytes
	ld a,071h		;eb11   ; 0x71 (cian sobre negro): SOFTWARE ESPANOL
	ld hl,037b8h		;eb13   ; MEJORA: antes 0x3610
	ld b,048h		;eb16   ; MEJORA: 9 caracteres. Antes: 0x58
L_EB18:
	call 0004dh		;eb18   ; WRTVRM
	inc hl			;eb1b   ; el siguiente
	djnz L_EB18		;eb1c   ; 0x58 bytes
	call CREDITOS		;eb1e   ; MEJORA: los creditos nuevos, a la derecha. Antes: PROGRAMADO POR... y VERSION MSX...
	jr MENU_MUSICA		; MEJORA: salta RAM01 y RAM_VUELVE
; MEJORA. RAM01: la RAM de las paginas 0 y 1 (0xE9BC) para la musica. Si la ranura de la pagina 3 (la RAM) esta
; expandida, las subranuras de las paginas 0 y 1 pasan a la de la pagina 3: dentro de una llamada a la sub-ROM
; (CLRSPR, CHGMOD en MSX2) la de la pagina 0 es la de la sub-ROM. Sale con B = el 0xA8 de antes, C = las
; subranuras de antes y el acarreo si las ha cambiado. Cambia DE y HL.
RAM01:
	in a,(0a8h)
	ld b,a
	rlca
	rlca
	and 3			; la ranura de la pagina 3
	ld e,a
	ld d,0
	ld hl,0fcc1h		; EXPTBL: expandida?
	add hl,de
	ld a,(hl)
	rla
	jr nc,R01_A8
	ld a,(0ffffh)
	cpl
	ld c,a			; las subranuras de ahora
	and 0c0h		; la de la pagina 3...
	rlca
	rlca
	ld e,a
	add a,a
	add a,a
	or e			; ...en la 0 y la 1
	ld e,a
	ld a,c
	and 0f0h
	or e
	ld (0ffffh),a
	scf
R01_A8:
	ld a,(0e9bch)
	out (0a8h),a
	ret
; RAM_VUELVE: deja lo que RAM01 cambio (B, C y el acarreo de RAM01)
RAM_VUELVE:
	jr nc,RV_A8
	ld a,c
	ld (0ffffh),a
RV_A8:
	ld a,b
	out (0a8h),a
	ret
	defs 0eb6ah-$,0
MENU_MUSICA:
	push hl			;eb6a
	call MUS_MENU		;eb6b   ; MEJORA: la musica del menu en PT3. Antes: H.KEYI y los punteros de los dos canales
	defs 0eb8ah-$,0
	pop hl			;eb8a
menu_espera:		; MEJORA: arriba y abajo eligen el nivel y el disparo empieza la partida (MENU_TECLAS, MPDBPP).
			; Antes: esperaba 1 (teclado), 2 (mando) o 0 (jugar) en la fila 0 del teclado
	call 00044h		;eb8b   ; la pantalla encendida
	call MENU_TECLAS	;eb8e   ; Z: a jugar
	jp z,juega		;eb91
	call menu_musica	;eb94   ; la musica: cuando acaba, vuelve a empezar
	jr menu_espera		;eb97
; MEJORA. OPCIONES: las opciones grandes (MPDBPP 0xBC98, de letras.py): 4 palabras de 2 filas de 10 caracteres
; (8 bytes por caracter), en las filas 9-10, 13-14, 17-18 y 21-22, desde la columna 2. Sin color: MT_PINTA.
OPCIONES:
	ld hl,0bc98h
	ld de,00910h		; fila 9, columna 2
	ld b,8
OP_FILA:
	push bc
	push de
	ld bc,80
	push bc
	push hl
	call 0005ch		; LDIRVM
	pop hl
	pop bc
	add hl,bc
	pop de
	pop bc
	inc d			; la fila siguiente...
	bit 0,b
	jr z,OP_SIGUE
	inc d			; ...y tras la segunda fila de una palabra, dos mas abajo
	inc d
OP_SIGUE:
	djnz OP_FILA
	ret
; MEJORA. CREDITOS: los creditos a la derecha (columnas 14-31, filas 9-15) y (C)1986 en la fila 23, junto al
; diablo. SPECTRUM y sus autores en color 13; MSX y los suyos en color 4.
CREDITOS:
	ld hl,02970h		; el color de la fila 9, columna 14
	ld b,7
CR_COLOR:
	push bc
	push hl
	ld a,b
	cp 4
	ld a,0d1h		; filas 9-12: color 13
	jr nc,CR_PON
	ld a,041h		; filas 13-15: color 4
CR_PON:
	ld bc,144		; columnas 14-31
	call 00056h		; FILVRM
	pop hl
	pop bc
	inc h
	djnz CR_COLOR
	ld hl,03788h		; (C)1986: fila 23, columna 17
	ld bc,40
	ld a,0d1h
	call 00056h
	ld ix,DATA_texto_ED0A	; los textos: VRAM, letras y las letras
CR_TEXTO:
	ld e,(ix+000h)
	ld d,(ix+001h)
	ld a,d
	or e
	ret z
	ld c,(ix+002h)
	inc ix
	inc ix
	inc ix
	call texto		; deja IX detras del texto
	jr CR_TEXTO
; DIABLO: el diablo del menu, ahora en la fila 17, columna 22 (0x11B0). pinta_dibujo pinta 7 filas con A = 9,
; pero su ultima pasada escribe una linea mas abajo: con el diablo en las filas 17-23 cae en la tabla de nombres
; (0x18B0, 0x18B8 ... 0x18F8, la fila 5 de la pantalla). Aqui se reponen esos 10 nombres (en SCREEN 2, nombre = posicion).
DIABLO:
	call pinta_dibujo
	ld hl,018b0h
	ld b,10
DI_NOMBRE:
	ld a,l
	call 0004dh		; WRTVRM
	ld a,l
	add a,8
	ld l,a
	djnz DI_NOMBRE
	ret
; VIDA_MENOS: sustituye a la vida menos de 0xC94F (MPDBPP). Con vidas infinitas, la vida no se resta.
VIDA_MENOS:
	ld a,(TT_ESTADO)
	rrca
	jp c,0c233h		; empieza_vida
	ld hl,0e93bh
	dec (hl)
	jp nz,0c233h		; quedan: otra vida
	jp 0d7cdh		; fin_partida
	defs 0ec26h-$,0		; lo que sobra (eran elige_teclado y elige_mando)
pinta_bytes:		; A-1 grupos de 8 bytes de HL a la VRAM DE, en el orden de SCREEN 2
	ld bc,00801h		;ec26   ; 8 bytes, C = 1
	dec a			;ec29   ; una vez menos
	ld (0ed7bh),a		;ec2a
	ret z			;ec2d   ; ya esta
L_EC2E:
	ld a,(hl)			;ec2e   ; el byte...
	ex de,hl			;ec2f
	call 0004dh		;ec30   ; ...a la VRAM
	ex de,hl			;ec33
	inc hl			;ec34   ; el siguiente
	call siguiente_vram		;ec35   ; el byte siguiente en el orden de SCREEN 2
	djnz L_EC2E		;ec38   ; 8 bytes
	ld a,(0ed7bh)		;ec3a   ; cuantas quedan
	jr pinta_bytes		;ec3d   ; otra
texto:		; Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra)
	ld a,(ix+000h)		;ec3f   ; la letra
letra:		; La letra A de la fuente, sus 8 bytes, a la VRAM
	ld iy,0bed9h		;ec42   ; la fuente
L_EC46:
	cp 000h		;ec46
	jr z,L_EC53		;ec48
	ld b,008h		;ec4a   ; 8 bytes por letra: avanza la letra
L_EC4C:
	inc iy		;ec4c
	djnz L_EC4C		;ec4e
	dec a			;ec50
	jr L_EC46		;ec51
L_EC53:
	ex de,hl			;ec53   ; sus 8 bytes...
	ld b,008h		;ec54
L_EC56:
	ld a,(iy+000h)		;ec56
	call 0004dh		;ec59   ; ...a la VRAM
	inc iy		;ec5c
	inc hl			;ec5e
	djnz L_EC56		;ec5f
	dec c			;ec61   ; una letra menos
	inc ix		;ec62   ; la siguiente
	ex de,hl			;ec64
	jr nz,texto		;ec65
	ret			;ec67

; ----------------------------------------------------------------------
; DATOS sin_llamar_ec68: Una rutina que nadie llama: 8 bytes de HL a la VRAM
;   en DE (como la de 0xC835)
;   0xec68..0xec75  (13 bytes)
DATA_sin_llamar_ec68:
	defb 006h,008h,07eh,0ebh,0cdh,04dh,000h,0ebh,023h,013h,010h,0f6h,0c9h	; ec68  ..~..M..#....

; ----------------------------------------------------------------------
; DATOS sobra_ec75: Restos
;   0xec75..0xec80  (11 bytes)
DATA_sobra_ec75:
	defb 000h,000h,000h,007h,0e9h,000h,000h,076h,010h,0fdh,0c9h	; ec75  .......v...

; ======================================================================
; CODIGO 0xec80..0xed0a  (138 bytes)
; ======================================================================


menu_musica:		; Llamada en cada vuelta del menu: va a 0xF064
	nop			;ec80
	jp sigue_musica		;ec81   ; sigue_musica: Si la musica del menu se ha acabado (H.KEYI = ret), el camion se mueve
desplaza_bufer:		; Desplaza el bufer un bit a la izquierda, 64 filas de 32 bytes, y lo vuelca (el camion se mueve)
	ld b,040h		;ec84
L_EC86:
	push bc			;ec86
	push hl			;ec87
	pop ix		;ec88   ; la ficha en HL
	ld a,(ix-01fh)		;ec8a   ; el bit que entra por la derecha: el de la izquierda de la fila
	rlca			;ec8d
	ld b,020h		;ec8e
L_EC90:
	rl (hl)		;ec90   ; cada byte de la fila, de derecha a izquierda
	dec hl			;ec92
	djnz L_EC90		;ec93
	pop bc			;ec95
	djnz L_EC86		;ec96
vuelca_camion:		; Las 8 columnas de caracteres del bufer (desde 0x4000) a la VRAM 0
	ld hl,04000h		;ec98   ; el bufer desde 0x4000
	ld de,00000h		;ec9b   ; a la VRAM 0
	ld ix,00000h		;ec9e
	ld a,008h		;eca2   ; 8 columnas
	call vuelca_columnas		;eca4   ; al orden de SCREEN 2 y a la VRAM
	ret			;eca7   ; ya esta
vuelca_columnas:		; B columnas del bufer HL (filas de 32 bytes) al orden de SCREEN 2, pasando por la RAM de la pagina 0 en DE (256 bytes), y a la VRAM IX
			; MEJORA: columna a columna, con las interrupciones cortadas solo en cada una (unos 30.000 ciclos). Antes:
			; cortadas en todas (con 8 columnas, unos 3 cuadros), y la musica perdia la mitad de los ticks en el menu
	ld b,a			;eca8   ; las columnas
VC_COL:
	push bc
	in a,(0a8h)		; las ranuras de ahora
	push af
	ld a,(0e9bch)		; la RAM en la pagina 0...
	di			; ...sin interrupciones
	out (0a8h),a
	push de			; el principio de la columna en la RAM
	ld c,008h		; 8 lineas
VC_LIN:
	push de
	ld b,020h		; 32 filas
VC_BYTE:
	ld a,(hl)		; un byte del bufer...
	ld (de),a		; ...en la RAM, en el orden de SCREEN 2
	ld a,e			; 8 bytes mas alla: la linea siguiente del caracter
	add a,008h
	ld e,a
	inc hl
	djnz VC_BYTE
	pop de
	inc e			; la linea siguiente
	dec c
	jr nz,VC_LIN
	pop de			; la columna (256 bytes)...
	push hl
	ex de,hl
	push ix
	pop de
	ld bc,00100h
	call a_vram		; ...a la VRAM IX
	dec d			; MEJORA: todas las columnas por los mismos 256 bytes de la RAM (DE). Antes: una detras de otra
				; (hasta 0x13FF), y ahora ahi va la musica
	pop hl
	pop af			; las ranuras de antes
	out (0a8h),a
	ei			; interrupciones
	ld bc,00100h
	add ix,bc		; la VRAM de la columna siguiente
	pop bc
	djnz VC_COL
	ret
	defs 0ece2h-$,0
a_vram:		; BC bytes de DE a la VRAM HL, por los puertos
	ex de,hl			;ece2
	ld a,l			;ece3   ; la direccion de la VRAM, byte bajo...
	out (099h),a		;ece4
	ld a,h			;ece6   ; ...y alto, con el bit de escritura
	and 03fh		;ece7
	or 040h		;ece9
	out (099h),a		;eceb
L_ECED:
	ld a,(de)			;eced   ; cada byte...
	out (098h),a		;ecee   ; ...al puerto 0x98
	inc de			;ecf0
	dec bc			;ecf1
	ld a,c			;ecf2
	or b			;ecf3
	jr nz,L_ECED		;ecf4
	ret			;ecf6
franja:		; Una franja de color: 2 filas de 0x78 bytes con A desde HL
	ld bc,00278h		;ecf7
L_ECFA:
	call 0004dh		;ecfa   ; WRTVRM
	inc hl			;ecfd
	dec c			;ecfe
	jr nz,L_ECFA		;ecff
	ld de,00088h		;ed01   ; al principio de la fila de abajo
	add hl,de			;ed04
	ld c,078h		;ed05
	djnz L_ECFA		;ed07
	ret			;ed09

; ----------------------------------------------------------------------
; MEJORA. Los textos de CREDITOS: VRAM, cuantas letras y las letras (+ es el espacio). Antes: PROGRAMADO, POR,
; los autores, @ DIABOLIC 1986, VERSION MSX y los de MSX
DATA_texto_ED0A:
	defw 00970h
	defb 8,"SPECTRUM"
	defw 00a88h
	defb 12,"MANUEL+ARANA"
	defw 00b88h
	defb 13,"AMADEO+CAMPOS"
	defw 00c88h
	defb 13,"MARIO+DE+LUIS"
	defw 00d70h
	defb 3,"MSX"
	defw 00e88h
	defb 15,"GERMAN+SALVADOR"
	defw 00f88h
	defb 13,"FRANCISCO+PAZ"
	defw 01788h
	defb 5,"@1986"
	defw 0
	defs 0ed7bh-$,0

; ----------------------------------------------------------------------
; DATOS cuenta_ed7b: Contador de 0xEC26
;   0xed7b..0xed7c  (1 bytes)
DATA_cuenta_ed7b:
	defb 0c9h	; ed7b

; ----------------------------------------------------------------------
; DATOS flecha: La flecha del menu: 3 filas de 2 caracteres (0xEBBB)
;   0xed7c..0xed9e  (34 bytes)
DATA_flecha:
	defb 008h,002h,000h,000h,000h,000h,000h,000h,003h,000h,001h,080h,01fh,0c0h,01fh,0e0h	; ed7c  ................
	defb 01fh,0f0h,01fh,0f0h,01fh,0e0h,01fh,0c0h,001h,080h,003h,000h,000h,000h,000h,000h	; ed8c  ................
	defb 000h,000h	; ed9c

; ----------------------------------------------------------------------
; DATOS blancos: Dos espacios para borrar la otra flecha
;   0xed9e..0xeda0  (2 bytes)
DATA_blancos:
	defb 02bh,02bh	; ed9e

; ======================================================================
; CODIGO 0xeda0..0xee08  (104 bytes)
; ======================================================================


copia_camion:		; El camion al bufer: 64 filas de 29 bytes y tres ceros al final de cada fila
	ld hl,0b555h		;eda0   ; el dibujo (0xB553 + 2)
	ld de,04000h		;eda3   ; el bufer
	ld b,040h		;eda6   ; 64 filas
L_EDA8:
	push bc			;eda8
	ld bc,0001dh		;eda9   ; 29 bytes
	ldir		;edac
	push af			;edae
	xor a			;edaf   ; los 3 que faltan hasta 32, a cero
	ld (de),a			;edb0
	inc de			;edb1
	ld (de),a			;edb2
	inc de			;edb3
	ld (de),a			;edb4
	inc de			;edb5
	ld (de),a			;edb6
	pop af			;edb7
	pop bc			;edb8
	djnz L_EDA8		;edb9
	ret			;edbb
juega:		; 0: jugar. Calla la musica y monta la pantalla del juego: el marcador, sus textos y sus figuras
	call MUS_JUEGO		;edbc   ; MEJORA: la musica de la partida (PT3). Antes: la musica callada
	defs 0edcfh-$,0
	ld hl,00000h		;edcf   ; los patrones a cero
	ld bc,01800h		;edd2
	ld a,000h		;edd5
	call 00056h		;edd7
	ld bc,00400h		;edda   ; el primer tercio de color en 0x91
	ld hl,02000h		;eddd
	ld a,091h		;ede0
	call 00056h		;ede2
	ld bc,01400h		;ede5   ; el resto en 0xB1
	ld hl,02400h		;ede8
	ld a,0b1h		;edeb
	call 00056h		;eded
	ld a,0b1h		;edf0
	ld hl,02000h		;edf2
	ld bc,00008h		;edf5
	call 00056h		;edf8
	ld hl,021f8h		;edfb   ; y la columna de la derecha
	ld bc,00008h		;edfe
	ld a,0b1h		;ee01
	call 00056h		;ee03
	jr $+32		;ee06

; ----------------------------------------------------------------------
; DATOS texto_EE08: Texto (marcador): '$%$&$%$&$%$&$%$&$%$&$%$&$%$&$%'
;   0xee08..0xee26  (30 bytes)
DATA_texto_EE08:
	defb 024h,025h,024h,026h,024h,025h,024h,026h,024h,025h,024h,026h,024h,025h,024h,026h	; ee08  $%$&$%$&$%$&$%$&
	defb 024h,025h,024h,026h,024h,025h,024h,026h,024h,025h,024h,026h,024h,025h	; ee18  $%$&$%$&$%$&$%

; ======================================================================
; CODIGO 0xee26..0xee73  (77 bytes)
; ======================================================================


marcador:		; Los textos del marcador (TIEMPO...), las figuras de las esquinas y sus colores
	ld ix,0ee08h		;ee26   ; TIEMPO y lo demas
	ld c,01eh		;ee2a
	ld de,00308h		;ee2c
	call texto		;ee2f   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld a,005h		;ee32   ; la figura de la izquierda...
	ld hl,0bfd9h		;ee34
	ld de,00000h		;ee37
	call pinta_bytes		;ee3a   ; pinta_bytes: A-1 grupos de 8 bytes de HL a la VRAM DE, en el orden de SCREEN 2
	ld a,005h		;ee3d   ; ...y la de la derecha
	ld hl,0c011h		;ee3f
	ld de,000f8h		;ee42
	call pinta_bytes		;ee45   ; pinta_bytes: A-1 grupos de 8 bytes de HL a la VRAM DE, en el orden de SCREEN 2
	ld a,0f1h		;ee48   ; 0xF1: blanco sobre negro
	ld b,030h		;ee4a
	ld hl,02070h		;ee4c
L_EE4F:
	call 0004dh		;ee4f   ; WRTVRM
	inc hl			;ee52   ; el siguiente
	djnz L_EE4F		;ee53   ; 0x30 bytes
	ld b,030h		;ee55   ; la otra mitad
	ld hl,02170h		;ee57
L_EE5A:
	call 0004dh		;ee5a   ; WRTVRM
	inc hl			;ee5d   ; el siguiente
	djnz L_EE5A		;ee5e   ; 0x30 bytes
	ld a,0b1h		;ee60   ; 0xB1: amarillo claro sobre negro
	ld hl,02028h		;ee62   ; en 0x2028
	push hl			;ee65
	push bc			;ee66
	ld b,008h		;ee67   ; 8 bytes
L_EE69:
	call 0004dh		;ee69   ; WRTVRM
	inc hl			;ee6c   ; el siguiente
	djnz L_EE69		;ee6d   ; 8 bytes
	pop bc			;ee6f
	pop hl			;ee70
	jr $+8		;ee71

; ----------------------------------------------------------------------
; DATOS texto_EE73: Texto (marcador): 'TIEMPO'
;   0xee73..0xee79  (6 bytes)
DATA_texto_EE73:
	defb 054h,049h,045h,04dh,050h,04fh	; ee73

; ======================================================================
; CODIGO 0xee79..0xef51  (216 bytes)
; ======================================================================


marcador_2:		; El ultimo texto del marcador y al juego
	ld ix,0ee73h		;ee79
	ld c,006h		;ee7d
	ld de,00070h		;ee7f
	call texto		;ee82   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	jp 0c200h		;ee85   ; a MPDBPP: partida nueva
musica_juego:		; Pone la musica: H.KEYI = call 0xDD00 y los dos canales desde el principio
	jp MUS_MENU		;ee88   ; MEJORA: la cancion del menu en PT3. Antes: H.KEYI y los dos canales
; MEJORA. CARGA_ESPERA (0xEE8B): la entrada desde NB4 y desde la ROM. La pantalla de carga se queda hasta una
; tecla o el disparo; despues, al soltar el disparo, al juego.
CARGA_ESPERA:
	call ESPERA		; una tecla o el disparo (alto.asm)
CE_SUELTA:
	call PALANCA2
	and 010h
	jr nz,CE_SUELTA
	jp 0e980h		; arranque
	defs 0eea8h-$,0
fin_mal:		; Se acabo: musica y los cuatro textos de MALA SUERTE BOWLS; una tecla y al menu
	call musica_juego		;eea8   ; musica_juego: Pone la musica: H.KEYI = call 0xDD00 y los dos canales desde el princi
	ld ix,0ef68h		;eeab   ; los textos (0xEF68)
	ld c,011h		;eeaf
	ld de,00538h		;eeb1   ; MALA SUERTE BOWLS en la VRAM 0x0538
	call texto		;eeb4   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld de,00718h		;eeb7   ; LA RADIACION ACABO CONTIGO en 0x0718
	ld c,01ah		;eeba
	call texto		;eebc   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld de,01330h		;eebf   ; EL RETO SIGUE EN PIE en 0x1330
	ld c,014h		;eec2
	call texto		;eec4   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld de,01548h		;eec7   ; NUCLEAR BOWLS en 0x1548
	ld c,00dh		;eeca
	call texto		;eecc   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	call ESPERA		;eecf   ; MEJORA: una tecla o el disparo (alto.asm). Antes: KILBUF y CHGET
	nop
	nop
	nop
	jp menu		;eed5   ; al menu
fin_bien:		; El final: musica, FELICIDADES y los creditos, el dibujo del final; una tecla y al menu
	call musica_juego		;eed8   ; musica_juego: Pone la musica: H.KEYI = call 0xDD00 y los dos canales desde el princi
	ld ix,0efb4h		;eedb   ; los textos (0xEFB4)
	ld c,01ch		;eedf
	ld de,00610h		;eee1   ; FELICIDADES HAS TERMINADO EL en 0x0610
	call texto		;eee4   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld c,00dh		;eee7
	ld de,00848h		;eee9
	call texto		;eeec   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld c,00ch		;eeef
	ld de,00a48h		;eef1
	call texto		;eef4   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld c,012h		;eef7
	ld de,00c38h		;eef9
	call texto		;eefc   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld c,011h		;eeff
	ld de,00e38h		;ef01
	call texto		;ef04   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld c,016h		;ef07
	ld de,01328h		;ef09
	call texto		;ef0c   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld c,016h		;ef0f
	ld de,01528h		;ef11
	call texto		;ef14   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld c,01dh		;ef17
	ld de,01710h		;ef19
	call texto		;ef1c   ; texto: Escribe C letras desde IX en la VRAM DE (la fuente: 0xBED9 + 8 x letra
	ld a,0f1h		;ef1f   ; dos franjas de color
	ld hl,03050h		;ef21   ; desde 0x3050
	ld b,068h		;ef24   ; 0x68 bytes
franja_1:		; Color 0xF1 en 0x3050
	call 0004dh		;ef26   ; WRTVRM
	inc hl			;ef29   ; el siguiente
	djnz franja_1		;ef2a   ; 0x68 bytes
	ld a,017h		;ef2c   ; 0x17: negro sobre cian
	ld hl,03150h		;ef2e   ; desde 0x3150
	ld b,068h		;ef31
franja_2:		; Color 0x17 en 0x3150
	call 0004dh		;ef33   ; WRTVRM
	inc hl			;ef36   ; el siguiente
	djnz franja_2		;ef37   ; 0x68 bytes
	ld ix,0dc00h		;ef39   ; el rotulo STAR BOWLS (0xDC00)
	ld hl,0dc02h		;ef3d   ; desde 0xDC02
	ld a,003h		;ef40   ; A = 3: dos tandas de filas (0xEA40 baja A)
	ld de,01050h		;ef42   ; en la VRAM 0x1050
	call pinta_dibujo		;ef45   ; se pinta
	call ESPERA		;ef48   ; MEJORA: una tecla o el disparo (alto.asm). Antes: KILBUF y CHGET
	nop
	nop
	nop
	jp menu		;ef4e   ; al menu

; ----------------------------------------------------------------------
; DATOS sin_llamar_ef51: Una rutina que nadie llama: el color de la pantalla
;   (la misma que 0xE9E9)
;   0xef51..0xef68  (23 bytes)
DATA_sin_llamar_ef51:
	defb 021h,000h,020h,001h,000h,008h,03eh,01bh,0cdh,056h,000h,021h,000h,028h,001h,000h	; ef51  !. ...>..V.!.(..
	defb 010h,03eh,0f1h,0cdh,056h,000h,0c9h	; ef61

; ----------------------------------------------------------------------
; DATOS texto_EF68: Texto (fin): 'MALA SUERTE BOWLS'
;   0xef68..0xef79  (17 bytes)
DATA_texto_EF68:
	defb 04dh,041h,04ch,041h,02bh,053h,055h,045h,052h,054h,045h,02bh,042h,04fh,057h,04ch	; ef68  MALA+SUERTE+BOWL
	defb 053h	; ef78

; ----------------------------------------------------------------------
; DATOS texto_EF79: Texto (fin): 'LA RADIACION ACABO CONTIGO'
;   0xef79..0xef93  (26 bytes)
DATA_texto_EF79:
	defb 04ch,041h,02bh,052h,041h,044h,049h,041h,043h,049h,04fh,04eh,02bh,041h,043h,041h	; ef79  LA+RADIACION+ACA
	defb 042h,04fh,02bh,043h,04fh,04eh,054h,049h,047h,04fh	; ef89  BO+CONTIGO

; ----------------------------------------------------------------------
; DATOS texto_EF93: Texto (fin): 'EL RETO SIGUE EN PIE'
;   0xef93..0xefa7  (20 bytes)
DATA_texto_EF93:
	defb 045h,04ch,02bh,052h,045h,054h,04fh,02bh,053h,049h,047h,055h,045h,02bh,045h,04eh	; ef93  EL+RETO+SIGUE+EN
	defb 02bh,050h,049h,045h	; efa3

; ----------------------------------------------------------------------
; DATOS texto_EFA7: Texto (fin): 'NUCLEAR BOWLS'
;   0xefa7..0xefb4  (13 bytes)
DATA_texto_EFA7:
	defb 04eh,055h,043h,04ch,045h,041h,052h,02bh,042h,04fh,057h,04ch,053h	; efa7  NUCLEAR+BOWLS

; ----------------------------------------------------------------------
; DATOS texto_EFB4: Texto (final): 'FELICIDADES HAS TERMINADO EL'
;   0xefb4..0xefd0  (28 bytes)
DATA_texto_EFB4:
	defb 046h,045h,04ch,049h,043h,049h,044h,041h,044h,045h,053h,02bh,048h,041h,053h,02bh	; efb4  FELICIDADES+HAS+
	defb 054h,045h,052h,04dh,049h,04eh,041h,044h,04fh,02bh,045h,04ch	; efc4  TERMINADO+EL

; ----------------------------------------------------------------------
; DATOS texto_EFD0: Texto (final): 'NUCLEAR BOWLS'
;   0xefd0..0xefdd  (13 bytes)
DATA_texto_EFD0:
	defb 04eh,055h,043h,04ch,045h,041h,052h,02bh,042h,04fh,057h,04ch,053h	; efd0  NUCLEAR+BOWLS

; ----------------------------------------------------------------------
; DATOS texto_EFDD: Texto (final): 'LAS PROXIMAS'
;   0xefdd..0xefe9  (12 bytes)
DATA_texto_EFDD:
	defb 04ch,041h,053h,02bh,050h,052h,04fh,058h,049h,04dh,041h,053h	; efdd  LAS+PROXIMAS

; ----------------------------------------------------------------------
; DATOS texto_EFE9: Texto (final): 'AVENTURAS DE BOWLS'
;   0xefe9..0xeffb  (18 bytes)
DATA_texto_EFE9:
	defb 041h,056h,045h,04eh,054h,055h,052h,041h,053h,02bh,044h,045h,02bh,042h,04fh,057h	; efe9  AVENTURAS+DE+BOW
	defb 04ch,053h	; eff9

; ----------------------------------------------------------------------
; DATOS texto_EFFB: Texto (final): 'CONTINUARAN EN EL'
;   0xeffb..0xf00c  (17 bytes)
DATA_texto_EFFB:
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,052h,041h,04eh,02bh,045h,04eh,02bh,045h	; effb  CONTINUARAN+EN+E
	defb 04ch	; f00b

; ----------------------------------------------------------------------
; DATOS texto_F00C: Texto (final): 'STAR BOWLS @ COPYRIGHT'
;   0xf00c..0xf022  (22 bytes)
DATA_texto_F00C:
	defb 053h,054h,041h,052h,02bh,042h,04fh,057h,04ch,053h,02bh,040h,02bh,043h,04fh,050h	; f00c  STAR+BOWLS+@+COP
	defb 059h,052h,049h,047h,048h,054h	; f01c

; ----------------------------------------------------------------------
; DATOS texto_F022: Texto (final): 'DIABOLIC SOFTWARE 1987'
;   0xf022..0xf038  (22 bytes)
DATA_texto_F022:
	defb 044h,049h,041h,042h,04fh,04ch,049h,043h,02bh,053h,04fh,046h,054h,057h,041h,052h	; f022  DIABOLIC+SOFTWAR
	defb 045h,02bh,031h,039h,038h,037h	; f032

; ----------------------------------------------------------------------
; DATOS texto_F038: Texto (final): 'TODOS LOS DERECHOS RESERVADOS'
;   0xf038..0xf055  (29 bytes)
DATA_texto_F038:
	defb 054h,04fh,044h,04fh,053h,02bh,04ch,04fh,053h,02bh,044h,045h,052h,045h,043h,048h	; f038  TODOS+LOS+DERECH
	defb 04fh,053h,02bh,052h,045h,053h,045h,052h,056h,041h,044h,04fh,053h	; f048  OS+RESERVADOS

; ----------------------------------------------------------------------
; DATOS sobra_f055: Restos del texto
;   0xf055..0xf05b  (6 bytes)
DATA_sobra_f055:
	defb 04fh,04fh,04fh,04fh,04fh,04fh	; f055

; ======================================================================
; CODIGO 0xf05b..0xf086  (43 bytes)
; ======================================================================


empieza_musica:		; La musica del menu: apunta que suena y devuelve 0xDD00 para H.KEYI
	ld a,001h		;f05b
	ld (0f086h),a		;f05d   ; 0xF086 la musica del menu suena
	ld hl,0dd00h		;f060
	ret			;f063
sigue_musica:		; MEJORA: la primera vuelta vuelca el camion; despues se mueve siempre. Antes: se movia al acabar la
			; musica del menu (H.KEYI = ret), que ahora vuelve a empezar
	ld a,(0f086h)		;f064   ; la primera vuelta...
	and a
	jr z,L_F077
	xor a
	ld (0f086h),a
	jp vuelca_camion	;       ; ...vuelca el camion
	defs 0f077h-$,0
L_F077:
	ld hl,047ffh		;f077   ; acabada: el camion se desplaza
	jp desplaza_bufer		;f07a   ; desplaza_bufer: Desplaza el bufer un bit a la izquierda, 64 filas de 32 bytes, y lo vu
calla:		; H.KEYI = ret y el PSG a cero (GICINI)
	ld a,0c9h		;f07d
	ld (0fd9ah),a		;f07f   ; 0xFD9A H.KEYI: aqui se engancha la musica (call 0xDD00, o ret para callarla)
	call 00090h		;f082
	ret			;f085

; ----------------------------------------------------------------------
; DATOS musica_encendida: 1 mientras suena la musica del menu (0xF05B)
;   0xf086..0xf087  (1 bytes)
DATA_musica_encendida:
	defb 001h	; f086

; ----------------------------------------------------------------------
; DATOS sobra_f087: Restos y ceros (los dos ultimos bytes del fichero no
;   llegan: 0xF98F)
;   0xf087..0xf101  (122 bytes)
DATA_sobra_f087:
	defb 000h,076h,047h,004h,000h,02ch,042h,097h,032h,025h,0f4h,073h,04ch,006h,000h,091h	; f087  .vG..,B.2%.sL...
	defb 048h,0aah,008h,006h,080h,001h,046h,000h,000h,00bh,0ffh,04fh,00bh,0ffh,06fh,00bh	; f097  H.....F....O..o.
	defb 0ffh,08fh,00bh,0ffh,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f0a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f0b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f0c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f0d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f0e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f0f7  ..........

; ======================================================================
; MEJORA: STINPR crece hasta 0xF23F (NB4 copia 0x163F bytes). 0xF101-0xF23E: codigo nuevo (alto.asm). Nadie
; usa esta RAM: la pila del juego esta en 0xF2BC-0xF2FF y la del cargador (NB4) en 0xF300.
; ======================================================================
	include "alto.asm"
	defs 0f240h-$,0
