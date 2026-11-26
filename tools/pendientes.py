#!/usr/bin/env python3
"""Las rutinas de un listado ordenadas por instrucciones sin comentar (para ir a lo que mas falta).
Uso: pendientes.py <modulo> [cuantas]"""
import re
import sys

m = sys.argv[1]
n = int(sys.argv[2]) if len(sys.argv) > 2 else 30
cur, R = None, []
for ln in open("src/f1_%s.asm" % m, encoding="utf-8"):
    x = re.match(r"^([A-Za-z_]\w*):", ln)
    if x:
        cur = [x.group(1), 0, 0, None]
        R.append(cur)
        continue
    r = re.match(r"^\t([^;\t][^;]*?)\s*;([0-9a-f]{4})(.*)$", ln.rstrip())
    if r and cur and not r.group(1).startswith("def"):
        cur[3] = cur[3] or r.group(2)
        cur[1] += 1
        cur[2] += 1 if r.group(3).strip() else 0
R.sort(key=lambda x: -(x[1] - x[2]))
for a, b, c, d in R[:n]:
    print("%s %s  %d sin comentar de %d" % (d, a, b - c, b))
