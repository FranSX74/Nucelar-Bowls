# Carga la cinta, entra en el juego (tecla 0) y apunta el tiempo de cada vuelta del bucle (0xC25B) durante SEG
# segundos de juego, con teclas al azar (semilla fija). Salida: $env(NB_SAL) (una linea por vuelta: tiempo en s)
set sal [open $env(NB_SAL) w]
set seg $env(NB_SEG)
set fase 0
set vueltas {}
proc vuelta {} {
    global sal
    puts $sal [machine_info time]
}
set teclas {RIGHT LEFT UP {RIGHT UP} {LEFT UP} {} RIGHT LEFT SPACE DOWN}
if {[info exists ::env(NB_QUIETO)]} { set teclas {{}} }
expr {srand(7)}
proc juega {n} {
    global teclas seg sal
    foreach k {RIGHT LEFT UP DOWN SPACE} { keymatrixup [keyrow $k] [keybit $k] }
    set k [lindex $teclas [expr {int(rand()*[llength $teclas])}]]
    foreach t $k { keymatrixdown [keyrow $t] [keybit $t] }
    if {$n * 0.3 < $seg} {
        after time 0.3 "juega [expr {$n + 1}]"
    } else {
        debug remove_bp $::bp_vuelta
        set ::throttle on
        after time 0.2 { if {[info exists ::env(NB_PNG)]} { screenshot -raw $::env(NB_PNG) }; close $::sal; exit }
        return
    }
}
proc keyrow {k} { return [dict get {RIGHT 8 LEFT 8 UP 8 DOWN 8 SPACE 8} $k] }
proc keybit {k} { return [expr {1 << [dict get {RIGHT 7 LEFT 4 UP 5 DOWN 6 SPACE 0} $k]}] }
proc en_menu {} {
    global bp_menu
    debug remove_bp $bp_menu
    # tecla 0 (fila 0 bit 0) un rato
    keymatrixdown 0 1
    after time 0.5 {keymatrixup 0 1}
    if {[info exists ::env(NB_SALA)]} {
        set ::bp_sala [debug set_bp 0xC233 {} {
            debug write memory 0xE942 $::env(NB_SALA)
            debug remove_bp $::bp_sala
        }]
    }
    debug set_bp 0xC200 {} {
        if {[info exists ::env(NB_LIMITE)]} { debug write memory $::env(NB_LIMITE_DIR) $::env(NB_LIMITE) }
        set ::bp_vuelta [debug set_bp 0xC25B {} vuelta]
        after time 1 {juega 0}
    }
}
set throttle off
set bp_menu [debug set_bp 0xEB8B {} en_menu]
after time 2 {type "RUN\"CAS:\"\r"}
