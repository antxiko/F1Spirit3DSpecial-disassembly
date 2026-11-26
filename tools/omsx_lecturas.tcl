# omsx_lecturas.tcl - apunta cada llamada a BDOS (0xF37D) con C=0x1A (DTA) o 0x2F
# (lectura de sectores: DE primer sector, H cuantos), y cada PHYDIO (0x0144), con la
# pila y el puerto 0xA8 (los slots de las cuatro paginas). Y cada vez que se pasa
# por 0x0200: el slot de la pagina 0 y sus primeros bytes.
# LEC_SALIDA fichero; LEC_SEG segundos emulados; LEC_TECLAS "t fila bit ..."; LEC_DISCOS "t n ..."
set ::f [open $::env(LEC_SALIDA) w]
set throttle off
proc w16 {a} { expr {[debug read memory $a] | ([debug read memory [expr {$a+1}]] << 8)} }
proc pila {} { set sp [reg sp]; format "%04X,%04X,%04X" [w16 $sp] [w16 [expr {$sp+2}]] [w16 [expr {$sp+4}]] }
proc bdos {} {
    set c [expr {[reg bc] & 0xFF}]
    if {$c == 0x1A || $c == 0x2F} {
        puts $::f [format "BDOS %02X t=%.3f DE=%04X HL=%04X A8=%02X pila=%s" $c [machine_info time] [reg de] [reg hl] [debug read ioports 0xA8] [pila]]
        flush $::f
    }
}
proc phydio {} {
    puts $::f [format "PHYDIO t=%.3f B=%02X DE=%04X HL=%04X A8=%02X pila=%s" [machine_info time] [expr {[reg bc]>>8}] [reg de] [reg hl] [debug read ioports 0xA8] [pila]]
    flush $::f
}
set ::n200 0
proc en200 {} {
    incr ::n200
    if {$::n200 <= 3} {
        puts $::f [format "PC0200 t=%.3f A8=%02X bytes=%s pila=%s" [machine_info time] [debug read ioports 0xA8] [debug read_block memory 0x200 8] [pila]]
        flush $::f
    }
}
debug set_bp 0xF37D {} { bdos }
debug set_bp 0x0144 {} { phydio }
debug set_bp 0x0200 {} { en200 }
if {[info exists ::env(LEC_TECLAS)]} {
    foreach {t fila bit} $::env(LEC_TECLAS) {
        set mk [expr {1 << $bit}]
        after time $t "keymatrixdown $fila $mk; puts \$::f {TECLA $t $fila $bit}; after time 0.4 {keymatrixup $fila $mk}"
    }
}
if {[info exists ::env(LEC_DISCOS)]} {
    foreach {t n} $::env(LEC_DISCOS) {
        after time $t "diska work/run/disco$n.dsk; puts \$::f {CAMBIO $t disco $n}"
    }
}
after time $::env(LEC_SEG) {
    screenshot -raw -prefix $::env(LEC_SALIDA)
    close $::f; exit
}
# Por si el corte de tiempo emulado no llega (2026-11-26 se paso de 40 a 113 s): corte por reloj real.
after realtime 180 { catch {screenshot -raw -prefix $::env(LEC_SALIDA)}; catch {close $::f}; exit }
