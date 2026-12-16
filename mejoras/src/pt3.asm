; =============================================================================
; pt3.asm - el reproductor de PT3 de Nuclear Bowls mejorado (la musica del menu y la de la partida)
; Sale de cfpt3.asm de ChipForge (c) 2026 VC-Anvil: el mismo calculo, comparado alli tick a tick con el reproductor de
; S.V. Bulba. Cambia como se lee el fichero: aqui las canciones estan enteras en la RAM de la pagina 0 y pt_rd suma
; la base de la cancion. Va en la RAM de la pagina 0, en 0x1880 (musica.py pone las canciones en los huecos que quedan);
; corre en la interrupcion (musica, STINPR 0xDD00), con esa RAM puesta y sin interrupciones.
; Entradas: PT_START (C = 0 la del menu, que vuelve a empezar; 1 las de la partida, una detras de otra;
; B = el byte 0x002B de la BIOS: bit 7 a 0 = 60 Hz), PT_FRAME en cada interrupcion y PT_CALLA.
; =============================================================================
PT_NT       equ 02F00h              ; las 96 notas (192 bytes)
PT_VT       equ 03000h              ; volumen del canal por amplitud del sample (256 bytes; detras, 0x3100, el arte de Bowls)
PT_SAM      equ 69h                 ; los punteros a samples
PT_ORN      equ 0A9h                ; a ornamentos
PT_LIST     equ 0C9h                ; la lista de posiciones

; lo de cada canal, por IX
CH_ADR      equ 0                   ; por donde va en su patron
CH_ORP      equ 2                   ; ornamento y sample, ya detras de sus dos bytes de cabecera
CH_SMP      equ 4
CH_TON      equ 6
CH_ORL      equ 8                   ; bucle, largo y posicion de cada uno
CH_ORN      equ 9
CH_ORC      equ 10
CH_SML      equ 11
CH_SMN      equ 12
CH_SMC      equ 13
CH_VOL      equ 14
CH_NSK      equ 15                  ; lineas de cada nota, y las que quedan
CH_SKC      equ 16
CH_NOT      equ 17
CH_STN      equ 18                  ; la nota a la que va un portamento
CH_AMP      equ 19
CH_ENV      equ 20                  ; 10h: con envolvente
CH_ENA      equ 21
CH_GLI      equ 22                  ; 1: deslizar sin fin; 0: portamento, para al llegar
CH_AMS      equ 23                  ; lo acumulado de amplitud, ruido y envolvente
CH_NSS      equ 24
CH_ENS      equ 25
CH_TSC      equ 26                  ; cuenta y retardo del deslizamiento de tono
CH_TSD      equ 27
CH_COO      equ 28                  ; encender y apagar: cuenta, y lo que dura cada cosa
CH_OND      equ 29
CH_OFD      equ 30
CH_CTS      equ 31                  ; deslizamiento de tono: lo que lleva, paso y hasta donde
CH_STP      equ 33
CH_DLT      equ 35
CH_ACC      equ 37                  ; tono acumulado del sample
CH_SZ       equ 39

        org 01880h
; la tabla de canciones: la base de cada una; la 0 es la del menu, despues las de la partida y un 0 (build.py)
    IF PT_ZX0
PT_LISTA:   dw 0,0,0,0,0,0,0,0,0,0,0,0
    ELSE
PT_LISTA:   dw 0,0,0,0,0,0,0,0
    ENDIF
pt_on       db 0
pt_modo     db 0
pt_cual     db 0                    ; la cancion que suena (0 el menu)
pt_base     dw 0
    IF PT_ZX0
pt_enbuf    dw 0                    ; la cancion (comprimida) que esta descomprimida en PT_BUF (0: ninguna)
    ENDIF
pt_pos  db 0,0
pt_row  db 0,0
pt_60   db 0                            ; a 60 Hz
pt_div  db 0
pt_ver  db 0
pt_npos db 0
pt_cnt  db 0                            ; ticks para la linea siguiente
pt_del  db 0                            ; ticks por linea
pt_nsb  db 0                            ; ruido del patron y el del sample
pt_nsa  db 0
pt_ena  db 0                            ; envolvente: lo acumulado en este tick
pt_mix  db 0
pt_shp  db 0                            ; forma: FFh, no se toca
pt_ebs  dw 0                            ; base, deslizamiento y paso
pt_esl  dw 0
pt_esa  dw 0
pt_ecd  db 0
pt_edl  db 0
pt_pn   db 0                            ; la nota y el deslizamiento de antes de esta linea
pt_ps   dw 0
pt_t    ds 3                            ; pt_dur: los ticks
pt_nfx  db 0                            ; los efectos de esta linea, por orden de aparicion
pt_fx   ds 8
pt_cha  ds CH_SZ
pt_chb  ds CH_SZ
pt_chc  ds CH_SZ

; pt_rd: la letra de la direccion HL del fichero, en A. Conserva todo menos A y las banderas
pt_rd:  push hl
        push bc
        ld bc,(pt_base)
        add hl,bc
        ld a,(hl)
        pop bc
        pop hl
        ret

; pt_rdi: la letra de HL, y HL pasa a la siguiente
pt_rdi: call pt_rd
        inc hl
        ret

; pt_rdw: la palabra de HL, en DE
pt_rdw: call pt_rdi
        ld e,a
        call pt_rdi
        ld d,a
        ret

; PT_START: C = el modo (0 el menu, 1 la partida), B = el byte de la BIOS 0x002B
PT_START:
        ld a,b
        rlca
        and 1
        xor 1
        ld (pt_60),a                    ; 1: a 60 Hz
        xor a
        ld (pt_div),a
        ld a,c                          ; C = 0x80 + N (el modo musica, F1 en el menu): la cancion N, que vuelve a empezar
        and 07Fh
        bit 7,c
        jr z,.m
        ld c,0
.m:     ld e,a
        ld a,c
        ld (pt_modo),a
        ld a,e
        call pt_cancion                 ; la 0 (menu), la 1 (la primera de la partida) o la N
        ld a,1
        ld (pt_on),a
        ret

; pt_cancion: la cancion A de PT_LISTA, desde el principio
pt_cancion:
        ld (pt_cual),a
        add a,a
        ld e,a
        ld d,0
        ld hl,PT_LISTA
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
    IF PT_ZX0
        ; las canciones van comprimidas en ZX0: la que empieza, a PT_BUF (si no esta ya alli: la misma
        ; direccion dos veces seguidas en PT_LISTA es la misma cancion dos vueltas)
        ld hl,(pt_enbuf)
        or a
        sbc hl,de
        ld (pt_enbuf),de
        ex de,hl
        ld de,PT_BUF
        call nz,dzx0_standard
        ld de,PT_BUF
    ENDIF
        ld (pt_base),de
        jp pt_init

; pt_init: lo que tiene que haber antes de la primera linea
pt_init:
        ld hl,pt_pos
        ld de,pt_pos+1
        ld bc,pt_chc+CH_SZ-pt_pos-1
        ld (hl),0
        ldir
        ld hl,0Dh                       ; la version: la cifra de 3.x; si no hay cifra, como Vortex Tracker
        call pt_rd
        sub '0'
        cp 10
        jr c,.v
        ld a,6
.v:     ld (pt_ver),a
        call pt_notes
        call pt_vols
        ld hl,63h+1                     ; ticks por linea
        call pt_rd
        ld (pt_del),a
        ld hl,PT_LIST                   ; las posiciones acaban en FFh; lo que dice la cabecera no siempre vale
        ld b,0
.l:     call pt_rdi
        inc a
        jr z,.e
        inc b
        ld a,b
        cp 255
        jr nz,.l
.e:     ld a,b
        ld (pt_npos),a
        ld a,1
        ld (pt_cnt),a
        ld ix,pt_cha
        call pt_chi
        ld ix,pt_chb
        call pt_chi
        ld ix,pt_chc
        call pt_chi
        jp pt_pat

; pt_chi: un canal: ornamento 0, sample 1, volumen al maximo y sin sonar
pt_chi: xor a
        call pt_orn
        ld a,1
        call pt_sam
        ld (ix+CH_VOL),15
        ld (ix+CH_SKC),1
        ret

; pt_pat: los tres patrones de la posicion pt_pos. Cada canal toma su puntero de la tabla: la lista lleva el patron por 3, en palabras
pt_pat: ld a,(pt_pos)
        ld e,a
        ld d,0
        ld hl,PT_LIST
        add hl,de
        call pt_rd
        ld l,a
        ld h,0
        add hl,hl
        push hl
        ld hl,67h
        call pt_rdw
        pop hl
        add hl,de
        ld ix,pt_cha
        call pt_rdw
        ld (ix+CH_ADR),e
        ld (ix+CH_ADR+1),d
        ld ix,pt_chb
        call pt_rdw
        ld (ix+CH_ADR),e
        ld (ix+CH_ADR+1),d
        ld ix,pt_chc
        call pt_rdw
        ld (ix+CH_ADR),e
        ld (ix+CH_ADR+1),d
        xor a
        ld (pt_nsb),a
        ld (pt_row),a
        ret

; pt_orn: el ornamento A del canal IX. No toca HL
pt_orn: push hl
        add a,a
        add a,PT_ORN
        ld l,a
        ld h,0
        call pt_rdw
        ex de,hl
        call pt_rdi
        ld (ix+CH_ORL),a
        call pt_rdi
        ld (ix+CH_ORN),a
        ld (ix+CH_ORP),l
        ld (ix+CH_ORP+1),h
        pop hl
        ret

; pt_sam: el sample A del canal IX. No toca HL
pt_sam: push hl
        ld l,a
        ld h,0
        add hl,hl
        ld de,PT_SAM
        add hl,de
        call pt_rdw
        ex de,hl
        call pt_rdi
        ld (ix+CH_SML),a
        call pt_rdi
        ld (ix+CH_SMN),a
        ld (ix+CH_SMP),l
        ld (ix+CH_SMP+1),h
        pop hl
        ret

; pt_note: la nota A, en HL. No toca BC
pt_note:add a,a
        ld l,a
        ld h,high PT_NT
        ld e,(hl)
        inc l
        ld d,(hl)
        ex de,hl
        ret

; pt_rst: lo que empieza de cero con cada nota o silencio (A: si suena)
pt_rst: ld (ix+CH_ENA),a
        xor a
        ld (ix+CH_SMC),a
        ld (ix+CH_ORC),a
        ld (ix+CH_AMS),a
        ld (ix+CH_NSS),a
        ld (ix+CH_ENS),a
        ld (ix+CH_TSC),a
        ld (ix+CH_COO),a
        ld (ix+CH_CTS),a
        ld (ix+CH_CTS+1),a
        ld (ix+CH_ACC),a
        ld (ix+CH_ACC+1),a
        ret

; pt_read: las ordenes de una linea del canal IX: acaban en una nota, en D0h o en un silencio. Lo que pide un efecto va detras de la nota
pt_read:
        ld a,(ix+CH_NOT)
        ld (pt_pn),a
        ld a,(ix+CH_CTS)
        ld (pt_ps),a
        ld a,(ix+CH_CTS+1)
        ld (pt_ps+1),a
        xor a
        ld (pt_nfx),a
        ld l,(ix+CH_ADR)
        ld h,(ix+CH_ADR+1)
.l:     call pt_rdi
        cp 0F0h
        jp nc,.os
        cp 0D1h
        jp nc,.sa
        cp 0D0h
        jp z,.fin
        cp 0C1h
        jp nc,.vo
        cp 0C0h
        jp z,.res
        cp 0B2h
        jp nc,.en
        cp 0B1h
        jp z,.sk
        cp 0B0h
        jp z,.eo
        cp 50h
        jp nc,.no
        cp 40h
        jp nc,.or
        cp 20h
        jp nc,.ns
        cp 11h
        jp nc,.es
        cp 10h
        jp z,.e0
        cp 1                            ; efecto: se apunta
        jp c,.l                         ; (un 0 aqui: otro canal ha acabado antes que el A)
        cp 6
        jp c,.fx
        cp 8
        jp c,.l
        cp 10
        jp nc,.l
.fx:    ld c,a
        ld a,(pt_nfx)
        cp 8
        jp nc,.l
        ld e,a
        ld d,0
        inc a
        ld (pt_nfx),a
        push hl
        ld hl,pt_fx
        add hl,de
        ld (hl),c
        pop hl
        jp .l
.os:    sub 0F0h                        ; ornamento y sample, sin envolvente
        call pt_orn
        ld (ix+CH_ORC),0
        call pt_rdi
        srl a
        call pt_sam
        ld (ix+CH_ENV),0
        jp .l
.sa:    sub 0D0h
        call pt_sam
        jp .l
.vo:    sub 0C0h
        ld (ix+CH_VOL),a
        jp .l
.res:   xor a
        call pt_rst
        jp .fin
.en:    sub 0B1h                        ; envolvente
        ld (pt_shp),a
        ld (ix+CH_ENV),10h
        call .eb
        ld (ix+CH_ORC),0
        jp .l
.sk:    call pt_rdi
        ld (ix+CH_NSK),a
        jp .l
.eo:    ld (ix+CH_ENV),0
        ld (ix+CH_ORC),0
        jp .l
.no:    sub 50h
        ld (ix+CH_NOT),a
        ld a,1
        call pt_rst
        jp .fin
.or:    sub 40h
        call pt_orn
        ld (ix+CH_ORC),0
        jp .l
.ns:    sub 20h
        ld (pt_nsb),a
        jp .l
.es:    sub 10h                         ; envolvente y sample
        ld (pt_shp),a
        call .eb
        ld (ix+CH_ENV),10h
.smp:   call pt_rdi
        srl a
        call pt_sam
        ld (ix+CH_ORC),0
        jp .l
.e0:    ld (ix+CH_ENV),0
        jp .smp
.eb:    call pt_rdi                     ; el periodo va al reves: primero la parte alta
        ld (pt_ebs+1),a
        call pt_rdi
        ld (pt_ebs),a
        xor a
        ld (pt_esl),a
        ld (pt_esl+1),a
        ld (pt_ecd),a
        ret
.fin:   ld a,(pt_nfx)                   ; y lo que piden los efectos: primero el ultimo que se escribio
        or a
        jr z,.x
.f:     dec a
        ld (pt_nfx),a
        ld e,a
        ld d,0
        push hl
        ld hl,pt_fx
        add hl,de
        ld a,(hl)
        pop hl
        call .do
        ld a,(pt_nfx)
        or a
        jr nz,.f
.x:     ld (ix+CH_ADR),l
        ld (ix+CH_ADR+1),h
        ld a,(ix+CH_NSK)
        ld (ix+CH_SKC),a
        ret
.do:    dec a
        jr z,pt_f1
        dec a
        jr z,pt_f2
        dec a
        jr z,pt_f3
        dec a
        jr z,pt_f4
        dec a
        jr z,pt_f5
        sub 3
        jp z,pt_f8
; pt_f9: ticks por linea
        call pt_rdi
        ld (pt_del),a
        ret
pt_f3:  call pt_rdi
        ld (ix+CH_SMC),a
        ret
pt_f4:  call pt_rdi
        ld (ix+CH_ORC),a
        ret
pt_f5:  call pt_rdi                     ; encender y apagar
        ld (ix+CH_OND),a
        ld (ix+CH_COO),a
        call pt_rdi
        ld (ix+CH_OFD),a
        xor a
        ld (ix+CH_TSC),a
        ld (ix+CH_CTS),a
        ld (ix+CH_CTS+1),a
        ret
pt_f1:  call pt_rdi                     ; deslizar tono, sin fin
        ld (ix+CH_TSD),a
        ld (ix+CH_TSC),a
        call pt_rdw
        ld (ix+CH_STP),e
        ld (ix+CH_STP+1),d
        ld (ix+CH_GLI),1
        ld (ix+CH_COO),0
        ld a,(ix+CH_TSC)
        or a
        ret nz
        ld a,(pt_ver)                   ; (desde la 3.7, con retardo 0 se desliza una vez)
        cp 7
        ret c
        ld (ix+CH_TSC),1
        ret
pt_f2:  ld (ix+CH_GLI),0                ; portamento: de la nota de antes a esta, sin pasarse
        ld (ix+CH_COO),0
        call pt_rdi
        ld (ix+CH_TSD),a
        ld (ix+CH_TSC),a
        inc hl                          ; (lo que dice el fichero de la distancia no vale: se calcula)
        inc hl
        call pt_rdw
        bit 7,d                         ; el paso, en positivo
        jr z,.p
        xor a
        sub e
        ld e,a
        sbc a,a
        sub d
        ld d,a
.p:     ld (ix+CH_STP),e
        ld (ix+CH_STP+1),d
        push hl
        ld a,(ix+CH_NOT)                ; la distancia
        ld (ix+CH_STN),a
        call pt_note
        push hl
        ld a,(pt_pn)
        ld (ix+CH_NOT),a
        call pt_note
        ex de,hl
        pop hl
        or a
        sbc hl,de
        ld (ix+CH_DLT),l
        ld (ix+CH_DLT+1),h
        ld a,(pt_ver)                   ; (desde la 3.6 sigue desde donde iba)
        cp 6
        jr c,.o
        ld a,(pt_ps)
        ld (ix+CH_CTS),a
        ld a,(pt_ps+1)
        ld (ix+CH_CTS+1),a
.o:     ld e,(ix+CH_CTS)
        ld d,(ix+CH_CTS+1)
        or a
        sbc hl,de
        jp p,.d
        ld a,(ix+CH_STP)                ; hacia abajo
        ld e,a
        ld a,(ix+CH_STP+1)
        ld d,a
        xor a
        sub e
        ld (ix+CH_STP),a
        sbc a,a
        sub d
        ld (ix+CH_STP+1),a
.d:     pop hl
        ret
pt_f8:  call pt_rdi                     ; deslizar la envolvente
        ld (pt_edl),a
        ld (pt_ecd),a
        call pt_rdw
        ld (pt_esa),de
        ret

; pt_regs: un tick del canal IX: el paso de su sample y su ornamento, y de ahi tono y volumen
pt_regs:
        ld a,(ix+CH_ENA)
        or a
        jp z,.off
        ld l,(ix+CH_SMC)                ; el paso del sample: 4 letras
        ld h,0
        add hl,hl
        add hl,hl
        ld e,(ix+CH_SMP)
        ld d,(ix+CH_SMP+1)
        add hl,de
        call pt_rdi
        ld c,a                          ; C = primera letra, B = segunda
        call pt_rdi
        ld b,a
        call pt_rdw
        ld l,(ix+CH_ACC)                ; el tono del sample, sobre lo acumulado
        ld h,(ix+CH_ACC+1)
        add hl,de
        bit 6,b
        jr z,.nac
        ld (ix+CH_ACC),l
        ld (ix+CH_ACC+1),h
.nac:   push hl
        ld l,(ix+CH_ORC)                ; la nota, con el ornamento y sin salirse
        ld h,0
        ld e,(ix+CH_ORP)
        ld d,(ix+CH_ORP+1)
        add hl,de
        call pt_rd
        add a,(ix+CH_NOT)
        jp p,.n1
        xor a
.n1:    cp 96
        jr c,.n2
        ld a,95
.n2:    call pt_note
        pop de
        add hl,de
        ld e,(ix+CH_CTS)
        ld d,(ix+CH_CTS+1)
        add hl,de
        ld a,h
        and 0Fh
        ld (ix+CH_TON),l
        ld (ix+CH_TON+1),a
        ld a,(ix+CH_TSC)                ; el deslizamiento: el que suena en este tick ya esta sumado
        or a
        jr z,.amp
        dec a
        ld (ix+CH_TSC),a
        jr nz,.amp
        ld a,(ix+CH_TSD)
        ld (ix+CH_TSC),a
        ld l,(ix+CH_CTS)
        ld h,(ix+CH_CTS+1)
        ld e,(ix+CH_STP)
        ld d,(ix+CH_STP+1)
        add hl,de
        ld (ix+CH_CTS),l
        ld (ix+CH_CTS+1),h
        ld a,(ix+CH_GLI)
        or a
        jr nz,.amp
        ld a,d                          ; portamento: ¿ya ha llegado?
        ld e,(ix+CH_DLT)
        ld d,(ix+CH_DLT+1)
        or a
        jp p,.up
        sbc hl,de                       ; (bajando: paso negativo)
        jr z,.lleg
        jp p,.amp
        jr .lleg
.up:    sbc hl,de
        jp m,.amp
.lleg:  ld a,(ix+CH_STN)
        ld (ix+CH_NOT),a
        xor a
        ld (ix+CH_TSC),a
        ld (ix+CH_CTS),a
        ld (ix+CH_CTS+1),a
.amp:   ld a,(ix+CH_AMS)                ; la amplitud: la del sample mas lo acumulado, de 0 a 15
        bit 7,c
        jr z,.nam
        bit 6,c
        jr z,.ab
        cp 15
        jr z,.nam
        inc a
        jr .sa
.ab:    cp -15
        jr z,.nam
        dec a
.sa:    ld (ix+CH_AMS),a
.nam:   ld l,a
        ld a,b
        and 15
        add a,l
        jp p,.ap
        xor a
.ap:    cp 16
        jr c,.vo
        ld a,15
.vo:    ld l,a
        ld a,(ix+CH_VOL)
        rlca
        rlca
        rlca
        rlca
        or l
        ld l,a
        ld h,high PT_VT
        ld a,(hl)
        bit 0,c
        jr nz,.ne
        or (ix+CH_ENV)
.ne:    ld (ix+CH_AMP),a
        bit 7,b                         ; lo demas de la primera letra: deslizar envolvente o ruido
        ld a,c
        jr z,.nen
        rla
        rla
        sra a
        sra a
        sra a
        add a,(ix+CH_ENS)
        bit 5,b
        jr z,.na
        ld (ix+CH_ENS),a
.na:    ld hl,pt_ena
        add a,(hl)
        ld (hl),a
        jr .mx
.nen:   or a
        rra
        add a,(ix+CH_NSS)
        ld (pt_nsa),a
        bit 5,b
        jr z,.mx
        ld (ix+CH_NSS),a
.mx:    ld a,b                          ; el mezclador: un bit de tono y uno de ruido
        rra
        and 48h
        ld hl,pt_mix
        or (hl)
        ld (hl),a
        ld a,(ix+CH_SMC)                ; pasos siguientes
        inc a
        cp (ix+CH_SMN)
        jr c,.s1
        ld a,(ix+CH_SML)
.s1:    ld (ix+CH_SMC),a
        ld a,(ix+CH_ORC)
        inc a
        cp (ix+CH_ORN)
        jr c,.o1
        ld a,(ix+CH_ORL)
.o1:    ld (ix+CH_ORC),a
        jr .fin
.off:   ld (ix+CH_AMP),a
.fin:   ld hl,pt_mix
        srl (hl)
        ld a,(ix+CH_COO)                ; encender y apagar
        or a
        ret z
        dec a
        ld (ix+CH_COO),a
        ret nz
        ld a,(ix+CH_ENA)
        xor 1
        ld (ix+CH_ENA),a
        ld a,(ix+CH_OND)
        jr nz,.on
        ld a,(ix+CH_OFD)
.on:    ld (ix+CH_COO),a
        ret

; pt_line: una linea de los tres canales. Es el canal A el que dice cuando acaba el patron. Z si ha acabado la cancion
pt_line:
        ld ix,pt_cha
        dec (ix+CH_SKC)
        jr nz,.b
        ld l,(ix+CH_ADR)
        ld h,(ix+CH_ADR+1)
        call pt_rd
        or a
        jr nz,.a
        ld hl,pt_pos
        inc (hl)
        ld a,(pt_npos)
        cp (hl)
        ret z
        call pt_pat
        ld ix,pt_cha
.a:     call pt_read
.b:     ld ix,pt_chb
        dec (ix+CH_SKC)
        call z,pt_read
        ld ix,pt_chc
        dec (ix+CH_SKC)
        call z,pt_read
        ld hl,pt_row
        inc (hl)
        ld a,(pt_del)
        ld (pt_cnt),a
        or 1                            ; (NZ)
        ret


; PT_FRAME: en cada interrupcion. Un tick: lineas, canales y lo escrito en el PSG
PT_FRAME:
        ld a,(pt_on)
        or a
        ret z
        ld a,(pt_60)
        or a
        jr z,.t
        ld hl,pt_div
        inc (hl)
        ld a,(hl)
        cp 6
        jr nz,.t
        ld (hl),0
        ret
.t:     ld a,0FFh
        ld (pt_shp),a
        ld hl,pt_cnt
        dec (hl)
        call z,pt_line0
        ld a,(pt_on)                    ; (se ha acabado)
        or a
        ret z
        xor a
        ld (pt_ena),a
        ld (pt_mix),a
        ld ix,pt_cha
        call pt_regs
        ld ix,pt_chb
        call pt_regs
        ld ix,pt_chc
        call pt_regs
        jp pt_out

; pt_line0: la linea siguiente. Al acabar la cancion: la del menu (o la del modo musica), otra vez; en la partida, la siguiente de PT_LISTA
; (tras la ultima, la 1 otra vez)
pt_line0:
        call pt_line
        ret nz
        ld a,(pt_modo)
        or a
        ld a,(pt_cual)                  ; en el modo 0, la misma otra vez
        jr z,.n
        inc a
        ld c,a
        add a,a
        ld e,a
        ld d,0
        ld hl,PT_LISTA
        add hl,de
        ld a,(hl)
        inc hl
        or (hl)
        ld a,c
        jr nz,.n
        ld a,1
.n:     call pt_cancion
        ld a,0FFh                       ; (pt_init la ha dejado a cero: este tick no se escribe la forma)
        ld (pt_shp),a
        jp pt_line

PT_CALLA:
        xor a
        ld (pt_on),a
        jp pt_mute

; pt_w: el registro C del PSG a A
pt_w:   ld b,a
        ld a,c
        out (0A0h),a
        ld a,b
        out (0A1h),a
        inc c
        ret

; pt_out: lo calculado, al PSG; la envolvente, despues de escribirla, sigue su deslizamiento
pt_out: ld c,0
        ld a,(pt_cha+CH_TON)
        call pt_w
        ld a,(pt_cha+CH_TON+1)
        call pt_w
        ld a,(pt_chb+CH_TON)
        call pt_w
        ld a,(pt_chb+CH_TON+1)
        call pt_w
        ld a,(pt_chc+CH_TON)
        call pt_w
        ld a,(pt_chc+CH_TON+1)
        call pt_w
        ld hl,pt_nsb
        ld a,(hl)
        inc hl
        add a,(hl)
        and 1Fh
        call pt_w
        ld a,(pt_mix)                   ; (los bits 6 y 7 son los puertos de joystick del MSX: como los quiere)
        and 3Fh
        or 80h
        call pt_w
        ld a,(pt_cha+CH_AMP)
        call pt_w
        ld a,(pt_chb+CH_AMP)
        call pt_w
        ld a,(pt_chc+CH_AMP)
        call pt_w
        ld a,(pt_ena)                   ; el periodo: base + lo del sample, en 8 bits con signo, como lo hace el original + deslizamiento
        ld e,a
        add a,a
        sbc a,a
        ld d,a
        ld hl,(pt_ebs)
        add hl,de
        ld de,(pt_esl)
        add hl,de
        ld a,l
        call pt_w
        ld a,h
        call pt_w
        ld a,(pt_shp)
        inc a
        jr z,.ns
        dec a
        call pt_w
.ns:    ld hl,pt_ecd
        ld a,(hl)
        or a
        ret z
        dec (hl)
        ret nz
        ld a,(pt_edl)
        ld (hl),a
        ld hl,(pt_esl)
        ld de,(pt_esa)
        add hl,de
        ld (pt_esl),hl
        ret


pt_mute:
        ld c,8
        xor a
        call pt_w
        xor a
        call pt_w
        xor a
        jp pt_w


pt_notes:
        ld hl,63h                       ; (la tabla pedida)
        call pt_rd
        ld b,a
        ld a,(pt_ver)
        cp 4
        sbc a,a                         ; A = FFh hasta la 3.3
        ld c,a
        ld a,b
        or a
        jr nz,.t1
        ld hl,pb0v3
        ld a,c
        or a
        ld de,0
        jr nz,.go
        ld hl,pb0v4
        ld de,pa0v4
        jr .go
.t1:    dec a
        jr nz,.t2
        ld hl,pb1
        ld de,0
        jr .go
.t2:    dec a
        jr nz,.t3
        ld hl,pb2v3
        ld de,pa2v3
        ld a,c
        or a
        jr nz,.go
        ld hl,pb2v4
        ld de,pa2v4
        jr .go
.t3:    ld hl,pb3
        ld de,pa3
.go:    push de
        ld de,PT_NT
        ld bc,24
        ldir
        ld hl,PT_NT                     ; cada nota, una octava por encima de la anterior: la mitad del periodo
        ld b,84
.h:     ld c,(hl)
        inc hl
        ld a,(hl)
        inc hl
        push hl
        ld de,22
        add hl,de
        srl a
        rr c
        ld (hl),c
        inc hl
        ld (hl),a
        pop hl
        djnz .h
        pop de
        ld a,d
        or e
        jr z,.fix
        ld c,0                          ; las correcciones: un byte por nota de la escala, un bit por octava
.a:     ld a,(de)
        inc de
        push de
        ld e,a
        ld l,c
        ld h,high PT_NT
        ld b,8
.ab:    rr e
        jr nc,.an
        inc (hl)
        jr nz,.an
        inc hl
        inc (hl)
        dec hl
.an:    ld a,l
        add a,24
        ld l,a
        djnz .ab
        pop de
        inc c
        inc c
        ld a,c
        cp 24
        jr nz,.a
.fix:   ld hl,63h                       ; los retoques de cada tabla
        call pt_rd
        cp 1
        jr z,.st
        ld b,a
        ld a,(pt_ver)
        cp 4
        ret nc
        ld a,b
        cp 2
        ret c
        jr z,.as
        ld hl,PT_NT+43*2
        inc (hl)
        ret
.as:    ld hl,PT_NT+86*2
        inc (hl)
        inc hl
        inc hl
        inc (hl)
        ret
.st:    ld hl,(PT_NT+23*2)
        ld de,13
        add hl,de
        ld (PT_NT+23*2),hl
        ld hl,PT_NT+46*2
        dec (hl)
        ret

; pt_vols: volumen del canal por amplitud. Hasta la 3.4 sin redondear y empezando por otro numero: las dos tablas de los trackers
pt_vols:
        ld hl,PT_VT                     ; la fila 0, todo a cero
        ld de,PT_VT+1
        ld bc,15
        ld (hl),b
        ldir
        ld ix,PT_VT+16
        ld hl,11h
        ld de,0
        ld a,(pt_ver)
        cp 5
        ld a,17h                        ; RLA
        jr nc,.m
        dec l
        ld e,l
        xor a                           ; NOP
.m:     ld (.q),a
        ld b,15
.r:     push hl
        add hl,de
        ex de,hl
        sbc hl,hl
        ld c,16
.c:     ld a,l
.q:     rla
        ld a,h
        adc a,0
        ld (ix+0),a
        inc ix
        add hl,de
        dec c
        jr nz,.c
        pop hl
        ld a,e
        cp 77h
        jr nz,.n
        inc e
.n:     djnz .r
        ret

pb0v3:  dw 0C21h,0B73h,0ACEh,0A33h,09A0h,0916h,0893h,0818h,07A4h,0736h,06CEh,066Dh
pb0v4:  dw 0C22h,0B73h,0ACFh,0A33h,09A1h,0917h,0894h,0819h,07A4h,0737h,06CFh,066Dh
pb1:    dw 0EF8h,0E10h,0D60h,0C80h,0BD8h,0B28h,0A88h,09F0h,0960h,08E0h,0858h,07E0h
pb2v3:  dw 0D3Eh,0C80h,0BCCh,0B22h,0A82h,09ECh,095Ch,08D6h,0858h,07E0h,076Eh,0704h
pb2v4:  dw 0D10h,0C55h,0BA4h,0AFCh,0A5Fh,09CAh,093Dh,08B8h,083Bh,07C5h,0755h,06ECh
pb3:    dw 0CDAh,0C22h,0B73h,0ACFh,0A33h,09A1h,0917h,0894h,0819h,07A4h,0737h,06CFh
pa0v4:  db 40h,0E6h,9Ch,66h,40h,2Ch,20h,30h,48h,6Ch,1Ch,5Ah
pa2v3:  db 0F8h,80h,90h,0C0h,04h,0F0h,0F8h,0ECh,0E0h,0C0h,0FCh,40h
pa2v4:  db 20h,0A8h,40h,0F8h,0BCh,90h,78h,70h,74h,08h,2Ah,50h
pa3:    db 0B4h,40h,0E6h,9Ch,66h,40h,2Ch,20h,30h,48h,6Ch,1Ch
    IF PT_ZX0
        include "dzx0_standard.asm"
    ENDIF
PT_FIN:
