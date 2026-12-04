# Sonda de openMSX (sin ventana): las variables del sistema (0xF380-0xFFFF) de un Philips VG-8020 recien encendido,
# en el "Ok" del BASIC, para que nuestro emulador arranque las rutinas de la BIOS con la maquina como la deja el
# arranque. Uso: openmsx -machine Philips_VG_8020 -script tools/omsx_sistema.tcl  (escribe medidas/omsx_sistema.bin)
set renderer none
set throttle off
after time 6 {
    set f [open [file normalize medidas/omsx_sistema.bin] w]
    fconfigure $f -translation binary
    puts -nonewline $f [debug read_block memory 0xF380 0x0C80]
    close $f
    exit
}
