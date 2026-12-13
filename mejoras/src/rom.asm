; =============================================================================
; rom.asm - Nuclear Bowls mejorado en ROM: el arranque (banco 0 de una MegaROM ASCII8, en 0x4000)
; Hace lo que hacia la cinta, sin el BASIC: la pantalla de carga y la voz (NB1, NB2), y cada modulo en su sitio,
; como lo dejaba NB4 (STINPR, MPDBPP, MOVDEC, la musica, el arte de Bowls en la VRAM y la RAM a cero). Despues
; salta al juego (0xE980) igual que NB4.
; La pantalla de carga va en el banco 0, en ZX0 (zx0.py): cada trozo se descomprime en la RAM 0xC000 y pasa a la
; VRAM. Los datos van en los bancos 1 y siguientes, que se ven por la ventana 0x6000-0x7FFF (registro 0x6800). rom.py los
; pone y escribe out/rom_tabla.inc: cada trozo empieza en un multiplo de 256, y asi un trozo de 256 bytes nunca
; cruza la ventana.
; La RAM de las paginas 0 y 1 no se ve mientras el cartucho esta en la pagina 1: cada trozo pasa por un bufer de la
; pagina 3 (0xDB00) y PONE, en la RAM, lo deja en su sitio con la RAM en las cuatro paginas.
; =============================================================================

RAM_RUT     equ 0DA20h          ; PONE y ARRANCA, en la RAM libre entre MPDBPP (hasta 0xDA10) y STINPR (desde 0xDC00)
SL_ORIG     equ 0DAF0h          ; A8 de trabajo: la BIOS en la 0, el cartucho en la 1, la RAM en la 2 y la 3
SL_RAM      equ 0DAF1h          ; A8 con la RAM en las cuatro paginas
SS_EXP      equ 0DAF2h          ; no 0: la ranura de la RAM esta expandida
SS_ORIG     equ 0DAF3h          ; sus subranuras al empezar
SS_RAM      equ 0DAF4h          ; sus subranuras con la RAM en las cuatro paginas (el POKE -1 del cargador BASIC)
BANCO       equ 0DAF5h          ; el banco de la ventana (0xFF: ceros)
N_TROZO     equ 0DAF6h          ; los bytes de este trozo
TIPO        equ 0DAF8h          ; 0 a la RAM, 1 a la VRAM
BUF         equ 0DB00h          ; el bufer (256 bytes)
ZX_RAM      equ 0C000h          ; donde se descomprime cada trozo de la pantalla de carga (hasta 0xD7FF)

INIT_ARTE   equ 0D8ECh          ; MPDBPP: las capas de color de Bowls, de la VRAM a la RAM 0x3100 (la llamaba NB4)
JUEGO       equ 0EE8Bh          ; STINPR: CARGA_ESPERA (una tecla y el arranque del juego, 0xE980)

        org 04000h
        db "AB"
        dw INICIO
        ds 12,0

INICIO:
        di
        ld sp,0F300h            ; la pila de NB4 y del juego
        xor a                   ; el banco 0 en 0x4000 (aqui); los registros de la ASCII8
        ld (06000h),a
        inc a
        ld (06800h),a
        ld (07000h),a
        ld (07800h),a
        ld a,(0002Dh)           ; turbo R: en Z80, como los demas (la voz y el ritmo cuentan ciclos)
        cp 3
        jr c,.z80
        ld a,080h
        call 00180h             ; CHGCPU
.z80:
        ld hl,RUT_ROM           ; PONE y ARRANCA, a la RAM
        ld de,RAM_RUT
        ld bc,RUT_FIN-RUT_INI
        ldir
; las ranuras: la RAM de la pagina 2 (S, la que el MSX pone al arrancar un cartucho) es la del juego en las paginas
; 0, 1 y 2, como en la cinta. La pagina 3 se deja como esta: en el Sony HB-10P es la ranura 0, un espejo de la RAM
        in a,(0A8h)
        ld d,a
        rrca
        rrca
        rrca
        rrca
        and 3                   ; S
        ld c,a
        ld b,a
        add a,a
        add a,a
        or b                    ; S * 5
        add a,a
        add a,a                 ; S * 20
        or b                    ; S * 0x15: S en las paginas 0, 1 y 2
        ld b,a
        ld a,d
        and 0C0h                ; la pagina 3 como esta
        or b
        ld (SL_RAM),a
        and 0F0h                ; la 2 con la RAM y la 3 como esta...
        ld b,a
        ld a,d
        and 00Fh                ; ...la 0 y la 1 como estan (la BIOS y el cartucho)
        or b
        ld (SL_ORIG),a
        xor a
        ld (SS_EXP),a
        ld a,d                  ; subranuras: solo si la pagina 3 tambien es S (su registro 0xFFFF se ve)
        rlca
        rlca
        and 3
        cp c
        jr nz,.pantalla
        ld b,0
        ld hl,0FCC1h            ; EXPTBL: la ranura S, expandida?
        add hl,bc
        ld a,(hl)
        and 080h
        ld (SS_EXP),a
        jr z,.pantalla
        ld a,(0FFFFh)
        cpl
        ld (SS_ORIG),a
        and 0C0h                ; la subranura de la pagina 3, en las cuatro
        ld b,a
        rrca
        rrca
        or b
        ld b,a
        rrca
        rrca
        rrca
        rrca
        and 00Fh
        or b
        ld (SS_RAM),a
; la pantalla de carga (NB1): COLOR 15,1,1 y SCREEN 2,0,0, y sus 0x3800 bytes en la VRAM 0
.pantalla:
        ld a,15
        ld (0F3E9h),a           ; FORCLR
        ld a,1
        ld (0F3EAh),a           ; BAKCLR
        ld (0F3EBh),a           ; BDRCLR
        xor a
        ld (0F3DBh),a           ; CLIKSW: sin el clic de las teclas (el ultimo 0 de SCREEN 2,0,0)
        ld a,2
        call 0005Fh             ; CHGMOD
        di
        call 00041h             ; DISSCR
        ld ix,T_ZX
.zx:    ld l,(ix+0)             ; el trozo en ZX0 (0: no hay mas)
        ld h,(ix+1)
        ld a,h
        or l
        jr z,.zxfin
        ld de,ZX_RAM
        call dzx0_standard
        ld e,(ix+2)             ; su sitio en la VRAM
        ld d,(ix+3)
        ld c,(ix+4)             ; y su longitud
        ld b,(ix+5)
        call RAM_VRAM
        ld bc,6
        add ix,bc
        jr .zx
.zxfin: call 00044h             ; ENASCR
; la voz (NB2): un bit por muestra, por el clic del PPI (CHGSND), con los mismos ciclos
        di
        ld hl,VOZ
        ld bc,005A0h
.vbyte: ld d,8
        ld e,(hl)
.vbit:  exx
        ld b,01Eh
.vesp:  djnz .vesp
        exx
        xor a
        rl e
        rla
        call 00135h             ; CHGSND
        dec d
        jp nz,.vbit
        inc hl
        dec bc
        ld a,b
        or c
        jp nz,.vbyte
; lo demas: el arte de Bowls en la VRAM (como NBSPR) y los modulos en la RAM (como NB4)
        di
        ld ix,T_RESTO
        call TABLA
        jp ARRANCA

; TABLA: cada entrada (IX): banco (0xFF: ceros), direccion en la ventana, destino, longitud, tipo (0 RAM, 1 VRAM).
; Acaba en un banco 0xFE
TABLA:
        ld a,(ix+0)
        cp 0FEh
        ret z
        ld (BANCO),a
        ld l,(ix+1)
        ld h,(ix+2)
        ld e,(ix+3)
        ld d,(ix+4)
        ld c,(ix+5)
        ld b,(ix+6)
        ld a,(ix+7)
        ld (TIPO),a
        call TROZOS
        ld bc,8
        add ix,bc
        jr TABLA

; TROZOS: BC bytes desde HL (en la ventana, banco BANCO) a DE, de 256 en 256
TROZOS:
        ld a,b
        or c
        ret z
        push bc                 ; lo que queda
        ld a,b
        or a
        jr z,.corto
        ld bc,00100h
        jr .n
.corto: ld b,0
.n:     ld (N_TROZO),bc
        ld a,(BANCO)
        cp 0FFh
        jr z,.ceros
        ld (06800h),a           ; el banco en la ventana 0x6000
        push de
        ld de,BUF
        ldir                    ; al bufer (HL avanza)
        pop de
        jr .pon
.ceros: push hl
        push de
        ld hl,BUF
        ld de,BUF+1
        ld (hl),0
        ld bc,255
        ldir
        pop de
        pop hl
.pon:   ld bc,(N_TROZO)
        ld a,(TIPO)
        or a
        jr nz,.vram
        call PONE               ; a la RAM (DE avanza)
        jr .sigue
.vram:  call A_VRAM             ; a la VRAM (DE avanza)
.sigue: ld a,h                  ; al final de la ventana, el banco siguiente
        cp 080h
        jr nz,.misma
        ld h,060h
        ld a,(BANCO)
        inc a
        ld (BANCO),a
.misma: pop bc
        push hl
        ld hl,(N_TROZO)
        ld a,c
        sub l
        ld c,a
        ld a,b
        sbc a,h
        ld b,a
        pop hl
        jr TROZOS

; A_VRAM: BC bytes (1-256) del bufer a la VRAM DE, por los puertos. DE avanza
A_VRAM:
        push hl
        ld a,e
        out (099h),a
        ld a,d
        and 03Fh
        or 040h
        out (099h),a
        ld hl,BUF
        ld b,c                  ; 256 si C = 0
.byte:  ld a,(hl)
        out (098h),a
        inc hl
        inc de
        djnz .byte
        pop hl
        ret

; RAM_VRAM: BC bytes desde ZX_RAM a la VRAM DE, por los puertos
RAM_VRAM:
        ld a,e
        out (099h),a
        ld a,d
        and 03Fh
        or 040h
        out (099h),a
        ld hl,ZX_RAM
.byte:  ld a,(hl)
        out (098h),a
        inc hl
        dec bc
        ld a,b
        or c
        jr nz,.byte
        ret

        include "dzx0_standard.asm"

VOZ:
        incbin "../out/rom_voz.bin"

        include "../out/rom_pantalla.inc"

        include "../out/rom_tabla.inc"

; ---------------------------------------------------------------- en la RAM (0xDA20)
RUT_ROM:
        disp RAM_RUT
RUT_INI:
; PONE: BC bytes del bufer a DE (en cualquier pagina), con la RAM en las cuatro. DE avanza
PONE:
        di
        push hl
        call RAM_4
        ld hl,BUF
        ldir
        ld a,(SS_EXP)           ; las ranuras de trabajo otra vez
        or a
        jr z,.a
        ld a,(SS_ORIG)
        ld (0FFFFh),a
.a:     ld a,(SL_ORIG)
        out (0A8h),a
        pop hl
        ret

RAM_4:
        ld a,(SS_EXP)
        or a
        jr z,.a
        ld a,(SS_RAM)
        ld (0FFFFh),a
.a:     ld a,(SL_RAM)
        out (0A8h),a
        ret

; ARRANCA: como el final de NB4. Las subranuras se quedan con la RAM (el POKE -1 del cargador)
ARRANCA:
        di
        call RAM_4
        call INIT_ARTE          ; las capas de color de Bowls, de la VRAM a la RAM 0x3100
        ld a,(SL_ORIG)          ; la BIOS en la 0
        out (0A8h),a
        ld a,0C9h               ; H.TIMI: ret (si una disquetera ya se habia enganchado, su RAM ya no esta)
        ld (0FD9Fh),a
        ei
        jp JUEGO
RUT_FIN:
        ent

        ASSERT RUT_FIN <= SL_ORIG
        ASSERT $ <= 06000h
