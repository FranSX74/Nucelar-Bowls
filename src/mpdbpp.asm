; ==========================================================================
; NUCLEAR BOWLS - MSX - MPDBPP: las salas y el juego (en 0xA88B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a88b


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lc426h:	equ 0x0c426
ld736h:	equ 0x0d736

; ----------------------------------------------------------------------
; DATOS perdido: El primer byte de MPDBPP: el lddr de NB4 (0xF9A0) no lo copia
;   y aqui queda el que dejo el BLOAD (el byte 0x208B del fichero)
;   0xa88b..0xa88c  (1 bytes)
DATA_perdido:
	defb 0e6h	; a88b

; ----------------------------------------------------------------------
; DATOS sala_0: La sala 0: 2 dibujos y 2 objetos; vecinas 0/0/0/0 (izquierda,
;   derecha, arriba, abajo; 0 = ninguna)
;   0xa88c..0xa89e  (18 bytes)
DATA_sala_0:
	defb 051h,0bbh,027h,08bh,0efh,026h,03dh,036h,09ch,059h,012h,0c0h,03fh,059h,012h,0d0h	; a88c  Q.'..&=6.Y..?Y..
	defb 03fh,0ffh	; a89c

; ----------------------------------------------------------------------
; DATOS sala_1: La sala 1: 23 dibujos y 3 objetos; vecinas 0/2/0/6 (izquierda,
;   derecha, arriba, abajo; 0 = ninguna)
;   0xa89e..0xa8fe  (96 bytes)
DATA_sala_1:
	defb 0f9h,030h,020h,000h,000h,0edh,050h,06dh,0e3h,080h,0e3h,036h,048h,000h,0a0h,06eh	; a89e  .0 ...Pm...6H..n
	defb 013h,0d3h,046h,06ah,084h,04ch,06ah,0c4h,071h,069h,004h,0c6h,042h,067h,001h,0c6h	; a8ae  ..Fj.Lj.qi..Bg..
	defb 042h,068h,001h,0c0h,042h,066h,000h,089h,042h,065h,000h,0d8h,042h,05dh,005h,0deh	; a8be  Bh..Bf..Be..B]..
	defb 046h,06fh,012h,0d3h,0aeh,06fh,012h,0d9h,0b6h,058h,02bh,02ch,059h,02ch,06ch,033h	; a8ce  Fo...o...X+,Y,l3
	defb 006h,004h,05bh,00bh,003h,05ch,00ch,0c3h,044h,06bh,043h,026h,06bh,0c3h,031h,06bh	; a8de  ..[..\..DkC&k.1k
	defb 042h,006h,06bh,0c2h,029h,06bh,021h,02eh,05eh,0c5h,0e0h,06ch,012h,093h,046h,0ffh	; a8ee  B.k.)k!.^..l..F.

; ----------------------------------------------------------------------
; DATOS sala_2: La sala 2: 27 dibujos y 2 objetos; vecinas 1/3/0/7 (izquierda,
;   derecha, arriba, abajo; 0 = ninguna)
;   0xa8fe..0xa95d  (95 bytes)
DATA_sala_2:
	defb 0f7h,000h,000h,000h,000h,0edh,050h,01eh,0e9h,080h,06bh,0e3h,02ah,05eh,0ech,0ddh	; a8fe  ......P...k.*^..
	defb 06ch,012h,052h,06fh,012h,0cah,0beh,01bh,012h,0c8h,08eh,06fh,012h,0c0h,0beh,06ah	; a90e  l.Ro.......o...j
	defb 0e4h,064h,017h,013h,052h,004h,010h,019h,056h,005h,054h,05bh,00bh,018h,05ch,00ch	; a91e  .d..R...V.T[..\.
	defb 057h,05dh,005h,040h,05fh,00ch,052h,058h,00bh,020h,059h,00ch,060h,05eh,005h,05dh	; a92e  W].@_.RX. Y.`^.]
	defb 06bh,022h,008h,06bh,0e2h,02ah,06bh,023h,020h,06ah,064h,040h,069h,004h,054h,068h	; a93e  k".k.*k# jd@i.Th
	defb 001h,05ah,06bh,021h,028h,067h,001h,012h,066h,000h,008h,065h,000h,000h,0ffh	; a94e  .Zk!(g..f..e...

; ----------------------------------------------------------------------
; DATOS sala_3: La sala 3: 16 dibujos y 2 objetos; vecinas 2/4/0/8 (izquierda,
;   derecha, arriba, abajo; 0 = ninguna)
;   0xa95d..0xa9a7  (74 bytes)
DATA_sala_3:
	defb 0fah,000h,000h,001h,000h,00fh,012h,0dch,040h,00fh,012h,0d5h,040h,00fh,012h,0ceh	; a95d  ........@...@...
	defb 040h,00fh,012h,0c7h,040h,00fh,012h,0c0h,040h,03ch,009h,0ddh,040h,014h,00ch,041h	; a96d  @...@...@<..@..A
	defb 040h,00ch,080h,040h,040h,00eh,080h,040h,040h,010h,080h,040h,040h,004h,0c0h,040h	; a97d  @..@@..@@..@@..@
	defb 040h,002h,0c0h,040h,03ch,009h,0d5h,040h,03ch,009h,0ceh,040h,03ch,009h,0c7h,040h	; a98d  @..@<..@<..@<..@
	defb 040h,000h,0c0h,040h,0e3h,051h,018h,002h,01eh,0ffh	; a99d  @..@.Q....

; ----------------------------------------------------------------------
; DATOS sala_4: La sala 4: 8 dibujos y 2 objetos; vecinas 3/5/0/9 (izquierda,
;   derecha, arriba, abajo; 0 = ninguna)
;   0xa9a7..0xa9ca  (35 bytes)
DATA_sala_4:
	defb 0e6h,028h,042h,014h,080h,0e6h,07bh,098h,0c0h,0a5h,027h,00dh,050h,025h,010h,05ah	; a9a7  .(B...{...'.P%.Z
	defb 026h,00dh,057h,02ch,00fh,049h,025h,010h,044h,026h,00dh,047h,00fh,009h,040h,011h	; a9b7  &.W,.I%.D&.G..@.
	defb 0f2h,040h,0ffh	; a9c7

; ----------------------------------------------------------------------
; DATOS sala_5: La sala 5: 6 dibujos y 3 objetos; vecinas 4/0/0/10 (izquierda,
;   derecha, arriba, abajo; 0 = ninguna)
;   0xa9ca..0xa9ee  (36 bytes)
DATA_sala_5:
	defb 0ech,061h,047h,07fh,085h,0e6h,061h,070h,0a0h,0bfh,0e6h,040h,0dbh,0a8h,080h,045h	; a9ca  .aG...ap...@...E
	defb 012h,0d6h,024h,045h,012h,0c6h,03ch,027h,04dh,054h,026h,04dh,05ah,010h,00fh,049h	; a9da  ..$E..<'MT&MZ..I
	defb 040h,012h,040h,0ffh	; a9ea

; ----------------------------------------------------------------------
; DATOS sala_6: La sala 6: 22 dibujos y 2 objetos; vecinas 0/7/1/11
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xa9ee..0xaa40  (82 bytes)
DATA_sala_6:
	defb 0eeh,078h,08eh,06dh,081h,06fh,040h,075h,01bh,000h,054h,06eh,08fh,0c5h,06fh,00fh	; a9ee  .x.m.o@u..Tn..o.
	defb 0c3h,08eh,06fh,093h,046h,014h,009h,0cah,046h,06fh,02dh,048h,06fh,02ah,05eh,06fh	; a9fe  ..o.F...Fo-Ho*^o
	defb 009h,0cbh,086h,06fh,069h,06fh,018h,008h,053h,06eh,0e0h,0d3h,00dh,002h,016h,044h	; aa0e  ...oio..Sn.....D
	defb 0f2h,050h,001h,001h,043h,05eh,060h,0c0h,0ech,02ah,026h,06dh,084h,05eh,0e4h,0e0h	; aa1e  .P..C^`..*&m.^..
	defb 06ch,013h,00ah,06ch,00fh,005h,06dh,013h,085h,046h,06dh,00dh,00ah,06ch,009h,08ah	; aa2e  l..l..m..Fm..l..
	defb 046h,0ffh	; aa3e

; ----------------------------------------------------------------------
; DATOS sala_7: La sala 7: 18 dibujos y 3 objetos; vecinas 6/8/2/12
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaa40..0xaa8c  (76 bytes)
DATA_sala_7:
	defb 0f7h,000h,000h,000h,000h,0e5h,078h,07ah,0b9h,000h,0f0h,040h,06ah,030h,080h,06fh	; aa40  ......xz...@j0.o
	defb 000h,0c0h,09eh,06fh,000h,0c4h,0b6h,015h,000h,052h,06fh,02ah,040h,01bh,008h,0d1h	; aa50  ...o.....Ro*@...
	defb 086h,06ch,008h,052h,06eh,009h,052h,06dh,00ah,052h,06fh,0eah,062h,01bh,000h,0d1h	; aa60  .l.Rn.Rm.Ro.b...
	defb 086h,06fh,000h,0cbh,0aeh,013h,002h,005h,025h,009h,0d6h,006h,024h,00dh,05ah,05eh	; aa70  .o......%...$.Z^
	defb 060h,0ddh,05eh,0e4h,0fdh,023h,011h,057h,044h,012h,060h,0ffh	; aa80  `.^..#.WD.`.

; ----------------------------------------------------------------------
; DATOS sala_8: La sala 8: 25 dibujos y 2 objetos; vecinas 7/9/3/13
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaa8c..0xaae7  (91 bytes)
DATA_sala_8:
	defb 0e3h,03eh,078h,000h,098h,0e1h,050h,0a6h,0a0h,000h,02dh,008h,093h,08eh,02dh,026h	; aa8c  .>x...P...-...-&
	defb 013h,01eh,00eh,04ch,046h,000h,040h,046h,000h,047h,046h,000h,04eh,046h,000h,055h	; aa9c  ...LF.@F.GF.NF.U
	defb 046h,000h,05ch,00ah,00fh,054h,026h,00dh,052h,01fh,00ch,049h,06fh,004h,0c2h,08eh	; aaac  F.\..T&.R..Io...
	defb 06ch,004h,004h,014h,004h,044h,06fh,008h,0c5h,08eh,06eh,0c8h,0c7h,06dh,00fh,047h	; aabc  l....Do...n..m.G
	defb 06fh,00fh,0c6h,086h,020h,00dh,042h,040h,002h,0e0h,002h,012h,05eh,002h,072h,062h	; aacc  o... .B@....^.rb
	defb 06ch,004h,004h,06ch,008h,007h,06dh,008h,084h,046h,0ffh	; aadc  l..l..m..F.

; ----------------------------------------------------------------------
; DATOS sala_9: La sala 9: 9 dibujos y 3 objetos; vecinas 8/10/4/14
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaae7..0xab12  (43 bytes)
DATA_sala_9:
	defb 0fah,070h,068h,002h,000h,0e1h,02fh,0bbh,0e9h,090h,0ech,05ah,02eh,055h,084h,00eh	; aae7  .ph.../....Z.U..
	defb 00fh,055h,00ch,002h,012h,00ch,002h,043h,03dh,0e0h,060h,03fh,0e2h,0deh,047h,012h	; aaf7  .U.....C=.`?..G.
	defb 05ch,029h,00ch,04fh,003h,04eh,044h,047h,0b2h,040h,0ffh	; ab07  \).O.NDG.@.

; ----------------------------------------------------------------------
; DATOS sala_10: La sala 10: 12 dibujos y 3 objetos; vecinas 9/0/5/15
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xab12..0xab48  (54 bytes)
DATA_sala_10:
	defb 0f2h,07ah,060h,080h,0a0h,0f2h,07ah,050h,080h,0a0h,0e3h,036h,0a0h,000h,0aah,00eh	; ab12  .z`...zP...6....
	defb 00bh,057h,059h,029h,04fh,059h,06ah,042h,04ch,060h,066h,059h,026h,042h,031h,00eh	; ab22  .WY)OYjBL`fY&B1.
	defb 0dch,007h,001h,003h,0dbh,044h,03ah,052h,058h,03ah,032h,04fh,03ah,032h,046h,059h	; ab32  .....D:RX:2O:2FY
	defb 020h,0e0h,04fh,080h,0deh,0ffh	; ab42

; ----------------------------------------------------------------------
; DATOS sala_11: La sala 11: 18 dibujos y 2 objetos; vecinas 0/12/6/19
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xab48..0xab8c  (68 bytes)
DATA_sala_11:
	defb 0f2h,04ah,078h,081h,09bh,0f2h,048h,04eh,0b0h,080h,05eh,060h,0c0h,014h,004h,04bh	; ab48  .Jx...HN..^`...K
	defb 06fh,028h,04ch,06ch,004h,00bh,06dh,004h,08ah,046h,06dh,008h,08bh,046h,015h,000h	; ab58  o(Ll..m..Fm..F..
	defb 0cah,046h,02ch,02bh,05ah,053h,04eh,05ah,053h,030h,05bh,040h,0c6h,052h,03dh,0e0h	; ab68  .F,+ZSNZS0[@.R=.
	defb 050h,054h,00fh,053h,00eh,00ch,04eh,001h,002h,043h,028h,00ch,044h,060h,0f2h,043h	; ab78  PT.S..N..C(.D`.C
	defb 05eh,0e4h,0e0h,0ffh	; ab88

; ----------------------------------------------------------------------
; DATOS sala_12: La sala 12: 11 dibujos y 5 objetos; vecinas 11/13/7/20
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xab8c..0xabc7  (59 bytes)
DATA_sala_12:
	defb 0fah,070h,050h,0c4h,000h,0f7h,000h,000h,000h,000h,0f1h,078h,056h,09ah,080h,0e4h	; ab8c  .pP........xV...
	defb 020h,0cah,0a0h,080h,0ebh,018h,06ah,02fh,080h,075h,00bh,042h,040h,048h,0d0h,040h	; ab9c   .....j/.u.B@H.@
	defb 008h,04eh,040h,0e6h,040h,03dh,000h,060h,03dh,040h,057h,003h,02ah,056h,003h,04eh	; abac  .N@.@=.`=@W.*V.N
	defb 054h,060h,0f2h,040h,05eh,060h,0ddh,05eh,0e4h,0fdh,0ffh	; abbc  T`.@^`.^...

; ----------------------------------------------------------------------
; DATOS sala_13: La sala 13: 13 dibujos y 1 objetos; vecinas 12/14/8/21
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xabc7..0xabf4  (45 bytes)
DATA_sala_13:
	defb 0f9h,058h,060h,002h,000h,001h,003h,002h,043h,060h,062h,004h,00bh,054h,033h,00bh	; abc7  .X`.....C`b..T3.
	defb 00ch,034h,006h,059h,026h,004h,05ch,03fh,0a0h,0deh,039h,029h,06ah,006h,009h,003h	; abd7  .4.Y&.\?..9)j...
	defb 02bh,00fh,047h,028h,00ch,042h,040h,000h,0e0h,012h,0f2h,040h,0ffh	; abe7  +.G(.B@....@.

; ----------------------------------------------------------------------
; DATOS sala_14: La sala 14: 15 dibujos y 4 objetos; vecinas 13/15/9/22
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xabf4..0xac36  (66 bytes)
DATA_sala_14:
	defb 0e1h,030h,0a2h,0b7h,005h,0edh,080h,08ah,0cch,080h,0edh,080h,0bah,0d8h,080h,0f5h	; abf4  .0..............
	defb 028h,038h,000h,000h,004h,004h,003h,071h,00eh,01ah,00ah,00fh,049h,00ch,002h,048h	; ac04  (8.....q....I..H
	defb 03dh,000h,05ch,03dh,060h,060h,009h,00ch,04ah,011h,00ah,042h,03fh,082h,0c0h,031h	; ac14  =.\=``..J..B?..1
	defb 008h,057h,028h,006h,059h,039h,0cch,050h,052h,0c0h,0deh,002h,032h,040h,002h,092h	; ac24  .W(.Y9.PR...2@..
	defb 063h,0ffh	; ac34

; ----------------------------------------------------------------------
; DATOS sala_15: La sala 15: 17 dibujos y 3 objetos; vecinas 14/0/10/23
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xac36..0xac7b  (69 bytes)
DATA_sala_15:
	defb 0f5h,000h,020h,001h,000h,0edh,080h,037h,03fh,081h,0e2h,030h,0aah,09ch,080h,00dh	; ac36  .. ....7?..0....
	defb 002h,014h,004h,002h,00bh,001h,003h,0dbh,044h,071h,00eh,080h,044h,048h,020h,046h	; ac46  ........Dq..DH F
	defb 048h,020h,04fh,048h,040h,058h,030h,04fh,053h,026h,00dh,05ch,04fh,080h,0deh,011h	; ac56  H OH@X0OS&.\O...
	defb 012h,043h,011h,049h,04dh,00eh,00ah,048h,001h,006h,042h,02fh,00ch,042h,041h,0c0h	; ac66  .C.IM..H..B/.BA.
	defb 0c0h,011h,0b2h,046h,0ffh	; ac76

; ----------------------------------------------------------------------
; DATOS sala_16: La sala 16: 10 dibujos y 0 objetos; vecinas 0/17/0/25
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xac7b..0xac9a  (31 bytes)
DATA_sala_16:
	defb 013h,006h,011h,00ch,002h,053h,00ch,002h,046h,006h,00fh,009h,003h,04eh,051h,009h	; ac7b  .....S..F....NQ.
	defb 009h,045h,070h,00ch,044h,03fh,0e2h,0c0h,04ch,0e0h,060h,060h,0f2h,040h,0ffh	; ac8b  .Ep.D?..L.``.@.

; ----------------------------------------------------------------------
; DATOS sala_17: La sala 17: 12 dibujos y 2 objetos; vecinas 16/18/0/26
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xac9a..0xacca  (48 bytes)
DATA_sala_17:
	defb 0e1h,026h,028h,000h,094h,0e1h,04fh,0bah,025h,085h,02dh,007h,091h,08ch,02dh,025h	; ac9a  .&(...O.%.-...-%
	defb 011h,00ch,002h,04bh,00dh,007h,01ah,004h,004h,002h,054h,00fh,04dh,037h,010h,050h	; acaa  ...K......T.M7.P
	defb 02bh,00fh,045h,028h,00ch,048h,03dh,0e0h,060h,060h,012h,05ch,060h,0b2h,040h,0ffh	; acba  +.E(.H=.``.\`.@.

; ----------------------------------------------------------------------
; DATOS sala_18: La sala 18: 8 dibujos y 3 objetos; vecinas 17/19/0/27
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xacca..0xacf3  (41 bytes)
DATA_sala_18:
	defb 0efh,016h,0d3h,0b5h,090h,0efh,039h,0aah,0abh,0a1h,0efh,016h,016h,0bdh,09ah,055h	; acca  ......9........U
	defb 00ch,04dh,003h,00eh,058h,003h,02ah,0d5h,056h,00ah,0ceh,016h,028h,00ch,047h,010h	; acda  .M..X.*.V...(.G.
	defb 00fh,043h,039h,0e0h,060h,044h,0f2h,060h,0ffh	; acea  .C9.`D.`.

; ----------------------------------------------------------------------
; DATOS sala_19: La sala 19: 13 dibujos y 2 objetos; vecinas 18/20/11/28
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xacf3..0xad29  (54 bytes)
DATA_sala_19:
	defb 0e1h,078h,052h,0a3h,080h,0eah,079h,0a0h,002h,084h,01eh,00eh,04dh,00ch,002h,052h	; acf3  .xR...y.....M..R
	defb 013h,004h,002h,01fh,00ch,050h,02eh,007h,094h,095h,02eh,045h,014h,04fh,062h,0deh	; ad03  .....P.....E.Ob.
	defb 021h,00dh,058h,047h,012h,040h,047h,0b2h,048h,045h,000h,0c0h,004h,045h,000h,0c2h	; ad13  !.XG.@G.HE...E..
	defb 034h,045h,000h,0d0h,03ch,0ffh	; ad23

; ----------------------------------------------------------------------
; DATOS sala_20: La sala 20: 11 dibujos y 3 objetos; vecinas 19/21/12/29
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xad29..0xad5a  (49 bytes)
DATA_sala_20:
	defb 0e2h,078h,04eh,01eh,080h,0e5h,030h,0dah,098h,080h,0e5h,030h,0aah,08ch,080h,006h	; ad29  .xN...0....0....
	defb 006h,010h,00ah,00fh,055h,03eh,0a6h,0deh,011h,089h,04ah,00eh,008h,047h,034h,003h	; ad39  ....U>....J..G4.
	defb 003h,01eh,00eh,045h,01fh,00ch,042h,002h,0d2h,062h,03fh,002h,0e0h,041h,0e0h,060h	; ad49  ...E..B..b?..A.`
	defb 0ffh	; ad59

; ----------------------------------------------------------------------
; DATOS sala_21: La sala 21: 8 dibujos y 3 objetos; vecinas 20/22/13/30
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xad5a..0xad82  (40 bytes)
DATA_sala_21:
	defb 0fah,070h,0a0h,003h,000h,0efh,042h,0c3h,0a7h,090h,0e1h,016h,0e0h,0c9h,09ah,078h	; ad5a  .p....B........x
	defb 00ah,040h,00eh,00ah,059h,003h,00eh,05dh,011h,012h,05ch,011h,0b2h,040h,00ch,002h	; ad6a  .@..Y..]..\..@..
	defb 04bh,011h,026h,040h,03dh,0e0h,060h,0ffh	; ad7a  K.&@=.`.

; ----------------------------------------------------------------------
; DATOS sala_22: La sala 22: 12 dibujos y 3 objetos; vecinas 21/23/14/31
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xad82..0xadb7  (53 bytes)
DATA_sala_22:
	defb 0f5h,030h,000h,002h,000h,0e2h,078h,026h,0bdh,080h,0edh,020h,0b9h,0e5h,000h,071h	; ad82  .0....x&... ...q
	defb 000h,09ah,084h,039h,0a6h,052h,013h,00ah,04ch,038h,010h,058h,027h,00dh,05ch,03eh	; ad92  ...9.R..L8.X'.\>
	defb 0a6h,0deh,004h,004h,002h,043h,000h,040h,043h,0a0h,061h,023h,00bh,045h,003h,00eh	; ada2  .....C.@C.a#.E..
	defb 040h,039h,0f2h,060h,0ffh	; adb2

; ----------------------------------------------------------------------
; DATOS sala_23: La sala 23: 11 dibujos y 4 objetos; vecinas 22/24/15/32
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xadb7..0xadee  (55 bytes)
DATA_sala_23:
	defb 0f5h,040h,020h,003h,000h,0f0h,050h,04eh,01ah,081h,0efh,05ah,0afh,010h,0a1h,0edh	; adb7  .@ ...PN...Z....
	defb 020h,036h,094h,080h,071h,000h,080h,0c4h,00dh,008h,05ah,00eh,008h,053h,048h,0c6h	; adc7   6..q.....Z..SH.
	defb 042h,04eh,012h,05eh,054h,00fh,051h,028h,04ch,042h,04eh,052h,062h,04ch,0c6h,0c0h	; add7  BN.^T.Q(LBNRbL..
	defb 049h,000h,05eh,049h,0a0h,063h,0ffh	; ade7

; ----------------------------------------------------------------------
; DATOS sala_24: La sala 24: 13 dibujos y 3 objetos; vecinas 23/0/0/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xadee..0xae26  (56 bytes)
DATA_sala_24:
	defb 0f9h,018h,0d8h,001h,000h,0e4h,049h,0a0h,080h,025h,02eh,007h,086h,0adh,02eh,0a5h	; adee  ......I..%......
	defb 006h,033h,003h,01bh,00ch,002h,048h,047h,00ah,05ah,01eh,00eh,058h,020h,00dh,054h	; adfe  .3....HG.Z..X .T
	defb 0ech,05ah,08ah,0a0h,084h,02ch,04dh,048h,02dh,090h,045h,062h,012h,05ch,060h,0d2h	; ae0e  .Z...,MH-.Eb.\`.
	defb 040h,053h,0c0h,060h,050h,080h,0deh,0ffh	; ae1e  @S.`P...

; ----------------------------------------------------------------------
; DATOS sala_25: La sala 25: 12 dibujos y 2 objetos; vecinas 0/26/16/33
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xae26..0xae56  (48 bytes)
DATA_sala_25:
	defb 0efh,042h,0b6h,092h,096h,0e7h,070h,08ah,05bh,080h,006h,00fh,008h,013h,006h,04fh	; ae26  .B....p.[......O
	defb 023h,008h,04ah,005h,04ah,058h,038h,010h,053h,029h,00ch,0c3h,006h,00dh,003h,003h	; ae36  #.J.JX8.S)......
	defb 04fh,000h,05eh,04fh,064h,0deh,005h,092h,060h,04fh,062h,0c0h,048h,0e0h,060h,0ffh	; ae46  O.^Od...`Ob.H.`.

; ----------------------------------------------------------------------
; DATOS sala_26: La sala 26: 13 dibujos y 2 objetos; vecinas 25/27/17/34
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xae56..0xae8a  (52 bytes)
DATA_sala_26:
	defb 0e4h,048h,09ah,064h,081h,0f1h,078h,0aeh,09dh,080h,052h,002h,0e0h,02dh,007h,089h	; ae56  .H.d..x...R..-..
	defb 08ch,02dh,025h,009h,052h,000h,05ch,052h,060h,060h,04fh,040h,0deh,03ah,092h,066h	; ae66  .-%.R.\R``O@.:.f
	defb 004h,003h,003h,00ah,00fh,048h,031h,006h,05ch,01eh,00eh,051h,032h,00dh,0cch,007h	; ae76  .....H1.\..Q2...
	defb 03bh,06ah,056h,0ffh	; ae86

; ----------------------------------------------------------------------
; DATOS sala_27: La sala 27: 10 dibujos y 2 objetos; vecinas 26/28/18/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xae8a..0xaeb4  (42 bytes)
DATA_sala_27:
	defb 0e3h,036h,070h,000h,097h,0f1h,078h,062h,0a9h,080h,02dh,027h,013h,02dh,009h,093h	; ae8a  .6p...xb..-'.-..
	defb 08eh,00ch,002h,052h,003h,04eh,051h,03eh,002h,00ch,03bh,0aah,042h,063h,006h,043h	; ae9a  ...R.NQ>..;.Bc.C
	defb 04eh,0a0h,0c0h,005h,0c0h,062h,03ah,0f2h,060h,0ffh	; aeaa  N....b:.`.

; ----------------------------------------------------------------------
; DATOS sala_28: La sala 28: 9 dibujos y 3 objetos; vecinas 27/29/19/35
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaeb4..0xaedf  (43 bytes)
DATA_sala_28:
	defb 0e4h,017h,03eh,0bdh,0a9h,0e5h,078h,042h,05dh,080h,0eah,079h,088h,004h,084h,00dh	; aeb4  ..>...xB]..y....
	defb 00bh,010h,028h,00ch,055h,024h,00fh,05ah,00ah,00fh,04bh,00eh,00bh,046h,054h,007h	; aec4  ..(.U$.Z..K..FT.
	defb 043h,039h,060h,068h,039h,020h,040h,044h,0f2h,060h,0ffh	; aed4  C9`h9 @D.`.

; ----------------------------------------------------------------------
; DATOS sala_29: La sala 29: 10 dibujos y 3 objetos; vecinas 28/30/20/36
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaedf..0xaf0d  (46 bytes)
DATA_sala_29:
	defb 0f5h,000h,000h,000h,000h,0e8h,028h,0aah,0bdh,080h,0edh,080h,0bah,099h,084h,03ch	; aedf  ......(........<
	defb 012h,040h,071h,00eh,01ah,03ch,0b2h,061h,01eh,00ah,05bh,03eh,0a2h,0deh,00ch,002h	; aeef  .@q..<.a..[>....
	defb 04ah,04ch,0e0h,060h,064h,048h,063h,003h,06eh,044h,085h,008h,01bh,0ffh	; aeff  JL.`dHc.nD....

; ----------------------------------------------------------------------
; DATOS sala_30: La sala 30: 15 dibujos y 4 objetos; vecinas 29/31/21/37
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaf0d..0xaf51  (68 bytes)
DATA_sala_30:
	defb 0f5h,018h,030h,001h,000h,0edh,080h,066h,08ch,080h,0e3h,05ah,090h,000h,0a2h,0edh	; af0d  ..0....f...Z....
	defb 080h,036h,098h,080h,02dh,00ch,09ah,08eh,02dh,02ah,01ah,04fh,002h,05eh,001h,003h	; af1d  .6..-...-*.O.^..
	defb 042h,00dh,007h,055h,003h,00eh,054h,071h,00eh,080h,044h,045h,012h,043h,045h,0b2h	; af2d  B..U..Tq..DE.CE.
	defb 064h,006h,007h,00ch,064h,0eah,042h,064h,046h,05ah,03eh,0a2h,0c0h,048h,020h,05ch	; af3d  d...d.BdFZ>..H \
	defb 048h,060h,060h,0ffh	; af4d

; ----------------------------------------------------------------------
; DATOS sala_31: La sala 31: 8 dibujos y 2 objetos; vecinas 30/32/22/38
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaf51..0xaf75  (36 bytes)
DATA_sala_31:
	defb 0ebh,058h,097h,0feh,080h,0e3h,040h,0cah,03bh,081h,02dh,006h,095h,08ch,02dh,024h	; af51  .X....@.;.-...-$
	defb 015h,013h,004h,041h,003h,04eh,053h,009h,06ch,045h,00ah,06fh,043h,04ah,0e0h,060h	; af61  ...A.NS.lE.oCJ.`
	defb 053h,0f2h,060h,0ffh	; af71

; ----------------------------------------------------------------------
; DATOS sala_32: La sala 32: 9 dibujos y 1 objetos; vecinas 31/0/23/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaf75..0xaf96  (33 bytes)
DATA_sala_32:
	defb 0e4h,030h,0a2h,0fch,000h,00ch,002h,047h,046h,0a0h,040h,01eh,00eh,055h,01eh,02ah	; af75  .0.....GF.@..U.*
	defb 0d8h,01fh,026h,0dbh,003h,06ah,046h,003h,08eh,044h,03fh,020h,0feh,062h,0d2h,060h	; af85  ..&..jF..D? .b.`
	defb 0ffh	; af95

; ----------------------------------------------------------------------
; DATOS sala_33: La sala 33: 12 dibujos y 3 objetos; vecinas 0/34/25/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xaf96..0xafca  (52 bytes)
DATA_sala_33:
	defb 0e8h,078h,096h,00ch,081h,0e8h,078h,066h,018h,081h,0f1h,028h,08eh,09fh,080h,00eh	; af96  .x....xf...(....
	defb 009h,04bh,009h,009h,044h,00ah,00fh,048h,028h,00ch,043h,039h,0f2h,060h,03eh,0e2h	; afa6  .K..D..H(.C9.`>.
	defb 0c0h,04ah,080h,060h,04eh,044h,0dch,00ch,002h,049h,044h,0c8h,050h,04dh,0a0h,0deh	; afb6  .J.`ND...ID.PM..
	defb 003h,00eh,059h,0ffh	; afc6

; ----------------------------------------------------------------------
; DATOS sala_34: La sala 34: 14 dibujos y 4 objetos; vecinas 33/0/26/39
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xafca..0xb00a  (64 bytes)
DATA_sala_34:
	defb 0efh,01fh,03dh,020h,097h,0f2h,05eh,09eh,09fh,084h,0f2h,05ah,096h,096h,084h,02dh	; afca  ..= ..^....Z...-
	defb 006h,042h,070h,00ch,04dh,044h,08ah,040h,02dh,028h,042h,03fh,080h,0c0h,04ch,060h	; afda  .Bp.MD.@-(B?..L`
	defb 066h,04eh,020h,0feh,043h,032h,066h,043h,012h,040h,044h,047h,058h,005h,008h,054h	; afea  fN .C2fC.@DGX..T
	defb 004h,003h,01ah,0f0h,080h,02eh,08ch,000h,02eh,010h,0cbh,007h,037h,010h,052h,0ffh	; affa  ............7.R.

; ----------------------------------------------------------------------
; DATOS sala_35: La sala 35: 31 dibujos y 2 objetos; vecinas 0/36/28/41
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb00a..0xb07b  (113 bytes)
DATA_sala_35:
	defb 0efh,052h,03eh,08bh,097h,0e5h,078h,099h,07bh,080h,00dh,006h,01bh,004h,006h,004h	; b00a  .R>...x.{.......
	defb 00ch,002h,053h,00ch,002h,045h,053h,0e0h,060h,06eh,04fh,0c9h,016h,00ch,04ah,06fh	; b01a  ..S..ES.`nO...Jo
	defb 00ch,0cbh,096h,016h,009h,04dh,06eh,029h,0d3h,06fh,008h,0cdh,0b6h,06fh,00ah,0d4h	; b02a  .....Mn).o...o..
	defb 09eh,014h,00ah,058h,06fh,00eh,0d9h,08eh,015h,00eh,05bh,019h,011h,01bh,052h,002h	; b03a  ...Xo.....[...R.
	defb 0e0h,044h,072h,048h,044h,0b2h,054h,044h,012h,042h,06ch,008h,013h,06ch,00ah,018h	; b04a  .DrHD.TD.Bl..l..
	defb 06ch,00eh,01bh,06dh,00ah,093h,046h,06dh,00eh,098h,046h,06dh,00ch,00dh,06dh,00fh	; b05a  l..m..Fm..Fm..m.
	defb 00ah,06ch,00ch,08ah,046h,06ch,00fh,089h,046h,06ch,008h,08dh,046h,019h,011h,009h	; b06a  .l..Fl..Fl..F...
	defb 0ffh	; b07a

; ----------------------------------------------------------------------
; DATOS sala_36: La sala 36: 20 dibujos y 3 objetos; vecinas 35/37/29/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb07b..0xb0cc  (81 bytes)
DATA_sala_36:
	defb 0f5h,000h,000h,002h,002h,0edh,020h,0b9h,09ch,000h,0e4h,050h,05ah,069h,080h,02eh	; b07b  ...... ....PZi..
	defb 005h,082h,08ah,02eh,003h,082h,00ah,071h,000h,09ah,084h,045h,000h,040h,019h,025h	; b08b  .......q...E.@.%
	defb 048h,017h,023h,048h,018h,022h,048h,045h,0a0h,061h,042h,086h,054h,06fh,008h,0ceh	; b09b  H.#H."HE.aB.To..
	defb 086h,014h,008h,04fh,06fh,06ch,050h,01bh,00ch,013h,010h,00fh,043h,030h,00fh,057h	; b0ab  ...OolP.....C0.W
	defb 032h,00dh,05ah,03eh,0c6h,0deh,043h,0d2h,060h,06ch,008h,00fh,06dh,00ch,08fh,046h	; b0bb  2.Z>..C.`l..m..F
	defb 0ffh	; b0cb

; ----------------------------------------------------------------------
; DATOS sala_37: La sala 37: 15 dibujos y 4 objetos; vecinas 36/38/30/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb0cc..0xb111  (69 bytes)
DATA_sala_37:
	defb 0e7h,070h,0aeh,094h,080h,0e7h,070h,042h,04bh,080h,0edh,020h,037h,0a0h,000h,02eh	; b0cc  .p....pBK.. 7...
	defb 006h,09ah,08ah,02eh,004h,09ah,00ah,071h,000h,080h,0c4h,03bh,000h,05eh,03bh,0a0h	; b0dc  .......q...;.^;.
	defb 063h,042h,0a6h,042h,03eh,0c6h,0c0h,007h,026h,051h,007h,008h,055h,007h,00ah,057h	; b0ec  cB.B>...&Q..U..W
	defb 024h,00fh,04ah,028h,00ch,04ch,000h,00eh,051h,003h,00eh,05dh,035h,0d2h,062h,0f5h	; b0fc  $.J(.L..Q..]5.b.
	defb 000h,000h,003h,000h,0ffh	; b10c

; ----------------------------------------------------------------------
; DATOS sala_38: La sala 38: 14 dibujos y 1 objetos; vecinas 37/0/31/42
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb111..0xb142  (49 bytes)
DATA_sala_38:
	defb 0e1h,051h,0bah,0bfh,086h,02dh,025h,00ch,02dh,007h,08ch,08eh,031h,00eh,049h,021h	; b111  .Q...-%.-...1.I!
	defb 00dh,043h,020h,00dh,057h,01fh,00ch,05bh,01eh,00eh,054h,003h,00eh,040h,00ch,002h	; b121  .C .W..[..T..@..
	defb 052h,00ch,002h,043h,060h,052h,040h,060h,052h,052h,04fh,080h,0deh,053h,0c0h,060h	; b131  R..C`R@`RRO..S.`
	defb 0ffh	; b141

; ----------------------------------------------------------------------
; DATOS sala_39: La sala 39: 14 dibujos y 3 objetos; vecinas 0/40/34/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb142..0xb17d  (59 bytes)
DATA_sala_39:
	defb 0eeh,078h,0d9h,0bdh,081h,0e8h,078h,07fh,0bdh,081h,0f4h,038h,096h,0abh,080h,06ch	; b142  .x....x....8...l
	defb 004h,042h,015h,005h,042h,019h,009h,042h,04ch,000h,05eh,04ch,020h,066h,04ch,00ah	; b152  .B..B..BL.^L fL.
	defb 0deh,007h,004h,003h,007h,00ah,007h,04dh,003h,00eh,045h,024h,007h,043h,047h,06ah	; b162  .......M..E$.CGj
	defb 04ah,047h,00ah,042h,002h,0d2h,062h,03eh,020h,0e0h,0ffh	; b172  JG.B..b> ..

; ----------------------------------------------------------------------
; DATOS sala_40: La sala 40: 7 dibujos y 3 objetos; vecinas 39/41/0/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb17d..0xb1a2  (37 bytes)
DATA_sala_40:
	defb 0e1h,05ah,0a8h,0b7h,0a1h,0e1h,026h,068h,09ch,0a3h,0e1h,017h,0eah,096h,09ah,003h	; b17d  .Z....&h........
	defb 026h,044h,047h,02ah,058h,047h,00ah,050h,047h,04ah,040h,00ch,002h,04ch,048h,0e0h	; b18d  &DG*XG.PGJ@..LH.
	defb 060h,002h,0f2h,060h,0ffh	; b19d

; ----------------------------------------------------------------------
; DATOS sala_41: La sala 41: 14 dibujos y 3 objetos; vecinas 40/0/35/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb1a2..0xb1dd  (59 bytes)
DATA_sala_41:
	defb 0eeh,078h,0a9h,0beh,080h,0e8h,078h,01fh,0b4h,081h,0ebh,038h,06ah,014h,080h,01bh	; b1a2  .x....x....8j...
	defb 007h,05dh,018h,002h,01ch,01eh,006h,050h,01eh,006h,044h,03eh,082h,0deh,04ah,0a0h	; b1b2  .].....P..D>..J.
	defb 054h,04ah,060h,048h,04ah,020h,040h,014h,003h,05ch,072h,009h,016h,048h,04ah,060h	; b1c2  TJ`HJ @..\r..HJ`
	defb 002h,0f2h,060h,06dh,007h,09ch,046h,048h,02ah,05ah,0ffh	; b1d2  ..`m..FH*Z.

; ----------------------------------------------------------------------
; DATOS sala_42: La sala 42: 18 dibujos y 2 objetos; vecinas 0/43/38/44
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb1dd..0xb225  (72 bytes)
DATA_sala_42:
	defb 0e7h,058h,03eh,07ch,080h,0f0h,030h,09eh,0a6h,000h,06fh,008h,0cch,09eh,06fh,008h	; b1dd  .X>|..0...o...o.
	defb 0d8h,0beh,06fh,008h,0d0h,0beh,01bh,008h,08ch,086h,004h,003h,003h,007h,008h,047h	; b1ed  ..o............G
	defb 001h,00ch,0c2h,084h,049h,0c0h,052h,049h,0a0h,040h,02ch,08fh,04bh,019h,007h,010h	; b1fd  ....I.RI.@,.K...
	defb 06fh,006h,0cdh,09eh,019h,007h,00dh,04dh,0e2h,0c0h,02dh,050h,042h,03ah,0f2h,060h	; b20d  o......M..-PB:.`
	defb 06ch,006h,010h,06ch,006h,08dh,046h,0ffh	; b21d  l..l..F.

; ----------------------------------------------------------------------
; DATOS sala_43: La sala 43: 10 dibujos y 1 objetos; vecinas 42/0/0/45
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb225..0xb24b  (38 bytes)
DATA_sala_43:
	defb 0f6h,068h,070h,000h,000h,079h,006h,04ch,07ah,009h,053h,07bh,00ah,04eh,004h,00ah	; b225  .hp..y.Lz.S{.N..
	defb 001h,01bh,008h,0c5h,086h,06fh,008h,0c0h,0a6h,04bh,0e0h,060h,04fh,062h,0deh,039h	; b235  .....o...K.`Ob.9
	defb 032h,06ch,039h,072h,040h,0ffh	; b245

; ----------------------------------------------------------------------
; DATOS sala_44: La sala 44: 12 dibujos y 1 objetos; vecinas 0/45/42/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb24b..0xb275  (42 bytes)
DATA_sala_44:
	defb 0fch,010h,000h,000h,000h,04ch,0e0h,060h,033h,002h,02bh,04ah,046h,068h,04eh,082h	; b24b  .....L.`3.+JFhN.
	defb 0deh,001h,008h,042h,009h,02ch,055h,00ah,02fh,054h,070h,00ch,04fh,038h,030h,047h	; b25b  ...B.,U./Tp.O80G
	defb 070h,00ch,042h,053h,0e2h,0c0h,048h,0f2h,060h,0ffh	; b26b  p.BS..H.`.

; ----------------------------------------------------------------------
; DATOS sala_45: La sala 45: 16 dibujos y 3 objetos; vecinas 44/0/43/0
;   (izquierda, derecha, arriba, abajo; 0 = ninguna)
;   0xb275..0xb2b7  (66 bytes)
DATA_sala_45:
	defb 0fah,000h,000h,000h,000h,0f1h,078h,06ah,09ch,080h,0e3h,052h,068h,000h,098h,034h	; b275  ......xj...Rh..4
	defb 00ch,000h,004h,00fh,000h,064h,0aah,040h,00ch,002h,04eh,04ah,020h,06ch,04ah,060h	; b285  .....d.@..NJ lJ`
	defb 040h,04fh,022h,0c0h,04eh,0f2h,060h,025h,008h,0d0h,002h,001h,003h,0dbh,044h,009h	; b295  @O".N.`%......D.
	defb 049h,055h,038h,010h,050h,070h,02ch,054h,03eh,0e2h,0deh,01eh,026h,045h,01fh,004h	; b2a5  IU8.Pp,T>...&E..
	defb 042h,0ffh	; b2b5

; ----------------------------------------------------------------------
; DATOS sala_46: La sala 46: no es vecina de ninguna; es lo que el interruptor
;   0xD31D dibuja encima de la sala donde esta (y ceros)
;   0xb2b7..0xb2d1  (26 bytes)
DATA_sala_46:
	defb 0edh,038h,0aah,04fh,080h,0efh,01eh,086h,08fh,087h,0e3h,077h,0c2h,020h,088h,0ffh	; b2b7  .8.O.......w. ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c7  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_diablo: El diablo de Diabolic, abajo a la izquierda del menu:
;   8x10 caracteres (0xEA2F, a la VRAM en 0x1008)
;   0xb2d1..0xb553  (642 bytes)
DATA_dibujo_diablo:
	defb 008h,00ah,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,003h,006h,00ch,000h	; b2d1  ................
	defb 000h,000h,000h,000h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,000h,000h	; b2e1  ................
	defb 007h,01fh,08eh,000h,000h,000h,000h,000h,000h,000h,00fh,000h,00fh,000h,000h,000h	; b2f1  ................
	defb 000h,000h,000h,000h,000h,006h,000h,008h,000h,000h,008h,000h,000h,000h,003h,006h	; b301  ................
	defb 00ch,00ch,003h,0e0h,018h,000h,000h,000h,003h,006h,00ch,00eh,00fh,0f8h,038h,000h	; b311  ..............8.
	defb 000h,000h,003h,006h,00ch,007h,01fh,0fch,070h,000h,000h,000h,003h,006h,00ch,007h	; b321  ........p.......
	defb 0efh,0fbh,0f0h,000h,000h,000h,003h,006h,00ch,003h,0efh,0fbh,0e0h,000h,000h,000h	; b331  ................
	defb 003h,086h,01ch,001h,0efh,0fbh,0c0h,000h,000h,000h,001h,0c6h,038h,000h,0dfh,0fdh	; b341  ............8...
	defb 080h,000h,000h,000h,000h,0e6h,070h,000h,031h,0c6h,000h,000h,000h,000h,000h,076h	; b351  ......p.1......v
	defb 0e0h,000h,06eh,0bbh,000h,000h,000h,000h,000h,036h,0c0h,000h,068h,08bh,000h,000h	; b361  ..n......6..h...
	defb 000h,018h,000h,006h,000h,000h,071h,0c7h,000h,000h,000h,018h,000h,006h,000h,000h	; b371  ......q.........
	defb 07dh,0dfh,000h,000h,000h,03ch,000h,006h,000h,0fch,079h,0cfh,01fh,080h,000h,07eh	; b381  }....<....y....~
	defb 000h,006h,000h,03fh,0bbh,0eeh,0feh,000h,000h,018h,000h,006h,000h,00fh,0a3h,0e2h	; b391  ...?............
	defb 0f8h,000h,000h,018h,000h,006h,000h,007h,0d1h,0c5h,0f0h,000h,000h,018h,000h,006h	; b3a1  ................
	defb 000h,007h,0c8h,009h,0f0h,000h,000h,018h,000h,006h,000h,003h,0e8h,00bh,0e0h,000h	; b3b1  ................
	defb 003h,080h,000h,006h,000h,003h,0e6h,033h,0e0h,000h,00fh,0f0h,000h,006h,000h,003h	; b3c1  .......3........
	defb 0f1h,0c7h,0e7h,007h,01ch,078h,000h,006h,000h,001h,0f0h,007h,0c7h,007h,018h,01ch	; b3d1  .....x..........
	defb 000h,006h,000h,005h,0f8h,00fh,0d3h,08eh,01ch,06ch,000h,006h,000h,00dh,0f8h,00fh	; b3e1  .........l......
	defb 0dbh,08eh,00fh,0ech,000h,006h,000h,01eh,0fch,01fh,0bdh,0dch,003h,08ch,000h,006h	; b3f1  ................
	defb 000h,0feh,0feh,03fh,0bdh,0dch,000h,01ch,000h,000h,003h,0feh,0ffh,07fh,0bch,0f8h	; b401  ...?............
	defb 000h,038h,000h,01eh,0dfh,0feh,0ffh,0ffh,0bbh,077h,000h,070h,000h,000h,0dfh,0ffh	; b411  .8.......w.p....
	defb 07fh,0ffh,07bh,08eh,081h,0e0h,000h,01eh,05fh,0ffh,07fh,0ffh,07dh,0ddh,087h,0c0h	; b421  ..{....._...}...
	defb 000h,000h,0bfh,0ffh,07fh,0ffh,07eh,0dbh,09fh,000h,000h,01eh,0ffh,0ffh,07fh,0ffh	; b431  ......~.........
	defb 07fh,007h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b441  ..<.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b451  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0c3h,0f1h	; b461  ................
	defb 0e3h,0e1h,0e3h,003h,0f1h,0f0h,000h,003h,0e3h,0f3h,0f3h,0f3h,0f3h,003h,0f3h,0f0h	; b471  ................
	defb 000h,003h,0f0h,0c3h,0f3h,033h,033h,000h,0c3h,000h,000h,003h,030h,0c3h,033h,033h	; b481  .....33.....0.33
	defb 033h,000h,0c3h,000h,000h,003h,030h,0c3h,033h,0e3h,033h,000h,0c3h,000h,000h,003h	; b491  3.....0.3.3.....
	defb 030h,0c3h,033h,0e3h,033h,000h,0c3h,000h,000h,003h,030h,0c3h,0f3h,033h,033h,000h	; b4a1  0.3.3.....0..33.
	defb 0c3h,000h,000h,003h,0f0h,0c3h,0f3h,033h,033h,000h,0c3h,000h,000h,003h,0f3h,0f3h	; b4b1  .......33.......
	defb 0f3h,0f3h,0f3h,0f3h,0f3h,0f0h,000h,003h,0f3h,0f3h,033h,0e3h,0f3h,0f3h,0f3h,0f0h	; b4c1  ..........3.....
	defb 000h,003h,0f3h,0f3h,033h,0e3h,0f3h,0f3h,0f3h,0f0h,000h,003h,071h,073h,033h,0a3h	; b4d1  ....3.......qs3.
	defb 073h,0b3h,0b3h,0e0h,000h,001h,051h,052h,032h,0a3h,052h,092h,0b3h,060h,000h,001h	; b4e1  s.....QR2.R..`..
	defb 050h,052h,022h,021h,042h,092h,091h,060h,000h,000h,040h,040h,022h,000h,040h,080h	; b4f1  PR"!B..`..@@".@.
	defb 091h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b501  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,001h,093h,0bah,093h,038h,073h,062h,072h,040h	; b511  ...........8sbr@
	defb 000h,002h,02ah,013h,0aah,0a0h,044h,055h,005h,040h,000h,001h,02bh,013h,0abh,030h	; b521  ..*...DU.@..+..0
	defb 062h,067h,075h,040h,000h,000h,0aah,013h,0bah,0a0h,041h,045h,055h,040h,000h,003h	; b531  bgu@......AEU@..
	defb 012h,011h,02ah,0b8h,076h,045h,052h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; b541  ..*.vER0........
	defb 000h,000h	; b551

; ----------------------------------------------------------------------
; DATOS dibujo_camion: El camion del menu: 8x29 caracteres, que 0xEDA0 copia
;   al bufer (64 filas de 29 bytes)
;   0xb553..0xbc95  (1858 bytes)
DATA_dibujo_camion:
	defb 008h,01dh,000h,000h,000h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h	; b553  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,080h,000h	; b563  ................
	defb 000h,000h,000h,000h,000h,0a0h,007h,0ffh,0f0h,007h,0e3h,0f0h,007h,0ffh,0f0h,007h	; b573  ................
	defb 0e0h,000h,007h,0ffh,0f0h,001h,0ffh,0c0h,007h,0ffh,0c6h,0c0h,000h,000h,000h,000h	; b583  ................
	defb 000h,000h,0a0h,008h,000h,030h,008h,064h,030h,008h,000h,030h,008h,020h,000h,008h	; b593  .....0.d0..0. ..
	defb 000h,030h,002h,000h,0c0h,008h,000h,0c6h,040h,000h,000h,000h,000h,000h,000h,0a0h	; b5a3  .0......@.......
	defb 010h,000h,070h,010h,0e8h,070h,010h,000h,070h,010h,060h,000h,010h,03fh,0f0h,004h	; b5b3  ..p..p..p.`..?..
	defb 0f9h,0c0h,010h,0f9h,0c6h,040h,000h,000h,000h,000h,000h,000h,0a0h,021h,0f0h,0f0h	; b5c3  .....@.......!..
	defb 021h,0f0h,0f0h,020h,07fh,0f0h,020h,0e0h,000h,020h,040h,070h,009h,013h,0c0h,021h	; b5d3  !.. .. .. @p...!
	defb 013h,0c6h,040h,000h,000h,000h,000h,000h,000h,0a0h,043h,0e1h,0f0h,043h,0e1h,0f0h	; b5e3  ..@.......C..C..
	defb 040h,0c0h,0f0h,041h,0e0h,000h,040h,0ffh,070h,013h,0e7h,0b0h,043h,0e7h,0b6h,040h	; b5f3  @..A..@.p...C..@
	defb 000h,000h,000h,000h,000h,000h,0a0h,087h,0c3h,0f0h,087h,0c3h,0f0h,081h,0c0h,0f0h	; b603  ................
	defb 083h,0e0h,000h,080h,001h,070h,020h,00fh,070h,080h,00fh,076h,040h,000h,000h,000h	; b613  .....p .p..v@...
	defb 000h,000h,030h,0a0h,0ffh,0ffh,0f0h,0ffh,0ffh,0f0h,0ffh,0c0h,0f0h,0ffh,0e0h,000h	; b623  ..0.............
	defb 0ffh,0ffh,070h,03fh,0feh,0f0h,0ffh,0feh,0f6h,040h,000h,000h,000h,000h,000h,030h	; b633  ..p?.....@.....0
	defb 0a0h,087h,0c3h,0f0h,087h,0c3h,0f0h,083h,0c0h,0f0h,083h,0e0h,000h,080h,003h,070h	; b643  ...............p
	defb 060h,00dh,0f0h,080h,00dh,0f6h,040h,000h,000h,000h,000h,000h,030h,0a0h,087h,0c3h	; b653  `.....@.....0...
	defb 0f0h,087h,0c3h,0f0h,083h,0c0h,0f0h,083h,0e0h,000h,080h,003h,070h,0e0h,00fh,0f0h	; b663  ............p...
	defb 080h,00fh,0f6h,040h,000h,000h,000h,000h,0c0h,030h,0a0h,087h,0c3h,0f0h,087h,0c3h	; b673  ...@.....0......
	defb 0f0h,083h,0c0h,0f0h,083h,0e0h,000h,083h,0feh,070h,087h,0c3h,0f0h,083h,0c3h,0f6h	; b683  .........p......
	defb 040h,000h,000h,000h,000h,0c0h,038h,0bfh,087h,0c3h,0ffh,087h,0c3h,0ffh,083h,0c0h	; b693  @.....8.........
	defb 0ffh,083h,0ffh,0ffh,083h,0c0h,07fh,087h,0c3h,0ffh,083h,0c3h,0feh,040h,000h,000h	; b6a3  .............@..
	defb 000h,000h,0c0h,038h,0bfh,087h,0c3h,0ffh,087h,0c3h,0ffh,083h,0c0h,0ffh,083h,0ffh	; b6b3  ...8............
	defb 0ffh,083h,0c0h,07fh,087h,0c3h,0ffh,083h,0c3h,0feh,040h,006h,000h,01ch,000h,0e0h	; b6c3  ..........@.....
	defb 038h,0bfh,087h,0c3h,0ffh,087h,0c3h,0ffh,083h,0c0h,0ffh,083h,0ffh,0ffh,083h,0c0h	; b6d3  8...............
	defb 07fh,087h,0c3h,0ffh,083h,0c3h,0feh,040h,007h,080h,07fh,000h,0f0h,038h,0a0h,087h	; b6e3  .......@.....8..
	defb 0c3h,0f0h,087h,043h,0f0h,083h,0ffh,0f0h,083h,0c0h,070h,083h,0ffh,0f0h,087h,0c3h	; b6f3  ...C......p.....
	defb 0f0h,083h,0c3h,0f6h,040h,007h,0eah,0ffh,080h,0d8h,038h,0a0h,087h,0c3h,0f0h,086h	; b703  ....@.....8.....
	defb 043h,0f0h,083h,081h,0f0h,083h,080h,0f0h,083h,080h,0f0h,087h,0c3h,0f0h,083h,0c3h	; b713  C...............
	defb 0f6h,040h,007h,0eah,0ffh,080h,0cch,038h,0a0h,087h,0c3h,0f0h,084h,043h,0f0h,083h	; b723  .@.....8.....C..
	defb 003h,0f0h,083h,001h,0f0h,083h,001h,0f0h,087h,0c3h,0f0h,083h,0c3h,0f6h,040h,007h	; b733  ..............@.
	defb 09fh,0ffh,0ffh,0ffh,0f8h,0a0h,087h,0c3h,0f0h,087h,0c3h,0f0h,083h,0ffh,0f0h,083h	; b743  ................
	defb 0ffh,0f0h,083h,0ffh,0f0h,087h,0c3h,0f0h,083h,0c3h,0f6h,040h,006h,020h,000h,020h	; b753  ...........@. . 
	defb 000h,078h,0a0h,087h,0c3h,0e0h,080h,003h,0e0h,040h,003h,0e0h,080h,003h,0e0h,080h	; b763  .x.......@......
	defb 003h,0e0h,087h,0c3h,0e0h,083h,0c3h,0e6h,040h,000h,02fh,0ffh,0afh,0ffh,078h,0a0h	; b773  ........@./...x.
	defb 087h,0c3h,0c0h,080h,003h,0c0h,020h,003h,0c0h,080h,003h,0c0h,080h,003h,0c0h,087h	; b783  ...... .........
	defb 0c3h,0c0h,083h,0c3h,0c6h,040h,000h,058h,001h,0a8h,001h,078h,0a0h,087h,043h,080h	; b793  .....@.X...x..C.
	defb 080h,003h,080h,010h,003h,080h,080h,003h,080h,080h,003h,080h,087h,043h,080h,083h	; b7a3  .............C..
	defb 043h,086h,040h,000h,058h,039h,0abh,0fdh,078h,0a0h,086h,043h,000h,080h,003h,000h	; b7b3  C.@.X9..x..C....
	defb 008h,003h,000h,080h,003h,000h,080h,003h,000h,086h,043h,000h,082h,043h,006h,040h	; b7c3  ..........C..C.@
	defb 000h,0a8h,07dh,0aah,005h,078h,0a0h,0fch,07eh,000h,0ffh,0feh,000h,007h,0feh,000h	; b7d3  ..}..x..~.......
	defb 0ffh,0feh,000h,0ffh,0feh,000h,0fch,07eh,000h,0fch,07eh,006h,040h,001h,029h,0fdh	; b7e3  .......~..~.@.).
	defb 0aah,005h,078h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f3  ..x.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,040h,001h,048h,05dh,0aah,005h,078h	; b803  .........@.H]..x
	defb 0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b813  ................
	defb 000h,000h,000h,000h,000h,006h,040h,002h,098h,0fdh,0aah,005h,07ch,0a0h,000h,000h	; b823  ......@.....|...
	defb 000h,007h,0ffh,0c0h,007h,0ffh,0f0h,007h,0bdh,0f0h,007h,0e0h,000h,007h,0ffh,0f0h	; b833  ................
	defb 000h,000h,006h,040h,005h,09ch,07dh,0aah,005h,044h,0a0h,000h,000h,000h,008h,000h	; b843  ...@..}..D......
	defb 0c0h,008h,000h,030h,008h,0c6h,030h,008h,020h,000h,008h,000h,030h,000h,000h,006h	; b853  ...0..0. ...0...
	defb 040h,005h,0ceh,079h,0aah,005h,07ch,0a0h,000h,000h,000h,010h,0f9h,0c0h,010h,000h	; b863  @..y..|.........
	defb 070h,011h,08ch,070h,010h,060h,000h,010h,0ffh,0f0h,000h,000h,006h,040h,00bh,0ffh	; b873  p..p.`.......@..
	defb 03dh,0abh,0fdh,044h,0a0h,000h,000h,000h,021h,013h,0c0h,021h,0f0h,0f0h,023h,018h	; b883  =..D....!..!..#.
	defb 0f0h,020h,0e0h,000h,021h,000h,030h,000h,000h,006h,040h,017h,0fbh,0fdh,0a8h,001h	; b893  . ..!.0...@.....
	defb 07ch,0a0h,000h,000h,000h,043h,0e7h,0b0h,043h,0e1h,0f0h,046h,031h,0f0h,041h,0e0h	; b8a3  |....C..C..F1.A.
	defb 000h,043h,0ffh,0b0h,000h,000h,006h,040h,03fh,0ffh,0ffh,0afh,0ffh,044h,0a0h,000h	; b8b3  .C.....@?....D..
	defb 000h,000h,080h,00fh,070h,087h,0c3h,0f0h,08ch,063h,0f0h,083h,0e0h,000h,080h,001h	; b8c3  ....p....c......
	defb 0b0h,000h,000h,006h,040h,02fh,0f0h,000h,0a0h,000h,07ch,0a0h,000h,000h,000h,0ffh	; b8d3  ....@/....|.....
	defb 0feh,0f0h,0ffh,0ffh,0f0h,0ffh,0ffh,0f0h,0ffh,0e0h,000h,0ffh,0ffh,0b0h,000h,000h	; b8e3  ................
	defb 006h,040h,02fh,0e7h,0ffh,0a0h,080h,044h,0a0h,000h,000h,000h,080h,00dh,0f0h,087h	; b8f3  .@/....D........
	defb 0c3h,0f0h,08ch,063h,0f0h,087h,0e0h,000h,080h,003h,0b0h,000h,000h,006h,040h,03fh	; b903  ...c..........@?
	defb 0c8h,000h,0a4h,050h,07ch,0a0h,000h,000h,000h,080h,00fh,0f0h,087h,0c3h,0f0h,08ch	; b913  ...P|...........
	defb 063h,0f0h,087h,0e0h,000h,080h,003h,0b0h,000h,000h,006h,040h,028h,010h,01eh,0a2h	; b923  c..........@(...
	defb 028h,050h,0a0h,000h,000h,000h,080h,003h,0f0h,087h,0c3h,0f0h,08ch,063h,0f0h,087h	; b933  (P...........c..
	defb 0e0h,000h,0ffh,0c3h,0b0h,000h,000h,006h,040h,02fh,0e0h,01eh,0a1h,004h,070h,0bfh	; b943  ........@/....p.
	defb 0ffh,0ffh,0ffh,087h,0c3h,0ffh,087h,0c3h,0ffh,08ch,063h,0ffh,087h,0ffh,0ffh,0fch	; b953  ..........c.....
	defb 043h,0bfh,0ffh,0ffh,0feh,040h,028h,000h,000h,0b0h,0a2h,040h,0bfh,0ffh,0ffh,0ffh	; b963  C....@(....@....
	defb 087h,0c3h,0ffh,087h,0c3h,0ffh,08ch,063h,0ffh,087h,0ffh,0ffh,0fch,043h,0bfh,0ffh	; b973  .......c.....C..
	defb 0ffh,0feh,040h,028h,000h,000h,0a8h,051h,07fh,0bfh,0ffh,0ffh,0ffh,087h,0c3h,0ffh	; b983  ..@(...Q........
	defb 087h,0c3h,0ffh,08ch,063h,0ffh,087h,0ffh,0ffh,0fch,043h,0bfh,0ffh,0ffh,0feh,040h	; b993  ....c.....C....@
	defb 028h,007h,0ffh,0a4h,008h,0eah,0a0h,000h,000h,000h,087h,043h,0f0h,087h,043h,0f0h	; b9a3  (..........C..C.
	defb 08ch,063h,0f0h,087h,0c0h,070h,01fh,0c3h,0b0h,000h,000h,006h,040h,02fh,0ffh,0ffh	; b9b3  .c...p......@/..
	defb 0a2h,004h,06ah,0a0h,000h,000h,000h,086h,043h,0f0h,086h,043h,0f0h,08ch,063h,0f0h	; b9c3  ..j.....C..C..c.
	defb 087h,080h,0f0h,020h,043h,0b0h,000h,000h,006h,040h,02fh,0ffh,0ffh,0a1h,042h,07fh	; b9d3  ... C....@/...B.
	defb 0ffh,0ffh,0ffh,0e0h,084h,043h,0f0h,084h,043h,0f0h,08ch,063h,0f0h,087h,001h,0f0h	; b9e3  .....C..C..c....
	defb 040h,043h,0b0h,000h,000h,006h,040h,06fh,0fch,000h,0a0h,0a0h,040h,007h,0ffh,0fch	; b9f3  @C....@o....@...
	defb 020h,087h,0c3h,0f0h,087h,0c3h,0f0h,08ch,063h,0f0h,087h,0ffh,0f0h,0ffh,0c3h,0b0h	; ba03   .......c.......
	defb 000h,000h,006h,040h,0e8h,000h,000h,0a0h,010h,040h,00fh,0ffh,0feh,020h,080h,003h	; ba13  ...@.....@... ..
	defb 0e0h,080h,003h,0e0h,088h,043h,0e0h,080h,003h,0e0h,080h,003h,0e0h,000h,000h,006h	; ba23  .....C..........
	defb 040h,0ffh,0ffh,0ffh,0a0h,008h,07fh,0ffh,0ffh,0ffh,0e0h,080h,003h,0c0h,080h,003h	; ba33  @...............
	defb 0c0h,040h,003h,0c0h,080h,003h,0c0h,080h,003h,080h,000h,07fh,0feh,040h,0e0h,000h	; ba43  .@...........@..
	defb 000h,020h,000h,000h,000h,000h,000h,020h,080h,003h,080h,080h,003h,080h,020h,003h	; ba53  . ..... ...... .
	defb 080h,080h,003h,080h,080h,003h,080h,000h,055h,056h,040h,0e0h,03fh,0ffh,03fh,0ffh	; ba63  ........UV@.?.?.
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,080h,003h,000h,080h,003h,000h,010h,003h,000h,080h,003h	; ba73  ................
	defb 000h,080h,003h,000h,000h,055h,056h,040h,060h,07fh,0ffh,080h,000h,000h,000h,007h	; ba83  .....UV@`.......
	defb 0ffh,0e0h,0ffh,0feh,000h,0ffh,0feh,000h,00fh,0feh,000h,0ffh,0feh,000h,0ffh,0feh	; ba93  ................
	defb 000h,000h,055h,056h,040h,020h,0f0h,003h,0c0h,000h,000h,000h,01eh,000h,020h,000h	; baa3  ..UV@ ........ .
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h	; bab3  ...............U
	defb 056h,040h,03fh,0c3h,0f0h,0e0h,000h,000h,000h,078h,07eh,03fh,0ffh,0ffh,0ffh,0ffh	; bac3  V@?......x~?....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,053h	; bad3  ...............S
	defb 08fh,0fch,07fh,0ffh,0ffh,0ffh,0e1h,0ffh,083h,040h,003h,0ffh,0ffh,0ffh,0c0h,000h	; bae3  .........@......
	defb 000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0e0h,000h,006h,040h,057h,01fh,0feh,03ah	; baf3  ...........@W..:
	defb 0bfh,0ffh,0eah,0c3h,0ffh,0c3h,07fh,0feh,000h,07eh,000h,07fh,0ffh,0ffh,0ffh,0ffh	; bb03  .........~......
	defb 0ffh,0ffh,000h,03fh,000h,03fh,0ffh,0ffh,0c0h,056h,03fh,0ffh,01ah,0aah,0aah,0aah	; bb13  ...?.?...V?.....
	defb 0c7h,0ffh,0e3h,040h,00ch,07eh,03ch,07eh,030h,000h,000h,000h,000h,000h,006h,03fh	; bb23  ...@.~<~0......?
	defb 01eh,03fh,018h,000h,006h,080h,056h,03fh,0ffh,01ah,0b5h,055h,06ah,0c7h,0ffh,0e3h	; bb33  .?....V?...Uj...
	defb 07fh,0f9h,0ffh,099h,0ffh,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0cch,0ffh,0cfh	; bb43  ................
	defb 0ffh,0ffh,080h,056h,07eh,01fh,09ah,0aah,0aah,0aah,0cfh,0c3h,0f3h,040h,033h,0ffh	; bb53  ...V~........@3.
	defb 0c3h,0ffh,0cch,000h,000h,000h,000h,000h,019h,0ffh,0e1h,0ffh,0e6h,000h,006h,080h	; bb63  ................
	defb 03eh,07ch,00fh,09ah,0b5h,055h,06ah,0cfh,081h,0f3h,07fh,0e3h,0ffh,0c3h,0ffh,0c7h	; bb73  >|...Uj.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f1h,0ffh,0e1h,0ffh,0e3h,0ffh,0ffh,080h,003h,0fch,0cfh	; bb83  ................
	defb 0ffh,0eah,0aah,0bfh,0ffh,099h,0ffh,040h,067h,0c3h,0e7h,0c3h,0e6h,000h,000h,000h	; bb93  .......@g.......
	defb 000h,000h,033h,0e1h,0f3h,0e1h,0f3h,000h,006h,080h,000h,07ch,0cfh,090h,035h,055h	; bba3  ..3........|..5U
	defb 060h,00fh,099h,0f2h,07fh,0ffh,099h,0ffh,099h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb3  `...............
	defb 0cch,0ffh,0cch,0ffh,0ffh,0ffh,080h,000h,07ch,00fh,090h,03fh,0ffh,0e0h,00fh,081h	; bbc3  ........|..?....
	defb 0f2h,000h,007h,099h,0e7h,099h,0e4h,000h,000h,000h,000h,000h,003h,0cch,0f3h,0cch	; bbd3  ................
	defb 0f2h,000h,000h,000h,000h,07eh,01fh,090h,000h,000h,000h,00fh,0c3h,0f2h,000h,007h	; bbe3  .....~..........
	defb 099h,0e7h,099h,0e4h,000h,000h,000h,000h,000h,003h,0cch,0f3h,0cch,0f2h,000h,000h	; bbf3  ................
	defb 000h,000h,03fh,0ffh,010h,000h,000h,000h,007h,0ffh,0e2h,000h,007h,0c3h,0e7h,0c3h	; bc03  ..?.............
	defb 0e4h,000h,000h,000h,000h,000h,003h,0e1h,0f3h,0e1h,0f2h,000h,000h,000h,000h,03fh	; bc13  ...............?
	defb 0ffh,000h,000h,000h,000h,007h,0ffh,0e0h,000h,003h,0ffh,0c3h,0ffh,0c4h,000h,000h	; bc23  ................
	defb 000h,000h,000h,001h,0ffh,0e1h,0ffh,0e2h,000h,000h,000h,000h,01fh,0feh,000h,000h	; bc33  ................
	defb 000h,000h,003h,0ffh,0c0h,000h,003h,0ffh,0c3h,0ffh,0c0h,000h,000h,000h,000h,000h	; bc43  ................
	defb 001h,0ffh,0e1h,0ffh,0e0h,000h,000h,000h,000h,00fh,0fch,000h,000h,000h,000h,001h	; bc53  ................
	defb 0ffh,080h,000h,001h,0ffh,081h,0ffh,080h,000h,000h,000h,000h,000h,000h,0ffh,0c0h	; bc63  ................
	defb 0ffh,0c0h,000h,000h,000h,000h,003h,0f0h,000h,000h,000h,000h,000h,07eh,000h,000h	; bc73  .............~..
	defb 000h,07eh,000h,07eh,000h,000h,000h,000h,000h,000h,000h,03fh,000h,03fh,000h,000h	; bc83  .~.~.......?.?..
	defb 000h,000h	; bc93

; ----------------------------------------------------------------------
; DATOS dibujo_opciones: Las opciones grandes del menu (1 TECLADO, 2 JOYSTICK,
;   0 JUGAR): 8x13 caracteres (0xEA20, a la VRAM en 0x0914; el tercer byte no
;   se usa)
;   0xbc95..0xbfd9  (836 bytes)
DATA_dibujo_opciones:
	defb 008h,00dh,005h,002h,000h,004h,004h,000h,082h,000h,00ch,000h,010h,002h,000h,000h	; bc95  ................
	defb 003h,000h,006h,006h,000h,043h,000h,004h,000h,008h,001h,000h,000h,033h,007h,03eh	; bca5  .....C.......3.>
	defb 03eh,01eh,063h,000h,006h,003h,0cch,079h,000h,000h,013h,003h,03eh,03eh,01eh,063h	; bcb5  >.c....y....>>.c
	defb 000h,006h,003h,0cch,079h,000h,000h,003h,000h,030h,030h,018h,063h,000h,013h,003h	; bcc5  ....y....00.c...
	defb 00ch,061h,000h,000h,003h,000h,030h,004h,019h,0e3h,000h,013h,003h,00ch,061h,000h	; bcd5  .a....0.......a.
	defb 000h,003h,000h,030h,006h,018h,0e3h,000h,039h,083h,00ch,061h,000h,000h,003h,000h	; bce5  ...0....9..a....
	defb 030h,03eh,018h,003h,000h,039h,083h,00ch,061h,000h,000h,003h,000h,030h,03eh,018h	; bcf5  0>...9..a....0>.
	defb 043h,000h,001h,0c3h,00ch,061h,000h,000h,003h,000h,030h,030h,018h,063h,000h,000h	; bd05  C....a....00.c..
	defb 0c3h,00ch,061h,000h,000h,003h,000h,030h,004h,040h,060h,010h,038h,040h,00dh,001h	; bd15  ..a....0.@`.8@..
	defb 000h,000h,003h,000h,030h,006h,020h,0c0h,018h,078h,060h,01ch,083h,000h,000h,01fh	; bd25  ....0. ..x`.....
	defb 000h,0f0h,0feh,01fh,08fh,0fbh,0e7h,0efh,0f8h,07eh,000h,000h,00fh,000h,070h,07eh	; bd35  .........~....p~
	defb 00fh,007h,0f9h,0c3h,0e7h,0f0h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd45  ......<.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd55  ................
	defb 000h,000h,000h,004h,000h,002h,001h,008h,010h,002h,000h,010h,008h,002h,031h,000h	; bd65  ..............1.
	defb 002h,000h,003h,000h,08eh,018h,001h,000h,018h,00ch,001h,033h,000h,073h,000h,003h	; bd75  ...........3.s..
	defb 01ch,0ceh,018h,039h,09ch,0fbh,03ch,079h,0a3h,000h,073h,000h,003h,01ch,0ceh,018h	; bd85  ...9..<y..s.....
	defb 03bh,08ch,0f9h,03ch,079h,0a6h,000h,063h,000h,003h,018h,0ceh,019h,037h,080h,0c0h	; bd95  ;..<y..c.....7..
	defb 030h,061h,086h,000h,0e6h,000h,003h,018h,0d6h,018h,082h,000h,0c0h,030h,067h,086h	; bda5  0a...........0g.
	defb 000h,0cch,000h,023h,018h,0c8h,038h,041h,000h,0c0h,030h,063h,083h,000h,00ch,000h	; bdb5  ...#..8A..0c....
	defb 023h,018h,0c0h,070h,039h,080h,0c0h,030h,060h,023h,000h,018h,000h,033h,018h,0c0h	; bdc5  #..p9..0`#...3..
	defb 0e0h,039h,080h,0c0h,030h,061h,023h,000h,01ah,000h,033h,018h,0c0h,0c0h,031h,080h	; bdd5  .9..0a#...3...1.
	defb 0c0h,030h,061h,0a1h,080h,003h,000h,003h,018h,0c0h,0c1h,001h,080h,0c0h,009h,001h	; bde5  .0a.............
	defb 0b1h,080h,003h,000h,086h,001h,080h,0c0h,083h,000h,0c0h,00ch,083h,031h,080h,0ffh	; bdf5  .............1..
	defb 000h,07ch,03fh,007h,0c0h,07eh,003h,0c3h,0fch,07eh,037h,080h,07fh,000h,038h,01eh	; be05  .|?..~...~7...8.
	defb 003h,0c0h,03ch,001h,0c1h,0fch,03ch,033h,080h,080h,000h,000h,000h,000h,000h,000h	; be15  ..<...<3........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be25  ................
	defb 000h,000h,000h,005h,000h,002h,010h,080h,040h,018h,000h,040h,000h,000h,000h,000h	; be35  ........@..@....
	defb 002h,000h,003h,018h,0c0h,020h,008h,000h,020h,000h,000h,000h,000h,073h,000h,003h	; be45  ..... .. ....s..
	defb 018h,0c7h,030h,00ch,007h,030h,000h,000h,000h,000h,073h,000h,003h,018h,0c7h,030h	; be55  ..0..0....s....0
	defb 00ch,007h,030h,000h,000h,000h,000h,063h,000h,003h,018h,0c6h,0f0h,026h,006h,030h	; be65  ..0....c.....&.0
	defb 000h,000h,000h,000h,063h,000h,003h,018h,0c6h,020h,026h,000h,030h,000h,000h,000h	; be75  ....c.... &.0...
	defb 000h,063h,000h,023h,018h,0c6h,030h,073h,000h,070h,000h,000h,000h,000h,063h,000h	; be85  .c.#..0s.p....c.
	defb 023h,018h,0c7h,0b0h,073h,000h,020h,000h,000h,000h,000h,063h,000h,033h,018h,0c6h	; be95  #...s. ....c.3..
	defb 0b0h,003h,007h,030h,000h,000h,000h,000h,063h,000h,033h,018h,0c6h,030h,001h,087h	; bea5  ...0....c.3..0..
	defb 030h,000h,000h,000h,000h,003h,000h,003h,040h,0d0h,030h,070h,086h,030h,000h,000h	; beb5  0.......@.0p.0..
	defb 000h,000h,087h,000h,086h,021h,088h,060h,0f0h,0c6h,030h,000h,000h,000h,000h,07eh	; bec5  .....!.`..0....~
	defb 000h,07ch,01fh,007h,0c7h,0cfh,0deh,0f0h,000h,000h,000h,000h,0bch,000h,038h,00eh	; bed5  .|............8.
	defb 003h,083h,087h,0ceh,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bee5  ....p...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bef5  ................
	defb 000h,000h,000h,000h,000h,002h,010h,080h,040h,018h,000h,040h,000h,000h,000h,000h	; bf05  ........@..@....
	defb 002h,000h,003h,018h,0c0h,020h,008h,000h,020h,000h,000h,000h,000h,073h,000h,003h	; bf15  ..... .. ....s..
	defb 018h,0c7h,030h,00ch,007h,030h,000h,000h,000h,000h,073h,000h,003h,018h,0c7h,030h	; bf25  ..0..0....s....0
	defb 00ch,007h,030h,000h,000h,000h,000h,063h,000h,003h,018h,0c6h,0f0h,026h,006h,030h	; bf35  ..0....c.....&.0
	defb 000h,000h,000h,000h,063h,000h,003h,018h,0c6h,020h,026h,000h,030h,000h,000h,000h	; bf45  ....c.... &.0...
	defb 000h,063h,000h,023h,018h,0c6h,030h,073h,000h,070h,000h,000h,000h,000h,063h,000h	; bf55  .c.#..0s.p....c.
	defb 023h,018h,0c7h,0b0h,073h,000h,020h,000h,000h,000h,000h,063h,000h,033h,018h,0c6h	; bf65  #...s. ....c.3..
	defb 0b0h,003h,007h,030h,000h,000h,000h,000h,063h,000h,033h,018h,0c6h,030h,001h,087h	; bf75  ...0....c.3..0..
	defb 030h,000h,000h,000h,000h,003h,000h,003h,040h,0d0h,030h,070h,086h,030h,000h,000h	; bf85  0.......@.0p.0..
	defb 000h,000h,087h,000h,086h,021h,088h,060h,0f0h,0c6h,030h,000h,000h,000h,000h,07eh	; bf95  .....!.`..0....~
	defb 000h,07ch,01fh,007h,0c7h,0cfh,0deh,0f0h,000h,000h,000h,000h,0bch,000h,038h,00eh	; bfa5  .|............8.
	defb 003h,083h,087h,0ceh,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfb5  ....p...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfc5  ................
	defb 000h,000h,000h,000h	; bfd5

; ----------------------------------------------------------------------
; DATOS fuente: Las letras: 8 bytes por caracter, del 0x20 al 0x5A (0xEC3F lee
;   en 0xBED9 + 8 x codigo); 0x20-0x24 y 0x27-0x2B son tambien las dos figuras
;   de las esquinas del marcador (0xEE32)
;   0xbfd9..0xc1b1  (472 bytes)
DATA_fuente:
	defb 0bdh,0bdh,000h,05ah,000h,0bdh,0bdh,000h	; bfd9  ...Z....
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0e7h,072h,038h	; bfe1  ......r8
	defb 01ch,04eh,0e7h,0c3h,0c3h,0c3h,0c3h,0c3h	; bfe9  .N......
	defb 003h,0f1h,0ech,0dch,0bah,076h,06eh,01eh	; bff1  .....vn.
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh	; bff9  ........
	defb 0c3h,0e7h,072h,038h,01ch,04eh,0e7h,0c3h	; c001  ..r8.N..
	defb 0c3h,0e7h,04eh,01ch,038h,072h,0e7h,0c3h	; c009  ..N.8r..
	defb 0bdh,0bdh,000h,05ah,000h,0bdh,0bdh,000h	; c011  ...Z....
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0e7h,04eh,01ch	; c019  ......N.
	defb 038h,072h,0e7h,0c3h,0c3h,0c3h,0c3h,0c3h	; c021  8r......
	defb 0c0h,08fh,037h,03bh,05dh,06eh,076h,078h	; c029  ..7;]nvx
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c031  ........
	defb 077h,044h,044h,077h,011h,011h,077h,000h	; c039  wDDw..w.
	defb 077h,045h,045h,077h,014h,014h,074h,000h	; c041  wEEw..t.
	defb 075h,047h,045h,075h,045h,045h,075h,000h	; c049  uGEuEEu.
	defb 077h,045h,045h,047h,044h,044h,074h,000h	; c051  wEEGDDt.
	defb 015h,036h,077h,07fh,077h,036h,054h,000h	; c059  .6w.w6T.
	defb 00ch,01ch,03ch,05ch,01ch,01ch,01ch,000h	; c061  ..<\....
	defb 076h,077h,026h,004h,000h,07fh,07fh,000h	; c069  vw&.....
	defb 076h,077h,026h,004h,026h,077h,076h,000h	; c071  vw&.&wv.
	defb 02eh,02eh,06eh,07fh,00eh,00eh,00eh,000h	; c079  ..n.....
	defb 07fh,07fh,060h,076h,007h,077h,076h,000h	; c081  ..`v.wv.
	defb 017h,037h,070h,076h,077h,037h,016h,000h	; c089  .7pvw7..
	defb 03fh,03fh,001h,003h,007h,00eh,01eh,000h	; c091  ??......
	defb 036h,077h,036h,014h,036h,077h,036h,000h	; c099  6w6.6w6.
	defb 034h,076h,037h,007h,007h,076h,074h,000h	; c0a1  4v7..vt.
	defb 010h,030h,07fh,0ffh,07fh,030h,010h,000h	; c0a9  .0...0..
	defb 008h,00ch,0feh,0ffh,0feh,00ch,008h,000h	; c0b1  ........
	defb 010h,038h,07ch,0feh,038h,038h,038h,038h	; c0b9  .8|.8888
	defb 000h,038h,038h,038h,0feh,07ch,038h,010h	; c0c1  .888.|8.
	defb 000h,000h,006h,0c0h,006h,0c0h,018h,019h	; c0c9  ........
	defb 058h,01bh,040h,007h,070h,00fh,000h,01fh	; c0d1  X.@.p...
	defb 07eh,0c3h,0dbh,0d3h,0d3h,0dbh,0c3h,07eh	; c0d9  ~......~
	defb 038h,01ch,05ch,04eh,07eh,06fh,067h,000h	; c0e1  8.\N~og.
	defb 076h,077h,076h,074h,076h,077h,076h,000h	; c0e9  vwvtvwv.
	defb 017h,033h,071h,070h,071h,033h,017h,000h	; c0f1  .3qpq3..
	defb 074h,076h,077h,077h,077h,076h,074h,000h	; c0f9  tvwwwvt.
	defb 077h,073h,075h,07ch,075h,073h,077h,000h	; c101  wsu|usw.
	defb 077h,073h,075h,07ch,074h,070h,070h,000h	; c109  wsu|tpp.
	defb 017h,033h,071h,070h,077h,037h,016h,000h	; c111  .3qpw7..
	defb 077h,077h,077h,07fh,077h,077h,077h,000h	; c119  www.www.
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,000h	; c121  ........
	defb 007h,007h,007h,007h,027h,076h,074h,000h	; c129  ....'vt.
	defb 077h,076h,074h,070h,074h,076h,077h,000h	; c131  wvtptvw.
	defb 070h,070h,070h,070h,071h,073h,077h,000h	; c139  ppppqsw.
	defb 06ch,06ch,036h,036h,036h,05bh,05bh,000h	; c141  ll666[[.
	defb 073h,079h,03dh,01ch,05eh,04fh,067h,000h	; c149  sy=.^Og.
	defb 014h,036h,077h,077h,077h,036h,014h,000h	; c151  .6www6..
	defb 074h,076h,077h,076h,074h,070h,070h,000h	; c159  tvwvtpp.
	defb 014h,036h,077h,077h,077h,036h,016h,003h	; c161  .6www6..
	defb 076h,077h,076h,074h,074h,076h,077h,000h	; c169  vwvttvw.
	defb 037h,073h,039h,01ch,04eh,067h,076h,000h	; c171  7s9.Ngv.
	defb 07fh,07fh,05dh,01ch,01ch,01ch,01ch,000h	; c179  ..].....
	defb 077h,077h,077h,077h,077h,036h,014h,000h	; c181  wwwww6..
	defb 077h,077h,073h,03bh,039h,01ch,01eh,000h	; c189  wws;9...
	defb 06dh,06dh,036h,036h,036h,01bh,01bh,000h	; c191  mm666...
	defb 077h,072h,03ch,01ch,01eh,027h,073h,000h	; c199  wr<..'s.
	defb 077h,072h,038h,038h,01ch,01ch,01ch,000h	; c1a1  wr88....
	defb 067h,067h,04eh,05dh,039h,073h,073h,000h	; c1a9  ggN]9ss.

; ----------------------------------------------------------------------
; DATOS sobra_c1b1: Restos: cuatro bytes y un relleno de 00 00 FF FF y ceros
;   0xc1b1..0xc200  (79 bytes)
DATA_sobra_c1b1:
	defb 048h,03eh,00dh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; c1b1  H>..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1f1  ...............

; ======================================================================
; CODIGO 0xc200..0xc3c5  (453 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PARTIDA NUEVA Y BUCLE DEL JUEGO =====
; ----------------------------------------------------------------------
partida_nueva:		; Entrada desde el menu (0xEE85): variables de partida nueva, combinacion al azar y el marcador
	ld hl,0e32bh		;c200   ; las variables de partida (vidas, reloj, salas, balas, inventario, objetos) desde 0xE32B
	ld de,0e93bh		;c203   ; a 0xE93B
	ld bc,00045h		;c206   ; 0x45 bytes
	ldir		;c209   ; copia
	call reactor_vacio		;c20b   ; el dibujo del reactor, sin las piezas (0xD725)
	ld a,r		;c20e   ; R: la combinacion de los interruptores del final sale al azar
	ld (0e91bh),a		;c210   ; 0xE91B la combinacion de los 8 interruptores del final (al azar con R al empezar)
	ld hl,0e370h		;c213   ; la ficha de vuelta de Bowls = la de partida nueva
	ld de,0e380h		;c216   ; a la de vuelta (0xE380)
	ld bc,00010h		;c219   ; 16 bytes
	ldir		;c21c   ; copia
	ld e,010h		;c21e   ; las tres figuras fijas del marcador: el dibujo 0x8C en la columna 0x10...
	ld a,010h		;c220   ; el dibujo 0x7C + 0x10
	call pinta_marcador		;c222   ; pinta_marcador: Pinta el dibujo 0x7C + A en el marcador (VRAM) en la columna E
	ld e,030h		;c225   ; ...el 0x8D en la 0x30...
	ld a,011h		;c227   ; el 0x7C + 0x11
	call pinta_marcador		;c229   ; pinta_marcador: Pinta el dibujo 0x7C + A en el marcador (VRAM) en la columna E
	ld e,040h		;c22c   ; ...y el 0x8E en la 0x40
	ld a,012h		;c22e   ; el 0x7C + 0x12
	call pinta_marcador		;c230   ; pinta_marcador: Pinta el dibujo 0x7C + A en el marcador (VRAM) en la columna E
empieza_vida:		; Al empezar y tras cada muerte: la sala de vuelta, con Bowls donde se le dejo
	call borra_bufer		;c233   ; el bufer de la pantalla a cero y el marco de arriba
	ld hl,0e380h		;c236   ; la ficha de Bowls (el primer objeto) desde la de vuelta
	ld de,0e3a0h		;c239   ; a la primera ficha
	ld bc,00010h		;c23c   ; 16 bytes
	ldir		;c23f   ; copia
	ld a,(0e942h)		;c241   ; la sala de vuelta pasa a ser la actual
	ld (0e911h),a		;c244   ; 0xE911 la sala actual
	and a			;c247   ; sin acarreo: con los objetos de la sala
	call monta_sala		;c248   ; monta la sala en el bufer
	call vuelca		;c24b   ; y la vuelca entera a la VRAM
	ld a,(0e93bh)		;c24e   ; las vidas en el marcador: la cifra (0x30 + vidas)...
	add a,030h		;c251   ; la cifra
	ld de,00028h		;c253   ; ...en la VRAM 0x0028
	ld c,001h		;c256   ; una letra
	call 0ec42h		;c258   ; a la VRAM (0xEC42)
bucle:		; Un cuadro del juego: los objetos se mueven, se borran del bufer, se pintan, se vuelcan y el reloj
	ld sp,0f300h		;c25b   ; la pila de nuevo arriba: algunas rutinas salen del bucle sin volver (cambio de sala, muerte)
	ld hl,0e500h		;c25e   ; la lista de dibujo del cuadro empieza vacia
	ld (0e900h),hl		;c261   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	call objetos		;c264   ; cada objeto, su manejador (tabla 0xCF7E)
	call repone_fondos		;c267   ; el fondo que tapaba cada objeto se repone en el bufer
	push ix		;c26a   ; la ficha de la vuelta anterior...
	call vuelca_objetos		;c26c   ; los trozos del bufer que han cambiado, a la VRAM
	pop ix		;c26f   ; ...se conserva
	call pinta_objetos		;c271   ; los objetos se pintan en el bufer en su sitio nuevo
	call bordes		;c274   ; si Bowls sale por un borde, la sala vecina
	call reloj		;c277   ; el reloj, STOP y CTRL+STOP
	call altavoz		;c27a   ; el sonido del altavoz
	jr bucle		;c27d   ; el cuadro siguiente
reloj:		; El reloj del marcador: baja un minuto cada 4 x 0xE941 cuadros; a 0:00 se acaba la partida
	ld hl,0e941h		;c27f   ; cuadros que le quedan al paso
	dec (hl)			;c282   ; un cuadro menos
	jr nz,teclas_stop		;c283   ; aun no
	dec hl			;c285   ; la cuenta de 4
	dec (hl)			;c286   ; una de 4 menos
	jr nz,teclas_stop		;c287   ; aun no
	ld (hl),004h		;c289   ; otra vez 4
	dec hl			;c28b   ; las unidades de minuto
	dec (hl)			;c28c   ; la unidad de minuto baja
	ld a,(hl)			;c28d   ; y se mira
	cp 030h		;c28e   ; por debajo de '0'?
	jr nc,pinta_reloj		;c290   ; sigue en '0'-'9': a pintar
	ld (hl),039h		;c292   ; pasa a '9' y baja la decena
	dec hl			;c294   ; la decena
	dec (hl)			;c295   ; baja
	ld a,(hl)			;c296   ; y se mira
	cp 030h		;c297   ; por debajo de '0'?
	jr nc,pinta_reloj		;c299   ; sigue en '0'-'5'
	ld (hl),035h		;c29b   ; pasa a '5' (minutos de 0 a 59) y baja la hora
	dec hl			;c29d   ; se salta el ':'
	dec hl			;c29e   ; la hora
	dec (hl)			;c29f   ; baja
	ld a,(hl)			;c2a0   ; y se mira
	cp 030h		;c2a1   ; la hora por debajo de '0': se acabo el tiempo
	jp c,fin_partida		;c2a3   ; fin de la partida
pinta_reloj:		; El reloj en el marcador: 4 letras en la VRAM 0x0170
	ld ix,0e93ch		;c2a6   ; 0xE93C el reloj del marcador (H:MM en letras)
	ld c,004h		;c2aa   ; 4 letras
	ld de,00170h		;c2ac   ; en la VRAM 0x0170
	call 0ec3fh		;c2af   ; se escriben (0xEC3F)
teclas_stop:		; STOP para el juego hasta que se pulse una tecla; CTRL+STOP acaba la partida
	ld a,007h		;c2b2   ; fila 7 del teclado
	call 00141h		;c2b4   ; SNSMAT
	bit 4,a		;c2b7   ; bit 4: STOP
	jr nz,L_C2C1		;c2b9   ; no pulsado
	call 00156h		;c2bb   ; vacia el bufer del teclado...
	call 0009fh		;c2be   ; ...y espera una tecla (CHGET)
L_C2C1:
	call 00156h		;c2c1   ; y otra vez vacio
	call 000b7h		;c2c4   ; BREAKX: CTRL+STOP
	jp c,fin_partida		;c2c7   ; acaba la partida
	ret			;c2ca   ; sigue el juego

; ----------------------------------------------------------------------
; ===== LOS SPRITES DE LOS OBJETOS =====
; ----------------------------------------------------------------------
sprite_16:		; Prepara el dibujo de 16 pixeles (2 bytes por fila) del objeto IX: su cuadro en HL, su sitio en la lista
	ld b,002h		;c2cb   ; 2 bytes por fila
	jr L_C2D1		;c2cd   ; sigue
sprite_24:		; Lo mismo para 24 pixeles (3 bytes por fila)
	ld b,003h		;c2cf   ; 3 bytes por fila
L_C2D1:
	push bc			;c2d1   ; B = bytes por fila
	ld a,(ix+00bh)		;c2d2   ; el alto en caracteres...
	add a,a			;c2d5   ; ...por 8 = filas
	add a,a			;c2d6   ; x 4
	add a,a			;c2d7   ; x 8
	push af			;c2d8   ; se guarda: filas
	ld c,a			;c2d9   ; C = filas
	xor a			;c2da   ; se multiplica por B sumando
L_C2DB:
	add a,c			;c2db   ; filas x bytes por fila = bytes de un cuadro
	djnz L_C2DB		;c2dc   ; B veces
	ld b,(ix+005h)		;c2de   ; el cuadro + 1: la direccion base apunta un cuadro antes del primero
	inc b			;c2e1   ; el cuadro + 1
	ld e,a			;c2e2   ; DE = bytes por cuadro
	ld d,000h		;c2e3
L_C2E5:
	add hl,de			;c2e5   ; HL = base + tamano x (cuadro + 1)
	djnz L_C2E5		;c2e6   ; un cuadro mas cada vuelta
	pop bc			;c2e8   ; B = bytes por fila
	ld c,(ix+00dh)		;c2e9   ; C = las banderas (bit 0: mira a la izquierda)
	pop de			;c2ec   ; D = filas
	push hl			;c2ed   ; el dibujo...
	ld hl,(0e900h)		;c2ee   ; donde va este dibujo en la lista del cuadro
	ld (ix+006h),l		;c2f1   ; apuntado en la ficha: ahi se guarda tambien lo que tapa
	ld (ix+007h),h		;c2f4   ; ficha +0x07 donde esta en el bufer (alto)
	push hl			;c2f7   ; ...y la lista
	pop iy		;c2f8
	ld a,(ix+001h)		;c2fa   ; X que no cae en un caracter justo...
	and 007h		;c2fd   ; los 3 bits bajos de la X: el desplazamiento
	jr z,L_C302		;c2ff   ; justo: el mismo ancho
	inc d			;c301   ; ...ocupa un byte mas
L_C302:
	ld (ix+008h),d		;c302   ; el ancho en bytes que ocupa en el bufer
	ld (0e912h),ix		;c305   ; la ficha se guarda: IX pasa a ser el dibujo
	pop ix		;c309   ; IX = el dibujo
	ret z			;c30b   ; X justa: se copia sin desplazar
	cp 005h		;c30c   ; la X dentro del byte (1-7): de 1 a 4 se desplaza a la derecha...
	jr nc,L_C313		;c30e   ; de 5 a 7: a la izquierda
	sub 005h		;c310   ; ...y de 5 a 7 a la izquierda (8 - X)
	cpl			;c312   ; 8 - X...
L_C313:
	add a,a			;c313   ; 8 bytes de instrucciones por paso de desplazamiento
	add a,a			;c314   ; ...x 8 bytes de instrucciones...
	add a,a			;c315   ; ...por paso
	ld (L_C3A2+1),a		;c316   ; el salto del jr de 0xC3A2: entra en la serie de desplazamientos donde toque
	inc a			;c319   ; sin cero: hay que desplazar
	ret			;c31a   ; con NZ: hay que desplazar
dibuja_16:		; Copia el cuadro del objeto IX (16 pixeles) a la lista del cuadro, desplazado y volteado si hace falta
	call sprite_16		;c31b   ; sprite_16: Prepara el dibujo de 16 pixeles (2 bytes por fila) del objeto IX: su c
	jr z,copia_16		;c31e   ; X justa: sin desplazar
	ld a,c			;c320   ; las banderas: bit 0 volteado
L_C321:
	bit 0,a		;c321   ; mira a la derecha: los bytes tal cual
	jr nz,L_C32D		;c323   ; volteado
	ld c,(ix+000h)		;c325   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld d,(ix+001h)		;c328   ; ficha +0x01 X
	jr L_C337		;c32b   ; a desplazar
L_C32D:
	ld h,0e8h		;c32d   ; mira a la izquierda: los dos bytes al reves...
	ld l,(ix+000h)		;c32f   ; ...con la tabla 0xE800 que invierte los bits
	ld d,(hl)			;c332   ; el segundo byte invertido, primero
	ld l,(ix+001h)		;c333   ; ficha +0x01 X
	ld c,(hl)			;c336   ; el primero invertido, segundo
L_C337:
	call desplaza		;c337   ; desplaza los dos bytes con su tercero
	ld (iy+000h),c		;c33a   ; tres bytes por fila a la lista
	ld (iy+001h),d		;c33d   ; el segundo...
	ld (iy+002h),e		;c340   ; ...y el tercero
	inc iy		;c343   ; tres bytes mas en la lista
	inc iy		;c345
	inc iy		;c347
	inc ix		;c349   ; la fila siguiente del dibujo
	inc ix		;c34b   ; dos bytes mas en el dibujo
	djnz L_C321		;c34d   ; la fila siguiente
	ld (0e900h),iy		;c34f   ; el final de la lista
	ld ix,(0e912h)		;c353   ; vuelve la ficha a IX
	ret			;c357   ; ya esta
copia_16:		; Sin desplazar: dos bytes por fila, tal cual o volteados
	bit 0,c		;c358   ; volteado?
	jr nz,copia_16_volteado		;c35a   ; si
L_C35C:
	ld d,(ix+000h)		;c35c   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld e,(ix+001h)		;c35f   ; ficha +0x01 X
	ld (iy+000h),d		;c362   ; a la lista tal cual
	ld (iy+001h),e		;c365   ; el segundo
	inc ix		;c368   ; dos bytes mas en el dibujo
	inc ix		;c36a
	inc iy		;c36c   ; y en la lista
	inc iy		;c36e
	djnz L_C35C		;c370   ; la fila siguiente
	ld (0e900h),iy		;c372   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ld ix,(0e912h)		;c376   ; 0xE912 la ficha que se esta dibujando
	ret			;c37a   ; ya esta
copia_16_volteado:		; Sin desplazar y mirando a la izquierda: cada byte invertido y los dos cambiados de sitio
	ld h,0e8h		;c37b   ; la tabla de inversion
L_C37D:
	ld l,(ix+000h)		;c37d   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld e,(hl)			;c380   ; el primero invertido...
	ld l,(ix+001h)		;c381   ; ficha +0x01 X
	ld d,(hl)			;c384   ; ...y el segundo
	ld (iy+000h),d		;c385   ; al reves en la lista
	ld (iy+001h),e		;c388   ; el otro
	inc ix		;c38b   ; dos bytes mas en el dibujo
	inc ix		;c38d
	inc iy		;c38f   ; y en la lista
	inc iy		;c391
	djnz L_C37D		;c393   ; la fila siguiente
	ld (0e900h),iy		;c395   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ld ix,(0e912h)		;c399   ; 0xE912 la ficha que se esta dibujando
	ret			;c39d   ; ya esta
desplaza:		; Desplaza C, D (y L) con E de relleno: el jr de 0xC3A2 salta al numero de pasos que toque
	ld l,000h		;c39e   ; el byte de la izquierda empieza vacio
L_C3A0:
	ld e,000h		;c3a0   ; y el de la derecha
L_C3A2:
	jr L_C3A2		;c3a2   ; jr reescrito por 0xC316: aqui no hay salto fijo
a_derecha:		; 4 pasos a la derecha de 1 bit (se entra en el que toque)
	srl l		;c3a4   ; paso 1: un bit a la derecha por los cuatro bytes
	rr c		;c3a6
	rr d		;c3a8
	rr e		;c3aa
	srl l		;c3ac   ; paso 2
	rr c		;c3ae
	rr d		;c3b0
	rr e		;c3b2
	srl l		;c3b4   ; paso 3
	rr c		;c3b6
	rr d		;c3b8
	rr e		;c3ba
	srl l		;c3bc   ; paso 4
	rr c		;c3be
	rr d		;c3c0
	rr e		;c3c2
	ret			;c3c4   ; L, C, D, E: los cuatro bytes de la fila desplazada

; ----------------------------------------------------------------------
; DATOS texto_pomot: Siete bytes de texto en medio del codigo: 'POMOT:E', un
;   resto del fuente
;   0xc3c5..0xc3cc  (7 bytes)
DATA_texto_pomot:
	defb 050h,04fh,04dh,04fh,054h,03ah,045h	; c3c5

; ======================================================================
; CODIGO 0xc3cc..0xc45f  (147 bytes)
; ======================================================================


a_izquierda:		; 3 pasos a la izquierda de 1 bit, y los bytes recolocados
	sla d		;c3cc   ; paso 1: un bit a la izquierda por los cuatro bytes
	rl c		;c3ce
	rl l		;c3d0
	rl e		;c3d2
	sla d		;c3d4   ; paso 2
	rl c		;c3d6
	rl l		;c3d8
	rl e		;c3da
	sla d		;c3dc   ; paso 3
	rl c		;c3de
	rl l		;c3e0
	rl e		;c3e2
	ld h,l			;c3e4   ; los bytes en el orden de los de la derecha
	ld l,e			;c3e5   ; cambiados de sitio
	ld e,d			;c3e6
	ld d,c			;c3e7
	ld c,h			;c3e8
	ret			;c3e9   ; L, C, D, E como a la derecha
repone_fondos:		; Cada objeto pintado devuelve al bufer el fondo que tapaba
	ld ix,0e3a0h		;c3ea   ; la primera ficha
L_C3EE:
	ld a,(ix+000h)		;c3ee   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	cp 0ffh		;c3f1   ; 0xFF: fin de la lista
	ret z			;c3f3   ; fin
	cp 0feh		;c3f4   ; 0xFE: ficha libre
	jr z,L_C3FF		;c3f6   ; libre: la siguiente
	ld a,(ix+007h)		;c3f8   ; sin sitio en el bufer: no se pinto
	and a			;c3fb   ; tiene sitio?
	call nz,repone_fondo		;c3fc   ; repone_fondo: El fondo que guardo el objeto IX vuelve al bufer
L_C3FF:
	ld de,00010h		;c3ff   ; la ficha siguiente
	add ix,de		;c402   ; 16 bytes mas
	jr L_C3EE		;c404   ; sigue
repone_fondo:		; El fondo que guardo el objeto IX vuelve al bufer
	ld a,0b1h		;c406   ; 0xB1 = or c: mezcla
	ld (lc426h),a		;c408   ; en el bucle de copia (0xC426)
	call sitio_objeto		;c40b   ; sitio_objeto: DE = el objeto en el bufer de la zona de juego (0x4280 + X/8 + Y/8 x 3
	call copia_bloque		;c40e   ; copia_bloque: Intercambia B bytes por fila, C filas, entre el bufer (filas de 32 byt
	bit 7,(ix+00dh)		;c411   ; objeto sin fondo guardado (bit 7): ya esta
	ret nz			;c415   ; si: ya esta
	ld a,079h		;c416   ; 0x79 = ld a,c: copia
	ld (lc426h),a		;c418   ; en la copia
	push hl			;c41b   ; el dibujo, a un lado
	call sitio_bufer		;c41c   ; donde esta el objeto en el bufer
	ex de,hl			;c41f   ; DE = el bufer
	pop hl			;c420   ; HL = el dibujo
copia_bloque:		; Intercambia B bytes por fila, C filas, entre el bufer (filas de 32 bytes) y la lista
	push bc			;c421   ; se guardan los punteros de la fila
	push de			;c422
L_C423:
	ld c,(hl)			;c423   ; lo del bufer...
	ld a,(de)			;c424   ; ...por lo de la lista...
	ld (hl),a			;c425   ; al bufer
L_C426:
	or c			;c426   ; or c / ld a,c: segun 0xC406 y 0xC416
	ld (de),a			;c427   ; a la lista
	inc hl			;c428   ; el siguiente
	inc de			;c429
	djnz L_C423		;c42a   ; B bytes
	ex de,hl			;c42c   ; la lista al lado
	pop hl			;c42d   ; el principio de la fila del bufer
	ld c,020h		;c42e   ; la fila siguiente del bufer: 32 bytes mas
	add hl,bc			;c430   ; 32 bytes mas
	ex de,hl			;c431   ; de nuevo en DE
	pop bc			;c432   ; el ancho
	dec c			;c433   ; una fila menos
	jr nz,copia_bloque		;c434   ; sigue
	ret			;c436   ; ya esta
sitio_objeto:		; DE = el objeto en el bufer de la zona de juego (0x4280 + X/8 + Y/8 x 32), HL su lista, B, C su tamano
	ld e,(ix+001h)		;c437   ; la X y la Y como palabra...
	ld d,(ix+002h)		;c43a   ; ficha +0x02 Y
	srl d		;c43d   ; ...entre 8: el byte
	rr e		;c43f   ; /2
	srl d		;c441   ; /4
	rr e		;c443
	srl d		;c445   ; /8
	rr e		;c447
	ld hl,04280h		;c449   ; 0x4280: la zona de juego dentro del bufer
	add hl,de			;c44c   ; + 0x4280
	ex de,hl			;c44d   ; DE = el bufer
	ld l,(ix+006h)		;c44e   ; y lo guardado en la lista
	ld h,(ix+007h)		;c451   ; ficha +0x07 donde esta en el bufer (alto)
	ld a,(ix+00bh)		;c454   ; alto en caracteres x 8 = filas
	add a,a			;c457   ; x 4
	add a,a			;c458   ; x 8
	add a,a			;c459
	ld c,a			;c45a   ; C = filas
	ld b,(ix+008h)		;c45b   ; ficha +0x08 ancho en bytes del dibujo
	ret			;c45e   ; HL = la lista, B ancho, C filas

; ----------------------------------------------------------------------
; DATOS alto_tipo: El alto (en caracteres) de cada tipo de objeto, del 0 al 24
;   (0xC553)
;   0xc45f..0xc478  (25 bytes)
DATA_alto_tipo:
	defb 004h,003h,003h,003h,003h,003h,003h,004h,003h,002h,003h,003h,002h,002h,003h,002h	; c45f  ................
	defb 002h,003h,003h,002h,003h,001h,002h,003h,001h	; c46f  .........

; ======================================================================
; CODIGO 0xc478..0xc5f5  (381 bytes)
; ======================================================================


ficha_libre:		; Busca una ficha libre (0xFE) o la del final de la lista, y la deja a cero
	ld ix,0e3a0h		;c478   ; la primera ficha (Bowls)
	ld de,00010h		;c47c   ; 16 bytes
L_C47F:
	add ix,de		;c47f   ; la siguiente (la primera es Bowls)
	ld a,(ix+000h)		;c481   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	cp 0feh		;c484   ; 0xFE o 0xFF?
	jr c,L_C47F		;c486   ; un tipo normal: sigue
	jr z,L_C48E		;c488   ; 0xFE: libre
	ld (ix+010h),0ffh		;c48a   ; 0xFF: la de despues pasa a ser el final
L_C48E:
	push ix		;c48e   ; los 16 bytes a cero
	pop hl			;c490   ; HL = la ficha
	ld b,010h		;c491   ; 16 bytes
L_C493:
	ld (hl),000h		;c493   ; a cero
	inc hl			;c495
	djnz L_C493		;c496   ; todos
	ret			;c498   ; IX = la ficha nueva
monta_sala:		; Dibuja la sala 0xE911 en el bufer (con acarreo, sin objetos) y los objetos del juego que hay en ella
	call dibuja_sala		;c499   ; dibuja_sala: Recorre la sala A de la lista de 0xA88B: dibujos en el bufer y objetos
L_C49C:
	push af			;c49c   ; las fichas de la sala, sin sitio en el bufer
	xor a			;c49d   ; cero
	ld (0e94ah),a		;c49e   ; 0xE94A el ascensor ya colocado en la sala
	ld iyh,a		;c4a1
	ld a,(0e911h)		;c4a3   ; los 16 objetos del juego (0xE950): sala, Y, X
	ld hl,0e950h		;c4a6   ; 0xE950 los 16 objetos del juego: sala, Y, X (0xFF en la sala = lo lleva Bowls)
	ld b,010h		;c4a9   ; 16 objetos
L_C4AB:
	cp (hl)			;c4ab   ; esta en esta sala?
	call z,dibuja_objeto		;c4ac   ; se dibuja (0xC509)
	inc hl			;c4af   ; el siguiente (3 bytes)
	inc hl			;c4b0
	inc hl			;c4b1
	djnz L_C4AB		;c4b2   ; todos
	ld b,a			;c4b4   ; B = la sala
	pop af			;c4b5   ; el acarreo de la entrada
	ret c			;c4b6   ; con acarreo: no se crean objetos
	ld iy,0e3a0h		;c4b7   ; la primera ficha: Bowls
	ld a,(iy+000h)		;c4bb   ; el tipo de la primera ficha
	and a			;c4be   ; 0 = Bowls a pie
	jr nz,pon_vagoneta		;c4bf   ; Bowls en la vagoneta (tipo 0x00 es Bowls; otro tipo, ya montado)
	ld a,(0e946h)		;c4c1   ; la vagoneta esta en esta sala?
	and 07fh		;c4c4   ; la sala sin el bit del sentido
	cp b			;c4c6   ; la de ahora?
	ret nz			;c4c7   ; no
pon_vagoneta:		; La vagoneta en la sala: dos fichas de tipo 27 (delante y detras)
	call ficha_libre		;c4c8   ; ficha_libre: Busca una ficha libre (0xFE) o la del final de la lista, y la deja a c
	ld (ix+000h),01bh		;c4cb   ; tipo 27
	ld (ix+002h),070h		;c4cf   ; Y = 0x70
	ld a,(0e945h)		;c4d3   ; su X guardada
	ld (ix+001h),a		;c4d6   ; ficha +0x01 X
	ld (ix+00bh),004h		;c4d9   ; 4 caracteres de alto
	ld a,(0e946h)		;c4dd   ; mirando a la izquierda?
	bit 7,a		;c4e0   ; bit 7: mira a la izquierda
	jr z,L_C4E8		;c4e2   ; no
	set 0,(ix+00dh)		;c4e4   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
L_C4E8:
	set 7,(ix+00dh)		;c4e8   ; sin fondo guardado
	push ix		;c4ec   ; la segunda ficha, copia de la primera
	pop de			;c4ee   ; DE = la ficha
	ld hl,00010h		;c4ef   ; 16 bytes mas alla
	ld c,l			;c4f2   ; C = 16
	add hl,de			;c4f3   ; HL = la segunda
	ex de,hl			;c4f4   ; al reves para el ldir
	ldir		;c4f5   ; copia
	ld (ix+020h),0ffh		;c4f7   ; y la lista se acaba detras
	ld a,(iy+000h)		;c4fb   ; con Bowls montado...
	and a			;c4fe   ; Bowls a pie?
	ret z			;c4ff   ; si: ya esta
	ld (ix+005h),001h		;c500   ; ...el cuadro 1
	ld (ix+009h),001h		;c504   ; ficha +0x09 contador
	ret			;c508   ; ya esta
dibuja_objeto:		; El objeto del juego que esta en esta sala: su dibujo (0x8C - numero) en su sitio
	push af			;c509   ; se guarda todo
	push bc			;c50a
	push hl			;c50b
	inc hl			;c50c   ; su Y y su X
	ld d,(hl)			;c50d   ; la Y en D
	inc hl			;c50e
	ld e,(hl)			;c50f   ; la X en E
	ld a,08ch		;c510   ; el dibujo 0x8C menos lo que falta del bucle: 0x7C + numero de objeto
	sub b			;c512   ; menos la vuelta del bucle (16, 15...)
	call pinta_dibujo		;c513   ; pinta_dibujo: Pinta el dibujo A de la tabla 0x7338 en el bufer, en la columna D, fil
	pop hl			;c516   ; se recupera
	pop bc			;c517
L_C518:
	pop af			;c518   ; A como estaba
	ret			;c519   ; ya esta

; ----------------------------------------------------------------------
; ===== LAS SALAS =====
; ----------------------------------------------------------------------
dibuja_sala:		; Recorre la sala A de la lista de 0xA88B: dibujos en el bufer y objetos a fichas (0xFF acaba)
	ld b,a			;c51a   ; la sala...
	inc b			;c51b   ; ...+ 1: cuantas 0xFF hay que saltar
	ld hl,05b80h		;c51c   ; la lista de rectangulos solidos empieza en 0x5B80 (baja)
	ld (0c5f7h),hl		;c51f   ; 0xC5F7 el final de la lista de rectangulos solidos (baja desde 0x5B80)
	ld hl,0a88bh		;c522   ; la lista de salas
	ld a,0ffh		;c525   ; 0xFF
	jr c,L_C538		;c527   ; con acarreo no se tocan las fichas
	ld (0e3b0h),a		;c529   ; sin acarreo: la lista de fichas acaba detras de Bowls
	jr L_C538		;c52c   ; a buscar
salta_objeto:		; Con acarreo, los objetos de la sala se saltan (5 bytes)
	inc hl			;c52e   ; 5 bytes: Y, X, contador, banderas y el siguiente
	inc hl			;c52f
	inc hl			;c530
	inc hl			;c531
	inc hl			;c532
	jr entrada_sala		;c533   ; la entrada siguiente
busca_sala:		; Salta tantas salas (0xFF) como diga B
	ld c,a			;c535   ; C = 0xFF
	cpir		;c536   ; busca el 0xFF que acaba la sala
L_C538:
	djnz busca_sala		;c538   ; B salas
entrada_sala:		; Cada entrada de la sala: 0xFF acaba, >= 0xE0 es un objeto y lo demas un dibujo
	ld a,(hl)			;c53a   ; la entrada
	push af			;c53b   ; se guarda con las banderas de la entrada
	cp 0ffh		;c53c   ; 0xFF: fin de la sala
	jr z,L_C518		;c53e   ; 0xFF: fin
	cp 0e0h		;c540   ; por debajo de 0xE0: un dibujo
	jr c,entrada_dibujo		;c542   ; dibujo
	pop af			;c544   ; un objeto, pero con acarreo se salta
	jr c,salta_objeto		;c545   ; con acarreo: el objeto se salta
	push af			;c547   ; sin acarreo: se crea
	and 01fh		;c548   ; el tipo
	push hl			;c54a   ; el puntero a la sala
	ex af,af'			;c54b   ; el tipo, al otro A
	call ficha_libre		;c54c   ; una ficha libre
	ex af,af'			;c54f   ; recuperado
	ld (ix+000h),a		;c550   ; el tipo en la ficha
	ld hl,0c45fh		;c553   ; su alto (tabla 0xC45F)
	call suma_a		;c556   ; suma_a: HL = HL + A
	ld l,(hl)			;c559   ; el alto
	ld (ix+00bh),l		;c55a   ; ficha +0x0B alto en caracteres
	pop hl			;c55d   ; el puntero
	inc hl			;c55e   ; segundo byte: la Y (multiplo de 8)...
	ld a,(hl)			;c55f   ; la Y y el dy
	and 0f8h		;c560   ; la Y
	ld (ix+002h),a		;c562   ; ficha +0x02 Y
	ld a,(hl)			;c565   ; el dy
	call signo3		;c566   ; ...y el dy en los 3 bits bajos (con signo)
	ld (ix+004h),a		;c569   ; ficha +0x04 dy
	inc hl			;c56c   ; tercer byte: la X...
	ld a,(hl)			;c56d   ; la X y el dx
	and 0f8h		;c56e   ; la X
	ld (ix+001h),a		;c570   ; ficha +0x01 X
	ld a,(hl)			;c573   ; el dx
	call signo3		;c574   ; ...y el dx
	ld (ix+003h),a		;c577   ; ficha +0x03 dx
	jr nc,L_C580		;c57a   ; dx negativo: mira a la izquierda
	set 0,(ix+00dh)		;c57c   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
L_C580:
	inc hl			;c580   ; cuarto byte: el contador (6 bits)...
	ld a,(hl)			;c581   ; el byte del contador
	and 03fh		;c582   ; 6 bits
	ld (ix+009h),001h		;c584   ; ficha +0x09 contador
	ld (ix+00ah),a		;c588   ; ficha +0x0A valor inicial del contador
	ld a,(hl)			;c58b   ; ...y el color en los dos de arriba
	rlca			;c58c   ; los dos bits de arriba...
	rlca			;c58d
	and 003h		;c58e   ; ...abajo
	or 040h		;c590   ; color 0x40 + esos dos bits
	inc hl			;c592   ; el quinto byte
	bit 7,(hl)		;c593   ; quinto byte: bit 7, otro bit de color...
	jr z,L_C599		;c595   ; sin el bit 7
	or 004h		;c597   ; con el: +4
L_C599:
	ld (ix+00ch),a		;c599   ; ficha +0x0C color
	ld a,(hl)			;c59c   ; ...y el segundo contador
	and 07fh		;c59d   ; 7 bits
	ld (ix+00eh),a		;c59f   ; ficha +0x0E segundo contador / banderas
	ld (ix+00fh),001h		;c5a2   ; ficha +0x0F cuenta del segundo contador
	inc hl			;c5a6   ; la entrada siguiente
	pop af			;c5a7   ; la entrada guardada
	jr entrada_sala		;c5a8   ; la entrada siguiente
entrada_dibujo:		; Un dibujo de la sala: numero, X y cuenta, Y y banderas (y a veces un cuarto byte con la cuenta)
	ex af,af'			;c5aa   ; el numero de dibujo, al otro A
	inc hl			;c5ab   ; segundo byte: la X (5 bits)...
	ld a,(hl)			;c5ac   ; el segundo byte
	and 01fh		;c5ad   ; la columna
	ld d,a			;c5af   ; en D
	ld a,(hl)			;c5b0   ; ...y 3 bits de la cuenta
	rlca			;c5b1   ; los 3 bits de arriba...
	rlca			;c5b2
	rlca			;c5b3
	inc hl			;c5b4   ; el tercer byte
	and 007h		;c5b5   ; ...abajo
	bit 5,(hl)		;c5b7   ; tercer byte, bit 5: el cuarto bit de la cuenta
	jr z,L_C5BD		;c5b9   ; sin el bit 5
	or 008h		;c5bb   ; con el: +8
L_C5BD:
	ld b,a			;c5bd   ; B = la cuenta - 1
	inc b			;c5be   ; cuantas veces se pinta
	ld a,(hl)			;c5bf   ; tercer byte: la Y (5 bits); bit 7, en vertical; bit 6, volteado
	ld c,a			;c5c0   ; C = el tercer byte
	and 01fh		;c5c1   ; la fila
	ld e,a			;c5c3   ; en E
	ld iyh,000h		;c5c4   ; IYH = 0: sin voltear
	ld a,b			;c5c7   ; la cuenta
	dec a			;c5c8   ; una sola vez?
	jr nz,L_C5DC		;c5c9   ; una sola vez y el bit 7: hay un cuarto byte
	bit 7,c		;c5cb   ; y el bit 7?
	jr z,L_C5DC		;c5cd   ; no
	inc hl			;c5cf   ; el cuarto byte
	ld a,(hl)			;c5d0   ; que da el volteado...
	ld iyh,a		;c5d1
	rra			;c5d3   ; ...y la cuenta (bits 3-5)
	rra			;c5d4   ; los bits 3-5...
	rra			;c5d5
	and 007h		;c5d6
	inc a			;c5d8   ; + 1
	ld b,a			;c5d9   ; la cuenta de verdad
	res 7,c		;c5da   ; sin el bit 7
L_C5DC:
	ex af,af'			;c5dc   ; el numero de dibujo
	call solido		;c5dd   ; lo solido del dibujo, a la lista de rectangulos
	inc hl			;c5e0   ; la entrada siguiente
	push hl			;c5e1   ; se guarda
L_C5E2:
	push af			;c5e2   ; cada vez: se guarda todo
	push de			;c5e3
	push bc			;c5e4
	call pinta_dibujo		;c5e5   ; pinta el dibujo
	pop bc			;c5e8   ; se recupera
	pop de			;c5e9
	call avanza		;c5ea   ; y avanza X o Y para el siguiente
	pop af			;c5ed   ; el dibujo
	djnz L_C5E2		;c5ee   ; B veces
	pop hl			;c5f0   ; la entrada siguiente
	pop af			;c5f1   ; la de la pila
	jp entrada_sala		;c5f2   ; entrada_sala: Cada entrada de la sala: 0xFF acaba, >= 0xE0 es un objeto y lo demas u

; ----------------------------------------------------------------------
; DATOS pila_choques: La SP guardada mientras se usa la pila para la lista de
;   rectangulos solidos (0xC630) y el puntero a esa lista, que baja desde
;   0x5B80 (0xC51C)
;   0xc5f5..0xc5f9  (4 bytes)
DATA_pila_choques:
	defb 044h,020h,041h,02ch	; c5f5

; ======================================================================
; CODIGO 0xc5f9..0xc825  (556 bytes)
; ======================================================================


solido_de:		; Lo mismo con el byte de HL
	ld a,(hl)			;c5f9   ; el numero de dibujo
solido:		; Si el dibujo A es solido (bit 6), apunta su rectangulo en la lista que baja desde 0x5B80
	push af			;c5fa   ; se guarda todo
	push hl			;c5fb
	push de			;c5fc
	ld hl,07338h		;c5fd   ; la tabla de dibujos
	call suma_2a		;c600   ; suma_2a: HL = HL + 2A (indice en una tabla de palabras)
	ld a,c			;c603   ; las banderas de la entrada...
	and 0c0h		;c604   ; ...solo los bits 6 y 7
	ld c,a			;c606   ; en C
	ld a,(hl)			;c607   ; la direccion del dibujo
	inc hl			;c608   ; la direccion del dibujo
	ld h,(hl)			;c609
	ld l,a			;c60a
	ld a,(hl)			;c60b   ; el ancho
	inc hl			;c60c   ; el alto
	bit 7,(hl)		;c60d   ; compuesto: cada parte
	jr nz,solido_compuesto		;c60f   ; compuesto
	ld l,(hl)			;c611   ; su ancho y su alto
	ld h,e			;c612   ; H = la columna
	ld e,a			;c613   ; E = el ancho
	bit 7,c		;c614   ; en vertical?
	jr nz,L_C619		;c616   ; si
	ld a,l			;c618   ; en horizontal: el ancho
L_C619:
	or c			;c619   ; con las banderas
	ld c,a			;c61a   ; en C
	bit 6,c		;c61b   ; bit 6: solido
	jr z,L_C644		;c61d   ; no solido: nada
	push bc			;c61f   ; se guarda
	and 01fh		;c620   ; el tamano
	ld c,a			;c622   ; en C
	xor a			;c623   ; se multiplica por la cuenta
L_C624:
	add a,c			;c624   ; el tamano por las veces que se repite
	djnz L_C624		;c625   ; B veces
	pop bc			;c627   ; se recupera
	bit 7,c		;c628   ; en vertical?
	jr z,L_C62F		;c62a   ; no
	ld e,a			;c62c   ; el alto total
	jr L_C630		;c62d   ; sigue
L_C62F:
	ld l,a			;c62f   ; el ancho total
L_C630:
	di			;c630   ; la pila se usa para escribir la lista: sin interrupciones
	ld (0c5f5h),sp		;c631   ; 0xC5F5 la SP guardada mientras se usa la lista de choques
	ld sp,(0c5f7h)		;c635   ; 0xC5F7 el final de la lista de rectangulos solidos (baja desde 0x5B80)
	push de			;c639   ; el rectangulo: Y, alto...
	push hl			;c63a   ; ...X, ancho
	ld (0c5f7h),sp		;c63b   ; el nuevo final de la lista
	ld sp,(0c5f5h)		;c63f   ; 0xC5F5 la SP guardada mientras se usa la lista de choques
	ei			;c643   ; la pila de verdad otra vez
L_C644:
	pop de			;c644   ; se recupera todo
	pop hl			;c645
	pop af			;c646
	ret			;c647   ; ya esta
solido_compuesto:		; Las partes de un dibujo compuesto, cada una con su desplazamiento
	call solido		;c648   ; solido: Si el dibujo A es solido (bit 6), apunta su rectangulo en la lista que
	push bc			;c64b   ; la cuenta
L_C64C:
	push bc			;c64c   ; cada vez
	push hl			;c64d   ; la lista de partes
L_C64E:
	push de			;c64e   ; cada parte
	call desplazamiento		;c64f   ; desplazamiento: Suma a E y D el desplazamiento del byte de HL: 3 bits bajos y 3 altos,
	bit 6,(hl)		;c652   ; bit 6: la ultima
	inc hl			;c654   ; el numero de la parte
	ld b,001h		;c655   ; una vez
	call solido_de		;c657   ; solido_de: Lo mismo con el byte de HL
	pop de			;c65a   ; se recupera
	inc hl			;c65b   ; la parte siguiente
	jr z,L_C64E		;c65c   ; hasta la ultima
	pop hl			;c65e   ; se recupera
	pop bc			;c65f
	call avanza		;c660   ; avanza: El paso de la repeticion: C (5 bits) filas, o columnas con el bit 7
	djnz L_C64C		;c663   ; B veces
	pop bc			;c665   ; se recupera todo
	pop de			;c666
	pop hl			;c667
	pop af			;c668
	ret			;c669   ; ya esta
avanza:		; El paso de la repeticion: C (5 bits) filas, o columnas con el bit 7
	ld a,c			;c66a   ; el paso
	and 01fh		;c66b   ; 5 bits
	bit 7,c		;c66d   ; bit 7: en columnas
	jr nz,L_C674		;c66f   ; si
	add a,e			;c671   ; filas
	ld e,a			;c672
	ret			;c673   ; ya esta
L_C674:
	add a,d			;c674   ; columnas
	ld d,a			;c675
	ret			;c676   ; ya esta
suma_2a:		; HL = HL + 2A (indice en una tabla de palabras)
	add a,a			;c677   ; x 2
	jr nc,suma_a		;c678   ; sin acarreo
	inc h			;c67a   ; con acarreo
suma_a:		; HL = HL + A
	add a,l			;c67b   ; + A
	ld l,a			;c67c
	ret nc			;c67d   ; sin acarreo
	inc h			;c67e   ; con acarreo
	ret			;c67f   ; ya esta
pinta_dibujo:		; Pinta el dibujo A de la tabla 0x7338 en el bufer, en la columna D, fila E (IYH bit 7: volteado)
	ld hl,07338h		;c680   ; la tabla de dibujos
	call suma_2a		;c683   ; suma_2a: HL = HL + 2A (indice en una tabla de palabras)
	ld a,(hl)			;c686   ; la direccion...
	inc hl			;c687
	ld h,(hl)			;c688
	ld l,a			;c689   ; ...en HL
	inc hl			;c68a   ; el segundo byte
	bit 7,(hl)		;c68b   ; bit 7 del segundo byte: compuesto
	dec hl			;c68d   ; el primero
	jr nz,pinta_compuesto		;c68e   ; compuesto
	push de			;c690   ; la posicion
	ex de,hl			;c691   ; en HL
	ld bc,04280h		;c692   ; 0x4280 + fila y columna: ver 0xC6D0
	add hl,bc			;c695   ; + 0x4280
	ex de,hl			;c696   ; en DE
	ld c,(hl)			;c697   ; ancho en caracteres...
	inc hl			;c698   ; el alto
	ld b,(hl)			;c699   ; ...y alto
	inc hl			;c69a   ; los datos
	ld a,iyh		;c69b
	bit 7,a		;c69d   ; volteado (IYH)?
	ld a,04ah		;c69f   ; 0x4A = ld c,d: copia derecha
	jr z,L_C6AC		;c6a1   ; no
	ld a,c			;c6a3   ; volteado: se empieza por el otro lado...
	add a,d			;c6a4   ; la columna + el ancho
	ld d,a			;c6a5
	ld a,e			;c6a6   ; la fila...
	sub 020h		;c6a7   ; ...una menos (32 bytes)
	ld e,a			;c6a9
	ld a,042h		;c6aa   ; ...0x42 = ld b,d: copia al reves
L_C6AC:
	ld (0c7bfh),a		;c6ac   ; el sentido en los cuatro bucles de copia
	ld (0c7e7h),a		;c6af   ; y en 0xC7E6
	ld (0c702h),a		;c6b2   ; y en 0xC701
	ld (0c73ah),a		;c6b5   ; y en 0xC739
	ex de,hl			;c6b8   ; HL = el bufer
	push bc			;c6b9   ; el tamano
	sla c		;c6ba   ; alto x 8 = filas
	sla c		;c6bc   ; x 4
	sla c		;c6be   ; x 8
	call copia_dibujo		;c6c0   ; el dibujo, al bufer de patrones (0x4000)
	pop bc			;c6c3   ; el tamano
	pop hl			;c6c4   ; la posicion
	push de			;c6c5   ; los colores
	ld a,iyh		;c6c6
	bit 7,a		;c6c8   ; volteado?
	jr z,L_C6D0		;c6ca   ; no
	ld a,h			;c6cc   ; la columna...
	add a,c			;c6cd   ; ...+ el ancho...
	dec a			;c6ce   ; ...- 1: se empieza por la ultima columna
	ld h,a			;c6cf   ; en H
L_C6D0:
	xor a			;c6d0   ; la direccion del color: fila/8 x 256 + columna...
	srl h		;c6d1   ; fila / 8 en H, el resto arriba en A
	rra			;c6d3
	srl h		;c6d4
	rra			;c6d6
	srl h		;c6d7
	rra			;c6d9
	or l			;c6da   ; con la columna
	ld l,a			;c6db   ; L
	ld de,04000h		;c6dc   ; ...en el bufer de colores, que empieza en 0x4000 por la otra mitad
	add hl,de			;c6df   ; + 0x4000
	pop de			;c6e0   ; los colores del dibujo
	ld a,(de)			;c6e1   ; el primer byte de color: con el bit 7, un solo color para todo
	bit 7,a		;c6e2   ; bit 7?
	jp z,copia_colores		;c6e4   ; copia_colores: Los colores, al derecho (0xC7DA) o volteados (bit 6)
	and 07fh		;c6e7   ; sin el bit 7
	ld d,a			;c6e9   ; el color en D
	ld a,iyh		;c6ea
	and a			;c6ec   ; 0: transparente
	jr z,L_C6F7		;c6ed   ; color 0: transparente
	and 007h		;c6ef   ; el color de tinta de abajo pasa al fondo
	ld e,a			;c6f1   ; E = la tinta
	ld a,d			;c6f2   ; el color...
	and 0f8h		;c6f3   ; ...sin la tinta...
	or e			;c6f5   ; ...con ella
	ld d,a			;c6f6   ; en D
L_C6F7:
	ld a,d			;c6f7   ; el color para todo el dibujo
rellena:		; Rellena B bytes por fila, C filas, con A (las filas de 32 bytes)
	push bc			;c6f8   ; se guardan ancho, alto y el principio
	push hl			;c6f9
L_C6FA:
	ld (hl),a			;c6fa   ; el color
	inc hl			;c6fb   ; el siguiente
	djnz L_C6FA		;c6fc   ; B bytes
	pop hl			;c6fe   ; el principio de la fila
	ld c,020h		;c6ff   ; 32 bytes...
	adc hl,bc		;c701   ; ...mas (adc reescrito por 0xC6B2: suma o resta)
	pop bc			;c703   ; el tamano
	dec c			;c704   ; una fila menos
	jr nz,rellena		;c705   ; sigue
	ret			;c707   ; ya esta
pinta_compuesto:		; Un dibujo compuesto: el primero y luego cada parte con su desplazamiento hasta el bit 6
	push de			;c708   ; la posicion
	push hl			;c709   ; el dibujo
	ld a,(hl)			;c70a   ; el primero de la lista
	call pinta_dibujo		;c70b   ; pinta_dibujo: Pinta el dibujo A de la tabla 0x7338 en el bufer, en la columna D, fil
	pop hl			;c70e   ; el puntero
L_C70F:
	pop de			;c70f   ; la posicion de partida
	push de			;c710   ; otra vez guardada
	inc hl			;c711   ; el desplazamiento
	call desplazamiento		;c712   ; desplazamiento: Suma a E y D el desplazamiento del byte de HL: 3 bits bajos y 3 altos,
	push hl			;c715   ; el puntero
	inc hl			;c716   ; el numero de la parte
	ld a,(hl)			;c717   ; en A
	call pinta_dibujo		;c718   ; pinta_dibujo: Pinta el dibujo A de la tabla 0x7338 en el bufer, en la columna D, fil
	pop hl			;c71b   ; el puntero
	bit 6,(hl)		;c71c   ; bit 6: la ultima parte
	inc hl			;c71e   ; la siguiente
	jr z,L_C70F		;c71f   ; hasta la ultima
	pop de			;c721   ; la posicion
	ret			;c722   ; ya esta
copia_colores:		; Los colores, al derecho (0xC7DA) o volteados (bit 6)
	ld a,iyh		;c723
	bit 6,a		;c725   ; bit 6: volteado
	jp z,copia		;c727   ; copia: B bytes por fila, C filas, de DE al bufer (filas de 32 bytes)
	ld a,b			;c72a   ; el ancho...
	add a,l			;c72b   ; ...+ la columna...
	dec a			;c72c   ; ...- 1: la ultima
	ld l,a			;c72d   ; en L
L_C72E:
	push bc			;c72e   ; se guardan ancho, alto y el principio
	push hl			;c72f
L_C730:
	ld a,(de)			;c730   ; el color
	ld (hl),a			;c731   ; al bufer
	inc de			;c732   ; el siguiente del dibujo
	dec hl			;c733   ; el anterior del bufer: al reves
	djnz L_C730		;c734   ; B bytes
	pop hl			;c736   ; el principio de la fila
	ld c,020h		;c737   ; 32 bytes...
	adc hl,bc		;c739   ; ...mas (reescrito)
	pop bc			;c73b   ; el tamano
	dec c			;c73c   ; una fila menos
	jr nz,L_C72E		;c73d   ; sigue
	ret			;c73f   ; ya esta
desplazamiento:		; Suma a E y D el desplazamiento del byte de HL: 3 bits bajos y 3 altos, con signo
	ld a,(hl)			;c740   ; el byte
	call signo3		;c741   ; signo3: Los 3 bits bajos de A como numero con signo (-4 a 3)
	add a,e			;c744   ; + E
	ld e,a			;c745   ; E
	ld a,(hl)			;c746   ; el byte otra vez
	rra			;c747   ; los bits 3-5...
	rra			;c748
	rra			;c749
	call signo3		;c74a   ; signo3: Los 3 bits bajos de A como numero con signo (-4 a 3)
	add a,d			;c74d   ; + D
	ld d,a			;c74e   ; D
	ret			;c74f   ; ya esta
signo3:		; Los 3 bits bajos de A como numero con signo (-4 a 3)
	and 007h		;c750   ; 3 bits
	cp 004h		;c752   ; de 0 a 3: positivo
	ret c			;c754   ; ya esta
	or 0fch		;c755   ; de 4 a 7: -4 a -1
	ret			;c757   ; ya esta
sitio_bufer:		; HL = el objeto IX en el bufer (0x4000 + X/8 + Y x 4), B su ancho y C su alto
	ld a,(ix+001h)		;c758   ; ficha +0x01 X
	rra			;c75b   ; X / 8...
	rra			;c75c
	rra			;c75d
	and 01fh		;c75e   ; ...5 bits
	ld l,a			;c760   ; en L
	ld h,000h		;c761   ; H = 0
	ld a,(ix+002h)		;c763   ; ficha +0x02 Y
	rla			;c766   ; Y x 4 (32 bytes por fila de 8)...
	rl h		;c767
	rla			;c769
	rl h		;c76a
	and 0e0h		;c76c
	or l			;c76e   ; con la columna
	ld l,a			;c76f   ; L
	ld de,04000h		;c770   ; el bufer
	add hl,de			;c773   ; + 0x4000
L_C774:
	ld b,(ix+008h)		;c774   ; el ancho...
	ld c,(ix+00bh)		;c777   ; ...y el alto
	ld a,(ix+002h)		;c77a   ; Y que no cae en un caracter justo: uno mas
	and 007h		;c77d   ; Y dentro del caracter
	ret z			;c77f   ; justa: ya esta
	inc c			;c780   ; una fila de caracteres mas
	ret			;c781   ; ya esta
pinta_objetos:		; Recorre las fichas de atras adelante y pinta las que tienen sitio en el bufer
	ld de,01c50h		;c782   ; 0x1C50 + IX - 0xE3A0 da acarreo al pasar de la primera ficha
	add ix,de		;c785   ; + 0x1C50: la ficha anterior
	ld de,0e3a0h		;c787
	add ix,de		;c78a   ; IX - 0x10 (0x1C50 + 0xE3A0 = 0x10000 - 0x10)
	ret c			;c78c   ; pasada la primera: ya esta
	ld a,(ix+000h)		;c78d   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	cp 0feh		;c790   ; libre: se salta
	jr z,pinta_objetos		;c792   ; libre: la anterior
	ld a,(ix+007h)		;c794   ; ficha +0x07 donde esta en el bufer (alto)
	and a			;c797   ; tiene sitio?
	call nz,pinta_objeto		;c798   ; pinta_objeto: El objeto IX en el bufer: guarda el fondo y pinta su dibujo
	jr pinta_objetos		;c79b   ; la anterior
copia_dibujo:		; Copia el dibujo al bufer, al derecho (0xC7DA) o volteado con la tabla 0xE800
	ld a,iyh		;c79d
	bit 6,a		;c79f   ; volteado?
	jr z,copia		;c7a1   ; no: copia derecha
	ld a,b			;c7a3   ; el ancho...
	add a,l			;c7a4   ; ...+ L...
	dec a			;c7a5   ; ...- 1
	ld l,a			;c7a6   ; la ultima columna
	ex de,hl			;c7a7   ; DE = el bufer, HL = el dibujo
	push hl			;c7a8   ; el dibujo...
	pop ix		;c7a9
	ld h,0e8h		;c7ab   ; ...y la tabla de inversion
	and a			;c7ad   ; sin acarreo para el adc
L_C7AE:
	push bc			;c7ae   ; se guardan ancho, alto y el principio
	push de			;c7af
L_C7B0:
	ld l,(ix+000h)		;c7b0   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld a,(hl)			;c7b3   ; el byte invertido
	ld (de),a			;c7b4   ; al bufer
	dec de			;c7b5   ; al reves
	inc ix		;c7b6   ; el siguiente del dibujo
	djnz L_C7B0		;c7b8   ; B bytes
	pop de			;c7ba   ; el principio de la fila
	ld c,020h		;c7bb   ; 32 bytes...
	ex de,hl			;c7bd
	adc hl,bc		;c7be   ; ...mas (reescrito)
	ex de,hl			;c7c0   ; en DE
	pop bc			;c7c1   ; el tamano
	dec c			;c7c2   ; una fila menos
	jr nz,L_C7AE		;c7c3   ; sigue
	push ix		;c7c5   ; DE = detras del dibujo...
	pop de			;c7c7   ; ...los colores
	ret			;c7c8   ; ya esta
pinta_objeto:		; El objeto IX en el bufer: guarda el fondo y pinta su dibujo
	call sitio_objeto		;c7c9   ; sitio_objeto: DE = el objeto en el bufer de la zona de juego (0x4280 + X/8 + Y/8 x 3
	ex de,hl			;c7cc   ; DE = la lista, HL = el bufer
	call copia		;c7cd   ; copia: B bytes por fila, C filas, de DE al bufer (filas de 32 bytes)
	bit 7,(ix+00dh)		;c7d0   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ret nz			;c7d4   ; sin fondo: ya esta
	push de			;c7d5   ; el dibujo
	call sitio_bufer		;c7d6   ; sitio_bufer: HL = el objeto IX en el bufer (0x4000 + X/8 + Y x 4), B su ancho y C s
	pop de			;c7d9   ; HL = el bufer de colores
copia:		; B bytes por fila, C filas, de DE al bufer (filas de 32 bytes)
	and a			;c7da   ; sin acarreo para el adc
	push bc			;c7db   ; se guardan ancho, alto y el principio
	push hl			;c7dc
L_C7DD:
	ld a,(de)			;c7dd   ; el byte
	ld (hl),a			;c7de   ; al bufer
	inc de			;c7df   ; el siguiente
	inc hl			;c7e0
	djnz L_C7DD		;c7e1   ; B bytes
	pop hl			;c7e3   ; el principio de la fila
	ld c,020h		;c7e4   ; 32 bytes...
	adc hl,bc		;c7e6   ; ...mas (reescrito)
	pop bc			;c7e8   ; el tamano
	dec c			;c7e9   ; una fila menos
	jr nz,copia		;c7ea   ; sigue
	ret			;c7ec   ; ya esta
color_doble:		; Un color de dos nibbles con las tablas 0xC825/0xC82D (el bit 6 elige cual)
	push de			;c7ed   ; se guarda todo
	push hl			;c7ee
	push bc			;c7ef
	ld d,a			;c7f0   ; el color
	bit 6,a		;c7f1   ; bit 6: la segunda tabla
	jr nz,L_C7FA		;c7f3   ; si
	ld hl,0c825h		;c7f5   ; la primera
	jr L_C7FD		;c7f8   ; sigue
L_C7FA:
	ld hl,0c82dh		;c7fa   ; la segunda
L_C7FD:
	and 007h		;c7fd   ; los 3 bits bajos: el fondo
	call tabla_c		;c7ff   ; tabla_c: E = el byte A de la tabla HL
	ld a,d			;c802   ; el color
	ld d,e			;c803   ; el fondo en D
	and 038h		;c804   ; los bits 3-5: la tinta
	srl a		;c806   ; abajo
	srl a		;c808
	srl a		;c80a
	call tabla_c		;c80c   ; tabla_c: E = el byte A de la tabla HL
	sla d		;c80f   ; la tinta, arriba...
	sla d		;c811
	sla d		;c813
	sla d		;c815
	ld a,d			;c817
	or e			;c818   ; ...con el fondo
	pop bc			;c819   ; se recupera todo
	pop hl			;c81a
	pop de			;c81b
	ret			;c81c   ; ya esta
tabla_c:		; E = el byte A de la tabla HL
	ld b,000h		;c81d   ; BC = A
	ld c,a			;c81f
	push hl			;c820   ; la tabla
	add hl,bc			;c821   ; + A
	ld e,(hl)			;c822   ; el byte
	pop hl			;c823   ; la tabla
	ret			;c824   ; ya esta

; ----------------------------------------------------------------------
; DATOS colores: Las dos tablas de color de 0xC7ED: 8 colores para el dibujo y
;   8 para el fondo
;   0xc825..0xc835  (16 bytes)
DATA_colores:
	defb 001h,004h,006h,00dh,00ch,007h,00ah,00fh,001h,005h,009h,00dh,003h,007h,00bh,00fh	; c825  ................

; ======================================================================
; CODIGO 0xc835..0xcafb  (710 bytes)
; ======================================================================


vram_8:		; 8 bytes de A a la VRAM desde HL (WRTVRM)
	push bc			;c835   ; se guarda B
	ld b,008h		;c836   ; 8 bytes
L_C838:
	call 0004dh		;c838   ; WRTVRM
	inc hl			;c83b   ; el siguiente
	djnz L_C838		;c83c   ; 8 veces
	pop bc			;c83e   ; se recupera
	ret			;c83f   ; ya esta
vuelca:		; El bufer entero a la VRAM: los colores de la zona de juego (pasando por la RAM de la pagina 0) y los patrones
	in a,(0a8h)		;c840   ; la ranura de la RAM en las paginas 0 y 1...
	ld b,a			;c842   ; en B
	ld a,(0e9bch)		;c843   ; 0xE9BC la ranura de la RAM de las paginas 0 y 1
	di			;c846   ; sin interrupciones mientras la BIOS no esta
	out (0a8h),a		;c847   ; ...durante el volcado
	ld a,b			;c849   ; la de antes
	ld (0e9bch),a		;c84a   ; y la de antes guardada para volver
	ld hl,04000h		;c84d   ; 0x280 bytes de color del bufer...
	ld de,00000h		;c850   ; a 0x0000
	ld bc,00280h		;c853   ; 0x280 colores
L_C856:
	push bc			;c856   ; la cuenta
	ld a,(hl)			;c857   ; ...cada uno ocho veces (las 8 filas del caracter)...
	call color_doble		;c858   ; color_doble: Un color de dos nibbles con las tablas 0xC825/0xC82D (el bit 6 elige c
	ld b,008h		;c85b   ; 8 veces
L_C85D:
	ld (de),a			;c85d   ; ...en 0x0000, la RAM de la pagina 0
	inc de			;c85e   ; el siguiente
	djnz L_C85D		;c85f   ; 8 bytes iguales
	pop bc			;c861   ; la cuenta
	inc hl			;c862   ; el siguiente color
	dec bc			;c863   ; uno menos
	ld a,b			;c864
	or c			;c865
	jr nz,L_C856		;c866   ; hasta los 0x280
	ld hl,00000h		;c868   ; de ahi a la VRAM de colores 0x2400
	ld bc,01400h		;c86b   ; 0x1400 bytes
	ld de,02400h		;c86e   ; a la VRAM 0x2400
	call 0ece2h		;c871   ; por los puertos (0xECE2)
	in a,(0a8h)		;c874   ; la ranura de antes
	ld b,a			;c876   ; en B
	ld a,(0e9bch)		;c877   ; 0xE9BC la ranura de la RAM de las paginas 0 y 1
	out (0a8h),a		;c87a   ; se pone
	ei			;c87c   ; interrupciones
	ld a,b			;c87d   ; la de ahora
	ld (0e9bch),a		;c87e   ; 0xE9BC la ranura de la RAM de las paginas 0 y 1
	ld hl,04280h		;c881   ; y los patrones de la zona de juego: 0x14 columnas desde 0x4280
	ld de,00000h		;c884   ; a la VRAM 0x0000
	ld ix,00400h		;c887   ; IX = 0x400...
	ld a,014h		;c88b   ; 20 columnas
	call 0eca8h		;c88d   ; al orden de SCREEN 2 y a la VRAM (0xECA8)
	ret			;c890   ; ya esta
borra_bufer:		; El bufer a cero, con su primera franja (0x280 bytes) a 0x46: el marco de arriba
	ld a,046h		;c891   ; 0x46: el color del marco
	ld hl,04000h		;c893   ; el bufer
	ld de,04001h		;c896
	ld bc,00280h		;c899   ; 0x280 bytes
	ld (hl),a			;c89c   ; el primero
	ldir		;c89d   ; todos
	ld (hl),000h		;c89f   ; y el resto...
	ld bc,013ffh		;c8a1   ; ...0x1400 bytes...
	ldir		;c8a4   ; ...a cero
	ret			;c8a6   ; ya esta

; ----------------------------------------------------------------------
; ===== BOWLS =====
; ----------------------------------------------------------------------
entra_sala:		; Si Bowls acaba de entrar en la sala, su ficha se guarda como la de vuelta
	ld a,(ix+00dh)		;c8a7   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	and 046h		;c8aa   ; bit 6 (entra), sin el 1 ni el 2
	cp 040h		;c8ac   ; solo el 6?
	ret nz			;c8ae   ; no: nada
	res 6,(ix+00dh)		;c8af   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
guarda_vuelta:		; La ficha de entrada (0xE390) pasa a ser la de vuelta tras morir, y la sala tambien
	ld hl,0e390h		;c8b3   ; la ficha de entrada...
	ld de,0e380h		;c8b6   ; ...a la de vuelta
	ld bc,00010h		;c8b9   ; 16 bytes
	ldir		;c8bc   ; copia
	ld a,(0e911h)		;c8be   ; 0xE911 la sala actual
	ld (0e942h),a		;c8c1   ; 0xE942 la sala donde se vuelve a empezar al morir
	ret			;c8c4   ; ya esta
bowls:		; El tipo 0, cada cuadro: muerte, salto, andar, disparo, coger y dejar objetos
	call entra_sala		;c8c5   ; entra_sala: Si Bowls acaba de entrar en la sala, su ficha se guarda como la de vue
	ld b,(ix+00dh)		;c8c8   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	xor a			;c8cb   ; A = 0
	bit 1,(ix+00dh)		;c8cc   ; bit 1: tocado, se muere
	jp z,manda		;c8d0   ; manda: El jugador manda: saltando se sigue; en el suelo, la palanca o el tecl
	ld a,r		;c8d3   ; el sonido de la muerte: R al azar
	ld l,a			;c8d5   ; el semiperiodo bajo al azar
	ld h,060h		;c8d6   ; y el alto 0x60
	ld (0e919h),hl		;c8d8   ; 0xE919 el sonido del altavoz: dos semiperiodos (0 = callado; 0xCE99)
	bit 2,(ix+00dh)		;c8db   ; saltando: sigue el salto
	jr z,L_C8E6		;c8df   ; no
	call mueve_bowls		;c8e1   ; mueve_bowls: Choques con lo solido, nuevo sitio, y si sale por arriba la sala de ar
	jr muere		;c8e4   ; sigue
L_C8E6:
	ld hl,07058h		;c8e6   ; en el suelo: su dibujo
	call dibuja_16		;c8e9   ; dibuja_16: Copia el cuadro del objeto IX (16 pixeles) a la lista del cuadro, desp
muere:		; La muerte: se va borrando por filas (0xE800 como mascara) y luego el dibujo de la caida
	ld a,(ix+00fh)		;c8ec   ; ficha +0x0F cuenta del segundo contador
	scf			;c8ef   ; un 1 mas...
	rla			;c8f0   ; un bit mas en la cuenta cada cuadro
	ld (ix+00fh),a		;c8f1   ; ficha +0x0F cuenta del segundo contador
	cp 07fh		;c8f4   ; hasta 0x7F
	jr nc,L_C920		;c8f6   ; sin acabar
L_C8F8:
	cpl			;c8f8   ; la mascara: la cuenta al reves
	ld h,0e8h		;c8f9   ; la tabla de inversion
	ld l,a			;c8fb
	ld c,(hl)			;c8fc   ; C = la mascara invertida
	ld d,a			;c8fd   ; D = la mascara
	ld b,020h		;c8fe   ; 32 filas
	ld a,(ix+001h)		;c900   ; ficha +0x01 X
	and 007h		;c903   ; X justa?
	jr nz,L_C910		;c905   ; no
	ld hl,(0e900h)		;c907   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
L_C90A:
	call enmascara		;c90a   ; enmascara: Dos bytes del bufer con las mascaras C y D
	djnz L_C90A		;c90d   ; 32 filas
	ret			;c90f   ; ya esta
L_C910:
	call desplaza		;c910   ; desplaza: Desplaza C, D (y L) con E de relleno: el jr de 0xC3A2 salta al numero
	ld hl,(0e900h)		;c913   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
L_C916:
	dec hl			;c916   ; el tercer byte...
	ld a,(hl)			;c917
	and e			;c918   ; ...con la mascara E
	ld (hl),a			;c919
	call enmascara		;c91a   ; enmascara: Dos bytes del bufer con las mascaras C y D
	djnz L_C916		;c91d   ; 32 filas
	ret			;c91f   ; ya esta
L_C920:
	jr nz,caida		;c920   ; ya en 0x7F: cuadro 6 de la caida
	ld (ix+005h),006h		;c922   ; ficha +0x05 cuadro del dibujo
	ld (ix+009h),004h		;c926   ; ficha +0x09 contador
	jr L_C8F8		;c92a   ; la mascara
caida:		; Los cuadros 6-8, cada 4 cuadros; al acabar, una vida menos
	ld a,(ix+00dh)		;c92c   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	xor 001h		;c92f   ; mira al otro lado: da vueltas
	ld (ix+00dh),a		;c931   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	bit 2,(ix+00dh)		;c934   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ret nz			;c938   ; saltando: nada mas
	dec (ix+009h)		;c939   ; ficha +0x09 contador
	ret nz			;c93c   ; aun no
	ld (ix+009h),004h		;c93d   ; ficha +0x09 contador
	inc (ix+005h)		;c941   ; ficha +0x05 cuadro del dibujo
	ld a,(ix+005h)		;c944   ; ficha +0x05 cuadro del dibujo
	cp 008h		;c947   ; pasado el 7?
	ret c			;c949   ; no
	ld (ix+009h),010h		;c94a   ; ficha +0x09 contador
	ret z			;c94e   ; en el 8: espera 16
	ld hl,0e93bh		;c94f   ; una vida menos
	dec (hl)			;c952   ; la vida
	jp nz,empieza_vida		;c953   ; quedan: otra vida
	jp fin_partida		;c956   ; sin vidas: fin
enmascara:		; Dos bytes del bufer con las mascaras C y D
	dec hl			;c959   ; el byte de la derecha...
	ld a,(hl)			;c95a
	and d			;c95b   ; ...con la mascara D
	ld (hl),a			;c95c
	dec hl			;c95d   ; el de la izquierda...
	ld a,(hl)			;c95e
	and c			;c95f   ; ...con la C
	ld (hl),a			;c960
	ret			;c961   ; ya esta
manda:		; El jugador manda: saltando se sigue; en el suelo, la palanca o el teclado
	bit 3,b		;c962   ; bit 3: ha chocado al saltar?
	jr z,L_C97D		;c964   ; no
	res 3,(ix+00dh)		;c966   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	bit 5,(ix+00dh)		;c96a   ; bit 5: ya rebotado
	jr nz,L_C97D		;c96e   ; ya rebotado
	set 5,(ix+00dh)		;c970   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ld a,b			;c974   ; rebota hacia el otro lado
	and 001h		;c975   ; el sentido...
	sub 002h		;c977
	neg		;c979   ; ...al reves: 1 o 2
	jr L_C988		;c97b   ; como si se pulsara
L_C97D:
	bit 2,b		;c97d   ; saltando?
	res 5,(ix+00dh)		;c97f   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr nz,L_C9C3		;c983   ; si: sigue el salto
	call palanca		;c985   ; la palanca (0xCAE2)
L_C988:
	ld b,a			;c988   ; lo pulsado
	xor a			;c989   ; dx = 0
	bit 0,b		;c98a   ; derecha: mira a la derecha y dx = 3
	jr z,L_C994		;c98c   ; no
	set 0,(ix+00dh)		;c98e   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ld a,003h		;c992   ; 3
L_C994:
	bit 1,b		;c994   ; izquierda: mira a la izquierda y dx = -3
	jr z,L_C99E		;c996   ; no
	res 0,(ix+00dh)		;c998   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ld a,0fdh		;c99c   ; -3
L_C99E:
	ld (ix+003h),a		;c99e   ; el dx
	call suelta		;c9a1   ; abajo: suelta un objeto
	bit 3,b		;c9a4   ; arriba: salta, dy = -8
	jr z,L_C9B0		;c9a6   ; no
	set 2,(ix+00dh)		;c9a8   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ld (ix+004h),0f8h		;c9ac   ; ficha +0x04 dy
L_C9B0:
	ld a,b			;c9b0   ; sin moverse no hay pasos
	and 00bh		;c9b1   ; derecha, izquierda o abajo?
	jr z,mueve_bowls		;c9b3   ; nada: quieto
	ld a,(ix+001h)		;c9b5   ; un sonido cada 4 pixeles
	and 003h		;c9b8   ; cada 4 pixeles...
	dec a			;c9ba
	jr nz,L_C9C3		;c9bb
	ld hl,00514h		;c9bd   ; ...el sonido del paso
	ld (0e919h),hl		;c9c0   ; 0xE919 el sonido del altavoz: dos semiperiodos (0 = callado; 0xCE99)
L_C9C3:
	ld a,(ix+005h)		;c9c3   ; el cuadro siguiente de andar (0-5)
	inc a			;c9c6   ; el siguiente
	cp 006h		;c9c7   ; hasta 6
	jr nz,L_C9CC		;c9c9   ; no
	xor a			;c9cb   ; de vuelta a 0
L_C9CC:
	ld (ix+005h),a		;c9cc   ; ficha +0x05 cuadro del dibujo
mueve_bowls:		; Choques con lo solido, nuevo sitio, y si sale por arriba la sala de arriba
	ld c,002h		;c9cf   ; 2 bytes de ancho
	call choca		;c9d1   ; los rectangulos solidos de la sala (0xCB04)
	ld a,(ix+001h)		;c9d4   ; X + dx
	add a,(ix+003h)		;c9d7   ; ficha +0x03 dx
	ld (ix+001h),a		;c9da   ; ficha +0x01 X
	ld a,(ix+002h)		;c9dd   ; Y + dy
	add a,(ix+004h)		;c9e0   ; ficha +0x04 dy
	ld (ix+002h),a		;c9e3   ; ficha +0x02 Y
	bit 7,(ix+004h)		;c9e6   ; sube y pasa por arriba (acarreo): sala de arriba
	jr z,suelo		;c9ea   ; bajando: sigue
	jr c,suelo		;c9ec   ; dentro: sigue
	push ix		;c9ee   ; la ficha
	ld hl,0e3a2h		;c9f0   ; Y en la sala nueva: 0x70
	ld bc,07002h		;c9f3   ; Y = 0x70, la vecina 2 (arriba)
	call cambia_sala		;c9f6   ; cambia_sala: Pone B en la coordenada HL de Bowls y pasa a la sala vecina C (tabla 0
	pop ix		;c9f9   ; la ficha
	pop hl			;c9fb   ; se tira la vuelta...
	pop hl			;c9fc   ; ...: al bucle
	ld a,(ix+001h)		;c9fd   ; ficha +0x01 X
	sub (ix+003h)		;ca00   ; ficha +0x03 dx
	ld (ix+001h),a		;ca03   ; ficha +0x01 X
	jp bucle		;ca06   ; bucle: Un cuadro del juego: los objetos se mueven, se borran del bufer, se pi
suelo:		; En el suelo: disparo, dibujo, coger; si no hay suelo debajo empieza a caer
	ld (0e902h),bc		;ca09   ; 0xE902 lo que lleva BC la comprobacion de suelo de Bowls (0xCA09)
	ld (0e904h),de		;ca0d   ; 0xE904 lo que lleva DE la comprobacion de suelo de Bowls
	call dispara		;ca11   ; disparo
	ld hl,07058h		;ca14   ; el dibujo de Bowls
	call dibuja_16		;ca17   ; se pinta
	call coge		;ca1a   ; coge lo que haya en el suelo
	bit 2,(ix+00dh)		;ca1d   ; en el aire: la gravedad
	jr z,mira_suelo		;ca21   ; no
	ld a,(ix+004h)		;ca23   ; dy + 1, hasta 8
	inc a			;ca26   ; + 1
	cp 009h		;ca27   ; hasta 8
	jr c,L_CA2E		;ca29   ; aun subiendo o bajando
	cp 0f8h		;ca2b   ; mas de 8: ya no
	ret c			;ca2d
L_CA2E:
	ld (ix+004h),a		;ca2e   ; ficha +0x04 dy
	ret			;ca31   ; ya esta
mira_suelo:		; Busca en la lista de rectangulos si hay suelo justo debajo de los pies
	ld hl,(0e904h)		;ca32   ; 0xE904 lo que lleva DE la comprobacion de suelo de Bowls
	ld a,h			;ca35   ; la fila...
	add a,(ix+00bh)		;ca36   ; ficha +0x0B alto en caracteres
	ld hl,(0e902h)		;ca39   ; 0xE902 lo que lleva BC la comprobacion de suelo de Bowls (0xCA09)
	di			;ca3c   ; sin interrupciones: la pila es la lista
	ld (0c5f5h),sp		;ca3d   ; la pila apunta a la lista de rectangulos
	ld sp,(0c5f7h)		;ca41   ; 0xC5F7 el final de la lista de rectangulos solidos (baja desde 0x5B80)
L_CA45:
	pop bc			;ca45   ; cada rectangulo: Y, alto
	ex af,af'			;ca46   ; la fila, al otro A
	ld a,b			;ca47   ; 0 acaba
	or c			;ca48
	jr z,L_CA91		;ca49   ; 0: fin de la lista, no hay suelo
	ex af,af'			;ca4b   ; la fila
	pop de			;ca4c   ; la columna
	cp d			;ca4d   ; la misma?
	jr nz,L_CA45		;ca4e   ; no: el siguiente
	ld a,b			;ca50   ; encima o debajo?
	sub h			;ca51
	jr c,L_CAA2		;ca52   ; encima
	sub l			;ca54   ; dentro?
	jr nc,L_CA9F		;ca55   ; no
	inc a			;ca57   ; justo al lado?
	jr nz,L_CA99		;ca58   ; no
	ld h,(ix+002h)		;ca5a   ; ficha +0x02 Y
	ld l,(ix+001h)		;ca5d   ; ficha +0x01 X
	srl h		;ca60   ; X / 8 ...
	rr l		;ca62
	srl h		;ca64
	rr l		;ca66
	srl h		;ca68
	rr l		;ca6a
	ld d,(ix+00bh)		;ca6c   ; ficha +0x0B alto en caracteres
	ld e,(ix+008h)		;ca6f   ; ficha +0x08 ancho en bytes del dibujo
	add hl,de			;ca72   ; + ancho y alto
	ld de,0429fh		;ca73   ; + 0x429F: el bufer bajo los pies
	add hl,de			;ca76
	ld a,(hl)			;ca77   ; lo que hay pintado...
	ld de,00020h		;ca78
	add hl,de			;ca7b   ; ...en esa fila...
	or (hl)			;ca7c   ; ...y en la de abajo
	ld hl,(0e900h)		;ca7d   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ld e,(ix+008h)		;ca80   ; ficha +0x08 ancho en bytes del dibujo
	ld d,000h		;ca83   ; el ancho
	scf			;ca85
	sbc hl,de		;ca86   ; la ultima fila del dibujo de Bowls
	and (hl)			;ca88   ; se tocan?
	jr nz,L_CA99		;ca89   ; si: nada
	set 3,(ix+00dh)		;ca8b   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr L_CA99		;ca8f   ; ya esta
L_CA91:
	ld (ix+003h),000h		;ca91   ; sin suelo: a caer
	set 2,(ix+00dh)		;ca95   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
L_CA99:
	ld sp,(0c5f5h)		;ca99   ; 0xC5F5 la SP guardada mientras se usa la lista de choques
	ei			;ca9d   ; interrupciones
	ret			;ca9e   ; ya esta
L_CA9F:
	ld a,d			;ca9f   ; el siguiente
	jr L_CA45		;caa0   ; sigue
L_CAA2:
	neg		;caa2   ; al otro lado
	sub c			;caa4
	jr nc,L_CA9F		;caa5   ; no
	inc a			;caa7   ; justo al lado?
	jr nz,L_CA99		;caa8   ; no
	ld h,(ix+002h)		;caaa   ; ficha +0x02 Y
	ld l,(ix+001h)		;caad   ; ficha +0x01 X
	srl h		;cab0   ; X / 8 ...
	rr l		;cab2
	srl h		;cab4
	rr l		;cab6
	srl h		;cab8
	rr l		;caba
	ld d,(ix+00bh)		;cabc   ; ficha +0x0B alto en caracteres
	ld e,000h		;cabf
	add hl,de			;cac1   ; + ancho
	ld de,042a0h		;cac2   ; + 0x42A0
	add hl,de			;cac5
	ld a,(hl)			;cac6   ; lo pintado...
	ld de,00020h		;cac7
	add hl,de			;caca   ; ...en esa fila...
	or (hl)			;cacb   ; ...y en la de abajo
	ld hl,(0e900h)		;cacc   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ld d,000h		;cacf   ; el ancho
	ld e,(ix+008h)		;cad1   ; ficha +0x08 ancho en bytes del dibujo
	and a			;cad4
	sbc hl,de		;cad5   ; dos filas atras...
	sbc hl,de		;cad7
	and (hl)			;cad9   ; se tocan?
	jr nz,L_CA99		;cada   ; si: nada
	set 3,(ix+00dh)		;cadc   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr L_CA99		;cae0   ; ya esta
palanca:		; Lo que se pulsa: direccion de GTSTCK (con la tabla 0xCAFB) y bit 4 el disparo (GTTRIG)
	ld a,(0e906h)		;cae2   ; 0 teclado (cursores y espacio), 1 mando
	call 000d5h		;cae5   ; GTSTCK
	ld hl,0cafbh		;cae8   ; la tabla
	call suma_a		;caeb   ; suma_a: HL = HL + A
	ld c,(hl)			;caee   ; los bits de direccion
	push bc			;caef   ; se guardan
	ld a,(0e906h)		;caf0   ; 0xE906 control elegido en el menu (0 teclado, 1 mando)
	call 000d8h		;caf3   ; GTTRIG
	pop bc			;caf6   ; se recuperan
	and 010h		;caf7   ; el disparo: bit 4
	or c			;caf9   ; con la direccion
	ret			;cafa   ; ya esta

; ----------------------------------------------------------------------
; DATOS palanca: Lo que da cada direccion de GTSTCK (0-8): bit 0 derecha, 1
;   izquierda, 2 arriba, 3 abajo (0xCAE2)
;   0xcafb..0xcb04  (9 bytes)
DATA_palanca:
	defb 000h,008h,009h,001h,005h,004h,006h,002h,00ah	; cafb  .........

; ======================================================================
; CODIGO 0xcb04..0xcf7e  (1146 bytes)
; ======================================================================


choca:		; Recorta dx y dy del objeto IX con los rectangulos solidos de la sala
	ld a,(ix+001h)		;cb04   ; ficha +0x01 X
	add a,(ix+003h)		;cb07   ; ficha +0x03 dx
	ld b,a			;cb0a   ; la X nueva
	and 007h		;cb0b   ; X que no cae en un caracter justo: uno mas de ancho
	jr z,L_CB10		;cb0d   ; justa: no
	inc c			;cb0f   ; un byte mas
L_CB10:
	ld (ix+008h),c		;cb10   ; ficha +0x08 ancho en bytes del dibujo
	srl b		;cb13   ; X / 8 ...
	srl b		;cb15
	srl b		;cb17
	ld a,(ix+002h)		;cb19   ; ficha +0x02 Y
	add a,(ix+004h)		;cb1c   ; ficha +0x04 dy
	ld d,a			;cb1f   ; la Y nueva
	ld e,(ix+00bh)		;cb20   ; ficha +0x0B alto en caracteres
	and 007h		;cb23   ; Y justa?
	jr z,L_CB28		;cb25   ; si
	inc e			;cb27   ; una fila mas de alto
L_CB28:
	srl d		;cb28   ; Y / 8 ...
	srl d		;cb2a
	srl d		;cb2c
	di			;cb2e   ; la lista de rectangulos, por la pila
	ld (0c5f5h),sp		;cb2f   ; 0xC5F5 la SP guardada mientras se usa la lista de choques
	ld sp,(0c5f7h)		;cb33   ; 0xC5F7 el final de la lista de rectangulos solidos (baja desde 0x5B80)
L_CB37:
	pop hl			;cb37   ; cada rectangulo: fila y alto
	ld a,h			;cb38   ; 0 acaba la lista
	or l			;cb39
	jr z,L_CBAC		;cb3a   ; 0: fin
	ld a,b			;cb3c   ; la columna del objeto...
	sub h			;cb3d   ; ...menos la del rectangulo
	jr c,L_CBA4		;cb3e   ; a su izquierda
	cp l			;cb40   ; pasado el ancho?
	jr nc,L_CBA9		;cb41   ; si: no se tocan
L_CB43:
	pop hl			;cb43   ; columna y ancho
	ld a,d			;cb44   ; la fila del objeto...
	sub h			;cb45   ; ...menos la del rectangulo
	jr c,L_CB9F		;cb46   ; encima
	cp l			;cb48   ; pasado el alto?
L_CB49:
	jr nc,L_CB37		;cb49   ; no se tocan: el siguiente
	ld a,(ix+004h)		;cb4b   ; dy 0: choque de lado
	and a			;cb4e   ; dy...
	jr z,L_CB7C		;cb4f   ; 0: de lado
	bit 7,a		;cb51   ; subiendo
	jr nz,L_CB70		;cb53   ; negativo: sube
	ld a,h			;cb55   ; bajando: se queda encima
	sub (ix+00bh)		;cb56   ; ficha +0x0B alto en caracteres
	add a,a			;cb59   ; la fila de arriba del rectangulo...
	add a,a			;cb5a
	add a,a			;cb5b
	jr c,L_CB7C		;cb5c
	cp (ix+002h)		;cb5e   ; ficha +0x02 Y
	jr c,L_CB7C		;cb61
	ld (ix+002h),a		;cb63   ; ficha +0x02 Y
	res 2,(ix+00dh)		;cb66   ; aterriza: ya no cae
	ld (ix+004h),000h		;cb6a   ; ficha +0x04 dy
	jr L_CB37		;cb6e   ; el siguiente
L_CB70:
	ld a,h			;cb70   ; subiendo: toca el techo
	add a,l			;cb71   ; la fila de abajo del rectangulo...
	add a,a			;cb72
	add a,a			;cb73
	add a,a			;cb74   ; ...en pixeles
	cp (ix+002h)		;cb75   ; ficha +0x02 Y
	jr z,L_CB92		;cb78   ; la toca
	jr c,L_CB92		;cb7a
L_CB7C:
	ld a,(ix+001h)		;cb7c   ; de lado: se para en el borde del caracter
	bit 7,(ix+003h)		;cb7f   ; ficha +0x03 dx
	jr nz,L_CB88		;cb83   ; hacia la izquierda: tal cual
	add a,(ix+003h)		;cb85   ; ficha +0x03 dx
L_CB88:
	and 0f8h		;cb88   ; al borde del caracter
	sub (ix+003h)		;cb8a   ; ficha +0x03 dx
	ld (ix+001h),a		;cb8d   ; ficha +0x01 X
	jr L_CB37		;cb90   ; el siguiente
L_CB92:
	ld a,(ix+002h)		;cb92   ; ficha +0x02 Y
	and 0f8h		;cb95   ; al borde del caracter
	sub (ix+004h)		;cb97   ; ficha +0x04 dy
	ld (ix+002h),a		;cb9a   ; ficha +0x02 Y
	jr L_CB37		;cb9d   ; el siguiente
L_CB9F:
	neg		;cb9f   ; por encima: cuanto
	cp e			;cba1   ; mas que el alto?
	jr L_CB49		;cba2   ; sigue
L_CBA4:
	neg		;cba4   ; a la izquierda: cuanto
	cp c			;cba6   ; mas que el ancho?
	jr c,L_CB43		;cba7   ; no: mira la fila
L_CBA9:
	pop hl			;cba9   ; se salta la fila y el alto
	jr L_CB37		;cbaa   ; el siguiente
L_CBAC:
	ld sp,(0c5f5h)		;cbac   ; 0xC5F5 la SP guardada mientras se usa la lista de choques
	ei			;cbb0   ; interrupciones
	ret			;cbb1   ; ya esta
bordes:		; Si Bowls sale por la izquierda, la derecha o abajo, la sala vecina
	ld hl,0e3a1h		;cbb2   ; la X de Bowls
	ld bc,0ec00h		;cbb5   ; sale por la izquierda: la vecina 0, entra con X = 0xEC
	ld a,(hl)			;cbb8
	cp 004h		;cbb9   ; menos de 4?
	jr c,L_CBCC		;cbbb   ; si: a la izquierda
	ld bc,00401h		;cbbd   ; por la derecha: la vecina 1, X = 4
	cp 0edh		;cbc0   ; 0xED o mas?
	jr nc,L_CBCC		;cbc2   ; si: a la derecha
	inc hl			;cbc4   ; la Y
	ld a,(hl)			;cbc5
	ld bc,00003h		;cbc6   ; por abajo: la vecina 3, Y = 0
	cp 098h		;cbc9   ; 0x98 o mas?
	ret c			;cbcb   ; no: sigue en la sala
L_CBCC:
	call cambia_sala		;cbcc   ; cambia_sala: Pone B en la coordenada HL de Bowls y pasa a la sala vecina C (tabla 0
	jr bordes		;cbcf   ; y otra vez, por si la sala nueva...
cambia_sala:		; Pone B en la coordenada HL de Bowls y pasa a la sala vecina C (tabla 0xE448)
	ld (hl),b			;cbd1   ; la coordenada de entrada
	ld hl,(0e911h)		;cbd2   ; la sala actual x 4...
	ld h,000h		;cbd5   ; H = 0
	ld b,h			;cbd7   ; B = 0
	add hl,hl			;cbd8   ; x 2
	add hl,hl			;cbd9   ; x 4
	ld de,0e448h		;cbda   ; ...en la tabla de vecinas
	add hl,de			;cbdd   ; + 0xE448
	add hl,bc			;cbde   ; + la direccion
	ld a,(hl)			;cbdf   ; la nueva sala
	ld (0e911h),a		;cbe0   ; 0xE911 la sala actual
	ex af,af'			;cbe3   ; la sala nueva, al otro A
	call borra_bufer		;cbe4   ; bufer a cero
	ex af,af'			;cbe7
	call monta_sala		;cbe8   ; la sala nueva con sus objetos
	push ix		;cbeb   ; la ficha
	call vuelca		;cbed   ; y a la VRAM
	pop ix		;cbf0
	call sin_bala		;cbf2   ; la puerta del ascensor
	ld hl,0e3a0h		;cbf5   ; la ficha de entrada se guarda (0xE390)
	ld de,0e390h		;cbf8   ; a la ficha de entrada
	ld bc,00010h		;cbfb   ; 16 bytes
	ldir		;cbfe   ; copia
	ld hl,0e3adh		;cc00   ; bit 6: recien entrado
	set 6,(hl)		;cc03   ; Bowls recien entrado
	ld hl,0e39dh		;cc05   ; y en la de entrada no
	res 6,(hl)		;cc08
	ret			;cc0a   ; ya esta
dibuja_24:		; Copia el cuadro del objeto IX (24 pixeles) a la lista del cuadro, desplazado y volteado si hace falta
	call sprite_24		;cc0b   ; sprite_24: Lo mismo para 24 pixeles (3 bytes por fila)
	jr z,copia_24		;cc0e   ; X justa: sin desplazar
	ld a,c			;cc10   ; las banderas
L_CC11:
	bit 0,a		;cc11   ; volteado?
	jr nz,L_CC20		;cc13   ; si
	ld l,(ix+000h)		;cc15   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld c,(ix+001h)		;cc18   ; ficha +0x01 X
	ld d,(ix+002h)		;cc1b   ; ficha +0x02 Y
	jr L_CC2E		;cc1e   ; a desplazar
L_CC20:
	ld h,0e8h		;cc20   ; la tabla de inversion
	ld l,(ix+000h)		;cc22   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld d,(hl)			;cc25   ; el primero invertido, al tercero
	ld l,(ix+001h)		;cc26   ; ficha +0x01 X
	ld c,(hl)			;cc29   ; el segundo
	ld l,(ix+002h)		;cc2a   ; ficha +0x02 Y
	ld l,(hl)			;cc2d   ; el tercero, al primero
L_CC2E:
	call L_C3A0		;cc2e   ; desplaza (0xC3A0)
	ld (iy+000h),l		;cc31   ; cuatro bytes a la lista
	ld (iy+001h),c		;cc34
	ld (iy+002h),d		;cc37
	ld (iy+003h),e		;cc3a
	ld de,00004h		;cc3d   ; 4 mas en la lista
	add iy,de		;cc40
	dec de			;cc42   ; 3 mas en el dibujo
	add ix,de		;cc43
	djnz L_CC11		;cc45   ; la fila siguiente
	ld (0e900h),iy		;cc47   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ld ix,(0e912h)		;cc4b   ; 0xE912 la ficha que se esta dibujando
	ret			;cc4f   ; ya esta
copia_24:		; Sin desplazar: tres bytes por fila
	bit 0,c		;cc50   ; volteado?
	ld de,00003h		;cc52   ; 3 bytes por fila
	jr nz,copia_24_volteado		;cc55   ; si
L_CC57:
	ld a,(ix+000h)		;cc57   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld (iy+000h),a		;cc5a   ; tal cual
	ld a,(ix+001h)		;cc5d   ; ficha +0x01 X
	ld (iy+001h),a		;cc60
	ld a,(ix+002h)		;cc63   ; ficha +0x02 Y
	ld (iy+002h),a		;cc66
	add ix,de		;cc69   ; 3 mas en el dibujo
	add iy,de		;cc6b   ; y en la lista
	djnz L_CC57		;cc6d   ; la fila siguiente
	ld (0e900h),iy		;cc6f   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ld ix,(0e912h)		;cc73   ; 0xE912 la ficha que se esta dibujando
	ret			;cc77   ; ya esta
copia_24_volteado:		; Sin desplazar y mirando a la izquierda: los tres bytes invertidos y al reves
	ld h,0e8h		;cc78   ; la tabla de inversion
L_CC7A:
	ld l,(ix+000h)		;cc7a   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld a,(hl)			;cc7d   ; el primero invertido...
	ld (iy+002h),a		;cc7e   ; ...al tercero
	ld l,(ix+001h)		;cc81   ; ficha +0x01 X
	ld a,(hl)			;cc84   ; el segundo invertido
	ld (iy+001h),a		;cc85   ; ...en medio
	ld l,(ix+002h)		;cc88   ; ficha +0x02 Y
	ld a,(hl)			;cc8b   ; el tercero invertido...
	ld (iy+000h),a		;cc8c   ; ...al primero
	add ix,de		;cc8f   ; 3 mas en el dibujo
	add iy,de		;cc91   ; y en la lista
	djnz L_CC7A		;cc93   ; la fila siguiente
	ld (0e900h),iy		;cc95   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ld ix,(0e912h)		;cc99   ; 0xE912 la ficha que se esta dibujando
	ret			;cc9d   ; ya esta
objetos:		; Llama al manejador de cada ficha (tabla 0xCF7E por el tipo)
	ld ix,0e3a0h		;cc9e   ; la primera ficha
L_CCA2:
	ld a,(ix+000h)		;cca2   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	cp 0ffh		;cca5   ; 0xFF: fin
	ret z			;cca7
	cp 0feh		;cca8   ; 0xFE: libre
	jr z,L_CCB9		;ccaa
	ld hl,0cf7eh		;ccac   ; la tabla de manejadores
	call suma_2a		;ccaf   ; suma_2a: HL = HL + 2A (indice en una tabla de palabras)
	ld a,(hl)			;ccb2   ; su direccion...
	inc hl			;ccb3
	ld h,(hl)			;ccb4
	ld l,a			;ccb5   ; ...en HL
	call llama_hl		;ccb6   ; call (hl)
L_CCB9:
	ld de,00010h		;ccb9   ; la ficha siguiente
	add ix,de		;ccbc
	jr L_CCA2		;ccbe   ; sigue
toca_bowls:		; Si el objeto IX y Bowls se solapan pixel a pixel, Bowls queda tocado (bit 1)
	ld iy,0e3a0h		;ccc0   ; la ficha de Bowls
L_CCC4:
	ld a,(iy+001h)		;ccc4   ; la columna de Bowls...
	rra			;ccc7   ; X / 8
	rra			;ccc8
	rra			;ccc9
	and 01fh		;ccca
	ld d,a			;cccc   ; D = columna de Bowls
	ld a,(ix+001h)		;cccd   ; ...y la del objeto
	rra			;ccd0   ; X / 8
	rra			;ccd1
	rra			;ccd2
	and 01fh		;ccd3
	sub d			;ccd5   ; la distancia
	jr c,toca_izquierda		;ccd6   ; a la izquierda de Bowls
	ld c,a			;ccd8   ; el objeto a la derecha: cuanto se solapan
	sub (iy+008h)		;ccd9   ; menos el ancho de Bowls
	ret nc			;ccdc   ; mas lejos: no
	neg		;ccdd   ; cuanto se solapan
	ld b,a			;ccdf   ; B
	push bc			;cce0   ; se guarda
	call solape_vertical		;cce1   ; y en vertical
	pop bc			;cce4
	ret nc			;cce5   ; no se solapan en vertical
	ex af,af'			;cce6   ; las filas, al otro A
	ld a,c			;cce7   ; la distancia
	call suma_a		;cce8   ; suma_a: HL = HL + A
	ex af,af'			;cceb   ; las filas
	ld c,a			;ccec   ; C
L_CCED:
	push bc			;cced   ; cada fila
	push hl			;ccee
	push de			;ccef
L_CCF0:
	ld a,(de)			;ccf0   ; un bit en los dos: se tocan
	and (hl)			;ccf1   ; un pixel de los dos?
	jr nz,L_CD08		;ccf2   ; si: se tocan
	inc hl			;ccf4   ; el siguiente
	inc de			;ccf5
	djnz L_CCF0		;ccf6   ; los B que se solapan
	pop hl			;ccf8   ; el principio de la fila
	ld c,(ix+008h)		;ccf9   ; ficha +0x08 ancho en bytes del dibujo
	add hl,bc			;ccfc   ; la fila siguiente del objeto
	ex de,hl			;ccfd
	pop hl			;ccfe
	ld c,(iy+008h)		;ccff   ; la de Bowls
	add hl,bc			;cd02
	pop bc			;cd03
	dec c			;cd04   ; una fila menos
	jr nz,L_CCED		;cd05   ; sigue
	ret			;cd07   ; no se tocan
L_CD08:
	pop hl			;cd08   ; se tira lo guardado
	pop hl			;cd09
	pop hl			;cd0a
	set 1,(iy+00dh)		;cd0b   ; Bowls tocado
	ret			;cd0f   ; ya esta
toca_izquierda:		; El objeto a la izquierda de Bowls
	neg		;cd10   ; la distancia
	ld c,a			;cd12   ; C
	sub (ix+008h)		;cd13   ; ficha +0x08 ancho en bytes del dibujo
	ret nc			;cd16   ; mas lejos
	neg		;cd17   ; cuanto se solapan
	ld b,a			;cd19   ; B
	push bc			;cd1a   ; se guarda
	call solape_vertical		;cd1b   ; solape_vertical: Cuantas filas se solapan y donde empiezan en las dos listas
	pop bc			;cd1e
	ret nc			;cd1f   ; no en vertical
	ex af,af'			;cd20   ; las filas
	ld a,c			;cd21   ; la distancia
	ex de,hl			;cd22   ; en la lista de Bowls
	call suma_a		;cd23   ; suma_a: HL = HL + A
	ex de,hl			;cd26
	ex af,af'			;cd27   ; las filas
	ld c,a			;cd28   ; C
	jr L_CCED		;cd29   ; a comparar
solape_vertical:		; Cuantas filas se solapan y donde empiezan en las dos listas
	ld a,(ix+002h)		;cd2b   ; ficha +0x02 Y
	sub (iy+002h)		;cd2e   ; la Y del objeto menos la de Bowls
	jr c,L_CD59		;cd31   ; encima
	ld c,(iy+00bh)		;cd33   ; el alto de Bowls...
	sla c		;cd36
	sla c		;cd38
	sla c		;cd3a
	cp c			;cd3c   ; debajo de Bowls?
	ret nc			;cd3d   ; si: no
	ld d,a			;cd3e   ; la distancia
	ld b,(iy+008h)		;cd3f   ; el ancho del objeto
	xor a			;cd42   ; fila de Bowls donde empieza...
L_CD43:
	add a,d			;cd43   ; ...distancia x ancho
	djnz L_CD43		;cd44
	ld l,(iy+006h)		;cd46   ; su lista
	ld h,(iy+007h)		;cd49
	call suma_a		;cd4c   ; suma_a: HL = HL + A
	ld a,c			;cd4f   ; las filas que se solapan
	sub d			;cd50
	ld e,(ix+006h)		;cd51   ; ficha +0x06 donde esta en el bufer (bajo)
	ld d,(ix+007h)		;cd54   ; ficha +0x07 donde esta en el bufer (alto)
	scf			;cd57   ; acarreo: se solapan
	ret			;cd58   ; ya esta
L_CD59:
	neg		;cd59   ; al reves
	ld c,(ix+00bh)		;cd5b   ; ficha +0x0B alto en caracteres
	sla c		;cd5e   ; el alto del objeto...
	sla c		;cd60
	sla c		;cd62
	cp c			;cd64   ; encima de el?
	ret nc			;cd65   ; no
	ld d,a			;cd66   ; la distancia
	ld b,(ix+008h)		;cd67   ; ficha +0x08 ancho en bytes del dibujo
	xor a			;cd6a
L_CD6B:
	add a,d			;cd6b   ; distancia x ancho
	djnz L_CD6B		;cd6c
	ld l,(ix+006h)		;cd6e   ; ficha +0x06 donde esta en el bufer (bajo)
	ld h,(ix+007h)		;cd71   ; ficha +0x07 donde esta en el bufer (alto)
	call suma_a		;cd74   ; suma_a: HL = HL + A
	ld a,c			;cd77   ; las filas que se solapan
	sub d			;cd78
	ld e,(iy+006h)		;cd79   ; la lista de Bowls
	ld d,(iy+007h)		;cd7c
	ex de,hl			;cd7f
	scf			;cd80   ; acarreo: se solapan
	ret			;cd81   ; ya esta
coge:		; Si hay hueco en el inventario y un objeto del juego a los pies, lo coge
	ld hl,0e94dh		;cd82   ; los 3 huecos del inventario
	ld b,003h		;cd85   ; 3 huecos
L_CD87:
	ld a,(hl)			;cd87   ; 0xFF: hueco libre
	inc a			;cd88   ; 0xFF + 1 = 0
	jr z,busca_objeto		;cd89   ; hueco: a buscar
	inc hl			;cd8b   ; el siguiente
	djnz L_CD87		;cd8c
	res 4,(ix+00dh)		;cd8e   ; lleno: nada
	ret			;cd92   ; ya esta
busca_objeto:		; El objeto de esta sala que esta a menos de 3 caracteres de Bowls
	ld d,(ix+001h)		;cd93   ; ficha +0x01 X
	srl d		;cd96   ; X / 8
	srl d		;cd98
	srl d		;cd9a
	ld e,(ix+002h)		;cd9c   ; ficha +0x02 Y
	srl e		;cd9f   ; Y / 8
	srl e		;cda1
	srl e		;cda3
	push hl			;cda5   ; el hueco
	ld hl,0e950h		;cda6   ; los 16 objetos
	ld a,(0e911h)		;cda9   ; 0xE911 la sala actual
	ld b,010h		;cdac   ; 16 objetos
L_CDAE:
	cp (hl)			;cdae   ; en esta sala?
	inc hl			;cdaf
	jr z,L_CDBC		;cdb0   ; si
L_CDB2:
	inc hl			;cdb2   ; se salta la Y
L_CDB3:
	inc hl			;cdb3   ; y la X
	djnz L_CDAE		;cdb4   ; el siguiente
	res 4,(ix+00dh)		;cdb6   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	pop de			;cdba   ; nada
	ret			;cdbb   ; ya esta
L_CDBC:
	ld a,(hl)			;cdbc   ; su Y menos la de Bowls...
	sub e			;cdbd
	adc a,000h		;cdbe
	cp 003h		;cdc0   ; a menos de 3?
	ld a,(0e911h)		;cdc2   ; 0xE911 la sala actual
	jr nc,L_CDB2		;cdc5   ; no
	inc hl			;cdc7   ; su X
	ld a,(hl)			;cdc8
	sub d			;cdc9   ; menos la de Bowls
	cp 003h		;cdca   ; a menos de 3?
	ld a,(0e911h)		;cdcc   ; 0xE911 la sala actual
	jr nc,L_CDB3		;cdcf   ; no
	pop de			;cdd1   ; el hueco
	bit 4,(ix+00dh)		;cdd2   ; bit 4: acaba de soltar uno, no lo vuelve a coger
	ret nz			;cdd6
	dec hl			;cdd7   ; la sala del objeto
	dec hl			;cdd8
	ld (hl),0ffh		;cdd9   ; la sala 0xFF: lo lleva
	ld a,010h		;cddb   ; su numero al hueco
	sub b			;cddd   ; 16 - la cuenta = el numero
	ld (de),a			;cdde   ; al hueco
	call borra_bufer		;cddf   ; la sala sin el objeto
	call rehace_sala		;cde2   ; rehace_sala: La sala otra vez, sin crear objetos (acarreo), y a la VRAM
inventario:		; Pinta los tres huecos del inventario en el marcador
	and a			;cde5   ; sin acarreo
	ld hl,020a8h		;cde6   ; los tres huecos en el marcador...
	ld bc,00903h		;cde9   ; ...9 x 3 caracteres...
	ld a,040h		;cdec   ; ...en blanco
	call color_doble		;cdee   ; color_doble: Un color de dos nibbles con las tablas 0xC825/0xC82D (el bit 6 elige c
	call color_liso		;cdf1   ; color_liso: Un color para todo el dibujo del marcador
	ld hl,0e94dh		;cdf4   ; 0xE94D el inventario: tres objetos (0xFF hueco)
	ld e,0a8h		;cdf7   ; el primero en 0xA8
	ld a,(hl)			;cdf9
	call pinta_marcador		;cdfa   ; pinta_marcador: Pinta el dibujo 0x7C + A en el marcador (VRAM) en la columna E
	inc hl			;cdfd   ; el segundo...
	ld a,(hl)			;cdfe
	ld e,0c0h		;cdff   ; ...en 0xC0
	call pinta_marcador		;ce01   ; pinta_marcador: Pinta el dibujo 0x7C + A en el marcador (VRAM) en la columna E
	inc hl			;ce04   ; el tercero...
	ld a,(hl)			;ce05
	ld e,0d8h		;ce06   ; ...en 0xD8
	jp pinta_marcador		;ce08   ; pinta_marcador: Pinta el dibujo 0x7C + A en el marcador (VRAM) en la columna E
pinta_marcador:		; Pinta el dibujo 0x7C + A en el marcador (VRAM) en la columna E
	cp 0ffh		;ce0b   ; hueco vacio
	ret z			;ce0d
	push hl			;ce0e   ; se guarda HL
	ld hl,07430h		;ce0f   ; la tabla de dibujos a partir del 0x7C
	call suma_2a		;ce12   ; suma_2a: HL = HL + 2A (indice en una tabla de palabras)
	ld a,(hl)			;ce15   ; la direccion del dibujo
	inc hl			;ce16
	ld h,(hl)			;ce17
	ld l,a			;ce18
	ld c,(hl)			;ce19   ; ancho
	inc hl			;ce1a
	ld b,(hl)			;ce1b   ; alto
	inc hl			;ce1c   ; los datos
	ld d,000h		;ce1d   ; la columna en la VRAM: E x 1
	ex de,hl			;ce1f   ; HL = la VRAM, DE = los datos
	push bc			;ce20   ; se guarda el tamano
	ld a,c			;ce21   ; el ancho...
	add a,a			;ce22
	add a,a			;ce23
	add a,a			;ce24
	ld c,a			;ce25   ; ...x 8
L_CE26:
	push bc			;ce26   ; cada columna
	push hl			;ce27
L_CE28:
	ld a,(de)			;ce28   ; el byte...
	call 0004dh		;ce29   ; ...a la VRAM (WRTVRM)
	inc hl			;ce2c   ; 8 bytes mas: el caracter de al lado
	inc hl			;ce2d
	inc hl			;ce2e
	inc hl			;ce2f
	inc hl			;ce30
	inc hl			;ce31
	inc hl			;ce32
	inc hl			;ce33
	inc de			;ce34   ; el siguiente
	djnz L_CE28		;ce35   ; la fila
	pop hl			;ce37   ; el principio
	ld a,l			;ce38   ; la linea dentro del caracter
	and 008h		;ce39
	inc hl			;ce3b   ; la siguiente
	ld b,a			;ce3c
	ld a,l			;ce3d
	and 008h		;ce3e
	xor b			;ce40   ; ha cambiado de caracter?
	jr z,L_CE47		;ce41   ; no
	ld bc,000f8h		;ce43   ; si: al de abajo
	add hl,bc			;ce46
L_CE47:
	pop bc			;ce47   ; el tamano
	dec c			;ce48   ; una linea menos
	jr nz,L_CE26		;ce49   ; sigue
	pop bc			;ce4b   ; el tamano
	ld h,020h		;ce4c   ; los colores: 0x2000 mas alla
	ld a,(de)			;ce4e   ; el primero
	bit 7,a		;ce4f   ; bit 7: uno para todo
	jr nz,L_CE58		;ce51   ; si
	call colores_marcador		;ce53   ; colores_marcador: Los colores de un dibujo del marcador, fila a fila
	pop hl			;ce56   ; se recupera HL
	ret			;ce57   ; ya esta
L_CE58:
	and 07fh		;ce58   ; el color
	call color_doble		;ce5a   ; color_doble: Un color de dos nibbles con las tablas 0xC825/0xC82D (el bit 6 elige c
	call color_liso		;ce5d   ; color_liso: Un color para todo el dibujo del marcador
	pop hl			;ce60   ; se recupera HL
	ret			;ce61   ; ya esta
colores_marcador:		; Los colores de un dibujo del marcador, fila a fila
	and a			;ce62   ; sin acarreo
	push bc			;ce63   ; se guardan
	push hl			;ce64
L_CE65:
	ld a,(de)			;ce65   ; el color
	call color_doble		;ce66   ; color_doble: Un color de dos nibbles con las tablas 0xC825/0xC82D (el bit 6 elige c
	call vram_8		;ce69   ; vram_8: 8 bytes de A a la VRAM desde HL (WRTVRM)
	inc de			;ce6c   ; el siguiente
	djnz L_CE65		;ce6d   ; toda la fila
	pop hl			;ce6f   ; el principio
	ld bc,00100h		;ce70   ; la fila de caracteres de abajo
	add hl,bc			;ce73
	pop bc			;ce74
	dec c			;ce75   ; una menos
	jr nz,colores_marcador		;ce76   ; sigue
	ret			;ce78   ; ya esta
color_liso:		; Un color para todo el dibujo del marcador
	push bc			;ce79   ; se guardan
	push hl			;ce7a
L_CE7B:
	call vram_8		;ce7b   ; vram_8: 8 bytes de A a la VRAM desde HL (WRTVRM)
	djnz L_CE7B		;ce7e   ; toda la fila
	pop hl			;ce80   ; el principio
	ld bc,00100h		;ce81   ; la fila de abajo
	add hl,bc			;ce84
	pop bc			;ce85
	dec c			;ce86   ; una menos
	jr nz,color_liso		;ce87   ; sigue
	ret			;ce89   ; ya esta
rehace_sala:		; La sala otra vez, sin crear objetos (acarreo), y a la VRAM
	ld a,(0e911h)		;ce8a   ; 0xE911 la sala actual
	scf			;ce8d   ; acarreo: sin objetos
	push ix		;ce8e   ; se guarda la ficha
	call monta_sala		;ce90   ; monta_sala: Dibuja la sala 0xE911 en el bufer (con acarreo, sin objetos) y los obj
	call vuelca		;ce93   ; vuelca: El bufer entero a la VRAM: los colores de la zona de juego (pasando po
	pop ix		;ce96
	ret			;ce98   ; ya esta
altavoz:		; El sonido: el bit 0 del puerto C del PPI (el clic del teclado) con dos semiperiodos, 20 veces
	di			;ce99   ; sin interrupciones mientras suena
	ld hl,(0e919h)		;ce9a   ; los dos semiperiodos (0 = nada)
	ld a,h			;ce9d   ; el primero...
	ld (0ceb3h),a		;ce9e   ; se escriben en los ld de abajo
	or l			;cea1   ; ...y el segundo
	ret z			;cea2   ; los dos a 0: callado
	ld a,l			;cea3   ; el segundo...
	ld (0cebch),a		;cea4   ; ...en el ld l de 0xCEBB
	ld a,00eh		;cea7   ; 0x0E: el bit del clic (puerto 0xAB)
	ld b,014h		;cea9   ; 20 vueltas
L_CEAB:
	dec h			;ceab   ; el primer semiperiodo
	jr nz,L_CEB4		;ceac   ; aun no
	xor 001h		;ceae   ; cambia el bit
	out (0abh),a		;ceb0   ; cambia el altavoz
	ld h,000h		;ceb2   ; reescrito por 0xCE9E
L_CEB4:
	dec l			;ceb4   ; el segundo
	jr nz,L_CEAB		;ceb5   ; aun no
	xor 001h		;ceb7   ; cambia el bit
	out (0abh),a		;ceb9
	ld l,000h		;cebb   ; reescrito por 0xCEA4
	djnz L_CEAB		;cebd   ; 20 veces
	ld hl,00000h		;cebf   ; callado otra vez
	ld (0e919h),hl		;cec2   ; 0xE919 el sonido del altavoz: dos semiperiodos (0 = callado; 0xCE99)
	ei			;cec5   ; interrupciones
	ret			;cec6   ; ya esta
suelta:		; Abajo: deja el primer objeto del inventario donde esta Bowls (si se puede) y corre los otros
	bit 2,b		;cec7   ; abajo?
	ret z			;cec9   ; no
	bit 4,(ix+00dh)		;ceca   ; acaba de soltar: nada
	ret nz			;cece
	ld hl,0e94dh		;cecf   ; 0xE94D el inventario: tres objetos (0xFF hueco)
	ld a,(hl)			;ced2   ; el primero del inventario
	cp 0ffh		;ced3   ; inventario vacio
	ret z			;ced5   ; vacio
	push hl			;ced6   ; se guarda
	call deja		;ced7   ; se deja en la sala (0xCEFE)
	pop hl			;ceda
	inc hl			;cedb   ; los huecos se corren
	inc hl			;cedc   ; el tercero
	ld c,(hl)			;cedd
	ld (hl),0ffh		;cede   ; queda vacio
	dec hl			;cee0   ; el segundo...
	ld e,(hl)			;cee1
	ld (hl),c			;cee2   ; ...pasa al tercero? no: el tercero al segundo
	dec hl			;cee3   ; el primero...
	ld (hl),e			;cee4   ; ...el segundo
	call inventario		;cee5   ; inventario: Pinta los tres huecos del inventario en el marcador
	ld b,000h		;cee8   ; lo pulsado: nada
	ret			;ceea   ; ya esta
caracter_objeto:		; D, E = la fila y la columna (en caracteres) del objeto IX
	ld d,(ix+002h)		;ceeb   ; ficha +0x02 Y
	srl d		;ceee   ; Y / 8
	srl d		;cef0
	srl d		;cef2
	ld e,(ix+001h)		;cef4   ; ficha +0x01 X
	srl e		;cef7   ; X / 8
	srl e		;cef9
	srl e		;cefb
	ret			;cefd   ; ya esta
deja:		; El objeto A en la sala, a los pies de Bowls, si debajo hay suelo; si no, se queda
	call caracter_objeto		;cefe   ; caracter_objeto: D, E = la fila y la columna (en caracteres) del objeto IX
	ld c,a			;cf01   ; el objeto
	ld hl,07430h		;cf02   ; su dibujo (0x7C + objeto)
	call suma_2a		;cf05   ; suma_2a: HL = HL + 2A (indice en una tabla de palabras)
	ld a,(hl)			;cf08
	inc hl			;cf09
	ld h,(hl)			;cf0a
	ld l,a			;cf0b
	ld a,004h		;cf0c   ; 4 menos el ancho...
	sub (hl)			;cf0e
	add a,d			;cf0f   ; ...+ la fila de Bowls
	ld d,a			;cf10   ; D
	inc hl			;cf11   ; el alto
	ld a,(hl)			;cf12
	cp 003h		;cf13   ; 3 caracteres de alto?
	jr nz,apunta_objeto		;cf15   ; no: se deja
	add a,e			;cf17   ; la columna de abajo
	dec a			;cf18
	call hay_suelo		;cf19   ; hay_suelo: Busca en la lista de rectangulos uno en esa columna: acarreo si lo hay
	jr nc,apunta_objeto		;cf1c   ; no hay nada: se deja
	pop hl			;cf1e   ; hay algo: no se deja
	pop hl			;cf1f
	ret			;cf20
hay_suelo:		; Busca en la lista de rectangulos uno en esa columna: acarreo si lo hay
	ld (0c5f5h),sp		;cf21   ; 0xC5F5 la SP guardada mientras se usa la lista de choques
	di			;cf25   ; la lista por la pila
	ld sp,(0c5f7h)		;cf26   ; 0xC5F7 el final de la lista de rectangulos solidos (baja desde 0x5B80)
L_CF2A:
	ex af,af'			;cf2a   ; la columna, al otro A
L_CF2B:
	pop hl			;cf2b   ; fila y alto
	ld a,h			;cf2c   ; 0 acaba
	or l			;cf2d
	jr z,L_CF46		;cf2e   ; no hay
	ex af,af'			;cf30   ; la columna
	cp h			;cf31   ; la misma?
	jr nz,L_CF43		;cf32   ; no
	ex af,af'			;cf34
	pop hl			;cf35   ; columna y ancho
	ld a,d			;cf36   ; la fila...
	sub h			;cf37   ; ...dentro?
	jr c,L_CF2B		;cf38   ; no
	cp l			;cf3a
	jr nc,L_CF2B		;cf3b   ; no
	ld sp,(0c5f5h)		;cf3d   ; 0xC5F5 la SP guardada mientras se usa la lista de choques
	ei			;cf41   ; interrupciones
	ret			;cf42   ; acarreo: si
L_CF43:
	pop hl			;cf43   ; se salta
	jr L_CF2A		;cf44   ; sigue
L_CF46:
	ld sp,(0c5f5h)		;cf46   ; 0xC5F5 la SP guardada mientras se usa la lista de choques
	and a			;cf4a   ; sin acarreo: no
	ei			;cf4b   ; interrupciones
	ret			;cf4c   ; ya esta
apunta_objeto:		; El objeto: sala, Y y X en la tabla 0xE950, dibujado en el bufer y a la VRAM
	ld hl,0e950h		;cf4d   ; 0xE950 los 16 objetos del juego: sala, Y, X (0xFF en la sala = lo lleva Bowls)
	ld a,c			;cf50   ; el objeto x 3...
	add a,a			;cf51
	add a,c			;cf52
	add a,l			;cf53   ; ...en 0xE950
	ld l,a			;cf54
	ld a,(0e911h)		;cf55   ; 0xE911 la sala actual
	ld (hl),a			;cf58   ; la sala
	inc hl			;cf59   ; su Y
	ld (hl),d			;cf5a
	inc hl			;cf5b   ; su X
	ld (hl),e			;cf5c
	set 4,(ix+00dh)		;cf5d   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	push ix		;cf61   ; se guarda la ficha
	push bc			;cf63   ; y el numero
	ld iyh,000h		;cf64
	ld a,c			;cf67   ; el objeto...
	add a,07ch		;cf68   ; ...su dibujo 0x7C + objeto
	call pinta_dibujo		;cf6a   ; pinta_dibujo: Pinta el dibujo A de la tabla 0x7338 en el bufer, en la columna D, fil
	pop bc			;cf6d
	pop ix		;cf6e
	push ix		;cf70   ; se guarda todo...
	push hl			;cf72
	push bc			;cf73
	push de			;cf74
	call vuelca		;cf75   ; ...y a la VRAM
	pop de			;cf78
	pop bc			;cf79
	pop hl			;cf7a
	pop ix		;cf7b
	ret			;cf7d   ; ya esta

; ----------------------------------------------------------------------
; DATOS tabla_tipos: Los manejadores de los 29 tipos de objeto (0xCCAC, cada
;   cuadro)
;   0xcf7e..0xcfb8  (58 bytes)
DATA_tabla_tipos:
	defw 0c8c5h,0cfb8h,0cfc1h,0cfcah,0cfd3h,0cfdch,0cfe5h,0d067h	; cf7e
	defw 0cfeeh,0d088h,0cff7h,0d070h,0d000h,0d009h,0d078h,0d047h	; cf8e
	defw 0d04fh,0d080h,0d057h,0d089h,0d05fh,0d162h,0d44fh,0d5bch	; cf9e
	defw 0d237h,0d29eh,0d360h,0d4a4h,0d745h	; cfae

; ======================================================================
; CODIGO 0xcfb8..0xd317  (863 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS ENEMIGOS =====
; ----------------------------------------------------------------------
tipo_1:		; Su dibujo (0x5B88, 4 cuadros), patrulla y toca
	ld hl,05b88h		;cfb8   ; la base del dibujo (un cuadro antes del primero)
	ld bc,00401h		;cfbb   ; 4 cuadros, uno por cuadro
	jp enemigo_24		;cfbe   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_2:		; Su dibujo (0x5CA8), patrulla y toca
	ld hl,05ca8h		;cfc1   ; la base
	ld bc,00401h		;cfc4   ; 4 cuadros
	jp enemigo_24		;cfc7   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_3:		; Su dibujo (0x5DC8, 5 cuadros), patrulla y toca
	ld hl,05dc8h		;cfca   ; la base
	ld bc,00501h		;cfcd   ; 5 cuadros
	jp enemigo_24		;cfd0   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_4:		; Su dibujo (0x5F30, cada 2 cuadros), patrulla y toca
	ld hl,05f30h		;cfd3   ; la base
	ld bc,00402h		;cfd6   ; 4 cuadros, cada 2
	jp enemigo_24		;cfd9   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_5:		; Su dibujo (0x6050), patrulla y toca
	ld hl,06050h		;cfdc   ; la base
	ld bc,00401h		;cfdf   ; 4 cuadros
	jp enemigo_24		;cfe2   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_6:		; Su dibujo (0x6170, 2 cuadros), patrulla y toca
	ld hl,06170h		;cfe5   ; la base
	ld bc,00201h		;cfe8   ; 2 cuadros
	jp enemigo_24		;cfeb   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_8:		; Su dibujo (0x6300, 8 cuadros), patrulla y toca
	ld hl,06300h		;cfee   ; la base
	ld bc,00802h		;cff1   ; 8 cuadros, cada 2
	jp enemigo_24		;cff4   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_10:		; Su dibujo (0x6540), patrulla y toca
	ld hl,06540h		;cff7   ; la base
	ld bc,00402h		;cffa   ; 4 cuadros, cada 2
	jp enemigo_24		;cffd   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_12:		; Su dibujo (0x6738), patrulla y toca
	ld hl,06738h		;d000   ; la base
	ld bc,00402h		;d003   ; 4 cuadros, cada 2
	jp enemigo_24		;d006   ; enemigo_24: Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve,
tipo_13:		; El que se lleva el objeto 1: si Bowls lo lleva, se deja tocar sin matarle y desaparece
	ld hl,067f8h		;d009   ; la base
	ld bc,00301h		;d00c   ; 3 cuadros
	bit 1,(ix+00dh)		;d00f   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jp nz,deshace		;d013   ; deshace: Le han dado: se va borrando de arriba abajo con sonido, y la ficha que
	call mueve_24		;d016   ; se mueve
	ld a,001h		;d019   ; lleva Bowls el objeto 1?
	call lleva		;d01b   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	jp nz,toca_bowls		;d01e   ; no: toca como todos
	push ix		;d021   ; el objeto...
	push ix		;d023
	pop iy		;d025   ; ...hace de Bowls (IY)
	ld ix,0e3a0h		;d027   ; y Bowls de objeto (IX)
	call L_CCC4		;d02b   ; con el: se mira si se tocan, al reves
	pop ix		;d02e   ; el objeto otra vez
	bit 1,(ix+00dh)		;d030   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ret z			;d034   ; no se tocan
	ld (ix+00fh),000h		;d035   ; tocado: se deshace
	ld (ix+00ch),046h		;d039   ; ficha +0x0C color
	ret			;d03d   ; ya esta
lleva:		; NZ si Bowls no lleva el objeto A en el inventario
	ld hl,0e94dh		;d03e   ; 0xE94D el inventario: tres objetos (0xFF hueco)
	ld bc,00003h		;d041   ; 3 huecos
	cpir		;d044   ; busca A
	ret			;d046   ; Z si lo lleva
tipo_15:		; Su dibujo (0x6948), patrulla y toca
	ld hl,06948h		;d047   ; la base
	ld bc,00402h		;d04a   ; 4 cuadros, cada 2
	jr enemigo_24		;d04d   ; al comun de 24 pixeles
tipo_16:		; Su dibujo (0x6A08), patrulla y toca
	ld hl,06a08h		;d04f   ; la base
	ld bc,00401h		;d052   ; 4 cuadros
	jr enemigo_24		;d055   ; al comun
tipo_18:		; Su dibujo (0x6C60, 6 cuadros), patrulla y toca
	ld hl,06c60h		;d057   ; la base
	ld bc,00601h		;d05a   ; 6 cuadros
	jr enemigo_24		;d05d   ; al comun
tipo_20:		; Su dibujo (0x6E10), patrulla y toca
	ld hl,06e10h		;d05f   ; la base
	ld bc,00402h		;d062   ; 4 cuadros, cada 2
	jr enemigo_24		;d065   ; al comun
tipo_7:		; Su dibujo de 16 pixeles (0x6208), patrulla y toca
	ld hl,06208h		;d067   ; la base
	ld bc,00402h		;d06a   ; 4 cuadros, cada 2
	jp enemigo_16		;d06d   ; enemigo_16: Un enemigo de 16 pixeles: como 0xD08A
tipo_11:		; Su dibujo de 16 pixeles (0x6678), patrulla y toca
	ld hl,06678h		;d070   ; la base
	ld bc,00401h		;d073   ; 4 cuadros
	jr enemigo_16		;d076   ; al comun de 16 pixeles
tipo_14:		; Su dibujo de 16 pixeles (0x6888), patrulla y toca
	ld hl,06888h		;d078   ; la base
	ld bc,00401h		;d07b   ; 4 cuadros
	jr enemigo_16		;d07e   ; al comun de 16
tipo_17:		; Su dibujo (0x6AB0, 6 cuadros), patrulla y toca
	ld hl,06ab0h		;d080   ; la base
	ld bc,00602h		;d083   ; 6 cuadros, cada 2
	jr enemigo_24		;d086   ; al comun de 24
tipo_9:		; Los tipos 9 y 19 no hacen nada
	nop			;d088   ; nada
L_D089:
	ret			;d089   ; ya esta
enemigo_24:		; Un enemigo de 24 pixeles: si le han dado se deshace; si no, se mueve, se dibuja y toca
	bit 1,(ix+00dh)		;d08a   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr nz,deshace		;d08e   ; tocado por la bala: se deshace
	call mueve_24		;d090   ; mueve_24: Patrulla y dibujo de 24 pixeles
	jp toca_bowls		;d093   ; toca_bowls: Si el objeto IX y Bowls se solapan pixel a pixel, Bowls queda tocado (
deshace:		; Le han dado: se va borrando de arriba abajo con sonido, y la ficha queda libre
	call L_D0D9		;d096   ; su dibujo en la lista
L_D099:
	ld (ix+00ch),046h		;d099   ; color 0x46
	ld l,(ix+006h)		;d09d   ; ficha +0x06 donde esta en el bufer (bajo)
	ld h,(ix+007h)		;d0a0   ; ficha +0x07 donde esta en el bufer (alto)
	ld a,(ix+00bh)		;d0a3   ; ficha +0x0B alto en caracteres
	add a,a			;d0a6   ; el alto x 8...
	add a,a			;d0a7
	add a,a			;d0a8   ; ...filas
	inc (ix+00fh)		;d0a9   ; una fila mas cada cuadro
	ld c,(ix+00fh)		;d0ac   ; ficha +0x0F cuenta del segundo contador
	cp c			;d0af   ; todas borradas?
	jr z,L_D0C9		;d0b0   ; si
L_D0B2:
	ld b,(ix+008h)		;d0b2   ; ficha +0x08 ancho en bytes del dibujo
L_D0B5:
	ld (hl),000h		;d0b5   ; las filas borradas a cero
	inc hl			;d0b7   ; el siguiente
	djnz L_D0B5		;d0b8   ; todo el ancho
	dec c			;d0ba   ; una fila menos
	jr nz,L_D0B2		;d0bb   ; sigue
	ld h,080h		;d0bd   ; el sonido sube con las filas
	ld a,(ix+00fh)		;d0bf   ; ficha +0x0F cuenta del segundo contador
	add a,a			;d0c2   ; las filas x 4...
	add a,a			;d0c3
	ld l,a			;d0c4   ; ...el semiperiodo
	ld (0e919h),hl		;d0c5   ; 0xE919 el sonido del altavoz: dos semiperiodos (0 = callado; 0xCE99)
	ret			;d0c8   ; ya esta
L_D0C9:
	ld (ix+000h),0feh		;d0c9   ; borrado entero: ficha libre
	ret			;d0cd   ; ya esta
mueve_16:		; Patrulla y dibujo de 16 pixeles
	call patrulla		;d0ce   ; patrulla: Cuenta atras en X (+9) y en Y (+0xF): al llegar a 0 se da la vuelta; a
L_D0D1:
	call dibuja_16		;d0d1   ; dibuja_16: Copia el cuadro del objeto IX (16 pixeles) a la lista del cuadro, desp
	jr color_objeto		;d0d4   ; y su color
mueve_24:		; Patrulla y dibujo de 24 pixeles
	call patrulla		;d0d6   ; patrulla: Cuenta atras en X (+9) y en Y (+0xF): al llegar a 0 se da la vuelta; a
L_D0D9:
	call dibuja_24		;d0d9   ; dibuja_24: Copia el cuadro del objeto IX (24 pixeles) a la lista del cuadro, desp
color_objeto:		; El color del objeto en la lista, una vez por caracter
	call L_C774		;d0dc   ; ancho y alto en caracteres
	ld hl,(0e900h)		;d0df   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ld a,(ix+00ch)		;d0e2   ; ficha +0x0C color
	ld d,b			;d0e5   ; el ancho, guardado
L_D0E6:
	ld (hl),a			;d0e6   ; el color
	inc hl			;d0e7   ; el siguiente
	djnz L_D0E6		;d0e8   ; todo el ancho
	ld b,d			;d0ea   ; otra vez el ancho
	dec c			;d0eb   ; una fila menos
	jr nz,L_D0E6		;d0ec   ; sigue
	ld (0e900h),hl		;d0ee   ; 0xE900 final de la lista de lo que se dibuja en el cuadro (desde 0xE500)
	ret			;d0f1   ; el final de la lista
enemigo_16:		; Un enemigo de 16 pixeles: como 0xD08A
	bit 1,(ix+00dh)		;d0f2   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr nz,L_D0FE		;d0f6   ; tocado: se deshace
	call mueve_16		;d0f8   ; mueve_16: Patrulla y dibujo de 16 pixeles
	jp toca_bowls		;d0fb   ; toca_bowls: Si el objeto IX y Bowls se solapan pixel a pixel, Bowls queda tocado (
L_D0FE:
	call L_D0D1		;d0fe   ; su dibujo de 16
	jr L_D099		;d101   ; y se deshace
patrulla:		; Cuenta atras en X (+9) y en Y (+0xF): al llegar a 0 se da la vuelta; anima y mueve
	push hl			;d103   ; se guardan dibujo...
	push bc			;d104   ; ...y cuadros
	dec (ix+009h)		;d105   ; el contador de X
	jr nz,L_D120		;d108   ; aun no
	ld a,(ix+00ah)		;d10a   ; vuelve a empezar...
	ld (ix+009h),a		;d10d   ; ficha +0x09 contador
	ld a,(ix+003h)		;d110   ; ...y el dx cambia de signo
	neg		;d113
	ld (ix+003h),a		;d115   ; ficha +0x03 dx
	ld a,(ix+00dh)		;d118   ; y mira al otro lado
	xor 001h		;d11b   ; el bit de mirar
	ld (ix+00dh),a		;d11d   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
L_D120:
	dec (ix+00fh)		;d120   ; el de Y
	jr nz,L_D133		;d123   ; aun no
	ld a,(ix+00eh)		;d125   ; ficha +0x0E segundo contador / banderas
	ld (ix+00fh),a		;d128   ; ficha +0x0F cuenta del segundo contador
	ld a,(ix+004h)		;d12b   ; dy cambia de signo
	neg		;d12e
	ld (ix+004h),a		;d130   ; ficha +0x04 dy
L_D133:
	pop bc			;d133   ; cuadros y velocidad
	dec c			;d134   ; C = 1: anima cada cuadro; 2: uno si y otro no (bit 6)
	jr z,L_D143		;d135   ; cada cuadro
	ld a,(ix+00dh)		;d137   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	xor 040h		;d13a   ; uno si y otro no
	ld (ix+00dh),a		;d13c   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	and 040h		;d13f
	jr z,L_D14E		;d141   ; este no
L_D143:
	ld a,(ix+005h)		;d143   ; el cuadro siguiente, de 0 a B-1
	inc a			;d146   ; el siguiente
	cp b			;d147   ; hasta B
	jr c,L_D14B		;d148
	xor a			;d14a   ; de vuelta al 0
L_D14B:
	ld (ix+005h),a		;d14b   ; ficha +0x05 cuadro del dibujo
L_D14E:
	ld a,(ix+001h)		;d14e   ; X + dx, Y + dy
	add a,(ix+003h)		;d151   ; ficha +0x03 dx
	ld (ix+001h),a		;d154   ; ficha +0x01 X
	ld a,(ix+002h)		;d157   ; ficha +0x02 Y
	add a,(ix+004h)		;d15a   ; ficha +0x04 dy
	ld (ix+002h),a		;d15d   ; ficha +0x02 Y
	pop hl			;d160   ; el dibujo
	ret			;d161   ; ya esta
tipo_21:		; Paso a otra sala sin borde: segun su contador, por arriba, abajo, izquierda o derecha
	ld a,(ix+00ah)		;d162   ; ficha +0x0A valor inicial del contador
	ld iy,0e3a0h		;d165   ; Bowls
	and a			;d169   ; 0: abajo
	jr z,L_D192		;d16a
	dec a			;d16c   ; 1: abajo por la derecha
	jr z,L_D1AA		;d16d
	dec a			;d16f   ; 2: arriba por la izquierda
	jr z,L_D1B9		;d170
	ld a,(iy+002h)		;d172   ; Bowls por encima de 8?
	cp 008h		;d175   ; 3: arriba por la derecha
	call nc,a_izquierda_sala		;d177   ; a_izquierda_sala: Acarreo si Bowls esta a la izquierda de 8
	ret nc			;d17a   ; no esta ahi
	ld bc,0e600h		;d17b   ; pasa a la sala vecina 0 con X = 0xE6
L_D17E:
	ld hl,0e3a1h		;d17e   ; la X de Bowls
	call cambia_sala		;d181   ; cambia_sala: Pone B en la coordenada HL de Bowls y pasa a la sala vecina C (tabla 0
	ld bc,07002h		;d184   ; Y = 0x70, la vecina 2 (arriba)
L_D187:
	ld hl,0e3a2h		;d187   ; la Y de Bowls
	call cambia_sala		;d18a   ; cambia_sala: Pone B en la coordenada HL de Bowls y pasa a la sala vecina C (tabla 0
	pop hl			;d18d   ; se tira la vuelta...
	pop hl			;d18e   ; ...: al bucle
	jp bucle		;d18f   ; bucle: Un cuadro del juego: los objetos se mueven, se borran del bufer, se pi
L_D192:
	ld a,(iy+002h)		;d192   ; la Y de Bowls
	cp 088h		;d195   ; por debajo de 0x88?
	ccf			;d197
	call nc,a_derecha_sala		;d198   ; a_derecha_sala: Acarreo si Bowls esta a la derecha de 0xE8
	ret nc			;d19b   ; no
	ld bc,01201h		;d19c   ; X = 0x12, la vecina 1 (derecha)
L_D19F:
	ld hl,0e3a1h		;d19f   ; la X
	call cambia_sala		;d1a2   ; cambia_sala: Pone B en la coordenada HL de Bowls y pasa a la sala vecina C (tabla 0
	ld bc,01003h		;d1a5   ; Y = 0x10, la vecina 3 (abajo)
	jr L_D187		;d1a8
L_D1AA:
	ld a,(iy+002h)		;d1aa   ; la Y
	cp 088h		;d1ad   ; por debajo de 0x88?
	ccf			;d1af
	call nc,a_izquierda_sala		;d1b0   ; a_izquierda_sala: Acarreo si Bowls esta a la izquierda de 8
	ret nc			;d1b3   ; no
	ld bc,0e000h		;d1b4   ; X = 0xE0, la vecina 0 (izquierda)
	jr L_D19F		;d1b7
L_D1B9:
	ld a,(iy+002h)		;d1b9   ; la Y
	cp 008h		;d1bc   ; por encima de 8?
	call nc,a_derecha_sala		;d1be   ; a_derecha_sala: Acarreo si Bowls esta a la derecha de 0xE8
	ret nc			;d1c1   ; no
	ld bc,01a01h		;d1c2   ; X = 0x1A, la vecina 1
	jr L_D17E		;d1c5
a_derecha_sala:		; Acarreo si Bowls esta a la derecha de 0xE8
	ld a,(iy+001h)		;d1c7   ; la X de Bowls
	cp 0e8h		;d1ca   ; 0xE8 o mas?
	ccf			;d1cc   ; acarreo si
	ret			;d1cd   ; ya esta
a_izquierda_sala:		; Acarreo si Bowls esta a la izquierda de 8
	ld a,(iy+001h)		;d1ce   ; la X
	cp 008h		;d1d1   ; menos de 8?
	ret			;d1d3   ; acarreo si
dispara:		; El disparo: con balas y sin otro en el aire, crea la ficha de la bala (tipo 24)
	call palanca		;d1d4   ; palanca: Lo que se pulsa: direccion de GTSTCK (con la tabla 0xCAFB) y bit 4 el
	bit 4,a		;d1d7   ; bit 4: disparo
	ret z			;d1d9   ; no dispara
	bit 0,(ix+00eh)		;d1da   ; ya hay una bala en el aire
	ret nz			;d1de   ; ya hay una
	ld a,(0e947h)		;d1df   ; quedan balas?
	and a			;d1e2
	ret z			;d1e3   ; sin balas
	dec a			;d1e4   ; una menos
	ld (0e947h),a		;d1e5   ; 0xE947 las balas
	sla a		;d1e8   ; y se borra del marcador
	sla a		;d1ea   ; la bala x 8...
	sla a		;d1ec
	ld hl,02240h		;d1ee   ; ...en la VRAM 0x2240
	call suma_a		;d1f1   ; suma_a: HL = HL + A
	ld a,011h		;d1f4   ; color 0x11: negro, se borra
	call vram_8		;d1f6   ; vram_8: 8 bytes de A a la VRAM desde HL (WRTVRM)
	ld hl,08023h		;d1f9   ; el sonido del disparo
	ld (0e919h),hl		;d1fc   ; 0xE919 el sonido del altavoz: dos semiperiodos (0 = callado; 0xCE99)
	push ix		;d1ff   ; se guarda Bowls
	call ficha_libre		;d201   ; una ficha libre para la bala
	push ix		;d204   ; la nueva...
	pop iy		;d206   ; ...en IY
	pop ix		;d208   ; Bowls en IX
	ld (iy+003h),006h		;d20a   ; dx = 6...
	bit 0,(ix+00dh)		;d20e   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr nz,L_D218		;d212   ; mira a la derecha
	ld (iy+003h),0fah		;d214   ; ...o -6 si mira a la izquierda
L_D218:
	ld a,(ix+001h)		;d218   ; la X de Bowls...
	ld (iy+001h),a		;d21b
	ld a,(ix+002h)		;d21e   ; ...y su Y + 16
	add a,010h		;d221   ; + 16
	ld (iy+002h),a		;d223
	ld (iy+000h),018h		;d226   ; tipo 24
	ld (iy+00bh),001h		;d22a   ; un caracter de alto
	ld (iy+00dh),080h		;d22e   ; sin fondo guardado
	set 0,(ix+00eh)		;d232   ; la bala en el aire
	ret			;d236   ; ya esta
tipo_24:		; La bala: avanza hasta chocar o salir; si toca a un enemigo, este se deshace
	ld a,(ix+001h)		;d237   ; ficha +0x01 X
	push af			;d23a   ; la X de antes
	ld c,002h		;d23b   ; 16 pixeles
	call choca		;d23d   ; choques con lo solido
	pop af			;d240
	cp (ix+001h)		;d241   ; se ha parado: fin
	jr nz,fin_bala		;d244   ; se ha parado: fin
	ld a,(ix+001h)		;d246   ; ficha +0x01 X
	add a,(ix+003h)		;d249   ; ficha +0x03 dx
	ld (ix+001h),a		;d24c   ; ficha +0x01 X
	cp 0e8h		;d24f   ; fuera por los lados: fin
	jr nc,fin_bala		;d251   ; 0xE8 o mas: fin
	cp 007h		;d253   ; menos de 7...
	jr c,fin_bala		;d255   ; ...fin
	ld a,(ix+00dh)		;d257   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	xor 001h		;d25a   ; el dibujo cambia de lado cada cuadro
	ld (ix+00dh),a		;d25c   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ld hl,07048h		;d25f   ; su dibujo
	call dibuja_16		;d262   ; dibuja_16: Copia el cuadro del objeto IX (16 pixeles) a la lista del cuadro, desp
	ld iy,0e3a0h		;d265   ; cada ficha detras de Bowls
L_D269:
	ld de,00010h		;d269   ; la ficha siguiente
	add iy,de		;d26c
	bit 1,(iy+00dh)		;d26e   ; ya tocado
	jr nz,L_D28C		;d272
	ld a,(iy+000h)		;d274   ; el tipo 6 no se deshace
	cp 006h		;d277   ; la piedra (6) no
	jr z,L_D28C		;d279
	cp 015h		;d27b   ; hasta el 0x14: los enemigos
	call c,L_CCC4		;d27d   ; se tocan?
	bit 1,(iy+00dh)		;d280   ; tocado?
	jr z,L_D28C		;d284   ; no
	ld (iy+00fh),000h		;d286   ; tocado
	jr fin_bala		;d28a   ; la bala se acaba
L_D28C:
	ld a,(iy+000h)		;d28c   ; la siguiente...
	cp 0ffh		;d28f   ; ...hasta el final
	jr nz,L_D269		;d291
	ret			;d293   ; ya esta
fin_bala:		; La bala se acaba: ficha libre
	ld (ix+000h),0feh		;d294   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
sin_bala:		; Ya no hay bala en el aire
	ld hl,0e3aeh		;d298   ; el bit 0 de las banderas de Bowls (+0x0E)
	res 0,(hl)		;d29b
	ret			;d29d   ; ya esta
tipo_25:		; Interruptor: tocandolo, hace lo suyo (tabla 0xD317 por el contador)
	dec (ix+009h)		;d29e   ; ficha +0x09 contador
	jr nz,mira_interruptor		;d2a1   ; aun no: mira si Bowls lo toca
	call caracter_objeto		;d2a3   ; caracter_objeto: D, E = la fila y la columna (en caracteres) del objeto IX
	ld a,033h		;d2a6   ; el dibujo 0x33: el interruptor pulsado
	ld iyh,000h		;d2a8
	call pinta_dibujo		;d2ab   ; pinta_dibujo: Pinta el dibujo A de la tabla 0x7338 en el bufer, en la columna D, fil
	push ix		;d2ae   ; se guarda todo
	push bc			;d2b0
	push de			;d2b1
	call vuelca		;d2b2   ; vuelca: El bufer entero a la VRAM: los colores de la zona de juego (pasando po
	pop de			;d2b5
	pop bc			;d2b6
	pop ix		;d2b7
	ld a,(ix+00ah)		;d2b9   ; ficha +0x0A valor inicial del contador
	cp 002h		;d2bc   ; la clase...
	ld hl,0e948h		;d2be   ; las luces segun 0xE948
	call suma_a		;d2c1   ; suma_a: HL = HL + A
	ld a,(hl)			;d2c4   ; lo que vale
	and a			;d2c5
	ret z			;d2c6   ; apagado: ya esta
luz:		; Cambia el color del piloto del interruptor (xor 6: rojo / verde)
	call sitio_bufer		;d2c7   ; sitio_bufer: HL = el objeto IX en el bufer (0x4000 + X/8 + Y x 4), B su ancho y C s
	ld a,(hl)			;d2ca   ; el color
	xor 006h		;d2cb   ; rojo o verde
	ld bc,00202h		;d2cd   ; 2x2
	call rellena		;d2d0   ; rellena: Rellena B bytes por fila, C filas, con A (las filas de 32 bytes)
	ld c,002h		;d2d3   ; 2 filas
	xor 006h		;d2d5   ; el otro
	call rellena		;d2d7   ; rellena: Rellena B bytes por fila, C filas, con A (las filas de 32 bytes)
	push ix		;d2da   ; ...a la VRAM
	call vuelca		;d2dc   ; vuelca: El bufer entero a la VRAM: los colores de la zona de juego (pasando po
	pop ix		;d2df
	ret			;d2e1   ; ya esta
mira_interruptor:		; Si Bowls toca el interruptor, lo que haga (bit 4 hasta que se suelte)
	call toca_interruptor		;d2e2   ; toca_interruptor: Acarreo si Bowls no esta encima del interruptor; si esta, salta a su a
	ret c			;d2e5   ; no lo toca
	res 4,(ix+00dh)		;d2e6   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ret			;d2ea   ; ya esta
toca_interruptor:		; Acarreo si Bowls no esta encima del interruptor; si esta, salta a su accion
	ld (ix+009h),000h		;d2eb   ; ficha +0x09 contador
	ld iy,0e3a0h		;d2ef   ; Bowls
	ld a,(ix+001h)		;d2f3   ; ficha +0x01 X
	sub (iy+001h)		;d2f6   ; la X del interruptor menos la de Bowls...
	add a,008h		;d2f9   ; ...a menos de 8?
	cp 010h		;d2fb
	ret nc			;d2fd   ; no
	ld a,(ix+002h)		;d2fe   ; ficha +0x02 Y
	sub (iy+002h)		;d301   ; la Y menos la de Bowls...
	add a,014h		;d304   ; ...a menos de 0x14?
	cp 028h		;d306
	ret nc			;d308   ; no
	ld a,(ix+00ah)		;d309   ; ficha +0x0A valor inicial del contador
	ld hl,0d317h		;d30c   ; la tabla de acciones
	call suma_2a		;d30f   ; suma_2a: HL = HL + 2A (indice en una tabla de palabras)
	ld a,(hl)			;d312   ; la accion
	inc hl			;d313
	ld h,(hl)			;d314
	ld l,a			;d315
llama_hl:		; jp (hl): con call 0xD316 se llama a la direccion de HL
	jp (hl)			;d316

; ----------------------------------------------------------------------
; DATOS tabla_interruptor: Lo que hace cada clase de interruptor (0xD30C)
;   0xd317..0xd31d  (6 bytes)
DATA_tabla_interruptor:
	defb 054h,0d3h,037h,0d3h,01dh,0d3h	; d317

; ======================================================================
; CODIGO 0xd31d..0xd35f  (66 bytes)
; ======================================================================


interruptor_2:		; Dibuja encima de la sala actual lo de la sala 46 (sin objetos) y se quita
	call luz		;d31d   ; luz: Cambia el color del piloto del interruptor (xor 6: rojo / verde)
	ld (ix+000h),0feh		;d320   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	push ix		;d324   ; se guarda la ficha
	ld hl,(0c5f7h)		;d326   ; 0xC5F7 el final de la lista de rectangulos solidos (baja desde 0x5B80)
	push hl			;d329   ; y la lista de rectangulos
	ld a,02eh		;d32a   ; la sala 46...
	and a			;d32c   ; ...con sus objetos? no: sin acarreo y con 0x2E
	call monta_sala		;d32d   ; monta_sala: Dibuja la sala 0xE911 en el bufer (con acarreo, sin objetos) y los obj
	pop hl			;d330   ; la lista de rectangulos otra vez
	ld (0c5f7h),hl		;d331   ; 0xC5F7 el final de la lista de rectangulos solidos (baja desde 0x5B80)
	pop ix		;d334   ; la ficha
	ret			;d336   ; ya esta
interruptor_1:		; Con el objeto 3, abre o cierra la puerta (0xE949)
	scf			;d337   ; acarreo: aun no
	bit 4,(ix+00dh)		;d338   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ret nz			;d33c   ; ya pulsado
	ld a,003h		;d33d   ; el objeto 3
	call lleva		;d33f   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	ret nz			;d342   ; no lo lleva
	ld hl,0e949h		;d343   ; 0xE949 la puerta del ascensor, abierta o cerrada (0xD337)
L_D346:
	ld a,(hl)			;d346   ; el bit 0...
	and 001h		;d347
	xor 001h		;d349   ; ...cambia
	ld (hl),a			;d34b
	set 4,(ix+00dh)		;d34c   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	pop hl			;d350   ; se tira la vuelta
	jp luz		;d351   ; luz: Cambia el color del piloto del interruptor (xor 6: rojo / verde)
interruptor_0:		; Llama al ascensor (0xE948)
	scf			;d354   ; acarreo
	bit 4,(ix+00dh)		;d355   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ret nz			;d359   ; ya pulsado
	ld hl,0e948h		;d35a   ; 0xE948 el ascensor: 0 parado, 1 sube, 2 baja (y bit 1: llamado)
	jr L_D346		;d35d   ; sigue

; ----------------------------------------------------------------------
; DATOS suelto_d35f: Un byte entre dos rutinas
;   0xd35f..0xd360  (1 bytes)
DATA_suelto_d35f:
	defb 0c9h	; d35f

; ======================================================================
; CODIGO 0xd360..0xd44a  (234 bytes)
; ======================================================================


tipo_26:		; Puertas y cerraduras: segun su contador
	ld a,(ix+00ah)		;d360   ; ficha +0x0A valor inicial del contador
	and a			;d363   ; la clase 0?
	jr nz,puerta_1		;d364   ; no
	ld a,002h		;d366   ; 0: hace falta el objeto 2...
	call lleva		;d368   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	ret z			;d36b   ; lo lleva: pasa
	ld iy,0e3a0h		;d36c   ; Bowls
	ld a,(iy+002h)		;d370   ; ...si no, Bowls no pasa de X = 0x1C
	cp 060h		;d373   ; por debajo de 0x60?
	ret c			;d375   ; no
	ld a,(iy+001h)		;d376   ; la X
	cp 01ch		;d379   ; pasada 0x1C?
	ret nc			;d37b   ; no
	ld (iy+001h),01ch		;d37c   ; no pasa de 0x1C
	ret			;d380   ; ya esta
puerta_1:		; 1: la puerta que abre el objeto 5 (0xE94C)
	dec a			;d381   ; la clase 1?
	jr z,puerta_ascensor		;d382   ; la puerta del ascensor
	ex af,af'			;d384   ; la clase, al otro A
	ld iy,0e3a0h		;d385   ; Bowls
	ld a,(iy+001h)		;d389   ; en la misma X que la puerta?
	cp (ix+001h)		;d38c   ; ficha +0x01 X
	ret nz			;d38f   ; no
	ld a,(iy+002h)		;d390   ; y en la misma Y?
	cp (ix+002h)		;d393   ; ficha +0x02 Y
	ret nz			;d396   ; no
	ex af,af'			;d397   ; la clase
	dec a			;d398   ; 2?
	jr nz,municion		;d399   ; no: 3 o 4
	ld a,(0e94ch)		;d39b   ; 0xE94C la puerta de la sala 10 ya abierta
	and a			;d39e   ; ya abierta?
	jr nz,L_D3B4		;d39f   ; si
	ld a,005h		;d3a1   ; el objeto 5
	call lleva		;d3a3   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	ret nz			;d3a6   ; no lo lleva
	ld hl,0e962h		;d3a7   ; 0xE962: el objeto 5 pasa a la sala 9
	ld (hl),009h		;d3aa
	ld a,001h		;d3ac   ; abierta
	ld (0e94ch),a		;d3ae   ; 0xE94C la puerta de la sala 10 ya abierta
	jp L_C49C		;d3b1   ; la sala de nuevo con sus objetos
L_D3B4:
	ld a,(ix+001h)		;d3b4   ; ficha +0x01 X
	push af			;d3b7   ; la X...
	add a,018h		;d3b8   ; ...24 mas: lo que hay al otro lado
	ld (ix+001h),a		;d3ba   ; ficha +0x01 X
	call coge		;d3bd   ; coge: Si hay hueco en el inventario y un objeto del juego a los pies, lo cog
	pop af			;d3c0
	ld (ix+001h),a		;d3c1   ; ficha +0x01 X
puerta_ascensor:		; La puerta del ascensor: cerrada o abierta segun 0xE949 y el objeto 3
	ld iy,0e3b0h		;d3c4   ; la segunda ficha
L_D3C8:
	ld a,(iy+000h)		;d3c8   ; el tipo
	cp 003h		;d3cb   ; 3?
	jr z,L_D3D8		;d3cd   ; si
	inc a			;d3cf   ; 0xFF: fin
	ret z			;d3d0
	ld de,00010h		;d3d1   ; la siguiente
	add iy,de		;d3d4
	jr L_D3C8		;d3d6
L_D3D8:
	ld (iy+00ch),040h		;d3d8   ; color 0x40
	ld a,003h		;d3dc   ; el objeto 3
	call lleva		;d3de   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	ret nz			;d3e1   ; no lo lleva
	ld a,(0e949h)		;d3e2   ; 0xE949 la puerta del ascensor, abierta o cerrada (0xD337)
	and a			;d3e5   ; la puerta abierta?
	ret z			;d3e6   ; no
	ld (iy+00ch),041h		;d3e7   ; color 0x41
	ret			;d3eb   ; ya esta
municion:		; 3: con el objeto 7, 5 balas
	dec a			;d3ec   ; la clase 3?
	jr nz,reactor		;d3ed   ; no: el reactor
	ld a,007h		;d3ef   ; el objeto 7
	call lleva		;d3f1   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	ret nz			;d3f4   ; no lo lleva
	ld bc,00005h		;d3f5   ; 5 balas
	ld hl,0e947h		;d3f8   ; 0xE947 las balas
	ld (hl),c			;d3fb
	ld hl,0d44ah		;d3fc   ; sus dibujos...
	ld de,02240h		;d3ff   ; ...en la VRAM 0x2240
L_D402:
	ld a,(hl)			;d402   ; el color...
	call color_doble		;d403   ; color_doble: Un color de dos nibbles con las tablas 0xC825/0xC82D (el bit 6 elige c
	ex de,hl			;d406
	call vram_8		;d407   ; vram_8: 8 bytes de A a la VRAM desde HL (WRTVRM)
	ex de,hl			;d40a
	inc hl			;d40b   ; el siguiente
	dec c			;d40c   ; 5
	jr nz,L_D402		;d40d
	ret			;d40f   ; ya esta
reactor:		; 4: las dos piezas del reactor, el objeto 8 y luego el 6 (0xE94B)
	ld a,(0e94bh)		;d410   ; 0xE94B lo hecho en la sala del reactor: 0 nada, 1 la primera pieza, 2 las dos
	and a			;d413   ; ninguna aun?
	jr nz,L_D43B		;d414   ; una ya
	ld a,008h		;d416   ; el objeto 8
	call lleva		;d418   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	ret nz			;d41b   ; no lo lleva
	call reactor_lleno		;d41c   ; pone la primera pieza en el dibujo
	call rehace_sala		;d41f   ; rehace_sala: La sala otra vez, sin crear objetos (acarreo), y a la VRAM
	ld a,001h		;d422   ; la primera
	ld (0e94bh),a		;d424   ; 0xE94B lo hecho en la sala del reactor: 0 nada, 1 la primera pieza, 2 las dos
	ld a,008h		;d427   ; y se quita el objeto 8
quita_objeto:		; Quita del inventario el objeto A y corre los otros
	call lleva		;d429   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
L_D42C:
	ld e,(hl)			;d42c   ; el siguiente...
	dec hl			;d42d   ; ...pasa a su sitio
	ld (hl),0ffh		;d42e
	ld a,b			;d430   ; era el ultimo?
	or c			;d431
	jp z,inventario		;d432   ; inventario: Pinta los tres huecos del inventario en el marcador
	ld (hl),e			;d435
	inc hl			;d436
	inc hl			;d437
	dec bc			;d438
	jr L_D42C		;d439   ; sigue
L_D43B:
	ld a,006h		;d43b   ; la segunda: con el objeto 6
	call lleva		;d43d   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	ret nz			;d440   ; no lo lleva
	ld a,002h		;d441   ; las dos
	ld (0e94bh),a		;d443   ; 0xE94B lo hecho en la sala del reactor: 0 nada, 1 la primera pieza, 2 las dos
	ld a,006h		;d446   ; se quita el objeto 6
	jr quita_objeto		;d448

; ----------------------------------------------------------------------
; DATOS cifras_municion: Las 5 balas del marcador (0xD3FC)
;   0xd44a..0xd44f  (5 bytes)
DATA_cifras_municion:
	defb 042h,042h,046h,044h,044h	; d44a

; ======================================================================
; CODIGO 0xd44f..0xd9f3  (1444 bytes)
; ======================================================================


tipo_22:		; Vuela acelerando y frenando en X y en Y; toca a Bowls
	set 7,(ix+00dh)		;d44f   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ld a,(ix+00ah)		;d453   ; ficha +0x0A valor inicial del contador
	ld (ix+009h),a		;d456   ; ficha +0x09 contador
	ld a,(ix+003h)		;d459   ; ficha +0x03 dx
	bit 4,(ix+00dh)		;d45c   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr nz,L_D467		;d460   ; hacia un lado...
	dec a			;d462   ; ...frena...
	cp 0f8h		;d463   ; ...hasta -8
	jr L_D46A		;d465
L_D467:
	inc a			;d467   ; ...o acelera...
	cp 008h		;d468   ; ...hasta 8
L_D46A:
	ld (ix+003h),a		;d46a   ; ficha +0x03 dx
	jr nz,L_D477		;d46d   ; aun no
	ld a,(ix+00dh)		;d46f   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	xor 010h		;d472   ; cambia de sentido
	ld (ix+00dh),a		;d474   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
L_D477:
	ld a,(ix+004h)		;d477   ; ficha +0x04 dy
	bit 5,(ix+00dh)		;d47a   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr nz,L_D485		;d47e   ; lo mismo en Y
	inc a			;d480
	cp 004h		;d481   ; hasta 4
	jr L_D488		;d483
L_D485:
	dec a			;d485
	cp 0fch		;d486   ; hasta -4
L_D488:
	ld (ix+004h),a		;d488   ; ficha +0x04 dy
	jr nz,L_D495		;d48b   ; aun no
	ld a,(ix+00dh)		;d48d   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	xor 020h		;d490   ; cambia
	ld (ix+00dh),a		;d492   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
L_D495:
	ld hl,0ccc0h		;d495   ; al acabar: toca a Bowls...
	push hl			;d498
	ld hl,0c31bh		;d499   ; ...despues el dibujo de 16...
	push hl			;d49c
	ld hl,07018h		;d49d   ; ...con su base...
	push hl			;d4a0
	jp L_D14E		;d4a1   ; ...y antes se mueve (0xD14E)
tipo_27:		; La vagoneta: Bowls se monta al tocarla y la lleva con la palanca; arriba se baja
	ld iy,0e3a0h		;d4a4   ; Bowls
	ld a,(ix+009h)		;d4a8   ; ficha +0x09 contador
	and a			;d4ab   ; 0: parada
	jr z,L_D4C0		;d4ac
	dec a			;d4ae   ; 1: con Bowls dentro
	jr z,conduce		;d4af
	ld (iy+004h),0f8h		;d4b1   ; 2: Bowls sale saltando
	dec (ix+00ah)		;d4b5   ; ficha +0x0A valor inicial del contador
	jr nz,pinta_vagoneta		;d4b8   ; aun no
	ld (ix+009h),000h		;d4ba   ; ficha +0x09 contador
	jr pinta_vagoneta		;d4be
L_D4C0:
	ld a,(ix+002h)		;d4c0   ; parada: Bowls a su altura y cerca?
	cp (iy+002h)		;d4c3   ; a la misma altura?
	jr nz,pinta_vagoneta		;d4c6   ; no
	ld a,(iy+001h)		;d4c8   ; la X de Bowls...
	sub (ix+001h)		;d4cb   ; ficha +0x01 X
	cp 020h		;d4ce   ; a menos de 32?
	jr nc,pinta_vagoneta		;d4d0   ; no
	bit 1,(iy+00dh)		;d4d2   ; tocado?
	ld a,000h		;d4d6
	call z,lleva		;d4d8   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	jr nz,pinta_vagoneta		;d4db   ; si: no sube
	ld (ix+005h),001h		;d4dd   ; Bowls desaparece: va montado
	ld (iy+000h),0feh		;d4e1   ; la ficha de Bowls libre
	ld (iy+001h),004h		;d4e5
	ld (ix+009h),001h		;d4e9   ; ficha +0x09 contador
pinta_vagoneta:		; Las dos mitades de la vagoneta, a 24 pixeles una de otra
	ld a,(ix+00dh)		;d4ed   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ld (ix+01dh),a		;d4f0   ; ficha +0x1D la ficha siguiente: banderas
	ld a,018h		;d4f3   ; la segunda mitad, 24 mas alla...
	bit 0,(ix+00dh)		;d4f5   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr z,L_D4FD		;d4f9
	neg		;d4fb   ; ...o menos
L_D4FD:
	add a,(ix+001h)		;d4fd   ; ficha +0x01 X
	ld (ix+011h),a		;d500   ; ficha +0x11 la ficha siguiente: X
	ld hl,06f18h		;d503   ; la base de la primera
	call dibuja_24		;d506   ; dibuja_24: Copia el cuadro del objeto IX (24 pixeles) a la lista del cuadro, desp
	ld de,00010h		;d509   ; la segunda ficha
	add ix,de		;d50c
	ld hl,07278h		;d50e   ; la base de la segunda
	jp dibuja_24		;d511   ; dibuja_24: Copia el cuadro del objeto IX (24 pixeles) a la lista del cuadro, desp
conduce:		; Montado: derecha e izquierda la mueven; arriba, Bowls salta fuera
	bit 6,(iy+00dh)		;d514   ; recien entrada en la sala?
	res 6,(iy+00dh)		;d518
	call nz,guarda_vuelta		;d51c   ; guarda_vuelta: La ficha de entrada (0xE390) pasa a ser la de vuelta tras morir, y la
	call palanca		;d51f   ; palanca: Lo que se pulsa: direccion de GTSTCK (con la tabla 0xCAFB) y bit 4 el
	ld b,a			;d522   ; lo pulsado
	bit 3,b		;d523   ; arriba?
	jr nz,baja		;d525   ; si: sale
	xor a			;d527   ; dx = 0
	bit 0,b		;d528   ; derecha?
	jr z,L_D532		;d52a   ; no
	ld a,004h		;d52c   ; 4
	res 0,(ix+00dh)		;d52e   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
L_D532:
	bit 1,b		;d532   ; izquierda?
	jr z,L_D53C		;d534   ; no
	ld a,0fch		;d536   ; -4
	set 0,(ix+00dh)		;d538   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
L_D53C:
	ld (ix+003h),a		;d53c   ; la X nueva
	add a,(ix+001h)		;d53f   ; ficha +0x01 X
	ld (ix+001h),a		;d542   ; ficha +0x01 X
	ld hl,0e945h		;d545   ; 0xE945 la X de la vagoneta
	ld bc,02201h		;d548   ; X = 0x22, la vecina 1
	cp 0c8h		;d54b   ; por la derecha: a la sala vecina
	jr nc,L_D556		;d54d
	ld bc,0c600h		;d54f   ; X = 0xC6, la vecina 0
	cp 020h		;d552   ; por la izquierda: a la otra
	jr nc,L_D55F		;d554
L_D556:
	call guarda_vagoneta		;d556   ; guarda_vagoneta: La sala de la vagoneta y su sentido, en 0xE946
	call cambia_sala		;d559   ; cambia_sala: Pone B en la coordenada HL de Bowls y pasa a la sala vecina C (tabla 0
	jp bucle		;d55c   ; bucle: Un cuadro del juego: los objetos se mueven, se borran del bufer, se pi
L_D55F:
	ld b,a			;d55f   ; la X
	ld a,(0e911h)		;d560   ; 0xE911 la sala actual
	cp 027h		;d563   ; en la sala 39 no pasa de 0x58
	jr nz,pinta_vagoneta		;d565   ; no es la 39
	ld a,058h		;d567
	cp b			;d569
	jr c,pinta_vagoneta		;d56a
	ld (ix+001h),058h		;d56c   ; ficha +0x01 X
	jp pinta_vagoneta		;d570   ; pinta_vagoneta: Las dos mitades de la vagoneta, a 24 pixeles una de otra
baja:		; Arriba: Bowls sale de la vagoneta saltando
	ld (ix+009h),002h		;d573   ; ficha +0x09 contador
	ld (ix+005h),000h		;d577   ; ficha +0x05 cuadro del dibujo
	call guarda_vagoneta		;d57b   ; guarda_vagoneta: La sala de la vagoneta y su sentido, en 0xE946
	ld a,(ix+001h)		;d57e   ; ficha +0x01 X
	ld (0e945h),a		;d581   ; 0xE945 la X de la vagoneta
	add a,008h		;d584   ; Bowls 8 mas alla
	ld (iy+001h),a		;d586
	xor a			;d589   ; tipo 0...
	ld (iy+000h),a		;d58a   ; ...: Bowls otra vez
	ld (iy+007h),a		;d58d   ; sin sitio en el bufer
	ld (iy+002h),070h		;d590   ; Y = 0x70
	ld a,(ix+00dh)		;d594   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	xor 005h		;d597   ; las banderas de la vagoneta con saltando
	ld (iy+00dh),a		;d599
	ld a,(ix+003h)		;d59c   ; ficha +0x03 dx
	ld (iy+003h),a		;d59f   ; el dx de la vagoneta
	ld (iy+004h),0f8h		;d5a2   ; dy = -8: salta
	ld (ix+00ah),004h		;d5a6   ; ficha +0x0A valor inicial del contador
	jp pinta_vagoneta		;d5aa   ; pinta_vagoneta: Las dos mitades de la vagoneta, a 24 pixeles una de otra
guarda_vagoneta:		; La sala de la vagoneta y su sentido, en 0xE946
	ld a,(0e911h)		;d5ad   ; 0xE911 la sala actual
	bit 0,(ix+00dh)		;d5b0   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	jr z,L_D5B8		;d5b4   ; a la derecha
	or 080h		;d5b6   ; bit 7: a la izquierda
L_D5B8:
	ld (0e946h),a		;d5b8   ; 0xE946 la sala de la vagoneta (bit 7: mira a la izquierda)
	ret			;d5bb   ; ya esta
tipo_23:		; El ascensor: la primera vez coloca el hueco del pozo; luego sube, baja y lleva a Bowls
	ld hl,0e94ah		;d5bc   ; 0xE94A el ascensor ya colocado en la sala
	ld a,(hl)			;d5bf   ; ya colocado?
	and a			;d5c0
	jr nz,ascensor		;d5c1   ; si
	ld (hl),001h		;d5c3   ; colocado
	set 7,(ix+00dh)		;d5c5   ; ficha +0x0D banderas (0 mira, 1 tocado, 2 cae/salta, 3 choca, 4 coge/lleva, 6 entra, 7 sin fondo)
	ld (ix+001h),0a0h		;d5c9   ; ficha +0x01 X
	ld hl,04200h		;d5cd   ; el pozo en el bufer...
	exx			;d5d0
	ld hl,00400h		;d5d1   ; ...y en la VRAM
	exx			;d5d4
	ld a,(0e911h)		;d5d5   ; 0xE911 la sala actual
	ld b,a			;d5d8   ; la sala
	cp 002h		;d5d9   ; la 2?
	jr nz,L_D5E5		;d5db   ; no
	ld hl,04830h		;d5dd   ; en la 2, mas abajo
	exx			;d5e0
	ld hl,00a30h		;d5e1
	exx			;d5e4
L_D5E5:
	ld a,(0e943h)		;d5e5   ; 0xE943 la sala donde esta el ascensor
	cp b			;d5e8   ; el ascensor mas arriba?
	ld (ix+002h),000h		;d5e9   ; ficha +0x02 Y
	ret c			;d5ed   ; si: nada
	jr z,L_D613		;d5ee   ; en esta sala
	ld a,0a0h		;d5f0   ; por abajo, entero
	ld (ix+002h),a		;d5f2   ; ficha +0x02 Y
L_D5F5:
	sub l			;d5f5   ; lo que falta
	ret z			;d5f6   ; nada
	ld b,a			;d5f7   ; B filas
	push bc			;d5f8
	exx			;d5f9
	pop bc			;d5fa
	ld l,0a0h		;d5fb
pozo:		; Pinta el pozo del ascensor en la VRAM
	ld a,003h		;d5fd   ; el color 3...
	call 0004dh		;d5ff   ; ...a la VRAM
	call siguiente_byte		;d602   ; siguiente_byte: El byte siguiente en el orden de la VRAM de SCREEN 2
	djnz pozo		;d605   ; B veces
	exx			;d607
	ld l,094h		;d608
L_D60A:
	ld de,00020h		;d60a   ; 32 bytes por fila
L_D60D:
	ld (hl),003h		;d60d   ; el cable en el bufer
	add hl,de			;d60f   ; la fila de abajo
	djnz L_D60D		;d610   ; B veces
	ret			;d612   ; ya esta
L_D613:
	ld a,(0e944h)		;d613   ; 0xE944 la altura del ascensor
	ld (ix+002h),a		;d616   ; ficha +0x02 Y
	call L_D5F5		;d619   ; el pozo
L_D61C:
	ld hl,07038h		;d61c   ; la base del dibujo del ascensor
	jp dibuja_16		;d61f   ; dibuja_16: Copia el cuadro del objeto IX (16 pixeles) a la lista del cuadro, desp
ascensor:		; Cada cuadro: mueve el ascensor (0xD681) y lo pinta si esta en esta sala
	ld (ix+007h),000h		;d622   ; ficha +0x07 donde esta en el bufer (alto)
	ld a,(0e943h)		;d626   ; 0xE943 la sala donde esta el ascensor
	ld b,a			;d629   ; en B
	ld a,(0e948h)		;d62a   ; 0xE948 el ascensor: 0 parado, 1 sube, 2 baja (y bit 1: llamado)
	and a			;d62d   ; se mueve?
	call nz,mueve_ascensor		;d62e   ; mueve_ascensor: Sube o baja 2 pixeles; al pasar de 0xB6 o de 0 cambia de sala (5 arrib
	ld a,(0e911h)		;d631   ; 0xE911 la sala actual
	cp b			;d634   ; esta en esta sala?
	ret nz			;d635   ; no
	call borra_cable		;d636   ; borra_cable: Borra el trozo de cable por donde ha pasado
	ld a,(0e944h)		;d639   ; 0xE944 la altura del ascensor
	ld (ix+002h),a		;d63c   ; ficha +0x02 Y
	call lleva_bowls		;d63f   ; lleva_bowls: Si Bowls esta encima del ascensor, sube o baja con el
	jr L_D61C		;d642   ; su dibujo
borra_cable:		; Borra el trozo de cable por donde ha pasado
	call sitio_objeto		;d644   ; sitio_objeto: DE = el objeto en el bufer de la zona de juego (0x4280 + X/8 + Y/8 x 3
	ex de,hl			;d647   ; DE = el bufer
	ld a,(0e944h)		;d648   ; 0xE944 la altura del ascensor
	sub (ix+002h)		;d64b   ; ficha +0x02 Y
	ret z			;d64e   ; igual: nada
	ld b,a			;d64f   ; la diferencia
	jr nc,L_D60A		;d650   ; ha bajado: el cable
	neg		;d652   ; ha subido...
	ld b,a			;d654
	ld de,0ffe0h		;d655   ; una fila arriba
L_D658:
	add hl,de			;d658
	ld (hl),000h		;d659   ; se borra
	djnz L_D658		;d65b   ; B veces
	ret			;d65d   ; ya esta
siguiente_byte:		; El byte siguiente en el orden de la VRAM de SCREEN 2
	push af			;d65e   ; se guardan
	push de			;d65f
	inc hl			;d660   ; el siguiente
	ld a,l			;d661   ; la linea del caracter...
	srl a		;d662
	jr c,L_D67E		;d664   ; ...dentro del caracter: ya esta
	srl a		;d666
	jr c,L_D67E		;d668
	srl a		;d66a
	jr c,L_D67E		;d66c
	ld de,000f8h		;d66e   ; al caracter de abajo
	add hl,de			;d671
	ld de,01800h		;d672   ; pasado el final de la VRAM de patrones?
	rst 20h			;d675   ; rst 0x20: DCOMPR (HL con DE)
	jr c,L_D67E		;d676   ; no
	ld de,000f8h		;d678   ; si: vuelta atras
	sbc hl,de		;d67b
	dec hl			;d67d
L_D67E:
	pop de			;d67e   ; se recuperan
	pop af			;d67f
	ret			;d680   ; ya esta
mueve_ascensor:		; Sube o baja 2 pixeles; al pasar de 0xB6 o de 0 cambia de sala (5 arriba o abajo)
	dec a			;d681   ; 1: sube
	ld a,(0e944h)		;d682   ; 0xE944 la altura del ascensor
	jr nz,L_D6B7		;d685   ; no: baja
	add a,002h		;d687   ; 2 pixeles mas
	ld (0e944h),a		;d689   ; 0xE944 la altura del ascensor
	cp 0b7h		;d68c   ; pasado 0xB6?
	jr c,L_D6A6		;d68e   ; no
	ld a,(0e3a2h)		;d690   ; Bowls en la sala?
	cp 096h		;d693
	ld a,000h		;d695   ; la altura nueva
	jr nz,L_D69B		;d697
	ld a,020h		;d699
L_D69B:
	ld (0e944h),a		;d69b   ; 0xE944 la altura del ascensor
	ld a,b			;d69e   ; la sala de arriba...
	add a,005h		;d69f   ; ...5 mas (el ascensor va de 5 en 5)
	ld (0e943h),a		;d6a1   ; 0xE943 la sala donde esta el ascensor
	ld b,a			;d6a4
	ret			;d6a5   ; ya esta
L_D6A6:
	ld c,a			;d6a6   ; la altura
	ld a,b			;d6a7   ; la sala
	cp 00ch		;d6a8   ; la 12?
	ret nz			;d6aa   ; no
	ld a,c			;d6ab
	cp 058h		;d6ac   ; llega abajo del todo (0x58)?
	ret c			;d6ae   ; no
para_ascensor:		; Para el ascensor (0xE948 xor 2)
	ld hl,0e948h		;d6af   ; 0xE948 el ascensor: 0 parado, 1 sube, 2 baja (y bit 1: llamado)
	ld a,(hl)			;d6b2   ; el bit 1...
	xor 002h		;d6b3   ; ...cambia
	ld (hl),a			;d6b5
	ret			;d6b6   ; ya esta
L_D6B7:
	sub 002h		;d6b7   ; 2 pixeles menos
	ld (0e944h),a		;d6b9   ; 0xE944 la altura del ascensor
	jr nc,L_D6CB		;d6bc   ; sin pasar de 0
L_D6BE:
	ld a,0b6h		;d6be   ; abajo del todo de la sala de arriba
	ld (0e944h),a		;d6c0   ; 0xE944 la altura del ascensor
	ld a,b			;d6c3   ; la sala...
	sub 005h		;d6c4   ; ...5 menos
	ld (0e943h),a		;d6c6   ; 0xE943 la sala donde esta el ascensor
	ld b,a			;d6c9
	ret			;d6ca   ; ya esta
L_D6CB:
	ld c,a			;d6cb   ; la altura
	ld a,b			;d6cc   ; la sala
	cp 002h		;d6cd   ; la 2?
	ret nz			;d6cf   ; no
	ld a,c			;d6d0
	cp 060h		;d6d1   ; arriba del todo (0x60)?
	ret nc			;d6d3   ; no
	jr para_ascensor		;d6d4   ; se para
lleva_bowls:		; Si Bowls esta encima del ascensor, sube o baja con el
	ld a,004h		;d6d6   ; el objeto 4
	call lleva		;d6d8   ; lleva: NZ si Bowls no lleva el objeto A en el inventario
	ret nz			;d6db   ; no lo lleva: no sube
	ld iy,0e3a0h		;d6dc   ; Bowls
	ld a,(iy+001h)		;d6e0   ; su X...
	sub (ix+001h)		;d6e3   ; ficha +0x01 X
	add a,00ch		;d6e6   ; ...a menos de 12?
	cp 018h		;d6e8
	ret nc			;d6ea   ; no
	ld a,(iy+002h)		;d6eb   ; su Y...
	sub (ix+002h)		;d6ee   ; ficha +0x02 Y
	add a,022h		;d6f1   ; ...encima?
	cp 00dh		;d6f3
	ret nc			;d6f5   ; no
	res 2,(iy+00dh)		;d6f6   ; ya no cae
	set 4,(iy+00dh)		;d6fa   ; va montado
	ld (iy+004h),000h		;d6fe   ; dy = 0
	ld a,(ix+002h)		;d702   ; ficha +0x02 Y
	sub 020h		;d705   ; 32 pixeles por encima del ascensor
	jr c,L_D70D		;d707   ; se sale por arriba
	ld (iy+002h),a		;d709   ; la Y de Bowls
	ret			;d70c   ; ya esta
L_D70D:
	ld hl,0e3a2h		;d70d   ; Bowls...
	ld bc,09602h		;d710   ; ...a Y = 0x96 en la sala de arriba (vecina 2)
	call cambia_sala		;d713   ; cambia_sala: Pone B en la coordenada HL de Bowls y pasa a la sala vecina C (tabla 0
	ld a,(0e943h)		;d716   ; 0xE943 la sala donde esta el ascensor
	ld b,a			;d719   ; la sala
	call L_D6BE		;d71a   ; y el ascensor con el
	jp bucle		;d71d   ; bucle: Un cuadro del juego: los objetos se mueven, se borran del bufer, se pi
reactor_lleno:		; El dibujo del reactor con la pieza (or (hl), 0xD736)
	ld hl,000b6h		;d720   ; 0x00B6: nop y or (hl)
	jr L_D728		;d723
reactor_vacio:		; El dibujo del reactor sin la pieza (cpl / and (hl))
	ld hl,0a62fh		;d725   ; 0xA62F: cpl y and (hl)
L_D728:
	ld (ld736h),hl		;d728   ; la instruccion de 0xD736 se reescribe
	ld hl,095d9h		;d72b   ; el dibujo en MOVDEC
	ld de,0a614h		;d72e   ; la mascara
	ld bc,00218h		;d731   ; 24 bytes, 2 filas
L_D734:
	push bc			;d734   ; se guarda
L_D735:
	ld a,(de)			;d735   ; la mascara
L_D736:
	cpl			;d736   ; reescrita: cpl o nop/or
	and (hl)			;d737   ; con el dibujo
	ld (hl),a			;d738
	inc hl			;d739   ; el siguiente
	inc de			;d73a
	djnz L_D735		;d73b   ; 24 bytes
	ld c,006h		;d73d   ; 6 de salto...
	add hl,bc			;d73f   ; ...hasta la fila siguiente
	pop bc			;d740
	dec c			;d741   ; una fila menos
	jr nz,L_D734		;d742   ; sigue
	ret			;d744   ; ya esta
tipo_28:		; Los 8 interruptores del final: cada uno cambia un bit; todos encendidos, el final
	call interruptores		;d745   ; interruptores: Bowls arriba (Y = 0x10) delante de un interruptor: cambia su bit de la
	ld (ix+001h),058h		;d748   ; ficha +0x01 X
	ld a,(0e91bh)		;d74c   ; 0xE91B la combinacion de los 8 interruptores del final (al azar con R al empezar)
	ld c,a			;d74f   ; la combinacion
	ld b,008h		;d750   ; 8 interruptores
L_D752:
	push bc			;d752   ; se guarda
	call sitio_bufer		;d753   ; sitio_bufer: HL = el objeto IX en el bufer (0x4000 + X/8 + Y x 4), B su ancho y C s
	pop bc			;d756
	ld a,044h		;d757   ; 0x44: encendido
	rl c		;d759   ; el bit de este
	jr c,L_D75F		;d75b
	ld a,042h		;d75d   ; 0x42: apagado
L_D75F:
	push bc			;d75f
	and a			;d760
	call piloto		;d761   ; piloto: Un piloto de 2x2 caracteres con el color A y su contrario
	pop bc			;d764
	ld a,(ix+001h)		;d765   ; ficha +0x01 X
	add a,010h		;d768   ; el siguiente, 16 mas alla
	ld (ix+001h),a		;d76a   ; ficha +0x01 X
	djnz L_D752		;d76d   ; 8
	push ix		;d76f   ; se guardan...
	push iy		;d771
	call vuelca_arriba		;d773   ; vuelca_arriba: El trozo de arriba del bufer (0x4040, 0x80 bytes de color) a la VRAM 0
	pop iy		;d776
	pop ix		;d778
	ret			;d77a   ; ya esta
interruptores:		; Bowls arriba (Y = 0x10) delante de un interruptor: cambia su bit de la combinacion
	ld iy,0e3a0h		;d77b   ; Bowls
	ld a,(iy+002h)		;d77f   ; su Y...
	cp 010h		;d782   ; ...arriba del todo (0x10)?
	ret nz			;d784   ; no
	ld bc,05080h		;d785   ; el primero en X = 0x50, bit 7
	ld a,(0e91bh)		;d788   ; 0xE91B la combinacion de los 8 interruptores del final (al azar con R al empezar)
	ld e,a			;d78b   ; E = la combinacion
	ld d,(ix+00ch)		;d78c   ; ficha +0x0C color
L_D78F:
	ld a,(iy+001h)		;d78f   ; la X de Bowls...
	sub b			;d792   ; ...delante de este?
	cp 00dh		;d793
	jr nc,L_D7C7		;d795   ; no
	ld a,c			;d797   ; ya pulsado?
	and d			;d798
	jr nz,L_D79F		;d799   ; si
	ld a,c			;d79b   ; pulsado ahora...
	ld d,a			;d79c
	xor e			;d79d   ; ...cambia su bit
	ld e,a			;d79e
L_D79F:
	ld a,b			;d79f   ; el siguiente...
	add a,010h		;d7a0   ; ...16 mas alla
	ld b,a			;d7a2
	rrc c		;d7a3   ; el bit siguiente
	jr nc,L_D78F		;d7a5   ; los 8
	ld a,e			;d7a7
	ld (0e91bh),a		;d7a8   ; la combinacion nueva
	ld (ix+00ch),d		;d7ab   ; ficha +0x0C color
	inc a			;d7ae   ; todos encendidos (0xFF)?
	ret nz			;d7af   ; no todos
	ld a,(iy+001h)		;d7b0   ; la X de Bowls...
	sub b			;d7b3   ; ...delante del ultimo?
	cp 00dh		;d7b4
	ret nc			;d7b6   ; no
	ld a,(0e94bh)		;d7b7   ; con las dos piezas del reactor...
	cp 002h		;d7ba   ; las dos piezas?
	jr nz,fin_partida		;d7bc   ; no: la partida se acaba
	call borra_bufer		;d7be   ; borra_bufer: El bufer a cero, con su primera franja (0x280 bytes) a 0x46: el marco
	call vuelca		;d7c1   ; vuelca: El bufer entero a la VRAM: los colores de la zona de juego (pasando po
	jp 0eed8h		;d7c4   ; ...el final bueno
L_D7C7:
	ld a,c			;d7c7   ; no esta delante: se suelta
	cpl			;d7c8
	and d			;d7c9
	ld d,a			;d7ca
	jr L_D79F		;d7cb   ; sigue
fin_partida:		; La partida se acaba: los dos dibujos del cartel, a la VRAM, y la pantalla de fin
	call borra_bufer		;d7cd   ; borra_bufer: El bufer a cero, con su primera franja (0x280 bytes) a 0x46: el marco
	ld iyh,000h		;d7d0
	ld de,0050bh		;d7d3   ; el dibujo 0x76 en la columna 5, fila 11...
	ld a,076h		;d7d6
	call pinta_dibujo		;d7d8   ; pinta_dibujo: Pinta el dibujo A de la tabla 0x7338 en el bufer, en la columna D, fil
	ld de,0070bh		;d7db   ; ...y el 0x77 en la columna 7
	ld a,077h		;d7de
	call pinta_dibujo		;d7e0   ; pinta_dibujo: Pinta el dibujo A de la tabla 0x7338 en el bufer, en la columna D, fil
	call vuelca		;d7e3   ; vuelca: El bufer entero a la VRAM: los colores de la zona de juego (pasando po
	call 00069h		;d7e6   ; CLRSPR: los sprites fuera
	jp 0eea8h		;d7e9   ; la pantalla de fin
piloto:		; Un piloto de 2x2 caracteres con el color A y su contrario
	ld bc,00202h		;d7ec   ; 2x2
	call rellena		;d7ef   ; rellena: Rellena B bytes por fila, C filas, con A (las filas de 32 bytes)
	ld c,002h		;d7f2   ; 2 filas
	xor 006h		;d7f4   ; el otro color
	call rellena		;d7f6   ; rellena: Rellena B bytes por fila, C filas, con A (las filas de 32 bytes)
	ret			;d7f9   ; ya esta
vuelca_arriba:		; El trozo de arriba del bufer (0x4040, 0x80 bytes de color) a la VRAM 0x2600
	in a,(0a8h)		;d7fa   ; las ranuras
	push af			;d7fc   ; se guardan
	ld a,(0e9bch)		;d7fd   ; 0xE9BC la ranura de la RAM de las paginas 0 y 1
	di			;d800   ; sin interrupciones
	out (0a8h),a		;d801   ; la RAM en la pagina 0
	ld hl,04040h		;d803   ; el bufer desde 0x4040
	ld de,00000h		;d806   ; a 0x0000
	ld bc,00080h		;d809   ; 0x80 bytes
L_D80C:
	push bc			;d80c   ; la cuenta
	ld a,(hl)			;d80d   ; el color
	call color_doble		;d80e   ; color_doble: Un color de dos nibbles con las tablas 0xC825/0xC82D (el bit 6 elige c
	ld b,008h		;d811   ; 8 veces
L_D813:
	ld (de),a			;d813
	inc de			;d814
	djnz L_D813		;d815
	pop bc			;d817   ; la cuenta
	inc hl			;d818   ; el siguiente
	dec bc			;d819   ; uno menos
	ld a,b			;d81a
	or c			;d81b
	jr nz,L_D80C		;d81c   ; sigue
	ld hl,00000h		;d81e   ; de 0x0000...
	ld bc,00400h		;d821   ; ...0x400 bytes...
	ld de,02600h		;d824   ; ...a la VRAM 0x2600
	call 0ece2h		;d827   ; por los puertos
	pop af			;d82a   ; las ranuras de antes
	out (0a8h),a		;d82b
	ei			;d82d   ; interrupciones
	ret			;d82e   ; ya esta

; ----------------------------------------------------------------------
; ===== EL VOLCADO DE LOS OBJETOS A LA VRAM =====
; ----------------------------------------------------------------------
vuelca_objetos:		; Cada objeto que se ha movido: el rectangulo del bufer que ocupa (y el de antes) a la VRAM
	di			;d82f   ; con la RAM en la pagina 0: se usa como bufer de paso
	in a,(0a8h)		;d830   ; las ranuras
	push af			;d832   ; se guardan
	ld a,(0e9bch)		;d833   ; 0xE9BC la ranura de la RAM de las paginas 0 y 1
	out (0a8h),a		;d836   ; la RAM en la pagina 0
	ld hl,0d9fbh		;d838   ; la lista de los rectangulos de este cuadro
	ld (0d9f9h),hl		;d83b   ; la lista de rectangulos del cuadro (0xD9FB)
	ld ix,0e3a0h		;d83e   ; la primera ficha
L_D842:
	ld a,(ix+000h)		;d842   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	cp 0ffh		;d845   ; 0xFF: fin
	jr nz,L_D84E		;d847   ; no
	pop af			;d849   ; las ranuras de antes
	out (0a8h),a		;d84a
	ei			;d84c   ; interrupciones
	ret			;d84d   ; ya esta
L_D84E:
	cp 0feh		;d84e   ; libre?
	jr nz,L_D857		;d850   ; no
	call ficha_libre_volcado		;d852   ; ficha_libre_volcado: Una ficha libre: el rectangulo del objeto que estaba ahi, para borrarl
	jr L_D86A		;d855   ; sigue
L_D857:
	ld a,(ix+000h)		;d857   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	cp 017h		;d85a   ; el ascensor (23)?
	jr nz,L_D863		;d85c   ; no
	call vuelca_objeto		;d85e   ; vuelca_objeto: El rectangulo del objeto IX, con un margen segun el tipo, del bufer a
	jr L_D86A		;d861   ; sigue
L_D863:
	ld a,(ix+007h)		;d863   ; ficha +0x07 donde esta en el bufer (alto)
	and a			;d866   ; tiene sitio?
	call nz,vuelca_objeto		;d867   ; vuelca_objeto: El rectangulo del objeto IX, con un margen segun el tipo, del bufer a
L_D86A:
	ld de,00010h		;d86a   ; la siguiente
	add ix,de		;d86d
	jr L_D842		;d86f   ; sigue
vuelca_objeto:		; El rectangulo del objeto IX, con un margen segun el tipo, del bufer a la VRAM
	ld a,(ix+000h)		;d871   ; ficha +0x00 tipo (0xFF fin de la lista, 0xFE libre)
	ld hl,(0d9f9h)		;d874   ; la lista
	push af			;d877   ; el tipo
	ld a,001h		;d878   ; 1: rectangulo ocupado
	ld (hl),a			;d87a
	inc hl			;d87b
	pop af			;d87c   ; el tipo
	ld (hl),a			;d87d
	inc hl			;d87e
	ld (0d9f9h),hl		;d87f
L_D882:
	and a			;d882   ; Bowls: 2 de margen
	jr nz,L_D88A		;d883   ; no es Bowls
	ld bc,00202h		;d885   ; 2 y 2
	jr L_D8A1		;d888
L_D88A:
	cp 01bh		;d88a   ; la vagoneta: 4 y 1
	jr nz,L_D893		;d88c   ; no es la vagoneta
	ld bc,00401h		;d88e   ; 4 y 1
	jr L_D8A1		;d891
L_D893:
	cp 016h		;d893   ; el tipo 22: 2
	jr nz,L_D89C		;d895   ; no es el 22
	ld bc,00202h		;d897   ; 2 y 2
	jr L_D8A1		;d89a
L_D89C:
	ld bc,00101h		;d89c   ; los demas: 1
	jr L_D8A1		;d89f   ; 1 y 1
L_D8A1:
	ld a,b			;d8a1   ; el margen en X...
	ld (0d9f6h),a		;d8a2
	ld a,c			;d8a5   ; ...y en Y
	ld (0d9f7h),a		;d8a6
	call margen_x		;d8a9   ; margen_x: La X del rectangulo, sin salirse de la pantalla
	call margen_y		;d8ac   ; margen_y: La Y del rectangulo, sin salirse de la zona de juego
	ld a,(0d9f4h)		;d8af   ; la X del rectangulo...
	ld e,a			;d8b2
	ld a,(0d9f5h)		;d8b3   ; ...y la Y
	ld d,a			;d8b6
	srl d		;d8b7   ; Y x 32 + X / 8 ...
	rr e		;d8b9
	srl d		;d8bb
	rr e		;d8bd
	srl d		;d8bf
	rr e		;d8c1
	ld hl,04280h		;d8c3   ; + 0x4280
	add hl,de			;d8c6
	ld a,(0d9f7h)		;d8c7   ; el alto...
	add a,a			;d8ca
	ld c,a			;d8cb
	ld a,(ix+00bh)		;d8cc   ; ficha +0x0B alto en caracteres
	add a,c			;d8cf
	add a,a			;d8d0
	add a,a			;d8d1
	add a,a			;d8d2
	ld c,a			;d8d3   ; C = filas
	ld a,(0d9f6h)		;d8d4   ; el ancho...
	add a,a			;d8d7
	ld b,a			;d8d8
	ld a,(ix+008h)		;d8d9   ; ficha +0x08 ancho en bytes del dibujo
	add a,b			;d8dc
	ld b,a			;d8dd   ; B = bytes
	ld de,00800h		;d8de   ; a 0x0800, la RAM de la pagina 0
L_D8E1:
	push hl			;d8e1   ; se guardan
	push bc			;d8e2
L_D8E3:
	ld a,(hl)			;d8e3   ; el byte...
	ld (de),a			;d8e4   ; ...a la RAM de paso
	inc hl			;d8e5
	inc de			;d8e6
	djnz L_D8E3		;d8e7   ; B bytes
	pop bc			;d8e9
	pop hl			;d8ea
	push de			;d8eb
	ld de,00020h		;d8ec   ; la fila siguiente del bufer
	add hl,de			;d8ef
	pop de			;d8f0
	dec c			;d8f1   ; una menos
	jr nz,L_D8E1		;d8f2   ; sigue
	call a_vram		;d8f4   ; a_vram: El rectangulo, de las filas del bufer al orden de SCREEN 2, y a la VRA
	ret			;d8f7   ; ya esta
margen_x:		; La X del rectangulo, sin salirse de la pantalla
	ld a,(0d9f6h)		;d8f8   ; el margen...
	add a,a			;d8fb   ; ...en pixeles
	add a,a			;d8fc
	add a,a			;d8fd
	ld d,a			;d8fe
	ld a,(ix+001h)		;d8ff   ; ficha +0x01 X
	cp d			;d902   ; la X cabe con el margen?
	jr nc,L_D90A		;d903   ; si
	xor a			;d905   ; no: desde 0
L_D906:
	ld (0d9f4h),a		;d906   ; la X del rectangulo
	ret			;d909   ; ya esta
L_D90A:
	ld a,(ix+008h)		;d90a   ; ficha +0x08 ancho en bytes del dibujo
	add a,a			;d90d   ; el ancho en pixeles...
	add a,a			;d90e
	add a,a			;d90f
	add a,d			;d910   ; ...con el margen
	ld d,a			;d911
	ld a,0ffh		;d912   ; lo maximo: 0xFF menos eso
	sub d			;d914
	ld d,a			;d915
	ld a,(ix+001h)		;d916   ; ficha +0x01 X
	cp d			;d919   ; mas a la derecha?
	jr c,L_D91D		;d91a   ; no
	ld a,d			;d91c   ; si: el maximo
L_D91D:
	ld d,a			;d91d
	ld a,(0d9f6h)		;d91e   ; menos el margen
	add a,a			;d921
	add a,a			;d922
	add a,a			;d923
	push af			;d924
	ld a,d			;d925
	pop de			;d926
	sub d			;d927
	and 0f8h		;d928   ; al borde del caracter
	jr L_D906		;d92a
margen_y:		; La Y del rectangulo, sin salirse de la zona de juego
	ld a,(0d9f7h)		;d92c   ; el margen en Y...
	add a,a			;d92f
	add a,a			;d930
	add a,a			;d931
	ld d,a			;d932
	ld a,(ix+002h)		;d933   ; ficha +0x02 Y
	cp d			;d936   ; la Y cabe?
	jr nc,L_D93E		;d937   ; si
	xor a			;d939   ; no: desde 0
L_D93A:
	ld (0d9f5h),a		;d93a   ; la Y del rectangulo
	ret			;d93d   ; ya esta
L_D93E:
	ld a,(ix+00bh)		;d93e   ; ficha +0x0B alto en caracteres
	add a,a			;d941   ; el alto en pixeles...
	add a,a			;d942
	add a,a			;d943
	add a,d			;d944   ; ...con el margen
	ld d,a			;d945
	ld a,0a0h		;d946   ; la zona de juego mide 0xA0
	sub d			;d948
	ld d,a			;d949
	ld a,(ix+002h)		;d94a   ; ficha +0x02 Y
	cp d			;d94d   ; mas abajo?
	jr c,L_D951		;d94e   ; no
	ld a,d			;d950   ; si: el maximo
L_D951:
	ld d,a			;d951
	ld a,(0d9f7h)		;d952   ; menos el margen
	add a,a			;d955
	add a,a			;d956
	add a,a			;d957
	push af			;d958
	ld a,d			;d959
	pop de			;d95a
	sub d			;d95b
	and 0f8h		;d95c   ; al borde del caracter
	jr L_D93A		;d95e
a_vram:		; El rectangulo, de las filas del bufer al orden de SCREEN 2, y a la VRAM
	ld a,(0d9f7h)		;d960   ; el alto...
	add a,a			;d963
	ld b,(ix+00bh)		;d964   ; ficha +0x0B alto en caracteres
	add a,b			;d967   ; ...con el margen
	ld b,a			;d968   ; B
	ld a,(0d9f6h)		;d969   ; el ancho...
	add a,a			;d96c
	ld c,(ix+008h)		;d96d   ; ficha +0x08 ancho en bytes del dibujo
	add a,c			;d970   ; ...con el margen
	ld (0d9f3h),a		;d971   ; en 0xD9F3
	ld hl,00800h		;d974   ; de 0x0800 (lo copiado)...
	ld de,01000h		;d977   ; ...a 0x1000, en el orden de SCREEN 2
	ld c,000h		;d97a
	push bc			;d97c
	push de			;d97d
L_D97E:
	push bc			;d97e   ; cada fila de caracteres
	push de			;d97f
	ld b,008h		;d980   ; 8 lineas
L_D982:
	push bc			;d982
	push de			;d983
	ld a,(0d9f3h)		;d984   ; el ancho
	ld b,a			;d987
L_D988:
	ld a,(hl)			;d988   ; el byte...
	ld (de),a			;d989   ; ...a su sitio
	inc de			;d98a   ; 8 mas alla: el caracter de al lado
	inc de			;d98b
	inc de			;d98c
	inc de			;d98d
	inc de			;d98e
	inc de			;d98f
	inc de			;d990
	inc de			;d991
	inc hl			;d992   ; el siguiente
	djnz L_D988		;d993   ; todo el ancho
	pop de			;d995
	inc de			;d996   ; la linea siguiente
	pop bc			;d997
	djnz L_D982		;d998   ; 8 lineas
	pop de			;d99a
	call suma_ancho		;d99b   ; suma_ancho: DE + ancho x 8
	pop bc			;d99e
	djnz L_D97E		;d99f   ; todas las filas
	pop hl			;d9a1
	call sitio_vram		;d9a2   ; sitio_vram: DE = donde va en la VRAM
	pop bc			;d9a5
L_D9A6:
	push bc			;d9a6   ; cada fila de caracteres...
	ld a,(0d9f3h)		;d9a7   ; ...ancho x 8 bytes...
	add a,a			;d9aa
	add a,a			;d9ab
	add a,a			;d9ac
	ld c,a			;d9ad
	ld b,000h		;d9ae
	call 0ece2h		;d9b0   ; ...a la VRAM
	ex de,hl			;d9b3
	inc d			;d9b4   ; la fila siguiente (256 bytes)
	pop bc			;d9b5
	djnz L_D9A6		;d9b6   ; sigue
	ret			;d9b8   ; ya esta
suma_ancho:		; DE + ancho x 8
	ld a,(0d9f3h)		;d9b9   ; el ancho...
	add a,a			;d9bc   ; ...x 8
	add a,a			;d9bd
	add a,a			;d9be
	ld c,a			;d9bf
	ld b,000h		;d9c0
	push hl			;d9c2
	ex de,hl			;d9c3
	add hl,bc			;d9c4
	ex de,hl			;d9c5
	pop hl			;d9c6
	ret			;d9c7   ; ya esta
sitio_vram:		; DE = donde va en la VRAM
	ld a,(0d9f5h)		;d9c8   ; la Y...
	add a,020h		;d9cb   ; ...+ 0x20 (la zona de juego empieza en la fila 4)
	ld d,a			;d9cd
	srl d		;d9ce   ; ...entre 8: la fila
	srl d		;d9d0
	srl d		;d9d2
	ld a,(0d9f4h)		;d9d4   ; la X
	ld e,a			;d9d7
	ret			;d9d8   ; ya esta
ficha_libre_volcado:		; Una ficha libre: el rectangulo del objeto que estaba ahi, para borrarlo
	ld hl,(0d9f9h)		;d9d9   ; la lista
	ld a,(hl)			;d9dc   ; lo apuntado
	inc hl			;d9dd
	and a			;d9de   ; habia rectangulo?
	jr z,L_D9EE		;d9df   ; no
	dec hl			;d9e1   ; si: se quita...
	xor a			;d9e2
	ld (hl),a			;d9e3
	inc hl			;d9e4
	ld a,(hl)			;d9e5   ; su tipo
	inc hl			;d9e6
	ld (0d9f9h),hl		;d9e7
	call L_D882		;d9ea   ; se vuelca con el margen de ese tipo (para borrarlo)
	ret			;d9ed   ; ya esta
L_D9EE:
	inc hl			;d9ee   ; se salta
	ld (0d9f9h),hl		;d9ef
	ret			;d9f2   ; ya esta

; ----------------------------------------------------------------------
; DATOS vars_volcado: Variables del volcado de los objetos a la VRAM (0xD82F)
;   y su lista
;   0xd9f3..0xda11  (30 bytes)
DATA_vars_volcado:
	defb 000h,000h,000h,000h,000h,000h,0fbh,0d9h,000h,043h,00dh,050h,055h,000h,000h,000h	; d9f3  .........C.PU...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da03  ..............
