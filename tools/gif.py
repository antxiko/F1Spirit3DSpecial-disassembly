#!/usr/bin/env python3
"""GIF jugado desde un estado guardado de f1run: un cuadro de cada CADA (60 Hz: 3 = 50 ms),
cada uno pintado con tools/foto.py (pantalla partida, desplazamiento por linea, sprites).
Uso: python tools/gif.py <estado.pkl> <salida.gif> <cuadros> [cada] [salta] [escala]"""
import os
import pickle
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from foto import foto      # noqa: E402


def graba(m, n, cada=3, escala=2):
    from PIL import Image
    fotos = []
    for i in range(n):
        if i % cada == 0:
            im = foto(m)
            if escala != 1:
                im = im.resize((256 * escala, 212 * escala), Image.NEAREST)
            fotos.append(im)
        m.cuadro(1)        # todos los cuadros avanzan (antes no avanzaba el de la foto: GIF a 3/4 del ritmo)
    return fotos


def guarda(fotos, salida, cada=3):
    pal = [f.convert("P", palette=1, colors=64) for f in fotos]   # Image.ADAPTIVE
    pal[0].save(salida, save_all=True, append_images=pal[1:], duration=int(1000 * cada / 60),
                loop=0, optimize=True, disposal=1)


def carga(fichero):
    m = pickle.load(open(fichero, "rb"))
    for k, v in (("dueno", {}), ("vivo", None), ("tablas_vivas", {}), ("escrituras", [])):
        if not hasattr(m, k):
            setattr(m, k, v)
    # estados guardados antes de que msx2run hiciera CHGCLR: R#7 se quedo en el 15 del logotipo de Konami
    # (pre2 0x403C, la unica escritura directa); CHGCLR lo pone al borde de 0xF3EB
    if getattr(m, "msx2", True) and not m.vdp.r[1] & 0x18:
        m.vdp.r[7] = m.ram[0xF3EB]
    return m


if __name__ == "__main__":
    a = sys.argv
    m = carga(a[1])
    cada = int(a[4]) if len(a) > 4 else 3
    for _ in range(int(a[5]) if len(a) > 5 else 0):
        m.cuadro(1)
    fotos = graba(m, int(a[3]), cada, int(a[6]) if len(a) > 6 else 1)
    guarda(fotos, a[2], cada)
    print(a[2], len(fotos), "cuadros", os.path.getsize(a[2]), "bytes")
