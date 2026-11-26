#!/usr/bin/env python3
"""Los planos de los 16 circuitos tal como los guarda el juego: disco 3, sectores 648 + 2c
(los que pinta la cabina, carr3a lee_plano) descomprimidos como rle_caja del cargador 2
(0x8E0B, 64 bytes = 128 puntos de ancho) y pasados a PNG con 4 bits por punto.
Uso: python tools/planos.py <dir>  (escribe plano_cc.png con una paleta de grises; los colores
reales los pone la paleta del circuito, aparte)"""
import os
import sys
from PIL import Image

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def rle_caja(src, ancho=0x40, dire=0):
    """carg2 0x8E0B: la direccion de VRAM llega en HL (lee_plano: 0), no en los datos;
    0x80 trae una direccion nueva de dos bytes"""
    vram = {}
    i = 0
    fila = dire
    col = 0
    while True:
        b = src[i]; i += 1
        if b == 0:
            break
        n = b & 0x7F
        if b & 0x80 == 0:          # repite el siguiente n veces
            v = src[i]; i += 1
            datos = [v] * n
        elif n == 0:               # otra direccion
            dire = src[i] | src[i + 1] << 8; i += 2
            fila, col = dire, 0
            continue
        else:
            datos = list(src[i:i + n]); i += n
        for v in datos:
            vram[fila + col] = v
            col += 1
            if col == ancho:
                col = 0
                fila += 128
    return vram


def main(out):
    d = open(os.path.join(RAIZ, "disk", "disco3.dsk"), "rb").read()
    for c in range(16):
        s = d[(648 + 2 * c) * 512:(650 + 2 * c) * 512]
        v = rle_caja(s)
        a0 = min(v)
        ys = sorted({(a - a0) // 128 for a in v})
        h = max(ys) + 1
        im = Image.new("L", (128, h))
        for a, b in v.items():
            y, x = divmod(a - a0, 128)
            if x < 64:
                im.putpixel((2 * x, y), (b >> 4) * 17)
                im.putpixel((2 * x + 1, y), (b & 15) * 17)
        im.save(os.path.join(out, "plano_%02d.png" % c))
        print(c, "%04X" % a0, im.size, len(v))


if __name__ == "__main__":
    main(sys.argv[1])
