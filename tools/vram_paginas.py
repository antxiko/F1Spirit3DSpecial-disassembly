#!/usr/bin/env python3
"""Las 4 paginas de la VRAM (SCREEN 5: 256 x 256 puntos, 4 bits cada uno) de una partida de tools/f1run.py,
con la paleta de ese momento, en una imagen de 2 x 2 paginas: todo lo que el juego tiene cargado en esa
pantalla, a la vista o no (fuentes, piezas, coches, paisajes...). Uso: vram_paginas.py partida.pkl salida.png"""
import os
import pickle
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))


def paginas(v):
    from PIL import Image
    im = Image.new("RGB", (512, 512))
    px = im.load()
    for p in range(4):
        ox, oy = (p & 1) * 256, (p >> 1) * 256
        for y in range(256):
            for x in range(256):
                px[ox + x, oy + y] = v.rgb(v.punto(x, p * 256 + y))
    return im


if __name__ == "__main__":
    m = pickle.load(open(sys.argv[1], "rb"))
    paginas(m.vdp).save(sys.argv[2])
