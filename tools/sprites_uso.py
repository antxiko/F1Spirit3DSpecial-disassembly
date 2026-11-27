#!/usr/bin/env python3
"""Que patrones de sprite salen de verdad: cada partida de work/run corre N cuadros en tools/f1run.py y, al
final de cada cuadro, se leen las tablas de atributos que usa el juego (0xF600 arriba y 0x1F600 abajo en la
carrera, y la de R#5/R#11 de ese momento): cada sprite antes del Y = 216 (fin de tabla) y con Y < 212
cuenta como visto, con su patron / 4 (16 x 16). Escribe work/sprites_uso.json:
{partida: {"F800": [patrones], "1F800": [...], "otra": {base: [...]}}}.
Uso: sprites_uso.py N partida1 partida2 ..."""
import json
import os
import pickle
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from f1run import ParadaZ80  # noqa: E402,F401

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def vistos(v, sat):
    r = set()
    for i in range(32):
        y = v.vram[(sat + 4 * i) & 0x1FFFF]
        if y == 216:
            break
        if y < 212 or y >= 0xF0:
            r.add(v.vram[(sat + 4 * i + 2) & 0x1FFFF] >> 2)
    return r


def main():
    n = int(sys.argv[1])
    sal = os.path.join(RAIZ, "work", "sprites_uso.json")
    res = json.load(open(sal)) if os.path.exists(sal) else {}
    for nom in sys.argv[2:]:
        m = pickle.load(open(os.path.join(RAIZ, "work", "run", nom + ".pkl"), "rb"))
        uso = {}
        try:
            for _ in range(n):
                m.cuadro(1)
                v = m.vdp
                r = v.r
                if r[8] & 2:
                    continue
                sat = ((r[11] & 3) << 15) | ((r[5] & 0xFC) << 7)
                pat = (r[6] & 0x3F) << 11
                # en la carrera (la tabla activa es una de las dos de la pantalla partida) cuentan las dos;
                # en otra pantalla, solo la activa: alli 0xF600/0x1F600 guardan otra cosa
                pares = ((0xF600, 0xF800), (0x1F600, 0x1F800)) if sat in (0xF600, 0x1F600) else ((sat, pat),)
                for s, p in pares:
                    uso.setdefault("%X" % p, set()).update(vistos(v, s))
        except Exception as e:      # noqa: BLE001
            print(nom, "parada:", e)
        res[nom] = {k: sorted(x) for k, x in uso.items() if x}
        print(nom, {k: len(x) for k, x in res[nom].items()})
        json.dump(res, open(sal, "w"), indent=1)


if __name__ == "__main__":
    main()
