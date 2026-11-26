#!/usr/bin/env python3
"""Las rutinas con mas instrucciones sin comentar por debajo del 45 %, listadas compactas para
comentarlas. Uso: huecos_densidad.py <modulo> [cuantas]"""
import re
import sys
sys.path.insert(0, "tools")
from densidad import escrito   # noqa: E402

m = sys.argv[1]
n = int(sys.argv[2]) if len(sys.argv) > 2 else 20
bl = []
for ln in open("src/f1_%s.asm" % m, encoding="utf-8"):
    r = re.match(r"^([A-Za-z_]\w*):", ln)
    if r:
        bl.append([r.group(1), []])
        continue
    r = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})(.*)$", ln)
    if r and bl and not r.group(1).startswith("def"):
        bl[-1][1].append((r.group(2).upper(), r.group(1).replace("\t", " "), r.group(3).strip(), escrito(r.group(3))))
gap = sorted(bl, key=lambda b: -(len(b[1]) * 0.45 - sum(x[3] for x in b[1])))
for nom, ins in gap[:n]:
    if len(ins) * 0.45 - sum(x[3] for x in ins) < 1:
        break
    print("==", nom)
    for a, i, c, e in ins:
        print(a, i, (c.replace("   ;", ";") if c else ""))
