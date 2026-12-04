# Sonda de openMSX (sin ventana) para cotejar la musica: la cinta en el casete de un Philips VG-8020 (MSX1 europeo,
# 50 Hz), RUN"CAS:", y cada vez que la musica sale de la interrupcion (0xDD76, el ret de 0xDD00) se apuntan los
# registros 0-13 del PSG. Se para al acabar el tema (0xDD7D) o a los NB_N apuntes.
# Uso: NB_SALIDA=medidas/omsx_psg.txt NB_N=5200 openmsx -machine Philips_VG_8020 -cassetteplayer nuclearbowls.tsx \
#        -script tools/omsx_psg.tcl
set renderer none
set throttle off
set ::n 0
set ::out [open [file normalize $::env(NB_SALIDA)] w]
set ::tope $::env(NB_N)
proc apunta {} {
    incr ::n
    set l $::n
    for {set r 0} {$r < 14} {incr r} { lappend l [debug read "PSG regs" $r] }
    puts $::out $l
    if {$::n >= $::tope} { close $::out; exit }
}
proc acaba {} { close $::out; exit }
debug set_bp 0xDD76 {[debug read memory 0xFD9A] == 0xCD} apunta
debug set_bp 0xDD7D {} acaba
after time 4 { type "RUN\"CAS:\"\r" }
