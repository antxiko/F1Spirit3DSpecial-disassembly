# omsx_foto.tcl - para cotejar tools/foto.py con openMSX en la carrera de la demostracion
# (disco 1: C000 = 4 y C00F = 3). Sincronizado con puntos de ruptura del juego, no con el
# reloj (las capturas por tiempo salen de otro cuadro):
#   FOTO_LIN (scroll_lineas, la entrada de la interrupcion de linea): al empezar el cuadro K,
#      los registros 0-47 (los de arriba); en el cuadro K+1, la captura (el K ya esta pintado)
#   FOTO_PON (pon_scroll): cada pareja R#26 (L) / R#27 (H) del cuadro K
#   0x0038 (la interrupcion): la primera tras las parejas del cuadro K = el VBLANK que lo
#      cierra: VRAM (128 KB), paleta y RAM
# El throttle se pone 30 cuadros antes (sin el, openMSX se salta cuadros al pintar).
# FOTO_DIR carpeta, FOTO_N cuantas, FOTO_CADA segundos emulados entre una y otra.
set throttle off
set ::dir $::env(FOTO_DIR)
set ::n 0
set ::max $::env(FOTO_N)
set ::lin {}
set ::estado 0
set ::espera 0
proc carrera {} { expr {[debug read memory 0xC000] == 4 && [debug read memory 0xC00F] == 3} }
proc k {} { format "%02d" $::n }
proc en_lin {} {
    switch $::estado {
        1 {
            incr ::espera -1
            if {$::espera <= 0} {
                set f [open "$::dir/regs_[k].txt" w]
                for {set r 0} {$r < 48} {incr r} { puts -nonewline $f "[vdpreg $r] " }
                puts $f ""
                close $f
                set ::lin {}
                set ::estado 2
            }
        }
        3 {
            screenshot -raw "$::dir/img_[k].png"
            set f [open "$::dir/regs_[k].txt" a]; puts $f [join $::lin ","]; close $f
            set ::estado 0
            incr ::n
            set ::throttle off
            if {$::n >= $::max} { exit }
        }
    }
}
proc en_pon {} {
    if {$::estado == 2} { lappend ::lin [format "%02X %02X" [expr {[reg hl] & 0xFF}] [expr {[reg hl] >> 8}]] }
}
proc en_int {} {
    if {$::estado == 2 && [llength $::lin] > 0} {
        set f [open "$::dir/vram_[k].bin" wb]; puts -nonewline $f [debug read_block VRAM 0 0x20000]; close $f
        set f [open "$::dir/pal_[k].bin" wb]; puts -nonewline $f [debug read_block "VDP palette" 0 32]; close $f
        set f [open "$::dir/ram_[k].bin" wb]; puts -nonewline $f [debug read_block memory 0 0x10000]; close $f
        set ::estado 3
    }
}
proc mira {} {
    if {$::estado == 0 && [carrera]} {
        set ::throttle on
        set ::espera 30
        set ::estado 1
    }
    after time $::env(FOTO_CADA) mira
}
debug set_bp $::env(FOTO_LIN) {} { en_lin }
debug set_bp $::env(FOTO_PON) {} { en_pon }
debug set_bp 0x0038 {} { en_int }
after time 100 mira
