#!/usr/bin/env python3
"""Las paginas de la VRAM de una pantalla, solo con lo que ESA pantalla ha escrito.

Se corre el juego (tools/f1run.py) con un guion de teclas como work/guion.py y, al final de cada cuadro, cada byte
de la VRAM que ha cambiado se sella con el numero del cuadro. La pantalla empieza cuando cambia el estado del
cargador o el paso del programa (0xC000, 0xC001, 0xC00F); al pintarla, un punto sale si su byte se escribio desde
entonces, y en negro si es un resto de antes. Las paginas en SCREEN 12 (R#25 con YJK y R#0 con G7) se pintan como
YJK desde la VRAM entrelazada (tools/yjk.py); el resto, como SCREEN 5 con la paleta del momento.

Uso: vram_sello.py disco|partida.pkl cuadros salida_dir "nombre:cuadro[:p][:y] ..." (:p = desde el cambio de programa, 0xC000/0xC001;
     :y = con el dibujo de SCREEN 12 de los titulos) [teclas como work/guion.py]
     (sale salida_dir/nombre.png con las 4 paginas: 0 y 1 arriba, 2 y 3 abajo)
     POKES="C420=02 ..." se escriben al empezar; MANTEN="C103=01 ..." en cada cuadro."""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from f1run import F1  # noqa: E402
from yjk import yjk  # noqa: E402

BIT = {"e": 0, "u": 5, "d": 6, "l": 4, "r": 7}


def pinta(m, sello, desde, con_yjk=False):
    """Las 4 paginas (512 x 512) con lo escrito desde el cuadro `desde`. Con con_yjk, el dibujo de SCREEN 12 que
    cargan los titulos (carga_dibujo: G7 pagina 0, repartido entre las paginas 0 y 2 de SCREEN 5 por el
    entrelazado) se pinta como YJK en el sitio de la pagina 0, y el de la pagina 2 queda en gris."""
    from PIL import Image
    v = m.vdp
    vram = np.frombuffer(bytes(v.vram), dtype=np.uint8)
    nuevo = sello >= desde
    im = Image.new("RGB", (512, 512))
    if con_yjk:
        im = pinta(m, sello, desde)
        lineal = np.arange(0, 256 * 212)
        fis = (lineal >> 1) | ((lineal & 1) << 16)
        datos = np.where(nuevo[fis], vram[fis], 0).astype(np.uint8)
        im.paste(Image.new("RGB", (256, 256)), (0, 0))
        im.paste(yjk(bytes(datos)), (0, 0))
        im.paste(Image.new("RGB", (256, 256), (30, 30, 40)), (0, 256))
        return im
    if v.r[0] & 0x0E == 0x0E and v.r[25] & 0x08:          # G7 + YJK: SCREEN 12, dos paginas de 64 KB
        for p in range(2):
            lineal = np.arange(p * 0x10000, p * 0x10000 + 256 * 212)
            fis = (lineal >> 1) | ((lineal & 1) << 16)
            datos = np.where(nuevo[fis], vram[fis], 0).astype(np.uint8)
            im.paste(yjk(bytes(datos)).resize((512, 256)), (0, p * 256))
        return im
    px = im.load()
    for p in range(4):
        ox, oy = (p & 1) * 256, (p >> 1) * 256
        for y in range(256):
            base = p * 0x8000 + y * 128
            for xb in range(128):
                a = base + xb
                if not nuevo[a]:
                    continue
                b = vram[a]
                px[ox + 2 * xb, oy + y] = v.rgb(b >> 4)
                px[ox + 2 * xb + 1, oy + y] = v.rgb(b & 15)
    return im


def main():
    disco, n, sal = sys.argv[1], int(sys.argv[2]), sys.argv[3]
    fotos = {x.split(":")[0]: (int(x.split(":")[1]), ":p" in x, ":y" in x) for x in sys.argv[4].split()}
    pulsa = [(BIT[x[0]], int(x[1:])) if x[0] in BIT else (0, int(x)) for x in sys.argv[5:]]
    os.makedirs(sal, exist_ok=True)
    if disco.endswith(".pkl"):              # desde una partida guardada (lo de antes no lleva sello: sale en negro)
        from gif import carga
        m = carga(disco)
    else:
        m = F1(int(disco))
        m.arranca()
    pokes = [(int(a, 16), int(v, 16)) for a, v in (x.split("=") for x in os.environ.get("POKES", "").split())]
    for a, v in pokes:
        m._escribir(a, v)
    manten = [(int(a, 16), int(v, 16)) for a, v in (x.split("=") for x in os.environ.get("MANTEN", "").split())]
    sello = np.full(0x20000, -1, dtype=np.int32)
    antes = np.frombuffer(bytes(m.vdp.vram), dtype=np.uint8).copy()
    estado, inicio, programa, inicio_p, cambio = None, 0, None, 0, None
    por_cuadro = {c: (k, p, y) for k, (c, p, y) in fotos.items()}
    for c in range(1, n + 1):
        for a, v in manten:
            m._escribir(a, v)
        m.cuadro(1)
        if m.ram[0xC00F] == 9 and m.disco == 2 and m.ram[0xC000] == 4:
            m.disco, cambio = 3, c
        f8 = 0xFF
        for b, a in pulsa:
            if a <= c < a + 5:
                f8 &= ~(1 << b)
        if cambio and cambio + 20 <= c < cambio + 25:
            f8 &= 0xFE
        m.maq.teclado[8] = f8 & 0xFF
        ahora = np.frombuffer(bytes(m.vdp.vram), dtype=np.uint8)
        sello[ahora != antes] = c
        antes = ahora.copy()
        e = (m.ram[0xC000], m.ram[0xC001], m.ram[0xC00F])
        if e != estado:
            estado, inicio = e, c
        if e[:2] != programa:
            programa, inicio_p = e[:2], c
        if c in por_cuadro:
            nom, por_programa, con_yjk = por_cuadro[c]
            desde = inicio_p if por_programa else inicio
            pinta(m, sello, desde, con_yjk).save(os.path.join(sal, nom + ".png"))
            print(nom, "cuadro", c, "desde", desde, "estado", e, flush=True)


if __name__ == "__main__":
    main()
