#!/usr/bin/env python3
"""Antes de anota.py: los nombres (L) de un lote que chocan con los del modulo o entre si.
Uso: nombres.py <modulo> < lote"""
import os
import sys

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
m = sys.argv[1]
ya = {}
p = os.path.join(RAIZ, "src", m + ".notes")
if os.path.exists(p):
    for ln in open(p, encoding="utf-8"):
        t = ln.split()
        if len(t) > 2 and t[0] == "L":
            ya[t[2]] = int(t[1], 0)
mal = 0
for ln in sys.stdin:
    t = ln.split()
    if len(t) > 2 and t[0] == "L":
        a, n = int(t[1], 0), t[2]
        if n in ya and ya[n] != a:
            print("choca: %s en 0x%04X y 0x%04X" % (n, ya[n], a))
            mal += 1
        ya[n] = a
sys.exit(1 if mal else 0)
