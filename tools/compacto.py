#!/usr/bin/env python3
"""Listado compacto de un modulo para leerlo: etiquetas y codigo, una linea por instruccion
("addr instr ; comentario"), sin los datos (solo su rango). Uso: compacto.py <m> [desde] [hasta]"""
import re
import sys

m = sys.argv[1]
a = int(sys.argv[2], 16) if len(sys.argv) > 2 else 0
b = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0x10000
show = False
for ln in open("src/f1_%s.asm" % m, encoding="utf-8"):
    ln = ln.rstrip()
    r = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})(.*)$", ln)
    if r:
        x = int(r.group(2), 16)
        show = a <= x < b
        if show and not r.group(1).startswith("def"):
            print("%04X %s%s" % (x, r.group(1).replace("\t", " "), r.group(3).replace("   ;", " ;")))
        continue
    if show:
        if re.match(r"^[A-Za-z_]\w*:", ln):
            print(ln)
        elif ln.startswith("; DATOS") or ln.startswith("; ---- datos"):
            print(ln)
