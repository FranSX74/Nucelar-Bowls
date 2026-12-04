; ==========================================================================
; NUCLEAR BOWLS - MSX - MOVDEC: los dibujos (en 0x5BD0)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x05bd0


; ----------------------------------------------------------------------
; DATOS sprites_tipo_1: Los 4 cuadros del tipo 1 (rombo), de 24x24 pixeles: 3
;   bytes por fila, 1 bit por pixel; el primer byte del fichero no llega aqui
;   (el lddr de NB4 copia uno menos) y queda el 0x49D0 de MOVDEC
;   0x5bd0..0x5cf0  (288 bytes)
DATA_sprites_tipo_1:
	defb 006h,0feh,0c0h	; 5bd0
	defb 006h,010h,0c0h	; 5bd3
	defb 006h,028h,0c0h	; 5bd6
	defb 004h,074h,040h	; 5bd9
	defb 000h,0f6h,000h	; 5bdc
	defb 001h,0fbh,000h	; 5bdf
	defb 003h,0fbh,080h	; 5be2
	defb 007h,0fdh,0c0h	; 5be5
	defb 00fh,0fdh,0e0h	; 5be8
	defb 01fh,0feh,0f0h	; 5beb
	defb 03fh,0feh,0f8h	; 5bee
	defb 003h,0ffh,060h	; 5bf1
	defb 03ch,03fh,018h	; 5bf4
	defb 01fh,0c0h,070h	; 5bf7
	defb 00fh,0feh,0e0h	; 5bfa
	defb 007h,0fdh,0c0h	; 5bfd
	defb 003h,0fdh,080h	; 5c00
	defb 001h,0fbh,000h	; 5c03
	defb 000h,0f6h,000h	; 5c06
	defb 004h,074h,040h	; 5c09
	defb 006h,028h,0c0h	; 5c0c
	defb 006h,010h,0c0h	; 5c0f
	defb 006h,0feh,0c0h	; 5c12
	defb 000h,000h,000h	; 5c15
	defb 01dh,0ffh,070h	; 5c18
	defb 01ch,010h,070h	; 5c1b
	defb 018h,038h,030h	; 5c1e
	defb 010h,07ch,010h	; 5c21
	defb 000h,0feh,000h	; 5c24
	defb 001h,0ffh,000h	; 5c27
	defb 003h,0ffh,080h	; 5c2a
	defb 007h,0ffh,0c0h	; 5c2d
	defb 00fh,0ffh,0e0h	; 5c30
	defb 01fh,0ffh,0f0h	; 5c33
	defb 03fh,0ffh,0f8h	; 5c36
	defb 007h,0ffh,0c0h	; 5c39
	defb 038h,0feh,038h	; 5c3c
	defb 01fh,001h,0f0h	; 5c3f
	defb 00fh,0ffh,0e0h	; 5c42
	defb 007h,0ffh,0c0h	; 5c45
	defb 003h,0ffh,080h	; 5c48
	defb 001h,0ffh,000h	; 5c4b
	defb 000h,0feh,000h	; 5c4e
	defb 010h,07ch,010h	; 5c51
	defb 018h,038h,030h	; 5c54
	defb 01ch,010h,070h	; 5c57
	defb 01dh,0ffh,070h	; 5c5a
	defb 000h,000h,000h	; 5c5d
	defb 003h,07fh,060h	; 5c60
	defb 003h,008h,060h	; 5c63
	defb 003h,014h,060h	; 5c66
	defb 002h,02eh,020h	; 5c69
	defb 000h,06fh,000h	; 5c6c
	defb 000h,0dfh,080h	; 5c6f
	defb 001h,0dfh,0c0h	; 5c72
	defb 003h,0bfh,0e0h	; 5c75
	defb 007h,0bfh,0f0h	; 5c78
	defb 00fh,07fh,0f8h	; 5c7b
	defb 01fh,07fh,0fch	; 5c7e
	defb 006h,0ffh,0c0h	; 5c81
	defb 018h,0fch,03ch	; 5c84
	defb 00eh,003h,0f8h	; 5c87
	defb 007h,07fh,0f0h	; 5c8a
	defb 003h,0bfh,0e0h	; 5c8d
	defb 001h,0bfh,0c0h	; 5c90
	defb 000h,0dfh,080h	; 5c93
	defb 000h,06fh,000h	; 5c96
	defb 002h,02eh,020h	; 5c99
	defb 003h,014h,060h	; 5c9c
	defb 003h,008h,060h	; 5c9f
	defb 003h,07fh,060h	; 5ca2
	defb 000h,000h,000h	; 5ca5
	defb 000h,038h,000h	; 5ca8
	defb 000h,010h,000h	; 5cab
	defb 000h,028h,000h	; 5cae
	defb 000h,06ch,000h	; 5cb1
	defb 000h,0eeh,000h	; 5cb4
	defb 001h,0efh,000h	; 5cb7
	defb 003h,0efh,080h	; 5cba
	defb 007h,0efh,0c0h	; 5cbd
	defb 00fh,0efh,0e0h	; 5cc0
	defb 01fh,0efh,0f0h	; 5cc3
	defb 03fh,0efh,0f8h	; 5cc6
	defb 007h,0efh,0c0h	; 5cc9
	defb 038h,0eeh,038h	; 5ccc
	defb 01fh,001h,0f0h	; 5ccf
	defb 00fh,0efh,0e0h	; 5cd2
	defb 007h,0efh,0c0h	; 5cd5
	defb 003h,0efh,080h	; 5cd8
	defb 001h,0efh,000h	; 5cdb
	defb 000h,0eeh,000h	; 5cde
	defb 000h,06ch,000h	; 5ce1
	defb 000h,028h,000h	; 5ce4
	defb 000h,010h,000h	; 5ce7
	defb 000h,038h,000h	; 5cea
	defb 000h,000h,000h	; 5ced

; ----------------------------------------------------------------------
; DATOS sprites_tipo_2: Los 4 cuadros del tipo 2 (robot con antena), de 24x24
;   pixeles: 3 bytes por fila, 1 bit por pixel
;   0x5cf0..0x5e10  (288 bytes)
DATA_sprites_tipo_2:
	defb 000h,000h,000h	; 5cf0
	defb 000h,000h,0f0h	; 5cf3
	defb 000h,0ffh,00ch	; 5cf6
	defb 000h,003h,0fch	; 5cf9
	defb 001h,0fdh,004h	; 5cfc
	defb 002h,005h,01ch	; 5cff
	defb 002h,01dh,0f8h	; 5d02
	defb 002h,063h,0f0h	; 5d05
	defb 001h,09eh,000h	; 5d08
	defb 000h,078h,0f0h	; 5d0b
	defb 000h,000h,000h	; 5d0e
	defb 000h,000h,0f0h	; 5d11
	defb 000h,000h,000h	; 5d14
	defb 000h,007h,0f8h	; 5d17
	defb 001h,00eh,034h	; 5d1a
	defb 005h,081h,0d4h	; 5d1d
	defb 015h,054h,094h	; 5d20
	defb 005h,081h,0d4h	; 5d23
	defb 001h,00eh,03ch	; 5d26
	defb 000h,000h,000h	; 5d29
	defb 000h,01fh,0f8h	; 5d2c
	defb 000h,024h,044h	; 5d2f
	defb 000h,024h,044h	; 5d32
	defb 000h,01fh,0f8h	; 5d35
	defb 000h,000h,0f0h	; 5d38
	defb 000h,0ffh,00ch	; 5d3b
	defb 000h,003h,0fch	; 5d3e
	defb 001h,0fdh,004h	; 5d41
	defb 002h,005h,01ch	; 5d44
	defb 002h,01dh,0f8h	; 5d47
	defb 002h,063h,080h	; 5d4a
	defb 001h,09eh,070h	; 5d4d
	defb 000h,078h,000h	; 5d50
	defb 000h,000h,0f0h	; 5d53
	defb 000h,000h,000h	; 5d56
	defb 000h,000h,0f0h	; 5d59
	defb 000h,000h,000h	; 5d5c
	defb 000h,007h,0f8h	; 5d5f
	defb 002h,00eh,034h	; 5d62
	defb 00bh,001h,0d4h	; 5d65
	defb 02ah,054h,094h	; 5d68
	defb 00bh,001h,0d4h	; 5d6b
	defb 002h,00eh,03ch	; 5d6e
	defb 000h,000h,000h	; 5d71
	defb 000h,01fh,0f8h	; 5d74
	defb 000h,022h,024h	; 5d77
	defb 000h,022h,024h	; 5d7a
	defb 000h,01fh,0f8h	; 5d7d
	defb 000h,000h,000h	; 5d80
	defb 000h,000h,0f0h	; 5d83
	defb 000h,0ffh,00ch	; 5d86
	defb 000h,003h,0fch	; 5d89
	defb 001h,0fdh,004h	; 5d8c
	defb 002h,005h,01ch	; 5d8f
	defb 002h,01dh,0f8h	; 5d92
	defb 002h,063h,0f0h	; 5d95
	defb 001h,09eh,000h	; 5d98
	defb 000h,078h,0f0h	; 5d9b
	defb 000h,000h,000h	; 5d9e
	defb 000h,000h,0f0h	; 5da1
	defb 000h,000h,000h	; 5da4
	defb 000h,007h,0f8h	; 5da7
	defb 004h,00eh,034h	; 5daa
	defb 016h,001h,0d4h	; 5dad
	defb 055h,054h,094h	; 5db0
	defb 016h,001h,0d4h	; 5db3
	defb 004h,00eh,03ch	; 5db6
	defb 000h,000h,000h	; 5db9
	defb 000h,01fh,0f8h	; 5dbc
	defb 000h,031h,014h	; 5dbf
	defb 000h,031h,014h	; 5dc2
	defb 000h,01fh,0f8h	; 5dc5
	defb 000h,000h,0f0h	; 5dc8
	defb 000h,0ffh,00ch	; 5dcb
	defb 000h,003h,0fch	; 5dce
	defb 001h,0fdh,004h	; 5dd1
	defb 002h,005h,01ch	; 5dd4
	defb 002h,01dh,0f8h	; 5dd7
	defb 002h,063h,080h	; 5dda
	defb 001h,09eh,070h	; 5ddd
	defb 000h,078h,000h	; 5de0
	defb 000h,000h,0f0h	; 5de3
	defb 000h,000h,000h	; 5de6
	defb 000h,000h,0f0h	; 5de9
	defb 000h,000h,000h	; 5dec
	defb 000h,007h,0f8h	; 5def
	defb 002h,00eh,034h	; 5df2
	defb 00bh,001h,0d4h	; 5df5
	defb 02ah,054h,094h	; 5df8
	defb 00bh,001h,0d4h	; 5dfb
	defb 002h,00eh,03ch	; 5dfe
	defb 000h,000h,000h	; 5e01
	defb 000h,01fh,0f8h	; 5e04
	defb 000h,028h,08ch	; 5e07
	defb 000h,028h,08ch	; 5e0a
	defb 000h,01fh,0f8h	; 5e0d

; ----------------------------------------------------------------------
; DATOS sprites_tipo_3: Los 5 cuadros del tipo 3 (conejo), de 24x24 pixeles: 3
;   bytes por fila, 1 bit por pixel
;   0x5e10..0x5f78  (360 bytes)
DATA_sprites_tipo_3:
	defb 000h,000h,000h	; 5e10
	defb 07fh,000h,0feh	; 5e13
	defb 023h,081h,0c4h	; 5e16
	defb 019h,0c3h,098h	; 5e19
	defb 00ch,0c3h,030h	; 5e1c
	defb 004h,066h,020h	; 5e1f
	defb 007h,0e7h,0e0h	; 5e22
	defb 003h,081h,0c0h	; 5e25
	defb 000h,07eh,000h	; 5e28
	defb 001h,0bdh,080h	; 5e2b
	defb 00ah,066h,050h	; 5e2e
	defb 01bh,0ffh,0d8h	; 5e31
	defb 01ah,099h,058h	; 5e34
	defb 003h,000h,0c0h	; 5e37
	defb 039h,081h,09ch	; 5e3a
	defb 032h,0c3h,04ch	; 5e3d
	defb 073h,07eh,0ceh	; 5e40
	defb 079h,099h,09eh	; 5e43
	defb 065h,0e7h,0a6h	; 5e46
	defb 050h,000h,00ah	; 5e49
	defb 001h,0e7h,080h	; 5e4c
	defb 003h,0e7h,0c0h	; 5e4f
	defb 007h,081h,0e0h	; 5e52
	defb 000h,000h,000h	; 5e55
	defb 000h,000h,000h	; 5e58
	defb 000h,000h,000h	; 5e5b
	defb 003h,081h,0c0h	; 5e5e
	defb 00fh,042h,0f0h	; 5e61
	defb 01ch,0c3h,038h	; 5e64
	defb 038h,066h,01ch	; 5e67
	defb 006h,0e7h,060h	; 5e6a
	defb 003h,081h,0c0h	; 5e6d
	defb 000h,07eh,000h	; 5e70
	defb 001h,0bdh,080h	; 5e73
	defb 00ah,066h,050h	; 5e76
	defb 01bh,0ffh,0d8h	; 5e79
	defb 03ah,0ffh,05ch	; 5e7c
	defb 003h,05ah,0c0h	; 5e7f
	defb 039h,081h,09ch	; 5e82
	defb 062h,0c3h,046h	; 5e85
	defb 073h,07eh,0ceh	; 5e88
	defb 071h,099h,08eh	; 5e8b
	defb 049h,0e7h,092h	; 5e8e
	defb 020h,000h,004h	; 5e91
	defb 001h,0e7h,080h	; 5e94
	defb 003h,0e7h,0c0h	; 5e97
	defb 003h,0c3h,0c0h	; 5e9a
	defb 000h,000h,000h	; 5e9d
	defb 000h,000h,000h	; 5ea0
	defb 000h,000h,000h	; 5ea3
	defb 000h,000h,000h	; 5ea6
	defb 000h,0e7h,000h	; 5ea9
	defb 001h,000h,080h	; 5eac
	defb 002h,066h,040h	; 5eaf
	defb 004h,0e7h,020h	; 5eb2
	defb 003h,081h,0c0h	; 5eb5
	defb 002h,07eh,040h	; 5eb8
	defb 001h,0bdh,080h	; 5ebb
	defb 00ah,066h,050h	; 5ebe
	defb 01bh,0ffh,0d8h	; 5ec1
	defb 03ah,0ffh,05ch	; 5ec4
	defb 003h,07eh,0c0h	; 5ec7
	defb 071h,099h,08eh	; 5eca
	defb 062h,0c3h,046h	; 5ecd
	defb 0e3h,066h,0c7h	; 5ed0
	defb 0e1h,0bdh,087h	; 5ed3
	defb 091h,0c3h,089h	; 5ed6
	defb 040h,000h,002h	; 5ed9
	defb 001h,0e7h,080h	; 5edc
	defb 001h,0e7h,080h	; 5edf
	defb 000h,0e7h,000h	; 5ee2
	defb 000h,066h,000h	; 5ee5
	defb 000h,000h,000h	; 5ee8
	defb 000h,000h,000h	; 5eeb
	defb 000h,000h,000h	; 5eee
	defb 000h,000h,000h	; 5ef1
	defb 000h,000h,000h	; 5ef4
	defb 001h,0e7h,080h	; 5ef7
	defb 003h,066h,0c0h	; 5efa
	defb 002h,0dbh,040h	; 5efd
	defb 006h,0bdh,060h	; 5f00
	defb 006h,099h,060h	; 5f03
	defb 00bh,0bdh,0d0h	; 5f06
	defb 019h,0dbh,098h	; 5f09
	defb 01ah,024h,058h	; 5f0c
	defb 003h,07eh,0c0h	; 5f0f
	defb 039h,099h,09ch	; 5f12
	defb 032h,0c3h,04ch	; 5f15
	defb 073h,07eh,0ceh	; 5f18
	defb 079h,099h,09eh	; 5f1b
	defb 065h,0e7h,0a6h	; 5f1e
	defb 050h,000h,00ah	; 5f21
	defb 001h,0e7h,080h	; 5f24
	defb 003h,0e7h,0c0h	; 5f27
	defb 003h,0c3h,0c0h	; 5f2a
	defb 000h,000h,000h	; 5f2d
	defb 000h,000h,000h	; 5f30
	defb 000h,000h,000h	; 5f33
	defb 003h,081h,0c0h	; 5f36
	defb 00fh,042h,0f0h	; 5f39
	defb 01ch,0c3h,038h	; 5f3c
	defb 038h,066h,01ch	; 5f3f
	defb 006h,0e7h,060h	; 5f42
	defb 003h,081h,0c0h	; 5f45
	defb 000h,07eh,000h	; 5f48
	defb 001h,0bdh,080h	; 5f4b
	defb 00ah,066h,050h	; 5f4e
	defb 01bh,0ffh,0d8h	; 5f51
	defb 01ah,0ffh,058h	; 5f54
	defb 003h,05ah,0c0h	; 5f57
	defb 039h,081h,09ch	; 5f5a
	defb 032h,0c3h,04ch	; 5f5d
	defb 073h,07eh,0ceh	; 5f60
	defb 079h,099h,09eh	; 5f63
	defb 065h,0e7h,0a6h	; 5f66
	defb 050h,000h,00ah	; 5f69
	defb 001h,0e7h,080h	; 5f6c
	defb 003h,0e7h,0c0h	; 5f6f
	defb 007h,081h,0e0h	; 5f72
	defb 000h,000h,000h	; 5f75

; ----------------------------------------------------------------------
; DATOS sprites_tipo_4: Los 4 cuadros del tipo 4 (cara), de 24x24 pixeles: 3
;   bytes por fila, 1 bit por pixel
;   0x5f78..0x6098  (288 bytes)
DATA_sprites_tipo_4:
	defb 000h,000h,000h	; 5f78
	defb 000h,000h,000h	; 5f7b
	defb 000h,000h,000h	; 5f7e
	defb 010h,03ch,008h	; 5f81
	defb 010h,0ffh,008h	; 5f84
	defb 011h,0ffh,088h	; 5f87
	defb 012h,03ch,048h	; 5f8a
	defb 015h,0dbh,0a8h	; 5f8d
	defb 015h,099h,0a8h	; 5f90
	defb 02dh,0dbh,0b4h	; 5f93
	defb 02eh,024h,074h	; 5f96
	defb 02fh,0dbh,0f4h	; 5f99
	defb 02fh,0bdh,0f4h	; 5f9c
	defb 02fh,0bdh,0f4h	; 5f9f
	defb 017h,0c3h,0e8h	; 5fa2
	defb 007h,0ffh,0e0h	; 5fa5
	defb 003h,0bdh,0c0h	; 5fa8
	defb 005h,0c3h,0a0h	; 5fab
	defb 006h,0ffh,060h	; 5fae
	defb 003h,03ch,0c0h	; 5fb1
	defb 001h,081h,080h	; 5fb4
	defb 000h,0bdh,000h	; 5fb7
	defb 000h,03ch,000h	; 5fba
	defb 000h,000h,000h	; 5fbd
	defb 000h,000h,000h	; 5fc0
	defb 000h,000h,000h	; 5fc3
	defb 000h,000h,000h	; 5fc6
	defb 008h,018h,010h	; 5fc9
	defb 008h,07eh,010h	; 5fcc
	defb 008h,099h,010h	; 5fcf
	defb 009h,05ah,090h	; 5fd2
	defb 009h,018h,090h	; 5fd5
	defb 00bh,05ah,0d0h	; 5fd8
	defb 00bh,081h,0d0h	; 5fdb
	defb 017h,0dbh,0e8h	; 5fde
	defb 017h,0bdh,0e8h	; 5fe1
	defb 017h,0bdh,0e8h	; 5fe4
	defb 00bh,0bdh,0d0h	; 5fe7
	defb 003h,0c3h,0c0h	; 5fea
	defb 001h,0ffh,080h	; 5fed
	defb 001h,0e7h,080h	; 5ff0
	defb 002h,0e7h,040h	; 5ff3
	defb 003h,07eh,0c0h	; 5ff6
	defb 001h,099h,080h	; 5ff9
	defb 000h,0c3h,000h	; 5ffc
	defb 000h,05ah,000h	; 5fff
	defb 000h,000h,000h	; 6002
	defb 000h,000h,000h	; 6005
	defb 000h,000h,000h	; 6008
	defb 000h,000h,000h	; 600b
	defb 000h,000h,000h	; 600e
	defb 010h,03ch,008h	; 6011
	defb 010h,0ffh,008h	; 6014
	defb 011h,0ffh,088h	; 6017
	defb 012h,03ch,048h	; 601a
	defb 015h,0dbh,0a8h	; 601d
	defb 015h,099h,0a8h	; 6020
	defb 02dh,0dbh,0b4h	; 6023
	defb 02eh,024h,074h	; 6026
	defb 02fh,0dbh,0f4h	; 6029
	defb 02fh,0bdh,0f4h	; 602c
	defb 02fh,0bdh,0f4h	; 602f
	defb 017h,0c3h,0e8h	; 6032
	defb 007h,0ffh,0e0h	; 6035
	defb 003h,0c3h,0c0h	; 6038
	defb 005h,0bdh,0a0h	; 603b
	defb 006h,0ffh,060h	; 603e
	defb 003h,03ch,0c0h	; 6041
	defb 001h,081h,080h	; 6044
	defb 000h,0bdh,000h	; 6047
	defb 000h,03ch,000h	; 604a
	defb 000h,000h,000h	; 604d
	defb 000h,000h,000h	; 6050
	defb 000h,000h,000h	; 6053
	defb 000h,000h,000h	; 6056
	defb 010h,000h,008h	; 6059
	defb 010h,03ch,008h	; 605c
	defb 010h,0ffh,008h	; 605f
	defb 011h,018h,088h	; 6062
	defb 012h,0dbh,048h	; 6065
	defb 016h,099h,068h	; 6068
	defb 017h,018h,0e8h	; 606b
	defb 02fh,0e7h,0f4h	; 606e
	defb 02fh,099h,0f4h	; 6071
	defb 02fh,07eh,0f4h	; 6074
	defb 017h,07eh,0e8h	; 6077
	defb 007h,081h,0e0h	; 607a
	defb 003h,0ffh,0c0h	; 607d
	defb 005h,081h,0a0h	; 6080
	defb 006h,0c3h,060h	; 6083
	defb 003h,03ch,0c0h	; 6086
	defb 001h,081h,080h	; 6089
	defb 000h,03ch,000h	; 608c
	defb 000h,000h,000h	; 608f
	defb 000h,000h,000h	; 6092
	defb 000h,000h,000h	; 6095

; ----------------------------------------------------------------------
; DATOS sprites_tipo_5: Los 4 cuadros del tipo 5 (robot con antorcha), de
;   24x24 pixeles: 3 bytes por fila, 1 bit por pixel
;   0x6098..0x61b8  (288 bytes)
DATA_sprites_tipo_5:
	defb 000h,000h,000h	; 6098
	defb 000h,002h,040h	; 609b
	defb 000h,004h,080h	; 609e
	defb 000h,03dh,000h	; 60a1
	defb 000h,07dh,050h	; 60a4
	defb 000h,084h,050h	; 60a7
	defb 000h,08fh,0d0h	; 60aa
	defb 000h,07fh,090h	; 60ad
	defb 000h,000h,000h	; 60b0
	defb 00dh,01fh,0b8h	; 60b3
	defb 001h,03ch,0d8h	; 60b6
	defb 000h,083h,040h	; 60b9
	defb 000h,0abh,058h	; 60bc
	defb 000h,080h,0d8h	; 60bf
	defb 001h,03fh,0b8h	; 60c2
	defb 00dh,015h,078h	; 60c5
	defb 000h,000h,000h	; 60c8
	defb 000h,01bh,038h	; 60cb
	defb 000h,00ah,010h	; 60ce
	defb 000h,00ah,000h	; 60d1
	defb 000h,015h,000h	; 60d4
	defb 000h,000h,000h	; 60d7
	defb 000h,01fh,000h	; 60da
	defb 000h,00eh,000h	; 60dd
	defb 000h,000h,000h	; 60e0
	defb 000h,004h,080h	; 60e3
	defb 000h,009h,000h	; 60e6
	defb 000h,07ah,000h	; 60e9
	defb 000h,0fah,080h	; 60ec
	defb 001h,008h,090h	; 60ef
	defb 001h,01fh,090h	; 60f2
	defb 000h,0ffh,010h	; 60f5
	defb 000h,000h,000h	; 60f8
	defb 000h,01fh,0b8h	; 60fb
	defb 01bh,03ch,0d8h	; 60fe
	defb 001h,083h,040h	; 6101
	defb 000h,0abh,058h	; 6104
	defb 001h,080h,0d8h	; 6107
	defb 01bh,03fh,0b8h	; 610a
	defb 000h,015h,078h	; 610d
	defb 000h,000h,000h	; 6110
	defb 000h,01bh,010h	; 6113
	defb 000h,00ah,038h	; 6116
	defb 000h,00ah,010h	; 6119
	defb 000h,014h,000h	; 611c
	defb 000h,011h,000h	; 611f
	defb 000h,007h,000h	; 6122
	defb 000h,00eh,000h	; 6125
	defb 000h,000h,000h	; 6128
	defb 000h,002h,040h	; 612b
	defb 000h,004h,080h	; 612e
	defb 000h,03dh,000h	; 6131
	defb 000h,07dh,040h	; 6134
	defb 000h,084h,040h	; 6137
	defb 000h,08fh,0d0h	; 613a
	defb 000h,07fh,090h	; 613d
	defb 000h,000h,000h	; 6140
	defb 000h,01fh,0b8h	; 6143
	defb 000h,03ch,0d8h	; 6146
	defb 01bh,083h,040h	; 6149
	defb 000h,0abh,058h	; 614c
	defb 01bh,080h,0d8h	; 614f
	defb 000h,03fh,0b8h	; 6152
	defb 000h,015h,078h	; 6155
	defb 000h,000h,000h	; 6158
	defb 000h,01bh,010h	; 615b
	defb 000h,00ah,010h	; 615e
	defb 000h,00ah,038h	; 6161
	defb 000h,015h,010h	; 6164
	defb 000h,011h,000h	; 6167
	defb 000h,01bh,000h	; 616a
	defb 000h,00ah,000h	; 616d
	defb 000h,000h,000h	; 6170
	defb 000h,004h,080h	; 6173
	defb 000h,009h,000h	; 6176
	defb 000h,07ah,000h	; 6179
	defb 000h,0fah,080h	; 617c
	defb 001h,008h,090h	; 617f
	defb 001h,01fh,090h	; 6182
	defb 000h,0ffh,010h	; 6185
	defb 000h,000h,000h	; 6188
	defb 000h,01fh,0b8h	; 618b
	defb 01bh,03ch,0d8h	; 618e
	defb 001h,083h,040h	; 6191
	defb 000h,0abh,058h	; 6194
	defb 001h,080h,0d8h	; 6197
	defb 01bh,03fh,0b8h	; 619a
	defb 000h,015h,078h	; 619d
	defb 000h,000h,000h	; 61a0
	defb 000h,01bh,010h	; 61a3
	defb 000h,00ah,038h	; 61a6
	defb 000h,00ah,010h	; 61a9
	defb 000h,005h,000h	; 61ac
	defb 000h,011h,000h	; 61af
	defb 000h,01ch,000h	; 61b2
	defb 000h,00eh,000h	; 61b5

; ----------------------------------------------------------------------
; DATOS sprites_tipo_6: Los 2 cuadros del tipo 6 (piedra), de 24x24 pixeles: 3
;   bytes por fila, 1 bit por pixel
;   0x61b8..0x6248  (144 bytes)
DATA_sprites_tipo_6:
	defb 000h,000h,000h	; 61b8
	defb 000h,078h,000h	; 61bb
	defb 001h,09eh,000h	; 61be
	defb 003h,07fh,000h	; 61c1
	defb 006h,0fch,080h	; 61c4
	defb 001h,03fh,0c0h	; 61c7
	defb 01eh,0dfh,0c0h	; 61ca
	defb 063h,02eh,0b0h	; 61cd
	defb 0ddh,0d1h,0b8h	; 61d0
	defb 0beh,0efh,068h	; 61d3
	defb 0ffh,0e0h,0ech	; 61d6
	defb 0ffh,0eeh,0f4h	; 61d9
	defb 0bfh,0efh,074h	; 61dc
	defb 04eh,06fh,074h	; 61df
	defb 031h,0dfh,048h	; 61e2
	defb 00eh,03ah,0b0h	; 61e5
	defb 001h,0f6h,0c0h	; 61e8
	defb 001h,008h,000h	; 61eb
	defb 000h,0f0h,000h	; 61ee
	defb 000h,000h,000h	; 61f1
	defb 000h,000h,000h	; 61f4
	defb 000h,000h,000h	; 61f7
	defb 000h,000h,000h	; 61fa
	defb 000h,000h,000h	; 61fd
	defb 000h,000h,000h	; 6200
	defb 000h,000h,000h	; 6203
	defb 000h,078h,000h	; 6206
	defb 001h,08ch,000h	; 6209
	defb 003h,07fh,000h	; 620c
	defb 001h,0bch,080h	; 620f
	defb 006h,05fh,0c0h	; 6212
	defb 019h,0afh,080h	; 6215
	defb 026h,0d7h,060h	; 6218
	defb 05fh,0e9h,070h	; 621b
	defb 07fh,0e6h,0e8h	; 621e
	defb 07fh,0a8h,0e8h	; 6221
	defb 04fh,06fh,068h	; 6224
	defb 030h,0dfh,058h	; 6227
	defb 00fh,03dh,070h	; 622a
	defb 000h,0f2h,0c0h	; 622d
	defb 001h,08ch,000h	; 6230
	defb 000h,0f0h,000h	; 6233
	defb 000h,000h,000h	; 6236
	defb 000h,000h,000h	; 6239
	defb 000h,000h,000h	; 623c
	defb 000h,000h,000h	; 623f
	defb 000h,000h,000h	; 6242
	defb 000h,000h,000h	; 6245

; ----------------------------------------------------------------------
; DATOS sprites_tipo_7: Los 4 cuadros del tipo 7 (gusano), de 16x32 pixeles: 2
;   bytes por fila, 1 bit por pixel
;   0x6248..0x6348  (256 bytes)
DATA_sprites_tipo_7:
	defb 000h,000h	; 6248
	defb 003h,0c0h	; 624a
	defb 006h,060h	; 624c
	defb 00eh,070h	; 624e
	defb 003h,0c0h	; 6250
	defb 01ch,038h	; 6252
	defb 013h,0c8h	; 6254
	defb 055h,0aah	; 6256
	defb 0dfh,0fbh	; 6258
	defb 0dbh,0dbh	; 625a
	defb 08ch,031h	; 625c
	defb 0edh,0b7h	; 625e
	defb 077h,0eeh	; 6260
	defb 03bh,0dch	; 6262
	defb 000h,000h	; 6264
	defb 000h,0c0h	; 6266
	defb 003h,080h	; 6268
	defb 000h,000h	; 626a
	defb 001h,080h	; 626c
	defb 000h,0c0h	; 626e
	defb 003h,080h	; 6270
	defb 000h,000h	; 6272
	defb 001h,080h	; 6274
	defb 000h,0c0h	; 6276
	defb 003h,080h	; 6278
	defb 000h,000h	; 627a
	defb 001h,080h	; 627c
	defb 000h,0c0h	; 627e
	defb 003h,080h	; 6280
	defb 000h,000h	; 6282
	defb 001h,080h	; 6284
	defb 000h,0c0h	; 6286
	defb 000h,000h	; 6288
	defb 000h,000h	; 628a
	defb 000h,000h	; 628c
	defb 000h,000h	; 628e
	defb 003h,0c0h	; 6290
	defb 006h,060h	; 6292
	defb 00eh,070h	; 6294
	defb 003h,0c0h	; 6296
	defb 01ch,038h	; 6298
	defb 013h,0c8h	; 629a
	defb 055h,0aah	; 629c
	defb 0dfh,0fbh	; 629e
	defb 0dbh,0dbh	; 62a0
	defb 08ch,031h	; 62a2
	defb 0ech,037h	; 62a4
	defb 075h,0aeh	; 62a6
	defb 03bh,0dch	; 62a8
	defb 000h,000h	; 62aa
	defb 001h,0c0h	; 62ac
	defb 003h,080h	; 62ae
	defb 000h,000h	; 62b0
	defb 001h,0c0h	; 62b2
	defb 003h,080h	; 62b4
	defb 000h,000h	; 62b6
	defb 001h,0c0h	; 62b8
	defb 003h,080h	; 62ba
	defb 000h,000h	; 62bc
	defb 001h,0c0h	; 62be
	defb 003h,080h	; 62c0
	defb 000h,000h	; 62c2
	defb 001h,080h	; 62c4
	defb 000h,0c0h	; 62c6
	defb 000h,000h	; 62c8
	defb 000h,000h	; 62ca
	defb 000h,000h	; 62cc
	defb 000h,000h	; 62ce
	defb 000h,000h	; 62d0
	defb 000h,000h	; 62d2
	defb 000h,000h	; 62d4
	defb 003h,0c0h	; 62d6
	defb 006h,060h	; 62d8
	defb 00eh,070h	; 62da
	defb 003h,0c0h	; 62dc
	defb 01ch,038h	; 62de
	defb 013h,0c8h	; 62e0
	defb 055h,0aah	; 62e2
	defb 0dfh,0fbh	; 62e4
	defb 0cbh,0d3h	; 62e6
	defb 08ch,031h	; 62e8
	defb 0edh,0b7h	; 62ea
	defb 077h,0eeh	; 62ec
	defb 038h,01ch	; 62ee
	defb 003h,0c0h	; 62f0
	defb 000h,000h	; 62f2
	defb 003h,0c0h	; 62f4
	defb 000h,000h	; 62f6
	defb 003h,0c0h	; 62f8
	defb 000h,000h	; 62fa
	defb 003h,0c0h	; 62fc
	defb 000h,000h	; 62fe
	defb 003h,0c0h	; 6300
	defb 000h,000h	; 6302
	defb 001h,080h	; 6304
	defb 000h,0c0h	; 6306
	defb 000h,000h	; 6308
	defb 000h,000h	; 630a
	defb 000h,000h	; 630c
	defb 000h,000h	; 630e
	defb 003h,0c0h	; 6310
	defb 006h,060h	; 6312
	defb 00eh,070h	; 6314
	defb 003h,0c0h	; 6316
	defb 01ch,038h	; 6318
	defb 013h,0c8h	; 631a
	defb 055h,0aah	; 631c
	defb 0dfh,0fbh	; 631e
	defb 0dbh,0dbh	; 6320
	defb 08ch,031h	; 6322
	defb 0ech,037h	; 6324
	defb 075h,0aeh	; 6326
	defb 03bh,0dch	; 6328
	defb 000h,000h	; 632a
	defb 001h,0c0h	; 632c
	defb 003h,080h	; 632e
	defb 000h,000h	; 6330
	defb 001h,0c0h	; 6332
	defb 003h,080h	; 6334
	defb 000h,000h	; 6336
	defb 001h,0c0h	; 6338
	defb 003h,080h	; 633a
	defb 000h,000h	; 633c
	defb 001h,0c0h	; 633e
	defb 003h,080h	; 6340
	defb 000h,000h	; 6342
	defb 001h,080h	; 6344
	defb 000h,0c0h	; 6346

; ----------------------------------------------------------------------
; DATOS sprites_tipo_8: Los 8 cuadros del tipo 8 (planta), de 24x24 pixeles: 3
;   bytes por fila, 1 bit por pixel
;   0x6348..0x6588  (576 bytes)
DATA_sprites_tipo_8:
	defb 000h,000h,000h	; 6348
	defb 000h,036h,000h	; 634b
	defb 000h,049h,000h	; 634e
	defb 000h,0ffh,080h	; 6351
	defb 011h,088h,0c0h	; 6354
	defb 016h,088h,0c0h	; 6357
	defb 016h,0ffh,0c0h	; 635a
	defb 011h,000h,000h	; 635d
	defb 000h,0ffh,000h	; 6360
	defb 000h,000h,000h	; 6363
	defb 000h,05ah,000h	; 6366
	defb 000h,018h,000h	; 6369
	defb 000h,018h,000h	; 636c
	defb 000h,018h,040h	; 636f
	defb 000h,018h,040h	; 6372
	defb 000h,018h,040h	; 6375
	defb 000h,000h,040h	; 6378
	defb 000h,07eh,040h	; 637b
	defb 000h,08bh,040h	; 637e
	defb 001h,01dh,0a0h	; 6381
	defb 006h,00eh,0e0h	; 6384
	defb 01bh,0ffh,0d0h	; 6387
	defb 00ch,000h,030h	; 638a
	defb 007h,0ffh,0e0h	; 638d
	defb 000h,000h,000h	; 6390
	defb 000h,034h,000h	; 6393
	defb 000h,04ah,000h	; 6396
	defb 001h,0ffh,000h	; 6399
	defb 002h,0c9h,000h	; 639c
	defb 005h,049h,000h	; 639f
	defb 005h,07eh,000h	; 63a2
	defb 002h,080h,000h	; 63a5
	defb 000h,07eh,000h	; 63a8
	defb 000h,000h,000h	; 63ab
	defb 000h,05ah,000h	; 63ae
	defb 000h,018h,000h	; 63b1
	defb 000h,018h,000h	; 63b4
	defb 000h,018h,010h	; 63b7
	defb 000h,018h,020h	; 63ba
	defb 000h,018h,020h	; 63bd
	defb 000h,000h,040h	; 63c0
	defb 000h,07eh,040h	; 63c3
	defb 000h,08bh,040h	; 63c6
	defb 001h,01dh,0a0h	; 63c9
	defb 006h,00eh,0e0h	; 63cc
	defb 01bh,0ffh,0d0h	; 63cf
	defb 00ch,000h,030h	; 63d2
	defb 007h,0ffh,0e0h	; 63d5
	defb 000h,000h,000h	; 63d8
	defb 000h,018h,000h	; 63db
	defb 000h,024h,000h	; 63de
	defb 000h,07eh,000h	; 63e1
	defb 000h,024h,000h	; 63e4
	defb 000h,0e7h,000h	; 63e7
	defb 000h,07eh,000h	; 63ea
	defb 000h,000h,000h	; 63ed
	defb 000h,03ch,000h	; 63f0
	defb 000h,000h,000h	; 63f3
	defb 000h,05ah,000h	; 63f6
	defb 000h,018h,000h	; 63f9
	defb 000h,018h,000h	; 63fc
	defb 000h,018h,000h	; 63ff
	defb 000h,018h,018h	; 6402
	defb 000h,018h,020h	; 6405
	defb 000h,000h,020h	; 6408
	defb 000h,07eh,040h	; 640b
	defb 000h,08bh,040h	; 640e
	defb 001h,01dh,0a0h	; 6411
	defb 006h,00eh,0e0h	; 6414
	defb 01bh,0ffh,0d0h	; 6417
	defb 00ch,000h,030h	; 641a
	defb 007h,0ffh,0e0h	; 641d
	defb 000h,000h,000h	; 6420
	defb 000h,02ch,000h	; 6423
	defb 000h,052h,000h	; 6426
	defb 000h,0ffh,080h	; 6429
	defb 000h,093h,040h	; 642c
	defb 000h,092h,0a0h	; 642f
	defb 000h,07eh,0a0h	; 6432
	defb 000h,001h,040h	; 6435
	defb 000h,07eh,000h	; 6438
	defb 000h,000h,000h	; 643b
	defb 000h,05ah,000h	; 643e
	defb 000h,018h,000h	; 6441
	defb 000h,018h,000h	; 6444
	defb 000h,018h,010h	; 6447
	defb 000h,018h,020h	; 644a
	defb 000h,018h,020h	; 644d
	defb 000h,000h,040h	; 6450
	defb 000h,07eh,040h	; 6453
	defb 000h,08bh,040h	; 6456
	defb 001h,01dh,0a0h	; 6459
	defb 006h,00eh,0e0h	; 645c
	defb 01bh,0ffh,0d0h	; 645f
	defb 00ch,000h,030h	; 6462
	defb 007h,0ffh,0e0h	; 6465
	defb 000h,000h,000h	; 6468
	defb 000h,06ch,000h	; 646b
	defb 000h,092h,000h	; 646e
	defb 001h,0ffh,000h	; 6471
	defb 003h,011h,088h	; 6474
	defb 003h,011h,068h	; 6477
	defb 003h,0ffh,068h	; 647a
	defb 000h,000h,088h	; 647d
	defb 000h,0ffh,000h	; 6480
	defb 000h,000h,000h	; 6483
	defb 000h,05ah,000h	; 6486
	defb 000h,018h,000h	; 6489
	defb 000h,018h,000h	; 648c
	defb 000h,018h,040h	; 648f
	defb 000h,018h,040h	; 6492
	defb 000h,018h,040h	; 6495
	defb 000h,000h,040h	; 6498
	defb 000h,07eh,040h	; 649b
	defb 000h,08bh,040h	; 649e
	defb 001h,01dh,0a0h	; 64a1
	defb 006h,00eh,0e0h	; 64a4
	defb 01bh,0ffh,0d0h	; 64a7
	defb 00ch,000h,030h	; 64aa
	defb 007h,0ffh,0e0h	; 64ad
	defb 000h,000h,000h	; 64b0
	defb 000h,02ch,000h	; 64b3
	defb 000h,052h,000h	; 64b6
	defb 000h,0ffh,080h	; 64b9
	defb 000h,093h,040h	; 64bc
	defb 000h,092h,0a0h	; 64bf
	defb 000h,07eh,0a0h	; 64c2
	defb 000h,001h,040h	; 64c5
	defb 000h,07eh,000h	; 64c8
	defb 000h,000h,000h	; 64cb
	defb 000h,05ah,000h	; 64ce
	defb 000h,018h,000h	; 64d1
	defb 000h,018h,000h	; 64d4
	defb 000h,019h,000h	; 64d7
	defb 000h,018h,080h	; 64da
	defb 000h,018h,080h	; 64dd
	defb 000h,000h,040h	; 64e0
	defb 000h,07eh,040h	; 64e3
	defb 000h,08bh,040h	; 64e6
	defb 001h,01dh,0a0h	; 64e9
	defb 006h,00eh,0e0h	; 64ec
	defb 01bh,0ffh,0d0h	; 64ef
	defb 00ch,000h,030h	; 64f2
	defb 007h,0ffh,0e0h	; 64f5
	defb 000h,000h,000h	; 64f8
	defb 000h,018h,000h	; 64fb
	defb 000h,024h,000h	; 64fe
	defb 000h,07eh,000h	; 6501
	defb 000h,024h,000h	; 6504
	defb 000h,0e7h,000h	; 6507
	defb 000h,07eh,000h	; 650a
	defb 000h,000h,000h	; 650d
	defb 000h,03ch,000h	; 6510
	defb 000h,000h,000h	; 6513
	defb 000h,05ah,000h	; 6516
	defb 000h,018h,000h	; 6519
	defb 000h,018h,000h	; 651c
	defb 000h,018h,000h	; 651f
	defb 000h,01bh,000h	; 6522
	defb 000h,018h,080h	; 6525
	defb 000h,000h,080h	; 6528
	defb 000h,07eh,040h	; 652b
	defb 000h,08bh,040h	; 652e
	defb 001h,01dh,0a0h	; 6531
	defb 006h,00eh,0e0h	; 6534
	defb 01bh,0ffh,0d0h	; 6537
	defb 00ch,000h,030h	; 653a
	defb 007h,0ffh,0e0h	; 653d
	defb 000h,000h,000h	; 6540
	defb 000h,034h,000h	; 6543
	defb 000h,04ah,000h	; 6546
	defb 001h,0ffh,000h	; 6549
	defb 002h,0c9h,000h	; 654c
	defb 005h,049h,000h	; 654f
	defb 005h,07eh,000h	; 6552
	defb 002h,080h,000h	; 6555
	defb 000h,07eh,000h	; 6558
	defb 000h,000h,000h	; 655b
	defb 000h,05ah,000h	; 655e
	defb 000h,018h,000h	; 6561
	defb 000h,018h,000h	; 6564
	defb 000h,019h,000h	; 6567
	defb 000h,018h,080h	; 656a
	defb 000h,018h,080h	; 656d
	defb 000h,000h,040h	; 6570
	defb 000h,07eh,040h	; 6573
	defb 000h,08bh,040h	; 6576
	defb 001h,01dh,0a0h	; 6579
	defb 006h,00eh,0e0h	; 657c
	defb 01bh,0ffh,0d0h	; 657f
	defb 00ch,000h,030h	; 6582
	defb 007h,0ffh,0e0h	; 6585

; ----------------------------------------------------------------------
; DATOS sprites_tipo_10: Los 4 cuadros del tipo 10 (rana), de 24x24 pixeles: 3
;   bytes por fila, 1 bit por pixel
;   0x6588..0x66a8  (288 bytes)
DATA_sprites_tipo_10:
	defb 000h,000h,000h	; 6588
	defb 000h,000h,000h	; 658b
	defb 001h,0c3h,080h	; 658e
	defb 003h,0e7h,0c0h	; 6591
	defb 003h,0dbh,0c0h	; 6594
	defb 002h,0bdh,040h	; 6597
	defb 000h,07eh,000h	; 659a
	defb 003h,0ffh,0c0h	; 659d
	defb 003h,0ffh,0c0h	; 65a0
	defb 007h,0dbh,0e0h	; 65a3
	defb 001h,0ffh,080h	; 65a6
	defb 036h,03ch,06ch	; 65a9
	defb 07bh,0c3h,0deh	; 65ac
	defb 075h,0ffh,0aeh	; 65af
	defb 076h,0ffh,06eh	; 65b2
	defb 037h,03ch,0ech	; 65b5
	defb 02bh,0c3h,0d4h	; 65b8
	defb 01bh,0ffh,0d8h	; 65bb
	defb 03dh,0ffh,0bch	; 65be
	defb 0feh,0ffh,07fh	; 65c1
	defb 092h,07eh,049h	; 65c4
	defb 000h,000h,000h	; 65c7
	defb 000h,000h,000h	; 65ca
	defb 000h,000h,000h	; 65cd
	defb 000h,000h,000h	; 65d0
	defb 000h,000h,000h	; 65d3
	defb 001h,0c3h,080h	; 65d6
	defb 003h,0e7h,0c0h	; 65d9
	defb 003h,099h,0c0h	; 65dc
	defb 003h,0bdh,0c0h	; 65df
	defb 000h,07eh,000h	; 65e2
	defb 003h,0ffh,0c0h	; 65e5
	defb 003h,0ffh,0c0h	; 65e8
	defb 007h,0dbh,0e0h	; 65eb
	defb 001h,0ffh,080h	; 65ee
	defb 006h,03ch,060h	; 65f1
	defb 037h,0c3h,0ech	; 65f4
	defb 07bh,0ffh,0deh	; 65f7
	defb 075h,0ffh,0aeh	; 65fa
	defb 076h,0ffh,06eh	; 65fd
	defb 02bh,03ch,0d4h	; 6600
	defb 01bh,0c3h,0d8h	; 6603
	defb 03dh,0ffh,0bch	; 6606
	defb 07ch,0ffh,03eh	; 6609
	defb 0feh,07eh,07fh	; 660c
	defb 092h,000h,049h	; 660f
	defb 000h,000h,000h	; 6612
	defb 000h,000h,000h	; 6615
	defb 000h,000h,000h	; 6618
	defb 000h,000h,000h	; 661b
	defb 001h,0c3h,080h	; 661e
	defb 003h,0e7h,0c0h	; 6621
	defb 003h,0dbh,0c0h	; 6624
	defb 002h,0bdh,040h	; 6627
	defb 000h,07eh,000h	; 662a
	defb 003h,0ffh,0c0h	; 662d
	defb 003h,0ffh,0c0h	; 6630
	defb 007h,0dbh,0e0h	; 6633
	defb 001h,0ffh,080h	; 6636
	defb 006h,03ch,060h	; 6639
	defb 007h,0c3h,0e0h	; 663c
	defb 039h,0ffh,09ch	; 663f
	defb 076h,0ffh,06eh	; 6642
	defb 077h,03ch,0eeh	; 6645
	defb 06bh,0c3h,0d6h	; 6648
	defb 05bh,0ffh,0dah	; 664b
	defb 03dh,0ffh,0bch	; 664e
	defb 07ch,0ffh,03eh	; 6651
	defb 0feh,07eh,07fh	; 6654
	defb 0feh,000h,07fh	; 6657
	defb 092h,000h,049h	; 665a
	defb 000h,000h,000h	; 665d
	defb 000h,000h,000h	; 6660
	defb 000h,000h,000h	; 6663
	defb 001h,0c3h,080h	; 6666
	defb 003h,0e7h,0c0h	; 6669
	defb 001h,0dbh,080h	; 666c
	defb 003h,0bdh,0c0h	; 666f
	defb 000h,07eh,000h	; 6672
	defb 003h,0ffh,0c0h	; 6675
	defb 003h,0ffh,0c0h	; 6678
	defb 007h,0dbh,0e0h	; 667b
	defb 001h,0ffh,080h	; 667e
	defb 006h,03ch,060h	; 6681
	defb 037h,0c3h,0ech	; 6684
	defb 07bh,0ffh,0deh	; 6687
	defb 075h,0ffh,0aeh	; 668a
	defb 076h,0ffh,06eh	; 668d
	defb 02bh,03ch,0d4h	; 6690
	defb 01bh,0c3h,0d8h	; 6693
	defb 03dh,0ffh,0bch	; 6696
	defb 07ch,0ffh,03eh	; 6699
	defb 0feh,07eh,07fh	; 669c
	defb 092h,000h,049h	; 669f
	defb 000h,000h,000h	; 66a2
	defb 000h,000h,000h	; 66a5

; ----------------------------------------------------------------------
; DATOS sprites_tipo_11: Los 4 cuadros del tipo 11 (seta), de 16x24 pixeles: 2
;   bytes por fila, 1 bit por pixel
;   0x66a8..0x6768  (192 bytes)
DATA_sprites_tipo_11:
	defb 007h,0c0h	; 66a8
	defb 00fh,0e0h	; 66aa
	defb 000h,0f0h	; 66ac
	defb 01fh,018h	; 66ae
	defb 021h,068h	; 66b0
	defb 029h,068h	; 66b2
	defb 021h,018h	; 66b4
	defb 01eh,0f0h	; 66b6
	defb 02eh,0e8h	; 66b8
	defb 030h,018h	; 66ba
	defb 01fh,0f0h	; 66bc
	defb 000h,000h	; 66be
	defb 00bh,0e0h	; 66c0
	defb 00bh,0e0h	; 66c2
	defb 000h,000h	; 66c4
	defb 005h,0c0h	; 66c6
	defb 005h,0c0h	; 66c8
	defb 000h,000h	; 66ca
	defb 002h,080h	; 66cc
	defb 002h,080h	; 66ce
	defb 005h,040h	; 66d0
	defb 004h,040h	; 66d2
	defb 006h,0c0h	; 66d4
	defb 002h,080h	; 66d6
	defb 000h,000h	; 66d8
	defb 007h,0c0h	; 66da
	defb 00fh,0e0h	; 66dc
	defb 000h,0f0h	; 66de
	defb 01fh,018h	; 66e0
	defb 021h,068h	; 66e2
	defb 031h,068h	; 66e4
	defb 021h,018h	; 66e6
	defb 01eh,0f0h	; 66e8
	defb 02eh,0e8h	; 66ea
	defb 030h,018h	; 66ec
	defb 01fh,0f0h	; 66ee
	defb 000h,000h	; 66f0
	defb 005h,0f0h	; 66f2
	defb 000h,000h	; 66f4
	defb 002h,0e0h	; 66f6
	defb 002h,0e0h	; 66f8
	defb 000h,000h	; 66fa
	defb 001h,040h	; 66fc
	defb 001h,040h	; 66fe
	defb 000h,0a0h	; 6700
	defb 002h,020h	; 6702
	defb 003h,080h	; 6704
	defb 001h,0c0h	; 6706
	defb 000h,000h	; 6708
	defb 000h,000h	; 670a
	defb 000h,000h	; 670c
	defb 007h,0c0h	; 670e
	defb 00fh,0e0h	; 6710
	defb 000h,0f0h	; 6712
	defb 01fh,018h	; 6714
	defb 021h,068h	; 6716
	defb 029h,068h	; 6718
	defb 021h,018h	; 671a
	defb 01eh,0f0h	; 671c
	defb 02eh,0e8h	; 671e
	defb 030h,018h	; 6720
	defb 01fh,0f0h	; 6722
	defb 000h,000h	; 6724
	defb 005h,0c0h	; 6726
	defb 005h,0c0h	; 6728
	defb 000h,000h	; 672a
	defb 002h,080h	; 672c
	defb 002h,080h	; 672e
	defb 005h,040h	; 6730
	defb 000h,000h	; 6732
	defb 007h,0c0h	; 6734
	defb 003h,080h	; 6736
	defb 000h,000h	; 6738
	defb 007h,0c0h	; 673a
	defb 00fh,0e0h	; 673c
	defb 000h,0f0h	; 673e
	defb 01fh,018h	; 6740
	defb 021h,068h	; 6742
	defb 025h,068h	; 6744
	defb 021h,018h	; 6746
	defb 01eh,0f0h	; 6748
	defb 02eh,0e8h	; 674a
	defb 030h,018h	; 674c
	defb 01fh,0f0h	; 674e
	defb 000h,000h	; 6750
	defb 017h,0c0h	; 6752
	defb 000h,000h	; 6754
	defb 00bh,080h	; 6756
	defb 00bh,080h	; 6758
	defb 000h,000h	; 675a
	defb 005h,000h	; 675c
	defb 005h,000h	; 675e
	defb 00ah,000h	; 6760
	defb 008h,080h	; 6762
	defb 003h,080h	; 6764
	defb 007h,000h	; 6766

; ----------------------------------------------------------------------
; DATOS sprites_tipo_12: Los 4 cuadros del tipo 12 (platillo), de 24x16
;   pixeles: 3 bytes por fila, 1 bit por pixel
;   0x6768..0x6828  (192 bytes)
DATA_sprites_tipo_12:
	defb 000h,010h,000h	; 6768
	defb 000h,010h,000h	; 676b
	defb 000h,010h,000h	; 676e
	defb 000h,010h,000h	; 6771
	defb 000h,078h,000h	; 6774
	defb 001h,07ah,000h	; 6777
	defb 003h,087h,000h	; 677a
	defb 007h,0ffh,080h	; 677d
	defb 000h,000h,000h	; 6780
	defb 0ddh,0deh,0ech	; 6783
	defb 0ddh,0deh,0ech	; 6786
	defb 000h,000h,000h	; 6789
	defb 007h,0ffh,080h	; 678c
	defb 000h,0cch,000h	; 678f
	defb 000h,000h,000h	; 6792
	defb 000h,000h,000h	; 6795
	defb 000h,000h,000h	; 6798
	defb 000h,008h,000h	; 679b
	defb 000h,008h,000h	; 679e
	defb 000h,008h,000h	; 67a1
	defb 000h,034h,000h	; 67a4
	defb 006h,0bdh,060h	; 67a7
	defb 01dh,0bdh,0b8h	; 67aa
	defb 07bh,0bdh,0deh	; 67ad
	defb 0f7h,0c3h,0efh	; 67b0
	defb 0fbh,0ffh,0dfh	; 67b3
	defb 07ch,0ffh,03eh	; 67b6
	defb 09fh,000h,0f9h	; 67b9
	defb 063h,0ffh,0e6h	; 67bc
	defb 01ch,0ffh,018h	; 67bf
	defb 007h,000h,0e0h	; 67c2
	defb 000h,0f7h,000h	; 67c5
	defb 000h,010h,000h	; 67c8
	defb 000h,010h,000h	; 67cb
	defb 000h,010h,000h	; 67ce
	defb 000h,010h,000h	; 67d1
	defb 000h,078h,000h	; 67d4
	defb 001h,07ah,000h	; 67d7
	defb 003h,087h,000h	; 67da
	defb 007h,0ffh,080h	; 67dd
	defb 000h,000h,000h	; 67e0
	defb 0ddh,0deh,0ech	; 67e3
	defb 0ddh,0deh,0ech	; 67e6
	defb 000h,000h,000h	; 67e9
	defb 007h,0ffh,080h	; 67ec
	defb 000h,0cch,000h	; 67ef
	defb 000h,000h,000h	; 67f2
	defb 000h,000h,000h	; 67f5
	defb 000h,000h,000h	; 67f8
	defb 000h,008h,000h	; 67fb
	defb 000h,008h,000h	; 67fe
	defb 000h,0efh,000h	; 6801
	defb 00fh,000h,0f0h	; 6804
	defb 070h,0ffh,00eh	; 6807
	defb 08fh,0ffh,0f1h	; 680a
	defb 07fh,081h,0feh	; 680d
	defb 0feh,07eh,07fh	; 6810
	defb 0fdh,0ffh,0bfh	; 6813
	defb 07dh,0ffh,0beh	; 6816
	defb 01eh,099h,078h	; 6819
	defb 003h,066h,0c0h	; 681c
	defb 000h,018h,000h	; 681f
	defb 000h,000h,000h	; 6822
	defb 000h,000h,000h	; 6825

; ----------------------------------------------------------------------
; DATOS sprites_tipo_13: Los 3 cuadros del tipo 13 (platillo pequeno), de
;   24x16 pixeles: 3 bytes por fila, 1 bit por pixel
;   0x6828..0x68b8  (144 bytes)
DATA_sprites_tipo_13:
	defb 000h,000h,000h	; 6828
	defb 000h,001h,000h	; 682b
	defb 000h,009h,010h	; 682e
	defb 000h,009h,010h	; 6831
	defb 000h,049h,020h	; 6834
	defb 000h,02fh,022h	; 6837
	defb 000h,01ah,0c4h	; 683a
	defb 001h,0f5h,048h	; 683d
	defb 000h,06ah,0b1h	; 6840
	defb 001h,055h,052h	; 6843
	defb 007h,02ah,0bch	; 6846
	defb 0cdh,055h,050h	; 6849
	defb 0dfh,022h,09eh	; 684c
	defb 03bh,059h,060h	; 684f
	defb 000h,018h,060h	; 6852
	defb 000h,07dh,0f0h	; 6855
	defb 000h,000h,000h	; 6858
	defb 000h,000h,000h	; 685b
	defb 000h,000h,000h	; 685e
	defb 000h,009h,000h	; 6861
	defb 000h,009h,020h	; 6864
	defb 000h,02fh,020h	; 6867
	defb 000h,01ah,0c0h	; 686a
	defb 000h,0f5h,048h	; 686d
	defb 000h,06ah,0b0h	; 6870
	defb 001h,055h,050h	; 6873
	defb 007h,02ah,0bch	; 6876
	defb 0cdh,055h,050h	; 6879
	defb 0dfh,022h,09ch	; 687c
	defb 03bh,059h,060h	; 687f
	defb 000h,030h,060h	; 6882
	defb 000h,0f9h,0f0h	; 6885
	defb 000h,000h,000h	; 6888
	defb 000h,000h,000h	; 688b
	defb 000h,000h,000h	; 688e
	defb 000h,000h,000h	; 6891
	defb 000h,000h,000h	; 6894
	defb 000h,00fh,000h	; 6897
	defb 000h,01ah,0c0h	; 689a
	defb 000h,035h,040h	; 689d
	defb 000h,06ah,0a0h	; 68a0
	defb 001h,055h,050h	; 68a3
	defb 007h,02ah,0b0h	; 68a6
	defb 0cdh,055h,050h	; 68a9
	defb 0dfh,022h,090h	; 68ac
	defb 03bh,059h,060h	; 68af
	defb 000h,018h,030h	; 68b2
	defb 000h,07ch,0f8h	; 68b5

; ----------------------------------------------------------------------
; DATOS sprites_tipo_14: Los 4 cuadros del tipo 14 (erizo), de 16x24 pixeles:
;   2 bytes por fila, 1 bit por pixel
;   0x68b8..0x6978  (192 bytes)
DATA_sprites_tipo_14:
	defb 000h,000h	; 68b8
	defb 005h,000h	; 68ba
	defb 01fh,080h	; 68bc
	defb 03bh,0c0h	; 68be
	defb 055h,060h	; 68c0
	defb 051h,060h	; 68c2
	defb 000h,000h	; 68c4
	defb 07fh,0e0h	; 68c6
	defb 018h,0c0h	; 68c8
	defb 077h,040h	; 68ca
	defb 017h,060h	; 68cc
	defb 074h,0a0h	; 68ce
	defb 01bh,0a0h	; 68d0
	defb 05bh,0c0h	; 68d2
	defb 05dh,0c0h	; 68d4
	defb 015h,0e0h	; 68d6
	defb 052h,0e0h	; 68d8
	defb 052h,0f0h	; 68da
	defb 03fh,070h	; 68dc
	defb 000h,000h	; 68de
	defb 014h,050h	; 68e0
	defb 036h,0d8h	; 68e2
	defb 07dh,0fch	; 68e4
	defb 000h,000h	; 68e6
	defb 000h,000h	; 68e8
	defb 00ah,000h	; 68ea
	defb 03fh,000h	; 68ec
	defb 07fh,080h	; 68ee
	defb 0b2h,040h	; 68f0
	defb 092h,040h	; 68f2
	defb 000h,000h	; 68f4
	defb 0ffh,0c0h	; 68f6
	defb 031h,080h	; 68f8
	defb 0eeh,080h	; 68fa
	defb 02eh,0c0h	; 68fc
	defb 0e9h,040h	; 68fe
	defb 037h,040h	; 6900
	defb 0b7h,080h	; 6902
	defb 0bbh,080h	; 6904
	defb 02bh,0c0h	; 6906
	defb 0a5h,0c0h	; 6908
	defb 0a5h,0e0h	; 690a
	defb 07eh,0e0h	; 690c
	defb 000h,000h	; 690e
	defb 028h,0a0h	; 6910
	defb 06dh,0b0h	; 6912
	defb 0fbh,0f8h	; 6914
	defb 000h,000h	; 6916
	defb 000h,000h	; 6918
	defb 005h,000h	; 691a
	defb 01fh,080h	; 691c
	defb 03fh,0c0h	; 691e
	defb 049h,020h	; 6920
	defb 049h,020h	; 6922
	defb 000h,000h	; 6924
	defb 07fh,0e0h	; 6926
	defb 018h,0c0h	; 6928
	defb 077h,040h	; 692a
	defb 017h,060h	; 692c
	defb 074h,0a0h	; 692e
	defb 01bh,0a0h	; 6930
	defb 05bh,0c0h	; 6932
	defb 05dh,0c0h	; 6934
	defb 015h,0e0h	; 6936
	defb 052h,0e0h	; 6938
	defb 052h,0f0h	; 693a
	defb 03fh,070h	; 693c
	defb 000h,000h	; 693e
	defb 014h,050h	; 6940
	defb 036h,0d8h	; 6942
	defb 07dh,0fch	; 6944
	defb 000h,000h	; 6946
	defb 000h,000h	; 6948
	defb 005h,000h	; 694a
	defb 01fh,080h	; 694c
	defb 03fh,0c0h	; 694e
	defb 049h,0b0h	; 6950
	defb 049h,020h	; 6952
	defb 000h,000h	; 6954
	defb 07fh,0e0h	; 6956
	defb 018h,0c0h	; 6958
	defb 077h,040h	; 695a
	defb 017h,060h	; 695c
	defb 074h,0a0h	; 695e
	defb 01bh,0a0h	; 6960
	defb 05bh,0c0h	; 6962
	defb 05dh,0c0h	; 6964
	defb 015h,0e0h	; 6966
	defb 052h,0e0h	; 6968
	defb 052h,0f0h	; 696a
	defb 03fh,070h	; 696c
	defb 000h,000h	; 696e
	defb 014h,050h	; 6970
	defb 036h,0d8h	; 6972
	defb 07dh,0fch	; 6974
	defb 000h,000h	; 6976

; ----------------------------------------------------------------------
; DATOS sprites_tipo_15: Los 4 cuadros del tipo 15 (murcielago), de 24x16
;   pixeles: 3 bytes por fila, 1 bit por pixel
;   0x6978..0x6a38  (192 bytes)
DATA_sprites_tipo_15:
	defb 000h,000h,000h	; 6978
	defb 000h,000h,000h	; 697b
	defb 01ch,000h,070h	; 697e
	defb 036h,044h,0d8h	; 6981
	defb 06dh,045h,06ch	; 6984
	defb 0dbh,06dh,0b6h	; 6987
	defb 0b7h,07dh,0dah	; 698a
	defb 0ddh,093h,076h	; 698d
	defb 089h,0bbh,022h	; 6990
	defb 000h,0aah,000h	; 6993
	defb 000h,044h,000h	; 6996
	defb 000h,07ch,000h	; 6999
	defb 000h,038h,000h	; 699c
	defb 000h,044h,000h	; 699f
	defb 000h,000h,000h	; 69a2
	defb 000h,000h,000h	; 69a5
	defb 000h,000h,000h	; 69a8
	defb 000h,000h,000h	; 69ab
	defb 000h,000h,000h	; 69ae
	defb 000h,044h,000h	; 69b1
	defb 01ch,044h,070h	; 69b4
	defb 036h,06ch,0d8h	; 69b7
	defb 06dh,07dh,06ch	; 69ba
	defb 0dbh,093h,0b6h	; 69bd
	defb 0b7h,0bbh,0dah	; 69c0
	defb 0ddh,0abh,076h	; 69c3
	defb 088h,044h,022h	; 69c6
	defb 000h,07ch,000h	; 69c9
	defb 000h,038h,000h	; 69cc
	defb 000h,044h,000h	; 69cf
	defb 000h,000h,000h	; 69d2
	defb 000h,000h,000h	; 69d5
	defb 000h,000h,000h	; 69d8
	defb 000h,000h,000h	; 69db
	defb 000h,000h,000h	; 69de
	defb 000h,044h,000h	; 69e1
	defb 000h,044h,000h	; 69e4
	defb 000h,06ch,000h	; 69e7
	defb 000h,07ch,000h	; 69ea
	defb 01fh,093h,0f0h	; 69ed
	defb 06dh,0bbh,06ch	; 69f0
	defb 0ddh,0abh,076h	; 69f3
	defb 0bbh,045h,0bah	; 69f6
	defb 0d1h,07dh,016h	; 69f9
	defb 080h,038h,002h	; 69fc
	defb 080h,044h,002h	; 69ff
	defb 000h,000h,000h	; 6a02
	defb 000h,000h,000h	; 6a05
	defb 000h,000h,000h	; 6a08
	defb 000h,000h,000h	; 6a0b
	defb 000h,000h,000h	; 6a0e
	defb 000h,044h,000h	; 6a11
	defb 01ch,044h,070h	; 6a14
	defb 036h,06ch,0d8h	; 6a17
	defb 06dh,07dh,06ch	; 6a1a
	defb 0dbh,093h,0b6h	; 6a1d
	defb 0b7h,0bbh,0dah	; 6a20
	defb 0ddh,0abh,076h	; 6a23
	defb 088h,044h,022h	; 6a26
	defb 000h,07ch,000h	; 6a29
	defb 000h,038h,000h	; 6a2c
	defb 000h,044h,000h	; 6a2f
	defb 000h,000h,000h	; 6a32
	defb 000h,000h,000h	; 6a35

; ----------------------------------------------------------------------
; DATOS sprites_tipo_16: Los 4 cuadros del tipo 16 (pulpo), de 24x16 pixeles:
;   3 bytes por fila, 1 bit por pixel
;   0x6a38..0x6af8  (192 bytes)
DATA_sprites_tipo_16:
	defb 000h,000h,000h	; 6a38
	defb 000h,000h,000h	; 6a3b
	defb 000h,000h,000h	; 6a3e
	defb 000h,000h,000h	; 6a41
	defb 000h,000h,000h	; 6a44
	defb 000h,003h,080h	; 6a47
	defb 040h,00fh,0e0h	; 6a4a
	defb 020h,01fh,0f0h	; 6a4d
	defb 010h,03fh,0f8h	; 6a50
	defb 009h,076h,0dch	; 6a53
	defb 01bh,0a9h,02ch	; 6a56
	defb 02bh,0a9h,02ch	; 6a59
	defb 03bh,0a9h,028h	; 6a5c
	defb 000h,009h,020h	; 6a5f
	defb 000h,009h,020h	; 6a62
	defb 000h,009h,020h	; 6a65
	defb 000h,000h,000h	; 6a68
	defb 000h,000h,000h	; 6a6b
	defb 000h,000h,000h	; 6a6e
	defb 000h,000h,000h	; 6a71
	defb 000h,000h,000h	; 6a74
	defb 000h,003h,080h	; 6a77
	defb 000h,00fh,0e0h	; 6a7a
	defb 060h,017h,0f0h	; 6a7d
	defb 010h,02bh,0f8h	; 6a80
	defb 009h,06ah,0dch	; 6a83
	defb 01bh,0a9h,02ch	; 6a86
	defb 02bh,0a9h,02ch	; 6a89
	defb 03bh,0a9h,028h	; 6a8c
	defb 000h,009h,020h	; 6a8f
	defb 000h,001h,020h	; 6a92
	defb 000h,001h,020h	; 6a95
	defb 000h,000h,000h	; 6a98
	defb 000h,000h,000h	; 6a9b
	defb 000h,000h,000h	; 6a9e
	defb 000h,000h,000h	; 6aa1
	defb 000h,000h,000h	; 6aa4
	defb 000h,003h,080h	; 6aa7
	defb 000h,00fh,0e0h	; 6aaa
	defb 020h,01eh,0f0h	; 6aad
	defb 050h,03dh,078h	; 6ab0
	defb 009h,075h,05ch	; 6ab3
	defb 01bh,0a9h,02ch	; 6ab6
	defb 02bh,0a9h,02ch	; 6ab9
	defb 03bh,0a9h,028h	; 6abc
	defb 000h,009h,020h	; 6abf
	defb 000h,008h,020h	; 6ac2
	defb 000h,008h,020h	; 6ac5
	defb 000h,000h,000h	; 6ac8
	defb 000h,000h,000h	; 6acb
	defb 000h,000h,000h	; 6ace
	defb 000h,000h,000h	; 6ad1
	defb 000h,000h,000h	; 6ad4
	defb 000h,003h,080h	; 6ad7
	defb 000h,00fh,0e0h	; 6ada
	defb 060h,01fh,0d0h	; 6add
	defb 010h,03fh,0a8h	; 6ae0
	defb 009h,076h,0ach	; 6ae3
	defb 01bh,0a9h,02ch	; 6ae6
	defb 02bh,0a9h,02ch	; 6ae9
	defb 03bh,0a9h,028h	; 6aec
	defb 000h,009h,020h	; 6aef
	defb 000h,009h,000h	; 6af2
	defb 000h,009h,000h	; 6af5

; ----------------------------------------------------------------------
; DATOS sprites_tipo_17: Los 6 cuadros del tipo 17 (capsula), de 24x24
;   pixeles: 3 bytes por fila, 1 bit por pixel
;   0x6af8..0x6ca8  (432 bytes)
DATA_sprites_tipo_17:
	defb 000h,000h,000h	; 6af8
	defb 000h,000h,000h	; 6afb
	defb 000h,000h,000h	; 6afe
	defb 000h,000h,000h	; 6b01
	defb 000h,000h,000h	; 6b04
	defb 000h,000h,000h	; 6b07
	defb 000h,000h,000h	; 6b0a
	defb 000h,000h,000h	; 6b0d
	defb 000h,000h,000h	; 6b10
	defb 000h,000h,000h	; 6b13
	defb 000h,000h,000h	; 6b16
	defb 00fh,0ffh,0e0h	; 6b19
	defb 038h,000h,038h	; 6b1c
	defb 060h,007h,0cch	; 6b1f
	defb 040h,00ch,064h	; 6b22
	defb 0c0h,01fh,0b6h	; 6b25
	defb 080h,01fh,0d2h	; 6b28
	defb 080h,01fh,0d2h	; 6b2b
	defb 080h,01fh,0d2h	; 6b2e
	defb 0c0h,01fh,0f6h	; 6b31
	defb 040h,00fh,0e4h	; 6b34
	defb 060h,007h,0cch	; 6b37
	defb 038h,000h,038h	; 6b3a
	defb 00fh,0ffh,0e0h	; 6b3d
	defb 000h,000h,000h	; 6b40
	defb 000h,000h,000h	; 6b43
	defb 000h,000h,000h	; 6b46
	defb 000h,000h,000h	; 6b49
	defb 000h,000h,000h	; 6b4c
	defb 000h,000h,000h	; 6b4f
	defb 000h,000h,000h	; 6b52
	defb 000h,000h,000h	; 6b55
	defb 000h,000h,000h	; 6b58
	defb 000h,000h,000h	; 6b5b
	defb 000h,000h,000h	; 6b5e
	defb 00fh,0ffh,0e0h	; 6b61
	defb 038h,000h,038h	; 6b64
	defb 060h,07ch,00ch	; 6b67
	defb 040h,0c6h,004h	; 6b6a
	defb 0c1h,0fbh,006h	; 6b6d
	defb 081h,0fdh,002h	; 6b70
	defb 081h,0fdh,002h	; 6b73
	defb 081h,0fdh,002h	; 6b76
	defb 0c1h,0ffh,006h	; 6b79
	defb 040h,0feh,004h	; 6b7c
	defb 060h,07ch,00ch	; 6b7f
	defb 038h,000h,038h	; 6b82
	defb 00fh,0ffh,0e0h	; 6b85
	defb 000h,000h,000h	; 6b88
	defb 000h,000h,000h	; 6b8b
	defb 000h,000h,000h	; 6b8e
	defb 000h,000h,000h	; 6b91
	defb 000h,000h,000h	; 6b94
	defb 000h,000h,000h	; 6b97
	defb 000h,000h,000h	; 6b9a
	defb 000h,000h,000h	; 6b9d
	defb 000h,000h,000h	; 6ba0
	defb 000h,000h,000h	; 6ba3
	defb 000h,000h,000h	; 6ba6
	defb 00fh,0ffh,0e0h	; 6ba9
	defb 038h,000h,038h	; 6bac
	defb 067h,0c0h,00ch	; 6baf
	defb 04ch,060h,004h	; 6bb2
	defb 0dfh,0b0h,006h	; 6bb5
	defb 09fh,0d0h,002h	; 6bb8
	defb 09fh,0d0h,002h	; 6bbb
	defb 09fh,0d0h,002h	; 6bbe
	defb 0dfh,0f0h,006h	; 6bc1
	defb 04fh,0e0h,004h	; 6bc4
	defb 067h,0c0h,00ch	; 6bc7
	defb 038h,000h,038h	; 6bca
	defb 00fh,0ffh,0e0h	; 6bcd
	defb 000h,000h,000h	; 6bd0
	defb 000h,000h,000h	; 6bd3
	defb 000h,000h,000h	; 6bd6
	defb 000h,01fh,080h	; 6bd9
	defb 000h,030h,0e0h	; 6bdc
	defb 000h,060h,030h	; 6bdf
	defb 000h,0c0h,010h	; 6be2
	defb 001h,080h,018h	; 6be5
	defb 003h,000h,008h	; 6be8
	defb 006h,000h,008h	; 6beb
	defb 00ch,000h,008h	; 6bee
	defb 018h,000h,008h	; 6bf1
	defb 030h,000h,018h	; 6bf4
	defb 06fh,080h,030h	; 6bf7
	defb 0d8h,0c0h,060h	; 6bfa
	defb 0bfh,060h,0c0h	; 6bfd
	defb 0bfh,0a1h,080h	; 6c00
	defb 0bfh,0a3h,000h	; 6c03
	defb 0bfh,0a6h,000h	; 6c06
	defb 0dfh,0ech,000h	; 6c09
	defb 05fh,0d8h,000h	; 6c0c
	defb 067h,0b0h,000h	; 6c0f
	defb 038h,060h,000h	; 6c12
	defb 00fh,0c0h,000h	; 6c15
	defb 00fh,080h,000h	; 6c18
	defb 038h,0e0h,000h	; 6c1b
	defb 060h,030h,000h	; 6c1e
	defb 040h,010h,000h	; 6c21
	defb 0c0h,018h,000h	; 6c24
	defb 080h,008h,000h	; 6c27
	defb 080h,008h,000h	; 6c2a
	defb 080h,008h,000h	; 6c2d
	defb 080h,008h,000h	; 6c30
	defb 080h,008h,000h	; 6c33
	defb 080h,008h,000h	; 6c36
	defb 080h,008h,000h	; 6c39
	defb 080h,008h,000h	; 6c3c
	defb 08fh,088h,000h	; 6c3f
	defb 098h,0c8h,000h	; 6c42
	defb 0bfh,068h,000h	; 6c45
	defb 0bfh,0a8h,000h	; 6c48
	defb 0bfh,0a8h,000h	; 6c4b
	defb 0bfh,0a8h,000h	; 6c4e
	defb 0dfh,0d8h,000h	; 6c51
	defb 05fh,0d0h,000h	; 6c54
	defb 067h,030h,000h	; 6c57
	defb 038h,0e0h,000h	; 6c5a
	defb 00fh,080h,000h	; 6c5d
	defb 000h,000h,000h	; 6c60
	defb 000h,000h,000h	; 6c63
	defb 000h,000h,000h	; 6c66
	defb 001h,0f8h,000h	; 6c69
	defb 007h,00ch,000h	; 6c6c
	defb 00ch,006h,000h	; 6c6f
	defb 008h,003h,000h	; 6c72
	defb 018h,001h,080h	; 6c75
	defb 010h,000h,0c0h	; 6c78
	defb 010h,000h,060h	; 6c7b
	defb 010h,000h,030h	; 6c7e
	defb 010h,000h,018h	; 6c81
	defb 018h,000h,00ch	; 6c84
	defb 00ch,001h,0f6h	; 6c87
	defb 006h,003h,01bh	; 6c8a
	defb 003h,007h,0edh	; 6c8d
	defb 001h,087h,0f5h	; 6c90
	defb 000h,0c7h,0f5h	; 6c93
	defb 000h,067h,0fdh	; 6c96
	defb 000h,037h,0fbh	; 6c99
	defb 000h,01bh,0fah	; 6c9c
	defb 000h,00dh,0e6h	; 6c9f
	defb 000h,006h,01ch	; 6ca2
	defb 000h,003h,0f0h	; 6ca5

; ----------------------------------------------------------------------
; DATOS sprites_tipo_18: Los 6 cuadros del tipo 18 (chispa), de 24x24 pixeles:
;   3 bytes por fila, 1 bit por pixel
;   0x6ca8..0x6e58  (432 bytes)
DATA_sprites_tipo_18:
	defb 000h,000h,000h	; 6ca8
	defb 000h,010h,000h	; 6cab
	defb 000h,010h,000h	; 6cae
	defb 000h,010h,000h	; 6cb1
	defb 000h,010h,000h	; 6cb4
	defb 000h,010h,000h	; 6cb7
	defb 000h,010h,000h	; 6cba
	defb 001h,011h,000h	; 6cbd
	defb 000h,092h,000h	; 6cc0
	defb 000h,054h,000h	; 6cc3
	defb 000h,038h,000h	; 6cc6
	defb 00fh,0efh,0e0h	; 6cc9
	defb 000h,038h,000h	; 6ccc
	defb 000h,054h,000h	; 6ccf
	defb 000h,092h,000h	; 6cd2
	defb 001h,011h,000h	; 6cd5
	defb 000h,010h,000h	; 6cd8
	defb 000h,010h,000h	; 6cdb
	defb 000h,010h,000h	; 6cde
	defb 000h,010h,000h	; 6ce1
	defb 000h,010h,000h	; 6ce4
	defb 000h,010h,000h	; 6ce7
	defb 000h,000h,000h	; 6cea
	defb 000h,000h,000h	; 6ced
	defb 000h,000h,000h	; 6cf0
	defb 000h,000h,000h	; 6cf3
	defb 000h,000h,000h	; 6cf6
	defb 000h,000h,000h	; 6cf9
	defb 000h,010h,000h	; 6cfc
	defb 000h,010h,000h	; 6cff
	defb 000h,010h,000h	; 6d02
	defb 000h,010h,000h	; 6d05
	defb 000h,092h,000h	; 6d08
	defb 000h,054h,000h	; 6d0b
	defb 000h,038h,000h	; 6d0e
	defb 003h,0efh,080h	; 6d11
	defb 000h,038h,000h	; 6d14
	defb 000h,054h,000h	; 6d17
	defb 000h,092h,000h	; 6d1a
	defb 000h,010h,000h	; 6d1d
	defb 000h,010h,000h	; 6d20
	defb 000h,010h,000h	; 6d23
	defb 000h,010h,000h	; 6d26
	defb 000h,000h,000h	; 6d29
	defb 000h,000h,000h	; 6d2c
	defb 000h,000h,000h	; 6d2f
	defb 000h,000h,000h	; 6d32
	defb 000h,000h,000h	; 6d35
	defb 000h,000h,000h	; 6d38
	defb 000h,000h,000h	; 6d3b
	defb 000h,000h,000h	; 6d3e
	defb 000h,000h,000h	; 6d41
	defb 000h,000h,000h	; 6d44
	defb 000h,000h,000h	; 6d47
	defb 000h,000h,000h	; 6d4a
	defb 000h,010h,000h	; 6d4d
	defb 000h,010h,000h	; 6d50
	defb 000h,054h,000h	; 6d53
	defb 000h,038h,000h	; 6d56
	defb 000h,0eeh,000h	; 6d59
	defb 000h,038h,000h	; 6d5c
	defb 000h,054h,000h	; 6d5f
	defb 000h,010h,000h	; 6d62
	defb 000h,010h,000h	; 6d65
	defb 000h,000h,000h	; 6d68
	defb 000h,000h,000h	; 6d6b
	defb 000h,000h,000h	; 6d6e
	defb 000h,000h,000h	; 6d71
	defb 000h,000h,000h	; 6d74
	defb 000h,000h,000h	; 6d77
	defb 000h,000h,000h	; 6d7a
	defb 000h,000h,000h	; 6d7d
	defb 000h,000h,000h	; 6d80
	defb 000h,000h,000h	; 6d83
	defb 000h,000h,000h	; 6d86
	defb 000h,000h,000h	; 6d89
	defb 000h,000h,000h	; 6d8c
	defb 000h,000h,000h	; 6d8f
	defb 000h,000h,000h	; 6d92
	defb 000h,000h,000h	; 6d95
	defb 000h,000h,000h	; 6d98
	defb 000h,010h,000h	; 6d9b
	defb 000h,010h,000h	; 6d9e
	defb 000h,06ch,000h	; 6da1
	defb 000h,010h,000h	; 6da4
	defb 000h,010h,000h	; 6da7
	defb 000h,000h,000h	; 6daa
	defb 000h,000h,000h	; 6dad
	defb 000h,000h,000h	; 6db0
	defb 000h,000h,000h	; 6db3
	defb 000h,000h,000h	; 6db6
	defb 000h,000h,000h	; 6db9
	defb 000h,000h,000h	; 6dbc
	defb 000h,000h,000h	; 6dbf
	defb 000h,000h,000h	; 6dc2
	defb 000h,000h,000h	; 6dc5
	defb 000h,000h,000h	; 6dc8
	defb 000h,000h,000h	; 6dcb
	defb 000h,000h,000h	; 6dce
	defb 000h,000h,000h	; 6dd1
	defb 000h,000h,000h	; 6dd4
	defb 000h,000h,000h	; 6dd7
	defb 000h,000h,000h	; 6dda
	defb 000h,010h,000h	; 6ddd
	defb 000h,010h,000h	; 6de0
	defb 000h,054h,000h	; 6de3
	defb 000h,038h,000h	; 6de6
	defb 000h,0eeh,000h	; 6de9
	defb 000h,038h,000h	; 6dec
	defb 000h,054h,000h	; 6def
	defb 000h,010h,000h	; 6df2
	defb 000h,010h,000h	; 6df5
	defb 000h,000h,000h	; 6df8
	defb 000h,000h,000h	; 6dfb
	defb 000h,000h,000h	; 6dfe
	defb 000h,000h,000h	; 6e01
	defb 000h,000h,000h	; 6e04
	defb 000h,000h,000h	; 6e07
	defb 000h,000h,000h	; 6e0a
	defb 000h,000h,000h	; 6e0d
	defb 000h,000h,000h	; 6e10
	defb 000h,000h,000h	; 6e13
	defb 000h,000h,000h	; 6e16
	defb 000h,000h,000h	; 6e19
	defb 000h,010h,000h	; 6e1c
	defb 000h,010h,000h	; 6e1f
	defb 000h,010h,000h	; 6e22
	defb 000h,010h,000h	; 6e25
	defb 000h,092h,000h	; 6e28
	defb 000h,054h,000h	; 6e2b
	defb 000h,038h,000h	; 6e2e
	defb 003h,0efh,080h	; 6e31
	defb 000h,038h,000h	; 6e34
	defb 000h,054h,000h	; 6e37
	defb 000h,092h,000h	; 6e3a
	defb 000h,010h,000h	; 6e3d
	defb 000h,010h,000h	; 6e40
	defb 000h,010h,000h	; 6e43
	defb 000h,010h,000h	; 6e46
	defb 000h,000h,000h	; 6e49
	defb 000h,000h,000h	; 6e4c
	defb 000h,000h,000h	; 6e4f
	defb 000h,000h,000h	; 6e52
	defb 000h,000h,000h	; 6e55

; ----------------------------------------------------------------------
; DATOS sprites_tipo_20: Los 4 cuadros del tipo 20 (carrito), de 24x24
;   pixeles: 3 bytes por fila, 1 bit por pixel
;   0x6e58..0x6f78  (288 bytes)
DATA_sprites_tipo_20:
	defb 000h,000h,000h	; 6e58
	defb 000h,000h,000h	; 6e5b
	defb 000h,000h,000h	; 6e5e
	defb 000h,000h,000h	; 6e61
	defb 000h,000h,000h	; 6e64
	defb 000h,000h,000h	; 6e67
	defb 000h,000h,000h	; 6e6a
	defb 000h,000h,000h	; 6e6d
	defb 000h,000h,000h	; 6e70
	defb 000h,000h,000h	; 6e73
	defb 000h,010h,01ch	; 6e76
	defb 000h,038h,00ch	; 6e79
	defb 000h,07ch,014h	; 6e7c
	defb 000h,000h,020h	; 6e7f
	defb 007h,038h,040h	; 6e82
	defb 006h,0feh,080h	; 6e85
	defb 005h,0ffh,000h	; 6e88
	defb 000h,000h,000h	; 6e8b
	defb 003h,033h,000h	; 6e8e
	defb 003h,0ffh,080h	; 6e91
	defb 000h,000h,000h	; 6e94
	defb 00fh,0ffh,0e0h	; 6e97
	defb 003h,033h,020h	; 6e9a
	defb 000h,000h,000h	; 6e9d
	defb 000h,000h,000h	; 6ea0
	defb 000h,000h,000h	; 6ea3
	defb 000h,000h,000h	; 6ea6
	defb 000h,000h,000h	; 6ea9
	defb 000h,000h,000h	; 6eac
	defb 000h,000h,000h	; 6eaf
	defb 000h,010h,000h	; 6eb2
	defb 000h,038h,000h	; 6eb5
	defb 000h,07ch,000h	; 6eb8
	defb 000h,000h,000h	; 6ebb
	defb 000h,010h,000h	; 6ebe
	defb 000h,010h,000h	; 6ec1
	defb 000h,010h,000h	; 6ec4
	defb 000h,010h,000h	; 6ec7
	defb 007h,039h,0c0h	; 6eca
	defb 006h,0feh,0c0h	; 6ecd
	defb 005h,0ffh,040h	; 6ed0
	defb 000h,000h,000h	; 6ed3
	defb 001h,099h,080h	; 6ed6
	defb 003h,0ffh,080h	; 6ed9
	defb 000h,000h,000h	; 6edc
	defb 00fh,0ffh,0e0h	; 6edf
	defb 006h,066h,060h	; 6ee2
	defb 000h,000h,000h	; 6ee5
	defb 000h,000h,000h	; 6ee8
	defb 000h,000h,000h	; 6eeb
	defb 000h,000h,000h	; 6eee
	defb 000h,000h,000h	; 6ef1
	defb 000h,000h,000h	; 6ef4
	defb 000h,000h,000h	; 6ef7
	defb 000h,000h,000h	; 6efa
	defb 000h,000h,000h	; 6efd
	defb 000h,000h,000h	; 6f00
	defb 000h,000h,000h	; 6f03
	defb 070h,010h,000h	; 6f06
	defb 060h,038h,000h	; 6f09
	defb 050h,07ch,000h	; 6f0c
	defb 008h,000h,000h	; 6f0f
	defb 004h,039h,0c0h	; 6f12
	defb 002h,0feh,0c0h	; 6f15
	defb 001h,0ffh,040h	; 6f18
	defb 000h,000h,000h	; 6f1b
	defb 000h,0cch,080h	; 6f1e
	defb 003h,0ffh,080h	; 6f21
	defb 000h,000h,000h	; 6f24
	defb 00fh,0ffh,0e0h	; 6f27
	defb 00ch,0cch,0c0h	; 6f2a
	defb 000h,000h,000h	; 6f2d
	defb 000h,000h,000h	; 6f30
	defb 000h,000h,000h	; 6f33
	defb 000h,000h,000h	; 6f36
	defb 000h,000h,000h	; 6f39
	defb 000h,000h,000h	; 6f3c
	defb 000h,000h,000h	; 6f3f
	defb 000h,000h,000h	; 6f42
	defb 000h,000h,000h	; 6f45
	defb 000h,000h,000h	; 6f48
	defb 000h,000h,000h	; 6f4b
	defb 000h,010h,000h	; 6f4e
	defb 000h,038h,000h	; 6f51
	defb 000h,07ch,000h	; 6f54
	defb 000h,000h,000h	; 6f57
	defb 007h,039h,0c0h	; 6f5a
	defb 006h,0feh,0c0h	; 6f5d
	defb 005h,0ffh,040h	; 6f60
	defb 000h,000h,000h	; 6f63
	defb 002h,066h,000h	; 6f66
	defb 003h,0ffh,080h	; 6f69
	defb 000h,000h,000h	; 6f6c
	defb 00fh,0ffh,0e0h	; 6f6f
	defb 009h,099h,080h	; 6f72
	defb 000h,000h,000h	; 6f75

; ----------------------------------------------------------------------
; DATOS sprites_vagoneta: La vagoneta (tipo 27, 0xD4A4): sus dos cuadros de
;   24x32, la parte de delante (la de detras va en 0x72D8)
;   0x6f78..0x7038  (192 bytes)
DATA_sprites_vagoneta:
	defb 000h,000h,000h	; 6f78
	defb 000h,000h,000h	; 6f7b
	defb 000h,000h,000h	; 6f7e
	defb 000h,000h,000h	; 6f81
	defb 000h,000h,000h	; 6f84
	defb 000h,000h,000h	; 6f87
	defb 000h,000h,000h	; 6f8a
	defb 000h,000h,000h	; 6f8d
	defb 000h,000h,000h	; 6f90
	defb 000h,000h,000h	; 6f93
	defb 000h,000h,000h	; 6f96
	defb 000h,000h,000h	; 6f99
	defb 000h,000h,000h	; 6f9c
	defb 03fh,000h,000h	; 6f9f
	defb 07fh,000h,000h	; 6fa2
	defb 000h,000h,000h	; 6fa5
	defb 07fh,080h,000h	; 6fa8
	defb 003h,0b7h,0fdh	; 6fab
	defb 07bh,0b0h,001h	; 6fae
	defb 003h,037h,0fdh	; 6fb1
	defb 07fh,077h,0fdh	; 6fb4
	defb 000h,070h,001h	; 6fb7
	defb 07fh,03fh,0bbh	; 6fba
	defb 01fh,09fh,0bbh	; 6fbd
	defb 0dfh,0cfh,0bbh	; 6fc0
	defb 0dfh,0e7h,0bbh	; 6fc3
	defb 01fh,0f3h,001h	; 6fc6
	defb 07fh,0fbh,07dh	; 6fc9
	defb 000h,000h,000h	; 6fcc
	defb 038h,073h,0ffh	; 6fcf
	defb 01fh,0e0h,000h	; 6fd2
	defb 007h,080h,000h	; 6fd5
	defb 000h,000h,004h	; 6fd8
	defb 000h,000h,036h	; 6fdb
	defb 000h,003h,0b6h	; 6fde
	defb 000h,004h,094h	; 6fe1
	defb 000h,00bh,040h	; 6fe4
	defb 000h,00bh,078h	; 6fe7
	defb 000h,00ch,0c4h	; 6fea
	defb 000h,00fh,094h	; 6fed
	defb 000h,036h,014h	; 6ff0
	defb 000h,07bh,0f8h	; 6ff3
	defb 000h,040h,000h	; 6ff6
	defb 000h,012h,0e0h	; 6ff9
	defb 000h,012h,070h	; 6ffc
	defb 03fh,004h,000h	; 6fff
	defb 07fh,035h,0bbh	; 7002
	defb 000h,035h,0bah	; 7005
	defb 07fh,080h,000h	; 7008
	defb 003h,0b7h,0fdh	; 700b
	defb 07bh,0b0h,001h	; 700e
	defb 003h,037h,0fdh	; 7011
	defb 07fh,077h,0fdh	; 7014
	defb 000h,070h,001h	; 7017
	defb 07fh,03fh,0bbh	; 701a
	defb 01fh,09fh,0bbh	; 701d
	defb 0dfh,0cfh,0bbh	; 7020
	defb 0dfh,0e7h,0bbh	; 7023
	defb 01fh,0f3h,001h	; 7026
	defb 07fh,0fbh,07dh	; 7029
	defb 000h,000h,000h	; 702c
	defb 038h,073h,0ffh	; 702f
	defb 01fh,0e0h,000h	; 7032
	defb 007h,080h,000h	; 7035

; ----------------------------------------------------------------------
; DATOS sprite_tipo_22: El tipo 22 (0xD44F): un cuadro de 16x16 (base 0x7018)
;   0x7038..0x7058  (32 bytes)
DATA_sprite_tipo_22:
	defb 007h,0e0h	; 7038
	defb 01ch,038h	; 703a
	defb 03ch,00ch	; 703c
	defb 07fh,006h	; 703e
	defb 07fh,0c2h	; 7040
	defb 0ffh,0e3h	; 7042
	defb 0ffh,0f1h	; 7044
	defb 0ffh,0f1h	; 7046
	defb 0ffh,0f9h	; 7048
	defb 0ffh,0f9h	; 704a
	defb 0ffh,0f9h	; 704c
	defb 07fh,0f2h	; 704e
	defb 07fh,0f6h	; 7050
	defb 03fh,0fch	; 7052
	defb 01fh,0f8h	; 7054
	defb 007h,0e0h	; 7056

; ----------------------------------------------------------------------
; DATOS sprite_disparo: El disparo (tipo 24, 0xD1D4): un cuadro de 16x8 (base
;   0x7048)
;   0x7058..0x7068  (16 bytes)
DATA_sprite_disparo:
	defb 000h,000h	; 7058
	defb 000h,000h	; 705a
	defb 02dh,0aeh	; 705c
	defb 01bh,065h	; 705e
	defb 000h,000h	; 7060
	defb 000h,000h	; 7062
	defb 000h,000h	; 7064
	defb 000h,000h	; 7066

; ----------------------------------------------------------------------
; DATOS sprite_ascensor: El ascensor (tipo 23, 0xD5BC): un cuadro de 16x24
;   (base 0x7038)
;   0x7068..0x7098  (48 bytes)
DATA_sprite_ascensor:
	defb 01fh,0f8h	; 7068
	defb 030h,00ch	; 706a
	defb 06fh,0f6h	; 706c
	defb 059h,09ah	; 706e
	defb 059h,09ah	; 7070
	defb 06dh,0b6h	; 7072
	defb 02fh,0f4h	; 7074
	defb 037h,0ech	; 7076
	defb 017h,0e8h	; 7078
	defb 01bh,0d8h	; 707a
	defb 00bh,0d0h	; 707c
	defb 00dh,0b0h	; 707e
	defb 006h,060h	; 7080
	defb 003h,0c0h	; 7082
	defb 000h,000h	; 7084
	defb 001h,0c0h	; 7086
	defb 001h,0e0h	; 7088
	defb 000h,070h	; 708a
	defb 010h,030h	; 708c
	defb 018h,030h	; 708e
	defb 018h,030h	; 7090
	defb 01ch,070h	; 7092
	defb 00fh,0e0h	; 7094
	defb 007h,0c0h	; 7096

; ----------------------------------------------------------------------
; DATOS sprites_bowls: Bowls (tipo 0, 0xC8C5): 9 cuadros de 16x32 (base
;   0x7058); 0-5 andar, 6-8 la muerte
;   0x7098..0x72d8  (576 bytes)
DATA_sprites_bowls:
	defb 020h,000h	; 7098
	defb 06ch,000h	; 709a
	defb 06dh,0c0h	; 709c
	defb 029h,020h	; 709e
	defb 002h,0d0h	; 70a0
	defb 01eh,0d0h	; 70a2
	defb 023h,030h	; 70a4
	defb 029h,0f0h	; 70a6
	defb 028h,06ch	; 70a8
	defb 01fh,0deh	; 70aa
	defb 000h,002h	; 70ac
	defb 007h,048h	; 70ae
	defb 00eh,048h	; 70b0
	defb 00dh,0a0h	; 70b2
	defb 001h,0ach	; 70b4
	defb 00ch,020h	; 70b6
	defb 00dh,0aah	; 70b8
	defb 005h,0aah	; 70ba
	defb 001h,080h	; 70bc
	defb 004h,02eh	; 70be
	defb 001h,0aeh	; 70c0
	defb 004h,0ach	; 70c2
	defb 006h,020h	; 70c4
	defb 007h,0c0h	; 70c6
	defb 007h,080h	; 70c8
	defb 007h,080h	; 70ca
	defb 007h,080h	; 70cc
	defb 000h,000h	; 70ce
	defb 007h,080h	; 70d0
	defb 004h,080h	; 70d2
	defb 00fh,080h	; 70d4
	defb 01fh,080h	; 70d6
	defb 040h,000h	; 70d8
	defb 0d8h,000h	; 70da
	defb 0dbh,080h	; 70dc
	defb 052h,040h	; 70de
	defb 005h,0a0h	; 70e0
	defb 03dh,0a0h	; 70e2
	defb 046h,060h	; 70e4
	defb 053h,0e0h	; 70e6
	defb 050h,0cch	; 70e8
	defb 03fh,09eh	; 70ea
	defb 000h,002h	; 70ec
	defb 007h,048h	; 70ee
	defb 00eh,048h	; 70f0
	defb 00dh,0a0h	; 70f2
	defb 002h,0ach	; 70f4
	defb 007h,060h	; 70f6
	defb 02eh,0eah	; 70f8
	defb 06ch,0eah	; 70fa
	defb 000h,000h	; 70fc
	defb 005h,0eeh	; 70fe
	defb 009h,0eeh	; 7100
	defb 01bh,0ech	; 7102
	defb 01bh,0e0h	; 7104
	defb 03bh,0c0h	; 7106
	defb 03bh,0c0h	; 7108
	defb 039h,0c0h	; 710a
	defb 001h,0c0h	; 710c
	defb 03ch,000h	; 710e
	defb 02ch,0e0h	; 7110
	defb 07ch,090h	; 7112
	defb 0f9h,0f0h	; 7114
	defb 003h,0f0h	; 7116
	defb 000h,000h	; 7118
	defb 020h,000h	; 711a
	defb 06ch,000h	; 711c
	defb 06dh,0c0h	; 711e
	defb 029h,020h	; 7120
	defb 002h,0d0h	; 7122
	defb 01eh,0d0h	; 7124
	defb 023h,030h	; 7126
	defb 029h,0f0h	; 7128
	defb 028h,06ch	; 712a
	defb 01fh,0deh	; 712c
	defb 000h,002h	; 712e
	defb 007h,048h	; 7130
	defb 00eh,048h	; 7132
	defb 009h,0a0h	; 7134
	defb 006h,0ach	; 7136
	defb 05fh,060h	; 7138
	defb 0dch,0eah	; 713a
	defb 001h,0eah	; 713c
	defb 000h,000h	; 713e
	defb 005h,0ceh	; 7140
	defb 001h,0ceh	; 7142
	defb 00bh,0ech	; 7144
	defb 019h,0e0h	; 7146
	defb 01dh,0e0h	; 7148
	defb 03ch,0f0h	; 714a
	defb 03ch,0c0h	; 714c
	defb 000h,010h	; 714e
	defb 03ch,070h	; 7150
	defb 02ch,048h	; 7152
	defb 07ch,0f8h	; 7154
	defb 0fdh,0f0h	; 7156
	defb 020h,000h	; 7158
	defb 06ch,000h	; 715a
	defb 06dh,0c0h	; 715c
	defb 029h,020h	; 715e
	defb 002h,0d0h	; 7160
	defb 01eh,0d0h	; 7162
	defb 023h,030h	; 7164
	defb 029h,0f0h	; 7166
	defb 028h,06ch	; 7168
	defb 01fh,0deh	; 716a
	defb 000h,002h	; 716c
	defb 007h,048h	; 716e
	defb 00eh,048h	; 7170
	defb 00dh,0a0h	; 7172
	defb 001h,0ach	; 7174
	defb 00ch,020h	; 7176
	defb 00dh,0aah	; 7178
	defb 005h,0aah	; 717a
	defb 001h,080h	; 717c
	defb 004h,02eh	; 717e
	defb 001h,0aeh	; 7180
	defb 004h,0ach	; 7182
	defb 006h,020h	; 7184
	defb 007h,0c0h	; 7186
	defb 007h,080h	; 7188
	defb 007h,080h	; 718a
	defb 007h,080h	; 718c
	defb 000h,000h	; 718e
	defb 007h,080h	; 7190
	defb 004h,080h	; 7192
	defb 00fh,080h	; 7194
	defb 01fh,080h	; 7196
	defb 040h,000h	; 7198
	defb 0d8h,000h	; 719a
	defb 0dbh,080h	; 719c
	defb 052h,040h	; 719e
	defb 005h,0a0h	; 71a0
	defb 03dh,0a0h	; 71a2
	defb 046h,060h	; 71a4
	defb 053h,0e0h	; 71a6
	defb 050h,0cch	; 71a8
	defb 03fh,09eh	; 71aa
	defb 000h,002h	; 71ac
	defb 007h,048h	; 71ae
	defb 00eh,048h	; 71b0
	defb 00dh,0a0h	; 71b2
	defb 001h,0ach	; 71b4
	defb 00dh,040h	; 71b6
	defb 02eh,0eah	; 71b8
	defb 067h,06ah	; 71ba
	defb 000h,060h	; 71bc
	defb 00bh,00eh	; 71be
	defb 003h,06eh	; 71c0
	defb 01fh,02ch	; 71c2
	defb 01fh,000h	; 71c4
	defb 03eh,0c0h	; 71c6
	defb 03dh,0c0h	; 71c8
	defb 03dh,0c0h	; 71ca
	defb 001h,0c0h	; 71cc
	defb 03ch,000h	; 71ce
	defb 024h,0e0h	; 71d0
	defb 07ch,0b0h	; 71d2
	defb 0fdh,0f0h	; 71d4
	defb 003h,0f0h	; 71d6
	defb 000h,000h	; 71d8
	defb 020h,000h	; 71da
	defb 06ch,000h	; 71dc
	defb 06dh,0c0h	; 71de
	defb 029h,020h	; 71e0
	defb 002h,0d0h	; 71e2
	defb 01eh,0d0h	; 71e4
	defb 023h,030h	; 71e6
	defb 029h,0f0h	; 71e8
	defb 028h,06ch	; 71ea
	defb 01fh,0deh	; 71ec
	defb 000h,002h	; 71ee
	defb 007h,048h	; 71f0
	defb 00eh,048h	; 71f2
	defb 00dh,0a0h	; 71f4
	defb 001h,04ch	; 71f6
	defb 02eh,0e0h	; 71f8
	defb 06fh,06ah	; 71fa
	defb 007h,06ah	; 71fc
	defb 000h,000h	; 71fe
	defb 005h,06eh	; 7200
	defb 001h,02eh	; 7202
	defb 00fh,08ch	; 7204
	defb 01fh,0a0h	; 7206
	defb 01fh,060h	; 7208
	defb 03eh,0f0h	; 720a
	defb 03ch,0c0h	; 720c
	defb 000h,010h	; 720e
	defb 03ch,070h	; 7210
	defb 024h,058h	; 7212
	defb 07ch,0f8h	; 7214
	defb 0fdh,0f0h	; 7216
	defb 000h,000h	; 7218
	defb 000h,000h	; 721a
	defb 000h,000h	; 721c
	defb 000h,000h	; 721e
	defb 000h,000h	; 7220
	defb 000h,000h	; 7222
	defb 000h,000h	; 7224
	defb 000h,000h	; 7226
	defb 000h,000h	; 7228
	defb 001h,000h	; 722a
	defb 000h,000h	; 722c
	defb 001h,020h	; 722e
	defb 004h,000h	; 7230
	defb 001h,050h	; 7232
	defb 009h,020h	; 7234
	defb 000h,000h	; 7236
	defb 005h,000h	; 7238
	defb 001h,050h	; 723a
	defb 009h,000h	; 723c
	defb 000h,000h	; 723e
	defb 001h,000h	; 7240
	defb 000h,000h	; 7242
	defb 000h,000h	; 7244
	defb 000h,000h	; 7246
	defb 000h,000h	; 7248
	defb 001h,000h	; 724a
	defb 000h,000h	; 724c
	defb 001h,000h	; 724e
	defb 000h,000h	; 7250
	defb 001h,000h	; 7252
	defb 001h,000h	; 7254
	defb 000h,000h	; 7256
	defb 000h,000h	; 7258
	defb 000h,000h	; 725a
	defb 000h,000h	; 725c
	defb 000h,000h	; 725e
	defb 000h,000h	; 7260
	defb 000h,000h	; 7262
	defb 000h,000h	; 7264
	defb 000h,000h	; 7266
	defb 000h,000h	; 7268
	defb 000h,000h	; 726a
	defb 000h,000h	; 726c
	defb 000h,000h	; 726e
	defb 000h,020h	; 7270
	defb 000h,000h	; 7272
	defb 004h,000h	; 7274
	defb 001h,010h	; 7276
	defb 000h,000h	; 7278
	defb 000h,040h	; 727a
	defb 002h,000h	; 727c
	defb 000h,010h	; 727e
	defb 004h,000h	; 7280
	defb 000h,080h	; 7282
	defb 002h,000h	; 7284
	defb 000h,0a0h	; 7286
	defb 004h,000h	; 7288
	defb 011h,008h	; 728a
	defb 004h,020h	; 728c
	defb 011h,010h	; 728e
	defb 000h,040h	; 7290
	defb 009h,020h	; 7292
	defb 001h,000h	; 7294
	defb 000h,000h	; 7296
	defb 000h,000h	; 7298
	defb 000h,000h	; 729a
	defb 000h,000h	; 729c
	defb 000h,000h	; 729e
	defb 000h,000h	; 72a0
	defb 000h,000h	; 72a2
	defb 000h,000h	; 72a4
	defb 000h,000h	; 72a6
	defb 000h,000h	; 72a8
	defb 000h,000h	; 72aa
	defb 000h,000h	; 72ac
	defb 000h,000h	; 72ae
	defb 000h,000h	; 72b0
	defb 000h,000h	; 72b2
	defb 000h,000h	; 72b4
	defb 000h,000h	; 72b6
	defb 000h,000h	; 72b8
	defb 000h,000h	; 72ba
	defb 000h,000h	; 72bc
	defb 000h,000h	; 72be
	defb 001h,000h	; 72c0
	defb 000h,000h	; 72c2
	defb 002h,080h	; 72c4
	defb 000h,000h	; 72c6
	defb 004h,040h	; 72c8
	defb 001h,000h	; 72ca
	defb 004h,020h	; 72cc
	defb 011h,010h	; 72ce
	defb 002h,040h	; 72d0
	defb 008h,020h	; 72d2
	defb 001h,008h	; 72d4
	defb 024h,020h	; 72d6

; ----------------------------------------------------------------------
; DATOS sprite_vagoneta_2: La parte de detras de la vagoneta (24x32, base
;   0x7278, 0xD50E)
;   0x72d8..0x7338  (96 bytes)
DATA_sprite_vagoneta_2:
	defb 000h,000h,000h	; 72d8
	defb 000h,000h,000h	; 72db
	defb 000h,000h,000h	; 72de
	defb 000h,000h,000h	; 72e1
	defb 000h,000h,000h	; 72e4
	defb 000h,000h,000h	; 72e7
	defb 000h,000h,000h	; 72ea
	defb 000h,000h,000h	; 72ed
	defb 003h,0c0h,000h	; 72f0
	defb 00bh,020h,000h	; 72f3
	defb 02bh,090h,000h	; 72f6
	defb 02bh,0c8h,000h	; 72f9
	defb 029h,0e4h,000h	; 72fc
	defb 02ch,0f2h,000h	; 72ff
	defb 02eh,079h,000h	; 7302
	defb 02fh,03ch,080h	; 7305
	defb 00fh,080h,000h	; 7308
	defb 0ffh,0ffh,0e0h	; 730b
	defb 0ffh,0f8h,000h	; 730e
	defb 080h,03bh,0a8h	; 7311
	defb 0aah,0bbh,0ach	; 7314
	defb 080h,038h,000h	; 7317
	defb 0ffh,0ffh,0feh	; 731a
	defb 0f0h,000h,000h	; 731d
	defb 0e7h,0ffh,0ffh	; 7320
	defb 0cfh,0ffh,0ffh	; 7323
	defb 080h,000h,000h	; 7326
	defb 0bfh,0ffh,0feh	; 7329
	defb 000h,000h,000h	; 732c
	defb 0ffh,0ceh,01ch	; 732f
	defb 000h,007h,0f8h	; 7332
	defb 000h,001h,0e0h	; 7335

; ----------------------------------------------------------------------
; DATOS tabla_dibujos: 144 punteros a los dibujos de las salas y del marcador
;   (0xC680, 0xCE0B); el ultimo es 0x0000
;   0x7338..0x7458  (288 bytes)
DATA_tabla_dibujos:
	defw 07458h,074c6h,074feh,07521h,0758fh,075e2h,07608h,07640h	; 7338
	defw 07666h,0768ch,076dfh,0774dh,07773h,07817h,0786ah,07890h	; 7348
	defw 078d3h,07926h,07970h,079b3h,07a8dh,07ab8h,07adbh,07af6h	; 7358
	defw 07b09h,07b14h,07b1fh,07b2ah,07b35h,07b40h,07b4bh,07bb9h	; 7368
	defw 07c5dh,07d13h,07e23h,07e76h,07ea9h,07ee1h,07f04h,07f60h	; 7378
	defw 07fbch,080cch,081bfh,081e2h,08235h,08288h,082bbh,082deh	; 7388
	defw 08316h,08361h,083a4h,08447h,08491h,084dch,084ffh,08522h	; 7398
	defw 08565h,08568h,0858bh,085b1h,085d4h,085f7h,0861ah,0863dh	; 73a8
	defw 08660h,08683h,086a6h,086c9h,086ech,0870fh,08732h,08775h	; 73b8
	defw 087bfh,087e2h,08805h,08828h,0884bh,0886eh,08894h,088bah	; 73c8
	defw 08904h,0894eh,08974h,0899ah,089c0h,08a13h,08b8fh,08ba2h	; 73d8
	defw 08bdah,08beeh,08c11h,08c5bh,08c86h,08cf4h,08d07h,08d22h	; 73e8
	defw 08d35h,08d7fh,08da5h,08dcbh,08eedh,08f13h,08fd6h,09051h	; 73f8
	defw 09094h,09157h,0918ah,09195h,091a0h,091abh,091b6h,091c1h	; 7408
	defw 091cch,092dch,09422h,094b4h,094d7h,096d1h,096d4h,09777h	; 7418
	defw 099aah,09f4ch,09fdeh,09ff9h,0a433h,0a46bh,0a4a3h,0a4c9h	; 7428
	defw 0a501h,0a539h,0a56ch,0a5bfh,0a612h,0a645h,0a67dh,0a6a3h	; 7438
	defw 0a6dbh,0a713h,0a746h,0a769h,0a784h,0a7cfh,0a802h,00000h	; 7448

; ----------------------------------------------------------------------
; DATOS dibujo_0: El dibujo 0: 3 de ancho por 4 de alto en caracteres, 96
;   bytes de dibujo y 12 de color
;   0x7458..0x74c6  (110 bytes)
DATA_dibujo_0:
	defb 004h,003h,000h,07eh,000h,001h,0ffh,080h,003h,087h,0c0h,007h,01fh,0e0h,00eh,07fh	; 7458  ...~............
	defb 0f0h,00ch,0ffh,0f0h,01dh,0ffh,0f8h,001h,0ffh,0e0h,030h,07eh,00ch,04fh,000h,0f2h	; 7468  ..........0~.O..
	defb 048h,0ffh,012h,048h,081h,012h,038h,081h,01ch,007h,081h,0e0h,010h,07eh,008h,00bh	; 7478  H..H..8......~..
	defb 000h,0f0h,00dh,0ffh,0f0h,007h,0ffh,0e0h,003h,0ffh,0c0h,001h,0ffh,080h,002h,07eh	; 7488  ...............~
	defb 040h,002h,081h,040h,000h,0bdh,000h,006h,000h,060h,00fh,0ffh,0f0h,003h,0e7h,0c0h	; 7498  @..@.....`......
	defb 01dh,0dbh,0b8h,01ch,03ch,038h,03dh,0bdh,0bch,008h,000h,010h,060h,03ch,006h,078h	; 74a8  ....<8=.....`<.x
	defb 07eh,01eh,003h,043h,043h,043h,043h,043h,003h,043h,043h,003h,043h,043h	; 74b8  ~..CCCCC.CC.CC

; ----------------------------------------------------------------------
; DATOS dibujo_1: El dibujo 1: 3 de ancho por 2 de alto en caracteres, 48
;   bytes de dibujo y 6 de color
;   0x74c6..0x74fe  (56 bytes)
DATA_dibujo_1:
	defb 002h,003h,000h,00eh,000h,000h,01fh,000h,000h,039h,080h,040h,070h,0c0h,050h,071h	; 74c6  .........9.@p.Pq
	defb 060h,058h,03ah,030h,002h,09ch,030h,06eh,08eh,070h,06eh,0a7h,0c0h,002h,0b3h,098h	; 74d6  `X:0..0n.pn.....
	defb 058h,039h,0bch,050h,000h,039h,040h,000h,013h,000h,000h,007h,000h,000h,00eh,000h	; 74e6  X9.P.9@.........
	defb 000h,00ch,004h,007h,007h,044h,047h,047h	; 74f6  .....DGG

; ----------------------------------------------------------------------
; DATOS dibujo_2: El dibujo 2: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x74fe..0x7521  (35 bytes)
DATA_dibujo_2:
	defb 002h,002h,000h,000h,077h,077h,000h,000h,03ch,03ch,07eh,07eh,07eh,07eh,000h,000h	; 74fe  ....ww..<<~~~~..
	defb 05ah,05ah,000h,000h,03ch,03ch,03ch,03ch,000h,000h,024h,024h,05ah,05ah,05ah,05ah	; 750e  ZZ..<<<<..$$ZZZZ
	defb 05ah,05ah,0c5h	; 751e

; ----------------------------------------------------------------------
; DATOS dibujo_3: El dibujo 3: 3 de ancho por 4 de alto en caracteres, 96
;   bytes de dibujo y 12 de color
;   0x7521..0x758f  (110 bytes)
DATA_dibujo_3:
	defb 004h,003h,09fh,0ffh,0d5h,09fh,0ffh,0abh,000h,000h,000h,04fh,0ffh,0d6h,000h,000h	; 7521  ...........O....
	defb 000h,09fh,0ffh,0abh,09fh,0ffh,0d5h,000h,000h,000h,04fh,0ffh,0aah,04fh,0ffh,0d6h	; 7531  ..........O..O..
	defb 049h,0fch,0aah,048h,0f8h,0d6h,04dh,005h,0aah,04eh,003h,0d6h,04eh,08bh,0aah,04eh	; 7541  I..H..M..N..N..N
	defb 053h,0d6h,04eh,003h,0aah,04dh,075h,0d6h,048h,088h,0aah,049h,08ch,0d6h,04fh,0ffh	; 7551  S.N..Mu.H..I..O.
	defb 0aah,04fh,0ffh,0d6h,04fh,0ffh,0aah,04fh,0ffh,0d6h,000h,000h,000h,09fh,0ffh,0abh	; 7561  .O..O..O........
	defb 09fh,0ffh,0d5h,000h,000h,000h,04fh,0ffh,0eah,000h,000h,000h,09fh,0ffh,0d5h,09fh	; 7571  ......O.........
	defb 0ffh,0abh,045h,045h,005h,047h,047h,007h,047h,047h,007h,045h,045h,005h	; 7581  ..EE.GG.GG.EE.

; ----------------------------------------------------------------------
; DATOS dibujo_4: El dibujo 4: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y 9 de color
;   0x758f..0x75e2  (83 bytes)
DATA_dibujo_4:
	defb 003h,003h,000h,000h,000h,0efh,0ffh,0f7h,0a5h,055h,053h,04ah,0aah,0a5h,000h,000h	; 758f  .........USJ....
	defb 000h,0efh,0ffh,0f3h,0e9h,0ffh,095h,0e8h,0ffh,013h,0ech,07eh,035h,0eeh,081h,073h	; 759f  ...........~5..s
	defb 0efh,000h,0f5h,0afh,042h,0f3h,0afh,066h,0f5h,0afh,024h,0f3h,0afh,081h,0f5h,0efh	; 75af  ....B..f..$.....
	defb 05ah,0f3h,0eeh,042h,075h,0ech,07eh,033h,0ech,0ffh,035h,0efh,0ffh,0f3h,000h,000h	; 75bf  Z..Bu.~3..5.....
	defb 000h,0efh,0ffh,0f5h,0efh,0ffh,0f3h,0efh,0ffh,0f5h,042h,042h,002h,042h,042h,002h	; 75cf  ..........BB.BB.
	defb 042h,042h,002h	; 75df

; ----------------------------------------------------------------------
; DATOS dibujo_5: El dibujo 5: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x75e2..0x7608  (38 bytes)
DATA_dibujo_5:
	defb 002h,002h,000h,000h,0f7h,0efh,000h,000h,0f7h,0efh,0f7h,0efh,037h,0ech,080h,001h	; 75e2  ............7...
	defb 0bfh,0fdh,0b0h,00dh,0bfh,0fdh,080h,001h,037h,0ech,0f7h,0efh,0f7h,0efh,000h,000h	; 75f2  ........7.......
	defb 0f7h,0efh,045h,005h,045h,005h	; 7602

; ----------------------------------------------------------------------
; DATOS dibujo_6: El dibujo 6: 2 de ancho por 3 de alto en caracteres, 48
;   bytes de dibujo y 6 de color
;   0x7608..0x7640  (56 bytes)
DATA_dibujo_6:
	defb 003h,002h,000h,0b0h,006h,0a0h,002h,080h,000h,09ch,00ch,0b8h,006h,0b0h,002h,0a0h	; 7608  ................
	defb 038h,080h,01ch,08ch,00eh,098h,006h,0b0h,002h,0a0h,000h,080h,01ch,09ch,036h,0b6h	; 7618  8.............6.
	defb 020h,002h,00fh,0d8h,00fh,0d8h,000h,000h,00fh,0d8h,00fh,098h,007h,0b0h,007h,030h	; 7628   ..............0
	defb 003h,060h,044h,004h,044h,004h,042h,002h	; 7638  .`D.D.B.

; ----------------------------------------------------------------------
; DATOS dibujo_7: El dibujo 7: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x7640..0x7666  (38 bytes)
DATA_dibujo_7:
	defb 002h,002h,000h,000h,0ffh,0ffh,092h,049h,0ffh,0ffh,000h,000h,055h,056h,06ah,0aah	; 7640  .......I....UVj.
	defb 055h,056h,06ah,0aah,055h,056h,06ah,0aah,055h,056h,000h,000h,0ffh,0ffh,092h,049h	; 7650  UVj.UVj.UV.....I
	defb 0ffh,0ffh,046h,006h,046h,006h	; 7660

; ----------------------------------------------------------------------
; DATOS dibujo_8: El dibujo 8: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x7666..0x768c  (38 bytes)
DATA_dibujo_8:
	defb 002h,002h,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,06dh,0b6h,06dh,0b6h	; 7666  ............m.m.
	defb 06dh,0b6h,06dh,0b6h,06dh,0b6h,06dh,0b6h,06dh,0b6h,000h,000h,0ffh,0ffh,000h,000h	; 7676  m.m.m.m.m.......
	defb 0ffh,0ffh,043h,003h,043h,003h	; 7686

; ----------------------------------------------------------------------
; DATOS dibujo_9: El dibujo 9: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y 9 de color
;   0x768c..0x76df  (83 bytes)
DATA_dibujo_9:
	defb 003h,003h,000h,000h,000h,000h,000h,000h,000h,03ch,000h,000h,03ch,000h,000h,000h	; 768c  .........<..<...
	defb 000h,00fh,0ffh,0f0h,00fh,0ffh,0f0h,00ah,000h,050h,00ah,0ffh,070h,00ah,0a7h,050h	; 769c  .........P..p..P
	defb 00eh,093h,070h,00ah,0c9h,050h,00ah,0a5h,070h,00eh,093h,050h,00ah,0c9h,070h,00ah	; 76ac  ..p..P..p..P..p.
	defb 0ffh,050h,00ah,000h,050h,00fh,0ffh,0f0h,00fh,0ffh,0f0h,000h,000h,000h,036h,0dbh	; 76bc  .P..P.........6.
	defb 06ch,000h,000h,000h,0dfh,0ffh,0fbh,0efh,0ffh,0f7h,042h,042h,042h,042h,045h,042h	; 76cc  l.........BBBBEB
	defb 042h,042h,042h	; 76dc

; ----------------------------------------------------------------------
; DATOS dibujo_10: El dibujo 10: 4 de ancho por 3 de alto en caracteres, 96
;   bytes de dibujo y 12 de color
;   0x76df..0x774d  (110 bytes)
DATA_dibujo_10:
	defb 003h,004h,000h,000h,000h,000h,0ffh,0ffh,0ffh,055h,0e0h,000h,000h,003h,0edh,0ffh	; 76df  .........U......
	defb 0ffh,015h,0edh,0f8h,01fh,0a3h,0edh,0f8h,01fh,015h,0edh,0feh,07fh,0a3h,0edh,0ffh	; 76ef  ................
	defb 0ffh,015h,0e0h,000h,000h,003h,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0abh,000h,000h	; 76ff  .........U......
	defb 000h,000h,0f7h,0ffh,0ffh,045h,0f7h,000h,000h,0abh,0f7h,0ffh,0ffh,045h,0f7h,000h	; 770f  .....E.......E..
	defb 000h,0abh,0f7h,0ffh,0ffh,045h,0f7h,0c0h,003h,0abh,0f7h,0ffh,0ffh,045h,0f7h,0c0h	; 771f  .....E.......E..
	defb 003h,0abh,007h,0ffh,0ffh,040h,077h,0f0h,00fh,0aah,0f7h,0ffh,0ffh,045h,0f0h,000h	; 772f  .....@w......E..
	defb 000h,00bh,046h,046h,006h,006h,046h,046h,006h,006h,046h,046h,006h,006h	; 773f  ..FF..FF..FF..

; ----------------------------------------------------------------------
; DATOS dibujo_11: El dibujo 11: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x774d..0x7773  (38 bytes)
DATA_dibujo_11:
	defb 002h,002h,000h,000h,0f7h,0efh,0f7h,0efh,000h,000h,05dh,0bah,0ddh,0bbh,0d1h,08bh	; 774d  ..........].....
	defb 0c7h,0e3h,018h,018h,0dbh,0dbh,0dbh,0dbh,018h,018h,0c7h,0e3h,0d1h,08bh,0ddh,0bbh	; 775d  ................
	defb 0ddh,0bbh,044h,004h,044h,004h	; 776d

; ----------------------------------------------------------------------
; DATOS dibujo_12: El dibujo 12: 9 de ancho por 2 de alto en caracteres, 144
;   bytes de dibujo y 18 de color
;   0x7773..0x7817  (164 bytes)
DATA_dibujo_12:
	defb 002h,009h,000h,018h,000h,000h,000h,000h,000h,018h,000h,000h,018h,000h,000h,000h	; 7773  ................
	defb 000h,000h,018h,000h,000h,018h,000h,000h,000h,000h,000h,018h,000h,01bh,0dbh,0deh	; 7783  ................
	defb 0ffh,0ffh,0ffh,07bh,0dbh,0d8h,03bh,0c3h,0deh,000h,000h,000h,07bh,0c3h,0dch,07bh	; 7793  ...{..;.....{..{
	defb 0ffh,0dfh,0bfh,0ffh,0fdh,0fbh,0ffh,0deh,0fbh,0ffh,0dfh,080h,000h,001h,0fbh,0ffh	; 77a3  ................
	defb 0dfh,0fbh,0ffh,0dfh,0ffh,0ffh,0ffh,0fbh,0ffh,0dfh,000h,000h,000h,000h,000h,000h	; 77b3  ................
	defb 000h,000h,000h,037h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ech,037h,0ffh,0ffh,0ffh	; 77c3  ...7........7...
	defb 0ffh,0ffh,0ffh,0ffh,0ech,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77f3  ................
	defb 000h,000h,041h,041h,041h,041h,041h,041h,041h,041h,041h,045h,045h,045h,045h,045h	; 7803  ..AAAAAAAAAEEEEE
	defb 045h,045h,045h,045h	; 7813

; ----------------------------------------------------------------------
; DATOS dibujo_13: El dibujo 13: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y 9 de color
;   0x7817..0x786a  (83 bytes)
DATA_dibujo_13:
	defb 003h,003h,0efh,0ffh,0f7h,0efh,0ffh,0f7h,0e0h,000h,007h,010h,000h,008h,0cfh,0b7h	; 7817  ................
	defb 0f3h,0c8h,030h,003h,0c8h,048h,033h,0cbh,07bh,073h,0c7h,07bh,073h,0cch,000h,033h	; 7827  ..0..H3.{s.{s..3
	defb 0c8h,0fch,003h,0c8h,0cch,013h,0c0h,0b4h,013h,0c8h,0b4h,013h,0c8h,0b4h,013h,0c8h	; 7837  ................
	defb 0b4h,013h,0c8h,0cch,013h,0c8h,0fch,013h,0c8h,000h,013h,0ceh,0fdh,0f3h,010h,0b4h	; 7847  ................
	defb 008h,0e0h,000h,007h,0efh,0ffh,0f7h,0efh,0ffh,0f7h,042h,042h,002h,042h,042h,002h	; 7857  ..........BB.BB.
	defb 042h,042h,002h	; 7867

; ----------------------------------------------------------------------
; DATOS dibujo_14: El dibujo 14: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x786a..0x7890  (38 bytes)
DATA_dibujo_14:
	defb 002h,002h,000h,000h,000h,000h,07fh,0feh,0bfh,0fdh,0c0h,003h,0cfh,0f3h,0dfh,0fbh	; 786a  ................
	defb 0c0h,003h,0cfh,0f3h,0dfh,0fbh,0c0h,003h,0cfh,0f3h,0dfh,0fbh,0c0h,003h,0bfh,0fdh	; 787a  ................
	defb 07fh,0feh,045h,005h,045h,005h	; 788a

; ----------------------------------------------------------------------
; DATOS dibujo_15: El dibujo 15: 4 de ancho por 2 de alto en caracteres, 64
;   bytes de dibujo y un color para todo (bit 7)
;   0x7890..0x78d3  (67 bytes)
DATA_dibujo_15:
	defb 002h,004h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,077h,077h	; 7890  ..............ww
	defb 077h,077h,077h,077h,077h,077h,000h,000h,000h,000h,003h,0c0h,003h,0c0h,007h,0e0h	; 78a0  wwwwww..........
	defb 007h,0e0h,00eh,070h,00eh,070h,01ch,038h,01ch,038h,038h,01ch,038h,01ch,070h,00eh	; 78b0  ...p.p.8.88.8.p.
	defb 070h,00eh,0e0h,007h,0e0h,007h,000h,000h,000h,000h,077h,077h,077h,077h,077h,077h	; 78c0  p.........wwwwww
	defb 077h,077h,0c6h	; 78d0

; ----------------------------------------------------------------------
; DATOS dibujo_16: El dibujo 16: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y 9 de color
;   0x78d3..0x7926  (83 bytes)
DATA_dibujo_16:
	defb 003h,003h,000h,000h,000h,077h,0ffh,0aah,0f0h,000h,005h,0f7h,0ffh,09bh,000h,000h	; 78d3  .....w..........
	defb 000h,0ffh,0dbh,095h,0ffh,0dbh,09bh,0ffh,0dbh,095h,000h,000h,000h,0f6h,0ffh,02bh	; 78e3  ...............+
	defb 0f6h,081h,025h,0f6h,081h,02bh,0f6h,0ffh,025h,0f0h,000h,00bh,0f2h,0feh,045h,0f0h	; 78f3  ..%..+..%.....E.
	defb 000h,00bh,0f6h,0ffh,025h,0f6h,081h,02bh,0f6h,081h,025h,0f6h,0ffh,02bh,0f0h,000h	; 7903  ....%..+..%..+..
	defb 005h,0f2h,0feh,04bh,002h,0feh,040h,0f2h,0feh,04bh,045h,005h,005h,045h,005h,005h	; 7913  ...K..@..KE..E..
	defb 045h,005h,005h	; 7923

; ----------------------------------------------------------------------
; DATOS dibujo_17: El dibujo 17: 4 de ancho por 2 de alto en caracteres, 64
;   bytes de dibujo y 8 de color
;   0x7926..0x7970  (74 bytes)
DATA_dibujo_17:
	defb 002h,004h,000h,000h,000h,000h,077h,077h,077h,077h,077h,077h,077h,077h,000h,000h	; 7926  ......wwwwwwww..
	defb 000h,000h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,000h,000h	; 7936  ......UUUU......
	defb 000h,000h,03ch,03ch,03ch,03ch,081h,081h,081h,081h,0bdh,0bdh,0bdh,0bdh,03ch,03ch	; 7946  ..<<<<........<<
	defb 03ch,03ch,000h,000h,000h,000h,0dbh,0dbh,0dbh,0dbh,099h,099h,099h,099h,0bdh,0bdh	; 7956  <<..............
	defb 0bdh,0bdh,044h,044h,044h,044h,004h,004h,004h,004h	; 7966  ..DDDD....

; ----------------------------------------------------------------------
; DATOS dibujo_18: El dibujo 18: 4 de ancho por 2 de alto en caracteres, 64
;   bytes de dibujo y un color para todo (bit 7)
;   0x7970..0x79b3  (67 bytes)
DATA_dibujo_18:
	defb 002h,004h,000h,000h,000h,000h,077h,077h,077h,077h,000h,000h,000h,000h,07fh,07fh	; 7970  ......wwww......
	defb 07fh,07fh,041h,041h,041h,041h,05dh,05dh,05dh,05dh,000h,000h,000h,000h,06bh,06bh	; 7980  ..AAAA]]]]....kk
	defb 06bh,06bh,063h,063h,063h,063h,06bh,06bh,06bh,06bh,063h,063h,063h,063h,06bh,06bh	; 7990  kkcccckkkkcccckk
	defb 06bh,06bh,000h,000h,000h,000h,05dh,05dh,05dh,05dh,041h,041h,041h,041h,07fh,07fh	; 79a0  kk....]]]]AAAA..
	defb 07fh,07fh,0c2h	; 79b0

; ----------------------------------------------------------------------
; DATOS dibujo_19: El dibujo 19: 6 de ancho por 4 de alto en caracteres, 192
;   bytes de dibujo y 24 de color
;   0x79b3..0x7a8d  (218 bytes)
DATA_dibujo_19:
	defb 004h,006h,03eh,0ffh,0ffh,0ffh,0ffh,07ch,060h,000h,000h,000h,000h,006h,0c0h,000h	; 79b3  ..>....|`.......
	defb 000h,000h,000h,003h,08eh,0ffh,0ffh,0ffh,0ffh,071h,098h,000h,000h,000h,000h,019h	; 79c3  .........q......
	defb 093h,0ffh,087h,0e1h,0ffh,0c9h,097h,0feh,031h,08ch,07fh,0e9h,007h,0fch,0fdh,0bfh	; 79d3  ........1.......
	defb 03fh,0e0h,097h,0fdh,0e1h,087h,0bfh,0e9h,097h,0f0h,0cfh,0f3h,00fh,0e9h,097h,0e6h	; 79e3  ?...............
	defb 00fh,0f0h,067h,0e9h,097h,0efh,060h,006h,0f7h,0e9h,097h,083h,03bh,0dch,0c1h,0e9h	; 79f3  ..g...`.....;...
	defb 097h,03ah,000h,000h,05ch,0e9h,090h,078h,003h,0c0h,01eh,009h,090h,008h,003h,0c0h	; 7a03  .:..\..x........
	defb 010h,009h,000h,0e0h,003h,0c0h,007h,000h,091h,0f0h,000h,000h,00fh,089h,091h,0f0h	; 7a13  ................
	defb 003h,0c0h,00fh,089h,098h,000h,000h,000h,000h,019h,08eh,0ffh,0ffh,0ffh,0ffh,071h	; 7a23  ...............q
	defb 0c6h,0b2h,055h,047h,0c9h,063h,066h,092h,055h,045h,049h,066h,026h,0ffh,0ffh,0ffh	; 7a33  ..UG.cf.UEIf&...
	defb 0ffh,064h,000h,000h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0eeh,0f0h,00eh,0eeh	; 7a43  .d..............
	defb 0eeh,0eeh,0eeh,0f0h,00eh,0eeh,0eeh,0eeh,0eeh,0f0h,00eh,0eeh,0eeh,0eeh,0eeh,0f0h	; 7a53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a63  ................
	defb 000h,000h,003h,003h,003h,043h,043h,043h,003h,003h,003h,043h,043h,043h,003h,003h	; 7a73  .....CCC...CCC..
	defb 003h,043h,043h,043h,042h,042h,046h,046h,044h,044h	; 7a83  .CCCBBFFDD

; ----------------------------------------------------------------------
; DATOS dibujo_20: El dibujo 20: 1 de ancho por 5 de alto en caracteres, 40
;   bytes de dibujo y un color para todo (bit 7)
;   0x7a8d..0x7ab8  (43 bytes)
DATA_dibujo_20:
	defb 005h,001h,000h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h	; 7a8d  ...rrrrrrrrrrrrr
	defb 072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h	; 7a9d  rrrrrrrrrrrrrrrr
	defb 072h,072h,072h,072h,072h,072h,072h,072h,072h,000h,0c6h	; 7aad  rrrrrrrrr..

; ----------------------------------------------------------------------
; DATOS dibujo_21: El dibujo 21: 1 de ancho por 4 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x7ab8..0x7adb  (35 bytes)
DATA_dibujo_21:
	defb 004h,001h,000h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h	; 7ab8  ...rrrrrrrrrrrrr
	defb 072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h	; 7ac8  rrrrrrrrrrrrrrrr
	defb 072h,000h,0c6h	; 7ad8

; ----------------------------------------------------------------------
; DATOS dibujo_22: El dibujo 22: 1 de ancho por 3 de alto en caracteres, 24
;   bytes de dibujo y un color para todo (bit 7)
;   0x7adb..0x7af6  (27 bytes)
DATA_dibujo_22:
	defb 003h,001h,000h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h	; 7adb  ...rrrrrrrrrrrrr
	defb 072h,072h,072h,072h,072h,072h,072h,072h,072h,000h,0c6h	; 7aeb  rrrrrrrrr..

; ----------------------------------------------------------------------
; DATOS dibujo_23: El dibujo 23: 1 de ancho por 2 de alto en caracteres, 16
;   bytes de dibujo y un color para todo (bit 7)
;   0x7af6..0x7b09  (19 bytes)
DATA_dibujo_23:
	defb 002h,001h,000h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h	; 7af6  ...rrrrrrrrrrrrr
	defb 072h,000h,0c6h	; 7b06

; ----------------------------------------------------------------------
; DATOS dibujo_24: El dibujo 24: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x7b09..0x7b14  (11 bytes)
DATA_dibujo_24:
	defb 001h,001h,072h,072h,000h,0f9h,0f9h,000h,072h,072h,0c6h	; 7b09  ..rr....rr.

; ----------------------------------------------------------------------
; DATOS dibujo_25: El dibujo 25: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x7b14..0x7b1f  (11 bytes)
DATA_dibujo_25:
	defb 001h,001h,072h,072h,000h,0f9h,0f9h,000h,0f9h,0f9h,0c6h	; 7b14  ..rr.......

; ----------------------------------------------------------------------
; DATOS dibujo_26: El dibujo 26: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x7b1f..0x7b2a  (11 bytes)
DATA_dibujo_26:
	defb 001h,001h,072h,072h,072h,000h,0f9h,0f9h,0f9h,0f9h,0c6h	; 7b1f  ..rrr......

; ----------------------------------------------------------------------
; DATOS dibujo_27: El dibujo 27: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x7b2a..0x7b35  (11 bytes)
DATA_dibujo_27:
	defb 001h,001h,018h,0dbh,0dbh,0dbh,018h,000h,0c3h,018h,0c6h	; 7b2a  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_28: El dibujo 28: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x7b35..0x7b40  (11 bytes)
DATA_dibujo_28:
	defb 001h,001h,0ffh,0f8h,0e6h,0d8h,0d0h,0a0h,0a0h,080h,0f0h	; 7b35  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_29: El dibujo 29: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x7b40..0x7b4b  (11 bytes)
DATA_dibujo_29:
	defb 001h,001h,080h,0a0h,0a0h,0d0h,0d8h,0e6h,0f8h,0ffh,0f0h	; 7b40  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_30: El dibujo 30: 3 de ancho por 4 de alto en caracteres, 96
;   bytes de dibujo y 12 de color
;   0x7b4b..0x7bb9  (110 bytes)
DATA_dibujo_30:
	defb 004h,003h,000h,000h,000h,07fh,0ffh,0fch,000h,000h,000h,07eh,0feh,0fch,07eh,0feh	; 7b4b  ...........~..~.
	defb 0fch,07eh,0feh,0fch,000h,000h,000h,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh	; 7b5b  .~..............
	defb 0ffh,0ffh,0feh,0ffh,0ffh,0feh,000h,000h,000h,07eh,0feh,0fch,07eh,0feh,0fch,07eh	; 7b6b  .........~..~..~
	defb 0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,000h,000h	; 7b7b  ..~..~..~..~....
	defb 000h,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh	; 7b8b  ................
	defb 000h,000h,000h,07eh,0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,000h,000h,000h,07fh	; 7b9b  ...~..~..~......
	defb 0ffh,0fch,046h,046h,006h,046h,046h,006h,046h,046h,006h,046h,046h,006h	; 7bab  ..FF.FF.FF.FF.

; ----------------------------------------------------------------------
; DATOS dibujo_31: El dibujo 31: 3 de ancho por 6 de alto en caracteres, 144
;   bytes de dibujo y 18 de color
;   0x7bb9..0x7c5d  (164 bytes)
DATA_dibujo_31:
	defb 006h,003h,000h,000h,000h,07fh,0ffh,0fch,000h,000h,000h,07eh,0feh,0fch,07eh,0feh	; 7bb9  ...........~..~.
	defb 0fch,07eh,0feh,0fch,000h,000h,000h,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh	; 7bc9  .~..............
	defb 0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh,000h,000h,000h,07eh,0feh,0fch,07eh	; 7bd9  ............~..~
	defb 0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,000h,000h	; 7be9  ..~..~..~..~....
	defb 000h,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh	; 7bf9  ................
	defb 0ffh,0ffh,0feh,0ffh,0ffh,0feh,000h,000h,000h,07eh,0feh,0fch,07eh,0feh,0fch,07eh	; 7c09  .........~..~..~
	defb 0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,000h,000h,000h,0ffh,0ffh	; 7c19  ..~..~..~.......
	defb 0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh,0feh	; 7c29  ................
	defb 000h,000h,000h,07eh,0feh,0fch,07eh,0feh,0fch,07eh,0feh,0fch,000h,000h,000h,07fh	; 7c39  ...~..~..~......
	defb 0ffh,0fch,046h,046h,006h,046h,046h,006h,046h,046h,006h,046h,046h,006h,046h,046h	; 7c49  ..FF.FF.FF.FF.FF
	defb 006h,046h,046h,006h	; 7c59

; ----------------------------------------------------------------------
; DATOS dibujo_32: El dibujo 32: 4 de ancho por 5 de alto en caracteres, 160
;   bytes de dibujo y 20 de color
;   0x7c5d..0x7d13  (182 bytes)
DATA_dibujo_32:
	defb 005h,004h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,0ffh,0ffh	; 7c5d  ................
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh	; 7c6d  ................
	defb 0ffh,0feh,000h,000h,000h,000h,07eh,0feh,0feh,0eeh,07eh,0feh,0feh,09eh,07eh,0feh	; 7c7d  ......~...~...~.
	defb 0feh,07eh,07eh,0feh,0fch,0feh,07eh,0feh,0fbh,0feh,07eh,0feh,0e7h,0fch,07eh,0feh	; 7c8d  .~~...~...~...~.
	defb 0dfh,0f8h,07eh,0feh,03fh,0e4h,07eh,0feh,0ffh,0dch,07eh,0f9h,0ffh,03ch,07eh,0f7h	; 7c9d  ..~.?.~...~..<~.
	defb 0feh,0fch,07eh,0cfh,0f8h,0fch,07eh,0bfh,0f6h,0fch,07eh,07fh,0ceh,0fch,07dh,0ffh	; 7cad  ..~...~...~...}.
	defb 0beh,0fch,073h,0feh,07eh,0fch,06fh,0fch,0feh,0fch,01fh,0f2h,0feh,0fch,07fh,0eeh	; 7cbd  ..s.~.o.........
	defb 0feh,0fch,0ffh,09eh,0feh,0fch,0ffh,07eh,0feh,0fch,0fch,0feh,0feh,0fch,0fah,0feh	; 7ccd  .......~........
	defb 0feh,0fch,000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh	; 7cdd  ................
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,0ffh,0ffh	; 7ced  ................
	defb 0ffh,0feh,042h,042h,042h,042h,046h,046h,006h,006h,046h,046h,006h,006h,046h,046h	; 7cfd  ..BBBBFF..FF..FF
	defb 006h,006h,042h,042h,042h,042h	; 7d0d

; ----------------------------------------------------------------------
; DATOS dibujo_33: El dibujo 33: 6 de ancho por 5 de alto en caracteres, 240
;   bytes de dibujo y 30 de color
;   0x7d13..0x7e23  (272 bytes)
DATA_dibujo_33:
	defb 005h,006h,000h,000h,000h,000h,000h,000h,0f7h,0ffh,0ffh,0ffh,0ffh,0deh,0f7h,0ffh	; 7d13  ................
	defb 0ffh,0ffh,0ffh,0deh,0f7h,0ffh,0ffh,0ffh,0ffh,0deh,0e0h,000h,000h,000h,000h,00eh	; 7d23  ................
	defb 0cfh,0ffh,0ffh,0ffh,0ffh,0e6h,01fh,0ffh,0ffh,0ffh,0ffh,0f0h,0deh,000h,000h,060h	; 7d33  ...............`
	defb 0c7h,0b6h,0deh,0dfh,0fbh,06eh,0d7h,0b6h,0deh,0dfh,0fbh,060h,0d7h,0f6h,0deh,0dfh	; 7d43  .....n.....`....
	defb 0fbh,07fh,0c3h,0b6h,0deh,0dfh,0fbh,07fh,0dbh,0f6h,0deh,0dfh,0fbh,070h,0dbh,0b6h	; 7d53  .............p..
	defb 0deh,0dfh,0fbh,076h,0c1h,0f6h,0deh,0dfh,0fbh,070h,0ddh,0b6h,0deh,0dfh,0fbh,076h	; 7d63  ...v.....p.....v
	defb 0ddh,0f6h,0deh,000h,000h,070h,0c1h,0b6h,0dfh,0ffh,0ffh,0ffh,0ffh,0f6h,0dfh,0ffh	; 7d73  .....p..........
	defb 0ffh,0ffh,0ffh,0f6h,0deh,0aah,0e3h,0ffh,0ffh,0f6h,0deh,0aah,0ebh,0ffh,0ffh,0f6h	; 7d83  ................
	defb 0dfh,0ffh,0ebh,006h,000h,076h,0dfh,0ffh,0e3h,076h,0d5h,076h,0deh,000h,0ebh,006h	; 7d93  .....v...v.v....
	defb 0d5h,076h,0deh,0aah,0ebh,006h,000h,076h,0deh,0aah,0ebh,076h,0ffh,076h,0deh,0aah	; 7da3  .v.....v...v.v..
	defb 0ebh,076h,089h,076h,0deh,0aah,0ebh,006h,0ffh,076h,0deh,0aah,0ebh,026h,0abh,076h	; 7db3  .v.v.....v...&.v
	defb 0deh,0aah,0e3h,076h,0ffh,076h,0deh,0aah,0ebh,006h,095h,076h,0deh,0aah,0ebh,076h	; 7dc3  ...v.v.....v...v
	defb 0ffh,076h,0deh,000h,0e3h,006h,000h,076h,0dfh,0ffh,0ffh,0ffh,0ffh,0f6h,0dfh,0ffh	; 7dd3  .v.....v........
	defb 0ffh,0ffh,0ffh,0f6h,01fh,0ffh,0ffh,0ffh,0ffh,0f0h,0c0h,000h,000h,000h,000h,006h	; 7de3  ................
	defb 0dfh,0ffh,0ffh,0ffh,0ffh,0f6h,0dfh,0ffh,0ffh,0ffh,0ffh,0f6h,0dfh,0ffh,0ffh,0ffh	; 7df3  ................
	defb 0ffh,0f6h,042h,042h,042h,042h,042h,042h,042h,041h,041h,042h,042h,042h,042h,042h	; 7e03  ..BBBBBBBAABBBBB
	defb 042h,042h,042h,042h,042h,044h,042h,042h,003h,042h,042h,042h,042h,042h,042h,042h	; 7e13  BBBBBDBB.BBBBBBB

; ----------------------------------------------------------------------
; DATOS dibujo_34: El dibujo 34: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y 9 de color
;   0x7e23..0x7e76  (83 bytes)
DATA_dibujo_34:
	defb 003h,003h,07bh,0ffh,0efh,07bh,0ffh,0efh,070h,000h,007h,067h,0ffh,0f3h,00fh,080h	; 7e23  ..{..{..p..g....
	defb 0f8h,069h,055h,05bh,069h,02ah,05bh,069h,055h,04bh,069h,02ah,04bh,06fh,055h,07bh	; 7e33  .iU[i*[iUKi*KoU{
	defb 069h,02ah,04bh,069h,080h,0fbh,069h,0ffh,0cbh,069h,080h,0fbh,06fh,0aah,0cbh,069h	; 7e43  i*Ki..i..i..o..i
	defb 080h,0fbh,069h,0ffh,0cbh,069h,0b6h,0fbh,069h,080h,0cbh,00fh,0b6h,0f8h,067h,0ffh	; 7e53  ..i..i..i.....g.
	defb 0f3h,070h,000h,007h,07bh,0ffh,0efh,07bh,0ffh,0efh,044h,044h,004h,044h,044h,004h	; 7e63  .p..{..{..DD.DD.
	defb 044h,044h,004h	; 7e73

; ----------------------------------------------------------------------
; DATOS dibujo_35: El dibujo 35: 3 de ancho por 2 de alto en caracteres, 48
;   bytes de dibujo y un color para todo (bit 7)
;   0x7e76..0x7ea9  (51 bytes)
DATA_dibujo_35:
	defb 002h,003h,000h,000h,000h,07fh,0ffh,0fch,0bfh,0ffh,0fah,0c0h,000h,004h,0dfh,0ffh	; 7e76  ................
	defb 0f2h,0d4h,0c6h,054h,0d4h,044h,052h,0d7h,0ffh,0d4h,0d2h,000h,092h,0d2h,0bah,094h	; 7e86  ...T.DR.........
	defb 0d2h,0bah,092h,0d2h,000h,094h,0dfh,0ffh,0f2h,0c0h,000h,004h,0aah,0aah,0aah,055h	; 7e96  ...............U
	defb 055h,054h,085h	; 7ea6

; ----------------------------------------------------------------------
; DATOS dibujo_36: El dibujo 36: 2 de ancho por 3 de alto en caracteres, 48
;   bytes de dibujo y 6 de color
;   0x7ea9..0x7ee1  (56 bytes)
DATA_dibujo_36:
	defb 003h,002h,05fh,0fdh,000h,000h,05fh,0fdh,051h,045h,055h,0d5h,051h,045h,05fh,0d5h	; 7ea9  .._..._.QEU.QE_.
	defb 051h,055h,05bh,0c5h,051h,055h,055h,0d5h,051h,045h,05bh,0d5h,051h,045h,05fh,0fdh	; 7eb9  QU[.QUU.QE[.QE_.
	defb 050h,005h,057h,075h,051h,045h,054h,015h,055h,0d5h,050h,005h,05fh,0fdh,000h,000h	; 7ec9  P.WuQET.U.P._...
	defb 05fh,0fdh,043h,003h,043h,003h,043h,003h	; 7ed9  _.C.C.C.

; ----------------------------------------------------------------------
; DATOS dibujo_37: El dibujo 37: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x7ee1..0x7f04  (35 bytes)
DATA_dibujo_37:
	defb 002h,002h,0efh,0eeh,0afh,0eah,0e0h,00eh,00fh,0e0h,0d0h,016h,0d5h,056h,0d0h,016h	; 7ee1  .............V..
	defb 0dfh,0f6h,0d2h,016h,0d2h,096h,0deh,0d6h,0d2h,016h,00fh,0e0h,0e0h,00eh,0afh,0eah	; 7ef1  ................
	defb 0efh,0eeh,087h	; 7f01

; ----------------------------------------------------------------------
; DATOS dibujo_38: El dibujo 38: 2 de ancho por 5 de alto en caracteres, 80
;   bytes de dibujo y 10 de color
;   0x7f04..0x7f60  (92 bytes)
DATA_dibujo_38:
	defb 005h,002h,002h,0a0h,007h,050h,00fh,0a8h,01fh,0d4h,03fh,0eah,000h,000h,006h,060h	; 7f04  .....P....?....`
	defb 006h,060h,006h,060h,000h,000h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h	; 7f14  .`.`.....P...P..
	defb 00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h	; 7f24  .P...P...P...P..
	defb 00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h	; 7f34  .P...P...P...P..
	defb 00fh,050h,000h,000h,05eh,02ah,05eh,010h,05eh,02ah,05eh,010h,05eh,02ah,05eh,010h	; 7f44  .P..^*^.^*^.^*^.
	defb 05eh,02ah,045h,005h,045h,005h,045h,005h,045h,005h,045h,005h	; 7f54  ^*E.E.E.E.E.

; ----------------------------------------------------------------------
; DATOS dibujo_39: El dibujo 39: 2 de ancho por 5 de alto en caracteres, 80
;   bytes de dibujo y 10 de color
;   0x7f60..0x7fbc  (92 bytes)
DATA_dibujo_39:
	defb 005h,002h,000h,080h,001h,040h,003h,0a0h,007h,050h,00fh,0a8h,01fh,054h,000h,000h	; 7f60  .....@...P...T..
	defb 006h,060h,006h,060h,006h,060h,000h,000h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h	; 7f70  .`.`.`...P...P..
	defb 00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h	; 7f80  .P...P...P...P..
	defb 00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h,00fh,050h,00fh,0a0h	; 7f90  .P...P...P...P..
	defb 00fh,050h,000h,000h,05eh,02ah,05eh,010h,05eh,02ah,05eh,010h,05eh,02ah,05eh,010h	; 7fa0  .P..^*^.^*^.^*^.
	defb 05eh,02ah,043h,003h,043h,003h,043h,003h,043h,003h,043h,003h	; 7fb0  ^*C.C.C.C.C.

; ----------------------------------------------------------------------
; DATOS dibujo_40: El dibujo 40: 5 de ancho por 6 de alto en caracteres, 240
;   bytes de dibujo y 30 de color
;   0x7fbc..0x80cc  (272 bytes)
DATA_dibujo_40:
	defb 006h,005h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h	; 7fbc  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,0feh,0e1h,086h,018h,061h,09eh,0e7h,096h,059h,0f3h,09eh	; 7fcc  .........a...Y..
	defb 0e3h,08eh,019h,073h,09eh,0e7h,096h,058h,061h,086h,0ffh,0ffh,0ffh,0ffh,0feh,000h	; 7fdc  ...s...Xa.......
	defb 000h,000h,000h,000h,07eh,0feh,0feh,0feh,0beh,07eh,0feh,0feh,0feh,07eh,07eh,0feh	; 7fec  ....~....~...~~.
	defb 0feh,0fch,0feh,07eh,0feh,0feh,0fbh,0feh,07eh,0feh,0feh,0e7h,0feh,07eh,0feh,0feh	; 7ffc  ...~....~....~..
	defb 0dfh,0feh,07eh,0feh,0feh,03fh,0fch,07eh,0feh,0feh,0ffh,0f8h,07eh,0feh,0f9h,0ffh	; 800c  ..~..?.~....~...
	defb 0e4h,07eh,0feh,0f7h,0ffh,0dch,07eh,0feh,0cfh,0ffh,03ch,07eh,0feh,0bfh,0feh,0fch	; 801c  .~....~...<~....
	defb 07eh,0feh,07fh,0f8h,0fch,07eh,0fdh,0ffh,0f6h,0fch,07eh,0f3h,0ffh,0ceh,0fch,07eh	; 802c  ~....~....~....~
	defb 0efh,0ffh,0beh,0fch,07eh,09fh,0feh,07eh,0fch,07eh,07fh,0fch,0feh,0fch,07ch,0ffh	; 803c  ....~..~.~....|.
	defb 0f2h,0feh,0fch,07bh,0ffh,0eeh,0feh,0fch,067h,0ffh,09eh,0feh,0fch,05fh,0ffh,07eh	; 804c  ...{....g...._.~
	defb 0feh,0fch,03fh,0fch,0feh,0feh,0fch,07fh,0fah,0feh,0feh,0fch,0ffh,0e6h,0feh,0feh	; 805c  ..?.............
	defb 0fch,0ffh,0deh,0feh,0feh,0fch,0ffh,03eh,0feh,0feh,0fch,0feh,0feh,0feh,0feh,0fch	; 806c  .......>........
	defb 0f8h,0feh,0feh,0feh,0fch,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0feh,0ddh	; 807c  ................
	defb 0beh,01ch,030h,0deh,0c9h,0beh,0fdh,0b7h,0deh,0d5h,0beh,0dch,036h,0deh,0ddh,086h	; 808c  ..0.........6...
	defb 01dh,0b0h,0c6h,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; 809c  ................
	defb 0ffh,0feh,046h,046h,046h,006h,006h,046h,046h,046h,006h,006h,046h,046h,046h,006h	; 80ac  ..FFF..FFF..FFF.
	defb 006h,046h,046h,046h,006h,006h,046h,046h,046h,006h,006h,046h,046h,046h,006h,006h	; 80bc  .FFF..FFF..FFF..

; ----------------------------------------------------------------------
; DATOS dibujo_41: El dibujo 41: 5 de ancho por 6 de alto en caracteres, 240
;   bytes de dibujo y un color para todo (bit 7)
;   0x80cc..0x81bf  (243 bytes)
DATA_dibujo_41:
	defb 006h,005h,000h,000h,000h,000h,000h,0cfh,0ffh,0fah,0aah,0aah,0cfh,0ffh,0ffh,055h	; 80cc  ...............U
	defb 054h,000h,000h,000h,000h,002h,0cfh,0ffh,0ffh,0eah,0a4h,0cfh,0ffh,0ffh,0d5h,052h	; 80dc  T..............R
	defb 0cfh,0ffh,0ffh,0eah,0a4h,0cfh,0ffh,0ffh,0d5h,052h,0cfh,0ffh,0ffh,0eah,0a4h,0cfh	; 80ec  .........R......
	defb 0ffh,0ffh,0d5h,052h,0cfh,0feh,001h,0eah,0a4h,0cfh,0feh,0b5h,0d5h,052h,0cch,07eh	; 80fc  ...R.........R.~
	defb 001h,0eah,0a4h,0cbh,03fh,0ffh,0d5h,052h,0c8h,03fh,0ffh,0eah,0a4h,0cdh,07fh,087h	; 810c  ....?..R.?......
	defb 0d5h,052h,0cdh,07fh,033h,0eah,0a4h,0cdh,07eh,049h,0d5h,052h,0cdh,07eh,085h,0eah	; 811c  .R..3...~I.R.~..
	defb 0a4h,0cdh,07eh,085h,0d5h,052h,0cdh,07eh,049h,0eah,0a4h,0cdh,07fh,033h,0d5h,052h	; 812c  ..~..R.~I....3.R
	defb 0cch,07fh,087h,0eah,0a4h,0c8h,03fh,0ffh,0d5h,052h,0cbh,03fh,003h,0eah,0a4h,0cch	; 813c  ......?..R.?....
	defb 07fh,07bh,0d5h,052h,0cfh,0ffh,04bh,0eah,0a4h,0cch,0ffh,003h,0d5h,052h,0c8h,07fh	; 814c  .{.R..K......R..
	defb 0cfh,0eah,0a4h,0c8h,07fh,0cfh,0d5h,052h,0cch,0ffh,0cfh,0eah,0a4h,0cch,0ffh,0cfh	; 815c  .......R........
	defb 0d5h,052h,0cch,0ffh,0ffh,0eah,0a4h,0cfh,0ffh,0ffh,0d5h,052h,000h,000h,000h,000h	; 816c  .R.........R....
	defb 000h,0cfh,0ffh,0ffh,0aah,0aah,0cfh,0ffh,0ffh,055h,054h,0cfh,0ffh,0feh,0aah,0aah	; 817c  .........UT.....
	defb 0cfh,0ffh,0f5h,055h,054h,0cfh,0feh,0aah,0aah,0aah,000h,000h,000h,000h,000h,027h	; 818c  ...UT..........'
	defb 080h,000h,002h,0a8h,067h,0c0h,000h,005h,054h,027h,080h,000h,002h,0a8h,0a7h,0a0h	; 819c  ....g...T'......
	defb 000h,009h,052h,080h,020h,000h,000h,000h,0cfh,0e0h,000h,00ah,0aah,04fh,0c0h,000h	; 81ac  ..R. ........O..
	defb 005h,054h,085h	; 81bc

; ----------------------------------------------------------------------
; DATOS dibujo_42: El dibujo 42: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x81bf..0x81e2  (35 bytes)
DATA_dibujo_42:
	defb 002h,002h,000h,000h,044h,044h,0eeh,0eeh,0eeh,0eeh,000h,000h,0fdh,0bfh,006h,060h	; 81bf  ....DD.........`
	defb 0f3h,0cfh,009h,090h,005h,0a0h,005h,0a0h,005h,0a0h,009h,090h,0f3h,0cfh,006h,060h	; 81cf  ...............`
	defb 0fdh,0bfh,0c4h	; 81df

; ----------------------------------------------------------------------
; DATOS dibujo_43: El dibujo 43: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y 9 de color
;   0x81e2..0x8235  (83 bytes)
DATA_dibujo_43:
	defb 003h,003h,0d5h,055h,055h,0aah,0aah,0aah,0c0h,000h,001h,0dfh,0ffh,0d2h,0dfh,0ffh	; 81e2  ...UU...........
	defb 0e9h,0dfh,0ffh,0f2h,0dfh,0feh,0f9h,0dfh,0feh,0f2h,0d8h,0fch,079h,0d7h,07ah,0b2h	; 81f2  ............y.z.
	defb 0d5h,060h,009h,0d7h,07ah,0b2h,0d8h,0fch,079h,0dfh,0feh,0f2h,0dfh,0feh,0f9h,0d5h	; 8202  .`..z...y.......
	defb 05fh,0f2h,0d5h,05fh,0f9h,0dfh,0ffh,0f2h,0c0h,000h,001h,0ffh,0ffh,0fah,08fh,0ffh	; 8212  _.._............
	defb 0f1h,050h,000h,00ah,0b8h,000h,01dh,0b8h,000h,01dh,045h,045h,005h,045h,045h,005h	; 8222  .P........EE.EE.
	defb 045h,045h,005h	; 8232

; ----------------------------------------------------------------------
; DATOS dibujo_44: El dibujo 44: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y 9 de color
;   0x8235..0x8288  (83 bytes)
DATA_dibujo_44:
	defb 003h,003h,000h,034h,000h,000h,034h,000h,000h,034h,000h,000h,034h,000h,000h,000h	; 8235  ...4..4..4..4...
	defb 000h,003h,0f1h,0c0h,00bh,0f8h,070h,015h,0fch,038h,02ah,0feh,01ch,000h,000h,000h	; 8245  ......p..8*.....
	defb 055h,0ffh,0c6h,02ah,0ffh,0c6h,055h,0ffh,0c6h,000h,000h,000h,00ah,0ffh,088h,015h	; 8255  U..*..U.........
	defb 07fh,088h,00ah,0ffh,088h,015h,07fh,088h,00ah,0ffh,088h,015h,07fh,088h,00ah,0ffh	; 8265  ................
	defb 088h,015h,07fh,088h,00ah,0ffh,088h,015h,07fh,088h,043h,003h,003h,043h,003h,003h	; 8275  ..........C..C..
	defb 043h,003h,003h	; 8285

; ----------------------------------------------------------------------
; DATOS dibujo_45: El dibujo 45: 3 de ancho por 2 de alto en caracteres, 48
;   bytes de dibujo y un color para todo (bit 7)
;   0x8288..0x82bb  (51 bytes)
DATA_dibujo_45:
	defb 002h,003h,03ah,0aah,0b8h,07ah,0aah,0bch,0f0h,000h,01eh,0e5h,055h,04eh,0cah,0aah	; 8288  ..:..z......UN..
	defb 0a6h,015h,055h,050h,0cah,0aah,0a6h,015h,055h,050h,0cah,0aah,0a6h,015h,055h,050h	; 8298  ..UP....UP....UP
	defb 0cah,0aah,0a6h,015h,055h,050h,0cah,0aah,0a6h,015h,055h,050h,0cah,0aah,0a6h,0d5h	; 82a8  ....UP....UP....
	defb 055h,056h,086h	; 82b8

; ----------------------------------------------------------------------
; DATOS dibujo_46: El dibujo 46: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x82bb..0x82de  (35 bytes)
DATA_dibujo_46:
	defb 002h,002h,03bh,0b8h,07bh,0bch,0f0h,01eh,0e5h,04eh,0cah,0a6h,015h,050h,0cah,0a6h	; 82bb  ..;.{....N...P..
	defb 0d5h,056h,0cah,0a6h,0d5h,056h,0cah,0a6h,0d5h,056h,0cah,0a6h,0d5h,056h,0cah,0a6h	; 82cb  .V...V...V...V..
	defb 0d5h,056h,085h	; 82db

; ----------------------------------------------------------------------
; DATOS dibujo_47: El dibujo 47: 3 de ancho por 2 de alto en caracteres, 48
;   bytes de dibujo y 6 de color
;   0x82de..0x8316  (56 bytes)
DATA_dibujo_47:
	defb 002h,003h,0f3h,0c0h,078h,0f3h,0c0h,078h,000h,000h,000h,0f0h,0f0h,03ch,0f0h,0f1h	; 82de  ....x..x.....<..
	defb 0bch,000h,003h,080h,0f1h,0e7h,078h,0f1h,0e6h,078h,000h,000h,000h,0feh,0dbh,07fh	; 82ee  ......x..x......
	defb 000h,081h,000h,0feh,09bh,07fh,000h,081h,000h,0feh,0d9h,07fh,000h,081h,000h,0feh	; 82fe  ................
	defb 0dbh,07fh,046h,046h,046h,044h,007h,044h	; 830e  ..FFFD.D

; ----------------------------------------------------------------------
; DATOS dibujo_48: El dibujo 48: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y un color para todo (bit 7)
;   0x8316..0x8361  (75 bytes)
DATA_dibujo_48:
	defb 003h,003h,007h,0ffh,0c0h,008h,000h,020h,013h,0ffh,090h,026h,000h,0c8h,02ch,000h	; 8316  ....... ...&..,.
	defb 068h,027h,0ffh,0c8h,034h,045h,0d0h,055h,05dh,0d4h,0d4h,05dh,0d6h,0d5h,055h,0d6h	; 8326  h'..4E.U]..]..U.
	defb 055h,044h,054h,097h,0ffh,0d2h,0d6h,000h,0d6h,013h,001h,090h,0c9h,0ffh,026h,004h	; 8336  UDT...........&.
	defb 000h,040h,0c3h,0ffh,086h,000h,000h,000h,0c0h,000h,006h,000h,000h,000h,0c4h,044h	; 8346  .@.............D
	defb 046h,0d5h,055h,056h,0d1h,011h,016h,0c0h,000h,006h,086h	; 8356  F.UV.......

; ----------------------------------------------------------------------
; DATOS dibujo_49: El dibujo 49: 2 de ancho por 4 de alto en caracteres, 64
;   bytes de dibujo y un color para todo (bit 7)
;   0x8361..0x83a4  (67 bytes)
DATA_dibujo_49:
	defb 004h,002h,05fh,0fah,0dfh,0fbh,0dfh,0fbh,000h,000h,0dfh,0fbh,0dfh,0fbh,0d0h,00bh	; 8361  .._.............
	defb 0d5h,0abh,0d0h,00bh,0d5h,0abh,0d0h,00bh,0d7h,0ebh,0d0h,00bh,0dfh,0fbh,0dfh,0fbh	; 8371  ................
	defb 0dfh,0fbh,0d0h,08bh,0d6h,0abh,0d6h,0abh,0d6h,0abh,0d6h,0abh,0d6h,0abh,0d0h,0abh	; 8381  ................
	defb 0dfh,0abh,0d0h,0abh,0d6h,0abh,0d0h,0abh,0d0h,0abh,0d6h,0abh,0d0h,08bh,0dfh,0fbh	; 8391  ................
	defb 000h,000h,0c5h	; 83a1

; ----------------------------------------------------------------------
; DATOS dibujo_50: El dibujo 50: 4 de ancho por 5 de alto en caracteres, 160
;   bytes de dibujo y un color para todo (bit 7)
;   0x83a4..0x8447  (163 bytes)
DATA_dibujo_50:
	defb 005h,004h,000h,000h,000h,000h,017h,080h,000h,07ah,037h,0bfh,0ffh,07bh,037h,0bfh	; 83a4  .........z7..{7.
	defb 0ffh,07bh,000h,000h,000h,000h,037h,0ffh,0ffh,0fbh,037h,0ffh,0ffh,0fbh,036h,000h	; 83b4  .{....7...7...6.
	defb 000h,01bh,036h,0ffh,0ffh,0dbh,036h,080h,000h,05bh,036h,07fh,0ffh,09bh,037h,000h	; 83c4  ..6...6..[6...7.
	defb 000h,03bh,037h,0ffh,0ffh,0fbh,037h,0ffh,0ffh,0fbh,037h,0ffh,0ffh,0fbh,036h,003h	; 83d4  .;7...7...7...6.
	defb 0e0h,01bh,036h,0dbh,0ebh,0dbh,036h,053h,0e0h,01bh,036h,0dbh,0ffh,0fbh,036h,003h	; 83e4  ..6...6S..6...6.
	defb 0ffh,0fbh,036h,0fbh,0e0h,01bh,036h,0abh,0efh,05bh,036h,0ebh,0e0h,01bh,036h,0abh	; 83f4  ..6...6..[6...6.
	defb 0ffh,0fbh,036h,0ebh,0ffh,0fbh,036h,0abh,0e0h,01bh,036h,0fbh,0edh,0dbh,036h,003h	; 8404  ..6...6...6...6.
	defb 0e0h,01bh,037h,0ffh,0ffh,0fbh,037h,0ffh,0ffh,0fbh,030h,01fh,0feh,003h,037h,0cfh	; 8414  ..7...7...0...7.
	defb 0fch,0fbh,037h,0e7h,0f9h,0fbh,037h,0f0h,003h,0fbh,037h,0ffh,0ffh,0fbh,037h,0ffh	; 8424  ..7...7...7...7.
	defb 0ffh,0fbh,037h,0ffh,0ffh,0fbh,037h,0ffh,0ffh,0fbh,037h,0ffh,0ffh,0fbh,000h,000h	; 8434  ..7...7...7.....
	defb 000h,000h,0c4h	; 8444

; ----------------------------------------------------------------------
; DATOS dibujo_51: El dibujo 51: 2 de ancho por 4 de alto en caracteres, 64
;   bytes de dibujo y 8 de color
;   0x8447..0x8491  (74 bytes)
DATA_dibujo_51:
	defb 004h,002h,000h,000h,000h,000h,00fh,048h,009h,068h,009h,058h,00fh,048h,000h,000h	; 8447  .......H.h.X.H..
	defb 000h,000h,00fh,0fch,018h,006h,01bh,0f6h,01bh,0f6h,01bh,0f6h,018h,006h,00fh,0fch	; 8457  ................
	defb 000h,000h,000h,000h,00fh,0fch,018h,006h,01bh,0f6h,01bh,0f6h,01bh,0f6h,018h,006h	; 8467  ................
	defb 00fh,0fch,000h,000h,000h,000h,01eh,0eeh,012h,088h,012h,0cch,01eh,088h,000h,000h	; 8477  ................
	defb 000h,000h,042h,042h,042h,042h,044h,044h,044h,044h	; 8487  ..BBBBDDDD

; ----------------------------------------------------------------------
; DATOS dibujo_52: El dibujo 52: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y un color para todo (bit 7)
;   0x8491..0x84dc  (75 bytes)
DATA_dibujo_52:
	defb 003h,003h,0dfh,0ffh,0fbh,0d1h,085h,0bbh,0d4h,084h,0bbh,0d6h,0b4h,03bh,0d4h,085h	; 8491  .............;..
	defb 03bh,0d1h,0b5h,0bbh,0dfh,0ffh,0fbh,0dfh,0ffh,01bh,01fh,0ffh,058h,0dfh,0ffh,01bh	; 84a1  ;...........X...
	defb 0dfh,0ffh,05bh,0dfh,0ffh,05bh,0dfh,0e3h,05bh,0dfh,0e3h,01bh,0dfh,0f7h,05bh,0dfh	; 84b1  ..[..[..[.....[.
	defb 0f7h,01bh,01fh,0ffh,0f8h,0dfh,0ffh,0fbh,0d0h,084h,03bh,0d7h,0bdh,0bbh,0d4h,08dh	; 84c1  ..........;.....
	defb 03bh,0d6h,0bch,07bh,0d0h,085h,03bh,0dfh,0ffh,0fbh,0c2h	; 84d1  ;..{..;....

; ----------------------------------------------------------------------
; DATOS dibujo_53: El dibujo 53: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x84dc..0x84ff  (35 bytes)
DATA_dibujo_53:
	defb 002h,002h,0cch,0cch,000h,000h,037h,0ech,077h,0eeh,077h,0eeh,077h,0eeh,037h,0ech	; 84dc  ......7.w.w.w.7.
	defb 037h,0ech,017h,0e8h,017h,0e8h,000h,000h,01fh,0f8h,01fh,0f8h,000h,000h,01fh,0f8h	; 84ec  7...............
	defb 03fh,0fch,0c5h	; 84fc

; ----------------------------------------------------------------------
; DATOS dibujo_54: El dibujo 54: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x84ff..0x8522  (35 bytes)
DATA_dibujo_54:
	defb 002h,002h,007h,0c0h,000h,000h,07fh,0fch,060h,00ch,06dh,08ch,066h,0cch,063h,06ch	; 84ff  ........`.m.f.cl
	defb 061h,0ach,060h,00ch,07fh,0fch,000h,000h,003h,080h,003h,080h,000h,000h,06ah,0ach	; 850f  a.`...........j.
	defb 07fh,0fch,0c4h	; 851f

; ----------------------------------------------------------------------
; DATOS dibujo_55: El dibujo 55: 4 de ancho por 2 de alto en caracteres, 64
;   bytes de dibujo y un color para todo (bit 7)
;   0x8522..0x8565  (67 bytes)
DATA_dibujo_55:
	defb 002h,004h,000h,000h,000h,000h,07fh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h	; 8522  ................
	defb 000h,000h,01dh,09fh,0f3h,070h,01dh,098h,033h,070h,01dh,098h,033h,070h,01dh,09fh	; 8532  .....p..3p..3p..
	defb 0f3h,070h,01dh,080h,003h,070h,01dh,0c0h,00fh,070h,01dh,0ffh,0ffh,070h,01dh,0ffh	; 8542  .p...p...p...p..
	defb 0ffh,070h,01dh,0ffh,0ffh,070h,01dh,0ffh,0ffh,070h,01dh,0ffh,0ffh,070h,000h,000h	; 8552  .p...p...p...p..
	defb 000h,000h,087h	; 8562

; ----------------------------------------------------------------------
; DATOS dibujo_56: El dibujo 56: compuesto: el dibujo 55 y una lista de
;   (desplazamiento, dibujo)
;   0x8565..0x8568  (3 bytes)
DATA_dibujo_56:
	defb 037h,0f1h,036h	; 8565

; ----------------------------------------------------------------------
; DATOS dibujo_57: El dibujo 57: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x8568..0x858b  (35 bytes)
DATA_dibujo_57:
	defb 002h,002h,000h,000h,0aah,0aah,050h,015h,003h,080h,001h,000h,0f4h,05eh,0f6h,0deh	; 8568  ......P......^..
	defb 0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,006h,0c0h,0feh,0feh,07eh,0fch,000h,000h,0aah,0aah	; 8578  ..........~.....
	defb 055h,055h,0c4h	; 8588

; ----------------------------------------------------------------------
; DATOS dibujo_58: El dibujo 58: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x858b..0x85b1  (38 bytes)
DATA_dibujo_58:
	defb 002h,002h,000h,000h,0bbh,0bbh,0bbh,0bbh,000h,000h,0eeh,0eeh,0e0h,0e0h,00eh,00eh	; 858b  ................
	defb 0eeh,0eeh,000h,000h,0eeh,0eeh,00eh,00eh,0e0h,0e0h,0eeh,0eeh,000h,000h,0bbh,0bbh	; 859b  ................
	defb 0bbh,0bbh,002h,002h,043h,043h	; 85ab

; ----------------------------------------------------------------------
; DATOS dibujo_59: El dibujo 59: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x85b1..0x85d4  (35 bytes)
DATA_dibujo_59:
	defb 002h,002h,000h,000h,0aah,0aah,055h,055h,000h,000h,0eah,0eah,002h,002h,0bah,0bah	; 85b1  ......UU........
	defb 080h,080h,0aeh,0aeh,020h,020h,0abh,0abh,008h,008h,0eah,0eah,000h,000h,0aah,0aah	; 85c1  ....  ..........
	defb 055h,055h,086h	; 85d1

; ----------------------------------------------------------------------
; DATOS dibujo_60: El dibujo 60: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x85d4..0x85f7  (35 bytes)
DATA_dibujo_60:
	defb 002h,002h,000h,000h,0aah,0aah,0aah,0aah,000h,000h,0b7h,0b7h,030h,030h,003h,003h	; 85d4  ............00..
	defb 07bh,07bh,07bh,07bh,003h,003h,030h,030h,0b7h,0b7h,0b7h,0b7h,000h,000h,0aah,0aah	; 85e4  {{{{..00........
	defb 0aah,0aah,0c4h	; 85f4

; ----------------------------------------------------------------------
; DATOS dibujo_61: El dibujo 61: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x85f7..0x861a  (35 bytes)
DATA_dibujo_61:
	defb 002h,002h,000h,000h,0ffh,0ffh,000h,000h,0bfh,0fdh,031h,08ch,0ceh,077h,0deh,07bh	; 85f7  ..........1..w.{
	defb 0b5h,0adh,0b5h,0adh,0b5h,0adh,0deh,07bh,0eeh,077h,031h,08ch,0bfh,0fdh,000h,000h	; 8607  .......{.w1.....
	defb 0ffh,0ffh,085h	; 8617

; ----------------------------------------------------------------------
; DATOS dibujo_62: El dibujo 62: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x861a..0x863d  (35 bytes)
DATA_dibujo_62:
	defb 002h,002h,0b2h,04dh,0b2h,04dh,000h,000h,0b2h,04dh,0b2h,04dh,0b2h,04dh,0b2h,04dh	; 861a  ...M.M...M.M.M.M
	defb 0b2h,04dh,0b2h,04dh,0b2h,04dh,0b2h,04dh,0b2h,04dh,0b2h,04dh,000h,000h,0b2h,04dh	; 862a  .M.M.M.M.M.M...M
	defb 0b2h,04dh,0c6h	; 863a

; ----------------------------------------------------------------------
; DATOS dibujo_63: El dibujo 63: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x863d..0x8660  (35 bytes)
DATA_dibujo_63:
	defb 002h,002h,080h,001h,0b2h,04dh,0a7h,0e5h,08bh,0d1h,09ch,039h,0a9h,095h,0b3h,0cdh	; 863d  .....M.....9....
	defb 0b7h,0edh,080h,001h,0b2h,04dh,0a7h,0e5h,08bh,0d1h,09ch,039h,0a9h,095h,0b3h,0cdh	; 864d  .....M.....9....
	defb 0b7h,0edh,085h	; 865d

; ----------------------------------------------------------------------
; DATOS dibujo_64: El dibujo 64: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x8660..0x8683  (35 bytes)
DATA_dibujo_64:
	defb 002h,002h,000h,000h,0feh,0feh,0feh,0feh,0feh,0feh,000h,000h,0efh,0eeh,0efh,0eeh	; 8660  ................
	defb 0efh,0eeh,000h,000h,0feh,0feh,0feh,0feh,0feh,0feh,000h,000h,0efh,0eeh,0efh,0eeh	; 8670  ................
	defb 0efh,0eeh,0c2h	; 8680

; ----------------------------------------------------------------------
; DATOS dibujo_65: El dibujo 65: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x8683..0x86a6  (35 bytes)
DATA_dibujo_65:
	defb 002h,002h,000h,000h,0dbh,0dbh,018h,018h,0bdh,0bdh,081h,081h,0dbh,0dbh,018h,018h	; 8683  ................
	defb 0bdh,0bdh,081h,081h,0dbh,0dbh,018h,018h,0bdh,0bdh,081h,081h,0dbh,0dbh,018h,018h	; 8693  ................
	defb 0bdh,0bdh,0c6h	; 86a3

; ----------------------------------------------------------------------
; DATOS dibujo_66: El dibujo 66: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x86a6..0x86c9  (35 bytes)
DATA_dibujo_66:
	defb 002h,002h,000h,000h,07eh,07eh,0ffh,0ffh,000h,000h,0d6h,076h,033h,066h,0fbh,02ch	; 86a6  ....~~.....v3f.,
	defb 0e1h,088h,08ch,022h,03dh,076h,0f9h,037h,013h,0b3h,0d7h,0bah,000h,000h,0aah,0aah	; 86b6  ..."=v.7........
	defb 055h,055h,0c3h	; 86c6

; ----------------------------------------------------------------------
; DATOS dibujo_67: El dibujo 67: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x86c9..0x86ec  (35 bytes)
DATA_dibujo_67:
	defb 002h,002h,000h,000h,0eeh,0eeh,0ceh,0eeh,000h,000h,0ffh,0ffh,080h,080h,0bch,0beh	; 86c9  ................
	defb 0a2h,0a2h,0aah,0aah,08ah,08ah,0fah,0fah,002h,002h,0ffh,0ffh,000h,000h,0aah,0aah	; 86d9  ................
	defb 0aah,0aah,086h	; 86e9

; ----------------------------------------------------------------------
; DATOS dibujo_68: El dibujo 68: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x86ec..0x870f  (35 bytes)
DATA_dibujo_68:
	defb 002h,002h,000h,000h,0feh,0ffh,0feh,0ffh,0feh,0ffh,000h,000h,0fbh,0bfh,003h,080h	; 86ec  ................
	defb 0fdh,07fh,006h,0c0h,006h,0c0h,0fdh,07fh,003h,080h,0feh,0ffh,000h,000h,0f3h,09fh	; 86fc  ................
	defb 0f7h,0dfh,084h	; 870c

; ----------------------------------------------------------------------
; DATOS dibujo_69: El dibujo 69: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x870f..0x8732  (35 bytes)
DATA_dibujo_69:
	defb 002h,002h,000h,000h,055h,055h,0aah,0aah,000h,000h,0ffh,0ffh,080h,001h,0bfh,0fdh	; 870f  ....UU..........
	defb 0bch,00dh,0bdh,0edh,0bdh,0edh,081h,0edh,0ffh,0edh,000h,00ch,0ffh,0ffh,000h,000h	; 871f  ................
	defb 0eeh,0eeh,083h	; 872f

; ----------------------------------------------------------------------
; DATOS dibujo_70: El dibujo 70: 4 de ancho por 2 de alto en caracteres, 64
;   bytes de dibujo y un color para todo (bit 7)
;   0x8732..0x8775  (67 bytes)
DATA_dibujo_70:
	defb 002h,004h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,000h,000h,000h,000h,07fh,0feh	; 8732  ................
	defb 07fh,0feh,040h,002h,040h,002h,040h,002h,040h,002h,04fh,0fah,05fh,0f2h,048h,00ah	; 8742  ..@.@.@.@.O._.H.
	defb 050h,012h,049h,0fah,05fh,092h,048h,00ah,050h,012h,04fh,0fah,05fh,0f2h,040h,002h	; 8752  P.I._.H.P.O._.@.
	defb 040h,002h,07fh,0feh,07fh,0feh,000h,000h,000h,000h,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh	; 8762  @...............
	defb 0dfh,0fbh,0c7h	; 8772

; ----------------------------------------------------------------------
; DATOS dibujo_71: El dibujo 71: 4 de ancho por 2 de alto en caracteres, 64
;   bytes de dibujo y un color para todo (bit 7)
;   0x8775..0x87b8  (67 bytes)
DATA_dibujo_71:
	defb 002h,004h,000h,000h,000h,000h,06fh,0fdh,0efh,0fdh,06fh,0fdh,0efh,0fdh,000h,000h	; 8775  ......o...o.....
	defb 000h,000h,03fh,0ffh,03fh,0ffh,020h,001h,020h,001h,027h,0fdh,02fh,0f9h,024h,005h	; 8785  ..?.?. . .'./.$.
	defb 028h,009h,024h,0fdh,02fh,0c9h,024h,005h,028h,009h,027h,0fdh,02fh,0f9h,020h,001h	; 8795  (.$./.$.(.'./. .
	defb 020h,001h,020h,001h,020h,001h,03fh,0ffh,03fh,0ffh,000h,000h,000h,000h,02ah,0aah	; 87a5   . . .?.?.....*.
	defb 0aah,0aah,0c7h	; 87b5

; ----------------------------------------------------------------------
; DATOS suelto_87B8: Bytes entre dos dibujos que ninguno usa
;   0x87b8..0x87bf  (7 bytes)
DATA_suelto_87B8:
	defb 000h,000h,000h,000h,000h,000h,000h	; 87b8

; ----------------------------------------------------------------------
; DATOS dibujo_72: El dibujo 72: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x87bf..0x87e2  (35 bytes)
DATA_dibujo_72:
	defb 002h,002h,000h,000h,0feh,0ffh,0feh,0ffh,002h,080h,0fah,0bfh,000h,000h,0aah,0aah	; 87bf  ................
	defb 0aah,0aah,000h,000h,0aah,0aah,0aah,0aah,000h,000h,0fah,0bfh,002h,080h,0feh,0ffh	; 87cf  ................
	defb 0feh,0ffh,085h	; 87df

; ----------------------------------------------------------------------
; DATOS dibujo_73: El dibujo 73: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x87e2..0x8805  (35 bytes)
DATA_dibujo_73:
	defb 002h,002h,000h,000h,0ffh,0ffh,018h,018h,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,000h,000h	; 87e2  ................
	defb 000h,000h,099h,099h,000h,000h,099h,099h,099h,099h,000h,000h,000h,000h,055h,055h	; 87f2  ..............UU
	defb 0aah,0aah,0c3h	; 8802

; ----------------------------------------------------------------------
; DATOS dibujo_74: El dibujo 74: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x8805..0x8828  (35 bytes)
DATA_dibujo_74:
	defb 002h,002h,000h,000h,0ffh,0ffh,080h,001h,080h,001h,000h,000h,07fh,0feh,070h,00eh	; 8805  ..............p.
	defb 070h,00eh,030h,00ch,09fh,0f9h,0c0h,003h,06fh,0f6h,02fh,0f4h,080h,001h,02bh,0d4h	; 8815  p.0.....o./...+.
	defb 000h,000h,084h	; 8825

; ----------------------------------------------------------------------
; DATOS dibujo_75: El dibujo 75: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x8828..0x884b  (35 bytes)
DATA_dibujo_75:
	defb 002h,002h,000h,000h,0eeh,0eeh,000h,000h,010h,010h,054h,054h,0d6h,0d6h,054h,054h	; 8828  ..........TT..TT
	defb 011h,011h,083h,083h,011h,011h,054h,054h,0d6h,0d6h,054h,054h,010h,010h,000h,000h	; 8838  ......TT..TT....
	defb 0eeh,0eeh,086h	; 8848

; ----------------------------------------------------------------------
; DATOS dibujo_76: El dibujo 76: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x884b..0x886e  (35 bytes)
DATA_dibujo_76:
	defb 002h,002h,000h,000h,0efh,0f7h,0c8h,013h,093h,049h,027h,0a4h,0cfh,053h,09fh,0a9h	; 884b  .........I'..S..
	defb 0bfh,055h,0bfh,0a9h,0bfh,055h,09fh,0a9h,0cfh,053h,027h,0a4h,093h,049h,0c8h,013h	; 885b  .U...U...S'..I..
	defb 0efh,0f7h,0c5h	; 886b

; ----------------------------------------------------------------------
; DATOS dibujo_77: El dibujo 77: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x886e..0x8894  (38 bytes)
DATA_dibujo_77:
	defb 002h,002h,000h,000h,0d5h,053h,0cah,0abh,0d5h,053h,0cah,0abh,0d5h,053h,0cah,0abh	; 886e  .....S...S...S..
	defb 0d5h,053h,00ah,0a8h,0d5h,053h,0cah,0abh,0d5h,053h,0cah,0abh,0d5h,053h,0cah,0abh	; 887e  .S...S...S...S..
	defb 0d5h,053h,006h,046h,006h,046h	; 888e

; ----------------------------------------------------------------------
; DATOS dibujo_78: El dibujo 78: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x8894..0x88ba  (38 bytes)
DATA_dibujo_78:
	defb 002h,002h,000h,000h,06bh,0c6h,057h,0c6h,06bh,0c6h,057h,0c6h,06bh,0c6h,000h,000h	; 8894  ....k.W.k.W.k...
	defb 057h,0c6h,000h,000h,0afh,0e3h,0d7h,0e3h,0afh,0e3h,0d7h,0e3h,0afh,0e3h,0d7h,0e3h	; 88a4  W...............
	defb 0afh,0e3h,007h,047h,007h,047h	; 88b4

; ----------------------------------------------------------------------
; DATOS dibujo_79: El dibujo 79: 2 de ancho por 4 de alto en caracteres, 64
;   bytes de dibujo y 8 de color
;   0x88ba..0x8904  (74 bytes)
DATA_dibujo_79:
	defb 004h,002h,000h,000h,0cfh,0f3h,0c8h,013h,0cbh,0d3h,0cbh,0d3h,0cbh,0d3h,0cbh,0d3h	; 88ba  ................
	defb 0c8h,013h,0cfh,0f3h,000h,000h,065h,0a6h,065h,0a6h,025h,0a4h,025h,0a4h,000h,000h	; 88ca  ......e.e.%.%...
	defb 013h,0c8h,013h,0c8h,013h,0c8h,000h,000h,025h,0a4h,025h,0a4h,065h,0a6h,065h,0a6h	; 88da  ........%.%.e.e.
	defb 000h,000h,0cfh,0f3h,0c8h,013h,0cbh,0d3h,0cbh,0d3h,0cbh,0d3h,0cbh,0d3h,0c8h,013h	; 88ea  ................
	defb 0cfh,0f3h,005h,045h,005h,045h,005h,045h,005h,045h	; 88fa  ...E.E.E.E

; ----------------------------------------------------------------------
; DATOS dibujo_80: El dibujo 80: 2 de ancho por 4 de alto en caracteres, 64
;   bytes de dibujo y 8 de color
;   0x8904..0x894e  (74 bytes)
DATA_dibujo_80:
	defb 004h,002h,000h,000h,07ch,03eh,0feh,07fh,000h,000h,0feh,07fh,0feh,07fh,000h,000h	; 8904  ....|>..........
	defb 0feh,07fh,07ch,03eh,000h,000h,000h,000h,06fh,0f6h,0e8h,017h,02bh,0d4h,0abh,0d5h	; 8914  ..|>....o...+...
	defb 0abh,0d5h,0abh,0d5h,0abh,0d5h,02bh,0d4h,0e8h,017h,06fh,0f6h,000h,000h,000h,000h	; 8924  ......+...o.....
	defb 07ch,03eh,0feh,07fh,000h,000h,0feh,07fh,0feh,07fh,000h,000h,0feh,07fh,07ch,03eh	; 8934  |>............|>
	defb 000h,000h,002h,042h,002h,042h,002h,042h,002h,042h	; 8944  ...B.B.B.B

; ----------------------------------------------------------------------
; DATOS dibujo_81: El dibujo 81: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x894e..0x8974  (38 bytes)
DATA_dibujo_81:
	defb 002h,002h,000h,000h,07ch,03eh,0feh,07fh,000h,000h,0feh,07fh,0feh,07fh,000h,000h	; 894e  ....|>..........
	defb 0feh,07fh,07ch,03eh,000h,000h,000h,000h,06fh,0f6h,0e8h,017h,02bh,0d4h,0abh,0d5h	; 895e  ..|>....o...+...
	defb 0abh,0d5h,002h,042h,002h,042h	; 896e

; ----------------------------------------------------------------------
; DATOS dibujo_82: El dibujo 82: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x8974..0x899a  (38 bytes)
DATA_dibujo_82:
	defb 002h,002h,000h,000h,0bfh,0cdh,0bfh,0cdh,0bfh,0cdh,0bfh,0cdh,0bfh,0cdh,0bfh,0cdh	; 8974  ................
	defb 0bfh,0cdh,000h,000h,017h,098h,017h,098h,017h,098h,02fh,08ch,02fh,0cch,05fh,0c6h	; 8984  .........././._.
	defb 05fh,0e6h,004h,004h,003h,003h	; 8994

; ----------------------------------------------------------------------
; DATOS dibujo_83: El dibujo 83: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x899a..0x89c0  (38 bytes)
DATA_dibujo_83:
	defb 002h,002h,0f7h,0efh,080h,001h,09fh,0f9h,0a0h,005h,0a7h,0e5h,0a8h,015h,0a9h,095h	; 899a  ................
	defb 0aah,055h,0aah,055h,0a9h,095h,0a8h,015h,0a7h,0e5h,0a0h,005h,09fh,0f9h,080h,001h	; 89aa  .U.U............
	defb 0f7h,0efh,004h,044h,004h,044h	; 89ba

; ----------------------------------------------------------------------
; DATOS dibujo_84: El dibujo 84: 3 de ancho por 3 de alto en caracteres, 72
;   bytes de dibujo y 9 de color
;   0x89c0..0x8a13  (83 bytes)
DATA_dibujo_84:
	defb 003h,003h,000h,000h,000h,0bfh,0ffh,0fdh,0a0h,000h,005h,0afh,0bdh,0f5h,028h,0a5h	; 89c0  ..............(.
	defb 014h,0afh,0bdh,0f5h,0a4h,0a5h,025h,0b3h,0bdh,0cdh,0b8h,000h,01dh,01ch,07eh,038h	; 89d0  ......%.......~8
	defb 0dfh,07eh,0fbh,0d5h,000h,0abh,0c0h,07eh,003h,0dfh,07eh,0fbh,009h,000h,090h,0efh	; 89e0  .~.....~..~.....
	defb 07eh,0f7h,0e9h,07eh,097h,0efh,000h,0f7h,0efh,07eh,0f7h,003h,07eh,0c0h,0e9h,000h	; 89f0  ~..~.....~..~...
	defb 097h,0ech,07eh,037h,0eeh,07eh,077h,0e0h,000h,007h,044h,044h,044h,044h,045h,044h	; 8a00  ..~7.~w...DDDDED
	defb 044h,045h,044h	; 8a10

; ----------------------------------------------------------------------
; DATOS dibujo_85: El dibujo 85: 7 de ancho por 6 de alto en caracteres, 336
;   bytes de dibujo y 42 de color
;   0x8a13..0x8b8f  (380 bytes)
DATA_dibujo_85:
	defb 006h,007h,0c0h,000h,000h,000h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h,000h	; 8a13  ................
	defb 0f0h,000h,000h,000h,000h,000h,000h,078h,000h,000h,000h,000h,000h,000h,0bch,000h	; 8a23  .......x........
	defb 000h,000h,000h,000h,000h,0bch,000h,000h,000h,000h,000h,000h,05ah,000h,000h,000h	; 8a33  ............Z...
	defb 000h,000h,000h,085h,080h,000h,000h,000h,000h,000h,0cbh,0c0h,000h,000h,07fh,0f0h	; 8a43  ................
	defb 000h,046h,020h,000h,000h,040h,010h,000h,062h,090h,000h,000h,05fh,0d0h,000h,022h	; 8a53  .F ..@..b..._.."
	defb 048h,000h,000h,05fh,0d8h,000h,031h,024h,000h,000h,0c0h,008h,008h,010h,0b2h,000h	; 8a63  H.._..1$........
	defb 000h,09fh,0e8h,00ch,018h,099h,000h,000h,0b9h,0a8h,006h,008h,04ch,080h,000h,0b3h	; 8a73  ............L...
	defb 02ch,00ah,00ch,02eh,040h,000h,0a6h,064h,00ch,004h,027h,020h,000h,0ach,0f4h,00eh	; 8a83  ,...@..d..' ....
	defb 006h,013h,090h,000h,0b9h,094h,00eh,002h,00bh,0c8h,000h,0b3h,036h,00eh,003h,009h	; 8a93  ............6...
	defb 0e4h,00eh,0a6h,072h,00eh,001h,004h,0f2h,000h,0ach,0fah,00eh,001h,082h,0f9h,00eh	; 8aa3  ...r............
	defb 0bfh,0fah,00eh,000h,002h,07ch,080h,080h,003h,00eh,001h,0e1h,000h,04eh,09fh,0f9h	; 8ab3  .....|.......N..
	defb 00eh,003h,030h,0ffh,0c0h,0bfh,0fdh,00eh,007h,098h,000h,00eh,0bfh,0fdh,000h,007h	; 8ac3  ..0.............
	defb 0dbh,0ffh,0e0h,0bfh,0fdh,01fh,007h,0dah,0aah,0aeh,0bfh,0fdh,000h,007h,09ah,0aah	; 8ad3  ................
	defb 0a0h,080h,001h,01fh,003h,0b3h,0ffh,0eeh,0ffh,0ffh,01fh,001h,0e0h,000h,000h,000h	; 8ae3  ................
	defb 000h,00fh,000h,00fh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,038h,000h,000h,000h,000h,01dh	; 8af3  ..........8.....
	defb 000h,063h,0ffh,0ffh,0ffh,0ffh,0c6h,000h,04ch,038h,092h,049h,01ch,032h,000h,0d1h	; 8b03  .c......L8.I.2..
	defb 088h,092h,049h,011h,08bh,000h,097h,0ech,092h,049h,037h,0e9h,000h,0a6h,067h,0ffh	; 8b13  ..I......I7...g.
	defb 0ffh,0e6h,065h,000h,0ach,036h,01ch,038h,06ch,035h,000h,0ach,034h,0c9h,093h,02ch	; 8b23  ..e..6.8l5..4..,
	defb 035h,000h,0a6h,065h,0ebh,0d7h,0a6h,065h,000h,097h,0edh,0ebh,0d7h,0b7h,0e9h,000h	; 8b33  5..e...e........
	defb 0d1h,08ch,0c9h,093h,031h,08bh,000h,04ch,03eh,01ch,038h,07ch,032h,000h,063h,0ffh	; 8b43  ....1..L>.8|2.c.
	defb 0ffh,0ffh,0ffh,0c6h,000h,038h,000h,000h,000h,000h,01ch,000h,00fh,0ffh,0ffh,0ffh	; 8b53  .....8..........
	defb 0ffh,0f0h,006h,006h,006h,006h,045h,045h,046h,006h,006h,006h,006h,045h,045h,006h	; 8b63  ......EEF....EE.
	defb 006h,006h,006h,006h,045h,045h,006h,006h,006h,006h,006h,045h,045h,006h,042h,042h	; 8b73  ....EE.....EE.BB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 8b83  BBBBBBBBBBBB

; ----------------------------------------------------------------------
; DATOS dibujo_86: El dibujo 86: 2 de ancho por 1 de alto en caracteres, 16
;   bytes de dibujo y un color para todo (bit 7)
;   0x8b8f..0x8ba2  (19 bytes)
DATA_dibujo_86:
	defb 001h,002h,000h,000h,0afh,0cch,0dfh,0cch,0afh,0cch,000h,000h,057h,098h,06fh,098h	; 8b8f  ............W.o.
	defb 057h,098h,0c4h	; 8b9f

; ----------------------------------------------------------------------
; DATOS dibujo_87: El dibujo 87: 2 de ancho por 3 de alto en caracteres, 48
;   bytes de dibujo y un color para todo (bit 7)
;   0x8ba2..0x8bd5  (51 bytes)
DATA_dibujo_87:
	defb 003h,002h,03fh,0f0h,060h,018h,0dfh,0ech,0b3h,034h,0b3h,034h,0dbh,06ch,05fh,0e8h	; 8ba2  ..?.`....4.4.l_.
	defb 06fh,0d8h,02fh,0d0h,037h,0b0h,017h,0a0h,01bh,060h,00ch,0c0h,007h,080h,000h,000h	; 8bb2  o./.7....`......
	defb 003h,080h,003h,0c0h,000h,0e0h,020h,060h,030h,060h,030h,060h,038h,0e0h,01fh,0c0h	; 8bc2  ...... `0`0`8...
	defb 00fh,080h,0c6h	; 8bd2

; ----------------------------------------------------------------------
; DATOS suelto_8BD5: Bytes entre dos dibujos que ninguno usa
;   0x8bd5..0x8bda  (5 bytes)
DATA_suelto_8BD5:
	defb 04eh,0f3h,04fh,000h,000h	; 8bd5

; ----------------------------------------------------------------------
; DATOS dibujo_88: El dibujo 88: 2 de ancho por 1 de alto en caracteres, 16
;   bytes de dibujo y un color para todo (bit 7)
;   0x8bda..0x8bed  (19 bytes)
DATA_dibujo_88:
	defb 001h,002h,0fdh,0bfh,001h,080h,001h,080h,0fdh,0bfh,001h,080h,001h,080h,0fdh,0bfh	; 8bda  ................
	defb 000h,000h,0c7h	; 8bea

; ----------------------------------------------------------------------
; DATOS suelto_8BED: Bytes entre dos dibujos que ninguno usa
;   0x8bed..0x8bee  (1 bytes)
DATA_suelto_8BED:
	defb 058h	; 8bed

; ----------------------------------------------------------------------
; DATOS dibujo_89: El dibujo 89: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x8bee..0x8c11  (35 bytes)
DATA_dibujo_89:
	defb 002h,002h,000h,000h,0ffh,0ffh,0ffh,0bfh,0dfh,0fdh,0fdh,0ffh,07fh,0efh,0ffh,0ffh	; 8bee  ................
	defb 0ffh,0fdh,0fdh,0ffh,0dfh,0efh,0ffh,0ffh,000h,000h,07fh,0ffh,07fh,0ffh,07fh,0ffh	; 8bfe  ................
	defb 07fh,0ffh,0c6h	; 8c0e

; ----------------------------------------------------------------------
; DATOS dibujo_90: El dibujo 90: 4 de ancho por 2 de alto en caracteres, 64
;   bytes de dibujo y 8 de color
;   0x8c11..0x8c5b  (74 bytes)
DATA_dibujo_90:
	defb 002h,004h,000h,000h,000h,007h,0ffh,0ffh,0fdh,0f7h,0efh,0dfh,0ddh,0f7h,0ffh,0fdh	; 8c11  ................
	defb 0f0h,007h,0fdh,0ffh,0c7h,0f7h,0ffh,0dfh,01fh,0f0h,0efh,0fch,07fh,0c0h,0feh,0f1h	; 8c21  ................
	defb 0ffh,000h,07fh,0c7h,0fch,000h,0efh,01fh,0f0h,000h,0fch,07fh,0c0h,000h,001h,0ffh	; 8c31  ................
	defb 000h,000h,0f7h,0fch,000h,000h,0f7h,0f0h,000h,000h,0f7h,0c0h,000h,000h,0f7h,000h	; 8c41  ................
	defb 000h,000h,046h,046h,046h,046h,046h,046h,046h,007h	; 8c51  ..FFFFFFF.

; ----------------------------------------------------------------------
; DATOS dibujo_91: El dibujo 91: 5 de ancho por 1 de alto en caracteres, 40
;   bytes de dibujo y un color para todo (bit 7)
;   0x8c5b..0x8c86  (43 bytes)
DATA_dibujo_91:
	defb 001h,005h,0bdh,0bfh,0fdh,0bfh,0fbh,081h,080h,001h,080h,003h,081h,080h,001h,080h	; 8c5b  ................
	defb 003h,0bdh,0bfh,0fdh,0bfh,0fbh,081h,080h,001h,080h,003h,081h,080h,001h,080h,003h	; 8c6b  ................
	defb 0bdh,0bfh,0fdh,0bfh,0fbh,000h,000h,000h,000h,000h,0c7h	; 8c7b  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_92: El dibujo 92: 6 de ancho por 2 de alto en caracteres, 96
;   bytes de dibujo y 12 de color
;   0x8c86..0x8cf4  (110 bytes)
DATA_dibujo_92:
	defb 002h,006h,000h,000h,000h,000h,000h,007h,001h,0ffh,0ffh,0ffh,0fdh,0f7h,001h,0ffh	; 8c86  ................
	defb 0efh,0dfh,0ddh,0f7h,003h,0efh,0ffh,0fdh,0f0h,007h,007h,0feh,0fdh,0ffh,0c7h,0f7h	; 8c96  ................
	defb 00fh,0bfh,0ffh,0dfh,01fh,0f0h,01dh,0f7h,0efh,0fch,07fh,0c0h,03fh,0ffh,0feh,0f1h	; 8ca6  ............?...
	defb 0ffh,000h,06fh,0bfh,07fh,0c7h,0fch,000h,0fdh,0fbh,0efh,01fh,0f0h,000h,0ffh,0ffh	; 8cb6  ..o.............
	defb 0fch,07fh,0c0h,000h,000h,000h,001h,0ffh,000h,000h,0ffh,0ffh,0f7h,0fch,000h,000h	; 8cc6  ................
	defb 0ffh,0ffh,0f7h,0f0h,000h,000h,0ffh,0ffh,0f7h,0c0h,000h,000h,0ffh,0ffh,0f7h,000h	; 8cd6  ................
	defb 000h,000h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,007h	; 8ce6  ..FFFFFFFFFFF.

; ----------------------------------------------------------------------
; DATOS dibujo_93: El dibujo 93: 2 de ancho por 1 de alto en caracteres, 16
;   bytes de dibujo y un color para todo (bit 7)
;   0x8cf4..0x8d07  (19 bytes)
DATA_dibujo_93:
	defb 001h,002h,0dbh,0feh,0dbh,0feh,0dbh,0feh,0d8h,000h,0d9h,054h,0dah,0a8h,001h,050h	; 8cf4  ...........T...P
	defb 0dah,0a0h,0c6h	; 8d04

; ----------------------------------------------------------------------
; DATOS dibujo_94: El dibujo 94: 3 de ancho por 1 de alto en caracteres, 24
;   bytes de dibujo y un color para todo (bit 7)
;   0x8d07..0x8d22  (27 bytes)
DATA_dibujo_94:
	defb 001h,003h,0f8h,07eh,01fh,0f8h,07eh,01fh,0f8h,07eh,01fh,0f8h,07eh,01fh,0f8h,07eh	; 8d07  ...~..~..~..~..~
	defb 01fh,0f8h,07eh,01fh,0f8h,07eh,01fh,0f8h,07eh,01fh,0c1h	; 8d17  ..~..~..~..

; ----------------------------------------------------------------------
; DATOS dibujo_95: El dibujo 95: 1 de ancho por 2 de alto en caracteres, 16
;   bytes de dibujo y un color para todo (bit 7)
;   0x8d22..0x8d35  (19 bytes)
DATA_dibujo_95:
	defb 002h,001h,000h,080h,080h,0c0h,0e0h,070h,0f8h,0fch,0f6h,0bfh,0ffh,000h,0ffh,0ffh	; 8d22  .......p........
	defb 0ffh,0ffh,0c6h	; 8d32

; ----------------------------------------------------------------------
; DATOS dibujo_96: El dibujo 96: 4 de ancho por 2 de alto en caracteres, 64
;   bytes de dibujo y 8 de color
;   0x8d35..0x8d7f  (74 bytes)
DATA_dibujo_96:
	defb 002h,004h,000h,000h,000h,000h,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh,080h,001h	; 8d35  ................
	defb 080h,001h,03fh,0fch,03fh,0fch,07fh,0feh,07fh,0feh,0c0h,003h,0c0h,003h,080h,001h	; 8d45  ..?.?...........
	defb 080h,001h,0c0h,003h,0c0h,003h,07fh,0feh,07fh,0feh,03fh,0fch,03fh,0fch,080h,001h	; 8d55  ..........?.?...
	defb 080h,001h,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh	; 8d65  ................
	defb 0dfh,0fbh,047h,047h,044h,044h,044h,044h,047h,047h	; 8d75  ..GGDDDDGG

; ----------------------------------------------------------------------
; DATOS dibujo_97: El dibujo 97: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x8d7f..0x8da5  (38 bytes)
DATA_dibujo_97:
	defb 002h,002h,000h,000h,0dfh,0fbh,0dfh,0fbh,080h,001h,03fh,0fch,07fh,0feh,0c0h,003h	; 8d7f  ..........?.....
	defb 080h,001h,0c0h,003h,07fh,0feh,03fh,0fch,080h,001h,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh	; 8d8f  ......?.........
	defb 0dfh,0fbh,044h,044h,047h,047h	; 8d9f

; ----------------------------------------------------------------------
; DATOS dibujo_98: El dibujo 98: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x8da5..0x8dcb  (38 bytes)
DATA_dibujo_98:
	defb 002h,002h,000h,000h,0dfh,0fbh,0dfh,0fbh,080h,001h,03fh,0fch,07fh,0feh,0c0h,003h	; 8da5  ..........?.....
	defb 080h,001h,0c0h,003h,07fh,0feh,03fh,0fch,080h,001h,0dfh,0fbh,0dfh,0fbh,0dfh,0fbh	; 8db5  ......?.........
	defb 0dfh,0fbh,047h,047h,044h,044h	; 8dc5

; ----------------------------------------------------------------------
; DATOS dibujo_99: El dibujo 99: 8 de ancho por 4 de alto en caracteres, 256
;   bytes de dibujo y 32 de color
;   0x8dcb..0x8eed  (290 bytes)
DATA_dibujo_99:
	defb 004h,008h,000h,000h,000h,000h,000h,000h,000h,000h,03bh,077h,0ffh,0ffh,0fdh,0dbh	; 8dcb  ..........;w....
	defb 000h,000h,03bh,077h,0ffh,0ffh,0fdh,0dbh,000h,000h,07bh,077h,0ffh,0ffh,0fdh,0dbh	; 8ddb  ..;w......{w....
	defb 080h,000h,07bh,077h,0ffh,0ffh,0fdh,0dbh,080h,000h,0fbh,077h,0ffh,0ffh,0fdh,0dbh	; 8deb  ..{w.......w....
	defb 0c0h,000h,0fbh,077h,0ffh,0ffh,0fdh,0dbh,0c0h,000h,0fbh,000h,000h,000h,000h,01bh	; 8dfb  ...w............
	defb 0c0h,000h,003h,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,0fbh,080h,00fh,0fch,000h,01bh	; 8e0b  ................
	defb 0e9h,000h,0fbh,0bdh,0eeh,00dh,0ffh,0ebh,0edh,000h,0fbh,080h,00eh,0edh,000h,02bh	; 8e1b  ...............+
	defb 0edh,060h,0fbh,0b7h,06eh,01dh,06dh,0abh,0edh,030h,0fbh,0b7h,06fh,05dh,000h,06bh	; 8e2b  .`..n.m..0..o].k
	defb 0edh,048h,0fbh,080h,00fh,05dh,000h,02bh,0edh,068h,0fbh,0ffh,0feh,00dh,0ffh,0ebh	; 8e3b  .H...].+.h......
	defb 0edh,074h,0fbh,092h,04eh,0edh,02dh,02bh,0e9h,000h,003h,0ffh,0feh,00ch,000h,008h	; 8e4b  .t..N.-+........
	defb 000h,074h,0fbh,0ffh,0ffh,0ffh,0ffh,0fbh,0c0h,074h,0f9h,055h,055h,055h,055h,053h	; 8e5b  .t.......t.UUUUS
	defb 0c0h,000h,0fah,0aah,0aah,0aah,0aah,0abh,0c0h,0fah,079h,043h,055h,055h,050h,0d3h	; 8e6b  ..........yCUUP.
	defb 081h,0fdh,07ah,09ch,0aah,0aah,0a7h,02bh,080h,0fah,079h,03eh,055h,055h,04fh,093h	; 8e7b  ..z....+..y>UUO.
	defb 000h,000h,03ah,09ch,0aah,0aah,0a7h,02bh,000h,074h,039h,022h,055h,055h,048h,093h	; 8e8b  ..:....+.t9"UUH.
	defb 000h,074h,000h,07eh,000h,000h,00fh,080h,000h,074h,000h,000h,000h,000h,000h,000h	; 8e9b  .t.~.....t......
	defb 000h,074h,000h,03ch,000h,000h,007h,000h,000h,0fah,000h,000h,000h,000h,000h,000h	; 8eab  .t.<............
	defb 000h,000h,000h,05dh,000h,000h,017h,040h,001h,0fdh,000h,07fh,000h,000h,01fh,0c0h	; 8ebb  ...]...@........
	defb 001h,0fdh,047h,047h,047h,047h,047h,047h,047h,040h,047h,047h,047h,047h,047h,047h	; 8ecb  ..GGGGGGG@GGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 8edb  GGGGGGGGGGGGGGGG
	defb 047h,047h	; 8eeb

; ----------------------------------------------------------------------
; DATOS dibujo_100: El dibujo 100: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y 4 de color
;   0x8eed..0x8f13  (38 bytes)
DATA_dibujo_100:
	defb 002h,002h,000h,000h,0cfh,0f3h,0c8h,013h,0cbh,0d3h,0cbh,0d3h,0cbh,0d3h,0cbh,0d3h	; 8eed  ................
	defb 0c8h,013h,0cfh,0f3h,000h,000h,065h,0a6h,065h,0a6h,025h,0a4h,025h,0a4h,000h,000h	; 8efd  ......e.e.%.%...
	defb 013h,0c8h,005h,045h,005h,045h	; 8f0d

; ----------------------------------------------------------------------
; DATOS dibujo_101: El dibujo 101: 8 de ancho por 3 de alto en caracteres, 192
;   bytes de dibujo y un color para todo (bit 7)
;   0x8f13..0x8fd6  (195 bytes)
DATA_dibujo_101:
	defb 003h,008h,0ffh,0ffh,0ffh,0eeh,0feh,000h,000h,000h,0ffh,0ffh,0ffh,09dh,0ffh,0ffh	; 8f13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,073h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,007h,0cfh,0ffh,0ffh	; 8f23  .....s..........
	defb 0ffh,0feh,0ffh,0c0h,0fch,03fh,0ffh,0ffh,0ffh,0f1h,000h,03fh,083h,0ffh,0ffh,0ffh	; 8f33  .....?.....?....
	defb 0ffh,08fh,0ffh,0e0h,07fh,0ffh,0ffh,0ffh,0f8h,078h,000h,01fh,0ffh,0ffh,0ffh,0ffh	; 8f43  .........x......
	defb 087h,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,07ch,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,007h	; 8f53  ........|?......
	defb 0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0fch,03fh,0ffh,0ffh,0ffh,0ffh,0f8h,01fh,083h	; 8f63  ........?.......
	defb 0ffh,0ffh,0ffh,0ffh,0fch,007h,0f0h,07fh,0ffh,0ffh,0ffh,0f0h,003h,0fch,00fh,0ffh	; 8f73  ................
	defb 0ffh,0ffh,000h,00fh,0feh,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,001h,0ffh,0ffh,0ffh	; 8f83  ................
	defb 0ffh,0ffh,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fa3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fc3  ................
	defb 0ffh,0ffh,0c2h	; 8fd3

; ----------------------------------------------------------------------
; DATOS dibujo_102: El dibujo 102: 15 de ancho por 1 de alto en caracteres,
;   120 bytes de dibujo y un color para todo (bit 7)
;   0x8fd6..0x9051  (123 bytes)
DATA_dibujo_102:
	defb 001h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fd6  ................
	defb 000h,0f7h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fe6  ..p.............
	defb 0ceh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,039h	; 8ff6  ...............9
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,0e7h,0ffh	; 9006  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh	; 9016  ................
	defb 0ffh,0ffh,0ffh,0fdh,055h,055h,07fh,0ffh,0c0h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 9026  ....UU..........
	defb 0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,0bfh,0feh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; 9036  ................
	defb 0ffh,0ffh,0ffh,0d5h,055h,055h,055h,055h,0ffh,0c0h,0c2h	; 9046  ....UUUU...

; ----------------------------------------------------------------------
; DATOS dibujo_103: El dibujo 103: 8 de ancho por 1 de alto en caracteres, 64
;   bytes de dibujo y un color para todo (bit 7)
;   0x9051..0x9094  (67 bytes)
DATA_dibujo_103:
	defb 001h,008h,0aah,0aah,0aah,0aah,0bfh,0c0h,000h,000h,0ffh,0d5h,055h,055h,055h,07fh	; 9051  ............UUU.
	defb 0c0h,000h,0ffh,0ffh,0eah,0aah,0aah,0aah,0bfh,0c0h,0ffh,0ffh,0ffh,0f5h,055h,055h	; 9061  ..............UU
	defb 055h,07fh,0ffh,0ffh,0ffh,0ffh,0fah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; 9071  U...............
	defb 055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9081  UU..............
	defb 0ffh,0f5h,0c2h	; 9091

; ----------------------------------------------------------------------
; DATOS dibujo_104: El dibujo 104: 6 de ancho por 4 de alto en caracteres, 192
;   bytes de dibujo y un color para todo (bit 7)
;   0x9094..0x9157  (195 bytes)
DATA_dibujo_104:
	defb 004h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9094  ................
	defb 000h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h,0bfh,0e0h,000h,000h,000h,000h	; 90a4  ................
	defb 055h,05fh,0c0h,000h,000h,000h,0aah,0aah,0bfh,000h,000h,000h,055h,055h,055h,0f0h	; 90b4  U_..........UUU.
	defb 000h,000h,0eah,0aah,0aah,0aeh,000h,000h,0ffh,055h,055h,055h,0c0h,000h,0ffh,0eah	; 90c4  .........UUU....
	defb 0aah,0aah,0b8h,000h,0ffh,0fdh,055h,055h,056h,000h,0ffh,0feh,0aah,0aah,0abh,000h	; 90d4  ......UUV.......
	defb 0ffh,0ffh,055h,055h,055h,080h,0ffh,0ffh,0aah,0aah,0aah,0c0h,0ffh,0ffh,0d5h,055h	; 90e4  ..UUU..........U
	defb 055h,060h,0ffh,0ffh,0aah,0aah,0aah,0a0h,0ffh,0ffh,0d5h,055h,055h,050h,0ffh,0ffh	; 90f4  U`.........UUP..
	defb 0aah,0aah,0aah,0a8h,0ffh,0ffh,0d5h,055h,055h,048h,0ffh,0ffh,0aah,0aah,0aah,0a8h	; 9104  .......UUH......
	defb 0ffh,0ffh,055h,055h,055h,044h,0ffh,0feh,0aah,0aah,0aah,08ch,0ffh,0fdh,055h,055h	; 9114  ..UUUD........UU
	defb 055h,014h,0fah,0aah,0aah,0aah,0a8h,02ah,055h,055h,055h,054h,001h,056h,000h,000h	; 9124  U......*UUUT.V..
	defb 000h,000h,0aah,0aah,055h,055h,055h,055h,055h,055h,0aah,0aah,0aah,0aah,0aah,0abh	; 9134  ....UUUUUU......
	defb 055h,055h,055h,055h,055h,055h,0aah,0aah,0aah,0aah,0aah,0abh,055h,055h,055h,055h	; 9144  UUUUUU......UUUU
	defb 055h,055h,0c2h	; 9154

; ----------------------------------------------------------------------
; DATOS dibujo_105: El dibujo 105: 6 de ancho por 1 de alto en caracteres, 48
;   bytes de dibujo y un color para todo (bit 7)
;   0x9157..0x918a  (51 bytes)
DATA_dibujo_105:
	defb 001h,006h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,000h,000h	; 9157  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0fdh,055h,055h,0ffh,0ffh,0feh,0aah,0aah,0aah	; 9167  ........UU......
	defb 0ffh,0ffh,055h,055h,055h,055h,0ffh,0eah,0aah,0aah,0aah,0aah,0fdh,055h,055h,055h	; 9177  ..UUUU.......UUU
	defb 055h,055h,0c2h	; 9187

; ----------------------------------------------------------------------
; DATOS dibujo_106: El dibujo 106: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x918a..0x9195  (11 bytes)
DATA_dibujo_106:
	defb 001h,001h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0c2h	; 918a  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_107: El dibujo 107: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x9195..0x91a0  (11 bytes)
DATA_dibujo_107:
	defb 001h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c2h	; 9195  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_108: El dibujo 108: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x91a0..0x91ab  (11 bytes)
DATA_dibujo_108:
	defb 001h,001h,000h,0e0h,098h,0e4h,0f4h,0fah,0fah,0feh,0c6h	; 91a0  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_109: El dibujo 109: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x91ab..0x91b6  (11 bytes)
DATA_dibujo_109:
	defb 001h,001h,0feh,0fah,0fah,0f4h,0e4h,098h,0e0h,000h,0c6h	; 91ab  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_110: El dibujo 110: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x91b6..0x91c1  (11 bytes)
DATA_dibujo_110:
	defb 001h,001h,072h,072h,072h,072h,072h,072h,072h,072h,0c6h	; 91b6  ..rrrrrrrr.

; ----------------------------------------------------------------------
; DATOS dibujo_111: El dibujo 111: 1 de ancho por 1 de alto en caracteres, 8
;   bytes de dibujo y un color para todo (bit 7)
;   0x91c1..0x91cc  (11 bytes)
DATA_dibujo_111:
	defb 001h,001h,000h,0ffh,0ffh,0ffh,000h,000h,0ffh,000h,0c6h	; 91c1  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_112: El dibujo 112: 5 de ancho por 6 de alto en caracteres, 240
;   bytes de dibujo y 30 de color
;   0x91cc..0x92dc  (272 bytes)
DATA_dibujo_112:
	defb 006h,005h,000h,000h,000h,000h,000h,03dh,0ffh,0ffh,0ffh,0deh,07dh,080h,000h,000h	; 91cc  .......=....}...
	defb 0dfh,07dh,0aah,0aah,0aah,0dfh,001h,0aah,0aah,0aah,0c0h,077h,0aah,0aah,0aah,0f7h	; 91dc  .}.........w....
	defb 077h,080h,000h,000h,0f7h,077h,0ffh,0ffh,0ffh,0f7h,000h,000h,000h,000h,000h,07fh	; 91ec  w....w..........
	defb 0ffh,0ffh,0ffh,0ffh,060h,000h,000h,000h,003h,06dh,0ffh,0c1h,0ffh,0dbh,06dh,0ffh	; 91fc  ....`....m....m.
	defb 0c1h,0ffh,0dbh,061h,001h,0c1h,0c0h,043h,06eh,07ch,0c3h,09fh,03bh,06ch,0c6h,047h	; 920c  ...a...Cn|..;l.G
	defb 031h,09bh,06dh,0c7h,04ch,071h,0dbh,06dh,029h,059h,04ah,05bh,06dh,011h,073h,044h	; 921c  1.m.Lq.m)YJ[m.sD
	defb 05bh,06dh,029h,067h,04ah,05bh,06dh,0c7h,04dh,071h,0dbh,06ch,0c6h,019h,031h,09bh	; 922c  [m)gJ[m.Mq.l..1.
	defb 06eh,07ch,0f1h,09fh,03bh,061h,001h,0e1h,0c0h,043h,06dh,0ffh,0c1h,0ffh,0dbh,06dh	; 923c  n|..;a...Cm....m
	defb 0ffh,0c1h,0ffh,0dbh,060h,000h,000h,000h,003h,07fh,0ffh,0ffh,0ffh,0ffh,043h,0ffh	; 924c  ....`.........C.
	defb 0ffh,0ffh,0e1h,043h,0ffh,0ffh,0ffh,0edh,05bh,0ffh,0ffh,0ffh,0e1h,05bh,000h,000h	; 925c  ...C....[....[..
	defb 000h,06dh,043h,07fh,0ffh,0ffh,06dh,043h,07fh,0ffh,0ffh,065h,05bh,000h,000h,000h	; 926c  .mC...mC...e[...
	defb 065h,05bh,06fh,0ffh,0fbh,065h,05bh,06ch,000h,01bh,065h,05bh,06dh,07fh,05bh,065h	; 927c  e[o..e[l..e[m.[e
	defb 05bh,06ch,000h,01bh,065h,043h,06fh,0ffh,0fbh,065h,05bh,060h,000h,003h,06dh,05bh	; 928c  [l..eCo..e[`..m[
	defb 06bh,0ffh,0ebh,06dh,043h,06bh,0c1h,0ebh,061h,05bh,06bh,0e3h,0ebh,06dh,043h,06bh	; 929c  k..mCk..a[k..mCk
	defb 0ffh,0ebh,061h,07fh,000h,000h,000h,07fh,07fh,07fh,0ffh,0ffh,07fh,03fh,07fh,0ffh	; 92ac  ..a..........?..
	defb 0ffh,07eh,044h,044h,044h,044h,044h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 92bc  .~DDDDDFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,042h,042h,042h,046h,046h,042h,042h,042h,046h	; 92cc  FFFFFFFBBBFFBBBF

; ----------------------------------------------------------------------
; DATOS dibujo_113: El dibujo 113: 6 de ancho por 6 de alto en caracteres, 288
;   bytes de dibujo y 36 de color
;   0x92dc..0x9422  (326 bytes)
DATA_dibujo_113:
	defb 006h,006h,0feh,0ffh,0ffh,0f8h,000h,000h,0feh,000h,000h,00fh,0c0h,000h,000h,000h	; 92dc  ................
	defb 000h,000h,07ch,000h,000h,000h,000h,000h,007h,000h,000h,0ffh,0ffh,0e0h,001h,0c0h	; 92ec  ..|.............
	defb 0feh,0ffh,0ffh,0ffh,000h,060h,0feh,0ffh,0ffh,0ffh,0f0h,030h,0feh,0ffh,0ffh,0ffh	; 92fc  .....`.....0....
	defb 0fch,010h,0feh,0ffh,0ffh,0ffh,0ffh,018h,0feh,0ffh,0ffh,0ffh,0ffh,008h,0feh,0ffh	; 930c  ................
	defb 0ffh,0ffh,0ffh,08ch,0feh,0ffh,0ffh,0ffh,0ffh,084h,082h,0ffh,0ffh,0ffh,0ffh,0c4h	; 931c  ................
	defb 0bah,0ffh,0ffh,0ffh,0ffh,0c6h,0bah,0ffh,0ffh,0ffh,0ffh,0c2h,0bah,0ffh,0ffh,0ffh	; 932c  ................
	defb 0ffh,0c2h,0bah,0ffh,0ffh,0ffh,0ffh,0e2h,0bah,0ffh,0ffh,0ffh,0ffh,0e2h,0bah,0ffh	; 933c  ................
	defb 0ffh,0ffh,0ffh,0e3h,082h,0ffh,0ffh,0ffh,0ffh,0f1h,0feh,0ffh,0ffh,0ffh,0ffh,0f1h	; 934c  ................
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0f1h,0feh,0ffh,0ffh,0ffh,0ffh,0f1h,0feh,0ffh,0ffh,0ffh	; 935c  ................
	defb 0ffh,0f1h,0feh,0ffh,0ffh,0ffh,0ffh,0f1h,054h,0aah,0afh,0ffh,0ffh,0f1h,0aah,055h	; 936c  ........T......U
	defb 055h,0ffh,0ffh,0f1h,054h,0aah,0aah,0bfh,0ffh,0f1h,0aah,055h,055h,05fh,0ffh,0f1h	; 937c  U...T......UU_..
	defb 054h,0aah,0aah,0afh,0ffh,0f1h,0aah,055h,055h,057h,0ffh,0f1h,054h,0aah,0aah,0afh	; 938c  T......UUW..T...
	defb 0ffh,0f1h,000h,000h,005h,057h,0ffh,0f1h,000h,000h,002h,0abh,0ffh,0f1h,000h,000h	; 939c  .....W..........
	defb 001h,057h,0ffh,0f1h,000h,000h,000h,0abh,0ffh,0f1h,000h,000h,000h,055h,0ffh,0f1h	; 93ac  .W...........U..
	defb 000h,000h,000h,0abh,0ffh,0f1h,000h,000h,000h,055h,0ffh,0f1h,000h,000h,000h,0abh	; 93bc  .........U......
	defb 0ffh,0f1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,0ffh,0e3h,000h,000h	; 93cc  ...........U....
	defb 000h,0abh,081h,0e3h,000h,000h,000h,055h,0bdh,0e3h,000h,000h,000h,0abh,0bdh,0e3h	; 93dc  .......U........
	defb 000h,000h,000h,055h,0bdh,0e3h,000h,000h,000h,0abh,081h,0e3h,000h,000h,000h,055h	; 93ec  ...U...........U
	defb 0ffh,0e3h,044h,045h,045h,045h,045h,045h,044h,045h,045h,045h,045h,045h,044h,045h	; 93fc  ..DEEEEEDEEEEEDE
	defb 045h,045h,045h,045h,044h,045h,045h,045h,045h,045h,047h,005h,045h,045h,045h,045h	; 940c  EEEEDEEEEEG.EEEE
	defb 006h,006h,044h,044h,044h,044h	; 941c

; ----------------------------------------------------------------------
; DATOS dibujo_114: El dibujo 114: 4 de ancho por 4 de alto en caracteres, 128
;   bytes de dibujo y 16 de color
;   0x9422..0x94b4  (146 bytes)
DATA_dibujo_114:
	defb 004h,004h,01fh,0ffh,0ffh,0f8h,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0feh,0ffh,0ffh	; 9422  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h	; 9432  ................
	defb 000h,07fh,0feh,0ffh,0ffh,07fh,0feh,0ffh,0ffh,07fh,0feh,0ffh,0ffh,07fh,0feh,0ffh	; 9442  ................
	defb 0ffh,07fh,0feh,0f9h,001h,07fh,0feh,0f9h,001h,07fh,0feh,0c1h,001h,07fh,0feh,0d9h	; 9452  ................
	defb 0ffh,07fh,0feh,080h,001h,07fh,0feh,098h,019h,07fh,0feh,0e7h,0e7h,07fh,0feh,0ffh	; 9462  ................
	defb 0ffh,07fh,0feh,0ffh,0ffh,07fh,0feh,0ffh,0ffh,07fh,0feh,0ffh,0ffh,07fh,0feh,0ffh	; 9472  ................
	defb 0ffh,07fh,0feh,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9482  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0feh,01fh,0ffh	; 9492  ................
	defb 0ffh,0f8h,042h,042h,042h,042h,042h,047h,047h,042h,042h,047h,047h,042h,042h,042h	; 94a2  ..BBBBBGGBBGGBBB
	defb 042h,042h	; 94b2

; ----------------------------------------------------------------------
; DATOS dibujo_115: El dibujo 115: 2 de ancho por 2 de alto en caracteres, 32
;   bytes de dibujo y un color para todo (bit 7)
;   0x94b4..0x94d7  (35 bytes)
DATA_dibujo_115:
	defb 002h,002h,000h,000h,000h,000h,000h,000h,000h,000h,023h,0ach,063h,0d6h,063h,0aah	; 94b4  ..........#.c.c.
	defb 063h,0d6h,063h,0aah,063h,0d6h,063h,0aah,063h,0d6h,063h,0aah,063h,0d6h,063h,0aah	; 94c4  c.c.c.c.c.c.c.c.
	defb 000h,000h,0c1h	; 94d4

; ----------------------------------------------------------------------
; DATOS dibujo_116: El dibujo 116: 8 de ancho por 7 de alto en caracteres, 448
;   bytes de dibujo y 56 de color
;   0x94d7..0x96d1  (506 bytes)
DATA_dibujo_116:
	defb 007h,008h,000h,000h,01fh,00fh,055h,078h,000h,000h,000h,007h,0f0h,01fh,0eah,0afh	; 94d7  ......Ux........
	defb 0e0h,000h,000h,07ch,000h,03fh,0fdh,055h,05eh,000h,001h,0c0h,001h,0ffh,0ffh,0aah	; 94e7  ...|.?.U^.......
	defb 0abh,080h,007h,000h,01fh,0ffh,0ffh,0d5h,055h,060h,00ch,001h,0ffh,0ffh,0ffh,0eah	; 94f7  ........U`......
	defb 0aah,0b0h,018h,01fh,0ffh,0ffh,0ffh,0d5h,055h,058h,010h,06ah,0aah,0aah,0aah,0aah	; 9507  ........UX.j....
	defb 0aah,0a8h,000h,000h,000h,000h,000h,000h,000h,000h,031h,0ffh,0ffh,0ffh,0fdh,055h	; 9517  ..........1....U
	defb 055h,054h,031h,0ffh,0ffh,0ffh,0feh,0aah,0aah,0ach,031h,0ffh,0ffh,0ffh,0fdh,055h	; 9527  UT1.......1....U
	defb 055h,054h,031h,0ffh,0ffh,0ffh,0feh,0aah,0aah,0ach,031h,0ffh,0ffh,0ffh,0fdh,055h	; 9537  UT1.......1....U
	defb 055h,054h,031h,0ffh,0ffh,0ffh,0feh,0aah,0aah,0ach,031h,0ffh,0ffh,0ffh,0fdh,055h	; 9547  UT1.......1....U
	defb 055h,054h,000h,000h,000h,000h,000h,000h,000h,000h,010h,0aah,0aah,0aah,0aah,0aah	; 9557  UT..............
	defb 0aah,0a8h,018h,0ffh,0ffh,0ffh,0ffh,055h,055h,058h,018h,0ffh,0ffh,0ffh,0ffh,0aah	; 9567  .......UUX......
	defb 0aah,0a8h,018h,0ffh,0ffh,0ffh,0ffh,0d5h,055h,058h,018h,0ffh,0ffh,0ffh,0ffh,0eah	; 9577  ........UX......
	defb 0aah,0a8h,018h,0ffh,0ffh,0ffh,0ffh,0f5h,055h,058h,018h,0ffh,0feh,000h,000h,07ah	; 9587  ........UX.....z
	defb 0aah,0a8h,018h,0ffh,0feh,000h,000h,07dh,055h,058h,018h,081h,0feh,07fh,0feh,07ah	; 9597  .......}UX.....z
	defb 0aah,0a8h,018h,0a5h,0feh,04fh,082h,07dh,055h,058h,018h,081h,0feh,04fh,0bah,07ah	; 95a7  .....O.}UX...O.z
	defb 0aah,0a8h,018h,081h,0feh,04ah,0bah,07dh,055h,058h,018h,0a5h,0feh,04ah,082h,07ah	; 95b7  .....J.}UX...J.z
	defb 0aah,0a8h,018h,081h,0feh,07fh,0feh,07dh,055h,058h,018h,0ffh,0feh,000h,000h,07ah	; 95c7  .......}UX.....z
	defb 0aah,0a8h,000h,001h,0feh,07fh,0feh,07dh,055h,058h,000h,01fh,0feh,040h,012h,07ah	; 95d7  .......}UX...@.z
	defb 0aah,0a8h,000h,007h,0feh,055h,052h,07dh,055h,058h,000h,0ffh,0feh,047h,01eh,07ah	; 95e7  .....UR}UX...G.z
	defb 0aah,0a8h,000h,07fh,0feh,050h,052h,07dh,055h,058h,000h,0ffh,0feh,050h,05eh,07ah	; 95f7  .....PR}UX...P^z
	defb 0aah,0a8h,000h,01fh,0feh,047h,012h,07dh,055h,058h,000h,003h,0feh,07fh,0feh,07ah	; 9607  .....G.}UX.....z
	defb 0aah,0a8h,000h,00fh,0feh,000h,000h,07dh,055h,058h,000h,007h,08eh,07fh,0feh,07ah	; 9617  .......}UX.....z
	defb 0aah,0a8h,000h,07fh,0aeh,040h,002h,07dh,055h,058h,000h,03fh,08eh,05ah,05ah,07ah	; 9627  .....@.}UX.?.ZZz
	defb 0aah,0a8h,000h,0ffh,0aeh,040h,002h,07dh,055h,058h,000h,01fh,08eh,07fh,0feh,07ah	; 9637  .....@.}UX.....z
	defb 0aah,0a8h,000h,003h,0aeh,052h,04ah,07dh,055h,058h,000h,007h,08eh,000h,000h,07ah	; 9647  .....RJ}UX.....z
	defb 0aah,0a8h,000h,07fh,0aeh,000h,000h,07dh,055h,058h,000h,01fh,08fh,0ffh,0ffh,0fah	; 9657  .......}UX......
	defb 0aah,0a8h,000h,03fh,0afh,0ffh,0ffh,0fdh,055h,058h,000h,007h,08fh,0ffh,0ffh,0fah	; 9667  ...?....UX......
	defb 0aah,0a8h,000h,00fh,0ffh,0ffh,0ffh,0fdh,055h,058h,000h,000h,000h,000h,000h,000h	; 9677  ........UX......
	defb 000h,000h,000h,007h,0ffh,0ffh,0ffh,0fdh,055h,058h,000h,001h,0ffh,0ffh,0ffh,0fah	; 9687  ........UX......
	defb 0aah,0a8h,044h,044h,044h,044h,044h,004h,004h,004h,041h,041h,041h,041h,041h,041h	; 9697  ..DDDDD...AAAAAA
	defb 041h,041h,044h,044h,044h,044h,044h,004h,004h,004h,044h,044h,044h,042h,042h,004h	; 96a7  AADDDDD...DDDBB.
	defb 004h,004h,044h,044h,044h,047h,047h,004h,004h,004h,044h,044h,044h,046h,046h,004h	; 96b7  ..DDDGG...DDDFF.
	defb 004h,004h,044h,044h,044h,044h,044h,004h,004h,004h	; 96c7  ..DDDDD...

; ----------------------------------------------------------------------
; DATOS dibujo_117: El dibujo 117: compuesto: el dibujo 116 y una lista de
;   (desplazamiento, dibujo)
;   0x96d1..0x96d4  (3 bytes)
DATA_dibujo_117:
	defb 074h,0f3h,073h	; 96d1

; ----------------------------------------------------------------------
; DATOS dibujo_118: El dibujo 118: 10 de ancho por 2 de alto en caracteres,
;   160 bytes de dibujo y un color para todo (bit 7)
;   0x96d4..0x9777  (163 bytes)
DATA_dibujo_118:
	defb 002h,00ah,000h,050h,000h,000h,000h,000h,000h,000h,007h,080h,000h,0a8h,000h,000h	; 96d4  ...P............
	defb 000h,000h,000h,000h,00fh,0c0h,000h,054h,000h,000h,000h,000h,000h,000h,00fh,0c0h	; 96e4  .......T........
	defb 000h,0a8h,000h,000h,000h,000h,000h,000h,01fh,0c0h,000h,054h,000h,000h,000h,000h	; 96f4  ...........T....
	defb 000h,000h,01fh,080h,00eh,028h,000h,000h,000h,000h,000h,000h,01fh,028h,01fh,054h	; 9704  .....(.......(.T
	defb 000h,000h,000h,000h,000h,000h,01fh,054h,01fh,0eah,000h,000h,000h,000h,000h,000h	; 9714  .......T........
	defb 03fh,0aah,01fh,0f5h,000h,000h,000h,000h,000h,000h,07fh,054h,00fh,0fah,080h,000h	; 9724  ?..........T....
	defb 000h,000h,000h,000h,0feh,0aah,003h,0fdh,040h,000h,000h,000h,000h,001h,0fdh,054h	; 9734  ........@......T
	defb 000h,0feh,0a0h,000h,01fh,0fch,000h,003h,0fah,0a8h,006h,07fh,050h,000h,0fah,0afh	; 9744  ............P...
	defb 080h,007h,0f5h,000h,007h,03fh,0a8h,003h,0fdh,055h,0e0h,00fh,0eah,050h,007h,09fh	; 9754  .....?...U...P..
	defb 0d4h,007h,0feh,0aah,0b0h,01fh,0d4h,0f0h,007h,0cfh,0eah,00fh,0ffh,055h,058h,03fh	; 9764  .............UX?
	defb 0a9h,0f0h,0c7h	; 9774

; ----------------------------------------------------------------------
; DATOS dibujo_119: El dibujo 119: 10 de ancho por 7 de alto en caracteres,
;   560 bytes de dibujo y un color para todo (bit 7)
;   0x9777..0x99aa  (563 bytes)
DATA_dibujo_119:
	defb 007h,00ah,007h,0e7h,0f5h,01fh,0ffh,0aah,0a8h,07fh,053h,0f0h,007h,0f3h,0fah,09fh	; 9777  ..........S.....
	defb 0ffh,055h,05ch,0feh,0a7h,0f0h,007h,0f9h,0fdh,05fh,0ffh,0aah,0adh,0fdh,04fh,0f0h	; 9787  .U\......_....O.
	defb 007h,0fch,0feh,09fh,0ffh,055h,055h,0fah,09fh,0f0h,007h,0feh,07fh,05fh,0ffh,0aah	; 9797  .....UU......_..
	defb 0adh,0f5h,03fh,0f0h,007h,0ffh,03fh,0bfh,0ffh,055h,056h,0eah,07fh,0b0h,005h,0ffh	; 97a7  ..?...?..UV.....
	defb 09fh,0bfh,0ffh,0aah,0aah,0d4h,0ffh,090h,005h,0ffh,0cfh,0bfh,0ffh,055h,056h,0a9h	; 97b7  .............UV.
	defb 0feh,090h,005h,0ffh,0e7h,0bfh,0ffh,0aah,0aah,053h,0feh,090h,005h,0ffh,0f3h,0bfh	; 97c7  .........S......
	defb 0ffh,055h,056h,0a7h,0feh,090h,005h,0dfh,0f9h,07fh,0ffh,0aah,0abh,04fh,0feh,090h	; 97d7  .UV..........O..
	defb 005h,05fh,0fch,071h,0ffh,055h,045h,01fh,0fah,090h,005h,057h,0feh,060h,0ffh,0aah	; 97e7  ._.q.UE....W.`..
	defb 083h,01fh,07ah,090h,005h,057h,0deh,060h,07fh,055h,001h,01fh,07ah,090h,005h,057h	; 97f7  ..z..W.`.U..z..W
	defb 0deh,060h,03fh,0aah,003h,03fh,07ah,010h,004h,053h,0deh,060h,01fh,054h,001h,03fh	; 9807  .`?..?z..S.`.T.?
	defb 07ah,010h,004h,053h,05eh,063h,00fh,0a8h,063h,037h,06ah,010h,004h,053h,04eh,073h	; 9817  z..S^c..c7j..SNs
	defb 047h,051h,065h,037h,06ah,010h,004h,053h,04eh,079h,043h,021h,04bh,037h,068h,010h	; 9827  GQe7j..SNyC!K7h.
	defb 004h,043h,04eh,07eh,003h,050h,035h,035h,068h,010h,004h,042h,04eh,07fh,0feh,02ah	; 9837  .CN~.P55h..BN..*
	defb 0abh,035h,048h,000h,004h,042h,04eh,03fh,0fch,015h,056h,035h,048h,000h,000h,042h	; 9847  .5H..BN?..V5H..B
	defb 04ah,01fh,0fch,00ah,0ach,031h,048h,000h,000h,002h,04ah,00eh,07ch,015h,018h,031h	; 9857  J....1H...J.|..1
	defb 048h,000h,000h,002h,04ah,000h,0f8h,00ah,080h,031h,048h,000h,000h,002h,008h,001h	; 9867  H...J....1H.....
	defb 0f8h,005h,040h,031h,048h,000h,000h,002h,008h,00fh,0f8h,08ah,0a8h,030h,048h,000h	; 9877  ..@1H........0H.
	defb 000h,002h,008h,00fh,0fdh,055h,058h,030h,048h,000h,000h,002h,008h,00fh,0ffh,0aah	; 9887  .....UX0H.......
	defb 0a8h,020h,040h,000h,000h,002h,000h,007h,0ffh,055h,050h,020h,040h,000h,000h,002h	; 9897  . @......UP @...
	defb 000h,017h,0ffh,0aah,0b4h,020h,040h,000h,000h,000h,000h,037h,07fh,055h,052h,000h	; 98a7  ..... @....7.UR.
	defb 040h,000h,000h,000h,000h,07bh,02ah,0aah,025h,000h,000h,000h,000h,000h,000h,0fbh	; 98b7  @....{*.%.......
	defb 000h,000h,06ah,080h,000h,000h,000h,000h,001h,0fbh,0aah,0aah,0adh,040h,000h,000h	; 98c7  ..j..........@..
	defb 000h,000h,003h,0f9h,0ffh,055h,05eh,0a0h,000h,000h,000h,000h,007h,0f5h,0ffh,0aah	; 98d7  .....U^.........
	defb 0dfh,050h,000h,000h,000h,000h,00fh,0eah,0ffh,055h,0bfh,0a8h,000h,000h,000h,000h	; 98e7  .P.......U......
	defb 01fh,0d4h,07eh,0abh,01fh,0d4h,000h,000h,000h,000h,03fh,0a9h,01dh,054h,04fh,0eah	; 98f7  ..~.......?..TO.
	defb 000h,000h,000h,000h,07fh,053h,080h,000h,0e7h,0f5h,000h,000h,000h,000h,0feh,0a7h	; 9907  .....S..........
	defb 080h,000h,0f3h,0fah,080h,000h,000h,001h,0fdh,04fh,080h,000h,0f9h,0fdh,040h,000h	; 9917  .........O....@.
	defb 000h,003h,0fah,09fh,080h,000h,0fch,0feh,0a0h,000h,000h,007h,0f5h,03fh,080h,000h	; 9927  .............?..
	defb 0beh,07fh,050h,000h,000h,01fh,0eah,07eh,080h,000h,0bfh,03fh,0aah,080h,000h,07fh	; 9937  ..P....~...?....
	defb 0d4h,0f4h,080h,000h,097h,09fh,0d5h,040h,000h,0ffh,0a9h,0f4h,080h,000h,097h,0cfh	; 9947  .......@........
	defb 0eah,080h,000h,0ffh,053h,0d4h,080h,000h,093h,0e7h,0f5h,040h,000h,0fah,0a7h,0d4h	; 9957  ....S......@....
	defb 000h,000h,093h,073h,0eah,080h,000h,071h,046h,094h,000h,000h,093h,079h,0e5h,000h	; 9967  ...s...qF....y..
	defb 000h,002h,0a6h,084h,000h,000h,002h,069h,0f0h,000h,000h,005h,044h,084h,000h,000h	; 9977  .......i....D...
	defb 002h,069h,0f8h,000h,000h,002h,0a4h,080h,000h,000h,002h,048h,0f8h,000h,000h,005h	; 9987  .i.........H....
	defb 044h,000h,000h,000h,000h,048h,0f8h,000h,000h,002h,084h,000h,000h,000h,000h,008h	; 9997  D....H..........
	defb 070h,000h,0c7h	; 99a7

; ----------------------------------------------------------------------
; DATOS dibujo_120: El dibujo 120: 20 de ancho por 8 de alto en caracteres,
;   1280 bytes de dibujo y 160 de color
;   0x99aa..0x9f4c  (1442 bytes)
DATA_dibujo_120:
	defb 008h,014h,000h,000h,000h,000h,000h,001h,07eh,0feh,07eh,07fh,0ffh,0e7h,0e7h,0ffh	; 99aa  ........~.~.....
	defb 0feh,07eh,07fh,07eh,080h,000h,000h,000h,000h,000h,000h,001h,07eh,0ffh,000h,0ffh	; 99ba  .~.~........~...
	defb 0ffh,0f0h,00fh,0ffh,0ffh,000h,0ffh,07eh,080h,020h,000h,000h,000h,000h,000h,003h	; 99ca  .......~. ......
	defb 07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,0dfh,0a0h,000h,000h	; 99da  ~..........~....
	defb 000h,000h,000h,003h,07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh	; 99ea  ....~..........~
	defb 0c0h,020h,000h,000h,000h,000h,000h,003h,07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99fa  . ......~.......
	defb 0ffh,0ffh,0ffh,07eh,0c0h,000h,000h,000h,000h,000h,000h,007h,07eh,0ffh,0ffh,0ffh	; 9a0a  ...~........~...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,0e0h,020h,000h,000h,000h,000h,000h,007h	; 9a1a  .......~. ......
	defb 07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,0e0h,020h,000h,000h	; 9a2a  ~..........~. ..
	defb 000h,000h,000h,007h,000h,0ffh,0feh,000h,000h,000h,000h,000h,000h,07fh,0ffh,000h	; 9a3a  ................
	defb 0e0h,020h,000h,000h,000h,000h,000h,00fh,07eh,0ffh,0feh,0feh,0ffh,0ffh,0ffh,0ffh	; 9a4a  . ......~.......
	defb 07fh,07fh,0ffh,07eh,0f0h,020h,000h,000h,004h,000h,000h,00fh,07eh,0ffh,0feh,0feh	; 9a5a  ...~. ......~...
	defb 0ffh,0ffh,0ffh,0ffh,07fh,07fh,0ffh,07eh,0f0h,020h,000h,000h,00ch,000h,000h,00fh	; 9a6a  .......~. ......
	defb 07eh,0ffh,0feh,000h,0e0h,07fh,0f8h,01fh,000h,07fh,0ffh,07eh,0f0h,020h,017h,000h	; 9a7a  ~..........~. ..
	defb 00ch,000h,000h,01fh,07eh,0ffh,0feh,0feh,0e0h,01fh,0f0h,00fh,07fh,07fh,0ffh,07eh	; 9a8a  ....~..........~
	defb 0f8h,000h,017h,08eh,00dh,000h,000h,01fh,07eh,0ffh,0feh,0feh,0e7h,08fh,0e3h,0c7h	; 9a9a  ........~.......
	defb 07fh,07fh,0ffh,07eh,0f8h,020h,017h,0afh,00dh,080h,000h,01fh,07eh,0ffh,0feh,000h	; 9aaa  ...~. ......~...
	defb 0e7h,0c7h,0e7h,0e7h,000h,07fh,0ffh,07eh,0f9h,0e0h,017h,0afh,00ch,0c0h,000h,03fh	; 9aba  .......~.......?
	defb 07eh,0ffh,0feh,0feh,0e7h,0e7h,0e7h,0e7h,07fh,07fh,0ffh,07eh,0fch,020h,017h,0afh	; 9aca  ~..........~. ..
	defb 004h,060h,000h,03fh,000h,0ffh,0feh,0feh,0e7h,0e7h,0e7h,0e7h,07fh,07fh,0ffh,000h	; 9ada  .`.?............
	defb 0fch,000h,000h,000h,000h,000h,000h,03fh,07eh,0ffh,0feh,0feh,0e7h,0e7h,0e7h,0e7h	; 9aea  .......?~.......
	defb 07fh,07fh,0ffh,07eh,0fch,020h,000h,03fh,0ffh,0ffh,000h,038h,07eh,0ffh,0feh,0feh	; 9afa  ...~. .?...8~...
	defb 0e7h,0e7h,0e7h,0e7h,07fh,07fh,0ffh,07eh,00ch,020h,000h,07fh,0ffh,0ffh,000h,003h	; 9b0a  .......~. ......
	defb 07eh,0ffh,0feh,000h,0e7h,0c6h,067h,0e7h,000h,07fh,0ffh,07eh,0e0h,020h,000h,0ffh	; 9b1a  ~.....g....~. ..
	defb 0ffh,0ffh,000h,07fh,07eh,0ffh,0feh,0feh,0e7h,08dh,0a3h,0c7h,07fh,07fh,0ffh,07eh	; 9b2a  ....~..........~
	defb 0feh,020h,001h,0ffh,0ffh,0ffh,000h,07fh,07eh,0ffh,0feh,0feh,0e0h,01fh,070h,00fh	; 9b3a  . ......~.....p.
	defb 07fh,07fh,0ffh,07eh,0feh,020h,000h,000h,000h,000h,000h,07fh,07eh,0ffh,0feh,000h	; 9b4a  ...~. ......~...
	defb 0e0h,07eh,0f8h,01fh,000h,07fh,0ffh,07eh,0feh,020h,003h,0bbh,0bbh,0bbh,000h,07fh	; 9b5a  .~.....~. ......
	defb 07eh,0ffh,0feh,0feh,0ffh,0fch,03fh,0ffh,07fh,07fh,0ffh,07eh,0feh,020h,003h,0bbh	; 9b6a  ~.....?....~. ..
	defb 0bbh,0bbh,000h,07fh,000h,0ffh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,07fh,07fh,0ffh,000h	; 9b7a  ................
	defb 0feh,000h,000h,000h,000h,000h,000h,07fh,07eh,0ffh,0feh,000h,000h,000h,000h,000h	; 9b8a  ........~.......
	defb 000h,07fh,0ffh,07eh,0feh,020h,007h,0ffh,06fh,0f7h,000h,07fh,07eh,0ffh,0ffh,0ffh	; 9b9a  ...~. ..o...~...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,0feh,0e0h,00fh,0ffh,06ch,037h,000h,07fh	; 9baa  .......~....l7..
	defb 07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,0feh,020h,00fh,0ffh	; 9bba  ~..........~. ..
	defb 06ch,037h,000h,07fh,07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh	; 9bca  l7..~..........~
	defb 0feh,000h,01fh,0e7h,06ch,037h,000h,007h,07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bda  ....l7..~.......
	defb 0ffh,0ffh,0ffh,07eh,0e0h,020h,01fh,0e7h,06ch,037h,000h,038h,07eh,0ffh,0ffh,0ffh	; 9bea  ...~. ..l7.8~...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,00ch,020h,03fh,0e7h,06ch,037h,000h,037h	; 9bfa  .......~. ?.l7.7
	defb 07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,0fch,020h,03fh,0e7h	; 9c0a  ~..........~. ?.
	defb 06ch,037h,000h,02ah,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,000h	; 9c1a  l7.*.UUUUUUUUUU.
	defb 054h,020h,07fh,0e7h,06ch,037h,036h,035h,054h,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 9c2a  T ..l765T.......
	defb 0aah,0aah,0aah,054h,0ach,000h,07fh,0e7h,06ch,037h,07fh,01ah,02ah,055h,055h,055h	; 9c3a  ...T....l7..*UUU
	defb 055h,055h,055h,055h,055h,055h,055h,02ah,058h,000h,0ffh,0e7h,06ch,037h,07fh,015h	; 9c4a  UUUUUUU*X...l7..
	defb 054h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,054h,0a8h,000h,0ffh,0c7h	; 9c5a  T..........T....
	defb 06fh,0f7h,07fh,01ah,02ah,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,02ah	; 9c6a  o...*UUUUUUUUUU*
	defb 058h,000h,0ffh,0c7h,06fh,0f7h,000h,00dh,054h,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 9c7a  X...o...T.......
	defb 0aah,0aah,0aah,054h,0b0h,0ffh,0ffh,0cfh,060h,007h,07fh,00ah,02ah,055h,055h,055h	; 9c8a  ...T....`...*UUU
	defb 055h,055h,055h,055h,055h,055h,055h,02ah,050h,0ffh,0ffh,0ffh,06fh,0f7h,07fh,00dh	; 9c9a  UUUUUUU*P...o...
	defb 054h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,054h,0b0h,000h,000h,000h	; 9caa  T..........T....
	defb 06fh,017h,07fh,006h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,000h	; 9cba  o....UUUUUUUUUU.
	defb 060h,0fdh,0ffh,0ffh,0efh,037h,000h,005h,054h,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 9cca  `....7..T.......
	defb 0aah,0aah,0aah,054h,0a0h,0fdh,007h,0ffh,0efh,0f7h,07fh,006h,02ah,055h,055h,055h	; 9cda  ...T........*UUU
	defb 055h,055h,055h,055h,055h,055h,055h,02ah,060h,0fdh,0d0h,000h,00fh,0f0h,07fh,003h	; 9cea  UUUUUUU*`.......
	defb 054h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,054h,0c0h,07dh,0d0h,000h	; 9cfa  T..........T.}..
	defb 000h,000h,07fh,002h,02ah,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,02ah	; 9d0a  ....*UUUUUUUUUU*
	defb 05fh,07dh,0d0h,000h,000h,000h,000h,003h,054h,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 9d1a  _}......T.......
	defb 0aah,0aah,0aah,054h,0dfh,07dh,007h,0ffh,0e0h,007h,07fh,000h,02ah,055h,055h,055h	; 9d2a  ...T.}......*UUU
	defb 055h,055h,055h,055h,055h,055h,055h,02ah,03fh,07dh,0ffh,0ffh,0efh,0f7h,07fh,001h	; 9d3a  UUUUUUU*?}......
	defb 054h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,054h,080h,000h,000h,000h	; 9d4a  T..........T....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d5a  ................
	defb 000h,0ffh,000h,01fh,0fch,000h,000h,03fh,0f8h,000h,000h,0efh,0f7h,000h,000h,000h	; 9d6a  .......?........
	defb 0ffh,0e0h,000h,0ffh,0e0h,000h,0ffh,030h,006h,07fh,0feh,060h,00ch,0ffh,0feh,0efh	; 9d7a  .......0...`....
	defb 0f7h,07fh,0ffh,0f9h,080h,033h,0f9h,080h,033h,0ffh,000h,060h,003h,000h,000h,0c0h	; 9d8a  .....3..3..`....
	defb 006h,000h,000h,000h,000h,000h,000h,003h,000h,018h,003h,000h,018h,000h,0fch,0c3h	; 9d9a  ................
	defb 0e1h,09fh,0f9h,087h,0c3h,03fh,0feh,054h,02ah,07fh,0ffh,0e6h,01fh,00ch,0e6h,01fh	; 9daa  .....?.T*.......
	defb 00ch,0ffh,001h,08fh,0f8h,0c0h,003h,01fh,0f1h,080h,000h,0aah,055h,000h,000h,00ch	; 9dba  ............U...
	defb 07fh,0c6h,00ch,07fh,0c6h,000h,0fdh,01fh,0fch,05fh,0fah,03fh,0f8h,0bfh,0feh,054h	; 9dca  ........._.?...T
	defb 02ah,07fh,0ffh,0e8h,0ffh,0e2h,0e8h,0ffh,0e2h,0ffh,001h,01eh,03ch,040h,002h,03ch	; 9dda  *...........<@.<
	defb 078h,080h,000h,0aah,055h,000h,000h,008h,0f1h,0e2h,008h,0f1h,0e2h,000h,03dh,03ch	; 9dea  x...U.........=<
	defb 01eh,05fh,0fah,078h,03ch,0bfh,0feh,054h,02ah,07fh,0ffh,0e9h,0e0h,0f2h,0e9h,0e0h	; 9dfa  ._.x<..T*.......
	defb 0f2h,0ffh,000h,03ch,01eh,000h,000h,078h,03ch,000h,000h,0aah,055h,000h,000h,001h	; 9e0a  ...<...x<...U...
	defb 0e0h,0f0h,001h,0e0h,0f0h,000h,000h,03ch,01eh,000h,000h,078h,03ch,000h,000h,000h	; 9e1a  .......<...x<...
	defb 000h,000h,000h,001h,0e0h,0f0h,001h,0e0h,0f0h,000h,000h,03ch,01eh,000h,000h,078h	; 9e2a  ...........<...x
	defb 03ch,000h,000h,0abh,0d5h,000h,000h,001h,0e0h,0f0h,001h,0e0h,0f0h,000h,000h,01eh	; 9e3a  <...............
	defb 03ch,000h,000h,03ch,078h,000h,000h,000h,000h,000h,000h,000h,0f1h,0e0h,000h,0f1h	; 9e4a  <..<x...........
	defb 0e0h,000h,000h,01fh,0fch,000h,000h,03fh,0f8h,000h,000h,000h,000h,000h,000h,000h	; 9e5a  .......?........
	defb 0ffh,0e0h,000h,0ffh,0e0h,000h,000h,00fh,0f8h,000h,000h,01fh,0f0h,000h,000h,000h	; 9e6a  ................
	defb 000h,000h,000h,000h,07fh,0c0h,000h,07fh,0c0h,000h,000h,003h,0e0h,000h,000h,007h	; 9e7a  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,01fh,000h,000h,01fh,000h,000h,000h,000h	; 9e8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e9a  ................
	defb 000h,000h,047h,047h,046h,047h,046h,046h,044h,046h,046h,046h,046h,046h,046h,046h	; 9eaa  ..GGFGFFDFFFFFFF
	defb 046h,046h,046h,044h,046h,046h,042h,042h,046h,046h,042h,046h,044h,046h,046h,042h	; 9eba  FFFDFFBBFFBFDFFB
	defb 045h,045h,045h,045h,042h,046h,046h,044h,046h,046h,045h,045h,045h,045h,043h,046h	; 9eca  EEEEBFFDFFEEEECF
	defb 044h,046h,046h,042h,045h,045h,045h,045h,042h,046h,046h,044h,046h,046h,041h,041h	; 9eda  DFFBEEEEBFFDFFAA
	defb 045h,045h,043h,046h,044h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,044h	; 9eea  EECFDFFFFFFFFFFD
	defb 046h,046h,041h,041h,045h,045h,043h,046h,044h,046h,046h,046h,046h,046h,046h,046h	; 9efa  FFAAEECFDFFFFFFF
	defb 046h,046h,046h,044h,046h,044h,045h,045h,045h,045h,043h,046h,044h,046h,046h,046h	; 9f0a  FFFDFDEEEECFDFFF
	defb 046h,046h,046h,046h,046h,046h,046h,044h,046h,044h,045h,045h,045h,045h,045h,045h	; 9f1a  FFFFFFFDFDEEEEEE
	defb 045h,045h,045h,046h,046h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 9f2a  EEEFFEEEEEEEEEEE
	defb 045h,045h,045h,045h,045h,046h,046h,046h,046h,045h,045h,045h,045h,045h,045h,045h	; 9f3a  EEEEEFFFFEEEEEEE
	defb 045h,045h	; 9f4a

; ----------------------------------------------------------------------
; DATOS dibujo_121: El dibujo 121: 4 de ancho por 4 de alto en caracteres, 128
;   bytes de dibujo y 16 de color
;   0x9f4c..0x9fde  (146 bytes)
DATA_dibujo_121:
	defb 004h,004h,000h,000h,000h,000h,080h,000h,000h,000h,0c0h,000h,000h,000h,0e0h,000h	; 9f4c  ................
	defb 000h,000h,0f0h,000h,000h,000h,0f8h,000h,000h,000h,0fch,000h,000h,000h,07eh,000h	; 9f5c  ..............~.
	defb 000h,000h,07fh,000h,000h,000h,03fh,000h,000h,000h,01eh,040h,000h,000h,01ch,0e0h	; 9f6c  ......?....@....
	defb 000h,000h,009h,0f0h,000h,000h,003h,018h,000h,000h,007h,04ch,000h,000h,003h,066h	; 9f7c  ...........L...f
	defb 000h,000h,001h,033h,000h,000h,001h,099h,080h,000h,000h,0dch,0c0h,000h,000h,04eh	; 9f8c  ...3...........N
	defb 060h,000h,000h,067h,030h,000h,000h,037h,098h,000h,000h,013h,0cch,000h,000h,019h	; 9f9c  `..g0..7........
	defb 0e6h,000h,000h,00dh,0f3h,000h,000h,004h,0f9h,080h,000h,006h,07ch,0c0h,000h,003h	; 9fac  ............|...
	defb 07eh,060h,000h,001h,03fh,030h,000h,001h,09fh,098h,000h,000h,0dfh,0cch,000h,000h	; 9fbc  ~`..?0..........
	defb 04fh,0e6h,046h,047h,047h,047h,046h,046h,047h,047h,046h,046h,046h,046h,046h,046h	; 9fcc  O.FGGGFFGGFFFFFF
	defb 046h,046h	; 9fdc

; ----------------------------------------------------------------------
; DATOS dibujo_122: El dibujo 122: 3 de ancho por 1 de alto en caracteres, 24
;   bytes de dibujo y un color para todo (bit 7)
;   0x9fde..0x9ff9  (27 bytes)
DATA_dibujo_122:
	defb 001h,003h,000h,000h,000h,00fh,0ffh,0c0h,008h,000h,040h,00bh,0ffh,060h,00bh,0ffh	; 9fde  ..........@..`..
	defb 020h,00bh,07fh,0b0h,00bh,03fh,090h,00bh,03dh,0d8h,0c5h	; 9fee   ....?..=..

; ----------------------------------------------------------------------
; DATOS dibujo_123: El dibujo 123: 15 de ancho por 8 de alto en caracteres,
;   960 bytes de dibujo y 120 de color
;   0x9ff9..0xa433  (1082 bytes)
DATA_dibujo_123:
	defb 008h,00fh,067h,0f3h,000h,000h,000h,00bh,03ch,0c8h,000h,000h,000h,000h,010h,000h	; 9ff9  ..g.....<.......
	defb 000h,037h,0f9h,080h,000h,000h,00bh,03ch,0ech,000h,000h,000h,000h,018h,000h,000h	; a009  .7.....<........
	defb 013h,0fch,0c0h,000h,000h,00bh,03ch,0e4h,000h,000h,000h,000h,018h,000h,000h,019h	; a019  ......<.........
	defb 0feh,060h,000h,000h,00bh,03ch,0f6h,000h,000h,000h,000h,01ah,000h,000h,00dh,0ffh	; a029  .`...<..........
	defb 030h,000h,000h,00bh,03ch,0f2h,000h,000h,000h,000h,01ah,000h,000h,004h,0ffh,098h	; a039  0...<...........
	defb 000h,000h,00bh,03ch,0fbh,000h,000h,000h,000h,01ah,000h,000h,006h,07fh,0cch,000h	; a049  ...<............
	defb 000h,00bh,03ch,0f9h,000h,000h,000h,000h,01ah,000h,000h,003h,07fh,0e6h,000h,000h	; a059  ..<.............
	defb 01bh,038h,0edh,080h,000h,000h,000h,01ah,000h,000h,001h,03fh,0f3h,000h,000h,013h	; a069  .8.........?....
	defb 038h,0ech,080h,000h,000h,000h,01ah,000h,000h,001h,09fh,0f9h,080h,000h,016h,039h	; a079  8..............9
	defb 0e6h,0c0h,000h,000h,000h,01ah,000h,000h,000h,0dfh,0fch,0c0h,000h,016h,039h,0e6h	; a089  ..............9.
	defb 040h,000h,084h,021h,01ah,000h,000h,000h,04fh,0feh,060h,000h,016h,079h,0e7h,060h	; a099  @..!....O.`..y.`
	defb 001h,08ch,063h,01ah,000h,000h,000h,067h,0ffh,030h,000h,016h,079h,0e7h,020h,001h	; a0a9  ..c....g.0..y. .
	defb 08ch,063h,01ah,000h,000h,000h,037h,0ffh,098h,000h,016h,079h,0e3h,0b0h,001h,08ch	; a0b9  .c....7....y....
	defb 063h,01ah,000h,000h,000h,013h,0ffh,0cch,000h,016h,079h,0e3h,090h,001h,08ch,063h	; a0c9  c.........y....c
	defb 01ah,000h,000h,000h,019h,0ffh,0e6h,000h,016h,079h,0f3h,0d8h,001h,08ch,063h,01ah	; a0d9  .........y....c.
	defb 000h,000h,000h,00dh,0ffh,0f3h,000h,016h,079h,0f3h,0c8h,002h,052h,094h,09ah,000h	; a0e9  ........y...R...
	defb 000h,000h,004h,0ffh,0f9h,080h,017h,07bh,0f7h,0ech,003h,0deh,0f7h,080h,000h,000h	; a0f9  .......{........
	defb 000h,006h,07fh,0fch,0c0h,017h,0ffh,0ffh,0ech,003h,0deh,0f7h,0bdh,000h,000h,000h	; a109  ................
	defb 003h,07fh,0feh,060h,010h,000h,000h,00eh,003h,0deh,0f7h,0bdh,080h,000h,000h,001h	; a119  ...`............
	defb 03fh,0ffh,030h,03fh,0ffh,0ffh,0feh,018h,000h,000h,03dh,080h,000h,000h,001h,09fh	; a129  ?.0?......=.....
	defb 0ffh,098h,03fh,0ffh,0ffh,0ffh,01bh,0ffh,0ffh,0bdh,080h,000h,000h,000h,0dfh,0ffh	; a139  ..?.............
	defb 0cch,000h,008h,004h,000h,01bh,0ffh,0ffh,0bdh,080h,000h,000h,000h,04fh,0ffh,0e6h	; a149  .............O..
	defb 03fh,0ebh,0f5h,0ffh,01bh,0ffh,0ffh,0bdh,000h,000h,000h,000h,060h,000h,006h,000h	; a159  ?...........`...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,037h,0ffh,0f6h,0ffh,0ffh	; a169  ...........7....
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; a179  ................
	defb 0ffh,0ffh,0ffh,07fh,0ffh,080h,000h,000h,000h,01fh,0ffh,0feh,0f1h,011h,08eh,000h	; a189  ................
	defb 000h,041h,040h,000h,000h,000h,000h,000h,010h,000h,002h,0f1h,011h,0aeh,000h,000h	; a199  .A@.............
	defb 05dh,07fh,0ffh,0c0h,000h,000h,000h,012h,0aah,0aah,0fbh,0bbh,0afh,0ffh,0ffh,0d5h	; a1a9  ]...............
	defb 000h,000h,000h,000h,000h,000h,015h,055h,052h,0fbh,0bbh,0afh,0ffh,0ffh,0d5h,07fh	; a1b9  .......UR.......
	defb 0ffh,0e0h,000h,000h,000h,012h,0aah,0aah,0e0h,000h,0aeh,000h,000h,055h,000h,000h	; a1c9  .............U..
	defb 000h,000h,000h,000h,015h,055h,052h,0eah,0aah,0aeh,0ffh,0ffh,055h,07fh,0ffh,0f0h	; a1d9  .....UR.....U...
	defb 000h,000h,000h,012h,0aah,0aah,0e5h,054h,0aeh,092h,049h,055h,000h,000h,000h,000h	; a1e9  .......T..IU....
	defb 000h,000h,015h,055h,052h,0eah,0aah,0aeh,092h,049h,055h,07fh,0ffh,0f0h,000h,000h	; a1f9  ...UR....IU.....
	defb 000h,012h,0aah,0aah,0e0h,000h,0aeh,0ffh,0ffh,055h,000h,000h,000h,000h,000h,000h	; a209  .........U......
	defb 015h,055h,052h,0ffh,0ffh,0aeh,092h,049h,055h,07fh,0ffh,0f0h,000h,000h,000h,010h	; a219  .UR....IU.......
	defb 000h,002h,0e0h,000h,02eh,09eh,079h,055h,000h,000h,000h,000h,000h,000h,01fh,0ffh	; a229  ......yU........
	defb 0feh,0efh,0ffh,0eeh,0c0h,003h,055h,07fh,0ffh,0f0h,000h,000h,000h,000h,000h,000h	; a239  ......U.........
	defb 0e0h,000h,00eh,0ffh,0ffh,05dh,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh	; a249  .....]..........
	defb 0ffh,0feh,000h,000h,041h,07fh,0ffh,0f0h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh	; a259  ....A......?....
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a269  ................
	defb 000h,000h,000h,07fh,0ffh,0e0h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a279  ................
	defb 0aah,0abh,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a289  ................
	defb 0abh,07fh,0ffh,0c0h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh	; a299  ................
	defb 000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,07fh	; a2a9  ................
	defb 0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2b9  ................
	defb 000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c9  ................
	defb 0e0h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h	; a2d9  ...............8
	defb 00ch,07fh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,07fh,08ch,019h	; a2e9  ................
	defb 087h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,078h,066h,012h,001h	; a2f9  ............xf..
	defb 0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e5h,060h,012h,036h,001h,0fch	; a309  ...........`.6..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,060h,01bh,024h,030h,0ffh,0ffh	; a319  ..........`.$0..
	defb 0fdh,0bfh,0fdh,0bfh,0fdh,0bfh,0fdh,0bfh,0fdh,043h,009h,02ch,078h,0c0h,0fch,03ch	; a329  .........C.,x..<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,047h,08dh,02ch,078h,0deh,0f8h,01dh,0b8h	; a339  <<<<<<<<G.,x....
	defb 01dh,0b8h,01dh,0b8h,01dh,0b8h,01dh,047h,08dh,024h,030h,0c0h,0f1h,08dh,0b1h,08dh	; a349  .......G.$0.....
	defb 0b1h,08dh,0b1h,08dh,0b1h,08dh,043h,009h,036h,001h,0deh,0f3h,0cdh,0b3h,0cdh,0b3h	; a359  ......C.6.......
	defb 0cdh,0b3h,0cdh,0b3h,0cdh,060h,01bh,012h,001h,0deh,0f1h,08dh,0b1h,08dh,0b1h,08dh	; a369  .....`..........
	defb 0b1h,08dh,0b1h,08dh,060h,012h,019h,087h,0c0h,0f8h,01dh,0b8h,01dh,0b8h,01dh,0b8h	; a379  ....`...........
	defb 01dh,0b8h,01dh,078h,066h,00ch,07fh,0deh,0fch,03dh,0bch,03dh,0bch,03dh,0bch,03dh	; a389  ...xf....=.=.=.=
	defb 0bch,03dh,07fh,08ch,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a399  .=..............
	defb 000h,000h,038h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a9  ..8.............
	defb 0ffh,0e0h,046h,046h,046h,046h,047h,045h,045h,045h,045h,047h,047h,047h,044h,047h	; a3b9  ..FFFFGEEEEGGGDG
	defb 047h,046h,046h,046h,046h,046h,045h,045h,045h,045h,044h,044h,044h,044h,044h,044h	; a3c9  GFFFFFEEEEDDDDDD
	defb 046h,046h,046h,046h,046h,045h,045h,045h,045h,044h,044h,044h,044h,044h,044h,046h	; a3d9  FFFFFEEEEDDDDDDF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,043h,043h,043h,044h,046h,046h	; a3e9  FFFFFFFFFFCCCDFF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,043h,043h,043h,044h,046h,046h,046h	; a3f9  FFFFFFFFFCCCDFFF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,043h,043h,043h,044h,044h,044h,044h,044h	; a409  FFFFFFFFCCCDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a419  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a429  DDDDDDDDDD

; ----------------------------------------------------------------------
; DATOS dibujo_124: El dibujo 124 (en el marcador: objeto 0): 2 de ancho por 3
;   de alto en caracteres, 48 bytes de dibujo y 6 de color
;   0xa433..0xa46b  (56 bytes)
DATA_dibujo_124:
	defb 003h,002h,000h,000h,000h,000h,026h,000h,026h,000h,026h,0aah,000h,082h,026h,082h	; a433  ......&.&.&...&.
	defb 062h,0c2h,0c2h,062h,08bh,032h,09dh,09eh,09eh,0c0h,09fh,07ch,080h,006h,09fh,0fah	; a443  b..b.2.....|....
	defb 080h,01ah,095h,05ah,095h,05ah,095h,05ah,095h,05ah,080h,01ah,09fh,0fah,0c0h,006h	; a453  ...Z.Z.Z.Z......
	defb 067h,0fch,003h,043h,003h,043h,003h,043h	; a463  g..C.C.C

; ----------------------------------------------------------------------
; DATOS dibujo_125: El dibujo 125 (en el marcador: objeto 1): 3 de ancho por 2
;   de alto en caracteres, 48 bytes de dibujo y 6 de color
;   0xa46b..0xa4a3  (56 bytes)
DATA_dibujo_125:
	defb 002h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,0ffh,0f0h,01dh,0cfh	; a46b  ................
	defb 0c8h,032h,0c8h,04ch,032h,0e0h,01ch,061h,064h,09eh,061h,070h,03eh,061h,071h,01eh	; a47b  .2.L2..ad.ap>aq.
	defb 0c0h,0a4h,04fh,0c0h,0a4h,04fh,0c0h,0bfh,0ffh,0c0h,080h,000h,0c0h,0b7h,0fbh,0ffh	; a48b  ..O..O..........
	defb 0b7h,0fbh,002h,042h,042h,002h,042h,042h	; a49b  ...BB.BB

; ----------------------------------------------------------------------
; DATOS dibujo_126: El dibujo 126 (en el marcador: objeto 2): 2 de ancho por 2
;   de alto en caracteres, 32 bytes de dibujo y 4 de color
;   0xa4a3..0xa4c9  (38 bytes)
DATA_dibujo_126:
	defb 002h,002h,0dfh,0fbh,080h,0fdh,03eh,0feh,0beh,0ffh,080h,0ffh,0ffh,0ffh,0feh,07fh	; a4a3  ......>.........
	defb 0fch,03fh,0fch,035h,0feh,075h,0ffh,0f5h,0ffh,0f5h,0feh,07fh,07eh,07eh,0beh,07dh	; a4b3  .?.5.u......~~.}
	defb 0deh,07bh,047h,007h,047h,007h	; a4c3

; ----------------------------------------------------------------------
; DATOS dibujo_127: El dibujo 127 (en el marcador: objeto 3): 2 de ancho por 3
;   de alto en caracteres, 48 bytes de dibujo y 6 de color
;   0xa4c9..0xa501  (56 bytes)
DATA_dibujo_127:
	defb 003h,002h,000h,000h,000h,040h,000h,020h,008h,010h,010h,008h,020h,004h,040h,002h	; a4c9  .....@. .... .@.
	defb 000h,000h,07fh,0feh,088h,091h,0bah,0b5h,0bah,0b5h,0a8h,091h,0aah,0d5h,08ah,095h	; a4d9  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,0f0h,00fh,0ffh,0ffh,0f0h,00fh,0ffh,0ffh,0f0h,00fh	; a4e9  ................
	defb 07fh,0feh,046h,006h,045h,005h,042h,002h	; a4f9  ..F.E.B.

; ----------------------------------------------------------------------
; DATOS dibujo_128: El dibujo 128 (en el marcador: objeto 4): 3 de ancho por 2
;   de alto en caracteres, 48 bytes de dibujo y 6 de color
;   0xa501..0xa539  (56 bytes)
DATA_dibujo_128:
	defb 002h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03eh,000h	; a501  ..............>.
	defb 03eh,07fh,000h,07fh,007h,080h,0f0h,003h,07fh,060h,003h,07fh,060h,003h,07fh,060h	; a511  >........`..`..`
	defb 007h,080h,0f0h,07fh,000h,07fh,03eh,000h,03eh,000h,000h,000h,000h,000h,000h,000h	; a521  ......>.>.......
	defb 000h,000h,044h,044h,044h,004h,004h,004h	; a531  ..DDD...

; ----------------------------------------------------------------------
; DATOS dibujo_129: El dibujo 129 (en el marcador: objeto 5): 3 de ancho por 2
;   de alto en caracteres, 48 bytes de dibujo y un color para todo (bit 7)
;   0xa539..0xa56c  (51 bytes)
DATA_dibujo_129:
	defb 002h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,000h,000h	; a539  .............x..
	defb 0fch,000h,001h,0ceh,000h,001h,086h,07fh,0fbh,003h,0d5h,05bh,003h,0aah,0abh,003h	; a549  ...........[....
	defb 000h,001h,086h,0f6h,0d9h,0ceh,0f0h,000h,0fch,090h,000h,078h,090h,000h,000h,000h	; a559  ...........x....
	defb 000h,000h,0c5h	; a569

; ----------------------------------------------------------------------
; DATOS dibujo_130: El dibujo 130 (en el marcador: objeto 6): 3 de ancho por 3
;   de alto en caracteres, 72 bytes de dibujo y 9 de color
;   0xa56c..0xa5bf  (83 bytes)
DATA_dibujo_130:
	defb 003h,003h,000h,010h,000h,000h,038h,000h,004h,07ch,040h,018h,038h,00ch,010h,010h	; a56c  ......8..|@.8...
	defb 004h,001h,040h,060h,000h,04ch,060h,020h,0c0h,000h,008h,009h,008h,01ch,001h,018h	; a57c  ..@`.L` ........
	defb 03eh,040h,000h,01ch,0e2h,000h,008h,046h,024h,020h,000h,00eh,006h,040h,004h,000h	; a58c  >@.....F$ ...@..
	defb 050h,080h,011h,040h,020h,003h,000h,070h,000h,018h,0f8h,001h,018h,070h,019h,01ah	; a59c  P..@ ..p.....p..
	defb 022h,000h,002h,006h,004h,040h,044h,000h,000h,000h,046h,045h,044h,043h,047h,045h	; a5ac  "....@D...FEDCGE
	defb 044h,046h,042h	; a5bc

; ----------------------------------------------------------------------
; DATOS dibujo_131: El dibujo 131 (en el marcador: objeto 7): 3 de ancho por 3
;   de alto en caracteres, 72 bytes de dibujo y 9 de color
;   0xa5bf..0xa612  (83 bytes)
DATA_dibujo_131:
	defb 003h,003h,000h,010h,000h,000h,034h,000h,000h,034h,000h,01fh,030h,0f8h,01fh,0b3h	; a5bf  ......4..4..0...
	defb 0f8h,000h,0b2h,000h,01eh,030h,0f8h,000h,034h,001h,000h,034h,005h,000h,000h,015h	; a5cf  .....0..4..4....
	defb 03fh,0ffh,0d5h,07fh,0ffh,0d5h,070h,000h,005h,060h,000h,001h,067h,0ffh,0d0h,064h	; a5df  ?.....p..`..g..d
	defb 000h,014h,064h,000h,005h,000h,000h,001h,064h,000h,000h,0e6h,000h,000h,0e6h,000h	; a5ef  ..d.....d.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,045h,045h,045h,045h,045h,005h	; a5ff  ..........EEEEE.
	defb 045h,045h,005h	; a60f

; ----------------------------------------------------------------------
; DATOS dibujo_132: El dibujo 132 (en el marcador: objeto 8): 2 de ancho por 3
;   de alto en caracteres, 48 bytes de dibujo y un color para todo (bit 7)
;   0xa612..0xa645  (51 bytes)
DATA_dibujo_132:
	defb 003h,002h,018h,0feh,018h,0e0h,018h,0f8h,018h,000h,018h,080h,018h,000h,018h,0e0h	; a612  ................
	defb 018h,0fch,018h,0f0h,018h,0f8h,018h,080h,018h,0c0h,018h,000h,018h,0e0h,018h,0fch	; a622  ................
	defb 018h,0f8h,018h,080h,018h,0e0h,018h,0c0h,018h,0f8h,018h,0f0h,000h,000h,018h,0f8h	; a632  ................
	defb 018h,0feh,0c4h	; a642

; ----------------------------------------------------------------------
; DATOS dibujo_133: El dibujo 133 (en el marcador: objeto 9): 3 de ancho por 2
;   de alto en caracteres, 48 bytes de dibujo y 6 de color
;   0xa645..0xa67d  (56 bytes)
DATA_dibujo_133:
	defb 002h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,0ffh,0f8h,01fh,07fh	; a645  ................
	defb 0fch,003h,045h,044h,0fbh,06ch,06ch,000h,000h,000h,01bh,0bfh,0feh,007h,0dfh,0ffh	; a655  ..ED.ll.........
	defb 000h,0d1h,051h,0feh,0dbh,01bh,000h,0dbh,05bh,007h,0dfh,0ffh,003h,0bfh,0feh,000h	; a665  ..Q.....[.......
	defb 000h,000h,002h,002h,002h,042h,042h,042h	; a675  .....BBB

; ----------------------------------------------------------------------
; DATOS dibujo_134: El dibujo 134 (en el marcador: objeto 10): 2 de ancho por
;   2 de alto en caracteres, 32 bytes de dibujo y 4 de color
;   0xa67d..0xa6a3  (38 bytes)
DATA_dibujo_134:
	defb 002h,002h,00fh,0f0h,018h,018h,03eh,00ch,07fh,0c6h,0fch,023h,0f8h,011h,0f0h,009h	; a67d  ......>....#....
	defb 0f0h,009h,0f0h,009h,0f0h,009h,0f8h,019h,0fch,033h,07fh,0e6h,03fh,08ch,01fh,0f8h	; a68d  .........3..?...
	defb 00fh,0f0h,045h,005h,045h,005h	; a69d

; ----------------------------------------------------------------------
; DATOS dibujo_135: El dibujo 135 (en el marcador: objeto 11): 2 de ancho por
;   3 de alto en caracteres, 48 bytes de dibujo y 6 de color
;   0xa6a3..0xa6db  (56 bytes)
DATA_dibujo_135:
	defb 003h,002h,00fh,0f0h,030h,00ch,0c0h,003h,0c0h,003h,030h,00ch,0cfh,0f3h,0f0h,00fh	; a6a3  ....0.....0.....
	defb 0ffh,0f3h,07fh,0e2h,07fh,0e6h,03fh,0c4h,03fh,0cch,01fh,088h,01fh,018h,00fh,030h	; a6b3  ......?.?......0
	defb 007h,060h,003h,0c0h,001h,080h,001h,080h,001h,080h,001h,080h,001h,080h,001h,080h	; a6c3  .`..............
	defb 001h,080h,043h,003h,043h,003h,043h,003h	; a6d3  ..C.C.C.

; ----------------------------------------------------------------------
; DATOS dibujo_136: El dibujo 136 (en el marcador: objeto 12): 3 de ancho por
;   2 de alto en caracteres, 48 bytes de dibujo y 6 de color
;   0xa6db..0xa713  (56 bytes)
DATA_dibujo_136:
	defb 002h,003h,030h,023h,0c0h,070h,067h,0e0h,0e0h,0e6h,000h,0c8h,000h,030h,01dh,0d4h	; a6db  ..0#.pg......0..
	defb 030h,00dh,0aah,000h,005h,0d5h,030h,001h,0abh,070h,003h,0d5h,060h,003h,0abh,040h	; a6eb  0.....0..p..`..@
	defb 003h,0d5h,000h,003h,0abh,000h,003h,0d5h,000h,003h,0abh,000h,001h,0d6h,000h,000h	; a6fb  ................
	defb 0ach,000h,044h,004h,004h,044h,004h,004h	; a70b  ..D..D..

; ----------------------------------------------------------------------
; DATOS dibujo_137: El dibujo 137 (en el marcador: objeto 13): 3 de ancho por
;   2 de alto en caracteres, 48 bytes de dibujo y un color para todo (bit 7)
;   0xa713..0xa746  (51 bytes)
DATA_dibujo_137:
	defb 002h,003h,07fh,0ffh,0feh,09ch,000h,079h,0cch,000h,073h,0e7h,0ffh,0e7h,0f3h,083h	; a713  .......y..s.....
	defb 0cfh,0f9h,0ffh,09fh,0fch,0e3h,03fh,0feh,07eh,07fh,0ffh,018h,0ffh,0fch,0c3h,03fh	; a723  ......?.~......?
	defb 0f9h,0ffh,09fh,0f3h,0ffh,0cfh,0e7h,0ffh,0e7h,0cfh,0ffh,0f3h,09fh,0ffh,0f9h,07fh	; a733  ................
	defb 0ffh,0feh,0c7h	; a743

; ----------------------------------------------------------------------
; DATOS dibujo_138: El dibujo 138 (en el marcador: objeto 14): 2 de ancho por
;   2 de alto en caracteres, 32 bytes de dibujo y un color para todo (bit 7)
;   0xa746..0xa769  (35 bytes)
DATA_dibujo_138:
	defb 002h,002h,000h,000h,06fh,0c6h,000h,000h,05fh,0e2h,05fh,0e2h,05fh,0e2h,02fh,0c4h	; a746  ....o..._._._./.
	defb 02fh,0c4h,02fh,0c4h,02fh,084h,017h,088h,017h,088h,017h,088h,000h,000h,00bh,010h	; a756  /././...........
	defb 00bh,010h,0c5h	; a766

; ----------------------------------------------------------------------
; DATOS dibujo_139: El dibujo 139 (en el marcador: objeto 15): 1 de ancho por
;   3 de alto en caracteres, 24 bytes de dibujo y un color para todo (bit 7)
;   0xa769..0xa784  (27 bytes)
DATA_dibujo_139:
	defb 003h,001h,01ch,01ch,000h,014h,014h,014h,014h,014h,014h,032h,079h,07dh,07dh,03ch	; a769  ...........2y}}<
	defb 041h,07fh,067h,06bh,06bh,067h,03eh,041h,07dh,07dh,0c4h	; a779  A.gkkg>A}}.

; ----------------------------------------------------------------------
; DATOS dibujo_140: El dibujo 140 (en el marcador: objeto 16): 3 de ancho por
;   3 de alto en caracteres, 72 bytes de dibujo y un color para todo (bit 7)
;   0xa784..0xa7cf  (75 bytes)
DATA_dibujo_140:
	defb 003h,003h,000h,002h,000h,000h,01bh,000h,001h,0dbh,000h,002h,04ah,000h,005h,0a0h	; a784  ............J...
	defb 000h,005h,0bch,000h,006h,062h,000h,007h,0cah,000h,033h,08ah,000h,079h,0fch,000h	; a794  .....b....3..y..
	defb 040h,000h,000h,012h,0e0h,000h,012h,070h,000h,005h,0b0h,000h,035h,080h,000h,006h	; a7a4  @......p....5...
	defb 060h,000h,056h,0fbh,000h,056h,07ah,000h,000h,000h,000h,072h,0ech,00ch,072h,0fbh	; a7b4  `.V..Vz....r..r.
	defb 0dch,031h,004h,014h,000h,0fbh,0ech,000h,000h,000h,0c6h	; a7c4  .1.........

; ----------------------------------------------------------------------
; DATOS dibujo_141: El dibujo 141 (en el marcador: objeto 17): 2 de ancho por
;   3 de alto en caracteres, 48 bytes de dibujo y un color para todo (bit 7)
;   0xa7cf..0xa802  (51 bytes)
DATA_dibujo_141:
	defb 003h,002h,000h,000h,000h,000h,000h,000h,000h,080h,000h,080h,000h,080h,001h,0c0h	; a7cf  ................
	defb 001h,0c0h,003h,0e0h,002h,0e0h,006h,0f0h,005h,0f0h,00dh,0f8h,00dh,0f8h,01bh,0fch	; a7df  ................
	defb 01bh,0fch,01bh,0fch,01bh,0fch,00dh,0f8h,00dh,0f8h,007h,0f0h,001h,0c0h,000h,000h	; a7ef  ................
	defb 000h,000h,0c5h	; a7ff

; ----------------------------------------------------------------------
; DATOS dibujo_142: El dibujo 142 (en el marcador: objeto 18): 5 de ancho por
;   3 de alto en caracteres, 120 bytes de dibujo y 15 de color
;   0xa802..0xa88b  (137 bytes)
DATA_dibujo_142:
	defb 003h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0ffh,0ffh,0ffh	; a802  ............?...
	defb 0ffh,030h,000h,000h,000h,003h,037h,0ffh,0ffh,0ffh,0fbh,037h,0ffh,0ffh,0ffh,0fbh	; a812  .0....7....7....
	defb 030h,000h,000h,000h,003h,03fh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; a822  0....?..........
	defb 01fh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,080h,000h,000h,000h,007h	; a832  ................
	defb 000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a842  ................
	defb 000h,000h,03fh,0feh,0ffh,07fh,0ffh,03fh,0feh,0ffh,07fh,0ffh,03fh,0feh,0ffh,07fh	; a852  ..?....?....?...
	defb 0ffh,03fh,0feh,0ffh,07fh,0ffh,03fh,0feh,0ffh,07fh,0ffh,03fh,0feh,0ffh,07fh,0ffh	; a862  .?....?....?....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,043h,043h,043h,043h,043h,045h	; a872  ..........CCCCCE
	defb 045h,045h,044h,043h,042h,042h,046h,044h,044h	; a882  EEDCBBFDD
