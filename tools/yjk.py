#!/usr/bin/env python3
"""Los dibujos en SCREEN 12 (YJK del V9958, R#25 = 0x0A) de los discos 1 y 2, pintados desde los
sectores: tit1/tit2 carga_dibujo los copia tal cual a la VRAM 0x0000-0xD3FF (256 x 212, un byte por
punto). Cada 4 puntos: Y = bits 7-3 de cada byte; K = bits 2-0 del 1o (bajos) y del 2o (altos), J igual
con el 3o y el 4o, los dos con signo (6 bits). R = Y + J, G = Y + K, B = (5Y - 2J - K) / 4, entre 0 y 31.
Uso: python tools/yjk.py <carpeta>  -> dibujo_disco1.png y dibujo_disco2.png"""
import os
import sys
from PIL import Image

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
DIBUJOS = {1: 784, 2: 899}          # tit1 0x0311 / tit2: primer sector de las cuatro tandas (32+32+32+11)


def s6(v):
    return v - 64 if v & 32 else v


def yjk(datos, alto=212):
    im = Image.new("RGB", (256, alto))
    px = im.load()
    for y in range(alto):
        for x0 in range(0, 256, 4):
            b = datos[y * 256 + x0:y * 256 + x0 + 4]
            k = s6((b[0] & 7) | (b[1] & 7) << 3)
            j = s6((b[2] & 7) | (b[3] & 7) << 3)
            for i in range(4):
                yy = b[i] >> 3
                r = max(0, min(31, yy + j))
                g = max(0, min(31, yy + k))
                bl = max(0, min(31, (5 * yy - 2 * j - k) // 4))
                px[x0 + i, y] = (r * 255 // 31, g * 255 // 31, bl * 255 // 31)
    return im


def main(out):
    for d, s in DIBUJOS.items():
        dsk = open(os.path.join(RAIZ, "disk", "disco%d.dsk" % d), "rb").read()
        yjk(dsk[s * 512:s * 512 + 0xD400]).save(os.path.join(out, "dibujo_disco%d.png" % d))


if __name__ == "__main__":
    main(sys.argv[1])
