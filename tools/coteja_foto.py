#!/usr/bin/env python3
"""Coteja tools/foto.py con openMSX: para cada volcado de tools/omsx_foto.tcl (VRAM, registros,
paleta y las parejas R#26/R#27 de cada linea) pinta el cuadro con foto.pinta y lo compara con la
imagen cruda de openMSX (320 x 240, la pantalla en x = 32 y la y que mejor case), punto a punto
por color de la paleta. Abajo de la interrupcion: R#8 = 8, R#2 = 0x3F, R#23 = 0 (lo que escribe
el cargador en 0x8806-0x8846). Uso: python tools/coteja_foto.py work/cotejo"""
import glob
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from msx2run import V9938 as Vdp      # noqa: E402
from foto import pinta       # noqa: E402
from PIL import Image        # noqa: E402


def carga(d, k):
    v = Vdp.__new__(Vdp)
    Vdp.__init__(v)
    v.vram = bytearray(open(os.path.join(d, "vram_%s.bin" % k), "rb").read())
    pal = open(os.path.join(d, "pal_%s.bin" % k), "rb").read()
    v.pal = [((pal[2 * i] >> 4) & 7, pal[2 * i + 1] & 7, pal[2 * i] & 7) for i in range(16)]
    l1, l2 = open(os.path.join(d, "regs_%s.txt" % k)).read().split("\n")[:2]
    r = [int(x) for x in l1.split()]
    pares = [tuple(int(x, 16) for x in p.split()) for p in l2.split(",") if p.strip()]
    v.r = list(r) + [0] * (64 - len(r))
    return v, pares


def por_lineas(r, pares):
    arriba = list(r)
    pl = [list(arriba) for _ in range(212)]
    corte = ((arriba[19] - arriba[23]) & 0xFF) + 1
    abajo = list(arriba)
    abajo[8], abajo[2], abajo[23] = 8, 0x3F, 0
    for i, (l, h) in enumerate(pares):
        if corte + i < 212:
            pl[corte + i] = list(abajo)
            pl[corte + i][26], pl[corte + i][27] = l, h
    for y in range(corte + len(pares), 212):
        pl[y] = list(abajo)
        pl[y][26] = pl[y][27] = 0
    return pl, corte


def compara(v, pl, suya):
    """(puntos distintos, lineas distintas, y de la pantalla en la imagen cruda, imagen par)"""
    mia = pinta(v, pl)
    cols = [v.rgb(c) for c in range(16)]
    cache = {}

    def color(rgb):
        if rgb not in cache:
            cache[rgb] = cols[min(range(16), key=lambda c: sum((a - b) ** 2 for a, b in zip(cols[c], rgb)))]
        return cache[rgb]
    pm, ps = mia.load(), suya.load()
    mejor = None
    for oy in range(0, 29):
        dif = sum(1 for y in range(0, 212, 4) for x in range(0, 256, 4) if pm[x, y] != color(ps[32 + x, oy + y]))
        if mejor is None or dif < mejor[0]:
            mejor = (dif, oy)
    oy = mejor[1]
    malos, n = set(), 0
    for y in range(212):
        for x in range(256):
            if pm[x, y] != color(ps[32 + x, oy + y]):
                n += 1
                malos.add(y)
    h = Image.new("RGB", (512, 212))
    h.paste(mia, (0, 0))
    h.paste(suya.crop((32, oy, 288, oy + 212)), (256, 0))
    return n, sorted(malos), oy, h


def main(d):
    for f in sorted(glob.glob(os.path.join(d, "regs_*.txt"))):
        k = f[-6:-4]
        v, pares = carga(d, k)
        casos = [("", pares)]
        fb = os.path.join(d, "pares_%sb.txt" % k)
        if os.path.exists(fb):
            casos.append(("b", [tuple(int(x, 16) for x in p.split())
                                for p in open(fb).read().strip().split(",") if p.strip()]))
        for suf, pp in casos:
            pl, corte = por_lineas(v.r, pp)
            suya = Image.open(os.path.join(d, "img_%s%s.png" % (k, suf))).convert("RGB")
            n, malos, oy, h = compara(v, pl, suya)
            print("%s%s: pares %d corte %d  y=%d  puntos distintos %d  lineas %s" %
                  (k, suf or " ", len(pp), corte, oy, n, _rangos(malos)))
            h.save(os.path.join(d, "par_%s%s.png" % (k, suf)))


def _rangos(ys):
    out, i = [], 0
    while i < len(ys):
        j = i
        while j + 1 < len(ys) and ys[j + 1] == ys[j] + 1:
            j += 1
        out.append("%d-%d" % (ys[i], ys[j]) if j > i else str(ys[i]))
        i = j + 1
    return " ".join(out[:12]) + (" ..." if len(out) > 12 else "")


if __name__ == "__main__":
    main(sys.argv[1])
