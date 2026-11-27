#!/usr/bin/env python3
"""Los 64 patrones de sprite (16 x 16, 32 bytes cada uno) de una base de la VRAM, en una hoja de 8 x 8 con su
numero; los vistos en pantalla (work/sprites_uso.json) en blanco, los no vistos en gris.
Uso: sprites_hoja.py partida.pkl base(hex) salida.png"""
import json
import os
import pickle
import sys

from PIL import Image, ImageDraw

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))


def vistos(base):
    d = json.load(open(os.path.join(RAIZ, "work", "sprites_uso.json")))
    r = set()
    for k, uso in d.items():
        if k.startswith(("d1_", "demo_", "intro_")):
            continue
        r.update(uso.get("%X" % base, []))
    return r


def hoja(v, base, ver):
    E, C = 3, 16 * 3 + 14
    im = Image.new("RGB", (8 * C, 8 * C), (20, 20, 40))
    d = ImageDraw.Draw(im)
    for n in range(64):
        x0, y0 = (n % 8) * C + 7, (n // 8) * C + 12
        col = (255, 255, 255) if n in ver else (110, 110, 110)
        d.text((x0, y0 - 11), "%d" % n, fill=(255, 220, 0) if n in ver else (120, 120, 120))
        for y in range(16):
            for half in (0, 1):
                b = v.vram[(base + n * 32 + half * 16 + y) & 0x1FFFF]
                for x in range(8):
                    if b & (0x80 >> x):
                        xx = x0 + (half * 8 + x) * E
                        d.rectangle([xx, y0 + y * E, xx + E - 1, y0 + y * E + E - 1], fill=col)
    return im


if __name__ == "__main__":
    m = pickle.load(open(sys.argv[1], "rb"))
    base = int(sys.argv[2], 16)
    hoja(m.vdp, base, vistos(base)).save(sys.argv[3])
