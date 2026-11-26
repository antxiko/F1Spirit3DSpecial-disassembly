#!/usr/bin/env python3
"""Un cuadro de F-1 Spirit 3D Special como lo ve la tele, con la pantalla partida.

La carrera cambia los registros del VDP a mitad de cuadro (cargador 2, 0x8806-0x8876):
arriba (hasta la interrupcion de linea, R#19 con el desplazamiento de R#23) la pagina de
R#2, R#23 y los sprites apagados (R#8 bit 1); en la interrupcion, R#2 = pagina 1, R#23 = 0,
y una pareja R#26/R#27 (desplazamiento horizontal del V9958) en CADA linea, esperando el
retrazado horizontal entre una y otra: asi se curva la carretera.

foto(m) ejecuta UN cuadro apuntando cada escritura a registro con el momento (antes o
dentro de la interrupcion de linea) y pinta linea a linea con los registros de esa linea:
- SCREEN 5 (R#0/R#1), pagina = R#2 bits 6-5, linea de VRAM = (y + R#23) & 255;
- R#25 bit 0 (SP2): dos paginas de ancho (512 puntos), x de VRAM = (x + 8 x R#26 - R#27) & 511;
  la pagina de cada mitad = bit de R#2 AND bit 8 de esa x: con R#2 en pagina impar (la carretera,
  R#2 = 0x3F) se ven las paginas 0 y 1 juntas; con R#2 en par (el paisaje, 0x1F), la 0 sola, que da
  la vuelta en 256 puntos. Sin SP2, & 255 y R#26 de 5 bits;
- R#1 bit 6 (BL) a 0: la linea entera del color del borde, sin sprites;
- R#25 bit 1 (MSK): los 8 puntos de la izquierda, del color del borde (R#7);
- los sprites (msx2run.Vdp.sprites) solo donde R#8 bit 1 = 0.
Los registros que cambian en la interrupcion se aplican desde la linea siguiente a la de
la interrupcion; cada R#27 escrito pasa a la linea siguiente (un retrazado por pareja).
SIN COTEJAR con openMSX el retraso de unas lineas que tiene el chip de verdad."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))


def _corre_cuadro(m):
    v = m.vdp
    log = []
    orig = type(v).registro

    def reg(self, n, val):
        log.append((getattr(m, "linea_cuadro", -1) == m.cuadros, n, val))
        orig(self, n, val)
    v.registro = reg.__get__(v)
    try:
        r0 = list(v.r)
        m.cuadro(1)
    finally:
        del v.registro
    return r0, log


def lineas(m):
    """Ejecuta un cuadro y devuelve los registros de cada una de las 212 lineas
    (copias de la lista r) y si hubo interrupcion de linea."""
    r_ini, log = _corre_cuadro(m)
    # lo escrito antes de la interrupcion (el VBLANK y el programa): vale para el cuadro siguiente
    # entero hasta la interrupcion; lo que se apunta aqui es el cuadro que acaba de pasar:
    # registros de arriba = los de al empezar + lo escrito antes de la interrupcion
    arriba = list(r_ini)
    dentro = []
    for en_linea, n, val in log:
        if en_linea:
            dentro.append((n, val))
        else:
            arriba[n] = val
    por_linea = [list(arriba) for _ in range(212)]
    if not dentro:
        return por_linea, False
    corte = ((arriba[19] - arriba[23]) & 0xFF) + 1
    r = list(arriba)
    y = corte
    for n, val in dentro:
        r[n] = val
        if n == 27:                     # una pareja por linea
            if y < 212:
                por_linea[y] = list(r)
            y += 1
    for k in range(corte, 212):
        if k >= y or por_linea[k] is None:
            pass
    # las lineas sin pareja propia (antes de la primera y despues de la ultima): el estado final
    # de los demas registros con R#26/R#27 como quedaron
    ultimo = list(r)
    for k in range(max(corte, y), 212):
        por_linea[k] = list(ultimo)
    return por_linea, True


def foto(m, alto=212):
    por_linea, partida = lineas(m)
    return pinta(m.vdp, por_linea, alto)


def pinta(v, por_linea, alto=212):
    """Pinta con los registros de cada linea (v: el VDP de msx2run, con su VRAM y paleta)."""
    from PIL import Image
    im = Image.new("RGB", (256, alto))
    px = im.load()
    for y in range(alto):
        r = por_linea[y]
        pag = (r[2] >> 5) & 3
        sp2 = r[25] & 1
        if sp2:
            off = 8 * (r[26] & 63) - (r[27] & 7)
        else:
            off = 8 * (r[26] & 31) - (r[27] & 7)
        vy = (y + r[23]) & 0xFF
        borde = v.rgb(r[7] & 15)
        if not r[1] & 0x40:             # BL = 0: pantalla apagada, todo del color del borde
            for x in range(256):
                px[x, y] = borde
            continue
        for x in range(256):
            if r[25] & 2 and x < 8:
                px[x, y] = borde
                continue
            if sp2:
                vx = (x + off) & 511
                p = (pag & 2) | ((vx >> 8) & pag & 1)   # A15 = bit de R#2 AND el del desplazamiento
                vx &= 255
            else:
                vx = (x + off) & 255
                p = pag
            px[x, y] = v.rgb(v.punto(vx, p * 256 + vy))
    # sprites: tramos de lineas con los sprites encendidos
    y = 0
    while y < alto:
        if por_linea[y][8] & 2 or not por_linea[y][1] & 0x40:
            y += 1
            continue
        z = y
        while z < alto and not por_linea[z][8] & 2 and por_linea[z][1] & 0x40:
            z += 1
        v.sprites(im, r=por_linea[y], desde=y, hasta=z)
        y = z
    return im


if __name__ == "__main__":
    import pickle
    m = pickle.load(open(sys.argv[1], "rb"))
    for _ in range(int(sys.argv[3]) if len(sys.argv) > 3 else 0):
        m.cuadro(1)
    foto(m).save(sys.argv[2])
