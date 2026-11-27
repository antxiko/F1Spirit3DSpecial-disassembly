# omsx_musica.tcl - graba las musicas del juego con el sonido de openMSX (PSG y MSX-MUSIC).
# El anfitrion es el titulo del Game Disk A: el cargador ya ha leido el motor (son2fm, o son2
# si se arranco con ESC) y llama a su entrada_cuadro (0x9006) en cada interrupcion; el titulo
# no vuelve a pedir musica. Cuando el titulo pide la suya (0x9003 con A = 3), por cada linea de
# MUS_LISTA (clave disco sector cuantos destino numero cuadros), como hace lee_extra:
#   1) la musica 1 (la que calla todo) en la cola (0xC091);
#   2) el bloque A en la RAM: B000 = 6 sectores en 0xB000 y los 256 primeros bytes del 7o en
#      0xBC00; AA00 = los n sectores en 0xAA00; "-" nada;
#   3) el numero en la cola, se graba (record -audioonly) los cuadros dichos y se para.
# MUS_DIR carpeta de los .wav; MUS_DISCOS carpeta de los .dsk. Tambien apunta en cuadros.txt
# cuantas veces se llama a entrada_cuadro por segundo emulado (el ritmo del motor).
set throttle off
set ::dir $::env(MUS_DIR)
set ::discos $::env(MUS_DISCOS)
set ::lista {}
set f [open $::env(MUS_LISTA) r]
while {[gets $f l] >= 0} { if {[string trim $l] ne ""} { lappend ::lista $l } }
close $f
set ::llamadas 0
set ::log [open "$::dir/cuadros.txt" w]

proc escribe_bloque {disco sector n dest} {
    set f [open "$::discos/disco$disco.dsk" rb]
    seek $f [expr {$sector * 512}]
    set datos [read $f [expr {$n * 512}]]
    close $f
    binary scan $datos cu* bytes
    if {$dest eq "B000"} {
        set a 0xB000
        foreach b [lrange $bytes 0 [expr {6 * 512 - 1}]] { debug write memory $a $b; incr a }
        set a 0xBC00
        foreach b [lrange $bytes [expr {6 * 512}] [expr {6 * 512 + 255}]] { debug write memory $a $b; incr a }
    } elseif {$dest eq "AA00"} {
        set a 0xAA00
        foreach b $bytes { debug write memory $a $b; incr a }
    }
}

proc cuenta {} { incr ::llamadas }
# MUS_COTEJO: cada escritura a los puertos 0x7C/0x7D (OPLL) y 0xA0/0xA1 (PSG) de la primera musica
set ::cot ""
proc apunta {} {
    if {$::cot ne "" && $::cot ne "-"} { puts $::cot "$::llamadas [format %02X $::wp_last_address] [format %02X $::wp_last_value]" }
}
if {[info exists ::env(MUS_COTEJO)]} {
    debug set_watchpoint write_io {0x7C 0x7D} {} apunta
    debug set_watchpoint write_io {0xA0 0xA1} {} apunta
}

proc siguiente {} {
    if {[llength $::lista] == 0} {
        puts $::log "entrada_cuadro: $::llamadas llamadas en total"
        close $::log
        exit
    }
    set l [lindex $::lista 0]
    set ::lista [lrange $::lista 1 end]
    lassign $l clave disco sector n dest numero cuadros
    debug write memory 0xC091 1
    after time 0.2 [list mete $clave $disco $sector $n $dest $numero $cuadros]
}

proc mete {clave disco sector n dest numero cuadros} {
    escribe_bloque $disco $sector $n $dest
    set ::llamadas 0
    debug write memory 0xC091 $numero
    if {[info exists ::env(MUS_COTEJO)] && $::cot eq ""} {
        set ::cot [open "$::dir/cotejo_$clave.txt" w]
        puts $::cot "C05B=[debug read memory 0xC05B] C062=[debug read memory 0xC062]"
    }
    record start -audioonly "$::dir/$clave.wav"
    set seg [expr {$cuadros / 60.0}]
    after time $seg [list para $clave $seg]
}

proc para {clave seg} {
    record stop
    if {$::cot ne "" && $::cot ne "-"} { close $::cot; set ::cot "-" }
    puts $::log "$clave $seg s, entrada_cuadro $::llamadas veces"
    flush $::log
    after time 0.5 siguiente
}

# el titulo (0x0200, cada cuadro) se salta mientras se graba: al cambiar de pantalla corta las
# interrupciones y la musica perderia cuadros
proc salta_titulo {} {
    set sp [reg SP]
    reg PC [expr {[debug read memory $sp] | ([debug read memory [expr {$sp + 1}]] << 8)}]
    reg SP [expr {$sp + 2}]
}
proc empieza {} {
    debug remove_bp $::bp
    debug set_bp 0x0200 {} salta_titulo
    debug set_bp 0x9006 {} cuenta
    after time 1 siguiente
}

set ::bp [debug set_bp 0x9003 {[reg A] == 3} empieza]
# sin MSX-MUSIC: busca_fm del cargador 2 apunta 0xC05B = A en 0x85DD y 0x85EB; con A = 0 el
# cargador lee son2 y los bloques de extra_psg, como en un MSX que no la tiene
if {[info exists ::env(MUS_ESC)]} {
    debug set_bp 0x85DD {} {reg A 0}
    debug set_bp 0x85EB {} {reg A 0}
}
# por si se cuelga: 25 minutos emulados
after time 1500 exit
