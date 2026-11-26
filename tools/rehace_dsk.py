#!/usr/bin/env python3
"""Rehace los TRES discos: los bytes de cada modulo de codigo salen de su listado
reensamblado (work/<modulo>.out.bin) y el resto, del disco original. Cada disco tiene
que dar el mismo sha1 que el original (tools/discos.sha1).

Uso: rehace_dsk.py <work>
"""
import hashlib
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, SECTOR, discos   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
SHA1 = [ln.split()[0] for ln in open(os.path.join(RAIZ, "tools", "discos.sha1"))]


def main(work):
    d = discos()
    out = [bytearray(x) for x in d]
    puestos = [bytearray(len(x)) for x in d]
    for m, (dsk, s, n, org, mundo, g, _) in MODULOS.items():
        p = os.path.join(work, m + ".out.bin")
        if not os.path.exists(p):
            print("FALLO: falta %s (ensambla antes los listados)" % p)
            return 1
        b = open(p, "rb").read()
        o, largo = s * SECTOR, n * SECTOR
        if len(b) != largo:
            print("FALLO: %s tiene %d bytes, no %d" % (p, len(b), largo))
            return 1
        if any(puestos[dsk - 1][o:o + largo]):
            print("FALLO: %s pisa a otro modulo" % m)
            return 1
        out[dsk - 1][o:o + largo] = b
        puestos[dsk - 1][o:o + largo] = b"\x01" * largo
    mal = 0
    for i in range(3):
        open(os.path.join(work, "reensamblado%d.dsk" % (i + 1)), "wb").write(out[i])
        h = hashlib.sha1(out[i]).hexdigest()
        print("  disco %d: %6d bytes de los listados; %s %s" % (i + 1, sum(puestos[i]), h,
                                                               "OK" if h == SHA1[i] else "DIFIERE"))
        mal += h != SHA1[i]
    if mal:
        return 1
    print("OK: los tres discos salen byte a byte")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
