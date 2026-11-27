# omsx_musica_d1.tcl - graba la musica del disco de apertura (son1: la 3 con el bloque 2, sector 928).
# El titulo del disco 1 la pide (0x9003 con A = 3: son1 la arranca en el acto, sin cola); desde
# ahi se graba MUS_CUADROS cuadros. Mientras: el resto de peticiones se cambian por la 0x80 (nada),
# el programa de turno (0x0200: titulo, presentacion) no se ejecuta y lee_extra (0x8940) no lee:
# asi nada pisa el bloque ni suena un efecto. Apunta los puertos 0x7C/0x7D y 0xA0/0xA1 para el cotejo.
set throttle off
set ::dir $::env(MUS_DIR)
set ::llamadas 0
set ::cot ""
proc vuelve {} {
    set sp [reg SP]
    reg PC [expr {[debug read memory $sp] | ([debug read memory [expr {$sp + 1}]] << 8)}]
    reg SP [expr {$sp + 2}]
}
proc apunta {} {
    if {$::cot ne ""} { puts $::cot "$::llamadas [format %02X $::wp_last_address] [format %02X $::wp_last_value]" }
}
proc empieza {} {
    debug remove_bp $::bp
    set ::cot [open "$::dir/cotejo_d1_titulo.txt" w]
    puts $::cot "C062=[debug read memory 0xC062]"
    debug set_bp 0x9003 {[reg A] != 3} {reg A 0x80}
    debug set_bp 0x0200 {} vuelve
    debug set_bp 0x8940 {} vuelve
    debug set_bp 0x9006 {} {incr ::llamadas}
    debug set_watchpoint write_io {0x7C 0x7D} {} apunta
    debug set_watchpoint write_io {0xA0 0xA1} {} apunta
    record start -audioonly "$::dir/d1_titulo.wav"
    after time [expr {$::env(MUS_CUADROS) / 60.0}] para
}
proc para {} {
    record stop
    close $::cot
    set f [open "$::dir/cuadros_d1.txt" w]; puts $f "d1_titulo entrada_cuadro $::llamadas veces"; close $f
    exit
}
set ::bp [debug set_bp 0x9003 {[reg A] == 3} empieza]
after time 600 exit
