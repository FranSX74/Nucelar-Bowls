# Sonda de openMSX (sin ventana) para cotejar imagen y ritmo: la cinta en un Philips VG-8020 con RUN"CAS:"; en el
# menu se mantiene pulsado 0 (jugar). Desde que el juego entra en 0xC200 se cuentan las interrupciones (0x0038) y las
# vueltas del bucle (0xC27F, el reloj); en cada interrupcion de NB_CUADROS se vuelca la VRAM entera (16 KB) a
# NB_SALIDA_<n>.bin y se apuntan las vueltas en NB_SALIDA.txt.
# Uso: NB_SALIDA=medidas/omsx_vram NB_CUADROS="100 300" openmsx -machine Philips_VG_8020 \
#        -cassetteplayer nuclearbowls.tsx -script tools/omsx_vram.tcl
set renderer none
set throttle off
set ::juego 0
set ::cuadro 0
set ::vueltas 0
set ::txt [open [file normalize $::env(NB_SALIDA).txt] w]
set ::cuadros $::env(NB_CUADROS)
set ::ultimo [lindex $::cuadros end]
proc menu {} { keymatrixdown 0 0x01 }
proc empieza {} { if {!$::juego} { set ::juego 1; keymatrixup 0 0x01 } }
proc vuelta {} { incr ::vueltas }
proc interrupcion {} {
    if {!$::juego} return
    incr ::cuadro
    if {[lsearch $::cuadros $::cuadro] >= 0} {
        set f [open [file normalize $::env(NB_SALIDA)_$::cuadro.bin] w]
        fconfigure $f -translation binary
        puts -nonewline $f [debug read_block VRAM 0 0x4000]
        close $f
        puts $::txt "$::cuadro $::vueltas"
    }
    if {$::cuadro >= $::ultimo} { close $::txt; exit }
}
debug set_bp 0xEB8B {} menu
debug set_bp 0xC200 {} empieza
debug set_bp 0xC27F {} vuelta
debug set_bp 0x0038 {[debug read memory 0x0038] != 0} interrupcion
after time 4 { type "RUN\"CAS:\"\r" }
