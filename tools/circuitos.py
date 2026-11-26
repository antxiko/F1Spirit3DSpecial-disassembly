#!/usr/bin/env python3
"""Los 16 circuitos: la tabla de juego2 0x1426 (16 punteros; cada entrada: nombre, 0xFF, longitud en km
'K' 0x00 'CC', 0xFF, record 'M' 0x00 'SS' 0x00 'CC', 0xFF, vueltas, 0xFF; 0x00 = espacio o punto segun la
plantilla de 0x10EA, '[' = punto) y el plano de cada uno (tools/planos.py) con la paleta de su carrera
(work/run/parrilla_cc.pkl, de work/parrillas.py).
Uso: python tools/circuitos.py <carpeta>  -> circuitos.json y plano_cc.png (72 x 48, x2)"""
import json
import os
import pickle
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)

RAIZ = os.path.join(AQUI, "..")
ORG, TABLA = 0x0200, 0x1426


def tabla():
    d = open(os.path.join(RAIZ, "work", "juego2.bin"), "rb").read()
    filas = []
    for i in range(16):
        p = d[TABLA - ORG + 2 * i] | d[TABLA - ORG + 2 * i + 1] << 8
        e = d[p - ORG:p - ORG + 40].split(b"\xff")
        lon, rec = e[1].split(b"\x00"), e[2].split(b"\x00")
        filas.append(dict(nombre=e[0].replace(b"\x00", b" ").replace(b"[", b".").decode(),
                          km="%s.%s" % (lon[0].decode(), lon[1].decode()),
                          record="%s'%s\"%s" % tuple(x.decode() for x in rec), vueltas=int(e[3])))
    return filas


def main(out):
    from PIL import Image
    from planos import rle_caja
    json.dump(tabla(), open(os.path.join(out, "circuitos.json"), "w", encoding="utf-8"), indent=1)
    dsk = open(os.path.join(RAIZ, "disk", "disco3.dsk"), "rb").read()
    for c in range(16):
        m = pickle.load(open(os.path.join(RAIZ, "work", "run", "parrilla_%02d.pkl" % c), "rb"))
        v = rle_caja(dsk[(648 + 2 * c) * 512:(650 + 2 * c) * 512])
        im = Image.new("RGB", (72, 48))
        for a, b in v.items():
            y, x = divmod(a, 128)
            for k, col in ((0, b >> 4), (1, b & 15)):
                if 2 * x + k < 72 and y < 48:
                    im.putpixel((2 * x + k, y), m.vdp.rgb(col))
        im.resize((144, 96), Image.NEAREST).save(os.path.join(out, "plano_%02d.png" % c))


if __name__ == "__main__":
    main(sys.argv[1])
